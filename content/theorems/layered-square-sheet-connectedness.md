---
name: Connectedness of layered square sheets
kind: transfer
operator: layered-square-sheet
clauses:
  - [~arg1.connected, result.connected]
  - [~result.connected, arg1.connected]
  - [~arg1.locally-connected, result.locally-connected]
  - [~result.locally-connected, arg1.locally-connected]
  - [~result.strongly-connected]
  - [~result.has-countable-dispersion-set]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.Sheet.locallyConnectedSpace_iff
lean_proof: "⟨(TopologyByExample.Sheet.connectedSpace_iff (X := X) (b := true)).2, (TopologyByExample.Sheet.connectedSpace_iff (X := X) (b := true)).1, (TopologyByExample.Sheet.locallyConnectedSpace_iff (X := X) (b := true)).2, (TopologyByExample.Sheet.locallyConnectedSpace_iff (X := X) (b := true)).1, TopologyByExample.Sheet.not_stronglyConnectedSpace_square (X := X) (b := true), TopologyByExample.Sheet.not_hasCountableDispersionSet_square (X := X) (b := true)⟩"
---
## Statement

Let $X$ be a nonempty space. The [layered square sheet](../operators/layered-square-sheet.md) $\Sigma_Q^{\ast}(X)$ is [connected](../properties/connected.md) if and only if $X$ is, and it is [locally connected](../properties/locally-connected.md) if and only if $X$ is. It is never [strongly connected](../properties/strongly-connected.md), and it has no [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

By the facts in the [description of the space](../operators/layered-square-sheet.md), $\Sigma_Q^{\ast}(X)$ has the same clopen sets as $X\times Q$. So it is connected if and only if the product is, and since $Q$ is connected, [the product is connected if and only if $X$ is](product-connected.md). The function $(x,s,t)\mapsto s$ is continuous and not constant, so $\Sigma_Q^{\ast}(X)$ is not strongly connected.

Let $D$ be a countable subset of $\Sigma_Q^{\ast}(X)$, and let $x\in X$. There is an $s\in[0,1]$ such that $D$ contains no point $(x,s,t)$. The segment $A=\{(x,s)\}\times[0,1]$ is connected in the product. A nonempty relatively open subset of $A$ contains, for every $n\ge\ell(s)$, uncountably many points $(x,s,t)$ with $\ell(t)=n$, and these have level $n$. So it is not in $\mathcal J$. By the fifth fact, $A$ is connected in $\Sigma_Q^{\ast}(X)$. So the complement of $D$ is not totally disconnected.

The projection $\pi$ of $\Sigma_Q^{\ast}(X)$ to $X$ is continuous and surjective. It is also open. Indeed, let $z=(x,q)$ be in $U\setminus E$ with $U$ open in the product and $E\in\mathcal J$, and let $V\ni x$ and $V'\ni q$ be open with $V\times V'\subseteq U$. By the first fact, for each $y\in V$ there is a $q'\in V'$ with $(y,q')\notin E$. So $V\subseteq\pi(U\setminus E)$. Local connectedness is preserved by open continuous surjections. So $X$ is locally connected if $\Sigma_Q^{\ast}(X)$ is.

Now let $X$ be locally connected, and let $U\setminus E$ be a neighbourhood of $z$ as before. There are a connected open set $V\subseteq X$ and relatively open intervals $I,I'\subseteq[0,1]$ such that $z\in V\times I\times I'\subseteq U$. We show that the open set $W=(V\times I\times I')\setminus E$ of $\Sigma_Q^{\ast}(X)$ is connected.

*The sets $W_x=W\cap(\{x\}\times Q)$ with $x\in V$ are connected.* There is an $n$ such that only countably many points of $E$ have level at least $n$. Let $A$ be the set of all $s\in I$ with $\ell(s)\ge n$ for which $(x,s,t)\notin E$ for all $t$. The points $(x,s,t)$ with $\ell(s)\ge n$ have level at least $n$. So $A$ contains all but countably many points $s\in I$ of level $n$, and it is dense in $I$. Let $A'$ be the corresponding dense set of all $t\in I'$ with $\ell(t)\ge n$ for which $(x,s,t)\notin E$ for all $s$. The set $G=\{x\}\times\bigl((A\times I')\cup(I\times A')\bigr)$ is contained in $W_x$. It is a union of vertical and horizontal segments, and each vertical one meets each horizontal one. So $G$ is connected in the product. It is dense in $\{x\}\times I\times I'$, so $W_x$ is connected in the product too. By the first fact, applied to $E\cup E'$ with $E'\in\mathcal J$, no nonempty relatively open subset of $W_x$ is in $\mathcal J$. So $W_x$ is connected in $\Sigma_Q^{\ast}(X)$, by the fifth fact.

*The set $W$ is connected.* Suppose that $W$ is the disjoint union of two open sets $W^1$ and $W^2$ of $\Sigma_Q^{\ast}(X)$. Each $W_x$ is contained in one of them, and it is not empty by the first fact. So $V$ is the disjoint union of $\pi(W^1)$ and $\pi(W^2)$. These sets are open, and $V$ is connected. So one of them is empty. $\blacksquare$
