import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_D_O1_O3_
import Engelking.Ch1.S1_1.I1_1_D_C1_C3
import Engelking.Ch1.S1_1.I1_1_D_C1_C3_
open Set Topology
namespace Engelking

universe u

variable {X : Type u}

/-- Engelking 1.2.7. If a closure operator `cl` satisfies (CO1)-(CO4), then the family of
complements of its fixed points (the sets `A` with `cl A = A`, complemented) satisfies (O1)-(O3). -/
theorem isTopologyFamily_compl_fixedPoints_of_closureOp {cl : Set X → Set X}
    (h : ClosureOpAxioms cl) :
    IsTopologyFamily {U : Set X | ∃ A : Set X, cl A = A ∧ U = Aᶜ} := by
  -- The complements of the fixed points are exactly the complements of members of the
  -- closed family `{A | cl A = A}`, which satisfies (C1)-(C3); apply the bridge lemma.
  have hset : {U : Set X | ∃ A : Set X, cl A = A ∧ U = Aᶜ} =
      {U : Set X | Uᶜ ∈ {A : Set X | cl A = A}} := by
    ext U
    constructor
    · rintro ⟨A, hA, rfl⟩
      show cl Aᶜᶜ = Aᶜᶜ
      rw [compl_compl]
      exact hA
    · intro hU
      exact ⟨Uᶜ, hU, (compl_compl U).symm⟩
  rw [hset]
  exact h.closedFamilyAxioms.isTopologyFamily

/-- Engelking 1.2.7. If a closure operator `cl` satisfies (CO1)-(CO4), then for every set `A`,
`cl A` is the closure of `A` in the topological space whose open sets are the complements of the
fixed points of `cl`. -/
theorem closure_eq_closureOp_of_closureOp {cl : Set X → Set X} (h : ClosureOpAxioms cl)
    (A : Set X) :
    @closure X (TopologicalSpace.generateFrom {U : Set X | ∃ B : Set X, cl B = B ∧ U = Bᶜ}) A = cl A := by
  -- The generating family coincides with the one defining `topologyOfClosureOp cl`,
  -- so the topologies agree and the bridge lemma `ClosureOpAxioms.closure_eq` applies.
  have hset : {U : Set X | ∃ B : Set X, cl B = B ∧ U = Bᶜ} =
      {U : Set X | Uᶜ ∈ {A : Set X | cl A = A}} := by
    ext U
    constructor
    · rintro ⟨B, hB, rfl⟩
      show cl Bᶜᶜ = Bᶜᶜ
      rw [compl_compl]
      exact hB
    · intro hU
      exact ⟨Uᶜ, hU, (compl_compl U).symm⟩
  have ht : TopologicalSpace.generateFrom {U : Set X | ∃ B : Set X, cl B = B ∧ U = Bᶜ} =
      topologyOfClosureOp cl := by
    rw [hset]
    rfl
  rw [ht]
  exact h.closure_eq A

end Engelking
