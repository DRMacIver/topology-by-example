/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.DenseMap
public import TopologyByExample.Forcing.Capture.Mixed.Threads.Order
public import TopologyByExample.Forcing.Capture.Mixed.Threads.Tags

/-!
# The decoding map is a forcing equivalence

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureThreads

open TransitiveModel CaptureCuts

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H K L S T X Y Z a b c d e f i j k l m n p q r s t u v w x y z α β γ δ : ZFSet.{u}}
  {G J : Set ZFSet.{u}}

variable {π : ZFSet.{u} → ZFSet.{u}}

namespace Tags

variable (h : Tags P Q i π)
include h

/-- Old points persist. -/
theorem old (hp : p ∈ P.P) : p ∈ h.poset.P := mem_adjoin.mpr (.inl hp)

/-- A tagged representative. -/
theorem tag (ha : a ∈ Q.P) : ZFSet.pair i a ∈ h.poset.P :=
  mem_adjoin.mpr (.inr ⟨_, ha, rfl⟩)

/-- Decoding reflects and preserves comparison. -/
theorem le (hp : p ∈ h.poset.P) (hq : q ∈ h.poset.P) :
    h.poset.Le p q ↔ Q.Le (h.read p) (h.read q) :=
  ⟨fun hl ↦ (h.compare_iff hp hq).mp (pair_mem_pairSep.mp hl).2.2,
    fun hl ↦ pair_mem_pairSep.mpr ⟨hp, hq, (h.compare_iff hp hq).mpr hl⟩⟩

/-- Decoding is order preserving. -/
theorem mono (hl : h.poset.Le p q) : Q.Le (h.read p) (h.read q) :=
  (h.le hl.mem_left hl.mem_right).mp hl

/-- The new point for any target lower bound is below each represented point. -/
theorem tag_le (hp : p ∈ h.poset.P) (hl : Q.Le a (h.read p)) :
    h.poset.Le (ZFSet.pair i a) p :=
  (h.le (h.tag hl.mem_left) hp).mpr (by rwa [h.read_new hl.mem_left])

/-- Comparison of old points can be checked in the target. -/
theorem le_old (hp : p ∈ P.P) (hq : q ∈ P.P) : h.poset.Le p q ↔ Q.Le (π p) (π q) := by
  rw [h.le (h.old hp) (h.old hq), h.read_old hp, h.read_old hq]

/-- Decoding preserves generic extensions in both directions. -/
theorem dense : CaptureIteration.DenseMap h.poset Q h.read where
  graph := h.def_read
  mem := fun _ hp ↦ h.read_mem hp
  onto := fun _ ha ↦ ⟨_, h.tag ha, h.read_new ha⟩
  mono := fun _ _ hl ↦ h.mono hl
  common := fun _ _ _ hp hq hv hw ↦ ⟨_, h.tag_le hp hv, h.tag_le hq hw, h.read_new hv.mem_left⟩

/-- The compatibility test in the new presentation. -/
theorem compat (hp : p ∈ h.poset.P) (hq : q ∈ h.poset.P) :
    h.poset.Compat p q ↔ Q.Compat (h.read p) (h.read q) := by
  constructor
  · rintro ⟨r, hr, h₁, h₂⟩
    exact ⟨_, h.read_mem hr, h.mono h₁, h.mono h₂⟩
  rintro ⟨a, ha, hav, haw⟩
  exact ⟨_, h.tag ha, h.tag_le hp hav, h.tag_le hq haw⟩

/-- The representation is separative if the target is. -/
theorem normal (hn : Normal Q) : Normal h.poset := by
  intro p q hv
  refine (h.le hv.1 hv.2.1).mpr (hn ⟨h.read_mem hv.1, h.read_mem hv.2.1, ?_⟩)
  intro a ha hl
  have hc := (h.compat (h.tag ha) hv.2.1).mp (hv.2.2 _ (h.tag ha) (h.tag_le hv.1 hl))
  rwa [h.read_new ha] at hc

/-- A complete embedding of an earlier order into the target becomes
a complete suborder in the new presentation. -/
theorem cut (g : Cut R P)
    (hle : ∀ p ∈ R.P, ∀ q ∈ R.P, Q.Le (π p) (π q) ↔ R.Le p q)
    (hc : ∀ p ∈ R.P, ∀ q ∈ R.P, Q.Compat (π p) (π q) → R.Compat p q)
    (hr : ∀ a ∈ Q.P, ∃ p ∈ R.P, ∀ q ∈ R.P, R.Le q p → Q.Compat (π q) a) :
    Cut R h.poset := by
  refine ⟨fun _ hp ↦ h.old (g.sub hp), g.top, fun _ _ hp hq ↦
    (h.le_old (g.sub hp) (g.sub hq)).trans (hle _ hp _ hq), ?_, ?_⟩
  · intro p q hp hq hv
    rw [h.compat (h.old (g.sub hp)) (h.old (g.sub hq)), h.read_old (g.sub hp),
      h.read_old (g.sub hq)] at hv
    exact hc _ hp _ hq hv
  intro a ha
  obtain ⟨p, hp, hv⟩ := hr _ (h.read_mem ha)
  refine ⟨p, hp, fun q hq hl ↦ ?_⟩
  rw [h.compat (h.old (g.sub hq)) ha, h.read_old (g.sub hq)]
  exact hv _ hq hl

end Tags

end TopologyByExample.Forcing.CaptureThreads
