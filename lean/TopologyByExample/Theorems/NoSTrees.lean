/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Data.Finset.Basic
public import Mathlib.Data.Set.Countable
public import Mathlib.Logic.Equiv.List

/-!
# Finite trees of uncountable choices

We use the finite side condition argument of Todorčević as presented in
T. Yorioka's slides on killing S-spaces with a coherent Suslin tree,
slides 12 onward. A large relation has uncountably many first choices
which still allow a large relation on the remaining coordinates. For
each prefix we remember the entire set of choices if it is countable,
and a countable sample escaping finite covers otherwise.

This file was written by Codex (OpenAI GPT-6) working under the direction
of Evgenii Pavlov.
-/

public section

open Set

namespace TopologyByExample.NoS

variable {I : Type}

/-- The relation contains the branches of a tree of height n with uncountably many
successors at every nonterminal node. -/
@[expose] def large (R : Set (List I)) (n : ℕ) : Prop :=
  Nat.rec (motive := fun _ ↦ Set (List I) → Prop)
    (fun S ↦ [] ∈ S)
    (fun _ ih S ↦ ¬{x : I | ih {t | x :: t ∈ S}}.Countable) n R

/-- The choices after a prefix which leave a large relation of height n. -/
@[expose] def succs (R : Set (List I)) (l : List I) (n : ℕ) : Set I :=
  {x | large {t | l ++ x :: t ∈ R} n}

private def Good (U : I → Set I) (S B : Set I) : Prop :=
  B ⊆ S ∧ B.Countable ∧ ∀ F : Finset I, ∃ b ∈ B, ∀ f ∈ F, b ∉ U f

private noncomputable def sample (U : I → Set I) (S : Set I) : Set I := by
  classical
  exact if S.Countable then S else if h : ∃ B, Good U S B then h.choose else ∅

private theorem sample_countable (U : I → Set I) (S : Set I) : (sample U S).Countable := by
  classical
  unfold sample
  split
  · assumption
  split
  · rename_i h
    exact h.choose_spec.2.1
  exact countable_empty

private theorem sample_good {U : I → Set I} {S : Set I} (hs : ¬S.Countable)
    (h : ∃ B, Good U S B) : Good U S (sample U S) := by
  classical
  rw [sample, ite_eq_right hs, dite_eq_left h]
  exact h.choose_spec

private def words (A : Set I) : Set (List I) := {l | ∀ x ∈ l, x ∈ A}

private theorem words_countable {A : Set I} (ha : A.Countable) : (words A).Countable := by
  have : Countable A := ha.to_subtype
  refine (countable_range (fun l : List A ↦ l.map Subtype.val)).mono ?_
  intro l hl
  change ∀ x ∈ l, x ∈ A at hl
  induction l with
  | nil => exact ⟨[], rfl⟩
  | cons x xs ih =>
    obtain ⟨t, ht⟩ := ih (fun y hy ↦ hl y (List.mem_cons_of_mem _ hy))
    refine ⟨⟨x, hl x List.mem_cons_self⟩ :: t, ?_⟩
    exact congrArg (List.cons x) ht

/-- Points to add for all finite tests over A. The choice of sample depends
only on the successor set and U. -/
noncomputable def req (U : I → Set I) (T : Set (Set (List I))) (A : Set I) : Set I :=
  ⋃ R ∈ T, ⋃ l ∈ words A, ⋃ n : ℕ, sample U (succs R l n)

variable {T : Set (Set (List I))} {A : Set I} {R : Set (List I)} {l : List I} {n : ℕ}

/-- Countably many relations and labels give only countably many requirements. -/
theorem req_countable (U : I → Set I) (ht : T.Countable) (ha : A.Countable) :
    (req U T A).Countable := by
  unfold req
  apply ht.biUnion_iff.mpr
  intro R _
  apply (words_countable ha).biUnion_iff.mpr
  exact fun _ _ ↦ countable_iUnion fun _ ↦ sample_countable _ _

private theorem sample_subset (U : I → Set I) (hr : R ∈ T) (hl : ∀ x ∈ l, x ∈ A) :
    sample U (succs R l n) ⊆ req U T A :=
  fun _ hx ↦ mem_iUnion₂.mpr ⟨R, hr, mem_iUnion₂.mpr ⟨l, hl, mem_iUnion.mpr ⟨n, hx⟩⟩⟩

/-- Enlarging the sets of tests or labels preserves all old requirements. -/
theorem req_mono (U : I → Set I) {T' : Set (Set (List I))} {A' : Set I}
    (ht : T ⊆ T') (ha : A ⊆ A') : req U T A ⊆ req U T' A' := by
  intro x hx
  obtain ⟨R, hr, h⟩ := mem_iUnion₂.mp hx
  obtain ⟨l, hl, h⟩ := mem_iUnion₂.mp h
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  exact sample_subset U (ht hr) (fun y hy ↦ ha (hl y hy)) hn

