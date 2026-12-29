/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClopenBoxes.BoxUnions

/-!
# Paracompactness from an enumeration by countable ordinals

At each stage enumerate the modified boxes from one class under
finite changes. Discard points belonging to earlier boxes. The union
of all classes from earlier stages is closed, so the remainders are open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ClopenBoxes

variable {R : Type} [TopologicalSpace R] [Countable R] {I : Type} [LinearOrder I]
  [WellFoundedLT I]

theorem partition (e : R ↪ ℕ) (b : Bases R) (r : Space R → ℕ → ℕ)
    (t : I → Space R) (ht : Surjective t) (hI : ∀ a : I, (Iio a).Countable) :
    ∃ V : I × ℕ → Set (Space R),
      (∀ p, IsOpen (V p)) ∧ (⋃ p, V p) = univ ∧ Pairwise (fun p q ↦ Disjoint (V p) (V q)) ∧
      ∀ p, ∃ x, V p ⊆ piece e b r x := by
  classical
  choose f hf using fun a ↦ (tail_countable (t a)).exists_eq_range
    ⟨t a, Eventually.of_forall fun _ ↦ rfl⟩
  let B (a : I) (n : ℕ) := piece e b r (f a n)
  let S (a : I) := ⋃ d ∈ Iio a, tailClass (t d)
  let prev (a : I) := ⋃ x ∈ S a, piece e b r x
  have hp (a) : IsClopen (prev a) := union_clopen e b r
    ((hI a).biUnion fun d _ ↦ tail_countable (t d)) (saturated_classes t (Iio a))
  have hpm (a) (x : Space R) : x ∈ prev a ↔ ∃ d < a, ∃ n, x ∈ B d n := by
    constructor
    · intro hx
      obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp hx
      obtain ⟨d, hd, hdz⟩ := mem_iUnion₂.mp hz
      rw [hf d] at hdz
      obtain ⟨n, rfl⟩ := hdz
      exact ⟨d, hd, n, hxz⟩
    · rintro ⟨d, hd, n, h⟩
      have hz : f d n ∈ tailClass (t d) := by rw [hf d]; exact mem_range_self _
      exact mem_biUnion (show f d n ∈ S a from mem_biUnion (mem_Iio.mpr hd) hz) h
  let early (a : I) (n : ℕ) := ⋃ k ∈ {k | k < n}, B a k
  have he (a n) : IsClosed (early a n) :=
    (finite_lt_nat n).isClosed_biUnion fun k _ ↦ (piece_clopen e b r (f a k)).isClosed
  let V (p : I × ℕ) := B p.1 p.2 \ (prev p.1 ∪ early p.1 p.2)
  refine ⟨V, fun p ↦ (piece_clopen e b r _).isOpen.sdiff
    ((hp p.1).isClosed.union (he p.1 p.2)), ?_, ?_, fun p ↦ ⟨_, sdiff_subset⟩⟩
  · apply iUnion_eq_univ_iff.mpr
    intro x
    have hx : {a | ∃ n, x ∈ B a n}.Nonempty := by
      obtain ⟨a, rfl⟩ := ht x
      have ht' : t a ∈ tailClass (t a) := Eventually.of_forall fun _ ↦ rfl
      rw [hf a] at ht'
      obtain ⟨n, hn⟩ := ht'
      exact ⟨a, n, by unfold B; rw [hn]; exact mem_piece _ _ _ _⟩
    obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min _ hx
    change ∃ n, x ∈ B a n at ha
    refine ⟨(a, Nat.find ha), Nat.find_spec ha, ?_⟩
    rintro (hx' | hx')
    · obtain ⟨d, hd, n, hn⟩ := (hpm a x).mp hx'
      exact hmin d ⟨n, hn⟩ hd
    · obtain ⟨k, hk, h⟩ := mem_iUnion₂.mp hx'
      exact Nat.find_min ha hk h
  · have le_stage {a d : I} {n m : ℕ} {x : Space R} (ha : x ∈ V (a, n))
        (hd : x ∈ V (d, m)) : a ≤ d :=
      le_of_not_gt fun h ↦ ha.2 (.inl ((hpm _ x).mpr ⟨d, h, m, hd.1⟩))
    have le_index {a : I} {n m : ℕ} {x : Space R} (ha : x ∈ V (a, n))
        (hd : x ∈ V (a, m)) : n ≤ m :=
      le_of_not_gt fun h ↦ ha.2 (.inr (mem_biUnion (show m ∈ {k | k < n} from h) hd.1))
    rintro ⟨a, n⟩ ⟨d, m⟩ hne
    refine disjoint_left.mpr ?_
    intro x ha hd
    obtain rfl := le_antisymm (le_stage ha hd) (le_stage hd ha)
    exact hne (Prod.ext rfl (le_antisymm (le_index ha hd) (le_index hd ha)))

theorem paracompact_of_enumeration [ZeroDimensionalSpace R] [FirstCountableTopology R]
    (t : I → Space R) (ht : Surjective t) (hI : ∀ a : I, (Iio a).Countable) :
    ParacompactSpace (Space R) := by
  classical
  obtain ⟨b⟩ := bases (R := R)
  obtain ⟨e⟩ := nonempty_embedding_nat R
  constructor
  intro ι U ho hu
  choose i hi using iUnion_eq_univ_iff.mp hu
  choose r hr using fun x ↦ b.refine (ho (i x)) (hi x)
  obtain ⟨V, hv, hc, hd, hsub⟩ := partition e b r t ht hI
  refine ⟨_, V, hv, hc, ?_, ?_⟩
  · intro x
    obtain ⟨p, hxp⟩ := iUnion_eq_univ_iff.mp hc x
    refine ⟨V p, (hv p).mem_nhds hxp, (finite_singleton p).subset ?_⟩
    rintro q ⟨y, hy, h⟩
    exact by_contra fun hne ↦ disjoint_left.mp (hd hne) hy h
  · intro p
    obtain ⟨x, hx⟩ := hsub p
    exact ⟨i x, hx.trans ((piece_subset e b r x).trans (hr x))⟩

end TopologyByExample.OpenProblems.Resolved.ClopenBoxes
