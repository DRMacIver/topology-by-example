/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.CohenSymmetry.Sequence
public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Closure below ω₂ for functions of countable subsets

Under CH, take an increasing sequence of length ω₁. Every countable
subset of its supremum is bounded by a term. The next term can be chosen
large enough to bound the function on all restrictions to the preceding one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {g S : ZFSet.{u}}

private theorem bounded_stage (hg : g ∈ M)
    (hf : ZFSet.IsFunc (aleph1In M) (aleph2In M) g)
    (hinc : ∀ η ∈ aleph1In M, ∀ ξ ∈ η, apply g ξ ∈ apply g η)
    (hSM : S ∈ M) (hsc : IsCountableIn M S) (hS : S ⊆ ZFSet.sUnion (ran g)) :
    ∃ η ∈ aleph1In M, S ⊆ apply g η := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hk : aleph2In M ∈ M := aleph2In_mem
  have hd : Definable2 M (fun x ξ ↦ ∃ y ∈ aleph2In M, ZFSet.pair ξ y ∈ g ∧ x ∈ y) :=
    DefinablePred.bex_const ht hk
      ((Delta0Pred.pair_mem_const ht hn hg 2 0).toDefinable.and (DefinablePred.mem hn 1 0))
  have h1 : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨f, hfm, hff, h⟩ := Singular.select_rel hSM h1 hd (by
    intro x hx
    obtain ⟨y, hy, hxy⟩ := ZFSet.mem_sUnion.mp (hS hx)
    obtain ⟨ξ, hξ⟩ := mem_ran.mp hy
    obtain ⟨hξ', hy'⟩ := ZFSet.pair_mem_prod.mp (hf.1 hξ)
    exact ⟨ξ, hξ', y, hy', hξ, hxy⟩)
  obtain ⟨η, hη, hb⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hfm)
    (fun _ hy ↦ by
      obtain ⟨_, hz⟩ := mem_ran.mp hy
      exact (ZFSet.pair_mem_prod.mp (hff.1 hz)).2)
    (isCountableIn_of_hasInjectionIn (ran_mem hfm) hSM
      (hasInjectionIn_ran_of_func hSM hfm hff) hsc)
  refine ⟨η, hη, fun x hx ↦ ?_⟩
  obtain ⟨y, _, hy, hxy⟩ := h x _ (pair_apply_mem_of_isFunc hff hx)
  have hξ := hb _ (mem_ran.mpr ⟨x, pair_apply_mem_of_isFunc hff hx⟩)
  have hxy' : x ∈ apply g (apply f x) := by
    rwa [apply_eq_of_mem (isFunction_of_isFunc hf) hy]
  exact (isOrdinal_aleph2In.mem (apply_mem_codomain hf hη)).isTransitive _
    (hinc η hη _ hξ) hxy'

