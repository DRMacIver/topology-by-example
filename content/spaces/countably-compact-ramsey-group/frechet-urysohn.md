---
value: true
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.System.frechet
lean_proof: TopologyByExample.Alpha.CompactRamsey.System.frechet (TopologyByExample.Alpha.CompactRamsey.system required_pos_ch)
---
The first projection maps $G$ continuously to the metrizable cube
$K$. The fibre over $x$ consists of all second coordinates differing
from $(\chi_\alpha(x))_{\alpha<\omega_1}$ at most countably often.
It is a $\Sigma$-product of discrete two-point spaces and hence
Fréchet–Urysohn.

Indeed, at a closure point $y$ of a subset of this fibre, choose
successive points of the subset agreeing with $y$ on finitely many
coordinates. After each choice, list the countable set of coordinates
of disagreement with $y$. At step $n$, require agreement on the
first $n$ places of each earlier list, or the whole list if shorter.
Every coordinate where a disagreement ever occurs therefore agrees
eventually. This gives convergence to $y$.

The group is regular by its [clopen base](zero-dimensional.md)
and [sequentially compact](sequentially-compact.md). By the
[sequential fibre criterion](../../theorems/sequentially-compact-sequential-fibres.md)
it is sequential. Its [$\alpha_3$ property](alpha-3.md) implies
[$\alpha_4$](../../theorems/alpha-3-implies-alpha-4.md), so this
[sequential topological group is Fréchet–Urysohn](../../theorems/alpha-4-sequential-group-implies-frechet-urysohn.md).
$\blacksquare$
