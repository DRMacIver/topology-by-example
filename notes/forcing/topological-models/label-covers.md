# K without L

It is consistent that every hereditarily separable compact Hausdorff space
is perfectly normal, while some perfectly normal compact Hausdorff space
is nonseparable. Here is a guide to the [model](../../../lean/TopologyByExample/Forcing/LabelCovers/Result.lean)
and the [two topological deductions](../../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/LabelCoverRules.lean).
Write $\kappa=\omega_1$.

## The two topological arguments

For $¬L$ take an algebra $B$ of subsets of a set $X$, with distinguished
members $H_i$ for $i<\kappa$. We need [two facts](../../../lean/TopologyByExample/Forcing/LabelCovers/Properties.lean).

* No finite union of later $H_j$ covers $H_i$.
* If $J⊆\kappa$ is uncountable and $b_i∈B$ satisfies $b_i⊆H_i$ for $i∈J$,
  some $b_i$ is covered by finitely many earlier $b_j$.

In $2^\kappa$ take the closure $Y$ of the points recording membership
of an $x∈X$ in the $H_i$. For each $i$ there is a point of $Y$ with
a one at $i$ and zeros at all later coordinates, by finite intersection
and compactness. These points form a nonseparable subspace. A countable
subset uses boundedly many indices, and every later point has a coordinate
distinguishing it from that entire subset.

In fact $Y$ is [hereditarily Lindelöf](../../../lean/TopologyByExample/Forcing/LabelCovers/Compact.lean).
Otherwise there is a right-separated sequence of length $\kappa$. Choose
a basic cylinder about each term missing all later terms. Arbitrarily
far along the sequence we can find a term with a one arbitrarily far
out in the coordinates. Otherwise all sufficiently late terms use only
a common countable set of coordinates, and a second countable space
cannot contain such a sequence. Thin the sequence so that these chosen
coordinates strictly increase. Index the remaining terms by those
coordinates. Let $b_i$ consist of the $x∈H_i$ whose membership points
belong to the chosen cylinder. These are elements of $B$. If finitely
many earlier labels covered $b_i$, approximate the term at $i$ by
a membership point matching it on $i$ and the finitely many coordinates
of all the cylinders involved. This gives an element of $b_i$ outside
the proposed cover.

Now $Y$ is perfectly normal. Being compact and first countable, it has
a nonseparable closed subspace. Indeed if every closed subspace were
separable, a countable dense set in the closure of any subset could be
approximated point by point by sequences in that subset. This would
give hereditary separability.

For $K$ we use a free-set principle. Given a relation $R$ on $\kappa$,
say that $s$ misses $F$ if there is no edge $iRj$ with $i∈s$, $j∈F$
and $i<j$. A set is free if it misses itself. A [block](../../../lean/TopologyByExample/Forcing/LabelCovers/Blocks.lean)
above $\alpha$ consists of $\beta<\kappa$ and a filter base on
the $k$-element subsets of $[\alpha,\beta)$. Consider the following
condition for every finite $k$.

> In any family of blocks containing one above each $\alpha<\kappa$,
> there is $\xi<\kappa$ such that for every finite $F⊆\kappa$ some
> block of the family with $\beta<\xi$ has in each member of its
> filter base a set missing $F$.

Suppose every relation satisfying this condition has an uncountable
free set. Let $Z$ be a compact hereditarily separable Hausdorff space.
If it fails to be hereditarily Lindelöf, choose a right-separated
sequence $(z_i)$ and open neighbourhoods $V_i$ whose closures miss
all later terms. Put $iRj$ if $z_i∈V_j$.

[This relation satisfies the block condition](../../../lean/TopologyByExample/Forcing/LabelCovers/Avoid.lean).
Choose one block above each $\alpha$. Use compactness of $Z^k$ to
choose a cluster tuple for the filter base, enumerating each $k$-set
in increasing order and taking the corresponding tuple of points.
Take a cluster point of the resulting tuples along the tails of
$\kappa$. Every coordinate lies in the closure of every tail of
the original sequence. Thus for finite $F$ it avoids every $V_j$
with $j∈F$. In fact it avoids their closures because each $V_j$
can be chosen with closure inside an open neighbourhood missing
the later terms. The finite power has countable tightness, so
countably many of the cluster tuples suffice to approximate this
point. Bound their block endpoints by $\xi$. For each $F$ use the
open complement of the finitely many closures to find one of these
tuples and then a set in each filter-base member, as required.

An uncountable free set would make the corresponding subsequence
discrete, contradicting hereditary separability. So $Z$ is hereditarily
Lindelöf and hence [perfectly normal](../../../lean/TopologyByExample/Forcing/LabelCovers/Perfect.lean).

## The ground algebra

