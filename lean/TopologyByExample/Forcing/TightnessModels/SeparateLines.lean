/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.PureNotions
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.TightnessModels.LineTasks

/-!
# Separation for the towers of the last model which agree with a given tower

Suppose that a countable support iteration of length `ω₂` with small conditions uses the coding
forcings for the towers which agree with a relation `B₀` of the ground model, and that every small
set describes the task of arbitrarily late stages. Then in the last model, for every tower which has
the same rows as `B₀` at all indices in a closed unbounded set, for every almost disjoint family in
its successive differences and every set of indices, a set of natural numbers separates the rows of
the family with index in the set from the other rows. If `B₀` is empty, then this holds for all
towers.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.TowerCoding

open TransitiveModel BoundedQSet
open PartitionForcing hiding stagePoset
open ProperIteration (upTo generic_upTo upTo_subset exists_step iter_aleph1)

variable {M : CTM.{u}} {e B₀ b : ZFSet.{u}} (he : e ∈ M.carrier)
  (hB₀ : B₀ ∈ M.carrier) (hb : b ∈ M.carrier)

/-- Every small set with the element `∅` describes the coding forcing, for towers which agree with
`B₀`, of arbitrarily late stages of the iteration. -/
def ServesLines (S : CSIterSpec M (aleph2In M.carrier)) (mode : GapDemand := .rapid) : Prop :=
  ∀ x ∈ PartitionForcing.Small M.carrier, ∅ ∈ x → ∀ α ∈ aleph2In M.carrier,
    ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, α ⊆ β ∧ entry b β = x ∧ ∀ K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K),
        (csIterStageQ M S hβ).eval hK =
          (lineData he hB₀ mode).stagePoset _ hK hb (trans aleph2In_mem hβ)

/-- A tower is a tower in every smaller model which contains the first uncountable ordinal. -/
theorem _root_.TopologyByExample.Forcing.BoundedQSet.IsTower.down {N W : Set ZFSet.{u}}
    {I B A : ZFSet.{u}} {mode : GapDemand} (h : IsTower W I B A mode) (hNW : N ⊆ W) :
    IsTower N I B A mode :=
  ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, fun g hg hgf ↦ h.2.2.2.2 g (hNW hg) hgf⟩

