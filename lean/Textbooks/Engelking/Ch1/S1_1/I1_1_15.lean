import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_14
open Set Topology
universe u

namespace Engelking

/-- Engelking 1.1.15. If the weight of `X` is at most `m`, then from any base `B` for `X`
one can extract a base `B₀ ⊆ B` of cardinality at most `m`. -/
theorem exists_isBase_subset_card_le_of_weight_le {X : Type u} [TopologicalSpace X]
    {m : Cardinal.{u}} (hw : weight X ≤ m) {B : Set (Set X)} (hB : IsBase B) :
    ∃ B₀ : Set (Set X), IsBase B₀ ∧ Cardinal.mk B₀ ≤ m ∧ B₀ ⊆ B := by
  classical
  have hBo : ∀ U ∈ B, IsOpen U := (isBase_iff_forall_isNbhd.1 hB).1
  rcases lt_or_ge (weight X) Cardinal.aleph0 with hfin | hinf
  · -- Finite weight: a base `B₁` of minimal size is contained in every base.
    obtain ⟨B₁, hB₁, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
    have hfinB₁ : B₁.Finite := Cardinal.lt_aleph0_iff_set_finite.1 (by rw [hcard]; exact hfin)
    have hBo₁ : ∀ U ∈ B₁, IsOpen U := (isBase_iff_forall_isNbhd.1 hB₁).1
    have hsub : B₁ ⊆ B := by
      intro W hW1
      by_contra hW
      -- `B₁ \ {W}` is strictly smaller than `B₁`, hence cannot be a base.
      have hlt : Cardinal.mk (B₁ \ {W} : Set (Set X)) < Cardinal.mk B₁ :=
        Cardinal.card_lt_card_of_right_finite hfinB₁
          ⟨Set.sdiff_subset, fun h => by have := h hW1; simp at this⟩
      have hC : ¬ IsBase (B₁ \ {W}) := by
        intro hC
        have h1 := weight_le_mk hC
        rw [← hcard] at h1
        exact absurd h1 (not_le_of_gt hlt)
      have hopen : ∀ U ∈ B₁ \ {W}, IsOpen U := fun U hU => hBo₁ U hU.1
      obtain ⟨x, V, hxV, hno⟩ : ∃ x V, IsNbhd x V ∧
          ¬ ∃ U ∈ B₁ \ {W}, x ∈ U ∧ U ⊆ V := by
        by_contra hcon
        push Not at hcon
        exact hC (isBase_iff_forall_isNbhd.2 ⟨hopen, hcon⟩)
      -- The basic set of `B₁` inside `V` around `x` must be `W`.
      obtain ⟨V₁, hV₁B, hxV₁, hV₁V⟩ := (isBase_iff_forall_isNbhd.1 hB₁).2 x V hxV
      have hV₁W : V₁ = W := by
        by_contra hne
        exact hno ⟨V₁, ⟨hV₁B, hne⟩, hxV₁, hV₁V⟩
      rw [hV₁W] at hxV₁ hV₁V
      -- Using the base `B` at `x` inside `W`, and then `B₁` inside that, gives a
      -- member of `B₁ \ {W}` near `x` inside `V`, a contradiction.
      obtain ⟨U, hUB, hxU, hUW⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x W ⟨hBo₁ W hW1, hxV₁⟩
      have hUne : U ≠ W := fun h => hW (h ▸ hUB)
      obtain ⟨V₂, hV₂B₁, hxV₂, hV₂U⟩ :=
        (isBase_iff_forall_isNbhd.1 hB₁).2 x U ⟨hBo U hUB, hxU⟩
      have hV₂ne : V₂ ≠ W := by
        intro h
        rw [h] at hV₂U
        exact hUne (subset_antisymm hUW hV₂U)
      exact hno ⟨V₂, ⟨hV₂B₁, hV₂ne⟩, hxV₂, hV₂U.trans (hUW.trans hV₁V)⟩
    exact ⟨B₁, hB₁, hcard.le.trans hw, hsub⟩
  · -- Infinite weight: the argument of the book, using 1.1.14 for each basic set.
    have hm : Cardinal.aleph0 ≤ m := le_trans hinf hw
    obtain ⟨B₁, hB₁, hB₁card⟩ := (weight_le_iff (X := X)).1 hw
    have hBo₁ : ∀ U ∈ B₁, IsOpen U := (isBase_iff_forall_isNbhd.1 hB₁).1
    -- For each open `W`, the members of `B` inside `W` that are needed to cover `W`.
    have key : ∀ W : Set X, IsOpen W → ∃ F : Set (Set X), F ⊆ B ∧ Cardinal.mk F ≤ m ∧
        ∀ x ∈ W, ∃ V ∈ F, x ∈ V ∧ V ⊆ W := by
      intro W hWo
      have hU : ∀ s : {V : Set X // V ∈ B ∧ V ⊆ W}, IsOpen s.1 := fun s => hBo _ s.2.1
      obtain ⟨S₀, hS₀card, hS₀⟩ :=
        exists_subset_card_le_iUnion_eq_iUnion_of_weight_le hw
          (fun s : {V : Set X // V ∈ B ∧ V ⊆ W} => s.1) hU
      have hcover : (⋃ s : {V : Set X // V ∈ B ∧ V ⊆ W}, s.1) = W := by
        apply Subset.antisymm
        · exact iUnion_subset fun s => s.2.2
        · intro x hx
          obtain ⟨V, hVB, hxV, hVW⟩ :=
            (isBase_iff_forall_isNbhd.1 hB).2 x W ⟨hWo, hx⟩
          exact mem_iUnion.2 ⟨⟨V, hVB, hVW⟩, hxV⟩
      refine ⟨(fun s : {V : Set X // V ∈ B ∧ V ⊆ W} => s.1) '' S₀, ?_, ?_, ?_⟩
      · rintro _ ⟨s, -, rfl⟩
        exact s.2.1
      · exact Cardinal.mk_image_le.trans hS₀card
      · intro x hx
        have hx' : x ∈ ⋃ s ∈ S₀, s.1 := by
          rw [hS₀, hcover]
          exact hx
        obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx'
        exact ⟨s.1, mem_image_of_mem _ hs, hxs, s.2.2⟩
    choose! F hFB hFcard hFcov using key
    refine ⟨⋃ i : B₁, F i.1, ?_, ?_, ?_⟩
    · refine isBase_iff_forall_isNbhd.2 ⟨?_, ?_⟩
      · intro U hU
        obtain ⟨i, hi⟩ := mem_iUnion.1 hU
        exact hBo U (hFB i.1 (hBo₁ i.1 i.2) hi)
      · intro x V hV
        obtain ⟨W, hW, hxW, hWV⟩ := (isBase_iff_forall_isNbhd.1 hB₁).2 x V hV
        obtain ⟨U, hU, hxU, hUW⟩ := hFcov W (hBo₁ W hW) x hxW
        exact ⟨U, mem_iUnion.2 ⟨⟨W, hW⟩, hU⟩, hxU, hUW.trans hWV⟩
    · calc Cardinal.mk (⋃ i : B₁, F i.1)
          ≤ Cardinal.mk B₁ * ⨆ i : B₁, Cardinal.mk (F i.1) := Cardinal.mk_iUnion_le _
        _ ≤ m * m := mul_le_mul' hB₁card
            (ciSup_le' fun i : B₁ => hFcard i.1 (hBo₁ i.1 i.2))
        _ = m := Cardinal.mul_eq_self hm
    · exact iUnion_subset fun i : B₁ => hFB i.1 (hBo₁ i.1 i.2)

end Engelking
