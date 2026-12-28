/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecPaths
public import TopologyByExample.Theorems.FiniteChartIncrements
public import TopologyByExample.Theorems.NodecFundamental
public import TopologyByExample.Theorems.FiniteDiscreteSubspaces
public import TopologyByExample.Theorems.RigidCountableHomotopy
import all TopologyByExample.Theorems.PathDevelopmentRoutes
import all TopologyByExample.Theorems.SparseTwin029

/-!
# Finite generation for nodec spaces with finite discrete subspaces

Take the hyperconnected part with one extra point at a time as an
open cover. Along paths inside this common part the chart transitions
are constant. Within any path component of the whole space, regular
opens therefore bound the number of distinct transitions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NodecSpace

open FreeCharts

variable {X : Type*} [TopologicalSpace X] [NoInfiniteDiscreteSubspace X]

private theorem finite_image (h : NodecSpace X) {Y : Type*} (x : X) (k : X → Y)
    (he : ∀ a b, JoinedIn (hyperconnectedPart X) a b → k a = k b)
    (hf : (hyperconnectedPart X)ᶜ.Finite) : (k '' pathComponent x).Finite := by
  let A := pathComponent x ∩ hyperconnectedPart X
  have : CountablyManyRegularOpenSets X := NoInfiniteDiscreteSubspace.regularOpens
  let R := {V : Set X | IsRegularOpen V}
  have : Finite R := CountablyManyRegularOpenSets.finite.to_subtype
  let f (a : A) := {V : R | a.val ∈ V.val}
  let g (r : range f) := k r.property.choose.val
  refine ((finite_range g).union (hf.image k)).subset ?_
  rintro _ ⟨a, ha, rfl⟩
  by_cases hua : a ∈ hyperconnectedPart X
  · let p : A := ⟨a, ha, hua⟩
    let r : range f := ⟨f p, mem_range_self p⟩
    let q := r.property.choose
    have hj : Joined q.val a :=
      (mem_pathComponent_iff.mp q.property.1).symm.trans (mem_pathComponent_iff.mp ha)
    exact .inl ⟨r, he _ _ (h.joinedIn_of_regular open_part q.property.2 hua hj
      (fun V hv ↦ Set.ext_iff.mp (show f q = f p from r.property.choose_spec) ⟨V, hv⟩))⟩
  exact .inr (mem_image_of_mem k hua)

/-- In a nodec space without infinite discrete subspaces every fundamental
group is finitely generated. -/
theorem fg_pi1 (h : NodecSpace X) : FinitelyGeneratedFundamentalGroupSpace X := by
  have : NoetherianSpace X := NoInfiniteDiscreteSubspace.noetherian_of_nodec h
  let O := hyperconnectedPart X
  have hf : Oᶜ.Finite := by
    simpa only [compl_eq_univ_sdiff] using h.finite_outside_part isCompact_univ
  let U (i : X) := insert i O
  have ho (i : X) : IsOpen (U i) := by
    have hs : (U i)ᶜ ⊆ Oᶜ := compl_subset_compl.mpr (subset_insert _ _)
    have hc (T : Set X) (ht : T ⊆ Oᶜ) : IsClosed T := by
      simpa using (hf.subset ht).isClosed_biUnion (f := fun z ↦ ({z} : Set X))
        fun z hz ↦ h.singleton_closed (ht hz)
    exact isClosed_compl_iff.mp (hc _ hs)
  have hs : CWComplexes.SemilocallySimple X := fun i ↦
    ⟨U i, ho i, mem_insert _ _, h.parallel_in_part i⟩
  constructor
  intro x
  let J := insert x Oᶜ
  have : Finite J := (hf.insert x).to_subtype
  let W (i : J) := U i.val
  have hw (a : X) : ∃ i, a ∈ W i := by
    by_cases ha : a ∈ O
    · exact ⟨⟨x, mem_insert _ _⟩, .inr ha⟩
    exact ⟨⟨a, .inr ha⟩, mem_insert _ _⟩
  obtain ⟨_, _, v, -, -, -, ht, hl, -, hh⟩ := routes x hs
  choose g hg using fun i ↦ endpoint_labels (U i) (h.parallel_in_part i) v ht hh
  refine fg_of_finite_increments (U := W) x (fun i ↦ ho i.val) hw v ht hl hh
    (fun i ↦ g i.val) (g x) (fun i ↦ hg i.val) fun i ↦ h.finite_image x _ ?_ hf
  rintro a b ⟨p, hp⟩
  have he := (hg x p (fun t ↦ .inr (hp t))).trans
    (hg i.val p (fun t ↦ .inr (hp t))).symm
  change g i.val a * (g x a)⁻¹ = g i.val b * (g x b)⁻¹
  rw [inv_mul_eq_iff_eq_mul.mp he.symm, ← mul_assoc (g i.val b), mul_inv_cancel_right]

end TopologyByExample.NodecSpace
