/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Big
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Reading certificates on the configuration domain

A test for a certificate quantifies over finite sets. Only the final condition
on active letters refers to the parameter of the original family of requests.
The same formula defines largeness over the model and on configurations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Filter CreatureQSet

variable {L x Y a i t : ZFSet.{u}} {R : ZFSet.{u} → Prop} {q d j : ℕ}

theorem Letters.test (hL : Letters V L) (F : Frame V S X B) (hs : Stored V S B) : L ∈ B := by
  refine Core.subset_test F hs hL.mem fun y hy ↦ ?_
  obtain ⟨z, hz, l, hl, rfl⟩ := ZFSet.mem_prod.mp (hL.inj.1.1 hy)
  obtain ⟨i, hi, A, ha, rfl⟩ := ZFSet.mem_prod.mp hz
  have h := Core.domain F
  have ht := mem_pool.mp ha
  exact h.pair (h.pair (h.nat hi) (h.finite ht.1 fun _ hm ↦ h.nat (ht.2 hm))) (h.nat hl)

theorem catalog_test (F : Frame V S X B) (hs : Stored V S B) : Ternary S B Catalog := by
  refine Read.of_iff F.alg.toDomain (Core.ternary F hs catalog_def) fun ρ _ ↦
    ⟨fun h ↦ h.2.2.2, fun h ↦ ?_⟩
  refine ⟨?_, ?_, ?_, h⟩
  all_goals
    obtain ⟨q, d, j, ha, hi, u, ht, _⟩ := h
    have hc := Core.domain F
  · rw [ha]
    exact hc.pair (hc.nat (zfNat_mem_omega _)) (hc.nat (zfNat_mem_omega _))
  · rw [hi]
    exact hc.nat (zfNat_mem_omega _)
  · rw [ht]
    exact u.encode_mem hc

/-- The coded ticket uses only letters satisfying the condition. -/
def Uses (S L : ZFSet.{u}) (R : ZFSet.{u} → Prop) (i t : ZFSet.{u}) : Prop :=
  ∃ E ∈ S, ∃ H ∈ S, ∃ U ∈ S, ∃ C ∈ S, t = Ticket.bundle E H U C ∧
    ∀ r ∈ C, ∀ A ∈ H, ZFSet.pair r A ∈ U →
      ∀ l ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i A) l ∈ L → R l

/-- A valid certificate for this condition. -/
def Candidate (S L : ZFSet.{u}) (R : ZFSet.{u} → Prop) (a i t : ZFSet.{u}) : Prop :=
  Catalog a i t ∧ Uses S L R i t

omit [TransitiveModel V] in
theorem uses_iff (h : Domain S) (hL : Letters V L) {u : Ticket q j} (hu : u.Valid d) :
    Uses S L R (zfNat j) u.encode ↔ u.Keeps L R := by
  constructor
  · rintro ⟨E, _, H, _, U, _, C, _, he, ht⟩ r hr
    simp only [Ticket.encode, Ticket.bundle, ZFSet.pair_inj] at he
    obtain ⟨rfl, rfl, rfl, rfl⟩ := he
    exact ht _ (mem_pack_of_mem pos hr) _ (u.mem_group_iff.mpr (hu.good.mem r))
      (u.pair_graph_iff.mpr rfl) _ (hL.nat _) (hL.pair _)
  · intro hr
    refine ⟨_, pack_mem h (s := u.exc) (fun i _ ↦ h.nat (pos_omega i)), _, u.group_mem h,
      _, u.graph_mem h, _, pack_mem h (s := u.live) (fun i _ ↦ h.nat (pos_omega i)),
      rfl, ?_⟩
    intro r hr' A _ ha l _ hl
    obtain ⟨n, hn, rfl⟩ := mem_pack.mp hr'
    obtain rfl := u.pair_graph_iff.mp ha
    exact apply_eq_of_mem (isFunction_of_isFunc hL.inj.1) hl ▸ hr n hn

omit [TransitiveModel V] in
theorem candidate_iff (h : Domain S) (hL : Letters V L) :
    Candidate S L R (ZFSet.pair (zfNat q) (zfNat d)) (zfNat j) t ↔
      ∃ u : Ticket q j, t = u.encode ∧ u.Valid d ∧ u.Keeps L R := by
  rw [Candidate, catalog_iff]
  constructor
  · rintro ⟨⟨u, rfl, hu⟩, ht⟩
    exact ⟨_, rfl, hu, (uses_iff h hL hu).mp ht⟩
  · rintro ⟨u, rfl, hu, ht⟩
    exact ⟨⟨_, rfl, hu⟩, (uses_iff h hL hu).mpr ht⟩

/-- Express largeness by first-order quantification on the configuration domain. -/
def Often (S L : ZFSet.{u}) (R : ZFSet.{u} → Prop) : Prop :=
  ∀ n ∈ ZFSet.omega, ∃ q ∈ ZFSet.omega, n ∈ q ∧ ∃ d ∈ ZFSet.omega,
    ∀ k ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, k ∈ j ∧
      ∃ t ∈ S, Candidate S L R (ZFSet.pair q d) j t

theorem all_nat {P : ZFSet.{u} → Prop} : (∀ i ∈ ZFSet.omega, P i) ↔ ∀ n, P (zfNat n) := by
  refine ⟨fun h n ↦ h _ (zfNat_mem_omega n), fun h i hi ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  exact h n

omit [TransitiveModel V] in
theorem has_iff (h : Domain S) (hL : Letters V L) :
    (∃ t ∈ S, Candidate S L R (ZFSet.pair (zfNat q) (zfNat d)) (zfNat j) t) ↔
      Has L R q d j := by
  simp only [candidate_iff h hL]
  exact ⟨fun ⟨_, _, u, _, hu⟩ ↦ ⟨_, hu⟩, fun ⟨u, hu⟩ ↦ ⟨_, u.encode_mem h, u, rfl, hu⟩⟩

omit [TransitiveModel V] in
theorem often_iff (h : Domain S) (hL : Letters V L) : Often S L R ↔ Big L R := by
  simp only [Often, all_nat, exists_nat, zfNat_mem_iff, has_iff h hL, Big, frequently_atTop']

theorem big_test (F : Frame V S X B) (hs : Stored V S B) (hL : Letters V L)
    {G : ZFSet.{u} → ZFSet.{u} → Prop} (hg : Binary S B G) :
    Unary S B fun z ↦ Big L (G z) := by
  have h := F.alg
  have ht := hL.test F hs
  have hω := F.naturals
  have he : Unary S B fun z ↦ Often S L (G z) := by
    unfold Often Candidate Uses Ticket.bundle
    trace_def h [catalog_test F hs, hg]
  exact Read.of_iff h.toDomain he fun _ _ ↦ often_iff h.toDomain hL

end TopologyByExample.Forcing.CaptureSmall
