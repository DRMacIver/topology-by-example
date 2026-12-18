/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LongRecognition
public import TopologyByExample.Theorems.OrderedRecognitionCompact
public import TopologyByExample.Theorems.HalfLineCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.TargetSpaceClosures

/-!
# Nonseparable connected ordered one-manifolds

At least one side of a nonseparable path-connected ordered space must be long.
The other side either ends at a point, is short, or is also long. These three
possibilities give the long ray, the open long ray and the long line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace OrderDual

namespace TopologyByExample.LongRecognition

section Ordered

variable {X Y : Type*} [LinearOrder X] [LinearOrder Y]

private theorem glue {a : X} {b : Y} (l : Iic a ≃o Iic b) (r : Ici a ≃o Ici b) :
    Nonempty (X ≃o Y) := by
  let f (x : X) : Y := if h : x ≤ a then l ⟨x, h⟩ else r ⟨x, (not_le.mp h).le⟩
  have left (x : Iic a) : f x = (l x).val := dite_eq_left x.property
  have right (x : Ici a) : f x = (r x).val := by
    by_cases h : x.val ≤ a
    · have e : x = ⊥ := Subtype.ext (le_antisymm h x.property)
      rw [e, r.map_bot]
      exact (left ⊤).trans (congrArg Subtype.val l.map_top)
    · exact dite_eq_right h
  have mono : StrictMono f := by
    intro x y hxy
    by_cases hy : y ≤ a
    · rw [left ⟨x, hxy.le.trans hy⟩, left ⟨y, hy⟩]
      exact l.strictMono hxy
    by_cases hx : x ≤ a
    · rw [left ⟨x, hx⟩, right ⟨y, (not_le.mp hy).le⟩]
      have h := r.strictMono (show ⊥ < (⟨y, (not_le.mp hy).le⟩ : Ici a) from not_le.mp hy)
      rw [r.map_bot] at h
      exact (l ⟨x, hx⟩).property.trans_lt h
    · rw [right ⟨x, (not_le.mp hx).le⟩, right ⟨y, (not_le.mp hy).le⟩]
      exact r.strictMono hxy
  refine ⟨mono.orderIsoOfSurjective f fun y ↦ ?_⟩
  rcases le_total y b with h | h
  · exact ⟨_, (left (l.symm ⟨y, h⟩)).trans (congrArg Subtype.val (l.apply_symm_apply _))⟩
  · exact ⟨_, (right (r.symm ⟨y, h⟩)).trans (congrArg Subtype.val (r.apply_symm_apply _))⟩

private theorem cofinal_of_not_long (h : ¬(NoMaxOrder X ∧ BoundedCountables X)) :
    ∃ S : Set X, S.Countable ∧ ∀ x, ∃ y ∈ S, x ≤ y := by
  by_cases hm : NoMaxOrder X
  · have hn : ¬BoundedCountables X := fun hl ↦ h ⟨hm, hl⟩
    unfold BoundedCountables at hn
    push Not at hn
    obtain ⟨S, hs, hu⟩ := hn
    refine ⟨S, hs, fun x ↦ ?_⟩
    obtain ⟨y, hy, hxy⟩ := not_bddAbove_iff.mp hu x
    exact ⟨y, hy, hxy.le⟩
  · obtain ⟨x, hx⟩ := not_forall.mp (show ¬∀ x : X, ∃ y, x < y from fun h ↦ hm ⟨h⟩)
    exact ⟨{x}, countable_singleton _, fun y ↦ ⟨x, rfl, not_lt.mp fun h ↦ hx ⟨y, h⟩⟩⟩

variable [TopologicalSpace X] [OrderTopology X] [PathPreconnectedSpace X]

