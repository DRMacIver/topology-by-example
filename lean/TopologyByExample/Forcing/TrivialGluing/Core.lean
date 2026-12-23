/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.OcaTrivial

/-!
# Gluing countably many partial functions

Let `W` be a set of graphs of one-to-one partial functions from `ℕ` to `ℕ`. A set `C` *matches* a
set `E` if for each `X` in `W` almost all pairs `(l, j)` in `X` satisfy `l ∈ C ↔ j ∈ E`. If every
member of `W` induces the automorphism `Φ` of `P(ℕ)/Fin` on the subsets of its domain, then `C`
matches `Φ C`.

Suppose that `W` is dense, that is, each infinite set meets the domain of a member of `W` in an
infinite set and similarly for ranges, that each set is matched by some set, and that there are
countably many one-to-one partial functions `h k` such that each member of `W` is contained modulo
a finite set in one of them. Then one relation with finite rows gives the image of every set.

The proof has two parts. First, finitely many of the functions suffice
(`false_of_selected`): otherwise there is an infinite set which is mapped by a member of `W` into a
set disjoint from its image under the function `h k` containing that member. Secondly, the union of
the first `n + 1` functions is thinned out by means of a colouring of `ℕ` with finitely many
colours, in which different values of these functions at the same point have different
colours (`finite_diff_thin`, `finite_thin_diff`).

The lemmas are stated for single sets and sequences, and the recursive constructions are isolated in
`exists_greedy`, so that they can also be used in a transitive model of set theory.

* `exists_glued`: the statement for `W`.
* `exists_induced`: an automorphism of `P(ℕ)/Fin` which is induced by one-to-one partial functions
  on a dense family of sets, and for which countably many partial functions contain all of these
  modulo finite sets, is induced by a relation with finite rows.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.TrivialGluing

open OpenProblems.Solutions.OcaTrivial

/-- The graph `H` is that of a one-to-one partial function. -/
def PartialInj (H : Set (ℕ × ℕ)) : Prop := ∀ p ∈ H, ∀ q ∈ H, p.1 = q.1 ↔ p.2 = q.2

/-- The image of a set under a relation. -/
def image (H : Set (ℕ × ℕ)) (c : Set ℕ) : Set ℕ := {j | ∃ l ∈ c, (l, j) ∈ H}

/-- Each member of `W` relates almost only members of `C` to members of `E`, and non-members of `C`
to non-members of `E`. -/
def Matches (W : Set (Set (ℕ × ℕ))) (C E : Set ℕ) : Prop :=
  ∀ X ∈ W, {p ∈ X | ¬(p.1 ∈ C ↔ p.2 ∈ E)}.Finite

/-- The images under a relation as values of a completely additive map. -/
theorem addMap_eq_image (H : Set (ℕ × ℕ)) (c : Set ℕ) :
    addMap (fun l ↦ {j | (l, j) ∈ H}) c = image H c := by
  ext j
  simp only [addMap, image, mem_iUnion, mem_ofPred_eq, exists_prop]

section Finite

variable {X Y : Set (ℕ × ℕ)}

theorem PartialInj.mono (hX : PartialInj X) (h : Y ⊆ X) : PartialInj Y :=
  fun p hp q hq ↦ hX p (h hp) q (h hq)

theorem PartialInj.injOn_fst (hX : PartialInj X) : InjOn Prod.fst X :=
  fun p hp q hq h ↦ Prod.ext h ((hX p hp q hq).mp h)

theorem PartialInj.injOn_snd (hX : PartialInj X) : InjOn Prod.snd X :=
  fun p hp q hq h ↦ Prod.ext ((hX p hp q hq).mpr h) h

/-- Finitely many points are first components of finitely many pairs. -/
theorem PartialInj.finite_fst (hX : PartialInj X) {A : Set ℕ} (hA : A.Finite) :
    {p ∈ X | p.1 ∈ A}.Finite :=
  Finite.of_finite_image (f := Prod.fst) (hA.subset (by rintro _ ⟨p, hp, rfl⟩; exact hp.2))
    (hX.injOn_fst.mono fun _ h ↦ h.1)

/-- Finitely many points are second components of finitely many pairs. -/
theorem PartialInj.finite_snd (hX : PartialInj X) {A : Set ℕ} (hA : A.Finite) :
    {p ∈ X | p.2 ∈ A}.Finite :=
  Finite.of_finite_image (f := Prod.snd) (hA.subset (by rintro _ ⟨p, hp, rfl⟩; exact hp.2))
    (hX.injOn_snd.mono fun _ h ↦ h.1)

