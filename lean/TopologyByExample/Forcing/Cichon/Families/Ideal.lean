/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Cofinality
public import TopologyByExample.Forcing.Cichon.Families.Covering
public import TopologyByExample.Forcing.Cichon.Families.Projected
public import TopologyByExample.Forcing.Cichon.Families.Relation

/-!
# The four cardinal invariants of a real-coded ideal in a model

For every internal relation on Baire functions, compare cardinalities
computed with codes and with actual sets in the model. The comparison
also holds for the ideal on the image of a surjection whenever the
section predicates are constant on its fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.Internal

open ZFSet

variable {N : Set ZFSet.{u}} [TransitiveModel N] {X p K : ZFSet.{u}}
variable {r : (ℕ → ℕ) → (ℕ → ℕ) → Prop} (h : Internal N r)

/-- Present an ideal on the image of an internal surjection. -/
theorem project (hX : X ∈ N) (hp : p ∈ N) (hs : IsSurjection (omegaFunsIn N) X p)
    (hf : OnFibres N r p) :
    Presentation N r X p (h.projected p) (ProjectedIn N r X p) where
  space := hX
  map_mem := hp
  onto := hs
  tests := h.projected_definable hp
  reads := fun _ hc _ hg _ _ ha hx => h.projected_iff hs hf hc hg ha hx
  basis S := by
    constructor
    · rintro ⟨hS, a, hi, hr⟩
      obtain ⟨c, hc, ha⟩ := inside_iff.mp hi
      refine ⟨hS, c, hc, fun y hy => ?_⟩
      obtain ⟨f, hff, he⟩ := hs.2 y (hS hy)
      have happ := apply_eq_of_mem (isFunction_of_isFunc hs.1) he
      obtain ⟨x, _, hx⟩ := readsReal_inside hff
      rw [← happ]
      exact (h.projected_iff hs hf hc hff ha hx).mpr (hr f hff (happ.symm ▸ hy) x hx)
    · rintro ⟨hS, c, hc, hr⟩
      obtain ⟨a, hi, ha⟩ := readsReal_inside hc
      exact ⟨hS, a, hi, fun f hff hy x hx =>
        (h.projected_iff hs hf hc hff ha hx).mp (hr _ hy)⟩

/-- Presentation on Baire space itself, using the identity as the map of points. -/
theorem baire : Presentation N r (omegaFunsIn N) (idFunc (omegaFunsIn N))
    (fun c f => pair c f ∈ h.graph) (IdealIn N r) where
  space := omegaFunsIn_mem
  map_mem := idFunc_mem omegaFunsIn_mem
  onto := (isBijection_idFunc _).2
  tests := (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty
    h.graph_mem 0 1).toDefinable
  basis S := by
    constructor
    · rintro ⟨hS, a, hi, hr⟩
      obtain ⟨c, hc, ha⟩ := inside_iff.mp hi
      refine ⟨hS, c, hc, fun f hf => ?_⟩
      obtain ⟨x, _, hx⟩ := readsReal_inside (hS hf)
      exact (h.graph_iff hc (hS hf) ha hx).mpr (hr f hf x hx)
    · rintro ⟨hS, c, hc, hr⟩
      obtain ⟨a, hi, ha⟩ := readsReal_inside hc
      exact ⟨hS, a, hi, fun f hf x hx => (h.graph_iff hc (hS hf) ha hx).mp (hr f hf)⟩
  reads c hc f hf a x ha hx := by
    have he : apply (idFunc (omegaFunsIn N)) f = f :=
      apply_eq_of_mem (isFunction_of_isFunc (isBijection_idFunc _).1.1)
        (pair_mem_idFunc.mpr ⟨hf, rfl⟩)
    rw [he]
    exact h.graph_iff hc hf ha hx

include h

theorem cov_iff :
    MinimumIn N (fun x c => r c x) K ↔
      LeastSizeIn N (CoveringIn (omegaFunsIn N) (IdealIn N r)) K :=
  h.baire.cov_iff

theorem non_iff :
    MinimumIn N (fun c x => ¬ r c x) K ↔
      LeastSizeIn N (NonIn (omegaFunsIn N) (IdealIn N r)) K :=
  h.baire.non_iff

theorem cof_iff :
    MinimumIn N (InclusionIn N r) K ↔ LeastSizeIn N (CofinalIn N (IdealIn N r)) K :=
  h.baire.cof_iff

theorem add_iff :
    MinimumIn N (fun c d => ¬ InclusionIn N r d c) K ↔
      LeastSizeIn N (AdditiveIn N (IdealIn N r)) K :=
  h.baire.add_iff

end TopologyByExample.Forcing.Reflection.Internal
