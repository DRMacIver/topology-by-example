/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTower.Recoding
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An equivariant coding for the mixed tower

Every old condition is represented by a label with sufficiently large height
and empty change of branch. The set of available promises stays the same, so
the recoded tower is still full.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTower

open TransitiveModel Tower MixedTower

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D D' : MixedTower.Code.{u}}
  {A C e r : ZFSet.{u}} {u : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}

namespace Recoding

variable (h : Recoding V D A C e D') (ok : D.Ok V)
  (hx : D.X = finSubsetsIn V (MixedTower.promises V D.T))
  (hn : Numbers V e r) (hs : Shifts V A C u)
include h ok hx hn hs

private theorem valid {β i : ZFSet.{u}} (hb : β ∈ aleph2In V) (hi : i ∈ aleph1In V) :
    (∃ k, IsStem k (D'.st β i)) ∧ D'.pr β i ∈ D'.X ∧ low (D'.pr β i) β = D'.pr β i := by
  rw [h.sets]
  by_cases keep : β ∉ D.T ∨ i = ∅
  · obtain ⟨hs', hp⟩ := h.keep β hb i hi keep
    rw [hs', hp]
    exact ⟨ok.stem β hb i hi, ok.prom β hb i hi⟩
  obtain ⟨ht, hnz⟩ := not_or.mp keep
  obtain ⟨a, ha, ξ, hξ, d, hd, rfl⟩ := hn.dec i hi hnz
  obtain ⟨hs', hp⟩ := h.label β (not_not.mp ht) a ha ξ hξ d hd
  rw [hs', hp, hx]
  obtain ⟨hl, hlb⟩ := ok.prom β hb a ha
  exact ⟨ok.stem β hb a ha, hs.adjusted_low ok.T_mem hd (hx ▸ hl) hlb ξ⟩

private theorem surjective {β L : ZFSet.{u}} {k : ℕ} {f : ℕ → ℕ → Prop}
    (hb : β ∈ aleph2In V) (hf : IsStem k f) (hl : L ∈ D'.X) (hlb : low L β = L) :
    ∃ i ∈ aleph1In V, D'.st β i = f ∧ D'.pr β i = L := by
  rw [h.sets] at hl
  obtain ⟨a, ha, he, hp⟩ := ok.surj β hb k f hf L hl hlb
  by_cases ht : β ∈ D.T
  · rw [hx] at hl
    obtain ⟨ξ, hξ, hc⟩ := hs.exists_clear ok.T_mem ok.T_sub ht hl hlb
    have hd := empty_mem_finSubsetsIn (aleph1In_mem (M := V))
    obtain ⟨he', hp'⟩ := h.label β ht a ha ξ hξ ∅ hd
    refine ⟨_, (hn.enc a ha ξ hξ ∅ hd).1, he'.trans he, ?_⟩
    rw [hp', hp, adjusted_of_clear hc]
    exact hs.translate_id (subset_of_mem_finSubsetsIn (promises_mem ok.T_mem) hl)
  obtain ⟨he', hp'⟩ := h.keep β hb a ha (.inl ht)
  exact ⟨a, ha, he'.trans he, hp'.trans hp⟩

theorem isOk : D'.Ok V where
  S_mem := h.stems
  E_mem := h.promises
  X_mem := h.sets ▸ ok.X_mem
  T_mem := h.stages ▸ ok.T_mem
  T_sub := h.stages ▸ ok.T_sub
  sub := h.sub
  stem _ hb _ hi := (h.valid ok hx hn hs hb hi).1
  prom _ hb _ hi := (h.valid ok hx hn hs hb hi).2
  surj _ hb _ _ hf _ hl hlb := h.surjective ok hx hn hs hb hf hl hlb
  zero β hb := by
    have hz := omega_subset_alephNatIn (M := V) 1 ZFSet.omega_zero
    obtain ⟨he, hp⟩ := h.keep β hb ∅ hz (.inr rfl)
    rw [he, hp]
    exact ok.zero β hb
  finite := h.sets ▸ ok.finite
  name := by rw [h.sets, h.stages]; exact ok.name
  closed := by
    unfold MixedTower.Code.Closed
    rw [h.sets, h.stages]
    exact ok.closed
  empty := h.sets ▸ ok.empty
  union := h.sets ▸ ok.union
  low := h.sets ▸ ok.low
  prev := by
    unfold MixedTower.Code.Prev
    rw [h.stages]
    exact ok.prev

private theorem rotate (hr : Rotates V D.T e C u) {β g i : ZFSet.{u}} (hb : β ∈ D.T)
    (hg : g ∈ finSubsetsIn V (aleph1In V)) (hi : i ∈ aleph1In V) :
    D'.st β (apply (u g β) i) = D'.st β i ∧
    D'.pr β (apply (u g β) i) = translate (apply A g) (D'.pr β i) := by
  by_cases hz : i = ∅
  · subst i
    have ht := ok.T_sub hb
    have he := (h.keep β ht ∅ hi (.inr rfl)).2.trans (ok.zero β ht).2
    rw [hs.top g hg β, he, translate_empty]
    exact ⟨rfl, rfl⟩
  obtain ⟨a, ha, ξ, hξ, d, hd, rfl⟩ := hn.dec i hi hz
  have hk := Orbit.add_fin aleph1In_mem hd (active_fin hg C β ξ)
  obtain ⟨he, hp⟩ := h.label β hb a ha ξ hξ d hd
  obtain ⟨he', hp'⟩ := h.label β hb a ha ξ hξ _ hk
  rw [hr β hb g hg a ha ξ hξ d hd, he, hp, he', hp']
  have hl := (ok.prom β (ok.T_sub hb) a ha).1
  rw [hx] at hl
  exact ⟨rfl, hs.adjusted_add hg hd hξ (subset_of_mem_finSubsetsIn (promises_mem ok.T_mem) hl) β⟩

theorem stable (hr : Rotates V D.T e C u) : Stable V D' A u where
  sets := by
    rw [h.sets, hx]
    exact fun _ hg _ hl ↦ hs.translate_mem ok.T_mem hg hl
  stem _ hb _ hg _ hi := (h.rotate ok hx hn hs hr (h.stages ▸ hb) hg hi).1
  prom _ hb _ hg _ hi := (h.rotate ok hx hn hs hr (h.stages ▸ hb) hg hi).2

end Recoding

/-- Recode a full tower so that every change of branch acts on its labels
by changing only the last component and translates its promises accordingly. -/
theorem exists_stable (ok : D.Ok V) (hf : D.Full V)
    (hx : D.X = finSubsetsIn V (MixedTower.promises V D.T))
    (hn : Numbers V e r) (hs : Shifts V A C u) (hr : Rotates V D.T e C u) :
    ∃ D' : MixedTower.Code.{u}, D'.T = D.T ∧ D'.Ok V ∧ D'.Full V ∧ Stable V D' A u := by
  obtain ⟨D', h⟩ := exists_recoding ok hx hn hs
  refine ⟨D', h.stages, h.isOk ok hx hn hs, ?_, h.stable ok hx hn hs hr⟩
  unfold MixedTower.Code.Full MixedTower.Code.Prev
  rw [h.stages, h.sets]
  exact hf

assert_standard_axioms exists_stable

end TopologyByExample.Forcing.OrbitTower
