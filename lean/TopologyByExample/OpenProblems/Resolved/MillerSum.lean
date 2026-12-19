/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MillerLevels
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-!
# The ordinal sum of hierarchies stabilizing at finite levels

Place the examples in increasing order and require every set that meets one
component to include all earlier components. Such a set has at most one
nontrivial slice. Thus even if the component complexities are unbounded, any
one set in the resulting closed family has finite complexity. The slice maps
give the converse obstruction to stabilization at any uniform finite level.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.Miller

variable {X : Type}

private def unions (R : Set (Set X)) : Set (Set X) :=
  {A | ∃ f : ℕ → Set X, (∀ i, f i ∈ R) ∧ A = ⋃ i, f i}

private def inters (R : Set (Set X)) : Set (Set X) :=
  {A | ∃ f : ℕ → Set X, (∀ i, f i ∈ R) ∧ A = ⋂ i, f i}

/-- The alternating hierarchy in the statement. -/
private def alt (R : Set (Set X)) (n : ℕ) : Set (Set X) :=
  Nat.rec (motive := fun _ => Set (Set X)) R
    (fun k F => if k % 2 = 0 then unions F else inters F) n

private theorem alt_succ (R : Set (Set X)) (n : ℕ) :
    alt R (n + 1) = if n % 2 = 0 then unions (alt R n) else inters (alt R n) := rfl

section Component

variable {R : Set (Set X)} {m : ℕ}

/-- At even indices take the dual class, at odd indices the additive class. -/
private theorem alt_iff (h : Algebra R) (n : ℕ) (A : Set X) :
    A ∈ alt R n ↔ (if n % 2 = 0 then Aᶜ else A) ∈ Lev R n := by
  induction n generalizing A with
  | zero =>
    change A ∈ R ↔ Aᶜ ∈ R
    exact ⟨fun ha ↦ h.compl ha, fun ha ↦ by simpa using h.compl ha⟩
  | succ n ih =>
    by_cases e : n % 2 = 0
    · have o : (n + 1) % 2 ≠ 0 := by omega
      rw [alt_succ, ite_eq_left e, ite_eq_right o, Lev]
      constructor
      · rintro ⟨f, hf, rfl⟩
        refine ⟨(fun i ↦ (f i)ᶜ), ?_, by simp⟩
        intro i
        simpa only [ite_eq_left e] using (ih _).mp (hf i)
      · rintro ⟨f, hf, rfl⟩
        refine ⟨(fun i ↦ (f i)ᶜ), ?_, rfl⟩
        intro i
        apply (ih _).mpr
        simpa only [ite_eq_left e, compl_compl] using hf i
    · have o : (n + 1) % 2 = 0 := by omega
      rw [alt_succ, ite_eq_right e, ite_eq_left o, Lev]
      constructor
      · rintro ⟨f, hf, rfl⟩
        refine ⟨f, ?_, compl_iInter f⟩
        intro i
        simpa only [ite_eq_right e] using (ih _).mp (hf i)
      · rintro ⟨f, hf, he⟩
        refine ⟨f, ?_, compl_injective (he.trans (compl_iInter f).symm)⟩
        intro i
        apply (ih _).mpr
        simpa only [ite_eq_right e] using hf i

private theorem alt_le (h : Algebra R) (n : ℕ) : alt R n ⊆ Lev R (n + 1) := by
  intro A ha
  have H := (alt_iff h n A).mp ha
  split at H
  · simpa only [compl_compl] using lev_compl h H
  · exact lev_mono h (Nat.le_succ _) H

