import Engelking.Glossary.Ch4

open Set Topology

namespace Engelking

-- LOCAL DEF: the subspace `X` of the plane in Example 4.4.10 (the book's `X`).
-- The three pieces are: the origin, the points `(k, 1/i + 1/(i·j))` for `k = 0, 1`, `1 ≤ i ≤ j`,
-- and the points `(1, 1/i)`.
def example4410Set : Set (ℝ × ℝ) :=
  {p | p = ((0 : ℝ), (0 : ℝ))} ∪
    {p | ∃ k : ℕ, k ≤ 1 ∧ ∃ i j : ℕ, 1 ≤ i ∧ i ≤ j ∧
      p = ((k : ℝ), 1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)))} ∪
    {p | ∃ i : ℕ, 1 ≤ i ∧ p = ((1 : ℝ), 1 / (i : ℝ))}

-- LOCAL DEF: the equivalence `E` on the subspace of Example 4.4.10, identifying two points
-- exactly when they have the same second coordinate.
def example4410Setoid : Setoid ↥example4410Set :=
  Setoid.ker (fun x : ↥example4410Set => x.1.2)

-- LOCAL DEF: the set `F = {(1, 1/i) : i ≥ 1}` of the book's proof, as a subset of the subspace.
def example4410F : Set ↥example4410Set :=
  {x | ∃ i : ℕ, 1 ≤ i ∧ x.1 = ((1 : ℝ), 1 / (i : ℝ))}

/-! Auxiliary facts about the subspace `X` (private to this file). -/

private lemma i4410_memF {x : ↥example4410Set} :
    x ∈ example4410F ↔ ∃ i : ℕ, 1 ≤ i ∧ x.1 = ((1 : ℝ), 1 / (i : ℝ)) := Iff.rfl

/-- Every point of `X` is the origin, a point of the first kind `(k, 1/i + 1/(ij))`, or a point
`(1, 1/i)`. -/
private lemma i4410_mem_cases {p : ℝ × ℝ} (h : p ∈ example4410Set) :
    p = ((0 : ℝ), (0 : ℝ)) ∨
      (∃ k : ℕ, k ≤ 1 ∧ ∃ i j : ℕ, 1 ≤ i ∧ i ≤ j ∧
        p = ((k : ℝ), 1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)))) ∨
      (∃ i : ℕ, 1 ≤ i ∧ p = ((1 : ℝ), 1 / (i : ℝ))) := by
  rcases h with (h | h) | h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr h)

private lemma i4410_mem_origin : ((0 : ℝ), (0 : ℝ)) ∈ example4410Set :=
  Or.inl (Or.inl rfl)

private lemma i4410_mem_two (k : ℕ) (hk : k ≤ 1) {i j : ℕ} (hi : 1 ≤ i) (hij : i ≤ j) :
    ((k : ℝ), 1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ))) ∈ example4410Set :=
  Or.inl (Or.inr ⟨k, hk, i, j, hi, hij, rfl⟩)

private lemma i4410_mem_three {i : ℕ} (hi : 1 ≤ i) : ((1 : ℝ), 1 / (i : ℝ)) ∈ example4410Set :=
  Or.inr ⟨i, hi, rfl⟩

/-- The origin of `X`, as an element of the subspace. -/
private def i4410_origin : ↥example4410Set := ⟨((0 : ℝ), (0 : ℝ)), i4410_mem_origin⟩

private lemma i4410_v_pos {i j : ℕ} (hi : 1 ≤ i) :
    (0 : ℝ) < 1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)) := by
  have h1 : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast (show 0 < i by omega))
  have h2 : (0 : ℝ) ≤ 1 / ((i : ℝ) * (j : ℝ)) := by positivity
  linarith

private lemma i4410_inv_pos {m : ℕ} (hm : 1 ≤ m) : (0 : ℝ) < 1 / (m : ℝ) :=
  one_div_pos.2 (by exact_mod_cast (show 0 < m by omega))

/-- Number theory: `1/i + 1/(ij) = (j+1)/(ij)` is never of the form `1/m` (for `i ≤ j`). -/
private lemma i4410_nt {i j m : ℕ} (hi : 1 ≤ i) (hij : i ≤ j) (hm : 1 ≤ m) :
    1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)) ≠ 1 / (m : ℝ) := by
  intro h
  have hi0 : (i : ℝ) ≠ 0 := by exact_mod_cast (show i ≠ 0 by omega)
  have hj0 : (j : ℝ) ≠ 0 := by exact_mod_cast (show j ≠ 0 by omega)
  have hm0 : (m : ℝ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by omega)
  have e1 : 1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)) = ((j : ℝ) + 1) / ((i : ℝ) * (j : ℝ)) := by
    field_simp
  rw [e1, div_eq_div_iff (mul_ne_zero hi0 hj0) hm0] at h
  have hN : (j + 1) * m = i * j := by
    have h' : ((j + 1 : ℕ) : ℝ) * (m : ℝ) = ((i * j : ℕ) : ℝ) := by
      push_cast
      linarith
    exact_mod_cast h'
  have hdvd : (j + 1) ∣ i * j := ⟨m, hN.symm⟩
  have hcop : Nat.Coprime (j + 1) j := by
    simp
  have hdi : (j + 1) ∣ i := hcop.dvd_of_dvd_mul_right hdvd
  have := Nat.le_of_dvd (by omega) hdi
  omega

