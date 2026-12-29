/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSmallPivot
public import TopologyByExample.Theorems.FixedPointProtectGerms
public import TopologyByExample.Theorems.FixedPointArcEngulf
public import TopologyByExample.Theorems.FixedPointStationaryTrack

/-!
# A fixed point with a locally realisable germ on a common chart arc

Start with the small motion preserving the prescribed germ, and
choose a chart with the whole fixed set on an arc. Removing the
nonfixed contacts whose tracks leave the chart preserves the germ.
The final conjugation fixes the arc pointwise, transporting local
realisations to ones at the same point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
local notation "V" => (Fin m → ℝ)

private theorem stationary_pivot_arc (hm : 1 < m)
    (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {v : V} (hv : v ≠ 0) (o : X) :
    ∃ (H : Isotopy X) (L : I × X → X) (e : V → X), IsOpenEmbedding e ∧
      Continuous L ∧ (∀ x, L (0, x) = x) ∧ (∀ x, L (1, x) = H.map 1 x) ∧
      (∀ x, H.map 1 x = x → x ∈ range (chartArc e v)) ∧
      (∀ x, H.map 1 x = x → ∀ t, L (t, x) = x) ∧ CanLocalize (H.map 1) o := by
  have : NeZero m := ⟨(zero_lt_one.trans hm).ne'⟩
  obtain ⟨r, hr, ht⟩ := small_stationary_tracks hc
  obtain ⟨H, hh, -, hg, -, hb⟩ := small_isotopy_pivot hc o hr
  obtain ⟨L, hl, hl₀, hl₁, hs⟩ := ht H hh hb
  obtain ⟨a, ha, -⟩ := hc o
  obtain ⟨ψ, hψ⟩ := hb.place_in_perfect hm hc (H.isCompact_coincidences continuous_id)
    (chartArc.perfect ha hv) (range_nonempty _)
  refine ⟨H, L, ψ.symm ∘ a, ψ.symm.isOpenEmbedding.comp ha, hl, hl₀, hl₁, ?_, hs, hg⟩
  intro y hy
  obtain ⟨s, hs⟩ := hψ hy
  exact ⟨s, ψ.symm_apply_eq.mpr hs⟩

/-- Constrain the entire fixed set to a prescribed straight arc in
a chart containing its image, with a locally realisable germ at o. -/
theorem isotopy_common_arc_at_pivot (hm : 4 ≤ m)
    (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {v : V} {i : Fin m} (hv : v ≠ 0) (hi : v i = 0) (hn : ‖v‖ < 1) (o : X) :
    ∃ (H : Isotopy X) (e : V → X), IsOpenEmbedding e ∧
      (∀ x, H.map 1 x = x → x ∈ range (chartArc e v)) ∧
      (∀ s, H.map 1 (chartArc e v s) ∈ range e) ∧ CanLocalize (H.map 1) o := by
  obtain ⟨H, L, e, he, hl, hl₀, hl₁, hf, hs, hp⟩ := stationary_pivot_arc (by omega) hc hv o
  let a := chartArc e v
  have ha : Continuous a := chartArc.continuous he v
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
    exact mem_range_self _
  obtain ⟨P, hP, hfix, hnear, hoff⟩ :=
    protect_germs hm hv hn he (H.map 1) ho.isClosed_compl hmv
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
    exact mem_range_self _
  have htrack (s) (hx : b s ∈ range a) (t) : R (t, s) ∈ range e := by
    have h : s ∈ N := Classical.byContradiction fun h ↦ hoff s h hx
    exact Isotopy.mapsTo_supportedIn hP _ (h (σ t))
  obtain ⟨Q, hq, him⟩ := engulf_arc hm hc hi hn he hb hr hr₀ hr₁ htrack
  let ψ := Q.map 1
  have hψ (s) : ψ (a s) = a s := hq 1 s
  have hψ' (s) : ψ.symm (a s) = a s := ψ.symm_apply_eq.mpr (hψ s).symm
  refine ⟨J.conjugate ψ, e, he, fun x hx ↦ ?_, fun s ↦ ?_, ?_⟩
  · have h : H.map 1 (ψ.symm x) = ψ.symm x :=
      (hfix _).mp (ψ.injective (Eq.trans hx (ψ.apply_symm_apply x).symm))
    obtain ⟨s, hs⟩ := hf _ h
    exact ⟨s, (hψ s).symm.trans (ψ.eq_symm_apply.mp hs)⟩
  · change ψ (J.map 1 (ψ.symm (a s))) ∈ range e
    rw [hψ']
    exact him s
  have hloc : CanLocalize (J.map 1) o := hp.congr (hnear _ hp.fixed).symm
  have hψo : ψ o = o := by
    obtain ⟨s, hs⟩ := hf _ hp.fixed
    rw [← hs]
    exact hψ s
  have hloc' := hloc.conjugate ψ
  rw [hψo] at hloc'
  exact hloc'

/-- A common chart for a straight arc and its image with a fixed
point on the arc having arbitrarily local realisations. -/
theorem isotopy_common_arc_pivot (hm : 4 ≤ m)
    (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {v : V} {i : Fin m} (hv : v ≠ 0) (hi : v i = 0) (hn : ‖v‖ < 1) :
    ∃ (H : Isotopy X) (e : V → X), IsOpenEmbedding e ∧
      (∀ x, H.map 1 x = x → x ∈ range (chartArc e v)) ∧
      (∀ s, H.map 1 (chartArc e v s) ∈ range e) ∧
      ∃ o ∈ range (chartArc e v), H.map 1 o = o ∧ CanLocalize (H.map 1) o := by
  obtain ⟨o⟩ := ‹ConnectedSpace X›.toNonempty
  obtain ⟨H, e, he, hf, hi, hp⟩ := isotopy_common_arc_at_pivot hm hc hv hi hn o
  exact ⟨H, e, he, hf, hi, o, hf _ hp.fixed, hp.fixed, hp⟩

end TopologyByExample.FixedPointIndex
