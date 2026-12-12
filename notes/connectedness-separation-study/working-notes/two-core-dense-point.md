# What one dense connected subspace with a dispersion point forces

This informal argument strengthens the
[persistent point analysis](two-core-persistent-point.md).
It has not been formalized in Lean.

Let $X$ be a nontrivial Polish biconnected space without a dispersion
point. Suppose some dense connected subspace $M$ has dispersion
point $p$. We do not assume $M$ is Polish or that its complement
is countable. Put $Y=X\setminus\{p\}$.

**Claim.** For every countable $D\subseteq Y$ there is a topological
embedding $f:D\to 2^{\mathbb N}$ such that
$$
X\setminus(S\cup K)\text{ is connected}
$$
whenever $S\subseteq D$ has countable image closure and $K$ is
any compact countable subset of $Y$. In particular $D$ need not be
a dispersion set, closed, or disjoint from $M$. The same labelling
works for all $K$, even when $K$ meets $S$.

## Two closed sets in the puncture

Put $T=M\setminus\{p\}$. Every nonempty clopen $H$ of $T$
gives a connected $H\cup\{p\}$, since any clopen side missing
$p$ would be clopen in $M$. In particular every such $H$
accumulates at $p$.

Partition the totally disconnected space $T$ into two nonempty
clopens $H_0,H_1$. Their closures $F_i$ in $Y$ cover $Y$ by
density. Each is totally disconnected by biconnectedness, since
it misses $H_{1-i}\cup\{p\}$. Every nonempty relative clopen of
$F_i$ accumulates at $p$, by intersecting it with $H_i$. Moreover
$F_i$ is a crowded Polish space. Indeed $H_i$ is open in the
nontrivial connected space $M$, hence has no isolated points,
and is dense in $F_i$. The two closed sets may overlap outside
$T$.

On each $F_i$ use the [binary tree test](two-core-boundary-orders.md#testing-small-boundaries-against-a-totally-disconnected-space)
retaining the nodes meeting $D$. The resulting bits can all be
taken continuous on $D$, since children are closed in $Y$ and
their two traces on $D$ can be separated by a distance ratio with
threshold omitted on $D$. Include these bits and indicators of a
countable clopen base of $D$ in $f$.

## Lifting a clopen after the deletion

Fix $S,K$ as above and a nonempty clopen $W$ of $Y\setminus(S\cup K)$.
Choose $F=F_i$ meeting $W$ and put
$$
L=\overline{W\cap F}^{\,F}.
$$
Every nonempty clopen of $L$ is uncountable. Indeed it meets
$W\cap F$ in a nonempty relatively open part of $F\setminus(S\cup K)$.
Every nonempty open part of $F$ is uncountable by crowdedness and
the Baire theorem.

The [compact countable transversal theorem](../../../lean/TopologyByExample/Wip/Conj5CompactCountableTransversal.lean)
in $L$ gives a nonempty clopen $L'$ of $L$ missing $K$, since
$L\cap K$ is compact countable and $L$ is uncountable. Now $S$
cannot meet every nonempty clopen of $L'$ by the tree test on
$F$, since its labels have countable closure. Thus there is a
nonempty clopen $Q$ of $L$ missing both deleted sets.

By relative closedness of $W$, we have $Q\subseteq W$. Also
$Q$ is clopen in $F$. It is closed there, and each point of
$W\cap F$ is interior to $L$ in $F$ by relative openness and
density of $F\setminus(S\cup K)$ in $F$. Consequently $W$
contains a nonempty clopen of $T$, namely $Q\cap H_i$, and
accumulates at $p$. A separation after restoring $p$ would give
a clopen $W$ not accumulating there, proving the claim.

## A second point

If two distinct points $p,q$ arise from possibly different dense
connected subspaces, combine the embeddings for any countable
$D$ missing both. Then deleting any thin $S\subseteq D$ leaves
a candidate. Indeed deletion leaves a connected space, and any
one further point can be removed by using the claim for whichever
of $p,q$ survives. The space is Polish by countability of $S$.

Conversely, suppose we are in the exceptional outcome of the
[persistent point argument](two-core-persistent-point.md), with
point $p$ and core $A$. The point $p$ occurs on a dense connected
subspace since it occurs after a countable deletion. It is the
**only** point occurring on any dense connected subspace as a
dispersion point. Indeed, given a second such $q$, use the claim
with $D=A\setminus\{q\}$ and point $q$. Apply the
[extension argument](two-core-persistent-point.md#avoiding-compact-sets-and-extending-tests)
with $J=A\cap\{q\}$ and the resulting labelling of $D$. It
gives a closed separator $L\subseteq D$ of $X\setminus\{p\}$
thin for this labelling. But the claim with $S=L$ and $K=\{p\}$
makes $X\setminus(L\cup\{p\})$ connected, a contradiction.

Finally, if the separator alternative of the [grid argument](two-core-grid.md)
fails for two disjoint closed countable dispersion sets, $X$ has
**no** dense connected subspace with a dispersion point. Either
core missing that point would already provide the alternative in
$X$ by the claim. These restrictions leave the existence question
unresolved.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
