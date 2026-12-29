/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Fibres.Matrix
public import TopologyByExample.OpenProblems.Resolved.Fibres.Basis
public import TopologyByExample.OpenProblems.Resolved.Fibres.Bohr
import Mathlib.Analysis.Real.Cardinality

/-!
# A family of characters dense in both directions

The independent rows realise every countable prescription of circle
values. The columns agree with any given character along any countable
sequence, making Bohr convergence detectable by the family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Fibres

open MixedGroups FinalRows

variable {G I A J : Type} [AddCommGroup G] [AddCommGroup A] {κ : Cardinal.{0}}

theorem characters_le [Countable A] : #(A →+ UnitAddCircle) ≤ 𝔠 := by
  have h : #UnitAddCircle = 𝔠 := by
    rw [mk_congr (AddCircle.equivIco (1 : ℝ) 0)]
    exact mk_Ico_real (by norm_num)
  refine (mk_le_of_injective (f := fun φ : A →+ UnitAddCircle ↦ (φ : A → UnitAddCircle))
    DFunLike.coe_injective).trans ?_
  rw [mk_arrow, lift_id, lift_id, h]
  exact (power_le_power_left continuum_ne_zero mk_le_aleph0).trans_eq continuum_power_aleph0

theorem match_sequence (F : J → I → A →+ UnitAddCircle)
    (e : G →+ (I →₀ A)) (he : Injective e)
    (hf : ∀ S : Set I, S.Countable → ∀ v : I → A →+ UnitAddCircle,
      ∃ j, ∀ i ∈ S, F j i = v i)
    (x : ℕ → G) (φ : G →+ UnitAddCircle) :
    ∃ j, ∀ n, Finsupp.liftAddHom (F j) (e (x n)) = φ (x n) := by
  obtain ⟨ψ, hψ⟩ := (Module.Baer.of_divisible UnitAddCircle).extension_property_addMonoidHom
    e he φ
  let S := ⋃ n, ((e (x n)).support : Set I)
  have hS : S.Countable := countable_iUnion fun n ↦ (Finset.finite_toSet _).countable
  let v := Finsupp.liftAddHom.symm ψ
  obtain ⟨j, hj⟩ := hf S hS v
  refine ⟨j, fun n ↦ ?_⟩
  have heq : Finsupp.liftAddHom v (e (x n)) = φ (x n) := by
    rw [show Finsupp.liftAddHom v = ψ from Finsupp.liftAddHom.apply_symm_apply _]
    exact DFunLike.congr_fun hψ (x n)
  rw [← heq, Finsupp.liftAddHom_apply, Finsupp.liftAddHom_apply]
  exact Finset.sum_congr rfl fun i hi ↦ DFunLike.congr_fun (hj i
    (mem_iUnion.mpr ⟨n, hi⟩)) _

theorem characters (hc : 𝔠 ≤ κ) (hk : κ ^ ℵ₀ ≤ κ)
    (hs : Supply G κ 0) (hg : #G ≤ capacity κ) :
    ∃ χ : Column κ → G →+ UnitAddCircle,
      (∀ Z : Set (Column κ), Z.Countable → ∀ v : Column κ → UnitAddCircle,
        ∃ x, ∀ z ∈ Z, χ z x = v z) ∧
      (∀ x : ℕ → G, (∀ j, Tendsto (χ j ∘ x) atTop (𝓝 0)) → ∀ᶠ n in atTop, x n = 0) := by
  obtain ⟨A, _, _, _, a, ha⟩ := exists_alphabet
  obtain ⟨I, hi, u, e, he, hu⟩ := rows hs (aleph0_lt_continuum.trans_le hc)
    hg a ha (rows_le hc)
  obtain ⟨F, hf, hg'⟩ := matrix hc hk hi ((characters_le (A := A)).trans hc) u
  refine ⟨fun j ↦ (Finsupp.liftAddHom (F j)).comp e, ?_, ?_⟩
  · intro Z hZ v
    choose ψ hψ using fun z ↦ character_at (a 0) (v z)
      (by rw [ha 0 (by decide), zero_smul])
    obtain ⟨l, hl⟩ := hf Z hZ ψ
    obtain ⟨x, hx⟩ := hu l
    refine ⟨x, fun z hz ↦ ?_⟩
    rw [AddMonoidHom.comp_apply, hx, Finsupp.liftAddHom_apply_single, hl z hz, hψ]
  intro x hx
  apply bohr
  intro φ
  obtain ⟨j, hj⟩ := match_sequence F e he hg' x φ
  exact (hx j).congr hj

end TopologyByExample.OpenProblems.Resolved.Fibres
