/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-!
# Countable unions at the additive levels of a Borel hierarchy

We work with the recursion in the spectrum question, indexed by an arbitrary
well-order. For natural indices this gives exactly the finite hierarchy in the
companion question.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.LuzinLevels

open Set TopologicalSpace PorterWoodsMonkSetTheory

variable {ι X : Type} [LinearOrder ι] [TopologicalSpace X]

/-- Recursion for the additive classes, starting with the open sets. -/
@[expose] def Hierarchy (L : ι → Set (Set X)) : Prop :=
  ∀ i, ∀ A : Set X, A ∈ L i ↔
    IsOpen A ∨ ∃ f : ℕ → Set X, (∀ k, ∃ j < i, (f k)ᶜ ∈ L j) ∧ A = ⋃ k, f k

lemma hierarchy_exists (ι X : Type) [LinearOrder ι] [WellFoundedLT ι] [TopologicalSpace X] :
    ∃ L : ι → Set (Set X), Hierarchy L := by
  let step (i : ι) (r : ∀ j, j < i → Set (Set X)) : Set (Set X) :=
    {A | IsOpen A ∨ ∃ f : ℕ → Set X, (∀ n, ∃ j, ∃ h : j < i, (f n)ᶜ ∈ r j h) ∧
      A = ⋃ n, f n}
  let L : ι → Set (Set X) := wellFounded_lt.fix step
  refine ⟨L, fun i A ↦ ?_⟩
  have e : L i = step i fun j _ ↦ L j := wellFounded_lt.fix_eq _ _
  rw [e]
  simp only [step, mem_ofPred_eq, exists_prop]

private lemma union_closed [MetrizableSpace X] {U : Set X} (hu : IsOpen U) :
    ∃ f : ℕ → Set X, (∀ n, IsOpen (f n)ᶜ) ∧ U = ⋃ n, f n := by
  obtain ⟨g, hg, he⟩ := hu.isClosed_compl.isGδ.eq_iInter_nat
  refine ⟨fun n ↦ (g n)ᶜ, fun n ↦ ?_, ?_⟩
  · rw [compl_compl]
    exact hg n
  · rw [← compl_iInter, ← he, compl_compl]

namespace Hierarchy

variable {L : ι → Set (Set X)} {i j : ι} {A : Set X} (h : Hierarchy L)

include h

lemma basic (i : ι) (ha : IsOpen A) : A ∈ L i := (h i A).mpr (.inl ha)

lemma mono (hij : i ≤ j) (ha : A ∈ L i) : A ∈ L j := by
  rcases (h i A).mp ha with ho | ⟨f, hf, e⟩
  · exact h.basic _ ho
  refine (h j A).mpr (.inr ⟨f, fun n ↦ ?_, e⟩)
  obtain ⟨k, hk, hm⟩ := hf n
  exact ⟨k, hk.trans_le hij, hm⟩

lemma add [MetrizableSpace X] (hij : j < i) (ha : A ∈ L i) :
    ∃ f : ℕ → Set X, (∀ n, ∃ k < i, (f n)ᶜ ∈ L k) ∧ A = ⋃ n, f n := by
  rcases (h i A).mp ha with ho | hu
  · obtain ⟨g, hg, e⟩ := union_closed ho
    exact ⟨g, fun n ↦ ⟨j, hij, h.basic _ (hg n)⟩, e⟩
  · exact hu

lemma unions [MetrizableSpace X] {T : Type} [Countable T]
    (hij : j < i) {f : T → Set X} (hf : ∀ t, f t ∈ L i) : (⋃ t, f t) ∈ L i := by
  cases isEmpty_or_nonempty T with
  | inl ht => rw [iUnion_of_empty]; exact h.basic _ isOpen_empty
  | inr ht =>
    choose g hg he using fun t ↦ h.add hij (hf t)
    obtain ⟨p, hp⟩ := countable_iff_exists_surjective.mp (inferInstance : Countable (T × ℕ))
    refine (h i _).mpr (.inr ⟨fun n ↦ g (p n).1 (p n).2, fun n ↦ hg _ _, ?_⟩)
    ext x
    constructor
    · intro hx
      obtain ⟨t, hxt⟩ := mem_iUnion.mp hx
      rw [he] at hxt
      obtain ⟨k, hk⟩ := mem_iUnion.mp hxt
      obtain ⟨n, hn⟩ := hp (t, k)
      exact mem_iUnion.mpr ⟨n, by simpa only [hn] using hk⟩
    · intro hx
      obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨(p n).1, by rw [he]; exact mem_iUnion.mpr ⟨(p n).2, hn⟩⟩

lemma union [MetrizableSpace X] (hij : j < i) {B : Set X} (ha : A ∈ L i)
    (hb : B ∈ L i) : A ∪ B ∈ L i := by
  rw [union_eq_iUnion]
  exact h.unions hij (fun b ↦ by cases b <;> assumption)

lemma small [MetrizableSpace X] (hij : j < i) (ha : A.Countable) : A ∈ L i := by
  obtain ⟨f, hf, he⟩ := ha.isGδ_compl.eq_iInter_nat
  refine (h i A).mpr (.inr ⟨fun n ↦ (f n)ᶜ, fun n ↦ ⟨j, hij, ?_⟩, ?_⟩)
  · rw [compl_compl]
    exact h.basic _ (hf n)
  · rw [← compl_iInter, ← he, compl_compl]

lemma borel [WellFoundedLT ι] (ha : A ∈ L i) : IsBorelSet A := by
  induction i using WellFoundedLT.induction generalizing A with
  | ind i ih =>
    intro M ho hc hu
    rcases (h i A).mp ha with hop | ⟨f, hf, rfl⟩
    · exact ho A hop
    apply hu
    intro n
    obtain ⟨j, hj, hm⟩ := hf n
    simpa only [compl_compl] using hc _ (ih j hj hm M ho hc hu)

end Hierarchy

lemma nat_hierarchy [MetrizableSpace X] : Hierarchy (BorelLevelNat (X := X)) := by
  have opens {U : Set X} (hu : IsOpen U) (n) : U ∈ BorelLevelNat n := by
    induction n generalizing U with
    | zero => exact hu
    | succ n ih =>
      obtain ⟨f, hf, he⟩ := union_closed hu
      exact ⟨f, fun k ↦ ih (hf k), he⟩
  have step (n) {A : Set X} (ha : A ∈ BorelLevelNat n) : A ∈ BorelLevelNat (n + 1) := by
    induction n generalizing A with
    | zero => exact opens ha 1
    | succ n ih =>
      obtain ⟨f, hf, he⟩ := ha
      exact ⟨f, fun k ↦ ih (hf k), he⟩
  intro i A
  constructor
  · intro ha
    cases i with
    | zero => exact .inl ha
    | succ i =>
      obtain ⟨f, hf, he⟩ := ha
      exact .inr ⟨f, fun n ↦ ⟨i, Nat.lt_succ_self _, hf n⟩, he⟩
  · rintro (ho | ⟨f, hf, he⟩)
    · exact opens ho i
    cases i with
    | zero =>
      obtain ⟨j, hj, -⟩ := hf 0
      exact (Nat.not_lt_zero _ hj).elim
    | succ i =>
      refine ⟨f, fun n ↦ ?_, he⟩
      obtain ⟨j, hj, hm⟩ := hf n
      exact Nat.le_induction hm (fun k _ h ↦ step k h) i (Nat.le_of_lt_succ hj)

end TopologyByExample.OpenProblems.Resolved.LuzinLevels
