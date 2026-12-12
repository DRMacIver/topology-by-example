/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Stage

/-!
# Building the ordinal blocks by recursion

At stage a the old blocks are split by a subset of a. Adding a itself gives
the new block, which contains no later points. Neither the trace decisions on
earlier blocks nor the splittings of earlier predictions change on adding a.
The recursion takes place entirely in the transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T A : ZFSet.{0}}

/-- The required splitting at a countable stage, before adjoining its new point. -/
def CanSplit (M : Set ZFSet.{0}) [TransitiveModel M] (D : ZFSet.{0}) : Prop :=
  ∀ a ∈ aleph1In M, ∀ r ∈ M, ZFSet.IsFunc a (powersetIn M (aleph1In M)) r →
    (∀ b ∈ a, b ∈ apply r b) → (∀ b ∈ a, apply r b ⊆ a) →
    ∃ U ∈ M, U ⊆ a ∧ Decided a r U ∧ ∀ i ∈ insert a a, SplitsGuess D a r U i

/-- At stage a, appending a does not change any earlier trace. -/
private theorem append_stage {D a r U : ZFSet.{0}} (ho : a.IsOrdinal)
    (hsub : ∀ b ∈ a, apply r b ⊆ insert b b)
    (hd : ∀ i ∈ insert a a, apply D i ⊆ i)
    (hu : U ⊆ a) (hdec : Decided a r U) (hs : ∀ i ∈ insert a a, SplitsGuess D a r U i) :
    Stage D a r (insert a U) := by
  have hold : ∀ b ∈ a, ∀ x ∈ apply r b, x ∈ insert a U ↔ x ∈ U := by
    intro b hb x hx
    have hxa : x ∈ a := (ZFSet.mem_insert_iff.mp (hsub b hb hx)).elim
      (fun e ↦ e.symm ▸ hb) (fun h ↦ ho.isTransitive.mem_trans h hb)
    exact ZFSet.mem_insert_iff.trans (or_iff_right (fun e ↦ ZFSet.mem_irrefl a (e ▸ hxa)))
  refine ⟨ZFSet.mem_insert _ _, fun x hx ↦ ZFSet.mem_insert_iff.mpr
    ((ZFSet.mem_insert_iff.mp hx).imp_right fun h ↦ hu h), ?_, ?_⟩
  · intro b hb
    obtain ⟨B, hf, hba, hh⟩ := hdec b hb
    exact ⟨B, hf, hba, fun x hx y hy h ↦
      (hold b hb x hx).trans ((hh x hx y hy h).trans (hold b hb y hy).symm)⟩
  · intro i hi hl
    obtain ⟨hp, hn⟩ := hs i hi hl
    refine ⟨fun B hf hb ↦ ?_, fun B hf hb ↦ ?_⟩
    · obtain ⟨x, hx, hh⟩ := hp B hf hb
      obtain ⟨hxD, hxu⟩ := ZFSet.mem_inter.mp hx
      exact ⟨x, ZFSet.mem_inter.mpr ⟨hxD, ZFSet.mem_insert_of_mem _ hxu⟩, hh⟩
    · obtain ⟨x, hx, hh⟩ := hn B hf hb
      obtain ⟨hxD, hxu⟩ := ZFSet.mem_sdiff.mp hx
      have hxi := hd i hi hxD
      have hxa : x ∈ a := (ZFSet.mem_insert_iff.mp hi).elim
        (fun e ↦ e ▸ hxi) (fun h ↦ ho.isTransitive.mem_trans hxi h)
      exact ⟨x, ZFSet.mem_sdiff.mpr ⟨hxD, fun hy ↦
        (ZFSet.mem_insert_iff.mp hy).elim (fun e ↦ ZFSet.mem_irrefl a (e ▸ hxa)) hxu⟩, hh⟩

/-- Largeness depends only on values of the graph below a. -/
theorem large_congr {a r K E : ZFSet.{0}} (he : ∀ b ∈ a, apply r b = apply K b) :
    Large a r E ↔ Large a K E := by
  unfold Large
  exact forall_congr' fun _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun hs ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦ forall_congr' fun b ↦
      imp_congr_right fun hb ↦ by rw [he b (hs hb)]

