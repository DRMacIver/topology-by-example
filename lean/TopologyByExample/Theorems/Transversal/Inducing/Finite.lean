/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Inducing.Exceptions
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Finite sets of indistinguishable copies detect α₁

In an α₂ space a failed α₁ test is witnessed on a countable support. Give
the points of that support distinct positive numbers of copies, leaving all
other points alone. Even this finite-to-one change destroys the full dichotomy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

universe u

variable {Y : Type u} [TopologicalSpace Y]

omit [TopologicalSpace Y] in
private theorem slots (w : Y → ℕ) (y : Y) :
    Nonempty (Fin (w y + 1) ≃ ↥((Sigma.fst : (Σ z, Fin (w z + 1)) → Y) ⁻¹' {y})) := by
  let f : Fin (w y + 1) → ↥((Sigma.fst : (Σ z, Fin (w z + 1)) → Y) ⁻¹' {y}) :=
    fun i ↦ ⟨⟨y, i⟩, rfl⟩
  refine ⟨Equiv.ofBijective f ⟨fun i j h ↦ sigma_mk_injective
    (β := fun z ↦ Fin (w z + 1)) (congrArg Subtype.val h), ?_⟩⟩
  rintro ⟨⟨z, i⟩, hz⟩
  change z = y at hz
  subst z
  exact ⟨i, rfl⟩

/-- Any α₂ space failing α₁ has a finite-to-one inducing surjection onto it
whose domain fails the full dichotomy. Only countably many fibres need be
larger than singletons. -/
theorem exists_finite_inducing_not_full (h : Space .two Y) (hn : ¬Space .one Y) :
    ∃ (X : Type u) (_ : TopologicalSpace X) (f : X → Y),
      IsInducing f ∧ Surjective f ∧ (∀ z, (f ⁻¹' {z}).Finite) ∧
      {z | ¬(f ⁻¹' {z}).Subsingleton}.Countable ∧ ¬FullTransversalDichotomy X := by
  classical
  obtain ⟨y, s, hs, _, hbad⟩ := disjoint_failure hn
  let D := ⋃ i, s i
  have hD : D.Countable := countable_iUnion fun i ↦ (hs i).1
  obtain ⟨g, hg⟩ := countable_iff_exists_injOn.mp hD
  let w (z) := if z ∈ D then g z else 0
  let X := Σ z, Fin (w z + 1)
  let f : X → Y := Sigma.fst
  let : TopologicalSpace X := .induced f inferInstance
  have hf : IsInducing f := .induced _
  refine ⟨X, inferInstance, f, hf, fun z ↦ ⟨⟨z, 0⟩, rfl⟩,
    fun z ↦ Finite.of_equiv _ (slots w z).some, hD.mono ?_, ?_⟩
  · intro z hz
    by_contra hzd
    have : Subsingleton (Fin (w z + 1)) := by
      rw [show w z = 0 from ite_eq_right hzd]
      exact ⟨fun i j ↦ Fin.ext (by omega)⟩
    exact hz ((subsingleton_coe _).mp (slots w z).some.symm.injective.subsingleton)
  intro hh
  have hlarge (n : ℕ) : {z ∈ D | ¬ Nonempty (Fin n ↪ (f ⁻¹' {z}))}.Finite := by
    apply (finite_image_iff (hg.mono (show {z ∈ D | ¬ Nonempty (Fin n ↪ (f ⁻¹' {z}))} ⊆ D
      from fun _ h ↦ h.1))).mp
    refine (finite_Iio n).subset (image_subset_iff.mpr fun z hz ↦ ?_)
    change g z < n
    refine lt_of_not_ge fun hle ↦ hz.2 ⟨(Fin.castLEEmb ?_).trans (slots w z).some.toEmbedding⟩
    rw [show w z = g z from ite_eq_left hz.1]
    exact hle.trans (Nat.le_succ _)
  let x : X := ⟨y, 0⟩
  have hone : SelectsOn .one y D :=
    (hh.out x).one_on hf (Selects.on (h.out y) D) hlarge
  obtain ⟨A, _, _, _, ha, hm⟩ := hone s hs (fun i ↦ subset_iUnion s i) (by nofun)
  exact hbad A ha hm

/-- Inside α₂, stability of the full dichotomy under all finite-to-one inducing
surjections is exactly α₁. -/
theorem one_iff_full_finite_inducing (h : Space .two Y) :
    Space .one Y ↔ ∀ (X : Type u) [TopologicalSpace X] (f : X → Y),
      IsInducing f → Surjective f → (∀ z, (f ⁻¹' {z}).Finite) →
      FullTransversalDichotomy X := by
  constructor
  · intro ho X _ f hf _ _
    refine ⟨fun x ↦ ((full_of_half (one_half ho)).out (f x)).of_inducing_except_one
      (d := 0) hf (fun z hz ↦ (hz (mem_univ z)).elim) (Selects.on (ho.out _) univ)⟩
  intro hall
  by_contra hn
  obtain ⟨X, _, f, hf, hs, hfin, _, hb⟩ := exists_finite_inducing_not_full h hn
  exact hb (hall X f hf hs hfin)

end TopologyByExample.Alpha
