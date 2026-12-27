/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Choices.Budget
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Tail
import TopologyByExample.Forcing.Capture.Frame.Base.QTest

/-!
# The uniform list requests for signs

A single list records every answer which may disagree with a limit on
sufficiently late samples. The existence of positive tails then permits
adjoining all the list requests to the scheme.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open CreatureQSet Filter

variable {M : Set ZFSet.{u}} [TransitiveModel M] {L x Y : ZFSet.{u}}

/-- All the list tasks for the guide construction can be met. -/
theorem Data.addsLists (h : Data V L x Y) (hmv : M ⊆ V) (F : Frame V S X B)
    (hs : Stored V S B) (hl : Localizes M V S B) : AddsLists M V S B (PositiveFor V L x Y) := by
  intro c hc b hb e he Γ hΓ v hv hd
  have ha := F.alg.toDomain
  have hL := h.letters
  have hP := h.positive hmv F hs hl
  obtain ⟨H, hH, hh⟩ := Capture.Coding.store_test ha (pattern_test F he.test hΓ.test hv)
  obtain ⟨N, hN, hi⟩ := Core.countable F hs
  obtain ⟨K, hk⟩ := h.schedule hmv F hs hl hN hi he.test hH
  have hg := chosen_picks F hs hL hN hi he.test hH hk.test
  obtain ⟨r, hr, hrc⟩ := hc.root
  obtain ⟨Q, hQ⟩ := root_below hr
  obtain ⟨A, hp⟩ := pick_options F hs hg.test (Q + 3)
  have ht := draw_test F (hL.test F hs) he.test hg.test hp.test
  obtain ⟨W, hw, htable⟩ := answers_table F he hb ht
  obtain ⟨T, ht, hc⟩ := collect F.alg hmv hl hw htable hr
    (fun _ hz ↦ draw_small ha hL he hg hp hQ hz)
  have hb' : Bound V b := ⟨⟨_, hb.1.choose_spec.mono hmv⟩, hb.2⟩
  refine ⟨T, ht.mono ?_, fun t s ht hs ↦ h.draw_tail ha he hb' hk hg hp ht hs
    (h.requested_big ha he hP hΓ hd hh hk ht hs) ?_⟩
  · intro n
    rw [← sq]
    exact (Nat.pow_le_pow_right (hr.one n) (by decide : 2 ≤ 4)).trans (hrc n)
  have hz := ha.pair (ht.mem ha) (hs.mem ha)
  obtain ⟨k, hcatch⟩ := eventually_atTop.mp (hc _ hz)
  filter_upwards [eventually_ge_atTop k] with q hq
  intro l hl hd
  have hpat := (hh _ hz _ (ha.nat (zfNat_mem_omega _)) _ (ha.nat hl)).mp
    (hd.requested ha hL hg hp hz (zfNat_mem_omega _)).1
  simp only [pattern, unpack_pair] at hpat
  refine ⟨hpat.2.2.1, fun u hu j hj p hp he ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
  rcases lt_or_ge n q with hn | hn
  · exact .inr (hpat.2.2.2 _ hu _ (zfNat_mem_iff.mpr hn) _ hp he)
  left
  apply hcatch n (hq.trans hn)
  simp only [entries, answers, Set.mem_ofPred_eq, unpack_pair]
  exact ⟨ha.nat hp, hs, hp, _, zfNat_mem_omega q, fun _ h ↦ zfNat_subset_iff.mpr hn h,
    u, hu, l, hl, hd, he⟩

end TopologyByExample.Forcing.CaptureSmall
