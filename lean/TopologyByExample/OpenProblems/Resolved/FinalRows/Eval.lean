/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Matrix
import TopologyByExample.Theorems.SparseTwin042
import Mathlib.Topology.DenseEmbedding
import Mathlib.Topology.InductiveDimension.Classes

/-!
# Evaluating a matrix of characters

Density of the rows makes the evaluation injective. To obtain dense tails
we assign a robust list of clopen tests to each basic open set in the
circle meeting the prescribed torsion subgroup. Each test lies between the
inverse image of a closed neighbourhood and that of the basic open set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.FinalRows

variable {A I : Type} [AddCommGroup A]

/-- The evaluation map from a direct sum to a product of circles. -/
@[expose] public noncomputable def eval (C : Characters A) (M : Matrix I) :
    (I →₀ A) →+ (OmegaOne → UnitAddCircle) :=
  AddMonoidHom.pi fun α ↦ Finsupp.liftAddHom fun i ↦ C.map (M.row α i)

private theorem continuous_test (C : Characters A) (s : I →₀ A) :
    Continuous fun x : I → ℕ → Bool ↦ (Finsupp.liftAddHom fun i ↦ C.map (x i)) s :=
  continuous_finsetSum s.support fun i _ ↦ (C.continuous (s i)).comp (continuous_apply i)

private theorem detects (h : ∀ (a : A) (t : UnitAddCircle), addOrderOf a • t = 0 →
    ∃ ψ : A →+ UnitAddCircle, ψ a = t) {a : A} (ha : a ≠ 0) :
    ∃ ψ : A →+ UnitAddCircle, ψ a ≠ 0 := by
  obtain ⟨p, hp, hd⟩ := Nat.exists_prime_and_dvd (mt AddMonoid.addOrderOf_eq_one_iff.mp ha)
  let t : UnitAddCircle := ((1 : ℝ) / p : ℝ)
  have ht : addOrderOf t = p := AddCircle.addOrderOf_period_div hp.pos
  have hm : addOrderOf a • t = 0 := addOrderOf_dvd_iff_nsmul_eq_zero.mp (ht ▸ hd)
  obtain ⟨ψ, hψ⟩ := h a t hm
  exact ⟨ψ, fun he ↦ hp.ne_one (ht.symm.trans
    (AddMonoid.addOrderOf_eq_one_iff.mpr (hψ.symm.trans he)))⟩

/-- A dense set of parameters suffices to distinguish all elements of the direct sum. -/
public theorem eval_injective (C : Characters A) (M : Matrix I)
    (h : ∀ (a : A) (t : UnitAddCircle), addOrderOf a • t = 0 →
      ∃ ψ : A →+ UnitAddCircle, ψ a = t) : Injective (eval C M) := by
  intro x y hxy
  have he := M.dense.equalizer (continuous_test C x) (continuous_test C y) hxy
  ext i
  by_contra hne
  obtain ⟨ψ, hψ⟩ := detects h (sub_ne_zero.mpr hne)
  let e := Finsupp.liftAddHom (α := I) (M := A) (N := UnitAddCircle)
  let φ := ψ.comp (Finsupp.applyAddHom i : (I →₀ A) →+ A)
  choose z hz using fun j ↦ C.onto (e.symm φ j)
  have hφ : e (fun j ↦ C.map (z j)) = φ := (congrArg e (funext hz)).trans (e.apply_symm_apply φ)
  have hval : ψ (x i) = ψ (y i) := by
    change φ x = φ y
    rw [← hφ]
    exact congrFun he z
  exact hψ (by rw [map_sub, hval, sub_self])

private theorem clopen_tests (C : Characters A) {m : ℕ} {s : ℕ → (I →₀ A)}
    (hs : MixedGroups.Regular m s) {B : Set UnitAddCircle} (ho : IsOpen B) :
    ∃ U : ℕ → Set (I → ℕ → Bool), (∀ n, IsClopen (U n)) ∧ Robust U ∧
      ((∃ t ∈ B, m • t = 0) → ∀ n, ∀ x ∈ U n,
        (Finsupp.liftAddHom fun i ↦ C.map (x i)) (s n) ∈ B) := by
  by_cases h : ∃ t ∈ B, m • t = 0
  · obtain ⟨t, ht, hmt⟩ := h
    obtain ⟨K, hk, hc, hsub⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds ht)
    have : ZeroDimensionalSpace (ℕ → Bool) :=
      Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
    have : ZeroDimensionalSpace (I → ℕ → Bool) :=
      Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
    choose U hu hin hout using fun n ↦ exists_clopen_of_closed_subset_open
      (hc.preimage (continuous_test C (s n))) (ho.preimage (continuous_test C (s n)))
      (preimage_mono hsub)
    refine ⟨U, hu, ?_, fun _ n _ hx ↦ hout n hx⟩
    intro V hv hn
    filter_upwards [C.robust s hs t hmt K hk V hv hn] with n hn'
    exact hn'.mono (inter_subset_inter_right V (hin n))
  exact ⟨fun _ ↦ univ, fun _ ↦ isClopen_univ, fun V _ hn ↦
    Eventually.of_forall fun _ ↦ by simpa using hn, fun hb ↦ (h hb).elim⟩

/-- The matrix realizes simultaneous neighbourhood constraints along a regular sequence
on all finite sets of coordinates disjoint from a countable exception set. -/
public theorem denseTails_eval (C : Characters A) (M : Matrix I) : DenseTails (eval C M) := by
  intro m s hs
  obtain ⟨B, hb⟩ := exists_seq_basis UnitAddCircle
  choose U hu hr htest using fun z ↦ clopen_tests C hs (hb.isOpen (mem_range_self z))
  obtain ⟨J, hj, hsim⟩ := M.simultaneous U hu hr
  refine ⟨J, hj, ?_⟩
  intro F hF t ht W hw
  have basic (i : OmegaOne) : ∃ z, t i ∈ B z ∧ B z ⊆ W i := by
    obtain ⟨_, ⟨z, rfl⟩, hi, hsub⟩ := hb.mem_nhds_iff.mp (hw i)
    exact ⟨z, hi, hsub⟩
  choose g hg hsub using basic
  exact (hsim F hF g).mono fun n hn i hi ↦
    hsub i (htest (g i) ⟨t i, hg i, ht i⟩ n _ (hn i hi))

end TopologyByExample.OpenProblems.Resolved.FinalRows
