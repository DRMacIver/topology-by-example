/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Arithmetic.Choice
public import TopologyByExample.Forcing.MeasuredTrees.ArithSection
public import TopologyByExample.Forcing.PartitionTight.Pieces
import TopologyByExample.Forcing.StringMeasure.Weight

/-!
# Arithmetic fusion for a countable family of masses

Number the conditions of a countable elementary submodel. Given a sequence of dense
sets in this family, freeze one more level at each stage, keeping the total increase
of the gap sums summable. At a sufficiently high level each cone is below a member
of the prescribed dense set, taken from a bounded initial part of the numbering.

The construction allows extra state and extra requirements on each step. This lets
the same fusion handle both finite meetings and preservation of a random point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.MeasuredTrees

open Set Forcing.PartitionTight Forcing.RandomGuess

variable {𝒩 : Set (Set ℕ)} {α : Type} [Primcodable α] {A : ℕ → Str → ℝ}
  {p q : Str → ℝ} {n : ℕ} {D : ℕ → ℕ → Prop}

section Arithmetic

variable (h : ArithClosed 𝒩)

include h

/-- Positivity is an arithmetic predicate. -/
theorem ArR.pos {f : α → ℝ} (hf : ArR 𝒩 f) : Ar 𝒩 fun a ↦ 0 < f a :=
  ArR.lt h (ArR.nought h) hf

/-- A dyadic sequence of errors. -/
theorem ArR.halves : ArR 𝒩 fun i : ℕ ↦ (2 : ℝ)⁻¹ ^ i := by
  refine ((ArR.rat h).comp h (f := fun i : ℕ ↦ (1, 2 ^ i - 1))
    (by arith h [primrec_two_pow])).congr fun i ↦ ?_
  simp [MeasuredTrees.rat, Nat.cast_sub (Nat.one_le_two_pow (n := i)), inv_pow]

/-- Gap sums of a sequence of masses. -/
theorem ArR.gaps (ha : ArR 𝒩 fun p : ℕ × Str ↦ A p.1 p.2) :
    ArR 𝒩 fun p : ℕ × ℕ ↦ MeasuredTrees.sumAt (MeasuredTrees.gap (A p.1)) [] p.2 := by
  have h1 : ArR 𝒩 fun p : ℕ × Str ↦ MeasuredTrees.gap (A p.1) p.2 :=
    ArR.absSub h (ha.comp h (f := fun p : ℕ × Str ↦ (p.1, p.2 ++ [true])) (by arith h))
      (ha.comp h (f := fun p : ℕ × Str ↦ (p.1, p.2 ++ [false])) (by arith h))
  exact (ArR.sumAt h (f := fun i ↦ MeasuredTrees.gap (A i)) h1).comp h
    (f := fun p : ℕ × ℕ ↦ (p.1, [], p.2)) (by arith h)

/-- Selecting from an arithmetic family along an arithmetic function. -/
theorem ArR.select {f : α → ℕ} (hf : Ar 𝒩 fun p : α × ℕ ↦ f p.1 = p.2)
    (ha : ArR 𝒩 fun p : ℕ × Str ↦ A p.1 p.2) :
    ArR 𝒩 fun p : α × Str ↦ A (f p.1) p.2 := by
  refine ⟨fun p ↦ ha.nonneg (f p.1, p.2), Ar.of_iff (R := fun p : (α × Str) × ℕ × ℕ ↦
    ∃ i, f p.1.1 = i ∧ LeR (fun q : ℕ × Str ↦ A q.1 q.2) ((i, p.1.2), p.2)) ?_
      fun p ↦ by simp [LeR]⟩
  obtain ⟨R, hR, h1⟩ : ∃ R, Ar 𝒩 R ∧ ∀ a i, f a = i ↔ R (a, i) :=
    ⟨_, hf, fun _ _ ↦ Iff.rfl⟩
  simp only [h1]
  arith h [hR, ha.ar]

end Arithmetic