private theorem long_side (hn : ¬SeparableSpace X) :
    (NoMaxOrder X ∧ BoundedCountables X) ∨ (NoMaxOrder Xᵒᵈ ∧ BoundedCountables Xᵒᵈ) := by
  by_contra! h
  obtain ⟨S, hs, hS⟩ := cofinal_of_not_long (X := X) (fun hh ↦ h.1 hh.1 hh.2)
  obtain ⟨T, ht, hT⟩ := cofinal_of_not_long (X := Xᵒᵈ) (fun hh ↦ h.2 hh.1 hh.2)
  let γ (t : Xᵒᵈ) (s : X) := (PathPreconnectedSpace.joined (ofDual t) s).somePath
  obtain ⟨D, hd, hD⟩ := exists_countable_dense unitInterval
  apply hn
  refine ⟨⟨⋃ t ∈ T, ⋃ s ∈ S, γ t s '' D,
    ht.biUnion fun _ _ ↦ hs.biUnion fun _ _ ↦ hd.image _, fun x ↦ ?_⟩⟩
  obtain ⟨t, ht', htx⟩ := hT (toDual x)
  obtain ⟨s, hs', hxs⟩ := hS x
  obtain ⟨u, rfl⟩ := (isPreconnected_range (γ t s).continuous).Icc_subset
    ⟨0, (γ t s).source⟩ ⟨1, (γ t s).target⟩ (show x ∈ Icc (ofDual t) s from ⟨htx, hxs⟩)
  apply closure_mono (subset_iUnion₂_of_subset t ht' (subset_iUnion₂_of_subset s hs' subset_rfl))
  exact image_closure_subset_closure_image (γ t s).continuous ⟨u, hD u, rfl⟩

private theorem classify_right [NoMaxOrder X] [Nonempty X] (hl : BoundedCountables X) :
    Nonempty (X ≃ₜ LongRay) ∨ Nonempty (X ≃ₜ LongLine) ∨ Nonempty (X ≃ₜ OpenLongRay) := by
  by_cases hmin : NoMinOrder X
  · have : PathPreconnectedSpace Xᵒᵈ := (inferInstance : PathPreconnectedSpace X)
    let a := Classical.arbitrary X
    obtain ⟨r⟩ := long_end a hl
    right
    by_cases hd : BoundedCountables Xᵒᵈ
    · left
      let b := Classical.arbitrary LongLine
      have : PathPreconnectedSpace LongLineᵒᵈ := (inferInstance : PathPreconnectedSpace LongLine)
      obtain ⟨l⟩ := long_end (toDual a) hd
      obtain ⟨u⟩ := long_end b (fun _ hs ↦ (LongLine.bddAbove_bddBelow_of_countable hs).1)
      obtain ⟨v⟩ := long_end (toDual b)
        (fun _ hs ↦ (LongLine.bddAbove_bddBelow_of_countable hs).2)
      obtain ⟨e⟩ := glue (a := a) (b := b) (l.trans v.symm).dual (r.trans u.symm)
      exact ⟨e.toHomeomorph⟩
    · right
      let b := OpenLongRay.r 0
      have : PathPreconnectedSpace OpenLongRayᵒᵈ :=
        (inferInstance : PathPreconnectedSpace OpenLongRay)
      have hn : ¬BoundedCountables OpenLongRayᵒᵈ := by
        intro h
        obtain ⟨z, hz⟩ := h (countable_range fun n ↦ toDual (OpenLongRay.r n))
        obtain ⟨n, hn⟩ := OpenLongRay.exists_r_lt (ofDual z)
        exact hn.not_ge (hz (mem_range_self n))
      obtain ⟨l⟩ := short_end (toDual a) hd
      obtain ⟨u⟩ := long_end b (fun _ hs ↦ OpenLongRay.bddAbove_of_countable hs)
      obtain ⟨v⟩ := short_end (toDual b) hn
      obtain ⟨e⟩ := glue (a := a) (b := b) (l.trans v.symm).dual (r.trans u.symm)
      exact ⟨e.toHomeomorph⟩
  · left
    obtain ⟨a, ha⟩ := not_forall.mp (show ¬∀ a : X, ∃ x, x < a from fun h ↦ hmin ⟨h⟩)
    have he : Ici a = univ := eq_univ_of_forall fun x ↦ not_lt.mp fun hx ↦ ha ⟨x, hx⟩
    obtain ⟨e⟩ := long_end a hl
    exact ⟨((OrderIso.Set.univ.symm.trans (Set.orderIsoOfEq _ _ he.symm)).trans e).toHomeomorph⟩

/-- The three possible nonseparable path-connected ordered spaces. -/
theorem trichotomy (hn : ¬SeparableSpace X) :
    Nonempty (X ≃ₜ LongRay) ∨ Nonempty (X ≃ₜ LongLine) ∨ Nonempty (X ≃ₜ OpenLongRay) := by
  have : Nonempty X := not_isEmpty_iff.mp fun _ ↦ hn inferInstance
  rcases long_side hn with ⟨h, hs⟩ | ⟨h, hs⟩
  · exact classify_right hs
  · have : PathPreconnectedSpace Xᵒᵈ := (inferInstance : PathPreconnectedSpace X)
    exact classify_right (X := Xᵒᵈ) hs

