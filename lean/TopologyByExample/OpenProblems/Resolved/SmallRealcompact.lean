/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Forcing.SmallCategory
import TopologyByExample.Spaces.DisjointTranslates
import TopologyByExample.Spaces.CarvalhoRodriguesDowker
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.TinyBundle011

/-!
# Small submetrizable and realcompact spaces failing countable metacompactness

Assume the continuum is ℵ₃ and there is a nonmeagre set of size ℵ₁.
Add the rationals to the set and take disjoint translates as the fibres over
the Carvalho–Rodrigues Dowker P-space. The resulting subspace of the product
is submetrizable and completely regular, hence realcompact by the cardinal
bound. It fails countable metacompactness, so multiplying by a convergent
sequence and its limit also gives a nonnormal realcompact example.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Cardinal Set Filter

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined Spaces.CarvalhoRodriguesDowker CardinalCharacteristics

variable (h : (𝔠 : Cardinal.{0}) = aleph 3 ∧ meagreUniformityNumber = ℵ₁)

include h

private theorem aleph_two_small : aleph.{0} 2 < 𝔠 := by
  rw [h.1]
  exact aleph_lt_aleph.mpr (by exact_mod_cast (show (2 : ℕ) < 3 by decide))

private theorem small_submetrizable :
    ∃ (Z : Type) (_ : TopologicalSpace Z), #Z ≤ aleph 2 ∧ SubmetrizableSpace Z ∧
      RealcompactSpace Z ∧ ¬ CountablyMetacompactSpace Z := by
  have hne : {κ | ∃ S : Set ℝ, ¬ IsMeagre S ∧ #S = κ}.Nonempty :=
    ⟨_, univ, not_isMeagre_of_isOpen isOpen_univ univ_nonempty, rfl⟩
  obtain ⟨S, hm, hs⟩ := csInf_mem hne
  change #S = meagreUniformityNumberOf ℝ at hs
  rw [meagreUniformityNumberOf_real, h.2] at hs
  let A := S ∪ range ((↑) : ℚ → ℝ)
  have hd : Dense A := Rat.denseRange_cast.mono subset_union_right
  have hn : ¬ IsMeagre A := fun h ↦ hm (h.mono subset_union_left)
  have ha : #A ≤ aleph 2 := by
    refine (mk_union_le _ _).trans (add_le_of_le (aleph0_le_aleph _) ?_
      (mk_range_le.trans (mk_le_aleph0.trans (aleph0_le_aleph _))))
    rw [hs]
    exact aleph_le_aleph.mpr (by exact_mod_cast (show (1 : ℕ) ≤ 2 by decide))
  have := normalSpace
  have := pSpace
  obtain ⟨Z, t, hZ, hsub, _, hmeta⟩ :=
    exists_submetrizable_not_countablyMetacompact_of_pSpace not_countablyMetacompactSpace
      (aleph0_le_aleph _) (aleph_two_small h) card_eq_aleph_two.le ha hd hn
  refine ⟨Z, t, hZ, hsub, ?_, hmeta⟩
  apply realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum
  exact hZ.trans ((aleph_two_small h).le.trans (Cardinal.cantor _).le)

/-- A realcompact space below the continuum failing countable metacompactness. -/
public theorem op8699_of_small_category : Curated100Frontier8699 := by
  obtain ⟨Z, t, hZ, -, hr, hn⟩ := small_submetrizable h
  exact ⟨Z, t, hZ.trans_lt (aleph_two_small h), hr, hn⟩

/-- A submetrizable space below the continuum failing countable metacompactness. -/
public theorem op9788_of_small_category : Curated100Frontier9788 := by
  obtain ⟨Z, t, hZ, hsub, -, hn⟩ := small_submetrizable h
  exact ⟨Z, t, hZ.trans_lt (aleph_two_small h), hsub, hn⟩

/-- The same realcompact example fails countable paracompactness. -/
public theorem op10953_of_small_category : Curated100Frontier10953 := by
  obtain ⟨Z, t, hZ, hr, hn⟩ := op8699_of_small_category h
  exact ⟨Z, t, hZ, hr, fun _ ↦ hn inferInstance⟩

/-- Multiplication by a convergent sequence gives a nonnormal realcompact example. -/
public theorem op11102_of_small_category : Curated100Frontier11102 := by
  obtain ⟨Z, _, hZ, -, _, hn⟩ := small_submetrizable h
  have : RealcompactSpace (OnePoint ℕ) := realcompactSpace_of_lindelofSpace
  refine ⟨Z × OnePoint ℕ, inferInstance, ?_, RealcompactSpace.prod, fun _ ↦ ?_⟩
  · have ho : #(OnePoint ℕ) ≤ ℵ₀ := mk_le_aleph0 (α := Option ℕ)
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_of_le (aleph0_le_aleph _) hZ (ho.trans (aleph0_le_aleph _))).trans_lt
      (aleph_two_small h)
  · have ht := OnePoint.tendsto_coe_infty (X := ℕ)
    rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop] at ht
    have : CountablyParacompactSpace Z :=
      countablyParacompactSpace_of_normalSpace_prod_of_tendsto OnePoint.coe_ne_infty ht
    exact hn inferInstance

end TopologyByExample.OpenProblems.Resolved
