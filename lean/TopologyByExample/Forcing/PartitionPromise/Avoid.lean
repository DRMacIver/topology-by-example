/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionPromise.Catch
public import TopologyByExample.Forcing.PartitionForcing.Avoid
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Rows
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# Point-countable families omit points after the iteration

A countable support iteration of length `ω₂` which uses the forcing with promises cofinally often
gives a model in which point-countable families of `ℵ₁` closed sets, all of them nowhere dense in
some perfect set, omit a point. So Cantor space has no partition into `ℵ₁` closed sets there.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing ProperIteration

/-- The set `a` is the row of `R` with index `i`. -/
private def IsRow (R i a : ZFSet.{u}) : Prop := ∀ t ∈ rndBinSeqs.{u}, t ∈ a ↔ ZFSet.pair i t ∈ R

/-- The family of all rows of `R`. -/
private def rowSets (V : Set ZFSet.{u}) [TransitiveModel V] (R : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun a ↦ ∃ i ∈ aleph1In V, IsRow R i a) (nodeSets V)

section Rows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R T a b i t x : ZFSet.{u}}

private theorem definable_isRow (hR : R ∈ V) : Definable2 V (IsRow R) := by
  have hB := rndBinSeqs_mem (M := V)
  unfold IsRow
  zfdef

private theorem rowSets_mem (hR : R ∈ V) : rowSets V R ∈ V := by
  have h1 := aleph1In_mem (M := V)
  have hd := definable_isRow hR
  exact sep_mem_of_definable (by zfdef [hd]) nodeSets_mem

private theorem exists_row (hR : R ∈ V) (hi : i ∈ aleph1In V) : ∃ a ∈ rowSets V R, IsRow R i a := by
  have hiV := trans (aleph1In_mem (M := V)) hi
  have h : IsRow R i (ZFSet.sep (fun t ↦ ZFSet.pair i t ∈ R) rndBinSeqs.{u}) := fun t ht ↦
    ZFSet.mem_sep.trans (and_iff_right ht)
  exact ⟨_, ZFSet.mem_sep.mpr ⟨mem_nodeSets.mpr ⟨sep_mem_of_definable (by zfdef) rndBinSeqs_mem,
    ZFSet.sep_subset⟩, i, hi, h⟩, h⟩

