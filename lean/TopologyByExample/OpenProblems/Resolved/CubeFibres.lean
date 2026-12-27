/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.Consolidated.Sweep29
import TopologyByExample.Theorems.CoherentTotallyDisconnected
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.FixedMore
import TopologyByExample.Theorems.UniqueSequentialLimits
import Mathlib.Topology.Compactness.Compact

/-!
# A square of the Hilbert cube with non-separated fibres

Let `Q` be the Hilbert cube. The points of the space are the pairs `(x, y)` in `Q × Q`, and the
neighbourhoods of `(x, y)` contain `(x, y')` for `y'` near `y` and all points `(x', y')` for
`x' ≠ x` near `x`. The points of a fibre `{x} × Q` cannot be separated from each other. So a
continuous self-map induces a map of the base `Q`, maps some fibre into itself, and has a fixed
point there. Products of homeomorphisms of `Q` show that the space is homogeneous.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CubeFibres

open FrontierMined

private abbrev Q : Type := ℕ → unitInterval

/-- Pairs of points of the Hilbert cube. -/
private structure X : Type where
  fst : Q
  snd : Q

private instance : TopologicalSpace X where
  IsOpen U := ∀ x y, ⟨x, y⟩ ∈ U →
    (∀ᶠ y' in 𝓝 y, (⟨x, y'⟩ : X) ∈ U) ∧ ∀ᶠ x' in 𝓝[≠] x, ∀ y', (⟨x', y'⟩ : X) ∈ U
  isOpen_univ _ _ _ := ⟨Eventually.of_forall fun _ ↦ trivial,
    Eventually.of_forall fun _ _ ↦ trivial⟩
  isOpen_inter U V hU hV x y h := by
    obtain ⟨h1, h2⟩ := hU x y h.1
    obtain ⟨h3, h4⟩ := hV x y h.2
    exact ⟨h1.and h3, (h2.and h4).mono fun x' h y' ↦ ⟨h.1 y', h.2 y'⟩⟩
  isOpen_sUnion S hS x y := fun ⟨U, hU, h⟩ ↦
    ⟨(hS U hU x y h).1.mono fun _ h ↦ ⟨U, hU, h⟩,
      (hS U hU x y h).2.mono fun _ h y' ↦ ⟨U, hU, h y'⟩⟩

private theorem continuous_fst : Continuous X.fst := by
  refine continuous_def.mpr fun O hO x y h ↦ ⟨Eventually.of_forall fun _ ↦ h, ?_⟩
  filter_upwards [mem_nhdsWithin_of_mem_nhds (hO.mem_nhds h)] with x' h _ using h

private theorem continuous_fibre (x : Q) : Continuous (X.mk x) :=
  continuous_def.mpr fun _ hU ↦ isOpen_iff_mem_nhds.mpr fun y h ↦ (hU x y h).1

private theorem tendsto_fibre (x y y₀ : Q) :
    Tendsto (fun x' ↦ X.mk x' y₀) (𝓝[≠] x) (𝓝 ⟨x, y⟩) :=
  tendsto_nhds.mpr fun _ hU h ↦ (hU x y h).2.mono fun _ h ↦ h y₀

private theorem continuous_section (y : Q) : Continuous fun x ↦ X.mk x y := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  exact continuousAt_iff_punctured_nhds.mpr (tendsto_fibre x y y)

private theorem continuous_snd {Z : Type} [TopologicalSpace Z] {g : Z → X} (hg : Continuous g)
    {x : Q} (h : ∀ z, (g z).fst = x) : Continuous fun z ↦ (g z).snd := by
  refine continuous_def.mpr fun V hV ↦ ?_
  have h1 : IsOpen {p : X | p.fst = x → p.snd ∈ V} := by
    refine fun a b hab ↦ ⟨?_, ?_⟩
    · by_cases ha : a = x
      · filter_upwards [hV.mem_nhds (hab ha)] with _ h _ using h
      · exact Eventually.of_forall fun _ h ↦ absurd h ha
    · by_cases ha : a = x
      · filter_upwards [self_mem_nhdsWithin] with a' ha' _ h
        exact absurd (h.trans ha.symm) ha'
      · filter_upwards [mem_nhdsWithin_of_mem_nhds (isOpen_ne.mem_nhds ha)] with a' ha' _ h
        exact absurd h ha'
  convert h1.preimage hg using 1
  ext z
  exact ⟨fun hz _ ↦ hz, fun hz ↦ hz (h z)⟩

private def prodMap (h k : Q ≃ₜ Q) (p : X) : X := ⟨h p.fst, k p.snd⟩

private theorem continuous_prodMap (h k : Q ≃ₜ Q) : Continuous (prodMap h k) := by
  refine continuous_def.mpr fun U hU x y hxy ↦ ?_
  obtain ⟨h1, h2⟩ := hU _ _ hxy
  refine ⟨(k.continuous.tendsto y).eventually h1, ?_⟩
  have h3 : Tendsto h (𝓝[≠] x) (𝓝[≠] (h x)) :=
    h.continuous.continuousWithinAt.tendsto_nhdsWithin fun x' hx ↦ h.injective.ne hx
  exact (h3.eventually h2).mono fun x' h y' ↦ h _

