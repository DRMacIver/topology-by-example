/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.Theorems.SpreadLindelofPFA
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Countable spread in Lindelöf Σ-groups under PFA

Todorčević's theorem gives hereditary Lindelöfness. In a topological
group this provides a countable collection of closed sets separating
ordered pairs, by using small translates at countably many scales.

A countably separated Lindelöf Σ-space has a countable network.
Over one point of the metric parameter space, finitely many separators
suffice by compactness. The projection is closed, so they still suffice
nearby.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology Filter Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Resolved.SigmaSpread

private def Separates {X : Type} [TopologicalSpace X] (C : Set (Set X)) : Prop :=
  C.Countable ∧ (∀ D ∈ C, IsClosed D) ∧
  ∀ x y : X, x ≠ y → ∃ D ∈ C, x ∈ D ∧ y ∉ D

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [T2Space G] [HereditarilyLindelofSpace G]

private theorem separators : ∃ C : Set (Set G), Separates C := by
  have scale (z : G) (hz : z ≠ 1) : ∃ V W : Set G, IsOpen V ∧ (1 : G) ∈ V ∧
      IsOpen W ∧ z ∈ W ∧ ∀ x ∈ V, ∀ y ∈ closure V, x⁻¹ * y ∉ W := by
    obtain ⟨A, B, ha, hb, hone, hz, hab⟩ := t2_separation hz.symm
    have hm : {p : G × G | p.1⁻¹ * p.2 ∈ A} ∈ 𝓝 (1, 1) :=
      (ha.preimage (continuous_fst.inv.mul continuous_snd)).mem_nhds (by simpa)
    obtain ⟨O, ho, h1, hO⟩ := exists_nhds_square hm
    obtain ⟨U, hu, hc, hsub⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds h1)
    have hcl := (closure_minimal (interior_subset (s := U)) hc).trans hsub
    refine ⟨interior U, B, isOpen_interior, mem_interior_iff_mem_nhds.mpr hu, hb, hz, ?_⟩
    intro x hx y hy
    exact fun h => Set.disjoint_left.mp hab
      (hO (show (x, y) ∈ O ×ˢ O from ⟨hsub (interior_subset hx), hcl hy⟩)) h
  let A : Set G := {1}ᶜ
  choose V W hv hone hw hz hd using fun z : A => scale z.val z.property
  obtain ⟨T, ht, hT⟩ := (HereditarilyLindelofSpace.isLindelof A).elim_countable_subcover
    W hw (fun z h => mem_iUnion.mpr ⟨⟨z, h⟩, hz ⟨z, h⟩⟩)
  let P (i : T) (a : G) := {x | a⁻¹ * x ∈ V i.val}
  have ho (i : T) (a : G) : IsOpen (P i a) := (hv _).preimage (continuous_const_mul _)
  have hc (i : T) : Set.univ ⊆ ⋃ a, P i a :=
    fun x _ => mem_iUnion.mpr ⟨x, by simpa [P] using hone i.val⟩
  choose R hR hcov using fun i => isLindelof_univ.elim_countable_subcover _ (ho i) (hc i)
  let D (i : T) (a : G) := {x | a⁻¹ * x ∈ closure (V i.val)}
  have : Countable T := ht
  refine ⟨⋃ i, D i '' R i, countable_iUnion (fun i => (hR i).image _), ?_, ?_⟩
  · intro C hC
    obtain ⟨i, a, _, rfl⟩ := mem_iUnion.mp hC
    exact isClosed_closure.preimage (continuous_const_mul _)
  intro x y hne
  have hxy : x⁻¹ * y ∈ A := fun h => hne (inv_mul_eq_one.mp h)
  obtain ⟨j, hj, hz⟩ := mem_iUnion₂.mp (hT hxy)
  let i : T := ⟨j, hj⟩
  obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp (hcov i (mem_univ x))
  refine ⟨D i a, mem_iUnion.mpr ⟨i, mem_image_of_mem _ ha⟩, subset_closure hxa, fun hy => ?_⟩
  exact hd j _ hxa _ hy (by simpa [mul_assoc] using hz)

