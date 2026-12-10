/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3889.Pairs

/-!
# TBE-OP-3889: monotonically retractable spaces with a small diagonal are cosmic

We prove `proved : TkachukMonotonicallyRetractableSmallDiagonalCosmic`, a positive answer to
Problem 47 of Tkachuk's survey *Sixteen years of C_p-theory* (Questions and Answers in General
Topology 35 (2017), p. 28), attributed there to Rojas-Hernández: every monotonically retractable
space with a small diagonal has a countable network. The argument is in ZFC.

Suppose `X` has no countable network. Closing off a countable set `C` under the networks of
countably many given retractions `r(Aᵢ)` and using continuity of the network assignment on
increasing unions, `r(C)` is not the identity, and any pair `x ≠ r(C) x` is identified by every
`r(Aᵢ)` (`TbeOp3889.exists_pair`). Recursion along `ω₁` gives pairs `p_α` off the diagonal
identified by every `r(B_β)`, `β ≤ α`, where `B_β` is the set of coordinates of earlier pairs; the
pairs are distinct because `r(B_α)` fixes earlier coordinates. For an uncountable set `T` of
these pairs, a closing-off argument gives `δ` such that every rectangle of members of the network
of `r(B_δ)` meeting `T` meets it below `δ`; for `p_α ∈ T` with `α ≥ δ`, whose coordinates have a
common image `z` under `r(B_δ)`, this puts `(z, z)` in the closure of `T`, contradicting the small
diagonal.

The argument and its formalization were found by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean. No published source recording this answer was found; the
result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3889

variable {X : Type} [TopologicalSpace X] {s : Scheme X}

private theorem next_stage (F : PairFamily s) (T : Set (X × X)) (α : OmegaOne) :
    ∃ δ > α, ∀ M ∈ s.net (before F.p α), ∀ N ∈ s.net (before F.p α),
      (∃ i, F.p i ∈ T ∩ (M ×ˢ N)) → ∃ i < δ, F.p i ∈ T ∩ (M ×ˢ N) := by
  classical
  let B := s.net (before F.p α)
  let J := {j : B × B // ∃ i, F.p i ∈ T ∩ (j.1.val ×ˢ j.2.val)}
  let pick (j : J) := j.property.choose
  let : Countable B := (s.count (before F.p α) (endpoints_count _)).to_subtype
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range pick)
  obtain ⟨δ, hδ⟩ := exists_gt (max α b)
  refine ⟨δ, (le_max_left ..).trans_lt hδ, ?_⟩
  intro M hm N hn h
  let j : J := ⟨(⟨M, hm⟩, ⟨N, hn⟩), h⟩
  exact ⟨pick j, (hb (mem_range_self j)).trans_lt ((le_max_right ..).trans_lt hδ),
    j.property.choose_spec⟩

private theorem reflection (F : PairFamily s) (T : Set (X × X)) :
    ∃ δ, ∀ M ∈ s.net (before F.p δ), ∀ N ∈ s.net (before F.p δ),
      (∃ i, F.p i ∈ T ∩ (M ×ˢ N)) → ∃ i < δ, F.p i ∈ T ∩ (M ×ˢ N) := by
  choose f hf hstep using next_stage F T
  let g (n : ℕ) := f^[n] ⊥
  have gs (n) : g (n+1) = f (g n) := iterate_succ_apply' ..
  have inc : Monotone g := monotone_nat_of_le_succ fun n => (gs n) ▸ (hf _).le
  have bd := OmegaOne.bddAbove_of_countable (countable_range g)
  let δ := ⨆ n, g n
  have leδ (n) : g n ≤ δ := le_ciSup bd n
  have eqn : before F.p δ = ⋃ n, before F.p (g n) := by
    apply Subset.antisymm _ (iUnion_subset fun n => before_mono F.p (leδ n))
    intro x hx
    rcases hx with ⟨i, rfl⟩ | ⟨i, rfl⟩
    · obtain ⟨n, hn⟩ := (lt_ciSup_iff bd).mp i.property
      exact mem_iUnion.mpr ⟨n, (mem_before F.p hn).1⟩
    · obtain ⟨n, hn⟩ := (lt_ciSup_iff bd).mp i.property
      exact mem_iUnion.mpr ⟨n, (mem_before F.p hn).2⟩
  have hnet : s.net (before F.p δ) = ⋃ n, s.net (before F.p (g n)) := by
    rw [eqn]
    exact s.unions _ ((before_mono F.p).comp inc) (fun _ => endpoints_count _)
  refine ⟨δ, ?_⟩
  intro M hM N hN hh
  obtain ⟨m, hm⟩ := mem_iUnion.mp (hnet ▸ hM)
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hnet ▸ hN)
  let k := max m n
  have push {j : ℕ} (hj : j ≤ k) : s.net (before F.p (g j)) ⊆ s.net (before F.p (g k)) :=
    s.mono _ _ (endpoints_count _) (endpoints_count _) (before_mono F.p (inc hj))
  obtain ⟨i, hi, hp⟩ := hstep (g k) M (push (le_max_left ..) hm) N (push (le_max_right ..) hn) hh
  exact ⟨i, hi.trans_le ((gs k) ▸ leδ (k+1)), hp⟩

