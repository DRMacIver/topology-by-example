import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.1. Let `δ` be a proximity on `X`. For sets `A` and `B`, if `B` is remote from `A`, then `B` is
remote from the closure of `A` (the closure given by formula (4)). -/
theorem remote_proxClosure_of_remote {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    (A B : Set X) (h : ¬ δ B A) : ¬ δ B (proxClosure δ A) := by
  -- By (P5) for the remote pair `B`, `A` there are `C`, `D` with `B` remote from `C`,
  -- `A` remote from `D`, and `C ∪ D = X`. We show the closure of `A` lies in `C`.
  intro hB
  obtain ⟨C, D, hBC, hAD, hCD⟩ := hδ.remote_split B A h
  apply hBC
  refine hδ.mono_right hB ?_
  intro x hx
  -- `hx : δ {x} A`. If `x ∉ C` then `x ∈ D`, and `δ D A` would contradict `A` remote from `D`.
  by_contra hxC
  have hxD : x ∈ D := by
    have hmem : x ∈ C ∪ D := by rw [hCD]; exact mem_univ x
    rcases hmem with h1 | h1
    · exact absurd h1 hxC
    · exact h1
  apply hAD
  exact hδ.symm _ _ (hδ.mono_left hx (singleton_subset_iff.2 hxD))

end Engelking
