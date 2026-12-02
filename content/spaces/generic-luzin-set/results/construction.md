---
name: Generic Luzin construction
status: lean
lean: TopologyByExample.GenericLuzinSpace.isLuzinSet
---
## Statement

The set $H$ is uncountable and meets every meagre real set in a countable set.

## Proof

At a countable stage, enumerate the finite subsets of $H_\alpha$. If the
current input sequence consists of finite-subset covers, choose from its
$n$th family a set containing the $n$th finite subset. This gives the new
selected cover.

For each previously selected family $\mathcal U_\beta$ and each finite
$A\subseteq H_\alpha$, the union of its members containing $A$ is open
and contains $H_\alpha$: apply the finite-subset covering property to
$A\cup\{y\}$ for each $y\in H_\alpha$. It is therefore dense, since
$H_\alpha$ contains $D$. There are only countably many such conditions.
The Baire theorem gives a point in their intersection avoiding the meagre
union of the previous points, the seed, and the forbidden closed sets.
Adjoining that point preserves every selected cover.

At a limit stage, a finite set of earlier points is contained in a single
earlier stage, so the covering property persists. The new points are all
distinct. Each $F_\beta$ meets the resulting set only in the countable
seed and points chosen before stage $\beta$. Finally, every meagre set
is contained in a countable union of closed nowhere-dense sets.
$\blacksquare$
