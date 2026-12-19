/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Proper.LaverDecision

/-!
# Choosing successor labels and Laver conditions

First select a label of bounded size at each immediate successor
where it is needed. On any retained set of successors a second
internal selector gives corresponding conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.AgreementNode

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {T t D A B S b : ZFSet.{u}}

/-- Extending a fixed sequence at its next coordinate is bounded-definable. -/
theorem delta0_snoc (ht : t ∈ M) (i j : ℕ) :
    Delta0Pred M fun ρ ↦ ρ j = snoc t (ρ i) := by
  have h := trans (M := M)
  have hn := nonempty (M := M)
  have hd := dom_mem ht
  have hp : Delta0Pred M (fun ρ ↦
      (∀ x ∈ ρ j, x = ZFSet.pair (dom t) (ρ i) ∨ x ∈ t) ∧
      ZFSet.pair (dom t) (ρ i) ∈ ρ j ∧ t ⊆ ρ j) :=
    (Delta0Pred.ball h j (((Delta0Pred.isPair h hn 0 (i + 2) 1).spec hd).or
      (Delta0Pred.mem_const ht 0))).and
    (((Delta0Pred.pair_mem h hn 0 (i + 1) (j + 1)).spec hd).and
      ((Delta0Pred.subset h hn 0 (j + 1)).spec ht))
  refine hp.of_iff fun ρ _ ↦ ⟨fun ⟨hx, hp, hs⟩ ↦ ZFSet.ext fun x ↦ ?_, fun he ↦ ?_⟩
  · rw [mem_snoc]
    exact ⟨hx x, fun h ↦ h.elim (fun e ↦ e.symm ▸ hp) (fun hm ↦ hs hm)⟩
  rw [he]
  exact ⟨fun _ hx ↦ mem_snoc.mp hx, mem_snoc.mpr (.inl rfl), subset_snoc _ _⟩

/-- Membership of a triple in the relation used for decisions. -/
theorem delta0_label (hD : D ∈ M) (i j k : ℕ) :
    Delta0Pred M fun ρ ↦ ZFSet.pair (ρ i) (ZFSet.pair (ρ j) (ρ k)) ∈ D := by
  have h := trans (M := M)
  have hn := nonempty (M := M)
  have hd : Delta0Pred M (fun ρ ↦ ∃ p ∈ ran D, p = ZFSet.pair (ρ j) (ρ k) ∧
      ZFSet.pair (ρ i) p ∈ D) :=
    Delta0Pred.bex_const h (ran_mem hD) ((Delta0Pred.isPair h hn (j + 1) (k + 1) 0).and
      (Delta0Pred.pair_mem_const h hn hD (i + 1) 0))
  exact hd.of_iff fun _ _ ↦ ⟨fun ⟨_, _, e, hm⟩ ↦ e ▸ hm,
    fun hm ↦ ⟨_, mem_ran.mpr ⟨_, hm⟩, rfl, hm⟩⟩

/-- Admitting an injection into a fixed set is definable in the model. -/
theorem definable_width (hb : b ∈ M) (i : ℕ) :
    DefinablePred M fun ρ ↦ HasInjectionIn M (ρ i) b :=
  DefinablePred.ex ((Delta0Pred.isInjection trans nonempty (i + 2) 0 1).spec hb).toDefinable

/-- Select a bounded label for each index in a set of successors. -/
theorem labels (hT : IsLaverTree M T) (ht : t ∈ T) (hb : b ∈ M)
    (hB : B ∈ M) (hD : D ∈ M) (hS : S ∈ M)
    (hs : ∀ k ∈ S, snoc t k ∈ T)
    (hex : ∀ k ∈ S, ∃ V, (laverPoset M).Le V T ∧ IsLaverStem V (snoc t k) ∧
      ∃ a ∈ B, HasInjectionIn M a b ∧ ZFSet.pair V (ZFSet.pair k a) ∈ D) :
    ∃ A ∈ M, ZFSet.IsFunc S B A ∧ ∀ k ∈ S, HasInjectionIn M (apply A k) b ∧
      ∃ V ∈ laverP M, (laverPoset M).Le V T ∧ IsLaverStem V (snoc t k) ∧
        ZFSet.pair V (ZFSet.pair k (apply A k)) ∈ D := by
  let P (k a : ZFSet.{u}) := HasInjectionIn M a b ∧ ∃ u ∈ T, u = snoc t k ∧
    ∃ V ∈ laverP M, ((laverPoset M).Le V T ∧ IsLaverStem V u) ∧
      ZFSet.pair V (ZFSet.pair k a) ∈ D
  have hp : Definable2 M P :=
    (definable_width hb 1).and (DefinablePred.bex_const trans hT.1
      ((delta0_snoc (trans hT.1 ht) 1 0).toDefinable.and
      (DefinablePred.bex_const trans laverP_mem
        (((definable2_laver_le_stem hT).reindex (fun | 0 => 1 | _ => 0)).and
          (delta0_label hD 0 2 3).toDefinable))))
  obtain ⟨A, hA, hf, ha⟩ := exists_selector_of_definable hS hB hp fun k hk ↦ by
    obtain ⟨V, hV, hstem, a, ha, hw, hd⟩ := hex k hk
    exact ⟨a, ha, hw, _, hs _ hk, rfl, V, hV.mem_left, ⟨hV, hstem⟩, hd⟩
  refine ⟨A, hA, hf, fun k hk ↦ ?_⟩
  obtain ⟨hw, _, _, rfl, V, hV, ⟨hv, hstem⟩, hd⟩ := ha k hk
  exact ⟨hw, V, hV, hv, hstem, hd⟩

