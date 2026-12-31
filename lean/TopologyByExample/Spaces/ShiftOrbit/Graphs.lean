/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ShiftOrbit.Polynomials

/-!
# Dense graphs and the continuity of polynomial maps

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

open Polynomial

/-- The map of the orbit obtained by applying an integer polynomial
to its labels. -/
def polynomial (P : ℤ[X]) (z : Space) : Space := point (P.eval (point.symm z))

@[simp] theorem polynomial_point (P : ℤ[X]) (n : ℤ) :
    polynomial P (point n) = point (P.eval n) := by simp [polynomial]

/-- Any family of distinct normalized polynomials remains dense after
translating each coordinate independently. -/
theorem dense_natural_tuple {I : Type} {P : I → Parameter} (hp : Injective P) (b : I → ℤ) :
    DenseRange (fun (n : ℕ) i ↦ point (b i + (P i).val.eval (n : ℤ))) := by
  let f (z : Parameter → Space) (i : I) := translation (b i) (z (P i))
  have hf : Continuous f := continuous_pi fun i ↦
    (translation _).continuous.comp (continuous_apply (P i))
  have hs : Surjective f := by
    intro y
    let v (i : I) := (translation (b i)).symm (y i)
    refine ⟨extend P v (fun _ ↦ point 0), funext fun i ↦ ?_⟩
    simp [f, hp.extend_apply, v]
  simpa only [f, comp_def, translation_point] using hs.denseRange.comp dense_natural_values hf

/-- Every nonconstant polynomial has dense range in the refined orbit. -/
theorem dense_polynomial {P : ℤ[X]} (hp : ∀ a, P ≠ C a) : DenseRange (polynomial P) := by
  let b := P.eval 0
  let Q : Parameter := ⟨P - C b, by simp [b], sub_ne_zero.mpr (hp b)⟩
  have hd := dense_natural_tuple (P := fun _ : Unit ↦ Q) (injective_of_subsingleton _) (fun _ ↦ b)
  refine dense_iff_inter_open.mpr fun U ho ⟨x, hx⟩ ↦ ?_
  obtain ⟨n, hn⟩ := hd.exists_mem_open (ho.preimage (continuous_apply ()))
    ⟨fun _ ↦ x, hx⟩
  refine ⟨_, ?_, point n, rfl⟩
  simpa [Q] using hn

/-- Unless the polynomial differs from zero or the identity by a
constant its graph meets every open rectangle. -/
theorem dense_graph {P : ℤ[X]} (hp : ∀ a, P ≠ C a) (ht : ∀ a, P ≠ X + C a) :
    DenseRange (fun z ↦ (z, polynomial P z)) := by
  classical
  let b := P.eval 0
  let Q : Parameter := ⟨P - C b, by simp [b], sub_ne_zero.mpr (hp b)⟩
  let R : Parameter := ⟨X, by simp, X_ne_zero⟩
  have hn : Q ≠ R := by
    intro he
    exact ht b (sub_eq_iff_eq_add.mp (congrArg Subtype.val he))
  let f (z : Parameter → Space) := (z R, translation b (z Q))
  have hf : Continuous f := (continuous_apply R).prodMk
    ((translation b).continuous.comp (continuous_apply Q))
  have hs : Surjective f := by
    rintro ⟨x, y⟩
    exact ⟨fun i ↦ if i = R then x else (translation b).symm y, by simp [f, hn]⟩
  refine (hs.denseRange.comp dense_values hf).mono ?_
  rintro _ ⟨n, rfl⟩
  exact ⟨point n, by simp [f, R, Q]⟩

/-- A dense graph into a nontrivial Hausdorff space precludes
continuity at any point. -/
theorem nowhere_of_dense_graph {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [T2Space B] [Nontrivial B] {f : A → B} (hd : DenseRange (fun x ↦ (x, f x))) (x : A) :
    ¬ ContinuousAt f x := by
  intro h
  obtain ⟨y, hy⟩ := exists_ne (f x)
  obtain ⟨U, V, hu, hv, hx, hy, hd'⟩ := t2_separation hy.symm
  obtain ⟨W, hs, ho, hm⟩ := mem_nhds_iff.mp (h (hu.mem_nhds hx))
  obtain ⟨z, hz, hz'⟩ := hd.exists_mem_open (ho.prod hv) ⟨(x, y), hm, hy⟩
  exact Set.disjoint_left.mp hd' (hs hz) hz'

/-- Continuity at a single point already characterizes the continuous
polynomial maps. -/
theorem polynomial_continuousAt_iff (P : ℤ[X]) (z : Space) :
    ContinuousAt (polynomial P) z ↔ (∃ a, P = C a) ∨ ∃ a, P = X + C a := by
  have : Infinite Space := Infinite.of_injective _ point.injective
  constructor
  · intro h
    by_contra! hn
    exact nowhere_of_dense_graph (dense_graph hn.1 hn.2) z h
  rintro (⟨a, rfl⟩ | ⟨a, rfl⟩)
  · unfold polynomial
    simp only [eval_C]
    exact continuousAt_const
  have he : polynomial (X + C a) = translation a := by
    ext x : 1
    obtain ⟨n, rfl⟩ := point.surjective x
    simp [add_comm]
  rw [he]
  exact (translation a).continuous.continuousAt

/-- Constants and translations are continuous everywhere. All other polynomial maps are
discontinuous everywhere and have dense graphs. -/
theorem polynomial_maps (P : ℤ[X]) :
    (∀ z, ContinuousAt (polynomial P) z ↔ (∃ a, P = C a) ∨ ∃ a, P = X + C a) ∧
    ((∀ a, P ≠ C a) → (∀ a, P ≠ X + C a) → DenseRange (fun z ↦ (z, polynomial P z))) :=
  ⟨polynomial_continuousAt_iff P, dense_graph⟩

end TopologyByExample.ShiftOrbit
