/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcLikeOntoRepresentation

/-!
# Arc-likeness and onto interval inverse limits

In a compact metric model of an interval inverse limit, projection fibers
become uniformly small. Otherwise compactness gives distinct points agreeing
in every coordinate. This supplies the converse to the constructed inverse
sequence representation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval
open TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.ArcLike

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- Projection fibers shrink in every compact metric model of an interval inverse limit. -/
theorem exists_smallFibers_projection (f : ℕ → C(I, I))
    (e : X ≃ₜ Limit (X := fun _ ↦ I) f) {ε : ℝ} (hε : 0 < ε) :
    ∃ n, HasSmallFibers (fun x ↦ projection (X := fun _ ↦ I) f n (e x)) ε := by
  classical
  by_contra h
  have hfail : ∀ n, ∃ x y, projection (X := fun _ ↦ I) f n (e x) =
      projection (X := fun _ ↦ I) f n (e y) ∧ ε ≤ dist x y := by
    simpa only [HasSmallFibers, not_exists, not_forall, not_lt, exists_prop] using h
  let F : ℕ → Set (X × X) := fun n ↦ {p | ε ≤ dist p.1 p.2 ∧
    projection (X := fun _ ↦ I) f n (e p.1) = projection (X := fun _ ↦ I) f n (e p.2)}
  have hclosed (n : ℕ) : IsClosed (F n) :=
    (isClosed_le continuous_const (continuous_fst.dist continuous_snd)).inter
      (isClosed_eq ((projection (X := fun _ ↦ I) f n).continuous.comp
        (e.continuous.comp continuous_fst)) ((projection (X := fun _ ↦ I) f n).continuous.comp
        (e.continuous.comp continuous_snd)))
  have hne (n : ℕ) : (F n).Nonempty := by
    obtain ⟨x, y, he, hd⟩ := hfail n
    exact ⟨(x, y), hd, he⟩
  have hmono : Antitone F := by
    intro n m hnm p hp
    exact ⟨hp.1, projection_eq_of_le (X := fun _ ↦ I) f hnm hp.2⟩
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    F hmono.directed_ge hne (fun n ↦ (hclosed n).isCompact) hclosed
  have he : e p.1 = e p.2 := by
    apply Subtype.ext
    funext n
    exact (mem_iInter.mp hp n).2
  have hd := (mem_iInter.mp hp 0).1
  rw [e.injective he, dist_self] at hd
  exact not_le_of_gt hε hd

/-- An onto interval inverse-limit representation gives arbitrarily small-fiber interval maps. -/
theorem hasIntervalMaps_of_inverse_limit_homeomorph (f : ℕ → C(I, I))
    (hf : ∀ n, Function.Surjective (f n)) (e : X ≃ₜ Limit (X := fun _ ↦ I) f) :
    HasIntervalMaps X := by
  intro ε hε
  obtain ⟨n, hn⟩ := exists_smallFibers_projection f e hε
  exact ⟨(projection (X := fun _ ↦ I) f n).comp e.toContinuousMap,
    (surjective_projection (X := fun _ ↦ I) f hf n).comp e.surjective, hn⟩

/-- Arc-likeness is equivalent to an actual interval inverse-limit representation
with onto bonds. -/
theorem hasIntervalMaps_iff_onto_inverse_limit : HasIntervalMaps X ↔
    ∃ f : ℕ → C(I, I), (∀ n, Function.Surjective (f n)) ∧
      Nonempty (X ≃ₜ Limit (X := fun _ ↦ I) f) := by
  refine ⟨HasIntervalMaps.exists_onto_inverse_limit_homeomorph, ?_⟩
  rintro ⟨f, hf, ⟨e⟩⟩
  exact hasIntervalMaps_of_inverse_limit_homeomorph f hf e

/-- Pairwise small fibers and strict fiber-diameter bounds give the same arc-like condition. -/
theorem hasIntervalMaps_iff_fiber_diameter : HasIntervalMaps X ↔
    ∀ ε > 0, ∃ g : C(X, I), Function.Surjective g ∧
      ∀ t, Metric.diam (g ⁻¹' {t}) < ε := by
  constructor
  · intro hX ε hε
    obtain ⟨g, hg, hsmall⟩ := hX (ε / 2) (half_pos hε)
    refine ⟨g, hg, fun t ↦ lt_of_le_of_lt ?_ (half_lt_self hε)⟩
    apply Metric.diam_le_of_forall_dist_le (half_pos hε).le
    intro x hx y hy
    exact (hsmall x y ((mem_singleton_iff.mp hx).trans (mem_singleton_iff.mp hy).symm)).le
  · intro h ε hε
    obtain ⟨g, hg, hdiam⟩ := h ε hε
    refine ⟨g, hg, fun x y he ↦ ?_⟩
    have hb : Bornology.IsBounded (g ⁻¹' {g x}) :=
      isCompact_univ.isBounded.subset (subset_univ _)
    exact (Metric.dist_le_diam_of_mem hb (by simp) (by simp [he])).trans_lt (hdiam (g x))

/-- Arbitrarily fine onto interval maps on a compact metric space force connectedness. -/
theorem HasIntervalMaps.connectedSpace (hX : HasIntervalMaps X) : ConnectedSpace X := by
  obtain ⟨f, ⟨e⟩⟩ := hX.exists_inverse_limit_homeomorph
  exact e.symm.surjective.connectedSpace e.symm.continuous

omit [CompactSpace X] in
/-- An onto interval map prevents degeneration to an empty space or a singleton. -/
theorem HasIntervalMaps.nontrivial (hX : HasIntervalMaps X) : Nontrivial X := by
  obtain ⟨g, hg, _⟩ := hX 1 zero_lt_one
  obtain ⟨x, hx⟩ := hg 0
  obtain ⟨y, hy⟩ := hg 1
  refine ⟨⟨x, y, fun he ↦ ?_⟩⟩
  exact zero_ne_one (hx.symm.trans ((congrArg g he).trans hy))

/-- The arc-like interval-map condition on a compact metric space produces
a nondegenerate continuum. -/
theorem HasIntervalMaps.continuum (hX : HasIntervalMaps X) : ConnectedSpace X ∧ Nontrivial X :=
  ⟨hX.connectedSpace, hX.nontrivial⟩

end TopologyByExample.ArcLike
