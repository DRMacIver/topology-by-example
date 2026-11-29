---
name: No sequence of other points converges to $p$
status: lean
lean: TopologyByExample.ArensFort.not_tendsto_basePoint
order: 2
references:
  - {source: steen-seebach-2e, locator: "Example 26"}
---
## Statement

No sequence $x_0, x_1, \dots$ of points of $X \setminus \{p\}$ converges to $p$.

## Proof

Let $x_0, x_1, \dots$ be points of $X \setminus \{p\}$, and suppose that
$x_k \to p$. We derive a contradiction.

*Claim: for every $m$, only finitely many $k$ have $x_k \in C_m$.* The set
$W_m = \{p\} \cup (X \setminus C_m)$ contains $p$, and $C_n \setminus W_m$ is
empty for every $n \ne m$, so $W_m$ is open. Hence $x_k \in W_m$ for all large
$k$. Since $x_k \ne p$, this means $x_k \notin C_m$ for all large $k$.

Let $T = \{x_k : k \in \mathbb{N}\}$ and $V = X \setminus T$. Then $p \in V$,
since no $x_k$ equals $p$, and for every $m$ the set $C_m \setminus V = C_m \cap T$
is finite, by the claim. So $V$ is open. It is therefore a neighbourhood of $p$
that contains no term of the sequence, contradicting $x_k \to p$.
$\blacksquare$
