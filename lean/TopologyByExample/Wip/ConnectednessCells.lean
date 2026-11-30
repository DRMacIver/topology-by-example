/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.NonUrysohn
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Wip.ConnectednessCellsGeneral
public import TopologyByExample.Wip.ConnectednessProduct
public import TopologyByExample.Wip.FranklinRajagopalanInitial
public import TopologyByExample.Wip.LeftRay
public import TopologyByExample.Wip.LexicographicSquarePaths

/-!
# The connectedness properties of the spaces in the library: the facts proved directly

For each space of the library, the values of the seven connectedness properties (connected, path
connected, locally connected, locally path connected, totally disconnected, totally separated,
zero-dimensional) follow from the implications between them, the transfers along the operators,
and a few facts about the space itself. This file proves those facts that are not already in the
library.

* Discrete `ℕ` and discrete `ℝ` are not connected (they are nontrivial and totally disconnected).
* The Sorgenfrey line is zero-dimensional: the half-open intervals `[a, b)` are clopen and form a
  base.
* The first uncountable ordinal `ω₁` is totally separated, as every well order is, and hence
  zero-dimensional, being Hausdorff and locally compact.
* The initial part of the Franklin–Rajagopalan space is zero-dimensional, being an open subspace
  of a zero-dimensional space.
* The countable non-Urysohn space is totally disconnected: its isolated points are clopen, and a
  set containing two points that are not isolated splits into two open pieces.
* The cofinite topology on `ℕ` is locally connected, since any two nonempty open sets meet.
* The Sierpiński space and the left ray topology on `ω₁` each have a point whose closure is the
  whole space, so they are path connected and locally path connected.
* The K-topology on `ℝ` is connected, not path connected and not locally connected. It agrees with
  the usual topology away from `0`, so `(-∞, 0)` and `(0, ∞)` are connected, and `0` lies in the
  closure of both. A path from `0` to `1` would have a compact image containing all of the closed
  discrete set `K = {1 / n}`, which is infinite. A connected neighbourhood of `0` missing `K`
  would contain some positive point `p` and hence, being connected, the point `1 / n < p` of `K`.
* The lexicographic square is not path connected (restating, for the empty-tolerant notion, the
  result that its path components are its vertical fibres).

## Main statements

* `TopologyByExample.DiscreteNat.not_preconnectedSpace`,
  `TopologyByExample.DiscreteReals.not_preconnectedSpace`.
* `TopologyByExample.SorgenfreyLine.instZeroDimensionalSpace`.
* `TopologyByExample.OmegaOne.instTotallySeparatedSpace`,
  `TopologyByExample.OmegaOne.instZeroDimensionalSpace`.
* `TopologyByExample.FranklinRajagopalanInitial.instZeroDimensionalSpace`.
* `TopologyByExample.NonUrysohn.instTotallyDisconnectedSpace`.
* `TopologyByExample.CofiniteNat.locallyConnectedSpace`.
* `TopologyByExample.Sierpinski.pathPreconnectedSpace`,
  `TopologyByExample.Sierpinski.locallyPathConnectedSpace`.
* `TopologyByExample.LeftRay.instPathPreconnectedSpace`,
  `TopologyByExample.LeftRay.instLocallyPathConnectedSpace`.
* `TopologyByExample.KTopology.preconnectedSpace`,
  `TopologyByExample.KTopology.not_pathPreconnectedSpace`,
  `TopologyByExample.KTopology.not_locallyConnectedSpace`.
* `TopologyByExample.LexicographicSquare.not_pathPreconnectedSpace`.

## Tags

connected, path connected, locally connected, totally disconnected, zero-dimensional,
K-topology, Sorgenfrey line, cofinite topology, Sierpiński space

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-! ### Discrete spaces -/

namespace DiscreteNat

/-- The discrete space `ℕ` is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace ℕ := not_preconnectedSpace_of_nontrivial

end DiscreteNat

namespace DiscreteReals

/-- The discrete space `ℝ` is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace (WithDiscreteTopology ℝ) :=
  not_preconnectedSpace_of_nontrivial

end DiscreteReals

/-! ### The Sorgenfrey line -/

namespace SorgenfreyLine

open scoped SorgenfreyLine

