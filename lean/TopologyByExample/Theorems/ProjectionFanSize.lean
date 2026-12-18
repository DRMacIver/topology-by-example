/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanMetric
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.CountablyCompactPerfectlyNormalWeight
import TopologyByExample.Spaces.Sphere
import all TopologyByExample.Operators.GapTransfers

/-!
# Cardinality, weight and extent of stars

An open patch on each arm bounds the number of arms by the weight.
In a uniform star one point on each arm, at a fixed coordinate,
gives a closed discrete set. Conversely each discrete set has only
countably many points in any second countable arm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.IndependentProjection.Fan

open Space WedgeAt Tag

variable {ι X : Type} {F : Filter ι} {P : Set X} {o : X} {s : S}

/-- A star with a sphere attached at the hub. -/
abbrev Tagged (F : Filter ι) (P : Set X) (o : X) (s : S) :=
  WedgeAt S (Space F P o) s hub

/-- The cardinality bound depends only on the size and number of arms. -/
theorem small [Nonempty ι] (hi : #ι ≤ 𝔠) (hx : #X ≤ 𝔠) : #(Space F P o) ≤ 𝔠 := by
  have hs : Function.Surjective (fun p : ι × X ↦ (arm p.1 p.2 : Space F P o)) := by
    intro z
    obtain ⟨i, y, he⟩ := covered z
    exact ⟨(i, y), he⟩
  refine (mk_le_of_surjective hs).trans ?_
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hi hx).trans_eq continuum_mul_self

