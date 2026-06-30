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
