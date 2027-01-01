/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentialTailCover

/-!
# Preserving earlier choices in a finite shrinking

Consider an initial segment of a countable cover together with the
union of the remaining sets as one last member. When this finite family
has order at most two on an open set, we can retain every membership
there in a shrinking of order at most two. Separation of each successive
tail member from the remainder makes the initial segment extensible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.TailDimension

variable {X : Type*} {K : Set X} {W : ℕ → Set X}

/-- Order at most two when all members from k onwards count as a single set.
The middle index of a forbidden triple is strictly less than k. -/
@[expose] def Front (W : ℕ → Set X) (k : ℕ) (x : X) : Prop :=
  ∀ i j l : ℕ, i < j → j < l → j < k → x ∈ W i → x ∈ W j → x ∉ W l

/-- For a countable family it suffices to rule out triples in increasing order. -/
theorem order_two_of_sorted {x : X}
    (ord : ∀ {a b c : ℕ}, x ∈ W a → x ∈ W b → x ∈ W c → a < b → b < c → False)
    (i j l : ℕ) (hi : x ∈ W i) (hj : x ∈ W j) (hl : x ∈ W l) :
    i = j ∨ i = l ∨ j = l := by
  have hijl : ¬(i < j ∧ j < l) := fun h ↦ ord hi hj hl h.1 h.2
  have hilj : ¬(i < l ∧ l < j) := fun h ↦ ord hi hl hj h.1 h.2
  have hjil : ¬(j < i ∧ i < l) := fun h ↦ ord hj hi hl h.1 h.2
  have hjli : ¬(j < l ∧ l < i) := fun h ↦ ord hj hl hi h.1 h.2
  have hlij : ¬(l < i ∧ i < j) := fun h ↦ ord hl hi hj h.1 h.2
  have hlji : ¬(l < j ∧ j < i) := fun h ↦ ord hl hj hi h.1 h.2
  omega

private def slot (k i : ℕ) : Fin (k + 1) := ⟨min i k, by omega⟩

private theorem slots {i j l k : ℕ} (hij : i < j) (hjl : j < l) (hjk : j < k) :
    slot k i ≠ slot k j ∧ slot k i ≠ slot k l ∧ slot k j ≠ slot k l := by
  simp only [slot, ne_eq, Fin.mk.injEq]
  omega

variable [TopologicalSpace X]

