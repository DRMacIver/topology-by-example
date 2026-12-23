/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.Diagonal

/-!
# Automorphisms covered by countably many continuous functions

Let `Φ` be an automorphism of the sets of natural numbers in a transitive model modulo finite sets,
and let `a` be an infinite set in the model. Suppose that the model contains countably many
continuous functions such that for each set `b` in the model one of them has the value `Φ (b ∩ a)`
at `b`, modulo finite sets. Then a relation with finite rows in the model induces `Φ` on the subsets
of some infinite `B ⊆ a` (`exists_inducedOn_of_continuous`).

For the proof consider pairs `(b, b')` of sets, and continuous functions `f₀, …, f₃` from the
family. The pairs such that `f₂ (b ∩ b')` is `f₀ b ∩ f₁ b'` and `f₃ (b ∪ b')` is `f₀ b ∪ f₁ b'`
above `m` form a closed set. By `exists_cube` there are an infinite `B ⊆ a` and sets `g`, `g'` such
that the pairs `(g ∪ d, g')` with `d ⊆ B` are not in the boundary of any of these closed sets. In
the interior the function `f₀` is given by a set and a partial function, by `const_or_eval`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel TrivialAutomorphisms OpenProblems.Solutions.OcaTrivial
open FilterMiller hiding Ext

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The value at `b` of the `i`-th function coded by `E`: the number `j` belongs to it if some
initial part of `b` says so. -/
@[expose] def value (E : Set (ℕ × ℕ × ℕ × Finset ℕ)) (i : ℕ) (b : Set ℕ) : Set ℕ :=
  {j | ∃ s : ℕ × Finset ℕ, (i, j, s) ∈ E ∧ Reads b s}

/-- The functions coded by `E` are continuous at all sets in the model. -/
@[expose] def Continuous (N : Set ZFSet.{u}) (E : Set (ℕ × ℕ × ℕ × Finset ℕ)) : Prop :=
  ∀ i j b, Real N b → ∃ m : ℕ, ∀ b', Real N b' → (∀ l, l < m → (l ∈ b' ↔ l ∈ b)) →
    (j ∈ value E i b' ↔ j ∈ value E i b)

theorem reads_sterm {b : (ℕ → ZFSet.{u}) → Set ℕ} {s : (ℕ → ZFSet.{u}) → ℕ × Finset ℕ}
    (hb : STerm N b) (hs : Term N s) : DefinablePred N (fun ρ ↦ Reads (b ρ) (s ρ)) := by
  have w : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
  exact all_coded (.imp (Term.lt w hs.shift.fst)
    (.iff (Term.mem w hb.shift) (Term.finMem w hs.shift.snd)))

variable {E : Set (ℕ × ℕ × ℕ × Finset ℕ)}

theorem value_sterm (hE : Real N E) {i : (ℕ → ZFSet.{u}) → ℕ} {b : (ℕ → ZFSet.{u}) → Set ℕ}
    (hi : Term N i) (hb : STerm N b) : STerm N (fun ρ ↦ value E (i ρ) (b ρ)) := by
  have w : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 1)) := .ofDef (.var 1)
  have t : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ 0)) := .ofDef (.var 0)
  exact .setOf (ex_coded (.and (Term.mem (.prodMk hi.shift.shift (.prodMk w t)) (.const hE))
    (reads_sterm hb.shift.shift t)))

/-- Finite sets are in the model. -/
theorem real_finset (y : Finset ℕ) : Real N (y : Set ℕ) :=
  STerm.real (.setOf (Term.finMem (.ofDef (.var 0)) (.const y)))

