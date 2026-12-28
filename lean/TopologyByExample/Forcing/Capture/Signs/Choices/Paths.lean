/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Choices.PathChoice
public import TopologyByExample.Forcing.Capture.Signs.Choices.Projection
public import TopologyByExample.Forcing.Capture.Signs.Choices.Pruned

/-!
# Uniform selection of viable sequences

Finite extensions are feasible whenever a closed family through the
empty state exists, even if such a family was specified externally.
In this case there is a trace-readable sequence deciding every object.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Pruning

open CaptureFrame CaptureTraces Language

variable {H t : ZFSet.{u}} {L : ZFSet.{u} → ZFSet.{u} → Prop}
  {e u : ℕ → ZFSet.{u}}

/-- Some family of acceptable states contains the root and allows extension
at every argument of every state. -/
def Feasible (H : ZFSet.{u}) (L : ZFSet.{u} → ZFSet.{u} → Prop) (t : ZFSet.{u}) :=
  ∃ P : ZFSet.{u} → Prop, P ∅ ∧ ∀ d ∈ H, P d →
    L t d ∧ ∀ x ∈ H, ∃ y ∈ H, P (insert (ZFSet.pair x y) d)

theorem path_exists (h : Base V X S) (F : Frame V S X (tests V X S))
    (hs : Stored V S (tests V X S)) (hcc : TraceCCC V X)
    (hl : Binary S (tests V X S) L) :
    ∃ p, Unary S (tests V X S) p ∧ ∃ e, Schedule S (tests V X S) (core F) e ∧
    ∃ W, Ternary S (tests V X S) W ∧
      ∀ t ∈ S, (Feasible (core F) L t → p t) ∧
        (p t → ∃ u, Way (core F) L e t u ∧ ∀ i ∈ ZFSet.omega, ∀ d ∈ S,
          W t i d ↔ ∃ n, i = zfNat n ∧ d = u n) := by
  let E := code S L
  let K := Live V (core F) E
  have a := F.alg
  have hc := Core.test F
  have hi := Core.internal F hs
  have hh := Core.countable F hs
  have h₀ := (Core.domain F).empty
  have h₁ := Core.sub F
  have h₂ : Stable (core F) := fun _ hd _ hx _ hy ↦
    (Core.domain F).insert ((Core.domain F).pair hx hy) ((Core.domain F).trans hd)
      (Core.small F hd).1
  have hE : E ∈ tests V X S := hl.test
  have hk : Binary S (tests V X S) (fun t d ↦ d ∈ core F ∧ K t d) :=
    live_binary h a hcc hi hh h₁ h₂ hE
  have hk' : Binary S (tests V X S) (fun t d ↦ K t d ∧ d ∈ core F) :=
    Read.of_iff a.toDomain hk fun _ _ ↦ and_comm
  have hchild : Ternary S (tests V X S) (Child (core F) K) := by
    have hh' : Ternary S (tests V X S) fun t z d ↦ (K t d ∧ d ∈ core F) ∧
        ∃ y ∈ core F, insert (ZFSet.pair (unpack z).2 y) (unpack z).1 = d := by
      trace_def a [hk', insert_ternary a]
    exact Read.of_iff a.toDomain hh' fun _ _ ↦ by unfold Child; tauto
  obtain ⟨G, hg⟩ := pick F hs hchild fun _ _ _ _ _ _ ha ↦ ha.1
  obtain ⟨e, he⟩ := schedule F
  have hw : Ternary S (tests V X S) (Step (core F) e G) := by
    unfold Step
    trace_def a [he.test, hg.test]
  refine ⟨fun t ↦ K t ∅, Capture.Trace.Test.unary (live_test h a hcc hi hh h₁ h₂ hE h₀) a,
    e, he, _, reached_ternary a F.naturals a.empty hw, fun t ht ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨P, hp, hp'⟩
    refine accepts h a hcc hi hh h₁ h₂ hE ht (P := P) ?_ h₀ hp
    exact fun d hd hpd ↦ ⟨(row_code a.toDomain ht (h₁ hd)).mpr (hp' d hd hpd).1,
      (hp' d hd hpd).2⟩
  intro hp
  obtain ⟨u, hu, hr⟩ := way F he (live_good V (core F) E t) hg ht hp
  have hL n : L t (u n) := (row_code a.toDomain ht (h₁ (hu.finite n))).mp
    (live_good V _ E t _ (hu.finite n) (hu.live n)).1
  refine ⟨u, ⟨hu.root, hu.finite, hL, hu.advance⟩, fun i hi d hd ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  rw [hr n d hd]
  exact ⟨fun h ↦ ⟨n, rfl, h⟩, fun ⟨k, hk, hd⟩ ↦
    zfNat_injective hk ▸ hd⟩

theorem Way.mono (h : Way H L e t u) {n k : ℕ} (hn : n ≤ k) : u n ⊆ u k := by
  induction hn with
  | refl => exact fun _ h ↦ h
  | @step k _ ih =>
    obtain ⟨y, _, he⟩ := h.advance k
    rw [← he]
    exact fun _ ha ↦ ZFSet.mem_insert_of_mem _ (ih ha)

theorem Way.eventually (h : Way H L e t u) (he : Schedule S B H e) :
    ∀ x ∈ H, ∃ y ∈ H, ∃ n, ZFSet.pair x y ∈ u n := by
  intro x hx
  obtain ⟨i, rfl⟩ := he.onto x hx
  obtain ⟨y, hy, hy'⟩ := h.advance i
  exact ⟨_, hy, i+1, hy' ▸ ZFSet.mem_insert _ _⟩

end Pruning

end TopologyByExample.Forcing.CaptureSmall
