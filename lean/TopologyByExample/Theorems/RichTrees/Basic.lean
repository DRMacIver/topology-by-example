/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Rich trees of words over the one-point compactification

We consider trees of finite words with letters in the one-point compactification of the natural
numbers. A tree is good at its root if the letter at infinity and many natural numbers occur as
first letters, and every word that follows the letter at infinity also follows almost all of these
numbers. A tree is rich if every node has an extension at which the tree is good. Here "many" means
all natural numbers or infinitely many of them, according to a parameter. This file contains the
elementary operations on rich trees.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter OnePoint

namespace TopologyByExample.RichTrees

/-- The letters are the natural numbers and a point at infinity. -/
abbrev Letter := OnePoint ℕ

/-- Finite words. -/
abbrev Word := List Letter

/-- Large sets of natural numbers: all numbers, or infinitely many, according to a parameter. -/
def Big (κ : Bool) (A : Set ℕ) : Prop := if κ then A = univ else A.Infinite

/-- The part of a set between two numbers is as large as required. -/
def Prog (κ : Bool) (k k' : ℕ) (A : Set ℕ) : Prop :=
  if κ then ∀ i < k', i ∈ A else ∃ i, k ≤ i ∧ i < k' ∧ i ∈ A

variable {κ : Bool} {T R U : Set Word} {A B : Set ℕ} {s t r : Word} {v : Letter}

theorem Big.infinite (h : Big κ A) : A.Infinite := by
  cases κ
  · exact h
  · have : A = univ := h
    exact this ▸ infinite_univ

theorem Prog.mono {k k' : ℕ} (h : Prog κ k k' A) (hAB : A ⊆ B) : Prog κ k k' B := by
  cases κ
  · simp only [Prog, Bool.false_eq_true, ite_false] at h ⊢
    obtain ⟨i, h1, h2, h3⟩ := h
    exact ⟨i, h1, h2, hAB h3⟩
  · simp only [Prog, ite_true] at h ⊢
    exact fun i hi ↦ hAB (h i hi)

theorem Prog.congr {k k' : ℕ} (h : Prog κ k k' A) (hAB : ∀ i < k', i ∈ A → i ∈ B) :
    Prog κ k k' B := by
  cases κ
  · simp only [Prog, Bool.false_eq_true, ite_false] at h ⊢
    obtain ⟨i, h1, h2, h3⟩ := h
    exact ⟨i, h1, h2, hAB i h2 h3⟩
  · simp only [Prog, ite_true] at h ⊢
    exact fun i hi ↦ hAB i hi (h i hi)

theorem Big.exists_prog (h : Big κ A) (k N : ℕ) : ∃ k' ≥ N, k < k' ∧ Prog κ k k' A := by
  obtain ⟨i, hi, hki⟩ := h.infinite.exists_gt k
  refine ⟨max N (i + 1), le_max_left _ _, by lia, ?_⟩
  cases κ
  · simp only [Prog, Bool.false_eq_true, ite_false]
    exact ⟨i, hki.le, by lia, hi⟩
  · have : A = univ := h
    exact fun i _ ↦ this ▸ mem_univ i

theorem big_of_prog {k : ℕ → ℕ} (hk : StrictMono k) (h : ∀ n, Prog κ (k n) (k (n + 1)) A) :
    Big κ A := by
  cases κ
  · simp only [Prog, Big, Bool.false_eq_true, ite_false] at h ⊢
    refine infinite_of_forall_exists_gt fun M ↦ ?_
    obtain ⟨i, h1, -, h3⟩ := h (M + 1)
    exact ⟨i, h3, (Nat.lt_succ_self M).trans_le (hk.le_apply.trans h1)⟩
  · simp only [Prog, Big, ite_true] at h ⊢
    exact eq_univ_of_forall fun i ↦ h i i ((Nat.lt_succ_self i).trans_le hk.le_apply)

/-- The words that follow a letter. -/
def quot (T : Set Word) (v : Letter) : Set Word := {t | v :: t ∈ T}

/-- The words that follow a word. -/
def res (T : Set Word) (s : Word) : Set Word := {t | s ++ t ∈ T}

theorem mem_quot : t ∈ quot T v ↔ v :: t ∈ T := Iff.rfl

theorem mem_res : t ∈ res T s ↔ s ++ t ∈ T := Iff.rfl

theorem res_nil : res T [] = T := rfl

theorem res_cons : res T (v :: s) = res (quot T v) s := rfl

theorem res_append : res T (s ++ t) = res (res T s) t := by
  ext u
  simp only [mem_res, List.append_assoc]

theorem quot_mono (h : R ⊆ T) (v : Letter) : quot R v ⊆ quot T v := fun _ ht ↦ h ht

/-- The tree is good at the root. -/
structure Good (κ : Bool) (T : Set Word) : Prop where
  infty : [∞] ∈ T
  big : Big κ {a : ℕ | [(a : Letter)] ∈ T}
  conv : ∀ r, ∞ :: r ∈ T → ∀ᶠ a : ℕ in atTop, [(a : Letter)] ∈ T → (a : Letter) :: r ∈ T

/-- A set of words closed under initial segments, every member of which has an extension at which
the set is good. The empty set is allowed. -/
structure Rich (κ : Bool) (T : Set Word) : Prop where
  pre : ∀ s t, s ++ t ∈ T → s ∈ T
  good : ∀ s ∈ T, ∃ t, s ++ t ∈ T ∧ Good κ (res T (s ++ t))

theorem Rich.empty : Rich κ ∅ := ⟨fun _ _ h ↦ h, fun _ h ↦ h.elim⟩

theorem Rich.nil (h : Rich κ T) (ht : t ∈ T) : [] ∈ T := h.pre [] t ht

theorem Rich.res (h : Rich κ T) (s : Word) : Rich κ (res T s) := by
  refine ⟨fun a b hab ↦ h.pre (s ++ a) b ?_, fun a ha ↦ ?_⟩
  · rwa [mem_res, ← List.append_assoc] at hab
  · obtain ⟨t, ht, hg⟩ := h.good (s ++ a) ha
    rw [List.append_assoc] at ht hg
    exact ⟨t, ht, res_append (T := T) ▸ hg⟩

theorem Rich.quot (h : Rich κ T) (v : Letter) : Rich κ (quot T v) := h.res [v]

theorem Rich.exists_letter (h : Rich κ T) (h0 : [] ∈ T) : ∃ v, [v] ∈ T := by
  obtain ⟨t, ht, hg⟩ := h.good [] h0
  rcases t with _ | ⟨v, t⟩
  · exact ⟨∞, hg.infty⟩
  · exact ⟨v, h.pre [v] t ht⟩

/-- The tree with given subtrees above the letters. -/
def mk (R : Letter → Set Word) : Set Word :=
  {t | match t with
    | [] => True
    | v :: u => u ∈ R v}

theorem nil_mem_mk {R : Letter → Set Word} : [] ∈ mk R := trivial

theorem cons_mem_mk {R : Letter → Set Word} : v :: t ∈ mk R ↔ t ∈ R v := Iff.rfl

theorem quot_mk {R : Letter → Set Word} : quot (mk R) v = R v := rfl

theorem mk_subset {R : Letter → Set Word} (h0 : [] ∈ T) (h : ∀ v, R v ⊆ quot T v) : mk R ⊆ T := by
  rintro (_ | ⟨v, t⟩) ht
  · exact h0
  · exact h v ht

theorem rich_mk {R : Letter → Set Word} (hR : ∀ v, Rich κ (R v)) (hv : [] ∈ R v) :
    Rich κ (mk R) := by
  have key (w : Letter) (s : Word) (hs : s ∈ R w) :
      ∃ t, w :: (s ++ t) ∈ mk R ∧ Good κ (RichTrees.res (mk R) (w :: (s ++ t))) := (hR w).good s hs
  constructor
  · rintro (_ | ⟨w, s⟩) t h
    · exact nil_mem_mk
    · exact (hR w).pre s t h
  · rintro (_ | ⟨w, s⟩) hs
    · obtain ⟨t, h⟩ := key v [] hv
      exact ⟨v :: t, h⟩
    · exact key w s hs

/-! ### Infinite sequences -/

/-- Infinite sequences of letters. -/
abbrev Point := ℕ → Letter

/-- The sequence with a given first letter and a given tail. -/
def cons (v : Letter) (x : Point) : Point := fun n ↦ Nat.casesOn n v x

/-- The tail of a sequence. -/
def tail (x : Point) : Point := fun n ↦ x (n + 1)

/-- The initial segments of a sequence. -/
def pre : Point → ℕ → Word
  | _, 0 => []
  | x, n + 1 => x 0 :: pre (tail x) n

/-- The sequence that starts with a word and goes on with a sequence. -/
def app : Word → Point → Point
  | [], x => x
  | v :: s, x => cons v (app s x)

theorem cons_zero (v : Letter) (x : Point) : cons v x 0 = v := rfl

theorem tail_cons (v : Letter) (x : Point) : tail (cons v x) = x := rfl

theorem cons_tail (x : Point) : cons (x 0) (tail x) = x := by
  funext n
  cases n <;> rfl

theorem pre_cons (v : Letter) (x : Point) (n : ℕ) : pre (cons v x) (n + 1) = v :: pre x n := rfl

theorem length_pre (x : Point) (n : ℕ) : (pre x n).length = n := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => simp only [pre, List.length_cons, ih]

theorem pre_add (x : Point) (n m : ℕ) :
    pre x (n + m) = pre x n ++ pre (fun i ↦ x (i + n)) m := by
  induction n generalizing x with
  | zero => simp only [Nat.zero_add, Nat.add_zero, pre, List.nil_append]
  | succ n ih =>
    rw [show n + 1 + m = (n + m) + 1 by lia, pre, ih, pre, List.cons_append]
    rfl

theorem app_pre (x : Point) (n : ℕ) : app (pre x n) (fun i ↦ x (i + n)) = x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => exact (congrArg (cons (x 0)) (ih (tail x))).trans (cons_tail x)

theorem pre_app (s : Word) (x : Point) (n : ℕ) : pre (app s x) (s.length + n) = s ++ pre x n := by
  induction s with
  | nil => simp only [List.length_nil, Nat.zero_add, app, List.nil_append]
  | cons v s ih =>
    rw [List.length_cons, show s.length + 1 + n = s.length + n + 1 by lia, app, pre_cons, ih]
    rfl

/-- The infinite branches of a tree. -/
def body (T : Set Word) : Set Point := {x | ∀ n, pre x n ∈ T}

theorem body_mono (h : R ⊆ T) : body R ⊆ body T := fun _ hx n ↦ h (hx n)

theorem Rich.cons_mem_body (h : Rich κ T) {x : Point} :
    cons v x ∈ body T ↔ x ∈ body (RichTrees.quot T v) := by
  refine ⟨fun hx n ↦ hx (n + 1), fun hx n ↦ ?_⟩
  cases n with
  | zero => exact h.nil (hx 0)
  | succ n => exact hx n

theorem Rich.app_mem_body (h : Rich κ T) {x : Point} :
    app s x ∈ body T ↔ x ∈ body (RichTrees.res T s) := by
  induction s generalizing T with
  | nil => exact Iff.rfl
  | cons v s ih => exact h.cons_mem_body.trans (ih (h.quot v))

theorem Rich.exists_mem_body (h : Rich κ T) (h0 : [] ∈ T) : ∃ x, x ∈ body T := by
  let S := {T : Set Word // Rich κ T ∧ [] ∈ T}
  choose f hf using fun T : S ↦ T.property.1.exists_letter T.property.2
  let g (T : S) : S := ⟨RichTrees.quot T.val (f T), T.property.1.quot _, hf T⟩
  let x : ℕ → S → Letter := Nat.rec f fun _ y T ↦ y (g T)
  refine ⟨fun n ↦ x n ⟨T, h, h0⟩, fun n ↦ ?_⟩
  have key (n : ℕ) : ∀ T : S, RichTrees.pre (fun n ↦ x n T) n ∈ T.val := by
    induction n with
    | zero => exact fun T ↦ T.property.2
    | succ n ih => exact fun T ↦ ih (g T)
  exact key n ⟨T, h, h0⟩

/-! ### Grafting -/

/-- Adding a word outside a rich tree, and a rich tree above it. -/
theorem exists_graft_one (hR : Rich κ R) (hr : r ∉ R) (hU : Rich κ U) (h0 : [] ∈ U) :
    ∃ R', Rich κ R' ∧ R ⊆ R' ∧ r ∈ R' ∧ (∀ T, Rich κ T → R ⊆ T → r ∈ T → U ⊆ RichTrees.res T r →
      R' ⊆ T) ∧ ∀ x ∈ body R', x ∈ body R ∨ ∃ y ∈ body U, x = app r y := by
  let R' : Set Word := {t | t ∈ R ∨ t <+: r ∨ ∃ u ∈ U, t = r ++ u}
  have hext (u : Word) : RichTrees.res R' (r ++ u) = {t | t ∈ RichTrees.res U u ∨ u ++ t = []} := by
    ext t
    constructor
    · rintro (h | h | ⟨u', hu', h⟩)
      · rw [List.append_assoc] at h
        exact (hr (hR.pre _ _ h)).elim
      · have h1 := h.length_le
        rw [List.append_assoc, List.length_append] at h1
        exact .inr (List.length_eq_zero_iff.mp (by lia))
      · rw [List.append_assoc, List.append_cancel_left_eq] at h
        exact .inl (h ▸ hu' : u ++ t ∈ U)
    · rintro (h | h)
      · exact .inr (.inr ⟨u ++ t, h, List.append_assoc _ _ _⟩)
      · exact .inr (.inl (by rw [List.append_assoc, h, List.append_nil]))
  have hext' (u : Word) : RichTrees.res R' (r ++ u) = RichTrees.res U u := by
    rw [hext]
    ext t
    exact or_iff_left_of_imp fun h ↦ (h ▸ h0 : u ++ t ∈ U)
  have hU' (u : Word) (hu : u ∈ U) :
      ∃ t, r ++ (u ++ t) ∈ R' ∧ Good κ (RichTrees.res R' (r ++ (u ++ t))) := by
    obtain ⟨t, ht, hg⟩ := hU.good u hu
    exact ⟨t, .inr (.inr ⟨_, ht, rfl⟩), hext' (u ++ t) ▸ hg⟩
  have hpre (s t) (h : s ++ t ∈ R') : s ∈ R' := by
    rcases h with h | h | ⟨u, hu, h⟩
    · exact .inl (hR.pre _ _ h)
    · exact .inr (.inl ((List.prefix_append s t).trans h))
    · rcases List.append_eq_append_iff.mp h with ⟨a, ha, -⟩ | ⟨a, ha, hb⟩
      · exact .inr (.inl ⟨a, ha.symm⟩)
      · exact .inr (.inr ⟨a, hU.pre a t (hb ▸ hu), ha⟩)
  refine ⟨R', ⟨hpre, fun s hs ↦ ?_⟩, fun t ht ↦ .inl ht, .inr (.inl (List.prefix_refl r)),
    fun T hT hRT hrT hUT ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases hsr : s <+: r
    · obtain ⟨w, rfl⟩ := hsr
      obtain ⟨t, ht, hg⟩ := hU' [] h0
      rw [List.nil_append, List.append_assoc] at ht hg
      exact ⟨w ++ t, ht, hg⟩
    rcases hs with hs | hs | ⟨u, hu, rfl⟩
    · obtain ⟨t, ht, hg⟩ := hR.good s hs
      have h1 : RichTrees.res R' (s ++ t) = RichTrees.res R (s ++ t) := by
        ext t'
        refine ⟨?_, fun h ↦ .inl h⟩
        rintro (h | h | ⟨u, hu, h⟩)
        · exact h
        · rw [List.append_assoc] at h
          exact (hsr ((List.prefix_append _ _).trans h)).elim
        · rw [List.append_assoc] at h
          rcases List.append_eq_append_iff.mp h with ⟨a, ha, -⟩ | ⟨a, ha, -⟩
          · exact (hsr ⟨a, ha.symm⟩).elim
          · exact (hr (hR.pre r a (ha ▸ hs))).elim
      exact ⟨t, .inl ht, h1 ▸ hg⟩
    · exact (hsr hs).elim
    · obtain ⟨t, ht, hg⟩ := hU' u hu
      rw [← List.append_assoc] at ht hg
      exact ⟨t, ht, hg⟩
  · rintro t (h | ⟨w, rfl⟩ | ⟨u, hu, rfl⟩)
    · exact hRT h
    · exact hT.pre _ _ hrT
    · exact hUT hu
  · by_cases hxR : x ∈ body R
    · exact .inl hxR
    obtain ⟨n₀, hn₀⟩ : ∃ n, pre x n ∉ R := not_forall.mp hxR
    have key (m : ℕ) : ∃ u ∈ U, pre x r.length = r ∧
        pre (fun i ↦ x (i + r.length)) (n₀ + 1 + m) = u := by
      have h1 := hx (r.length + (n₀ + 1 + m))
      rcases h1 with h1 | h1 | ⟨u, hu, h1⟩
      · rw [show r.length + (n₀ + 1 + m) = n₀ + (r.length + 1 + m) by lia, pre_add] at h1
        exact (hn₀ (hR.pre _ _ h1)).elim
      · have := h1.length_le
        rw [length_pre] at this
        lia
      · rw [pre_add] at h1
        obtain ⟨h2, h3⟩ := List.append_inj h1 (length_pre _ _)
        exact ⟨u, hu, h2, h3⟩
    refine .inr ⟨fun i ↦ x (i + r.length), fun m ↦ ?_, ?_⟩
    · obtain ⟨u, hu, -, h2⟩ := key m
      rw [show n₀ + 1 + m = m + (n₀ + 1) by lia, pre_add] at h2
      exact hU.pre _ _ (h2 ▸ hu)
    · obtain ⟨-, -, h1, -⟩ := key 0
      conv_lhs => rw [← app_pre x r.length, h1]

/-- Inside a rich tree, given a finite set of nodes and a rich tree above each of them, there is a
rich tree that contains the nodes and the branches of which pass through one of the given trees. -/
theorem exists_graft (hT : Rich κ T) {Ψ : Set Word} (hf : Ψ.Finite) (hΨ : Ψ ⊆ T)
    {U : Word → Set Word}
    (hU : ∀ r ∈ Ψ, Rich κ (U r) ∧ [] ∈ U r ∧ U r ⊆ RichTrees.res T r) :
    ∃ R ⊆ T, Rich κ R ∧ Ψ ⊆ R ∧ ∀ x ∈ body R, ∃ r ∈ Ψ, ∃ y ∈ body (U r), x = app r y := by
  induction Ψ, hf using Set.Finite.induction_on with
  | empty => exact ⟨∅, empty_subset _, .empty, empty_subset _, fun x hx ↦ (hx 0).elim⟩
  | @insert r Ψ _ _ ih =>
    obtain ⟨R, hRT, hR, hΨR, hb⟩ := ih ((subset_insert _ _).trans hΨ)
      fun q hq ↦ hU q (mem_insert_of_mem _ hq)
    obtain ⟨hUr, h0, hUT⟩ := hU r (mem_insert _ _)
    have hb' : ∀ x ∈ body R, ∃ q ∈ insert r Ψ, ∃ y ∈ body (U q), x = app q y := fun x hx ↦ by
      obtain ⟨q, hq, h⟩ := hb x hx
      exact ⟨q, mem_insert_of_mem _ hq, h⟩
    by_cases hr : r ∈ R
    · exact ⟨R, hRT, hR, insert_subset hr hΨR, hb'⟩
    · obtain ⟨R', hR', hRR', hr', hT', hx⟩ := exists_graft_one hR hr hUr h0
      refine ⟨R', hT' T hT hRT (hΨ (mem_insert _ _)) hUT, hR', insert_subset hr' (hΨR.trans hRR'),
        fun x h ↦ ?_⟩
      rcases hx x h with h | ⟨y, hy, h⟩
      · exact hb' x h
      · exact ⟨r, mem_insert _ _, y, hy, h⟩

end TopologyByExample.RichTrees