/-- A level closed under complement and countable union is already the entire
alternating hierarchy of the component. -/
private theorem exhausted (h : Algebra R) (hm : Algebra (Lev R m))
    (hu : ∀ f : ℕ → Set X, (∀ i, f i ∈ Lev R m) → (⋃ i, f i) ∈ Lev R m) :
    (⋃ n, alt R n) = Lev R m := by
  have bound (n : ℕ) : Lev R n ⊆ Lev R m := by
    induction n with
    | zero => exact lev_mono h (Nat.zero_le _)
    | succ n ih =>
      rintro A ⟨f, hf, rfl⟩
      exact hu _ fun i ↦ hm.compl (ih (hf i))
  apply Subset.antisymm
  · exact iUnion_subset fun n ↦ (alt_le h n).trans (bound _)
  · intro A ha
    apply mem_iUnion.mpr
    refine ⟨m, (alt_iff h m A).mpr ?_⟩
    split
    · exact hm.compl ha
    · exact ha

end Component

private def slice (i : ℕ) (A : Set (ℕ × X)) : Set X := Prod.mk i ⁻¹' A

private def pad (i : ℕ) (A : Set X) : Set (ℕ × X) :=
  {p | p.1 < i ∨ p.1 = i ∧ p.2 ∈ A}

private def layered (A : Set (ℕ × X)) : Prop :=
  ∀ ⦃i j : ℕ⦄, i < j → ∀ ⦃x : X⦄, (j, x) ∈ A → ∀ y : X, (i, y) ∈ A

private def glue (R : ℕ → Set (Set X)) : Set (Set (ℕ × X)) :=
  {A | layered A ∧ ∀ i, slice i A ∈ R i}

private theorem slice_pad (i : ℕ) (A : Set X) : slice i (pad i A) = A := by
  ext x
  simp [slice, pad]