/-- A finite change of a set in the model is in the model. -/
theorem real_of_change {X Y : Set ℕ} (hX : Real N X) (h : (symmDiff X Y).Finite) : Real N Y := by
  have h1 : Y = {n | ¬(n ∈ X ↔ n ∈ h.toFinset)} := by
    ext n
    simp only [Finite.mem_toFinset, mem_symmDiff, mem_ofPred_eq]
    tauto
  rw [h1]
  exact STerm.real (.setOf (.not (.iff (Term.mem (.ofDef (.var 0)) (.const hX))
    (Term.finMem (.ofDef (.var 0)) (.const _)))))

/-- The two sets coded by one set. -/
@[expose] def even (x : Set ℕ) : Set ℕ := {n | 2 * n ∈ x}

@[expose, inherit_doc even] def odd (x : Set ℕ) : Set ℕ := {n | 2 * n + 1 ∈ x}

/-- The set which codes two sets. -/
@[expose] def merge (b b' : Set ℕ) : Set ℕ := {k | (∃ n ∈ b, k = 2 * n) ∨ ∃ n ∈ b', k = 2 * n + 1}

private theorem even_merge (b b' : Set ℕ) : even (merge b b') = b := by
  ext n
  refine ⟨?_, fun h ↦ .inl ⟨n, h, rfl⟩⟩
  rintro (⟨k, hk, h⟩ | ⟨k, hk, h⟩)
  · obtain rfl : n = k := by omega
    exact hk
  · omega

private theorem odd_merge (b b' : Set ℕ) : odd (merge b b') = b' := by
  ext n
  refine ⟨?_, fun h ↦ .inr ⟨n, h, rfl⟩⟩
  rintro (⟨k, hk, h⟩ | ⟨k, hk, h⟩)
  · omega
  · obtain rfl : n = k := by omega
    exact hk

private theorem even_sterm {x : (ℕ → ZFSet.{u}) → Set ℕ} (hx : STerm N x) :
    STerm N (fun ρ ↦ even (x ρ)) :=
  .setOf (Term.mem (.mul (.const 2) (.ofDef (.var 0))) hx.shift)

private theorem odd_sterm {x : (ℕ → ZFSet.{u}) → Set ℕ} (hx : STerm N x) :
    STerm N (fun ρ ↦ odd (x ρ)) :=
  .setOf (Term.mem (.succ (.mul (.const 2) (.ofDef (.var 0)))) hx.shift)

