/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PSpaces
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.SparseTwin084`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.PSpaceFiniteCompacta
section _Consolidated_001

/-!
# Compact subsets of P-spaces without injective convergent sequences

In a P-space with no injective convergent sequence every compact set is finite; no separation
axiom is needed. Given distinct points `a i` of a compact set, the sets
`U n = ⋂ i ≥ n, (closure {a i})ᶜ` are open and increase with `n`. A point lying in the closure of
infinitely many `{a i}` would be a limit of those `a i`, so the `U n` cover the space, and
compactness puts the whole compact set inside one `U n`, which misses `a n`.

## Main results

* `TopologyByExample.PSpace.finite_of_isCompact_of_not_hasNontrivialConvergentSequence`

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a P-space with no injective convergent sequence, every compact subset is finite. -/
theorem PSpace.finite_of_isCompact_of_not_hasNontrivialConvergentSequence [PSpace X]
    (hseq : ¬HasNontrivialConvergentSequence X) {K : Set X} (hK : IsCompact K) : K.Finite := by
  by_contra hinf
  let e := Set.Infinite.natEmbedding K hinf
  let a : ℕ → X := fun i ↦ (e i : X)
  have ha : Function.Injective a := fun i j h ↦ e.injective (Subtype.ext h)
  let U : ℕ → Set X := fun n ↦ ⋂ i : {i : ℕ // n ≤ i}, (closure {a i})ᶜ
  have hUo : ∀ n, IsOpen (U n) := fun n ↦
    PSpace.isOpen_iInter _ fun _ ↦ isClosed_closure.isOpen_compl
  have hUm : Monotone U := fun m n hmn ↦
    iInter_mono' fun i ↦ ⟨⟨i, hmn.trans i.property⟩, le_rfl⟩
  have hcover : K ⊆ ⋃ n, U n := by
    intro x _
    by_contra hx
    simp only [mem_iUnion, not_exists, U, mem_iInter, mem_compl_iff, not_forall,
      not_not] at hx
    have hI : {i : ℕ | x ∈ closure {a i}}.Infinite :=
      Set.infinite_of_forall_exists_gt fun n ↦ by
        obtain ⟨⟨i, hi⟩, hx⟩ := hx (n + 1)
        exact ⟨i, hx, hi⟩
    let f := hI.natEmbedding
    refine hseq ⟨fun n ↦ a (f n), x, fun i j h ↦ f.injective (Subtype.ext (ha h)), ?_⟩
    refine tendsto_nhds.2 fun V hV hxV ↦ Eventually.of_forall fun n ↦ ?_
    exact specializes_iff_mem_closure.2 (f n).property |>.mem_open hV hxV
  obtain ⟨n, hn⟩ := hK.elim_directed_cover U hUo hcover hUm.directed_le
  exact mem_iInter.1 (hn (e n).property) ⟨n, le_rfl⟩ (subset_closure rfl)

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.RadialPSpace
section _Consolidated_002

/-!
# Radial spaces without nontrivial convergent sequences are P-spaces

Let `G = ⋂ₙ Uₙ` be a countable intersection of open sets in a radial space, and suppose a point
`x ∈ G` lies in the closure of the complement of `G`. Radiality gives a linearly ordered subset
`S` of the complement converging to `x`. Each `Uₙ` eventually contains `S`, so the points of `S`
outside `Uₙ` lie below some bound `bₙ ∈ S`; since every point of `S` lies outside some `Uₙ`, the
bounds `bₙ` are cofinal in `S` and every point of `S` lies strictly below one of them. A strictly
increasing sequence in `S` dominating the bounds is then cofinal, so it converges to `x`, and it
is injective. Hence a radial space with no nontrivial convergent sequence is a P-space. No
separation axiom and no well-foundedness of the order is used.

Main result: `TopologyByExample.pSpace_of_radial_of_not_hasNontrivialConvergentSequence`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type} [TopologicalSpace X]

/-- A radial space with no injective convergent sequence is a P-space. -/
theorem pSpace_of_radial_of_not_hasNontrivialConvergentSequence [RadialSpace X]
    (h : ¬ HasNontrivialConvergentSequence X) : PSpace X := by
  refine ⟨fun G hG ↦ ?_⟩
  obtain ⟨T, hTo, hTc, rfl⟩ := hG
  rw [← isClosed_compl_iff, ← closure_subset_iff_isClosed]
  intro x hx
  by_contra hxs
  rw [mem_compl_iff, not_not, mem_sInter] at hxs
  obtain ⟨S, hne, lo, -, hSA, hS⟩ := RadialSpace.out _ x hx
  have hb : ∀ t : T, ∃ b : S, ∀ a : S, (a : X) ∉ (t : Set X) → a < b := by
    intro t
    obtain ⟨b, hb⟩ := eventually_atTop.1 (hS ((hTo t t.property).mem_nhds (hxs t t.property)))
    exact ⟨b, fun a ha ↦ lt_of_not_ge fun hab ↦ ha (hb a hab)⟩
  choose b hb using hb
  have hcov : ∀ a : S, ∃ t : T, a < b t := by
    intro a
    have ha : (a : X) ∉ ⋂₀ T := hSA a.property
    rw [mem_sInter] at ha
    push Not at ha
    obtain ⟨t, ht, hat⟩ := ha
    exact ⟨⟨t, ht⟩, hb _ a hat⟩
  obtain ⟨a₀⟩ := hne
  have : Nonempty T := ⟨(hcov a₀).choose⟩
  have := hTc.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat T
  have hnext : ∀ a : S, ∃ n, a < b (e n) := fun a ↦ by
    obtain ⟨t, ht⟩ := hcov a
    obtain ⟨n, rfl⟩ := he t
    exact ⟨n, ht⟩
  choose k hk using hnext
  let s : ℕ → S := fun n ↦ Nat.rec (b (e 0)) (fun n sn ↦ b (e (k (max sn (b (e (n + 1))))))) n
  have hsucc : ∀ n, max (s n) (b (e (n + 1))) < s (n + 1) := fun n ↦ hk _
  have hmono : StrictMono s :=
    strictMono_nat_of_lt_succ fun n ↦ (le_max_left _ _).trans_lt (hsucc n)
  have hbs : ∀ n, b (e n) ≤ s n := by
    intro n
    cases n with
    | zero => exact le_rfl
    | succ n => exact ((le_max_right _ _).trans_lt (hsucc n)).le
  have htend : Tendsto s atTop atTop := by
    rw [tendsto_atTop_atTop]
    exact fun a ↦ ⟨k a, fun m hm ↦ ((hk a).trans_le (hbs _)).le.trans (hmono.monotone hm)⟩
  exact h ⟨Subtype.val ∘ s, x, Subtype.val_injective.comp hmono.injective, hS.comp htend⟩

end TopologyByExample

end
end _Consolidated_002
