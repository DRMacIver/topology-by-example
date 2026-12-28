/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.MatchingPieces
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Positive

/-!
# Bounding the exceptional indices for homogeneous certificates

Keep the same numbering of finite configurations for every finite prescription.
The assertion that an ordinal bounds all exceptional indices of the selected
tickets is then definable in the model. This allows a single countable ordinal
to serve for each of its finite subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Filter CreatureQSet

variable {L x Y e H N a ξ y i t : ZFSet.{u}} {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Use the same finite prescription at every cutoff. -/
def fixed (L x Y a _n l : ZFSet.{u}) : Prop := l ∈ ZFSet.omega ∧ Mask L x Y a l

/-- The chosen tickets avoid all the indicated column sequences eventually. -/
def Guards (V : Set ZFSet.{u}) [TransitiveModel V] (S N L x Y e H a ξ : ZFSet.{u}) :=
  ∀ α ∈ aleph1In V, ξ ⊆ α → ∀ y ∈ S, ∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, k ∈ i →
    ∀ t ∈ S, chosen S N L e H (fixed L x Y a) y i t →
    ∀ E ∈ S, ∀ A ∈ S, ∀ U ∈ S, ∀ C ∈ S, t = Ticket.bundle E A U C →
    ∀ p ∈ ZFSet.omega, ZFSet.pair α (ZFSet.pair i p) ∈ x → p ∉ E

private def packed (V : Set ZFSet.{u}) (S L x Y e H a v t : ZFSet.{u}) :=
  ∃ y ∈ V, ∃ i ∈ V, v = ZFSet.pair y i ∧ Piece S L e H (fixed L x Y a) y i t

omit [TransitiveModel V] in
private theorem packed_iff (hy : y ∈ V) (hi : i ∈ V) :
    packed V S L x Y e H a (ZFSet.pair y i) t ↔ Piece S L e H (fixed L x Y a) y i t := by
  refine ⟨?_, fun h ↦ ⟨_, hy, _, hi, rfl, h⟩⟩
  rintro ⟨y', _, i', _, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h

namespace Data

variable (h : Data V L x Y)

include h in
private theorem packed_def (hs : S ∈ V) (he : e ∈ V) (hh : H ∈ V) :
    Definable3 V (packed V S L x Y e H) := by
  have hω := omega_mem (M := V)
  have hL := h.letters.mem
  unfold packed Piece args Candidate Uses request fixed UniformAt ListedAt Share
    entry row Ticket.bundle
  zfdef [catalog_def (V := V), h.mask_def]

include h in
theorem guards_def (hs : S ∈ V) (hn : N ∈ V) (he : e ∈ V) (hh : H ∈ V) :
    Definable2 V (Guards V S N L x Y e H) := by
  have hω := omega_mem (M := V)
  have h₁ := aleph1In_mem (M := V)
  have hx := h.family.mem
  let G a y i t := packed V S L x Y e H a (ZFSet.pair y i) t
  let P a ξ := ∀ α ∈ aleph1In V, ξ ⊆ α → ∀ y ∈ S, ∃ k ∈ ZFSet.omega,
    ∀ i ∈ ZFSet.omega, k ∈ i → ∀ t ∈ S, selected S N (G a) y i t →
    ∀ E ∈ S, ∀ A ∈ S, ∀ U ∈ S, ∀ C ∈ S, t = Ticket.bundle E A U C →
    ∀ p ∈ ZFSet.omega, ZFSet.pair α (ZFSet.pair i p) ∈ x → p ∉ E
  have hd : Definable2 V P := by
    unfold P selected numbers first G Ticket.bundle row
    zfdef [h.packed_def hs he hh]
  refine hd.of_iff fun ρ _ ↦ ?_
  unfold P Guards
  refine forall_congr' fun α ↦ forall_congr' fun _ ↦ imp_congr_right fun _ ↦
    forall_congr' fun y ↦ forall_congr' fun hy ↦ exists_congr fun k ↦ and_congr_right fun _ ↦
    forall_congr' fun i ↦ forall_congr' fun hi ↦ ?_
  simp only [chosen, selected, first, numbers, G, packed_iff (trans hs hy) (trans hω hi)]

include h in
theorem fixed_test (F : Frame V S X B) (hs : Stored V S B) (ha : a ∈ V) :
    Binary S B (fixed L x Y a) := (h.mask_test F hs ha).app (.var 1)

include h in
theorem guards (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (hl : Localizes M V S B) (hn : N ∈ V) (hi : IsInjection (core F) ZFSet.omega N)
    (he : e ∈ B) (hh : H ∈ B) (ha : a ∈ V) :
    ∃ ξ ∈ aleph1In V, Guards V S N L x Y e H a ξ := by
  have hg := chosen_picks F hs h.letters hn hi he hh (h.fixed_test F hs ha)
  have hb := piece_bounded S L e H (fixed L x Y a)
  obtain ⟨ξ, hξ, ht⟩ := hg.avoid hb h hmv F.alg hl
  refine ⟨ξ, hξ, fun α hα hξα y hy ↦ ?_⟩
  obtain ⟨k, hk⟩ := eventually_atTop.mp (ht α hα hξα y hy)
  refine ⟨_, zfNat_mem_omega k, ?_⟩
  intro i hi hk' t ht hs E _ A _ U _ C _ he p _ hp
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨q, _, d, u, rfl, _⟩ := hb y hy j t ht (hg.sound y hy _ (F.alg.nat hi) t ht hs)
  have he' := (ZFSet.pair_inj.mp he).1
  rw [← he', (h.value hα j p).mp hp, mem_pack_iff pos_inj]
  exact hk j (zfNat_mem_iff.mp hk').le q u hs

include h in
theorem guards_closed (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (hl : Localizes M V S B) (hn : N ∈ V) (hi : IsInjection (core F) ZFSet.omega N)
    (he : e ∈ B) (hh : H ∈ B) :
    ∃ δ ∈ aleph1In V, ∅ ∈ δ ∧ ∀ a, Small δ a →
      ∃ ξ ∈ δ, Guards V S N L x Y e H a ξ :=
  closed_bound (h.guards_def hs.domain hn (trans hs.tests he) (trans hs.tests hh))
    (fun _ ha ↦ h.guards hmv F hs hl hn hi he hh (trans (pool_mem aleph1In_mem) ha))

end Data

theorem Guards.avoid (hg : Guards V S N L x Y e H a ξ) (hd : Domain S)
    (h : Data V L x Y) {α : ZFSet.{u}} (hα : α ∈ aleph1In V) (hξ : ξ ⊆ α) (hy : y ∈ S) :
    ∀ᶠ j in atTop, ∀ q, ∀ u : Ticket q j,
      chosen S N L e H (fixed L x Y a) y (zfNat j) u.encode → column x α j ∉ u.exc := by
  obtain ⟨k, hk, he⟩ := hg α hα hξ y hy
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  filter_upwards [eventually_gt_atTop k] with j hj q u hu
  have hm := he _ (zfNat_mem_omega j) (zfNat_mem_iff.mpr hj) _ (u.encode_mem hd) hu
    _ (pack_mem hd (s := u.exc) fun i _ ↦ hd.nat (pos_omega i)) _ (u.group_mem hd)
    _ (u.graph_mem hd) _ (pack_mem hd (s := u.live) fun i _ ↦ hd.nat (pos_omega i)) rfl
    _ (pos_omega (column x α j)) ((h.value hα j _).mpr rfl)
  exact fun h ↦ hm (mem_pack_of_mem pos h)

end TopologyByExample.Forcing.CaptureSmall
