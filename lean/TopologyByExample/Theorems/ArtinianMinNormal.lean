/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAttachment
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Theorems.ArtinianConstructions
import Mathlib.Tactic.TypeStar

/-!
# Complete normality and predecessor chains

The closures of points in a completely normal Alexandrov space are
linearly preordered by specialisation. Adding predecessors below
individual marks preserves this criterion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X ι : Type*} [TopologicalSpace X]

/-- On an Alexandrov space complete normality says precisely that each
point closure is totally preordered by specialisation. -/
theorem completelyNormal_iff_specializes [AlexandrovDiscrete X] :
    CompletelyNormalSpace X ↔ ∀ x y z : X, x ⤳ y → x ⤳ z → y ⤳ z ∨ z ⤳ y := by
  refine ⟨fun _ _ _ _ ↦ SatQ.specializes_total, fun h ↦ ⟨?_⟩⟩
  intro A B ha hb
  apply separatedNhds_iff_disjoint.mp
  refine ⟨nhdsKer A, nhdsKer B, isOpen_nhdsKer, isOpen_nhdsKer,
    subset_nhdsKer, subset_nhdsKer, disjoint_left.mpr ?_⟩
  intro x hx hy
  obtain ⟨y, hya, hxy⟩ := mem_nhdsKer_iff_specializes.mp hx
  obtain ⟨z, hzb, hxz⟩ := mem_nhdsKer_iff_specializes.mp hy
  rcases h x y z hxy hxz with hs | hs
  · exact disjoint_left.mp ha (hs.mem_closed isClosed_closure (subset_closure hya)) hzb
  exact disjoint_left.mp hb hya (hs.mem_closed isClosed_closure (subset_closure hzb))

namespace ChainAttachment

variable [ArtinianSpace X] [Finite ι] {a : ι → X} {n : ℕ} {m : Fin (n + 1)}

/-- Chains lying entirely below their marks preserve complete normality. -/
theorem completelyNormal_iff (hm : m = ⊤) :
    CompletelyNormalSpace (ChainAttachment a m) ↔ CompletelyNormalSpace X := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  have : AlexandrovDiscrete (ChainAttachment a m) := ArtinianSpace.alexandrov
  rw [completelyNormal_iff_specializes, completelyNormal_iff_specializes]
  constructor
  · intro h x y z hy hz
    exact (h (old x) (old y) (old z) (old_spec.mpr hy) (old_spec.mpr hz)).imp
      old_spec.mp old_spec.mp
  intro h
  rintro (x | ⟨i, j⟩) (y | ⟨l, t⟩) (z | ⟨r, s⟩) hy hz
  · exact (h x y z (old_spec.mp hy) (old_spec.mp hz)).imp old_spec.mpr old_spec.mpr
  · exact (no_spec _ _ _ hz).elim
  · exact (no_spec _ _ _ hy).elim
  · exact (no_spec _ _ _ hy).elim
  · exact (h (a i) y z (across.mp hy).2 (across.mp hz).2).imp old_spec.mpr old_spec.mpr
  · obtain ⟨rfl, _⟩ := arm_spec.mp hz
    exact Or.inr (across.mpr ⟨hm.symm ▸ le_top, (across.mp hy).2⟩)
  · obtain ⟨rfl, _⟩ := arm_spec.mp hy
    exact Or.inl (across.mpr ⟨hm.symm ▸ le_top, (across.mp hz).2⟩)
  obtain ⟨rfl, _⟩ := arm_spec.mp hy
  obtain ⟨rfl, _⟩ := arm_spec.mp hz
  exact (le_total t s).imp (fun hl ↦ arm_spec.mpr ⟨rfl, hl⟩) fun hl ↦ arm_spec.mpr ⟨rfl, hl⟩

end ChainAttachment

end TopologyByExample
