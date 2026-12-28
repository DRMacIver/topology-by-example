/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LargeLadder

/-!
# Properties preserved along a ladder family

Let A₀ ⊆ A₁ ⊆ … be sets of indices of a ladder family such that the members with index in Aₖ depend
only on the coordinates in Aₖ, and such that α belongs to Aₖ₊₁ whenever infinitely many terms of the
ladder of α belong to Aₖ. A property of finite sets of members which passes from a set of indices to
the set with one more index, whenever there is a change of coordinates as in the study of single
ladders, passes from the union of the sets Aₖ to the whole family.

There are two such properties: two sets which depend on few coordinates are near to each other, and
any two points are joined by a finite chain with small steps.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set unitInterval

namespace TopologyByExample.OpenProblems.Resolved.LargeIndecomposable

variable {Ω : Type} [LinearOrder Ω] {η : Ω → ℕ → Ω} {g : Ω → (Ω → I) → ℝ}

theorem LadderFam.dependsOn (hg : LadderFam η g) (α : Ω) : DependsOn (g α) (Iio α) := by
  intro x y hxy
  rcases hg α with h | ⟨f, ν, M, β, h⟩
  · rw [h, h]
  · have h1 (n : ℕ) : f n x = f n y := h.dep n fun b hb => hxy b (lt_trans hb h.lt)
    by_cases hx : ∃ n ∈ M, f n x ≠ 0
    · obtain ⟨n, hn, hnx⟩ := hx
      rw [h.value n hn x hnx, h.value n hn y (h1 n ▸ hnx), h1, hxy _ (h.ladder.lt n)]
    · push Not at hx
      rw [h.zero x hx, h.zero y fun n hn => (h1 n).symm.trans (hx n hn)]

theorem LadderFam.dep_Iio (hg : LadderFam η g) (α : Ω) : Dep g (Iio α) := by
  rintro ⟨b, t⟩ hb x y hxy
  cases t
  · exact hg.dependsOn b fun c hc => hxy c (lt_trans hc hb)
  · exact congrArg Subtype.val (hxy b hb)

theorem LadderFam.dep_Iic (hg : LadderFam η g) (α : Ω) : Dep g (Iic α) := by
  rintro ⟨b, t⟩ hb x y hxy
  cases t
  · exact hg.dependsOn b fun c hc => hxy c (hc.le.trans hb)
  · exact congrArg Subtype.val (hxy b hb)

omit [LinearOrder Ω] in
theorem Dep.union {A B : Set Ω} (hA : Dep g A) (hB : Dep g B) : Dep g (A ∪ B) := fun i hi _ _ hxy =>
  hi.elim (fun h => hA i h fun b hb => hxy b (.inl hb)) fun h => hB i h fun b hb =>
    hxy b (.inr hb)

omit [LinearOrder Ω] in
theorem Dep.iUnion {A : ℕ → Set Ω} (hA : ∀ k, Dep g (A k)) : Dep g (⋃ k, A k) := by
  intro i hi x y hxy
  obtain ⟨k, hk⟩ := mem_iUnion.mp hi
  exact hA k i hk fun b hb => hxy b (mem_iUnion.mpr ⟨k, hb⟩)

/-- An increasing sequence of sets of indices which is closed with respect to the coordinates on
which the members depend and to the ladders with infinitely many terms in one of the sets. -/
structure Tower (η : Ω → ℕ → Ω) (g : Ω → (Ω → I) → ℝ) (A : ℕ → Set Ω) : Prop where
  mono : Monotone A
  dep : ∀ k, Dep g (A k)
  hit : ∀ k α, Ladder α (η α) → {n | η α n ∈ A k}.Infinite → α ∈ A (k + 1)

variable [WellFoundedLT Ω]

