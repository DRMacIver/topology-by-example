---
name: Three principles in the Miller model
kind: general
status: lean
lean: TopologyByExample.Forcing.millerPrinciplesIn_miller
references:
  - source: goldstern-judah-shelah-1993-strong-measure-zero
    locator: 'Definition 1.4 through Lemma 1.9, pp. 1328–1329'
    note: 'Miller trees, properness, preservation of P-points and properties of the iteration.'
  - source: blass-shelah-1987-simple-p-points-rk-directed
    locator: 'Lemma 3.2 and Theorem 4.1'
    note: 'Preservation of P-points at limits of countable support iterations.'
  - source: zdomskyy-2018-menger
    locator: 'Theorem 1.1 and §2, especially Lemma 2.4 in the arXiv version'
    note: 'The Miller model and approximation by finite families of old reals.'
---
## Statement

Start in a countable transitive model $M$ of ZFC and the
[continuum hypothesis](../axioms/ch.md). Iterate Miller forcing with
countable supports for $\omega_2^M$ stages. The resulting extension satisfies
[reaping, grouping and simultaneous approximation](../axioms/miller-principles.md).

## Proof

A Miller condition is a nonempty tree of finite sequences of natural
numbers, ordered by inclusion with smaller trees stronger. Every node
extends to a splitting node, and every node which splits has infinitely
many immediate successors. Write $M_\alpha$ for the extension up to
stage $\alpha$ and $r_\alpha$ for the branch added at that stage.

**Reaping.** Choose a free ultrafilter $\mathcal U$ in the ground model
which is a P-point. Thus for any countable family in $\mathcal U$ some
member of $\mathcal U$ is almost contained in every set in the family.
Under CH one constructs such an ultrafilter by deciding the subsets of
$\mathbb N$ in $\omega_1$ steps along an almost decreasing sequence.
At each successor step keep an infinite part on one side of the next
set. At a countable limit take an infinite diagonal set. The sets almost
containing a member of this sequence form the desired ultrafilter,
since every countable set of indices is bounded in $\omega_1$.

The P-point preservation theorem for Miller forcing and its countable
support iteration gives that $\mathcal U$ still generates an ultrafilter.
Consequently, for every new subset of $\mathbb N$, either it or its
complement contains a member of $\mathcal U$. Properness preserves
$\aleph_1$, so the old family has the required size.

**Finding an earlier stage.** Every proper initial stage satisfies CH.
The full iteration is proper and has the $\aleph_2$ chain condition,
so $\omega_2^M$ remains regular in the final extension. Work in this
extension, reading the reals of each stage from the ground-model set of
names for subsets of $\mathbb N$ supported in that stage.
Every real occurs at an earlier stage, and at a limit of uncountable
cofinality each real already occurs strictly below the limit. Indeed,
use a name which lists conditions witnessing membership of each natural
number. For each positive bit one witness from the generic filter
suffices. The union of their countable supports is bounded below the
limit. Discard from the name every pair whose condition has support
extending beyond this bound. This restriction of the name is in the
ground model and gives the same real.

Suppose an assignment in the final extension specifies at most
$\aleph_1$ real witnesses for each real. For all reals of a given
initial stage together, a single later stage contains all the
witnesses, since the initial stage has only $\aleph_1$ reals. Repeat
this step along a strictly increasing sequence of length $\omega_1$
and take its supremum $\alpha<\omega_2$. Every real in $M_\alpha$
appears at an earlier step, so its required witnesses are in $M_\alpha$.
Sequences of reals can be treated in the same way by coding them as
single reals.

**Grouping.** Apply this argument to the collection $\mathcal D$ in
the statement, collecting interval witnesses for every old function
and every $\mathcal A\in\mathcal D$. We need a family inside $M_\alpha$
even when $\mathcal A$ itself appears later. Choose a name for each
$\mathcal A$ from the domain of one name for $\mathcal D$. For
each interval witness choose a name supported at an early stage and
a condition in the full generic filter forcing that name to belong to
the chosen family name. Bound both the stage of the name and the
support of the condition when passing to the next stage. In $M_\alpha$
take the values of all such early names whose membership is forced by
some condition in the initial generic filter. The forcing relation for
the full iteration on these names is a ground-model set. This gives a
subfamily of $\mathcal A$ meeting every interval requirement there.

Take $C$ to be the set of strict record values of $r_\alpha$. It is
infinite since one can always restrict a tree to a child exceeding any
prescribed bound at a split. To see why it works for an earlier
subfamily, fix a tree $T$ in $M_\alpha$. For each $n$ there are finitely many
splitting nodes of length at most $n$ with all entries below $n$.
Above each choose a child with value greater than $n$ and extend it to
a splitting node. Take $f(n)$ larger than all entries on these finitely
many extensions. Choose $A$ in the subfamily containing $[n,f(n)]$
for arbitrarily large $n$.

Fix a bound $k$ on the entries of one splitting node. Keep the prefixes
of all splitting nodes whose record values above $k$ belong to $A$.
Each such splitting node still splits infinitely often. Indeed, for
arbitrarily large suitable $n$ the chosen extension starts with a new
value above $n$ and all new records belong to $[n,f(n)]$. This gives
a stronger Miller condition, since any node with two children in the
subtree was already a splitting node and satisfies the same restriction
on records. By density $C$ is almost contained in a
member of each required family.

**Approximation.** Apply the earlier-stage argument to the assignment
$F$, this time choosing $\alpha$ so that every member of $F(a)$ is in
$M_\alpha$ whenever $a$ is. The
[approximation argument](miller-prefix-approximation.md) gives a single
$d$ in $M_{\alpha+1}$ and, for each real $x$ in the final extension,
a sequence $a$ in $M_\alpha$ working for every function $b$ in
$M_\alpha$. This includes all the functions in $F(a)$. $\blacksquare$

It follows that in this model every
[finite product of metrizable Menger spaces](menger-productivity-finite-products.md)
is Menger.
