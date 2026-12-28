/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CloseOrbits
public import TopologyByExample.Theorems.CompactFibreBounds
import TopologyByExample.Theorems.StableBoundedOrbits
import Mathlib.Order.Filter.Finite

/-!
# Structural stability of expanding invariant sets

Assume continuity of a family of compact completely invariant sets
at a parameter where some iterate expands locally, with the same
expansion estimate for nearby maps. For all sufficiently nearby
parameters each orbit in one set shadows a unique orbit in the
other. The matching radius can be made arbitrarily small.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Metric Function Set Topology TopologicalSpace

namespace TopologyByExample

variable {P X : Type*} [TopologicalSpace P] [MetricSpace X]
  {a : P} {F : P → X → X} {K : P → NonemptyCompacts X} {p : ℕ} {q δ : ℝ}

/-- Uniform expansion near the diagonal of one fibre. It is
enough for a single positive iterate to expand. -/
def ExpandsNearFibre (F : P → X → X) (A : Set X) (a : P) (p : ℕ) (q : ℝ) : Prop :=
  ∀ x ∈ A, ∀ᶠ z : P × X × X in 𝓝 (a, x, x),
    q * dist z.2.2 z.2.1 ≤ dist ((F z.1)^[p] z.2.2) ((F z.1)^[p] z.2.1)

/-- The expansion estimate and a comparison for the first block
of iterates hold on one common scale near the given parameter. -/
theorem ExpandsNearFibre.exists_block_radius (h : ExpandsNearFibre F (K a) a p q)
    (hf : Continuous (uncurry F)) (hk : ContinuousAt K a) (hd : 0 < δ) :
    ∃ r > 0, ∀ᶠ b : P × P in 𝓝 (a, a), ∀ x ∈ K b.1, ∀ y, dist y x ≤ r →
      q * dist y x ≤ dist ((F b.2)^[p] y) ((F b.2)^[p] x) ∧
        ∀ j < p, dist ((F b.1)^[j] x) ((F b.2)^[j] y) ≤ δ := by
  refine exists_radius_eventually_forall_mem_compact_fibre
    (K := fun t : P × P ↦ K t.1) (hk.comp continuous_fst.continuousAt) ?_
  intro x hx
  have hc : Continuous (fun t : (P × P) × X × X ↦ (t.1.2, t.2)) :=
    continuous_fst.snd.prodMk continuous_snd
  refine ((hc.tendsto ((a, a), x, x)).eventually (h x hx)).and ?_
  refine (eventually_all_finite (finite_Iio p)).mpr ?_
  intro j _
  have h₁ := (continuous_iterate_family hf j).comp
    (show Continuous (fun t : (P × P) × X × X ↦ (t.1.1, t.2.1)) from
      continuous_fst.fst.prodMk continuous_snd.fst)
  have h₂ := (continuous_iterate_family hf j).comp
    (show Continuous (fun t : (P × P) × X × X ↦ (t.1.2, t.2.2)) from
      continuous_fst.snd.prodMk continuous_snd.snd)
  exact ((h₁.dist h₂).continuousAt (x := ((a, a), x, x))).eventually
    (ge_mem_nhds (by simpa [comp_def] using hd))

/-- Uniform control of the perturbation of a fixed iterate on all
points of the moving first fibre. -/
theorem eventually_dist_iterate_lt_on_fibre (hf : Continuous (uncurry F))
    (hk : ContinuousAt K a) (p : ℕ) (hd : 0 < δ) :
    ∀ᶠ b : P × P in 𝓝 (a, a), ∀ x ∈ K b.1, dist ((F b.1)^[p] x) ((F b.2)^[p] x) < δ := by
  refine eventually_forall_mem_compact_fibre (K := fun t : P × P ↦ K t.1)
    (hk.comp continuous_fst.continuousAt) ?_
  intro x _
  have h₁ := (continuous_iterate_family hf p).comp
    (show Continuous (fun t : (P × P) × X ↦ (t.1.1, t.2)) from
      continuous_fst.fst.prodMk continuous_snd)
  have h₂ := (continuous_iterate_family hf p).comp
    (show Continuous (fun t : (P × P) × X ↦ (t.1.2, t.2)) from
      continuous_fst.snd.prodMk continuous_snd)
  exact ((h₁.dist h₂).continuousAt (x := ((a, a), x))).eventually
    (gt_mem_nhds (by simpa [comp_def] using hd))

variable [ProperSpace X]

