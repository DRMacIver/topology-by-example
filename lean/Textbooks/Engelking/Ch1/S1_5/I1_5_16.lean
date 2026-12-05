import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_5.I1_5_15
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.16. Regular spaces with a countable base are normal. -/
theorem isNormalSpace_of_secondCountable_of_isRegularSpace (X : Type u) [TopologicalSpace X]
    (hX₁ : SecondCountable X) (hX₂ : IsRegularSpace X) :
    IsNormalSpace X := by
  -- Regularity gives `T₁` and Mathlib's `RegularSpace`; the countable base gives the countable family.
  obtain ⟨hT1, hReg⟩ := (isRegularSpace_iff (X := X)).1 hX₂
  have : SecondCountableTopology X := (secondCountable_iff (X := X)).1 hX₁
  obtain ⟨b, hbc, -, hb⟩ := TopologicalSpace.exists_countable_basis X
  -- Lemma 1.5.15 applies: for closed `F ⊆ W` open, we produce a sequence of basic sets.
  refine isNormalSpace_of_forall_exists_seq_closure_subset (X := X) hT1 ?_
  intro F W hF hW hFW
  -- The basic sets whose closures lie in `W`, together with `∅` (to make the family nonempty).
  set S : Set (Set X) := insert ∅ {B | B ∈ b ∧ closure B ⊆ W} with hS
  have hSc : S.Countable := Set.Countable.insert ∅ (hbc.mono fun B hB => hB.1)
  have hSne : S.Nonempty := ⟨∅, Set.mem_insert _ _⟩
  obtain ⟨f, hf⟩ := hSc.exists_eq_range hSne
  have hmemS : ∀ n, f n ∈ S := fun n => by rw [hf]; exact Set.mem_range_self n
  have key : ∀ B ∈ S, IsOpen B ∧ closure B ⊆ W := by
    rintro B (rfl | ⟨hBb, hBW⟩)
    · exact ⟨isOpen_empty, by rw [closure_empty]; exact Set.empty_subset _⟩
    · exact ⟨hb.isOpen hBb, hBW⟩
  refine ⟨f, fun n => (key _ (hmemS n)).1, ?_, fun n => (key _ (hmemS n)).2⟩
  -- Each point of `F` lies in a basic set whose closure is inside `W`.
  intro x hx
  have hxW : W ∈ 𝓝 x := hW.mem_nhds (hFW hx)
  obtain ⟨t, ht, htc, htW⟩ := exists_mem_nhds_isClosed_subset hxW
  obtain ⟨B, hBb, hxB, hBsub⟩ :=
    hb.exists_subset_of_mem_open (mem_interior_iff_mem_nhds.2 ht) isOpen_interior
  have hBS : B ∈ S := Set.mem_insert_of_mem _ ⟨hBb, (closure_mono (hBsub.trans interior_subset)).trans
    (by rw [htc.closure_eq]; exact htW)⟩
  have hBr : B ∈ Set.range f := by rw [← hf]; exact hBS
  obtain ⟨n, hn⟩ := hBr
  exact Set.mem_iUnion.2 ⟨n, by rw [hn]; exact hxB⟩

end Engelking
