/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnCover.Columns
public import TopologyByExample.Forcing.IndependentSplitting.LimitStep
public import TopologyByExample.Forcing.IndependentSplitting.Cohen
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Covering rows after a step with finite supports

Suppose the rows missed by a stationary set in the extension have a countable bound.
Reflect the stationary set to one in the ground model, via conditions with late supports.
A missed row only meets a bounded part of the reflected set, since otherwise one of the
witnessing conditions is compatible with the condition forcing that the row is missed.
Hence we can apply the covering property to a common tail of the reflected set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Book CccPrecaliber IndependentSplitting

/-- Every stationary set of columns meets all sufficiently late rows. -/
def BoundedMisses (N : Set ZFSet.{u}) [TransitiveModel N] (W : ZFSet.{u}) : Prop :=
  ∀ S ∈ N, IsStationaryIn N S → ∃ α ∈ aleph1In N,
    ∀ d ∈ aleph1In N, ¬ MeetsColumn W d S → d ∈ α

/-- Every row below `α` hit by a suitable old stationary set is also hit by `S`. -/
def ReflectsColumns (N : Set ZFSet.{u}) [TransitiveModel N] (W α S : ZFSet.{u}) : Prop :=
  ∃ T ∈ N, IsStationaryIn N T ∧ ∀ d ∈ α, MeetsColumn W d T → MeetsColumn W d S

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
  {P R S T W Y σ α δ : ZFSet.{u}} {H : Set ZFSet.{u}}