/-- For all pairs of nearby parameters every orbit in the first
compact set can be shadowed in the second. -/
theorem ExpandsNearFibre.eventually_exists_closeOrbits
    (h : ExpandsNearFibre F (K a) a p q) (hp : 0 < p) (hq : 1 < q)
    (hf : Continuous (uncurry F)) (ho : ∀ b, IsOpenMap (F b))
    (hc : ∀ x : X, ∀ r, IsPreconnected (ball x r))
    (hk : ContinuousAt K a) (hi : ∀ b, F b ⁻¹' (K b : Set X) = K b) (hd : 0 < δ) :
    ∀ᶠ b : P × P in 𝓝 (a, a), ∀ x ∈ K b.1, ∃ y ∈ K b.2,
      CloseOrbits (F b.1) (F b.2) δ x y := by
  obtain ⟨r, hr, hblock⟩ := h.exists_block_radius hf hk hd
  have he := eventually_dist_iterate_lt_on_fibre hf hk p (sub_pos.mpr (lt_mul_of_one_lt_left hr hq))
  have ht : ContinuousAt (fun t : P × P ↦ dist (K t.1) (K t.2)) (a, a) :=
    (hk.comp continuous_fst.continuousAt).dist (hk.comp continuous_snd.continuousAt)
  filter_upwards [hblock, he, ht.eventually (gt_mem_nhds (by simpa using hr :
    dist (K a) (K a) < r))] with b hb he' hd' x hx
  have hm : MapsTo (F b.1) (K b.1) (K b.1) := (hi b.1).symm.subset
  refine exists_closeOrbits hp (hf.comp (continuous_const.prodMk continuous_id))
    (ho b.2) hm (K b.2).isCompact (hi b.2) hx hr hq (fun x ↦ hc x _) ?_ he' ?_ ?_
  · intro w hw
    obtain ⟨v, hv, hv'⟩ := exists_mem_dist_lt_of_dist_nonemptyCompacts_lt hw hd'
    exact ⟨v, hv, hv'.le⟩
  · intro w hw v hdv
    exact hdv ▸ (hb w hw v hdv.le).1
  · exact fun w hw v hdv ↦ (hb w hw v hdv).2

/-- The two directions of the unique matching condition. -/
def UniqueOrbitMatching (f g : X → X) (A B : Set X) (δ : ℝ) : Prop :=
  (∀ x ∈ A, ∃! y, y ∈ B ∧ CloseOrbits f g δ x y) ∧
  (∀ y ∈ B, ∃! x, x ∈ A ∧ CloseOrbits f g δ x y)

/-- At an expanding parameter, every positive error bound
admits a uniform matching radius giving a bijection of orbits with
each nearby system. -/
theorem ExpandsNearFibre.exists_eventually_uniqueOrbitMatching
    (h : ExpandsNearFibre F (K a) a p q) (hp : 0 < p) (hq : 1 < q)
    (hf : Continuous (uncurry F)) (ho : ∀ b, IsOpenMap (F b))
    (hc : ∀ x : X, ∀ r, IsPreconnected (ball x r))
    (hk : ContinuousAt K a) (hi : ∀ b, F b ⁻¹' (K b : Set X) = K b)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ δ ∈ Ioo 0 ε, ∀ᶠ b in 𝓝 a, UniqueOrbitMatching (F a) (F b) (K a) (K b) δ := by
  obtain ⟨r, hr, he⟩ := exists_radius_eventually_forall_mem_compact_fibre hk
    (Q := fun b x y ↦ q * dist y x ≤ dist ((F b)^[p] y) ((F b)^[p] x)) h
  obtain ⟨d, hd, hd'⟩ := exists_between (lt_min hε (half_pos hr))
  have hle : d + d ≤ r := by linarith [(lt_min_iff.mp hd').2]
  have hm := h.eventually_exists_closeOrbits hp hq hf ho hc hk hi hd
  have h₁ : Continuous (fun b : P ↦ (a, b)) := continuous_const.prodMk continuous_id
  have h₂ : Continuous (fun b : P ↦ (b, a)) := continuous_id.prodMk continuous_const
  have hs (b) : MapsTo (F b) (K b) (K b) := (hi b).symm.subset
  refine ⟨d, ⟨hd, (lt_min_iff.mp hd').1⟩, ?_⟩
  filter_upwards [he, (h₁.tendsto a).eventually hm, (h₂.tendsto a).eventually hm] with b hb h₁' h₂'
  constructor
  · intro x hx
    obtain ⟨y, hy, hxy⟩ := h₁' x hx
    exact ⟨y, ⟨hy, hxy⟩, fun z hz ↦ hz.2.unique hxy (hs b) hz.1 hq (p := p)
      (fun w hw v hv ↦ hb w hw v (hv.trans hle))⟩
  · intro y hy
    obtain ⟨x, hx, hyx⟩ := h₂' y hy
    exact ⟨x, ⟨hx, hyx.symm⟩, fun z hz ↦ hz.2.symm.unique hyx (hs a) hz.1 hq (p := p)
      (fun w hw v hv ↦ he.self_of_nhds w hw v (hv.trans hle))⟩

end TopologyByExample