/-- Given selected labels and a retained set of indices, choose witnessing
conditions indexed by the immediate successors themselves. -/
theorem conditions {R : ZFSet.{u}} (hT : IsLaverTree M T) (ht : t ∈ T)
    (hD : D ∈ M) (hs : ∀ k ∈ S, snoc t k ∈ T)
    (hA : A ∈ M) (hf : ZFSet.IsFunc S B A)
    (ha : ∀ k ∈ S, ∃ V ∈ laverP M, (laverPoset M).Le V T ∧ IsLaverStem V (snoc t k) ∧
      ZFSet.pair V (ZFSet.pair k (apply A k)) ∈ D)
    (hR : R ∈ M) (hrs : R ⊆ S) :
    ∃ I, (∀ u, u ∈ I ↔ ∃ k ∈ R, u = snoc t k) ∧
      ∃ F ∈ M, ZFSet.IsFunc I (laverP M) F ∧
        ∀ u ∈ I, ((laverPoset M).Le (apply F u) T ∧ IsLaverStem (apply F u) u) ∧
          ∃ k ∈ R, u = snoc t k ∧ ZFSet.pair (apply F u) (ZFSet.pair k (apply A k)) ∈ D := by
  let I := ZFSet.sep (fun u ↦ ∃ k ∈ R, u = snoc t k) T
  have htM := trans hT.1 ht
  have hd : Definable1 M (fun u ↦ ∃ k ∈ R, u = snoc t k) :=
    (Delta0Pred.bex_const trans hR (delta0_snoc htM 0 1)).toDefinable
  have hI : I ∈ M := sep_mem_of_definable hd hT.1
  have hi (u) : u ∈ I ↔ ∃ k ∈ R, u = snoc t k := by
    refine ⟨fun hu ↦ (ZFSet.mem_sep.mp hu).2, ?_⟩
    rintro ⟨k, hk, rfl⟩
    exact ZFSet.mem_sep.mpr ⟨hs _ (hrs hk), k, hk, rfl⟩
  let P (u V : ZFSet.{u}) := ((laverPoset M).Le V T ∧ IsLaverStem V u) ∧
    ∃ k ∈ R, u = snoc t k ∧ ∃ a ∈ ran A, ZFSet.pair k a ∈ A ∧
      ZFSet.pair V (ZFSet.pair k a) ∈ D
  have hp : Definable2 M P :=
    (definable2_laver_le_stem hT).and (Delta0Pred.bex_const trans hR
      ((delta0_snoc htM 0 1).and (Delta0Pred.bex_const trans (ran_mem hA)
        ((Delta0Pred.pair_mem_const trans nonempty hA 1 0).and
          (delta0_label hD 3 1 0))))).toDefinable
  obtain ⟨F, hF, hf', hw⟩ := exists_selector_of_definable hI laverP_mem hp fun u hu ↦ by
    obtain ⟨k, hk, rfl⟩ := (hi _).mp hu
    obtain ⟨V, hV, hv, hs, hd⟩ := ha k (hrs hk)
    have hm := pair_apply_mem (isFunction_of_isFunc hf)
      (show k ∈ dom A by rw [dom_eq_of_isFunc hf]; exact hrs hk)
    exact ⟨V, hV, ⟨hv, hs⟩, k, hk, rfl, _, mem_ran.mpr ⟨_, hm⟩, hm, hd⟩
  refine ⟨I, hi, F, hF, hf', fun u hu ↦ ?_⟩
  obtain ⟨hv, k, hk, he, a, _, hka, hd⟩ := hw _ hu
  exact ⟨hv, k, hk, he, (apply_eq_of_mem (isFunction_of_isFunc hf) hka).symm ▸ hd⟩

end TopologyByExample.Forcing.AgreementNode
