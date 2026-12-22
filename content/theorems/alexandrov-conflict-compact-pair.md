---
name: Compactness from a pair of closed points and a trivial stabilizer
kind: implication
hypotheses: [alexandrov, dim-at-most-one, extremally-disconnected, ~collectionwise-hausdorff, ~nontrivial-point-stabilizers, ~homeomorphism-fixed-point-property]
conclusion: compact
status: lean
lean: TopologyByExample.PointStabilizers.compact_of_conflict_pair
---
## Statement

Let $X$ be an [extremally disconnected](../properties/extremally-disconnected.md)
[Alexandrov space](../properties/alexandrov.md) of
[dimension at most one](../properties/dim-at-most-one.md) that fails to be
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
If some point has [trivial stabilizer](../properties/nontrivial-point-stabilizers.md)
and some homeomorphism has no fixed point, then $X$ is compact.

## Proof

Write $u\le v$ if $v\in\overline{\{u\}}$, and let $V_v$ be the
least open neighbourhood of $v$. In a closed discrete set whose
points admit no disjoint open neighbourhoods, choose distinct $b,c$
with $x\in V_b\cap V_c$. Both singletons are closed.

The set $K=\overline{V_x}$ is clopen and contains $b,c$.
For $y\in K$, choose $z\in V_y\cap V_x$. Then $z\le b,c,y$.
If $y$ lies in neither $V_b$ nor $V_c$, the three closed sets
$\{b\},\{c\},\overline{\{y\}}$ are pairwise disjoint. Their
pairwise unions have complements forming a three-set open cover.
Each of $b,c,y$ belongs to only one cover member, a different
one in each case. Every open shrinking still has $z$ in all three
members, contrary to the dimension bound. Hence two members of
any open cover of $K$, chosen at $b,c$, suffice.

Let $p$ have trivial stabilizer and let $f$ be a fixed-point-free
homeomorphism. Any nonempty clopen set $U$ missing $p$ meets
each orbit [at most once](trivial-stabilizer-clopen-orbit-intersection.md).
Thus $U$ and $f[U]$ are disjoint. Swapping them by $f$ and $f^{-1}$
while fixing the complement must move $p$, so $f^{-1}(p)\in U$.
Consequently one of $K,f[K]$ contains $p$. Call it $L$.
The complement of $L\cup f^{-1}[L]$ is clopen and misses both
$p$ and $f^{-1}(p)$, so is empty. Both sets in the union are
compact. $\blacksquare$
