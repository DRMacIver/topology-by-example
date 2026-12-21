/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UpperStabilizers
import all TopologyByExample.Theorems.UpperStabilizers

/-!
# Open point stabilizers on subspaces of upper label orbits

Four extensions of each point detect every strict enlargement of its
labelling. Retaining these extensions in a subspace suffices for openness
of point stabilizers in its own homeomorphism group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.UpperLabels

attribute [local instance] compactOpenHomeoTopology

variable {G : Type} [Group G]

private def compatible (p q : Space G) : Prop := ∃ z, z ⤳ p ∧ z ⤳ q

variable [Nontrivial G]

private theorem test_pair (x : Total G) (E : Set ℕ) (he : E ⊆ {n | x.val n = none})
    (hb : ({n | x.val n = none} \ E).Infinite) :
    ∃ T : Set (Space G), T.Finite ∧ (∀ y ∈ T, y ⤳ project x) ∧
      ∀ z : Total G, Restricts x z → (∀ y ∈ T, compatible (project z) y) →
        ∀ n ∈ E, z.val n = none := by
  obtain ⟨a, ha⟩ := exists_ne (1 : G)
  obtain ⟨u, hu, hu'⟩ := fill x E he hb a
  obtain ⟨v, hv, hv'⟩ := fill x E he hb 1
  refine ⟨{project u, project v}, by simp, ?_, ?_⟩
  · rintro _ (rfl | h)
    · exact (specializes_iff.mpr hu).map quotient_covering.continuous
    rw [mem_singleton_iff.mp h]
    exact (specializes_iff.mpr hv).map quotient_covering.continuous
  intro z hz h n hn
  obtain ⟨_, hzu, hpu⟩ := h (project u) (by simp)
  obtain ⟨_, hzv, hpv⟩ := h (project v) (by simp)
  cases hzn : z.val n with
  | none => rfl
  | some b =>
    have hab := agree hu hz hpu hzu (hu' n hn) hzn
    have h1b := agree hv hz hpv hzv (hv' n hn) hzn
    exact (ha (hab.trans h1b.symm)).elim

private theorem finite_tests (p : Space G) :
    ∃ T : Set (Space G), T.Finite ∧ (∀ y ∈ T, y ⤳ p) ∧
      ∀ q, q ⤳ p → (∀ y ∈ T, compatible q y) → q = p := by
  obtain ⟨x, rfl⟩ := quotient_covering.surjective p
  obtain ⟨E, he, B, hb, hi, hj, hd⟩ :=
    InfiniteThinning.exists_disjoint_infinite_subsets x.blanks
  let F := {n | x.val n = none} \ E
  have hf : F.Infinite :=
    hj.mono fun _ hn ↦ ⟨hb hn, fun h ↦ disjoint_left.mp hd h hn⟩
  have hei : ({n | x.val n = none} \ F).Infinite :=
    hi.mono fun _ hn ↦ ⟨he hn, fun h ↦ h.2 hn⟩
  obtain ⟨U, hu, hux, hU⟩ := test_pair x E he hf
  obtain ⟨V, hv, hvx, hV⟩ := test_pair x F sdiff_subset hei
  refine ⟨U ∪ V, hu.union hv, ?_, ?_⟩
  · exact fun y hy ↦ Or.elim hy (hux y) (hvx y)
  intro q hq hc
  obtain ⟨z, hz, rfl⟩ := lift_extension hq
  have hE := hU z hz fun y hy ↦ hc y (Or.inl hy)
  have hF := hV z hz fun y hy ↦ hc y (Or.inr hy)
  apply congrArg project
  apply Total.ext
  funext n
  cases hn : x.val n with
  | some a => exact hz n a hn
  | none =>
    by_cases h : n ∈ E
    · exact hE n h
    exact hF n ⟨hn, h⟩

omit [Nontrivial G] in
private theorem fixed_of_tests (S : Set (Space G)) (f : S ≃ₜ S) (p : S)
    (T : Set (Space G)) (ht : T.Finite) (hs : T ⊆ S) (hp : ∀ y ∈ T, y ⤳ p.val)
    (h : ∀ q, q ⤳ p.val → (∀ y ∈ T, compatible q y) → q = p.val) :
    ∀ᶠ g in 𝓝 f, g (f.symm p) = p := by
  have hf : (Subtype.val ⁻¹' T : Set S).Finite := ht.preimage Subtype.val_injective.injOn
  have he : ∀ᶠ g in 𝓝 f, ∀ y ∈ Subtype.val ⁻¹' T, g (f.symm y) ⤳ y :=
    (eventually_all_finite hf).mpr fun y _ ↦ eventually_above f y
  filter_upwards [eventually_above f p, he] with g hg hy
  apply Subtype.ext
  refine h _ ((subtype_specializes_iff _ _).mp hg) fun y hyt ↦ ?_
  let z : S := ⟨y, hs hyt⟩
  have hz : z ⤳ p := (subtype_specializes_iff _ _).mpr (hp y hyt)
  exact ⟨(g (f.symm z)).val,
    (subtype_specializes_iff _ _).mp ((hz.map f.symm.continuous).map g.continuous),
    (subtype_specializes_iff _ _).mp (hy z hyt)⟩

/-- Retaining four extensions per orbit ensures continuity of the compact-open
group operations on every subspace closed under this choice. -/
theorem stabilizer_operation :
    ∃ R : Finset (Space G) → Set (Space G), (∀ F, (R F).Countable) ∧
      ∀ S : Set (Space G), (∀ F : Finset (Space G), (↑F : Set (Space G)) ⊆ S → R F ⊆ S) →
        CompactOpenHomeoGroup S := by
  classical
  choose T ht hp h using finite_tests (G := G)
  refine ⟨fun F ↦ ⋃ p ∈ (↑F : Set (Space G)), T p,
    fun F ↦ (F.finite_toSet.biUnion fun p _ ↦ ht p).countable, ?_⟩
  intro S hs
  refine of_open_stabilizers fun f p ↦ fixed_of_tests S f p (T p.val) (ht p.val) ?_
    (hp p.val) (h p.val)
  exact (subset_iUnion₂_of_subset p.val (Finset.mem_singleton_self _) Subset.rfl).trans
    (hs {p.val} (by simp))

end TopologyByExample.UpperLabels