private theorem diagonal_cluster (F : PairFamily s) (T : Set (X × X)) (ht : T ⊆ range F.p)
    (hunc : ¬ T.Countable) : ∃ z, (z, z) ∈ closure T := by
  obtain ⟨δ, hδ⟩ := reflection F T
  have hex : ∃ α ≥ δ, F.p α ∈ T := by
    by_contra! h
    apply hunc
    refine ((OmegaOne.countable_Iio δ).image F.p).mono ?_
    intro p hp
    obtain ⟨α, rfl⟩ := ht hp
    exact ⟨α, lt_of_not_ge fun hle => h α hle hp, rfl⟩
  obtain ⟨α, hα, hT⟩ := hex
  let A := before F.p δ
  have hA : A.Countable := endpoints_count _
  have he := F.collapse α δ hα
  refine ⟨s.r A (F.p α).1, mem_closure_iff.mpr ?_⟩
  intro W hW hw
  obtain ⟨U, V, hu, hv, hz, hz', huv⟩ := isOpen_prod_iff.mp hW _ _ hw
  obtain ⟨M, hm, hxm, hmu⟩ := s.refines A hA _ U hu hz
  obtain ⟨N, hn, hyn, hnv⟩ := s.refines A hA _ V hv (he ▸ hz')
  obtain ⟨i, hi, ht', hM, hN⟩ := hδ M hm N hn ⟨α, hT, hxm, hyn⟩
  obtain ⟨h₁, h₂⟩ := mem_before F.p hi
  have hU := hmu (mem_image_of_mem _ hM)
  have hV := hnv (mem_image_of_mem _ hN)
  rw [s.fixes A hA _ h₁] at hU
  rw [s.fixes A hA _ h₂] at hV
  exact ⟨F.p i, huv ⟨hU, hV⟩, ht'⟩

/-- A monotonically retractable space with a small diagonal has a countable network. -/
theorem proved : QagtPartQ2.TkachukMonotonicallyRetractableSmallDiagonalCosmic := by
  rintro X _ ⟨hT, r, net, h, hm, hu⟩ hsmall
  let := hT
  let s : Scheme X := {
    r := r, net := net, cont := fun A hc => (h A hc).1,
    fixes := fun A hc x hx => by
      obtain ⟨y, rfl⟩ := (h A hc).2.2.1 hx
      exact (h A hc).2.1 y
    count := fun A hc => (h A hc).2.2.2.1
    refines := fun A hc => (h A hc).2.2.2.2
    mono := hm, unions := hu }
  by_contra hn
  obtain ⟨F⟩ := family_exists (s := s) hn
  have hunc : ¬ (range F.p).Countable := by
    intro hc
    exact not_countable_univ (by simpa using hc.preimage F.injective)
  obtain ⟨T, ht, hT', hoff⟩ := hsmall (range F.p) hunc (by rintro _ ⟨i, rfl⟩; exact F.ne i)
  obtain ⟨z, hz⟩ := diagonal_cluster F T ht hT'
  exact hoff _ hz rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp3889
