/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Optimal.Bipolar
public import TopologyByExample.Theorems.Transversal.Optimal.Schedule

/-!
# Protecting selections inside an ideal

At each nonbase label, use only the prescribed tails of its children.
The request at that label concerns one array. If the array has small
union, protect the whole available part of that union. Otherwise protect
a small solution of the selection problem. Each array of covered sets
has a label where all the generators needed to cover it are children.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Cardinal

namespace TopologyByExample.Alpha.Triple.Scheduled

open TopologyByExample.Alpha.Matrix Forcing.RowBounds

/-- An ideal containing the fibres, together with a rule solvable on any
restriction that deletes only finitely many points of each infinite row. -/
structure Requirements (I : Set D → Prop) (Q : (ℕ → Set D) → Set D → Prop) : Prop where
  /-- Smallness is hereditary. -/
  lower : ∀ {U V}, U ⊆ V → I V → I U
  /-- Smallness is preserved by binary unions. -/
  union : ∀ {U V}, I U → I V → I (U ∪ V)
  /-- The standard rows are small. -/
  rows : ∀ i, I (row i)
  /-- Every available union of cofinite parts admits a small solution. -/
  feasible : ∀ s, (∀ n : ℕ, (s n : Set D).Infinite) → ∀ U ⊆ ⋃ n, s n,
    (∀ n, (s n \ U).Finite) → ∃ A ⊆ U, I A ∧ Q s A

/-- A family of tests enforcing the ideal bound and preserving the required selections. -/
structure Protected (I : Set D → Prop) (Q : (ℕ → Set D) → Set D → Prop)
    (J : Set (Set D)) : Prop where
  /-- The standard fibres avoid all tests. -/
  rows : ∀ i, Avoids J (row i)
  /-- The double orthogonal stays inside the prescribed ideal. -/
  bound : ∀ {A}, Avoids J A → I A
  /-- Small unions allow cofinite amalgamation, even for arrays with finite rows. -/
  merge : ∀ s : ℕ → Set D, (∀ n, Avoids J (s n)) → I (⋃ n : ℕ, s n) →
    ∃ A, Avoids J A ∧ ∀ n, (s n \ A).Finite
  /-- Every array of infinite sets avoiding the tests admits a solution avoiding the tests. -/
  select : ∀ s, (∀ n : ℕ, (s n : Set D).Infinite) → (∀ n, Avoids J (s n)) →
    ∃ A, Avoids J A ∧ Q s A

variable {I : Set D → Prop} {Q : (ℕ → Set D) → Set D → Prop}
  {b : ℕ → Index} {e : Index → ℕ → Index}

private def Handles (I : Set D → Prop) (Q : (ℕ → Set D) → Set D → Prop)
    (s : ℕ → Set D) (V B : Set D) : Prop :=
  I B ∧ B ⊆ V ∧ ((∀ n, (s n \ V).Finite) →
    (I (⋃ n, s n) → ∀ n, (s n \ B).Finite) ∧
    ((∀ n, (s n).Infinite) → ∃ A ⊆ B, Q s A))

private theorem nextSet (p : Requirements I Q) (s : ℕ → Set D) (V : Set D) :
    ∃ B, Handles I Q s V B := by
  have h₀ := p.lower (empty_subset _) (p.rows 0)
  by_cases hv : ∀ n, (s n \ V).Finite
  · let U := V ∩ ⋃ n, s n
    have hu (n) : (s n \ U).Finite := (hv n).subset fun _ h ↦
      ⟨h.1, fun he ↦ h.2 ⟨he, mem_iUnion.mpr ⟨n, h.1⟩⟩⟩
    by_cases hi : I (⋃ n, s n)
    · refine ⟨U, p.lower inter_subset_right hi, inter_subset_left, fun _ ↦
        ⟨fun _ ↦ hu, fun hs ↦ ?_⟩⟩
      obtain ⟨A, ha, -, hq⟩ := p.feasible s hs U inter_subset_right hu
      exact ⟨A, ha, hq⟩
    by_cases hs : ∀ n, (s n).Infinite
    · obtain ⟨A, ha, hm, hq⟩ := p.feasible s hs U inter_subset_right hu
      exact ⟨A, hm, ha.trans inter_subset_left, fun _ ↦
        ⟨fun h ↦ (hi h).elim, fun _ ↦ ⟨A, Subset.rfl, hq⟩⟩⟩
    exact ⟨∅, h₀, empty_subset _, fun _ ↦ ⟨fun h ↦ (hi h).elim, fun h ↦ (hs h).elim⟩⟩
  exact ⟨∅, h₀, empty_subset _, fun h ↦ (hv h).elim⟩

