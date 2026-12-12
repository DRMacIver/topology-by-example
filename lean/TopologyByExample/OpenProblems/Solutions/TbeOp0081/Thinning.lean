/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0081.Coordinates

/-!
# Simultaneously avoiding double rational entries

Enumerate continuum many tests and continuum many sets to be met. At a stage, select one
point in the given set while preserving all earlier tests. Then select a translation for
the new test which keeps every entry of every tuple selected so far irrational. Substituting
the same point into several slots is allowed. The cardinal estimates only require that
a union of strictly fewer than continuum many countable sets has size below the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.TierS.Op0081

variable {Y J : Type} {k : ℕ}

/-- Complete all the unfilled slots with the same point. -/
def fill (u : Fin k → Option Y) (x : Y) (i : Fin k) := (u i).elim x id

/-- The projection of a fiber is countable whenever the same variable
occupies all the unfilled slots and two distinct row values are prescribed. -/
def PairFibers (p : Y → ℝ) (R : (Fin k → Y) → J → ℝ) : Prop :=
  ∀ u : Fin k → Option Y, (∃ i, u i = none) → ∀ a b : J, a ≠ b →
    ∀ s t : ℝ, (p '' {x | R (fill u x) a = s ∧ R (fill u x) b = t}).Countable

/-- Translate all rows by the same amount. -/
def shift (v : J → ℝ) (b : ℝ) (j : J) := v j + b

