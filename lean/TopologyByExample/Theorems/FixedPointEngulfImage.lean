/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointProtectArc
public import TopologyByExample.Theorems.FixedPointArcEngulf
public import TopologyByExample.Theorems.FixedPointStationaryTrack

/-!
# A common chart for an arc and its image

An initial isotopy has all endpoint fixed points on a straight arc,
with a homotopy from the identity stationary on those fixed points.
Postcompose to clear all intersections of the image arc with this arc
whose tracks leave the chart. A further isotopy then engulfs the image
arc in the chart, fixing the straight arc pointwise. Conjugation keeps
the fixed point set unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

/-- An endpoint homotopic to the identity relative to its fixed set,
lying on a straight chart arc, can be replaced by one having exactly
the same fixed set and carrying the arc into its chart. -/
theorem engulf_image (hm : 4 ≤ m)
    (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {v : V} {i : Fin m} (hv : v ≠ 0) (hi : v i = 0) (hn : ‖v‖ < 1)
    {e : V → X} (he : IsOpenEmbedding e)
    {H : Isotopy X} {L : I × X → X} (hl : Continuous L)
    (hl₀ : ∀ x, L (0, x) = x) (hl₁ : ∀ x, L (1, x) = H.map 1 x)
    (hf : ∀ x, H.map 1 x = x → x ∈ range (chartArc e v))
    (hs : ∀ x, H.map 1 x = x → ∀ t, L (t, x) = x) :
    ∃ G : Isotopy X, (∀ x, G.map 1 x = x ↔ H.map 1 x = x) ∧
      ∀ s, G.map 1 (chartArc e v s) ∈ range e := by
  let a := chartArc e v
  have ha : Continuous a := chartArc.continuous he v
  have hmem (s) : a s ∈ range e := mem_range_self _
  let f (p : I × I) := L (p.1, a p.2)
  have hfc : Continuous f := hl.comp (continuous_fst.prodMk (ha.comp continuous_snd))
  let N := {s | ∀ t, f (t, s) ∈ range e}
  have ho : IsOpen N := isOpen_tracks hfc he.isOpen_range
  have hmv (s) (hx : s ∉ N) : H.map 1 (a s) ≠ a s := by
    intro h
    apply hx
    intro t
    change L (t, a s) ∈ range e
    rw [hs _ h t]
    exact hmem s
  obtain ⟨P, hp, hfix, hoff⟩ := protect_arc hm hv hn he (H.map 1) ho.isClosed_compl hmv
  let J := H.trans P
  let b := J.map 1 ∘ a
  have hb : OnChartLines m b := (chartArc.onChartLines he hv hn).move (J.map 1)
  let R (p : I × I) := P.map (σ p.1) (L (σ p.1, a p.2))
  have hr : Continuous R := by
    have hσ : Continuous (fun p : I × I ↦ σ p.1) := unitInterval.continuous_symm.comp continuous_fst
    exact P.continuous.comp (hσ.prodMk (hl.comp (hσ.prodMk (ha.comp continuous_snd))))
  have hr₀ (s) : R (0, s) = b s := by
    simp only [R, unitInterval.symm_zero, hl₁]
    rfl
  have hr₁ (s) : R (1, s) ∈ range e := by
    simp only [R, unitInterval.symm_one, hl₀, P.start]
    exact hmem s
  have htrack (s) (hx : b s ∈ range a) (t) : R (t, s) ∈ range e := by
    have h : s ∈ N := Classical.byContradiction fun h ↦ hoff s h hx
    exact hp _ _ (h (σ t))
  obtain ⟨Q, hq, him⟩ := engulf_arc hm hc hi hn he hb hr hr₀ hr₁ htrack
  let ψ := Q.map 1
  have hψ (s) : ψ (a s) = a s := hq 1 s
  have hψ' (s) : ψ.symm (a s) = a s := ψ.symm_apply_eq.mpr (hψ s).symm
  refine ⟨J.conjugate ψ, fun x ↦ ?_, fun s ↦ ?_⟩
  · have aux (y) (hy : H.map 1 y = y) : ψ y = y := by
      obtain ⟨s, rfl⟩ := hf y hy
      exact hψ s
    change ψ (J.map 1 (ψ.symm x)) = x ↔ _
    constructor
    · intro h
      have h' := (hfix (ψ.symm x)).mp (ψ.injective (h.trans (ψ.apply_symm_apply x).symm))
      rwa [show ψ.symm x = x from (aux _ h').symm.trans (ψ.apply_symm_apply x)] at h'
    · intro h
      rw [ψ.symm_apply_eq.mpr (aux _ h).symm, show J.map 1 x = x from (hfix x).mpr h]
      exact aux _ h
  · change ψ (J.map 1 (ψ.symm (a s))) ∈ range e
    rw [hψ']
    exact him s

end TopologyByExample.FixedPointIndex
