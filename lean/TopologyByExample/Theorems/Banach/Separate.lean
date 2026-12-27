/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.Topology.ContinuousMap.Bounded.Normed
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Injective approximation in an infinite-dimensional Banach space

For a pair of disjoint compact sets, separating their images is open and
dense among small perturbations of a given map. A collision after translating
one piece would put the translation in a prescribed compact set of differences.
A countable collection of such pairs covers the complement of the diagonal.
Baire's theorem permits all the separations at once, even with a different
error tolerance at each point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Metric
open scoped BoundedContinuousFunction

namespace TopologyByExample.Banach

variable {E X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [MetricSpace X]

/-- In an infinite-dimensional normed space an arbitrarily small vector
can be chosen outside any compact set. -/
theorem exists_small_vector_outside (hi : ¬ FiniteDimensional ℝ E)
    {s : Set E} (hs : IsCompact s) {ε : ℝ} (hε : 0 < ε) :
    ∃ v : E, ‖v‖ < ε ∧ v ∉ s := by
  by_contra! h
  apply hi
  apply FiniteDimensional.of_isCompact_closedBall₀ ℝ (half_pos hε)
  exact hs.of_isClosed_subset isClosed_closedBall fun v hv ↦
    h v ((mem_closedBall_zero_iff.mp hv).trans_lt (half_lt_self hε))

private def separates (f : X → E) (r : X → ℝ) (A B : Set X) : Set (X →ᵇ E) :=
  {g | ∀ x ∈ A, ∀ y ∈ B, f x + r x • g x ≠ f y + r y • g y}

private theorem isOpen_separates {f : X → E} {r : X → ℝ} (hf : Continuous f)
    (hr : Continuous r) {A B : Set X} (ha : IsCompact A) (hb : IsCompact B) :
    IsOpen (separates f r A B) := by
  let : CompactSpace A := isCompact_iff_compactSpace.mp ha
  let : CompactSpace B := isCompact_iff_compactSpace.mp hb
  let F := fun (g : X →ᵇ E) (x : X) ↦ f x + r x • g x
  have hc : Continuous (fun p : (X →ᵇ E) × X ↦ F p.1 p.2) :=
    (hf.comp continuous_snd).add ((hr.comp continuous_snd).smul continuous_eval)
  let V := {p : (X →ᵇ E) × (A × B) | F p.1 p.2.1 = F p.1 p.2.2}
  have hcl : IsClosed V := isClosed_eq
    (hc.comp (continuous_fst.prodMk (continuous_subtypeVal.comp
      (continuous_fst.comp continuous_snd))))
    (hc.comp (continuous_fst.prodMk (continuous_subtypeVal.comp
      (continuous_snd.comp continuous_snd))))
  suffices h : separates f r A B = (Prod.fst '' V)ᶜ by
    exact h ▸ (isClosedMap_fst_of_compactSpace _ hcl).isOpen_compl
  ext g
  constructor
  · rintro h ⟨⟨g, x, y⟩, hxy, rfl⟩
    exact h _ x.property _ y.property hxy
  · intro h x hx y hy he
    exact h ⟨(g, ⟨x, hx⟩, ⟨y, hy⟩), he, rfl⟩

private theorem dense_separates (hi : ¬ FiniteDimensional ℝ E)
    {f : X → E} {r : X → ℝ} (hf : Continuous f) (hr : Continuous r) (hp : ∀ x, 0 < r x)
    {A B : Set X} (ha : IsCompact A) (hb : IsCompact B) (hd : Disjoint A B) :
    Dense (separates f r A B) := by
  refine Metric.dense_iff.mpr fun g ε hε ↦ ?_
  let F := fun x ↦ f x + r x • g x
  have hc : Continuous F := hf.add (hr.smul g.continuous)
  let V := fun p : X × X ↦ (r p.1)⁻¹ • (F p.2 - F p.1)
  have hv : Continuous V := ((hr.comp continuous_fst).inv₀ (fun p ↦ (hp p.1).ne')).smul
    ((hc.comp continuous_snd).sub (hc.comp continuous_fst))
  obtain ⟨v, hve, hv⟩ := exists_small_vector_outside hi ((ha.prod hb).image hv) hε
  obtain ⟨u, hu, hu', hb⟩ := exists_continuous_zero_one_of_isClosed hb.isClosed ha.isClosed hd.symm
  have hn (x) : ‖u x • v‖ ≤ ‖v‖ := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (hb x).1]
    exact mul_le_of_le_one_left (norm_nonneg _) (hb x).2
  let k := BoundedContinuousFunction.ofNormedAddCommGroup (fun x ↦ u x • v)
    (u.continuous.smul continuous_const) ‖v‖ hn
  refine ⟨g + k, ?_, ?_⟩
  · rw [mem_ball, dist_eq_norm, add_sub_cancel_left]
    exact ((BoundedContinuousFunction.norm_le (norm_nonneg v)).mpr hn).trans_lt hve
  · intro x hx y hy he
    have hkx : k x = v := by change u x • v = v; rw [hu' hx, Pi.one_apply, one_smul]
    have hky : k y = 0 := by change u y • v = 0; rw [hu hy, Pi.zero_apply, zero_smul]
    change f x + r x • (g x + k x) = f y + r y • (g y + k y) at he
    rw [hkx, hky, add_zero, smul_add, ← add_assoc] at he
    apply hv
    refine ⟨(x, y), ⟨hx, hy⟩, ?_⟩
    have hsub : F y - F x = r x • v := sub_eq_iff_eq_add'.mpr he.symm
    exact (congrArg ((r x)⁻¹ • ·) hsub).trans (inv_smul_smul₀ (hp x).ne' _)

/-- Every continuous map from a locally compact second countable metric
space to an infinite-dimensional Banach space has arbitrarily close
continuous injective approximations, with point-dependent error. -/
theorem exists_injective_approximation [SecondCountableTopology X] [LocallyCompactSpace X]
    [CompleteSpace E] (hi : ¬ FiniteDimensional ℝ E) {f : X → E} (hf : Continuous f)
    {r : X → ℝ} (hr : Continuous r) (hp : ∀ x, 0 < r x) :
    ∃ g : X → E, Continuous g ∧ Function.Injective g ∧ ∀ x, dist (g x) (f x) < r x := by
  let I := {p : Set X × Set X // IsCompact p.1 ∧ IsCompact p.2 ∧ Disjoint p.1 p.2}
  let V := fun i : I ↦ interior i.val.1 ×ˢ interior i.val.2
  let D := {p : X × X | p.1 ≠ p.2}
  have hcov : D ⊆ ⋃ i, V i := by
    rintro ⟨x, y⟩ hxy
    obtain ⟨U, W, hu, hw, hx, hy, hd⟩ := t2_separation (show x ≠ y from hxy)
    obtain ⟨A, hA, ha, hka⟩ := local_compact_nhds (hu.mem_nhds hx)
    obtain ⟨B, hB, hb, hkb⟩ := local_compact_nhds (hw.mem_nhds hy)
    exact mem_iUnion.mpr ⟨⟨(A, B), hka, hkb, hd.mono ha hb⟩,
      mem_interior_iff_mem_nhds.mpr hA, mem_interior_iff_mem_nhds.mpr hB⟩
  obtain ⟨s, hs, hsub⟩ := (HereditarilyLindelofSpace.isLindelof D).elim_countable_subcover V
    (fun _ ↦ isOpen_interior.prod isOpen_interior) hcov
  let : Countable s := hs.to_subtype
  let T := fun i : s ↦ separates f r i.val.val.1 i.val.val.2
  have hd : Dense (⋂ i, T i) := dense_iInter_of_isOpen
    (fun i ↦ isOpen_separates hf hr i.val.property.1 i.val.property.2.1)
    (fun i ↦ dense_separates hi hf hr hp i.val.property.1 i.val.property.2.1 i.val.property.2.2)
  obtain ⟨g, hg, hgn⟩ := hd.inter_nhds_nonempty (ball_mem_nhds (0 : X →ᵇ E) zero_lt_one)
  refine ⟨fun x ↦ f x + r x • g x, hf.add (hr.smul g.continuous), ?_, fun x ↦ ?_⟩
  · intro x y he
    by_contra hn
    obtain ⟨i, hi', hx, hy⟩ := mem_iUnion₂.mp (hsub (show (x, y) ∈ D from hn))
    exact mem_iInter.mp hg ⟨i, hi'⟩ x (interior_subset hx) y (interior_subset hy) he
  · rw [dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_pos (hp x)]
    exact mul_lt_of_lt_one_right (hp x)
      ((g.norm_coe_le_norm x).trans_lt (mem_ball_zero_iff.mp hgn))

end TopologyByExample.Banach
