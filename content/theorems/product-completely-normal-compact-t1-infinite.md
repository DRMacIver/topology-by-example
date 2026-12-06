---
name: If a product with an infinite compact T₁ factor is completely normal, the other factor is perfectly normal
kind: transfer
operator: product
clauses:
  - [~arg2.compact, ~arg2.t1, arg2.finite, ~result.completely-normal, arg1.perfectly-normal]
  - [~arg1.compact, ~arg1.t1, arg1.finite, ~result.completely-normal, arg2.perfectly-normal]
status: lean
lean: TopologyByExample.CompactHausdorff.product_completelyNormal_compact_t1_infinite_perfectlyNormal
lean_proof: "⟨fun h1 h2 h3 ↦ by_cases Or.inl fun hinf ↦ Or.inr (by let := h1; let := h2; let := h3; exact TopologyByExample.CompactHausdorff.product_completelyNormal_compact_t1_infinite_perfectlyNormal hinf), fun h1 h2 h3 ↦ by_cases Or.inl fun hinf ↦ Or.inr (by let := h1; let := h2; let : CompletelyNormalSpace (Y × X) := (TopologyByExample.Homeomorph.completelyNormalSpace_iff (Homeomorph.prodComm X Y)).mp h3; exact TopologyByExample.CompactHausdorff.product_completelyNormal_compact_t1_infinite_perfectlyNormal hinf)⟩"
references:
  - source: engelking
    locator: 2.7.16 (Katětov's theorem)
---
## Statement

If the [product](../operators/product.md) $X \times Y$ is [completely normal](../properties/completely-normal.md) and $Y$ is an infinite [compact](../properties/compact.md) [T₁](../properties/t1.md) space, then $X$ is [perfectly normal](../properties/perfectly-normal.md) (and symmetrically with the factors exchanged).

## Proof

Because $Y$ is infinite and compact, an injective sequence $(e_n)_{n \in \mathbb{N}}$ in $Y$ admits an accumulation point $y_0 \in Y$, so the countable set $S = \{e_n : n \in \mathbb{N}\} \setminus \{y_0\}$ satisfies $y_0 \in \overline{S} \setminus S$. For any closed set $F \subseteq X$, the sets $(X \setminus F) \times \{y_0\}$ and $F \times S$ are separated in $X \times Y$ (using that $\{y_0\}$ is closed in $Y$), so complete normality provides disjoint open neighbourhoods $U \supseteq (X \setminus F) \times \{y_0\}$ and $V \supseteq F \times S$. Writing $S = \{y_n : n \in \mathbb{N}\}$, each section $G_n = \{x \in X : (x, y_n) \in V\}$ is open, $F \subseteq \bigcap_{n \in \mathbb{N}} G_n$, and any $x \notin F$ satisfies $(x, y_0) \in U$, whence $\{z \in Y : (x, z) \in U\}$ meets $S$ at some $y_n$ with $(x, y_n) \notin V$. Thus $F = \bigcap_{n \in \mathbb{N}} G_n$ is a $G_\delta$ set; combined with complete normality of $X$, this makes $X$ perfectly normal. $\blacksquare$