/-- For fixed earlier entries and a fixed shift, only countably many projected
values of a new point can cause two distinct rows to be rational. -/
theorem PairFibers.countable_exceptions [Countable J] {R : (Fin k → Y) → J → ℝ}
    (p : Y → ℝ) (h : PairFibers p R) (u : Fin k → Option Y) (hu : ∃ i, u i = none) (b : ℝ) :
    (p '' {x | ¬ Sparse (shift (R (fill u x)) b)}).Countable := by
  let F (a : {p : J × J // p.1 ≠ p.2}) (r : ℚ × ℚ) :=
    p '' {x | R (fill u x) a.val.1 = r.1 - b ∧ R (fill u x) a.val.2 = r.2 - b}
  have hc (a) (r) : (F a r).Countable := h u hu _ _ a.prop _ _
  refine (countable_iUnion fun p ↦ countable_iUnion (hc p)).mono ?_
  rintro _ ⟨x, hx, rfl⟩
  by_contra hn
  exact hx fun i j a d hi hj ↦ by_contra fun hij ↦ hn (mem_iUnion₂.mpr
    ⟨⟨(i, j), hij⟩, (a, d), x, ⟨eq_sub_of_add_eq hi, eq_sub_of_add_eq hj⟩, rfl⟩)

private theorem small_union {A : Type} (F : A → Set Y) {κ : Cardinal}
    (hk : ℵ₀ ≤ κ) (ha : #A ≤ κ) (hf : ∀ a, #(F a) ≤ κ) : #(⋃ a, F a) ≤ κ :=
  (mk_iUnion_le _).trans (mul_le_of_le hk ha (ciSup_le' hf))

private theorem small_tuples {A : Type} {κ : Cardinal} (hk : ℵ₀ ≤ κ) (ha : #A ≤ κ) (m : ℕ) :
    #(Fin m → A) ≤ κ := by
  rw [mk_arrow, lift_id, lift_id, mk_fin, power_natCast]
  exact (pow_le_pow_left' ha m).trans (power_nat_le hk)

/-- Stages of a recursion of length continuum. -/
abbrev Stage := (continuum.{0}).ord.ToType

private theorem small_past (j : Stage) : #(Iio j) < 𝔠 := by
  have ht : #Stage = 𝔠 := mk_ord_toType _
  simpa only [ht] using mk_Iio_lt j (by rw [ht, Ordinal.type_toType])

private theorem pick_translation [Countable J] (R : (Fin k → Y) → J → ℝ)
    (A : Set Y) (ha : #A < 𝔠) :
    ∃ b : ℝ, ∀ x : Fin k → Y, (∀ i, x i ∈ A) → Sparse (shift (R x) b) := by
  let f (u : (Fin k → A) × J × ℚ) : ℝ := u.2.2 - R (fun i ↦ (u.1 i).val) u.2.1
  have hc : #(range f) < 𝔠 := by
    refine mk_range_le.trans_lt ?_
    rw [mk_prod, lift_id, lift_id]
    exact mul_lt_of_lt aleph0_le_continuum
      ((small_tuples (κ := max ℵ₀ #A) (le_max_left _ _) (le_max_right _ _) k).trans_lt
        (max_lt aleph0_lt_continuum ha))
      (mk_le_aleph0.trans_lt aleph0_lt_continuum)
  have hn : range f ≠ Set.univ := fun h ↦ hc.ne (by rw [h, mk_univ, mk_real])
  obtain ⟨b, hb⟩ := (ne_univ_iff_exists_notMem _).mp hn
  refine ⟨b, fun x hx i _ q _ hi _ ↦ (hb ?_).elim⟩
  exact ⟨(fun j ↦ ⟨x j, hx j⟩, i, q), (eq_sub_of_add_eq' hi).symm⟩

variable {k' : Stage → ℕ} {J' : Stage → Type} [∀ i, Countable (J' i)]
  (R : ∀ i, (Fin (k' i) → Y) → J' i → ℝ)

/-- The choices made at one stage, relative to the preceding values. -/
private def Good (B : Stage → Set Y) (i : Stage) (past : Iio i → Y × ℝ) (z : Y × ℝ) : Prop :=
  z.1 ∈ B i ∧
  (∀ j : Iio i, ∀ u : Fin (k' j) → Option (Iio i), (∃ a, u a = none) →
    Sparse (shift (R j (fill (fun a ↦ (u a).map fun t ↦ (past t).1) z.1)) (past j).2)) ∧
  ∀ x : Fin (k' i) → Y, (∀ a, x a ∈ insert z.1 (range fun t ↦ (past t).1)) →
    Sparse (shift (R i x) z.2)

private theorem step (p : Y → ℝ) (B : Stage → Set Y) (hb : ∀ i, 𝔠 ≤ #(p '' B i))
    (hr : ∀ i, PairFibers p (R i)) (i : Stage) (past : Iio i → Y × ℝ) :
    ∃ z : Y × ℝ, Good R B i past z := by
  let U (j : Iio i) := {u : Fin (k' j) → Option (Iio i) // ∃ a, u a = none}
  let bad (j : Iio i) (u : U j) := p '' {x : Y |
    ¬ Sparse (shift (R j (fill (fun a ↦ (u.val a).map fun t ↦ (past t).1) x)) (past j).2)}
  have hc (j) (u) : (bad j u).Countable := by
    apply (hr _).countable_exceptions
    obtain ⟨a, ha⟩ := u.prop
    exact ⟨a, by simp [ha]⟩
  let κ := max ℵ₀ #(Option (Iio i))
  have hκ : ℵ₀ ≤ κ := le_max_left _ _
  have hlt : κ < 𝔠 := max_lt aleph0_lt_continuum (by
    rw [mk_option]
    exact add_lt_of_lt aleph0_le_continuum (small_past i) (by simpa using nat_lt_continuum 1))
  have hbnd : #(⋃ j, ⋃ u, bad j u) ≤ κ := by
    apply small_union _ hκ
    · exact (mk_le_of_injective (Option.some_injective _)).trans (le_max_right _ _)
    intro j
    exact small_union _ hκ ((mk_subtype_le _).trans (small_tuples hκ (le_max_right _ _) _))
      fun u ↦ (hc j u).le_aleph0.trans hκ
  have hn : ¬ p '' B i ⊆ ⋃ j, ⋃ u, bad j u :=
    fun hs ↦ hlt.not_ge ((hb i).trans ((mk_le_mk_of_subset hs).trans hbnd))
  obtain ⟨_, ⟨x, hx, rfl⟩, hx'⟩ := not_subset.mp hn
  have hA : #(insert x (range fun t ↦ (past t).1) : Set Y) < 𝔠 := mk_insert_le.trans_lt
    (add_lt_of_lt aleph0_le_continuum (mk_range_le.trans_lt (small_past i))
      (by simpa using nat_lt_continuum 1))
  obtain ⟨b, hb'⟩ := pick_translation (R i) _ hA
  exact ⟨(x, b), hx, fun j u hu ↦ by_contra fun he ↦
    hx' (mem_iUnion₂.mpr ⟨j, ⟨u, hu⟩, x, he, rfl⟩), hb'⟩

/-- The simultaneous selection lemma. Choose a set meeting every listed large set.
For every listed test, one translation avoids double rational entries on all remaining
tuples, including tuples with repetitions. -/
theorem simultaneous_selection (p : Y → ℝ) (B : Stage → Set Y) (hb : ∀ i, 𝔠 ≤ #(p '' B i))
    (hr : ∀ i, PairFibers p (R i)) :
    ∃ S : Set Y, (∀ i, (S ∩ B i).Nonempty) ∧
      ∀ i, ∃ b : ℝ, ∀ x : Fin (k' i) → Y, (∀ a, x a ∈ S) → Sparse (shift (R i x) b) := by
  choose next hn using step R p B hb hr
  let f (i : Stage) (past : ∀ j : Stage, j < i → Y × ℝ) :=
    next i (fun j ↦ past j.val j.prop)
  let z := wellFounded_lt.fix (C := fun _ ↦ Y × ℝ) f
  have hz (i : Stage) : Good R B i (fun j ↦ z j.val) (z i) := by
    have : z i = next i (fun j ↦ z j.val) := WellFounded.fix_eq _ _ _
    rw [this]
    exact hn i _
  refine ⟨range (fun i ↦ (z i).1), fun i ↦ ⟨_, mem_range_self i, (hz i).1⟩,
    fun j ↦ ⟨(z j).2, fun x hx ↦ ?_⟩⟩
  choose t ht using hx
  by_cases h : ∀ a, t a ≤ j
  · refine (hz j).2.2 x fun a ↦ ?_
    rw [← ht a]
    rcases (h a).eq_or_lt with he | hl
    · exact Or.inl (congrArg (fun i ↦ (z i).1) he)
    · exact Or.inr ⟨⟨t a, hl⟩, rfl⟩
  push Not at h
  obtain ⟨a, ha⟩ := h
  obtain ⟨m, _, hmax⟩ := Finset.exists_max_image Finset.univ t ⟨a, Finset.mem_univ a⟩
  let u (i : Fin (k' j)) : Option (Iio (t m)) := if h : t i < t m then some ⟨t i, h⟩ else none
  have heq : fill (fun i ↦ (u i).map fun q ↦ (z q.val).1) (z (t m)).1 = x := by
    funext i
    by_cases hi : t i < t m
    · simpa [fill, u, hi] using ht i
    · have hti := (hmax i (Finset.mem_univ i)).eq_or_lt.resolve_right hi
      simp [fill, u, hti, ← ht i]
  rw [← heq]
  exact (hz (t m)).2.1 ⟨j, ha.trans_le (hmax a (Finset.mem_univ _))⟩ u
    ⟨m, by simp [u]⟩

/-- There are only continuum many Borel sets in a second-countable space. -/
theorem borel_bound (A : Type) [TopologicalSpace A] [MeasurableSpace A] [BorelSpace A]
    [SecondCountableTopology A] : #{B : Set A // MeasurableSet B} ≤ 𝔠 := by
  have := (countable_countableBasis A).to_subtype
  have h := MeasurableSpace.cardinal_measurableSet_le_continuum
    (s := countableBasis A) (mk_le_aleph0.trans aleph0_le_continuum)
  rw [← (isBasis_countableBasis A).borel_eq_generateFrom, ← BorelSpace.measurable_eq] at h
  exact h

private theorem stage_surj (A : Type) [Nonempty A] (h : #A ≤ 𝔠) :
    ∃ f : Stage → A, Surjective f := by
  obtain ⟨f⟩ := (Cardinal.le_def A Stage).mp (by rwa [show #Stage = 𝔠 from mk_ord_toType _])
  exact ⟨_, invFun_surjective f.injective⟩

/-- The plane points retained by the simultaneous construction meet every Borel set whose
horizontal projection has cardinality continuum. -/
def Rich (S : Set (ℝ × ℝ)) : Prop :=
  ∀ B : Set (ℝ × ℝ), MeasurableSet B → 𝔠 ≤ #(Prod.fst '' B) → (S ∩ B).Nonempty

/-- Every finite Borel row system with countable projected pair fibers admits a shift
on the selected tuples, with at most one rational coordinate at every tuple. -/
def AvoidsPairs (S : Set (ℝ × ℝ)) : Prop :=
  ∀ {n : ℕ} {A : Type} [Finite A] (R : (Fin n → ℝ × ℝ) → A → ℝ),
    (∀ i, Measurable fun x ↦ R x i) → PairFibers Prod.fst R →
    ∃ b : ℝ, ∀ x, (∀ i, x i ∈ S) → Sparse (shift (R x) b)

private abbrev Tests (n m : ℕ) :=
  {R : (Fin n → ℝ × ℝ) → Fin m → ℝ //
    (∀ i, Measurable fun x ↦ R x i) ∧ PairFibers Prod.fst R}

private theorem tests_bound (n m : ℕ) : #(Tests n m) ≤ 𝔠 := by
  let A := (Fin n → ℝ × ℝ) × ℝ
  let F (R : Tests n m) (i : Fin m) : {B : Set A // MeasurableSet B} :=
    ⟨{x | x.2 = R.val x.1 i}, measurableSet_graph (R.prop.1 i)⟩
  refine (mk_le_of_injective (f := F) ?_).trans
    (small_tuples aleph0_le_continuum (borel_bound A) _)
  intro R Q he
  apply Subtype.ext
  funext x i
  have h : (x, R.val x i) ∈ (F Q i).val := by rw [← he]; exact rfl
  exact h

private theorem sum_nat_bound (F : ℕ → Type) (h : ∀ i, #(F i) ≤ 𝔠) : #(Σ n, F n) ≤ 𝔠 := by
  rw [mk_sigma]
  exact (sum_le_mk_mul_iSup _).trans
    (mul_le_of_le aleph0_le_continuum (by rw [mk_nat]; exact aleph0_le_continuum) (ciSup_le' h))

/-- A single selection made before choosing any graph coordinates suffices for all
finite Borel row systems. -/
theorem exists_rich_avoidsPairs : ∃ S : Set (ℝ × ℝ), Rich S ∧ AvoidsPairs S := by
  let Large := {B : {B : Set (ℝ × ℝ) // MeasurableSet B} // 𝔠 ≤ #(Prod.fst '' B.val)}
  have : Nonempty Large := by
    refine ⟨⟨⟨Set.univ, MeasurableSet.univ⟩, ?_⟩⟩
    have he : Prod.fst '' (Set.univ : Set (ℝ × ℝ)) = Set.univ :=
      eq_univ_of_forall fun x ↦ ⟨(x, 0), trivial, rfl⟩
    change 𝔠 ≤ #(Prod.fst '' (Set.univ : Set (ℝ × ℝ)))
    rw [he, mk_univ, mk_real]
  obtain ⟨B, hb⟩ := stage_surj Large ((mk_subtype_le _).trans (borel_bound _))
  let Test := Σ n, Σ m, Tests n m
  have : Nonempty Test :=
    ⟨⟨0, 0, fun _ _ ↦ 0, fun _ ↦ measurable_const, fun _ _ i ↦ i.elim0⟩⟩
  obtain ⟨T, ht⟩ := stage_surj Test (sum_nat_bound _ fun n ↦ sum_nat_bound _ (tests_bound n))
  let R (j : Stage) := (T j).2.2.val
  obtain ⟨S, hB, hR⟩ := simultaneous_selection R Prod.fst (fun i ↦ (B i).val.val)
    (fun i ↦ (B i).prop) (fun i ↦ (T i).2.2.prop.2)
  refine ⟨S, fun C hC hc ↦ ?_, ?_⟩
  · obtain ⟨i, hi⟩ := hb ⟨⟨C, hC⟩, hc⟩
    simpa [hi] using hB i
  · intro n A hA f hf hp
    let := Fintype.ofFinite A
    let e := (Fintype.equivFin A).symm
    let t : Test := ⟨n, Fintype.card A, fun x i ↦ f x (e i), fun i ↦ hf _,
      fun u hu i j h ↦ hp u hu _ _ (e.injective.ne h)⟩
    obtain ⟨i, hi⟩ := ht t
    have hr := hR i
    unfold R at hr
    rw [hi] at hr
    obtain ⟨b, h⟩ := hr
    refine ⟨b, fun x hx a d r s ha hd ↦ ?_⟩
    obtain ⟨a, rfl⟩ := e.surjective a
    obtain ⟨d, rfl⟩ := e.surjective d
    exact congrArg e (h x hx a d r s ha hd)

end TopologyByExample.OpenProblems.TierS.Op0081
