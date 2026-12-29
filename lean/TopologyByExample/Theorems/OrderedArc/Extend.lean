/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedArc.Tracks
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An ordered family of arcs can be realised without new fixed points

The local support needed to follow a family of arcs is
obtained from the stationary tube and the extension by panels.
The order need only be checked between active points at the
times when they are active.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.OrderedArc

open scoped unitInterval
open Crossing Panel TorusTrick

variable {X : Type} [MetricSpace X] {F : I → E → X} {O : Set X} {f : X → X}

private theorem uniform_piece (he : ∀ t, IsOpenEmbedding (F t))
    (hc : Continuous fun p : I × E ↦ F p.1 p.2)
    (h₀ : ∀ t, (t, axis 0) ∈ rest F) (h₁ : ∀ t, (t, axis 1) ∈ rest F)
    {t : I} (ho : IsOpen O) (hs : ∀ x, (t, x) ∈ tracks F → x ∈ O) :
    ∃ U : Set I, ∃ W : Set E, IsOpen U ∧ t ∈ U ∧
      IsOpen W ∧ axis 0 ∈ W ∧ axis 1 ∈ W ∧
      (∀ u ∈ U, ∀ x ∈ W, F u x = F t x) ∧
      ∀ u ∈ U, ∀ s ∈ active W, F u (axis s) ∈ O := by
  let B := (Icc (0 : ℝ) 1 \ (F t ∘ axis) ⁻¹' O)
  let K := axis '' B ∪ {axis 0, axis 1}
  have hb : IsCompact B :=
    isCompact_Icc.diff (ho.preimage ((he t).continuous.comp continuous_axis))
  have hk : IsCompact K :=
    (hb.image continuous_axis).union ((finite_singleton _).insert _).isCompact
  have hstat : ∀ x ∈ K, (t, x) ∈ rest F := by
    rintro _ (⟨s, ⟨hs', hn⟩, rfl⟩ | hx)
    · exact Classical.byContradiction fun h ↦ hn
        (hs _ (mem_tracks.mpr ⟨s, hs', h, rfl⟩))
    rcases hx with rfl | hx
    · exact h₀ t
    rw [mem_singleton_iff.mp hx]
    exact h₁ t
  obtain ⟨U, W, hu, hU, hw, hW, hfix⟩ := stationary_tube hk hstat
  have hsub : {t} ×ˢ active W ⊆ (fun p : I × ℝ ↦ F p.1 (axis p.2)) ⁻¹' O := by
    rintro ⟨u, s⟩ ⟨hu', hs', hn⟩
    change u = t at hu'
    subst u
    exact Classical.byContradiction fun h ↦ hn (hW (Or.inl ⟨s, ⟨hs', h⟩, rfl⟩))
  have hc' : Continuous fun p : I × ℝ ↦ F p.1 (axis p.2) :=
    hc.comp (continuous_fst.prodMk (continuous_axis.comp continuous_snd))
  obtain ⟨V, S, hv, _, hV, hS, hmem⟩ := generalized_tube_lemma
    isCompact_singleton (compact_active hw) (ho.preimage hc') hsub
  exact ⟨U ∩ V, W, hu.inter hv, ⟨hU, hV rfl⟩, hw, hW (Or.inr (Or.inl rfl)),
    hW (Or.inr (Or.inr rfl)), fun u h ↦ hfix u h.1,
    fun u h s hs' ↦ hmem (show (u, s) ∈ V ×ˢ S from ⟨h.2, hS hs'⟩)⟩

/-- The active tracks suffice for local support, even when the
stationary pieces vary in time. -/
theorem localMotion (he : ∀ t, IsOpenEmbedding (F t))
    (hc : Continuous fun p : I × E ↦ F p.1 p.2)
    (h₀ : ∀ t, (t, axis 0) ∈ rest F) (h₁ : ∀ t, (t, axis 1) ∈ rest F) :
    LocalMotion (fun t ↦ F t ∘ axis) (tracks F) := by
  intro t O ho hs
  obtain ⟨U, W, hu, ht, hw, hw₀, hw₁, hfix, hact⟩ :=
    uniform_piece he hc h₀ h₁ ho hs
  refine ⟨U, hu, ht, fun a b hab hsub ↦ ?_⟩
  let T := Icc a b
  let : ConnectedSpace T := Subtype.connectedSpace ⟨nonempty_Icc.mpr hab, isPreconnected_Icc⟩
  exact chart_motion (F := fun u : T ↦ F u) (fun u ↦ he u)
    (hc.comp ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd))
    hw hw₀ hw₁ (fun v u x hx ↦ (hfix u (hsub u.property) x hx).trans
      (hfix v (hsub v.property) x hx).symm) ho (fun u ↦ hact u (hsub u.property))
    ⟨a, left_mem_Icc.mpr hab⟩ ⟨b, right_mem_Icc.mpr hab⟩

/-- Extend the arc motion by an ambient isotopy preserving the
fixed points and their germs throughout the change. -/
theorem extend (he : ∀ t, IsOpenEmbedding (F t))
    (hc : Continuous fun p : I × E ↦ F p.1 p.2)
    (h₀ : ∀ t, (t, axis 0) ∈ rest F) (h₁ : ∀ t, (t, axis 1) ∈ rest F)
    (ho : IsOpen O) (hs : ∀ p ∈ tracks F, p.2 ∈ O)
    (hf : Continuous f) (h : OrderedBy f (tracks F)) :
    ∃ J : Isotopy X, Supported J O ∧
      (∀ s ∈ Icc (0 : ℝ) 1, J.map 1 (F 0 (axis s)) = F 1 (axis s)) ∧
      (∀ v x, J.map v (f x) = x ↔ f x = x) ∧
      ∀ x, f x = x → ∀ᶠ y in 𝓝 x, ∀ v, J.map v y = y :=
  (localMotion he hc h₀ h₁).realize (compact_tracks hc) ho hs hf h

assert_standard_axioms extend

end TopologyByExample.FixedPointIndex.OrderedArc