/-- The graph returned by the recursion can replace its initial segment in a stage. -/
private theorem stage_congr {D a r K U : ZFSet.{0}} (he : ∀ b ∈ a, apply r b = apply K b)
    (h : Stage D a r U) : Stage D a K U := by
  obtain ⟨h₁, h₂, hdec, hs⟩ := h
  refine ⟨h₁, h₂, fun b hb ↦ ?_, fun i hi hl ↦ ?_⟩
  · obtain ⟨B, hfin, hba, hdec'⟩ := hdec b hb
    refine ⟨B, hfin, hba, ?_⟩
    rw [← he b hb]
    exact fun x hx y hy hxy ↦ hdec' x hx y hy fun c hc ↦ by rw [he c (hba hc)]; exact hxy c hc
  · obtain ⟨hp, hn⟩ := hs i hi ((large_congr he).mpr hl)
    exact ⟨(large_congr he).mp hp, (large_congr he).mp hn⟩

/-- A single graph in M satisfies the decision and splitting requirements at every stage. -/
theorem build_blocks {D : ZFSet.{0}} (hd : D ∈ M)
    (hsub : ∀ i ∈ aleph1In M, apply D i ⊆ i) (hs : CanSplit M D) :
    ∃ K ∈ M, ZFSet.IsFunc (aleph1In M) (powersetIn M (aleph1In M)) K ∧
      ∀ a ∈ aleph1In M, Stage D a K (apply K a) := by
  have hm : aleph1In M ∈ M := aleph1In_mem
  have hpo := powersetIn_mem hm
  have he : (∅ : ZFSet.{0}) ∈ powersetIn M (aleph1In M) :=
    (mem_powersetIn hm).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩
  obtain ⟨K, hk, hh⟩ := exists_ord_seq_of_step hm isOrdinal_aleph1In hpo he (stage_def hd) (by
    intro a ha r hr hf ih
    have hle : insert a a ⊆ aleph1In M := fun _ h ↦
      (ZFSet.mem_insert_iff.mp h).elim (fun e ↦ e.symm ▸ ha)
        (fun h' ↦ isOrdinal_aleph1In.isTransitive.mem_trans h' ha)
    have hrsub : ∀ b ∈ a, apply r b ⊆ a := by
      intro b hb x hx
      exact (ZFSet.mem_insert_iff.mp ((ih b hb).2.1 hx)).elim (fun e ↦ e.symm ▸ hb)
        (fun h ↦ (isOrdinal_aleph1In.mem ha).isTransitive.mem_trans h hb)
    obtain ⟨U, hu, hus, hdec, hsplit⟩ := hs a ha r hr hf (fun b hb ↦ (ih b hb).1) hrsub
    have h := append_stage (isOrdinal_aleph1In.mem ha) (fun b hb ↦ (ih b hb).2.1)
      (fun i hi ↦ hsub i (hle hi)) hus hdec hsplit
    exact ⟨_, (mem_powersetIn hm).mpr ⟨insert_mem (trans hm ha) hu, h.2.1.trans hle⟩, h⟩)
  obtain ⟨hkm, hkf⟩ := (mem_funsIn hm hpo).mp hk
  refine ⟨K, hkm, hkf, fun a ha ↦ stage_congr (fun b hb ↦ ?_) (hh a ha)⟩
  exact apply_restrict (isFunction_of_isFunc hkf)
    ((dom_eq_of_isFunc hkf).symm ▸ isOrdinal_aleph1In.isTransitive.mem_trans hb ha) hb

