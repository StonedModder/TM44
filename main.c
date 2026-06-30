#include <stdio.h>
#include <unistd.h>


int sceSystemStateMgrEnterStandby(void);

int main(void) {
  fprintf(stderr, "[TM44] entering standby...\n");
  sleep(1);

  int r = sceSystemStateMgrEnterStandby();
  fprintf(stderr, "[TM44] EnterStandby -> %d\n", r);
  return r;
}