/-- Only one test and finitely many labels are needed for each requirement. -/
theorem req_finite (U : I → Set I) {x : I} (h : x ∈ req U T A) :
    ∃ (R : Set (List I)) (F : Finset I), R ∈ T ∧ ↑F ⊆ A ∧ x ∈ req U {R} (↑F : Set I) := by
  classical
  obtain ⟨R, hr, h⟩ := mem_iUnion₂.mp h
  obtain ⟨l, hl, h⟩ := mem_iUnion₂.mp h
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  refine ⟨R, l.toFinset, hr, fun y hy ↦ hl y (List.mem_toFinset.mp hy), ?_⟩
  exact sample_subset U (mem_singleton R) (fun _ hy ↦ List.mem_toFinset.mpr hy) hn

/-- A small set of successors is included in full. -/
theorem small_succ (U : I → Set I) (hr : R ∈ T) (hl : ∀ x ∈ l, x ∈ A)
    (hs : (succs R l n).Countable) : succs R l n ⊆ req U T A := by
  have he : sample U (succs R l n) = succs R l n := by rw [sample, ite_eq_left hs]
  exact he ▸ sample_subset (n := n) U hr hl

variable {U : I → Set I}

/-- A large relation has a branch from the closed set A avoiding the prescribed
finite union of neighbourhoods. -/
theorem avoid
    (h : ∀ S : Set I, ¬S.Countable →
      ∃ B : Set I, B ⊆ S ∧ B.Countable ∧ ∀ F : Finset I, ∃ b ∈ B, ∀ f ∈ F, b ∉ U f)
    (hreq : req U T A ⊆ A) (hr : R ∈ T) (hlarge : large R n) (F : Finset I) :
    ∃ l : List I, l.length = n ∧ l ∈ R ∧ ∀ x ∈ l, x ∈ A ∧ ∀ f ∈ F, x ∉ U f := by
  have aux (k : ℕ) (p : List I) (hp : ∀ x ∈ p, x ∈ A)
      (hl : large {t | p ++ t ∈ R} k) :
      ∃ l : List I, l.length = k ∧ p ++ l ∈ R ∧ ∀ x ∈ l, x ∈ A ∧ ∀ f ∈ F, x ∉ U f := by
    induction k generalizing p with
    | zero => exact ⟨[], rfl, hl, fun _ hmem ↦ (List.not_mem_nil hmem).elim⟩
    | succ k ih =>
      have hs : ¬(succs R p k).Countable := hl
      obtain ⟨hsub, -, hw⟩ := sample_good (U := U) hs (h _ hs)
      obtain ⟨x, hx, hf⟩ := hw F
      have hxa := hreq (sample_subset U hr hp hx)
      have hp' : ∀ y ∈ p ++ [x], y ∈ A := by
        intro y hy
        rcases List.mem_append.mp hy with h' | h'
        · exact hp y h'
        · rwa [List.mem_singleton.mp h']
      have hl' : large {t | (p ++ [x]) ++ t ∈ R} k := by
        simpa only [List.append_assoc, List.singleton_append] using
          (show large {t | p ++ x :: t ∈ R} k from hsub hx)
      obtain ⟨l, hlen, hm, ha⟩ := ih (p ++ [x]) hp' hl'
      refine ⟨x :: l, by rw [List.length_cons, hlen], ?_, ?_⟩
      · simpa only [List.append_assoc, List.singleton_append] using hm
      intro y hy
      rcases List.mem_cons.mp hy with rfl | hy
      · exact ⟨hxa, hf⟩
      exact ha y hy
  exact aux n [] (fun _ hmem ↦ (List.not_mem_nil hmem).elim) hlarge

/-- The last term of a branch already witnesses the zero-height condition.
Move backwards, using the exclusion of small successor sets at every split. -/
theorem large_of_splits (hr : l ∈ R)
    (hs : ∀ p x q, l = p ++ x :: q →
      (succs R p q.length).Countable → x ∉ succs R p q.length) : large R l.length := by
  induction l generalizing R with
  | nil => exact hr
  | cons x q ih =>
    have ht : large {t | x :: t ∈ R} q.length := by
      refine ih (R := {t | x :: t ∈ R}) hr ?_
      intro p y r he
      exact hs (x :: p) y r (congrArg (List.cons x) he)
    exact fun hc ↦ hs [] x q rfl hc ht

end TopologyByExample.NoS
