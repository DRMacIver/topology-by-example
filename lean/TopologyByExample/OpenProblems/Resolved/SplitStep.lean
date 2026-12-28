/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PairLuzin
public import Mathlib.Topology.MetricSpace.PiNat

/-!
# Splitting the points of a sequence in the Cantor set, one step

Let `x β`, `β < ω₁`, be distinct points of the Cantor set `Q`. We consider the set `DPt x` which
arises from `Q` by replacing each `x β` by two points `fib β false` and `fib β true`. A family of
sets `C β`, each containing `fib β true` but not `fib β false`, determines neighbourhoods of all
points: those of `fib β i` are the intersections of the preimages of neighbourhoods of `x β` with
`C β` or its complement.

We prove the step of a recursive construction of such sets. Given the sets `C β` for `β < α`, a
set `C α` is found which is locally trivial, with respect to the neighbourhoods determined by the
earlier sets, at all points outside the fibre of `x α`; and such that for countably many given
sequences of pairs of points whose projections accumulate at `(x α, x α)`, each of the four pairs
of points over `x α` is an accumulation point. For this the punctured neighbourhoods of `x α` are
divided into shells, and each shell takes care of one pair.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set PiNat

namespace TopologyByExample.OpenProblems.Resolved.SplitCantor

variable {x : OmegaOne → Q}

