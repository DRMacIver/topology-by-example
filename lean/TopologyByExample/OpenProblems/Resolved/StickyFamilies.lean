/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Separation.Basic
import Mathlib.Data.Set.Countable
import Mathlib.Tactic.Choose
import Mathlib.Tactic.ByContra
import Mathlib.Order.Zorn
import Mathlib.Data.Nat.Pairing

/-!
# A countable-extent version of Gruenhage's sticky-set argument

Fix an open neighbourhood assignment N. To each finite set of points attach
countably many tests T. For each x in T the neighbourhood N x covers T, and
every point in the closure of any D passes a test attached to a finite part of D.
If the space has countable extent, countably many assigned sets cover it.

This specializes G. Gruenhage, *A note on D-spaces*, Propositions 2.2–2.4,
https://arxiv.org/abs/math/0503275 . Countable extent permits a direct
application of Zorn's lemma with a single countable extension step.
A pairing function schedules the tests instead of an elementary submodel.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.Sticky

variable {X : Type} [TopologicalSpace X] {N : X → Set X}
  {P : Set X → Set (Set X)} {D E F : Set X}

private def Safe (D : Set X) : Prop := ∀ A ⊆ D, IsClosed A

private theorem Safe.discrete (h : Safe D) : IsDiscrete D :=
  isDiscrete_iff_forall_mem_exists_isClosed.mpr fun A ha ↦
    ⟨A, h A ha, inter_eq_left.mpr ha⟩

private theorem Safe.add [T1Space X] (h : Safe D) (x : X) : Safe (insert x D) := by
  intro A ha
  by_cases hx : x ∈ A
  · have eq : A = insert x (A ∩ D) := by
      exact Subset.antisymm (fun a h' ↦ (ha h').imp id fun hd ↦ ⟨h', hd⟩)
        (insert_subset hx inter_subset_left)
    rw [eq]
    rw [Set.insert_eq]
    exact isClosed_singleton.union (h _ inter_subset_right)
  exact h A (fun a h' ↦ (ha h').resolve_left (fun e ↦ hx (e ▸ h')))

private def hit (N : X → Set X) (D : Set X) : Set X := ⋃ x ∈ D, N x

omit [TopologicalSpace X] in
private theorem hit_mono (h : D ⊆ E) : hit N D ⊆ hit N E := by
  intro x hx
  obtain ⟨y, hy, hyx⟩ := mem_iUnion₂.mp hx
  exact mem_iUnion₂.mpr ⟨y, h hy, hyx⟩

private def Extends (N : X → Set X) (D E : Set X) : Prop := D ⊆ E ∧ E ∩ hit N D ⊆ D

omit [TopologicalSpace X] in
private theorem Extends.trans (h : Extends N D E) (g : Extends N E F) : Extends N D F :=
  ⟨h.1.trans g.1, fun _ hx ↦ h.2 ⟨g.2 ⟨hx.1, hit_mono h.1 hx.2⟩, hx.2⟩⟩

private def tests (P : Set X → Set (Set X)) (D : Set X) : Set (Set X) :=
  ⋃ F ∈ {F | Set.Finite F ∧ F ⊆ D}, P F

private def Stable (N : X → Set X) (P : Set X → Set (Set X)) (D : Set X) : Prop :=
  D.Nonempty → ∀ T ∈ tests P D, T ⊆ hit N D

private theorem union_safe {ι : Type} (a : ι → Set X)
    (ho : ∀ x, IsOpen (N x)) (hs : ∀ i, Safe (a i))
    (he : ∀ i j, Extends N (a i) (a j) ∨ Extends N (a j) (a i))
    (hc : closure (⋃ i, a i) ⊆ hit N (⋃ i, a i)) : Safe (⋃ i, a i) := by
  intro A hA
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hc (closure_mono hA hx))
  obtain ⟨i, hi⟩ := mem_iUnion.mp hy
  have sub : N y ∩ A ⊆ a i := by
    rintro z ⟨hz, hz'⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hA hz')
    rcases he i j with h|h
    · exact h.2 ⟨hj, mem_iUnion₂.mpr ⟨y, hi, hz⟩⟩
    exact h.1 hj
  suffices x ∈ closure (N y ∩ A) from ((hs i _ sub).closure_eq ▸ this : x ∈ N y ∩ A).2
  apply mem_closure_iff.mpr
  intro U hu hxu
  obtain ⟨z, ⟨hz, hz'⟩, h⟩ := mem_closure_iff.mp hx _ (hu.inter (ho y)) ⟨hxu, hxy⟩
  exact ⟨z, hz, hz', h⟩

