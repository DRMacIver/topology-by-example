/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PengAnalysisDensity

/-!
# Hereditary Lindelöfness of the Peng–Wu group from oscillation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

/-- Evaluate an integer linear combination of the generators at a coordinate. -/
def evaluate (s : Finset Ω) (f : Ω → ℤ) (α : Ω) : ℝ :=
  ∑ j ∈ s, (f j : ℝ) * generator j α

/-- Every point has a finite word representation. Its sum can be padded
by zero terms to cover extra coordinates. -/
theorem word_representation (x : Space) :
    ∃ (s : Finset Ω) (f : Ω → ℤ), ∀ t ⊇ s, ∀ α, x.val α = evaluate t f α := by
  obtain ⟨x, hx⟩ := x
  change ∃ (s : Finset Ω) (f : Ω → ℤ), ∀ t ⊇ s, ∀ α, x α = evaluate t f α
  induction hx using AddSubgroup.closure_induction with
  | mem z hz =>
    obtain ⟨j, rfl⟩ := hz
    refine ⟨{j}, fun i ↦ if i = j then 1 else 0, fun t ht α ↦ ?_⟩
    have hj := Finset.singleton_subset_iff.mp ht
    simp [evaluate, ite_mul, hj]
  | zero => exact ⟨∅, 0, fun t _ α ↦ by simp [evaluate]⟩
  | add x y _ _ hx hy =>
    obtain ⟨s, f, hf⟩ := hx
    obtain ⟨u, g, hg⟩ := hy
    refine ⟨s ∪ u, f + g, fun t ht α ↦ ?_⟩
    rw [Pi.add_apply, hf t (Finset.subset_union_left.trans ht),
      hg t (Finset.subset_union_right.trans ht)]
    simp [evaluate, add_mul, Finset.sum_add_distrib]
  | neg x _ hx =>
    obtain ⟨s, f, hf⟩ := hx
    exact ⟨s, -f, fun t ht α ↦ by simp [hf t ht, evaluate]⟩

private theorem basic {x : Space} {U : Set Space} (ho : IsOpen U) (hx : x ∈ U) (ξ : Ω) :
    ∃ (s : Finset Ω) (f : Ω → ℤ) (V : Ω → Set ℝ), ξ ∈ s ∧
      (∀ α, x.val α = evaluate s f α) ∧ (∀ α ∈ s, IsOpen (V α) ∧ x.val α ∈ V α) ∧
      ∀ y : Space, (∀ α ∈ s, y.val α ∈ V α) → y ∈ U := by
  obtain ⟨t, f, hf⟩ := word_representation x
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp hw x.val hx
  let s := insert ξ (F ∪ t)
  have hF : F ⊆ s := Finset.subset_union_left.trans (Finset.subset_insert _ _)
  have ht : t ⊆ s := Finset.subset_union_right.trans (Finset.subset_insert _ _)
  refine ⟨s, f, fun α ↦ if α ∈ F then V α else univ, Finset.mem_insert_self _ _,
    hf s ht, ?_, ?_⟩
  · intro α _
    dsimp only
    split
    · rename_i h
      exact hv α h
    · exact ⟨isOpen_univ, trivial⟩
  · intro y hy
    apply hs (a := y.val)
    intro α h
    have hh : α ∈ F := h
    simpa [hh] using hy α (hF hh)

