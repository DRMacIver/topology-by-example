---
name: Under $\diamondsuit_{\mathrm{stat}}$, normal locally compact Hausdorff meta-Lindelöf spaces are paracompact
kind: implication
hypotheses: [t2, locally-compact, normal, meta-lindelof]
conclusion: paracompact
axioms: [diamond-for-stationary-systems]
status: lean
lean: TopologyByExample.Watson.paracompact_meta
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 15 (Tall), Section 2, pp. 694–700
  note: the character reduction and diamond argument
- source: watson-1982-locally-compact-normal-l
  locator: pp. 1091–1096
  note: the original paper on normal locally compact spaces in the constructible universe
- source: encyclopedia-general-topology
  locator: Generalizations of paracompactness, pp. 199–200
  note: the paracompactness theorem in the constructible universe
---
## Statement

Assume [diamond for stationary systems](../axioms/diamond-for-stationary-systems.md).
Every [normal](../properties/normal.md), [locally compact](../properties/locally-compact.md),
[Hausdorff](../properties/t2.md), [meta-Lindelöf](../properties/meta-lindelof.md)
space is [paracompact](../properties/paracompact.md).

## Proof

Take a point-countable open cover $\mathcal U$ of $X$ by sets with compact
closures, by refining a cover by such sets. We prove two assertions
together by induction on the infinite cardinal $\kappa$.

1. Every discrete family of at most $\kappa$ compact sets has pairwise
   disjoint open neighbourhoods.
2. Every closed subspace $F$ covered by at most $\kappa$ members of
   $\mathcal U$ is paracompact.

A family is *discrete* if each point has a neighbourhood meeting at most
one member. All subunions of a discrete closed family are closed. Once
disjoint open neighbourhoods are given, they may be made discrete by
normality. Shrink their union about the union of the closed sets so that
the new closure lies in the old union, and intersect each neighbourhood
with the new open set.

For $\kappa=\aleph_0$, separate the compact sets successively, keeping
each closure disjoint from the remaining sets and all earlier closures.
The subspace $F$ is closed in a countable union of compact sets, hence
[$\sigma$-compact](../properties/sigma-compact.md). Thus it is
[Lindelöf](sigma-compact-implies-lindelof.md) and
[paracompact by regularity](regular-lindelof-implies-paracompact.md).

*Separation at a regular uncountable cardinal.* Let
$(K_\beta)_{\beta<\kappa}$ be discrete and compact term by term.
Enclose each $K_\beta$ in an open $V_\beta$ with compact closure.
For each proper initial segment take discrete open neighbourhoods by
induction, shrinking them inside the $V_\beta$. Within each neighbourhood
put a zero set containing the corresponding $K_\beta$, using normality.
Let $C_\beta$ be the intersection of these zero sets for $\beta$ over
all the initial segments containing it. This compact set has an outer
neighbourhood base $(N_{\beta,\xi})_{\xi<\kappa}$. Indeed, intersect
$V_\beta$ with finitely many conditions $|f|<1/n$ from the functions
defining its zero sets. Compactness of $\overline{V_\beta}$ gives the
base property.

Each proper initial segment of the $C_\beta$ is discrete. A compact
neighbourhood meets only finitely many $C_\beta$, since a countably
infinite selection would be bounded in $\kappa$ and a compact set meets
only finitely many members of a discrete family. Restricting to an
initial segment containing the finitely many indices now proves
discreteness of the whole family.

For $p:\kappa\to\kappa$ put $\alpha\in S_p$ if
$$
\overline{\bigcup_{\beta<\alpha}N_{\beta,p(\beta)}}
\ \cap\ \bigcup_{\gamma\ge\alpha} C_\gamma\ne\varnothing.
$$
If some $S_p$ misses a [club](../glossary/club-and-stationary-sets.md),
divide the indices into successive intervals cut out by that club,
including any initial interval. Separate within each interval by induction,
intersecting each neighbourhood with $N_{\beta,p(\beta)}$. At the start
of each interval remove the closure of the union of the chosen basic
neighbourhoods for all earlier indices. This preserves all $C_\beta$
in the interval and separates the intervals from each other.

Otherwise the $S_p$ form a stationary system. At each stage $\alpha$
where the diamond guess witnesses a meeting as above, select one such
point in $C_{\gamma(\alpha)}$, with $\gamma(\alpha)\ge\alpha$.
Else put $\gamma(\alpha)=\alpha$. On a club closed under earlier values
of $\gamma$ these indices are distinct. Colour the $C_\beta$ in order
with two colours. At each selected index on this club give
$C_{\gamma(\alpha)}$ a colour opposite to one for which the selected
point lies in the closure of the union of the guessed neighbourhoods
of that colour below $\alpha$. Such a colour exists since closure
commutes with finite unions. Make all other choices arbitrarily.
Separate the two closed colour unions by disjoint open sets and choose
$p$ so that every $N_{\beta,p(\beta)}$ lies in its own colour's open
set. A correct guess on the club in $S_p$ contradicts the colouring.

