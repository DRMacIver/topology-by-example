/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeparableExtension.Base
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Topology.Homotopy.Path

/-!
# Semilocal contractibility after adding discrete points above a basepoint

Contract a neighbourhood in the original space to the basepoint, keeping the
basepoint fixed whenever it belongs to the neighbourhood. Extend the homotopy
by fixing the added points. At the end all values specialise to the basepoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample.SeparableExtension

open Point

variable {X : Type} [TopologicalSpace X] {o : X} {V : Set X}

private def patch (o : X) (V : Set X) (D : Set ℝ) : Set (Point o false) :=
  {z | match z with
    | old x => x ∈ V
    | extra r => r ∈ D}

private theorem open_patch {D : Set ℝ} (hV : IsOpen V) (hd : Dᶜ.Countable)
    (ho : o ∈ V → ∀ r, r ∈ D) : IsOpen (patch o V D) :=
  ⟨hV, ho, fun _ _ _ ↦ hd⟩

private theorem patch_nhds {x : X} (hv : V ∈ 𝓝 x) :
    patch o V univ ∈ 𝓝 (old x) := by
  obtain ⟨U, hu, hU, hx⟩ := mem_nhds_iff.mp hv
  have h : IsOpen (patch o U univ) :=
    open_patch hU (by simp) (fun _ _ ↦ trivial)
  apply Filter.mem_of_superset (h.mem_nhds (show old x ∈ patch o U univ from hx))
  rintro (y | r) hy
  · exact hu hy
  · exact trivial

private def extend (o : X) (H : C(I × V, X)) : I × patch o V univ → Point o false
  | (t, ⟨old x, hx⟩) => old (H (t, ⟨x, hx⟩))
  | (_, ⟨extra r, _⟩) => extra r

private theorem continuous_extend [T1Space X] (H : C(I × V, X))
    (hfix : ∀ (t : I) (v : V), v.val = o → H (t, v) = o) : Continuous (extend o H) := by
  refine continuous_def.mpr fun W hw ↦ isOpen_prod_iff.mpr ?_
  change Good W at hw
  rintro t ⟨(x | r), hx⟩ hm
  · change x ∈ V at hx
    let v : V := ⟨x, hx⟩
    change old (H (t, v)) ∈ W at hm
    obtain ⟨A, B, ha, hb, ht, hv, hsub⟩ :=
      isOpen_prod_iff.mp (hw.1.preimage H.continuous) t v hm
    obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hb
    have small : ∃ S ⊆ U, IsOpen S ∧ x ∈ S ∧ (o ∈ S → old o ∈ W) := by
      by_cases he : x = o
      · exact ⟨U, Subset.rfl, hu, hv, fun _ ↦ (hfix t v he) ▸ hm⟩
      · exact ⟨U ∩ {o}ᶜ, inter_subset_left, hu.inter isOpen_compl_singleton,
          ⟨hv, he⟩, fun h ↦ (h.2 rfl).elim⟩
    obtain ⟨S, hs, hS, hxS, ho⟩ := small
    have hop : IsOpen (patch o S (extra ⁻¹' W)) :=
      open_patch hS (hw.2.2 rfl _ hm) (fun h ↦ hw.2.1 (ho h))
    refine ⟨A, _, ha, hop.preimage continuous_subtypeVal, ht, hxS, ?_⟩
    rintro ⟨s, ⟨(y | b), hy⟩⟩ ⟨hsA, hz⟩
    · exact hsub (show (s, (⟨y, hy⟩ : V)) ∈ A ×ˢ (Subtype.val ⁻¹' U) from ⟨hsA, hs hz⟩)
    · exact hz
  · refine ⟨univ, _, isOpen_univ, (open_extra r).preimage continuous_subtypeVal,
      trivial, rfl, ?_⟩
    rintro ⟨s, ⟨y, hy⟩⟩ ⟨_, he⟩
    change y = extra r at he
    subst y
    exact hm

private theorem patch_null [T1Space X] (H : C(I × V, X))
    (h0 : ∀ v, H (0, v) = v.val) (h1 : ∀ v, H (1, v) = o)
    (hfix : ∀ (t : I) (v : V), v.val = o → H (t, v) = o) :
    (⟨Subtype.val, continuous_subtypeVal⟩ : C(patch o V univ, Point o false)).Nullhomotopic := by
  have hc := continuous_extend H hfix
  let f : C(patch o V univ, Point o false) :=
    ⟨fun z ↦ extend o H (1, z), hc.comp (continuous_const.prodMk continuous_id)⟩
  refine ⟨old o, Homotopic.trans (g := f) ⟨{
    toFun := extend o H
    continuous_toFun := hc
    map_zero_left := ?_
    map_one_left := fun _ ↦ rfl }⟩ ?_⟩
  · rintro ⟨(x | r), hx⟩
    · exact congrArg old (h0 ⟨x, hx⟩)
    · rfl
  · apply SpecializationContractions.homotopic_of_specializes
    rintro ⟨(x | r), hx⟩
    · change old (H (1, ⟨x, hx⟩)) ⤳ (old o : Point o false)
      rw [h1]
    · exact specializes_iff_forall_open.mpr fun _ hu h ↦ (show Good _ from hu).2.1 h r

private theorem away [T1Space X] [PathConnectedSpace X]
    (h : LocalHomotopy.SemiContractible X) {x : X} (hx : x ≠ o) :
    ∃ V ∈ 𝓝 x, ∃ H : C(I × V, X), (∀ v, H (0, v) = v.val) ∧ (∀ v, H (1, v) = o) ∧
      ∀ (t : I) (v : V), v.val = o → H (t, v) = o := by
  obtain ⟨U, hu, y, hy⟩ := h x
  let V := U ∩ {o}ᶜ
  let i : C(V, U) := ⟨fun v ↦ ⟨v.val, v.property.1⟩, continuous_subtypeVal.subtype_mk _⟩
  have ht := hy.trans ⟨(PathConnectedSpace.somePath y o).toHomotopyConst⟩
  obtain ⟨H⟩ := ht.comp (Homotopic.refl i)
  exact ⟨V, Filter.inter_mem hu (isOpen_compl_singleton.mem_nhds hx), H.toContinuousMap,
    H.apply_zero, H.apply_one, fun _ v he ↦ (v.property.2 he).elim⟩

/-- A contraction fixing the basepoint on one neighbourhood suffices to
preserve semilocal contractibility in the strongly connected extension. -/
public theorem semi [T1Space X] [PathConnectedSpace X] (o : X)
    (h : LocalHomotopy.SemiContractible X)
    (ho : ∃ V ∈ 𝓝 o, ∃ H : C(I × V, X), (∀ v, H (0, v) = v.val) ∧ (∀ v, H (1, v) = o) ∧
      ∀ (t : I) (v : V), v.val = o → H (t, v) = o) :
    LocalHomotopy.SemiContractible (Point o false) := by
  rintro (x | r)
  · obtain ⟨V, hv, H, h0, h1, hfix⟩ :=
      (eq_or_ne x o).elim (fun he ↦ he.symm ▸ ho) (away h)
    exact ⟨_, patch_nhds hv, patch_null H h0 h1 hfix⟩
  · refine ⟨{extra r}, (open_extra r).mem_nhds rfl, extra r, ?_⟩
    apply SpecializationContractions.homotopic_of_specializes
    intro v
    change v.val ⤳ (extra r : Point o false)
    rw [show v.val = extra r from v.property]

end TopologyByExample.SeparableExtension
