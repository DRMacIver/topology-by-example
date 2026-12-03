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

Let $\mathcal{U}$ be a free
[selective ultrafilter](selective-ultrafilter-finite-partitions.md) on
$\mathbb{N}$. Give $[\mathbb{N}]^\omega$, the set of infinite subsets of
$\mathbb{N}$, the subspace topology inherited from the Cantor product
$\{0, 1\}^{\mathbb{N}}$ via characteristic functions.

If $D \subseteq [\mathbb{N}]^\omega$ is analytic or coanalytic, there exists
$H \in \mathcal{U}$ such that either every infinite subset of $H$ belongs to
$D$, or none does. Here an *analytic* set is a continuous image of a Polish
space, and a *coanalytic* set has analytic complement.

## Proof

For a finite set $s \subseteq \mathbb{N}$ and $A \in \mathcal{U}$, let the
*cone* $[s, A]$ with *stem* $s$ consist of all infinite subsets of $\mathbb{N}$
having initial segment $s$ and all remaining elements in $A$. A family
$S \subseteq [\mathbb{N}]^\omega$ is *completely Ramsey* if each cone $[s, A]$
has a homogeneous subcone $[s, H]$ with $H \in \mathcal{U}$ and $H \subseteq A$
(either $[s, H] \subseteq S$ or $[s, H] \cap S = \emptyset$). It is
*Ramsey-null* if every $[s, A]$ has a subcone $[s, H]$ avoiding $S$.

Diagonal selection supplies a simultaneous refinement for any family of
ultrafilter members indexed by finite sets. Use this to realise every available
decision at each finite extension of a fixed stem. If neither colour can be
forced at a stem, its undecided one-point extensions form an ultrafilter
member: otherwise one colour on the extensions would decide the original stem.
A second refinement keeps all finite extensions undecided. For an open family
this is impossible, since membership of an infinite set in an open subset of
$[\mathbb{N}]^\omega$ is already determined by a finite initial segment. Thus
every open family is completely Ramsey.

For countably many completely Ramsey families, refine simultaneously so that
each sufficiently long stem decides each prescribed family. Membership in
their union then has a finite extension at which the union can be forced.
The preceding undecided-stem argument decides the union. The same refinement,
with every decision negative, proves that countable unions of Ramsey-null
families are Ramsey-null. Complements preserve complete Ramseyness.

Every family $S$ has a completely Ramsey envelope $B \supseteq S$ such that
every completely Ramsey subset of $B \setminus S$ is Ramsey-null. For each
finite stem at which $S$ can be avoided, choose one avoiding cone, and let
$B$ be the complement of their union. A positive completely Ramsey subset of
$B \setminus S$ would contain a cone, which intersects the chosen avoiding cone
with the same stem, a contradiction.

Now let $D \subseteq [\mathbb{N}]^\omega$ be analytic. If $D$ is empty, it is
already Ramsey-null and hence completely Ramsey. Otherwise, represent $D$ as
the continuous image of Baire space $\mathbb{N}^{\mathbb{N}}$. For each finite
input prefix $s$, let $S_s$ be the image of the corresponding basic clopen
cylinder and let $A_s = \overline{S_s}$. Choose completely Ramsey envelopes
$B_s$ of the $S_s$. Since each $S_s$ is the union of the sets $S_{s^\frown k}$
over $k \in \mathbb{N}$ and $A_s$ is closed (hence completely Ramsey), both
differences
$$
B_s \setminus A_s, \qquad B_s \setminus \bigcup_{k \in \mathbb{N}} B_{s^\frown k}
$$
are Ramsey-null. Outside their countable union over all finite prefixes $s$,
membership in the root envelope $B_\emptyset$ selects an infinite branch
$x \in \mathbb{N}^{\mathbb{N}}$ of envelopes and hence membership in every
closed set $A_{x|_n}$ along that branch. Because $[\mathbb{N}]^\omega$ is
regular and Hausdorff, continuity of the surjection $\mathbb{N}^{\mathbb{N}} \to D$
identifies the resulting point with the image of $x$. The root envelope
$B_\emptyset$ therefore differs from $D$ by a Ramsey-null set, so $D$ is
completely Ramsey.

Applying complete Ramseyness of $D$ to the empty stem $[\emptyset, \mathbb{N}]$
yields the required $H \in \mathcal{U}$, and taking complements gives the
coanalytic case. $\blacksquare$
