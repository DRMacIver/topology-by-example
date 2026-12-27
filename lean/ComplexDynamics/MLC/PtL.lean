/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.UzD

public section

/-! # One bush: the annulus outside one hole

Package B6 of `notes-review/PartB-blueprint.md`: the covers that `Wd` asks for.

* `outer_one`: `𝔻 \ X`, for one full continuum `X`, has the covering `OuterCover`. (`CanonProof.outerCoverExists` asks for two holes.) As there, the end at the circle is made a hole by `x ↦ 1 / Θ x`, `Θ` the exterior map of `X`;
* `exists_base`: the universal covering with a given base point.

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

open Set Filter Topology Metric Complex
open scoped Real ComplexConjugate
open MLC.Funnel MLC.Cusp MLC.ArmLoop MLC.CoverFacts

noncomputable section
namespace MLC.Pt

/-- the universal covering with a given base point -/
lemma exists_base {Ω : Set ℂ} (hO : IsOpen Ω) (hc : IsPreconnected Ω) (hn : Ωᶜ.Nontrivial) {x : ℂ} (hx : x ∈ Ω) : ∃ p, Univ Ω p ∧ p 0 = x := by
  obtain ⟨p, hp⟩ := Uz.planeUnif _ hO ⟨⟨x, hx⟩, hc⟩ hn
  obtain ⟨z, h1, h2⟩ := hp.surj hO hc x hx
  exact ⟨_, univ_mob hp (mem_ball1.1 h1), by simp only [mob_zero, h2]⟩

end MLC.Pt
