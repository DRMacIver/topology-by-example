---
value: false
status: lean
lean: TopologyByExample.NodecOrbit.example_no_omega
lean_proof: TopologyByExample.NodecOrbit.example_no_omega required_pos_ch
---
For each $n$ take the family of open sets
$U_{n,m}=\{x\in S:x(n)<m\}$ for $m\in\mathbb N$. It is an
ω-cover since every finite set is bounded in coordinate $n$ and
the eventually zero sequences take arbitrarily large values there.

Given finite choices, bound all selected $m$ in row $n$ by $f(n)$.
By [construction](../../theorems/luzin-boolean-pair-subgroup.md)
there are $x,y\in S$ with $C(x,y)=f$. The
[code bound](../../theorems/boolean-pair-code.md) gives
$f(n)\leq\max(x(n),y(n))$ for all $n$, so no selected set
contains $\{x,y\}$. $\blacksquare$

The same proof works on every nonempty open
part after dropping a fixed initial segment of coordinates by the
[tail argument](../../theorems/boolean-patches-onto-baire.md).