/-- One-to-one partial functions have finite rows. -/
theorem PartialInj.finite_row (hX : PartialInj X) (l : ℕ) : {j | (l, j) ∈ X}.Finite :=
  Set.Subsingleton.finite fun _ h _ h' ↦ (hX _ h _ h').mp rfl

/-- One-to-one partial functions have finite columns. -/
theorem PartialInj.finite_col (hX : PartialInj X) (j : ℕ) : {l | (l, j) ∈ X}.Finite :=
  Set.Subsingleton.finite fun _ h _ h' ↦ (hX _ h _ h').mpr rfl

end Finite

/-! ### Sequences chosen step by step -/

/-- Choose the terms of a sequence one after the other, subject to conditions on each term and on
each pair of terms. -/
theorem exists_greedy {α : Type*} [Nonempty α] {A : ℕ → α → Prop} {B : ℕ → α → ℕ → α → Prop}
    (h : ∀ (s : ℕ) (y : ℕ → α), ∃ x, A s x ∧ ∀ t < s, B s x t (y t)) :
    ∃ x : ℕ → α, ∀ s, A s (x s) ∧ ∀ t < s, B s (x s) t (x t) := by
  classical
  choose f hf using h
  let F (s : ℕ) (ih : ∀ t, t < s → α) : α :=
    f s fun t ↦ if ht : t < s then ih t ht else Classical.arbitrary α
  let x : ℕ → α := (Nat.lt_wfRel.wf).fix F
  have hx (s : ℕ) : x s = f s fun t ↦ if t < s then x t else Classical.arbitrary α := by
    refine (WellFounded.fix_eq _ F s).trans ?_
    simp only [F, x, dite_eq_ite]
  refine ⟨x, fun s ↦ ?_⟩
  obtain ⟨h1, h2⟩ := hf s fun t ↦ if t < s then x t else Classical.arbitrary α
  rw [← hx] at h1 h2
  exact ⟨h1, fun t ht ↦ by simpa only [ht, ite_true] using h2 t ht⟩

/-! ### Finitely many functions suffice -/

variable {W : Set (Set (ℕ × ℕ))} {h : ℕ → Set (ℕ × ℕ)}

/-- The condition on the pairs `p` and `q` chosen for the numbers `m` and `n`. -/
def Apart (h : ℕ → Set (ℕ × ℕ)) (m : ℕ) (p : ℕ × ℕ) (n : ℕ) (q : ℕ × ℕ) : Prop :=
  p ≠ q ∧ ∀ k, k ≤ m → k ≤ n → (p.1, q.2) ∉ h k ∧ (q.1, p.2) ∉ h k

/-- An infinite one-to-one partial function has a member apart from finitely many given pairs. -/
theorem exists_apart (hh : ∀ k, PartialInj (h k)) {Y : Set (ℕ × ℕ)} (hY : PartialInj Y)
    (hi : Y.Infinite) (n s : ℕ) (q : ℕ → ℕ × ℕ) (m : ℕ → ℕ) :
    ∃ p ∈ Y, ∀ t < s, Apart h n p (m t) (q t) := by
  have hb : (⋃ t ∈ Iio s, ({q t} ∪ ⋃ k ∈ Iic n, ({p ∈ Y | p.1 ∈ {l | (l, (q t).2) ∈ h k}} ∪
      {p ∈ Y | p.2 ∈ {j | ((q t).1, j) ∈ h k}}))).Finite :=
    (finite_Iio s).biUnion fun t _ ↦ (finite_singleton _).union <|
      (finite_Iic n).biUnion fun k _ ↦
        (hY.finite_fst ((hh k).finite_col _)).union (hY.finite_snd ((hh k).finite_row _))
  obtain ⟨p, hp, hpb⟩ := hi.exists_notMem_finite hb
  refine ⟨p, hp, fun t ht ↦ ⟨fun h1 ↦ hpb ?_, fun k hk _ ↦ ⟨fun h1 ↦ hpb ?_, fun h1 ↦ hpb ?_⟩⟩⟩
  · exact mem_biUnion (show t ∈ Iio s from ht) (.inl h1)
  · exact mem_biUnion (show t ∈ Iio s from ht) (.inr (mem_biUnion (show k ∈ Iic n from hk)
      (.inl ⟨hp, h1⟩)))
  · exact mem_biUnion (show t ∈ Iio s from ht) (.inr (mem_biUnion (show k ∈ Iic n from hk)
      (.inr ⟨hp, h1⟩)))