/-- Shrinking a cover preserves disjointness of its successive tails. -/
theorem SeparatedTail.mono {k : ℕ} {V : ℕ → Set X} (h : SeparatedTail K W k)
    (hs : ∀ i ≥ k, V i ⊆ W i) : SeparatedTail K V k := by
  intro i hi
  obtain ⟨O, ho, hK, hsep⟩ := h i hi
  refine ⟨O, ho, hK, ?_⟩
  rintro x hx hx' ⟨j, hj, hxj⟩
  exact hsep x hx (hs i hi hx') ⟨j, hj, hs j (by omega) hxj⟩

private theorem longer_front {k : ℕ} (hf : ∀ x, Front W k x) (ht : SeparatedTail K W k)
    (n : ℕ) : ∃ O : Set X, IsOpen O ∧ K ⊆ O ∧ ∀ x ∈ O, Front W n x := by
  classical
  have h (j : ℕ) : ∃ O : Set X, IsOpen O ∧ K ⊆ O ∧
      (k ≤ j → ∀ x ∈ O, x ∈ W j → x ∉ tail W (j + 1)) := by
    by_cases hj : k ≤ j
    · obtain ⟨O, ho, hK, h⟩ := ht j hj
      exact ⟨O, ho, hK, fun _ ↦ h⟩
    exact ⟨univ, isOpen_univ, subset_univ _, fun h ↦ (hj h).elim⟩
  choose O ho hK hsep using h
  refine ⟨⋂ j ∈ Finset.range n, O j, isOpen_biInter_finset fun j _ ↦ ho j,
    subset_iInter₂ fun j _ ↦ hK j, ?_⟩
  intro x hx i j l hij hjl hjn hi hj hl
  rcases lt_or_ge j k with h | h
  · exact hf x i j l hij hjl h hi hj hl
  exact hsep j h x (mem_iInter₂.mp hx j (Finset.mem_range.mpr hjn)) hj ⟨l, hjl, hl⟩

variable [DimAtMostOneSpace X]

private theorem shrink_front {Y : Set X} (hY : IsClosed Y) (ho : ∀ i, IsOpen (W i))
    (hc : ∀ x ∈ Y, ∃ i, x ∈ W i)
    {O : Set X} (hO : IsOpen O) {k : ℕ} (hf : ∀ x ∈ O, Front W k x) :
    ∃ V : ℕ → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ W i) ∧ (∀ x ∈ Y, ∃ i, x ∈ V i) ∧
      (∀ x, Front V k x) ∧ ∀ i, O ∩ W i ⊆ V i := by
  let A (a : Fin (k + 1)) := (⋃ i, ⋃ _ : slot k i = a, W i) ∪ Yᶜ
  have ha (a) : IsOpen (A a) :=
    (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho i).union hY.isOpen_compl
  have hcov : (⋃ a, A a) = univ := by
    refine iUnion_eq_univ_iff.mpr fun x ↦ ?_
    by_cases hx : x ∈ Y
    · obtain ⟨i, hi⟩ := hc x hx
      exact ⟨slot k i, Or.inl (mem_iUnion₂.mpr ⟨i, rfl, hi⟩)⟩
    exact ⟨0, Or.inr hx⟩
  obtain ⟨B, hb, hs, he, hm⟩ := DimAtMostOneSpace.out _ A ha hcov
  let V (i : ℕ) := W i ∩ (B (slot k i) ∪ O)
  refine ⟨V, fun i ↦ (ho i).inter ((hb _).union hO), fun _ ↦ inter_subset_left, ?_, ?_,
    fun _ _ hx ↦ ⟨hx.2, Or.inr hx.1⟩⟩
  · intro x hx
    obtain ⟨a, hxa⟩ := iUnion_eq_univ_iff.mp he x
    obtain ⟨i, rfl, hi⟩ := mem_iUnion₂.mp ((hs a hxa).resolve_right (fun h ↦ h hx))
    exact ⟨i, hi, Or.inl hxa⟩
  · intro x i j l hij hjl hjk hi hj hl
    by_cases hx : x ∈ O
    · exact hf x hx i j l hij hjl hjk hi.1 hj.1 hl.1
    obtain ⟨h₁, h₂, h₃⟩ := slots hij hjl hjk
    have hsub : {slot k i, slot k j, slot k l} ⊆ {a | x ∈ B a} := by
      rintro a (rfl | rfl | rfl)
      · exact hi.2.resolve_right hx
      · exact hj.2.resolve_right hx
      · exact hl.2.resolve_right hx
    have h := (ncard_le_ncard hsub (toFinite _)).trans (hm x)
    rw [ncard_insert_of_notMem (by simp [h₁, h₂]), ncard_pair h₃] at h
    omega

