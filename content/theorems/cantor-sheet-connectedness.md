---
name: Connected subsets of Cantor sheets
kind: transfer
operator: cantor-sheet
clauses:
  - [~result.connected]
  - [~result.locally-connected]
  - [~arg1.totally-disconnected, result.totally-disconnected]
  - [~arg1.completely-regular, ~arg1.t1, arg1.totally-disconnected, ~result.has-countable-dispersion-set]
  - [~arg1.t2, arg1.totally-path-disconnected, ~result.has-countable-dispersion-set]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.Sheet.not_hasCountableDispersionSet_of
lean_proof: "⟨TopologyByExample.Sheet.not_preconnectedSpace (X := X) (P := ℕ → Bool) (b := false), TopologyByExample.Sheet.not_locallyConnectedSpace (X := X) (P := ℕ → Bool) (b := false), fun h ↦ by let := h; exact TopologyByExample.Sheet.totallyDisconnectedSpace (P := ℕ → Bool) (b := false), fun h h1 hr ↦ Classical.byContradiction fun ht ↦ by let := h; let := h1; let : T35Space X := {}; exact TopologyByExample.Sheet.not_hasCountableDispersionSet_of_completelyRegular (P := ℕ → Bool) ht hr, fun h hr ↦ Classical.byContradiction fun ht ↦ by let := h; exact TopologyByExample.Sheet.not_hasCountableDispersionSet_of_path (P := ℕ → Bool) ht hr⟩"
---
## Statement

The [Cantor sheet](../operators/cantor-sheet.md) $\Sigma_C(X)$ over a nonempty space $X$ is neither [connected](../properties/connected.md) nor [locally connected](../properties/locally-connected.md). If $X$ is [totally disconnected](../properties/totally-disconnected.md), then so is $\Sigma_C(X)$. If $X$ is a [completely regular](../properties/completely-regular.md) [T₁](../properties/t1.md) space that is not totally disconnected, or a [Hausdorff](../properties/t2.md) space that is not [totally path disconnected](../properties/totally-path-disconnected.md), then $\Sigma_C(X)$ has no [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

The projection of $\Sigma_C(X)$ to $C$ is continuous, and $C$ is totally disconnected. So every connected subset of $\Sigma_C(X)$ is contained in a set $X\times\{c\}$. In particular, $\Sigma_C(X)$ is not connected.

Suppose that $\Sigma_C(X)$ is locally connected. Then a point $z=(x,c)$ has an open neighbourhood $W\subseteq X\times\{c\}$. It contains a neighbourhood $U\setminus E$ of $z$ with $U$ open in the product and $E\in\mathcal J$. By the first fact in the [description of the space](../operators/cantor-sheet.md), applied to the set $E\cup\{z\}$, there is a point $c'$ with $(x,c')\in U\setminus(E\cup\{z\})$. This point is in $W$, so $c'=c$, a contradiction.

If $X$ is totally disconnected, then a connected subset of $\Sigma_C(X)$ has at most one point, because its projections to $X$ and to $C$ are connected.

Suppose now that $X$ contains a connected set $K$ with more than one point that is completely regular and T₁ as a subspace. This is so under both further assumptions on $X$. In the first case, every subspace of $X$ is completely regular and T₁. In the second case, take the image of a path that is not constant. It is a compact Hausdorff space.

*Every nonempty relatively open subset $V$ of $K$ is uncountable.* Let $x\in V$, and let $y\in K$ be a point different from $x$. There is a continuous function $g:K\to[0,1]$ with $g(x)=0$ that takes the value $1$ at $y$ and on $K\setminus V$. Since $K$ is connected, $g$ takes all values in $(0,1)$, and it takes them in $V$.

Let $D$ be a countable subset of $\Sigma_C(X)$. There is a $c\in C$ such that $D$ is disjoint from $X\times\{c\}$. The set $K\times\{c\}$ is connected in the product, and no nonempty relatively open subset of it is countable. By the fifth fact in the description it is connected in $\Sigma_C(X)$. So the complement of $D$ is not totally disconnected. $\blacksquare$
