/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.TreeSpec
public import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.AddOmegaTwo.Closed
import TopologyByExample.Forcing.CohenSymmetry.Sequence
import TopologyByExample.Forcing.PPoint.Recursion

/-!
# Hereditary supports for the finite-support random iteration

A condition refers to countably many earlier conditions through its tree names.
Iterating this operation inside the model yields a countable closed family
containing any prescribed countable set of conditions. Its set of stages
is countable in the same model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {e A Y D F I : ZFSet.{u}}

/-- A family containing the original conditions and every condition used by
the names occurring in members of the family. -/
def Hereditary (e A Y : ZFSet.{u}) : Prop :=
  A ⊆ Y ∧ ∀ p ∈ Y, ∀ β ξ, ZFSet.pair β ξ ∈ p → ∀ s ∈ rndBinSeqs,
    ∀ t ∈ apply (apply (apply e β) ξ) s, t ∈ Y

private theorem mem_value {t f i : ZFSet.{u}} :
    t ∈ apply f i ↔ ∃ S, ZFSet.pair i S ∈ f ∧ t ∈ S := by
  rw [apply, ZFSet.mem_sUnion]
  exact ⟨fun ⟨S, h, ht⟩ ↦ ⟨S, (ZFSet.mem_sep.mp h).2, ht⟩,
    fun ⟨S, h, ht⟩ ↦ ⟨S, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨i, h⟩, h⟩, ht⟩⟩

/-- The conditions read at one stage of a finite condition are all in the given family. -/
private def ReadsAt (B e p β Y : ZFSet.{u}) : Prop :=
  ∀ ξ, ZFSet.pair β ξ ∈ p → ∀ s ∈ B, ∀ t ∈ apply (apply (apply e β) ξ) s, t ∈ Y

private theorem readsAt_delta (B e p β Y : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ReadsAt (ρ B) (ρ e) (ρ p) (ρ β) (ρ Y)) := by
  have d : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∀ ξ ∈ ran (ρ p), ZFSet.pair (ρ β) ξ ∈ ρ p →
      ∀ b ∈ ran (ρ e), ZFSet.pair (ρ β) b ∈ ρ e →
      ∀ τ ∈ ran b, ZFSet.pair ξ τ ∈ b →
      ∀ s ∈ ρ B, ∀ S ∈ ran τ, ZFSet.pair s S ∈ τ → S ⊆ ρ Y) :=
    PureDelta0.ball_ran p ((PureDelta0.pair_mem (β + 1) 0 (p + 1)).imp
      (PureDelta0.ball_ran (e + 1) ((PureDelta0.pair_mem (β + 2) 0 (e + 2)).imp
        (PureDelta0.ball_ran 0 ((PureDelta0.pair_mem 2 0 1).imp
          (PureDelta0.ball (B + 3) (PureDelta0.ball_ran 1
            ((PureDelta0.pair_mem 1 0 2).imp (PureDelta0.subset 0 (Y + 5))))))))))
  refine d.of_iff fun ρ ↦ ⟨?_, ?_⟩
  · intro h ξ hξ s hs t ht
    obtain ⟨S, hS, ht⟩ := mem_value.mp ht
    obtain ⟨τ, hτ, hS⟩ := mem_value.mp hS
    obtain ⟨b, hb, hτ⟩ := mem_value.mp hτ
    exact h ξ (mem_ran.mpr ⟨_, hξ⟩) hξ b (mem_ran.mpr ⟨_, hb⟩) hb τ
      (mem_ran.mpr ⟨_, hτ⟩) hτ s hs S (mem_ran.mpr ⟨_, hS⟩) hS ht
  intro h ξ _ hξ b _ hb τ _ hτ s hs S _ hS t ht
  exact h ξ hξ s hs t (mem_value.mpr ⟨S, mem_value.mpr ⟨τ, mem_value.mpr
    ⟨b, hb, hτ⟩, hS⟩, ht⟩)

private theorem reads_delta (B e p Y : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ β ξ, ZFSet.pair β ξ ∈ ρ p →
      ∀ s ∈ ρ B, ∀ t ∈ apply (apply (apply (ρ e) β) ξ) s, t ∈ ρ Y) := by
  refine (PureDelta0.ball_dom p
    (readsAt_delta (B + 1) (e + 1) (p + 1) 0 (Y + 1))).of_iff fun _ ↦ ?_
  exact ⟨fun h β ξ hξ ↦ h β (mem_dom.mpr ⟨_, hξ⟩) ξ hξ, fun h β _ ↦ h β⟩