variable {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- **All sets of indices can be separated for all towers of the last model which agree with
`B₀`.** If `B₀` is empty, then this holds for all towers. -/
theorem separates_of_lines {mode : GapDemand} (hprop : CSIterAllProper M S)
    (hcc : HasAleph2CC M.carrier (csIterPoset M S (ZFSet.mem_insert _ _)))
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hst : ServesLines he hB₀ hb S mode) (hcode : IsCode e)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {B A Y : ZFSet.{u}}
    (hB : B ∈ (M.extend _ hG).carrier) (hA : A ∈ (M.extend _ hG).carrier)
    (hY : Y ∈ (M.extend _ hG).carrier) (hBK : B ⊆ ZFSet.prod (aleph1In M.carrier) ZFSet.omega)
    (hAK : A ⊆ ZFSet.prod (aleph1In M.carrier) ZFSet.omega) (hYI : Y ⊆ aleph1In M.carrier)
    (hT : IsTower (M.extend _ hG).carrier (aleph1In M.carrier) B A mode)
    (hag : Fits (M.extend _ hG).carrier (aleph1In M.carrier) B₀ B) :
    ∃ P ∈ (M.extend _ hG).carrier, Separates (aleph1In M.carrier) A Y P := by
  obtain ⟨E₀, hE₀, hE₀I, hag⟩ : ∃ E₀ ∈ (M.extend _ hG).carrier, E₀ ⊆ aleph1In M.carrier ∧
      (B₀ = ∅ ∨ PureDelta0.ClubAt (aleph1In M.carrier) E₀ ∧ ∀ d ∈ E₀, ∀ k ∈ ZFSet.omega.{u},
        ZFSet.pair d k ∈ B ↔ ZFSet.pair d k ∈ B₀) := by
    rcases hag with h | ⟨E₀, hE₀, h⟩
    exacts [⟨∅, empty_mem _, ZFSet.empty_subset _, .inl h⟩, ⟨E₀, hE₀, h.1.1, .inr h⟩]
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have hω := omega_mem (M := M.carrier)
  have h3 : zfNat.{u} 4 ∈ M.carrier := zfNat_mem 4
  let I := aleph1In M.carrier
  let K := ZFSet.prod I ZFSet.omega
  have hKM : K ∈ M.carrier := prod_mem h1 hω
  have hL : I ∪ K ∈ M.carrier := union_mem h1 hKM
  let W := (M.extend _ hG).carrier
  have hsub : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hω1 : ZFSet.omega ⊆ I := omega_subset_alephNatIn 1
  have hsm {i} (hi : i ∈ I) : i ∈ PartitionForcing.Small M.carrier :=
    ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hi)
  have hn1 : zfNat.{u} 1 ∈ W := zfNat_mem 1
  have hn2 : zfNat.{u} 2 ∈ W := zfNat_mem 2
  have hn3 : zfNat.{u} 3 ∈ W := zfNat_mem 3
  let X := ZFSet.pairSep (fun z n ↦ (n = ∅ ∧ z ∈ Y) ∨ (n = zfNat 1 ∧ z ∈ B) ∨
    (n = zfNat 2 ∧ z ∈ A) ∨ (n = zfNat 3 ∧ z ∈ E₀)) (I ∪ K) (zfNat 4)
  have hX : X ∈ W := pairSep_mem (by zfdef) (hsub hL) (hsub h3)
  have hI1 : HasInjectionIn M.carrier I I := hasInjectionIn_of_subset h1 fun _ h ↦ h
  have hII := hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hω1
  have hK1 : HasInjectionIn M.carrier K I := hasInjectionIn_trans hKM (prod_mem h1 h1) h1
    (hasInjectionIn_prod_map h1 hω h1 h1 hI1 (hasInjectionIn_of_subset hω hω1)) hII
  have h31 : zfNat.{u} 4 ⊆ I := fun x hx ↦
    hω1 (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 4) hx)
  have hZ := prod_mem hL h3
  have hZ1 : HasInjectionIn M.carrier (ZFSet.prod (I ∪ K) (zfNat 4)) I :=
    hasInjectionIn_trans hZ (prod_mem h1 h1) h1 (hasInjectionIn_prod_map hL h3 h1 h1
      (hasInjectionIn_union_aleph1 h1 hKM hI1 hK1) (hasInjectionIn_of_subset h3 h31)) hII
  obtain ⟨E, hE, ⟨-, -⟩, α, hα, hEX⟩ := exists_smallName_of_small hcc hPs hG hZ (fun z hz ↦ by
    obtain ⟨x, hx, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz
    refine small_pair ?_ (hsm (h31 hn))
    rcases ZFSet.mem_union.mp hx with hx | hx
    · exact hsm hx
    · obtain ⟨i, hi, k, hk, rfl⟩ := ZFSet.mem_prod.mp hx
      exact small_pair (hsm hi) (hsm (hω1 hk))) hZ1 hX
  have hEs : insert ∅ E ∈ PartitionForcing.Small M.carrier := small_insert small_empty hE
  obtain ⟨β, hβ, hαβ, hen, hev⟩ := hst _ hEs (ZFSet.mem_insert ∅ E) α hα
  have hK := generic_upTo hG hβ
  let P := csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)
  let U := upTo (S := S) β G
  let N := (M.extend P hK).carrier
  have hNW : N ⊆ W := upTo_subset hG hβ
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have h1N : aleph1In N = I := iter_aleph1 hprop _ hK
  have hgK {p} : p ∈ genericSet P U ↔ p ∈ U := mem_genericSet hK.subset
  have hpair {p z : ZFSet.{u}} : ZFSet.pair p z ≠ ∅ := fun h ↦ by
    have : ({p} : ZFSet.{u}) ∈ ZFSet.pair p z := ZFSet.mem_pair.mpr (.inl rfl)
    exact ZFSet.notMem_empty _ (h ▸ this)
  -- The decoded sets.
  have key {z n : ZFSet.{u}} (hz : z ∈ I ∪ K) (hn : n ∈ zfNat.{u} 4) :
      (∃ p ∈ genericSet P U, ZFSet.pair p (ZFSet.pair z n) ∈ entry b β) ↔
        ZFSet.pair z n ∈ X := by
    rw [hEX β hβ hαβ _ (ZFSet.pair_mem_prod.mpr ⟨hz, hn⟩), hen]
    exact exists_congr fun p ↦ and_congr hgK (ZFSet.mem_insert_iff.trans (or_iff_right hpair))
  have hXi {z n : ZFSet.{u}} (hz : z ∈ I ∪ K) (hn : n ∈ zfNat.{u} 4) : ZFSet.pair z n ∈ X ↔
      (n = ∅ ∧ z ∈ Y) ∨ (n = zfNat 1 ∧ z ∈ B) ∨ (n = zfNat 2 ∧ z ∈ A) ∨
      (n = zfNat 3 ∧ z ∈ E₀) := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, h, h'⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact h'
    · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨z, hz, n, hn, rfl, h⟩
  have hne {a b : ℕ} (h : a ≠ b) : zfNat.{u} a ≠ zfNat b := fun h' ↦ h (zfNat_injective h')
  have h01 : (∅ : ZFSet.{u}) ≠ zfNat 1 := hne (a := 0) (by omega)
  have h02 : (∅ : ZFSet.{u}) ≠ zfNat 2 := hne (a := 0) (by omega)
  have h03 : (∅ : ZFSet.{u}) ≠ zfNat 3 := hne (a := 0) (by omega)
  have h12 : zfNat.{u} 1 ≠ zfNat 2 := hne (by omega)
  have h13 : zfNat.{u} 1 ≠ zfNat 3 := hne (by omega)
  have h23 : zfNat.{u} 2 ≠ zfNat 3 := hne (by omega)
  have h0n : (∅ : ZFSet.{u}) ∈ zfNat.{u} 4 :=
    show zfNat.{u} 0 ∈ zfNat 4 from zfNat_mem_iff.mpr (by omega)
  have hYd : target I (entry b β) (genericSet P U) = Y := ZFSet.ext fun i ↦ by
    refine ZFSet.mem_sep.trans ⟨fun ⟨hi, h⟩ ↦ ?_, fun hi ↦ ⟨hYI hi, ?_⟩⟩
    · have hi' : i ∈ I ∪ K := ZFSet.mem_union.mpr (.inl hi)
      rw [key hi' h0n, hXi hi' h0n] at h
      simpa [h01, h02, h03] using h
    · have hi' : i ∈ I ∪ K := ZFSet.mem_union.mpr (.inl (hYI hi))
      rw [key hi' h0n, hXi hi' h0n]
      exact .inl ⟨rfl, hi⟩
  have hBd : part K (zfNat 1) (entry b β) (genericSet P U) = B := ZFSet.ext fun z ↦ by
    refine ZFSet.mem_sep.trans ⟨fun ⟨hz, h⟩ ↦ ?_, fun hz ↦ ⟨hBK hz, ?_⟩⟩
    · have hz' : z ∈ I ∪ K := ZFSet.mem_union.mpr (.inr hz)
      rw [key hz' (zfNat_mem_iff.mpr (by omega)), hXi hz' (zfNat_mem_iff.mpr (by omega))] at h
      simpa [h01.symm, h12, h13] using h
    · have hz' : z ∈ I ∪ K := ZFSet.mem_union.mpr (.inr (hBK hz))
      rw [key hz' (zfNat_mem_iff.mpr (by omega)), hXi hz' (zfNat_mem_iff.mpr (by omega))]
      exact .inr (.inl ⟨rfl, hz⟩)
  have hAd : part K (zfNat 2) (entry b β) (genericSet P U) = A := ZFSet.ext fun z ↦ by
    refine ZFSet.mem_sep.trans ⟨fun ⟨hz, h⟩ ↦ ?_, fun hz ↦ ⟨hAK hz, ?_⟩⟩
    · have hz' : z ∈ I ∪ K := ZFSet.mem_union.mpr (.inr hz)
      rw [key hz' (zfNat_mem_iff.mpr (by omega)), hXi hz' (zfNat_mem_iff.mpr (by omega))] at h
      simpa [h02.symm, h12.symm, h23] using h
    · have hz' : z ∈ I ∪ K := ZFSet.mem_union.mpr (.inr (hAK hz))
      rw [key hz' (zfNat_mem_iff.mpr (by omega)), hXi hz' (zfNat_mem_iff.mpr (by omega))]
      exact .inr (.inr (.inl ⟨rfl, hz⟩))
  have hEd : ZFSet.sep (fun i ↦ ∃ p ∈ genericSet P U, ZFSet.pair p (ZFSet.pair i (zfNat 3)) ∈
      entry b β) I = E₀ := ZFSet.ext fun i ↦ by
    refine ZFSet.mem_sep.trans ⟨fun ⟨hi, h⟩ ↦ ?_, fun hi ↦ ⟨hE₀I hi, ?_⟩⟩
    · have hi' : i ∈ I ∪ K := ZFSet.mem_union.mpr (.inl hi)
      rw [key hi' (zfNat_mem_iff.mpr (by omega)), hXi hi' (zfNat_mem_iff.mpr (by omega))] at h
      simpa [h03.symm, h13.symm, h23.symm] using h
    · have hi' : i ∈ I ∪ K := ZFSet.mem_union.mpr (.inl (hE₀I hi))
      rw [key hi' (zfNat_mem_iff.mpr (by omega)), hXi hi' (zfNat_mem_iff.mpr (by omega))]
      exact .inr (.inr (.inr ⟨rfl, hi⟩))
  -- The generic object of the stage separates.
  obtain ⟨H, hH, hsubW⟩ := exists_step hG hβ
  have hcN : entry b β ∈ N := hen.symm ▸ hMN (trans small_mem hEs)
  have hgN : genericSet P U ∈ N := genericSet_mem_genericExtension _ hK.toIsFilter
  have hBN := part_mem (n := zfNat.{u} 1) (hMN hKM) (zfNat_mem 1) hcN hgN
  have hn3N : zfNat.{u} 3 ∈ N := zfNat_mem 3
  have h1N' : I ∈ N := hMN h1
  have hEN : E₀ ∈ N := hEd ▸ sep_mem_of_definable (by zfdef) h1N'
  have hgate : gate N I B₀ (part K (zfNat 1) (entry b β) (genericSet P U))
      (part K (zfNat 2) (entry b β) (genericSet P U)) = A :=
    (gate_eq (hBd.symm ▸ hag.imp_right fun h ↦ ⟨E₀, hEN, h⟩)).trans hAd
  have hAN' := part_mem (n := zfNat.{u} 2) (hMN hKM) (zfNat_mem 2) hcN hgN
  have hAN := gate_mem (I := I) (B₀ := B₀) (B := part K (zfNat 1) (entry b β) (genericSet P U))
    hAN'
  have hYN := target_mem (hMN h1) hcN hgN
  have hev' : (csIterStageQ M S hβ).eval hK =
      codePoset N (hMN h1) hBN hAN (hMN he) hYN mode :=
    (hev U hK).trans (mixPoset_code (hc := hcN) (hg := hgN) (hen.symm ▸ ZFSet.mem_insert ∅ E))
  have hS : Setting N (part K (zfNat 1) (entry b β) (genericSet P U))
      (gate N I B₀ (part K (zfNat 1) (entry b β) (genericSet P U))
        (part K (zfNat 2) (entry b β) (genericSet P U))) e
      (target I (entry b β) (genericSet P U)) mode := by
    refine ⟨hBN, hAN, hMN he, hYN, hcode, ?_⟩
    rw [hgate, hBd, h1N]
    exact hT.down hNW
  revert hH
  rw [hev']
  intro hH hsubW
  obtain ⟨P', hP', hs⟩ := hS.exists_separates (M.extend P hK) h1N.symm hH
  rw [hgate, hYd] at hs
  exact ⟨P', hsubW hP', hs⟩

end TopologyByExample.Forcing.TowerCoding