/-- The Sorgenfrey line is zero-dimensional: the clopen intervals `[a, b)` with `a < b` form a
neighbourhood base at `a`. -/
instance instZeroDimensionalSpace : ZeroDimensionalSpace ℝₗ :=
  zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.2 fun x ↦
    (nhds_basis_Ico x).to_hasBasis'
      (fun y hy ↦ ⟨Ico x y, ⟨isClopen_Ico x y, left_mem_Ico.2 hy⟩, subset_rfl⟩)
      fun _ hs ↦ hs.1.isOpen.mem_nhds hs.2

end SorgenfreyLine

/-! ### The first uncountable ordinal -/

namespace OmegaOne

/-- `ω₁` is totally separated, as every well order is. -/
instance instTotallySeparatedSpace : TotallySeparatedSpace OmegaOne :=
  totallySeparatedSpace_of_wellFoundedLT

/-- `ω₁` is zero-dimensional: it is totally disconnected, Hausdorff and locally compact. -/
instance instZeroDimensionalSpace : ZeroDimensionalSpace OmegaOne := inferInstance

end OmegaOne

/-! ### The initial part of the Franklin–Rajagopalan space -/

namespace FranklinRajagopalanInitial

/-- The initial part of the Franklin–Rajagopalan space is zero-dimensional: it is a subspace of
the zero-dimensional Franklin–Rajagopalan space. -/
instance instZeroDimensionalSpace : ZeroDimensionalSpace FranklinRajagopalanInitial :=
  zeroDimensionalSpace_of_isInducing isOpenEmbedding_val.isInducing

end FranklinRajagopalanInitial

/-! ### The countable non-Urysohn space -/

namespace NonUrysohn

/-- A set containing every isolated point is open. -/
theorem isOpen_of_forall_iso_mem {U : Set NonUrysohn} (h : ∀ i n m, iso i n m ∈ U) : IsOpen U :=
  isOpen_iff.2 ⟨fun i _ ↦ .of_forall fun _ m ↦ h i _ m, fun _ _ ↦ .of_forall fun _ i ↦ h i _ _⟩

/-- The countable non-Urysohn space is totally disconnected. A preconnected set containing an
isolated point is that point, since the point is clopen. A preconnected set with no isolated
points and containing a point `x` lies in the union of the open sets `{x} ∪ I` and `{x}ᶜ`, where
`I` is the set of isolated points; it meets both only in points of `I`, so it is `{x}`. -/
instance instTotallyDisconnectedSpace : TotallyDisconnectedSpace NonUrysohn := by
  refine (totallyDisconnectedSpace_iff _).2 fun t _ ht x hx y hy ↦ ?_
  by_cases hiso : ∃ i n m, iso i n m ∈ t
  · obtain ⟨i, n, m, h⟩ := hiso
    have hsub := ht.subset_isClopen ⟨isClosed_singleton_iso i n m, isOpen_singleton_iso i n m⟩
      ⟨_, h, rfl⟩
    exact (hsub hx).trans (hsub hy).symm
  · simp only [not_exists] at hiso
    by_contra hxy
    obtain ⟨z, hzt, hz₁, hz₂⟩ := ht (insert x (range fun p : Bool × ℕ × ℕ ↦ iso p.1 p.2.1 p.2.2))
      {x}ᶜ (isOpen_of_forall_iso_mem fun i n m ↦ .inr ⟨(i, n, m), rfl⟩)
      (isOpen_of_forall_iso_mem fun i n m h ↦ hiso i n m (h ▸ hx)) (fun z _ ↦ by
        by_cases h : z = x
        · exact .inl (.inl h)
        · exact .inr h) ⟨x, hx, mem_insert _ _⟩ ⟨y, hy, Ne.symm hxy⟩
    rcases hz₁ with rfl | ⟨p, rfl⟩
    · exact hz₂ rfl
    · exact hiso _ _ _ hzt

end NonUrysohn

/-! ### The cofinite topology on `ℕ` -/

namespace CofiniteNat

/-- The cofinite topology on `ℕ` is locally connected: any two nonempty open sets meet, so every
open set is connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace (CofiniteTopology ℕ) :=
  locallyConnectedSpace_of_preirreducibleSpace

end CofiniteNat

/-! ### Spaces with a point whose closure is everything -/

namespace Sierpinski

/-- Every point of the Sierpiński space `Prop` lies in the closure of `True`. -/
theorem true_specializes (p : Prop) : True ⤳ p := by
  rcases Classical.propComplete p with rfl | rfl
  · exact specializes_rfl
  · rw [specializes_iff_nhds, nhds_false]
    exact le_top

/-- The Sierpiński space is path connected. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace Prop :=
  pathPreconnectedSpace_of_forall_specializes True true_specializes