/-- Under CH in the model, any internal function from countable subsets of ω₂
to ω₂ admits a cut closed under its values on countable subsets of the cut. -/
theorem closed_cut (hCH : CHIn M) {b : ZFSet.{u}} (hbM : b ∈ M)
    (hb : ZFSet.IsFunc (cntSubsetsIn M (aleph2In M)) (aleph2In M) b) :
    ∃ δ ∈ aleph2In M, ∀ S ∈ cntSubsetsIn M (aleph2In M),
      S ⊆ δ → apply b S ∈ δ := by
  let κ := aleph2In M
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hk : κ ∈ M := aleph2In_mem
  have ho : ZFSet.IsOrdinal κ := isOrdinal_aleph2In
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hc := cntSubsetsIn_mem hk
  let B (a v : ZFSet.{u}) := ∀ s ∈ cntSubsetsIn M κ, s ⊆ a →
    ∀ y ∈ κ, ZFSet.pair s y ∈ b → y ∈ v
  have hd : Definable2 M B :=
    DefinablePred.ball_const ht hc ((Delta0Pred.subset ht hn 0 1).toDefinable.imp
      (DefinablePred.ball_const ht hk ((Delta0Pred.pair_mem_const ht hn hbM 1 0).toDefinable.imp
        (DefinablePred.mem hn 0 3))))
  obtain ⟨f, hfm, hff, hf⟩ := Singular.select_rel hk hk hd (by
    intro a ha
    have ham := ht hk ha
    have hs : SmallIn M a := hasInjectionIn_of_mem_cardSuccIn h1 ha
    have hsub : cntSubsetsIn M a ⊆ cntSubsetsIn M κ := fun x hx ↦ by
      obtain ⟨hm, hxa, hcnt⟩ := (mem_cntSubsetsIn ham).mp hx
      exact (mem_cntSubsetsIn hk).mpr ⟨hm, fun _ h ↦ ho.isTransitive _ ha (hxa h), hcnt⟩
    obtain ⟨v, hv, h⟩ := exists_bound_of_smallIn (smallIn_countable_subsets hs ham hCH)
      (cntSubsetsIn_mem ham) hbM hb hsub
    refine ⟨v, hv, fun s hs' hsa y _ hy ↦ ?_⟩
    obtain ⟨hsm, _, hsc⟩ := (mem_cntSubsetsIn hk).mp hs'
    exact h s ((mem_cntSubsetsIn ham).mpr ⟨hsm, hsa, hsc⟩) y hy)
  obtain ⟨g, hgm, hgf, hg⟩ := separated_sequence h1 isOrdinal_aleph1In
    (ho.isTransitive _ aleph1In_mem_aleph2In) hfm hff (R := fun _ _ ↦ True)
    (DefinablePred.top hn) (fun β hβ ↦
      ⟨_, isLimitOrdinal_aleph2In.2.2 _ hβ, by simp, trivial⟩)
  have hinc (η : ZFSet.{u}) (hη : η ∈ aleph1In M) (ξ : ZFSet.{u}) (hξ : ξ ∈ η) :
      apply g ξ ∈ apply g η ∧ apply f (apply g ξ) ∈ apply g η := by
    obtain ⟨β, _, _, hβ, _, h⟩ := hg η hη
    have htrans := (ho.mem (apply_mem_codomain hgf hη)).isTransitive β hβ
    exact ⟨htrans (h ξ hξ).1, htrans (h ξ hξ).2⟩
  let δ := ZFSet.sUnion (ran g)
  have hran (x : ZFSet.{u}) (hx : x ∈ ran g) : x ∈ κ := by
    obtain ⟨_, hp⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hgf.1 hp)).2
  have hδo : ZFSet.IsOrdinal δ := isOrdinal_sUnion (fun x hx ↦ ho.mem (hran x hx))
  have hsmall : SmallIn M δ := hasInjectionIn_sUnion_of_aleph1 (ran_mem hgm)
    (hasInjectionIn_ran_of_func h1 hgm hgf)
    (fun x hx ↦ hasInjectionIn_of_mem_cardSuccIn h1 (hran x hx))
  have hδ : δ ∈ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hδo ho with h | h | h
    · exact h
    · exact (not_hasInjectionIn_aleph2In_aleph1In (M := M)
        ((show δ = aleph2In M from h) ▸ hsmall)).elim
    exact (not_hasInjectionIn_aleph2In_aleph1In (hasInjectionIn_trans hk
      (sUnion_mem (ran_mem hgm)) h1
      (hasInjectionIn_of_subset hk (hδo.isTransitive _ h)) hsmall)).elim
  refine ⟨δ, hδ, fun S hs hsd ↦ ?_⟩
  obtain ⟨hsm, _, hsc⟩ := (mem_cntSubsetsIn hk).mp hs
  obtain ⟨η, hη, hbound⟩ := bounded_stage hgm hgf
    (fun i hi j hj ↦ (hinc i hi j hj).1) hsm hsc hsd
  have hη' := isLimitOrdinal_aleph1In.2.2 _ hη
  have hz := (hinc _ hη' η (by simp)).2
  have hval := hf _ _ (pair_apply_mem_of_isFunc hff (apply_mem_codomain hgf hη)) S hs hbound _
    (apply_mem_codomain hb hs) (pair_apply_mem_of_isFunc hb hs)
  exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hgf hη'⟩,
    (ho.mem (apply_mem_codomain hgf hη')).isTransitive _ hz hval⟩

end TopologyByExample.Forcing.CohenSymmetry
