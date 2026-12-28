/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LambdaPrimeFanWitness
public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace

/-!
# Closed branches of a λ′-set

Make the paths of an uncountable λ′-set and the singletons a closed
subbasis on the finite binary words. Distinct paths have finite
intersection, so every discrete subspace is finite. The paths which
are closed recover the indexing set exactly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.LambdaBranches

open OpenProblems.Solutions.TbeOp0149
open LambdaPrimeFan (tests tests_spec)

/-- A finite binary word. -/
structure Point where
  /-- The length of the word. -/
  len : ℕ
  /-- The letters in order. -/
  bit : Fin len → Bool

instance : Countable Point :=
  Injective.countable (f := fun p : Point ↦ (⟨p.len, p.bit⟩ : Σ n, Fin n → Bool))
    (by rintro ⟨m, v⟩ ⟨n, w⟩ h; simpa using h)

instance : Nontrivial Point :=
  ⟨⟨0, Fin.elim0⟩, ⟨1, fun _ ↦ false⟩, fun h ↦ Nat.zero_ne_one (congrArg Point.len h)⟩

/-- The initial words of a branch. -/
def path (b : Cantor) := {s : Point | ∀ i : Fin s.len, b i = s.bit i}

theorem finite_short (i : ℕ) : {s : Point | s.len ≤ i}.Finite := by
  refine ((finite_Iic i).biUnion (t := fun n ↦ range (Point.mk n))
    fun n _ ↦ finite_range _).subset ?_
  exact fun s hs ↦ mem_iUnion₂.mpr ⟨s.len, hs, s.bit, rfl⟩

private theorem infinite_path (b : Cantor) : (path b).Infinite := by
  let w (n : ℕ) : Point := ⟨n, fun i ↦ b i⟩
  have hi : Injective w := fun _ _ h ↦ congrArg Point.len h
  exact (infinite_range_of_injective hi).mono (range_subset_iff.mpr fun _ _ ↦ rfl)

private theorem finite_inter {b c : Cantor} (hne : b ≠ c) :
    (path b ∩ path c).Finite := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  exact (finite_short i).subset fun s hs ↦ le_of_not_gt fun h ↦
    hi ((hs.1 ⟨i, h⟩).trans (hs.2 ⟨i, h⟩).symm)

instance : TopologicalSpace Point where
  IsOpen U := ∀ s ∈ U, ∃ E : Set Point, ∃ F ⊆ tests, E.Finite ∧ F.Finite ∧
    (∀ b ∈ F, s ∉ path b) ∧ ∀ t ∉ U, t ∈ E ∨ ∃ b ∈ F, t ∈ path b
  isOpen_univ := fun _ _ ↦ ⟨∅, ∅, empty_subset _, finite_empty, finite_empty, by simp, by simp⟩
  isOpen_inter U V hu hv s hs := by
    obtain ⟨E, F, hf, he, hf', hx, hu⟩ := hu s hs.1
    obtain ⟨D, G, hg, hd, hg', hy, hv⟩ := hv s hs.2
    refine ⟨E ∪ D, F ∪ G, union_subset hf hg, he.union hd, hf'.union hg',
      fun b h ↦ h.elim (hx b) (hy b), fun t ht ↦ ?_⟩
    by_cases h : t ∈ U
    · rcases hv t (fun h' ↦ ht ⟨h, h'⟩) with h | ⟨b, hb, h⟩
      · exact .inl (.inr h)
      exact .inr ⟨b, .inr hb, h⟩
    rcases hu t h with h | ⟨b, hb, h⟩
    · exact .inl (.inl h)
    exact .inr ⟨b, .inl hb, h⟩
  isOpen_sUnion S hs s h := by
    obtain ⟨U, hu, h⟩ := h
    obtain ⟨E, F, hf, he, hf', hx, h⟩ := hs U hu s h
    exact ⟨E, F, hf, he, hf', hx, fun t ht ↦ h t (fun h' ↦ ht ⟨U, hu, h'⟩)⟩

/-- Singletons are closed. -/
theorem t1 : T1Space Point := by
  constructor
  intro s
  exact isOpen_compl_iff.mp fun _ _ ↦ ⟨{s}, ∅, empty_subset _, finite_singleton _, finite_empty,
    by simp, fun _ h ↦ .inl (not_not.mp h)⟩

private theorem missed {U : Set Point} (hu : IsOpen U) {s : Point} (hs : s ∈ U)
    {b : Cantor} (h : b ∉ tests ∨ s ∈ path b) : (path b \ U).Finite := by
  obtain ⟨E, F, hf, he, hf', hx, hu⟩ := hu s hs
  have hm (c) (hc : c ∈ F) : (path b ∩ path c).Finite := by
    apply finite_inter
    rintro rfl
    exact h.elim (fun hn ↦ hn (hf hc)) (hx b hc)
  refine (he.union (hf'.biUnion hm)).subset fun t ht ↦ ?_
  rcases hu t ht.2 with h | ⟨c, hc, ht'⟩
  · exact .inl h
  exact .inr (mem_iUnion₂.mpr ⟨c, hc, ht.1, ht'⟩)

/-- Exactly the paths through the chosen set are closed. -/
theorem isClosed_path (b : Cantor) : IsClosed (path b) ↔ b ∈ tests := by
  constructor
  · intro h
    let s : Point := ⟨1, fun _ ↦ !(b 0)⟩
    have hs : s ∉ path b := by
      intro he
      have he' : b 0 = !(b 0) := he ⟨0, Nat.zero_lt_one⟩
      cases h : b 0 <;> simp [h] at he'
    by_contra hn
    exact infinite_path b ((missed h.isOpen_compl (s := s) hs (.inl hn)).subset
      fun _ hy ↦ ⟨hy, fun he ↦ he hy⟩)
  exact fun h ↦ isOpen_compl_iff.mp fun s hs ↦ ⟨∅, {b}, singleton_subset_iff.mpr h,
    finite_empty, finite_singleton _, forall_mem_singleton.mpr hs,
    fun _ hn ↦ .inr ⟨b, rfl, not_not.mp hn⟩⟩

/-- Discrete sets meet every path finitely and are themselves finite. -/
theorem noInfiniteDiscrete : NoInfiniteDiscreteSubspace Point := by
  constructor
  intro D hd
  have hi := isDiscrete_iff_forall_mem_exists_isOpen.mp hd
  have hf (b : Cantor) : (D ∩ path b).Finite := by
    rcases (D ∩ path b).eq_empty_or_nonempty with he | ⟨s, hs, hm⟩
    · rw [he]; exact finite_empty
    obtain ⟨U, hu, he⟩ := hi s hs
    have h := missed hu (he.ge (mem_singleton _)).1 (.inr hm)
    refine (h.insert s).subset fun t ht ↦ ?_
    exact or_iff_not_imp_left.mpr fun hn ↦ ⟨ht.2, fun h ↦ hn (he.le ⟨h, ht.1⟩)⟩
  rcases D.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact finite_empty
  obtain ⟨U, hu, he⟩ := hi x hx
  obtain ⟨E, F, _, hE, hF, _, hs⟩ := hu x (he.ge (mem_singleton _)).1
  refine ((hE.union (hF.biUnion fun b _ ↦ hf b)).insert x).subset fun y hy ↦ ?_
  refine or_iff_not_imp_left.mpr fun hn ↦ ?_
  rcases hs y (fun h ↦ hn (he.le ⟨h, hy⟩)) with h | ⟨b, hb, ht⟩
  · exact .inl h
  exact .inr (mem_iUnion₂.mpr ⟨b, hb, hy, ht⟩)

end TopologyByExample.LambdaBranches
