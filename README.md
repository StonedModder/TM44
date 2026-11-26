<!-- unleashedapi -->
<p align="center">
  <a href="https://unleashedapi.com/?utm_source=github&utm_medium=readme&utm_campaign=stonedmodder&utm_content=TM44">
    <img src="https://raw.githubusercontent.com/StonedModder/unleashedapi/main/assets/banner-slim.png" alt="UnleashedAPI — uncensored OpenAI-compatible AI API. Free to start." width="100%">
  </a><br>
  <a href="https://unleashedapi.com/?utm_source=github&utm_medium=readme&utm_campaign=stonedmodder&utm_content=TM44"><strong>UnleashedAPI</strong></a> — uncensored OpenAI-compatible models. Free to start, no prompt logging.
</p>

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