end Ordered

variable {X : Type*} [TopologicalSpace X]

/-- A nonseparable path-connected linearly orderable space is one of the three long spaces. -/
theorem trichotomyOfOrder [PathPreconnectedSpace X]
    (ho : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (hn : ¬SeparableSpace X) :
    Nonempty (X ≃ₜ LongRay) ∨ Nonempty (X ≃ₜ LongLine) ∨ Nonempty (X ≃ₜ OpenLongRay) := by
  obtain ⟨o, ht⟩ := ho
  exact trichotomy hn

/-- The left endpoint of the long ray rules out real line charts. -/
theorem not_one_longRay : ¬LocalModels.Charts LongRay ℝ := by
  intro h
  obtain ⟨x, hx⟩ := exists_gt (⊥ : LongRay)
  obtain ⟨e⟩ := initialChart hx
  have h' : LocalModels.Charts (Iio x) ℝ :=
    ⟨fun y ↦ LocalModels.At.pull (x := y) isOpen_Iio.isOpenEmbedding_subtypeVal (h.out _)⟩
  have hv : LocalModels.Variable false (Iio x) := ⟨fun y ↦ ⟨1, by
    change LocalModels.At y (Fin 1 → ℝ)
    exact (h'.out y).change (Homeomorph.funUnique (Fin 1) ℝ).symm⟩⟩
  exact TargetSpaceClosures.not_locallyEuclidean_halfOpenInterval
    ((LocalModels.variable_iff e.toHomeomorph).mp hv)

variable [PreconnectedSpace X] [T2Space X]

/-- Nonseparable connected Hausdorff one-manifolds with boundary have three possible types. -/
theorem halfLineTrichotomy (h : LocalModels.Charts X (Ici (0 : ℝ))) (hn : ¬SeparableSpace X) :
    Nonempty (X ≃ₜ LongRay) ∨ Nonempty (X ≃ₜ LongLine) ∨ Nonempty (X ≃ₜ OpenLongRay) := by
  have := LocalModels.half_path h
  have := pathPreconnectedSpace_iff_preconnectedSpace (X := X) |>.mpr inferInstance
  exact trichotomyOfOrder (OrderedRecognition.nonseparable h hn) hn

/-- A nonempty boundary distinguishes the long ray. -/
theorem longRay (h : LocalModels.Charts X (Ici (0 : ℝ))) (hn : ¬SeparableSpace X)
    (hb : ¬LocalModels.Charts X ℝ) : Nonempty (X ≃ₜ LongRay) := by
  rcases halfLineTrichotomy h hn with he | ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩
  · exact he
  · exact (hb ((LocalModels.charts_iff e).mpr LocalModels.long_line)).elim
  · exact (hb ((LocalModels.charts_iff e).mpr LocalModels.open_long_ray)).elim

/-- Of the two boundaryless long spaces, only the long line is countably compact. -/
theorem longLine [CountablyCompactSpace X] (h : LocalModels.Charts X ℝ)
    (hn : ¬SeparableSpace X) : Nonempty (X ≃ₜ LongLine) := by
  have hc := TargetSpaceClosures.locallyHalfLine_of_locallyOneEuclidean h
  rcases halfLineTrichotomy hc hn with ⟨⟨e⟩⟩ | he | ⟨⟨e⟩⟩
  · exact (not_one_longRay ((LocalModels.charts_iff e).mp h)).elim
  · exact he
  · exact (OpenLongRay.not_countablyCompactSpace
      ((Homeomorph.countablyCompactSpace_iff e).mp inferInstance)).elim

/-- Failure of countable compactness distinguishes the open long ray. -/
theorem openLongRay (h : LocalModels.Charts X ℝ) (hn : ¬SeparableSpace X)
    (hc : ¬CountablyCompactSpace X) : Nonempty (X ≃ₜ OpenLongRay) := by
  have hh := TargetSpaceClosures.locallyHalfLine_of_locallyOneEuclidean h
  rcases halfLineTrichotomy hh hn with ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩ | he
  · exact (not_one_longRay ((LocalModels.charts_iff e).mp h)).elim
  · exact (hc ((Homeomorph.countablyCompactSpace_iff e).mpr inferInstance)).elim
  · exact he

end TopologyByExample.LongRecognition
