/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Meeting
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# Lower bounds of generic sequences and the meeting property

Suppose every directed family of conditions in a countable submodel meeting its dense sets
has a lower bound. We may arrange to meet countably many additional sets dense in the
submodel, as long as the list belongs to the ambient model of set theory. The resulting
lower bound witnesses the meeting property at this submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel PPointLimit

/-- Closure under directed families meeting the dense sets of a submodel suffices for
the meeting property there. -/
theorem meetingAt_of_lower {V : Set ZFSet.{u}} [TransitiveModel V] {θ N : ZFSet.{u}}
    {Q : ForcingPoset V} (hN : Model V θ N) (hP : Q.P ∈ N) (hL : Q.le ∈ N)
    (lower : ∀ U ∈ V, U ⊆ Q.P ∩ N →
      (∀ a ∈ U, ∀ b ∈ U, ∃ c ∈ U, Q.Le c a ∧ Q.Le c b) →
      (∀ d ∈ N, d ⊆ Q.P → Q.IsDense d → ∃ a ∈ U, a ∈ d) →
      ∃ q, ∀ a ∈ U, Q.Le q a) :
    MeetingAt V Q N := by
  intro D hD hDN hd p hpN hp
  let R (w x y : ZFSet.{u}) := Q.Le y x ∧
    (w ∈ ZFSet.omega → ∃ a ∈ N, ZFSet.pair w a ∈ D ∧ Q.Le y a) ∧
    (w ⊆ Q.P → (∀ a ∈ Q.P, ∃ b ∈ w, Q.Le b a) → y ∈ w)
  have hNV := hN.elem.1
  have hPV := Q.P_mem
  have hR : Definable3 V R := by unfold R; zfdef [definable_le Q]
  have hstep (w) (hw : w ∈ N) (x) (hx : x ∈ Q.P ∩ N) : ∃ y ∈ Q.P ∩ N, R w x y := by
    obtain ⟨hxP, hxN⟩ := ZFSet.mem_inter.mp hx
    obtain ⟨a, ha, hax, haD⟩ : ∃ a ∈ N, Q.Le a x ∧ (w ∈ ZFSet.omega → ZFSet.pair w a ∈ D) := by
      by_cases hwω : w ∈ ZFSet.omega
      · obtain ⟨a, haD, hax⟩ := hd w hwω x hxN hxP
        exact ⟨a, (hDN w a haD).1, hax, fun _ ↦ haD⟩
      · exact ⟨x, hxN, .refl hxP, fun h ↦ (hwω h).elim⟩
    obtain ⟨y, hy, hya, hyw⟩ : ∃ y ∈ N, Q.Le y a ∧ (w ⊆ Q.P → Q.IsDense w → y ∈ w) := by
      by_cases h : w ⊆ Q.P ∧ Q.IsDense w
      · obtain ⟨y, hyw, hy, hya⟩ := elemSubmodel_dense_witness hN.mem hN.regular hN.elem.2.2
          Q hP hL hw h.2 hax.mem_left ha
        exact ⟨y, hy, hya, fun _ _ ↦ hyw⟩
      · exact ⟨a, ha, .refl hax.mem_left, fun hs hd ↦ (h ⟨hs, hd⟩).elim⟩
    exact ⟨y, ZFSet.mem_inter.mpr ⟨hya.mem_left, hy⟩, hya.trans hax,
      fun hwω ↦ ⟨a, ha, haD hwω, hya⟩, hyw⟩
  obtain ⟨f, hf, -, r, v, hran, hr, h0, hs, hv⟩ := TreePoset.exists_run
    (inter_mem hPV hNV) (ZFSet.mem_inter.mpr ⟨hp, hpN⟩) hNV hN.elem.2.1 hpN hR hstep
  have hmono {m n : ℕ} (h : m ≤ n) : Q.Le (r n) (r m) := by
    induction n, h using Nat.le_induction with
    | base => exact .refl (ZFSet.mem_inter.mp (hr m)).1
    | succ i _ ih => exact (hs i).1.trans ih
  have hmem (n) := (hran _).mpr ⟨n, rfl⟩
  obtain ⟨q, hq⟩ := lower (ran f) (ran_mem hf) (fun a ha ↦ by
    obtain ⟨n, rfl⟩ := (hran a).mp ha
    exact hr n) (fun a ha b hb ↦ by
      obtain ⟨m, rfl⟩ := (hran a).mp ha
      obtain ⟨n, rfl⟩ := (hran b).mp hb
      exact ⟨_, hmem (max m n), hmono (le_max_left _ _), hmono (le_max_right _ _)⟩)
    (fun d hdN hds hdd ↦ by
      obtain ⟨i, -, rfl⟩ := hv d hdN 0
      exact ⟨_, hmem _, (hs i).2.2 hds hdd⟩)
  refine ⟨q, hq _ (h0 ▸ hmem 0), fun n t ht ↦ ?_⟩
  obtain ⟨i, -, hi⟩ := hv _ (hN.countable_subset (hN.omega_mem hpN) isCountableIn_omega
    (zfNat_mem_omega n)) 0
  have h := (hs i).2.1
  rw [hi] at h
  obtain ⟨a, -, ha, hia⟩ := h (zfNat_mem_omega n)
  exact ⟨a, ha, .of_le ((ht.trans (hq _ (hmem _))).trans hia)⟩

end TopologyByExample.Forcing.PartitionForcing