/-- The Sierpiński space is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace Prop :=
  locallyPathConnectedSpace_of_forall_specializes True true_specializes

end Sierpinski

namespace LeftRay

/-- The left ray topology on `ω₁` is path connected: every point lies in the closure of `0`. -/
instance instPathPreconnectedSpace : PathPreconnectedSpace LeftRay :=
  pathPreconnectedSpace_of_forall_specializes ⊥ fun _ ↦ specializes_iff.2 bot_le

/-- The left ray topology on `ω₁` is locally path connected: every point lies in the closure of
`0`. -/
instance instLocallyPathConnectedSpace : LocallyPathConnectedSpace LeftRay :=
  locallyPathConnectedSpace_of_forall_specializes ⊥ fun _ ↦ specializes_iff.2 bot_le

end LeftRay

/-! ### The K-topology -/

namespace KTopology

/-- The point `0` of the K-topology is not in `K`. -/
theorem toReal_symm_zero_notMem : toReal (toReal.symm 0) ∉ kSet := by
  simpa using zero_notMem_kSet

/-- Every neighbourhood of `0` in the K-topology contains a positive point. -/
theorem exists_pos_mem_of_mem_nhds {V : Set KTopology} (hV : V ∈ 𝓝 (toReal.symm 0)) :
    ∃ p : ℝ, 0 < p ∧ p ∉ kSet ∧ toReal.symm p ∈ V := by
  obtain ⟨ε, hε, hεV⟩ := (nhds_basis_of_notMem toReal_symm_zero_notMem).mem_iff.1 hV
  obtain ⟨p, ⟨hp0, hpε⟩, hpK⟩ := (countable_kSet.dense_compl ℝ).inter_open_nonempty
    (Ioo 0 ε) isOpen_Ioo (nonempty_Ioo.2 hε)
  refine ⟨p, hp0, hpK, hεV ?_⟩
  simp only [mem_preimage, Equiv.apply_symm_apply]
  exact ⟨⟨by linarith, by linarith⟩, hpK⟩

