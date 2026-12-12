# Compact countable deletions on arbitrary connected subsets

This informal argument strengthens the [two-centre conclusion](two-core-centres.md)
using the compact separator lemmas. It does not assume a bound on
the number of disjoint dispersion sets. The deduction here has not
been formalized in Lean.

Let $X$ be a nontrivial Polish biconnected space without a dispersion
point, with disjoint closed countable dispersion sets $A,B$. Suppose
no closed subcandidate admits the separator test on either inherited
core. That is, for either core and any embedding of its trace in
Cantor space, some closed separator in that trace has countable
image closure.

**Claim.** For every nondegenerate connected $C\subseteq X$ without
a dispersion point and every countable compact $K\subseteq X$,
$C\setminus K$ is connected, nondegenerate and without a dispersion
point. In particular after deleting the at most two centres the
conclusion holds for every nondegenerate connected subset. Here
$K$ can still be compact in the original space, even if its trace
is no longer compact after the punctures.

## A single point restores connectedness

Here is the key fact without the separator-test hypothesis.
Suppose $W$ is a nontrivial metrizable biconnected space without
a dispersion point and $L$ a compact countable dispersion set in
$W$. Then there is a point $p\in L$ such that
$$
(W\setminus L)\cup\{p\}
$$
is dense and connected with dispersion point $p$. Moreover $p$
is the **only** point of $W$ that disperses any nondegenerate
connected subset of $W$.

The [common point lemma](../../../lean/TopologyByExample/Wip/Conj5CompactSeparatorReductionPoint.lean)
in $W$ gives a point $p\in L$ belonging to every compact countable
dispersion set of $W$. Every neighbourhood of $p$ contains such a
set inside $L$. Indeed take a clopen neighbourhood of $p$ in $L$
inside it by cutting at a radius missed by all distances from $p$
in $L$. By the [compact partition lemma](../../../lean/TopologyByExample/Wip/Conj5CompactSeparatorReductionCompact.lean)
one of the two pieces disperses $W$, and it must contain $p$.

In particular $p$ lies in the closure of every nondegenerate
connected subset of $W$, since each such set meets every dispersion
set. Put $T=W\setminus L$, dense since every nonempty open part of
$W$ is uncountable by considering distances from one of its points.
For any nonempty clopen $H$ of $T$, its closure in $W$ cannot be
totally disconnected. Otherwise its compact countable part in $L$
would miss a nonempty clopen of the closure by the
[compact countable transversal theorem](../../../lean/TopologyByExample/Wip/Conj5CompactCountableTransversal.lean).
That clopen would be contained in $H$ and clopen in $W$, impossible.
Thus $p$ belongs to the closure of $H$. This proves connectedness
after restoring $p$, since any separation would give a nonempty
clopen of $T$ not accumulating at $p$.

If some $q\ne p$ dispersed a nondegenerate connected subset $C$,
then each nonempty clopen of $C\setminus\{q\}$ would be connected
with $q$ restored, and would therefore accumulate at $p$. Split
$C\setminus\{q\}$ into three nonempty clopens by total
disconnectedness and crowdedness. Choose two missing $p$.
Restoring $p$ to one and $q$ to the other gives disjoint
nondegenerate connected sets, a contradiction. Indeed the first
restoration is connected because every nonempty subclopen of
the first piece accumulates at $p$.

## Restoring missing compact points

For the asserted $C,K$, take $Z=\overline C^{\,X}$ and
$$
W=C\cup(K\cap Z).
$$
Both spaces are connected since $C$ is dense in them, and neither
has a dispersion point since deleting any point leaves a nondegenerate
connected subset of $C$. Thus $Z$ is a closed candidate. If
$C\setminus K$ were disconnected, then $K\cap Z$ would be a compact
countable separator of $W$, since its complement there is exactly
$C\setminus K$. By the [compact separator lemma](../../../lean/TopologyByExample/Wip/Conj5CompactSeparatorReductionCompact.lean)
it disperses $W$. The lemma needs only metrizability here, so
$W$ need not be Polish.

Restoring just the point $p$ found above to $C\setminus K$ now
gives a dense connected subspace of $Z$ with dispersion point $p$.
The [dense subspace test](two-core-dense-point.md) applies to
whichever inherited core misses $p$, contradicting the hypothesis.

Finally $C$ is uncountable, and adjoining any one further point to
$K$ preserves compactness and countability. This gives the full claim.
In particular no countable compact subset of $X$ can contain the
intersection of two such connected sets, by deleting it from one
of them and applying biconnectedness. This still allows intersections
escaping all compact countable sets, and does not resolve existence.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
