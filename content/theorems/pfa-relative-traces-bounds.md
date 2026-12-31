---
name: Compact bounds in hereditarily Lindelöf and σ-compact $k$-Menger spaces under PFA
kind: general
concerns:
  properties: [hereditarily-lindelof, sigma-compact, k-menger, compact]
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.bounds_of_cover
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Let $X$ be a
[$k$-Menger](../properties/k-menger.md) space which is either
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
or [σ-compact](../properties/sigma-compact.md).
If every open cover of $X$ has a finite subfamily covering $B\subseteq X$,
some compact subset of $X$ contains $B$.

## Proof

If no compact set contains $B$, the open sets missing some point
of $B$ form a $k$-cover. Indeed the intersection of all open supersets
of a compact set $K$ is compact, since finitely many open sets covering
$K$ cover this intersection too. Choose a point of $B$ missed by each
member of a [countable $k$-subcover](k-menger-implies-k-lindelof.md).
No compact set contains all the chosen points. By the
[escape theorem](bisequential-escape.md), some sequence of distinct
chosen points meets every compact set only finitely often.

Under hereditary Lindelöfness the sequence has a
[convergent subsequence](hereditarily-lindelof-relative-subsequence.md).
Its terms and limit form a compact set. Under σ-compactness we get an
[infinite subsequence in a compact set](sigma-compact-infinite-compact-traces.md)
directly. Either conclusion gives a contradiction. $\blacksquare$
