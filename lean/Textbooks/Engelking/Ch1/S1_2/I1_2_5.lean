import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_D_O1_O3_
import Engelking.Ch1.S1_1.I1_1_D_C1_C3
import Engelking.Ch1.S1_1.I1_1_D_C1_C3_

open Set Topology

namespace Engelking

universe u

variable {X : Type u}

/-- Engelking 1.2.5. Complements of the members of a family `C` satisfying (C1)-(C3) form a
family satisfying (O1)-(O3). -/
theorem closedFamily_compl_isTopologyFamily {C : Set (Set X)} (h : ClosedFamilyAxioms C) :
    IsTopologyFamily {O : Set X | ∃ F ∈ C, O = Fᶜ} := by
  -- The family of complements is the family of `U` with `Uᶜ ∈ C`, which satisfies (O1)-(O3)
  -- by the glossary bridge lemma.
  have hset : {O : Set X | ∃ F ∈ C, O = Fᶜ} = {U : Set X | Uᶜ ∈ C} := by
    ext O
    constructor
    · rintro ⟨F, hF, rfl⟩
      simpa using hF
    · intro hO
      exact ⟨Oᶜ, hO, by simp⟩
  rw [hset]
  exact h.isTopologyFamily

/-- Engelking 1.2.5. In any topological space whose open sets are exactly the complements of the
members of a family `C` satisfying (C1)-(C3), the closed sets are exactly the members of `C`. -/
theorem isClosed_iff_mem_of_compl_closedFamily {C : Set (Set X)} (_h : ClosedFamilyAxioms C)
    {t : TopologicalSpace X} (ht : ∀ O : Set X, IsOpen[t] O ↔ ∃ F ∈ C, O = Fᶜ) (F : Set X) :
    IsClosed[t] F ↔ F ∈ C := by
  -- `F` is closed iff `Fᶜ` is open, and the open sets are the complements of members of `C`.
  rw [← @isOpen_compl_iff X F t, ht]
  constructor
  · rintro ⟨F', hF', hEq⟩
    -- complements are equal, so the underlying sets are equal
    obtain rfl := compl_inj_iff.mp hEq
    exact hF'
  · intro hF
    exact ⟨F, hF, rfl⟩

end Engelking
