---
name: Layered Cantor sheets are totally disconnected
kind: transfer
operator: layered-cantor-sheet
clauses:
  - [~result.connected]
  - [~result.locally-connected]
  - [result.totally-disconnected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.Sheet.totallyDisconnectedSpace_true
lean_proof: "⟨TopologyByExample.Sheet.not_preconnectedSpace (X := X) (P := ℕ → Bool) (b := true), TopologyByExample.Sheet.not_locallyConnectedSpace (X := X) (P := ℕ → Bool) (b := true), TopologyByExample.Sheet.totallyDisconnectedSpace_true (X := X) (P := ℕ → Bool)⟩"
---
## Statement

The [layered Cantor sheet](../operators/layered-cantor-sheet.md) $\Sigma_C^{\ast}(X)$ over a nonempty space $X$ is [totally disconnected](../properties/totally-disconnected.md). It is neither [connected](../properties/connected.md) nor [locally connected](../properties/locally-connected.md).

## Proof

The projection of $\Sigma_C^{\ast}(X)$ to $C$ is continuous, and $C$ is totally disconnected. So every connected subset of $\Sigma_C^{\ast}(X)$ is contained in a set $X\times\{c\}$. In particular, $\Sigma_C^{\ast}(X)$ is not connected.

Suppose that $\Sigma_C^{\ast}(X)$ is locally connected. Then a point $z=(x,c)$ has an open neighbourhood $W\subseteq X\times\{c\}$. It contains a neighbourhood $U\setminus E$ of $z$ with $U$ open in the product and $E\in\mathcal J$. By the first fact in the [description of the space](../operators/layered-cantor-sheet.md), applied to the set $E\cup\{z\}$, there is a point $c'$ with $(x,c')\in U\setminus(E\cup\{z\})$. This point is in $W$, so $c'=c$, a contradiction.

All points of $X\times\{c\}$ have the level $\ell(c)$, so this set is in $\mathcal J$, and it is discrete. So every connected subset of $\Sigma_C^{\ast}(X)$ has at most one point. $\blacksquare$