private theorem homogeneousSpace : TopologyByExample.HomogeneousSpace X where
  out p r := by
    obtain ⟨h, hh⟩ := HomogeneousSpace.out p.fst r.fst
    obtain ⟨k, hk⟩ := HomogeneousSpace.out p.snd r.snd
    refine ⟨⟨⟨prodMap h k, prodMap h.symm k.symm, fun x ↦ ?_, fun x ↦ ?_⟩,
      continuous_prodMap _ _, continuous_prodMap _ _⟩, ?_⟩
    · simp [prodMap]
    · simp [prodMap]
    · change X.mk (h p.fst) (k p.snd) = r
      rw [hh, hk]

private theorem fixedPointProperty : TopologyByExample.FixedPointProperty X where
  out f hf := by
    have hQ : TopologyByExample.FixedPointProperty Q := fixedPoint_cube _
    have h1 (x y y' : Q) : (f ⟨x, y⟩).fst = (f ⟨x, y'⟩).fst :=
      tendsto_nhds_unique (((continuous_fst.comp hf).tendsto _).comp (tendsto_fibre x y 0))
        (((continuous_fst.comp hf).tendsto _).comp (tendsto_fibre x y' 0))
    obtain ⟨x, hx⟩ := hQ.out _ ((continuous_fst.comp hf).comp (continuous_section 0))
    have h2 (y : Q) : (f ⟨x, y⟩).fst = x := (h1 x y 0).trans hx
    obtain ⟨y, hy⟩ := hQ.out _ (continuous_snd (hf.comp (continuous_fibre x)) h2)
    have h3 : ∀ p : X, p.fst = x → p.snd = y → p = ⟨x, y⟩ := by
      rintro ⟨a, b⟩ rfl rfl
      rfl
    exact ⟨⟨x, y⟩, h3 _ (h2 y) hy⟩

private theorem exists_seq : ∃ u : ℕ → Q, (∀ n, u n ≠ 0) ∧ Tendsto u atTop (𝓝 0) := by
  obtain ⟨u, hu⟩ := exists_seq_tendsto (𝓝[≠] (0 : Q))
  obtain ⟨h1, h2⟩ := tendsto_nhdsWithin_iff.mp hu
  obtain ⟨N, hN⟩ := eventually_atTop.mp h2
  exact ⟨fun n ↦ u (n + N), fun n ↦ hN _ (Nat.le_add_left _ _),
    h1.comp (tendsto_add_atTop_nat N)⟩

/-- There is a homogeneous space with the fixed-point property without unique sequential
limits. -/
public theorem op10480 : Curated100Frontier10480 := by
  refine ⟨X, _, fixedPointProperty, homogeneousSpace, fun h ↦ ?_⟩
  obtain ⟨u, hu, ht⟩ := exists_seq
  have h1 (y : Q) : Tendsto (fun n ↦ X.mk (u n) 0) atTop (𝓝 ⟨0, y⟩) :=
    (tendsto_fibre 0 y 0).comp (tendsto_nhdsWithin_iff.mpr ⟨ht, Eventually.of_forall hu⟩)
  exact zero_ne_one (congrArg X.snd (h.eq_of_tendsto (h1 0) (h1 1)))

/-- There is a homogeneous space with the fixed-point property that is not coherent. -/
public theorem op10780 : Curated100Frontier10780 := by
  refine ⟨X, _, fixedPointProperty, homogeneousSpace, fun h ↦ ?_⟩
  obtain ⟨u, hu, ht⟩ := exists_seq
  have h1 (y : Q) : Tendsto (fun n ↦ X.mk (u n) 0) atTop (𝓝 ⟨0, y⟩) :=
    (tendsto_fibre 0 y 0).comp (tendsto_nhdsWithin_iff.mpr ⟨ht, Eventually.of_forall hu⟩)
  have : T1Space X := by
    refine ⟨fun p ↦ isOpen_compl_iff.mp fun x y h ↦ ⟨?_, ?_⟩⟩
    · by_cases hx : x = p.fst
      · have hy : y ≠ p.snd := fun hy ↦ h (by rw [hx, hy]; rfl)
        filter_upwards [isOpen_ne.mem_nhds hy] with y' hy' h'
        exact hy' (congrArg X.snd h')
      · exact Eventually.of_forall fun y' h' ↦ hx (congrArg X.fst h')
    · by_cases hx : x = p.fst
      · filter_upwards [self_mem_nhdsWithin] with x' hx' y' h'
        exact hx' ((congrArg X.fst h').trans hx.symm)
      · filter_upwards [mem_nhdsWithin_of_mem_nhds (isOpen_ne.mem_nhds hx)] with x' hx' y' h'
        exact hx' (congrArg X.fst h')
  have h2 (S : Set X) : IsSaturated S :=
    CoherentTotallyDisconnected.isSaturated_of_t1 S
  have h3 := h.isCompact_inter _ _ (h1 0).isCompact_insert_range (h2 _)
    (h1 1).isCompact_insert_range (h2 _)
  have h4 := ((h3.image continuous_fst).isClosed.mem_of_tendsto ht (Eventually.of_forall fun n ↦
    ⟨_, ⟨.inr ⟨n, rfl⟩, .inr ⟨n, rfl⟩⟩, rfl⟩) : (0 : Q) ∈ _)
  obtain ⟨p, ⟨hp, hp'⟩, h0⟩ := h4
  rcases hp with rfl | ⟨n, rfl⟩
  · rcases hp' with h | ⟨n, h⟩
    · exact zero_ne_one (congrArg X.snd h)
    · exact hu n (congrArg X.fst h)
  · exact hu n h0

end TopologyByExample.OpenProblems.Resolved.CubeFibres
