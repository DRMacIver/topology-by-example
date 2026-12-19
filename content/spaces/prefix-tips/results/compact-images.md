---
name: Compact images in the coloured ladder fan
order: 1
status: lean
lean: TopologyByExample.PrefixTips.compact_image
---
## Statement

Let $q$ be the projection onto the
[coloured ladder fan](../../coloured-ladder-fan/index.md) which fixes
$I$, sends $y_s$ to $p_{|s|}$ and sends $p$ to $p_0$.
For every compact $K$ its image $q(K)$ is compact.

## Proof

First, $K$ contains only finitely many tips. Indeed, every infinite
set of strings contains an infinite
[admissible](../index.md) subset $T$. If infinitely many strings
in the set are prefixes of some $e_a$, take just these. No other
sequence $e_b$ shares infinitely many prefixes with $e_a$. Otherwise
take the whole set. The tips indexed by $T$ form a closed discrete
set. Its complement is open by admissibility, and the union of
$I$ with a single tip isolates that tip within the set. If $K$
contained infinitely many tips, it would therefore contain an
infinite closed discrete subspace, contradicting compactness.

Fix $i$ and write $n=t_i$. Put
$$
B_i=\{a\in A_i\cap K:y_{e_a\upharpoonright n}\notin K\}.
$$
Adjoin to $B_i$ all tips of length $n$ outside $K$. The resulting
set is closed. Its complement misses only finitely many tips. At
every tip of length $n$ in the complement the corresponding portion
of $A_i$ lies wholly in the complement. Each other support meets
$B_i$ in only finitely many points by almost disjointness. Intersecting
this closed set with $K$ gives the compact discrete set $B_i$, which
is therefore finite.

For every open set $V$ of the coloured ladder fan,
$W=q^{-1}(V)\cup K^{\mathsf c}$ is open. Indeed, $W$ misses only
finitely many tips. For a support $A_i$ of colour $n$, if $p_n\in V$
then $W$ misses at most finitely many points of $A_i$. If $p_n\notin V$,
any tip of length $n$ in $W$ lies outside $K$. Hence all points of the
corresponding portion of $A_i$ missed by $W$ lie in $B_i$.

Thus $q$ is continuous on $K$, and its image is compact.
$\blacksquare$
