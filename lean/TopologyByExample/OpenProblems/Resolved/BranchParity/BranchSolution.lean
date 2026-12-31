/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BranchParity.BranchPara
public import TopologyByExample.OpenProblems.Resolved.BranchParity.BranchTightness
public import TopologyByExample.OpenProblems.Resolved.BranchParity.BranchNarrow

/-!
# A countably tight paracompact ω-narrow group with large cellularity

The closed discrete zeroth layer contains all the generators, giving a direct
obstruction to Lindelöfness. Its associated disjoint open sets witness cellularity
at least the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.BranchParity

open TopologicalSpace

open ArhangelskiiTkachenkoGroups1

theorem large : ℵ₀ < #(layer 0) := by
  let f : C → G := fun i ↦ Multiplicative.ofAdd (Finsupp.single i 1 : V)
  have h (i : C) : f i ∈ layer 0 := by
    change InjOn (node 0) (Finsupp.single i 1 : V).support
    rw [Finsupp.support_single _ one_ne_zero, Finset.coe_singleton]
    exact fun _ ha _ hb _ ↦ (mem_singleton_iff.mp ha).trans (mem_singleton_iff.mp hb).symm
  have hinj : Injective f := by
    intro i j he
    by_contra hne
    have hh := congrArg (fun x ↦ vec x i) he
    change (Finsupp.single i 1 : V) i = (Finsupp.single j 1 : V) i at hh
    simp [Ne.symm hne] at hh
  have hC : #C = 𝔠 := by simp [C]
  have hc : ℵ₀ < #C := hC ▸ aleph0_lt_continuum
  exact hc.trans_le
    (Cardinal.mk_le_of_injective (f := fun i ↦ (⟨f i, h i⟩ : layer 0))
      (fun _ _ e ↦ hinj (congrArg Subtype.val e)))

theorem large_cellularity : ℵ₀ < topCellularity G := by
  let f : layer 0 → Set G := fun x ↦ core 0 x
  have hu : ∀ U ∈ range f, IsOpen U ∧ U.Nonempty := by
    rintro _ ⟨x, rfl⟩
    exact ⟨core_open 0 x, x, mem_core ..⟩
  have hd : (range f).PairwiseDisjoint id := by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ h
    exact Set.disjoint_left.mpr fun z hx hy ↦ h
      (congrArg f (Subtype.ext (same_layer x.property y.property ⟨z, hx, hy⟩)))
  have hi : Injective f := by
    intro x y he
    have hy : x.val ∈ f y := he ▸ (show x.val ∈ f x from mem_core ..)
    exact Subtype.ext (same_layer x.property y.property ⟨x, mem_core .., hy⟩)
  have hb : BddAbove {κ : Cardinal.{0} | ∃ U : Set (Set G),
      (∀ V ∈ U, IsOpen V ∧ V.Nonempty) ∧ U.PairwiseDisjoint id ∧ #U = κ} := by
    refine ⟨#(Set G), ?_⟩
    rintro κ ⟨U, _, _, rfl⟩
    exact mk_set_le U
  exact large.trans_le (le_csSup hb ⟨range f, hu, hd,
    by simpa using Cardinal.mk_range_eq_of_injective hi⟩)

theorem o_tight : IsCountablyOTight G := by
  intro U x _ h
  obtain ⟨D, hd, hc, hx⟩ := CountablyTightSpace.out _ x h
  have he (y : D) : ∃ V ∈ U, y.val ∈ V := mem_sUnion.mp (hd y.property)
  choose F hF hm using he
  have : Countable D := hc.to_subtype
  refine ⟨range F, range_subset_iff.mpr hF, countable_range F,
    closure_mono (s := D) ?_ hx⟩
  exact fun y hy ↦ mem_sUnion.mpr ⟨_, mem_range_self (⟨y, hy⟩ : D), hm ⟨y, hy⟩⟩

theorem two_sided : IsOmegaNarrowSubset (univ : Set G) := by
  intro U hU hu
  obtain ⟨D, hd, he⟩ := narrow.2 U hU hu
  exact ⟨⟨D, hd, he.ge⟩, D, hd, by simpa only [mul_comm] using he.ge⟩

/-- The countably tight normal ω-narrow group need not have countable cellularity. -/
theorem op861 : ¬ At543OmegaNarrowNormalGroupCountableTightnessCcc :=
  fun h ↦ large_cellularity.not_ge (h G narrow inferInstance inferInstance inferInstance)

theorem not_lindelof : ¬ LindelofSpace G := by
  intro h
  obtain ⟨hc, hd⟩ := closed_discrete 0
  exact large.not_ge (le_aleph0_iff_set_countable.mpr (hc.isLindelof.countable_of_isDiscrete hd))

/-- The closed discrete layers give strong σ-discreteness without Lindelöfness. -/
theorem op2783 : ¬ At5111ParacompactOmegaNarrowStronglySigmaDiscreteGroupLindelof :=
  fun h ↦ not_lindelof
    (h G narrow inferInstance inferInstance ⟨layer, closed_discrete, cover⟩)

/-- Even a paracompact topological group of countable tightness gives a counterexample. -/
theorem op2794 : ¬ At571RegularParacompactOmegaNarrowOTightParaLindelof :=
  fun h ↦ not_lindelof
    (h G continuous_mul inferInstance inferInstance inferInstance two_sided o_tight)

end TopologyByExample.OpenProblems.Resolved.BranchParity
