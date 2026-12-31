/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointRelativeDensity
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# Exact ambient matching relative to a straight segment

Two arcs in a common chart can be matched by an isotopy in that
chart fixing a compact subset of a line, provided they already agree
where either meets the protected set. Each arc should be straight
in a chart of its own, possibly with finitely many line segments.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Metric Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

private theorem ambient_limit_relative (hm : 4 ≤ m)
    (hX : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {v : V} {i : Fin m} (hv : v i = 0)
    {L : Set V} (hl : IsCompact L) (hsub : ∀ y ∈ L, ∃ s : ℝ, y = s • v)
    {e : V → X} (he : IsOpenEmbedding e)
    {b c : I → X} (hb : OnChartLines m b) (hc : Continuous c)
    (hs : range b ⊆ range e) (ht : range c ⊆ range e)
    (hfix : ∀ s, b s ∈ e '' L → b s = c s) :
    AmbientLimit (range e ∩ (e '' L)ᶜ) b c := by
  obtain ⟨a, ha, rfl⟩ := arc_lift he hb.embedding.continuous hs
  obtain ⟨d, hd, rfl⟩ := arc_lift he hc ht
  intro ε hε
  obtain ⟨δ, hδ, hclose⟩ := arc_image_control he.continuous hd hε
  obtain ⟨H, hh, q, -, hq, hnear⟩ := hb.relative_approx hm hX hv hl hsub he ha hd
    (fun s h ↦ he.injective (hfix s (mem_image_of_mem _ h)).symm) isOpen_univ
    (show 0 < δ / 4 by linarith) (fun _ _ _ ↦ mem_univ _)
  refine ⟨H, fun t y hy ↦ hh t y fun h ↦ hy h.1, fun s ↦ ?_⟩
  rw [Function.comp_apply, ← hq]
  exact hclose _ _ (by linarith only [hnear s, hδ])

/-- In dimension at least four, match two arcs in a common chart by
an ambient isotopy fixing the outside and a compact subset of a line
in a coordinate hyperplane. The arcs can meet the protected set at
any parameters where their values already agree. -/
theorem OnChartLines.match_relative (hm : 4 ≤ m)
    (hX : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {v : V} {i : Fin m} (hv : v i = 0)
    {L : Set V} (hl : IsCompact L) (hsub : ∀ y ∈ L, ∃ s : ℝ, y = s • v)
    {e : V → X} (he : IsOpenEmbedding e)
    {b c : I → X} (hb : OnChartLines m b) (hc : OnChartLines m c)
    (hs : range b ⊆ range e) (ht : range c ⊆ range e)
    (hfix : ∀ s, b s ∈ e '' L ∨ c s ∈ e '' L → b s = c s) :
    ∃ H : Isotopy X, H ∈ Isotopy.supportedIn (range e ∩ (e '' L)ᶜ) ∧
      ∀ s, H.map 1 (b s) = c s := by
  let S := b ⁻¹' (e '' L)
  let O := range e ∩ (e '' L)ᶜ
  let a : C(I, X) := ⟨b, hb.embedding.continuous⟩
  let d : C(I, X) := ⟨c, hc.embedding.continuous⟩
  have ha : MeetsAt (range e) (e '' L) S b a := ⟨hs, fun _ ↦ Iff.rfl, fun _ _ ↦ rfl⟩
  have hd : MeetsAt (range e) (e '' L) S b d :=
    ⟨ht, fun s ↦ ⟨fun h ↦ show b s ∈ e '' L from
      mem_of_eq_of_mem (hfix s (.inr h)) h,
      fun h ↦ mem_of_eq_of_mem (hfix s (.inl h)).symm h⟩,
      fun s h ↦ (hfix s (.inl h)).symm⟩
  have ha' := hb.relative_dense hm hX hv hl hsub he ha
  have hd' := hc.relative_dense hm hX hv hl hsub he hd
  let p : Isotopy.supportedIn O := ⟨.refl X, Isotopy.refl_mem_supportedIn O⟩
  obtain ⟨δ, hδ, hclose⟩ := Metric.mem_nhds_iff.mp (hd' p 1 one_pos)
  obtain ⟨H, hh, hnear⟩ := ambient_limit_relative hm hX hv hl hsub he hb
    hc.embedding.continuous hs ht (fun s h ↦ hfix s (.inl h)) δ hδ
  let q : Isotopy.supportedIn O := ⟨H, hh⟩
  have h : ha.evaluation q ∈ ball (hd.evaluation p) δ := by
    change dist (ha.evaluation q).val (hd.evaluation p).val < δ
    exact (ContinuousMap.dist_lt_iff hδ).mpr hnear
  have := Isotopy.isClosed_supportedIn O
  obtain ⟨F, G, -, -, heq⟩ := hd'.matching ha' hd.continuous_evaluation
    ha.continuous_evaluation one_pos (hclose h)
  exact ⟨G.val.trans F.val.inverse,
    Isotopy.trans_mem_supportedIn G.property (Isotopy.inverse_mem_supportedIn F.property),
    fun s ↦ (F.val.map 1).symm_apply_eq.mpr (DFunLike.congr_fun (congrArg Subtype.val heq.symm) s)⟩

assert_standard_axioms OnChartLines.relative_nearby
assert_standard_axioms OnChartLines.match_relative

end TopologyByExample.FixedPointIndex