variable (x) in
/-- The Cantor set with the points of a sequence doubled. -/
abbrev DPt : Type := {p : Q × Bool // p.2 = true → p.1 ∈ range x}

/-- The projection to the Cantor set. -/
def base (p : DPt x) : Q := p.val.1

/-- The two points over `x β` have different signs. -/
def sgn (p : DPt x) : Bool := p.val.2

variable (x) in
/-- The points over `x β`. -/
def fib (β : OmegaOne) (i : Bool) : DPt x := ⟨(x β, i), fun _ ↦ ⟨β, rfl⟩⟩

theorem base_fib (β : OmegaOne) (i : Bool) : base (fib x β i) = x β := rfl

theorem eq_fib {p : DPt x} {β : OmegaOne} (h : base p = x β) : p = fib x β (sgn p) :=
  Subtype.ext (Prod.ext h rfl)

theorem ext_base_sgn {p q : DPt x} (h : base p = base q) (h' : sgn p = sgn q) : p = q :=
  Subtype.ext (Prod.ext h h')

/-- The points on the same side as `p` of the splitting of the fibre of `p`, if this fibre is split
by one of the sets `C β` with `β ∈ J`. -/
def side (C : OmegaOne → Set (DPt x)) (J : Set OmegaOne) (p : DPt x) : Set (DPt x) :=
  {q | ∀ β ∈ J, base p = x β → (q ∈ C β ↔ sgn p = true)}

/-- The set `E` is trivial near `p`. -/
def Triv (C : OmegaOne → Set (DPt x)) (J : Set OmegaOne) (E : Set (DPt x)) (p : DPt x) : Prop :=
  ∃ k, ∀ q ∈ side C J p, base q ∈ cylinder (base p) k → (q ∈ E ↔ p ∈ E)

theorem Triv.mono {C : OmegaOne → Set (DPt x)} {J J' : Set OmegaOne} (hJ : J ⊆ J')
    {E : Set (DPt x)} {p : DPt x} (h : Triv C J E p) : Triv C J' E p := by
  obtain ⟨k, hk⟩ := h
  exact ⟨k, fun q hq ↦ hk q fun β hβ ↦ hq β (hJ hβ)⟩

theorem Triv.compl {C : OmegaOne → Set (DPt x)} {J : Set OmegaOne} {E : Set (DPt x)} {p : DPt x}
    (h : Triv C J E p) : Triv C J Eᶜ p := by
  obtain ⟨k, hk⟩ := h
  exact ⟨k, fun q hq hqk ↦ not_congr (hk q hq hqk)⟩

/-- The set `E` splits the fibre of `x α` and is trivial at all other points. -/
def Splits (C : OmegaOne → Set (DPt x)) (J : Set OmegaOne) (α : OmegaOne) (E : Set (DPt x)) :
    Prop :=
  (∀ p, base p ≠ x α → Triv C J E p) ∧ fib x α true ∈ E ∧ fib x α false ∉ E

theorem Splits.mem_iff {C : OmegaOne → Set (DPt x)} {J : Set OmegaOne} {α : OmegaOne}
    {E : Set (DPt x)} (h : Splits C J α E) {p : DPt x} (hp : base p = x α) :
    p ∈ E ↔ sgn p = true := by
  rw [eq_fib hp]
  cases hs : sgn p
  · exact ⟨fun h' ↦ (h.2.2 h').elim, fun h' ↦ by cases h'⟩
  · exact ⟨fun _ ↦ rfl, fun _ ↦ h.2.1⟩

/-- A set which splits the fibre of `x β` is trivial everywhere with respect to a family of sets
containing it. -/
theorem Splits.triv {C : OmegaOne → Set (DPt x)} {J J' : Set OmegaOne} {β : OmegaOne}
    (h : Splits C J β (C β)) (hJ : J ⊆ J') (hβ : β ∈ J') (p : DPt x) : Triv C J' (C β) p := by
  by_cases hp : base p = x β
  · exact ⟨0, fun q hq _ ↦ (hq β hβ hp).trans (h.mem_iff hp).symm⟩
  · exact (h.1 p hp).mono hJ

/-- The pairs of a sequence accumulate at the pair `(x α, x α)`, they consist of different points
outside the fibre of `x α`, and pairs in one fibre have been split before. -/
def Valid (α : OmegaOne) (F : ℕ → DPt x × DPt x) : Prop :=
  (∀ n, (F n).1 ≠ (F n).2 ∧ base (F n).1 ≠ x α ∧ base (F n).2 ≠ x α ∧
    ∀ β, base (F n).1 = x β → base (F n).2 = x β → β < α) ∧
  ∀ k, ∃ n, base (F n).1 ∈ cylinder (x α) k ∧ base (F n).2 ∈ cylinder (x α) k

/-- The pairs of a sequence accumulate at all pairs of points over `x α`, if this fibre is split by
the set `E`. -/
def Accumulates (α : OmegaOne) (E : Set (DPt x)) (F : ℕ → DPt x × DPt x) : Prop :=
  ∀ (i j : Bool) (k : ℕ), ∃ n, base (F n).1 ∈ cylinder (x α) k ∧ base (F n).2 ∈ cylinder (x α) k ∧
    ((F n).1 ∈ E ↔ i = true) ∧ ((F n).2 ∈ E ↔ j = true)

/-- Points which are different or have been split can be separated by a set which is trivial
everywhere. -/
theorem exists_triv {C : OmegaOne → Set (DPt x)} {α : OmegaOne}
    (hC : ∀ β < α, Splits C (Iio β) β (C β)) {p q : DPt x} (hne : p ≠ q)
    (hβ : ∀ β, base p = x β → base q = x β → β < α) (i j : Bool) :
    ∃ E : Set (DPt x), (∀ r, Triv C (Iio α) E r) ∧ (p ∈ E ↔ i = true) ∧ (q ∈ E ↔ j = true) := by
  obtain ⟨E, hE, hp, hq⟩ : ∃ E : Set (DPt x), (∀ r, Triv C (Iio α) E r) ∧ p ∈ E ∧ q ∉ E := by
    by_cases hb : base p = base q
    · have hs : sgn p ≠ sgn q := fun h ↦ hne (ext_base_sgn hb h)
      have key {p : DPt x} (h : sgn p = true) : ∃ β, base p = x β := by
        obtain ⟨β, hβ⟩ := p.property h
        exact ⟨β, hβ.symm⟩
      cases hsp : sgn p
      · have hsq : sgn q = true := by
          cases hsq : sgn q
          · exact (hs (hsp.trans hsq.symm)).elim
          · rfl
        obtain ⟨β, hqβ⟩ := key hsq
        have hlt := hβ β (hb.trans hqβ) hqβ
        refine ⟨(C β)ᶜ, fun r ↦ ((hC β hlt).triv (Iio_subset_Iio hlt.le) hlt r).compl, ?_, ?_⟩
        · rw [mem_compl_iff, (hC β hlt).mem_iff (hb.trans hqβ), hsp]
          simp
        · rw [mem_compl_iff, not_not, (hC β hlt).mem_iff hqβ, hsq]
      · have hsq : sgn q = false := by
          cases hsq : sgn q
          · rfl
          · exact (hs (hsp.trans hsq.symm)).elim
        obtain ⟨β, hpβ⟩ := key hsp
        have hqβ := hb.symm.trans hpβ
        have hlt := hβ β hpβ hqβ
        refine ⟨C β, (hC β hlt).triv (Iio_subset_Iio hlt.le) hlt, ?_, ?_⟩
        · rw [(hC β hlt).mem_iff hpβ, hsp]
        · rw [(hC β hlt).mem_iff hqβ, hsq]
          simp
    · obtain ⟨m, hm⟩ := Function.ne_iff.1 hb
      refine ⟨{r | base r m = base p m}, fun r ↦ ⟨m + 1, fun t _ ht ↦ ?_⟩, rfl, fun h ↦ hm h.symm⟩
      have : base t m = base r m := mem_cylinder_iff.1 ht m (Nat.lt_succ_self m)
      rw [mem_ofPred_eq, mem_ofPred_eq, this]
  cases i <;> cases j
  · exact ⟨∅, fun r ↦ ⟨0, by simp⟩, by simp, by simp⟩
  · exact ⟨Eᶜ, fun r ↦ (hE r).compl, by simpa using hp, by simpa using hq⟩
  · exact ⟨E, hE, by simpa using hp, by simpa using hq⟩
  · exact ⟨univ, fun r ↦ ⟨0, by simp⟩, by simp, by simp⟩

/-- A sequence in which every member of a countable set occurs infinitely often. -/
theorem exists_repeating (S : Type) [Countable S] [Nonempty S] :
    ∃ r : ℕ → S, ∀ s K, ∃ l ≥ K, r l = s := by
  obtain ⟨φ, hφ⟩ := exists_surjective_nat (S × ℕ)
  refine ⟨fun l ↦ (φ l).1, fun s K ↦ ?_⟩
  by_contra! h
  have hsub : (univ : Set ℕ) ⊆ (fun l ↦ (φ l).2) '' Iio K := by
    intro n _
    obtain ⟨l, hl⟩ := hφ (s, n)
    exact ⟨l, lt_of_not_ge fun hK ↦ h l hK (by rw [hl]), by simp only [hl]⟩
  exact infinite_univ (((finite_Iio K).image _).subset hsub)

/-- **The recursion step.** -/
theorem exists_step {C : OmegaOne → Set (DPt x)} {α : OmegaOne}
    (hC : ∀ β < α, Splits C (Iio β) β (C β)) (F : ℕ → ℕ → DPt x × DPt x) (hF : ∀ m, Valid α (F m)) :
    ∃ E, Splits C (Iio α) α E ∧ ∀ m, Accumulates α E (F m) := by
  classical
  obtain ⟨r, hr⟩ := exists_repeating (ℕ × Bool × Bool)
  -- the pair for a request at the level `K`, and the next level
  choose n hn₁ hn₂ using fun m K ↦ (hF m).2 K
  have hout {q : Q} (hq : q ≠ x α) : ∃ k, q ∉ cylinder (x α) k := by
    obtain ⟨m, hm⟩ := Function.ne_iff.1 hq
    exact ⟨m + 1, fun h ↦ hm (mem_cylinder_iff.1 h m (Nat.lt_succ_self m))⟩
  have hnext (m K) : ∃ K' > K, base (F m (n m K)).1 ∉ cylinder (x α) K' ∧
      base (F m (n m K)).2 ∉ cylinder (x α) K' := by
    obtain ⟨k₁, h₁⟩ := hout ((hF m).1 (n m K)).2.1
    obtain ⟨k₂, h₂⟩ := hout ((hF m).1 (n m K)).2.2.1
    refine ⟨max (K + 1) (max k₁ k₂), lt_of_lt_of_le (Nat.lt_succ_self K) (le_max_left _ _),
      fun h ↦ h₁ (cylinder_anti _ ?_ h), fun h ↦ h₂ (cylinder_anti _ ?_ h)⟩
    · exact (le_max_left _ _).trans (le_max_right _ _)
    · exact (le_max_right _ _).trans (le_max_right _ _)
  choose next hlt hnx₁ hnx₂ using hnext
  let k : ℕ → ℕ := Nat.rec 0 fun l K ↦ next (r l).1 K
  have hk (l) : k (l + 1) = next (r l).1 (k l) := rfl
  have hmono : StrictMono k := strictMono_nat_of_lt_succ fun l ↦ by rw [hk]; exact hlt _ _
  let P (l : ℕ) : DPt x × DPt x := F (r l).1 (n (r l).1 (k l))
  have hE (l) : ∃ E : Set (DPt x), (∀ p, Triv C (Iio α) E p) ∧
      ((P l).1 ∈ E ↔ (r l).2.1 = true) ∧ ((P l).2 ∈ E ↔ (r l).2.2 = true) :=
    exists_triv hC ((hF _).1 _).1 ((hF _).1 _).2.2.2 _ _
  choose E hET hE₁ hE₂ using hE
  let S (l : ℕ) (q : DPt x) : Prop :=
    base q ∈ cylinder (x α) (k l) ∧ base q ∉ cylinder (x α) (k (l + 1))
  have hSuniq {l l' : ℕ} {q : DPt x} (h : S l q) (h' : S l' q) : l = l' := by
    rcases lt_trichotomy l l' with hl | hl | hl
    · exact (h.2 (cylinder_anti _ (hmono.monotone hl) h'.1)).elim
    · exact hl
    · exact (h'.2 (cylinder_anti _ (hmono.monotone hl) h.1)).elim
  have hSex {q : DPt x} (hq : base q ≠ x α) : ∃ l, S l q := by
    have hex : ∃ N, base q ∉ cylinder (x α) (k N) := by
      obtain ⟨K, hK⟩ := hout hq
      exact ⟨K, fun h ↦ hK (cylinder_anti _ hmono.le_apply h)⟩
    have h₀ : Nat.find hex ≠ 0 := fun h ↦ by
      have := Nat.find_spec hex
      rw [h] at this
      exact this (by simp [k])
    obtain ⟨l, hl⟩ := Nat.exists_eq_succ_of_ne_zero h₀
    refine ⟨l, not_not.1 (Nat.find_min hex (by omega)), ?_⟩
    have := Nat.find_spec hex
    rwa [hl] at this
  let T : Set (DPt x) := {q | q = fib x α true ∨ ∃ l, S l q ∧ q ∈ E l}
  have hST {l : ℕ} {q : DPt x} (h : S l q) : q ∈ T ↔ q ∈ E l := by
    constructor
    · rintro (rfl | ⟨l', h', hq⟩)
      · exact (h.2 (self_mem_cylinder _ _)).elim
      · exact hSuniq h' h ▸ hq
    · exact fun hq ↦ Or.inr ⟨l, h, hq⟩
  refine ⟨T, ⟨fun p hp ↦ ?_, Or.inl rfl, ?_⟩, fun m i j K ↦ ?_⟩
  · obtain ⟨l, hl⟩ := hSex hp
    obtain ⟨K, hK⟩ := hET l p
    refine ⟨max K (k (l + 1)), fun q hq hqp ↦ ?_⟩
    have hcyl (K') (hK' : K' ≤ k (l + 1)) :
        base q ∈ cylinder (x α) K' ↔ base p ∈ cylinder (x α) K' := by
      have h (i) (hi : i < K') : base q i = base p i :=
        mem_cylinder_iff.1 hqp i (hi.trans_le (hK'.trans (le_max_right _ _)))
      simp only [mem_cylinder_iff]
      exact forall₂_congr fun i hi ↦ by rw [h i hi]
    have hl' : S l q := ⟨(hcyl _ (hmono.monotone (Nat.le_succ l))).2 hl.1,
      fun h ↦ hl.2 ((hcyl _ le_rfl).1 h)⟩
    rw [hST hl, hST hl']
    exact hK q hq (cylinder_anti _ (le_max_left _ _) hqp)
  · rintro (h | ⟨l, h, -⟩)
    · exact Bool.false_ne_true (congrArg sgn h)
    · exact h.2 (self_mem_cylinder _ _)
  · obtain ⟨l, hl, hrl⟩ := hr (m, i, j) K
    have hm : (r l).1 = m := by rw [hrl]
    have hKk : K ≤ k l := hl.trans hmono.le_apply
    have h₁ : S l (P l).1 := ⟨hn₁ _ _, by rw [hk]; exact hnx₁ _ _⟩
    have h₂ : S l (P l).2 := ⟨hn₂ _ _, by rw [hk]; exact hnx₂ _ _⟩
    have hPF : P l = F m (n m (k l)) := by simp only [P, hm]
    refine ⟨n m (k l), ?_⟩
    rw [← hPF]
    refine ⟨cylinder_anti _ hKk h₁.1, cylinder_anti _ hKk h₂.1, ?_, ?_⟩
    · rw [hST h₁, hE₁, hrl]
    · rw [hST h₂, hE₂, hrl]

end TopologyByExample.OpenProblems.Resolved.SplitCantor
