---
name: 'Without uncountable $Q$-sets, separable completely normal sequential spaces of finite Cantor–Bendixson rank are countable'
kind: implication
hypotheses: [completely-normal, sequential, finite-cantor-bendixson-rank, separable]
conclusion: countable
axioms: ['~uncountable-q-set']
status: lean
lean: TopologyByExample.GammaTowers.countable_of_finiteRank
lean_proof: >-
  @TopologyByExample.GammaTowers.countable_of_finiteRank X t h1 h2 h3 h4 a1
---
## Statement

Assume [every $Q$-set in Cantor space is countable](../axioms/uncountable-q-set.md).
If $X$ is [completely normal](../properties/completely-normal.md),
[sequential](../properties/sequential.md) and
[separable](../properties/separable.md) and has
[finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md),
then $X$ is [countable](../properties/countable.md).

## Proof

Fix a countable dense set $C$. Write $D_n=X^{(n)}$ for the $n$th
Cantor–Bendixson derivative. We show by induction that $X\setminus D_n$
is countable. This holds at $n=0$ since $D_0=X$.

Assume $X\setminus D_n$ is countable. The layer $D_n\setminus D_{n+1}$
is discrete. For each $x$ in this layer choose an open neighbourhood
$U$ meeting $D_n$ only at $x$. An isolated point of $X$ belongs to
$C$ and is the limit of a constant sequence. Otherwise $X\setminus\{x\}$
is not closed, so sequentiality supplies a sequence there converging to
$x$. Its tail lies in $U\setminus\{x\}$, hence outside $D_n$.

Every point in the layer is therefore a limit of a sequence from
the countable set $C\cup(X\setminus D_n)$. The
[$Q$-set coding](completely-normal-sequential-limits-q-set.md)
makes the layer countable, completing the induction. Since some $D_n$
is empty, $X$ is countable. $\blacksquare$
