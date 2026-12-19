/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.TailValues
public import TopologyByExample.Forcing.TreeIteration.Laver
public import TopologyByExample.Forcing.TreeIteration.Local
public import TopologyByExample.Forcing.Examples.LaverModel
import TopologyByExample.Forcing.Proper.LaverSlalomFinite

/-!
# Localizing a name at a single coordinate with a fixed bound

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.TailLocalization

attribute [local instance] laverTreeIteration

variable {M : Set ZFSet.{u}} [TransitiveModel M]

open TreeIterLocal

/-- A finite list in the ground model suffices at one coordinate. Its length
bound is independent of the bound on the value of the name. -/
theorem narrow (N : CTM.{u}) {p τ m : ZFSet.{u}} (hp : p ∈ (laverIterPoset N).P)
    (ht : τ ∈ N.carrier) (n : ℕ) (hm : m ∈ ZFSet.omega)
    (F : Finset ZFSet.{u}) (hF : ∀ ξ ∈ F, ξ ∈ dom p) :
    ∃ q, (laverIterPoset N).Le q p ∧
      (∀ ξ (hξ : ξ ∈ aleph2In N.carrier), ξ ∈ F → TreeIterKeep N hξ (zfNat n) q p) ∧
      ∃ A ∈ N.carrier, A ⊆ insert m m ∧ HasInjectionIn N.carrier A (zfNat (laverWidth n ^ F.card)) ∧
        Small (laverIterPoset N) τ (zfNat n) m A q := by
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hm
  let P := laverIterPoset N
  let c (i : Fin (j + 1)) := zfNat.{u} i.val
  let D (i : Fin (j + 1)) := ZFSet.sep (Colour P τ (zfNat n) (zfNat j) (c i)) P.P
  have hw : ZFSet.omega.{u} ∈ N.carrier := TransitiveModel.omega_mem
  have hnat (k) := TransitiveModel.trans hw (zfNat_mem_omega k)
  have hD (i) : D i ∈ N.carrier :=
    TransitiveModel.sep_mem_of_definable (P := Colour P τ (zfNat n) (zfNat j) (c i))
      ((((colour_def P ht).spec (hnat n)).spec
      (hnat j)).spec (hnat i.val)) P.P_mem
  have hd : IsPredenseBelow P (colours D) p := by
    intro u hu
    by_cases h : Excludes P τ (zfNat n) (zfNat j) u
    · exact ⟨u, mem_colours.mpr ⟨0, ZFSet.mem_sep.mpr ⟨hu.mem_left, Or.inr h⟩⟩,
        .of_le (.refl hu.mem_left)⟩
    unfold Excludes at h
    obtain ⟨v, hv, hvu, a, ha, haj, ha'⟩ := not_not.mp h
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp ha
    let k : Fin (j + 1) := ⟨i, Nat.lt_succ_of_le (zfNat_subset_iff.mp haj)⟩
    exact ⟨v, mem_colours.mpr ⟨k, ZFSet.mem_sep.mpr ⟨hv, Or.inl ha'⟩⟩,
      v, hv, hvu, .refl hv⟩
  obtain ⟨q, hq, hk, f, hf⟩ := treeIter_keep_predense N (ZFSet.mem_insert _ _) hp n F hF D hD hd
  have hcf (i) : (c ∘ f) i ∈ N.carrier := hnat (f i).val
  refine ⟨q, hq, hk, ZFSet.range (c ∘ f), TransitiveModel.finite_range_mem hcf,
    ?_, hasInjectionIn_fin_range hcf, ?_⟩
  · intro a ha
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp ha
    exact zfNat_mem_iff.mpr (f i).isLt
  intro u _ hu
  obtain ⟨v, hv, r, hr, hru, hrv⟩ := hf u hu
  obtain ⟨i, hi⟩ := mem_colours.mp hv
  exact ⟨r, hr, hru, _, ZFSet.mem_range_self (f := c ∘ f) i,
    Colour.mono (ZFSet.mem_sep.mp hi).2 hrv⟩

end TopologyByExample.Forcing.TailLocalization
