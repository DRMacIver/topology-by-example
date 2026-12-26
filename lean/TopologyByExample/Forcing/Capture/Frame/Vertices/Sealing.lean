/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Vertex

/-!
# Adding the sections to the seals

There are countably many pairs consisting of an old seal and a choice of a
coordinate. Choose one predense section for each such pair.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J K X T x : ZFSet.{u}}

/-- Adjoin the sections at one vertex to the family of seals. -/
theorem HasSections.admit (h : HasSections V J K x) (hJ : Forest V J)
    (hk : K ∈ V) (hck : IsCountableIn V K) (hs : Seals V J K) (hx : x ∈ V) :
    ∃ K' ∈ V, IsCountableIn V K' ∧ K ⊆ K' ∧ Seals V J K' ∧ Sections V K x K' := by
  let P (z : ZFSet.{u}) := ∃ m ∈ ZFSet.omega.{u}, ∃ D ∈ V, ∃ k ∈ m,
    z = ZFSet.pair (ZFSet.pair m D) k
  let R (z w : ZFSet.{u}) := ∃ m ∈ ZFSet.omega.{u}, ∃ D ∈ V, ∃ k ∈ m, ∃ A ∈ V,
    z = ZFSet.pair (ZFSet.pair m D) k ∧ w = ZFSet.pair m A ∧
      (m ∈ ZFSet.omega ∧ Predense J m A) ∧ Lifts m D k x A
  have hj := hJ.mem
  have hp : Definable1 V P := by unfold P; zfdef
  have hr : Definable2 V R := by
    unfold R Lifts
    zfdef [definable_predense, def_app, app_mem, definable_body]
  have hv := prod_mem hk omega_mem
  have hi := sep_mem_of_definable hp hv
  have hc := isCountableIn_of_subset hi hv ZFSet.sep_subset
    (isCountableIn_prod hk omega_mem hck isCountableIn_omega)
  obtain ⟨C, hv, hc, h', h''⟩ := countable_select hi hc labels_mem hr fun z hz ↦ by
    obtain ⟨hz, m, hm, D, hd, k, hk, rfl⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨A, ha, hp, hl⟩ := h _ _ (ZFSet.pair_mem_prod.mp hz).1 _ hk
    exact ⟨_, hp.label hJ hm ha, m, hm, D, hd, k, hk, A, ha, rfl, rfl, ⟨hm, hp⟩, hl⟩
  refine ⟨_, union_mem hk hv, isCountableIn_union hk hv hck hc,
    fun _ he ↦ ZFSet.mem_union.mpr (.inl he), hs.union ?_, fun m hm D hd he k hk ↦ ?_⟩
  · intro w hw
    obtain ⟨z, -, m, hm, D, -, k, -, A, ha, -, rfl, h, -⟩ := h' _ hw
    exact ⟨_, hm, _, ha, rfl, h.2⟩
  have hkw := isOrdinal_omega.isTransitive.mem_trans hk hm
  obtain ⟨w, hw, m', -, D', -, k', -, A, ha, he', rfl, -, hL⟩ :=
    h'' _ (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨he, hkw⟩, m, hm, D, hd, k, hk, rfl⟩)
  obtain ⟨hee, rfl⟩ := ZFSet.pair_inj.mp he'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hee
  exact ⟨_, ha, ZFSet.mem_union.mpr (.inr hw), hL⟩

/-- Vertex choice, including simultaneous admission of all its sections
and avoidance of incompatible tree intersections. -/
theorem add_vertex (hJ : Forest V J) (hcj : IsCountableIn V J)
    (hk : K ∈ V) (hck : IsCountableIn V K) (hs : Seals V J K)
    (hx : X ∈ V) (hcx : IsCountableIn V X) (hx' : X ⊆ cantorRealsIn V) (ht : T ∈ J) :
    ∃ x ∈ cantorRealsIn V, x ∉ X ∧ InTreeBody x T ∧
      (∀ S ∈ J, ∀ U ∈ J, ¬ Common J S U → ¬ (InTreeBody x S ∧ InTreeBody x U)) ∧
      ∃ K' ∈ V, IsCountableIn V K' ∧ K ⊆ K' ∧ Seals V J K' ∧ Sections V K x K' := by
  obtain ⟨x, hx, hne, hb, hdis, h⟩ := choose_vertex hJ hcj hk hck hs hx hcx hx' ht
  exact ⟨x, hx, hne, hb, hdis, h.admit hJ hk hck hs (trans cantorRealsIn_mem hx)⟩

end TopologyByExample.Forcing.CaptureVertices
