---
name: 'Coincidence under maps to second countable spaces'
order: 15
when: [rich]
status: lean
lean: TopologyByExample.TwinPatches.Carrier.no_injection
---
## Statement

For a rich system no continuous map from $K$ to a second
countable Hausdorff space is injective.

## Proof

Fix a countable base $(U_n)$ in the target and use the
[list with paired limits](paired-limits.md). Give $d_i$ the label
with bit $n$ recording whether $f(d_i)\in U_n$.
If the two limiting images differed, choose disjoint open
neighbourhoods of them and a basic $U_n$ inside the first
containing the first image. The two sequences have eventually
opposite bits at $n$, contradicting convergence to a common label.
In fact two twins are identified. Apply this argument to $x\mapsto(f(x),p(x))$ in the second countable
Hausdorff product with $C$. The two distinct points with equal images
then have the same code, so they are twins. $\blacksquare$
