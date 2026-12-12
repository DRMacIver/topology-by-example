/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0562.Shells
public import TopologyByExample.Forcing.Internal.SouslinTree

/-!
# Scheduling each splitting requirement after the stage it concerns

Inside the model inject triples of a stage, a splitting set and a dummy index
into the first uncountable ordinal. Fixing the first two components still gives
an unbounded set of stages. The copies of a label at stage zero leave
uncountably many coordinates available for clopen tests.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {A κ a j : ZFSet.{0}}

private def fibre (j A κ a : ZFSet.{0}) :=
  ZFSet.pairSep (fun d b ↦ ∃ w ∈ A.prod κ, w = ZFSet.pair a d ∧ ZFSet.pair w b ∈ j) κ κ

private theorem fibre_mem (ha : a ∈ A) (hA : A ∈ M) (hk : κ ∈ M) (hj : j ∈ M) :
    fibre j A κ a ∈ M := by
  apply pairSep_mem _ hk hk
  have t := trans (M := M)
  have n := nonempty (M := M)
  have eq : ∀ d b, (∃ w ∈ A.prod κ, w = ZFSet.pair a d ∧ ZFSet.pair w b ∈ j) ↔
      ∃ w ∈ A.prod κ, ∃ x ∈ A, x = a ∧ w = ZFSet.pair x d ∧ ZFSet.pair w b ∈ j :=
    fun _ _ ↦ ⟨by rintro ⟨w, hw, h, e⟩; exact ⟨w, hw, a, ha, rfl, h, e⟩,
      by rintro ⟨w, hw, x, _, rfl, h, e⟩; exact ⟨w, hw, h, e⟩⟩
  simp_rw [eq]
  exact (Delta0Pred.bex_const t (prod_mem hA hk) (Delta0Pred.bex_const t hA
    ((Delta0Pred.eq_const (t hA ha) 0).and ((Delta0Pred.isPair t n 0 2 1).and
      (Delta0Pred.pair_mem_const t n hj 1 3))))).toDefinable

private theorem mem_fibre {b d : ZFSet.{0}} (ha : a ∈ A) :
    ZFSet.pair d b ∈ fibre j A κ a ↔
      d ∈ κ ∧ b ∈ κ ∧ ZFSet.pair (ZFSet.pair a d) b ∈ j := by
  rw [fibre, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨x, hx, y, hy, e, w, _, rfl, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨hx, hy, h⟩
  · rintro ⟨hd, hb, h⟩
    exact ⟨d, hd, b, hb, rfl, _, ZFSet.pair_mem_prod.mpr ⟨ha, hd⟩, rfl, h⟩

private theorem column (ha : a ∈ A) (hA : A ∈ M) (hj : j ∈ M)
    (hi : IsInjection (A.prod (aleph1In M)) (aleph1In M) j) :
    ∃ I ∈ M, I ⊆ aleph1In M ∧ ¬ IsCountableIn M I ∧
      ∀ b ∈ I, ∃ d ∈ aleph1In M, ZFSet.pair (ZFSet.pair a d) b ∈ j := by
  let κ := aleph1In M
  have hk : κ ∈ M := aleph1In_mem
  let F := fibre j A κ a
  have hf : F ∈ M := fibre_mem ha hA hk hj
  have sub : ran F ⊆ κ := by
    intro b hb
    obtain ⟨d, hd⟩ := mem_ran.mp hb
    exact ((mem_fibre ha).mp hd).2.1
  refine ⟨ran F, ran_mem hf, sub, ?_, ?_⟩
  · intro h
    apply not_isCountableIn_aleph1In (M := M)
    apply isCountableIn_of_hasInjectionIn hk (ran_mem hf) _ h
    refine ⟨F, hf, ⟨?_, ?_⟩, ?_⟩
    · intro p hp
      obtain ⟨d, hd, b, hb, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hd, mem_ran.mpr ⟨_, hp⟩⟩
    · intro d hd
      obtain ⟨b, hb, hu⟩ := hi.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨ha, hd⟩)
      have hb' := (ZFSet.pair_mem_prod.mp (hi.1.1 hb)).2
      exact ⟨b, (mem_fibre ha).mpr ⟨hd, hb', hb⟩, fun y hy ↦ hu _ ((mem_fibre ha).mp hy).2.2⟩
    · intro d hd e he b hb h₁ h₂
      exact (ZFSet.pair_inj.mp (hi.2 _ (ZFSet.pair_mem_prod.mpr ⟨ha, hd⟩)
        _ (ZFSet.pair_mem_prod.mpr ⟨ha, he⟩) _ (sub hb)
        ((mem_fibre ha).mp h₁).2.2 ((mem_fibre ha).mp h₂).2.2)).2
  · intro b hb
    obtain ⟨d, hd⟩ := mem_ran.mp hb
    exact ⟨d, ((mem_fibre ha).mp hd).1, ((mem_fibre ha).mp hd).2.2⟩

