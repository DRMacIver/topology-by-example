---
name: Finite blade fans are neither semiregular nor countably paracompact
kind: transfer
operator: finite-blade-fan
clauses:
  - [~result.semiregular]
  - [~result.countably-paracompact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.BladeFan.not_semiregular
lean_proof: "⟨TopologyByExample.BladeFan.not_semiregular (X := X) (k := none), TopologyByExample.BladeFan.not_countablyParacompact (X := X) (k := none)⟩"
---
## Statement

Let $X$ be a nonempty space. The [finite blade fan](../operators/finite-blade-fan.md) $\Phi_{0}(X)$ is neither [semiregular](../properties/semiregular.md) nor [countably paracompact](../properties/countably-paracompact.md).

## Proof

Let $y\in X\times C$ and put $q_n=(y,1-\tfrac1{n+2})$ for $n\in\mathbb N$. The set $F_n=\{q_m:m\ge n\}$ is in $\mathcal J$, so it is closed in $\Phi_{0}(X)$. In $K$ the point $z=(y,1)$ is in the closure of every $F_n$.

The complement $W$ of $F_0$ is an open neighbourhood of $z$ in $\Phi_{0}(X)$. If $\Phi_{0}(X)$ were semiregular, then $W$ would contain an open neighbourhood $G$ of $z$ that is the interior of its closure. By the third fact in the [description of the fan](../operators/finite-blade-fan.md), the closure of $G$ is its closure in $K$, and $G$ is the interior of this set in $K$. So $G$ would be open in $K$ and contain some $q_m$, a contradiction.

The sets $F_n$ are decreasing and have empty intersection. If $\Phi_{0}(X)$ were countably paracompact, there would be [open sets $G_n\supseteq F_n$ whose closures have empty intersection](countably-paracompact-decreasing-closed-sets.md). But the closure of $G_n$ in $\Phi_{0}(X)$ is its closure in $K$, and this contains $z$ for every $n$. $\blacksquare$
