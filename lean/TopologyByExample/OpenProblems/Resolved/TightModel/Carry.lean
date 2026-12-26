/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.BranchTransfer
public import TopologyByExample.OpenProblems.Resolved.TightModel.IdealAction

/-!
# Consequences of a correct guess in the final model

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}


open TreePromises TreeTrace IdealRead LevelSelection StationaryIdeal SmallCompact

variable {W : Set ZFSet.{u}} [TransitiveModel W] {T x h J S : ZFSet.{u}}

/-- The bit requirements transfer to any extension preserving stationary sets and ω₁. -/
theorem Lift.effect (l : Lift V W) (ht : T ∈ V) (hm : Marked x T)
    (he : Effect V h x) : Effect W h x := by
  obtain ⟨hi, hs⟩ := he T ht ((hm T).mpr rfl)
  refine effect_of hm (fun hf ↦ ?_) (fun hf ↦ ?_)
  · obtain ⟨E, hv, hst, hd, hc⟩ := hi hf
    refine ⟨E, l.sub hv, l.stat _ hv hst, hd, fun δ hδ ↦ ?_⟩
    rw [l.one] at hδ
    obtain ⟨a, ha, hh, F, hm, hfin, h⟩ := hc _ hδ
    exact ⟨a, l.sub ha, l.one.symm ▸ hh, F, l.sub hm,
      CohenSymmetry.finite_in (l.sub hm) (CohenSymmetry.finite_out hfin), h⟩
  obtain ⟨A, ha, hu, h⟩ := hs hf
  unfold Scattered
  rw [l.one]
  exact ⟨A, l.sub ha, fun hc ↦ hu (l.countable ha hc), h⟩

/-- The labelled incidences of an earlier discrete witness suffice. -/
theorem SpaceGuess.not_thin {D : Reading V} (d : SpaceGuess D x)
    (he : aleph1In W = aleph1In V) (hG : ∀ t ∈ G, t ∈ D.T) (hh : ∀ t, t ∈ h ↔ t ∈ G)
    (htr : D.Traces G X B) (hs : Scattered W h x D.T) :
    ¬ ThinAt W ZFSet.omega X B := by
  unfold Scattered at hs
  rw [he] at hs
  obtain ⟨A, ha, hn, hd⟩ := hs
  have hsub : A ⊆ D.X := fun a h ↦ (d.active _).mp (hd a h).1
  intro ht
  refine hn (ht _ ha (fun _ h ↦ htr.1 (hsub h)) fun a h ↦ ?_)
  obtain ⟨_, i, hi, hp, hu⟩ := hd _ h
  obtain ⟨hi', hx⟩ := (d.path hG hh (hsub h) hi).mp hp
  obtain ⟨U, hu', hU⟩ := htr.2 _ hi'
  refine ⟨U, hu', (hU _ (hsub h)).mpr hx, fun b hb hy ↦ hu b hb ?_⟩
  exact (d.path hG hh (hsub hb) hi).mpr ⟨hi', (hU _ (hsub hb)).mp hy⟩

/-- Assigned columns in the old ideal cover bounded initial segments
of the homogeneous stationary set in the new ideal. -/
theorem IdealGuess.outcome {D : Data V} (d : IdealGuess D x)
    (he : aleph1In W = aleph1In V) (hG : ∀ t ∈ G, t ∈ D.T) (hh : ∀ t, t ∈ h ↔ t ∈ G)
    (hx : D.domain G ⊆ S) (hy : D.ideal G ⊆ J) (hj : J ∈ W) (hi : IdealAt W ZFSet.omega S J)
    (hp : Positive W h x D.T) : Outcome W ZFSet.omega (aleph1In W) S J := by
  obtain ⟨E, hm, hs, hd, hc⟩ := hp
  have hsub : E ⊆ aleph1In V := he ▸ hs.1
  refine positive_outcome hj hi hm ?_ hs ?_
  · intro i hi
    obtain ⟨t, ht, h⟩ := hd _ hi
    have ht' := (hh _).mp ht
    exact hx (mem_trace.mpr ⟨hsub hi, t, ht',
      (d.domain _ (hsub hi) _ (hG _ ht')).mp h⟩)
  intro δ hδ
  obtain ⟨a, _, ⟨t, ht, hbit⟩, F, _, hf, hh'⟩ := hc δ hδ
  have ht' := (hh _).mp ht
  rw [he] at hbit
  obtain ⟨A, ha, hta, h⟩ := d.sound a t (hG _ ht') hbit
  refine ⟨A, hy (mem_trace.mpr ⟨ha, t, ht', hta⟩), (CohenSymmetry.finite_out hf).subset ?_⟩
  rintro i ⟨hi, hn⟩
  obtain ⟨hi, hi'⟩ := ZFSet.mem_inter.mp hi
  by_contra hn'
  exact hn ((h _ (hsub hi)).mp (hh' _ hi hi' hn'))

end TopologyByExample.Forcing.TightIteration