/-- The hereditary support condition is definable with the stage enumerations as parameter. -/
theorem definable_hereditary (he : e ∈ M) : Definable2 M (Hereditary e) := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have d := ((PureDelta0.subset 0 1).and
    (PureDelta0.ball 1 (reads_delta 3 4 0 2))).toDefinable2
      (M := M) [rndBinSeqs, e] (by
        intro z hz
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
  exact d.of_iff fun _ _ ↦ Iff.rfl

/-- A countable family of finite conditions uses countably many stages. -/
theorem stages_countable (hY : Y ∈ cntSubsetsIn M (fsDomain M (aleph2In M))) :
    dom (ZFSet.sUnion Y) ∈ cntSubsetsIn M (aleph2In M) := by
  obtain ⟨hy, hsub, hc⟩ := (mem_cntSubsetsIn (fsDomain_mem aleph2In_mem)).mp hY
  refine (mem_cntSubsetsIn aleph2In_mem).mpr ⟨dom_mem (sUnion_mem hy), ?_,
    hasInjectionIn_dom_sUnion omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) hy hc
      (fun p hp ↦ isCountableIn_of_isFiniteIn (dom_mem (trans hy hp))
        ((mem_fsDomain aleph2In_mem).mp (hsub hp)).2.2.2)⟩
  intro β hβ
  obtain ⟨ξ, hξ⟩ := mem_dom.mp hβ
  obtain ⟨p, hp, h⟩ := ZFSet.mem_sUnion.mp hξ
  exact (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp (hsub hp)).2.1 h)).1

private theorem union_values (hd : D ∈ M) (hi : I ∈ M) (hc : IsCountableIn M I)
    (hf : F ∈ M) (h : ZFSet.IsFunc I (cntSubsetsIn M D) F) :
    ZFSet.sUnion (ran F) ∈ cntSubsetsIn M D := by
  have hr (W : ZFSet.{u}) (hw : W ∈ ran F) : W ⊆ D ∧ IsCountableIn M W := by
    obtain ⟨_, hp⟩ := mem_ran.mp hw
    exact ((mem_cntSubsetsIn hd).mp (ZFSet.pair_mem_prod.mp (h.1 hp)).2).2
  refine (mem_cntSubsetsIn hd).mpr ⟨sUnion_mem (ran_mem hf), ?_,
    isCountableIn_sUnion_of_isCountableIn (ran_mem hf)
      (isCountableIn_of_hasInjectionIn (ran_mem hf) hi (hasInjectionIn_ran_of_func hi hf h) hc)
      (fun W hw ↦ (hr W hw).2)⟩
  intro p hp
  obtain ⟨W, hw, hp⟩ := ZFSet.mem_sUnion.mp hp
  exact (hr W hw).1 hp

/-- Choose a single countable bound for countably many upward closed requirements. -/
theorem common_bound (hd : D ∈ M) (hi : I ∈ M) (hc : IsCountableIn M I)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 M R)
    (hm : ∀ i W Y, W ⊆ Y → R i W → R i Y)
    (hex : ∀ i ∈ I, ∃ W ∈ cntSubsetsIn M D, R i W) :
    ∃ Y ∈ cntSubsetsIn M D, ∀ i ∈ I, R i Y := by
  obtain ⟨f, hf, hff, hsel⟩ := exists_selector_of_definable hi (cntSubsetsIn_mem hd) hr hex
  refine ⟨_, union_values hd hi hc hf hff, fun i h ↦ hm _ _ _ ?_ (hsel i h)⟩
  exact fun _ ht ↦ ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff h⟩, ht⟩

