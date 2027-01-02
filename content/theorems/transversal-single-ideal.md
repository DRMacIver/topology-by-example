---
name: 'Countable separation of a Fréchet ideal and separation from its orthogonal'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.Bipolar.single_iff_separated
references:
  - source: uzcategui-aylwin-2019-ideals
    locator: '§6.2, p. 11, and Question 9.23, p. 21'
    note: 'The definition for one ideal and the question of characterising the Fréchet ideals that satisfy it.'
---
## Statement

For a family $\mathcal I$ of subsets of $D$, its *orthogonal* is
$$
 \mathcal I^\perp
 =\{B\subseteq D\mid A\cap B\text{ is finite for all }A\in\mathcal I\}.
$$
An *ideal* contains all finite sets and is closed under taking
subsets and finite unions. The entire power set is allowed.
Every orthogonal is an ideal. It contains the finite sets, and
meeting a fixed set in finitely many points is preserved under
taking subsets and finite unions.
A family is *bipolar* if $\mathcal I=\mathcal I^{\perp\perp}$.
Such a family is also called a *Fréchet ideal*.

An ideal $\mathcal I$ is *countably separated* if there is a
countable family $\mathcal L$ of subsets of $D$ such that whenever
$A\in\mathcal I$ and $B\notin\mathcal I$, some $L\in\mathcal L$
satisfies
$$
 A\cap L=\emptyset\qquad\text{and}\qquad B\cap L\notin\mathcal I.
$$

For a Fréchet ideal $\mathcal I$ on a countable set $D$, this
condition is equivalent to [countable separation of the pair](transversal-separated-pair.md)
$\mathcal I,\mathcal I^\perp$.

## Proof

*From one ideal to the pair.* Fix $A\in\mathcal I$ and
$B\in\mathcal I^\perp$. Every infinite $S\subseteq B$ lies outside
$\mathcal I$, since $S\cap B=S$. Hence some $L\in\mathcal L$ misses
$A$ and has $S\cap L\notin\mathcal I$. In particular $S\cap L$ is
infinite.

Apply the [finite union lemma](transversal-infinite-hits.md) to
the members of $\mathcal L$ missing $A$. A finite union of them
covers all but finitely many points of $B$. Its complement contains
$A$ and meets $B$ only finitely. Complements of all finite unions
from $\mathcal L$ form a countable family independent of $A,B$.

*From the pair to one ideal.* Fix $A\in\mathcal I$ and
$B\notin\mathcal I$. By bipolarity there is a $C\in\mathcal I^\perp$
such that $B\cap C$ is infinite. Choose a separator $W$ for $A,C$.
Put
$$
 L=(D\setminus W)\setminus(A\setminus W).
$$
Then $L$ misses $A$. Only finitely many points of $B\cap C$
are lost, since both $C\cap W$ and $A\setminus W$ are finite.
Thus $B\cap L$ meets $C$ infinitely and lies outside $\mathcal I$.
All finite deletions from the complements of the given separators
form a countable family because $D$ is countable. $\blacksquare$

## Exchanging the ideals

The ideal $\mathcal I^\perp$ is also bipolar, since taking
orthogonals in $\mathcal I=\mathcal I^{\perp\perp}$ gives
$\mathcal I^\perp=\mathcal I^{\perp\perp\perp}$. Complementing
separators exchanges the two sides of the pair. Applying the
equivalence to both sides shows that $\mathcal I$ is countably
separated exactly when $\mathcal I^\perp$ is. $\blacksquare$

## Two topological criteria

For a Fréchet ideal on a countable set, countable separation is
equivalent to a [description by accumulation points in Cantor space](transversal-single-colour.md).
It is also equivalent to the existence of a
[countable $k$-network on the one-point space of the ideal](transversal-single-point.md).
