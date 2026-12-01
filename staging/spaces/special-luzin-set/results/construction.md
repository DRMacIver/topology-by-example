---
name: Luzin property
status: lean
lean: TopologyByExample.SpecialLuzinSpace.isLuzinSet
---
## Statement

The set $L$ is uncountable and meets every meagre subset of $\mathbb Z^{\mathbb N}$
in a countable set.

## Proof

At each countable stage, the union $M$ of the forbidden closed nowhere-dense
sets and the previously chosen points is meagre. So is $r_\alpha-M$.
The Baire theorem supplies $x_\alpha$ outside their union; putting
$y_\alpha=r_\alpha-x_\alpha$ gives the required pair. Each coordinate
sequence of chosen points is injective, so $L$ is uncountable.

If $F=F_\beta$, only the countably many points chosen before stage $\beta$
can belong to $F$. Every meagre set is contained in a countable union of
closed nowhere-dense sets, so its intersection with $L$ is countable.
$\blacksquare$