private theorem cosmic {X : Type} [TopologicalSpace X] (hx : IsLindelofSigmaSpace X)
    {C : Set (Set X)} (hC : Separates C) : IsCosmicSpace X := by
  classical
  obtain ⟨inst, K, M, _, _, F, f, hK, ht, hs, hm, hF, hf, hsur⟩ := hx
  let := TopologicalSpace.metrizableSpaceMetric M
  have : SecondCountableTopology M := UniformSpace.secondCountable_of_separable M
  let q : F → M := fun p => p.val.2
  have hq : IsProperMap q := isProperMap_snd_of_compactSpace.comp hF.isProperMap_subtypeVal
  have : Countable C := hC.1
  have : Countable (countableBasis M) := countable_countableBasis M
  let D (s : Finset C) := ⋂ i ∈ s, i.val
  let N (p : Finset C × ↥(countableBasis M)) := D p.1 ∩ f '' (q ⁻¹' p.2.val)
  refine ⟨inferInstance, inferInstance, range N, countable_range N, ?_⟩
  intro U ho x hx
  obtain ⟨p, hp⟩ := hsur x
  let L := f '' (q ⁻¹' {q p}) ∩ Uᶜ
  have hl : IsCompact L :=
    ((hq.isCompact_preimage isCompact_singleton).image hf).inter_right ho.isClosed_compl
  let A : C → Prop := fun i => x ∈ i.val
  obtain ⟨t, ht⟩ := hl.elim_finite_subcover (fun i : Subtype A => i.val.valᶜ)
    (fun i => (hC.2.1 _ i.val.property).isOpen_compl) (by
      intro y hy
      have hne : x ≠ y := fun e => hy.2 (e ▸ hx)
      obtain ⟨E, he, hxE, hyE⟩ := hC.2.2 x y hne
      exact mem_iUnion.mpr ⟨⟨⟨E, he⟩, hxE⟩, hyE⟩)
  let s := t.map (Function.Embedding.subtype A)
  have hD : IsClosed (D s) := isClosed_biInter fun i _ => hC.2.1 _ i.property
  let bad := q '' (f ⁻¹' (D s ∩ Uᶜ))
  have hbad : IsClosed bad := hq.isClosedMap _ ((hD.inter ho.isClosed_compl).preimage hf)
  have hg : q p ∈ badᶜ := by
    rintro ⟨r, ⟨hr, hno⟩, he⟩
    obtain ⟨i, hi, hn⟩ := mem_iUnion₂.mp (ht (show f r ∈ L from ⟨⟨r, he, rfl⟩, hno⟩))
    exact hn (mem_iInter₂.mp hr i.val (Finset.mem_map.mpr ⟨i, hi, rfl⟩))
  obtain ⟨B, hb, hpB, hsub⟩ :=
    (isBasis_countableBasis M).exists_subset_of_mem_open hg hbad.isOpen_compl
  let z : Finset C × ↥(countableBasis M) := (s, ⟨B, hb⟩)
  refine ⟨N z, mem_range_self z, ⟨?_, ⟨p, hpB, hp⟩⟩, ?_⟩
  · exact mem_iInter₂.mpr fun i hi => Finset.property_of_mem_map_subtype t hi
  rintro _ ⟨hy, r, hr, rfl⟩
  by_contra hn
  exact hsub hr ⟨r, ⟨hy, hn⟩, rfl⟩

/-- The positive side of TBE-OP-1127. -/
public theorem of_pfa (h : SetTheory.PFA) : At534LindelofSigmaGroupCountableSpreadCosmic := by
  intro X _ _ _ _ hs ht
  have : CountableSpread X := by
    refine ⟨fun D hd => le_aleph0_iff_set_countable.mp (le_trans ?_ ht)⟩
    refine le_csSup ⟨#X, ?_⟩ ⟨D, hd, rfl⟩
    rintro _ ⟨E, _, rfl⟩
    exact mk_set_le E
  have : HereditarilyLindelofSpace X := NoS.pfa_regular h
  obtain ⟨_, hc⟩ := separators (G := X)
  exact cosmic hs hc

end TopologyByExample.OpenProblems.Resolved.SigmaSpread
