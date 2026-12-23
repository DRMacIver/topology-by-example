/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Ground.GenericPoint
public import TopologyByExample.Forcing.PartitionTight.Uniform
public import TopologyByExample.Forcing.RandomGuess.Recursion

/-!
# A stage in the construction of the family of perfect trees

A stage is a set `U` of natural numbers which codes a countable family of perfect trees, countably
many predense sequences of tuples, a point, and the answer to a request for the Sacks property. The
set `G` codes the earlier stages and a guess. We define the relation between `G` and `U` which is
used in the recursion, and we show that it is definable in every transitive model.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel PartitionTight Encodable RandomGuess

/-! ### Properties of sequences of trees -/

variable {J : ℕ → Set Str} {A : Family}

/-- The trees `J r` form an admissible family. -/
def AdmI (J : ℕ → Set Str) : Prop :=
  (∀ r, [] ∈ J r) ∧ (∀ r t s, t ∈ J r → s <+: t → s ∈ J r) ∧
  (∀ r t, t ∈ J r → ∃ s, t <+: s ∧ s ++ [false] ∈ J r ∧ s ++ [true] ∈ J r) ∧
  (∃ r, ∀ t, t ∈ J r) ∧ ∀ r s, s ∈ J r → ∃ r', ∀ t, t ∈ J r' ↔ t ∈ J r ∧ Comparable t s