/-- A finite nonempty collection of ordinals has a last member. -/
private theorem last_ordinal {B : Set ZFSet.{0}} (hf : B.Finite)
    (ho : ∀ b ∈ B, ZFSet.IsOrdinal b) (hne : B.Nonempty) :
    ∃ b ∈ B, ∀ c ∈ B, c = b ∨ c ∈ b := by
  induction B, hf using Set.Finite.induction_on with
  | empty => exact (Set.not_nonempty_empty hne).elim
  | @insert b S _ _ ih =>
    have hbo := ho b (Set.mem_insert _ _)
    by_cases hn : S.Nonempty
    · obtain ⟨a, ha, hh⟩ := ih (fun _ h ↦ ho _ (Set.mem_insert_of_mem _ h)) hn
      have hao := ho _ (Set.mem_insert_of_mem _ ha)
      rcases hao.mem_trichotomous hbo with hab | he | hba
      · refine ⟨b, Set.mem_insert _ _, fun c hc ↦ ?_⟩
        rcases Set.mem_insert_iff.mp hc with rfl | h
        · exact Or.inl rfl
        exact Or.inr ((hh c h).elim (fun e ↦ e.symm ▸ hab)
          (fun hca ↦ hbo.isTransitive.mem_trans hca hab))
      · exact ⟨a, Set.mem_insert_of_mem _ ha, fun c hc ↦
          (Set.mem_insert_iff.mp hc).elim (fun e ↦ Or.inl (e.trans he.symm)) (hh c)⟩
      · exact ⟨a, Set.mem_insert_of_mem _ ha, fun c hc ↦
          (Set.mem_insert_iff.mp hc).elim (fun e ↦ Or.inr (e.symm ▸ hba)) (hh c)⟩
    · exact ⟨b, Set.mem_insert _ _, fun c hc ↦
        (Set.mem_insert_iff.mp hc).imp_right fun h ↦ (hn ⟨c, h⟩).elim⟩

/-- If the prediction at i escapes all finite covers by earlier blocks, it keeps doing so.
For a proposed finite cover, split at its last index and use the side outside that block. -/
theorem large_persists {D K i : ZFSet.{0}} (hs : ∀ x ∈ aleph1In M, Stage D x K (apply K x))
    (hi : i ∈ aleph1In M) (hl : Large i K (apply D i)) :
    ∀ a ∈ aleph1In M, Large a K (apply D i) := by
  intro a
  induction a using ZFSet.inductionOn with
  | _ a ih =>
    intro ha B hf hba
    by_cases hbi : B ⊆ i.toSet
    · exact hl B hf hbi
    have hbo : ∀ b ∈ B, ZFSet.IsOrdinal b := fun _ hb ↦
      (isOrdinal_aleph1In.mem ha).mem (hba hb)
    obtain ⟨b, hb, hmax⟩ := last_ordinal hf hbo (by
      by_contra he
      exact hbi fun c hc ↦ (he ⟨c, hc⟩).elim)
    have hbw := isOrdinal_aleph1In.isTransitive.mem_trans (hba hb) ha
    have hib : i ∈ insert b b := by
      rcases (isOrdinal_aleph1In.mem hi).mem_trichotomous (hbo b hb) with h | h | h
      · exact ZFSet.mem_insert_of_mem _ h
      · exact ZFSet.mem_insert_iff.mpr (Or.inl h)
      · exact (hbi fun c hc ↦ (hmax c hc).elim (fun e ↦ e.symm ▸ h)
          (fun hcb ↦ (isOrdinal_aleph1In.mem hi).isTransitive.mem_trans hcb h)).elim
    have hneg := ((hs b hbw).2.2.2 i hib (ih b (hba hb) hbw)).2
    obtain ⟨x, hx, he⟩ := hneg (B \ {b}) hf.sdiff (fun c hc ↦
      (hmax c hc.1).resolve_left fun e ↦ hc.2 (Set.mem_singleton_iff.mpr e))
    obtain ⟨hxi, hxb⟩ := ZFSet.mem_sdiff.mp hx
    refine ⟨x, hxi, fun c hc ↦ ?_⟩
    by_cases h : c = b
    · exact h.symm ▸ hxb
    · exact he c ⟨hc, h⟩

/-- Every later basic neighbourhood meets a large prediction. -/
theorem large_trace {D K : ZFSet.{0}} (hs : ∀ x ∈ aleph1In M, Stage D x K (apply K x)) :
    ∀ i ∈ aleph1In M, Large i K (apply D i) →
      ∀ x ∈ aleph1In M, i ∈ insert x x → Large x K (apply D i ∩ apply K x) :=
  fun i hi hl x hx hix ↦ ((hs x hx).2.2.2 i hix (large_persists hs hi hl x hx)).1

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
