/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanCompact
import TopologyByExample.Theorems.ProjectionBookAttach
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.PiCharacterTransfers
import TopologyByExample.Theorems.TinyBundle040
import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Spaces.OmegaOne
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A compact product failing complete normality

Multiply the compact star of intervals by a two-sphere. The countable
intersection of neighbourhoods of the hub contains a whole arm, so the
deleted product fails normality. The terms off the hub are parametrised
by a discrete sum of copies of the cylinder on a sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.IndependentProjection.Fan

open Space CWComplexes CWManifolds PolishSpaces

/-- The compact star of intervals indexed by the countable ordinals. -/
abbrev Bouquet := Space (cofinite : Filter OmegaOne) univ (0 : I)

theorem bouquetT2 : T2Space Bouquet := hausdorff le_rfl

attribute [local instance] bouquetT2

/-- The deleted corner obstruction. -/
theorem deleted : ¬ CompletelyNormalSpace (Bouquet × Tag.S) := by
  intro _
  have := sphere_simplyConnected
  have : Nontrivial Tag.S := Sphere.nontrivial
  let s := Classical.arbitrary Tag.S
  obtain ⟨u, hu, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ (dense_compl_singleton s s)
  have hx (N : ℕ → Set Bouquet) (h : ∀ n, N n ∈ 𝓝 hub) :
      ∃ x, x ≠ hub ∧ ∀ n, x ∈ N n := by
    have step (n : ℕ) : {i : OmegaOne | arm i 1 ∉ N n}.Countable := by
      obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp (h n)
      have ht : {i | ¬ MapsTo (arm i) univ V}.Finite := mem_cofinite.mp (ho.2 hm).2
      apply ht.countable.mono
      intro i he
      change ¬ MapsTo (arm i) univ V
      exact fun ha ↦ he (hv (ha (mem_univ _)))
    obtain ⟨i, hi⟩ := (ne_univ_iff_exists_notMem (⋃ n, {i : OmegaOne | arm i 1 ∉ N n})).mp
      (fun h ↦ not_countable_univ (h ▸ countable_iUnion step))
    refine ⟨arm i 1, by rw [arm_ne i one_ne_zero]; simp, fun n ↦ ?_⟩
    exact by_contra fun hn ↦ hi (mem_iUnion.mpr ⟨n, hn⟩)
  exact not_normalSpace_compl_singleton_prod hx hu ht inferInstance

theorem cylinder_dim : FiniteDimensionalSpace (Bouquet × Tag.S) := by
  have := sphere_cwComplexSpace
  have := unitInterval_cwComplexSpace
  have : CWComplexSpace (I × Tag.S) := prod_cwComplex_of_locallyCompact_left
  have := cw_compact_finiteDimensional (X := I × Tag.S)
  have := cw_compact_finiteDimensional (X := Tag.S)
  let K := WithDiscreteTopology OmegaOne × I × Tag.S
  have : FiniteDimensionalSpace K := prod_finiteDimensional_of_discrete
  let j (p : K) := ((arm p.1.ofTopology p.2.1 : Bouquet), p.2.2)
  let D := {p : K | p.2.1 ≠ 0}
  have hj : Continuous j := continuous_prod_of_discrete_left.mpr fun i ↦
    ((continuous_arm i.ofTopology).comp continuous_fst).prodMk continuous_snd
  refine Book.finiteDimensional (fun t ↦ (hub, t)) Prod.snd j D
    (continuous_const.prodMk continuous_id) continuous_snd hj (fun _ ↦ rfl) ?_ ?_ ?_
  · intro V hv
    refine isOpen_prod_iff.mpr ?_
    rintro _ _ ⟨⟨i, x, t⟩, ⟨hp, hx⟩, he⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
    obtain ⟨U, W, hu, hw, hxu, htw, hsub⟩ := isOpen_prod_iff.mp
      (hv.preimage (continuous_const (y := i) |>.prodMk continuous_id)) x t hp
    refine ⟨_, _, open_arm i.ofTopology (hu.sdiff isClosed_singleton) (by simp), hw,
      mem_image_of_mem _ ⟨hxu, hx⟩, htw, ?_⟩
    rintro ⟨_, y⟩ ⟨⟨a, ⟨ha, ha'⟩, rfl⟩, hy⟩
    exact ⟨(i, a, y), ⟨hsub (show (a, y) ∈ U ×ˢ W from ⟨ha, hy⟩), ha'⟩, rfl⟩
  · rintro ⟨i, x, a⟩ hx ⟨k, y, b⟩ _ he
    have h := arm_inj (F := cofinite) (P := univ) (o := (0 : I)) (show x ≠ 0 from hx)
      (show (arm i.ofTopology x : Bouquet) = arm k.ofTopology y from congrArg Prod.fst he)
    have hab : a = b := congrArg Prod.snd he
    exact Prod.ext (congrArg (WithTopology.toTopology ⊥) h.1) (Prod.ext h.2 hab)
  rintro ⟨z, t⟩
  cases z with
  | hub => exact .inl ⟨t, rfl⟩
  | pt i y => exact .inr ⟨(WithTopology.toTopology ⊥ i, y.val, t), y.prop,
      Prod.ext (arm_ne _ y.prop) rfl⟩



/-- A countable dense family of sections recovers the projection
of an open set, so projects cozero sets to cozero sets. -/
theorem cozero_factor {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty Y] [SeparableSpace Y] [h : CozeroComplementedSpace (X × Y)] :
    CozeroComplementedSpace X := by
  constructor
  intro U hu
  obtain ⟨V, hv, hd, hh⟩ := h.out _ (hu.preimage continuous_fst)
  obtain ⟨D, hc, hD⟩ := exists_countable_dense Y
  let W (y : Y) := (fun x ↦ (x, y)) ⁻¹' V
  have hW : IsCozero (⋃₀ (W '' D)) := by
    refine isCozero_sUnion (hc.image W) ?_
    rintro _ ⟨y, _, rfl⟩
    exact hv.preimage (continuous_id.prodMk continuous_const)
  refine ⟨_, hW, disjoint_left.mpr ?_, dense_iff_inter_open.mpr ?_⟩
  · intro x hx hw
    obtain ⟨_, ⟨y, _, rfl⟩, hy⟩ := hw
    exact disjoint_left.mp hd (show (x, y) ∈ Prod.fst ⁻¹' U from hx) hy
  intro O ho hn
  obtain ⟨⟨x, y⟩, ⟨hx, -⟩, h | h⟩ :=
    hh.inter_open_nonempty _ (ho.prod isOpen_univ) (hn.prod univ_nonempty)
  · exact ⟨x, hx, .inl h⟩
  obtain ⟨t, ht, htd⟩ := hD.inter_open_nonempty _
    (hv.isOpen.preimage (continuous_const (y := x) |>.prodMk continuous_id)) ⟨y, h⟩
  exact ⟨x, hx, .inr ⟨_, mem_image_of_mem W htd, ht⟩⟩

theorem alpha_prod {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y] :
    Alpha.Space .one (Bouquet × Y) :=
  Alpha.of_countably_generated (Alpha.small_prod (small_trace isOpen_univ)
    (fun _ _ _ ↦ inferInstance))

end TopologyByExample.IndependentProjection.Fan
