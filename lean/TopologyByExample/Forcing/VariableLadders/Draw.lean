/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Guide
public import TopologyByExample.Forcing.Model.Run

/-!
# Choosing a ladder at a diamond height

Cycle through all predicted relations and all requested bounds.
Whenever the selected relation has a witness above the current
bound, use it as the next pair and pass its auxiliary ordinal at
the following step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {d b π δ s x j m t z w S : ZFSet.{u}}

theorem request_inj {s' x' j' m' : ZFSet.{u}} :
    request s x j m = request s' x' j' m' ↔ s = s' ∧ x = x' ∧ j = j' ∧ m = m' := by
  rw [request, request, ZFSet.pair_inj, LadderPoset.tri_inj]

/-- A state records the whole beginning, the last pair and its auxiliary ordinal. -/
def drawings (S δ : ZFSet.{u}) :=
  ZFSet.prod S (ZFSet.prod (ZFSet.prod δ ZFSet.omega) δ)

theorem mem_drawings : request s x j m ∈ drawings S δ ↔
    s ∈ S ∧ (x ∈ δ ∧ j ∈ ZFSet.omega) ∧ m ∈ δ := by
  rw [drawings, request, mark, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]

/-- Choose the next entry, with task (k,u) specifying the relation and lower bound. -/
def Draw (d b π S δ w t z : ZFSet.{u}) : Prop :=
  ∃ k ∈ δ, ∃ u ∈ δ, w = ZFSet.pair k u ∧
    ∃ s ∈ S, ∃ x ∈ δ, ∃ j ∈ ZFSet.omega, ∃ m ∈ δ, t = request s x j m ∧
    ∃ y ∈ δ, ∃ l ∈ ZFSet.omega, ∃ v ∈ δ, z = request (insert (ZFSet.pair y l) s) y l v ∧
    x ∈ y ∧ m ∈ y ∧ u ∈ y ∧
    ∃ γ ∈ δ, (∃ y ∈ δ, ∃ j ∈ ZFSet.omega, ∃ v ∈ δ, γ ∈ y ∧ Guessed d b π δ k s y j v) →
      Guessed d b π δ k s y l v

theorem common_bound (hδ : δ ∈ aleph1In V) (hx : x ∈ δ) (hm : m ∈ δ) :
    ∃ y ∈ δ, x ⊆ y ∧ m ⊆ y := by
  have h := isOrdinal_aleph1In.mem hδ
  rcases (h.mem hx).mem_trichotomous (h.mem hm) with h' | rfl | h'
  · exact ⟨m, hm, (h.mem hm).subset_of_mem h', fun _ h ↦ h⟩
  · exact ⟨x, hx, fun _ h ↦ h, fun _ h ↦ h⟩
  · exact ⟨x, hx, fun _ h ↦ h, (h.mem hx).subset_of_mem h'⟩


theorem draw_total (he : δ ∈ places V d) (hw : w ∈ ZFSet.prod δ δ)
    (ht : t ∈ drawings (beginnings V (aleph1In V)) δ) :
    ∃ z ∈ drawings (beginnings V (aleph1In V)) δ,
      Draw d b π (beginnings V (aleph1In V)) δ w t z := by
  obtain ⟨hδ, h0, hlim, -⟩ := mem_places.mp he
  obtain ⟨k, hk, u, hu, rfl⟩ := ZFSet.mem_prod.mp hw
  obtain ⟨s, hs, r, hr, rfl⟩ := ZFSet.mem_prod.mp ht
  obtain ⟨a, ha, m, hm, rfl⟩ := ZFSet.mem_prod.mp hr
  obtain ⟨x, hx, j, hj, rfl⟩ := ZFSet.mem_prod.mp ha
  obtain ⟨β, hβ, hxβ, hmβ⟩ := common_bound hδ hx hm
  obtain ⟨γ, hγ, hβγ, huγ⟩ := common_bound hδ hβ hu
  have haux : ∃ y ∈ δ, ∃ l ∈ ZFSet.omega, ∃ v ∈ δ, γ ∈ y ∧
      ((∃ y ∈ δ, ∃ j ∈ ZFSet.omega, ∃ v ∈ δ, γ ∈ y ∧ Guessed d b π δ k s y j v) →
        Guessed d b π δ k s y l v) := by
    by_cases ho : ∃ y ∈ δ, ∃ j ∈ ZFSet.omega, ∃ v ∈ δ, γ ∈ y ∧ Guessed d b π δ k s y j v
    · obtain ⟨y, hy, l, hl, v, hv, hb, ht⟩ := ho
      exact ⟨y, hy, l, hl, v, hv, hb, fun _ ↦ ht⟩
    obtain ⟨y, hy, hb⟩ := hlim _ hγ
    exact ⟨y, hy, _, zfNat_mem_omega 0, _, h0, hb, fun hn ↦ (ho hn).elim⟩
  obtain ⟨y, hy, l, hl, v, hv, hγy, hhit⟩ := haux
  have hys := isOrdinal_aleph1In.subset_of_mem hδ hy
  have hi := insert_mem_finSubsetsIn (prod_mem aleph1In_mem omega_mem)
    (ZFSet.pair_mem_prod.mpr ⟨hys, hl⟩) hs
  have hm' {a : ZFSet.{u}} (ha : a ∈ δ) (hs : a ⊆ γ) : a ∈ y := by
    have ho := isOrdinal_aleph1In.mem hδ
    rcases ((ho.mem ha).subset_iff_eq_or_mem (ho.mem hγ)).mp hs with rfl | h
    · exact hγy
    · exact (ho.mem hy).subset_of_mem hγy h
  exact ⟨_, mem_drawings.mpr ⟨hi, ⟨hy, hl⟩, hv⟩, k, hk, u, hu, rfl, s, hs, x, hx, j, hj, m, hm,
    rfl, y, hy, l, hl, v, hv, rfl, hm' hx (fun _ h ↦ hβγ (hxβ h)),
    hm' hm (fun _ h ↦ hβγ (hmβ h)), hm' hu huγ, γ, hγ, hhit⟩

end TopologyByExample.Forcing.VariableLadders
