/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.RayCount
public import TopologyByExample.Theorems.FixedPointCubical.TopSphere
public import TopologyByExample.Theorems.FixedPointCubical.Descend
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Selecting an odd top component

The selected part of the boundary is a union of whole components
because it avoids the test interface. At least one must meet
the test ray an odd number of times.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {ι κ : Type*} {U : ι → Set Pt} {A : Nerve ι} {V : ι → Set X} {i j k : ι}

variable {l m n : Axis} {p q : Bits} {σ : Signs}

variable {P : ι → Block} {R : Block}

variable {W : Set Pt}

theorem parity_component (hf : (hits π a S).Finite) (ht : T ⊆ S)
    (hh : ∀ x ∈ T, connectedComponentIn S x ⊆ T) (ho : parity π a T ≠ 0) :
    ∃ C, Component S C ∧ parity π a C ≠ 0 := by
  induction hl : (hits π a T).ncard using Nat.strong_induction_on generalizing T with
  | ind n ih =>
  have hu : (hits π a T).Nonempty := Set.ne_empty_iff_nonempty.mp
    (fun he ↦ ho (by simp [parity, he]))
  obtain ⟨x, hx⟩ := hu
  let C := connectedComponentIn S x
  have hc : Component S C := component_of (ht hx.1)
  have hct : C ⊆ T := hh _ hx.1
  have hx' : x ∈ C := mem_connectedComponentIn (ht hx.1)
  by_cases he : parity π a C = 0
  · have hd : T \ C ⊆ S := Set.sdiff_subset.trans ht
    have hfin := hf.subset (hits_mono π a ht)
    have hlt : (hits π a (T \ C)).ncard < n := by
      rw [← hl]
      exact ncard_lt_ncard
        ⟨hits_mono π a Set.sdiff_subset, fun h ↦ (h hx).1.2 hx'⟩ hfin
    refine ih _ hlt hd ?_ ?_ rfl
    · intro y hy z hz
      exact ⟨hh _ hy.1 hz, fun hn ↦ hy.2 ((hc.unique (component_of (ht hy.1))
        ⟨z, hn, hz⟩).symm ▸ mem_connectedComponentIn (ht hy.1))⟩
    have ha' := parity_add (hf.subset (hits_mono π a hd))
      (hf.subset (hits_mono π a hc.subset)) (fun _ h ↦ (h.1.2 h.2).elim)
    rw [Set.sdiff_union_of_subset hct, he, add_zero] at ha'
    rwa [← ha']
  exact ⟨_, hc, he⟩

theorem Packed.odd [Finite ι] (h : Packed π U A V P) (hs : A.Splits)
    (ha : Fresh a) (ho : IsOpen W) (hw : IsCompact (closure W))
    (hc : Central π (solid π V P) W) (hai : a ∈ W) (hn : a ∉ π '' solid π V P) :
    OddWall π a := by
  let T := frontier (solid π V P) ∩ π ⁻¹' W
  have ht : T ⊆ frontier (solid π V P) := inter_subset_left
  have hf := h.finite_hits ha
  have hf' : (hits π a T).Finite := hf.subset (hits_mono _ _ ht)
  have hh (t) (ht' : t ∈ heights π a T) : a 2 < t := by
    obtain ⟨x, hx, rfl⟩ := ht'
    exact h.above ha (hits_mono π a ht hx)
  have hj := jump_count (hf'.image (fun x ↦ π x 2)) hh
    (h.sheet.count_start h.compact ho hai hn) (count_final hw _ _ _)
    (fun _ ht' ↦ h.count_jump ha ho hc ht')
  have hi : InjOn (fun x ↦ π x 2) (hits π a T) := fun _ hx _ hy ↦
    h.unique ha (hits_mono π a ht hx) (hits_mono π a ht hy)
  rw [hi.ncard_image, zero_add] at hj
  have hodd : parity π a T ≠ 0 := hj.symm.trans_ne one_ne_zero
  suffices ∀ x ∈ T, connectedComponentIn (frontier (solid π V P)) x ⊆ T by
    obtain ⟨_, hc', h'⟩ := parity_component hf ht this hodd
    exact ⟨_, h.top_sphere hs hc', h'⟩
  intro x hx
  have ht' := component_of (ht hx)
  apply subset_inter ht'.subset
  apply ht'.connected.isPreconnected.subset_of_closure_inter_subset
    (ho.preimage h.sheet.continuous) ⟨x, mem_connectedComponentIn (ht hx), hx.2⟩
  intro y hy
  exact by_contra fun he ↦ hc.no_edge h.compact.isClosed (ht'.subset hy.2)
    ⟨image_closure_subset_closure_image h.sheet.continuous ⟨_, hy.1, rfl⟩ |>
      closure_mono (image_preimage_subset π W), fun hi ↦ he (show π y ∈ W from interior_subset hi)⟩

assert_standard_axioms Packed.odd

end TopologyByExample.FixedPointIndex.Cubical
