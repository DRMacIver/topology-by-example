/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPlacementRefine
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Topology.MetricSpace.Bounded

/-!
# Placing the endpoint fixed set in a perfect subset of a manifold

For a compact set admitting arbitrarily fine disjoint chart box covers,
one can move the whole set into any given nonempty perfect subset. Apply
this to the fixed set of a single small isotopy to place it on a straight
segment in suitable coordinates. Conjugating the isotopy instead places
its fixed set in the original target and can change the size of the motion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
local notation "V" => Fin m → ℝ

/-- A compactum admitting arbitrarily small disjoint chart box covers can be
carried into any nonempty perfect set by an ambient homeomorphism. -/
theorem HasSmallChartBoxes.place_in_perfect (hm : 1 < m)
    (hc : ∀ x : X, ∃ e : (V) → X, IsOpenEmbedding e ∧ e 0 = x)
    {K P : Set X} (h : HasSmallChartBoxes m K) (hk : IsCompact K)
    (hp : Perfect P) (hn : P.Nonempty) : ∃ ψ : X ≃ₜ X, MapsTo ψ K P := by
  let R := diam (univ : Set X) + 1
  have hR : 0 < R := add_pos_of_nonneg_of_pos diam_nonneg one_pos
  have hd (x y : X) : dist x y < R :=
    (dist_le_diam_of_mem isCompact_univ.isBounded (mem_univ x) (mem_univ y)).trans_lt
      (lt_add_one _)
  have hstart : FinitePlacement K P (.refl X) R := by
    refine ⟨univ, isOpen_univ, subset_univ _, fun s hs ↦ ?_⟩
    obtain ⟨ψ, hψ⟩ := move_finite_to_perfect hm hc hp hn hs
    exact ⟨ψ, (mapPair_dist_lt_iff hR).mpr ⟨fun _ ↦ hd _ _, fun _ ↦ hd _ _⟩,
      fun _ hx ↦ hψ hx.1⟩
  exact hstart.limit hp.isClosed hR (fun _ _ hε h' _ hδ ↦ h'.refine hm hp hk h hε hδ)

/-- On a compact connected manifold of dimension at least two, an isotopy can
end with every fixed point in a prescribed nonempty perfect subset. -/
theorem isotopy_fixed_in_perfect (hm : 1 < m)
    (hc : ∀ x : X, ∃ e : (V) → X, IsOpenEmbedding e ∧ e 0 = x)
    {P : Set X} (hp : Perfect P) (hn : P.Nonempty) :
    ∃ H : Isotopy X, ∀ x, H.map 1 x = x → x ∈ P := by
  have : NeZero m := ⟨(zero_lt_one.trans hm).ne'⟩
  obtain ⟨F, -, hF⟩ := small_isotopy_tame hc zero_lt_one
  obtain ⟨ψ, hψ⟩ := hF.place_in_perfect hm hc (F.isCompact_coincidences continuous_id) hp hn
  refine ⟨F.conjugate ψ, fun x hx ↦ ?_⟩
  obtain ⟨y, rfl⟩ := ψ.surjective x
  change ψ (F.map 1 (ψ.symm (ψ y))) = ψ y at hx
  rw [ψ.symm_apply_apply] at hx
  exact hψ (ψ.injective hx)

/-- An arbitrarily small isotopy can have its endpoint fixed set contained
in a single segment in chart coordinates. The chart may depend on the isotopy. -/
theorem small_isotopy_fixed_in_segment (hm : 1 < m)
    (hc : ∀ x : X, ∃ e : (V) → X, IsOpenEmbedding e ∧ e 0 = x)
    {v : V} (hv : v ≠ 0) {ε : ℝ} (hε : 0 < ε) :
    ∃ H : Isotopy X, (∀ t x, dist (H.map t x) x < ε) ∧
      ∃ e : (V) → X, IsOpenEmbedding e ∧
        ∀ x, H.map 1 x = x → ∃ t ∈ Icc (-1 : ℝ) 1, e (t • v) = x := by
  have : NeZero m := ⟨(zero_lt_one.trans hm).ne'⟩
  obtain ⟨H, hd, hb⟩ := small_isotopy_tame hc hε
  obtain ⟨x⟩ := ‹ConnectedSpace X›.toNonempty
  obtain ⟨e, he, -⟩ := hc x
  let a (t : ℝ) := e (t • v)
  let P := a '' Icc (-1 : ℝ) 1
  have ha : Continuous a := he.continuous.comp (continuous_id.smul continuous_const)
  have h₀ : e 0 ∈ P := ⟨0, ⟨neg_nonpos.mpr zero_le_one, zero_le_one⟩, congrArg e (zero_smul ℝ v)⟩
  have h₁ : e v ∈ P := ⟨1, ⟨(neg_nonpos.mpr zero_le_one).trans zero_le_one, le_rfl⟩,
    congrArg e (one_smul ℝ v)⟩
  have hn : P.Nontrivial := ⟨e v, h₁, e 0, h₀, he.injective.ne hv⟩
  have hp : Perfect P := ⟨(isCompact_Icc.image ha).isClosed,
    (isPreconnected_Icc.image a ha.continuousOn).preperfect_of_nontrivial hn⟩
  obtain ⟨ψ, hψ⟩ := hb.place_in_perfect hm hc (H.isCompact_coincidences continuous_id) hp
    ⟨_, h₀⟩
  refine ⟨H, hd, ψ.symm ∘ e, ψ.symm.isOpenEmbedding.comp he, fun y hy ↦ ?_⟩
  obtain ⟨t, ht, heq⟩ := hψ hy
  exact ⟨t, ht, ψ.symm_apply_eq.mpr heq⟩

assert_standard_axioms HasSmallChartBoxes.place_in_perfect
assert_standard_axioms isotopy_fixed_in_perfect
assert_standard_axioms small_isotopy_fixed_in_segment

end TopologyByExample.FixedPointIndex
