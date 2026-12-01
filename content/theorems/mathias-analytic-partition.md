---
name: Mathias's analytic partition theorem
kind: general
status: lean
lean: TopologyByExample.Mathias.analytic_or_coanalytic_homogeneous
references:
- source: mathias-happy-families
  locator: Theorem 0.13 and section 1, pp. 65–72
- source: blass-rupprecht-ultrafilters
  locator: Theorem 29, p. 16
concerns:
  spaces: [stone-cech-remainder]
---
## Statement

Let $\mathcal U$ be a free
[selective ultrafilter](selective-ultrafilter-finite-partitions.md) on
$\mathbb N$. Give $[\mathbb N]^\omega$, the set of infinite subsets of
$\mathbb N$, the subspace topology inherited from the Cantor product
$\{0,1\}^{\mathbb N}$ through characteristic functions.

If $D\subseteq[\mathbb N]^\omega$ is analytic or coanalytic, there is
$H\in\mathcal U$ such that either every infinite subset of $H$ belongs to
$D$, or none does. Here an analytic set is a continuous image of a Polish
space, and a coanalytic set has analytic complement.

## Proof

For a finite set $s$ and $A\in\mathcal U$, let $[s,A]$ consist of the infinite
sets with initial segment $s$ and all remaining elements in $A$. A family is
*completely Ramsey* if each $[s,A]$ has a homogeneous refinement $[s,H]$ with
$H\in\mathcal U$ and $H\subseteq A$. It is *Ramsey-null* if these refinements
can always avoid the family.

Diagonal selection supplies a simultaneous refinement for any family of
ultrafilter members indexed by finite sets. Use this to realize every available
decision at each finite extension of a fixed stem. If neither colour can be
forced at a stem, its undecided one-point extensions form an ultrafilter member:
otherwise one colour on the extensions would decide the original stem.
A second refinement keeps all finite extensions undecided. For an open family
this is impossible, since membership of a positive infinite set is witnessed
by a finite initial segment. Thus open families are completely Ramsey.

For countably many completely Ramsey families, refine simultaneously so that
each sufficiently long stem decides each prescribed family. Membership in
their union then has a finite extension at which the union can be forced.
The preceding undecided-stem argument decides the union. The same refinement,
with every decision negative, proves that countable unions of Ramsey-null
families are Ramsey-null. Complements preserve complete Ramseyness.

Every family $S$ has a completely Ramsey envelope $B\supseteq S$ such that
every completely Ramsey subset of $B\setminus S$ is Ramsey-null. Indeed, for
each finite stem at which $S$ can be avoided, choose one avoiding cone, and let
$B$ be the complement of their union. A positive completely Ramsey subset of
$B\setminus S$ would contain a cone, which intersects the chosen avoiding cone
with the same stem, a contradiction.

Now represent an analytic family as the continuous image of Baire space.
For each finite input prefix, let $S_s$ be its image and let $A_s$ be the closure
of that image. Choose envelopes $B_s$ of the $S_s$. Since each image is the union
of its immediate extensions, both failures
$$B_s\setminus A_s,\qquad B_s\setminus\bigcup_k B_{s^\frown k}$$
are Ramsey-null. Outside their countable union, membership in the root envelope
selects an infinite branch of envelopes and hence membership in every closed
approximation along that branch. Continuity identifies the resulting point with
the image of the branch. The root envelope therefore differs from the analytic
family by a Ramsey-null set, so that family is completely Ramsey.

The inclusion of $[\mathbb N]^\omega$ in the Cantor product preserves
analyticity. Apply the result with empty stem, and take complements for the
coanalytic case. $\blacksquare$
