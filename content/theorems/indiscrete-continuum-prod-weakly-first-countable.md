---
name: Continuum indiscrete product of a sequential space of size at most $\mathfrak{c}$ is weakly first countable
kind: transfer
operator: indiscrete-continuum-prod
clauses:
  - [~arg1.sequential, ~arg1.cardinality-at-most-c, result.weakly-first-countable]
status: lean
lean: TopologyByExample.IndiscreteContinuumProd.weak_of_sequential
lean_proof: "fun h1 h2 ↦ let _ := h1; TopologyByExample.IndiscreteContinuumProd.weak_of_sequential h2"
---
## Statement

If $X$ is [sequential](../properties/sequential.md) and has
[cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md), then
its [continuum indiscrete product](../operators/indiscrete-continuum-prod.md)
$X \times I_{\mathfrak{c}}$ is
[weakly first countable](../properties/weakly-first-countable.md).

## Proof

Because $|X| \le \mathfrak{c}$, the set $X^{\mathbb{N}}$ of all sequences in $X$ has
cardinality at most $\mathfrak{c}^{\aleph_0} = \mathfrak{c} = |I_{\mathfrak{c}}|$.
Choose a surjection $\varphi \colon I_{\mathfrak{c}} \to X^{\mathbb{N}}$. At each point
$(x, i) \in X \times I_{\mathfrak{c}}$, define the decreasing sequence of weak-base sets
$$B_n(x, i) = (\{x\} \cup \{\varphi(i)(m) : m \ge n\}) \times I_{\mathfrak{c}}$$
if $\varphi(i) \to x$ in $X$, and $B_n(x, i) = \{x\} \times I_{\mathfrak{c}}$ otherwise.

Every open set in $X \times I_{\mathfrak{c}}$ has the form $V \times I_{\mathfrak{c}}$
with $V \subseteq X$ open, and therefore contains a tail $B_n(x, i)$ around each of its
points. Conversely, if $U \subseteq X \times I_{\mathfrak{c}}$ contains some $B_n(x, i)$
for every $(x, i) \in U$, then $U$ is saturated ($U = V \times I_{\mathfrak{c}}$) because
$\{x\} \times I_{\mathfrak{c}} \subseteq B_n(x, i)$. Moreover, $X \setminus V$ is
sequentially closed: if a sequence $s$ in $X \setminus V$ converged to $x \in V$, picking
$i \in I_{\mathfrak{c}}$ with $\varphi(i) = s$ gives $B_n(x, i) \subseteq U$ for some $n$,
forcing $s(n) \in V$, a contradiction. Since $X$ is sequential, $V$ is open in $X$ and
hence $U$ is open in $X \times I_{\mathfrak{c}}$. $\blacksquare$
