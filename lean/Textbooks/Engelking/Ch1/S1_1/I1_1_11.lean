import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_1

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.11. For a locally finite family of sets, the closure of the union of the
family equals the union of the closures of the members. -/
theorem closure_iUnion_eq_iUnion_closure_of_locallyFiniteFamily {S : Type*} (A : S → Set X)
    (hA : LocallyFiniteFamily A) :
    closure (⋃ s, A s) = ⋃ s, closure (A s) := by
  apply Set.Subset.antisymm
  · intro x hx
    -- Local finiteness at `x` gives a neighbourhood `U` meeting only finitely many `A s`.
    obtain ⟨U, hU, hfin⟩ := hA x
    -- Split the union into the part `A0` over the indices `S0` meeting `U`, and the rest `C`.
    have hcover : (⋃ s, A s) ⊆ (⋃ s ∈ {s | (U ∩ A s).Nonempty}, A s) ∪ (⋃ s ∈ {s | (U ∩ A s).Nonempty}ᶜ, A s) := by
      intro y hy
      obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hy
      by_cases h : (U ∩ A s).Nonempty
      · exact Or.inl (Set.mem_biUnion h hs)
      · exact Or.inr (Set.mem_biUnion h hs)
    -- `x` is not in the closure of `C`: the neighbourhood `U` misses every set in `C`.
    have hxC : x ∉ closure (⋃ s ∈ {s | (U ∩ A s).Nonempty}ᶜ, A s) := by
      intro h
      obtain ⟨y, hyU, hyC⟩ := (mem_closure_iff_forall_isNbhd.1 h) U hU
      obtain ⟨s, hs, hys⟩ := Set.mem_iUnion₂.1 hyC
      exact hs ⟨y, hyU, hys⟩
    have hx' := closure_mono hcover hx
    rw [closure_union] at hx'
    rcases hx' with h0 | hC
    · -- Finitely many pieces: the closure of the finite union is the union of closures.
      rw [Set.Finite.closure_biUnion hfin] at h0
      simp only [Set.mem_iUnion] at h0 ⊢
      obtain ⟨i, _, hi⟩ := h0
      exact ⟨i, hi⟩
    · exact absurd hC hxC
  · exact Set.iUnion_subset fun s => closure_mono (Set.subset_iUnion A s)

end Engelking