/-- The K-topology is connected. The sets `(-∞, 0)` and `(0, ∞)` are connected, the K-topology
agreeing with the usual one away from `0`, and `0` lies in the closure of each. -/
theorem preconnectedSpace : PreconnectedSpace KTopology := by
  have hcont (s : Set ℝ) (hs : (0 : ℝ) ∉ s) : ContinuousOn toReal.symm s := fun x hx ↦
    (continuousAt_toReal_symm fun h ↦ hs (h ▸ hx)).continuousWithinAt
  have hpos : IsPreconnected (toReal.symm '' Ioi 0) :=
    isPreconnected_Ioi.image _ (hcont _ fun h ↦ lt_irrefl _ h)
  have hneg : IsPreconnected (toReal.symm '' Iio 0) :=
    isPreconnected_Iio.image _ (hcont _ fun h ↦ lt_irrefl _ h)
  have hpos' : toReal.symm 0 ∈ closure (toReal.symm '' Ioi 0) :=
    mem_closure_iff_nhds.2 fun V hV ↦ by
      obtain ⟨p, hp, -, hpV⟩ := exists_pos_mem_of_mem_nhds hV
      exact ⟨_, hpV, p, hp, rfl⟩
  have hneg' : toReal.symm 0 ∈ closure (toReal.symm '' Iio 0) := by
    refine (mem_closure_iff_nhds_basis (nhds_basis_of_notMem toReal_symm_zero_notMem)).2
      fun ε hε ↦ ⟨toReal.symm (-(ε / 2)), ⟨-(ε / 2), by simp only [mem_Iio]; linarith, rfl⟩, ?_⟩
    simp only [mem_preimage, Equiv.apply_symm_apply, Set.mem_sdiff]
    refine ⟨⟨by linarith, by linarith⟩, fun ⟨n, hn⟩ ↦ ?_⟩
    have : (0 : ℝ) < ((n : ℝ) + 1)⁻¹ := inv_pos.2 n.cast_add_one_pos
    linarith
  have h := (hneg.subset_closure (subset_insert _ _) (insert_subset hneg' subset_closure)).union
    (toReal.symm 0) (mem_insert _ _) (mem_insert _ _)
    (hpos.subset_closure (subset_insert _ _) (insert_subset hpos' subset_closure))
  refine ⟨?_⟩
  convert h using 1
  refine (eq_univ_of_forall fun x ↦ ?_).symm
  rcases lt_trichotomy (toReal x) 0 with hx | hx | hx
  · exact .inl (.inr ⟨toReal x, hx, by simp⟩)
  · exact .inl (.inl (by rw [← hx]; simp))
  · exact .inr (.inr ⟨toReal x, hx, by simp⟩)

/-- The set `K` is infinite. -/
theorem infinite_kSet : kSet.Infinite :=
  infinite_range_of_injective fun m n h ↦ by simpa using h

/-- `K` is a discrete subset of the K-topology. -/
theorem isDiscrete_kSet : IsDiscrete (toReal ⁻¹' kSet) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun y hy ↦ ?_
  obtain ⟨W, hW, hWo, hyW⟩ := eventually_nhds_iff.1 (eventually_mem_kSet_imp_eq hy)
  refine ⟨toReal ⁻¹' W, isOpen_preimage_toReal hWo, ?_⟩
  ext z
  simp only [mem_inter_iff, mem_preimage, mem_singleton_iff]
  refine ⟨fun hz ↦ toReal.injective (hW _ hz.1 hz.2), ?_⟩
  rintro rfl
  exact ⟨hyW, hy⟩

/-- The K-topology is not path connected: no path joins `0` to `1`. The image of such a path
would be compact and, by the intermediate value theorem, contain all of the closed set `K`, which
is infinite and discrete. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace KTopology := fun h ↦ by
  obtain ⟨γ⟩ := h.joined (toReal.symm 0) (toReal.symm 1)
  have hIcc : Icc (0 : ℝ) 1 ⊆ range (toReal ∘ γ) := by
    simpa using intermediate_value_univ 0 1 (continuous_toReal.comp γ.continuous)
  have hsub : toReal ⁻¹' kSet ⊆ range γ := fun x hx ↦ by
    obtain ⟨n, hn⟩ := hx
    have hn0 : (0 : ℝ) < ((n : ℝ) + 1)⁻¹ := inv_pos.2 n.cast_add_one_pos
    have hn1 : ((n : ℝ) + 1)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by simp)
    obtain ⟨t, ht⟩ := hIcc ⟨hn0.le, hn1⟩
    exact ⟨t, toReal.injective (ht.trans hn)⟩
  have hfin : (toReal ⁻¹' kSet).Finite :=
    (((isCompact_range γ.continuous).inter_left isClosed_kSet).finite
      (isDiscrete_kSet.mono inter_subset_left)).subset fun x hx ↦ ⟨hx, hsub hx⟩
  exact infinite_kSet (hfin.of_preimage toReal.surjective)

/-- The K-topology is not locally connected at `0`. A connected open set containing `0` and
missing `K` contains a positive point `p`; choosing `1 / n < p` in `K`, the open sets
`(-∞, 1 / n)` and `(1 / n, ∞)` would split it. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace KTopology := fun h ↦ by
  obtain ⟨V, hVU, hVo, h0V, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 h
    (toReal.symm 0) _ (isOpen_compl_kSet.mem_nhds toReal_symm_zero_notMem)
  obtain ⟨p, hp, -, hpV⟩ := exists_pos_mem_of_mem_nhds (hVo.mem_nhds h0V)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hp
  rw [one_div] at hn
  have hk : ((n : ℝ) + 1)⁻¹ ∈ kSet := inv_natCast_add_one_mem_kSet n
  have hk0 : (0 : ℝ) < ((n : ℝ) + 1)⁻¹ := inv_pos.2 n.cast_add_one_pos
  obtain ⟨z, -, hz₁, hz₂⟩ := hVc.isPreconnected _ _ (isOpen_preimage_toReal isOpen_Iio)
    (isOpen_preimage_toReal isOpen_Ioi) (fun x hx ↦ by
      rcases lt_trichotomy (toReal x) ((n : ℝ) + 1)⁻¹ with h | h | h
      · exact .inl h
      · exact absurd (h ▸ hk) (hVU hx)
      · exact .inr h)
    ⟨_, h0V, by simpa using hk0⟩ ⟨toReal.symm p, hpV, by simpa using hn⟩
  exact lt_asymm (show toReal z < _ from hz₁) hz₂

end KTopology

/-! ### The lexicographic square -/

namespace LexicographicSquare

/-- The lexicographic square is not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace LexicographicSquare := fun _ ↦
  not_pathConnectedSpace PathPreconnectedSpace.pathConnectedSpace

end LexicographicSquare

end TopologyByExample
