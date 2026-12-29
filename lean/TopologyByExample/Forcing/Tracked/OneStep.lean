/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Guesses

/-!
# Neighbourhoods of a point across a splitting

A basic neighbourhood at a successor stage can be refined using earlier tests
and finitely many questions about the one coordinate splitting the point.
If the point was already terminal there are no such questions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {H a b x A B : ZFSet.{u}}

/-- The information needed at the new coordinate after all locally decided
questions about other nodes have been absorbed into an earlier neighbourhood. -/
def Decide (V : Set ZFSet.{u}) [TransitiveModel V] (H a x y : ZFSet.{u})
    (E : Set ZFSet.{u}) : Prop :=
  restrict x a ∈ nodes V a → ∀ i ∈ E, read H a (restrict x a) y = i ↔ apply x a = i

private theorem single_step (h : Splits V H (insert a a)) (ha : a ∈ V)
    (hA : A ∈ lits V H (insert a a)) (hx : x ∈ A) :
    ∃ B ∈ base V H a, x ∈ B ∧ ∃ E : Set ZFSet.{u}, E.Finite ∧ (∀ i ∈ E, i ∈ ZFSet.omega) ∧
      ∀ y ∈ B, Decide V H a x y E → y ∈ A := by
  have hp := lits_sub hA hx
  obtain ⟨b, hb, s, hs, i, hi, hl⟩ := (mem_lits h.mem (insert_mem ha ha)).mp hA
  rcases ZFSet.mem_insert_iff.mp hb with rfl | hba
  · by_cases he : restrict x b = s
    · subst s
      have hv := h.on_node b hb _ hs _ hp rfl
      refine ⟨_, base_top h.mem ha, hp, {i}, Set.finite_singleton _,
        by simpa only [Set.mem_singleton_iff, forall_eq] using hi, fun y hy hd ↦ ?_⟩
      have hd' := hd hs i rfl
      rw [← hv] at hd'
      rcases hl with rfl | rfl
      · exact mem_test.mpr ⟨hy, hd'.mpr (mem_test.mp hx).2⟩
      · exact ZFSet.mem_sdiff.mpr ⟨hy, fun hm ↦ (ZFSet.mem_sdiff.mp hx).2
          (mem_test.mpr ⟨hp, hd'.mp (mem_test.mp hm).2⟩)⟩
    obtain ⟨B, hm, hxB, hd⟩ := h.off_node b hb s hs x hp he
    exact ⟨_, hm, hxB, ∅, Set.finite_empty, fun _ hi ↦ hi.elim,
      fun y hy _ ↦ hl.same (base_sub hm hy) hx (hd y hy)⟩
  · exact ⟨_, lit_basic h.mem ha ((mem_lits h.mem ha).mpr ⟨b, hba, s, hs, i, hi, hl⟩),
      hx, ∅, Set.finite_empty, fun _ hi ↦ hi.elim, fun _ hy _ ↦ hy⟩

private theorem finite_step (h : Splits V H (insert a a)) (ha : a ∈ V) (hx : x ∈ paths V)
    {S : Set ZFSet.{u}} (hf : S.Finite) (hl : ∀ A ∈ S, A ∈ lits V H (insert a a) ∧ x ∈ A) :
    ∃ B ∈ base V H a, x ∈ B ∧ ∃ E : Set ZFSet.{u}, E.Finite ∧ (∀ i ∈ E, i ∈ ZFSet.omega) ∧
      ∀ y ∈ B, Decide V H a x y E → ∀ A ∈ S, y ∈ A := by
  induction S, hf using Set.Finite.induction_on with
  | empty =>
    exact ⟨_, base_top h.mem ha, hx, ∅, Set.finite_empty, fun _ h ↦ h.elim,
      fun _ _ _ _ h ↦ h.elim⟩
  | @insert A S _ _ ih =>
    obtain ⟨B, hb, hxb, E, he, hw, hd⟩ := ih fun z hz ↦ hl z (.inr hz)
    obtain ⟨C, hc, hxc, F, hf, hw', hd'⟩ := single_step h ha (hl A (.inl rfl)).1 (hl A (.inl rfl)).2
    refine ⟨_, base_inter h.mem ha hb hc, ZFSet.mem_inter.mpr ⟨hxb, hxc⟩, E ∪ F,
      he.union hf, fun i hi ↦ hi.elim (hw i) (hw' i), ?_⟩
    rintro y hy hD U (rfl | hu)
    · exact hd' y (ZFSet.mem_inter.mp hy).2 (fun hs i hi ↦ hD hs i (.inr hi))
    · exact hd y (ZFSet.mem_inter.mp hy).1 (fun hs i hi ↦ hD hs i (.inl hi)) U hu

theorem Splits.one_step (h : Splits V H (insert a a)) (ha : a ∈ V)
    (hA : A ∈ base V H (insert a a)) (hx : x ∈ A) :
    ∃ B ∈ base V H a, x ∈ B ∧ ∃ E : Set ZFSet.{u}, E.Finite ∧ (∀ i ∈ E, i ∈ ZFSet.omega) ∧
      ∀ y ∈ B, Decide V H a x y E → y ∈ A := by
  have hp := base_sub hA hx
  have ha' := insert_mem ha ha
  obtain ⟨d, hd, rfl⟩ := (mem_base h.mem ha').mp hA
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff (lits_mem h.mem ha')).mp hd
  obtain ⟨B, hb, hxb, E, he, hw, hu⟩ := finite_step h ha hp hf
    fun A hz ↦ ⟨hs hz, (mem_meet.mp hx).2 A hz⟩
  exact ⟨_, hb, hxb, E, he, hw, fun y hy hD ↦
    mem_meet.mpr ⟨base_sub hb hy, hu y hy hD⟩⟩

/-- Induction up the sequence of projections starting from an arbitrary stage. -/
theorem climb {P : ZFSet.{u} → Prop} (ha : ZFSet.IsOrdinal a) (ho : ZFSet.IsOrdinal b)
    (hab : a ⊆ b) (h : P a) (hs : ∀ c ∈ b, a ⊆ c → P c → P (insert c c))
    (hl : ∀ c, c ⊆ b → IsLimitOrdinal c → a ∈ c → (∀ d ∈ c, a ⊆ d → P d) → P c) : P b := by
  induction b using ZFSet.inductionOn with
  | _ b ih =>
    rcases (ha.subset_iff_eq_or_mem ho).mp hab with rfl | hm
    · exact h
    have hprev (c) (hc : c ∈ b) (he : a ⊆ c) : P c :=
      ih c hc (ho.mem hc) he (fun d hd ↦ hs d (ho.isTransitive.mem_trans hd hc))
        (fun d hd ↦ hl d (fun _ hz ↦ ho.subset_of_mem hc (hd hz)))
    by_cases hlim : ∀ c ∈ b, insert c c ∈ b
    · exact hl b subset_rfl ⟨ho, fun he ↦ ZFSet.notMem_empty _ (he ▸ hm), hlim⟩ hm hprev
    push Not at hlim
    obtain ⟨c, hc, he⟩ := hlim
    have hcb := eq_succ_of_notMem ho hc he
    have hac : a ⊆ c := by
      rw [← hcb] at hm
      rcases ZFSet.mem_insert_iff.mp hm with rfl | h'
      · exact subset_rfl
      exact (ho.mem hc).subset_of_mem h'
    exact hcb ▸ hs c hc hac (hprev c hc hac)

/-- A point terminal by height `a` has a local base at that height. -/
theorem Splits.at_terminal (h : Splits V H (aleph1In V)) (hx : x ∈ ends V)
    (ha : a ∈ aleph1In V) (hf : dom x ⊆ a)
    (hA : A ∈ base V H (aleph1In V)) (hm : x ∈ A) :
    ∃ B ∈ base V H a, x ∈ B ∧ B ⊆ A := by
  have ho := isOrdinal_aleph1In (M := V)
  have hao := ho.mem ha
  have hs : ∀ b, b ⊆ aleph1In V → ZFSet.IsOrdinal b → b ∈ V := by
    intro b hb hbo
    rcases (hbo.subset_iff_eq_or_mem ho).mp hb with rfl | he
    · exact aleph1In_mem
    exact trans aleph1In_mem he
  let P (b : ZFSet.{u}) := ∀ U ∈ base V H b, x ∈ U → ∃ B ∈ base V H a, x ∈ B ∧ B ⊆ U
  refine climb (P := P) hao ho (ho.subset_of_mem ha)
    (fun U hu hxu ↦ ⟨_, hu, hxu, subset_rfl⟩) ?_ ?_ A hA hm
  · intro b hb hab ih U hu hxu
    have hb' := ho.subset_of_mem (isLimitOrdinal_aleph1In.2.2 b hb)
    obtain ⟨C, hc, hxc, E, -, -, hd⟩ := (h.sub hb').one_step (trans aleph1In_mem hb) hu hxu
    obtain ⟨B, hB, hxB, hn⟩ := ih _ hc hxc
    refine ⟨B, hB, hxB, fun y hy ↦ hd y (hn hy) fun h' ↦ ?_⟩
    have he := (mem_ends.mp hx).1.full (show dom x ⊆ b from fun _ hz ↦ hab (hf hz))
    rw [he] at h'
    exact ((mem_ends.mp hx).2 (mem_branches.mp (mem_nodes.mp h').1).2).elim
  · intro b hb hl _ ih U hu hxu
    obtain ⟨c, hc, hC⟩ := base_limit h.mem (hs b hb hl.1) hl hu
    rcases hao.subset_total (hl.1.mem hc) with h' | h'
    · exact ih c hc h' U hC hxu
    exact ⟨_, base_mono h.mem (trans aleph1In_mem (hb hc)) (trans aleph1In_mem ha) h' hC,
      hxu, subset_rfl⟩

end TopologyByExample.Forcing.Tracked