*Paracompactness at a regular uncountable cardinal.* If fewer than $\kappa$
members cover $F$, apply induction. Otherwise enumerate the given subcover
without repetitions as $(U_\beta)_{\beta<\kappa}$ and set
$V_\alpha=\bigcup_{\beta<\alpha}U_\beta$. If the stages with a point
$x_\alpha\in F\cap\overline{V_\alpha}\setminus V_\alpha$ form a stationary
set, restrict to limit stages on a club closed under the countable sets
$\{\beta:x_\alpha\in U_\beta\}$ of earlier stages. Each $U_\beta$ contains
at most one selected point, since for two such points the index would
have to precede the later stage and also be at least that stage. As $F$
is closed, the selected singletons form a discrete family in $X$.
By the first assertion take discrete open neighbourhoods. Each meets
some $U_\beta$ with $\beta<\alpha$. The pressing-down lemma gives a
fixed $\beta$ for stationarily many stages, contradicting compactness of
$\overline{U_\beta}$. Thus on a club the $F\cap V_\alpha$ are clopen in $F$.
Partition $F$ by the first such stage containing each point. The union
at a limit of club stages is the set at that stage, so the pieces are
clopen in $F$. Each is closed in $X$ and covered by fewer than $\kappa$
members, hence paracompact by induction. Their disjoint open sum is
paracompact.

*Singular cardinals.* Suppose $\kappa$ is singular. We first bound
the size of a cover of the closure of a union of at most $\mu$ members
of $\mathcal U$, for $\aleph_0\le\mu<\kappa$. In this closure choose a
maximal set $D$ meeting every member of $\mathcal U$ in at most one point.
It is closed and discrete. If it has more than $\mu$ points, take
$\mu^+$ of them. Since $\mu^+<\kappa$, induction gives discrete open
neighbourhoods. Each meets the original union and each of the at most
$\mu$ compact closures meets only finitely many, a contradiction.
Thus $|D|\le\mu$, and by maximality the members containing points of $D$
cover the closure. Point-countability gives the desired bound $\mu$.

Now take any subfamily of size at most $\kappa$. Split it among
$\lambda=\operatorname{cf}(\kappa)$ families of sizes at most
$\mu_\xi$ for $\xi<\lambda$, with $\lambda\le\mu_\xi<\kappa$.
We enlarge each family in countably many rounds, keeping its size bound.
At each round the closure of each current union has a cover of the
same bound, hence is paracompact by induction. Partition that closure
into relatively clopen pieces each covered by countably many members of
$\mathcal U$. Indeed take a locally finite open refinement there.
Each refining set has compact closure in the subspace, so it meets
only finitely many others. Equivalence under finite chains of intersecting
sets gives countable classes, with relatively clopen unions.

At the next round, to family $\xi$ add a countable cover of each piece
of any partition obtained so far meeting the closure of the current
union for $\xi$. For each partition these pieces form a discrete family
in $X$ since the partitioned subspace is closed. A cover of the closure
by at most $\mu_\xi$ members with compact closures therefore bounds the
number of pieces met by $\mu_\xi$. There are only $\lambda$ partitions
to consider at a finite round, so the bound persists.

Let $H_\xi$ be the final open unions and $Y=\bigcup_\xi H_\xi$.
Every subunion is relatively closed in $Y$. Indeed a point in its
relative closure lies in a finite-round open union for some family.
The partition piece containing the point at that round contains a
neighbourhood of it within this open union. Thus the piece meets a
finite-round member of a family in the subunion. A later round adds
a cover of the whole piece to that family.

Assigning points to the first $H_\xi$ containing them partitions $Y$
into disjoint open sets, relatively closed in $Y$, each covered by
fewer than $\kappa$ members. For the second assertion start with a
cover of $F$. The pieces cut $F$ into clopen subspaces paracompact by
induction. For the first assertion start with a finite subcover of
each compact set, taking their union. In each piece fewer than $\kappa$
compact sets occur by discreteness and the compact closures in the cover.
Their intersections with the piece are compact as the piece is closed
in $Y$. Separate these intersections by induction, restrict to the piece
and unite the resulting neighbourhoods for each original compact set.

This completes the induction. Applying the second assertion to $X$
and the whole cover gives paracompactness. $\blacksquare$