omit [TransitiveModel V] in
private theorem IsRow.unique (ha : a ⊆ rndBinSeqs.{u}) (hb : b ⊆ rndBinSeqs.{u})
    (h : IsRow R i a) (h' : IsRow R i b) : a = b :=
  ZFSet.ext fun t ↦ ⟨fun ht ↦ (h' t (ha ht)).mpr ((h t (ha ht)).mp ht),
    fun ht ↦ (h t (hb ht)).mpr ((h' t (hb ht)).mp ht)⟩

/-- A point-countable indexed family with a thin tree gives a condition of the forcing. -/
private theorem rowSets_mem_conds (hR : R ∈ V) (hc : PointCountable V (aleph1In V) R)
    (hT : IsThin V (aleph1In V) R T) : ZFSet.pair T (rowSets V R) ∈ conds V := by
  have hd := definable_isRow hR
  have hF := rowSets_mem hR
  have hs {a} (ha : a ∈ rowSets V R) : a ⊆ rndBinSeqs.{u} :=
    (mem_nodeSets.mp (ZFSet.mem_sep.mp ha).1).2
  refine pair_mem_conds.mpr ⟨⟨hF, fun _ ↦ hs, fun a ha t ht s hsB hst ↦ ?_, fun x hx hp ↦ ?_⟩,
    hT.1, fun a ha t ht ↦ ?_⟩
  · obtain ⟨-, i, hi, h⟩ := ZFSet.mem_sep.mp ha
    exact (h s hsB).mpr (hc.1 i hi t (hs ha ht) s hsB hst ((h t (hs ha ht)).mp ht))
  · obtain ⟨e, he, hef, hcov⟩ := hc.2 x hx hp
    let e' := ZFSet.pairSep (fun n a ↦ ∃ i ∈ aleph1In V, ZFSet.pair n i ∈ e ∧ IsRow R i a)
      ZFSet.omega.{u} (rowSets V R)
    have h1 := aleph1In_mem (M := V)
    have hi {n a} : ZFSet.pair n a ∈ e' → ∃ i, ZFSet.pair n i ∈ e ∧ IsRow R i a := fun h ↦ by
      obtain ⟨_, -, _, -, he, i, -, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨i, h⟩
    refine ⟨e', pairSep_mem (by zfdef [hd]) omega_mem hF, fun a ha hax ↦ ?_,
      fun n _ a ha b hb h h' ↦ ?_⟩
    · obtain ⟨-, i, hi, h⟩ := ZFSet.mem_sep.mp ha
      obtain ⟨n, hn, hni⟩ := hcov i hi fun t ht htx ↦ (h t ht).mp (hax t ht htx)
      exact ⟨n, hn, ZFSet.mem_pairSep.mpr ⟨n, hn, a, ha, rfl, i, hi, hni, h⟩⟩
    · obtain ⟨i, hni, h⟩ := hi h
      obtain ⟨j, hnj, h'⟩ := hi h'
      obtain rfl := (isFunction_of_isFunc hef).2 _ _ _ hni hnj
      exact h.unique (hs ha) (hs hb) h'
  · obtain ⟨-, i, hi, h⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨s, hsT, hts, hn⟩ := hT.2 i hi t ht
    exact ⟨s, hsT, hts, fun hsa ↦ hn ((h s (hT.1.2.1 hsT)).mp hsa)⟩

end Rows

/-- If point-countable families omit points, then Cantor space has no partition into `ℵ₁` closed
sets. -/
theorem not_closedPartitionIn_of_avoiding {W : Set ZFSet.{u}} [TransitiveModel W]
    (h : Avoiding W) : ¬ClosedPartitionIn W := by
  intro hP
  obtain ⟨R, T, hp⟩ := exists_partitions hP
  have h1 := aleph1In_mem (M := W)
  have hRm := hp.mem
  -- Close the rows under initial segments.
  let R' := ZFSet.pairSep (fun i t ↦ ∀ s ∈ rndBinSeqs.{u}, s ⊆ t → ZFSet.pair i s ∈ R)
    (aleph1In W) rndBinSeqs.{u}
  have hB := rndBinSeqs_mem (M := W)
  have hR' : R' ∈ W := pairSep_mem (by zfdef) h1 hB
  have hRi {i t} : ZFSet.pair i t ∈ R' ↔ i ∈ aleph1In W ∧ t ∈ rndBinSeqs.{u} ∧
      ∀ s ∈ rndBinSeqs.{u}, s ⊆ t → ZFSet.pair i s ∈ R := by
    constructor
    · intro h
      obtain ⟨_, hi, _, ht, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hi, ht, h⟩
    · exact fun ⟨hi, ht, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨i, hi, t, ht, rfl, h⟩
  have hrow {i x} (h : RowBranch R' i x) : RowBranch R i x := fun t ht htx ↦
    (hRi.mp (h t ht htx)).2.2 t ht fun _ h ↦ h
  have hpc : PointCountable W (aleph1In W) R' := by
    refine ⟨fun i hi t ht s hs hst hit ↦ ?_, fun x hx hxp ↦ ?_⟩
    · exact hRi.mpr ⟨hi, hs, fun v hv hvs ↦ (hRi.mp hit).2.2 v hv fun _ hz ↦ hst (hvs hz)⟩
    · obtain ⟨i, hi, h⟩ := hp.cover x hx hxp
      refine ⟨ZFSet.prod ZFSet.omega {i}, prod_mem omega_mem (singleton_mem (trans h1 hi)),
        ⟨fun z hz ↦ ?_, fun n hn ↦ ⟨i, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩,
          fun k hk ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hk).2⟩⟩, fun k _ hk ↦ ?_⟩
      · obtain ⟨n, hn, k, hk, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hk ▸ hi⟩
      · obtain rfl := hp.uniq x hx hxp _ _ h (hrow hk)
        exact ⟨∅, ZFSet.omega_zero, ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.omega_zero, ZFSet.mem_singleton.mpr rfl⟩⟩
  obtain ⟨y, hy, hyp, hn⟩ := h R' hR' hpc ⟨T, hp.thin.1, fun i hi t ht ↦ by
    obtain ⟨s, hs, hts, hn⟩ := hp.thin.2 i hi t ht
    exact ⟨s, hs, hts, fun h ↦ hn ((hRi.mp h).2.2 s (hp.thin.1.2.1 hs) fun _ h ↦ h)⟩⟩
  obtain ⟨i, hi, h⟩ := hp.cover y hy hyp
  exact hn i hi fun t ht hty ↦ hRi.mpr ⟨hi, ht, fun s hs hst ↦ h s hs fun _ hz ↦ hty (hst hz)⟩

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {E : ZFSet.{u}}

/-- **No partition.** After a countable support iteration which uses the forcing with promises
cofinally often, point-countable families of `ℵ₁` closed sets omit points. -/
theorem PromiseStages.avoiding_of_chStages (hE : PromiseStages S E) (hAll : CHStages S)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    Avoiding (M.extend _ hG).carrier := by
  intro R hR hc ⟨T, hT⟩
  let W := (M.extend _ hG).carrier
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have h1W : aleph1In W = aleph1In M.carrier :=
    ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hsub : ZFSet.omega ⊆ aleph1In M.carrier := omega_subset_alephNatIn 1
  have hB1 : HasInjectionIn M.carrier rndBinSeqs.{u} (aleph1In M.carrier) :=
    hasInjectionIn_trans hB omega_mem h1 isCountableIn_rndBinSeqs
      (hasInjectionIn_of_subset omega_mem hsub)
  have hZ := prod_mem h1 hB
  have hZ1 : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) rndBinSeqs.{u})
      (aleph1In M.carrier) :=
    hasInjectionIn_trans hZ (prod_mem h1 h1) h1 (hasInjectionIn_prod_map h1 hB h1 h1
      (hasInjectionIn_of_subset h1 fun _ h ↦ h) hB1)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hsub)
  have hcc := hAll.aleph2CC
  -- Only the pairs of an index and a node matter.
  let R' := ZFSet.sep (· ∈ R) (ZFSet.prod (aleph1In M.carrier) rndBinSeqs.{u})
  have hR' : R' ∈ W := sep_mem_of_definable (by zfdef)
    (subset_genericExtension _ hG.one_mem hZ)
  have hRi {i t} (hi : i ∈ aleph1In W) (ht : t ∈ rndBinSeqs.{u}) :
      ZFSet.pair i t ∈ R' ↔ ZFSet.pair i t ∈ R :=
    ZFSet.mem_sep.trans (and_iff_right (ZFSet.pair_mem_prod.mpr ⟨h1W ▸ hi, ht⟩))
  have hc' : PointCountable W (aleph1In W) R' := hc.down subset_rfl rfl fun i hi t ht ↦ hRi hi ht
  have hT' : IsThin W (aleph1In W) R' T := ⟨hT.1, fun i hi t ht ↦ by
    obtain ⟨s, hs, hts, hn⟩ := hT.2 i hi t ht
    exact ⟨s, hs, hts, fun h ↦ hn ((hRi hi (hT.1.2.1 hs)).mp h)⟩⟩
  obtain ⟨α₀, hα₀, h₀⟩ := exists_stage_of_subset hcc hG hZ hZ1 hR' ZFSet.sep_subset
  obtain ⟨α₁, hα₁, h₁⟩ := exists_stage_of_subset hcc hG hB hB1 hT.1.1 hT.1.2.1
  obtain ⟨α, hα, hα', hα''⟩ : ∃ δ ∈ aleph2In M.carrier, α₀ ⊆ δ ∧ α₁ ⊆ δ := by
    have ho := isOrdinal_aleph2In (M := M.carrier)
    rcases (ho.mem hα₀).mem_trichotomous (ho.mem hα₁) with h | rfl | h
    · exact ⟨α₁, hα₁, (ho.mem hα₁).isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨α₀, hα₀, fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨α₀, hα₀, fun _ h ↦ h, (ho.mem hα₀).isTransitive _ h⟩
  let N := (M.extend _ (ProperIteration.generic_upTo hG hα)).carrier
  have hRN : R' ∈ N := h₀ α hα hα'
  have hTN : T ∈ N := h₁ α hα hα''
  have h1N : aleph1In N = aleph1In W :=
    (ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hα) _).trans h1W.symm
  have hNW : N ⊆ W := ProperIteration.upTo_subset hG hα
  -- The rows are the same in the intermediate model.
  have he : rowSets N R' = rowSets W R' := by
    refine ZFSet.ext fun a ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨ha, i, hi, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨ha, hs⟩ := mem_nodeSets.mp ha
      exact ZFSet.mem_sep.mpr ⟨mem_nodeSets.mpr ⟨hNW ha, hs⟩, i, h1N ▸ hi, h⟩
    · obtain ⟨ha, i, hi, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨b, hb, h'⟩ := exists_row hRN (h1N.symm ▸ hi)
      exact h'.unique (mem_nodeSets.mp (ZFSet.mem_sep.mp hb).1).2 (mem_nodeSets.mp ha).2 h ▸ hb
  obtain ⟨y, hy, hyp, hn⟩ := hE.exists_point hAll.proper hG hα (rowSets_mem_conds hR' hc' hT')
    (he ▸ pair_mem hTN (rowSets_mem hRN))
  refine ⟨y, hy, hyp, fun i hi hr ↦ ?_⟩
  obtain ⟨a, ha, h⟩ := exists_row hR' hi
  exact hn a ha fun t ht hty ↦ (h t ht).mpr ((hRi hi ht).mpr (hr t ht hty))

/-- **No partition.** After a countable support iteration which uses the forcing with promises
cofinally often, point-countable families of `ℵ₁` closed sets omit points. -/
theorem PromiseStages.avoiding (hE : PromiseStages S E) (hCH : CHIn M.carrier) (hAll : AllPic S)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    Avoiding (M.extend _ hG).carrier :=
  hE.avoiding_of_chStages (hAll.chStages hCH) hG

end TopologyByExample.Forcing.PartitionPromise
