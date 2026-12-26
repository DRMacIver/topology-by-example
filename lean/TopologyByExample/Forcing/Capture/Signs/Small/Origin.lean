/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.JointRequest
public import TopologyByExample.Forcing.Capture.Signs.Small.Joint

/-!
# Initial sign assignments

In the initial vertex construction one Borel assignment of signs
suffices for all parameters in a prescribed countable family of
probe tables and lists. Under CH choose a sequence of assignments
covering successive initial segments of all the tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Origin

open CaptureVertices CaptureFrame

variable {c : Construction V} {Y L A D T P K q p F e i j k t : ZFSet.{u}}

variable {x y z W v : ZFSet.{u}} {l : ℕ → ZFSet.{u}}

variable {R C : ZFSet.{u}} {s : Finset ℕ} {u : ℕ → ZFSet.{u}}

open Germ Partition

variable {E g b : ZFSet.{u}}

open Language Walsh Program

variable {Z : ZFSet.{u}} {a : ℕ × ℕ × ℕ} {m : Language.{u}} {f : Frame V S X B}

variable {H : ZFSet.{u}}

open Check

variable {r δ : ZFSet.{u}}

/-- Satisfy every table and basis from an internal countable family. -/
theorem initial (h : Base V c.X S) (f : Frame V S c.X (tests V c.X S))
    (hs : Stored V S (tests V c.X S))
    (he : E ∈ V) (hsub : E ⊆ tests V c.X S) (hc : IsCountableIn V E) :
    ∃ Z ∈ tests V c.X S, Graded S (tests V c.X S) E S Z := by
  obtain ⟨A, ha, hsep⟩ := separators (c := c) h f.alg hs
  obtain ⟨R, hr, hf, hv⟩ := fresh_slots f hs he hc
  obtain ⟨C, hC, hcnt, ht, hh⟩ := duties f hs he hsub hc hr hf ha hsep hv
  obtain ⟨D, hd, hc, hm⟩ := meet_services (c := c) h f hs (sketches_test f hs)
    (sketches_count f hs) empty_sketch hC hcnt ht
  have hz := colour_test f.alg f.naturals (Core.test f) hr ha hd
  refine ⟨_, hz, fun v hv hb e he ↦ ?_⟩
  obtain ⟨H, hH, hh⟩ := hh _ hv hb _ he
  exact hh.2 _ hd hc (hm _ hH) _ hz fun _ hx ↦ ZFSet.mem_sep.trans (and_iff_right hx)

/-- A sequence of sign assignments with witnesses for all earlier probes. -/
structure Rows (V : Set ZFSet.{u}) [TransitiveModel V] (S B r Z : ZFSet.{u}) : Prop where
  ranked : Ranked V B r
  mem : Z ∈ V
  func : ZFSet.IsFunc (aleph1In V) B Z
  graded : ∀ δ ∈ aleph1In V, Graded S B (early B r δ) S (apply Z δ)

theorem rows (h : Base V c.X S) (f : Frame V S c.X (tests V c.X S))
    (hs : Stored V S (tests V c.X S)) (hr : Ranked V (tests V c.X S) r) :
    ∃ Z, Rows V S (tests V c.X S) r Z := by
  have hS := hs.domain
  have he := restrict_early hr
  have hd : Definable2 V fun δ Z ↦
      Graded S (tests V c.X S) (early (tests V c.X S) r δ) S Z := by
    zfdef [graded_def f hs, he.mem, he.defn]
  obtain ⟨Z, hz, hf, hh⟩ := exists_selector_of_definable aleph1In_mem hs.tests hd
    fun _ hδ ↦ initial (c := c) h f hs (hr.growth.mem hδ) early_sub (hr.growth.count hδ)
  exact ⟨Z, hr, hz, hf, hh⟩

theorem prepare (h : Base V c.X S) (f : Frame V S c.X (tests V c.X S))
    (hCH : CHIn V) : ∃ r Z, Rows V S (tests V c.X S) r Z := by
  have hs := h.stored hCH
  obtain ⟨r, hr, hi⟩ := hs.size
  exact ⟨r, rows (c := c) h f hs ⟨hs.tests, hr, hi⟩⟩

end Origin

theorem Check.Graded.narrow {E W Y Z : ZFSet.{u}} (h : Check.Graded S B E Y Z)
    (hw : W ⊆ Y) : Check.Graded S B E W Z := by
  intro v hv hb
  exact h _ hv ⟨hb.toArray, hb.inj, fun _ ht n ↦ hw (hb.pool ht n)⟩

theorem Check.Graded.approved {E Y Z : ZFSet.{u}} (h : Check.Graded S B E Y Z) :
    Diagram.Approved S B E Y Z := fun _ _ _ hw ↦ h.narrow hw

end TopologyByExample.Forcing.CaptureSmall
