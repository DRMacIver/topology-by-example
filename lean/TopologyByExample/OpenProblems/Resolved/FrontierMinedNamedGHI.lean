/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Evgenii Pavlov
-/
module

import Mathlib.Tactic.Linarith
public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer013
public import TopologyByExample.Spaces.HewittBernsteinTPD
public import TopologyByExample.Spaces.HewittTPDRudinBernstein
public import TopologyByExample.Spaces.HewittCondensedLongPlank
public import TopologyByExample.Spaces.HewittCondensedRudinArc
public import TopologyByExample.Spaces.HewittStarIndiscreteLoop
public import TopologyByExample.Spaces.HewittStarIndiscreteTail
public import TopologyByExample.Spaces.HighDimDispersionPartition
import TopologyByExample.Spaces.IrrationalCoordinatePlane
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Consolidated.GeneralLayer002
import TopologyByExample.Theorems.Consolidated.GeneralLayer029
public import TopologyByExample.Theorems.Consolidated.Sweep29
public import TopologyByExample.Theorems.Consolidated.Sweep30
public import TopologyByExample.Theorems.Consolidated.Sweep30Part04
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesDimDecomp

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedGHI`

Consolidated from 20 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: DispersionDimension.lean
section _Consolidated_001

/-!
# Dimension of the high-dimensional dispersion Polish space

The obstruction to weak infinite dimensionality also answers TBE-OP-5627 and TBE-OP-5628.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.DispersionDimension

open Spaces.HighDimDispersionPolishSpace PolishSpaces

attribute [local instance] polishSpace_space

/-- The closed Rubin–Schori–Walsh fibre prevents countable dimensionality. -/
theorem op5627 :
    ¬FrontierMined.PartialMatchHighDimDispersionPolishSpaceHasCountableDimensional := by
  intro h
  let : CountableDimensionalSpace Space := h
  exact not_weaklyInfiniteDimensional
    (countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional (X := Space))

/-- Finite dimensionality would imply countable dimensionality in this Polish space. -/
theorem op5628 :
    ¬FrontierMined.PartialMatchHighDimDispersionPolishSpaceHasFiniteDimensional := by
  intro h
  let : FiniteDimensionalSpace Space := h
  exact op5627 (finiteDimensional_secondCountable_regular_countableDimensional (X := Space))

end TopologyByExample.OpenProblems.Solutions.DispersionDimension

end
end _Consolidated_001

-- Source: TbeOp5617.lean
section _Consolidated_002

/-!
# TBE-OP-5617: Hart's modified cocountable topology is not core-compact

We prove `¬ FrontierMined.PartialMatchHartModifiedCocountableHasCoreCompact`. Every nonempty open
set `V` is cocountable, so it contains infinitely many distinct real points `f 0, f 1, ...`. The
sets `W n`, the complements of `{f k | k ≥ n}`, are open (their complements are countable and miss
the attached sequence), increase with `n`, and cover the space; a finite subfamily lies in one
`W N`, which misses `f N ∈ V`. So no nonempty open set is way below the whole space. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5617

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems HartModifiedCocountable

/-- TBE-OP-5617: Hart's modified cocountable topology is not core-compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchHartModifiedCocountableHasCoreCompact := by
  intro h
  obtain ⟨V, hV, hxV, -, hway⟩ := h.exists_wayBelowOpen univ isOpen_univ (left 0) (mem_univ _)
  have hVc : Vᶜ.Countable := ((isOpen_iff.1 hV) ⟨_, hxV⟩).1
  have hT : (left ⁻¹' V).Infinite := by
    intro hfin
    have : (univ : Set ℝ).Countable := by
      have h2 : (left ⁻¹' Vᶜ).Countable := hVc.preimage Sum.inl_injective
      rw [← union_compl_self (left ⁻¹' V)]
      exact hfin.countable.union h2
    exact not_countable_univ this
  let f : ℕ → ℝ := fun k ↦ (hT.natEmbedding _ k : ℝ)
  have hfinj : Function.Injective f := fun a b hab ↦
    (hT.natEmbedding _).injective (Subtype.ext hab)
  have hfV : ∀ k, left (f k) ∈ V := fun k ↦ (hT.natEmbedding _ k).property
  let W : ℕ → Set HartModifiedCocountable := fun n ↦ (left '' (f '' Ici n))ᶜ
  have hWo : ∀ n, IsOpen (W n) := fun n ↦ isOpen_iff.2 fun _ ↦ by
    refine ⟨by simpa [W] using ((countable_range f).mono (image_subset_range _ _)).image left,
      ?_⟩
    convert isOpen_univ
    ext z
    simp only [mem_univ, iff_true, W, right, left]
    rintro ⟨_, -, he⟩
    exact Sum.inl_ne_inr he
  have hWinj : Function.Injective W := by
    intro m n hmn
    have h1 : left '' (f '' Ici m) = left '' (f '' Ici n) := compl_inj_iff.1 hmn
    have h2 := Sum.inl_injective.image_injective h1
    exact Ici_inj.1 (hfinj.image_injective h2)
  have hcov : univ ⊆ ⋃₀ range W := by
    rintro (r | p) -
    · by_cases hr : r ∈ range f
      · obtain ⟨k, rfl⟩ := hr
        refine ⟨W (k + 1), mem_range_self _, ?_⟩
        rintro ⟨_, ⟨j, hj, hjk⟩, he⟩
        have := hfinj (Sum.inl_injective he ▸ hjk)
        simp only [mem_Ici] at hj
        omega
      · refine ⟨W 0, mem_range_self _, ?_⟩
        rintro ⟨_, ⟨j, -, rfl⟩, he⟩
        exact hr ⟨j, Sum.inl_injective he⟩
    · refine ⟨W 0, mem_range_self _, ?_⟩
      rintro ⟨_, -, he⟩
      exact Sum.inl_ne_inr he
  obtain ⟨ℱ, hℱW, hℱ, hVℱ⟩ := hway (range W) (by rintro _ ⟨n, rfl⟩; exact hWo n) hcov
  obtain ⟨N, hN⟩ := (hℱ.preimage hWinj.injOn).bddAbove
  obtain ⟨A, hAℱ, hA⟩ := hVℱ (hfV (N + 1))
  obtain ⟨n, rfl⟩ := hℱW hAℱ
  have hn : n ≤ N := hN hAℱ
  exact hA ⟨f (N + 1), ⟨N + 1, by simp only [mem_Ici]; omega, rfl⟩, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5617

end
end _Consolidated_002

-- Source: TbeOp5621.lean
section _Consolidated_003

/-!
# TBE-OP-5621: Hewitt's condensed Bernstein TPD corkscrew is not first countable

Fix an ordinary point `x₀ = ⟨p₀⟩` in `HewittBernsteinTPD.Space`. Infinitely many distinct corkscrew
copies have their `.pos` end attached to `p₀` and index distinct from `p₀.index`. Given any
countable neighbourhood base `B n` of `x₀`, we can pick an ordinary point `z n ∈ B n` inside the
`n`-th attached copy (using `DoubleJones.tendsto_pos`). Since the `z n` have pairwise distinct
indices different from `p₀.index`, the set `{z n | n : ℕ}` is closed by
`HewittBernsteinTPD.isClosed_of_injOn_index`, so its complement is an open neighbourhood of `x₀`
containing no `B n`. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5621

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5621: `HewittBernsteinTPD.Space` is not first countable. -/
theorem disproved : ¬ FrontierMined.PartialMatchHewittBernsteinTpdHasFirstCountable := by
  intro h
  have : FirstCountableTopology HewittBernsteinTPD.Space := h
  let p₀ : HewittBernsteinTPD.Point := ⟨0, 0, BernsteinTPDCorkscrew.axis 0⟩
  let x₀ : HewittBernsteinTPD.Space := ⟨p₀⟩
  let q (n : ℕ) : HewittBernsteinTPD.Point := ⟨(n : ℝ) + 1, 0, BernsteinTPDCorkscrew.axis 0⟩
  have hqinj : Function.Injective q := fun m n heq ↦ by
    have h1 := congrArg HewittBernsteinTPD.Point.index heq
    dsimp only [q] at h1
    exact_mod_cast (by linarith : (m : ℝ) = n)
  let rawIdx (n : ℕ) : ℝ := HewittBernsteinTPD.pairs.symm (p₀, q n)
  have hraw_inj : Function.Injective rawIdx := fun m n heq ↦
    hqinj (congrArg Prod.snd (HewittBernsteinTPD.pairs.symm.injective heq))
  let good : Set ℝ := range rawIdx \ {0}
  have hgood_inf : good.Infinite :=
    (Set.infinite_range_of_injective hraw_inj).sdiff (Set.finite_singleton 0)
  have : Infinite good := hgood_inf.to_subtype
  let idx : ℕ ↪ good := Infinite.natEmbedding good
  have hidx_pos : ∀ n : ℕ, HewittBernsteinTPD.copy HewittBernsteinTPD.pairs (idx n).val .pos =
      x₀ := fun n ↦ by
    obtain ⟨m, hm⟩ := (idx n).property.1
    change (⟨(HewittBernsteinTPD.pairs (idx n).val).1⟩ : HewittBernsteinTPD.Space) = ⟨p₀⟩
    rw [← hm]
    simp [rawIdx]
  obtain ⟨B, hB⟩ := (nhds x₀).exists_antitone_basis
  have hpick : ∀ n : ℕ, ∃ z : HewittBernsteinTPD.Space,
      z ∈ B n ∧ z.toPoint.index = (idx n).val := fun n ↦ by
    have hcont : Continuous (HewittBernsteinTPD.copy HewittBernsteinTPD.pairs (idx n).val) :=
      HewittBernsteinTPD.continuous_copy (idx n).val
    have hmem : HewittBernsteinTPD.copy HewittBernsteinTPD.pairs (idx n).val ⁻¹' B n ∈
        𝓝 (DoubleJones.Space.pos : BernsteinTPDCorkscrew.Space) := by
      have h1 : B n ∈ 𝓝 (HewittBernsteinTPD.copy HewittBernsteinTPD.pairs (idx n).val .pos) := by
        rw [hidx_pos n]
        exact hB.mem n
      exact hcont.continuousAt.preimage_mem_nhds h1
    have htend := BernsteinTPDCorkscrew.gluing.tendsto_pos
      (fun _ : ℤ ↦ BernsteinTPDCorkscrew.axis 0)
    obtain ⟨k, hk⟩ := (htend.eventually hmem).exists
    refine ⟨HewittBernsteinTPD.copy HewittBernsteinTPD.pairs (idx n).val
      (BernsteinTPDCorkscrew.gluing.chart k (BernsteinTPDCorkscrew.axis 0)), hk, rfl⟩
  choose z hzB hzidx using hpick
  have hScl : IsClosed (range z) := by
    refine HewittBernsteinTPD.isClosed_of_injOn_index ?_
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hEq
    dsimp only at hEq
    rw [hzidx m, hzidx n] at hEq
    exact congrArg z (idx.injective (Subtype.ext hEq))
  have hx₀not : x₀ ∉ range z := by
    rintro ⟨n, hn⟩
    have h1 : (z n).toPoint.index = 0 := congrArg (fun x : HewittBernsteinTPD.Space ↦
      x.toPoint.index) hn
    rw [hzidx n] at h1
    exact (idx n).property.2 h1
  obtain ⟨n, hBn⟩ := hB.mem_iff.1 (hScl.isOpen_compl.mem_nhds hx₀not)
  exact hBn (hzB n) (mem_range_self n)

end TopologyByExample.OpenProblems.Solutions.TbeOp5621

end
end _Consolidated_003

-- Source: TbeOp5630.lean
section _Consolidated_004

/-!
# TBE-OP-5630: partitions in the high-dimensional dispersion space

A closed fibre contains the obstruction to weak infinite dimensionality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5630

/-- The closed Rubin–Schori–Walsh subspace obstructs weak infinite dimensionality. -/
theorem disproved :
    ¬FrontierMined.PartialMatchHighDimDispersionPolishSpaceHasWeaklyInfiniteDimensional :=
  TopologyByExample.Spaces.HighDimDispersionPolishSpace.not_weaklyInfiniteDimensional

end TopologyByExample.OpenProblems.Solutions.TbeOp5630

end
end _Consolidated_004

-- Source: TbeOp5634.lean
section _Consolidated_005

/-!
# TBE-OP-5634: the infinite cage is not rigid

We disprove `FrontierMined.PartialMatchInfiniteCageHasRigid`. In the slab `0 ≤ y < 1 / 4` the
infinite cage consists only of the initial parts of the segments `Aₙ` (points `(1 / n, y, 0)`),
since the segments `Bₙ` and the arcs `Cₙ` lie in `y ≥ 3 / 2`. Let `g` be the piecewise linear
homeomorphism of the real line which is the identity outside `[0, 1 / 4]` and sends `1 / 8` to
`1 / 16`. Then `(x, y, z) ↦ (x, g y, z)` is a homeomorphism of space mapping the cage onto itself,
and it moves the point `(1, 1 / 8, 0)`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5634

open TopologyByExample TopologyByExample.OpenProblems InfiniteCage Set

/-- A piecewise linear homeomorphism of the line, the identity outside `[0, 1 / 4]`. -/
private noncomputable def g (y : ℝ) : ℝ := min y (max (y / 2) (3 * y / 2 - 1 / 8))

/-- The inverse of `g`. -/
private noncomputable def gInv (y : ℝ) : ℝ := max y (min (2 * y) ((2 * y + 1 / 4) / 3))

private theorem gInv_g (y : ℝ) : gInv (g y) = y := by
  simp only [g, gInv, min_def, max_def]
  split_ifs <;> linarith

private theorem g_gInv (y : ℝ) : g (gInv y) = y := by
  simp only [g, gInv, min_def, max_def]
  split_ifs <;> linarith

private theorem mem_map {f : ℝ → ℝ} (hf1 : ∀ y, 1 / 4 ≤ y → f y = y)
    (hf2 : ∀ y, 0 ≤ y → y ≤ 1 / 4 → 0 ≤ f y ∧ f y ≤ 1 / 4)
    {p : ℝ × ℝ × ℝ} (hp : p ∈ cage) : ((p.1, f p.2.1, p.2.2) : ℝ × ℝ × ℝ) ∈ cage := by
  obtain ⟨m, hm⟩ := mem_iUnion.1 hp
  refine mem_iUnion.2 ⟨m, ?_⟩
  have hm0 : (0 : ℝ) ≤ m := m.cast_nonneg'
  rcases hm with (hm | hm) | hm
  · rw [mem_segA] at hm
    obtain ⟨h1, h2, h3, h4⟩ := hm
    refine Or.inl (Or.inl (mem_segA.2 ⟨h1, ?_⟩))
    rcases le_or_gt (1 / 4) p.2.1 with hy | hy
    · rw [hf1 _ hy]
      exact ⟨h2, h3, h4⟩
    · obtain ⟨h5, h6⟩ := hf2 _ h2 hy.le
      exact ⟨h5, by linarith, h4⟩
  · have hy : 1 / 4 ≤ p.2.1 := by rw [mem_segB] at hm; linarith [hm.2.1]
    refine Or.inl (Or.inr ?_)
    rw [hf1 _ hy]
    exact hm
  · have hy : 1 / 4 ≤ p.2.1 := by rw [mem_arcC] at hm; linarith [hm.2.2.1]
    refine Or.inr ?_
    rw [hf1 _ hy]
    exact hm

/-- The homeomorphism `(x, y, z) ↦ (x, g y, z)` of the infinite cage. -/
private noncomputable def slide : InfiniteCage ≃ₜ InfiniteCage where
  toFun p := ⟨(p.val.1, g p.val.2.1, p.val.2.2), mem_map (f := g)
    (fun y hy ↦ by simp only [g, min_def, max_def]; split_ifs <;> linarith)
    (fun y h0 h1 ↦ by simp only [g, min_def, max_def]; split_ifs <;> constructor <;> linarith)
    p.property⟩
  invFun p := ⟨(p.val.1, gInv p.val.2.1, p.val.2.2), mem_map (f := gInv)
    (fun y hy ↦ by simp only [gInv, min_def, max_def]; split_ifs <;> linarith)
    (fun y h0 h1 ↦ by simp only [gInv, min_def, max_def]; split_ifs <;> constructor <;> linarith)
    p.property⟩
  left_inv p := Subtype.ext (Prod.ext rfl (Prod.ext (gInv_g _) rfl))
  right_inv p := Subtype.ext (Prod.ext rfl (Prod.ext (g_gInv _) rfl))
  continuous_toFun := by unfold g; fun_prop
  continuous_invFun := by unfold gInv; fun_prop

/-- TBE-OP-5634 fails: sliding the initial parts of the segments `Aₙ` is a homeomorphism of the
cage other than the identity. -/
theorem disproved : ¬FrontierMined.PartialMatchInfiniteCageHasRigid := by
  intro h
  have hmem : ((1, 1 / 8, 0) : ℝ × ℝ × ℝ) ∈ cage :=
    mem_iUnion.2 ⟨0, Or.inl (Or.inl (mem_segA.2 ⟨by norm_num, by norm_num, by norm_num, rfl⟩))⟩
  have := congrArg (fun p : InfiniteCage ↦ p.val.2.1)
    (congrFun (congrArg DFunLike.coe (h.out slide)) ⟨_, hmem⟩)
  simp only [slide, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk, Homeomorph.refl_apply,
    id_eq, g] at this
  norm_num at this

end TopologyByExample.OpenProblems.Solutions.TbeOp5634

end
end _Consolidated_005

-- Source: TbeOp5635.lean
section _Consolidated_006

/-!
# TBE-OP-5635: the integer broom is not homogeneous

We disprove `FrontierMined.PartialMatchIntegerBroomHasHomogeneous`. The integer broom is the
open extension of its spokes, the added point (the origin) having the whole space as its only
neighbourhood. That point is fixed by every homeomorphism, so it cannot be moved to any other point
(the library's `HomeoGroups.openExtension_not_homogeneous`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5635

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5635 fails: the integer broom is not homogeneous. -/
theorem disproved : ¬FrontierMined.PartialMatchIntegerBroomHasHomogeneous :=
  HomeoGroups.openExtension_not_homogeneous

end TopologyByExample.OpenProblems.Solutions.TbeOp5635

end
end _Consolidated_006

-- Source: TbeOp5636.lean
section _Consolidated_007

/-!
# TBE-OP-5636: the integer broom does not have open homeomorphism orbits

We disprove `FrontierMined.PartialMatchIntegerBroomHasOpenOrbits`. The integer broom is the open
extension of its spokes, the added point (the origin) having the whole space as its only
neighbourhood. That point is fixed by every homeomorphism, so its orbit is a singleton, which is
not open (the library's `HomeoGroups.openExtension_not_openOrbits`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5636

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5636 fails: the integer broom does not have open homeomorphism orbits. -/
theorem disproved : ¬FrontierMined.PartialMatchIntegerBroomHasOpenOrbits :=
  HomeoGroups.openExtension_not_openOrbits

end TopologyByExample.OpenProblems.Solutions.TbeOp5636

end
end _Consolidated_007

-- Source: TbeOp5638.lean
section _Consolidated_008

/-!
# Covering dimension of the plane with the rational pairs removed

Split the space according as both coordinates are irrational or exactly one is rational.
The first subspace embeds in the product of two irrational lines. The second is a
countable union of relatively closed irrational lines, hence is also zero-dimensional.
The dimension addition theorem gives the bound one.

This file was written by Codex (OpenAI's AI model) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions
namespace IrrationalPlaneDimension

private abbrev Irr := {x : ℝ // Irrational x}

private theorem irr_zero : ZeroDimensionalSpace Irr := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s (h : IsClopen s) ↦ h.isOpen)
    fun x U hx ho ↦ ?_
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hW x.val hx
  obtain ⟨a, ha, hax⟩ := exists_rat_btwn (sub_lt_self x.val hε)
  obtain ⟨b, hxb, hb⟩ := exists_rat_btwn (lt_add_of_pos_right x.val hε)
  let V : Set Irr := Subtype.val ⁻¹' Ioo (a : ℝ) (b : ℝ)
  have hc : V = Subtype.val ⁻¹' Icc (a : ℝ) (b : ℝ) := by
    ext z
    change (_ < z.val ∧ z.val < _) ↔ (_ ≤ z.val ∧ z.val ≤ _)
    exact ⟨fun h ↦ ⟨h.1.le, h.2.le⟩, fun h ↦
      ⟨lt_of_le_of_ne h.1 (z.property.ne_rat a).symm,
       lt_of_le_of_ne h.2 (z.property.ne_rat b)⟩⟩
  refine ⟨V, ⟨hc ▸ isClosed_Icc.preimage continuous_subtypeVal,
    isOpen_Ioo.preimage continuous_subtypeVal⟩, ⟨hax, hxb⟩, ?_⟩
  intro z hz
  apply hball
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  change (a : ℝ) < z.val ∧ z.val < (b : ℝ) at hz
  constructor <;> linarith [hz.1, hz.2]

private abbrev X := IrrationalCoordinatePlane
private def both : Set X := {p | Irrational p.val.1 ∧ Irrational p.val.2}

private theorem both_zero : ZeroDimensionalSpace both := by
  have := irr_zero
  let f (x : both) : Irr × Irr := (⟨x.val.val.1, x.property.1⟩, ⟨x.val.val.2, x.property.2⟩)
  have h := (IsInducing.subtypeVal (t := irrationalCoordinateSet)).comp
    (IsInducing.subtypeVal (t := both))
  have hval := (IsInducing.subtypeVal (t := {x : ℝ | Irrational x})).prodMap
    (IsInducing.subtypeVal (t := {x : ℝ | Irrational x}))
  exact zeroDimensionalSpace_of_isInducing (f := f) (hval.of_comp_iff.mp h)

private def face (i : ℚ ⊕ ℚ) : Set (↥(bothᶜ)) :=
  match i with
  | .inl q => {p | p.val.val.1 = (q : ℝ)}
  | .inr q => {p | p.val.val.2 = (q : ℝ)}

private theorem face_closed (i : ℚ ⊕ ℚ) : IsClosed (face i) := by
  cases i <;> apply isClosed_eq _ continuous_const <;> fun_prop

private theorem face_zero (i : ℚ ⊕ ℚ) : ZeroDimensionalSpace (face i) := by
  have := irr_zero
  have he := (IsInducing.subtypeVal (t := irrationalCoordinateSet)).comp
    ((IsInducing.subtypeVal (t := bothᶜ)).comp (IsInducing.subtypeVal (t := face i)))
  cases i with
  | inl q =>
    let f (p : face (.inl q)) : Irr := ⟨p.val.val.val.2, by
      rcases p.val.val.property with h | h
      · exact False.elim (h.ne_rat q p.property)
      · exact h⟩
    let g (t : Irr) : ℝ × ℝ := ((q : ℝ), t.val)
    have hf : Continuous f := by fun_prop
    have hg : Continuous g := by fun_prop
    apply zeroDimensionalSpace_of_isInducing (f := f)
    apply IsInducing.of_comp hf hg
    convert he using 1
    funext p
    exact Prod.ext p.property.symm rfl
  | inr q =>
    let f (p : face (.inr q)) : Irr := ⟨p.val.val.val.1, by
      rcases p.val.val.property with h | h
      · exact h
      · exact False.elim (h.ne_rat q p.property)⟩
    let g (t : Irr) : ℝ × ℝ := (t.val, (q : ℝ))
    have hf : Continuous f := by fun_prop
    have hg : Continuous g := by fun_prop
    apply zeroDimensionalSpace_of_isInducing (f := f)
    apply IsInducing.of_comp hf hg
    convert he using 1
    funext p
    exact Prod.ext rfl p.property.symm

private theorem dimension : DimAtMostOneSpace X := by
  classical
  have := both_zero
  obtain ⟨e, he⟩ := exists_surjective_nat (ℚ ⊕ ℚ)
  have hcov : (⋃ n, face (e n)) = univ := by
    apply eq_univ_of_forall
    intro p
    have h : ¬ (Irrational p.val.val.1 ∧ Irrational p.val.val.2) := p.property
    by_cases a : Irrational p.val.val.1
    · obtain ⟨q,hq⟩ : p.val.val.2 ∈ range ((↑) : ℚ → ℝ) := not_not.mp (fun b ↦ h ⟨a,b⟩)
      obtain ⟨n, hn⟩ := he (.inr q)
      exact mem_iUnion.mpr ⟨n, hn ▸ hq.symm⟩
    · obtain ⟨q,hq⟩ : p.val.val.1 ∈ range ((↑) : ℚ → ℝ) := not_not.mp a
      obtain ⟨n, hn⟩ := he (.inl q)
      exact mem_iUnion.mpr ⟨n, hn ▸ hq.symm⟩
  have := PolishSpaces.zeroDimensionalSpace_of_countable_isClosed_union _
    (fun n ↦ face_closed (e n))
    hcov (fun n ↦ face_zero (e n))
  exact PolishSpaces.dimAtMostOne_of_union_two_zeroDimensional both bothᶜ (union_compl_self _)

end IrrationalPlaneDimension

/-- The irrational-coordinate plane has covering dimension at most one. -/
public theorem TbeOp5638.proved :
    FrontierMined.PartialMatchIrrationalCoordinatePlaneHasDimAtMostOne :=
  IrrationalPlaneDimension.dimension

/-- In particular the irrational-coordinate plane is finite dimensional. -/
public theorem TbeOp5639.proved :
    FrontierMined.PartialMatchIrrationalCoordinatePlaneHasFiniteDimensional :=
  ⟨1, TbeOp5638.proved.out⟩

end TopologyByExample.OpenProblems.Solutions

end _Consolidated_008

-- Source: TbeOp5616.lean
section _Consolidated_009

/-!
# TBE-OP-5616: the half-disc topology is not strongly 2-homogeneous

We prove `¬ FrontierMined.PartialMatchHalfDiscHasStrongly2Homogeneous`. Call a point `p`
*regular* if every neighbourhood of `p` contains the closure of some neighbourhood of `p`; an
autohomeomorphism sends regular points to regular points. A point `(0, 1)` of the open upper
half-plane is regular, since its neighbourhoods are the Euclidean ones. The point `(0, 0)` is not:
the closure of each basic neighbourhood `{(0, 0)} ∪ D`, `D` an open half-disc of radius `r`,
contains the points `(a, 0)` with `|a| < r`, so it does not lie in the open neighbourhood
`{(0, 0)} ∪ D₁`, `D₁` the open half-disc of radius `1`. So no autohomeomorphism sends `(0, 1)` to
`(0, 0)`. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5616

open Set Filter Topology TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.PointInvariantHomogeneity

/-- A point is regular if every neighbourhood of it contains the closure of a neighbourhood. -/
def RegularAt {X : Type*} [TopologicalSpace X] (p : X) : Prop :=
  ∀ U ∈ 𝓝 p, ∃ V ∈ 𝓝 p, closure V ⊆ U

/-- Autohomeomorphisms preserve regular points. -/
theorem RegularAt.map {X : Type*} [TopologicalSpace X] {p : X} (hp : RegularAt p)
    (h : X ≃ₜ X) : RegularAt (h p) := by
  intro U hU
  obtain ⟨V, hV, hVU⟩ := hp (h ⁻¹' U) (h.continuous.continuousAt.preimage_mem_nhds hU)
  refine ⟨h '' V, h.isOpenMap.image_mem_nhds hV, ?_⟩
  rw [← h.image_closure]
  exact (image_mono hVU).trans (image_preimage_subset _ _)

/-- The point `(0, 1)` of the open upper half-plane is regular. -/
theorem regularAt_upper : RegularAt (HalfDisc.ofPlane (0, 1)) := by
  have hpos : 0 < (HalfDisc.ofPlane (0, 1)).toPlane.2 := by
    rw [HalfDisc.toPlane_ofPlane (by norm_num)]; norm_num
  intro U hU
  rw [HalfDisc.nhds_of_pos hpos] at hU ⊢
  obtain ⟨t, ht, htU⟩ := mem_comap.1 hU
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 ht
  refine ⟨HalfDisc.toPlane ⁻¹' Metric.ball _ (ε / 2),
    preimage_mem_comap (Metric.ball_mem_nhds _ (half_pos hε)), ?_⟩
  refine (closure_minimal (preimage_mono Metric.ball_subset_closedBall)
    (Metric.isClosed_closedBall.preimage HalfDisc.continuous_toPlane)).trans ?_
  exact (preimage_mono ((Metric.closedBall_subset_ball (half_lt_self hε)).trans hball)).trans htU

/-- The point `(0, 0)` of the `x`-axis is not regular. -/
theorem not_regularAt_axisPt : ¬RegularAt (HalfDisc.axisPt 0) := by
  intro h
  obtain ⟨V, hV, hVU⟩ := h _ ((HalfDisc.isOpen_insert_disc 0 one_pos).mem_nhds
    (mem_insert (HalfDisc.axisPt 0) (HalfDisc.disc 0 1)))
  obtain ⟨r, hr, hrV⟩ := (HalfDisc.hasBasis_nhds_axisPt 0).mem_iff.1 hV
  set a := min (r / 2) (1 / 2)
  have ha : 0 < a := lt_min (half_pos hr) one_half_pos
  have har : |a - 0| < r := by
    rw [sub_zero, abs_of_pos ha]; linarith [min_le_left (r / 2) (1 / 2)]
  obtain ⟨s, -, hsub⟩ := HalfDisc.insert_disc_subset_closure har
  rcases hVU (closure_mono hrV (hsub (mem_insert _ _))) with h | h
  · have := congrArg (fun p ↦ p.toPlane.1) h
    simp only [HalfDisc.toPlane_axisPt] at this
    exact ha.ne' this
  · exact HalfDisc.notMem_disc_of_mem_axis (by simp [HalfDisc.axis]) h

/-- TBE-OP-5616 fails: the half-disc topology is not strongly 2-homogeneous, because no
autohomeomorphism sends the regular point `(0, 1)` to the non-regular point `(0, 0)`. -/
theorem disproved : ¬FrontierMined.PartialMatchHalfDiscHasStrongly2Homogeneous := by
  have hne : ∀ h : HalfDisc ≃ₜ HalfDisc, h (HalfDisc.ofPlane (0, 1)) ≠ HalfDisc.axisPt 0 :=
    fun h hh ↦ not_regularAt_axisPt (hh ▸ regularAt_upper.map h)
  refine not_stronglyTwoHomogeneousSpace_of_forall_ne ?_ hne
  intro heq
  exact hne (Homeomorph.refl _) heq

end TopologyByExample.OpenProblems.Solutions.TbeOp5616

end
end _Consolidated_009

-- Source: TbeOp5637.lean
section _Consolidated_010

/-!
# Interchanging two points of the plane with rational pairs removed

A rational linear shear gives the two points distinct irrational first coordinates.
Two more shears, each preserving the rational grid, take them to opposite points on
the vertical axis. Conjugating central reflection interchanges the original points.

OpenAI Codex (GPT-6) wrote this formalization under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.IrrationalPlaneSymmetry

private def bad (p : ℝ × ℝ) : Set ℚ := {k | ¬ Irrational (p.1 + (k : ℝ) * p.2)}

private theorem bad_finite (p : IrrationalCoordinatePlane) : (bad p).Finite := by
  apply Set.Subsingleton.finite
  intro k hk l hl
  by_contra hkl
  obtain ⟨s, hs⟩ := exists_rat_of_not_irrational hk
  obtain ⟨t, ht⟩ := exists_rat_of_not_irrational hl
  have hne : (k : ℝ) - l ≠ 0 := sub_ne_zero.mpr (by exact_mod_cast hkl)
  let b := (s - t) / (k - l)
  have hb : p.val.2 = (b : ℝ) := by
    dsimp [b]
    push_cast
    apply (eq_div_iff hne).mpr
    linarith
  have ha : p.val.1 = ((s - k * b : ℚ) : ℝ) := by
    push_cast
    rw [← hb]
    linarith
  rcases p.property with hx | hy
  · exact hx ⟨_,ha.symm⟩
  · exact hy ⟨_,hb.symm⟩

private theorem choose_slope (p q : IrrationalCoordinatePlane) (hne : p ≠ q) :
    ∃ k : ℚ, Irrational (p.val.1 + k * p.val.2) ∧ Irrational (q.val.1 + k * q.val.2) ∧
      p.val.1 + k * p.val.2 ≠ q.val.1 + k * q.val.2 := by
  let ties : Set ℚ := {k | p.val.1 + k * p.val.2 = q.val.1 + k * q.val.2}
  have ht : ties.Subsingleton := by
    intro k hk l hl
    by_contra hkl
    change p.val.1 + k * p.val.2 = q.val.1 + k * q.val.2 at hk
    change p.val.1 + l * p.val.2 = q.val.1 + l * q.val.2 at hl
    have prod : ((k:ℝ)-l)*(p.val.2-q.val.2) = 0 := by linarith
    have hb := sub_eq_zero.mp ((mul_eq_zero.mp prod).resolve_left
      (sub_ne_zero.mpr (by exact_mod_cast hkl)))
    exact hne (Subtype.ext (Prod.ext (by rw [hb] at hk; linarith) hb))
  obtain ⟨k,hk⟩ := (((bad_finite p).union (bad_finite q)).union ht.finite).exists_notMem
  exact ⟨k,not_not.mp (fun h ↦ hk (.inl (.inl h))),
    not_not.mp (fun h ↦ hk (.inl (.inr h))),fun h ↦ hk (.inr h)⟩

private noncomputable def horizontal (f : ℝ → ℝ) (hf : Continuous f)
    (hr : ∀ q : ℚ, ∃ r : ℚ, f q = r) :
    IrrationalCoordinatePlane ≃ₜ IrrationalCoordinatePlane := by
  let H : ℝ × ℝ ≃ₜ ℝ × ℝ :=
    { toFun := fun p ↦ (p.1 + f p.2, p.2)
      invFun := fun p ↦ (p.1 - f p.2, p.2)
      left_inv := fun _ ↦ by simp
      right_inv := fun _ ↦ by simp
      continuous_toFun := (continuous_fst.add (hf.comp continuous_snd)).prodMk continuous_snd
      continuous_invFun := (continuous_fst.sub (hf.comp continuous_snd)).prodMk continuous_snd }
  apply H.subtype
  rintro ⟨x, y⟩
  change (Irrational x ∨ Irrational y) ↔ (Irrational (x + f y) ∨ Irrational y)
  by_cases hy : Irrational y
  · simp [hy]
  obtain ⟨q,rfl⟩ := exists_rat_of_not_irrational hy
  obtain ⟨r,hr⟩ := hr q
  simp [hr]

private noncomputable def swapAxes : IrrationalCoordinatePlane ≃ₜ IrrationalCoordinatePlane :=
  (Homeomorph.prodComm ℝ ℝ).subtype fun _ ↦ or_comm

private noncomputable def reflect : IrrationalCoordinatePlane ≃ₜ IrrationalCoordinatePlane :=
  ((Homeomorph.neg ℝ).prodCongr (Homeomorph.neg ℝ)).subtype
    fun p ↦ by change _ ↔ Irrational (-p.1) ∨ Irrational (-p.2); simp [irrationalCoordinateSet]

private theorem swap_distinct
    (p q : IrrationalCoordinatePlane) (hpq : p ≠ q) :
    ∃ h : IrrationalCoordinatePlane ≃ₜ IrrationalCoordinatePlane, h p = q ∧ h q = p := by
  obtain ⟨k, hp, hq, hne⟩ := choose_slope p q hpq
  let h₀ := horizontal (fun y ↦ (k : ℝ) * y) (continuous_const.mul continuous_id)
    (fun t ↦ ⟨k*t, (Rat.cast_mul ..).symm⟩)
  let a := (h₀ p).val.1
  let b := (h₀ q).val.1
  let c := Real.sqrt 2
  have hc : Irrational c := irrational_sqrt_two
  have hnc : c ≠ -c := by dsimp [c]; have := Real.sqrt_pos.mpr (by norm_num : (0:ℝ)<2); linarith
  obtain ⟨f,hf,hr,fa,fb⟩ := RationalInterpolation.exists_pair hp hq hne (c-p.val.2) (-c-q.val.2)
  change f a = _ at fa
  change f b = _ at fb
  obtain ⟨g,hg,hs,gc,gn⟩ := RationalInterpolation.exists_pair hc hc.neg hnc (-a) (-b)
  let H := ((h₀.trans swapAxes).trans (horizontal f hf hr)).trans
    (swapAxes.trans (horizontal g hg hs))
  have hHp : (H p).val = (0,c) := by
    change (a + g (p.val.2 + f a),p.val.2 + f a) = _
    rw [fa,add_sub_cancel, gc,add_neg_cancel]
  have hHq : (H q).val = (0,-c) := by
    change (b + g (q.val.2 + f b),q.val.2 + f b) = _
    rw [fb,add_sub_cancel, gn,add_neg_cancel]
  refine ⟨(H.trans reflect).trans H.symm, ?_, ?_⟩
  · apply H.injective
    simp only [Homeomorph.trans_apply, Homeomorph.apply_symm_apply]
    apply Subtype.ext
    change (-((H p).val.1),-((H p).val.2)) = (H q).val
    simp [hHp,hHq]
  · apply H.injective
    simp only [Homeomorph.trans_apply, Homeomorph.apply_symm_apply]
    apply Subtype.ext
    change (-((H q).val.1),-((H q).val.2)) = (H p).val
    simp [hHp,hHq]

/-- Any two points of the plane outside the rational grid can be interchanged. -/
theorem bihomogeneous : FrontierMined.PartialMatchIrrationalCoordinatePlaneHasBihomogeneous := by
  constructor
  intro p q
  by_cases heq : p = q
  · subst q
    exact ⟨Homeomorph.refl _, rfl, rfl⟩
  exact swap_distinct p q heq

/-- The homeomorphism group acts transitively on the complement of the rational grid. -/
theorem homogeneous : FrontierMined.PartialMatchIrrationalCoordinatePlaneHasHomogeneous := by
  have : BihomogeneousSpace IrrationalCoordinatePlane := bihomogeneous
  exact PolishSpaces.bihomogeneous_homogeneous

end TopologyByExample.OpenProblems.Solutions.IrrationalPlaneSymmetry

end
end _Consolidated_010

-- Source: TbeOp5618.lean
section _Consolidated_011

/-!
# TBE-OP-5618: Helly space modulo the double arrow is locally connected

We prove `FrontierMined.PartialMatchHellyModDoubleArrowHasLocallyConnected`.
Helly space is locally arc connected (it is a convex subset of the locally convex space of real
functions on `[0, 1]`), and the space is its quotient by the closed embedded double arrow.
Quotients of locally path connected spaces are locally path connected, and locally path connected
spaces are locally connected. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5618

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5618 holds: Helly space modulo the double arrow is locally connected. -/
theorem proved : FrontierMined.PartialMatchHellyModDoubleArrowHasLocallyConnected := by
  have := Sweep29CHelly.locallyPathConnectedSpace
  unfold FrontierMined.PartialMatchHellyModDoubleArrowHasLocallyConnected
  infer_instance

end TopologyByExample.OpenProblems.Solutions.TbeOp5618

end
end _Consolidated_011

-- Source: TbeOp5619.lean
section _Consolidated_012

/-!
# TBE-OP-5619: Helly space modulo the double arrow is locally path connected

We prove `FrontierMined.PartialMatchHellyModDoubleArrowHasLocallyPathConnected`.
Helly space is locally arc connected (it is a convex subset of the locally convex space of real
functions on `[0, 1]`), and the space is its quotient by the closed embedded double arrow.
Quotients of locally path connected spaces are locally path connected, and locally path connected
spaces are locally connected. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5619

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5619 holds: Helly space modulo the double arrow is locally path connected. -/
theorem proved : FrontierMined.PartialMatchHellyModDoubleArrowHasLocallyPathConnected := by
  have := Sweep29CHelly.locallyPathConnectedSpace
  unfold FrontierMined.PartialMatchHellyModDoubleArrowHasLocallyPathConnected
  infer_instance

end TopologyByExample.OpenProblems.Solutions.TbeOp5619

end
end _Consolidated_012

-- Source: TbeOp5631.lean
section _Consolidated_013

/-!
# TBE-OP-5631: the Hilbert cube is strongly 2-homogeneous

We prove `FrontierMined.PartialMatchHilbertCubeHasStrongly2Homogeneous`: any ordered pair of
distinct points of the Hilbert cube `ℕ → unitInterval` can be carried to any other by a
homeomorphism.

The Hilbert cube is locally bumpable: each point can be moved to every point of a small
neighbourhood by homeomorphisms supported in any prescribed neighbourhood
(`Sweep29HHilbertCube.hilbertCube_localBump`). It is connected and Hausdorff, and removing a
point leaves it connected (`Sweep29HHilbertCube.hilbertCube_isPreconnected_compl_singleton`).
Then the homeomorphisms supported in a connected open set act transitively on it, so one moves
the first point into place and then the second point by a homeomorphism supported in the
complement of the first (`Sweep29HTwoHomogeneous.stronglyTwoHomogeneous_of_localBump`). The
result is classical; these are standard arguments, not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5631

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5631 holds: the Hilbert cube is strongly 2-homogeneous. -/
theorem proved : FrontierMined.PartialMatchHilbertCubeHasStrongly2Homogeneous :=
  Sweep29HTwoHomogeneous.stronglyTwoHomogeneous_of_localBump
    Sweep29HHilbertCube.hilbertCube_localBump
    Sweep29HHilbertCube.hilbertCube_isPreconnected_compl_singleton

end TopologyByExample.OpenProblems.Solutions.TbeOp5631

end
end _Consolidated_013

-- Source: TbeOp5632.lean
section _Consolidated_014

/-!
# TBE-OP-5632: the Hilbert cube is strongly locally homogeneous

We prove `FrontierMined.PartialMatchHilbertCubeHasStronglyLocallyHomogeneous`: every point of the
Hilbert cube `ℕ → unitInterval` has arbitrarily small open neighbourhoods `U` such that any point
of `U` can be carried to any other by a homeomorphism fixing every point outside `U`.

The Hilbert cube is locally bumpable: each point can be moved to every point of a small
neighbourhood by homeomorphisms supported in any prescribed neighbourhood
(`Sweep29HHilbertCube.hilbertCube_localBump`). It is locally connected, and in a connected open
set the homeomorphisms supported in that set act transitively on it, because their orbits are
open (`Sweep29HTwoHomogeneous.stronglyLocallyHomogeneous_of_localBump`). The result is classical;
these are standard arguments, not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5632

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5632 holds: the Hilbert cube is strongly locally homogeneous. -/
theorem proved : FrontierMined.PartialMatchHilbertCubeHasStronglyLocallyHomogeneous :=
  have : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
  Sweep29HTwoHomogeneous.stronglyLocallyHomogeneous_of_localBump
    Sweep29HHilbertCube.hilbertCube_localBump

end TopologyByExample.OpenProblems.Solutions.TbeOp5632

end
end _Consolidated_014

-- Source: TbeOp5620.lean
section _Consolidated_015

/-!
# TBE-OP-5620: Hewitt's condensed Bernstein TPD corkscrew is not countably compact

Choosing one ordinary point per natural-numbered corkscrew index gives an infinite subset of
`HewittBernsteinTPD.Space` all of whose subsets are closed by
`HewittBernsteinTPD.isClosed_of_injOn_index`. Hence the space is not countably compact. This is a
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5620

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5620: `HewittBernsteinTPD.Space` is not countably compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchHewittBernsteinTpdHasCountablyCompact := by
  intro h
  have : CountablyCompactSpace HewittBernsteinTPD.Space := h
  let f (n : ℕ) : HewittBernsteinTPD.Space := ⟨⟨(n : ℝ), 0, BernsteinTPDCorkscrew.axis 0⟩⟩
  have hfinj : Function.Injective f := fun m n heq ↦ by
    have h1 := congrArg (fun x : HewittBernsteinTPD.Space ↦ x.toPoint.index) heq
    dsimp only [f] at h1
    exact_mod_cast h1
  have hfin : (range f).Finite := by
    refine finite_of_forall_isClosed fun T hT ↦ ?_
    refine HewittBernsteinTPD.isClosed_of_injOn_index ?_
    intro x hx y hy hidx
    obtain ⟨m, rfl⟩ := hT hx
    obtain ⟨n, rfl⟩ := hT hy
    dsimp only [f] at hidx
    have hmn : m = n := by exact_mod_cast hidx
    rw [hmn]
  exact Set.infinite_range_of_injective hfinj hfin

end TopologyByExample.OpenProblems.Solutions.TbeOp5620

end
end _Consolidated_015

-- Source: TbeOp5622.lean
section _Consolidated_016

/-!
# TBE-OP-5622: Hewitt's condensed connected long-plank corkscrew is not countably compact

Choosing one ordinary point per natural-numbered corkscrew index gives an infinite subset of
`HewittCondensedLongPlank.Space` all of whose subsets are closed by
`HewittCondensedLongPlank.isClosed_of_injOn_index`. Hence the space is not countably compact. This
is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5622

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BCompactness

/-- TBE-OP-5622: `HewittCondensedLongPlank.Space` is not countably compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchHewittCondensedLongPlankHasCountablyCompact := by
  intro h
  have : CountablyCompactSpace HewittCondensedLongPlank.Space := h
  let p : ConnectedLongPlankCorkscrew.Plank := ConnectedLongPlankCorkscrew.finitePoint (⊥, 0)
  let f (n : ℕ) : HewittCondensedLongPlank.Space := ⟨⟨(n : ℝ), 0, p⟩⟩
  have hfinj : Function.Injective f := fun m n heq ↦ by
    have h1 := congrArg (fun x : HewittCondensedLongPlank.Space ↦ x.toPoint.index) heq
    dsimp only [f] at h1
    exact_mod_cast h1
  have hfin : (range f).Finite := by
    refine finite_of_forall_isClosed fun T hT ↦ ?_
    refine HewittCondensedLongPlank.isClosed_of_injOn_index ?_
    intro x hx y hy hidx
    obtain ⟨m, rfl⟩ := hT hx
    obtain ⟨n, rfl⟩ := hT hy
    dsimp only [f] at hidx
    have hmn : m = n := by exact_mod_cast hidx
    rw [hmn]
  exact Set.infinite_range_of_injective hfinj hfin

end TopologyByExample.OpenProblems.Solutions.TbeOp5622

end
end _Consolidated_016

-- Source: TbeOp5623.lean
section _Consolidated_017

/-!
# TBE-OP-5623: Hewitt condensation of Rudin's arc space is not separable

`HewittCondensedRudinArc` is `HewittBaseCondensation RudinArcSpace`. Any countable subset touches
only countably many corkscrew copies even after closing under anchor indices, leaving a nonempty
open set of untouched corkscrew copies disjoint from it. This is a short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5623

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

/-- TBE-OP-5623: `HewittCondensedRudinArc` is not separable. -/
theorem disproved : ¬ FrontierMined.PartialMatchHewittCondensedRudinArcHasSeparable :=
  hewittBaseCondensation_not_separableSpace _

end TopologyByExample.OpenProblems.Solutions.TbeOp5623

end
end _Consolidated_017

-- Source: TbeOp5624.lean
section _Consolidated_018

/-!
# TBE-OP-5624: Hewitt star indiscrete loop is not sequentially compact

`HewittStarIndiscreteLoop.proj` maps continuously and surjectively onto
`HewittStarIndiscreteLoop.BaseSpace`, which is a `HewittBaseCondensation.Condensed` space and
therefore not countably compact (having an infinite closed discrete set with one ordinary point
per real-indexed corkscrew copy). Hence `HewittStarIndiscreteLoop` is not countably compact and
thus not sequentially compact. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5624

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

/-- TBE-OP-5624: `HewittStarIndiscreteLoop` is not sequentially compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchHewittStarIndiscreteLoopHasSequentiallyCompact := by
  intro h
  have : SeqCompactSpace HewittStarIndiscreteLoop := h
  have : CountablyCompactSpace HewittStarIndiscreteLoop.BaseSpace := by
    refine ⟨?_⟩
    rw [← HewittStarIndiscreteLoop.proj_surjective.range_eq, ← Set.image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image
      HewittStarIndiscreteLoop.continuous_proj
  exact hewittBaseCondensation_not_countablyCompactSpace _ this

end TopologyByExample.OpenProblems.Solutions.TbeOp5624

end
end _Consolidated_018

-- Source: TbeOp5625.lean
section _Consolidated_019

/-!
# TBE-OP-5625: Hewitt star indiscrete tail is not sequentially compact

`HewittStarIndiscreteTail.proj` maps continuously and surjectively onto
`HewittStarIndiscreteTail.BaseSpace`, which is a `HewittBaseCondensation.Condensed` space and
therefore not countably compact. Hence `HewittStarIndiscreteTail` is not countably compact and thus
not sequentially compact. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5625

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

/-- TBE-OP-5625: `HewittStarIndiscreteTail` is not sequentially compact. -/
theorem disproved : ¬ FrontierMined.PartialMatchHewittStarIndiscreteTailHasSequentiallyCompact := by
  intro h
  have : SeqCompactSpace HewittStarIndiscreteTail := h
  have : CountablyCompactSpace HewittStarIndiscreteTail.BaseSpace := by
    refine ⟨?_⟩
    rw [← HewittStarIndiscreteTail.proj_surjective.range_eq, ← Set.image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image
      HewittStarIndiscreteTail.continuous_proj
  exact hewittBaseCondensation_not_countablyCompactSpace _ this

end TopologyByExample.OpenProblems.Solutions.TbeOp5625

end
end _Consolidated_019

-- Source: TbeOp5626.lean
section _Consolidated_020

/-!
# TBE-OP-5626: Hewitt TPD condensation over Rudin's Bernstein space is not separable

`HewittTPDRudinBernstein.Space` is `HewittTPDCondensation RudinBernsteinSpace`. Closing any
countable subset under corkscrew anchor indices leaves a nonempty open set of untouched corkscrew
copies disjoint from it, so the space is not separable. This is a short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5626

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

/-- TBE-OP-5626: `HewittTPDRudinBernstein.Space` is not separable. -/
theorem disproved : ¬ FrontierMined.PartialMatchHewittTpdRudinBernsteinHasSeparable :=
  hewittTPDCondensation_not_separableSpace _

end TopologyByExample.OpenProblems.Solutions.TbeOp5626

end
end _Consolidated_020
