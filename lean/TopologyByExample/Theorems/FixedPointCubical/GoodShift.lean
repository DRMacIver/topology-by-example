/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Transverse

/-!
# Local choices of a constant shift

A bounded nonnegative shift is allowed near the compact set. The zero
shift remains available everywhere outside the compact set. Any one
good choice persists on an open interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

namespace Ramp

variable {u v w : ℝ}

variable {β : ℝ} {B : Set Pt} {J : Pt ≃ₜ Pt} {p q d : Shift}

/-- The permitted transverse square. -/
def Bounded (β : ℝ) (p : Shift) : Prop := p.1 ∈ Icc 0 β ∧ p.2 ∈ Icc 0 β

/-- A constant shift which works at a given coordinate. -/
structure Good (K B : Set Pt) (β t : ℝ) (p : Shift) : Prop where
  bounded : Bounded β p
  avoids : axis t ∈ K → atShift t p ∉ B

theorem Good.zero (hβ : 0 < β) (hn : axis t ∉ K) : Good K B β t 0 :=
  ⟨⟨⟨le_rfl, hβ.le⟩, le_rfl, hβ.le⟩, fun h ↦ (hn h).elim⟩

theorem good_exists (K : Set Pt) (J : Pt ≃ₜ Pt) (hd : Sparse D) (hβ : 0 < β) (t) :
    ∃ p, Good K (J '' D) β t p := by
  by_cases ht : axis t ∈ K
  · have hn := nonempty_Ioo.mpr hβ
    obtain ⟨p, ⟨⟨hp, hp'⟩, hq, hq'⟩, he⟩ := transverse J hd t
      (isOpen_Ioo.prod isOpen_Ioo) (hn.prod hn)
    exact ⟨p, ⟨⟨hp.le, hp'.le⟩, hq.le, hq'.le⟩, fun _ ↦ he⟩
  exact ⟨0, .zero hβ ht⟩

theorem Good.eventually (h : Good K B β t p) (hk : IsClosed K) (hb : IsClosed B) :
    ∀ᶠ s in 𝓝 t, Good K B β s p := by
  by_cases ht : axis t ∈ K
  · filter_upwards [(axial_continuous p).continuousAt
      (hb.isOpen_compl.mem_nhds (h.avoids ht))] with s h'
    exact ⟨h.bounded, fun _ ↦ h'⟩
  filter_upwards [axis_continuous.continuousAt
    (hk.isOpen_compl.mem_nhds ht)] with s h'
  exact ⟨h.bounded, fun he ↦ (h' he).elim⟩

end Ramp

end TopologyByExample.FixedPointIndex.Cubical
