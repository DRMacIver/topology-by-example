/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Fresh
public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Plates
public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Uniform

/-!
# Visibility of point and plate tests at a successor stage

For each cylinder take a countable model containing the cylinder and the
forcing parameters. The two local results yield attainable plates outside
each small family of boxes. Apply uniformisation to get a single plate
witnessing availability of all the required tests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.AtPoint

open TransitiveModel TreePoset PPointLimit PointProduct PointProduct.Single
open SplittingLimit.Frame

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {A : Diagram Q} {H J R K θ B p y I : ZFSet.{u}}

theorem row_models (A : Diagram Q) (hs : System V H J) (hr : Rich V H J) (hR : R ∈ V)
    (hp : p ∈ Q.P) (hb : B ∈ basic V (aleph1In V)) :
    ∃ θ K, Model V θ K ∧ ∀ y, PointProduct.Avoids V {∅} A.τ A.J K y →
      ∃ t, RowModel A H J R θ K B p y t := by
  have hl : ∀ x ∈ Q.P :: Q.le :: p :: B :: R :: parameters V H J, x ∈ V := by
    simp only [List.forall_mem_cons]
    exact ⟨Q.P_mem, Q.le_mem, trans Q.P_mem hp, trans (basic_mem aleph1In_mem) hb,
      hR, parameters_mem hs⟩
  obtain ⟨θ, K, hK, hd, -⟩ := hr _ hl
  simp only [List.forall_mem_cons] at hd
  obtain ⟨hP, ho, hpk, hbk, hRk, hd⟩ := hd
  refine ⟨θ, K, hK, fun y hy ↦ ?_⟩
  obtain ⟨t, ht, hyt⟩ := A.single.fams.exists_pick hy.1 A.single.mem
  exact ⟨t, ⟨⟨data_of_parameters hd, hs, hK, hP, ho, hRk⟩, hb, hbk, hp, hpk, hy, ht, hyt⟩⟩

private def oneHit (Q : ForcingPoset V) (H J R C q : ZFSet.{u}) :=
  ∀ _ ∈ C, ∃ U ∈ C, Hit Q H J R U q

private theorem oneHit_local (h : PointPlate A H J R B p y) (hp : p ∈ Q.P) :
    ∃ j ∈ J, Meets V H j B ∧ NearPlate A H p (oneHit Q H J R) j y := by
  obtain ⟨j, hj, hh, hu⟩ := h
  refine ⟨j, hj, hh, fun C hc hh' b hb hy ↦ ?_⟩
  rcases ZFSet.eq_empty_or_nonempty C with rfl | ⟨U, hU⟩
  · exact ⟨p, hp, (moves_iff A hb hp).mpr ⟨.refl hp,
      fun _ _ _ _ _ _ _ hx hn ↦ (hn hx).elim⟩, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨q, hq, hl, hf⟩ := hu U (((mem_finSubsetsIn_iff (basic_mem aleph1In_mem)).mp hc).1 hU)
    (hh' U hU) b hb hy
  exact ⟨q, hq, hl, fun _ _ ↦ ⟨U, hU, hf⟩⟩

theorem visible (A : Diagram Q) (h : Frame H J Q R θ K) (hr : Rich V H J)
    (hi : Instructions V I H J) (hp : p ∈ Q.P) (hpK : p ∈ K) :
    (window A p).Visible H J R := by
  have hm := h.model.trans (internal A h.model h.conditions h.order hp hpK).moves
  constructor
  · intro B hb ha
    obtain ⟨θ', N, hn, hw⟩ := row_models A h.system hr (h.model.trans h.matrix) hp hb
    have hl : Local A H J N p B (oneHit Q H J R) := by
      intro y hy
      obtain ⟨t, ht⟩ := hw y hy
      exact oneHit_local (ht.local_point hr hi ha) hp
    have hd : Definable2 V (oneHit Q H J R) := by
      unfold oneHit
      zfdef [h.definable_hit]
    obtain ⟨j, hj, hh, hall⟩ := hl.uniform h.system hr hn hm hd hb
    refine ⟨j, hj, fun U hu hc ↦ ?_, hh⟩
    obtain ⟨O, ho, hO⟩ := hall _ (singleton_mem_finSubsetsIn (basic_mem aleph1In_mem) hu)
      (fun _ h ↦ ZFSet.mem_singleton.mp h ▸ (mem_contacts.mp hc).2.2)
    refine ⟨O, ho, fun b hb hb' ↦ ?_⟩
    obtain ⟨q, hq, hl, hq'⟩ := hO b hb hb'
    obtain ⟨W, hW, hh'⟩ := hq' U (ZFSet.mem_singleton.mpr rfl)
    exact ⟨q, hq, hl, ZFSet.mem_singleton.mp hW ▸ hh'⟩
  intro B hb ha
  obtain ⟨θ', N, hn, hw⟩ := row_models A h.system hr (h.model.trans h.matrix) hp hb
  have hl : Local A H J N p B (Frame.Group Q H J R) := by
    intro y hy
    obtain ⟨t, ht⟩ := hw y hy
    exact ht.local_plate hi ha
  obtain ⟨j, hj, hh, hall⟩ := hl.uniform h.system hr hn hm h.definable_group hb
  exact ⟨j, hj, fun C hc hh' ↦ hall _ hc fun U hu ↦ (mem_contacts.mp (hh' U hu)).2.2, hh⟩

end TopologyByExample.Forcing.SplittingLimit.AtPoint
