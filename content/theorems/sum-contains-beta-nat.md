---
name: A disjoint sum contains a copy of βℕ iff at least one summand does
kind: transfer
operator: sum
clauses:
  - [~arg1.contains-beta-nat, result.contains-beta-nat]
  - [~arg2.contains-beta-nat, result.contains-beta-nat]
  - [~result.contains-beta-nat, arg1.contains-beta-nat, arg2.contains-beta-nat]
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.containsBetaNat_sum_iff
lean_proof: "⟨fun h ↦ TopologyByExample.CompactHausdorff.containsBetaNat_sum_iff.2 (Or.inl h), fun h ↦ TopologyByExample.CompactHausdorff.containsBetaNat_sum_iff.2 (Or.inr h), fun h ↦ TopologyByExample.CompactHausdorff.containsBetaNat_sum_iff.1 h⟩"
---
## Statement

$X \sqcup Y$ [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md) if and only
if at least one of $X$ or $Y$ does.

## Proof

The summand inclusions are embeddings, so any copy of $\beta\mathbb{N}$ in $X$ or $Y$ embeds into
$X \sqcup Y$. Conversely, given an embedding $e : \beta\mathbb{N} \to X \sqcup Y$, at least one of
the sets $A = \{n \in \mathbb{N} : e(n) \in X\}$ or $\mathbb{N} \setminus A$ is infinite. Passing
to an injection $q : \mathbb{N} \to \mathbb{N}$ enumerating that infinite subset induces an
embedding $\beta\mathbb{N} \to \beta\mathbb{N}$ whose image under $e$ lies in the closure of the
corresponding clopen summand, hence embeds $\beta\mathbb{N}$ into $X$ or $Y$. $\blacksquare$