private theorem pad_union (i : ℕ) (f : ℕ → Set X) :
    pad i (⋃ k, f k) = ⋃ k, pad i (f k) := by
  ext ⟨j, x⟩
  rcases lt_trichotomy j i with hl | rfl | hg
  · simp [pad, hl]
  · simp [pad]
  · simp [pad, hg.not_gt, hg.ne']

private theorem pad_inter (i : ℕ) (f : ℕ → Set X) :
    pad i (⋂ k, f k) = ⋂ k, pad i (f k) := by
  ext ⟨j, x⟩
  rcases lt_trichotomy j i with hl | rfl | hg
  · simp [pad, hl]
  · simp [pad]
  · simp [pad, hg.not_gt, hg.ne']

variable {R : ℕ → Set (Set X)} {A B : Set (ℕ × X)}

private theorem glue_union (h : ∀ i, Algebra (R i)) (ha : A ∈ glue R) (hb : B ∈ glue R) :
    A ∪ B ∈ glue R := by
  refine ⟨?_, fun i ↦ (h i).union (ha.2 i) (hb.2 i)⟩
  intro i j hij x hx y
  exact hx.imp (fun hh ↦ ha.1 hij hh y) (fun hh ↦ hb.1 hij hh y)

private theorem glue_inter (h : ∀ i, Algebra (R i)) (ha : A ∈ glue R) (hb : B ∈ glue R) :
    A ∩ B ∈ glue R := by
  refine ⟨?_, fun i ↦ (h i).inter (ha.2 i) (hb.2 i)⟩
  intro i j hij x hx y
  exact ⟨ha.1 hij hx.1 y, hb.1 hij hx.2 y⟩

private theorem glue_unions {f : ℕ → Set (ℕ × X)} (hf : ∀ k, f k ∈ glue R) :
    (⋃ k, f k) ∈ glue (fun i ↦ unions (R i)) := by
  refine ⟨?_, fun i ↦ ⟨fun k ↦ slice i (f k), fun k ↦ (hf k).2 i, preimage_iUnion⟩⟩
  intro i j hij x hx y
  obtain ⟨k, hk⟩ := mem_iUnion.mp hx
  exact mem_iUnion.mpr ⟨k, (hf k).1 hij hk y⟩

private theorem glue_inters {f : ℕ → Set (ℕ × X)} (hf : ∀ k, f k ∈ glue R) :
    (⋂ k, f k) ∈ glue (fun i ↦ inters (R i)) := by
  refine ⟨?_, fun i ↦ ⟨fun k ↦ slice i (f k), fun k ↦ (hf k).2 i, preimage_iInter⟩⟩
  intro i j hij x hx y
  exact mem_iInter.mpr fun k ↦ (hf k).1 hij (mem_iInter.mp hx k) y

/-- Projecting to any component preserves every alternating level. -/
private theorem project (n : ℕ) :
    alt (glue R) n ⊆ glue (fun i ↦ alt (R i) n) := by
  induction n with
  | zero => exact Subset.rfl
  | succ n ih =>
    by_cases e : n % 2 = 0
    · simp only [alt_succ, ite_eq_left e]
      rintro A ⟨f, hf, rfl⟩
      exact glue_unions fun k ↦ ih (hf k)
    · simp only [alt_succ, ite_eq_right e]
      rintro A ⟨f, hf, rfl⟩
      exact glue_inters fun k ↦ ih (hf k)

/-- Inserting a slice and filling the components below it also preserves levels. -/
private theorem pad_mem (h : ∀ i, Algebra (R i)) (i n : ℕ) {D : Set X}
    (hd : D ∈ alt (R i) n) : pad i D ∈ alt (glue R) n := by
  induction n generalizing D with
  | zero =>
    refine ⟨?_, ?_⟩
    · intro j k hj x hx y
      exact Or.inl (hj.trans_le (show k ≤ i from hx.elim le_of_lt fun e ↦ e.1.le))
    · intro j
      rcases lt_trichotomy j i with hl | rfl | hg
      · have he : slice j (pad i D) = univ := eq_univ_of_forall fun _ ↦ Or.inl hl
        rw [he]
        exact (h j).univ
      · rwa [slice_pad]
      · have he : slice j (pad i D) = ∅ := by
          ext x
          simp [slice, pad, hg.not_gt, hg.ne']
        rw [he]
        exact (h j).empty
  | succ n ih =>
    by_cases e : n % 2 = 0
    · rw [alt_succ, ite_eq_left e] at hd ⊢
      obtain ⟨f, hf, rfl⟩ := hd
      exact ⟨fun k ↦ pad i (f k), fun k ↦ ih (hf k), pad_union i f⟩
    · rw [alt_succ, ite_eq_right e] at hd ⊢
      obtain ⟨f, hf, rfl⟩ := hd
      exact ⟨fun k ↦ pad i (f k), fun k ↦ ih (hf k), pad_inter i f⟩

/-- Only the unique partial slice, if there is one, needs a complexity bound.
This is why the global family is closed despite the lack of a uniform bound. -/
private theorem assemble (h : ∀ i, Algebra (R i))
    (ha : A ∈ glue (fun i ↦ ⋃ n, alt (R i) n)) : A ∈ ⋃ n, alt (glue R) n := by
  by_cases partialSlice : ∃ (i : ℕ) (x y : X), (i, x) ∈ A ∧ (i, y) ∉ A
  · obtain ⟨i, x, y, hx, hy⟩ := partialSlice
    have he : A = pad i (slice i A) := by
      ext ⟨j, z⟩
      change (j, z) ∈ A ↔ j < i ∨ j = i ∧ (i, z) ∈ A
      constructor
      · intro hz
        rcases lt_trichotomy j i with hl | rfl | hg
        · exact Or.inl hl
        · exact Or.inr ⟨rfl, hz⟩
        · exact (hy (ha.1 hg hz y)).elim
      · rintro (hl | ⟨rfl, hz⟩)
        · exact ha.1 hl hx z
        · exact hz
    obtain ⟨n, hn⟩ := mem_iUnion.mp (ha.2 i)
    rw [he]
    exact mem_iUnion.mpr ⟨n, pad_mem h i n hn⟩
  apply mem_iUnion.mpr
  refine ⟨0, ha.1, ?_⟩
  intro i
  rcases (slice i A).eq_empty_or_nonempty with he | ⟨x, hx⟩
  · rw [he]
    exact (h i).empty
  · have he : slice i A = univ :=
      eq_univ_of_forall fun y ↦ by_contra fun hy ↦ partialSlice ⟨i, x, y, hx, hy⟩
    rw [he]
    exact (h i).univ

private theorem identify (h : ∀ i, Algebra (R i)) :
    (⋃ n, alt (glue R) n) = glue (fun i ↦ ⋃ n, alt (R i) n) := by
  apply Subset.antisymm _ (fun _ ↦ assemble h)
  rintro A ha
  obtain ⟨n, hn⟩ := mem_iUnion.mp ha
  exact ⟨(project n hn).1, fun i ↦ mem_iUnion.mpr ⟨n, (project n hn).2 i⟩⟩

private theorem closed (h : ∀ i, Algebra (R i))
    (hu : ∀ i, ∀ f : ℕ → Set X, (∀ k, f k ∈ R i) → (⋃ k, f k) ∈ R i)
    (f : ℕ → Set (ℕ × X)) (hf : ∀ k, f k ∈ glue R) :
    (⋃ k, f k) ∈ glue R ∧ (⋂ k, f k) ∈ glue R := by
  constructor
  · refine ⟨(glue_unions hf).1, ?_⟩
    intro i
    rw [slice, preimage_iUnion]
    exact hu i _ fun k ↦ (hf k).2 i
  · refine ⟨(glue_inters hf).1, ?_⟩
    intro i
    rw [slice, preimage_iInter]
    have he := (h i).compl (hu i _ fun k ↦ (h i).compl ((hf k).2 i))
    rw [← compl_iInter, compl_compl] at he
    exact he

/-- Unbounded finite examples on one set suffice to refute Miller's stabilization
assertion. Take their ordinal sum, keeping the Boolean operations only within
individual components. -/
public theorem miller_sum (h : ∀ n : ℕ, ∃ R : Set (Set X), Algebra R ∧
    ∃ m, Algebra (Lev R m) ∧
      (∀ f : ℕ → Set X, (∀ i, f i ∈ Lev R m) → (⋃ i, f i) ∈ Lev R m) ∧
      ∃ A ∈ Lev R m, A ∉ Lev R n) :
    ¬ PorterWoodsMonkSetTheory.AbstractBorelRingUnionStabilizesAtFiniteLevel := by
  choose R hR h using h
  choose m hm hu hw using h
  have he : (⋃ n, alt (glue R) n) = glue (fun i ↦ Lev (R i) (m i)) := by
    rw [identify hR]
    exact congrArg glue (funext fun i ↦ exhausted (hR i) (hm i) (hu i))
  have hc : ∀ f : ℕ → Set (ℕ × X), (∀ k, f k ∈ ⋃ n, alt (glue R) n) →
      (⋃ k, f k) ∈ ⋃ n, alt (glue R) n ∧ (⋂ k, f k) ∈ ⋃ n, alt (glue R) n := by
    rw [he]
    exact closed hm hu
  intro stable
  obtain ⟨n, hn⟩ := stable (ℕ × X) (glue R)
    (fun _ ha _ hb ↦ glue_union hR ha hb) (fun _ ha _ hb ↦ glue_inter hR ha hb) hc
  change (⋃ k, alt (glue R) k) = alt (glue R) n at hn
  obtain ⟨D, hd, hbad⟩ := hw (n + 1)
  rw [← exhausted (hR _) (hm _) (hu _)] at hd
  obtain ⟨k, hk⟩ := mem_iUnion.mp hd
  have hh : pad (n + 1) D ∈ alt (glue R) n := by
    rw [← hn]
    exact mem_iUnion.mpr ⟨k, pad_mem hR _ k hk⟩
  have hp := (project n hh).2 (n + 1)
  rw [slice_pad] at hp
  exact hbad (alt_le (hR _) n hp)

end TopologyByExample.OpenProblems.Resolved.Miller
