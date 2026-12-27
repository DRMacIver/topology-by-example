/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Separation.Regular
import Mathlib.Tactic.TypeStar

/-!
# Anti-Urysohn and superconnected spaces

The closure-intersection conditions are stated without any assumption
on separation or cardinality. They hold vacuously in the empty space.
An anti-Urysohn space admits only constant maps to Urysohn spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The closures of any two nonempty open sets meet. -/
class AntiUrysohnSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- The two-set closure-intersection condition. -/
  meet : ∀ U V : Set X, IsOpen U → U.Nonempty → IsOpen V → V.Nonempty →
    (closure U ∩ closure V).Nonempty

/-- Any nonempty finite family of nonempty open sets has a common point
of all its closures. -/
class SuperconnectedSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- The finite closure-intersection condition. -/
  meet : ∀ S : Set (Set X), S.Finite → S.Nonempty → (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
    ∃ x, ∀ U ∈ S, x ∈ closure U

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Indexed form of superconnectedness. -/
theorem SuperconnectedSpace.elim [SuperconnectedSpace X] {ι : Type*} [Finite ι] [Nonempty ι]
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hn : ∀ i, (U i).Nonempty) :
    ∃ x, ∀ i, x ∈ closure (U i) := by
  obtain ⟨x, h⟩ := SuperconnectedSpace.meet (range U) (finite_range _)
    (range_nonempty _) (forall_mem_range.mpr fun i ↦ ⟨ho i, hn i⟩)
  exact ⟨x, fun i ↦ h _ (mem_range_self i)⟩

/-- Nonempty open sets in a hyperconnected space are dense. -/
theorem SuperconnectedSpace.of_hyperconnected [PreirreducibleSpace X] :
    SuperconnectedSpace X := by
  constructor
  intro S _ hn ho
  obtain ⟨U, hu⟩ := hn
  obtain ⟨x, _⟩ := (ho U hu).2
  exact ⟨x, fun V hv ↦ (ho V hv).1.dense (ho V hv).2 x⟩

/-- Take a family of just two open sets. -/
theorem SuperconnectedSpace.antiUrysohn [SuperconnectedSpace X] : AntiUrysohnSpace X := by
  constructor
  intro U V hu hn hv hm
  obtain ⟨x, hx⟩ := SuperconnectedSpace.meet {U, V} ((finite_singleton V).insert U)
    (insert_nonempty ..) (by
      rintro W (rfl | hw)
      · exact ⟨hu, hn⟩
      rw [mem_singleton_iff.mp hw]
      exact ⟨hv, hm⟩)
  exact ⟨x, hx _ (Or.inl rfl), hx _ (Or.inr rfl)⟩

namespace AntiUrysohnSpace

/-- The two-set condition passes to continuous images. -/
theorem image [AntiUrysohnSpace X] {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) : AntiUrysohnSpace Y := by
  constructor
  intro U V hu hn hv hm
  obtain ⟨x, hx, hy⟩ := AntiUrysohnSpace.meet _ _ (hu.preimage hf) (hn.preimage hs)
    (hv.preimage hf) (hm.preimage hs)
  exact ⟨f x, closure_minimal (preimage_mono subset_closure) (isClosed_closure.preimage hf) hx,
    closure_minimal (preimage_mono subset_closure) (isClosed_closure.preimage hf) hy⟩

/-- Homeomorphism invariance of the two-set condition. -/
theorem invariant (e : X ≃ₜ Y) : AntiUrysohnSpace X ↔ AntiUrysohnSpace Y :=
  ⟨fun _ ↦ image e.continuous e.surjective, fun _ ↦ image e.symm.continuous e.symm.surjective⟩

/-- Quasi-regularity upgrades the intersection of closures to intersection of the open sets. -/
theorem hyperconnected [AntiUrysohnSpace X] (h : QuasiRegularSpace X) :
    PreirreducibleSpace X := by
  refine (preirreducibleSpace_iff_open_dense X).mpr fun U hu hn ↦
    dense_iff_inter_open.mpr fun V hv hm ↦ ?_
  obtain ⟨A, ha, hna, hsu⟩ := h U hu hn
  obtain ⟨B, hb, hnb, hsv⟩ := h V hv hm
  obtain ⟨x, hxa, hxb⟩ := AntiUrysohnSpace.meet A B ha hna hb hnb
  exact ⟨x, hsv hxb, hsu hxa⟩

/-- Every continuous map to a Urysohn space is constant. -/
theorem apply_eq_apply [AntiUrysohnSpace X] [T25Space Y] {f : X → Y} (hf : Continuous f)
    (x y : X) : f x = f y := by
  by_contra h
  obtain ⟨s, hs, t, ht, hd⟩ := exists_nhds_disjoint_closure h
  obtain ⟨z, h₁, h₂⟩ := AntiUrysohnSpace.meet _ _ (isOpen_interior.preimage hf)
    ⟨x, mem_interior_iff_mem_nhds.mpr hs⟩ (isOpen_interior.preimage hf)
    ⟨y, mem_interior_iff_mem_nhds.mpr ht⟩
  exact disjoint_left.mp hd
    (closure_minimal (preimage_mono (interior_subset.trans subset_closure))
      (isClosed_closure.preimage hf) h₁)
    (closure_minimal (preimage_mono (interior_subset.trans subset_closure))
      (isClosed_closure.preimage hf) h₂)

/-- Apply the constant-map property to the identity. -/
theorem subsingleton [AntiUrysohnSpace X] [T25Space X] : Subsingleton X :=
  ⟨apply_eq_apply continuous_id⟩

/-- The particular case of real-valued functions. -/
theorem stronglyConnected [AntiUrysohnSpace X] : StronglyConnectedSpace X :=
  ⟨fun f ↦ apply_eq_apply f.continuous⟩

end AntiUrysohnSpace

/-- The finite intersection condition passes to continuous images. -/
theorem SuperconnectedSpace.image [SuperconnectedSpace X] {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) : SuperconnectedSpace Y := by
  constructor
  intro S hfin hn ho
  have := hfin.to_subtype
  have := hn.to_subtype
  obtain ⟨x, hx⟩ := SuperconnectedSpace.elim (fun i : S ↦ f ⁻¹' i.val)
    (fun i ↦ (ho i.val i.property).1.preimage hf) (fun i ↦ (ho i.val i.property).2.preimage hs)
  exact ⟨f x, fun s h ↦ closure_minimal (preimage_mono subset_closure)
    (isClosed_closure.preimage hf) (hx ⟨s, h⟩)⟩

/-- Homeomorphism invariance of superconnectedness. -/
theorem SuperconnectedSpace.invariant (e : X ≃ₜ Y) :
    SuperconnectedSpace X ↔ SuperconnectedSpace Y :=
  ⟨fun _ ↦ image e.continuous e.surjective, fun _ ↦ image e.symm.continuous e.symm.surjective⟩

end TopologyByExample
