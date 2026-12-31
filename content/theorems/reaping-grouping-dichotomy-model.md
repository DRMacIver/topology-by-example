---
name: 'A model of reaping, grouping and the $P$-ideal dichotomy'
kind: general
status: lean
lean: TopologyByExample.Forcing.exists_ctm_reapingGroupingDichotomy
references:
- source: raghavan-todorcevic-2013-dichotomies
  locator: 'Proof of Theorem 43, pp. 20–21'
  note: 'A related iteration using the P-ideal dichotomy and Laver forcing.'
- source: goldstern-judah-shelah-1993-strong-measure-zero
  locator: 'Definition 1.4 and Lemma 1.5, p. 1328'
  note: 'Properness of Miller forcing and preservation of P-points.'
- source: blass-shelah-1987-simple-p-points-rk-directed
  locator: 'Lemma 3.2 and Theorem 4.1'
  note: 'Preservation of P-points at limits of countable support proper iterations.'
---
## Statement

If there is a countable transitive model of ZFC with a supercompact
cardinal, there is a countable transitive model of ZFC satisfying
[reaping, grouping and the $P$-ideal dichotomy](../axioms/reaping-grouping-dichotomy.md).

## Proof

### A forcing axiom preserving a $P$-point

Let $\kappa$ be supercompact in the given model. Force
[diamond](../axioms/diamond.md) by countable partial functions from
$\omega_1$ to $2$. This forcing has size less than $\kappa$, so
$\kappa$ remains supercompact. Since
[diamond implies CH](diamond-implies-ch.md), take a free ultrafilter
$\mathcal U$ on $\mathbb N$ which is a $P$-point, as in the
[construction of the Miller model](miller-model.md). Thus for each
countable subfamily some member of $\mathcal U$ is almost contained
in every set in the subfamily.

Apply the supercompact iteration argument for the
[Proper Forcing Axiom](../axioms/pfa.md), restricting the iterands
to proper forcings that preserve the assertion that $\mathcal U$
generates a $P$-point. Here generation means taking the upward closure
among subsets of $\mathbb N$ in the current model. Two facts justify
this restriction.

* The assertion persists at limits of countable support iterations by
  the $P$-point preservation theorem. Generating from the ultrafilter
  of an intermediate model gives the same family as generating directly
  from $\mathcal U$.
* The assertion passes down to smaller transitive models containing
  $\mathcal U$. Membership in the generated family is absolute on
  the smaller model. A witness to the $P$-point condition in the larger
  model contains a member of $\mathcal U$, which witnesses the same
  condition in the smaller one.

In detail, use a Laver function at $\kappa$ to guide a countable
support iteration of length $\kappa$, taking the trivial forcing
when the proposed name fails the restriction. For any eligible forcing
$Q$ in the extension, choose a supercompactness embedding anticipating
a name for $Q$ at stage $\kappa$. Take the closure of the target large
enough to capture the name, its order and the names for subsets of the
forcing. The initial iteration is unchanged, and the restriction still
allows $Q$ at this stage. In particular $\mathcal U$ is fixed, since
it has rank less than $\kappa$, and preservation passes down as above.
The stage-$\kappa$ generic meets any given list of $\aleph_1$ dense sets.
In the lifted embedding the images of its conditions generate a filter
meeting the image list, since the embedding fixes all the indices.
Elementarity gives the required filter in the extension by the original
iteration.

Work in that extension. Properness preserves $\aleph_1$, so the old
family $\mathcal U$ still has size at most $\aleph_1$. It reaps every
subset of $\mathbb N$ since it generates an ultrafilter.

### Grouping

Miller forcing is proper and preserves $P$-points. For each family
$\mathcal A$ in the grouping assertion, require a tree and some
$A\in\mathcal A$ such that all sufficiently large strict record
values on nodes of the tree lie in $A$, with one bound for the tree.
This is dense by the [pruning argument](miller-model.md). For each
$n$ also require a tree with a record greater than $n$ in its stem.
This is dense by extending past a sufficiently large child at a split.

