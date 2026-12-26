/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Restriction
public import TopologyByExample.Theorems.CantorBendixsonRank
import all TopologyByExample.Theorems.CantorBendixsonRank
import TopologyByExample.Theorems.DomainTheoryCore
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.DiscreteSubset

/-!
# Continuous functions on compacta of finite Cantor–Bendixson rank

On a compact metrizable space of finite rank, continuous functions form
a Banach space isomorphic to `c₀` on the underlying set. The proof applies the
splitting theorem to the first derivative, then inducts on the rank.
In particular all countably infinite compact Hausdorff spaces of finite
rank have isomorphic spaces of continuous real functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open scoped ZeroAtInfty

namespace TopologyByExample

universe u

section

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Inverse images under open embeddings commute with finite derivatives. -/
theorem preimage_cbDerivedSetIter_of_isOpenEmbedding {f : X → Y}
    (hf : IsOpenEmbedding f) (n : ℕ) (s : Set Y) :
    f ⁻¹' cbDerivedSetIter n s = cbDerivedSetIter n (f ⁻¹' s) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [cbDerivedSetIter, cbDerivedSetIter, ← ih]
    ext x
    have he : f ⁻¹' {f x} = {x} := by
      ext y
      exact hf.injective.eq_iff
    change (f x ∈ cbDerivedSetIter n s ∧ x ∈ f ⁻¹' closure (cbDerivedSetIter n s \ {f x})) ↔ _
    rw [hf.isOpenMap.preimage_closure_eq_closure_preimage hf.continuous, preimage_sdiff, he]
    rfl

/-- If an open subspace and its complement have finite Cantor–Bendixson
rank, then so does the ambient space. -/
theorem finiteCantorBendixsonRankSpace_of_isOpen {U : Set X} (hU : IsOpen U)
    [FiniteCantorBendixsonRankSpace U] [FiniteCantorBendixsonRankSpace (↥(Uᶜ))] :
    FiniteCantorBendixsonRankSpace X := by
  obtain ⟨n, hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := U)
  obtain ⟨m, hm⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := ↥(Uᶜ))
  have hpre : (Subtype.val : U → X) ⁻¹' cbDerivedSetIter n univ = ∅ := by
    rw [preimage_cbDerivedSetIter_of_isOpenEmbedding hU.isOpenEmbedding_subtypeVal,
      preimage_univ, hn]
  have hsub : ∀ k : ℕ, cbDerivedSetIter (n + k) univ ⊆ cbDerivedSetIter k (Uᶜ) := by
    intro k
    induction k with
    | zero =>
      intro x hx hxU
      exact (show (⟨x, hxU⟩ : U) ∈ (∅ : Set U) by rw [← hpre]; exact hx).elim
    | succ k ih =>
      intro x hx
      have hs : cbDerivedSetIter (n + k) univ \ {x} ⊆ cbDerivedSetIter k (Uᶜ) \ {x} :=
        fun _ hy ↦ ⟨ih hy.1, hy.2⟩
      exact ⟨ih hx.1, closure_mono hs hx.2⟩
  have hzero : cbDerivedSetIter m (Uᶜ) = ∅ := by
    rw [← Subtype.coe_image_univ (Uᶜ), ← cbDerivedSetIter_subtype_val, hm, image_empty]
  exact ⟨n + m, eq_empty_of_subset_empty ((hsub m).trans hzero.subset)⟩

end

namespace BanachCK