private theorem generators (p : Requirements I Q) (hb : Injective b) (he : Lists b e)
    (g : Index → ℕ → ℕ) (f : Index → ℕ → Set D) :
    ∃ P : Index → Set D, (∀ i, P (b i) = row i) ∧
      ∀ a ∉ range b, Handles I Q (f a) (tailUnion (P ∘ e a) (g a)) (P a) := by
  classical
  let P : Index → Set D := wellFounded_lt.fix fun a old ↦
    if h : a ∈ range b then row (invFun b a)
    else (nextSet p (f a) (tailUnion (fun k ↦ old (e a k) (he.1 a h k)) (g a))).choose
  refine ⟨P, fun i ↦ ?_, fun a ha ↦ ?_⟩
  · unfold P
    rw [WellFounded.fix_eq, dite_eq_left (mem_range_self i), leftInverse_invFun hb]
  conv =>
    rhs
    unfold P
    rw [WellFounded.fix_eq, dite_eq_right ha]
  exact (nextSet p (f a) (tailUnion (P ∘ e a) (g a))).choose_spec

private theorem support (base : Index) {P : Index → Set D} {s : ℕ → Set D}
    (hs : ∀ n, Covered P (s n)) :
    ∃ u : ℕ → Index, ∀ v : ℕ → Index, range u ⊆ range v →
      ∀ g : ℕ → ℕ, ∀ n, (s n \ tailUnion (P ∘ v) g).Finite := by
  let : Nonempty Index := ⟨base⟩
  choose F hF using hs
  obtain ⟨u, hu⟩ := countable_iff_exists_subset_range.mp
    (countable_iUnion fun n ↦ (F n).finite_toSet.countable)
  refine ⟨u, fun v hv g n ↦ ?_⟩
  let V := tailUnion (P ∘ v) g
  have hl (i : Index) (hi : i ∈ F n) : (P i \ V).Finite := by
    obtain ⟨k, rfl⟩ := hv (hu (mem_iUnion.mpr ⟨n, hi⟩))
    exact finite_tail_loss (P ∘ v) g k
  apply ((F n).finite_toSet.biUnion hl).subset
  intro z hz
  obtain ⟨i, hi, hzi⟩ := hF n z hz.1
  exact mem_iUnion₂.mpr ⟨i, hi, hzi, hz.2⟩

/-- Realize a feasible selection rule and all small-union amalgamations
inside an ideal, using one fixed family of tests. -/
theorem Requirements.protect (p : Requirements I Q) (h : Hypothesis) :
    ∃ J, Protected I Q J := by
  obtain ⟨b, hb, e, he, g, hg⟩ := h.1
  have hsize : #(ℕ → Set D) ≤ 𝔠 := by
    rw [mk_arrow, lift_id, lift_id, mk_set, mk_eq_aleph0 D, mk_nat, two_power_aleph0,
      continuum_power_aleph0]
  obtain ⟨f, hf⟩ := he.schedule h.continuum_eq hsize
  obtain ⟨P, hrow, hP⟩ := generators p hb he g f
  let J := testFamily P
  have safe (i) : Avoids J (P i) := fun _ h ↦ h i
  have small (i) : I (P i) := by
    by_cases hi : i ∈ range b
    · obtain ⟨k, rfl⟩ := hi
      rw [hrow]
      exact p.rows k
    exact (hP i hi).1
  have covered {A} (ha : Avoids J A) : Covered P A :=
    (bipolar he hg hrow fun i hi ↦ (hP i hi).2.1).mp ha
  have run (s : ℕ → Set D) (hs : ∀ n, Avoids J (s n)) :
      ∃ B, Avoids J B ∧ (I (⋃ n, s n) → ∀ n, (s n \ B).Finite) ∧
        ((∀ n, (s n).Infinite) → ∃ A ⊆ B, Q s A) := by
    obtain ⟨u, hu⟩ := support (b 0) (fun n ↦ covered (hs n))
    obtain ⟨i, hi, hfi, hv⟩ := hf s u
    have hw := (hP i hi).2.2
    rw [hfi] at hw
    exact ⟨P i, safe i, hw (hu _ hv _)⟩
  refine ⟨J, fun i ↦ hrow i ▸ safe (b i), fun ha ↦ ?_, fun s hs hu ↦ ?_, fun s hi hs ↦ ?_⟩
  · exact (covered ha).elim (p.lower (empty_subset _) (p.rows 0)) p.lower p.union small
  · obtain ⟨B, hb, hm, -⟩ := run s hs
    exact ⟨B, hb, hm hu⟩
  obtain ⟨B, hb, -, hm⟩ := run s hs
  obtain ⟨A, ha, hq⟩ := hm hi
  exact ⟨A, fun C hc ↦ (hb C hc).subset (inter_subset_inter ha Subset.rfl), hq⟩

end TopologyByExample.Alpha.Triple.Scheduled
