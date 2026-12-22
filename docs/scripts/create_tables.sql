-- https://supabase.com/docs/guides/database/postgres/dropping-all-tables-in-schema
do $$ declare
    r record;
begin
    for r in (select tablename from pg_tables where schemaname = 'public') loop
        execute 'drop table if exists ' || quote_ident(r.tablename) || ' cascade';
    end loop;
end $$;

create table characters (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users default auth.uid(),
  created_at timestamptz default current_timestamp not null,
  name text not null,
  model text not null,
  system text not null,
  input text not null,
  output text not null
);

create table templates (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users default auth.uid(),
  type text not null,
  content text not null
);

create table extensions (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users default auth.uid(),
  character_id bigint not null references characters
);

create table chats (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users default auth.uid(),
  character_id bigint not null references characters,
  name text not null,
  created_at timestamptz default current_timestamp not null
);

create table messages (
  id bigint generated always as identity primary key,
  chat_id bigint not null references chats,
  content text not null,
  created_at timestamptz default current_timestamp not null
);

create table messages_rel (
  id bigint generated always as identity primary key,
  parent_id bigint not null references messages,
  child_id bigint not null references messages
);