/-- On compact metrizable spaces of finite Cantor–Bendixson rank,
`C(K)` is isomorphic to `c₀` indexed by the points of `K`. -/
theorem nonempty_equiv_c0_of_finiteRank (K : Type u) [TopologicalSpace K] [CompactSpace K]
    [MetrizableSpace K] [FiniteCantorBendixsonRankSpace K] :
    Nonempty (C(K, ℝ) ≃L[ℝ] C₀(WithDiscreteTopology K, ℝ)) := by
  classical
  obtain ⟨n, hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := K)
  suffices ∀ (k : ℕ) (Y : Type u) [TopologicalSpace Y] [CompactSpace Y] [MetrizableSpace Y],
      cbDerivedSetIter k (univ : Set Y) = ∅ →
      Nonempty (C(Y, ℝ) ≃L[ℝ] C₀(WithDiscreteTopology Y, ℝ)) from this n K hn
  intro k
  induction k with
  | zero =>
    intro Y _ _ _ h
    have : DiscreteTopology Y := discreteTopology_iff_isOpen_singleton.mpr fun y ↦
      ((show univ = (∅ : Set Y) from h) ▸ mem_univ y : y ∈ (∅ : Set Y)).elim
    exact ⟨compactEquivZeroAtInfty.toContinuousLinearEquiv.trans
      (C0.reindex (WithTopology.equiv Y ⊥).symm)⟩
  | succ k ih =>
    intro Y _ _ _ h
    let D := cbDerivedSet (univ : Set Y)
    have hc : IsClosed D := isClosed_cbDerivedSet_univ
    have : CompactSpace D := isCompact_iff_compactSpace.mp hc.isCompact
    have : DiscreteTopology (↥(Dᶜ)) := discreteTopology_subtype_iff'.mpr fun x hx ↦
      ⟨{x}, not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mp hx,
        inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
    obtain ⟨e⟩ := nonempty_splitRestriction hc
    obtain ⟨d⟩ := ih D (by
      apply image_eq_empty (f := Subtype.val) |>.mp
      rw [cbDerivedSetIter_subtype_val, Subtype.coe_image_univ]
      exact (cbDerivedSetIter_succ_eq k univ).symm.trans h)
    let r : WithDiscreteTopology D ⊕ ↥(Dᶜ) ≃ WithDiscreteTopology Y :=
      ((Equiv.sumCongr (WithTopology.equiv D ⊥) (Equiv.refl _)).trans
        (Equiv.Set.sumCompl D)).trans (WithTopology.equiv Y ⊥).symm
    exact ⟨((e.trans (d.prodCongr (ContinuousLinearEquiv.refl ℝ _))).trans
      C0.sumEquiv.symm).trans (C0.reindex r)⟩

section

variable (K L : Type*) [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [Countable K] [Infinite K] [FiniteCantorBendixsonRankSpace K]
  [TopologicalSpace L] [CompactSpace L] [T2Space L]
  [Countable L] [Infinite L] [FiniteCantorBendixsonRankSpace L]

/-- Every countably infinite compact Hausdorff space of finite rank gives `c₀`. -/
theorem nonempty_equiv_c0_nat_of_finiteRank : Nonempty (C(K, ℝ) ≃L[ℝ] C₀(ℕ, ℝ)) := by
  have : SecondCountableTopology K := secondCountableTopology_of_countable_of_locallyCompact_of_t2
  obtain ⟨e⟩ := nonempty_equiv_c0_of_finiteRank K
  obtain ⟨r⟩ : Nonempty (K ≃ ℕ) := nonempty_equiv_of_countable
  exact ⟨e.trans (C0.reindex ((WithTopology.equiv K ⊥).trans r))⟩

/-- Any two countably infinite compact Hausdorff spaces of finite rank
have isomorphic spaces of real continuous functions. -/
theorem nonempty_equiv_of_countable_finiteRank : Nonempty (C(K, ℝ) ≃L[ℝ] C(L, ℝ)) := by
  obtain ⟨e⟩ := nonempty_equiv_c0_nat_of_finiteRank K
  obtain ⟨f⟩ := nonempty_equiv_c0_nat_of_finiteRank L
  exact ⟨e.trans f.symm⟩

/-- In the countably infinite finite rank case `C(K)` absorbs its own `c₀`-sum. -/
theorem nonempty_equiv_selfC0_of_countable_finiteRank :
    Nonempty (C(K, ℝ) ≃L[ℝ] C₀(ℕ, C(K, ℝ))) := by
  obtain ⟨e⟩ := nonempty_equiv_c0_nat_of_finiteRank K
  exact ⟨(e.trans C0.squareEquiv.symm).trans (C0.mapEquiv e.symm)⟩

/-- The square of `C(K)` in the countably infinite finite rank case. -/
theorem nonempty_equiv_square_of_countable_finiteRank :
    Nonempty (C(K, ℝ) ≃L[ℝ] C(K ⊕ K, ℝ)) := by
  obtain ⟨e⟩ := nonempty_equiv_selfC0_of_countable_finiteRank K
  exact ⟨(doubleSelf e).symm.trans sumEquivProd.symm⟩

end

/-- On any uncountable compact metrizable space the space of continuous
functions is isomorphic to its own `c₀`-sum by Miljutin's theorem. -/
theorem nonempty_equiv_selfC0_of_uncountable {K : Type*} [TopologicalSpace K]
    [CompactSpace K] [MetrizableSpace K] (hK : ¬ Countable K) :
    Nonempty (C(K, ℝ) ≃L[ℝ] C₀(ℕ, C(K, ℝ))) := by
  obtain ⟨e⟩ := nonempty_continuousLinearEquiv_cc_L₀ hK
  exact ⟨(e.trans Miljutin.selfC0).trans (C0.mapEquiv e.symm)⟩

end BanachCK

end TopologyByExample