The [construction under CH](../../../lean/TopologyByExample/Forcing/LabelCovers/Ground.lean)
preserves two extra approximation properties. For finite tuples of
labels of the same length write $a≡_D b$ if they agree coordinatewise
on all the $H_d$ for $d∈D$. A list $(b_j)_{j∈J}$ approximates $b$ if
some $\xi<\kappa$ works for every finite $D⊆\kappa\setminus\xi$ in the
following sense. Some $j∈J∩\xi$ has $b_j≡_D b$. For each tuple length,
in every uncountable list we require some term approximated by earlier
terms and some term approximated by later terms.

Use subsets of the finite binary strings. Call a set small at scale $k$
if eventually its relative density on level $n$ is less than $2^{-k}$.
Sets small at every scale form a null ideal. Start with the countable
algebra of sets which, at sufficiently high levels, are read from a
fixed finite prefix. Use all sets admitting such approximations in
symmetric difference at every scale. These codes form an algebra.
Represent them by their sets of ultrafilters avoiding the null ideal.
This representation kills precisely the null sets. Its image is $B$.

Call a sequence of codes rapid if term $k$ is small at scale $k+2$.
By [discarding finitely many levels of each term](../../../lean/TopologyByExample/Forcing/LabelCovers/Build/Envelopes.lean)
we can bound the density of the union from $k$ on by $2^{-k-1}$
on every level. Indeed one can require term $m$ to be empty up
to level $m$ as well. The union is a code by approximation by finite
unions. Thus for any countable collection of rapid sequences we
can choose a non-null code missing, modulo null sets, all sufficiently
late terms of each sequence. Take a sufficiently small tail union
for each sequence and then apply the same construction to these
unions and take the complement.

By CH enumerate the rapid sequences in length $\kappa$. Choose the
code for $H_i$ to avoid the tails of all earlier sequences in this
enumeration. Also, for every non-null remainder of an earlier
distinguished set after deleting finitely many already chosen later
sets, include a rapid sequence of non-null subcodes of that remainder.
These exist by partitioning into sufficiently small cylinders. It
follows that the new deletion still leaves a non-null remainder.

At any precision there are only countably many finite tuples of
prefix approximations. In an uncountable list choose a term beyond
the first occurrence of every approximation at every scale and
beyond all occurrences of approximations with bounded index set.
At each scale pick an earlier and a later term sharing sufficiently
fine approximations with the chosen term. The sequences of symmetric
differences are rapid, one per coordinate and direction. Bound the
indices of the terms picked and the cutoffs in the enumeration.
On each finite collection of distinguished sets past that bound
the approximations eventually agree exactly, as required.

For the [finite covering property](../../../lean/TopologyByExample/Forcing/LabelCovers/Build/FiniteCover.lean)
choose a finite union $U_k$ of representatives from the given list
so that every finite union has difference from $U_k$ small at scale
$k+2$ in the direction outside $U_k$. Otherwise one could keep
enlarging the union with an eventual gain bounded below by
$2^{-k-3}$ at each step, by the [density bound](../../../lean/TopologyByExample/Forcing/LabelCovers/Build/LowerBound.lean).
The sequence $U_{k+1}\setminus U_k$ is rapid. Take $i$ in the list
above both its cutoff and every index used in these finite unions.
On $H_i$ the labels of the unions eventually decrease. Any part of
$b_i⊆H_i$ left over at the start of this decrease is thus left over
at every later step. Its representative is small at every scale,
so the remainder is empty.

## Preserving the tests

Here is the structure of the forcing argument. The [preservation criterion](../../../lean/TopologyByExample/Forcing/LabelCovers/Criteria.lean)
attaches a condition $p_i$ to each term of a ground list. For a finite
cover ask that the target and covering conditions have a common
extension. For an approximation ask for $r≤p_i$ and a bound $\xi$
such that for every $t≤r$ and every finite $D$ above the bound,
one of the permitted matches $j<\xi$ has $p_j$ compatible with $t$.
These tests suffice by [deciding individual terms](../../../lean/TopologyByExample/Forcing/LabelCovers/Lift.lean).
The finite tuples and the finite sets of ordinals used in the tests
belong to the ground model.

For a relation satisfying the block condition force with finite free
sets, ordered by reverse inclusion. The [chain condition](../../../lean/TopologyByExample/Forcing/LabelCovers/Ccc.lean)
follows by thinning to a Δ-system with petals of one size and
applying the block condition to singleton filter bases. Some
bounded collection of petals suffices to miss any given finite
set, so take another petal above the bound.

The [one-step argument](../../../lean/TopologyByExample/Forcing/LabelCovers/Step.lean)
uses all finite tuple lengths, even though the covering condition
uses only individual labels. Here are the main points.

* Close lists of tuples under approximation. Combining countably
  many bounds shows this is idempotent. The two approximation
  tests give [stabilization](../../../lean/TopologyByExample/Forcing/LabelCovers/Stable.lean)
  of both increasing and decreasing chains of closed sets of
  length $\kappa$. Otherwise terms witnessing successive changes
  violate the corresponding approximation test.
