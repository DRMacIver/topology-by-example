/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Formula.Terms

/-!
# The single-family hypotheses in the language of set theory

Quantification over arbitrary finite collections of members of the ideal
can be replaced by quantification over finite subsets in the model.
This gives a uniform formula for all the hypotheses on a single family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single.Formula

open TransitiveModel TreePoset CaptureFormula

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {τ φ J : ZFSet.{u}}
variable {a : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem term_points (ha : Term a) : Term fun V _ ρ ↦ pts V {∅} (a V ρ) := by
  have h : Term.{u} fun V _ ρ ↦ pts V {∅} (ρ 0) := by
    refine Term.of_mem (fun V _ ρ h ↦ ?_) ?_
    · have h1 := h 0
      have h2 := natPairs_mem (V := V)
      have h3 := powersetIn_mem h2
      have h4 : ({∅} : ZFSet.{u}) ∈ V := singleton_mem (empty_mem V)
      exact sep_mem_of_definable (by unfold Picks; zfdef) (powersetIn_mem (prod_mem h4 h2))
    · have h : Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ powersetIn V (ZFSet.prod {∅} natPairs) ∧
          ∀ ξ ∈ ({∅} : ZFSet.{u}), ∃ t ∈ powersetIn V natPairs,
            ZFSet.pair ξ t ∈ ρ 1 ∧ Picks (ρ 0) ξ t := by
        unfold Picks natPairs
        uform_auto
      exact h.of_iff fun _ _ _ _ ↦ by rw [pts, ZFSet.mem_sep]
  exact h.substitute (.last ha)

theorem some_box : Uniform.{u} fun V _ ρ ↦ InSome V {∅} (ρ 0) (ρ 1) := by
  unfold InSome InBox NearAt realsIn
  uform_auto

private theorem finite_collection {F : Set ZFSet.{u}} (hJ : J ∈ V) (hf : F.Finite)
    (hs : ∀ O ∈ F, O ∈ J) : ∃ B ∈ finSubsetsIn V J, ∀ O, O ∈ B ↔ O ∈ F := by
  obtain ⟨B, hB, hbf, he⟩ := exists_isFiniteIn_of_finite hf fun O hO ↦ trans hJ (hs O hO)
  exact ⟨B, (mem_finSubsetsIn hJ).mpr ⟨hB, fun O hO ↦ hs O ((he O).mp hO), hbf⟩, he⟩

theorem ideal : Uniform.{u} fun V _ ρ ↦ MaxIdeal V {∅} (ρ 0) (ρ 1) (ρ 2) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ρ 2 ⊆ powersetIn V (bxs V {∅}) ∧
      (∀ B ∈ finSubsetsIn V (ρ 2), ∃ x ∈ pts V {∅} (ρ 0), ∀ O ∈ B, ¬ InSome V {∅} x O) ∧
      (∀ O ∈ powersetIn V (bxs V {∅}), O ∉ ρ 2 → ∃ B ∈ finSubsetsIn V (ρ 2),
        ∀ x ∈ pts V {∅} (ρ 0), InSome V {∅} x O ∨ ∃ O' ∈ B, InSome V {∅} x O') ∧
      ∀ ξ ∈ ({∅} : ZFSet.{u}), ∀ A ∈ realsIn V, ZFSet.pair ξ A ∈ ρ 1 →
        {{ZFSet.pair ξ A}} ∈ ρ 2 := by
    unfold realsIn
    uform_auto [term_boxes, term_points, some_box]
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  rw [← one_fms]
  have hJ := hρ 2
  constructor
  · rintro ⟨hs, hf, hm, hc⟩
    refine ⟨hJ, hs, fun F hF hFJ ↦ ?_, fun O hO hn ↦ ?_, hc⟩
    · obtain ⟨B, hB, he⟩ := finite_collection hJ hF hFJ
      obtain ⟨x, hx, h⟩ := hf B hB
      exact ⟨x, hx, fun O hO ↦ h O ((he O).mpr hO)⟩
    · obtain ⟨B, hB, h⟩ := hm O hO hn
      obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff hJ).mp hB
      exact ⟨{O | O ∈ B}, hf, fun _ h ↦ hs h, h⟩
  · intro I
    refine ⟨I.sub, fun B hB ↦ ?_, fun O hO hn ↦ ?_, I.cover⟩
    · obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff hJ).mp hB
      exact I.finite {O | O ∈ B} hf fun _ h ↦ hs h
    · obtain ⟨F, hF, hFJ, h⟩ := I.max O hO hn
      obtain ⟨B, hB, he⟩ := finite_collection hJ hF hFJ
      exact ⟨B, hB, fun x hx ↦ (h x hx).imp_right fun ⟨O, hO, h⟩ ↦ ⟨O, (he O).mpr hO, h⟩⟩

theorem single : Uniform.{u} fun V _ ρ ↦ Single V {∅} (ρ 0) (ρ 1) (ρ 2) ∅ := by
  have h : Uniform.{u} fun V _ ρ ↦
      ρ 0 ⊆ ZFSet.prod {∅} (rlsq V) ∧
      IsPointFamilyIn V (sec V natPairs (ρ 0) ∅) (sec V ZFSet.omega (ρ 1) ∅) ∧
      MaxIdeal V {∅} (ρ 0) (ρ 1) (ρ 2) ∧
      ∀ D ∈ V, D ⊆ sec V natPairs (ρ 0) ∅ → IsFreeIn D → IsCountableIn V D := by
    unfold rlsq IsFreeIn NearIn natPairs
    uform_auto [term_sec, family, ideal]
  refine h.of_iff fun V _ ρ hρ ↦ ⟨fun ⟨hs, hf, hJ, hn⟩ ↦ ?_,
    fun S ↦ ⟨S.fams.points_sub, S.family, S.ideal, S.no_free⟩⟩
  refine ⟨⟨⟨singleton_mem (empty_mem V), hρ 0, hs, hρ 1, fun ξ hξ ↦ ?_,
    fun _ h _ h' _ _ ↦ (ZFSet.mem_singleton.mp h).trans (ZFSet.mem_singleton.mp h').symm⟩,
    hJ⟩, rfl, hn⟩
  rwa [ZFSet.mem_singleton.mp hξ]

end TopologyByExample.Forcing.PointProduct.Single.Formula
