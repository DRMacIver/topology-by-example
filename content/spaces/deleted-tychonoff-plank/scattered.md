---
value: true
status: lean
lean: TopologyByExample.DeletedTychonoffPlank.scatteredSpace
---
The plank $T$ is scattered. Indeed, $\omega_1$ is [scattered](../omega-one/scattered.md), so
$[0, \omega_1]$, its one-point compactification, is scattered, since
[a one-point compactification is scattered iff the space is](../../theorems/one-point-compactification-scattered.md).
The space $[0, \omega]$ is well-ordered, and each set $\{s : s \le a\}$ is open in it: for a
natural number $a$ it is a finite set of isolated points, and for $a = \omega$ it is the whole
space. So $[0, \omega]$ is scattered, since
[a well-ordered space whose closed initial rays are open is scattered](../../theorems/well-order-closed-rays-open-scattered.md).
Both factors are nonempty, so $T$ is scattered, since
[a product of two nonempty spaces is scattered iff both factors are](../../theorems/product-scattered.md).

The inclusion of $D$ in $T$ is continuous and injective, so $D$ is scattered, by the theorem that
[a space mapping injectively and continuously into a scattered space is scattered](../../theorems/injective-continuous-scattered.md).
$\blacksquare$