/-- Reflect the missed rows to a stationary set of the smaller model. -/
theorem ColumnCover.of_stationary (hc : ColumnCover N W) (hN : N ⊆ N')
    (h1 : aleph1In N' = aleph1In N)
    (hT : T ∈ N) (hTs : IsStationaryIn N T)
    (h : ∀ d ∈ aleph1In N, ¬ MeetsColumn W d S → ¬ MeetsColumn W d T) :
    ∃ K ∈ finSubsetsIn N' (aleph1In N'),
      ∀ d ∈ aleph1In N', MeetsColumn W d K ∨ MeetsColumn W d S := by
  obtain ⟨K, hK, hh⟩ := hc T hT hTs
  rw [h1]
  exact ⟨K, fin_up hN aleph1In_mem hK, fun d hd ↦ or_iff_not_imp_right.mpr fun hn ↦
    (hh d hd).resolve_right (h d hd hn)⟩

theorem ReflectsColumns.cover (h : ReflectsColumns N W α S) (hc : ColumnCover N W)
    (hN : N ⊆ N') (h1 : aleph1In N' = aleph1In N)
    (hb : ∀ d ∈ aleph1In N', ¬ MeetsColumn W d S → d ∈ α) :
    ∃ K ∈ finSubsetsIn N' (aleph1In N'),
      ∀ d ∈ aleph1In N', MeetsColumn W d K ∨ MeetsColumn W d S := by
  obtain ⟨T, hT, hTs, hm⟩ := h
  rw [h1] at hb
  exact hc.of_stationary hN h1 hT hTs fun d hd hn ↦ mt (hm d (hb d hd hn)) hn

theorem ReflectsColumns.of_supports (hW : W ∈ N) (hα : α ∈ aleph1In N')
    (hX : IsGenExt N N' P R H) (hs : HasSupports N P R σ) (hY : Y ∈ N)
    (hT : IsTable P R H (aleph1In N) S Y) (hS : S ∈ N')
    (hst : IsStationaryIn N (ZFSet.sep (fun γ ↦ ∃ p ∈ P, ZFSet.pair p γ ∈ Y ∧
      ∀ η ∈ γ, ZFSet.pair p η ∉ σ) (aleph1In N))) :
    ReflectsColumns N W α S := by
  have hP := hX.P_mem
  have hσ := hs.mem
  have hN := hX.subset_model
  have h1 := hX.aleph1_eq
  have hO := aleph1In_mem (M := N)
  let A := ZFSet.sep (fun γ ↦ ∃ p ∈ P, ZFSet.pair p γ ∈ Y ∧ ∀ η ∈ γ, ZFSet.pair p η ∉ σ)
    (aleph1In N)
  have hA : A ∈ N := sep_mem_of_definable (by tvdef) hO
  have hA' := hN hA
  have hW' := hN hW
  obtain ⟨ξ, hξ, hξb⟩ := exists_countable_bound (trans aleph1In_mem hα)
    (isCountableIn_of_mem_aleph1In hα) (R := fun d β ↦ MeetsColumn W d S ∨
      ∀ γ ∈ A, β ∈ γ → ZFSet.pair d γ ∉ W) (by unfold MeetsColumn; tvdef) fun d hd ↦ by
      by_cases hh : MeetsColumn W d S
      · exact ⟨_, zero_mem_aleph1, .inl hh⟩
      have hdO : d ∈ aleph1In N := h1 ▸ mem_aleph1_trans hd hα
      have hdN := trans hO hdO
      obtain ⟨p, hp, hp₀⟩ := hX.exists_avoiding
        (Φ := fun p ↦ ∃ γ ∈ aleph1In N, ZFSet.pair d γ ∈ W ∧ ZFSet.pair p γ ∈ Y) (by tvdef)
        fun p hp ⟨γ, hγ, hdγ, hpγ⟩ ↦ hh ⟨γ, (hT.mem_iff γ hγ).mpr ⟨p, hp, hpγ⟩, hdγ⟩
      have hpP := hX.subset p hp
      obtain ⟨β, hβ, hpβ⟩ := hs.exists_bound hpP
      refine ⟨β, h1.symm ▸ hβ, .inr fun γ hγ hβγ hdγ ↦ ?_⟩
      obtain ⟨hγ, q, hq, hqγ, hqs⟩ := ZFSet.mem_sep.mp hγ
      obtain ⟨r, hr, hrp, hrq, -⟩ := hs.amalg p hpP q hq fun η hη ↦
        hqs η (mem_aleph1In_trans hγ (hpβ η hη) hβγ)
      exact hp₀ r hr hrp ⟨γ, hγ, hdγ, hT.mono q hq r hr γ hrq hqγ⟩
  rw [h1] at hξ
  have hξN := trans hO hξ
  refine ⟨_, sep_mem_of_definable (by tvdef) hA, hst.above hξ, fun d hd ⟨γ, hγ, hdγ⟩ ↦ ?_⟩
  obtain ⟨hγ, hξγ⟩ := ZFSet.mem_sep.mp hγ
  obtain ⟨β, hβ, hh⟩ := hξb d hd
  exact hh.resolve_right fun h ↦ h γ hγ (mem_aleph1In_trans (hst.1 hγ) hβ hξγ) hdγ

/-- Cohen forcing on `ω₁`, for rows missed only boundedly often. -/
theorem ColumnCover.cohen (hc : ColumnCover N W) (hW : W ∈ N) (hb : BoundedMisses N' W)
    (hX : IsGenExt N N' (IndependentSplitting.cohen N) (cohenLe N) H)
    (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H) : ColumnCover N' W := by
  intro S hS hSs
  obtain ⟨Y, hY, hT⟩ := hX.exists_table hS
  have hYN := hX.subset_model hY
  obtain ⟨r, hr, hs⟩ := hX.exists_root hH (Φ := fun p γ ↦ ZFSet.pair p γ ∈ Y) (by tvdef) hS hSs
    fun γ hγ ↦ (hT.mem_iff γ (hX.aleph1_eq ▸ hSs.1 hγ)).mp hγ
  obtain ⟨α, hα, hm⟩ := hb S hS hSs
  exact (ReflectsColumns.of_supports hW hα (hX.below hr)
    (hasSupports_cohen (hX.subset r hr)) hY (hX.isTable_below hr hT) hS hs).cover
      hc hX.subset_model hX.aleph1_eq hm

variable {M : CTM.{u}} {U : BookFrame M} {B : Book M U} {G : Set ZFSet.{u}} {ζ : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

/-- At a finite support limit, reflect the columns into a sufficiently late stage. -/
theorem ReflectsColumns.limit [Book.Ccc B] (hα : α ∈ aleph2In M.carrier)
    (hl : IsLim α) (hζ : ζ ∈ α) (hW : W ∈ St hG (B.index_of_mem (B.index_lt hα) hζ))
    (hδ : δ ∈ aleph1In (St hG (B.index_lt hα))) (hS : S ∈ St hG (B.index_lt hα))
    (hSs : IsStationaryIn (St hG (B.index_lt hα)) S) :
    ∃ (ξ : ZFSet.{u}) (hξ : ξ ∈ α), ζ ∈ ξ ∧
      ReflectsColumns (St hG (B.index_of_mem (B.index_lt hα) hξ)) W δ S := by
  have hα' := B.index_lt hα
  obtain ⟨i, hiM, hif, hii⟩ := exists_stage_injection hα
  obtain ⟨E, hE, hT⟩ := exists_ground_table hG hα' hS
  have hE' := ground_subset hG hα' hE
  have h1 := aleph1_st hG hα'
  obtain ⟨ξ, hξ, hζξ, hs⟩ := exists_reflect hG hα hl hζ hiM hif hii
    (Φ := fun p γ ↦ ZFSet.pair p γ ∈ E) (by tvdef) hS hSs fun γ hγ ↦
      ((hT ∅).mem_iff γ (h1 ▸ hSs.1 hγ)).mp hγ
  have hξ' := B.index_of_mem hα' hξ
  have hsub := B.subset_of_mem hα' hξ
  have h2 := aleph1_st hG hξ'
  have hT' := hT (quot G hξ' α)
  rw [← h2] at hT' hif
  exact ⟨ξ, hξ, hζξ, .of_supports (st_mono hG hξ' _ (B.subset_of_mem hξ' hζξ)
    hW) hδ (isGenExt_quot hG hξ' hα' hsub) (hasSupports_quot hG hξ' hα' hsub hiM (h2 ▸ hif))
      (ground_subset hG hξ' hE) hT' hS (h2 ▸ hs)⟩

/-- A finite support limit of stages preserving the covering property. -/
theorem ColumnCover.limit [Book.Ccc B] (hα : α ∈ aleph2In M.carrier)
    (hl : IsLim α) (hζ : ζ ∈ α) (hW : W ∈ St hG (B.index_of_mem (B.index_lt hα) hζ))
    (hb : BoundedMisses (St hG (B.index_lt hα)) W)
    (hc : ∀ (ξ : ZFSet.{u}) (hξ : ξ ∈ α), ζ ∈ ξ →
      ColumnCover (St hG (B.index_of_mem (B.index_lt hα) hξ)) W) :
    ColumnCover (St hG (B.index_lt hα)) W := by
  intro S hS hSs
  obtain ⟨δ, hδ, hm⟩ := hb S hS hSs
  obtain ⟨ξ, hξ, hζξ, h⟩ := ReflectsColumns.limit hG hα hl hζ hW hδ hS hSs
  have hα' := B.index_lt hα
  have hξ' := B.index_of_mem hα' hξ
  exact h.cover (hc ξ hξ hζξ) (st_mono hG hα' hξ' (B.subset_of_mem hα' hξ))
    ((aleph1_st hG hα').trans (aleph1_st hG hξ').symm) hm

end TopologyByExample.Forcing