omit [TopologicalSpace X] in
private theorem union_tests {ι : Type} [Nonempty ι] (a : ι → Set X)
    (he : ∀ i j, Extends N (a i) (a j) ∨ Extends N (a j) (a i))
    {T : Set X} (ht : T ∈ tests P (⋃ i, a i)) : ∃ i, T ∈ tests P (a i) := by
  have aux (S : Set X) (hs : S.Finite) : S ⊆ ⋃ i, a i → ∃ i, S ⊆ a i := by
    induction S, hs using Set.Finite.induction_on with
    | empty => exact fun _ ↦ ⟨Classical.arbitrary ι, empty_subset _⟩
    | @insert x S _ _ ih =>
      intro h
      obtain ⟨i, hi⟩ := mem_iUnion.mp (h (mem_insert x S))
      obtain ⟨j, hj⟩ := ih ((subset_insert x S).trans h)
      rcases he i j with h|h
      · exact ⟨j, insert_subset (h.1 hi) hj⟩
      exact ⟨i, insert_subset hi (hj.trans h.1)⟩
  obtain ⟨S, ⟨hs, hsub⟩, ht⟩ := mem_iUnion₂.mp ht
  obtain ⟨i, hi⟩ := aux S hs hsub
  exact ⟨i, mem_iUnion₂.mpr ⟨S, ⟨hs, hi⟩, ht⟩⟩

private theorem stable_covers (hp : ∀ D : Set X, ∀ x ∈ closure D, ∃ T ∈ tests P D, x ∈ T)
    (h : Stable N P D) : closure D ⊆ hit N D := by
  intro x hx
  obtain ⟨T, ht, hxt⟩ := hp D x hx
  have hn : D.Nonempty := by
    by_contra! hd
    simp [hd] at hx
  exact h hn T ht hxt

private theorem larger [T1Space X] (ho : ∀ x, IsOpen (N x))
    (hp : ∀ D : Set X, ∀ x ∈ closure D, ∃ T ∈ tests P D, x ∈ T)
    (hc : ∀ F : Set X, F.Finite → (P F).Countable)
    (ht : ∀ F, ∀ T ∈ P F, ∀ x ∈ T, T ⊆ N x)
    (he : ∀ A : Set X, Safe A → A.Countable)
    (hs : Safe D) {x : X} (hx : x ∉ hit N D) :
    ∃ E : Set X, Safe E ∧ Stable N P E ∧ Extends N D E ∧ x ∈ E := by
  classical
  have list (A : Set X) : ∃ f : ℕ → Set X, Safe A → tests P A ⊆ range f := by
    by_cases h : Safe A
    · obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp
        ((countable_ofPred_finite_subset (he A h)).biUnion
          (t := fun F _ ↦ P F) fun F hF ↦ hc F hF.1)
      exact ⟨f, fun _ ↦ hf⟩
    exact ⟨fun _ ↦ ∅, fun ha ↦ (h ha).elim⟩
  choose l hl using list
  have step (A T : Set X) : ∃ B : Set X, Extends N A B ∧ (Safe A → Safe B) ∧
      ((∀ y ∈ T, T ⊆ N y) → T ⊆ hit N B) := by
    by_cases h : T ⊆ hit N A
    · exact ⟨A, ⟨Subset.rfl, inter_subset_left⟩, id, fun _ ↦ h⟩
    obtain ⟨y, hy, h'⟩ := not_subset.mp h
    refine ⟨insert y A, ⟨subset_insert _ _, fun z hz ↦ hz.1.resolve_left ?_⟩,
      fun h ↦ h.add _, fun g z hz ↦ mem_iUnion₂.mpr ⟨y, mem_insert _ _, g y hy hz⟩⟩
    rintro rfl
    exact h' hz.2
  choose add hadd using step
  let pick : (n : ℕ) → (∀ i < n, Set X) → Set X
    | 0, _ => insert x D
    | n + 1, g => add (g n (Nat.lt_succ_self n))
        (l (g n.unpair.1 (Nat.lt_succ_of_le (Nat.unpair_left_le n))) n.unpair.2)
  let a (n : ℕ) : Set X := Nat.strongRecOn n pick
  have eq (n) : a n = pick n (fun i _ ↦ a i) := Nat.strongRecOn_eq pick n
  have zero : a 0 = insert x D := eq 0
  have advance (n : ℕ) : a (n + 1) = add (a n) (l (a n.unpair.1) n.unpair.2) := eq _
  have sa (n : ℕ) : Safe (a n) := by
    induction n with
    | zero => rw [zero]; exact hs.add _
    | succ n ih => rw [advance]; exact (hadd _ _).2.1 ih
  have mono {n m : ℕ} (hn : n ≤ m) : Extends N (a n) (a m) := by
    induction m, hn using Nat.le_induction with
    | base => exact ⟨Subset.rfl, inter_subset_left⟩
    | succ m _ ih => rw [advance]; exact ih.trans (hadd _ _).1
  have chain (i j : ℕ) : Extends N (a i) (a j) ∨ Extends N (a j) (a i) :=
    (le_total i j).imp mono mono
  have st : Stable N P (⋃ i, a i) := by
    intro _ T hT
    obtain ⟨i, hi⟩ := union_tests a chain hT
    obtain ⟨j, hj⟩ := hl _ (sa i) hi
    let n := Nat.pair i j
    have e : l (a n.unpair.1) n.unpair.2 = T := by simpa only [n, Nat.unpair_pair] using hj
    obtain ⟨F, _, hf⟩ := mem_iUnion₂.mp hi
    apply Subset.trans _ (hit_mono (subset_iUnion a (n + 1)))
    rw [advance, e]
    exact (hadd _ _).2.2 (ht _ _ hf)
  have base : Extends N D (a 0) := by
    rw [zero]
    refine ⟨subset_insert _ _, fun z hz ↦ hz.1.resolve_left ?_⟩
    rintro rfl
    exact hx hz.2
  refine ⟨⋃ i, a i, union_safe a ho sa chain (stable_covers hp st), st,
    ⟨base.1.trans (subset_iUnion a 0), ?_⟩, mem_iUnion.mpr ⟨0, zero.symm ▸ mem_insert _ _⟩⟩
  rintro y ⟨hy, h⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hy
  exact (base.trans (mono (Nat.zero_le i))).2 ⟨hi, h⟩