private lemma i4410_eq_of_abs_lt_one {a b : ℝ} (ha : a = 0 ∨ a = 1) (hb : b = 0 ∨ b = 1)
    (h : |a - b| < 1) : a = b := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;>
    first | rfl | (exfalso; norm_num at h)

private lemma i4410_two_valued {p q r : ℝ} (hp : p = 0 ∨ p = 1) (hq : q = 0 ∨ q = 1)
    (hr : r = 0 ∨ r = 1) (hpq : p ≠ q) : r = p ∨ r = q := by
  rcases hp with rfl | rfl <;> rcases hq with rfl | rfl <;> rcases hr with rfl | rfl <;>
    first | exact Or.inl rfl | exact Or.inr rfl | exact absurd rfl hpq

/-- The first coordinate of a point of `X` is `0` or `1`. -/
private lemma i4410_fst (x : ↥example4410Set) : x.1.1 = 0 ∨ x.1.1 = 1 := by
  rcases i4410_mem_cases x.2 with h | ⟨k, hk, i, j, hi, hij, h⟩ | ⟨i, hi, h⟩
  · exact Or.inl (by simp [h])
  · have hk' : k = 0 ∨ k = 1 := by omega
    rcases hk' with rfl | rfl
    · exact Or.inl (by simp [h])
    · exact Or.inr (by simp [h])
  · exact Or.inr (by simp [h])

private lemma i4410_ext {a b : ↥example4410Set} (h1 : a.1.1 = b.1.1) (h2 : a.1.2 = b.1.2) :
    a = b :=
  Subtype.ext (Prod.ext h1 h2)

private lemma i4410_mk_eq {a b : ↥example4410Set} :
    Quotient.mk example4410Setoid a = Quotient.mk example4410Setoid b ↔ a.1.2 = b.1.2 :=
  ⟨fun h => Quotient.exact h, fun h => Quotient.sound h⟩

/-- The closed set `{0} ∪ {1/n : n ≥ 1}` of the real line. -/
private noncomputable def i4410C : Set ℝ := insert 0 (Set.range fun n : ℕ => 1 / ((n : ℝ) + 1))

private lemma i4410_isClosed_C : IsClosed i4410C :=
  (tendsto_one_div_add_atTop_nhds_zero_nat.isCompact_insert_range).isClosed

private lemma i4410_one_div_mem_C {m : ℕ} (hm : 1 ≤ m) : (1 : ℝ) / (m : ℝ) ∈ i4410C := by
  obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
  exact Or.inr ⟨n, by norm_num⟩

/-- A point of `X` whose second coordinate is `1/m` lies in `F`. -/
private lemma i4410_mem_F_of_snd {x : ↥example4410Set} {m : ℕ} (hm : 1 ≤ m)
    (hx : x.1.2 = 1 / (m : ℝ)) : x ∈ example4410F := by
  rcases i4410_mem_cases x.2 with h | ⟨k, hk, i, j, hi, hij, h⟩ | ⟨i, hi, h⟩
  · exfalso
    have h0 : x.1.2 = 0 := by rw [h]
    have := i4410_inv_pos hm
    linarith
  · exfalso
    have hv : x.1.2 = 1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)) := by rw [h]
    exact i4410_nt hi hij hm (hv.symm.trans hx)
  · exact i4410_memF.2 ⟨i, hi, h⟩

/-- A point of `X` with first coordinate `1` and second coordinate in `{0} ∪ {1/n}` lies in `F`. -/
private lemma i4410_mem_F_of_C {x : ↥example4410Set} (h1 : x.1.1 = 1) (h2 : x.1.2 ∈ i4410C) :
    x ∈ example4410F := by
  rcases i4410_mem_cases x.2 with h | ⟨k, hk, i, j, hi, hij, h⟩ | ⟨i, hi, h⟩
  · exfalso
    have h0 : x.1.1 = 0 := by rw [h]
    linarith
  · exfalso
    have hv : x.1.2 = 1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)) := by rw [h]
    rw [hv] at h2
    rcases h2 with h0 | ⟨n, hn⟩
    · have := i4410_v_pos (j := j) hi
      linarith
    · have hn' : (1 : ℝ) / ((n + 1 : ℕ) : ℝ) = 1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)) := by
        rw [← hn]
        norm_num
      exact i4410_nt hi hij (by omega : 1 ≤ n + 1) hn'.symm
  · exact i4410_memF.2 ⟨i, hi, h⟩

