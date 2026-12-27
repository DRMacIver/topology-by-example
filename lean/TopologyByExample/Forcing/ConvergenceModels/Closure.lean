/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneUnions
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.CohenSymmetry.Sequence
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Small sets closed under an operation on countable sets

Let `R` be a definable relation in a model of CH such that every countable subset of a set `X` is
related to another one. Then `X` has a subset of size at most `ℵ₁` such that each countable subset
of it is related to another one. It is the union of an increasing sequence of length `ω₁`: every
countable subset is contained in some term, and the next term contains the related sets.

The argument adapts the proof for ordinals below `ω₂` written by Codex (OpenAI's AI model) under
the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X : ZFSet.{u}}

/-- In a model of CH every definable total relation between countable subsets of `X` is total
between the countable subsets of some subset of `X` of size at most `ℵ₁`. -/
theorem exists_closed_subset (hCH : CHIn M) (hX : X ∈ M) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 M R) (h : ∀ s ∈ cntSubsetsIn M X, ∃ t ∈ cntSubsetsIn M X, R s t) :
    ∃ E ∈ M, E ⊆ X ∧ HasInjectionIn M E (aleph1In M) ∧
      ∀ s ∈ cntSubsetsIn M X, s ⊆ E → ∃ t ∈ cntSubsetsIn M X, t ⊆ E ∧ R s t := by
  have hc : cntSubsetsIn M X ∈ M := cntSubsetsIn_mem hX
  have h1 : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨g, hg, hgf, hgR⟩ := exists_selector_of_definable hc hc hR h
  let Y := ZFSet.sep (fun y ↦ HasInjectionIn M y (aleph1In M)) (powersetIn M X)
  have hinj : Definable1 M (fun y ↦ HasInjectionIn M y (aleph1In M)) := by
    have : Definable1 M (fun y ↦ ∃ f ∈ M, IsInjection y (aleph1In M) f) := by
      unfold IsInjection
      zfdef
    exact this.of_iff fun _ _ ↦ Iff.rfl
  have hY : Y ∈ M := sep_mem_of_definable hinj (powersetIn_mem hX)
  have mem_Y {y : ZFSet.{u}} : y ∈ Y ↔ (y ∈ M ∧ y ⊆ X) ∧ HasInjectionIn M y (aleph1In M) :=
    ZFSet.mem_sep.trans (and_congr_left fun _ ↦ mem_powersetIn hX)
  let Step (ξ r y : ZFSet.{u}) : Prop := ∀ j ∈ ξ, ∀ x ∈ Y, ZFSet.pair j x ∈ r →
    x ⊆ y ∧ ∀ s ∈ cntSubsetsIn M X, s ⊆ x → ∀ t ∈ cntSubsetsIn M X, ZFSet.pair s t ∈ g → t ⊆ y
  have hStep : Definable3 M Step := by
    unfold Step
    zfdef
  obtain ⟨f, hf, hfs⟩ := exists_ord_seq_of_step (a₀ := ∅) h1 isOrdinal_aleph1In hY
    (mem_Y.mpr ⟨⟨empty_mem M, ZFSet.empty_subset _⟩,
      hasInjectionIn_of_subset (empty_mem M) (ZFSet.empty_subset _)⟩) hStep (by
    intro ξ hξ r hr hrf _
    have hξM := trans h1 hξ
    have hran {y : ZFSet.{u}} (hy : y ∈ ran r) : y ∈ Y := by
      obtain ⟨j, hj⟩ := mem_ran.mp hy
      exact (ZFSet.pair_mem_prod.mp (hrf.1 hj)).2
    let W := ZFSet.sUnion (ran r)
    have hW : W ∈ M := sUnion_mem (ran_mem hr)
    have hWX : W ⊆ X := fun x hx ↦ by
      obtain ⟨y, hy, hx⟩ := ZFSet.mem_sUnion.mp hx
      exact (mem_Y.mp (hran hy)).1.2 hx
    have hWs : SmallIn M W := hasInjectionIn_sUnion_of_aleph1 (ran_mem hr)
      (smallIn_of_isCountableIn (ran_mem hr) (isCountableIn_of_hasInjectionIn (ran_mem hr) hξM
        (hasInjectionIn_ran_of_func hξM hr hrf) (isCountableIn_of_mem_aleph1In hξ)))
      fun y hy ↦ (mem_Y.mp (hran hy)).2
    have hcW : cntSubsetsIn M W ∈ M := cntSubsetsIn_mem hW
    have hcWX : cntSubsetsIn M W ⊆ cntSubsetsIn M X := fun s hs ↦ by
      obtain ⟨hs, hsW, hsc⟩ := (mem_cntSubsetsIn hW).mp hs
      exact (mem_cntSubsetsIn hX).mpr ⟨hs, hsW.trans hWX, hsc⟩
    let g' := restrict g (cntSubsetsIn M W)
    have hg' : g' ∈ M := restrict_mem hg hcW
    have hg'f : ZFSet.IsFunc (cntSubsetsIn M W) (cntSubsetsIn M X) g' :=
      isFunc_restrict_of_subset hgf hcWX
    have hranX {t : ZFSet.{u}} (ht : t ∈ ran g') : t ∈ cntSubsetsIn M X := by
      obtain ⟨s, hs⟩ := mem_ran.mp ht
      exact (ZFSet.pair_mem_prod.mp (hg'f.1 hs)).2
    let U := ZFSet.sUnion (ran g')
    have hU : U ∈ M := sUnion_mem (ran_mem hg')
    have hUs : SmallIn M U := hasInjectionIn_sUnion_of_aleph1 (ran_mem hg')
      (smallIn_ran (smallIn_countable_subsets hWs hW hCH) hcW hg' hg'f) fun t ht ↦ by
        have := (mem_cntSubsetsIn hX).mp (hranX ht)
        exact smallIn_of_isCountableIn this.1 this.2.2
    refine ⟨W ∪ U, mem_Y.mpr ⟨⟨union_mem hW hU, fun x hx ↦ ?_⟩,
      hasInjectionIn_union_aleph1 hW hU hWs hUs⟩, fun j hj x hx hjx ↦ ?_⟩
    · rcases ZFSet.mem_union.mp hx with hx | hx
      · exact hWX hx
      · obtain ⟨t, ht, hx⟩ := ZFSet.mem_sUnion.mp hx
        exact ((mem_cntSubsetsIn hX).mp (hranX ht)).2.1 hx
    · have hxW : x ⊆ W := fun z hz ↦ ZFSet.mem_sUnion.mpr ⟨x, mem_ran.mpr ⟨j, hjx⟩, hz⟩
      refine ⟨fun z hz ↦ ZFSet.mem_union.mpr (.inl (hxW hz)), fun s hs hsx t _ hst z hz ↦
        ZFSet.mem_union.mpr (.inr (ZFSet.mem_sUnion.mpr ⟨t, mem_ran.mpr ⟨s, ?_⟩, hz⟩))⟩
      have hs := (mem_cntSubsetsIn hX).mp hs
      exact pair_mem_restrict.mpr ⟨hst, (mem_cntSubsetsIn hW).mpr ⟨hs.1, hsx.trans hxW, hs.2.2⟩⟩)
  obtain ⟨hfM, hff⟩ := (mem_funsIn h1 hY).mp hf
  have hfY {i : ZFSet.{u}} (hi : i ∈ aleph1In M) := mem_Y.mp (apply_mem_codomain hff hi)
  have htr {i j : ZFSet.{u}} (hi : i ∈ aleph1In M) (hj : j ∈ i) : j ∈ aleph1In M :=
    isOrdinal_aleph1In.isTransitive _ hi hj
  have hinc {i j : ZFSet.{u}} (hi : i ∈ aleph1In M) (hj : j ∈ i) :=
    hfs i hi j hj _ (apply_mem_codomain hff (htr hi hj))
      (pair_mem_restrict.mpr ⟨pair_apply_mem_of_isFunc hff (htr hi hj), hj⟩)
  have hE {x : ZFSet.{u}} : x ∈ ZFSet.sUnion (ran f) ↔ ∃ i ∈ aleph1In M, x ∈ apply f i := by
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨y, hy, hx⟩
      obtain ⟨i, hi, rfl⟩ := (range_iff hff).mp hy
      exact ⟨i, hi, hx⟩
    · rintro ⟨i, hi, hx⟩
      exact ⟨_, (range_iff hff).mpr ⟨i, hi, rfl⟩, hx⟩
  refine ⟨ZFSet.sUnion (ran f), sUnion_mem (ran_mem hfM), fun x hx ↦ ?_,
    hasInjectionIn_sUnion_of_aleph1 (ran_mem hfM) (hasInjectionIn_ran_of_func h1 hfM hff)
      fun y hy ↦ ?_, fun s hs hsE ↦ ?_⟩
  · obtain ⟨i, hi, hx⟩ := hE.mp hx
    exact (hfY hi).1.2 hx
  · obtain ⟨i, hi, rfl⟩ := (range_iff hff).mp hy
    exact (hfY hi).2
  · obtain ⟨hsM, -, hsc⟩ := (mem_cntSubsetsIn hX).mp hs
    -- The countable set `s` is contained in one term.
    obtain ⟨k, hk, hkf, hkR⟩ := exists_selector_of_definable
      (P := fun x i ↦ ∃ y ∈ Y, ZFSet.pair i y ∈ f ∧ x ∈ y) hsM h1 (by zfdef) (by
        intro x hx
        obtain ⟨i, hi, hx⟩ := hE.mp (hsE hx)
        exact ⟨i, hi, _, apply_mem_codomain hff hi, pair_apply_mem_of_isFunc hff hi, hx⟩)
    obtain ⟨η, hη, hb⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hk) (fun i hi ↦ by
        obtain ⟨x, hx, rfl⟩ := (range_iff hkf).mp hi
        exact apply_mem_codomain hkf hx) (isCountableIn_of_hasInjectionIn (ran_mem hk) hsM
          (hasInjectionIn_ran_of_func hsM hk hkf) hsc)
    have hsη : s ⊆ apply f η := fun x hx ↦ by
      obtain ⟨y, -, hy, hxy⟩ := hkR x hx
      obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hff) hy
      exact (hinc hη (hb _ ((range_iff hkf).mpr ⟨x, hx, rfl⟩))).1 hxy
    have hη' := isLimitOrdinal_aleph1In.2.2 _ hη
    have ht := apply_mem_codomain hgf hs
    exact ⟨_, ht, fun x hx ↦ hE.mpr ⟨_, hη', (hinc hη' (ZFSet.mem_insert _ _)).2 s hs hsη _ ht
      (pair_apply_mem_of_isFunc hgf hs) hx⟩, hgR s hs⟩

end TopologyByExample.Forcing.SplittingColumns
