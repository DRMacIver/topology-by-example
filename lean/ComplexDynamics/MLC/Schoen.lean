/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.AnnulD
public import TauCetiPlane.Analysis.Complex.Conformal.Jordan.Schoenflies
public import TauCetiPlane.Topology.JordanCurve.Interval

public section

/-! # The Schoenflies theorem, from Tau Ceti (release v4.36.0)

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Metric

namespace MLC

/-- The Schoenflies theorem in the form used here; proved in Tau Ceti. -/
theorem schoenflies : Annul.Schoenflies := fun _ h1 h2 h3 =>
  let ⟨e, h, _⟩ := (TauCeti.isJordanCurve_image_Icc one_pos h1 h2 h3).exists_homeomorph_image_sphere
  ⟨e, h⟩

end MLC