private lemma i4410_isClosed_F : IsClosed example4410F := by
  have hG : IsClosed {p : ℝ × ℝ | p.1 = 1 ∧ p.2 ∈ i4410C} :=
    (isClosed_eq continuous_fst continuous_const).inter (i4410_isClosed_C.preimage continuous_snd)
  have hpre : (Subtype.val ⁻¹' {p : ℝ × ℝ | p.1 = 1 ∧ p.2 ∈ i4410C} :
      Set ↥example4410Set) = example4410F := by
    ext x
    constructor
    · rintro ⟨h1, h2⟩
      exact i4410_mem_F_of_C h1 h2
    · intro hx
      obtain ⟨i, hi, h⟩ := i4410_memF.1 hx
      refine ⟨?_, ?_⟩
      · show x.1.1 = 1
        rw [h]
      · show x.1.2 ∈ i4410C
        rw [h]
        exact i4410_one_div_mem_C hi
  rw [← hpre]
  exact hG.preimage continuous_subtype_val

/-- The equation `|a - b| < 1` for `a, b ∈ {0, 1}` forces `a = b`. -/
private lemma i4410_iso_real {i j : ℕ} (hi : 1 ≤ i) (hij : i ≤ j) :
    ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 ∧ ∀ x : ↥example4410Set,
      |x.1.2 - (1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)))| < ε →
        x.1.2 = 1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)) := by
  have hi0 : (0 : ℝ) < i := by exact_mod_cast (show 0 < i by omega)
  have hj0 : (0 : ℝ) < j := by exact_mod_cast (show 0 < j by omega)
  have hi1 : (1 : ℝ) ≤ i := by exact_mod_cast hi
  have hj1 : (1 : ℝ) ≤ j := by exact_mod_cast (show 1 ≤ j by omega)
  have hij' : (i : ℝ) ≤ j := by exact_mod_cast hij
  obtain ⟨ε, hε_def⟩ : ∃ ε : ℝ, ε = 1 / ((i : ℝ) * (j : ℝ) * ((j : ℝ) + 1)) := ⟨_, rfl⟩
  have hij0 : (0 : ℝ) < (i : ℝ) * (j : ℝ) := mul_pos hi0 hj0
  have hε0 : 0 < ε := by
    rw [hε_def]
    exact one_div_pos.2 (mul_pos hij0 (by linarith))
  have hε1 : ε ≤ 1 := by
    rw [hε_def, div_le_one (mul_pos hij0 (by linarith))]
    nlinarith
  -- points far below `1/i` are far from `v`
  have hlow : ∀ u : ℝ, u ≤ 1 / (i : ℝ) →
      ε ≤ (1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ))) - u := by
    intro u hu
    have h1 : ε ≤ 1 / ((i : ℝ) * (j : ℝ)) := by
      rw [hε_def]
      apply one_div_le_one_div_of_le hij0
      nlinarith [mul_pos hij0 hj0]
    linarith
  -- points below `1/i'` for `i' < i` are far from `v`
  have hgap : ∀ u : ℝ, ∀ i' : ℕ, 1 ≤ i' → i' < i → 1 / (i' : ℝ) ≤ u →
      ε ≤ u - (1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ))) := by
    intro u i' hi' hii' hu
    have hi'0 : (0 : ℝ) < i' := by exact_mod_cast (show 0 < i' by omega)
    have hc : (i' : ℝ) + 1 ≤ i := by exact_mod_cast (show i' + 1 ≤ i by omega)
    have hi2 : (0 : ℝ) < (i : ℝ) - 1 := by linarith
    have him1 : 1 / ((i : ℝ) - 1) ≤ 1 / (i' : ℝ) :=
      one_div_le_one_div_of_le hi'0 (by linarith)
    have key : 1 / ((i : ℝ) - 1) - (1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ))) - ε
        = ((j : ℝ) * ((j : ℝ) + 1) - ((i : ℝ) - 1) * ((j : ℝ) + 2)) /
          ((i : ℝ) * ((i : ℝ) - 1) * (j : ℝ) * ((j : ℝ) + 1)) := by
      rw [hε_def]
      have hne1 : (i : ℝ) - 1 ≠ 0 := ne_of_gt hi2
      field_simp
      ring
    have hnum : 0 ≤ (j : ℝ) * ((j : ℝ) + 1) - ((i : ℝ) - 1) * ((j : ℝ) + 2) := by
      nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ (j : ℝ) + 2) (sub_nonneg.2 hij')]
    have hden : 0 < (i : ℝ) * ((i : ℝ) - 1) * (j : ℝ) * ((j : ℝ) + 1) :=
      mul_pos (mul_pos (mul_pos hi0 hi2) hj0) (by linarith)
    have hfin : 0 ≤ 1 / ((i : ℝ) - 1) - (1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ))) - ε := by
      rw [key]
      exact div_nonneg hnum hden.le
    linarith
  -- points with larger first index `i' > i` have second coordinate at most `1/i`
  have hup : ∀ i' j' : ℕ, i < i' → i' ≤ j' →
      1 / (i' : ℝ) + 1 / ((i' : ℝ) * (j' : ℝ)) ≤ 1 / (i : ℝ) := by
    intro i' j' hii' hi'j'
    have hi'0 : (0 : ℝ) < i' := by exact_mod_cast (show 0 < i' by omega)
    have hj'0 : (0 : ℝ) < j' := by exact_mod_cast (show 0 < j' by omega)
    have hc : (i : ℝ) + 1 ≤ i' := by exact_mod_cast (show i + 1 ≤ i' by omega)
    have hc2 : (i' : ℝ) ≤ j' := by exact_mod_cast hi'j'
    have hne1 : (i' : ℝ) ≠ 0 := ne_of_gt hi'0
    have hne2 : (j' : ℝ) ≠ 0 := ne_of_gt hj'0
    have e : 1 / (i' : ℝ) + 1 / ((i' : ℝ) * (j' : ℝ))
        = ((j' : ℝ) + 1) / ((i' : ℝ) * (j' : ℝ)) := by
      field_simp
    rw [e, div_le_iff₀ (mul_pos hi'0 hj'0), div_mul_eq_mul_div, le_div_iff₀ hi0]
    nlinarith [mul_le_mul_of_nonneg_right hc hj'0.le]
  -- same first index, different second index: distance at least `ε`
  have hsame : ∀ j' : ℕ, i ≤ j' → j' ≠ j →
      ε ≤ |1 / ((i : ℝ) * (j' : ℝ)) - 1 / ((i : ℝ) * (j : ℝ))| := by
    intro j' hij2 hne
    have hj'0 : (0 : ℝ) < j' := by exact_mod_cast (show 0 < j' by omega)
    have hden0 : 0 < (i : ℝ) * (j : ℝ) * (j' : ℝ) * ((j : ℝ) + 1) :=
      mul_pos (mul_pos (mul_pos hi0 hj0) hj'0) (by linarith)
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hc : (j' : ℝ) + 1 ≤ j := by exact_mod_cast (show j' + 1 ≤ j by omega)
      have key : 1 / ((i : ℝ) * (j' : ℝ)) - 1 / ((i : ℝ) * (j : ℝ)) - ε
          = ((j : ℝ) * ((j : ℝ) + 1) - (j' : ℝ) * ((j : ℝ) + 2)) /
            ((i : ℝ) * (j : ℝ) * (j' : ℝ) * ((j : ℝ) + 1)) := by
        rw [hε_def]
        field_simp
        ring
      have hnum : 0 ≤ (j : ℝ) * ((j : ℝ) + 1) - (j' : ℝ) * ((j : ℝ) + 2) := by
        nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ (j : ℝ) - 1 - j')
          (by linarith : (0 : ℝ) ≤ (j : ℝ) + 2)]
      have hfin : 0 ≤ 1 / ((i : ℝ) * (j' : ℝ)) - 1 / ((i : ℝ) * (j : ℝ)) - ε := by
        rw [key]
        exact div_nonneg hnum hden0.le
      exact le_abs.2 (Or.inl (by linarith))
    · have hc : (j : ℝ) + 1 ≤ j' := by exact_mod_cast (show j + 1 ≤ j' by omega)
      have key : 1 / ((i : ℝ) * (j : ℝ)) - 1 / ((i : ℝ) * (j' : ℝ)) - ε
          = ((j : ℝ) * ((j' : ℝ) - (j : ℝ) - 1)) /
            ((i : ℝ) * (j : ℝ) * (j' : ℝ) * ((j : ℝ) + 1)) := by
        rw [hε_def]
        field_simp
        ring
      have hnum : 0 ≤ (j : ℝ) * ((j' : ℝ) - (j : ℝ) - 1) :=
        mul_nonneg hj0.le (by linarith)
      have hfin : 0 ≤ 1 / ((i : ℝ) * (j : ℝ)) - 1 / ((i : ℝ) * (j' : ℝ)) - ε := by
        rw [key]
        exact div_nonneg hnum hden0.le
      exact le_abs.2 (Or.inr (by linarith))
  refine ⟨ε, hε0, hε1, fun x hx => ?_⟩
  have hab := abs_lt.1 hx
  rcases i4410_mem_cases x.2 with h | ⟨k, hk, i', j', hi', hi'j', h⟩ | ⟨m, hm, h⟩
  · exfalso
    have hu : x.1.2 = 0 := by rw [h]
    have := hlow 0 (by positivity)
    linarith [hab.1]
  · have hu : x.1.2 = 1 / (i' : ℝ) + 1 / ((i' : ℝ) * (j' : ℝ)) := by rw [h]
    rcases lt_trichotomy i' i with hlt | heq | hgt
    · exfalso
      have hpos : (0 : ℝ) ≤ 1 / ((i' : ℝ) * (j' : ℝ)) := by positivity
      have := hgap x.1.2 i' hi' hlt (by rw [hu]; linarith)
      linarith [hab.2]
    · rw [heq] at hu hi'j'
      rcases lt_trichotomy j' j with hlt' | heq' | hgt'
      · exfalso
        have hn := hsame j' hi'j' (ne_of_lt hlt')
        have e : x.1.2 - (1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)))
            = 1 / ((i : ℝ) * (j' : ℝ)) - 1 / ((i : ℝ) * (j : ℝ)) := by
          rw [hu]
          ring
        rw [e] at hx
        linarith
      · rw [heq'] at hu
        exact hu
      · exfalso
        have hn := hsame j' hi'j' (ne_of_gt hgt')
        have e : x.1.2 - (1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)))
            = 1 / ((i : ℝ) * (j' : ℝ)) - 1 / ((i : ℝ) * (j : ℝ)) := by
          rw [hu]
          ring
        rw [e] at hx
        linarith
    · exfalso
      have := hlow x.1.2 (by rw [hu]; exact hup i' j' hgt hi'j')
      linarith [hab.1]
  · exfalso
    have hu : x.1.2 = 1 / (m : ℝ) := by rw [h]
    rcases lt_or_ge m i with hlt | hge
    · have := hgap x.1.2 m hm hlt (le_of_eq hu.symm)
      linarith [hab.2]
    · have hle : 1 / (m : ℝ) ≤ 1 / (i : ℝ) :=
        one_div_le_one_div_of_le hi0 (by exact_mod_cast hge)
      have := hlow x.1.2 (by rw [hu]; exact hle)
      linarith [hab.1]

/-- Points of `X` in the fibre of a point of `X` (other than the point itself) are isolated. -/
private lemma i4410_isOpen_singleton_of_ne {w a : ↥example4410Set} (hne : a ≠ w)
    (hw : a.1.2 = w.1.2) : IsOpen ({w} : Set ↥example4410Set) := by
  rcases i4410_mem_cases w.2 with h | ⟨k, hk, i, j, hi, hij, h⟩ | ⟨i, hi, h⟩
  · exfalso
    have hw0 : w.1.2 = 0 := by rw [h]
    rcases i4410_mem_cases a.2 with ha | ⟨k, hk, i', j', hi', hi'j', ha⟩ | ⟨m, hm, ha⟩
    · exact hne (Subtype.ext (by rw [ha, h]))
    · have hav : a.1.2 = 1 / (i' : ℝ) + 1 / ((i' : ℝ) * (j' : ℝ)) := by rw [ha]
      linarith [i4410_v_pos (j := j') hi']
    · have hav : a.1.2 = 1 / (m : ℝ) := by rw [ha]
      linarith [i4410_inv_pos hm]
  · obtain ⟨ε, hε, hε1, hiso⟩ := i4410_iso_real hi hij
    rw [Metric.isOpen_singleton_iff]
    refine ⟨ε, hε, fun y hy => ?_⟩
    simp only [Subtype.dist_eq, Prod.dist_eq, Real.dist_eq] at hy
    obtain ⟨h1, h2⟩ := max_lt_iff.1 hy
    have hw2 : w.1.2 = 1 / (i : ℝ) + 1 / ((i : ℝ) * (j : ℝ)) := by rw [h]
    have hwk : w.1.1 = (k : ℝ) := by rw [h]
    rw [hw2] at h2
    have hy2 := hiso y h2
    have hk01 : w.1.1 = 0 ∨ w.1.1 = 1 := by
      rw [hwk]
      rcases (show k = 0 ∨ k = 1 by omega) with rfl | rfl <;> norm_num
    have hfst : y.1.1 = w.1.1 :=
      i4410_eq_of_abs_lt_one (i4410_fst y) hk01 (lt_of_lt_of_le h1 hε1)
    exact Subtype.ext (Prod.ext hfst (hy2.trans hw2.symm))
  · exfalso
    have hwv : w.1.2 = 1 / (i : ℝ) := by rw [h]
    rcases i4410_mem_cases a.2 with ha | ⟨k, hk, i', j', hi', hi'j', ha⟩ | ⟨m, hm, ha⟩
    · have hav : a.1.2 = 0 := by rw [ha]
      linarith [i4410_inv_pos hi]
    · have hav : a.1.2 = 1 / (i' : ℝ) + 1 / ((i' : ℝ) * (j' : ℝ)) := by rw [ha]
      have e : 1 / (i' : ℝ) + 1 / ((i' : ℝ) * (j' : ℝ)) = 1 / (i : ℝ) := by
        rw [← hav, hw, hwv]
      exact i4410_nt hi' hi'j' hi e
    · have hav : a.1.2 = 1 / (m : ℝ) := by rw [ha]
      have e : (1 : ℝ) / (m : ℝ) = 1 / (i : ℝ) := by
        rw [← hav, hw, hwv]
      have e2 : (m : ℝ) = (i : ℝ) := by
        simp only [one_div] at e
        exact inv_inj.1 e
      have hmi : m = i := by exact_mod_cast e2
      exact hne (Subtype.ext (by rw [ha, h, hmi]))

/-- Engelking 4.4.10. The natural quotient map of the subspace `X` of the plane by the relation
`E` (identifying points with equal second coordinate) is an open mapping. -/
theorem isOpenMapping_quotient_mk_example4410 :
    IsOpenMapping (Quotient.mk example4410Setoid) := by
  unfold IsOpenMapping
  refine ⟨continuous_def.2 fun U hU => isOpen_quotient_iff.1 hU, fun A hA => ?_⟩
  rw [isOpen_quotient_iff, isOpen_iff_forall_mem_open]
  rintro w ⟨a, haA, hmk⟩
  have hwa : a.1.2 = w.1.2 := i4410_mk_eq.1 hmk
  by_cases haw : a = w
  · refine ⟨A, fun x hx => Set.mem_image_of_mem _ hx, hA, ?_⟩
    rw [← haw]
    exact haA
  · exact ⟨{w}, Set.singleton_subset_iff.2 ⟨a, haA, hmk⟩,
      i4410_isOpen_singleton_of_ne haw hwa, Set.mem_singleton w⟩

/-- Engelking 4.4.10. The quotient space `Y = X/E` is a Hausdorff space. -/
theorem t2Space_quotient_example4410 :
    T2Space (Quotient example4410Setoid) := by
  have hcont : Continuous (fun x : ↥example4410Set => x.1.2) :=
    continuous_snd.comp continuous_subtype_val
  let f : Quotient example4410Setoid → ℝ :=
    Quotient.lift (fun x : ↥example4410Set => x.1.2) (fun a b h => h)
  have hf : Continuous f := hcont.quotient_lift (fun a b h => h)
  have hinj : Function.Injective f := by
    intro p q hpq
    obtain ⟨p0, rfl⟩ := Quotient.exists_rep p
    obtain ⟨q0, rfl⟩ := Quotient.exists_rep q
    exact i4410_mk_eq.2 hpq
  exact T2Space.of_injective_continuous hinj hf

/-- Engelking 4.4.10. Every fibre of the quotient map onto `Y = X/E` is a one-point or a
two-point set. -/
theorem encard_fiber_quotient_mk_example4410 (y : Quotient example4410Setoid) :
    (Quotient.mk example4410Setoid ⁻¹' {y}).encard = 1 ∨
      (Quotient.mk example4410Setoid ⁻¹' {y}).encard = 2 := by
  obtain ⟨y0, rfl⟩ := Quotient.exists_rep y
  have hmem : ∀ c : ↥example4410Set,
      c ∈ Quotient.mk example4410Setoid ⁻¹' {Quotient.mk example4410Setoid y0} ↔
        c.1.2 = y0.1.2 := fun c => by
    rw [Set.mem_preimage, Set.mem_singleton_iff, i4410_mk_eq]
  have hy0 : y0 ∈ Quotient.mk example4410Setoid ⁻¹' {Quotient.mk example4410Setoid y0} :=
    (hmem y0).2 rfl
  by_cases hsub : ∃ a ∈ Quotient.mk example4410Setoid ⁻¹' {Quotient.mk example4410Setoid y0},
      ∃ b ∈ Quotient.mk example4410Setoid ⁻¹' {Quotient.mk example4410Setoid y0}, a ≠ b
  · obtain ⟨a, ha, b, hb, hab⟩ := hsub
    have ha2 := (hmem a).1 ha
    have hb2 := (hmem b).1 hb
    have hfab : a.1.1 ≠ b.1.1 := fun h => hab (i4410_ext h (ha2.trans hb2.symm))
    right
    rw [Set.encard_eq_two]
    refine ⟨a, b, hab, ?_⟩
    ext c
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
    constructor
    · intro hc
      have hc2 := (hmem c).1 hc
      rcases i4410_two_valued (i4410_fst a) (i4410_fst b) (i4410_fst c) hfab with h | h
      · exact Or.inl (i4410_ext h (hc2.trans ha2.symm))
      · exact Or.inr (i4410_ext h (hc2.trans hb2.symm))
    · rintro (rfl | rfl)
      · exact ha
      · exact hb
  · left
    rw [Set.encard_eq_one]
    refine ⟨y0, ?_⟩
    ext c
    simp only [Set.mem_singleton_iff]
    constructor
    · intro hc
      by_contra hne
      exact hsub ⟨c, hc, y0, hy0, hne⟩
    · rintro rfl
      exact hy0

/-- Engelking 4.4.10. The image in `Y` of the set `F` of points `(1, 1/i)` is closed in `Y`. -/
theorem isClosed_quotient_mk_image_example4410F :
    IsClosed (Quotient.mk example4410Setoid '' example4410F) := by
  have hpre : Quotient.mk example4410Setoid ⁻¹' (Quotient.mk example4410Setoid '' example4410F)
      = example4410F := by
    ext x
    constructor
    · rintro ⟨f, hf, hmk⟩
      obtain ⟨i, hi, hfi⟩ := i4410_memF.1 hf
      have hfx : f.1.2 = x.1.2 := i4410_mk_eq.1 hmk
      have hf2 : f.1.2 = 1 / (i : ℝ) := by rw [hfi]
      exact i4410_mem_F_of_snd hi (hfx.symm.trans hf2)
    · intro hx
      exact Set.mem_image_of_mem _ hx
  rw [← isOpen_compl_iff, isOpen_quotient_iff, Set.preimage_compl, hpre]
  exact i4410_isClosed_F.isOpen_compl

/-- Engelking 4.4.10. The image in `Y` of the origin does not belong to the image of `F`. -/
theorem quotient_mk_origin_not_mem_image_example4410F :
    ∀ x0 : ↥example4410Set, x0.1 = ((0 : ℝ), (0 : ℝ)) →
      Quotient.mk example4410Setoid x0 ∉ Quotient.mk example4410Setoid '' example4410F := by
  intro x0 hx0 hmem
  obtain ⟨f, hf, hmk⟩ := hmem
  obtain ⟨i, hi, hfi⟩ := i4410_memF.1 hf
  have h1 : f.1.2 = x0.1.2 := i4410_mk_eq.1 hmk
  have h2 : f.1.2 = 1 / (i : ℝ) := by rw [hfi]
  have h3 : x0.1.2 = 0 := by rw [hx0]
  have h4 := i4410_inv_pos hi
  linarith

/-- Engelking 4.4.10. For the origin `x0` of `X` and open sets `U, V` of `Y` with the image of
`x0` in `U` and the image of `F` in `V`, the sets `U` and `V` intersect. -/
theorem inter_nonempty_of_open_quotient_example4410 :
    ∀ x0 : ↥example4410Set, x0.1 = ((0 : ℝ), (0 : ℝ)) →
      ∀ U V : Set (Quotient example4410Setoid), IsOpen U → IsOpen V →
        Quotient.mk example4410Setoid x0 ∈ U → Quotient.mk example4410Setoid '' example4410F ⊆ V →
          (U ∩ V).Nonempty := by
  intro x0 hx0 U V hU hV hxU hFV
  have hWU : IsOpen (Quotient.mk example4410Setoid ⁻¹' U) := isOpen_quotient_iff.1 hU
  have hWV : IsOpen (Quotient.mk example4410Setoid ⁻¹' V) := isOpen_quotient_iff.1 hV
  obtain ⟨ε, hε, hballU⟩ := Metric.isOpen_iff.1 hWU x0 hxU
  -- a level `i0` with `1/i0 < ε/2`
  obtain ⟨i0, hi0, hi0ε⟩ : ∃ i0 : ℕ, 1 ≤ i0 ∧ 1 / (i0 : ℝ) < ε / 2 := by
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hε)
    exact ⟨N + 1, by omega, by push_cast; exact hN⟩
  have hi0r : (1 : ℝ) ≤ i0 := by exact_mod_cast hi0
  have hi0pos : (0 : ℝ) < i0 := by linarith
  obtain ⟨p1, hp1⟩ : ∃ p1 : ↥example4410Set, p1.1 = ((1 : ℝ), 1 / (i0 : ℝ)) :=
    ⟨⟨_, i4410_mem_three hi0⟩, rfl⟩
  have hp1F : p1 ∈ example4410F := i4410_memF.2 ⟨i0, hi0, hp1⟩
  have hp1V : Quotient.mk example4410Setoid p1 ∈ V := hFV (Set.mem_image_of_mem _ hp1F)
  obtain ⟨ε2, hε2, hballV⟩ := Metric.isOpen_iff.1 hWV p1 hp1V
  -- a level `j0 ≥ i0` with `1/j0 < ε2`
  obtain ⟨j0, hi0j0, hj0ε⟩ : ∃ j0 : ℕ, i0 ≤ j0 ∧ 1 / (j0 : ℝ) < ε2 := by
    obtain ⟨M, hM⟩ := exists_nat_one_div_lt hε2
    refine ⟨i0 + M, by omega, lt_of_le_of_lt ?_ hM⟩
    apply one_div_le_one_div_of_le (by positivity)
    push_cast
    linarith
  have hj0r : (1 : ℝ) ≤ j0 := by
    have : 1 ≤ j0 := le_trans hi0 hi0j0
    exact_mod_cast this
  have hj0pos : (0 : ℝ) < j0 := by linarith
  have hij0r : (i0 : ℝ) ≤ j0 := by exact_mod_cast hi0j0
  obtain ⟨a, ha⟩ : ∃ a : ↥example4410Set,
      a.1 = (((0 : ℕ) : ℝ), 1 / (i0 : ℝ) + 1 / ((i0 : ℝ) * (j0 : ℝ))) :=
    ⟨⟨_, i4410_mem_two 0 (by norm_num) hi0 hi0j0⟩, rfl⟩
  obtain ⟨b, hb⟩ : ∃ b : ↥example4410Set,
      b.1 = (((1 : ℕ) : ℝ), 1 / (i0 : ℝ) + 1 / ((i0 : ℝ) * (j0 : ℝ))) :=
    ⟨⟨_, i4410_mem_two 1 (by norm_num) hi0 hi0j0⟩, rfl⟩
  have hv_pos : (0 : ℝ) < 1 / (i0 : ℝ) + 1 / ((i0 : ℝ) * (j0 : ℝ)) := i4410_v_pos hi0
  have hv_small : 1 / (i0 : ℝ) + 1 / ((i0 : ℝ) * (j0 : ℝ)) < ε := by
    have h1 : 1 / ((i0 : ℝ) * (j0 : ℝ)) ≤ 1 / (i0 : ℝ) :=
      one_div_le_one_div_of_le hi0pos (by nlinarith)
    linarith
  have ha_ball : dist a x0 < ε := by
    rw [Subtype.dist_eq, ha, hx0, Prod.dist_eq, max_lt_iff]
    constructor
    · dsimp only
      rw [Real.dist_eq]
      norm_num
      exact hε
    · dsimp only
      rw [Real.dist_eq, sub_zero, abs_of_pos hv_pos]
      exact hv_small
  have hb_ball : dist b p1 < ε2 := by
    rw [Subtype.dist_eq, hb, hp1, Prod.dist_eq, max_lt_iff]
    constructor
    · dsimp only
      rw [Real.dist_eq]
      norm_num
      exact hε2
    · dsimp only
      have e : 1 / (i0 : ℝ) + 1 / ((i0 : ℝ) * (j0 : ℝ)) - 1 / (i0 : ℝ)
          = 1 / ((i0 : ℝ) * (j0 : ℝ)) := by ring
      rw [Real.dist_eq, e, abs_of_pos (one_div_pos.2 (mul_pos hi0pos hj0pos))]
      have h1 : 1 / ((i0 : ℝ) * (j0 : ℝ)) ≤ 1 / (j0 : ℝ) :=
        one_div_le_one_div_of_le hj0pos (by nlinarith)
      linarith
  have hab : Quotient.mk example4410Setoid a = Quotient.mk example4410Setoid b :=
    i4410_mk_eq.2 (by rw [ha, hb])
  have hUa : Quotient.mk example4410Setoid a ∈ U := hballU (Metric.mem_ball.2 ha_ball)
  have hVb : Quotient.mk example4410Setoid a ∈ V := by
    rw [hab]
    exact hballV (Metric.mem_ball.2 hb_ball)
  exact ⟨Quotient.mk example4410Setoid a, hUa, hVb⟩

/-- Engelking 4.4.10. The quotient space `Y = X/E` is not a regular space. -/
theorem not_isRegularSpace_quotient_example4410 :
    ¬ IsRegularSpace (Quotient example4410Setoid) := by
  intro h
  obtain ⟨_, h2⟩ := h
  obtain ⟨U1, U2, hU1, hU2, hx, hF, hd⟩ :=
    h2 (Quotient.mk example4410Setoid i4410_origin)
      (Quotient.mk example4410Setoid '' example4410F)
      isClosed_quotient_mk_image_example4410F
      (quotient_mk_origin_not_mem_image_example4410F i4410_origin rfl)
  have hne := inter_nonempty_of_open_quotient_example4410 i4410_origin rfl U1 U2 hU1 hU2 hx hF
  rw [hd] at hne
  exact Set.not_nonempty_empty hne

end Engelking
