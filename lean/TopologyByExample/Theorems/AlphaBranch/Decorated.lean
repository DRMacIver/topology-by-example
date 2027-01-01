/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Homeomorphic
import all TopologyByExample.Theorems.TinyBundle047
import all TopologyByExample.Theorems.TinyBundle051
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Simultaneous λ′, Q and unbounded labels

Give each label three coordinates. The first two carry two independent
injective labellings and the third codes an unbounded scale. Projection
from the ambient Cantor space retains λ′ from the first coordinate.
Relative continuity would suffice for the λ and Q properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped MeasureTheory

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149 CardinalCharacteristics

variable {T : Set Bits}

open ScaleSets

private def pack (x y z : Bits) : Bits := fun n ↦
  if n.unpair.1 = 0 then x n.unpair.2 else
    if n.unpair.1 = 1 then y n.unpair.2 else z n.unpair.2

private def read (i : ℕ) (x : Bits) : Bits := fun k ↦ x (Nat.pair i k)

private theorem continuous_read (i) : Continuous (read i) :=
  continuous_pi fun _ ↦ continuous_apply _

private theorem projection {I : Type} {u : I → Bits} {Y : Set Bits}
    {e : I ↪ Y} {j : ℕ} (h : ∀ i, read j (u i) = (e i).val) :
    MapsTo (read j) (range u) Y ∧ InjOn (read j) (range u) := by
  constructor
  · rintro _ ⟨i, rfl⟩
    rw [h]
    exact (e i).property
  rintro _ ⟨i, rfl⟩ _ ⟨i', rfl⟩ he
  rw [h, h] at he
  exact congrArg u (e.injective (Subtype.ext he))

/-- Combine any sufficiently large sources of labels into one set
of size 𝔟, inheriting λ or λ′ from one source, Q from the other,
and admitting a continuous unbounded map to Baire space. -/
theorem decorated_labels {Y : Set Bits} (ht : boundingNumber ≤ #T)
    (hy : boundingNumber ≤ #Y) :
    ∃ X : Set Bits, #X = boundingNumber ∧ (LambdaPrime T → LambdaPrime X) ∧
      (LambdaSet T → LambdaSet X) ∧ (QSet Y → QSet X) ∧
      ∃ g : X → ℕ → ℕ, Continuous g ∧ IsUnbounded (range g) := by
  obtain ⟨e⟩ : Nonempty (BoundingIndex ↪ T) := cardinal_boundingIndex.le.trans ht
  obtain ⟨d⟩ : Nonempty (BoundingIndex ↪ Y) := cardinal_boundingIndex.le.trans hy
  obtain ⟨f, hf, -, hu⟩ := exists_bounding_scale
  let u (i) := pack (e i).val (d i).val (rangeCode (f i))
  have h₀ (i) : read 0 (u i) = (e i).val := by funext k; simp [u, pack, read]
  have h₁ (i) : read 1 (u i) = (d i).val := by funext k; simp [u, pack, read]
  have h₂ (i) : read 2 (u i) = rangeCode (f i) := by funext k; simp [u, pack, read]
  have hi : Injective u := by
    intro i j h
    exact e.injective (Subtype.ext ((h₀ i).symm.trans ((congrArg (read 0) h).trans (h₀ j))))
  obtain ⟨hm, hin⟩ := projection h₀
  obtain ⟨hm', hin'⟩ := projection h₁
  have hr : Continuous (fun x : range u ↦ (⟨_, hm x.property⟩ : T)) :=
    ((continuous_read _).comp continuous_subtypeVal).subtype_mk _
  have hr' : Continuous (fun x : range u ↦ (⟨_, hm' x.property⟩ : Y)) :=
    ((continuous_read _).comp continuous_subtypeVal).subtype_mk _
  refine ⟨range u, (mk_range_eq u hi).trans cardinal_boundingIndex,
    fun h ↦ lambdaPrime_of_injection h (continuous_read _) hm hin,
    fun h ↦ lambda_of_injection h hr (fun _ _ h ↦
      Subtype.ext (hin (Subtype.property _) (Subtype.property _) (congrArg Subtype.val h))),
    fun h ↦ qSet_of_injection h hr' (fun _ _ h ↦
      Subtype.ext (hin' (Subtype.property _) (Subtype.property _) (congrArg Subtype.val h))), ?_⟩
  have hs (z : range u) : read 2 z.val ∈ infiniteSupport := by
    obtain ⟨_, i, rfl⟩ := z
    change read 2 (u i) ∈ infiniteSupport
    rw [h₂]
    exact rangeCode_notMem_finiteSupport (hf i)
  let v (z : range u) : infiniteSupport := ⟨_, hs z⟩
  have hv : Continuous v := ((continuous_read 2).comp continuous_subtypeVal).subtype_mk hs
  refine ⟨supportEnum ∘ v, continuous_supportEnum.comp hv, fun hb ↦ hu (hb.mono ?_)⟩
  rintro _ ⟨i, rfl⟩
  have he : v (rangeFactorization u i) = ⟨_, rangeCode_notMem_finiteSupport (hf i)⟩ :=
    Subtype.ext (h₂ i)
  exact ⟨rangeFactorization u i, (congrArg supportEnum he).trans (supportEnum_rangeCode (hf i))⟩

/-- Any continuous unbounded map can be converted into a homeomorphic
relabelling whose branch compactification fails α₂. -/
theorem homeomorphic_failure {g : T → ℕ → ℕ} (hg : Continuous g)
    (hu : IsUnbounded (range g)) :
    ∃ Y : Set Bits, Nonempty (T ≃ₜ Y) ∧ ¬Space .two (branches Y).compactum :=
  ⟨_, ⟨(embedding_delayed hg).toHomeomorph⟩, fun h ↦ hu (bounded_of_two_delayed h)⟩

end TopologyByExample.Alpha.Branch
