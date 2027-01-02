/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Inducing.Lift
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Full transversals on projected matrices

The hypothesis about all thinnings passes to continuous images. To lift it
through an inducing map it suffices that each row separately projects injectively.
Splitting the images into disjoint subrows ensures that a chosen transversal
uses each fibre at most once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha.Transversal

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {x : X} {s : ℕ → Set X} {f : X → Y}

/-- Project a full transversal after pulling the prescribed thinning back to the rows. -/
theorem HasFull.image (h : HasFull x s) (hf : Continuous f) :
    HasFull (f x) (fun i ↦ f '' s i) := by
  intro t ht hi
  have hin (i) : (s i ∩ f ⁻¹' t i).Infinite := by
    refine .of_image f ?_
    rw [image_inter_preimage, inter_eq_right.mpr (ht i)]
    exact hi i
  obtain ⟨A, ha, hm⟩ := h _ (fun i ↦ inter_subset_left) hin
  refine ⟨_, ha.map hf, fun i him ↦ ?_⟩
  obtain ⟨z, hz, hza⟩ := hm i him
  exact ⟨f z, hz.2, mem_image_of_mem _ hza⟩

/-- Overlapping images of different rows are allowed. A disjoint splitting after
each thinning lets us lift one hit per row without repeating a projected value. -/
theorem HasFull.of_image (h : HasFull (f x) (fun i ↦ f '' s i))
    (hf : IsInducing f) (hs : Rows x s) (hi : ∀ i, InjOn f (s i)) : HasFull x s := by
  intro t ht hin
  have hr : Rows (f x) (fun i ↦ f '' t i) := fun i ↦
    ⟨((hs i).1.mono (ht i)).image f, (hin i).image ((hi i).mono (ht i)),
      ((hs i).2.2.subset (ht i)).map hf.continuous⟩
  obtain ⟨r, hr, hd, hsub⟩ := hr.split
  obtain ⟨a, ha, hc⟩ := full_transversal_iff.mp (h r
    (fun i ↦ (hsub i).trans (image_mono (ht i))) fun i ↦ (hr i).2.1)
  choose b hb he using fun i ↦ hsub i (ha i)
  have hai : Injective a := fun i j hij ↦ by_contra fun hn ↦
    disjoint_left.mp (hd hn) (ha i) (hij.symm ▸ ha j)
  refine full_transversal_iff.mpr ⟨b, hb, Converges.of_image_injOn
    (hc.subset ?_) hf ?_⟩
  · rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
    exact ⟨i, (he i).symm⟩
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
  exact congrArg b (hai ((he i).symm.trans (hij.trans (he j))))

end TopologyByExample.Alpha.Transversal
