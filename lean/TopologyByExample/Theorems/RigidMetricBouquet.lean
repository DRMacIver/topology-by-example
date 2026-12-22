/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.UniformConvergence
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Connected.Basic
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A metric bouquet with a distinguished centre

Take copies of a metric space indexed by an uncountable set and glue them at
chosen points. Away from the centre this is a topological sum. If the copies
are separable and the chosen points are nonisolated, only the centre lacks
a separable neighbourhood. This lets rigidity pass from the sum to the bouquet.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace
open scoped UniformConvergence

namespace TopologyByExample.MetricBouquet

variable {ι K : Type*} (p : ι → K)

/-- In the uniform topology, allow at most one coordinate to vary from its basepoint. -/
abbrev Space := {f : ι →ᵤ K // ∃ i, ∀ j, j ≠ i → UniformFun.toFun f j = p j}

/-- All copies meet at the function of basepoints. -/
def centre [Nonempty ι] : Space p :=
  ⟨UniformFun.ofFun p, Classical.arbitrary ι, fun _ _ ↦ rfl⟩

open Classical in
/-- Insert a point of the copy at the indicated coordinate. -/
def arm (i : ι) (x : K) : Space p :=
  ⟨UniformFun.ofFun (update p i x), i, fun _ h ↦ update_of_ne h _ _⟩

private def coord (i : ι) (f : Space p) : K := UniformFun.toFun f.val i

private theorem arm_coord (i : ι) (x : K) : coord p i (arm p i x) = x := by
  classical
  simp only [coord, arm, UniformFun.toFun_ofFun, update_self]

private theorem arm_base [Nonempty ι] (i : ι) : arm p i (p i) = centre p := by
  classical
  exact Subtype.ext (congrArg UniformFun.ofFun (update_eq_self i p))

private theorem cases_arm (f : Space p) : ∃ i, arm p i (coord p i f) = f := by
  classical
  obtain ⟨i, hi⟩ := f.property
  refine ⟨i, Subtype.ext (UniformFun.toFun.injective (funext fun j ↦ ?_))⟩
  by_cases h : j = i
  · subst j
    exact arm_coord p i _
  · exact (update_of_ne h _ _).trans (hi j h).symm

/-- The sum of the punctured copies maps to the complement of the centre. -/
def incl (z : Σ i, ↥({p i}ᶜ : Set K)) : Space p := arm p z.1 z.2.val

private theorem incl_injective : Injective (incl p) := by
  classical
  rintro ⟨i, x⟩ ⟨j, y⟩ h
  have he := congrArg (coord p i) h
  change coord p i (arm p i x.val) = coord p i (arm p j y.val) at he
  rw [arm_coord] at he
  by_cases hne : i = j
  · subst j
    rw [arm_coord] at he
    exact congrArg (Sigma.mk i) (Subtype.ext he)
  · exact (x.property (he.trans (update_of_ne hne _ _))).elim

/-- The punctured arms cover exactly the complement of the centre. -/
theorem range_incl [Nonempty ι] : range (incl p) = {centre p}ᶜ := by
  ext f
  constructor
  · rintro ⟨⟨i, x⟩, rfl⟩ he
    exact x.property ((arm_coord p i x.val).symm.trans (congrArg (coord p i) he))
  · intro h
    obtain ⟨i, hi⟩ := cases_arm p f
    exact ⟨⟨i, ⟨coord p i f, fun he ↦ h (hi.symm.trans
      ((congrArg (arm p i) he).trans (arm_base p i)))⟩⟩, hi⟩

variable [MetricSpace K]

private theorem continuous_arm (i : ι) : Continuous (arm p i) := by
  classical
  have h : LipschitzWith 1 (fun x ↦ UniformFun.ofFun (update p i x)) := by
    refine UniformFun.lipschitzWith_iff.mpr fun j ↦ ?_
    by_cases hj : j = i
    · subst j
      simp only [UniformFun.toFun_ofFun, update_self]
      exact LipschitzWith.id
    · simp only [UniformFun.toFun_ofFun, update_of_ne hj]
      exact (LipschitzWith.const _).weaken zero_le_one
  exact h.continuous.subtype_mk _

private theorem open_arm (i : ι) :
    IsOpenMap (fun x : ↥({p i}ᶜ : Set K) ↦ arm p i x.val) := by
  classical
  intro U hU
  have he : (fun x : ↥({p i}ᶜ : Set K) ↦ arm p i x.val) '' U =
      coord p i ⁻¹' (Subtype.val '' U) := by
    ext f
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x, hx, (arm_coord p i _).symm⟩
    · rintro ⟨x, hx, he⟩
      obtain ⟨j, hj⟩ := cases_arm p f
      refine ⟨x, hx, ?_⟩
      by_cases hij : i = j
      · subst j
        exact (congrArg (arm p i) he).trans hj
      · have hh := congrArg (coord p i) hj.symm
        exact (x.property ((he.trans hh).trans (update_of_ne hij _ _))).elim
  rw [he]
  exact (isOpen_compl_singleton.isOpenMap_subtypeVal _ hU).preimage
    ((UniformFun.lipschitzWith_eval i).continuous.comp continuous_subtypeVal)

/-- Deleting the centre gives the disjoint sum with its ordinary sum topology. -/
theorem embedding : IsOpenEmbedding (incl p) :=
  .of_continuous_injective_isOpenMap
    (continuous_sigma_iff.mpr fun i ↦ (continuous_arm p i).comp continuous_subtypeVal)
    (incl_injective p) (isOpenMap_sigma.mpr (open_arm p))

/-- Every copy is connected and contains the centre. -/
theorem preconnectedSpace [Nonempty ι] [PreconnectedSpace K] : PreconnectedSpace (Space p) := by
  constructor
  apply isPreconnected_of_forall (centre p)
  intro f _
  obtain ⟨i, hi⟩ := cases_arm p f
  exact ⟨range (arm p i), subset_univ _, ⟨_, arm_base p i⟩, ⟨_, hi⟩,
    isPreconnected_range (continuous_arm p i)⟩

variable [Uncountable ι] [SeparableSpace K]

/-- Every homeomorphism fixes the centre if all the attaching points are nonisolated. -/
theorem fixes_centre (hn : ∀ i, ¬IsOpen ({p i} : Set K))
    (e : Space p ≃ₜ Space p) : e (centre p) = centre p := by
  by_contra he
  let U (i : ι) := range (fun x : ↥({p i}ᶜ : Set K) ↦ arm p i x.val)
  have ho (i) : IsOpen (U i) := (open_arm p i).isOpen_range
  have hd : Pairwise (Disjoint on U) := by
    intro i j hij
    apply disjoint_left.mpr
    rintro _ ⟨x, rfl⟩ ⟨y, hy⟩
    exact hij (congrArg Sigma.fst (incl_injective p
      (show incl p ⟨i, x⟩ = incl p ⟨j, y⟩ from hy.symm)))
  obtain ⟨⟨i, x⟩, hx⟩ := (range_incl p).symm ▸
    (show e (centre p) ∈ ({centre p}ᶜ : Set (Space p)) from he)
  let V (j : ι) := (e.symm ∘ arm p i) ⁻¹' U j
  have hv : Pairwise (Disjoint on V) :=
    fun _ _ hij ↦ Disjoint.preimage _ (hd hij)
  have hvopen (j) : IsOpen (V j) :=
    (ho j).preimage (e.symm.continuous.comp (continuous_arm p i))
  have hvne (j) : (V j).Nonempty := by
    let W := (e ∘ arm p j) ⁻¹' U i
    have hw : IsOpen W := (ho i).preimage (e.continuous.comp (continuous_arm p j))
    have hwj : p j ∈ W := by
      change e (arm p j (p j)) ∈ U i
      rw [arm_base]
      exact ⟨x, hx⟩
    obtain ⟨y, hy, hne⟩ : ∃ y ∈ W, y ≠ p j := by
      by_contra! h
      apply hn j
      rwa [show ({p j} : Set K) = W from
        Subset.antisymm (singleton_subset_iff.mpr hwj) (fun y ↦ h y)]
    obtain ⟨z, hz⟩ := hy
    refine ⟨z.val, ?_⟩
    change e.symm (arm p i z.val) ∈ U j
    change arm p i z.val = e (arm p j y) at hz
    rw [hz, e.symm_apply_apply]
    exact ⟨⟨y, hne⟩, rfl⟩
  exact not_countable (α := ι) (hv.countable_of_isOpen_disjoint hvopen hvne)

/-- Rigidity passes from the sum of punctured copies to the entire bouquet. -/
theorem rigidSpace (hn : ∀ i, ¬IsOpen ({p i} : Set K))
    (hr : RigidSpace (Σ i, ↥({p i}ᶜ : Set K))) : RigidSpace (Space p) := by
  constructor
  intro e
  have he := fixes_centre p hn e
  have him : e '' range (incl p) = range (incl p) := by
    rw [range_incl, e.image_compl, image_singleton, he]
  let a := (embedding p).toIsEmbedding.toHomeomorph
  let b := (e.image (range (incl p))).trans (Homeomorph.setCongr him)
  have hf := hr.out (a.trans (b.trans a.symm))
  apply Homeomorph.ext
  intro f
  by_cases h : f = centre p
  · rwa [h]
  obtain ⟨x, rfl⟩ := (show f ∈ range (incl p) by rw [range_incl]; exact h)
  have ha : a.symm (b (a x)) = x := DFunLike.congr_fun hf x
  exact congrArg Subtype.val (a.symm_apply_eq.mp ha)

end TopologyByExample.MetricBouquet