/-- All sufficiently high cones refine members of a fixed finite part of a dense set. -/
@[expose] def Front (A : ℕ → Str → ℝ) (D : ℕ → Prop) (q : Str → ℝ) : Prop :=
  ∃ b L : ℕ, ∀ t : Str, L ≤ t.length → 0 < q t → ∃ j ≤ b, D j ∧
    ∀ s : Str, t <+: s → 0 < q s → 0 < A j s

theorem Front.mono {E : ℕ → Prop} (hp : Front A E p) (h : supp q ⊆ supp p) : Front A E q := by
  obtain ⟨b, L, hf⟩ := hp
  refine ⟨b, L, fun t ht hq ↦ ?_⟩
  obtain ⟨j, hj, hE, hu⟩ := hf t ht (h hq)
  exact ⟨j, hj, hE, fun s hs hqs ↦ hu s hs (h hqs)⟩

/-- A fusion step with the finite front and quantitative requirements. -/
@[expose] def Advance (A : ℕ → Str → ℝ) (D : ℕ → ℕ → Prop) (n : ℕ) (p q : Str → ℝ) : Prop :=
  supp q ⊆ supp p ∧ (∀ t : Str, t.length ≤ n → q t = p t) ∧
  (∀ k, sumAt (gap q) [] k ≤ sumAt (gap p) [] k + 2⁻¹ ^ n) ∧ Front A (D n) q

