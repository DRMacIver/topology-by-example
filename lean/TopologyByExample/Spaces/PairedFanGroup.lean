/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairedFan
import TopologyByExample.Spaces.ForkGroup

/-!
# Compact-open group operations for the paired fan with wings

The two wings preserve Alexandrov discreteness and finiteness of point
closures. Comparable points of a homeomorphism orbit therefore have
identical closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DoubleRay

open Space

variable {X W : Type} [TopologicalSpace X] [TopologicalSpace W] {q : Link W X}

/-- Open traces and the two implications defining openness pass through intersections. -/
theorem alexandrov [AlexandrovDiscrete X] [AlexandrovDiscrete W] :
    AlexandrovDiscrete (Space q) := by
  constructor
  intro S hs
  refine ⟨?_, fun b ↦ ?_, fun w hw b U hu ↦ (hs U hu).2.2.1 w (hw U hu) b,
    fun b i h z hz U hu ↦ (hs U hu).2.2.2 b i (h U hu) hz⟩
  · rw [preimage_sInter]
    exact isOpen_iInter₂ fun U hu ↦ (hs U hu).1
  · rw [preimage_sInter]
    exact isOpen_iInter₂ fun U hu ↦ (hs U hu).2.1 b

/-- The closure of a wing point lies over the closure of its projection, apart
from possible poles. Finite point closures on both levels suffice. -/
theorem finite_point_closures (hx : ∀ x : X, (closure {x}).Finite)
    (hw : ∀ w : W, (closure {w}).Finite) (z : Space q) : (closure {z}).Finite := by
  let F (S : Set X) (T : Set W) : Set (Space q) :=
    base '' S ∪ ⋃ b, wing b '' T ∪ range (pole b)
  have bound (S : Set X) (T : Set W) (hs : S.Finite) (ht : T.Finite)
      (hsc : IsClosed S) (htc : IsClosed T) (hm : MapsTo q.map T S) :
      z ∈ F S T → (closure {z}).Finite := by
    have hf : (F S T).Finite := (hs.image _).union
      (finite_iUnion fun _ ↦ (ht.image _).union (finite_range _))
    have ho : IsOpen (F S T)ᶜ := by
      refine ⟨?_, fun b ↦ ?_, fun w h b ↦ ?_, ?_⟩
      · convert hsc.isOpen_compl using 1
        ext
        simp [F]
      · convert htc.isOpen_compl using 1
        ext
        simp [F]
      · have h' : q.map w ∉ S := by simpa [F] using h
        have ht' : w ∉ T := fun hw ↦ h' (hm hw)
        simp [F, ht']
      · simp [F]
    exact fun h ↦ hf.subset (closure_minimal (singleton_subset_iff.mpr h)
      (isOpen_compl_iff.mp ho))
  cases z with
  | base x =>
    apply bound _ ∅ (hx x) finite_empty isClosed_closure isClosed_empty (fun _ h ↦ h.elim)
    exact .inl (mem_image_of_mem _ (subset_closure (mem_singleton _)))
  | wing b w =>
    apply bound _ _ (hx (q.map w)) (hw w) isClosed_closure isClosed_closure
      (fun _ h ↦ by simpa only [image_singleton] using
        mem_closure_image q.proper.continuous.continuousAt h)
    exact .inr (mem_iUnion.mpr ⟨b, .inl (mem_image_of_mem _ (subset_closure (mem_singleton _)))⟩)
  | pole b i =>
    apply bound ∅ ∅ finite_empty finite_empty isClosed_empty isClosed_empty (fun _ h ↦ h.elim)
    exact .inr (mem_iUnion.mpr ⟨b, .inr (mem_range_self i)⟩)

end TopologyByExample.DoubleRay

namespace TopologyByExample.PairedFan

open Space

/-- Arbitrary intersections of open sets are open on the two wings over the fan. -/
theorem wings_alexandrov : AlexandrovDiscrete Wings := DoubleRay.alexandrov

private theorem finite_closure (z : Space) : (closure {z}).Finite := by
  let x : ℝ := match z with
    | hub _ => 0
    | endpoint y | tip y _ _ => y
  have hf : (range hub ∪ {endpoint x} ∪ ⋃ b, range (tip x b)).Finite :=
    ((finite_range _).union (finite_singleton _)).union (finite_iUnion fun _ ↦ finite_range _)
  apply hf.subset
  intro w hw
  have h := spec.mp (specializes_iff_mem_closure.mpr hw)
  cases w with
  | hub i => exact .inl (.inl (mem_range_self _))
  | endpoint y =>
    have hxy : x = y := by cases z <;> simp_all [x]
    exact .inl (.inr (congrArg endpoint hxy.symm))
  | tip y b i =>
    have hxy : x = y := by cases z <;> simp_all [x]
    exact .inr (mem_iUnion.mpr ⟨b, i, by rw [hxy]⟩)

/-- Each point closure is finite, so comparable points on the same orbit are
indistinguishable. -/
theorem compactOpen : CompactOpenHomeoGroup Wings := by
  have := wings_alexandrov
  exact compactOpen_of_finite_point_closures
    (DoubleRay.finite_point_closures finite_closure finite_closure)

end TopologyByExample.PairedFan
