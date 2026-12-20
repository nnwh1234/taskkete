<script setup lang>
import { onBeforeUnmount, onMounted, ref } from 'vue';
import ChevronDown from '@primeicons/vue/chevron-down';
import EllipsisV from '@primeicons/vue/ellipsis-v';
import SidebarIcon from '@primeicons/vue/sidebar';

const isMobile = ref(false);
const open = ref(true);
const variant = ref('sidebar');
const collapsible = ref('icon');
const side = ref('left');
const overlay = ref(false);
const openOnHover = ref(false);
const backdrop = ref(false);
let mql = null;
let onMqlChange = null;

onMounted(() => {
    if (typeof window === 'undefined') return;

    mql = window.matchMedia('(max-width: 1023px)');
    isMobile.value = mql.matches;
    open.value = !isMobile.value;
    onMqlChange = (event) => {
        isMobile.value = event.matches;
        open.value = !event.matches;
    };
    mql.addEventListener('change', onMqlChange);
});

onBeforeUnmount(() => {
    if (mql && onMqlChange) {
        mql.removeEventListener('change', onMqlChange);
    }
});

const navGroups = [
    /*
    {
        label: 'Navigation',
        items: [
            { icon: Home, label: 'Home', isActive: true },
            { icon: Inbox, label: 'Inbox', badge: '12' },
            { icon: Search, label: 'Search' },
            { icon: Bell, label: 'Notifications', badge: '3' }
        ]
    },
    */
];
</script>

<template>
    <div class="border border-surface-200 dark:border-surface-700 rounded-lg overflow-hidden">
        <SidebarLayout class="min-h-192! relative!">
            <SidebarBackdrop v-if="(backdrop || isMobile) && open" class="absolute!" />
            <SidebarMain v-if="side === 'right'">
                <header class="flex h-12 items-center gap-2 border-b border-surface-200 dark:border-surface-700 px-4">
                    <SidebarTrigger severity="secondary" target="variants-demo" :text="true" size="small">
                        <SidebarIcon />
                    </SidebarTrigger>
                </header>
                <div class="flex-1 p-4 flex flex-col gap-4">
                    <div class="rounded-lg bg-surface-100 dark:bg-surface-800 h-48"></div>
                    <div class="rounded-lg bg-surface-100 dark:bg-surface-800 flex-1"></div>
                </div>
            </SidebarMain>
            <Sidebar id="variants-demo" :variant="variant" :collapsible="isMobile ? 'offcanvas' : collapsible" :side="side" :overlay="isMobile || overlay" :openOnHover="openOnHover" v-model:open="open">
                <SidebarSpacer />
                <SidebarAside>
                    <SidebarPanel>
                        <SidebarHeader>
                            <SidebarMenu>
                                <SidebarMenuItem>
                                    <SidebarMenuButton class="px-1!">
                                        <div class="flex size-6 shrink-0 items-center justify-center rounded-md bg-linear-to-br from-violet-500 to-indigo-600 text-white text-xs font-bold leading-none">A</div>
                                        <span class="font-semibold text-sm">Acme Inc</span>
                                    </SidebarMenuButton>
                                </SidebarMenuItem>
                            </SidebarMenu>
                        </SidebarHeader>
                        <SidebarContent>
                            <SidebarGroup v-for="group in navGroups" :key="group.label">
                                <SidebarGroupLabel>{{ group.label }}</SidebarGroupLabel>
                                <SidebarGroupContent>
                                    <SidebarMenu>
                                        <SidebarMenuItem v-for="item in group.items" :key="item.label" :collapsible="!!item.subItems" :defaultOpen="item.subItems ? item.subItems.some((s) => s.isActive) : undefined">
                                            <SidebarMenuButton :isActive="item.isActive">
                                                <component :is="item.icon" />
                                                <span>{{ item.label }}</span>
                                                <ChevronDown v-if="item.subItems" class="ml-auto transition-transform duration-200 [[data-open]>&]:rotate-180" />
                                            </SidebarMenuButton>
                                            <SidebarMenuBadge v-if="item.badge">{{ item.badge }}</SidebarMenuBadge>
                                            <SidebarMenuSub v-if="item.subItems">
                                                <SidebarMenuSubItem v-for="sub in item.subItems" :key="sub.label">
                                                    <SidebarMenuSubButton :isActive="sub.isActive">
                                                        <span>{{ sub.label }}</span>
                                                    </SidebarMenuSubButton>
                                                </SidebarMenuSubItem>
                                            </SidebarMenuSub>
                                            <SidebarMenuAction v-else-if="!item.badge" :showOnHover="true">
                                                <EllipsisV />
                                            </SidebarMenuAction>
                                        </SidebarMenuItem>
                                    </SidebarMenu>
                                </SidebarGroupContent>
                            </SidebarGroup>
                        </SidebarContent>
                        <SidebarFooter>
                            <SidebarMenu>
                                <SidebarMenuItem>
                                    <SidebarMenuButton class="p-1!">
                                        <Avatar label="U" shape="circle" class="size-6 shrink-0 text-xs" />
                                        <span>John Doe</span>
                                    </SidebarMenuButton>
                                </SidebarMenuItem>
                            </SidebarMenu>
                        </SidebarFooter>
                        <SidebarRail />
                    </SidebarPanel>
                </SidebarAside>
            </Sidebar>
            <SidebarMain v-if="side === 'left'">
                <header class="flex h-12 items-center gap-2 border-b border-surface-200 dark:border-surface-700 px-4">
                    <SidebarTrigger severity="secondary" target="variants-demo" :text="true" size="small">
                        <SidebarIcon />
                    </SidebarTrigger>
                </header>
                <div class="flex-1 p-4 flex flex-col gap-4">
                    <div class="rounded-lg bg-surface-100 dark:bg-surface-800 h-48"></div>
                    <div class="rounded-lg bg-surface-100 dark:bg-surface-800 flex-1"></div>
                    <slot></slot>
                </div>
            </SidebarMain>
        </SidebarLayout>
    </div>
</template>

