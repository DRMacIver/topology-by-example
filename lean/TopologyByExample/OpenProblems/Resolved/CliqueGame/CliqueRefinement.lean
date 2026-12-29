/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CliqueGame.CliqueSpace

/-!
# Failure of the meta-Lindelöf property

A refinement provides a cut-off on each branch. At each node only countably
many next coordinates can occur along branches whose cut-off has already
been reached. A branch can recursively avoid all these choices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CliqueSpace

open Point

private theorem few_choices {f : Branch → ℕ}
    (h : ∀ (n : ℕ) (s : Block n), {x | f x ≤ n ∧ s.val x = true}.Countable)
    (n : ℕ) (v : Fin n → ℝ) :
    {r : ℝ | ∃ x : Branch, f x ≤ n ∧ (∀ i : Fin n, x i.val = v i) ∧ x n = r}.Countable := by
  classical
  let D := {r : ℝ | ∃ x : Branch, f x ≤ n ∧ (∀ i : Fin n, x i.val = v i) ∧ x n = r}
  choose b hb hv he using fun r : D ↦ r.property
  have hs : (range b).Pairwise (Split n) := by
    rintro _ ⟨r, rfl⟩ _ ⟨t, rfl⟩ hne
    refine ⟨fun i hi ↦ (hv r ⟨i, hi⟩).trans (hv t ⟨i, hi⟩).symm, ?_⟩
    rw [he, he]
    exact fun hrt ↦ hne (congrArg b (Subtype.ext hrt))
  obtain ⟨s, hmem⟩ := exists_block hs
  refine ((h n s).image (fun x ↦ x n)).mono ?_
  intro r hr
  exact ⟨b ⟨r, hr⟩, ⟨hb _, hmem _ (mem_range_self _)⟩, he _⟩

theorem no_cutoff (f : Branch → ℕ)
    (h : ∀ (n : ℕ) (s : Block n), {x | f x ≤ n ∧ s.val x = true}.Countable) : False := by
  have hn (n : ℕ) (v : Fin n → ℝ) :
      ∃ r : ℝ, ¬ ∃ x : Branch, f x ≤ n ∧ (∀ i : Fin n, x i.val = v i) ∧ x n = r := by
    by_contra! hn
    exact not_countable_univ ((few_choices h n v).mono fun r _ ↦ hn r)
  choose g hg using hn
  let x : Branch := Nat.strongRec (fun n t ↦ g n (fun i ↦ t i.val i.isLt))
  have he (n : ℕ) : x n = g n (fun i ↦ x i.val) := by
    conv_lhs => unfold x; rw [Nat.strongRec_eq]
  exact hg (f x) (fun i ↦ x i.val) ⟨x, le_rfl, fun _ ↦ rfl, he _⟩

theorem not_meta : ¬ IsMetaLindelof Point := by
  intro h
  have hu : ⋃₀ range cover = univ :=
    eq_univ_of_forall fun p ↦ mem_sUnion.mpr ⟨cover p, mem_range_self p, cover_mem p⟩
  obtain ⟨ι, V, hc, ho, hv⟩ := h _ (forall_mem_range.mpr cover_open) hu
  choose i hi using fun x ↦ mem_iUnion.mp (show tip x ∈ ⋃ a, V a by rw [hv]; trivial)
  have hinj : Injective i := by
    intro x y he
    obtain ⟨_, ⟨p, rfl⟩, hp⟩ := (ho (i x)).2
    exact tip.inj ((tip_cover (hp (hi x))).symm.trans (tip_cover (hp (he.symm ▸ hi y))))
  choose f hf using fun x ↦ contains_tail (ho (i x)).1 (hi x)
  refine no_cutoff f fun n s ↦ ((hc (low n s)).preimage hinj).mono ?_
  exact fun x hx ↦ hf x hx

end TopologyByExample.OpenProblems.Resolved.CliqueSpace
