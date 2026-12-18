/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionTagTopology
public import Mathlib.Order.Filter.Cocardinal
import Mathlib.Topology.Separation.Connected

/-!
# Stars with a common neighbourhood on every arm

Away from the centre use the disjoint sum topology. At the centre
require a common neighbourhood of the marked point on all arms.
In addition, a specified part of the arm must be present for a filter
of indices. The bottom filter imposes no extra condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.IndependentProjection.Fan

variable {ι X : Type}

/-- A copy of the punctured space on each arm, together with a common centre. -/
inductive Space (F : Filter ι) (P : Set X) (o : X)
  | hub
  | pt (i : ι) (y : {y : X // y ≠ o})

open Space

variable {F : Filter ι} {P : Set X} {o : X}

open Classical in
/-- The map of a full arm into the star. -/
@[expose] def arm (i : ι) (y : X) : Space F P o :=
  if h : y = o then hub else pt i ⟨y, h⟩

@[simp] theorem arm_root (i : ι) : arm i o = (hub : Space F P o) := by simp [arm]

@[simp] theorem arm_ne (i : ι) {y : X} (h : y ≠ o) :
    arm i y = (pt i ⟨y, h⟩ : Space F P o) := by simp [arm, h]

/-- Collapse the index coordinate. -/
@[expose] def fold : Space F P o → X
  | hub => o
  | pt _ y => y.val

@[simp] theorem fold_arm (i : ι) (y : X) : fold (arm i y : Space F P o) = y := by
  by_cases h : y = o
  · subst y; rw [arm_root]; rfl
  rw [arm_ne _ h]
  rfl

theorem covered [Nonempty ι] (z : Space F P o) : ∃ i y, arm i y = z := by
  cases z with
  | hub => exact ⟨Classical.arbitrary ι, o, arm_root _⟩
  | pt i y => exact ⟨i, y, arm_ne i y.prop⟩

theorem arm_inj {i j : ι} {a b : X} (ha : a ≠ o)
    (h : (arm i a : Space F P o) = arm j b) : i = j ∧ a = b := by
  have hab : a = b := by simpa only [fold_arm] using congrArg fold h
  subst b
  rw [arm_ne _ ha, arm_ne _ ha] at h
  exact ⟨(pt.inj h).1, rfl⟩

variable [TopologicalSpace X]

/-- All arm traces are open. At the hub there is a common neighbourhood
on every arm, and the entire marked set on a filter of arms. -/
@[expose] def OpenSet (U : Set (Space F P o)) : Prop :=
  (∀ i, IsOpen (arm i ⁻¹' U)) ∧ (hub ∈ U →
    (∃ V ∈ 𝓝 o, ∀ i, MapsTo (arm i) V U) ∧ ∀ᶠ i in F, MapsTo (arm i) P U)

instance : TopologicalSpace (Space F P o) where
  IsOpen := OpenSet
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦
    ⟨⟨univ, univ_mem, fun _ _ _ ↦ trivial⟩, Eventually.of_forall fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun i ↦ (hu.1 i).inter (hv.1 i), fun h ↦ ?_⟩
    obtain ⟨⟨A, ha, hA⟩, heu⟩ := hu.2 h.1
    obtain ⟨⟨B, hb, hB⟩, hev⟩ := hv.2 h.2
    exact ⟨⟨A ∩ B, inter_mem ha hb, fun i _ hx ↦ ⟨hA i hx.1, hB i hx.2⟩⟩,
      (heu.and hev).mono fun _ h _ hx ↦ ⟨h.1 hx, h.2 hx⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨fun i ↦ ?_, fun h ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1 i
    obtain ⟨U, hu, hh⟩ := h
    obtain ⟨⟨A, ha, hA⟩, he⟩ := (hs U hu).2 hh
    exact ⟨⟨A, ha, fun i _ hx ↦ ⟨U, hu, hA i hx⟩⟩, he.mono fun _ h _ hx ↦ ⟨U, hu, h hx⟩⟩

theorem isOpen_iff {U : Set (Space F P o)} : IsOpen U ↔ OpenSet U := Iff.rfl

theorem continuous_arm (i : ι) : Continuous (arm i : X → Space F P o) :=
  continuous_def.mpr fun _ h ↦ h.1 i

/-- Images of open sets omitting the marked point are open. -/
theorem open_arm (i : ι) {V : Set X} (hv : IsOpen V) (ho : o ∉ V) :
    IsOpen ((arm i : X → Space F P o) '' V) := by
  refine ⟨fun j ↦ ?_, ?_⟩
  · by_cases h : i = j
    · subst j
      have hi : Function.Injective (arm i : X → Space F P o) :=
        Function.LeftInverse.injective (g := fold) (fold_arm i)
      rwa [preimage_image_eq _ hi]
    have eq : arm j ⁻¹' ((arm i : X → Space F P o) '' V) = ∅ := by
      refine eq_empty_of_forall_notMem ?_
      rintro x ⟨y, hy, he⟩
      exact h (arm_inj (show y ≠ o from fun h ↦ ho (h ▸ hy)) he).1
    rw [eq]
    exact isOpen_empty
  rintro ⟨y, hy, he⟩
  rw [arm_ne _ (show y ≠ o from fun h ↦ ho (h ▸ hy))] at he
  contradiction



open Classical in
/-- Collapse all arms except one to the root on that arm. -/
@[expose] def retract (i : ι) : Space F P o → X
  | hub => o
  | pt j y => if i = j then y.val else o

omit [TopologicalSpace X] in
@[simp] theorem retract_arm (i : ι) (y : X) : retract i (arm i y : Space F P o) = y := by
  by_cases h : y = o
  · subst y; rw [arm_root]; rfl
  rw [arm_ne _ h]
  simp [retract]

omit [TopologicalSpace X] in
theorem retract_other {i j : ι} (h : i ≠ j) (y : X) :
    retract i (arm j y : Space F P o) = o := by
  by_cases hy : y = o
  · subst y; rw [arm_root]; rfl
  rw [arm_ne _ hy]
  simp [retract, h]

variable (hF : F ≤ cofinite)
include hF

theorem continuous_retract (i : ι) : Continuous (retract i : Space F P o → X) := by
  rw [continuous_def]
  intro V hv
  refine ⟨fun j ↦ ?_, fun h ↦ ?_⟩
  · by_cases e : i = j
    · subst j
      simp only [preimage_preimage, retract_arm, preimage_id']
      exact hv
    simp only [preimage_preimage, retract_other e]
    exact hv.preimage continuous_const
  change o ∈ V at h
  refine ⟨⟨V, hv.mem_nhds h, fun j z hz ↦ ?_⟩, ?_⟩
  · by_cases e : i = j
    · subst j
      rwa [mem_preimage, retract_arm]
    rwa [mem_preimage, retract_other e]
  filter_upwards [hF (eventually_cofinite_ne i)] with j hj
  intro y _
  rwa [mem_preimage, retract_other (Ne.symm hj)]

/-- The retractions separate the points. -/
theorem hausdorff [T2Space X] : T2Space (Space F P o) := by
  classical
  refine T2Space.of_injective_continuous (f := fun z : Space F P o ↦ fun i ↦ retract i z)
    ?_ (continuous_pi (continuous_retract hF))
  rintro (_ | ⟨i, y⟩) (_ | ⟨j, z⟩) h
  · rfl
  · exact (z.prop (by simpa [retract] using (congrFun h j).symm)).elim
  · exact (y.prop (by simpa [retract] using congrFun h i)).elim
  by_cases e : i = j
  · subst j
    have hy : y = z := Subtype.ext (by simpa [retract] using congrFun h i)
    rw [hy]
  exact (y.prop (by simpa [retract, e] using congrFun h i)).elim

end TopologyByExample.IndependentProjection.Fan
