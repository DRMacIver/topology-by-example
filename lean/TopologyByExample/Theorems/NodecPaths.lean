/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecPart
public import TopologyByExample.Theorems.NodecRegularOpens
import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# Paths through points sharing the same regular opens

Two points of an open subset of a nodec space in the same global
path component cannot be separated into different path components
of the open set if they belong to exactly the same regular open sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X] {x y : X} {U : Set X}

private theorem leaves (hx : IsClosed ({x} : Set X)) (hu : IsOpen U) (hxu : x ∈ U)
    (hne : x ≠ y) (hj : Joined x y) : ∃ z ≠ x, JoinedIn U x z := by
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  by_contra! he
  obtain ⟨p⟩ := hj
  have hp : IsClopen (p ⁻¹' {x}) := by
    refine ⟨hx.preimage p.continuous, isOpen_iff_mem_nhds.mpr fun t ht ↦ ?_⟩
    have hat : p t = x := ht
    have hv := (hu.preimage p.continuous).pathComponentIn t
    refine mem_of_superset (hv.mem_nhds (JoinedIn.refl (hat.symm ▸ hxu : p t ∈ U)))
      fun s hs ↦ ?_
    have hj : JoinedIn U (p t) (p s) :=
      (hs.map p.continuous.continuousOn).mono (image_preimage_subset _ _)
    rw [hat] at hj
    exact by_contra fun h ↦ he (p s) h hj
  have h := (isClopen_iff.mp hp).resolve_left fun h ↦
    (show (0 : I) ∈ (∅ : Set I) from h ▸ (show (0 : I) ∈ p ⁻¹' {x} from p.source))
  exact hne ((show p 1 = x from h.symm.subset (mem_univ _)).symm.trans p.target)

private theorem replacement (h : NodecSpace X) (hx : IsClosed ({x} : Set X))
    (hr : ∀ V : Set X, IsRegularOpen V → y ∈ V → x ∈ V) :
    ∃ f : X → X, Continuous f ∧ f x = y ∧ ∀ z ≠ x, f z = z := by
  classical
  let f (z : X) := if z = x then y else z
  refine ⟨f, continuous_def.mpr fun V hv ↦ isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_,
    ite_eq_left rfl, fun _ h ↦ ite_eq_right h⟩
  by_cases he : z = x
  · subst z
    have hy : y ∈ V := by simpa [f] using hz
    let R := interior (closure V)
    have hx' : x ∈ R := hr _ (isRegularOpen_interior_closure V)
      (interior_maximal subset_closure hv hy)
    have hc : IsClosed ((R \ V) \ {x}) := h _ ((regular_difference hv).mono sdiff_subset)
    refine mem_of_superset ((isOpen_interior.sdiff hc).mem_nhds
      (show x ∈ R \ ((R \ V) \ {x}) from ⟨hx', fun h ↦ h.2 rfl⟩)) fun t ht ↦ ?_
    change f t ∈ V
    by_cases ht' : t = x
    · simpa [f, ht'] using hy
    rw [show f t = t from ite_eq_right ht']
    exact by_contra fun h ↦ ht.2 ⟨⟨ht.1, h⟩, ht'⟩
  have hzv : z ∈ V := by simpa [f, he] using hz
  refine mem_of_superset ((hv.sdiff hx).mem_nhds ⟨hzv, he⟩) fun t ht ↦ ?_
  change f t ∈ V
  rw [show f t = t from ite_eq_right ht.2]
  exact ht.1

/-- Membership in the regular opens distinguishes path components of
an open set within each global path component of a nodec space. -/
theorem joinedIn_of_regular (h : NodecSpace X) (hu : IsOpen U) (hx : x ∈ U) (hy : y ∈ U)
    (hj : Joined x y) (hr : ∀ V : Set X, IsRegularOpen V → (x ∈ V ↔ y ∈ V)) :
    JoinedIn U x y := by
  by_cases he : x = y
  · exact he ▸ JoinedIn.refl hx
  by_cases hc : IsClosed ({x} : Set X)
  · obtain ⟨z, hz, hj⟩ := leaves hc hu hx he hj
    obtain ⟨f, hf, hfx, he⟩ := h.replacement hc fun V hv ↦ (hr V hv).mpr
    have hm : f '' U ⊆ U := by
      rintro _ ⟨t, ht, rfl⟩
      rcases eq_or_ne t x with rfl | h
      · rwa [hfx]
      rwa [he _ h]
    have h' := (hj.map hf.continuousOn).mono hm
    rw [hfx, he _ hz] at h'
    exact hj.trans h'.symm
  have hxm : x ∈ interior (closure ({x} : Set X)) := by
    rw [mem_interior_iff_mem_nhds]
    by_contra hn
    exact hc (h _ (isNowhereDense_iff_forall_notMem_nhds.mpr (by rintro _ rfl; exact hn)))
  have hym := (hr _ (isRegularOpen_interior_closure _) ).mp hxm
  exact (specializes_iff_mem_closure.mpr (interior_subset hym)).joinedIn hx hy

end TopologyByExample.NodecSpace