private theorem condition_bound (he : e ∈ M)
    (hf : ZFSet.IsFunc (aleph2In M)
      (funsIn M (aleph1In M) (fsRndTreeNames M (aleph2In M))) e)
    {p : ZFSet.{u}} (hp : p ∈ fsDomain M (aleph2In M)) :
    ∃ Y ∈ cntSubsetsIn M (fsDomain M (aleph2In M)),
      ∀ β ξ, ZFSet.pair β ξ ∈ p → ∀ s ∈ rndBinSeqs,
        ∀ t ∈ apply (apply (apply e β) ξ) s, t ∈ Y := by
  obtain ⟨hpm, hsub, hfn, hfin⟩ := (mem_fsDomain aleph2In_mem).mp hp
  have hd : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have dr : Definable2 M (ReadsAt rndBinSeqs e p) := by
    have d := (readsAt_delta 2 3 4 0 1).toDefinable2 (M := M) [rndBinSeqs, e, p] (by
      intro z hz
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact d.of_iff fun _ _ ↦ Iff.rfl
  have hex : ∀ β ∈ dom p, ∃ W ∈ cntSubsetsIn M (fsDomain M (aleph2In M)),
      ReadsAt rndBinSeqs e p β W := by
    intro β hβ
    obtain ⟨ξ, hξ⟩ := mem_dom.mp hβ
    obtain ⟨hb, hi⟩ := ZFSet.pair_mem_prod.mp (hsub hξ)
    have hrow := ((mem_funsIn aleph1In_mem (fsRndTreeNames_mem aleph2In_mem)).mp
      (apply_mem_codomain hf hb)).2
    obtain ⟨ht, htf⟩ := (mem_funsIn hB (cntSubsetsIn_mem hd)).mp (apply_mem_codomain hrow hi)
    refine ⟨_, union_values hd hB isCountableIn_rndBinSeqs ht htf, ?_⟩
    intro η hη s hs t h
    obtain rfl := hfn.2 β ξ η hξ hη
    exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc htf hs⟩, h⟩
  obtain ⟨Y, hy, h⟩ := common_bound hd (dom_mem hpm)
    (isCountableIn_of_isFiniteIn (dom_mem hpm) hfin) dr
    (fun _ _ _ hwy hw ξ hξ s hs t ht ↦ hwy (hw ξ hξ s hs t ht)) hex
  exact ⟨Y, hy, fun β ξ hξ ↦ h β (mem_dom.mpr ⟨_, hξ⟩) ξ hξ⟩

/-- Every countable family of conditions admits a countable hereditary enlargement
in the ground model. -/
theorem exists_hereditary (he : e ∈ M)
    (hf : ZFSet.IsFunc (aleph2In M)
      (funsIn M (aleph1In M) (fsRndTreeNames M (aleph2In M))) e)
    (hA : A ∈ cntSubsetsIn M (fsDomain M (aleph2In M))) :
    ∃ Y ∈ cntSubsetsIn M (fsDomain M (aleph2In M)), Hereditary e A Y := by
  let D := fsDomain M (aleph2In M)
  have hd : D ∈ M := fsDomain_mem aleph2In_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨ha, has, hac⟩ := (mem_cntSubsetsIn hd).mp hA
  let R (p Y : ZFSet.{u}) := ∀ β ξ, ZFSet.pair β ξ ∈ p → ∀ s ∈ rndBinSeqs,
    ∀ t ∈ apply (apply (apply e β) ξ) s, t ∈ Y
  have dr : Definable2 M R := by
    have d := (reads_delta 2 3 0 1).toDefinable2 (M := M) [rndBinSeqs, e] (by
      intro z hz
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact d.of_iff fun _ _ ↦ Iff.rfl
  let step (_ r Y : ZFSet.{u}) := A ⊆ Y ∧ ∀ W ∈ ran r, ∀ p ∈ W, R p Y
  have ds : Definable3 M step := by
    have d := ((PureDelta0.subset 5 2).and
      (PureDelta0.ball_ran 1 (PureDelta0.ball 0 (reads_delta 5 6 0 4)))).toDefinable3
        (M := M) [rndBinSeqs, e, A] (by
          intro z hz
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl <;> assumption)
    exact d.of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨f, hm, hff, hrec⟩ :=
    exists_recursion_of_definable hw isOrdinal_omega (cntSubsetsIn_mem hd) hA ds
  have hstep (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) : step n (restrict f n) (apply f n) := by
    apply hrec n hn
    have hnm := trans hw hn
    have hns := isOrdinal_omega.isTransitive _ hn
    obtain ⟨hu, hus, huc⟩ := (mem_cntSubsetsIn hd).mp
      (union_values hd hnm (isCountableIn_of_subset hnm hw hns isCountableIn_omega)
        (restrict_mem hm hnm) (isFunc_restrict_of_subset hff hns))
    obtain ⟨Y, hy, h⟩ := common_bound hd hu huc dr
      (fun _ _ _ hwy h β ξ hξ s hs t ht ↦ hwy (h β ξ hξ s hs t ht))
      (fun _ hp ↦ condition_bound he hf (hus hp))
    obtain ⟨hym, hys, hyc⟩ := (mem_cntSubsetsIn hd).mp hy
    refine ⟨A ∪ Y, (mem_cntSubsetsIn hd).mpr ⟨union_mem ha hym, ?_,
      isCountableIn_union ha hym hac hyc⟩, fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx), ?_⟩
    · exact fun _ hx ↦ (ZFSet.mem_union.mp hx).elim (fun h ↦ has h) (fun h ↦ hys h)
    intro W hW p hp β ξ hξ s hs t ht
    exact ZFSet.mem_union.mpr (.inr (h p (ZFSet.mem_sUnion.mpr ⟨W, hW, hp⟩)
      β ξ hξ s hs t ht))
  refine ⟨_, union_values hd hw isCountableIn_omega hm hff, ?_, ?_⟩
  · exact fun _ ht ↦ ZFSet.mem_sUnion.mpr ⟨_,
      mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff ZFSet.omega_zero⟩,
      (hstep _ ZFSet.omega_zero).1 ht⟩
  intro p hp β ξ hξ s hs t ht
  obtain ⟨W, hW, hp⟩ := ZFSet.mem_sUnion.mp hp
  obtain ⟨n, hn⟩ := mem_ran.mp hW
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hff.1 hn)).1
  have hnext := zfNat_mem_omega.{u} (k + 1)
  exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff hnext⟩,
    (hstep _ hnext).2 W (mem_ran.mpr ⟨_, pair_mem_restrict.mpr
      ⟨hn, ZFSet.mem_insert _ _⟩⟩) p hp β ξ hξ s hs t ht⟩

end TopologyByExample.Forcing.RandomEscape
