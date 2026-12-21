/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Anchor
public import Mathlib.Topology.CompactOpen

/-!
# Lifting a map and its local sections to the anchored extensions

Direct images carry countable indices to countable indices. Countable fibres
ensure that exceptional closed countable sets pull back to sets of the same
kind. If the map is closed, the corresponding argument with direct images
extends a section over an open set to the added points indexed inside it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set

namespace TopologyByExample.Anchor

variable {E X : Type}

private def transport (e : E) (o : X) (r : E → X) : Space e → Space o :=
  Sum.elim (fun y ↦ old o (r y)) (fun D ↦ tip o ⟨r '' D.val, D.property.image r⟩)

variable [TopologicalSpace E] [TopologicalSpace X]
  (q : C(E, X)) (e : E) (hc : ∀ x : X, (q ⁻¹' {x}).Countable)

/-- The map of extensions acting by direct image on indices. -/
public def push : C(Space e, Space (q e)) where
  toFun := transport e (q e) q
  continuous_toFun := by
    refine continuous_def.mpr fun U hu ↦ ⟨hu.1.preimage q.continuous, fun D hd ↦ ?_⟩
    obtain ⟨ho, hk, hs⟩ := hu.2 ⟨q '' D.val, D.property.image q⟩ hd
    refine ⟨ho, ?_, fun F hf ↦ hs ⟨q '' F.val, F.property.image q⟩ (image_mono hf)⟩
    let K := closure (q '' D.val \ (old (q e) ⁻¹' U))
    have hK : (q ⁻¹' K).Countable :=
      (hk.biUnion fun x _ ↦ hc x).mono fun y hy ↦ mem_iUnion₂.mpr ⟨q y, hy, rfl⟩
    refine hK.mono (closure_minimal ?_ (isClosed_closure.preimage q.continuous))
    exact fun _ hy ↦ subset_closure ⟨mem_image_of_mem q hy.1, hy.2⟩

private def tube (o : X) (T : Set X) : Set (Space o) :=
  {z | Sum.elim (· ∈ T) (fun D : Index X ↦ D.val ⊆ T) z}

private theorem open_tube {o : X} {T : Set X} (hT : IsOpen T) (ho : o ∈ T) :
    IsOpen (tube o T) := by
  refine ⟨hT, fun D hd ↦ ⟨ho, ?_, fun F hf ↦ hf.trans hd⟩⟩
  change (closure (D.val \ T)).Countable
  rw [sdiff_eq_empty.mpr (show D.val ⊆ T from hd), closure_empty]
  exact countable_empty

private theorem continuous_transport (hclosed : IsClosedMap q)
    {T : Set X} (hT : IsOpen T) (ho : q e ∈ T) (r : X → E) (hr : ContinuousOn r T)
    (he : r (q e) = e) (hs : ∀ x ∈ T, q (r x) = x) :
    ContinuousOn (transport (q e) e r) (tube (q e) T) := by
  apply (continuousOn_open_iff (open_tube hT ho)).mpr
  intro U hu
  refine ⟨hr.isOpen_inter_preimage hT hu.1, fun D hd ↦ ?_⟩
  have hD : D.val ⊆ T := hd.1
  obtain ⟨heU, hk, hf⟩ := hu.2 ⟨r '' D.val, D.property.image r⟩ hd.2
  refine ⟨⟨ho, show old e (r (q e)) ∈ U from by rw [he]; exact heU⟩,
    (hk.image q).mono (closure_minimal ?_ (hclosed _ isClosed_closure)),
    fun F hF ↦ ⟨hF.trans hD, hf ⟨r '' F.val, F.property.image r⟩ (image_mono hF)⟩⟩
  intro x hx
  have ht := hD hx.1
  exact ⟨r x, subset_closure ⟨mem_image_of_mem r hx.1, fun h ↦ hx.2 ⟨ht, h⟩⟩, hs x ht⟩

/-- Sections through the chosen point over neighbourhoods of countable sets
give local sections everywhere on the anchored extension. -/
public theorem push_sections (hclosed : IsClosedMap q)
    (hs : ∀ D : Set X, D.Countable → ∃ T : Set X, IsOpen T ∧ D ⊆ T ∧
      ∃ ho : q e ∈ T, ∃ s : C(T, E), s ⟨q e, ho⟩ = e ∧ ∀ t, q (s t) = t.val) :
    ∀ z : Space (q e), ∃ U : Set (Space (q e)), IsOpen U ∧ z ∈ U ∧
      ∃ s : C(U, Space e), ∀ t, push q e hc (s t) = t.val := by
  classical
  intro z
  obtain ⟨D, hD, hz⟩ : ∃ D : Set X, D.Countable ∧ ∀ T, D ⊆ T → z ∈ tube (q e) T := by
    cases z with
    | inl x => exact ⟨{x}, countable_singleton _, fun _ ht ↦ ht rfl⟩
    | inr D => exact ⟨D.val, D.property, fun _ ht ↦ ht⟩
  obtain ⟨T, hT, hDT, ho, s, he, hq⟩ := hs D hD
  let r (x : X) := if hx : x ∈ T then s ⟨x, hx⟩ else e
  have hrT (x : X) (hx : x ∈ T) : r x = s ⟨x, hx⟩ := dite_eq_left hx
  have hr : ContinuousOn r T := by
    apply continuousOn_iff_continuous_domRestrict.mpr
    exact s.continuous.congr fun x ↦ (hrT x x.property).symm
  have hqr (x : X) (hx : x ∈ T) : q (r x) = x := by
    rw [hrT x hx]
    exact hq _
  have ht := continuous_transport q e hclosed hT ho r hr ((hrT _ ho).trans he) hqr
  refine ⟨_, open_tube hT ho, hz _ hDT, ⟨_, ht.domRestrict⟩, ?_⟩
  rintro ⟨x | F, h⟩
  · exact congrArg (old (q e)) (hqr x h)
  · apply congrArg (tip (q e))
    apply Subtype.ext
    change q '' (r '' F.val) = F.val
    rw [image_image]
    exact Set.image_congr (show EqOn (fun x ↦ q (r x)) id F.val from
      fun x hx ↦ hqr x ((show F.val ⊆ T from h) hx)) |>.trans (image_id _)

end TopologyByExample.Anchor