/-- A property which is preserved by single steps passes from a tower to the whole family. -/
theorem LadderFam.climb (hg : LadderFam η g) {A : ℕ → Set Ω} (hA : Tower η g A)
    {Q : Finset (Ω × Bool) → Prop}
    (step : ∀ B α r, A 0 ⊆ B → Dep g B → Retr g B α r → (∀ H, Within B H → Q H) →
      ∀ H, Within (insert α B) H → Q H)
    (base : ∀ H, Within (⋃ k, A k) H → Q H) (H : Finset (Ω × Bool)) : Q H := by
  classical
  have hk (H : Finset (Ω × Bool)) : ∃ k, ∀ i ∈ H, i.1 ∈ ⋃ k, A k → i.1 ∈ A k := by
    induction H using Finset.induction_on with
    | empty => exact ⟨0, fun i hi => absurd hi (Finset.notMem_empty i)⟩
    | insert a s _ ih =>
      obtain ⟨k, hk⟩ := ih
      by_cases ha : a.1 ∈ ⋃ k, A k
      · obtain ⟨k', hk'⟩ := mem_iUnion.mp ha
        refine ⟨max k k', fun i hi h => ?_⟩
        rcases Finset.mem_insert.mp hi with rfl | hi
        · exact hA.mono (le_max_right k k') hk'
        · exact hA.mono (le_max_left k k') (hk i hi h)
      · refine ⟨k, fun i hi h => ?_⟩
        rcases Finset.mem_insert.mp hi with rfl | hi
        · exact (ha h).elim
        · exact hk i hi h
  have key (γ : Ω) (hγ : ∀ H, Within ((⋃ k, A k) ∪ Iio γ) H → Q H) (hγA : γ ∉ ⋃ k, A k)
      (H : Finset (Ω × Bool)) (hH : ∀ i ∈ H, i.1 ∈ ⋃ k, A k ∨ i.1 ≤ γ) : Q H := by
    obtain ⟨k, hk⟩ := hk H
    have hγk (k : ℕ) : γ ∉ A k := fun h => hγA (mem_iUnion.mpr ⟨k, h⟩)
    rcases hg γ with h | ⟨f, ν, M, β, h⟩
    · have hB : γ ∉ A k ∪ Iio γ := fun h => h.elim (hγk k) (lt_irrefl γ)
      obtain ⟨r, hr⟩ := exists_retr_of_eq_zero h hB
      refine step _ γ r ((hA.mono k.zero_le).trans subset_union_left)
        ((hA.dep k).union (hg.dep_Iio γ)) hr (fun H' hH' => hγ H' (hH'.mono ?_)) H fun i hi => ?_
      · exact union_subset_union_left _ (subset_iUnion A k)
      · rcases hH i hi with h1 | h1
        · exact .inr (.inl (hk i hi h1))
        · rcases h1.eq_or_lt with h1 | h1
          · exact .inl h1
          · exact .inr (.inr h1)
    · have hm (H : Finset (Ω × Bool)) : ∃ m, β < η γ m ∧ ∀ i ∈ H, i.1 < γ → i.1 < η γ m := by
        induction H using Finset.induction_on with
        | empty =>
          obtain ⟨m, hm⟩ := h.ladder.cofinal β h.lt
          exact ⟨m, hm, fun i hi => absurd hi (Finset.notMem_empty i)⟩
        | insert a s _ ih =>
          obtain ⟨m, hm, hm'⟩ := ih
          by_cases ha : a.1 < γ
          · obtain ⟨m', hm''⟩ := h.ladder.cofinal _ ha
            refine ⟨max m m', hm.trans_le (h.ladder.strictMono.monotone (le_max_left _ _)),
              fun i hi h1 => ?_⟩
            rcases Finset.mem_insert.mp hi with rfl | hi
            · exact hm''.trans_le (h.ladder.strictMono.monotone (le_max_right _ _))
            · exact (hm' i hi h1).trans_le (h.ladder.strictMono.monotone (le_max_left _ _))
          · refine ⟨m, hm, fun i hi h1 => ?_⟩
            rcases Finset.mem_insert.mp hi with rfl | hi
            · exact (ha h1).elim
            · exact hm' i hi h1
      obtain ⟨m, hm, hm'⟩ := hm H
      have hB : γ ∉ A k ∪ Iio (η γ m) := fun h1 =>
        h1.elim (hγk k) (lt_asymm (h.ladder.lt m))
      have hfin : {n | η γ n ∈ A k ∪ Iio (η γ m)}.Finite := by
        have h1 : {n | η γ n ∈ A k}.Finite := by
          by_contra h1
          exact hγk (k + 1) (hA.hit k γ h.ladder h1)
        refine (h1.union (finite_lt_nat m)).subset fun n hn => hn.imp id fun hn => ?_
        exact h.ladder.strictMono.lt_iff_lt.mp hn
      obtain ⟨r, hr⟩ := h.exists_retr hB
        ((Iio_subset_Iio hm.le).trans subset_union_right) hfin
      refine step _ γ r ((hA.mono k.zero_le).trans subset_union_left)
        ((hA.dep k).union (hg.dep_Iio _)) hr (fun H' hH' => hγ H' (hH'.mono ?_)) H fun i hi => ?_
      · exact union_subset_union (subset_iUnion A k) (Iio_subset_Iio (h.ladder.lt m).le)
      · rcases hH i hi with h1 | h1
        · exact .inr (.inl (hk i hi h1))
        · rcases h1.eq_or_lt with h1 | h1
          · exact .inl h1
          · exact .inr (.inr (hm' i hi h1))
  have hmax (H : Finset (Ω × Bool)) : Within (⋃ k, A k) H ∨ ∃ i ∈ H, i.1 ∉ ⋃ k, A k ∧
      ∀ j ∈ H, j.1 ∈ ⋃ k, A k ∨ j.1 ≤ i.1 := by
    by_cases h : ∃ i ∈ H, i.1 ∉ ⋃ k, A k
    · right
      have h1 : (H.filter fun i => i.1 ∉ ⋃ k, A k).Nonempty := by
        obtain ⟨i, hi, hi'⟩ := h
        exact ⟨i, Finset.mem_filter.mpr ⟨hi, hi'⟩⟩
      obtain ⟨i, hi, hi'⟩ := Finset.exists_max_image _ (fun i : Ω × Bool => i.1) h1
      rw [Finset.mem_filter] at hi
      refine ⟨i, hi.1, hi.2, fun j hj => ?_⟩
      by_cases h2 : j.1 ∈ ⋃ k, A k
      · exact .inl h2
      · exact .inr (hi' j (Finset.mem_filter.mpr ⟨hj, h2⟩))
    · push Not at h
      exact .inl h
  have hall (γ : Ω) : ∀ H, Within ((⋃ k, A k) ∪ Iio γ) H → Q H := by
    induction γ using WellFoundedLT.induction with
    | ind γ ih =>
      intro H hH
      rcases hmax H with h | ⟨i, hi, hi', hj⟩
      · exact base H h
      · have h1 : i.1 < γ := (hH i hi).resolve_left hi'
        exact key i.1 (ih i.1 h1) hi' H hj
  rcases hmax H with h | ⟨i, hi, hi', hj⟩
  · exact base H h
  · exact key i.1 (hall i.1) hi' H hj

/-! ### Near sets -/

omit [LinearOrder Ω] [WellFoundedLT Ω] in
/-- Two sets of points are near to each other with respect to the members with index in A. -/
def Near (g : Ω → (Ω → I) → ℝ) (A : Set Ω) (P Q : Set (Ω → I)) : Prop :=
  ∀ H, Within A H → ∀ ε > 0, ∃ x ∈ P, ∃ y ∈ Q, Close g H ε x y

omit [LinearOrder Ω] [WellFoundedLT Ω] in
/-- The set depends only on the coordinates in A. -/
def SetDep (A : Set Ω) (P : Set (Ω → I)) : Prop := ∀ x y, (∀ b ∈ A, x b = y b) → x ∈ P → y ∈ P

omit [LinearOrder Ω] [WellFoundedLT Ω] in
theorem SetDep.mono {A B : Set Ω} {P : Set (Ω → I)} (h : SetDep A P) (hAB : A ⊆ B) : SetDep B P :=
  fun x y hxy => h x y fun b hb => hxy b (hAB hb)

omit [LinearOrder Ω] [WellFoundedLT Ω] in
theorem Near.step {B : Set Ω} {α : Ω} {r : (Ω → I) → Ω → I} {P Q : Set (Ω → I)}
    (h : Near g B P Q) (hB : Dep g B) (hr : Retr g B α r) (hP : SetDep B P) (hQ : SetDep B Q) :
    Near g (insert α B) P Q := by
  classical
  intro H hH ε hε
  obtain ⟨H', h1, δ, hδ, h2⟩ := hr.ucont ε hε
  obtain ⟨x, hx, y, hy, hxy⟩ := h (H.filter (fun i => i.1 ∈ B) ∪ H')
    (Within.union (fun i hi => (Finset.mem_filter.mp hi).2) h1) (min ε δ) (lt_min hε hδ)
  refine ⟨r x, hP x _ (fun b hb => (hr.eq x b hb).symm) hx, r y,
    hQ y _ (fun b hb => (hr.eq y b hb).symm) hy, fun i hi => ?_⟩
  by_cases hiB : i.1 ∈ B
  · rw [hB i hiB (hr.eq x), hB i hiB (hr.eq y)]
    exact (hxy i (Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨hi, hiB⟩))).trans_le
      (min_le_left _ _)
  · have hiα : i.1 = α := (hH i hi).resolve_right hiB
    obtain ⟨b, t⟩ := i
    obtain rfl : b = α := hiα
    cases t
    · exact h2 x y (hxy.mono Finset.subset_union_right (min_le_right _ _))
    · obtain ⟨c, hc⟩ := hr.coord
      change |(r x b : ℝ) - r y b| < ε
      rw [hc, hc, sub_self, abs_zero]
      exact hε

/-- Nearness passes from a tower to the whole family. -/
theorem LadderFam.near (hg : LadderFam η g) {A : ℕ → Set Ω} (hA : Tower η g A)
    {P Q : Set (Ω → I)} (hP : SetDep (A 0) P) (hQ : SetDep (A 0) Q)
    (h : Near g (⋃ k, A k) P Q) : Near g univ P Q := by
  intro H _ ε hε
  refine hg.climb hA (Q := fun H => ∀ ε > 0, ∃ x ∈ P, ∃ y ∈ Q, Close g H ε x y)
    (fun B α r hAB hB hr h H hH => ?_) h H ε hε
  exact Near.step h hB hr (hP.mono hAB) (hQ.mono hAB) H hH

/-! ### Chains -/

omit [LinearOrder Ω] [WellFoundedLT Ω] in
theorem Retr.chain {B : Set Ω} {α : Ω} {r : (Ω → I) → Ω → I} (hB : Dep g B) (hr : Retr g B α r)
    {H : Finset (Ω × Bool)} (hH : Within (insert α B) H) {ε : ℝ} (hε : 0 < ε) (x : Ω → I) :
    Relation.ReflTransGen (Close g H ε) x (r x) ∧
      Relation.ReflTransGen (Close g H ε) (r x) x := by
  obtain ⟨p, h0, h1, h2, h3⟩ := hr.path x
  have hclose (t s : I) (hts : |(t : ℝ) - s| < ε) : Close g H ε (p t) (p s) := by
    rintro ⟨b, u⟩ hi
    by_cases hb : b ∈ B
    · rw [hB (b, u) hb (h2 t), hB (b, u) hb (h2 s), sub_self, abs_zero]
      exact hε
    · obtain rfl : b = α := (hH _ hi).resolve_right hb
      cases u
      · exact (h3 t s).2.trans_lt hts
      · exact (h3 t s).1.trans_lt hts
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
  have hN0 : (0 : ℝ) < N + 1 := by positivity
  let q : ℕ → I := fun j => ⟨min 1 (j / (N + 1)), le_min zero_le_one (by positivity),
    min_le_left _ _⟩
  have hq (j : ℕ) : |(q j : ℝ) - q (j + 1)| < ε := by
    refine (abs_min_sub_min_le_max _ _ _ _).trans_lt ?_
    rw [sub_self, abs_zero, max_eq_right (abs_nonneg _), ← sub_div, Nat.cast_succ,
      sub_add_cancel_left, abs_div, abs_neg, abs_one, abs_of_pos hN0]
    exact hN
  have hq0 : q 0 = 0 := Subtype.ext (by simp [q])
  have hq1 : q (N + 1) = 1 := Subtype.ext (by simp [q, div_self hN0.ne'])
  have key (j : ℕ) : Relation.ReflTransGen (Close g H ε) (p (q 0)) (p (q j)) ∧
      Relation.ReflTransGen (Close g H ε) (p (q j)) (p (q 0)) := by
    induction j with
    | zero => exact ⟨.refl, .refl⟩
    | succ j ih =>
      exact ⟨ih.1.tail (hclose _ _ (hq j)), .head (hclose _ _ (by
        rw [abs_sub_comm]
        exact hq j)) ih.2⟩
  have h4 := key (N + 1)
  rwa [hq0, hq1, h0, h1] at h4

/-- Any two points are joined by a finite chain with small steps. -/
theorem LadderFam.chain (hg : LadderFam η g) (H : Finset (Ω × Bool)) {ε : ℝ} (hε : 0 < ε)
    (x y : Ω → I) : Relation.ReflTransGen (Close g H ε) x y := by
  classical
  refine hg.climb (A := fun _ => ∅) ⟨fun _ _ _ => subset_rfl, fun _ i hi => hi.elim,
    fun k α _ h => absurd h (by simp)⟩
    (Q := fun H => ∀ ε > 0, ∀ x y, Relation.ReflTransGen (Close g H ε) x y)
    (fun B α r _ hB hr h H hH ε hε x y => ?_) (fun H hH ε hε x y => .single fun i hi => ?_)
    H ε hε x y
  · obtain ⟨H', h1, δ, hδ, h2⟩ := hr.ucont ε hε
    refine ((hr.chain hB hH hε x).1.trans ?_).trans (hr.chain hB hH hε y).2
    refine Relation.ReflTransGen.lift r (fun a b hab => ?_) x y
      (h (H.filter (fun i => i.1 ∈ B) ∪ H')
        (Within.union (fun i hi => (Finset.mem_filter.mp hi).2) h1) (min ε δ) (lt_min hε hδ) x y)
    rintro ⟨c, t⟩ hi
    by_cases hiB : c ∈ B
    · rw [hB (c, t) hiB (hr.eq a), hB (c, t) hiB (hr.eq b)]
      exact (hab _ (Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨hi, hiB⟩))).trans_le
        (min_le_left _ _)
    · obtain rfl : c = α := (hH _ hi).resolve_right hiB
      cases t
      · exact h2 a b (hab.mono Finset.subset_union_right (min_le_right _ _))
      · obtain ⟨d, hd⟩ := hr.coord
        change |(r a c : ℝ) - r b c| < ε
        rw [hd, hd, sub_self, abs_zero]
        exact hε
  · have := hH i hi
    simp at this

end TopologyByExample.OpenProblems.Resolved.LargeIndecomposable
