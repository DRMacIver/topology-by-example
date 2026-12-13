---
name: A countable power is biconnected iff the space has at most one point
kind: transfer
operator: countable-power
clauses:
  - [~result.biconnected, arg1.subsingleton]
  - [result.biconnected, ~arg1.subsingleton]
status: lean
lean: TopologyByExample.CorePowerTransfers.biconnectedSpace_pi_nat_iff
lean_proof: '⟨TopologyByExample.CorePowerTransfers.biconnectedSpace_pi_nat_iff.1, TopologyByExample.CorePowerTransfers.biconnectedSpace_pi_nat_iff.2⟩'
---
## Statement

The countable power $X^{\mathbb{N}}$ is [biconnected](../properties/biconnected.md) if and only if $X$ has [at most one point](../properties/subsingleton.md).

## Proof

*If $X$ has at most one point.* Then $X^{\mathbb{N}}$ also has at most one point, so it is connected and every subset has at most one point; hence it is biconnected.

*If $X^{\mathbb{N}}$ is biconnected.* Suppose for contradiction that $X$ has two distinct points $a$ and $b$. Since $X^{\mathbb{N}}$ is connected, $X$ is connected, by the theorem that [a countable power is connected iff the space is](countable-power-connected.md).

We first show that for any point $p \in X^{\mathbb{N}}$, the complement $X^{\mathbb{N}} \setminus \{p\}$ is connected. Choose $c \in X^{\mathbb{N}}$ with $c_n \ne p_n$ for every $n \in \mathbb{N}$. For each $k \in \mathbb{N}$ and $x \in X$ with $x \ne p_k$, the slice $\{g \in X^{\mathbb{N}} : g_k = x\}$ is a continuous image of the connected space $X^{\mathbb{N}}$ and avoids $p$, so it is connected and lies in $X^{\mathbb{N}} \setminus \{p\}$. For any $f \in X^{\mathbb{N}} \setminus \{p\}$, pick $k$ with $f_k \ne p_k$ and set $m = k + 1$. The slice $\{g : g_k = f_k\}$ and the slice $\{g : g_m = c_m\}$ both lie in $X^{\mathbb{N}} \setminus \{p\}$ and meet at the sequence obtained from $c$ by replacing $c_k$ with $f_k$. Hence their union is a connected subset of $X^{\mathbb{N}} \setminus \{p\}$ containing both $c$ and $f$. Since $X^{\mathbb{N}} \setminus \{p\}$ is the union of these connected subsets, all containing $c$, it is connected.

Now identify $X^{\mathbb{N}}$ with $X \times X^{\mathbb{N}}$ by separating the zeroth coordinate, and let $p = (a, a, \dots) \in X^{\mathbb{N}}$. Set
$$S = \{a\} \times (X^{\mathbb{N}} \setminus \{p\}), \qquad T = (X \times \{p\}) \cup ((X \setminus \{a\}) \times X^{\mathbb{N}}).$$
Then $S$ and $T$ are disjoint and cover $X \times X^{\mathbb{N}}$. The set $S$ is connected because $X^{\mathbb{N}} \setminus \{p\}$ is connected, and it has at least two points: $(a, (b, b, \dots))$ and $(a, (a, b, b, \dots))$. For each $x \in X \setminus \{a\}$, the connected set $(X \times \{p\}) \cup (\{x\} \times X^{\mathbb{N}})$ contains $(a, p)$, so their union $T$ is connected; it contains the distinct points $(a, p)$ and $(b, p)$. This partition contradicts biconnectedness of $X^{\mathbb{N}}$. $\blacksquare$