/-- The same estimate holds with the sphere. -/
theorem tagged_small [Nonempty ι] (hi : #ι ≤ 𝔠) (hx : #X ≤ 𝔠) : #(Tagged F P o s) ≤ 𝔠 := by
  have h : #S ≤ 𝔠 := mk_le_continuum_of_countablyCompactSpace_of_perfectlyNormalSpace
  have hs : Function.Surjective (Sum.elim (inl : S → Tagged F P o s) inr) := by
    intro z
    rcases Tag.parts z with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · exact ⟨Sum.inl a, rfl⟩
    exact ⟨Sum.inr b, rfl⟩
  refine (mk_le_of_surjective hs).trans ?_
  rw [mk_sum, lift_id, lift_id]
  exact (add_le_add h (small hi hx)).trans_eq (Cardinal.add_eq_self aleph0_le_continuum)

/-- A point in each punctured arm gives a lower bound. -/
theorem large [Nontrivial X] : #ι ≤ #(Tagged F P o s) := by
  obtain ⟨y, hy⟩ := exists_ne o
  exact mk_le_of_injective (f := fun i : ι ↦ (inr (pt i ⟨y, hy⟩) : Tagged F P o s))
    fun _ _ h ↦ (pt.inj (inr_injective h)).1

variable [TopologicalSpace X] [T1Space X]

/-- Each arm needs a different basis element. -/
theorem index_bound [Nontrivial X] [h : WeightAtMostContinuum (Space F P o)] : #ι ≤ 𝔠 := by
  obtain ⟨B, hb, hc⟩ := h.out
  obtain ⟨y, hy⟩ := exists_ne o
  have ex (i : ι) : ∃ U : B, arm i y ∈ U.val ∧ U.val ⊆ arm i '' {o}ᶜ := by
    obtain ⟨U, hu, hm, hs⟩ := hb.isOpen_iff.mp
      (open_arm i isOpen_compl_singleton (by simp)) _ (mem_image_of_mem _ hy)
    exact ⟨⟨U, hu⟩, hm, hs⟩
  choose u hu hs using ex
  refine (mk_le_of_injective (f := u) ?_).trans hc
  intro i j h
  obtain ⟨z, -, he⟩ := hs j (show arm i y ∈ (u j).val from h ▸ hu i)
  exact (arm_inj hy he.symm).1


omit [T1Space X] in
private theorem discrete_count [SecondCountableTopology X] {D : Set X} (h : IsDiscrete D) :
    #D ≤ ℵ₀ := by
  have := h.to_subtype
  have := (separableSpace_iff_countable (α := D)).mp inferInstance
  exact mk_le_aleph0

omit [T1Space X] in
/-- The sphere and all the arms meet a discrete set in countably many points each. -/
theorem discrete_le [Infinite ι] [SecondCountableTopology X] {D : Set (Tagged F P o s)}
    (hd : IsDiscrete D) : #D ≤ #ι := by
  let f (i : ι) (y : X) := (inr (arm i y) : Tagged F P o s)
  let g := (inl : S → Tagged F P o s)
  have h : D ⊆ (g '' (g ⁻¹' D)) ∪ ⋃ i, f i '' (f i ⁻¹' D) := by
    intro z hz
    rcases Tag.parts z with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · exact .inl ⟨a, hz, rfl⟩
    obtain ⟨i, y, rfl⟩ := covered b
    exact .inr (mem_iUnion.mpr ⟨i, y, hz, rfl⟩)
  refine (mk_le_mk_of_subset h).trans ((mk_union_le _ _).trans
    ((add_le_add ?_ ?_).trans_eq (Cardinal.add_eq_self (aleph0_le_mk ι))))
  · exact mk_image_le.trans ((discrete_count
      (hd.preimage WedgeAt.continuous_inl.continuousOn inl_injective)).trans (aleph0_le_mk _))
  refine (mk_iUnion_le _).trans ((mul_le_mul' le_rfl (ciSup_le' fun i ↦ ?_)).trans_eq
    (Cardinal.mul_eq_self (aleph0_le_mk ι)))
  have hi : Function.Injective (f i) :=
    inr_injective.comp (Function.LeftInverse.injective (g := fold) (fold_arm i))
  exact mk_image_le.trans ((discrete_count (hd.preimage
    (WedgeAt.continuous_inr.comp (continuous_arm i)).continuousOn hi)).trans (aleph0_le_mk _))

/-- A fixed non-root coordinate gives a closed discrete copy of the index set. -/
theorem cross_section [Nontrivial X] (P : Set X) (o : X) (ι : Type) :
    ∃ D : Set (Space (⊥ : Filter ι) P o), IsClosed D ∧ IsDiscrete D ∧ #ι ≤ #D := by
  obtain ⟨y, hy⟩ := exists_ne o
  let f := fun i : ι ↦ (arm i y : Space (⊥ : Filter ι) P o)
  have hi : Function.Injective f := fun _ _ h ↦ (arm_inj hy h).1
  refine ⟨range f, ?_, ?_, by simpa only [lift_id] using (mk_range_eq_of_injective hi).ge⟩
  · rw [← isOpen_compl_iff]
    constructor
    · intro i
      have he : arm i ⁻¹' (range f)ᶜ = {y}ᶜ := by
        ext z
        exact not_congr ⟨fun ⟨_, h⟩ ↦ (arm_inj hy h).2.symm, fun h ↦ ⟨i, congrArg (arm i)
          (show z = y from h).symm⟩⟩
      rw [he]
      exact isOpen_compl_singleton
    intro _
    exact ⟨⟨{y}ᶜ, isOpen_compl_singleton.mem_nhds hy.symm,
      fun i z hz ⟨_, h⟩ ↦ hz (arm_inj hy h).2.symm⟩, trivial⟩
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro _ ⟨i, rfl⟩
  refine ⟨_, open_arm i (isOpen_compl_singleton (x := o)) (by simp), ?_⟩
  ext z
  constructor
  · rintro ⟨⟨u, hu, he⟩, j, rfl⟩
    exact congrArg f (arm_inj hy he.symm).1
  rintro rfl
  exact ⟨⟨y, hy, rfl⟩, mem_range_self _⟩

end TopologyByExample.IndependentProjection.Fan