/-- Countable extent and countably many local tests per finite set suffice for a
countable subcover by assigned neighbourhoods. -/
public theorem countable_cover [T1Space X] (ho : ∀ x, IsOpen (N x)) (hn : ∀ x, x ∈ N x)
    (he : ∀ A : Set X, IsClosed A → IsDiscrete A → A.Countable)
    (P : Set X → Set (Set X)) (hc : ∀ F : Set X, F.Finite → (P F).Countable)
    (ht : ∀ F, ∀ T ∈ P F, ∀ x ∈ T, T ⊆ N x)
    (hp : ∀ D : Set X, ∀ x ∈ closure D, ∃ F : Set X, F.Finite ∧ F ⊆ D ∧ ∃ T ∈ P F, x ∈ T) :
    ∃ D : Set X, D.Countable ∧ ∀ x, ∃ y ∈ D, x ∈ N y := by
  classical
  have ext (A : Set X) (h : Safe A) := he A (h A Subset.rfl) h.discrete
  have cov (D : Set X) (x : X) (hx : x ∈ closure D) : ∃ T ∈ tests P D, x ∈ T := by
    obtain ⟨F, hF, hs, T, ht, hxt⟩ := hp D x hx
    exact ⟨T, mem_iUnion₂.mpr ⟨F, ⟨hF, hs⟩, ht⟩, hxt⟩
  let S := {D : Set X // Safe D ∧ Stable N P D}
  have : Nonempty S := by
    refine ⟨⟨∅, fun A hA ↦ ?_, fun h ↦ (not_nonempty_empty h).elim⟩⟩
    rw [eq_empty_of_subset_empty hA]
    exact isClosed_empty
  let r (D E : S) := Extends N D.val E.val
  have bound (c : Set S) (h : IsChain r c) (hne : c.Nonempty) :
      ∃ E : S, ∀ D ∈ c, r D E := by
    have := hne.to_subtype
    let a (i : c) := i.val.val
    have chain (i j : c) : Extends N (a i) (a j) ∨ Extends N (a j) (a i) := by
      by_cases e : i.val = j.val
      · have : i = j := Subtype.ext e
        subst j
        exact Or.inl ⟨Subset.rfl, inter_subset_left⟩
      exact h i.property j.property e
    have stable : Stable N P (⋃ i, a i) := by
      rintro ⟨x, hx⟩ T hT
      obtain ⟨i, hi⟩ := union_tests a chain hT
      obtain ⟨j, hj⟩ := mem_iUnion.mp hx
      rcases chain i j with h|h
      · obtain ⟨F, ⟨hF, hs⟩, ht⟩ := mem_iUnion₂.mp hi
        apply Subset.trans _ (hit_mono (subset_iUnion a j))
        exact j.val.property.2 ⟨x, hj⟩ T (mem_iUnion₂.mpr ⟨F, ⟨hF, hs.trans h.1⟩, ht⟩)
      exact (i.val.property.2 ⟨x, h.1 hj⟩ T hi).trans (hit_mono (subset_iUnion a i))
    have safe := union_safe a ho (fun i ↦ i.val.property.1) chain (stable_covers cov stable)
    refine ⟨⟨⋃ i, a i, safe, stable⟩, fun D hd ↦ ⟨subset_iUnion a ⟨D, hd⟩, ?_⟩⟩
    rintro x ⟨hx, ht⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    rcases chain ⟨D, hd⟩ i with h|h
    · exact h.2 ⟨hi, ht⟩
    exact h.1 hi
  obtain ⟨D, hD⟩ := exists_maximal_of_nonempty_chains_bounded bound
    (fun h g ↦ Extends.trans h g)
  refine ⟨D.val, ext _ D.property.1, fun x ↦ ?_⟩
  suffices h : x ∈ hit N D.val by
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp h
    exact ⟨y, hy, hxy⟩
  by_contra hx
  obtain ⟨E, hs, hst, he', hx'⟩ := larger ho cov hc ht ext D.property.1 hx
  exact hx (mem_iUnion₂.mpr ⟨x, (hD ⟨E, hs, hst⟩ he').1 hx', hn x⟩)

end TopologyByExample.OpenProblems.Resolved.Sticky