/-- At a finite front, extra requirements may depend on the old mass on each cone. -/
theorem Family.advance {E : Set (Str → ℝ)} (hf : Family E) (hp : p ∈ E)
    {R : (Str → ℝ) → (Str → ℝ) → Prop}
    (hs : ∀ m ∈ E, 0 < m [] → ∃ j, D n j ∧ A j ∈ E ∧ R m (A j) ∧
      0 < A j [] ∧ supp (A j) ⊆ supp m) :
    ∃ q ∈ E, Advance A D n p q ∧ ∃ Y : Set Str, Y.Finite ∧
      (∀ w ∈ Y, Piece E R p q w) ∧ (∀ w ∈ Y, ∀ w' ∈ Y, w <+: w' → w = w') ∧
      ∃ L, ∀ t : Str, L ≤ t.length → 0 < q t → ∃ w ∈ Y, w <+: t := by
  classical
  obtain ⟨q, hq, hqp, h1, h2, Y, hY, h3, h4, L, h5⟩ := hf.exists_step
    (R := fun m r ↦ R m r ∧ ∃ j, D n j ∧ r = A j) (fun m hm hm0 ↦ by
      obtain ⟨j, hj, ha, h, h0, hu⟩ := hs m hm hm0
      exact ⟨_, ha, ⟨h, j, hj, rfl⟩, h0, hu⟩) hp n (by positivity : 0 < (2 : ℝ)⁻¹ ^ n)
  refine ⟨q, hq, ⟨hqp, h1, h2, ?_⟩, Y, hY, fun w hw ↦ ?_, h4, L, h5⟩
  · have h6 (w : Y) : ∃ j, D n j ∧ ∀ s, w.val <+: s → 0 < q s → 0 < A j s := by
      obtain ⟨hw, a, -, ⟨-, j, hj, rfl⟩, -, ha, h⟩ := h3 w.val w.prop
      refine ⟨j, hj, fun s hs hq ↦ ?_⟩
      rw [h s hs] at hq
      exact pos_of_mul_pos_right hq (div_pos hw ha).le
    choose j hj he using h6
    have : Finite Y := hY
    obtain ⟨b, hb⟩ := (Set.finite_range j).bddAbove
    refine ⟨b, L, fun t ht hq ↦ ?_⟩
    obtain ⟨w, hw, hwt⟩ := h5 t ht hq
    let u : Y := ⟨w, hw⟩
    exact ⟨j u, hb ⟨u, rfl⟩, hj u, fun s hs ↦ he u s (hwt.trans hs)⟩
  · obtain ⟨hw, a, ha, ⟨h, -⟩, h1, h2, h3⟩ := h3 w hw
    exact ⟨hw, a, ha, h, h1, h2, h3⟩

variable (h : ArithClosed 𝒩) (ha : ArR 𝒩 fun p : ℕ × Str ↦ A p.1 p.2)
  (hd : Ar 𝒩 fun p : ℕ × ℕ ↦ D p.1 p.2)

include h ha hd

/-- Arithmetic description of the transition in terms of the numbering. -/
theorem ar_advance :
    Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ Advance A D p.1 (A p.2.1) (A p.2.2) := by
  obtain ⟨P, hP, e⟩ : ∃ P : ℕ × Str → Prop, Ar 𝒩 P ∧ ∀ i t, 0 < A i t ↔ P (i, t) :=
    ⟨_, ha.pos h, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨Z, hZ, e'⟩ : ∃ Z : ℕ × ℕ → Prop, Ar 𝒩 Z ∧ ∀ i j, D i j ↔ Z (i, j) :=
    ⟨_, hd, fun _ _ ↦ Iff.rfl⟩
  unfold Advance Front
  refine Ar.and h ?_ (Ar.and h ?_ (Ar.and h ?_ ?_))
  · simp only [supp, Set.subset_def, Set.mem_ofPred_eq, e]
    arith h [hP]
  · have he {x y : ℝ} : x = y ↔ x ≤ y ∧ y ≤ x := le_antisymm_iff
    simp only [he]
    have a := ha.comp h (f := fun p : (ℕ × ℕ × ℕ) × Str ↦ (p.1.2.2, p.2)) (by arith h)
    have b := ha.comp h (f := fun p : (ℕ × ℕ × ℕ) × Str ↦ (p.1.2.1, p.2)) (by arith h)
    exact Ar.all h (P := fun (p : ℕ × ℕ × ℕ) (t : Str) ↦ t.length ≤ p.1 →
      A p.2.2 t ≤ A p.2.1 t ∧ A p.2.1 t ≤ A p.2.2 t)
      (Ar.imp h (by arith h) (Ar.and h (ArR.le h a b) (ArR.le h b a)))
  · have h1 := ArR.gaps h ha
    refine Ar.all h (P := fun (p : ℕ × ℕ × ℕ) k ↦ sumAt (gap (A p.2.2)) [] k ≤
      sumAt (gap (A p.2.1)) [] k + 2⁻¹ ^ p.1) (ArR.le h
        (h1.comp h (f := fun p : (ℕ × ℕ × ℕ) × ℕ ↦ (p.1.2.2, p.2)) (by arith h))
        (ArR.add h (h1.comp h (f := fun p : (ℕ × ℕ × ℕ) × ℕ ↦ (p.1.2.1, p.2)) (by arith h))
          ((ArR.halves h).comp h (f := fun p : (ℕ × ℕ × ℕ) × ℕ ↦ p.1.1) (by arith h))))
  · simp only [e, e']
    arith h [hP, hZ]

/-- **Fusion with a side condition.** The state may include any auxiliary data with
primitive recursive codes. Only the transition needs to be arithmetic, and its
totality only needs to hold on states reachable from the starting state. -/
theorem exists_fusion (hf : ∀ i, NearlyFair (A i))
    {R : ℕ → (ℕ × α) → (ℕ × α) → Prop}
    (hR : Ar 𝒩 fun p : ℕ × (ℕ × α) × ℕ × α ↦ R p.1 p.2.1 p.2.2)
    {J : ℕ → (ℕ × α) → Prop} {u : ℕ × α} (hu : J 0 u)
    (hs : ∀ n v, J n v → ∃ w : ℕ × α, Advance A D n (A v.1) (A w.1) ∧ R n v w)
    (hj : ∀ n v w, J n v → Advance A D n (A v.1) (A w.1) → R n v w → J (n + 1) w) :
    ∃ q ∈ masses 𝒩, supp q ⊆ supp (A u.1) ∧ q [] = A u.1 [] ∧ (∀ n, Front A (D n) q) ∧
      ∃ f : ℕ → ℕ × α, (Ar 𝒩 fun p : ℕ × ℕ × α ↦ f p.1 = p.2) ∧
        f 0 = u ∧ ∀ n, J n (f n) ∧ R n (f n) (f (n + 1)) ∧ supp q ⊆ supp (A (f n).1) ∧
          ∀ t : Str, t.length ≤ n → q t = A (f n).1 t := by
  let T (n : ℕ) (v w : ℕ × α) := Advance A D n (A v.1) (A w.1) ∧ R n v w
  have ht : Ar 𝒩 fun p : ℕ × (ℕ × α) × ℕ × α ↦ T p.1 p.2.1 p.2.2 :=
    Ar.and h ((ar_advance h ha hd).comp h
      (f := fun p : ℕ × (ℕ × α) × ℕ × α ↦ (p.1, p.2.1.1, p.2.2.1)) (by arith h)) hR
  obtain ⟨Y, hy, ey⟩ : ∃ Y : ℕ × (ℕ × α) × ℕ × α → Prop, Ar 𝒩 Y ∧
      ∀ n v w, T n v w ↔ Y (n, v, w) := ⟨_, ht, fun _ _ _ ↦ Iff.rfl⟩
  obtain ⟨f, h0, h1, hfa⟩ := exists_rec h (R := fun n v w ↦ (∃ w', T n v w') → T n v w)
    (by simp only [ey]; arith h [hy]) (fun n v ↦ by
      by_cases hh : ∃ w, T n v w
      · exact ⟨_, fun _ ↦ hh.choose_spec⟩
      exact ⟨v, fun hh' ↦ (hh hh').elim⟩) u
  have h2 (n) : J n (f n) := by
    induction n with
    | zero => rwa [h0]
    | succ n ih =>
      have hn := h1 n (hs n _ ih)
      exact hj n _ _ ih hn.1 hn.2
  have hn (n) := h1 n (hs n _ (h2 n))
  let B (n) := A (f n).1
  obtain ⟨q, hq, he⟩ := NearlyFair.of_fusion (q := B) (fun _ ↦ hf _) (fun n ↦ (hn n).1.2.1)
    (summable_geometric_of_lt_one (by positivity) (by norm_num : (2 : ℝ)⁻¹ < 1))
    (fun n ↦ (hn n).1.2.2.1)
  have hsub (n) : supp q ⊆ supp (B n) := by
    have hanti : Antitone fun i ↦ supp (B i) := antitone_nat_of_succ_le fun i ↦ (hn i).1.1
    intro t ht
    refine hanti (show n ≤ max n t.length from le_max_left _ _) ?_
    change 0 < B _ t
    rw [← he _ _ (le_max_right n t.length)]
    exact ht
  have har : Ar 𝒩 fun p : ℕ × ℕ ↦ (f p.1).1 = p.2 := by
    obtain ⟨P, hp, ep⟩ : ∃ P : ℕ × ℕ × α → Prop, Ar 𝒩 P ∧ ∀ i j, f i = j ↔ P (i, j) :=
      ⟨_, hfa, fun _ _ ↦ Iff.rfl⟩
    refine Ar.of_iff (R := fun p : ℕ × ℕ ↦ ∃ a : α, P (p.1, p.2, a))
      (by arith h [hp]) fun p ↦ ?_
    simp only [← ep]
    exact ⟨fun ⟨_, e⟩ ↦ congrArg Prod.fst e, fun e ↦ ⟨(f p.1).2, by rw [← e]⟩⟩
  have hb := ArR.select h (f := fun i ↦ (f i).1) har ha
  refine ⟨q, ⟨hq, (hb.comp h (f := fun t : Str ↦ (t.length, t)) (by arith h)).congr
    (fun t ↦ he _ _ le_rfl)⟩, by rw [← h0]; exact hsub 0, ?_,
    fun n ↦ (hn n).1.2.2.2.mono (hsub (n + 1)), f, hfa, h0,
    fun n ↦ ⟨h2 n, (hn n).2, hsub n, he n⟩⟩
  simpa only [B, h0] using he 0 [] le_rfl

end TopologyByExample.MeasuredTrees