private theorem merge_real {b b' : Set ℕ} (hb : Real N b) (hb' : Real N b') :
    Real N (merge b b') := by
  have w (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  exact STerm.real (.setOf (.or
    (ex_coded (.and (Term.mem (w 0) (.const hb)) (Term.eq (w 1) (.mul (.const 2) (w 0)))))
    (ex_coded (.and (Term.mem (w 0) (.const hb'))
      (Term.eq (w 1) (.succ (.mul (.const 2) (w 0))))))))

/-- Four functions of the family and a bound. -/
private abbrev Idx4 : Type := ℕ × ℕ × ℕ × ℕ × ℕ

/-- The relation between the four functions at `j`, for the pair coded by `x`. -/
private def Rel (E : Set (ℕ × ℕ × ℕ × Finset ℕ)) (q : Idx4) (x : Set ℕ) (j : ℕ) : Prop :=
  (j ∈ value E q.2.2.1 (even x ∩ odd x) ↔ j ∈ value E q.1 (even x) ∧ j ∈ value E q.2.1 (odd x)) ∧
  (j ∈ value E q.2.2.2.1 (even x ∪ odd x) ↔ j ∈ value E q.1 (even x) ∨ j ∈ value E q.2.1 (odd x))

/-- The relation holds at all numbers above the bound. -/
private def Closed (E : Set (ℕ × ℕ × ℕ × Finset ℕ)) (q : Idx4) (x : Set ℕ) : Prop :=
  ∀ j, q.2.2.2.2 ≤ j → Rel E q x j

private theorem closed_def (hE : Real N E) {q : (ℕ → ZFSet.{u}) → Idx4}
    {x : (ℕ → ZFSet.{u}) → Set ℕ} (hq : Term N q) (hx : STerm N x) :
    DefinablePred N (fun ρ ↦ Closed E (q ρ) (x ρ)) := by
  have w : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
  have h1 := even_sterm hx
  have h2 := odd_sterm hx
  exact all_coded (.imp (Term.le hq.shift.snd.snd.snd.snd w) (.and
    (.iff (Term.mem w (value_sterm hE hq.snd.snd.fst (h1.inter h2)).shift)
      (.and (Term.mem w (value_sterm hE hq.fst h1).shift)
        (Term.mem w (value_sterm hE hq.snd.fst h2).shift)))
    (.iff (Term.mem w (value_sterm hE hq.snd.snd.snd.fst (h1.union h2)).shift)
      (.or (Term.mem w (value_sterm hE hq.fst h1).shift)
        (Term.mem w (value_sterm hE hq.snd.fst h2).shift)))))

/-- The initial parts all of whose extensions are in the closed set, or none of them. -/
private def decided (N : Set ZFSet.{u}) (E : Set (ℕ × ℕ × ℕ × Finset ℕ)) :
    Set (ℕ × ℕ × Finset ℕ) :=
  {q | (∀ x, Real N x → Reads x q.2 → Closed E (Coded.dec q.1) x) ∨
    ∀ x, Real N x → Reads x q.2 → ¬ Closed E (Coded.dec q.1) x}

private theorem decided_real (hE : Real N E) : Real N (decided N E) := by
  have v : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × Finset ℕ) (ρ 1)) := .ofDef (.var 1)
  have hx : STerm N (fun ρ : ℕ → ZFSet.{u} ↦ rd ℕ (ρ 0)) := .ofDef (.var 0)
  have h1 := closed_def hE (.dec v.fst) hx
  exact STerm.real (.setOf (.or (all_real (.imp (reads_sterm hx v.snd) h1))
    (all_real (.imp (reads_sterm hx v.snd) h1.not))))

private theorem decided_dense (hc : Continuous N E) (k : ℕ) (s : ℕ × Finset ℕ) :
    ∃ s', Ext s' s ∧ (k, s') ∈ decided N E := by
  classical
  by_cases h : ∀ x, Real N x → Reads x s → Closed E (Coded.dec k) x
  · exact ⟨s, .refl s, .inl h⟩
  push Not at h
  obtain ⟨x, hx, hxs, h⟩ := h
  unfold Closed at h
  push Not at h
  obtain ⟨j, hj, h⟩ := h
  have h1 : Real N (even x) := (even_sterm (.const hx)).real
  have h2 : Real N (odd x) := (odd_sterm (.const hx)).real
  obtain ⟨m₀, k₀⟩ := hc (Coded.dec k : Idx4).1 j _ h1
  obtain ⟨m₁, k₁⟩ := hc (Coded.dec k : Idx4).2.1 j _ h2
  obtain ⟨m₂, k₂⟩ := hc (Coded.dec k : Idx4).2.2.1 j _ (h1.inter h2)
  obtain ⟨m₃, k₃⟩ := hc (Coded.dec k : Idx4).2.2.2.1 j _
    (STerm.real (.union (.const h1) (.const h2)))
  let m := s.1 + 2 * (m₀ + m₁ + m₂ + m₃) + 1
  refine ⟨(m, (Finset.range m).filter (· ∈ x)), ⟨by dsimp only [m]; omega, fun i hi ↦ ?_⟩,
    .inr fun x' hx' hr h' ↦ h ?_⟩
  · rw [Finset.mem_filter, Finset.mem_range, ← hxs i hi, and_iff_right]
    omega
  have hr' (i : ℕ) (hi : i < m) : i ∈ x' ↔ i ∈ x := by
    rw [hr i hi, Finset.mem_filter, Finset.mem_range, and_iff_right hi]
  have he (l : ℕ) (hl : l < m₀ + m₁ + m₂ + m₃) : l ∈ even x' ↔ l ∈ even x :=
    hr' (2 * l) (by omega)
  have ho (l : ℕ) (hl : l < m₀ + m₁ + m₂ + m₃) : l ∈ odd x' ↔ l ∈ odd x :=
    hr' (2 * l + 1) (by omega)
  have h1' : Real N (even x') := (even_sterm (.const hx')).real
  have h2' : Real N (odd x') := (odd_sterm (.const hx')).real
  have h3 := h' j hj
  unfold Rel at h3 ⊢
  rwa [k₀ _ h1' fun l hl ↦ he l (by omega), k₁ _ h2' fun l hl ↦ ho l (by omega),
    k₂ _ (h1'.inter h2') fun l hl ↦ by
      rw [mem_inter_iff, mem_inter_iff, he l (by omega), ho l (by omega)],
    k₃ _ (STerm.real (.union (.const h1') (.const h2'))) fun l hl ↦ by
      rw [mem_union, mem_union, he l (by omega), ho l (by omega)]] at h3

/-- The numbers which belong to the `i`-th function at all sets extending `s`. -/
private def always (E : Set (ℕ × ℕ × ℕ × Finset ℕ)) (i : ℕ) (s : ℕ × Finset ℕ) : Set ℕ :=
  {j | ∀ y : Finset ℕ, Reads (y : Set ℕ) s → j ∈ value E i y}

/-- The pairs `(j, e)` such that membership of `j` in the `i`-th function is membership of `e` in
the argument, for all sets extending `s`. -/
private def follows (E : Set (ℕ × ℕ × ℕ × Finset ℕ)) (i : ℕ) (s : ℕ × Finset ℕ) : Set (ℕ × ℕ) :=
  {q | s.1 ≤ q.2 ∧ ∀ y : Finset ℕ, Reads (y : Set ℕ) s → (q.1 ∈ value E i y ↔ q.2 ∈ y)}

private theorem follows_eq {i : ℕ} {s : ℕ × Finset ℕ} {j e e' : ℕ} (h : (j, e) ∈ follows E i s)
    (h' : (j, e') ∈ follows E i s) : e = e' := by
  by_contra hne
  obtain ⟨s', h1, -, -, h2, h3⟩ := exists_ext s h.1 h'.1 hne
  have hr : Reads (s'.2 : Set ℕ) s := fun i hi ↦ by rw [Finset.mem_coe, h1.2 i hi]
  exact h3 ((h'.2 _ hr).mp ((h.2 _ hr).mpr h2))

/-- **The value of a continuous function inside the closed set.** -/
private theorem value_eq_pull (hc : Continuous N E) {q : Idx4} {s : ℕ × Finset ℕ} {b b' : Set ℕ}
    (hb : Real N b) (hb' : Real N b') (hs : Reads (merge b b') s)
    (h : ∀ x, Real N x → Reads x s → Closed E q x) {j : ℕ} (hj : q.2.2.2.2 ≤ j) {F : Finset ℕ}
    (hF : Reads b (s.1, F)) :
    j ∈ value E q.1 b ↔ j ∈ pull (always E q.1 (s.1, F)) (follows E q.1 (s.1, F)) b := by
  classical
  -- changes of the two sets
  have hch {X Y : Set ℕ} (hX : IsChange (Iio s.1) b X) (hY : IsChange (Iio s.1) b' Y) :
      (j ∈ value E q.2.2.1 (X ∩ Y) ↔ j ∈ value E q.1 X ∧ j ∈ value E q.2.1 Y) ∧
      (j ∈ value E q.2.2.2.1 (X ∪ Y) ↔ j ∈ value E q.1 X ∨ j ∈ value E q.2.1 Y) := by
    have hsame {Z Z' : Set ℕ} (hZ : IsChange (Iio s.1) Z Z') {n : ℕ} (hn : n < s.1) :
        n ∈ Z' ↔ n ∈ Z := by
      have := fun h ↦ disjoint_left.mp hZ.2 h (mem_Iio.mpr hn)
      rw [mem_symmDiff] at this
      tauto
    have h1 := h (merge X Y) (merge_real (real_of_change hb hX.1) (real_of_change hb' hY.1))
      (fun i hi ↦ by
        rw [← hs i hi]
        refine or_congr (exists_congr fun n ↦ ?_) (exists_congr fun n ↦ ?_)
        · refine and_congr_left fun hn ↦ hsame hX (by omega)
        · refine and_congr_left fun hn ↦ hsame hY (by omega)) j hj
    unfold Rel at h1
    rwa [even_merge, odd_merge] at h1
  -- initial parts and changes
  have hfin (y : Finset ℕ) (hy : Reads (y : Set ℕ) (s.1, F)) (k : ℕ) : ∃ X : Set ℕ × ℕ, k ≤ X.2 ∧
      IsChange (Iio s.1) b X.1 ∧ (∀ n, n < X.2 → (n ∈ X.1 ↔ n ∈ y)) ∧
        (j ∈ value E q.1 y ↔ j ∈ value E q.1 X.1) := by
    obtain ⟨m, hm⟩ := hc q.1 j y (real_finset y)
    let X : Set ℕ := {n | (n < m + k ∧ n ∈ y) ∨ (m + k ≤ n ∧ n ∈ b)}
    have hX (n : ℕ) (hn : n < m + k) : n ∈ X ↔ n ∈ y := by
      simp only [X, mem_ofPred_eq, hn, true_and]
      exact or_iff_left fun h ↦ absurd h.1 (not_le.mpr hn)
    have h1 : IsChange (Iio s.1) b X := by
      constructor
      · refine (finite_Iio (m + k)).subset fun n hn ↦ ?_
        rw [mem_Iio]
        by_contra hnm
        simp only [mem_symmDiff, X, mem_ofPred_eq] at hn
        have : m + k ≤ n := by omega
        tauto
      · rw [disjoint_left]
        intro n hn hns
        have h1 := (hF n hns).trans (hy n hns).symm
        rw [mem_symmDiff] at hn
        by_cases hnm : n < m + k
        · have := hX n hnm
          rw [Finset.mem_coe] at h1
          tauto
        · simp only [X, mem_ofPred_eq] at hn
          have : m + k ≤ n := by omega
          tauto
    refine ⟨(X, m + k), Nat.le_add_left _ _, h1, hX, ?_⟩
    exact (hm X (real_of_change hb h1.1) fun l hl ↦ hX l (by omega)).symm
  -- the value at `b` is the value at a finite set
  have hpart (k : ℕ) : ∃ y : Finset ℕ, Reads (y : Set ℕ) (s.1, F) ∧
      (∀ n, n < k → (n ∈ y ↔ n ∈ b)) ∧ (j ∈ value E q.1 y ↔ j ∈ value E q.1 b) := by
    obtain ⟨m, hm⟩ := hc q.1 j b hb
    have h1 (n : ℕ) (hn : n < s.1 + m + k) :
        n ∈ (Finset.range (s.1 + m + k)).filter (· ∈ b) ↔ n ∈ b := by
      rw [Finset.mem_filter, Finset.mem_range, and_iff_right hn]
    refine ⟨(Finset.range (s.1 + m + k)).filter (· ∈ b), fun n hn ↦ ?_, fun n hn ↦ h1 n (by omega),
      hm _ (real_finset _) fun l hl ↦ h1 l (by omega)⟩
    have hn : n < s.1 := hn
    rw [Finset.mem_coe, h1 n (by omega)]
    exact hF n hn
  constructor
  · intro hjb
    rcases const_or_eval (E := univ) (D := Iio s.1) (X := b) (W := b')
      (a := fun X ↦ j ∈ value E q.1 X) (b := fun X ↦ j ∈ value E q.2.1 X)
      (fun X₁ X₂ W₁ W₂ h1 h2 h3 h4 he ↦ by
        rw [inter_univ, inter_univ] at he
        rw [← (hch h1 h3).1, ← (hch h2 h4).1, he])
      (fun X₁ X₂ W₁ W₂ h1 h2 h3 h4 he ↦ by
        rw [inter_univ, inter_univ] at he
        rw [← (hch h1 h3).2, ← (hch h2 h4).2, he]) with h1 | ⟨e, -, heD, h1⟩
    · refine .inl fun y hy ↦ ?_
      obtain ⟨X, -, h2, -, h3⟩ := hfin y hy 0
      exact h3.mpr ((h1 _ h2).mpr hjb)
    · refine .inr ⟨e, (h1 b (.refl _ _)).mp hjb, not_lt.mp heD, fun y hy ↦ ?_⟩
      obtain ⟨X, h4, h2, h5, h3⟩ := hfin y hy (e + 1)
      exact h3.trans ((h1 _ h2).trans (h5 e h4))
  · rintro (h1 | ⟨e, he, -, h1⟩)
    · obtain ⟨y, hy, -, h2⟩ := hpart 0
      exact h2.mp (h1 y hy)
    · obtain ⟨y, hy, h3, h2⟩ := hpart (e + 1)
      exact h2.mp ((h1 y hy).mpr ((h3 e (Nat.lt_succ_self e)).mpr he))

variable {Φ : Set ℕ → Set ℕ}

/-- **Automorphisms covered by continuous functions are locally induced.** -/
theorem exists_inducedOn_of_continuous (hΦ : PartialAut Φ {A | Real N A})
    (hm : ∀ A, Real N A → Real N (Φ A))
    (hdef : ∀ T : (ℕ → ZFSet.{u}) → Set ℕ, STerm N T → STerm N (fun ρ ↦ Φ (T ρ)))
    {a : Set ℕ} (ha : Real N a) (hai : a.Infinite) (hE : Real N E) (hc : Continuous N E)
    (hcov : ∀ b, Real N b → ∃ i, value E i b =* Φ (b ∩ a)) :
    ∃ B ⊆ a, Real N B ∧ B.Infinite ∧ ∃ g, Real N g ∧ InducedOn N Φ B g := by
  classical
  have w (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  obtain ⟨Z, g, hZ, hg, hZi, hZa, hgZ, hcube⟩ := exists_cube (I := {k | ∃ n ∈ a, k = 2 * n})
    (STerm.real (.setOf (ex_coded (.and (Term.mem (w 0) (.const ha))
      (Term.eq (w 1) (.mul (.const 2) (w 0)))))))
    (infinite_of_forall_exists_le fun m ↦ let ⟨n, hn, h⟩ := hai.exists_gt m
      ⟨2 * n, ⟨n, hn, rfl⟩, by omega⟩) (decided_real hE) (decided_dense hc)
  have hBN : Real N (even Z) := (even_sterm (.const hZ)).real
  have hBa : even Z ⊆ a := fun n hn ↦ by
    obtain ⟨k, hk, h⟩ := hZa hn
    obtain rfl : n = k := by omega
    exact hk
  have hBi : (even Z).Infinite := infinite_of_forall_exists_le fun m ↦ by
    obtain ⟨k, hk, h⟩ := hZi.exists_gt (2 * m)
    obtain ⟨n, -, rfl⟩ := hZa hk
    exact ⟨n, hk, by omega⟩
  let g₀ := even g
  have hg₀ : Real N g₀ := (even_sterm (.const hg)).real
  let ix (n : ℕ) : ℕ × ℕ × Finset ℕ := Coded.dec n
  let V : Set (ℕ × ℕ) :=
    {p | p.2 ∈ pull (always E (ix p.1).1 (ix p.1).2) (follows E (ix p.1).1 (ix p.1).2) g₀}
  let H : Set (ℕ × ℕ × ℕ) := {p | p.2 ∈ follows E (ix p.1).1 (ix p.1).2}
  have hal {i j : (ℕ → ZFSet.{u}) → ℕ} {s : (ℕ → ZFSet.{u}) → ℕ × Finset ℕ} (hi : Term N i)
      (hs : Term N s) (hj : Term N j) : DefinablePred N (fun ρ ↦ j ρ ∈ always E (i ρ) (s ρ)) := by
    have y' : STerm N (fun ρ : ℕ → ZFSet.{u} ↦ (de (Finset ℕ) (ρ 0) : Set ℕ)) :=
      .setOf (Term.finMem (w 0) (.ofDef (.var 1)))
    exact all_coded (.imp (reads_sterm y' hs.shift) (Term.mem hj.shift
      (value_sterm hE hi.shift y')))
  have hfo {i j e : (ℕ → ZFSet.{u}) → ℕ} {s : (ℕ → ZFSet.{u}) → ℕ × Finset ℕ} (hi : Term N i)
      (hs : Term N s) (hj : Term N j) (he : Term N e) :
      DefinablePred N (fun ρ ↦ (j ρ, e ρ) ∈ follows E (i ρ) (s ρ)) := by
    have y : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (Finset ℕ) (ρ 0)) := .ofDef (.var 0)
    have y' : STerm N (fun ρ : ℕ → ZFSet.{u} ↦ (de (Finset ℕ) (ρ 0) : Set ℕ)) :=
      .setOf (Term.finMem (w 0) (.ofDef (.var 1)))
    exact .and (Term.le hs.fst he) (all_coded (.imp (reads_sterm y' hs.shift)
      (.iff (Term.mem hj.shift (value_sterm hE hi.shift y')) (Term.finMem he.shift y))))
  have hV : Real N V := by
    have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ k)) := .ofDef (.var k)
    have hx (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ ix (de (ℕ × ℕ) (ρ k)).1) := .dec (v k).fst
    exact STerm.real (.setOf (.or (hal (hx 0).fst (hx 0).snd (v 0).snd)
      (ex_coded (.and (Term.mem (w 0) (.const hg₀))
        (hfo (hx 1).fst (hx 1).snd (v 1).snd (w 0))))))
  have hH : Real N H := by
    have v : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    have hx : Term N (fun ρ : ℕ → ZFSet.{u} ↦ ix (de (ℕ × ℕ × ℕ) (ρ 0)).1) := .dec v.fst
    exact STerm.real (.setOf (hfo hx.fst hx.snd v.snd.fst v.snd.snd))
  obtain ⟨B', h1, h2⟩ := exists_inducedOn_of_cover hΦ hm hdef hBN hBi hV hH
    (fun n j l l' h h' ↦ follows_eq h h') fun d hd hdN ↦ by
      let b := g₀ ∪ d
      let b' := odd g
      have hb : Real N b := STerm.real (.union (.const hg₀) (.const hdN))
      have hb' : Real N b' := (odd_sterm (.const hg)).real
      obtain ⟨i₀, k₀⟩ := hcov b hb
      obtain ⟨i₁, k₁⟩ := hcov b' hb'
      obtain ⟨i₂, k₂⟩ := hcov _ (hb.inter hb')
      obtain ⟨i₃, k₃⟩ := hcov (b ∪ b') (STerm.real (.union (.const hb) (.const hb')))
      have k₄ := hΦ.inter _ (hb.inter ha) _ (hb'.inter ha)
      have k₅ := hΦ.union _ (hb.inter ha) _ (hb'.inter ha)
      rw [← inter_inter_distrib_right] at k₄
      rw [← union_inter_distrib_right] at k₅
      rw [almostEq_iff_eventually] at k₀ k₁ k₂ k₃ k₄ k₅
      obtain ⟨m, hm'⟩ := eventually_atTop.mp (k₀.and (k₁.and (k₂.and (k₃.and (k₄.and k₅)))))
      let q : Idx4 := (i₀, i₁, i₂, i₃, m)
      have hx : g ∪ {k | ∃ n ∈ d, k = 2 * n} = merge b b' := by
        ext k
        obtain ⟨n, rfl | rfl⟩ : ∃ n, k = 2 * n ∨ k = 2 * n + 1 := ⟨k / 2, by omega⟩
        · constructor
          · rintro (h | ⟨l, hl, h⟩)
            exacts [.inl ⟨n, .inl h, rfl⟩, .inl ⟨l, .inr hl, h⟩]
          · rintro (⟨l, hl | hl, h⟩ | ⟨l, hl, h⟩)
            · obtain rfl : n = l := by omega
              exact .inl hl
            · exact .inr ⟨l, hl, h⟩
            · omega
        · constructor
          · rintro (h | ⟨l, hl, h⟩)
            · exact .inr ⟨n, h, rfl⟩
            · omega
          · rintro (⟨l, hl, h⟩ | ⟨l, hl, h⟩)
            · omega
            · obtain rfl : n = l := by omega
              exact .inl hl
      obtain ⟨s, hs, hr⟩ := hcube (Coded.enc q) {k | ∃ n ∈ d, k = 2 * n} (by
        rintro _ ⟨n, hn, rfl⟩
        exact hd hn)
      rw [hx] at hr
      have hs' : ∀ x, Real N x → Reads x s → Closed E q x := by
        rcases hs with hs | hs
        · dsimp only at hs
          rwa [Coded.dec_enc] at hs
        · dsimp only at hs
          rw [Coded.dec_enc] at hs
          refine (hs _ (merge_real hb hb') hr fun j hj ↦ ?_).elim
          obtain ⟨j₀, j₁, j₂, j₃, j₄, j₅⟩ := hm' j hj
          unfold Rel
          rw [even_merge, odd_merge]
          dsimp only [q]
          rw [j₂, j₃, j₄, j₅, j₀, j₁]
          exact ⟨Iff.rfl, Iff.rfl⟩
      let F := (Finset.range s.1).filter (· ∈ b)
      have hF : Reads b (s.1, F) := fun n hn ↦ by
        rw [Finset.mem_filter, Finset.mem_range, and_iff_right hn]
      refine ⟨Coded.enc ((i₀, s.1, F) : ℕ × ℕ × Finset ℕ), ?_⟩
      have h3 := almostEq_iff_eventually.mp (hΦ.inter _ (hb.inter ha) _ hBN)
      have h4 : b ∩ a ∩ even Z = d := by
        ext n
        have a1 : n ∈ g₀ → n ∉ even Z := fun h h' ↦ disjoint_left.mp hgZ h h'
        have a2 := @hd n
        have a3 := @hBa n
        simp only [b, mem_inter_iff, mem_union]
        tauto
      rw [h4] at h3
      unfold GivenBy
      filter_upwards [h3, eventually_ge_atTop m] with j h3 hj hjB
      rw [h3, mem_inter_iff, and_iff_left hjB, ← (hm' j hj).1,
        value_eq_pull (q := q) hc hb hb' hr hs' hj hF]
      simp only [V, H, ix, pull, mem_ofPred_eq, Coded.dec_enc, b, mem_union, q]
      constructor
      · rintro (h | ⟨l, hl | hl, h⟩)
        exacts [.inl (.inl h), .inl (.inr ⟨l, hl, h⟩), .inr ⟨l, hl, h⟩]
      · rintro ((h | ⟨l, hl, h⟩) | ⟨l, hl, h⟩)
        exacts [.inl h, .inr ⟨l, .inl hl, h⟩, .inr ⟨l, .inr hl, h⟩]
  exact ⟨B', h1.trans hBa, h2⟩

end TopologyByExample.Forcing.TrivialInPowerRows