/-- Internally schedule all small splitting requirements, with uncountably
many stages either unassigned or using the empty initial segment. -/
theorem exists_schedule {𝒮 : ZFSet.{0}} (hs : 𝒮 ∈ M) (hi : HasInjectionIn M 𝒮 (aleph1In M)) :
    ∃ L ∈ M, (∀ β ∈ aleph1In M, ∀ α ∈ β, ∀ S ∈ 𝒮, ∀ γ ∈ β, ∀ T ∈ 𝒮,
      ZFSet.pair β (ZFSet.pair α S) ∈ L → ZFSet.pair β (ZFSet.pair γ T) ∈ L → α = γ ∧ S = T) ∧
    (∀ α ∈ aleph1In M, ∀ S ∈ 𝒮, ∃ β ∈ aleph1In M, α ∈ β ∧
      ZFSet.pair β (ZFSet.pair α S) ∈ L) ∧
    ∃ I ∈ M, I ⊆ aleph1In M ∧ ¬ IsCountableIn M I ∧
      ∀ β ∈ I, ∀ α ∈ β, ∀ S ∈ 𝒮, ZFSet.pair β (ZFSet.pair α S) ∈ L → α = ∅ := by
  let κ := aleph1In M
  have hk : κ ∈ M := aleph1In_mem
  have ho : κ.IsOrdinal := isOrdinal_aleph1In
  by_cases h : ∃ S, S ∈ 𝒮
  case neg =>
    exact ⟨∅, empty_mem M, fun _ _ _ _ S hS ↦ (h ⟨S, hS⟩).elim,
      fun _ _ S hS ↦ (h ⟨S, hS⟩).elim, κ, hk, fun _ h ↦ h,
      not_isCountableIn_aleph1In, fun _ _ _ _ S hS ↦ (h ⟨S, hS⟩).elim⟩
  obtain ⟨S₀, h₀⟩ := h
  let A := κ.prod 𝒮
  have hA : A ∈ M := prod_mem hk hs
  have hprod := hasInjectionIn_card_prod_self hk isCardinalIn_aleph1In omega_subset_aleph1In
  have hAK : HasInjectionIn M A κ := hasInjectionIn_trans hA (prod_mem hk hk) hk
    (hasInjectionIn_prod_map hk hs hk hk (hasInjectionIn_refl hk) hi) hprod
  have hp := prod_mem hA hk
  obtain ⟨f, hf, hin⟩ := hasInjectionIn_trans hp (prod_mem hk hk) hk
    (hasInjectionIn_prod_map hA hk hk hk hAK (hasInjectionIn_refl hk)) hprod
  let L := ZFSet.pairSep (fun b a ↦ ∃ w ∈ A.prod κ, ∃ d ∈ κ,
    w = ZFSet.pair a d ∧ ZFSet.pair w b ∈ f) κ A
  have hL : L ∈ M := by
    apply pairSep_mem _ hk hA
    exact (Delta0Pred.bex_const trans hp (Delta0Pred.bex_const trans hk
      ((Delta0Pred.isPair trans nonempty 3 0 1).and
       (Delta0Pred.pair_mem_const trans nonempty hf 1 2)))).toDefinable
  have get {b a} (h : ZFSet.pair b a ∈ L) :
      ∃ w ∈ A.prod κ, ∃ d, w = ZFSet.pair a d ∧ ZFSet.pair w b ∈ f := by
    obtain ⟨b', _, a', _, e, w, hw, d, _, hwd, hfw⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨w, hw, d, hwd, hfw⟩
  refine ⟨L, hL, ?_, ?_, ?_⟩
  · intro b hb a _ S _ c _ T _ h1 h2
    obtain ⟨u, hu, d, rfl, hdu⟩ := get h1
    obtain ⟨v, hv, e, rfl, hev⟩ := get h2
    exact ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (hin.2 _ hu _ hv b hb hdu hev)).1
  · intro a ha S hS
    have hap : ZFSet.pair a S ∈ A := ZFSet.pair_mem_prod.mpr ⟨ha, hS⟩
    obtain ⟨I, hI, hsub, huc, mem⟩ := column hap hA hf hin
    have hsucc := isLimitOrdinal_aleph1In.2.2 a ha
    have large : ¬ I ⊆ insert a a := fun hle ↦ huc (isCountableIn_of_subset hI
      (trans hk hsucc) hle (isCountableIn_of_mem_aleph1In hsucc))
    obtain ⟨b, hb, hba⟩ := Set.not_subset.mp (show ¬ I.toSet ⊆ (insert a a).toSet from large)
    have hab : a ∈ b := by
      rcases (ho.mem ha).mem_trichotomous (ho.mem (hsub hb)) with e | e | e
      · exact e
      · exact (hba (ZFSet.mem_insert_iff.mpr (.inl e.symm))).elim
      · exact (hba (ZFSet.mem_insert_of_mem _ e)).elim
    obtain ⟨d, hd, hd'⟩ := mem b hb
    exact ⟨b, hsub hb, hab, ZFSet.mem_pairSep.mpr ⟨b, hsub hb, _, hap, rfl,
      _, ZFSet.pair_mem_prod.mpr ⟨hap, hd⟩, d, hd, rfl, hd'⟩⟩
  · have ze : (∅ : ZFSet) ∈ κ := omega_subset_aleph1In (zfNat_mem_omega 0)
    have hz : ZFSet.pair ∅ S₀ ∈ A := ZFSet.pair_mem_prod.mpr ⟨ze, h₀⟩
    obtain ⟨I, hI, hsub, huc, mem⟩ := column hz hA hf hin
    refine ⟨I, hI, hsub, huc, fun b hb a _ S _ H ↦ ?_⟩
    obtain ⟨d, hd, hd'⟩ := mem b hb
    obtain ⟨w, hw, e, rfl, he⟩ := get H
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (hin.2 _ hw _
      (ZFSet.pair_mem_prod.mpr ⟨hz, hd⟩) _ (hsub hb) he hd')).1).1

end TopologyByExample.OpenProblems.Solutions.TbeOp0562