private theorem clean (h : ¬HereditarilyLindelofSpace Space) :
    ∃ (S : Set Ω) (D H : Ω → Finset Ω) (f : Ω → Ω → ℤ) (V : Ω → Ω → Set ℝ),
      ¬BddAbove S ∧
      (∀ ξ ∈ S, (H ξ).Nonempty ∧ H ξ ⊆ D ξ ∧ ∀ j ∈ H ξ, f ξ j ≠ 0) ∧
      (∀ ξ ∈ S, ∀ α ∈ D ξ, V ξ α ∈ countableBasis ℝ ∧ evaluate (H ξ) (f ξ) α ∈ V ξ α) ∧
      (∀ ξ ∈ S, ∀ η ∈ S, ξ < η → ∀ α ∈ D ξ, ∀ β ∈ D η, α < β) ∧
      ∀ ξ ∈ S, ∀ η ∈ S, ξ < η →
        ¬∀ α ∈ D ξ, evaluate (H η) (f η) α ∈ V ξ α := by
  obtain ⟨x, U, ho, hx, hsep⟩ := exists_rightSeparated_of_not_hereditarilyLindelofSpace' h
  choose G f W hm he hw hU using fun ξ ↦ basic (ho ξ) (hx ξ) ξ
  have hunc : ¬(G '' univ).Countable := by
    intro hc
    refine not_countable_univ (α := Ω)
      ((hc.biUnion fun t _ ↦ t.finite_toSet.countable).mono ?_)
    exact fun ξ _ ↦ mem_biUnion (mem_image_of_mem G (mem_univ ξ)) (hm ξ)
  obtain ⟨S₀, -, h₀, hi⟩ := exists_injOn_not_bddAbove G hunc
  obtain ⟨S₁, -, h₁, R, hR⟩ := exists_indexed_deltaSystem h₀ G hi
  have hRG (ξ) (hξ : ξ ∈ S₁) : R ⊆ G ξ := by
    obtain ⟨η, hη, hξη⟩ := not_bddAbove_iff.mp h₁ ξ
    rw [← hR ξ hξ η hη hξη.ne]
    exact Finset.inter_subset_left
  let D := fun ξ ↦ G ξ \ R
  let H := fun ξ ↦ (D ξ).filter (fun j ↦ f ξ j ≠ 0)
  have split (ξ) (hξ : ξ ∈ S₁) (α) :
      (x ξ).val α = evaluate (H ξ) (f ξ) α + evaluate R (f ξ) α := by
    rw [he]
    unfold evaluate H D
    rw [Finset.sum_filter_of_ne, Finset.sum_sdiff (hRG ξ hξ)]
    exact fun j _ hn hj ↦ hn (by rw [hj]; simp)
  obtain ⟨g, h₂⟩ := exists_not_bddAbove_fiber h₁ fun ξ (j : R) ↦ f ξ j
  let S₂ := S₁ ∩ (fun ξ (j : R) ↦ f ξ j) ⁻¹' {g}
  obtain ⟨ζ, hζ⟩ := nonempty_of_not_bddAbove h₂
  let r := evaluate R (f ζ)
  have he' (ξ) (hξ : ξ ∈ S₂) (α) :
      (x ξ).val α = evaluate (H ξ) (f ξ) α + r α := by
    rw [split ξ hξ.1]
    congr 1
    apply Finset.sum_congr rfl
    intro j hj
    have hh : f ξ j = f ζ j := (congrFun hξ.2 ⟨j, hj⟩).trans (congrFun hζ.2 ⟨j, hj⟩).symm
    rw [hh]
  have bad : {ξ ∈ S₂ | H ξ = ∅}.Subsingleton := by
    intro ξ hξ η hη
    apply injective_of_rightSeparated hx hsep
    exact Subtype.ext (funext fun α ↦ by
      simp [he' ξ hξ.1, he' η hη.1, hξ.2, hη.2, evaluate])
  let S₃ := S₂ \ {ξ ∈ S₂ | H ξ = ∅}
  have h₃ : ¬BddAbove S₃ := not_bddAbove_diff h₂ bad.countable
  have fail (γ) : (S₃ ∩ {ξ | ¬∀ α ∈ D ξ, γ < α}).Countable := by
    refine ((OmegaOne.countable_Iic γ).biUnion fun α _ ↦
      (show {ξ ∈ S₃ | α ∈ D ξ}.Subsingleton from ?_).countable).mono ?_
    · intro ξ hξ η hη
      by_contra hn
      have hmem := Finset.mem_inter.mpr ⟨(Finset.mem_sdiff.mp hξ.2).1,
        (Finset.mem_sdiff.mp hη.2).1⟩
      rw [hR ξ hξ.1.1.1 η hη.1.1.1 hn] at hmem
      exact (Finset.mem_sdiff.mp hξ.2).2 hmem
    · rintro ξ ⟨hξ, hh⟩
      push Not at hh
      obtain ⟨α, ha, hα⟩ := hh
      exact mem_biUnion hα ⟨hξ, ha⟩
  obtain ⟨S, hs, hS, hthin⟩ := exists_thin' h₃ (fun ξ ↦ (D ξ).sup id)
    (fun γ ξ ↦ ∀ α ∈ D ξ, γ < α) fail fun _ _ _ h h' α hα ↦ h.trans_lt (h' α hα)
  have hs₂ (ξ) (hξ : ξ ∈ S) : ξ ∈ S₂ := (hs hξ).1
  have aux (ξ) (hξ : ξ ∈ S) (α) (hα : α ∈ G ξ) :
      ∃ T ∈ countableBasis ℝ, evaluate (H ξ) (f ξ) α ∈ T ∧
        ∀ t ∈ T, t + r α ∈ W ξ α := by
    have h₀ := (hw ξ α hα).2
    rw [he' ξ (hs₂ ξ hξ)] at h₀
    exact (isBasis_countableBasis ℝ).exists_subset_of_mem_open
      (u := (fun t ↦ t + r α) ⁻¹' W ξ α) h₀
      ((hw ξ α hα).1.preimage (continuous_id.add continuous_const))
  choose! V hv hy hsub using aux
  obtain ⟨v, -, h₄⟩ := exists_not_bddAbove_fiber_of_mapsTo hS
    (f := fun ξ (j : R) ↦ V ξ j) (countable_pi fun _ ↦ countable_countableBasis ℝ)
    (fun ξ hξ j ↦ hv ξ hξ _ (hRG ξ (hs₂ ξ hξ).1 j.property))
  refine ⟨_, D, H, f, V, h₄, ?_, ?_, ?_, ?_⟩
  · intro ξ hξ
    refine ⟨Finset.ne_empty_iff_nonempty.mp (fun heq ↦
      (hs hξ.1).2 ⟨hs₂ ξ hξ.1, heq⟩), Finset.filter_subset _ _,
      fun j hj ↦ (Finset.mem_filter.mp hj).2⟩
  · intro ξ hξ α hα
    have hh := (Finset.mem_sdiff.mp hα).1
    exact ⟨hv ξ hξ.1 α hh, hy ξ hξ.1 α hh⟩
  · intro ξ hξ η hη hlt α hα β hβ
    exact (Finset.le_sup (f := id) hα).trans_lt (hthin ξ hξ.1 η hη.1 hlt β hβ)
  · intro ξ hξ η hη hlt hh
    apply hsep ξ η hlt
    apply hU
    intro α hα
    rw [he' η (hs₂ η hη.1)]
    apply hsub ξ hξ.1 α hα
    by_cases hr : α ∈ R
    · have heq : V ξ α = V η α :=
        (congrFun hξ.2 ⟨α, hr⟩).trans (congrFun hη.2 ⟨α, hr⟩).symm
      rw [heq]
      exact hy η hη.1 α (hRG η (hs₂ η hη.1).1 hr)
    · exact hh α (Finset.mem_sdiff.mpr ⟨hα, hr⟩)


private theorem enum (F : Ω → Finset Ω) {S : Set Ω} {k : ℕ}
    (h : ∀ ξ ∈ S, (F ξ).card = k) :
    ∃ a : Ω → Fin k → Ω, ∀ ξ ∈ S, StrictMono (a ξ) ∧ ∀ α, α ∈ F ξ ↔ ∃ i, a ξ i = α := by
  classical
  refine ⟨fun ξ ↦ if hξ : ξ ∈ S then (F ξ).orderEmbOfFin (h ξ hξ) else fun _ ↦ ⊥, ?_⟩
  intro ξ hξ
  simp only [dite_eq_left hξ]
  refine ⟨(Finset.orderEmbOfFin _ _).strictMono, fun α ↦ ?_⟩
  rw [← Finset.mem_coe, ← Finset.range_orderEmbOfFin _ (h ξ hξ)]
  rfl

private theorem high {S : Set Ω} (hS : ¬BddAbove S) {D : Ω → Finset Ω}
    (h : ∀ ξ ∈ S, ∀ η ∈ S, ξ < η → ∀ α ∈ D ξ, ∀ β ∈ D η, α < β) (γ : Ω) :
    ∃ ξ ∈ S, ∀ α ∈ D ξ, γ < α := by
  by_contra! hh
  choose! g hg hle using hh
  have hi : InjOn g S := by
    intro ξ hξ η hη he
    by_contra hn
    rcases lt_or_gt_of_ne hn with hlt | hlt
    · exact (h ξ hξ η hη hlt _ (hg ξ hξ) _ (hg η hη)).ne he
    · exact (h η hη ξ hξ hlt _ (hg η hη) _ (hg ξ hξ)).ne he.symm
  exact not_bddAbove_iff_not_countable.mp hS
    (MapsTo.countable_of_injOn (fun ξ hξ ↦ hle ξ hξ) hi (OmegaOne.countable_Iic γ))

/-- Hereditary Lindelöfness of the Peng–Wu group follows from the oscillation
progressions and constant differences of columns. -/
theorem hereditary_of_osc (hc : OscHypothesis count) (hd : OffsetHypothesis count) :
    HereditarilyLindelofSpace Space := by
  by_contra h
  obtain ⟨S, D, H, f, V, hS, hH, hV, hthin, hsep⟩ := clean h
  let widths := fun ξ ↦ ((D ξ).card, (H ξ).card)
  obtain ⟨⟨k, p⟩, hw⟩ := exists_not_bddAbove_fiber hS widths
  obtain ⟨ξ, hξ⟩ := nonempty_of_not_bddAbove hw
  have hp : 0 < p := by
    rw [← show (H ξ).card = p from congrArg Prod.snd hξ.2]
    exact Finset.card_pos.mpr (hH ξ hξ.1).1
  obtain ⟨l, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hp.ne'
  let S₁ := S ∩ widths ⁻¹' {(k, l + 1)}
  obtain ⟨a, ha⟩ := enum D (S := S₁) (k := k) (fun _ h ↦ congrArg Prod.fst h.2)
  obtain ⟨b, hb⟩ := enum H (S := S₁) (k := l + 1) (fun _ h ↦ congrArg Prod.snd h.2)
  have ma (ξ) (hξ : ξ ∈ S₁) (i) : a ξ i ∈ D ξ := ((ha ξ hξ).2 _).mpr ⟨i, rfl⟩
  have mb (ξ) (hξ : ξ ∈ S₁) (j) : b ξ j ∈ H ξ := ((hb ξ hξ).2 _).mpr ⟨j, rfl⟩
  obtain ⟨n, hn⟩ := exists_not_bddAbove_fiber hw (fun ξ j ↦ f ξ (b ξ j))
  let S₂ := S₁ ∩ (fun ξ j ↦ f ξ (b ξ j)) ⁻¹' {n}
  obtain ⟨U, hu, ht⟩ := exists_not_bddAbove_fiber_of_mapsTo hn
    (f := fun ξ i ↦ V ξ (a ξ i)) (countable_pi fun _ ↦ countable_countableBasis ℝ)
    (fun ξ hξ i ↦ (hV ξ hξ.1.1 _ (ma ξ hξ.1 i)).1)
  let T := S₂ ∩ (fun ξ i ↦ V ξ (a ξ i)) ⁻¹' {U}
  have hhi := high ht (D := D)
    (fun ξ hξ η hη ↦ hthin ξ hξ.1.1.1 η hη.1.1.1)
  have hA (γ) : ∃ u ∈ a '' T, ∀ i, γ < u i := by
    obtain ⟨ξ, hξ, hh⟩ := hhi γ
    exact ⟨a ξ, mem_image_of_mem _ hξ, fun i ↦ hh _ (ma ξ hξ.1.1 i)⟩
  have hB (γ) : ∃ u ∈ b '' T, ∀ i, γ < u i := by
    obtain ⟨ξ, hξ, hh⟩ := hhi γ
    exact ⟨b ξ, mem_image_of_mem _ hξ, fun j ↦
      hh _ ((hH ξ hξ.1.1.1).2.1 (mb ξ hξ.1.1 j))⟩
  obtain ⟨ζ, hζ⟩ := nonempty_of_not_bddAbove ht
  have hn₀ : n 0 ≠ 0 := by
    rw [← congrFun (show (fun j ↦ f ζ (b ζ j)) = n from hζ.1.2) 0]
    exact (hH ζ hζ.1.1.1).2.2 _ (mb ζ hζ.1.1 0)
  have hnU (i) : (U i).Nonempty := by
    rw [← congrFun (show (fun i ↦ V ζ (a ζ i)) = U from hζ.2) i]
    exact ⟨_, (hV ζ hζ.1.1.1 _ (ma ζ hζ.1.1 i)).2⟩
  obtain ⟨_, ⟨ξ, hx, rfl⟩, _, ⟨η, hy, rfl⟩, hlt, hh⟩ :=
    simultaneous hc hd hA hB (forall_mem_image.mpr fun ξ hξ ↦ (ha ξ hξ.1.1).1)
      (forall_mem_image.mpr fun ξ hξ ↦ (hb ξ hξ.1.1).1)
      n hn₀ U (fun i ↦ isOpen_of_mem_countableBasis (hu i)) hnU
  have hxy : ξ < η := by
    have h₀ := (hH η hy.1.1.1).2.1 (mb η hy.1.1 0)
    obtain ⟨i, hi⟩ := ((ha η hy.1.1).2 _).mp h₀
    rcases lt_trichotomy ξ η with h | rfl | h
    · exact h
    · exact ((hlt i).ne hi).elim
    · exact ((hlt i).not_ge (hthin η hy.1.1.1 ξ hx.1.1.1 h _ h₀ _ (ma ξ hx.1.1 i)).le).elim
  apply hsep ξ hx.1.1.1 η hy.1.1.1 hxy
  intro α hα
  obtain ⟨i, rfl⟩ := ((ha ξ hx.1.1).2 _).mp hα
  rw [show V ξ (a ξ i) = U i from congrFun hx.2 i]
  suffices (∑ j, (n j : ℝ) * generator (b η j) (a ξ i)) = evaluate (H η) (f η) (a ξ i) by
    rw [← this]
    exact hh i
  refine Finset.sum_bij (fun j _ ↦ b η j) (fun j _ ↦ mb η hy.1.1 j)
    (fun _ _ _ _ he ↦ (hb η hy.1.1).1.injective he) ?_ ?_
  · intro α hα
    obtain ⟨j, rfl⟩ := ((hb η hy.1.1).2 _).mp hα
    exact ⟨j, Finset.mem_univ _, rfl⟩
  · intro j _
    rw [show f η (b η j) = n j from congrFun hy.1.2 j]

end TopologyByExample.PengWu
