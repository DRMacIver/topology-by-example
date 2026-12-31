/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedCantorPairs.Layer
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Homogeneity from two transitive parts of the factor

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedCantorPairs

open Cardinal

universe u v

namespace Layer

variable {I : Type u} [Uncountable I] {K : Type v} {d : K} {P : Set K}

omit [Uncountable I] in
private theorem marked_size (hd : d ∉ P) (x : layer I d P) : #(x.val ⁻¹' P) = ℵ₀ := by
  have hsub : x.val ⁻¹' P ⊆ support d x.val := by
    intro i hx he
    exact hd (he ▸ (show x.val i ∈ P from hx))
  have hc : (x.val ⁻¹' P).Countable := x.property.1.mono hsub
  have := hc.to_subtype
  have := x.property.2.to_subtype
  exact mk_eq_aleph0 _

/-- A permutation can match up the marked coordinates of two points. -/
theorem align (hd : d ∉ P) (x y : layer I d P) :
    ∃ σ : Equiv.Perm I, ∀ i, x.val (σ i) ∈ P ↔ y.val i ∈ P := by
  classical
  have small (z : layer I d P) : #(z.val ⁻¹' P) < #I := by
    rw [marked_size hd]
    exact aleph0_lt_mk_iff.mpr inferInstance
  obtain ⟨e⟩ := Cardinal.eq.mp ((marked_size hd y).trans (marked_size hd x).symm)
  obtain ⟨f⟩ := Cardinal.eq.mp (mk_compl_eq_mk_compl_infinite (small y) (small x))
  let σ := (Equiv.Set.sumCompl (y.val ⁻¹' P)).symm.trans
    ((Equiv.sumCongr e f).trans (Equiv.Set.sumCompl (x.val ⁻¹' P)))
  refine ⟨σ, fun i ↦ ?_⟩
  by_cases hi : i ∈ y.val ⁻¹' P
  · have he : σ i = (e ⟨i, hi⟩).val := by
      simp only [σ, Equiv.trans_apply, Equiv.Set.sumCompl_symm_apply_of_mem hi]
      rfl
    rw [he]
    exact iff_of_true (e _).property hi
  · have he : σ i = (f ⟨i, hi⟩).val := by
      simp only [σ, Equiv.trans_apply, Equiv.Set.sumCompl_symm_apply_of_notMem hi]
      rfl
    rw [he]
    exact iff_of_false (f _).property hi

variable [TopologicalSpace K]

/-- Homeomorphisms preserving the marking act transitively on each
part of the factor. -/
def TwoParts (P : Set K) : Prop :=
  ∀ x y : K, (x ∈ P ↔ y ∈ P) → ∃ e : K ≃ₜ K, e x = y ∧ ∀ z, e z ∈ P ↔ z ∈ P

/-- The layer is homogeneous. The coordinate homeomorphisms may vary
over the entire index set, because away from a countable set they
necessarily preserve the base point. -/
theorem homogeneous (hd : d ∉ P) (ht : TwoParts P) : HomogeneousSpace (layer I d P) := by
  classical
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨σ, hσ⟩ := align hd x y
  choose e he hp using fun i ↦ ht _ _ (hσ i)
  let H : (I → K) ≃ₜ (I → K) := (Homeomorph.piCongrLeft (Y := fun _ : I ↦ K) σ).symm.trans
    (Homeomorph.piCongrRight e)
  have hr (z : I → K) (i : I) : H z i = e i (z (σ i)) := rfl
  let A := support d y.val ∪ σ ⁻¹' support d x.val
  have hc : A.Countable := y.property.1.union (x.property.1.preimage σ.injective)
  have off (i : I) (hi : i ∉ A) : e i d = d := by
    have hx : x.val (σ i) = d := by_contra fun hn ↦ hi (Or.inr hn)
    have hy : y.val i = d := by_contra fun hn ↦ hi (Or.inl hn)
    exact (congrArg (e i) hx).symm.trans ((he i).trans hy)
  have hH (z : I → K) : z ∈ layer I d P ↔ H z ∈ layer I d P := by
    have eq : H z ⁻¹' P = σ ⁻¹' (z ⁻¹' P) := Set.ext fun i ↦ hp i _
    constructor
    · intro hz
      refine ⟨(hc.union (hz.1.preimage σ.injective)).mono ?_, ?_⟩
      · intro i hi
        by_cases h : i ∈ A
        · exact Or.inl h
        exact Or.inr fun hd ↦ hi ((congrArg (e i) hd).trans (off i h))
      rw [eq]
      exact hz.2.preimage (fun i _ ↦ σ.surjective i)
    · intro hz
      refine ⟨((hc.union hz.1).image σ).mono ?_, ?_⟩
      · intro i hi
        obtain ⟨j, rfl⟩ := σ.surjective i
        refine ⟨j, ?_, rfl⟩
        by_cases h : j ∈ A
        · exact Or.inl h
        exact Or.inr (fun he ↦ hi ((e j).injective (he.trans (off j h).symm)))
      exact fun hf ↦ hz.2 (eq.symm ▸ hf.preimage σ.injective.injOn)
  exact ⟨H.subtype hH, Subtype.ext (funext (fun i ↦ (hr x.val i).trans (he i)))⟩

end Layer

end TopologyByExample.OrderedCantorPairs
