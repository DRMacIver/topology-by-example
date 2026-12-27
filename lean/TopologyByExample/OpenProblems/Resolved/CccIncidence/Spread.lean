/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Anti
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Cardinals.StandardOrdinals
import all TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions
import TopologyByExample.Theorems.CountableChainCondition
import Mathlib.Topology.TietzeExtension

/-!
# Countable spread from escape of countable predictions

Following Dow and Tall, *Normality versus paracompactness in locally compact spaces*,
Lemma 4.3, use the compact neighbourhoods of a discrete family as rows of an
incidence matrix. Tietze extension gives an upper bound on the colours predicted
on each row.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Cardinal Topology TopologicalSpace Function

namespace TopologyByExample.CompactHausdorff

open Cardinals Cardinals.Standard

variable {X : Type} [TopologicalSpace X]

private theorem approximate_open
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    {B : Set (Set X)} (hb : IsTopologicalBasis B) {U : Set X} (ho : IsOpen U) :
    ∃ C : Set B, C.Countable ∧ (∀ b ∈ C, b.val ⊆ U) ∧
      ∀ V : Set X, IsOpen V → (V ∩ U).Nonempty → ∃ b ∈ C, (V ∩ b.val).Nonempty := by
  obtain ⟨D, hd, hc, he⟩ := ccc_exists_countable_dense_subfamily_b9 hccc
    (𝒰 := {b ∈ B | b ⊆ U}) (fun _ h ↦ hb.isOpen h.1)
  refine ⟨Subtype.val ⁻¹' D, hc.preimage Subtype.val_injective,
    fun b h ↦ (hd h).2, ?_⟩
  rintro V hv ⟨x, hx, hu⟩
  obtain ⟨b, hB, hxb, hbu⟩ := hb.exists_subset_of_mem_open hu ho
  have hx' := he (mem_sUnion.mpr ⟨b, ⟨hB, hbu⟩, hxb⟩)
  obtain ⟨y, hyv, hy⟩ := mem_closure_iff.mp hx' V hv hx
  obtain ⟨d, hd', hy'⟩ := mem_sUnion.mp hy
  exact ⟨⟨d, (hd hd').1⟩, hd', y, hyv, hy'⟩

/-- In a locally compact normal ccc space of weight at most ℵ₁, row escape
makes every closed discrete set countable. -/
public theorem countable_closed_discrete_of_rowEscape [LocallyCompactSpace X] [NormalSpace X]
    (hr : RowEscape) (hw : weight X ≤ ℵ₁)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D) : D.Countable := by
  classical
  by_contra hu
  obtain ⟨e⟩ : Nonempty (OmegaOne ↪ D) := mk_omegaOne.le.trans (aleph_one_le_iff.mpr
    (aleph0_lt_mk_iff.mpr (not_countable_iff.mp (mt countable_coe_iff.mp hu))))
  obtain ⟨B, hb, hB⟩ := exists_basis_mk_le_weight X
  obtain ⟨ι⟩ : Nonempty (B ↪ OmegaOne) := (hB.trans hw).trans_eq mk_omegaOne.symm
  choose K hk hi _ using fun a ↦ exists_compact_subset isOpen_univ (mem_univ (e a).val)
  let R (a : OmegaOne) := ι '' {b : B | (interior (K a) ∩ b.val).Nonempty}
  obtain ⟨f, hf⟩ := hr R
  have := hd.to_subtype
  let v : C(D, ℝ) := ⟨fun d ↦ (f (invFun e d) : ℝ), continuous_of_discreteTopology⟩
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq hc v
  have he (a) : g (e a) = (f a : ℝ) := by
    have h := congrArg (fun u : C(D, ℝ) ↦ u (e a)) hg
    change g (e a) = (f (invFun e (e a)) : ℝ) at h
    rwa [leftInverse_invFun e.injective a] at h
  let O (n : ℕ) := {x : X | (n : ℝ) < g x + 1}
  have ho (n) : IsOpen (O n) :=
    isOpen_lt continuous_const (g.continuous.add continuous_const)
  choose A ha hsub hmeet using fun n ↦ approximate_open hccc hb (ho n)
  let C := ⋃ n : ℕ, (fun b : B ↦ (ι b, n)) '' A n
  have hc' : C.Countable := countable_iUnion fun n ↦ (ha n).image _
  have hmiss (a) : ∃ n, ¬ ∃ i ∈ R a, (i, n) ∈ C := by
    obtain ⟨m, hm⟩ := ((hk a).image (g.continuous.add (continuous_const (y := (1 : ℝ))))).bddAbove
    obtain ⟨n, hn⟩ := exists_nat_gt m
    refine ⟨n, ?_⟩
    rintro ⟨_, ⟨b, ⟨x, hx, hxb⟩, rfl⟩, h⟩
    obtain ⟨j, d, hd', hpair⟩ := mem_iUnion.mp h
    obtain ⟨heq, rfl⟩ := Prod.mk.inj hpair
    obtain rfl := ι.injective heq
    exact (hn.trans (hsub _ _ hd' hxb)).not_ge (hm (mem_image_of_mem _ (interior_subset hx)))
  obtain ⟨a, hbad⟩ := hf C hc' hmiss
  have hx : (e a).val ∈ O (f a) := by
    change (f a : ℝ) < g (e a) + 1
    rw [he]
    exact lt_add_one _
  obtain ⟨b, hba, hbi⟩ := hmeet (f a) _ isOpen_interior ⟨_, hi a, hx⟩
  exact hbad ⟨ι b, ⟨b, hbi, rfl⟩, mem_iUnion.mpr ⟨f a, b, hba, rfl⟩⟩

/-- Row escape gives countable spread for locally compact completely normal
Hausdorff ccc spaces of weight at most ℵ₁. -/
public theorem countableSpread_of_rowEscape [LocallyCompactSpace X] [T2Space X]
    [CompletelyNormalSpace X] (hr : RowEscape) (hw : weight X ≤ ℵ₁)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : CountableSpread X := by
  constructor
  intro D hd
  obtain ⟨U, Z, hu, hz, h⟩ := hd.isLocallyClosed
  have := hu.locallyCompactSpace
  have hc : IsClosed ((Subtype.val : U → X) ⁻¹' D) := by
    rw [show (Subtype.val : U → X) ⁻¹' D = Subtype.val ⁻¹' Z from
      Set.ext fun x ↦ by simp [h]]
    exact hz.preimage continuous_subtypeVal
  have ht := countable_closed_discrete_of_rowEscape hr ((weight_subtype_le U).trans hw)
    (ccc_of_isOpenEmbedding hu.isOpenEmbedding_subtypeVal hccc) hc
    (hd.preimage continuous_subtypeVal.continuousOn Subtype.val_injective)
  refine (ht.image (Subtype.val : U → X)).mono ?_
  intro x hx
  have hx' : x ∈ U ∩ Z := h ▸ hx
  exact ⟨⟨x, hx'.1⟩, hx, rfl⟩

end TopologyByExample.CompactHausdorff