Take a filter meeting these dense sets. The set of all record values
in its stems is infinite. For a tree meeting the requirement for
$\mathcal A$, any other stem in the filter is an initial segment of
the stem of a common refinement. It therefore obeys the same bound
for the chosen $A$. This gives grouping.

### The ideal forcing

Let $\mathcal I$ be a $P$-ideal of countable subsets of a set $X$
containing all finite subsets. Call a subset of $X$ *orthogonal* if
it meets every member of $\mathcal I$ in a finite set. Suppose that
countably many orthogonal sets cannot cover $X$.

Order $\mathcal I$ by inclusion modulo finite sets. A *promise* is
a pair $(b,H)$ with $b\in\mathcal I$ and $H\subseteq\mathcal I$
cofinal. A condition consists of a support $a\in\mathcal I$ and
countably many promises. For each promise $(b,H)$ the members of
$H$ containing $a\setminus b$ must still be cofinal. Strengthening
enlarges both the support and the collection of promises.

For any cofinal family and any $c\in\mathcal I$, some cofinal
subfamily contains a common cofinite part of $c$. Indeed, the union of
countably many noncofinal families is noncofinal, by taking an upper
bound modulo finite sets of their witnesses. Apply this to the
families containing $c\setminus F$ for finite $F\subseteq c$, whose
union is cofinal. Consequently the points a single promise forbids
adding to a given support form an orthogonal set. We can add a point
outside any prescribed countable set, since the singletons and the
exceptional sets of the promises cannot cover $X$.

### Total properness

Fix a countable elementary submodel $N$ of a sufficiently large
$H(\theta)$ containing the data and a starting condition in $N$.
Choose $c\in\mathcal I$ almost containing each member of
$\mathcal I\cap N$. Construct a descending sequence of conditions in
$N$ meeting all dense sets in $N$, adding points only from $c$,
which we may shrink by finite sets during the construction.

For a dense set $D$ and the current condition $p$ with support $a$,
there is some $d\in\mathcal I$ such that for every finite $F$
one can reach $D$ below $p$ by adding points only from $d\setminus F$.
Indeed, let $H$ consist of the sets $e\in\mathcal I$ for which no
extension of $p$ in $D$ adds points only from $e$. If there is no
such $d$, every $d$ has a cofinite subset in $H$, making $H$ cofinal.
Add the promise $(a,H)$, then extend into $D$. Some member of $H$
contains all the new points, a contradiction. By elementarity
choose $d$ in $N$. The finite set $d\setminus c$ belongs to $N$,
so the required extension can be taken in $N$.

Attend also to every promise that occurs, since countable sets in
$N$ are subsets of $N$. When attending to a promise, shrink $c$ by
a finite set so that adding its entire remainder would keep the
promise, using the common cofinite part argument. At the limit the
union of the supports belongs to the ideal, being contained in the
initial support together with the original $c$. It keeps all the
promises. This gives a common extension below a member of $D\cap N$
for each dense $D$ in $N$. In particular the forcing is proper and
adds no countable sequences of ground-model elements, by including
the dense sets deciding each entry of a name. It preserves the
$P$-point.

### Returning to the model

The generic union of supports is uncountable, since it escapes every
old countable set. Every countable subset of the union is old and
belongs to $\mathcal I$. Indeed, for an old $A\subseteq X$ outside
$\mathcal I$ and any condition with support $a$, choose
$x\in A\setminus a$. Adding the promise
$(a,\{b\in\mathcal I:x\notin b\})$ permanently excludes $x$.

In the generic extension inject $\omega_1$ into the union. The images
of the countable initial segments form a strictly increasing chain
of old members of $\mathcal I$. Use the forcing axiom to meet the
$\aleph_1$ dense sets deciding the individual entries of a name for
this chain. The decisions form a strictly increasing chain in the
original model, since any two are witnessed by compatible conditions.
Its union is uncountable and every countable subset lies in one
member, by regularity of $\omega_1$. This proves the dichotomy.
$\blacksquare$
