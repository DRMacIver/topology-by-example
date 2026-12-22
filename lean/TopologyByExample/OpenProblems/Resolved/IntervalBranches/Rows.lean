/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.IntervalBranches.Splits

/-!
# Labels from sequences of splitting rows

A single splitting real cannot prescribe a pattern at several places of an infinite
set: it might be determined at one place by its value at another. Instead, give each
node a sequence of rows. Places of each residue modulo three read their label from
their own rows: the label at a place is a point of a fixed dense sequence, indexed by
the first of its rows that is on at that place. Three consecutive places use distinct
rows.

The rows are chosen one at a time. Each is chosen outside the exceptional sets of the
relations obtained from the base relation by imposing the values of the earlier rows.
The splitting property then prescribes any finite pattern of the rows at the three
places around infinitely many points of an infinite image, so every value of the dense
sequence occurs on a plateau infinitely often.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Function

namespace TopologyByExample.IntervalSplitting

open BinarySplitting (Code numbers SplitsImage Rows)

/-! ### A dense sequence -/

/-- A sequence of rational points enumerating all fractions in the interval. -/
def enum (k : ℕ) : unitInterval :=
  projIcc 0 1 zero_le_one ((k.unpair.1 : ℝ) / (k.unpair.2 + 1))

theorem enum_dense (e : unitInterval) {ε : ℝ} (hε : 0 < ε) : ∃ k, dist (enum k) e < ε := by
  obtain ⟨q, hq⟩ := exists_nat_one_div_lt hε
  have hq1 : (0 : ℝ) < q + 1 := by positivity
  let p := ⌊(e : ℝ) * (q + 1)⌋₊
  have he0 : 0 ≤ (e : ℝ) * (q + 1) := mul_nonneg (unitInterval.nonneg e) hq1.le
  have hp₁ : (p : ℝ) ≤ e * (q + 1) := Nat.floor_le he0
  have hp₂ : (e : ℝ) * (q + 1) < p + 1 := Nat.lt_floor_add_one _
  have hval₁ : (p : ℝ) / (q + 1) ≤ e := (div_le_iff₀ hq1).mpr hp₁
  have hval₂ : (e : ℝ) - 1 / (q + 1) < p / (q + 1) := by
    rw [sub_lt_iff_lt_add, ← add_div, lt_div_iff₀ hq1]
    linarith
  refine ⟨Nat.pair p q, ?_⟩
  have hin : (p : ℝ) / (q + 1) ∈ Icc (0 : ℝ) 1 :=
    ⟨by positivity, hval₁.trans (unitInterval.le_one e)⟩
  rw [Subtype.dist_eq, enum, Nat.unpair_pair, projIcc_of_mem _ hin, Real.dist_eq,
    abs_of_nonpos (by linarith)]
  linarith

/-! ### Labels read from rows -/

/-- The place of residue `m` modulo three among `n - 1`, `n` and `n + 1`. -/
def place (m n : ℕ) : ℕ := n - 1 + (m + 2 * n + 1) % 3

theorem le_place (m n : ℕ) : n - 1 ≤ place m n := by
  unfold place
  omega

theorem place_le (m n : ℕ) : place m n ≤ n + 2 := by
  unfold place
  omega

theorem place_eq {m n p : ℕ} (hn : 1 ≤ n) (h₁ : n - 1 ≤ p) (h₂ : p ≤ n + 1)
    (hm : m % 3 = p % 3) : place m n = p := by
  unfold place
  omega

/-- The label at a place: the point of the dense sequence indexed by the first row of
the place's residue that is on there. -/
def labOf (ρ : ℕ → ℕ → Bool) (n : ℕ) : unitInterval :=
  enum (sInf {k | ρ (3 * k + n % 3) n = true})

