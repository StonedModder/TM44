# TM44

A single-purpose PS5 [elfldr](https://github.com/ps5-payload-dev/elfldr) payload
that puts the console into **Rest Mode (standby)** the moment it loads — nothing
else. Built as the sleep half of an autoload-into-Linux chain: TM44 sleeps the
box, and on the next wake your autoloader brings it up into the Linux loader.

> ⚠️ TM44 **only** enters standby. This payload does not do anything else. Someone requested a payload to chain in an autoloader that does this. So here it is.


## Requirements

- A jailbroken PS5 with `elfldr` reachable on port `9021`

## Build

Needs the [ps5-payload-dev SDK](https://github.com/ps5-payload-dev/sdk)
(`prospero-clang`).

```bash
make PS5_PAYLOAD_SDK=/opt/ps5-payload-sdk
```

Produces `TM44.elf`.

## Deploy

Send the ELF to elfldr:

```bash
nc -q0 <PS5_IP> 9021 < TM44.elf
```