/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import Mathlib.Data.Finset.Max
import Mathlib.Data.Set.Card
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.CoherentTree.Antichains
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinPair.Coherent

/-!
# A dichotomy for relations between uncountable sets

Let `W` be a definable relation between two uncountable sets `A` and `Z` of a transitive model.
Either there are uncountable subsets `A'` of `A` and `Z'` of `Z` such that each member of `A'` is
related to only countably many members of `Z'`, or there is an uncountable subset `A'` of `A` such
that the members of each finite subset of `A'` have uncountably many common relatives in `Z`.

If the first alternative fails, then for each countable subset `C` of `A` some new member of `A` can
be added to all finite subsets of `C` with uncountably many common relatives, so that these again
have uncountably many common relatives. The set `A'` is obtained by a recursion of length `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentNormality

open TransitiveModel SouslinPair CoherentTree

variable {K : Set ZFSet.{u}} [TransitiveModel K] {A Z : ZFSet.{u}}
  {W : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The members of `H` have a common relative in `Z` outside each countable set. -/
@[expose] def ManyCommon (K : Set ZFSet.{u}) (W : ZFSet.{u} → ZFSet.{u} → Prop)
    (Z H : ZFSet.{u}) : Prop :=
  ∀ P ∈ K, IsCountableIn K P → ∃ z ∈ Z, z ∉ P ∧ ∀ a ∈ H, W a z

/-- The members of `H` and `y` have a common relative in `Z` outside each countable set. -/
private def ManyCommonWith (K : Set ZFSet.{u}) (W : ZFSet.{u} → ZFSet.{u} → Prop)
    (Z H y : ZFSet.{u}) : Prop :=
  ∀ P ∈ K, IsCountableIn K P → ∃ z ∈ Z, z ∉ P ∧ W y z ∧ ∀ a ∈ H, W a z

/-- One step of the construction. -/
private theorem exists_next (hA : A ∈ K) (hAu : ¬ IsCountableIn K A) (hZ : Z ∈ K)
    (hW : Definable2 K W)
    (hno : ∀ A' ∈ K, A' ⊆ A → ¬ IsCountableIn K A' → ∀ Z' ∈ K, Z' ⊆ Z → ¬ IsCountableIn K Z' →
      ∃ a ∈ A', ¬ IsCountableIn K (ZFSet.sep (fun z ↦ W a z) Z')) {C : ZFSet.{u}} (hC : C ∈ K)
    (hCc : IsCountableIn K C) :
    ∃ y ∈ A, y ∉ C ∧ ∀ H ∈ K, H ⊆ C → IsFiniteIn K H → ManyCommon K W Z H →
      ManyCommonWith K W Z H y := by
  by_contra hn
  push Not at hn
  have hc := definable1_isCountableIn (M := K)
  let A₁ := ZFSet.sep (fun a ↦ a ∉ C) A
  have hA₁ : A₁ ∈ K := sep_mem_of_definable (by zfdef) hA
  have hA₁u : ¬ IsCountableIn K A₁ := fun h ↦ hAu (isCountableIn_of_subset hA (union_mem hA₁ hC)
    (fun a ha ↦ ZFSet.mem_union.mpr (by
      by_cases h : a ∈ C
      exacts [.inr h, .inl (ZFSet.mem_sep.mpr ⟨ha, h⟩)])) (isCountableIn_union hA₁ hC h hCc))
  have hF := b3FinSubsetsIn_mem hC
  have hFc : IsCountableIn K (b3FinSubsetsIn K C) := b3_hasInjectionIn_finSubsetsIn hC omega_mem
    (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) hCc
  have hR : Definable2 K fun y H ↦ ManyCommon K W Z H ∧ ¬ ManyCommonWith K W Z H y := by
    unfold ManyCommon ManyCommonWith
    zfdef [hc, hW]
  obtain ⟨H, hH, hu⟩ := exists_uncountable_class hA₁ hF hFc hA₁u hR fun y hy ↦ by
    obtain ⟨hy, hyC⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨H, hH, hHC, hHf, hm, hw⟩ := hn y hy hyC
    exact ⟨H, (mem_b3FinSubsetsIn hC).mpr ⟨hH, hHC, hHf⟩, hm, hw⟩
  have hHK := trans hF hH
  let A' := ZFSet.sep (fun y ↦ ManyCommon K W Z H ∧ ¬ ManyCommonWith K W Z H y) A₁
  have hA' : A' ∈ K := sep_mem_of_definable (by
    unfold ManyCommon ManyCommonWith
    zfdef [hc, hW]) hA₁
  let Z' := ZFSet.sep (fun z ↦ ∀ a ∈ H, W a z) Z
  have hZ' : Z' ∈ K := sep_mem_of_definable (by zfdef [hW]) hZ
  obtain ⟨a₀, ha₀⟩ : ∃ a, a ∈ A' := by
    by_contra h
    push Not at h
    exact hu (show IsCountableIn K A' from (ZFSet.eq_empty A').mpr h ▸ isCountableIn_empty)
  have hm := (ZFSet.mem_sep.mp ha₀).2.1
  obtain ⟨a, ha, h⟩ := hno A' hA' (fun a ha ↦ (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp ha).1).1) hu
    Z' hZ' ZFSet.sep_subset fun h ↦ by
      obtain ⟨z, hz, hzP, h⟩ := hm Z' hZ' h
      exact hzP (ZFSet.mem_sep.mpr ⟨hz, h⟩)
  refine (ZFSet.mem_sep.mp ha).2.2 fun P hP hPc ↦ ?_
  have haK := trans hA' ha
  by_contra hno
  push Not at hno
  refine h (isCountableIn_of_subset (sep_mem_of_definable (by zfdef [hW]) hZ') hP
    (fun z hz ↦ ?_) hPc)
  obtain ⟨hz, haz⟩ := ZFSet.mem_sep.mp hz
  obtain ⟨hz, hHz⟩ := ZFSet.mem_sep.mp hz
  by_contra hzP
  obtain ⟨a', ha', h'⟩ := hno z hz hzP haz
  exact h' (hHz a' ha')

/-- **Dichotomy.** For a definable relation between two uncountable sets, either there are
uncountable subsets such that each member of the first is related to countably many members of the
second, or there is an uncountable subset of the first set whose finite subsets have uncountably
many common relatives. -/
theorem exists_sparse_or_common (hA : A ∈ K) (hAu : ¬ IsCountableIn K A) (hZ : Z ∈ K)
    (hZu : ¬ IsCountableIn K Z) (hW : Definable2 K W) :
    (∃ A' ∈ K, A' ⊆ A ∧ ¬ IsCountableIn K A' ∧ ∃ Z' ∈ K, Z' ⊆ Z ∧ ¬ IsCountableIn K Z' ∧
      ∀ a ∈ A', IsCountableIn K (ZFSet.sep (fun z ↦ W a z) Z')) ∨
    ∃ A' ∈ K, A' ⊆ A ∧ ¬ IsCountableIn K A' ∧ ∀ H ∈ K, H ⊆ A' → Set.Finite {x | x ∈ H} →
      ManyCommon K W Z H := by
  refine or_iff_not_imp_left.mpr fun hn ↦ ?_
  have hno : ∀ A' ∈ K, A' ⊆ A → ¬ IsCountableIn K A' → ∀ Z' ∈ K, Z' ⊆ Z → ¬ IsCountableIn K Z' →
      ∃ a ∈ A', ¬ IsCountableIn K (ZFSet.sep (fun z ↦ W a z) Z') := by
    intro A' hA' hs hu Z' hZ' hs' hu'
    by_contra h
    push Not at h
    exact hn ⟨A', hA', hs, hu, Z', hZ', hs', hu', h⟩
  have hc := definable1_isCountableIn (M := K)
  have hf := definable1_isFiniteIn (M := K)
  have hκ := aleph1In_mem (M := K)
  have ho := isOrdinal_aleph1In (M := K)
  let Step (α r y : ZFSet.{u}) : Prop := (∀ γ ∈ α, ZFSet.pair γ y ∉ r) ∧
    ∀ H ∈ K, (∀ a ∈ H, ∃ γ ∈ α, ZFSet.pair γ a ∈ r) → IsFiniteIn K H → ManyCommon K W Z H →
      ManyCommonWith K W Z H y
  have hStep : Definable3 K Step := by
    unfold Step ManyCommon ManyCommonWith
    zfdef [hc, hf, hW]
  obtain ⟨a₀, ha₀⟩ : ∃ a, a ∈ A := by
    by_contra h
    push Not at h
    exact hAu ((ZFSet.eq_empty A).mpr h ▸ isCountableIn_empty)
  obtain ⟨f, hf, hfs⟩ := exists_ord_seq_of_step hκ ho hA ha₀ hStep fun α hα r hr hrf _ ↦ by
    have hrr := ran_mem hr
    have hαK := trans hκ hα
    have hrc : IsCountableIn K (ran r) := by
      refine countable_of_relation hrr hαK (isCountableIn_of_mem_aleph1In hα)
        (R := fun y γ ↦ ZFSet.pair γ y ∈ r) (by zfdef) (fun y hy ↦ ?_) fun y _ y' _ γ _ h h' ↦
          (isFunction_of_isFunc hrf).2 _ _ _ h h'
      obtain ⟨γ, h⟩ := mem_ran.mp hy
      exact ⟨γ, (ZFSet.pair_mem_prod.mp (hrf.1 h)).1, h⟩
    obtain ⟨y, hy, hyr, h⟩ := exists_next hA hAu hZ hW hno hrr hrc
    exact ⟨y, hy, fun γ _ hγ ↦ hyr (mem_ran.mpr ⟨γ, hγ⟩), fun H hH hHr hHf hm ↦ h H hH
      (fun a ha ↦ let ⟨γ, _, h⟩ := hHr a ha; mem_ran.mpr ⟨γ, h⟩) hHf hm⟩
  obtain ⟨hfK, hff⟩ := (TransitiveModel.mem_funsIn hκ hA).mp hf
  have hfn := isFunction_of_isFunc hff
  have hfv {γ} (hγ : γ ∈ aleph1In K) : ZFSet.pair γ (apply f γ) ∈ f :=
    pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ hγ)
  have hidx {a} (ha : a ∈ ran f) : ∃ γ ∈ aleph1In K, ZFSet.pair γ a ∈ f :=
    let ⟨γ, h⟩ := mem_ran.mp ha
    ⟨γ, (ZFSet.pair_mem_prod.mp (hff.1 h)).1, h⟩
  -- different indices give different values
  have hinj {γ δ y} (hγ : ZFSet.pair γ y ∈ f) (hδ : ZFSet.pair δ y ∈ f) (h : γ ∈ δ) : False := by
    have hδκ := (ZFSet.pair_mem_prod.mp (hff.1 hδ)).1
    refine (hfs δ hδκ).1 γ h ?_
    rw [apply_eq_of_mem hfn hδ]
    exact pair_mem_restrict.mpr ⟨hγ, h⟩
  refine ⟨ran f, ran_mem hfK, fun y hy ↦ ?_, fun h ↦ ?_, ?_⟩
  · obtain ⟨γ, -, h⟩ := hidx hy
    exact (ZFSet.pair_mem_prod.mp (hff.1 h)).2
  · refine not_isCountableIn_aleph1In (M := K) (countable_of_relation hκ (ran_mem hfK) h
      (R := fun γ y ↦ ZFSet.pair γ y ∈ f) (by zfdef)
      (fun γ hγ ↦ ⟨_, mem_ran.mpr ⟨_, hfv hγ⟩, hfv hγ⟩) fun γ hγ δ hδ y _ h h' ↦ ?_)
    rcases (ho.mem hγ).mem_trichotomous (ho.mem hδ) with hlt | heq | hlt
    · exact (hinj h h' hlt).elim
    · exact heq
    · exact (hinj h' h hlt).elim
  intro H hH hHr hHf
  induction hn : Set.ncard {x | x ∈ H} using Nat.strong_induction_on generalizing H with
  | _ n ih =>
  rcases ZFSet.eq_empty_or_nonempty H with rfl | ⟨a₁, ha₁⟩
  · intro P hP hPc
    obtain ⟨z, hz, hzP⟩ : ∃ z ∈ Z, z ∉ P := by
      by_contra h
      push Not at h
      exact hZu (isCountableIn_of_subset hZ hP h hPc)
    exact ⟨z, hz, hzP, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  -- the member of largest index
  choose! i hi hif using fun a (ha : a ∈ H) ↦ hidx (hHr ha)
  obtain ⟨a, ha, hmax⟩ := hHf.toFinset.exists_max_image (fun a ↦ (i a).rank)
    ⟨a₁, hHf.mem_toFinset.mpr ha₁⟩
  replace ha := hHf.mem_toFinset.mp ha
  replace hmax (x) (hx : x ∈ H) := hmax x (hHf.mem_toFinset.mpr hx)
  have haK := trans hH ha
  let H' := ZFSet.sep (fun x ↦ x ≠ a) H
  have hH' : H' ∈ K := sep_mem_of_definable (by zfdef) hH
  have hsub : {x | x ∈ H'} ⊆ {x | x ∈ H} := fun x hx ↦ (ZFSet.mem_sep.mp hx).1
  have hlt : Set.ncard {x | x ∈ H'} < n := by
    rw [← hn]
    exact Set.ncard_lt_ncard (Set.ssubset_iff_of_subset hsub |>.mpr
      ⟨a, ha, fun h ↦ (ZFSet.mem_sep.mp h).2 rfl⟩) hHf
  have hm := ih _ hlt H' hH' (fun x hx ↦ hHr (hsub hx)) (hHf.subset hsub) rfl
  have hst := (hfs (i a) (hi a ha)).2 H' hH' (fun x hx ↦ ?_)
    (CohenSymmetry.finite_in hH' (hHf.subset hsub)) hm
  · rw [apply_eq_of_mem hfn (hif a ha)] at hst
    intro P hP hPc
    obtain ⟨z, hz, hzP, haz, h⟩ := hst P hP hPc
    refine ⟨z, hz, hzP, fun x hx ↦ ?_⟩
    by_cases hxa : x = a
    · exact hxa ▸ haz
    · exact h x (ZFSet.mem_sep.mpr ⟨hx, hxa⟩)
  · obtain ⟨hx, hxa⟩ := ZFSet.mem_sep.mp hx
    refine ⟨i x, ?_, pair_mem_restrict.mpr ⟨hif x hx, ?_⟩⟩ <;>
    · rcases (ho.mem (hi x hx)).mem_trichotomous (ho.mem (hi a ha)) with hlt | heq | hlt
      · exact hlt
      · exact (hxa (hfn.2 _ _ _ (hif x hx) (heq ▸ hif a ha))).elim
      · exact ((hmax x hx).not_gt (ZFSet.rank_lt_of_mem hlt)).elim

end TopologyByExample.Forcing.CoherentNormality
