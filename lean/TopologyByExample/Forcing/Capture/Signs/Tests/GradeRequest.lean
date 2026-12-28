/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Tests.SecureTest

/-!
# One dense family suffices for a table of probes

Combine the requests for all rows, margins, tails and
configurations in a single measurable family. A chain fulfilling
all these requests gives the desired sign assignment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B : ZFSet.{u}}

namespace Origin

open CaptureVertices CaptureFrame

variable {A D q p e t : ZFSet.{u}}

variable {x z W v : ZFSet.{u}}

variable {R : ZFSet.{u}} {u : ℕ → ZFSet.{u}}

open Germ Partition

open Language Walsh Program

variable {Z : ZFSet.{u}} {a : ℕ × ℕ × ℕ} {m : Language.{u}}

variable {H : ZFSet.{u}}

/-- Every chain fulfilling this family gives a successful sign assignment. -/
def Secures (S B W R A e v H : ZFSet.{u}) :=
  Dense S (sketches W) H ∧ ∀ D ∈ B, Comparable (sketches W) D →
    Fulfils S (sketches W) H D → ∀ Z ∈ B,
      (∀ x ∈ S, x ∈ Z ↔ ∃ p ∈ D, Lit W R A p x) → ∀ t ∈ S, Grade e t v Z

theorem grade_request [Numerical m] (hw : W ∈ m.tests) (hd : Domain W)
    (hw' : sketches W ∈ m.tests)
    (hr : R ∈ m.tests) (hf : ZFSet.IsFunc m.space ZFSet.omega R)
    (ha : A ∈ m.tests) (hsep : Separates m.space A)
    (he : e ∈ m.tests) (hv : Basis m.space m.tests m.space v)
    (h : ∀ t ∈ m.space, Fresh W R (seq v t)) :
    ∃ H ∈ m.tests, Secures m.space m.tests W R A e v H := by
  obtain ⟨Q, hQ, heQ⟩ := (arith_requires (m := m) hw hr ha he hv).eval m.visible_zero
  let G z p := (∃ a : ℕ × ℕ × ℕ, m.write a = (unpack z).2) →
    Q (ZFSet.pair (unpack z).1 p) (unpack z).2
  have a := m.alg
  have hg : Binary m.space m.tests G := by
    unfold G
    trace_def a [hQ, m.encoded (ℕ × ℕ × ℕ)]
  let H := code m.space G
  have hiff z (hz : z ∈ m.space) p (hp : p ∈ sketches W) :
      row H z p ↔ G z p := row_code a.toDomain hz (a.sub hw' hp)
  have eq t (ht : t ∈ m.space) p (hp : p ∈ sketches W) u :
      Q (ZFSet.pair t p) (m.write u) ↔ Requires W R A e v t p u := by
    simpa only [unpack_pair] using heQ _ (a.pair ht (a.sub hw' hp)) u
  refine ⟨_, hg.test, ?_, ?_⟩
  · intro z hz p hp
    by_cases h' : ∃ u : ℕ × ℕ × ℕ, m.write u = (unpack z).2
    · obtain ⟨u, hu⟩ := h'
      have ht := (a.projections hz).1
      obtain ⟨q, hq, hs, hh⟩ := requires_dense hsep hf hd hv ht (h _ ht) e u
        (mem_sketches.mp hp)
      have hq' := mem_sketches.mpr hq
      exact ⟨q, hq', hs, (hiff z hz q hq').mpr fun _ ↦
        hu ▸ (eq _ ht _ hq' u).mpr hh⟩
    exact ⟨_, hp, fun _ he ↦ he, (hiff z hz p hp).mpr fun h ↦ (h' h).elim⟩
  intro D _ hc hh Z _ hZ t ht
  refine graded_of_requires (A := A) hv ht (h _ ht) fun u ↦ ?_
  have hz := a.pair ht (m.arg u)
  obtain ⟨q, hq, p, hp, hs, hhit⟩ := hh _ hz
  have hG := (hiff _ hz _ hp).mp hhit
  simp only [G, unpack_pair] at hG
  refine ⟨p, mem_sketches.mp hp, (eq _ ht _ hp u).mp (hG ⟨u, rfl⟩), ?_⟩
  intro x hx h'
  rw [hZ _ hx]
  have h := colour_respects (A := A) hf hc (mem_sketches.mp hp) hq hs x hx h'
  rwa [colour, ZFSet.mem_sep, and_iff_right hx] at h

end Origin

end TopologyByExample.Forcing.CaptureSmall