theorem labOf_eq {ρ : ℕ → ℕ → Bool} {n K : ℕ} (h₀ : ∀ k < K, ρ (3 * k + n % 3) n = false)
    (h₁ : ρ (3 * K + n % 3) n = true) : labOf ρ n = enum K := by
  unfold labOf
  congr 1
  refine le_antisymm (Nat.sInf_le h₁) (le_csInf ⟨K, h₁⟩ fun k hk ↦ ?_)
  by_contra hlt
  have := h₀ k (lt_of_not_ge hlt)
  simp only [mem_ofPred_eq] at hk
  rw [this] at hk
  exact Bool.false_ne_true hk

/-- Impose the values of the first `m` rows around each output, and move the output
to the place of residue `m`. -/
def derived (R : Set (Code × ℕ)) (ρ : ℕ → ℕ → Bool) (m : ℕ) (σ : Fin m → Bool) :
    Set (Code × ℕ) :=
  {p | ∃ c n, (c, n) ∈ R ∧ (∀ k : Fin m, ρ k (place k n) = σ k) ∧ p = (c, place m n)}

theorem derived_congr {R : Set (Code × ℕ)} {ρ ρ' : ℕ → ℕ → Bool} {m : ℕ} (σ : Fin m → Bool)
    (h : ∀ k < m, ρ k = ρ' k) : derived R ρ m σ = derived R ρ' m σ := by
  ext p
  simp only [derived, mem_ofPred_eq]
  constructor
  · rintro ⟨c, n, hR, hk, rfl⟩
    exact ⟨c, n, hR, fun k ↦ (h k k.isLt).symm ▸ hk k, rfl⟩
  · rintro ⟨c, n, hR, hk, rfl⟩
    exact ⟨c, n, hR, fun k ↦ (h k k.isLt) ▸ hk k, rfl⟩

theorem countable_derived {R : Set (Code × ℕ)} (hR : R.Countable) (ρ : ℕ → ℕ → Bool) (m : ℕ)
    (σ : Fin m → Bool) : (derived R ρ m σ).Countable := by
  apply (hR.image fun p ↦ (p.1, place m p.2)).mono
  rintro _ ⟨c, n, hR, _, rfl⟩
  exact ⟨(c, n), hR, rfl⟩

/-- Rows splitting all the derived relations prescribe every finite pattern
around infinitely many outputs. -/
theorem pattern {R : Set (Code × ℕ)} {P : Set Code} {ρ : ℕ → ℕ → Bool}
    (hsplit : ∀ (m : ℕ) (σ : Fin m → Bool), SplitsImage (ρ m) (derived R ρ m σ) P)
    (τ : ℕ → Bool) (hN : (numbers R P).Infinite) (M : ℕ) :
    {n ∈ numbers R P | 1 ≤ n ∧ ∀ m < M, ρ m (place m n) = τ m}.Infinite := by
  induction M with
  | zero =>
    refine Set.infinite_of_forall_exists_gt fun a ↦ ?_
    obtain ⟨n, hn, hlt⟩ := hN.exists_gt a
    exact ⟨n, ⟨hn, by omega, fun m hm ↦ absurd hm (Nat.not_lt_zero m)⟩, hlt⟩
  | succ M ih =>
    let σ : Fin M → Bool := fun k ↦ τ k
    have hinf : (numbers (derived R ρ M σ) P).Infinite := by
      refine Set.infinite_of_forall_exists_gt fun a ↦ ?_
      obtain ⟨n, ⟨⟨c, hc, hcn⟩, _, hcond⟩, hlt⟩ := ih.exists_gt (a + 1)
      refine ⟨place M n, ⟨c, hc, c, n, hcn, fun k ↦ hcond k k.isLt, rfl⟩, ?_⟩
      have := le_place M n
      omega
    refine Set.infinite_of_forall_exists_gt fun a ↦ ?_
    obtain ⟨p, ⟨⟨c, hc, c', n, hcn, hcond, heq⟩, hρ⟩, hlt⟩ :=
      (hsplit M σ hinf (τ M)).exists_gt (a + 2)
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj heq
    have hle := place_le M n
    refine ⟨n, ⟨⟨c, hc, hcn⟩, by omega, fun m hm ↦ ?_⟩, by omega⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hm with hm | rfl
    · exact hcond ⟨m, hm⟩
    · exact hρ

/-- Labels read from rows splitting all derived relations approximate every value on
three consecutive places of an infinite image. -/
theorem plateaus_of_rows {R : Set (Code × ℕ)} {P : Set Code} {ρ : ℕ → ℕ → Bool}
    (hsplit : ∀ (m : ℕ) (σ : Fin m → Bool), SplitsImage (ρ m) (derived R ρ m σ) P)
    (hN : (numbers R P).Infinite) (e : unitInterval) {ε : ℝ} (hε : 0 < ε) :
    {n ∈ numbers R P | 1 ≤ n ∧ ∃ v : unitInterval, dist v e < ε ∧
      labOf ρ (n - 1) = v ∧ labOf ρ n = v ∧ labOf ρ (n + 1) = v}.Infinite := by
  obtain ⟨K, hK⟩ := enum_dense e hε
  let τ (m : ℕ) : Bool := decide (m / 3 = K)
  apply (pattern hsplit τ hN (3 * K + 3)).mono
  rintro n ⟨hn, hn1, hcond⟩
  have hlab (p : ℕ) (h₁ : n - 1 ≤ p) (h₂ : p ≤ n + 1) : labOf ρ p = enum K := by
    have hrow (k : ℕ) (hk : k ≤ K) : ρ (3 * k + p % 3) p = τ (3 * k + p % 3) := by
      have hpl : place (3 * k + p % 3) n = p := place_eq hn1 h₁ h₂ (by omega)
      have := hcond (3 * k + p % 3) (by omega)
      rwa [hpl] at this
    apply labOf_eq
    · intro k hk
      rw [hrow k hk.le]
      exact decide_eq_false (by omega)
    · rw [hrow K le_rfl]
      exact decide_eq_true (by omega)
  exact ⟨hn, hn1, enum K, hK, hlab _ le_rfl (by omega), hlab _ (by omega) (by omega),
    hlab _ (by omega) le_rfl⟩

/-! ### Choosing the rows -/

/-- Recursively assign rows from a private uncountable pool at each node and place,
avoiding the exceptional sets of all relations derived from the relation at the node
and the earlier rows there. -/
theorem assign (S : Rows) (e : Label) (pool : (Node × ℕ × OmegaOne) ↪ Code) :
    ∃ (D : Colouring) (r : Node → ℕ → OmegaOne),
      (∀ t n, D.lab t n = labOf (fun m ↦ S.row (pool (t, m, r t m))) n) ∧
      ∀ t m (σ : Fin m → Bool), pool (t, m, r t m) ∉
        S.bad (derived (D.relation e t) (fun k ↦ S.row (pool (t, k, r t k))) m σ) := by
  classical
  have hc (i : OmegaOne) : Countable (Iio i) := (OmegaOne.countable_Iio _).to_subtype
  choose num hnum using fun i : OmegaOne ↦ Countable.exists_injective_nat (Iio i)
  have fresh (R : Set (Code × ℕ)) (t : Node) (m : ℕ) (ρ : ℕ → ℕ → Bool) :
      ∃ j : OmegaOne, R.Countable → ∀ σ : Fin m → Bool,
        pool (t, m, j) ∉ S.bad (derived R ρ m σ) := by
    by_cases hR : R.Countable
    · have hbad : (⋃ σ : Fin m → Bool, S.bad (derived R ρ m σ)).Countable :=
        countable_iUnion fun σ ↦ S.small _ (countable_derived hR ρ m σ)
      have hi : Injective (fun j ↦ pool (t, m, j)) := fun _ _ h ↦
        (Prod.mk.inj (Prod.mk.inj (pool.injective h)).2).2
      obtain ⟨j, hj⟩ : ∃ j, j ∉ (fun j ↦ pool (t, m, j)) ⁻¹'
          (⋃ σ : Fin m → Bool, S.bad (derived R ρ m σ)) := by
        by_contra! h
        exact not_countable (α := OmegaOne)
          (countable_univ_iff.mp ((hbad.preimage hi).mono fun j _ ↦ h j))
      exact ⟨j, fun _ σ hσ ↦ hj (mem_iUnion.mpr ⟨σ, hσ⟩)⟩
    · exact ⟨⊥, fun h ↦ (hR h).elim⟩
  let prefixRows (t : Node) (m : ℕ) (pr : ∀ k : ℕ, k < m → OmegaOne) (k : ℕ) : ℕ → Bool :=
    if hk : k < m then S.row (pool (t, k, pr k hk)) else fun _ ↦ false
  let idx (R : Set (Code × ℕ)) (t : Node) : ℕ → OmegaOne :=
    wellFounded_lt.fix (C := fun _ ↦ OmegaOne)
      (fun m pr ↦ (fresh R t m (prefixRows t m pr)).choose)
  have hidx (R : Set (Code × ℕ)) (hR : R.Countable) (t : Node) (m : ℕ) (σ : Fin m → Bool) :
      pool (t, m, idx R t m) ∉
        S.bad (derived R (fun k ↦ S.row (pool (t, k, idx R t k))) m σ) := by
    have he : idx R t m = (fresh R t m (prefixRows t m fun k _ ↦ idx R t k)).choose :=
      wellFounded_lt.fix_eq _ m
    have hd : derived R (fun k ↦ S.row (pool (t, k, idx R t k))) m σ =
        derived R (prefixRows t m fun k _ ↦ idx R t k) m σ :=
      derived_congr σ fun k hk ↦ by simp [prefixRows, hk]
    rw [hd, he]
    exact (fresh R t m _).choose_spec hR σ
  let mkD (f : Node → ℕ → OmegaOne) : Colouring :=
    ⟨fun i ↦ ⟨num i, hnum i⟩, fun t n ↦ labOf (fun m ↦ S.row (pool (t, m, f t m))) n⟩
  let prior (i : OmegaOne) (prev : ∀ j : OmegaOne, j < i → Node → ℕ → OmegaOne)
      (t : Node) : ℕ → OmegaOne := if h : t.1 < i then prev t.1 h t else fun _ ↦ ⊥
  let step (i : OmegaOne) (prev : ∀ j : OmegaOne, j < i → Node → ℕ → OmegaOne)
      (t : Node) : ℕ → OmegaOne := idx ((mkD (prior i prev)).relation e t) t
  let stages : OmegaOne → Node → ℕ → OmegaOne := wellFounded_lt.fix step
  have hst (i : OmegaOne) : stages i = step i (fun j _ ↦ stages j) :=
    wellFounded_lt.fix_eq step i
  let f (t : Node) : ℕ → OmegaOne := stages t.1 t
  refine ⟨mkD f, f, fun _ _ ↦ rfl, fun t m σ ↦ ?_⟩
  let g := prior t.1 (fun j _ ↦ stages j)
  have hrel : (mkD f).relation e t = (mkD g).relation e t := by
    refine Colouring.relation_eq (mkD f) e t rfl fun u hu ↦ ?_
    have hg : g u = f u := dite_eq_left hu
    change (fun n ↦ labOf (fun m ↦ S.row (pool (u, m, f u m))) n) =
      fun n ↦ labOf (fun m ↦ S.row (pool (u, m, g u m))) n
    rw [hg]
  have hf : f t = idx ((mkD f).relation e t) t := by
    change stages t.1 t = _
    rw [hst t.1, hrel]
  rw [hf]
  exact hidx _ ((mkD f).countable_relation e t) t m σ

end TopologyByExample.IntervalSplitting