* Suppose a tuple is approximated by terms carrying admissible
  petals of size $k$ above $\alpha$, for every $\alpha$. For
  each $\alpha$ bound the countably many indices and petals used.
  The choices matching on each given finite $D$ above the cutoff
  form a filter base on petals, since tests can be united. The
  [block argument](../../../lean/TopologyByExample/Forcing/LabelCovers/Projection.lean)
  gives representatives in a bounded interval that can also miss
  any prescribed finite set. Stabilization makes the bound on
  representatives and petals uniform over tuples, and reduces
  the hypothesis to testing at a single sufficiently high lower
  bound.
* Take a countable limit $\delta$ closed under those choices of
  bounds for each finite root below $\delta$ and each $k$.
  For each target tuple take a further cutoff $\xi>\delta$
  bounding the thresholds for agreement for the countably many
  choices of root and petal size.
  For a condition $t$ use the root $t∩\delta$ and ask for petals
  below $\delta$ missing $t\setminus\delta$. A petal is admissible
  for $j$ if its union with the root is free and extends $p_j$.
  For [earlier matches](../../../lean/TopologyByExample/Forcing/LabelCovers/Left.lean)
  take a target $i>\delta$. Each $t≤p_i$ supplies a petal above
  every prescribed lower bound below $\delta$, using $i$ itself.
  The bounded representatives can be taken below $\delta$ and
  work against $t$.
* For [later matches](../../../lean/TopologyByExample/Forcing/LabelCovers/Right.lean)
  first thin the original $p_j$ to a Δ-system with petals of
  one size. We need a term $b_i$ approximated arbitrarily far out by
  terms compatible with any given $q≤p_i$. Otherwise choose
  counterexamples $q_i$ and tail cutoffs $\gamma_i$. Let $U_i$
  be the complement of the closure of the terms past $\gamma_i$
  compatible with $q_i$, so $b_i∈U_i$. Thin the $q_i$ to a
  Δ-system. Apply stabilization to complements of unions of
  finite powers of the $U_i$. For sufficiently late $i$ every
  finite subset of $U_i$ lies in a common $U_l$ arbitrarily
  far out. On each tail a bounded segment of choices of $l$
  suffices, simultaneously for all finite powers. Choose such
  an $i$ whose term is approximated by every tail of the thinned
  list, so unboundedly many $b_j$ lie in $U_i$. Requiring $U_l$
  to contain finitely many of these terms gives a filter base on
  the petals of the $q_l$. In the block endpoints bound also
  $\gamma_l$. For sufficiently late $j$ with $b_j∈U_i$, apply
  the block condition to miss the petal of $q_j$. We get
  $b_j∈U_l$ with $j>\gamma_l$ and $q_l,q_j$ compatible,
  a contradiction. For the selected $i$ take $\delta$ above
  all of $p_i$. Then $t∩\delta$ extends $p_i$ whenever $t≤p_i$.
  On the tails compatible with $t∩\delta$ the petals of the
  original $p_j$ supply admissible petals arbitrarily far out,
  so the bounded representatives apply to the list past $i$.
* For [finite covers](../../../lean/TopologyByExample/Forcing/LabelCovers/Joint.lean)
  pass to a tail where every term is approximated by every
  tail. Countably many labels suffice to cover every term by
  finite subunions, since otherwise one could recursively avoid
  all finite earlier covers. Close a countable limit under the
  bounds for representing these countably many labels. For a
  sufficiently late target $i$ take a finite cover, reserving
  successive intervals below the limit for its terms. In reverse
  order choose representatives agreeing on $H_i$ and missing all
  petals already chosen, including that of the target. The union
  is free. Agreement on $H_i$ suffices since $b_i⊆H_i$.

Finally [iterate](../../../lean/TopologyByExample/Forcing/LabelCovers/Iteration.lean)
the small ccc orders passing the tests, with finite support in
length $\omega_2$ over a constructible ground model. At a
[limit](../../../lean/TopologyByExample/Forcing/LabelCovers/Limit.lean)
thin the supports to a Δ-system. In an extension by an initial
segment containing the root, unboundedly many prefixes can be active.
Use the tests there. In the approximation argument there are
[infinitely many matches](../../../lean/TopologyByExample/Forcing/LabelCovers/Many.lean)
for each finite test, so one can avoid the finitely many tails
meeting the support of a given condition. In the covering argument
the finitely many active prefixes have a common extension and their
tails are disjoint.

The criterion passes down for an order on a fixed ordinal and
[passes to copies](../../../lean/TopologyByExample/Forcing/LabelCovers/Copy.lean).
This yields filters meeting $\aleph_1$ prescribed dense sets in the
eligible orders. For the finite free sets pass to a cone where it
is dense to add a vertex above each given bound. Such a cone exists
by ccc applied to the singleton conditions. It still passes the
tests. The [union of the filter](../../../lean/TopologyByExample/Forcing/LabelCovers/Free.lean)
is the desired uncountable free set.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
