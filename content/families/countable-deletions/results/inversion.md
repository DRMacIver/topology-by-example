---
name: 'Failure of compact-open inversion'
order: 17
when: [hausdorff, separable, large-open-sets]
status: lean
lean: TopologyByExample.CountableDeletion.not_compact_open
---
## Statement

Suppose $X$ is separable Hausdorff and every nonempty open subset of
$X$ is uncountable. Suppose there is a nonempty open set $W$ in $X$
with the following property. Given $p\in W$ and a finite set
$E\subseteq X\setminus\{p\}$, there is a neighbourhood $U$ of $p$ in
$X$ such that for every $q\in U$ some homeomorphism $f$ of $X$ fixes
$E$ pointwise, takes $p$ to $q$ and satisfies $f^{-1}(p)\in W$.

Then the compact-open topology on the homeomorphisms of $X'$ is
[not a group topology](../../../properties/compact-open-homeo-group.md).

## Proof

Choose a countable dense set $D$ in $X$ and a point $p\in W\setminus D$.
As $X'\setminus D$ is open, continuity of inversion at the identity would
give a compact-open neighbourhood of the identity in which every $g$
satisfies $g^{-1}(p)\notin D$.

The [compact sets of $X'$ are finite](../values/anticompact.md).
Hence the neighbourhood contains a basic one restricting the values
of $g$ only on a finite set $F$, which we may enlarge to include $p$.
Intersect the open restrictions on the value at $p$ to obtain a
neighbourhood $V$ of $p$ in $X'$. It now suffices for $g$ to fix
$F\setminus\{p\}$ pointwise and send $p$ into $V$.

Apply the hypothesis with $E=F\setminus\{p\}$. Choose
$q\in U\cap V$ different from $p$, possible since basic neighbourhoods
in $X'$ delete only countably many points of an open set of $X$.
Take a corresponding $f$. Then $z=f^{-1}(p)\in W$ and $z\notin F$.
Apply the hypothesis again at $z$ with $E=F$. The resulting neighbourhood
in $X$ meets $D$, so some homeomorphism $h$ of $X$ fixes $F$ pointwise
and takes $z$ into $D$.

Now $g=f\circ h^{-1}$ [acts on $X'$](lift-homeomorphisms.md), fixes
$F\setminus\{p\}$ and sends $p$ to $q\in V$. But $g^{-1}(p)=h(z)\in D$,
a contradiction. $\blacksquare$
