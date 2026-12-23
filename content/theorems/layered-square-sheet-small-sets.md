---
name: Countable subsets of layered square sheets
kind: transfer
operator: layered-square-sheet
clauses:
  - [result.anticompact]
  - [~result.separable]
  - [~result.countable-tightness]
  - [~result.semiregular]
  - [~result.countably-paracompact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.Sheet.anticompactSpace
lean_proof: "⟨TopologyByExample.Sheet.anticompactSpace (X := X) (P := unitInterval × unitInterval) (b := true), TopologyByExample.Sheet.not_separableSpace (X := X) (P := unitInterval × unitInterval) (b := true), TopologyByExample.Sheet.not_countablyTightSpace (X := X) (P := unitInterval × unitInterval) (b := true), TopologyByExample.Sheet.not_semiregularSpace (X := X) (P := unitInterval × unitInterval) (b := true), TopologyByExample.Sheet.not_countablyParacompactSpace (X := X) (P := unitInterval × unitInterval) (b := true)⟩"
---
## Statement

Let $X$ be a nonempty space. The [layered square sheet](../operators/layered-square-sheet.md) $\Sigma_Q^{\ast}(X)$ is [anticompact](../properties/anticompact.md). It is neither [separable](../properties/separable.md) nor [countably tight](../properties/countable-tightness.md) nor [semiregular](../properties/semiregular.md) nor [countably paracompact](../properties/countably-paracompact.md).

## Proof

All countable subsets of $\Sigma_Q^{\ast}(X)$ are in $\mathcal J$, so they are closed and discrete. An infinite compact set would contain an infinite closed discrete subset, which is impossible. So all compact sets are finite. A countable set is closed, and it is not the whole space by the first fact in the [description of the space](../operators/layered-square-sheet.md). So $\Sigma_Q^{\ast}(X)$ is not separable. The same fact shows that no point $z$ is isolated, so $z$ is in the closure of the complement of $\{z\}$. It is not in the closure of a countable subset of this complement, as such a set is closed. So $\Sigma_Q^{\ast}(X)$ is not countably tight.

Let $x\in X$, and let $q_0,q_1,\dots$ be distinct points of $Q$ such that $\{q_m:m\ge n\}$ is dense in $Q$ for every $n$. Such a sequence exists, because $Q$ is second countable and has no isolated point. Put $F_n=\{(x,q_m):m\ge n\}$. The sets $F_n$ are closed in $\Sigma_Q^{\ast}(X)$, they are decreasing, and their intersection is empty.

Let $p$ be a point of $Q$ that is not one of the $q_m$. The complement $W$ of $F_0$ in $\Sigma_Q^{\ast}(X)$ is an open neighbourhood of $(x,p)$. If $\Sigma_Q^{\ast}(X)$ were semiregular, then $W$ would contain an open neighbourhood $G$ of $(x,p)$ that is the interior of its closure. By the third fact, the closure of $G$ is its closure in the product, and $G$ is the interior of this set in the product. So $G$ would be open in the product and contain some $(x,q_m)$, a contradiction.

If $\Sigma_Q^{\ast}(X)$ were countably paracompact, there would be [open sets $G_n\supseteq F_n$ whose closures have empty intersection](countably-paracompact-decreasing-closed-sets.md). But the closure of $G_n$ in $\Sigma_Q^{\ast}(X)$ is its closure in the product, and this contains $\{x\}\times Q$ for every $n$. $\blacksquare$