/-- Pairs chosen from the sets `Y n`, the pair `p s` from `Y n` for `n = s.unpair.1`. -/
structure Selected (W : Set (Set (ℕ × ℕ))) (h : ℕ → Set (ℕ × ℕ)) (p : ℕ → ℕ × ℕ) : Prop where
  /-- The pairs chosen for `n` belong to one member of `W` and not to the first functions. -/
  mem : ∀ n, ∃ X ∈ W, ∀ s, s.unpair.1 = n → p s ∈ X ∧ ∀ k ≤ n, p s ∉ h k
  /-- Any two of the pairs are apart. -/
  apart : ∀ s, ∀ t < s, Apart h s.unpair.1 (p s) t.unpair.1 (p t)

/-- The first components of the pairs chosen for the numbers from `k` on. -/
def leftTail (p : ℕ → ℕ × ℕ) (k : ℕ) : Set ℕ := {l | ∃ s, k ≤ (Nat.unpair s).1 ∧ (p s).1 = l}

/-- The second components of the pairs chosen for the numbers from `k` on. -/
def rightTail (p : ℕ → ℕ × ℕ) (k : ℕ) : Set ℕ := {j | ∃ s, k ≤ (Nat.unpair s).1 ∧ (p s).2 = j}

variable {p : ℕ → ℕ × ℕ}

theorem Selected.injective (hp : Selected W h p) : Function.Injective p := by
  intro s t hst
  rcases lt_trichotomy s t with h1 | h1 | h1
  exacts [((hp.apart t s h1).1 hst.symm).elim, h1, ((hp.apart s t h1).1 hst).elim]

/-- The function `h k` maps no point of the left tail to a point of the right tail. -/
theorem Selected.notMem (hp : Selected W h p) {k l j : ℕ} (hl : l ∈ leftTail p k)
    (hj : j ∈ rightTail p k) : (l, j) ∉ h k := by
  obtain ⟨s, hs, rfl⟩ := hl
  obtain ⟨t, ht, rfl⟩ := hj
  rcases lt_trichotomy s t with h1 | rfl | h1
  · exact ((hp.apart t s h1).2 k ht hs).2
  · obtain ⟨X, -, hX⟩ := hp.mem s.unpair.1
    exact (hX s rfl).2 k hs
  · exact ((hp.apart s t h1).2 k hs ht).1