/-- On a closed compact set one can shrink a countable family to multiplicity
at most two, retaining only finitely many members. -/
theorem shrink_closed_compact (hK : IsClosed K) (hk : IsCompact K)
    (ho : ∀ i, IsOpen (W i)) (hc : ∀ x ∈ K, ∃ i, x ∈ W i) :
    ∃ V : ℕ → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ W i) ∧
      (∀ x ∈ K, ∃ i, x ∈ V i) ∧ ∀ x i j l, x ∈ V i → x ∈ V j → x ∈ V l →
        i = j ∨ i = l ∨ j = l := by
  obtain ⟨a, ha⟩ := hk.elim_finite_subcover W ho fun x hx ↦ mem_iUnion.mpr (hc x hx)
  let k := a.sup id + 1
  let U (i : ℕ) := if i < k then W i else ∅
  have hu (i) : IsOpen (U i) := by unfold U; split <;> simp [ho]
  have hsub (i) : U i ⊆ W i := by unfold U; split <;> simp
  have hcov (x) (hx : x ∈ K) : ∃ i, x ∈ U i := by
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ha hx)
    have hi' : i < k := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
    exact ⟨i, by simpa only [U, ite_eq_left hi'] using hxi⟩
  obtain ⟨V, hv, hs, he, hm, -⟩ := shrink_front hK hu hcov isOpen_empty
    (k := k) (fun _ h ↦ h.elim)
  refine ⟨V, hv, fun i ↦ (hs i).trans (hsub i), he, fun x ↦ order_two_of_sorted ?_⟩
  intro i j l hi hj hl hij hjl
  by_cases hjk : j < k
  · exact hm x i j l hij hjl hjk hi hj hl
  simpa only [U, ite_eq_right hjk, notMem_empty] using hs j hj

/-- Pass to a longer finite segment and prepare a separated tail for the
next compact image. Membership in the enlarged segment over the previous
image is unchanged, even for indices just entering that segment. -/
theorem extend_front (ho : ∀ i, IsOpen (W i)) (hc : ∀ x, ∃ i, x ∈ W i)
    (hf : ∀ x, ∃ i, x ∉ tail W i) {k : ℕ} (hord : ∀ x, Front W k x)
    (ht : SeparatedTail K W k) {L : Set X} (hl : IsCompact L) (hb : BoundedCore L) :
    ∃ (n : ℕ) (V : ℕ → Set X), k < n ∧ (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ W i) ∧
      (∀ x, ∃ i, x ∈ V i) ∧ (∀ x, Front V n x) ∧ SeparatedTail L V n ∧
      ∀ i < n, K ∩ W i ⊆ V i := by
  obtain ⟨n, P, hn, hp, hp', hpCov, hpSep⟩ := separated_tail ho hc hf hl hb (k + 1)
  obtain ⟨O, hO, hko, hfront⟩ := longer_front hord ht n
  let U (i : ℕ) := if i < n then W i else P i
  have hu (i) : IsOpen (U i) := by
    unfold U
    split
    · exact ho i
    · exact hp i
  have hsub (i) : U i ⊆ W i := by
    unfold U
    split
    · exact Subset.rfl
    · exact hp' i
  have hcov (x : X) : ∃ i, x ∈ U i := by
    by_cases hx : x ∈ residue W n
    · obtain ⟨i, hi, hxi⟩ := hpCov hx
      exact ⟨i, by simpa only [U, ite_eq_right hi.not_gt] using hxi⟩
    simp only [residue, mem_ofPred_eq, not_forall, not_not] at hx
    obtain ⟨i, hi, hxi⟩ := hx
    exact ⟨i, by simpa only [U, ite_eq_left hi] using hxi⟩
  have huord (x : X) (hx : x ∈ O) : Front U n x :=
    fun i j l hij hjl hjn hi hj hL ↦
      hfront x hx i j l hij hjl hjn (hsub i hi) (hsub j hj) (hsub l hL)
  obtain ⟨V, hv, hs, he, hm, hrest⟩ :=
    shrink_front isClosed_univ hu (fun x _ ↦ hcov x) hO huord
  refine ⟨n, V, hn, hv, fun i ↦ (hs i).trans (hsub i), fun x ↦ he x (mem_univ _),
    hm, hpSep.mono ?_, ?_⟩
  · intro i hi
    simpa only [U, ite_eq_right hi.not_gt] using hs i
  intro i hi x hx
  exact hrest i ⟨hko hx.1, by simpa only [U, ite_eq_left hi] using hx.2⟩

end TopologyByExample.TailDimension
