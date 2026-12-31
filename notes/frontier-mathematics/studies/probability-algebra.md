# Probability algebras and the Rothberger property

[Longer arguments](README.md) · [Earlier notes on E110](../arguments/selection.md#e110)

**Conditional on CH.** A countable subfamily realises a join in the probability algebra, while partitions of small measure obstruct single selections.

**Required**  [Countable extent](../../../content/properties/countable-extent.md) · [Extremally disconnected](../../../content/properties/extremally-disconnected.md) · [Hereditarily paracompact](../../../content/properties/hereditarily-paracompact.md) · [Hausdorff](../../../content/properties/t2.md)

**Excluded**  [Rothberger](../../../content/properties/rothberger.md)

## Review of the argument

The key points check out under CH. A countable subfamily suffices to realise any join in the probability algebra. This lets the recursion handle dense open sets. The small-measure partitions leave a positive-measure complement for every selection, and density ensures that complement meets the chosen space. I have not separately audited the supplementary ZFC reduction.

## Working argument

#### A positive answer under CH

Assume the continuum hypothesis. Let $B$ be the Boolean algebra of Lebesgue measurable subsets of $[0,1)$ modulo null sets, with probability measure $m$. Let $K$ be its Stone space, and write $[b]$ for the basic clopen of ultrafilters containing $b$. Distinct points are separated by complementary clopens. Every nonzero element belongs to some ultrafilter.

Every family $A\subset B$ has a join given by the join of a countable subfamily. Indeed, take a sequence of finite subfamilies whose union measures approach the supremum of all finite union measures. The measurable union of their members represents an upper bound, since any member of $A$ adding positive measure would contradict that supremum by continuity from below. It is the least upper bound by countable additivity. Thus
$$
\overline{\bigcup_{a\in A}[a]}=[\bigvee A].
$$
Indeed, every basic open meeting the right side meets some $[a]$, since an element disjoint from all $a$ is disjoint from their join. In particular $K$ is extremally disconnected.

There are at most continuum many countable families in $B$, since every measurable set agrees modulo null sets with a Borel set. Enumerate all dense open sets of the form $\bigcup_{a\in A}[a]$ with $A$ countable as $(G_\xi)_{\xi<\omega_1}$, allowing repetitions. Enumerate the nonempty basic clopens as $(V_\xi)_{\xi<\omega_1}$. Choose
$$
x_\alpha\in V_\alpha\cap\bigcap_{\xi\le\alpha}G_\xi.
$$
This is possible by the Baire theorem for compact Hausdorff spaces, or by nesting nonempty basic clopens inside the successive dense opens and extending the resulting filter. Put $X=\{x_\alpha:\alpha<\omega_1\}$. It is dense in $K$. Each nowhere dense subset of $K$ meets $X$ in at most countably many points. Indeed its closed complement after taking closure is dense open, so the basic clopens therein have join one and a countable subfamily with the same join. Their union is some $G_\xi$, missed by at most countably many chosen points.

The dense subspace $X$ is Hausdorff and extremally disconnected, since for open $U\subseteq K$ the closure in $X$ of $U\cap X$ is $X\cap\overline U$. For any subspace $Y\subseteq X$, lift an open cover to opens in $K$ and let $U$ be their union. A countable subfamily has union $W$ dense in $U$, by the countable join argument applied to basic clopens subordinate to the lifted cover. Then $U\setminus W$ is contained in the nowhere dense boundary of $W$, so only countably many points of $Y$ remain to cover. Thus every subspace is Lindelöf. In particular every discrete subspace is countable. Every subspace also has a clopen base, so each open cover admits a countable clopen refinement covering the subspace. Subtracting the preceding finitely many clopens from each in turn gives a disjoint open refinement, locally finite because it covers. This proves hereditary paracompactness.

For $n\ge0$, cover $X$ by the traces of the basic clopens corresponding to the partition into $2^{n+2}$ equal half-open intervals. For any selection, the join of the selected elements has measure at most $\sum_{n\ge0}2^{-n-2}=1/2$. The complementary nonempty basic clopen meets $X$ by density and misses every selection member. Thus $X$ fails Rothberger.

The argument uses CH to keep every initial segment of the enumeration countable. It does not settle unconditional existence.

#### A ZFC reduction

In fact every candidate is hereditarily Lindelöf. First $X$ is Lindelöf, since any locally finite open refinement with uncountably many nonempty members would give an uncountable closed discrete set by choosing one point from each (local finiteness bounds repetitions and makes the selected set locally finite).

Suppose there is an uncountable discrete subset $D$ of size $\aleph_1$. The closed subspace $Z=\overline D$ is again hereditarily paracompact and Lindelöf. It is extremally disconnected because any two disjoint subsets of $D$ have disjoint closures in $X$. To see this, $D$ is closed discrete in $X\setminus(\overline D\setminus D)$, a normal open subspace by hereditary paracompactness and Hausdorffness. Separate the two subsets there by disjoint open sets and apply extremal disconnectedness of $X$. Thus each subset $A$ of $D$ has clopen closure in $Z$, denoted $A^*$, and these closures preserve finite Boolean operations by density.

Let $O$ be the union of $A^*$ for countable $A\subset D$. By paracompactness take a locally finite open refinement in $O$ of this cover. Its members meet $D$ countably. Recursively choose $\omega_1$ points of $D$, at each step excluding all refinement members containing any previously chosen point. Only countably many points are excluded at each step. The selected set $E$ is closed discrete in $O$, since each refinement member contains at most one selected point. Hence $E^*\cap O=E$.

There are $\aleph_2$ subsets of $E$ of size $\aleph_1$ with pairwise countable intersections. Identify $E$ with $\omega_1\times\omega_1$ and recursively take graphs of functions. At each stage list previous functions using at most $\omega_1$ indices, and at coordinate $\alpha$ avoid the values of those indexed below $\alpha$. For each such graph $A$, the open set $A^*\setminus E$ in $E^*\setminus E$ is nonempty by countable extent, and these sets are pairwise disjoint since intersections of graphs are countable. Choose one point from each, obtaining a discrete subset $P$ of size $\aleph_2$ in $Z$. As before it is closed discrete in the open subspace $Z\setminus(\overline P\setminus P)$. A locally finite open refinement of the cover by neighborhoods meeting $P$ in at most one point needs at least $\aleph_2$ nonempty members. This is impossible since $D$ is dense of size $\aleph_1$ and each of its points belongs to only finitely many members.

Thus every discrete subset is countable. Any open subspace is paracompact and therefore Lindelöf by the first argument. Every cover of an arbitrary subspace lifts to a cover of an open subspace, giving the claim.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