/-- The sequence `A` is predense in the family of the trees `J r`. -/
def PreI (J : ℕ → Set Str) (A : Family) : Prop :=
  ∀ q : List ℕ, ∃ k, ∀ j, ∃ r, (∀ t, t ∈ J r → ∀ r', q[j]? = some r' → t ∈ J r') ∧
    ∀ t, t ∈ J r → t ∈ A k j

theorem admI_iff : AdmI J ↔ IsAdmissible (Set.range J) := by
  constructor
  · rintro ⟨h₁, h₂, h₃, ⟨r, h₄⟩, h₅⟩
    refine ⟨?_, ⟨r, Set.eq_univ_of_forall h₄⟩, ?_⟩
    · rintro _ ⟨r, rfl⟩
      exact ⟨h₁ r, fun t ht s ↦ h₂ r t s ht, h₃ r⟩
    · rintro _ ⟨r, rfl⟩ s hs
      obtain ⟨r', h⟩ := h₅ r s hs
      exact ⟨r', Set.ext h⟩
  · intro h
    have hp (r : ℕ) := h.perfect _ ⟨r, rfl⟩
    refine ⟨fun r ↦ (hp r).nil, fun r t s ht ↦ (hp r).closed t ht s, fun r ↦ (hp r).split, ?_,
      fun r s hs ↦ ?_⟩
    · obtain ⟨r, hr⟩ := h.full
      exact ⟨r, fun t ↦ hr ▸ trivial⟩
    · obtain ⟨r', h⟩ := h.below _ ⟨r, rfl⟩ s hs
      exact ⟨r', fun t ↦ h ▸ Iff.rfl⟩

theorem preI_iff (hJ : IsAdmissible (Set.range J)) : PreI J A ↔ Predense (Set.range J) A := by
  constructor
  · intro h p hp hpf
    obtain ⟨q, hq⟩ := exists_entry hp hpf
    obtain ⟨k, hk⟩ := h q
    refine ⟨k, fun j ↦ ?_⟩
    obtain ⟨r, h₁, h₂⟩ := hk j
    exact ⟨_, ⟨r, rfl⟩, hq j ▸ h₁, h₂⟩
  · intro h q
    obtain ⟨k, hk⟩ := h _ (entry_mem hJ q) (finitary_entry J q)
    refine ⟨k, fun j ↦ ?_⟩
    obtain ⟨_, ⟨r, rfl⟩, h₁, h₂⟩ := hk j
    exact ⟨r, h₁, h₂⟩

/-! ### The data coded by sets of natural numbers -/

/-- The tree with index `r`. -/
def treeOf (W : Set ℕ) (r : ℕ) : Set Str := {t | encode ((0 : ℕ), r, t) ∈ W}

/-- The sequence of tuples with index `m`. -/
def famOf (W : Set ℕ) (m : ℕ) : Family := fun k i ↦ {t | encode ((1 : ℕ), (m, k, i), t) ∈ W}

/-- The initial segments of the point. -/
def pointOf (W : Set ℕ) : Set Str := {s | encode ((2 : ℕ), s) ∈ W}

/-- The entries of the tuple of trees which answers the request. -/
def newOf (W : Set ℕ) (i : ℕ) : Set Str := {t | encode ((3 : ℕ), i, t) ∈ W}

/-- The list `F` contains the rows chosen for the number `j`. -/
def Chosen (W : Set ℕ) (j : ℕ) (F : List ℕ) : Prop := encode ((4 : ℕ), j, F) ∈ W

/-- The set codes a stage and is not empty. -/
def Live (W : Set ℕ) : Prop := [] ∈ treeOf W 0

/-- The code of an earlier stage. -/
def past (G : Set ℕ) (n : ℕ) : Set ℕ := row G (Nat.pair 0 n)

/-- One of the sets in the guess. -/
def guess (G : Set ℕ) (k : ℕ) : Set ℕ := row G (Nat.pair 1 k)

/-- The trees of the earlier stages and the restrictions of the full tree. -/
def oldTree (G : Set ℕ) (a : ℕ) : Set Str :=
  {t | (a.unpair.1 = 0 → ∀ s : Str, encode s = a.unpair.2 → Comparable t s) ∧
    ∀ n, a.unpair.1 = n + 1 → Live (past G n) → t ∈ treeOf (past G n) a.unpair.2}

/-- The predense sequences of the earlier stages. -/
def oldFam (G : Set ℕ) (m : ℕ) : Family := fun k i ↦
  {t | Live (past G m.unpair.1) → t ∈ famOf (past G m.unpair.1) m.unpair.2 k i}

/-- The guess, read as a sequence of tuples. -/
def guessFam (G : Set ℕ) : Family := fun k i ↦ {t | encode (i, t) ∈ guess G k}

/-- The entries of the tuple in a request for the Sacks property. -/
def reqTree (X : Set ℕ) (i : ℕ) : Set Str := {t | encode ((1 : ℕ), i, t) ∈ X}

/-- The sequences of tuples in a request for the Sacks property. -/
def reqFam (X : Set ℕ) (j : ℕ) : Family := fun k i ↦ {t | encode ((2 : ℕ), (j, k, i), t) ∈ X}

/-- The bounds in a request for the Sacks property. -/
def Bd (X : Set ℕ) (j v : ℕ) : Prop := encode ((3 : ℕ), j, v) ∈ X

/-- The set `X` is a request for a tuple of length `l`. -/
def Valid (J : ℕ → Set Str) (X : Set ℕ) (l : ℕ) : Prop :=
  encode ((0 : ℕ), l) ∈ X ∧ (∀ i, i < l → ∃ a, ∀ t, t ∈ reqTree X i ↔ t ∈ J a) ∧
  (∀ j, PreI J (reqFam X j)) ∧ (∀ j, ∃ v, Bd X j v ∧ 1 ≤ v) ∧
  (∀ j v v', Bd X j v → Bd X j v' → v = v') ∧ ∀ N, ∃ n, ∀ j v, n ≤ j → Bd X j v → N ≤ v

/-- The answer to the request `X`. -/
def Served (U X : Set ℕ) (l : ℕ) : Prop :=
  (∀ i, i < l → (∀ t, t ∈ newOf U i → t ∈ reqTree X i) ∧ [] ∈ newOf U i ∧
    ∀ s, s ∈ newOf U i → ∃ r, ∀ t, t ∈ treeOf U r ↔ t ∈ newOf U i ∧ Comparable t s) ∧
  ∀ j, ∃ F, Chosen U j F ∧ (∀ v, Bd X j v → F.length ≤ v) ∧
    ∀ c : List Str, c.length = l → (∀ i w, c[i]? = some w → w ∈ newOf U i) →
      ∃ k ∈ F, ∀ i w, c[i]? = some w → w ∈ reqFam X j k i

/-- The conditions on the new stage. -/
structure IsNext (G U : Set ℕ) : Prop where
  adm : AdmI (treeOf U)
  trees : ∀ a, ∃ r, ∀ t, t ∈ treeOf U r ↔ t ∈ oldTree G a
  pre : ∀ m, PreI (treeOf U) (famOf U m)
  fams : ∀ m, ∃ m', ∀ k i t, t ∈ famOf U m' k i ↔ t ∈ oldFam G m k i
  guessed : PreI (oldTree G) (guessFam G) →
    ∃ m', ∀ k i t, t ∈ famOf U m' k i ↔ t ∈ guessFam G k i
  sects : ∀ m i, ∃ m', ∀ k j t, t ∈ famOf U m' k j ↔
    (j = i ∧ ∀ s, s ∈ pointOf U → s ∈ oldFam G m k i) ∨ (j ≠ i ∧ t ∈ oldFam G m k j)
  point : (∀ s t, s ∈ pointOf U → t ∈ pointOf U → Comparable s t) ∧
    ∀ n, ∃ s, s ∈ pointOf U ∧ s.length = n
  new : ∀ n, Live (past G n) → ¬ ∀ s, s ∈ pointOf (past G n) ↔ s ∈ pointOf U
  request : (∃ k a, ∀ t, t ∈ guessFam G k 0 ↔ t ∈ oldTree G a) →
    ∃ k a, (∀ t, t ∈ guessFam G k 0 ↔ t ∈ oldTree G a) ∧ ∀ s, s ∈ pointOf U → s ∈ oldTree G a
  sacks : (∃ k l, Valid (oldTree G) (guess G k) l) →
    ∃ k l, Valid (oldTree G) (guess G k) l ∧ Served U (guess G k) l

/-- The earlier stages fit together. -/
def IsGoodPast (G : Set ℕ) : Prop := AdmI (oldTree G) ∧ ∀ m, PreI (oldTree G) (oldFam G m)

/-- The relation used in the recursion. -/
def IsStage (G U : Set ℕ) : Prop := IsGoodPast G → IsNext G U

/-! ### Definability -/

variable {V : Set ZFSet.{u}} [TransitiveModel V]

section Facts

theorem uar_oldTree : UAr V fun G _ (p : ℕ × Str) ↦ p.2 ∈ oldTree G p.1 := by
  simp only [oldTree, Live, treeOf, past, row, Comparable, Set.mem_ofPred_eq]
  uarith [Primrec₂.natPair, Primrec.unpair]

theorem uar_oldFam :
    UAr V fun G _ (p : (ℕ × ℕ × ℕ) × Str) ↦ p.2 ∈ oldFam G p.1.1 p.1.2.1 p.1.2.2 := by
  simp only [oldFam, famOf, Live, treeOf, past, row, Set.mem_ofPred_eq]
  uarith [Primrec₂.natPair, Primrec.unpair]

theorem uar_guessFam :
    UAr V fun G _ (p : (ℕ × ℕ) × Str) ↦ p.2 ∈ guessFam G p.1.1 p.1.2 := by
  simp only [guessFam, guess, row, Set.mem_ofPred_eq]
  uarith [Primrec₂.natPair]

private theorem uar_treeOf : UAr V fun _ U (p : ℕ × Str) ↦ p.2 ∈ treeOf U p.1 := by
  simp only [treeOf, Set.mem_ofPred_eq]
  uarith []

private theorem uar_famOf :
    UAr V fun _ U (p : (ℕ × ℕ × ℕ) × Str) ↦ p.2 ∈ famOf U p.1.1 p.1.2.1 p.1.2.2 := by
  simp only [famOf, Set.mem_ofPred_eq]
  uarith []

private theorem uar_pointOf : UAr V fun _ U (s : Str) ↦ s ∈ pointOf U := by
  simp only [pointOf, Set.mem_ofPred_eq]
  uarith []

theorem uar_pointOf_past : UAr V fun G _ (p : ℕ × Str) ↦ p.2 ∈ pointOf (past G p.1) := by
  simp only [pointOf, past, row, Set.mem_ofPred_eq]
  uarith [Primrec₂.natPair]

private theorem uar_live_past : UAr V fun G _ (n : ℕ) ↦ Live (past G n) := by
  simp only [Live, treeOf, past, row, Set.mem_ofPred_eq]
  uarith [Primrec₂.natPair]

/-- Admissibility is arithmetical. -/
private theorem uar_admI {S : Set ℕ → Set ℕ → ℕ × Str → Prop} {T : Set ℕ → Set ℕ → ℕ → Set Str}
    (h : UAr V S) (e : ∀ G U r t, t ∈ T G U r ↔ S G U (r, t)) :
    UAr V fun G U (_ : ℕ) ↦ AdmI (T G U) := by
  simp only [AdmI, e, Comparable]
  uarith [h]

/-- Predensity is arithmetical. -/
private theorem uar_preI {S : Set ℕ → Set ℕ → ℕ × Str → Prop} {T : Set ℕ → Set ℕ → ℕ → Set Str}
    {Q : Set ℕ → Set ℕ → (ℕ × ℕ × ℕ) × Str → Prop} {B : Set ℕ → Set ℕ → ℕ → Family}
    (h : UAr V S) (e : ∀ G U r t, t ∈ T G U r ↔ S G U (r, t)) (h' : UAr V Q)
    (e' : ∀ G U m k i t, t ∈ B G U m k i ↔ Q G U ((m, k, i), t)) :
    UAr V fun G U (m : ℕ) ↦ PreI (T G U) (B G U m) := by
  simp only [PreI, e, e']
  uarith [h, h']

private theorem uar_valid :
    UAr V fun G _ (p : ℕ × ℕ) ↦ Valid (oldTree G) (guess G p.1) p.2 := by
  have h₁ : UAr V fun G _ (n : ℕ) ↦
      PreI (oldTree G) (reqFam (guess G n.unpair.1) n.unpair.2) := by
    refine uar_preI (T := fun G _ ↦ oldTree G)
      (B := fun G _ n ↦ reqFam (guess G n.unpair.1) n.unpair.2)
      uar_oldTree (fun _ _ _ _ ↦ Iff.rfl) (Q := fun G _ p ↦
        p.2 ∈ reqFam (guess G p.1.1.unpair.1) p.1.1.unpair.2 p.1.2.1 p.1.2.2) ?_
      fun _ _ _ _ _ _ ↦ Iff.rfl
    simp only [reqFam, guess, row, Set.mem_ofPred_eq]
    uarith [Primrec₂.natPair, Primrec.unpair]
  obtain ⟨P, hP, hP'⟩ : ∃ P : Set ℕ → ℕ → Prop, (UAr V fun G _ n ↦ P G n) ∧
      ∀ G k j, PreI (oldTree G) (reqFam (guess G k) j) ↔ P G (Nat.pair k j) :=
    ⟨_, h₁, fun _ _ _ ↦ by simp only [Nat.unpair_pair]⟩
  obtain ⟨S, hS, hS'⟩ : ∃ S : Set ℕ → ℕ × Str → Prop, (UAr V fun G _ n ↦ S G n) ∧
      ∀ G a t, t ∈ oldTree G a ↔ S G (a, t) := ⟨_, uar_oldTree, fun _ _ _ ↦ Iff.rfl⟩
  simp only [Valid, hP', hS']
  simp only [Bd, reqTree, guess, row, Set.mem_ofPred_eq]
  uarith [hP, hS, Primrec₂.natPair]

private theorem uar_served : UAr V fun G U (p : ℕ × ℕ) ↦ Served U (guess G p.1) p.2 := by
  have h₁ : UAr V fun G U (p : ℕ × ℕ) ↦ ∀ i, i < p.2 →
      (∀ t, t ∈ newOf U i → t ∈ reqTree (guess G p.1) i) ∧ [] ∈ newOf U i ∧
      ∀ s, s ∈ newOf U i → ∃ r, ∀ t, t ∈ treeOf U r ↔ t ∈ newOf U i ∧ Comparable t s := by
    simp only [newOf, treeOf, reqTree, guess, row, Comparable, Set.mem_ofPred_eq]
    uarith [Primrec₂.natPair]
  have h₂ : UAr V fun G U (p : ℕ × ℕ) ↦ ∀ j, ∃ F, Chosen U j F ∧
      (∀ v, Bd (guess G p.1) j v → F.length ≤ v) ∧
      ∀ c : List Str, c.length = p.2 → (∀ i w, c[i]? = some w → w ∈ newOf U i) →
        ∃ k ∈ F, ∀ i w, c[i]? = some w → w ∈ reqFam (guess G p.1) j k i := by
    simp only [Chosen, newOf, reqFam, Bd, guess, row, Set.mem_ofPred_eq]
    uarith [Primrec₂.natPair]
  exact h₁.and h₂

end Facts

private theorem uar_isGoodPast : UAr V fun G _ (_ : ℕ) ↦ IsGoodPast G := by
  have h₁ : UAr V fun G _ (_ : ℕ) ↦ AdmI (oldTree G) :=
    uar_admI (T := fun G _ ↦ oldTree G) uar_oldTree fun _ _ _ _ ↦ Iff.rfl
  have h₂ : UAr V fun G _ (m : ℕ) ↦ PreI (oldTree G) (oldFam G m) :=
    uar_preI (T := fun G _ ↦ oldTree G) (B := fun G _ ↦ oldFam G) uar_oldTree
      (fun _ _ _ _ ↦ Iff.rfl) uar_oldFam fun _ _ _ _ _ _ ↦ Iff.rfl
  obtain ⟨P, hP, hP'⟩ : ∃ P : Set ℕ → ℕ → Prop, (UAr V fun G _ n ↦ P G n) ∧
      ∀ G m, PreI (oldTree G) (oldFam G m) ↔ P G m := ⟨_, h₂, fun _ _ ↦ Iff.rfl⟩
  refine h₁.and ?_
  simp only [hP']
  uarith [hP]

private theorem isNext_iff {G U : Set ℕ} : IsNext G U ↔ (AdmI (treeOf U) ∧
    (∀ a, ∃ r, ∀ t, t ∈ treeOf U r ↔ t ∈ oldTree G a) ∧ ∀ m, PreI (treeOf U) (famOf U m)) ∧
    ((∀ m, ∃ m', ∀ k i t, t ∈ famOf U m' k i ↔ t ∈ oldFam G m k i) ∧
      (PreI (oldTree G) (guessFam G) →
        ∃ m', ∀ k i t, t ∈ famOf U m' k i ↔ t ∈ guessFam G k i) ∧
      ∀ m i, ∃ m', ∀ k j t, t ∈ famOf U m' k j ↔
        (j = i ∧ ∀ s, s ∈ pointOf U → s ∈ oldFam G m k i) ∨ (j ≠ i ∧ t ∈ oldFam G m k j)) ∧
    ((∀ s t, s ∈ pointOf U → t ∈ pointOf U → Comparable s t) ∧
      (∀ n, ∃ s, s ∈ pointOf U ∧ s.length = n) ∧
      ∀ n, Live (past G n) → ¬ ∀ s, s ∈ pointOf (past G n) ↔ s ∈ pointOf U) ∧
    ((∃ k a, ∀ t, t ∈ guessFam G k 0 ↔ t ∈ oldTree G a) →
      ∃ k a, (∀ t, t ∈ guessFam G k 0 ↔ t ∈ oldTree G a) ∧
        ∀ s, s ∈ pointOf U → s ∈ oldTree G a) ∧
    ((∃ k l, Valid (oldTree G) (guess G k) l) →
      ∃ k l, Valid (oldTree G) (guess G k) l ∧ Served U (guess G k) l) :=
  ⟨fun ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈, h₉, h₁₀⟩ ↦
      ⟨⟨h₁, h₂, h₃⟩, ⟨h₄, h₅, h₆⟩, ⟨h₇.1, h₇.2, h₈⟩, h₉, h₁₀⟩,
    fun ⟨⟨h₁, h₂, h₃⟩, ⟨h₄, h₅, h₆⟩, ⟨h₇, h₇', h₈⟩, h₉, h₁₀⟩ ↦
      ⟨h₁, h₂, h₃, h₄, h₅, h₆, ⟨h₇, h₇'⟩, h₈, h₉, h₁₀⟩⟩

private theorem uar_isNext : UAr V fun G U (_ : ℕ) ↦ IsNext G U := by
  obtain ⟨S, hS, hS'⟩ : ∃ S : Set ℕ → ℕ × Str → Prop, (UAr V fun G _ n ↦ S G n) ∧
      ∀ G a t, t ∈ oldTree G a ↔ S G (a, t) := ⟨_, uar_oldTree, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨T, hT, hT'⟩ : ∃ S : Set ℕ → ℕ × Str → Prop, (UAr V fun _ U n ↦ S U n) ∧
      ∀ U a t, t ∈ treeOf U a ↔ S U (a, t) := ⟨_, uar_treeOf, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨P, hP, hP'⟩ : ∃ S : Set ℕ → Str → Prop, (UAr V fun _ U n ↦ S U n) ∧
      ∀ U t, t ∈ pointOf U ↔ S U t := ⟨_, uar_pointOf, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨O, hO, hO'⟩ : ∃ S : Set ℕ → (ℕ × ℕ × ℕ) × Str → Prop, (UAr V fun G _ n ↦ S G n) ∧
      ∀ G m k i t, t ∈ oldFam G m k i ↔ S G ((m, k, i), t) :=
    ⟨_, uar_oldFam, fun _ _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨N, hN, hN'⟩ : ∃ S : Set ℕ → (ℕ × ℕ × ℕ) × Str → Prop, (UAr V fun _ U n ↦ S U n) ∧
      ∀ U m k i t, t ∈ famOf U m k i ↔ S U ((m, k, i), t) :=
    ⟨_, uar_famOf, fun _ _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨E, hE, hE'⟩ : ∃ S : Set ℕ → (ℕ × ℕ) × Str → Prop, (UAr V fun G _ n ↦ S G n) ∧
      ∀ G k i t, t ∈ guessFam G k i ↔ S G ((k, i), t) :=
    ⟨_, uar_guessFam, fun _ _ _ _ ↦ Iff.rfl⟩
  have a₁ : UAr V fun _ U (_ : ℕ) ↦ AdmI (treeOf U) :=
    uar_admI (T := fun _ U ↦ treeOf U) uar_treeOf fun _ _ _ _ ↦ Iff.rfl
  have a₂ : UAr V fun G U (_ : ℕ) ↦ ∀ a, ∃ r, ∀ t, t ∈ treeOf U r ↔ t ∈ oldTree G a := by
    simp only [hS', hT']
    uarith [hS, hT]
  have a₃ : UAr V fun _ U (_ : ℕ) ↦ ∀ m, PreI (treeOf U) (famOf U m) :=
    .all ((uar_preI (T := fun _ U ↦ treeOf U) (B := fun _ U ↦ famOf U) uar_treeOf
      (fun _ _ _ _ ↦ Iff.rfl) uar_famOf fun _ _ _ _ _ _ ↦ Iff.rfl).comp .snd)
  have a₄ : UAr V fun G U (_ : ℕ) ↦
      ∀ m, ∃ m', ∀ k i t, t ∈ famOf U m' k i ↔ t ∈ oldFam G m k i := by
    simp only [hO', hN']
    uarith [hO, hN]
  have a₅ : UAr V fun G _ (_ : ℕ) ↦ PreI (oldTree G) (guessFam G) := by
    refine uar_preI (T := fun G _ ↦ oldTree G) (B := fun G _ _ ↦ guessFam G) uar_oldTree
      (fun _ _ _ _ ↦ Iff.rfl) (Q := fun G _ p ↦ E G (p.1.2, p.2)) ?_ fun G _ _ k i t ↦ hE' G k i t
    uarith [hE]
  have a₆ : UAr V fun G U (_ : ℕ) ↦
      ∃ m', ∀ k i t, t ∈ famOf U m' k i ↔ t ∈ guessFam G k i := by
    simp only [hE', hN']
    uarith [hE, hN]
  have a₇ : UAr V fun G U (_ : ℕ) ↦ ∀ m i, ∃ m', ∀ k j t, t ∈ famOf U m' k j ↔
      (j = i ∧ ∀ s, s ∈ pointOf U → s ∈ oldFam G m k i) ∨ (j ≠ i ∧ t ∈ oldFam G m k j) := by
    simp only [hO', hN', hP']
    uarith [hO, hN, hP]
  have a₈ : UAr V fun _ U (_ : ℕ) ↦
      ∀ s t, s ∈ pointOf U → t ∈ pointOf U → Comparable s t := by
    simp only [hP', Comparable]
    uarith [hP]
  have a₉ : UAr V fun _ U (_ : ℕ) ↦ ∀ n, ∃ s, s ∈ pointOf U ∧ s.length = n := by
    simp only [hP']
    uarith [hP]
  have a₁₀ : UAr V fun G U (_ : ℕ) ↦
      ∀ n, Live (past G n) → ¬ ∀ s, s ∈ pointOf (past G n) ↔ s ∈ pointOf U := by
    obtain ⟨L, hL, hL'⟩ : ∃ S : Set ℕ → ℕ → Prop, (UAr V fun G _ n ↦ S G n) ∧
        ∀ G n, Live (past G n) ↔ S G n := ⟨_, uar_live_past, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨M, hM, hM'⟩ : ∃ S : Set ℕ → ℕ × Str → Prop, (UAr V fun G _ n ↦ S G n) ∧
        ∀ G n s, s ∈ pointOf (past G n) ↔ S G (n, s) := ⟨_, uar_pointOf_past, fun _ _ _ ↦ Iff.rfl⟩
    simp only [hL', hM']
    simp only [hP']
    uarith [hL, hM, hP]
  have a₁₁ : UAr V fun G U (_ : ℕ) ↦ (∃ k a, ∀ t, t ∈ guessFam G k 0 ↔ t ∈ oldTree G a) →
      ∃ k a, (∀ t, t ∈ guessFam G k 0 ↔ t ∈ oldTree G a) ∧
        ∀ s, s ∈ pointOf U → s ∈ oldTree G a := by
    simp only [hE', hS', hP']
    uarith [hE, hS, hP]
  have a₁₂ : UAr V fun G U (_ : ℕ) ↦ (∃ k l, Valid (oldTree G) (guess G k) l) →
      ∃ k l, Valid (oldTree G) (guess G k) l ∧ Served U (guess G k) l := by
    obtain ⟨L, hL, hL'⟩ : ∃ S : Set ℕ → ℕ × ℕ → Prop, (UAr V fun G _ n ↦ S G n) ∧
        ∀ G k l, Valid (oldTree G) (guess G k) l ↔ S G (k, l) :=
      ⟨_, uar_valid, fun _ _ _ ↦ Iff.rfl⟩
    obtain ⟨M, hM, hM'⟩ : ∃ S : Set ℕ → Set ℕ → ℕ × ℕ → Prop, (UAr V S) ∧
        ∀ G U k l, Served U (guess G k) l ↔ S G U (k, l) := ⟨_, uar_served, fun _ _ _ _ ↦ Iff.rfl⟩
    simp only [hL', hM']
    uarith [hL, hM]
  exact ((a₁.and (a₂.and a₃)).and ((a₄.and ((a₅.imp a₆).and a₇)).and
    ((a₈.and (a₉.and a₁₀)).and (a₁₁.and a₁₂)))).of_iff fun _ _ _ ↦ isNext_iff.symm

/-- **The relation between a stage and the earlier stages is definable.** -/
theorem exists_definable_isStage : ∃ Φ : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V Φ ∧
    ∀ G U : Set ℕ, G ∈ reals V → U ∈ reals V → (Φ (natSet G) (natSet U) ↔ IsStage G U) :=
  UAr.definable (uar_isGoodPast.imp uar_isNext)

end TopologyByExample.Forcing.EightModels
