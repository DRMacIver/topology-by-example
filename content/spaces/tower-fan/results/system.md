---
name: Supports increasing modulo finite sets with simultaneous choices
order: 1
status: lean
lean: TopologyByExample.TowerFan.exists_system
---
## Statement

Under [diamond](../../../axioms/diamond.md) there are countable
sets $A_i$ and $S_{i,n}$ satisfying the five
[conditions defining the fan](../index.md).

## Proof

Write $I=\omega_1$. Say a sequence $(S_n)$ fits $A$ if each
$S_n\cap A$ is finite and for every finite $E\subseteq I$ some
$S_n$ misses $A\cup E$. Say a set *escapes* a family if deleting
any finite union of members leaves infinitely many points.

*Guessing.* At stage $\alpha<\omega_1$ we guess either a set
$B\subseteq\alpha$ with a label $0$ or $1$, or a sequence of
families $\mathcal V_n$ of countable subsets of $I$. The guesses
may be arranged to give the following for any $f:I\to I$.
Each request below is fulfilled at some nonzero limit ordinal
$\alpha$ with $f[\alpha]\subseteq\alpha$.

* For $C\subseteq I$ and a specified label, guess $B=C\cap\alpha$
  with that label.
* For families $\mathcal U_n$ of countable sets, guess precisely
  the members of each $\mathcal U_n$ whose codes for pairs $(n,S)$
  are below $\alpha$.

Indeed each countable subset of $I$ occurs as a diamond guess
above its bound, so we can assign distinct ordinals to all such
pairs. Use disjoint parts of $I$ for these codes, two label
markers and an injective coding of individual ordinals. With a
marker present, read the ordinals below $\alpha$ whose codes
occur in the diamond guess, and without a marker read the pairs.
Resolve ambiguous labels arbitrarily. Closure points as above
form a closed unbounded set, since one can iterate countable
bounds and take the supremum. For the first request also require
closure under the coding of individual ordinals and take $\alpha$
above both markers. Applying diamond to the appropriate codes
gives the stated guesses.

*Recursion.* At stage $\alpha$ the earlier supports increase
modulo finite sets, and every earlier sequence of omissions fits
every earlier support. We first choose the sequence
$(S_{\alpha,n})_n$ to fit all earlier supports and the empty set.
Use empty sets throughout this sequence unless one of the following
instructions applies.

* For a guess of families, if possible take such a sequence with
  $S_{\alpha,n}\in\mathcal V_n$ for every $n$.
* For a guess $B$ labelled $0$ escaping the earlier supports,
  take a countably infinite $T\subseteq B$ meeting each earlier
  support finitely. To do this, exhaust the supports by increasing
  finite families and at each step choose a fresh point of $B$
  outside the union of the current family. As the omissions take
  $T\setminus E$ for all finite $E\subseteq T$, in any enumeration.

For a guess $B$ labelled $1$ escaping the earlier omissions, use
the same diagonal argument to choose an infinite $R\subseteq B$
meeting each earlier omission finitely. In this case the current
omissions are empty. In all other cases take $R$ to be the
complement of all earlier and current omissions together. It is
infinite because the union is countable.

*Choosing the support.* We construct a countable $A_\alpha$ meeting
$R$ infinitely, containing all but finitely many points of each
earlier support, and fitted by all earlier and current sequences.
To ensure the last condition, require $A_\alpha$ to be disjoint
from one member of each of the following countably many families.

* For each omission $S$, use the family of sets $S\setminus F$
  for finite $F\subseteq S$.
* For each sequence of omissions and each finite $E$ in their
  union, use the family of omissions in that sequence missing $E$.
  This suffices for arbitrary finite sets by intersecting them
  with the union first.

Each family contains a member missing any prescribed finite union
of earlier supports together with any finite set. For the first
kind this follows by deleting the finitely many points in question.
For the second, a nonempty finite union of supports is contained
in the one with largest index up to finitely many points, and
the sequence fits that support. For an empty union use the fact
that the sequence fits the empty set.

Enumerate the families and exhaust the earlier supports by
increasing finite families with unions $H_n$. At step $n$ choose
a member $D_n$ of the $n$th family missing $H_n$ and all points
chosen so far. Choose a fresh $x_n\in R$ outside all $D_j$ for
$j\le n$, possible since each meets $R$ finitely. Put
$$
A_\alpha=\{x_n:n\in\mathbb N\}\cup
  \bigcup_n\left(H_n\setminus\bigcup_{j\le n}D_j\right).
$$
This set misses every $D_j$, since $D_j$ misses $H_n$ for
$n<j$. Once a support occurs in $H_n$, the finitely many $D_j$
with $j\le n$ remove only finitely many of its points. Thus this
choice fulfils all requirements. At a limit stage the conditions
on earlier supports and sequences still hold since they involve
only pairs of indices.

*Consequences of the two labels.* Take a set $C$ escaping the
entire family of supports. For each $\beta$, consider all finite
families of supports with indices at most $\beta$. For each such
family take countably many distinct points of $C$ outside its
union. There are only countably many choices of the finite family,
so a single countable ordinal $f(\beta)$ strictly bounds all
the chosen points. At a correct guess of $C$ with label $0$ closed
under $f$, the set $C\cap\alpha$ still escapes the earlier supports.
Thus $C$ meets an omission infinitely. This proves the fourth
condition since a finite union is covered modulo finite sets by a
single support. Similarly any uncountable $C$ escapes the family
of omissions, all of which are countable. Using label $1$ with
the same bounding argument shows that $C$ meets a support
infinitely, proving the third condition.

*Choices from prescribed families.* Given $\mathcal U_n$ as in
the last condition, fix for each $n,i$ and finite $E\subseteq I$
a member of $\mathcal U_n$ disjoint from $A_i\cup E$. Let $f(\beta)$
strictly bound the elements and the pair codes of all these choices
for $i\le\beta$, $E\subseteq\beta+1$ and all $n$. Again a countable
bound suffices. At a correct guess closed under $f$, these choices
are available in $\mathcal V_n$ and are subsets of $\alpha$ whenever
$i<\alpha$ and $E\subseteq\alpha$.

Enumerate the pairs $(i,E)$ with $i<\alpha$ and $E$ a finite subset
of $\alpha$. For the $n$th pair use the available choice in
$\mathcal V_n$. The resulting sequence fits all earlier supports,
since the choices are contained in $\alpha$ and meet each support
finitely. It also fits the empty set since $\alpha>0$. Therefore
the recursion records a sequence from the guessed families, and
$\mathcal V_n\subseteq\mathcal U_n$ for all $n$. $\blacksquare$