/-- Finitely many of the left tails and of the sets matching the right tails have infinitely many
common points. -/
theorem Selected.infinite (hp : Selected W h p) (hW : ∀ X ∈ W, PartialInj X) {C : ℕ → Set ℕ}
    (hC : ∀ k, Matches W (C k) (rightTail p k)) (m : ℕ) :
    {l | ∀ i ≤ m, l ∈ leftTail p i ∧ l ∈ C i}.Infinite := by
  obtain ⟨X, hX, hXp⟩ := hp.mem m
  have h1 : (p '' {s | s.unpair.1 = m}).Infinite := by
    refine Infinite.image hp.injective.injOn (infinite_of_injective_forall_mem
      (f := fun b ↦ Nat.pair m b) (fun a b hab ↦ ?_) fun b ↦ by simp)
    simpa using congrArg (fun n ↦ (Nat.unpair n).2) hab
  have h2 : (⋃ i ∈ Iic m, {q ∈ X | ¬(q.1 ∈ C i ↔ q.2 ∈ rightTail p i)}).Finite :=
    (finite_Iic m).biUnion fun i _ ↦ hC i X hX
  have hs : p '' {s | s.unpair.1 = m} ⊆ X := by
    rintro _ ⟨s, hs, rfl⟩
    exact (hXp s hs).1
  refine ((h1.sdiff h2).image ((hW X hX).injOn_fst.mono (sdiff_subset.trans hs))).mono ?_
  rintro _ ⟨_, ⟨⟨s, hs', rfl⟩, h3⟩, rfl⟩ i hi
  refine ⟨⟨s, hs'.symm ▸ hi, rfl⟩, ?_⟩
  by_contra h4
  exact h3 (mem_biUnion (show i ∈ Iic m from hi) ⟨(hXp s hs').1, fun h5 ↦
    h4 (h5.mpr ⟨s, hs'.symm ▸ hi, rfl⟩)⟩)

/-- **Finitely many functions suffice.** No pairs can be selected from sets avoiding more and more
of the functions `h k`, if these contain the members of `W` modulo finite sets. -/
theorem false_of_selected (hp : Selected W h p) (hW : ∀ X ∈ W, PartialInj X) {C : ℕ → Set ℕ}
    (hC : ∀ k, Matches W (C k) (rightTail p k)) {c : Set ℕ}
    (hc : ∀ k, {l ∈ c | ¬(l ∈ leftTail p k ∧ l ∈ C k)}.Finite)
    {X : Set (ℕ × ℕ)} (hX : X ∈ W) (hi : {q ∈ X | q.1 ∈ c}.Infinite) {k : ℕ}
    (hk : (X \ h k).Finite) : False := by
  refine hi (((hk.union (hC k X hX)).union ((hW X hX).finite_fst (hc k))).subset
    fun q hq ↦ ?_)
  by_cases h1 : q ∈ h k
  · by_cases h2 : q.1 ∈ leftTail p k ∧ q.1 ∈ C k
    · exact .inl (.inr ⟨hq.1, fun h3 ↦ hp.notMem h2.1 (h3.mp h2.2) h1⟩)
    · exact .inr ⟨hq.1, hq.2, h2⟩
  · exact .inl (.inl ⟨hq.1, h1⟩)

/-! ### Thinning out finitely many functions -/

/-- The union of the functions `h 0, …, h n`. -/
def upTo (h : ℕ → Set (ℕ × ℕ)) (n : ℕ) : Set (ℕ × ℕ) := {p | ∃ k ≤ n, p ∈ h k}

/-- The numbers `i` and `j` are values of the functions `h 0, …, h n` at the same point. -/
def Conflict (h : ℕ → Set (ℕ × ℕ)) (n i j : ℕ) : Prop :=
  ∃ l, (l, i) ∈ upTo h n ∧ (l, j) ∈ upTo h n

theorem finite_row_upTo (hh : ∀ k, PartialInj (h k)) (n l : ℕ) :
    {j | (l, j) ∈ upTo h n}.Finite :=
  ((finite_Iic n).biUnion fun k _ ↦ (hh k).finite_row l).subset fun _ ⟨k, hk, h1⟩ ↦
    mem_biUnion (show k ∈ Iic n from hk) h1

/-- For any colours of the other numbers, one of `(n + 1) * (n + 1) + 1` colours is
different from those of the numbers in conflict with `i`. -/
theorem exists_colour (hh : ∀ k, PartialInj (h k)) (n i : ℕ) (y : ℕ → ℕ) :
    ∃ x ≤ (n + 1) * (n + 1), ∀ j, Conflict h n i j → x ≠ y j := by
  classical
  let f (a : ℕ × ℕ) : ℕ :=
    if h1 : ∃ j l, (l, i) ∈ h a.1 ∧ (l, j) ∈ h a.2 then y h1.choose else 0
  have hf {j l k k' : ℕ} (h1 : (l, i) ∈ h k) (h2 : (l, j) ∈ h k') : f (k, k') = y j := by
    have h3 : ∃ j l, (l, i) ∈ h k ∧ (l, j) ∈ h k' := ⟨j, l, h1, h2⟩
    obtain ⟨l', h4, h5⟩ := h3.choose_spec
    obtain rfl : l' = l := (hh k _ h4 _ h1).mpr rfl
    have h6 : h3.choose = j := (hh k' _ h5 _ h2).mp rfl
    exact (dite_eq_left h3).trans (congrArg y h6)
  let S := (Finset.range (n + 1) ×ˢ Finset.range (n + 1)).image f
  obtain ⟨x, hx, hxS⟩ := Finset.exists_mem_notMem_of_card_lt_card
    (s := S) (t := Finset.range ((n + 1) * (n + 1) + 1)) (by
      refine Finset.card_image_le.trans_lt ?_
      simp)
  refine ⟨x, Nat.lt_succ_iff.mp (Finset.mem_range.mp hx), ?_⟩
  rintro j ⟨l, ⟨k, hk, h1⟩, k', hk', h2⟩ rfl
  exact hxS (Finset.mem_image.mpr ⟨(k, k'), Finset.mk_mem_product
    (Finset.mem_range.mpr (Nat.lt_succ_of_le hk)) (Finset.mem_range.mpr (Nat.lt_succ_of_le hk')),
    hf h1 h2⟩)

variable {n M : ℕ} {ψ : ℕ → ℕ} {C : ℕ → Set ℕ}

/-- The pairs `(l, j)` in `h 0, …, h n` for which `l` belongs to the set `C b` given by the colour
`b` of `j`. -/
def thin (h : ℕ → Set (ℕ × ℕ)) (n : ℕ) (ψ : ℕ → ℕ) (C : ℕ → Set ℕ) : Set (ℕ × ℕ) :=
  {p | p ∈ upTo h n ∧ p.1 ∈ C (ψ p.2)}

theorem finite_row_thin (hh : ∀ k, PartialInj (h k)) (l : ℕ) :
    {j | (l, j) ∈ thin h n ψ C}.Finite :=
  (finite_row_upTo hh n l).subset fun _ h1 ↦ h1.1

private theorem finite_bad (hC : ∀ b ≤ M, Matches W (C b) {j | ψ j = b}) {X : Set (ℕ × ℕ)}
    (hX : X ∈ W) (hXn : (X \ upTo h n).Finite) :
    ((X \ upTo h n) ∪ ⋃ b ∈ Iic M, {q ∈ X | ¬(q.1 ∈ C b ↔ q.2 ∈ {j | ψ j = b})}).Finite :=
  hXn.union ((finite_Iic M).biUnion fun b hb ↦ hC b hb X hX)

/-- The members of `W` are contained in the thinned out relation modulo finite sets. -/
theorem finite_diff_thin (hψ : ∀ j, ψ j ≤ M) (hC : ∀ b ≤ M, Matches W (C b) {j | ψ j = b})
    {X : Set (ℕ × ℕ)} (hX : X ∈ W) (hXn : (X \ upTo h n).Finite) :
    (X \ thin h n ψ C).Finite := by
  refine (finite_bad hC hX hXn).subset fun q ⟨hq, h1⟩ ↦ ?_
  by_cases h2 : q ∈ upTo h n
  · exact .inr (mem_biUnion (show ψ q.2 ∈ Iic M from hψ _) ⟨hq, fun h3 ↦ h1 ⟨h2, h3.mpr rfl⟩⟩)
  · exact .inl ⟨hq, h2⟩

/-- On the domain of a member of `W` the thinned out relation has only finitely many other
pairs. -/
theorem finite_thin_diff (hh : ∀ k, PartialInj (h k)) (hψ : ∀ j, ψ j ≤ M)
    (hc : ∀ i j, i ≠ j → Conflict h n i j → ψ i ≠ ψ j)
    (hC : ∀ b ≤ M, Matches W (C b) {j | ψ j = b})
    {X : Set (ℕ × ℕ)} (hX : X ∈ W) (hXn : (X \ upTo h n).Finite) :
    {q ∈ thin h n ψ C | (∃ j, (q.1, j) ∈ X) ∧ q ∉ X}.Finite := by
  have h1 := finite_bad hC hX hXn
  refine ((h1.image Prod.fst).biUnion fun l _ ↦
    ((finite_row_thin (n := n) (ψ := ψ) (C := C) hh l).image (Prod.mk l))).subset ?_
  rintro ⟨l, i⟩ ⟨hq, ⟨j, hj⟩, hqX⟩
  refine mem_biUnion (x := l) ⟨(l, j), ?_, rfl⟩ ⟨i, hq, rfl⟩
  by_cases h2 : (l, j) ∈ upTo h n
  · refine .inr (mem_biUnion (show ψ i ∈ Iic M from hψ _) ⟨hj, fun h3 ↦ ?_⟩)
    have h4 : ψ j = ψ i := h3.mp hq.2
    refine hc j i (fun h5 ↦ hqX (h5 ▸ hj)) ⟨l, h2, hq.1⟩ h4
  · exact .inl ⟨hj, h2⟩

/-- **A relation which almost agrees with the members of `W` induces the matching.** Density is only
needed for the sets of points at which this could fail. -/
theorem image_almostEq {H : Set (ℕ × ℕ)} (hf : ∀ l, {j | (l, j) ∈ H}.Finite)
    (h1 : ∀ X ∈ W, (X \ H).Finite)
    (h2 : ∀ X ∈ W, {q ∈ H | (∃ j, (q.1, j) ∈ X) ∧ q ∉ X}.Finite)
    (hW : ∀ X ∈ W, PartialInj X) {c E : Set ℕ} (hcE : Matches W c E)
    (hl : {l ∈ c | ∃ j, (l, j) ∈ H ∧ j ∉ E}.Infinite →
      ∃ X ∈ W, {q ∈ X | q.1 ∈ {l ∈ c | ∃ j, (l, j) ∈ H ∧ j ∉ E}}.Infinite)
    (hr : (E \ image H c).Infinite → ∃ X ∈ W, {q ∈ X | q.2 ∈ E \ image H c}.Infinite) :
    image H c =* E := by
  refine almostEq_iff.mpr ⟨by_contra fun hinf ↦ ?_, by_contra fun hinf ↦ ?_⟩
  · obtain ⟨X, hX, hXi⟩ := hl fun hfin ↦ hinf ((hfin.biUnion fun l _ ↦ hf l).subset
      fun j ⟨⟨l, hl, h⟩, h'⟩ ↦ mem_biUnion (x := l) ⟨hl, j, h, h'⟩ h)
    refine hXi (((hcE X hX).union ((hW X hX).finite_fst ((h2 X hX).image Prod.fst))).subset ?_)
    rintro ⟨l, j⟩ ⟨hj, hl, i, hi, hiE⟩
    by_cases h3 : (l, i) ∈ X
    · obtain rfl : i = j := (hW X hX _ h3 _ hj).mp rfl
      exact .inl ⟨hj, fun h4 ↦ hiE (h4.mp hl)⟩
    · exact .inr ⟨hj, (l, i), ⟨hi, ⟨j, hj⟩, h3⟩, rfl⟩
  · obtain ⟨X, hX, hXi⟩ := hr hinf
    refine hXi (((hcE X hX).union (h1 X hX)).subset ?_)
    rintro ⟨l, j⟩ ⟨hj, hjE, hjc⟩
    by_cases h3 : (l, j) ∈ H
    · exact .inl ⟨hj, fun h4 ↦ hjc ⟨l, h4.mpr hjE, h3⟩⟩
    · exact .inr ⟨hj, h3⟩

/-! ### The gluing theorem -/

/-- **Gluing.** Let `W` be a dense set of one-to-one partial functions, each of them contained
modulo a finite set in one of countably many one-to-one partial functions, and let every set be
matched by some set. Then one relation with finite rows contains the members of `W` modulo finite
sets, and gives the image of every set. -/
theorem exists_glued (hW : ∀ X ∈ W, PartialInj X) (hh : ∀ k, PartialInj (h k))
    (hcov : ∀ X ∈ W, ∃ k, (X \ h k).Finite) (hs : ∀ E, ∃ C, Matches W C E)
    (hl : ∀ c : Set ℕ, c.Infinite → ∃ X ∈ W, {q ∈ X | q.1 ∈ c}.Infinite)
    (hr : ∀ c : Set ℕ, c.Infinite → ∃ X ∈ W, {q ∈ X | q.2 ∈ c}.Infinite) :
    ∃ H : Set (ℕ × ℕ), (∀ l, {j | (l, j) ∈ H}.Finite) ∧ (∀ X ∈ W, (X \ H).Finite) ∧
      ∀ c E, Matches W c E → image H c =* E := by
  obtain ⟨n, hn⟩ : ∃ n, ∀ X ∈ W, (X \ upTo h n).Finite := by
    by_contra! hno
    choose X hX hXi using hno
    obtain ⟨p, hp⟩ := exists_greedy (A := fun s q ↦ q ∈ X s.unpair.1 \ upTo h s.unpair.1)
      (B := fun s q t q' ↦ Apart h s.unpair.1 q t.unpair.1 q') fun s y ↦
        exists_apart hh ((hW _ (hX _)).mono sdiff_subset) (hXi _) _ s y fun t ↦ t.unpair.1
    have hsel : Selected W h p := ⟨fun n ↦ ⟨X n, hX n, fun s hs ↦
      have h1 := hs ▸ (hp s).1; ⟨h1.1, fun k hk h2 ↦ h1.2 ⟨k, hk, h2⟩⟩⟩, fun s ↦ (hp s).2⟩
    choose C hC using fun k ↦ hs (rightTail p k)
    choose c hc hcs using fun m ↦ (hsel.infinite hW hC m).exists_gt m
    have hci : (range c).Infinite := infinite_of_not_bddAbove fun ⟨b, hb⟩ ↦
      (hcs b).not_ge (hb ⟨b, rfl⟩)
    obtain ⟨Z, hZ, hZi⟩ := hl _ hci
    obtain ⟨k, hk⟩ := hcov Z hZ
    refine false_of_selected hsel hW hC (fun k ↦ ((finite_Iio k).image c).subset ?_) hZ hZi hk
    rintro _ ⟨⟨m, rfl⟩, h1⟩
    exact ⟨m, not_le.mp fun h2 ↦ h1 (hc m k h2), rfl⟩
  obtain ⟨ψ, hψ⟩ := exists_greedy (A := fun _ x ↦ x ≤ (n + 1) * (n + 1))
    (B := fun i x j y ↦ Conflict h n i j → x ≠ y) fun i y ↦
      let ⟨x, h1, h2⟩ := exists_colour hh n i y; ⟨x, h1, fun j _ ↦ h2 j⟩
  have hc (i j : ℕ) (hij : i ≠ j) (h1 : Conflict h n i j) : ψ i ≠ ψ j := by
    rcases hij.lt_or_gt with h2 | h2
    · exact ((hψ j).2 i h2 (let ⟨l, h3, h4⟩ := h1; ⟨l, h4, h3⟩)).symm
    · exact (hψ i).2 j h2 h1
  choose C hC using fun b ↦ hs {j | ψ j = b}
  have h1 (X) (hX : X ∈ W) := finite_diff_thin (fun j ↦ (hψ j).1) (fun b _ ↦ hC b) hX (hn X hX)
  refine ⟨thin h n ψ C, finite_row_thin hh, h1, fun c E hcE ↦
    image_almostEq (finite_row_thin hh) h1 (fun X hX ↦ ?_) hW hcE (hl _) (hr _)⟩
  exact finite_thin_diff hh (fun j ↦ (hψ j).1) hc (fun b _ ↦ hC b) hX (hn X hX)

/-- A one-to-one partial function which induces a map preserving inclusion and disjointness modulo
finite sets on the subsets of its domain matches each set with its image. -/
theorem finite_not_iff {X : Set (ℕ × ℕ)} (hX : PartialInj X) {C E D D' : Set ℕ}
    (h1 : image X {l ∈ C | ∃ j, (l, j) ∈ X} =* D) (hD : (D \ E).Finite)
    (h2 : image X {l | l ∉ C ∧ ∃ j, (l, j) ∈ X} =* D') (hD' : (D' ∩ E).Finite) :
    {q ∈ X | ¬(q.1 ∈ C ↔ q.2 ∈ E)}.Finite := by
  refine (hX.finite_snd (((almostEq_iff.mp h1).1.union hD).union
    ((almostEq_iff.mp h2).1.union hD'))).subset ?_
  rintro ⟨l, j⟩ ⟨hj, h3⟩
  refine ⟨hj, ?_⟩
  by_cases hl : l ∈ C
  · by_cases h4 : j ∈ D
    · exact .inl (.inr ⟨h4, fun h5 ↦ h3 ⟨fun _ ↦ h5, fun _ ↦ hl⟩⟩)
    · exact .inl (.inl ⟨⟨l, ⟨hl, j, hj⟩, hj⟩, h4⟩)
  · by_cases h4 : j ∈ D'
    · exact .inr (.inr ⟨h4, by_contra fun h5 ↦ h3 ⟨fun h ↦ (hl h).elim, fun h ↦ (h5 h).elim⟩⟩)
    · exact .inr (.inl ⟨⟨l, ⟨hl, j, hj⟩, hj⟩, h4⟩)

/-- If the members of `W` induce `Φ` on those subsets of their domains which belong to the family
`S`, then a set in `S` matches its image. -/
theorem matches_of_induced {Φ : Set ℕ → Set ℕ} {S : Set (Set ℕ)}
    (hi : ∀ A ∈ S, ∀ B ∈ S, Φ (A ∩ B) =* Φ A ∩ Φ B) (h0 : (Φ ∅).Finite)
    (hW : ∀ X ∈ W, PartialInj X)
    (hind : ∀ X ∈ W, ∀ c ∈ S, (∀ l ∈ c, ∃ j, (l, j) ∈ X) → image X c =* Φ c)
    (hS : ∀ X ∈ W, ∀ c ∈ S, {l ∈ c | ∃ j, (l, j) ∈ X} ∈ S ∧ {l | l ∉ c ∧ ∃ j, (l, j) ∈ X} ∈ S)
    {C E : Set ℕ} (hC : C ∈ S) (hCE : Φ C =* E) : Matches W C E := by
  intro X hX
  obtain ⟨hS1, hS2⟩ := hS X hX C hC
  refine finite_not_iff (hW X hX) (hind X hX _ hS1 fun l hl ↦ hl.2) ?_
    (hind X hX _ hS2 fun l hl ↦ hl.2) ?_
  · have h1 := hi _ hS1 _ hC
    rw [inter_eq_self_of_subset_left (sep_subset _ _)] at h1
    refine ((almostEq_iff.mp h1).1.union (almostEq_iff.mp hCE).1).subset fun j hj ↦ ?_
    by_cases h2 : j ∈ Φ C
    exacts [.inr ⟨h2, hj.2⟩, .inl ⟨hj.1, fun h3 ↦ h2 h3.2⟩]
  · have h1 := hi _ hS2 _ hC
    have h3 : {l | l ∉ C ∧ ∃ j, (l, j) ∈ X} ∩ C = ∅ :=
      eq_empty_of_forall_notMem fun l hl ↦ hl.1.1 hl.2
    rw [h3] at h1
    refine (((almostEq_iff.mp h1).2.union h0).union (almostEq_iff.mp hCE).2).subset fun j hj ↦ ?_
    by_cases h2 : j ∈ Φ C
    · by_cases h3 : j ∈ Φ ∅
      exacts [.inl (.inr h3), .inl (.inl ⟨⟨hj.1, h2⟩, h3⟩)]
    · exact .inr ⟨hj.2, h2⟩

/-- A member of `W` with infinitely many points in a set has infinitely many values in each matching
set. -/
theorem Matches.infinite {C E : Set ℕ} (h : Matches W C E) {X : Set (ℕ × ℕ)} (hX : X ∈ W)
    (hi : {q ∈ X | q.1 ∈ C}.Infinite) : {q ∈ X | q.2 ∈ E}.Infinite := by
  refine fun hf ↦ hi ((hf.union (h X hX)).subset fun q hq ↦ ?_)
  by_cases h1 : q.2 ∈ E
  exacts [.inl ⟨hq.1, h1⟩, .inr ⟨hq.1, fun h2 ↦ h1 (h2.mp hq.2)⟩]

/-- **Automorphisms induced on a dense family of sets.** Let the automorphism `Φ` of `P(ℕ)/Fin` be
induced by one-to-one partial functions, the members of `W`, on the subsets of their domains, and
let every infinite set meet the domain of some member of `W` in an infinite set. If each member
of `W` is contained, modulo a finite set, in one of countably many one-to-one partial functions,
then `Φ` is induced by a relation with finite rows. -/
theorem exists_induced {Φ : Set ℕ → Set ℕ} (hΦ : LiftedAut Φ) (hW : ∀ X ∈ W, PartialInj X)
    (hind : ∀ X ∈ W, ∀ c, (∀ l ∈ c, ∃ j, (l, j) ∈ X) → image X c =* Φ c)
    (hh : ∀ k, PartialInj (h k)) (hcov : ∀ X ∈ W, ∃ k, (X \ h k).Finite)
    (hl : ∀ c : Set ℕ, c.Infinite → ∃ X ∈ W, {q ∈ X | q.1 ∈ c}.Infinite) :
    ∃ g : ℕ → Set ℕ, (∀ m, (g m).Finite) ∧ ∀ c, addMap g c =* Φ c := by
  have hm {C E : Set ℕ} (hCE : Φ C =* E) : Matches W C E :=
    matches_of_induced (S := univ) (fun A _ B _ ↦ hΦ.inter A B) (hΦ.finite ∅ finite_empty) hW
      (fun X hX c _ ↦ hind X hX c) (fun _ _ _ _ ↦ ⟨mem_univ _, mem_univ _⟩) (mem_univ C) hCE
  obtain ⟨H, hf, -, hH⟩ := exists_glued hW hh hcov
    (fun E ↦ let ⟨C, hC⟩ := hΦ.surjective E; ⟨C, hm hC⟩) hl fun E hE ↦ by
      obtain ⟨C, hC⟩ := hΦ.surjective E
      obtain ⟨X, hX, hi⟩ := hl C fun hf ↦ hE (hC.symm.finite_of_finite (hΦ.finite C hf))
      exact ⟨X, hX, (hm hC).infinite hX hi⟩
  exact ⟨fun l ↦ {j | (l, j) ∈ H}, hf, fun c ↦ addMap_eq_image H c ▸ hH c _ (hm (AlmostEq.refl _))⟩

end TopologyByExample.TrivialGluing
