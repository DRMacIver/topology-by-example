/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelRefinementCompact
public import TopologyByExample.Spaces.TinyBundle012
import TopologyByExample.Theorems.SparseTwin023

/-!
# Splitting the infinite compact subsets of βℕ into levels

Choose a fresh free ultrafilter in the closure of each countably infinite
set for each level. The values assigned to principal ultrafilters can be
prescribed independently.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.LevelRefinement.Beta

open NovakAccumulation

noncomputable section

private def tasks : NovakRecursion.Index κ ≃ Family × ℕ := by
  apply Nonempty.some
  apply Cardinal.eq.mp
  rw [mk_ord_toType, mk_prod, lift_id, lift_id, mk_nat, cardinal_family,
    mul_aleph0_eq aleph0_lt_kappa.le]

private def candidates (a : NovakRecursion.Index κ) := eligible (tasks a).1

private theorem enough (a : NovakRecursion.Index κ) : κ ≤ #(candidates a) :=
  (cardinal_eligible (tasks a).1).ge

private def pick : NovakRecursion.Index κ → Ultrafilter ℕ :=
  NovakRecursion.points κ aleph0_lt_kappa.le id candidates enough

private theorem chosen (a : NovakRecursion.Index κ) : pick a ∈ eligible (tasks a).1 :=
  (NovakRecursion.points_spec κ aleph0_lt_kappa.le id candidates enough a).1

private theorem injective_pick : Injective pick :=
  NovakRecursion.points_injective κ aleph0_lt_kappa.le id candidates enough

/-- A level function splitting every infinite closed set, with prescribed values on ℕ. -/
def height (f : ℕ → ℕ) (p : Ultrafilter ℕ) : ℕ := by
  classical
  exact if hp : p ∈ range pick then (tasks hp.choose).2 else f (invFun pure p)

/-- The recursion never chooses a principal ultrafilter. -/
theorem height_pure (f : ℕ → ℕ) (n : ℕ) : height f (pure n) = f n := by
  classical
  have hn : (pure n : Ultrafilter ℕ) ∉ range pick := by
    rintro ⟨a, ha⟩
    exact (chosen a).2 (.inr ⟨n, ha.symm⟩)
  rw [height, dite_eq_right hn, leftInverse_invFun Ultrafilter.pure_injective n]

private theorem height_pick (f : ℕ → ℕ) (a : NovakRecursion.Index κ) :
    height f (pick a) = (tasks a).2 := by
  classical
  have hm := mem_range_self (f := pick) a
  rw [height, dite_eq_left hm, injective_pick hm.choose_spec]

/-- Every infinite subset has a free ultrafilter of each height in its closure. -/
theorem closure_levels (f : ℕ → ℕ) {S : Set (Ultrafilter ℕ)} (hs : S.Infinite) (n : ℕ) :
    ∃ p ∈ closure S, p ∉ principals ∧ height f p = n := by
  let u := hs.natEmbedding
  let s (i : ℕ) : Ultrafilter ℕ := u i
  have hi : Injective s := Subtype.val_injective.comp u.injective
  let t : Family := ⟨range s, countable_range _, infinite_range_of_injective hi⟩
  let a := tasks.symm (t, n)
  have he : tasks a = (t, n) := tasks.apply_symm_apply _
  have hp := chosen a
  rw [he] at hp
  refine ⟨pick a, closure_mono (show t.val ⊆ S from
    range_subset_iff.mpr fun i ↦ (u i).property) hp.1, fun h ↦ hp.2 (.inr h), ?_⟩
  rw [height_pick, he]

/-- The height image of an infinite compact set is all the natural numbers. -/
theorem all_levels (f : ℕ → ℕ) {K : Set (Ultrafilter ℕ)} (hk : IsCompact K) (hi : K.Infinite) :
    height f '' K = univ := by
  apply eq_univ_of_forall
  intro n
  obtain ⟨p, hp, _, he⟩ := closure_levels f hi n
  exact ⟨p, hk.isClosed.closure_eq.le hp, he⟩

/-- Hence every choice of the initial levels gives a splitting height function. -/
theorem splits_height (f : ℕ → ℕ) : Splits (height f) := by
  intro K hk hi
  rw [all_levels f hk hi]
  exact infinite_univ

end

end TopologyByExample.LevelRefinement.Beta
