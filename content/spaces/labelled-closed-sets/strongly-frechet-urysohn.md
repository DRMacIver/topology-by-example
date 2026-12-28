---
value: true
status: lean
lean: TopologyByExample.LabelledClosed.stronglyFrechet
---
## Proof

Let $D_n$ decrease and let $x$ lie in every $\overline{D_n}$.
Take an ultrafilter $p$ containing the $D_n$ and the neighbourhoods
of $x$, which together have the finite intersection property.
If $p$ is principal, its point belongs to all these sets and gives
a constant selection converging to $x$. Suppose $p$ is free.

First suppose some $M\in\mathcal M$ belongs to $p$.
Every open neighbourhood of $x$ meets $M$ in a nonzero point $y$.
By the [description of basic neighbourhoods](index.md), a basic
neighbourhood of $y$ contains all but finitely many points of $M$.
Indeed, its deletions cannot include $M\setminus\{0\}$, and other
family members intersect $M$ only finitely. Thus choosing
$d_n\in D_n\cap M$ greater than $n$ gives convergence to $x$.

Otherwise each $D_n$ is positive. To see this, the members of
$\mathcal M$ meeting $D_n$ infinitely cover all but finitely many
points of $D_n$, by maximality. There cannot be only finitely many
such members, since $p$ contains none of them and is free.

The [positive pseudointersection argument](../../theorems/countable-slicing-of-mad-family.md)
gives a positive set $S$ with $S\setminus D_n$ finite for every $n$.
By the labelling there is $B\in\mathcal B$ meeting $S$ infinitely,
so $B$ meets each $D_n$ infinitely. Every nonempty open set contains
all but finitely many points of $B$, by almost disjointness.
Choosing $d_n\in D_n\cap B$ greater than $n$ now suffices.
$\blacksquare$
