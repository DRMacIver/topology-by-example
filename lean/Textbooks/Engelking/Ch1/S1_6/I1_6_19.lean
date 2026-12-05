import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_D_BP1_BP3
import Engelking.Ch1.S1_5.I1_5_17
import Engelking.Ch1.S1_6.I1_6_14
open Set Topology Filter
namespace Engelking

/-! ## Auxiliary facts about the space of Example 1.6.19

Notation used below: `X_i = example1619Col i`, `iso = example1619Iso` (points `1/i + 1/j` with
`j ≥ i²`), `B x = example1619Nbhd x`. `T19 i k = {w | w = 1/i or w = 1/i + 1/j, j ≥ k}` and
`V19 I P` is the type of neighbourhood of `0` obtained by removing the columns in `I` and the
finite sets `P i`. -/

section Aux

lemma e19_recip_pos {i : ℕ} (hi : 0 < i) : (0:ℝ) < 1 / (i:ℝ) := by
  have : (0:ℝ) < i := by exact_mod_cast hi
  positivity

lemma e19_recip_inj {i j : ℕ} (h : 1 / (i:ℝ) = 1 / (j:ℝ)) : i = j := by
  simp only [one_div] at h
  exact Nat.cast_injective (inv_inj.1 h)

lemma e19_ineq {m i : ℕ} (hm : 0 < m) (hmi : m < i) :
    1 / (i:ℝ) + 1 / (i:ℝ)^2 < 1 / (m:ℝ) := by
  have hm' : (0:ℝ) < m := by exact_mod_cast hm
  have hi' : (0:ℝ) < i := by exact_mod_cast (lt_trans hm hmi)
  have hi0 : (i:ℝ) ≠ 0 := hi'.ne'
  have hmi' : m + 1 ≤ i := hmi
  have h1 : (m:ℝ) + 1 ≤ i := by exact_mod_cast hmi'
  have e : 1 / (i:ℝ) + 1 / (i:ℝ)^2 = ((i:ℝ) + 1) / (i:ℝ)^2 := by
    field_simp
  rw [e, div_lt_div_iff₀ (by positivity) hm']
  nlinarith [mul_nonneg (by positivity : (0:ℝ) ≤ (i:ℝ) + 1) (sub_nonneg.2 h1)]

lemma e19_col_iff {i : ℕ} {y : ℝ} :
    y ∈ example1619Col i ↔ y = 1 / (i:ℝ) ∨ ∃ j : ℕ, i^2 ≤ j ∧ y = 1 / (i:ℝ) + 1 / (j:ℝ) :=
  Iff.rfl

lemma e19_iso_iff {y : ℝ} :
    y ∈ example1619Iso ↔ ∃ i j : ℕ, 0 < i ∧ i^2 ≤ j ∧ y = 1 / (i:ℝ) + 1 / (j:ℝ) :=
  Iff.rfl

lemma e19_col_bounds {i : ℕ} (hi : 0 < i) {y : ℝ} (hy : y ∈ example1619Col i) :
    1 / (i:ℝ) ≤ y ∧ y ≤ 1 / (i:ℝ) + 1 / (i:ℝ)^2 := by
  have hi' : (0:ℝ) < i := by exact_mod_cast hi
  have hsq : (0:ℝ) < (i:ℝ)^2 := pow_pos hi' 2
  rcases e19_col_iff.1 hy with h | ⟨j, hj, h⟩
  · rw [h]
    have : (0:ℝ) ≤ 1 / (i:ℝ)^2 := by positivity
    constructor <;> linarith
  · have hjr : (i:ℝ)^2 ≤ (j:ℝ) := by exact_mod_cast hj
    have h2 : 1 / (j:ℝ) ≤ 1 / (i:ℝ)^2 := one_div_le_one_div_of_le hsq hjr
    have h3 : (0:ℝ) ≤ 1 / (j:ℝ) := by positivity
    rw [h]
    constructor <;> linarith

lemma e19_iso_pos {y : ℝ} (hy : y ∈ example1619Iso) : 0 < y := by
  obtain ⟨i, j, hi, _, rfl⟩ := e19_iso_iff.1 hy
  have : (0:ℝ) ≤ 1 / (j:ℝ) := by positivity
  linarith [e19_recip_pos hi]

lemma e19_iso_ne_recip {y : ℝ} (hy : y ∈ example1619Iso) (m : ℕ) : y ≠ 1 / (m:ℝ) := by
  intro h
  have hpos := e19_iso_pos hy
  rcases Nat.eq_zero_or_pos m with hm | hm
  · subst hm
    rw [Nat.cast_zero, div_zero] at h
    linarith
  · obtain ⟨i, j, hi, hij, hyeq⟩ := e19_iso_iff.1 hy
    have hi' : (0:ℝ) < i := by exact_mod_cast hi
    have hjr : (i:ℝ)^2 ≤ (j:ℝ) := by exact_mod_cast hij
    have h2 : 1 / (j:ℝ) ≤ 1 / (i:ℝ)^2 := one_div_le_one_div_of_le (pow_pos hi' 2) hjr
    have hjpos : (0:ℝ) < j := lt_of_lt_of_le (pow_pos hi' 2) hjr
    have h3 : (0:ℝ) < 1 / (j:ℝ) := one_div_pos.2 hjpos
    have hlt : 1 / (i:ℝ) < 1 / (m:ℝ) := by linarith
    have hi'' : (0:ℝ) < i := by exact_mod_cast hi
    have hm'' : (0:ℝ) < m := by exact_mod_cast hm
    have hmi : m < i := by exact_mod_cast (one_div_lt_one_div hi'' hm'').1 hlt
  
    have := e19_ineq hm hmi
    linarith

lemma e19_col_disjoint {i k : ℕ} (hi : 0 < i) (hk : 0 < k) (hik : i ≠ k) :
    Disjoint (example1619Col i) (example1619Col k) := by
  rw [Set.disjoint_left]
  intro y hyi hyk
  rcases lt_or_gt_of_ne hik with h | h
  · have h1 := (e19_col_bounds hk hyk).2
    have h2 := (e19_col_bounds hi hyi).1
    have h3 := e19_ineq hi h
    linarith
  · have h1 := (e19_col_bounds hi hyi).2
    have h2 := (e19_col_bounds hk hyk).1
    have h3 := e19_ineq hk h
    linarith

lemma e19_recip_col_eq {m i : ℕ} (hm : 0 < m) (hi : 0 < i)
    (h : 1 / (m:ℝ) ∈ example1619Col i) : i = m := by
  by_contra hne
  exact Set.disjoint_left.1 (e19_col_disjoint hi hm hne) h (e19_col_iff.2 (Or.inl rfl))

lemma e19_iso_eq {a b i j : ℕ} (ha : 0 < a) (hi : 0 < i) (hb : a^2 ≤ b) (hj : i^2 ≤ j)
    (h : 1 / (a:ℝ) + 1 / (b:ℝ) = 1 / (i:ℝ) + 1 / (j:ℝ)) : a = i ∧ b = j := by
  have hA : 1 / (a:ℝ) + 1 / (b:ℝ) ∈ example1619Col a := e19_col_iff.2 (Or.inr ⟨b, hb, rfl⟩)
  have hI : 1 / (a:ℝ) + 1 / (b:ℝ) ∈ example1619Col i := by
    rw [h]; exact e19_col_iff.2 (Or.inr ⟨j, hj, rfl⟩)
  have hai : a = i := by
    by_contra hne
    exact Set.disjoint_left.1 (e19_col_disjoint ha hi hne) hA hI
  subst hai
  refine ⟨rfl, ?_⟩
  exact e19_recip_inj (add_left_cancel h)

lemma e19_col_subset {i : ℕ} (hi : 0 < i) : example1619Col i ⊆ example1619Set :=
  fun _ hy => Set.mem_union_right _ (Set.mem_iUnion.2 ⟨⟨i, hi⟩, hy⟩)

lemma e19_set_classify {y : ℝ} (hy : y ∈ example1619Set) :
    y = 0 ∨ ∃ i : ℕ, 0 < i ∧ y ∈ example1619Col i := by
  rcases hy with h | h
  · exact Or.inl h
  · obtain ⟨⟨i, hi⟩, hyi⟩ := Set.mem_iUnion.1 h
    exact Or.inr ⟨i, hi, hyi⟩

lemma e19_iso_of_set {y : ℝ} (hy : y ∈ example1619Set) (h0 : y ≠ 0)
    (h1 : ∀ m : ℕ, 0 < m → y ≠ 1 / (m:ℝ)) : y ∈ example1619Iso := by
  rcases e19_set_classify hy with h | ⟨i, hi, hyi⟩
  · exact absurd h h0
  · rcases e19_col_iff.1 hyi with h' | ⟨j, hj, h'⟩
    · exact absurd h' (h1 i hi)
    · exact e19_iso_iff.2 ⟨i, j, hi, hj, h'⟩

lemma e19_iso_mem_col {y : ℝ} (hy : y ∈ example1619Iso) :
    ∃ a : ℕ, 0 < a ∧ y ∈ example1619Col a := by
  obtain ⟨i, j, hi, hj, rfl⟩ := e19_iso_iff.1 hy
  exact ⟨i, hi, e19_col_iff.2 (Or.inr ⟨j, hj, rfl⟩)⟩

lemma e19_iso_col_pos {y : ℝ} {i : ℕ} (hy : y ∈ example1619Iso) (hi : y ∈ example1619Col i) :
    0 < i := by
  rcases Nat.eq_zero_or_pos i with h | h
  · subst h
    exfalso
    rcases e19_col_iff.1 hi with h' | ⟨j, _, h'⟩
    · simp only [Nat.cast_zero, div_zero] at h'
      linarith [e19_iso_pos hy]
    · simp only [Nat.cast_zero, div_zero, zero_add] at h'
      exact e19_iso_ne_recip hy j h'
  · exact h

lemma e19_iso_not_col_zero {y : ℝ} (hy : y ∈ example1619Iso) : y ∉ example1619Col 0 :=
  fun h => lt_irrefl 0 (e19_iso_col_pos hy h)

lemma e19_tail_avoid (m : ℕ) (P : Set ℝ) (hP : P.Finite) :
    ∃ N : ℕ, ∀ j : ℕ, N ≤ j → 1 / (m:ℝ) + 1 / (j:ℝ) ∉ P := by
  have hinj : Set.InjOn (fun j : ℕ => 1 / (m:ℝ) + 1 / (j:ℝ))
      ((fun j : ℕ => 1 / (m:ℝ) + 1 / (j:ℝ)) ⁻¹' P) := by
    intro a _ b _ hab
    have hab' : 1 / (m:ℝ) + 1 / (a:ℝ) = 1 / (m:ℝ) + 1 / (b:ℝ) := hab
    exact e19_recip_inj (add_left_cancel hab')
  obtain ⟨N, hN⟩ := (Set.Finite.preimage hinj hP).bddAbove
  refine ⟨N + 1, fun j hj hmem => ?_⟩
  have := hN (show j ∈ (fun j : ℕ => 1 / (m:ℝ) + 1 / (j:ℝ)) ⁻¹' P from hmem)
  omega

lemma e19_inter_empty {α : Type*} {A B : Set α} (h : ∀ w, w ∈ A → w ∈ B → False) :
    A ∩ B = ∅ := by
  ext w
  simp only [Set.mem_inter_iff, Set.mem_empty_iff_false, iff_false, not_and]
  exact fun hA hB => h w hA hB

end Aux

/-! ### The neighbourhood sets -/

section Nbhd

/-- `{1/i} ∪ {1/i + 1/j : j ≥ k}`. -/
def T19 (i k : ℕ) : Set Example1619Space :=
  {w | w.1 = 1 / (i:ℝ) ∨ ∃ j : ℕ, k ≤ j ∧ w.1 = 1 / (i:ℝ) + 1 / (j:ℝ)}

/-- Removing the columns `X_i` (`i ∈ I`) and the finite sets `P i` from `X`. -/
def V19 (I : Set ℕ) (P : ℕ → Set ℝ) : Set Example1619Space :=
  {w | (∀ i ∈ I, w.1 ∉ example1619Col i) ∧ ∀ i, w.1 ∉ P i}

lemma T19_mem_iff {i k : ℕ} {w : Example1619Space} :
    w ∈ T19 i k ↔ w.1 = 1 / (i:ℝ) ∨ ∃ j : ℕ, k ≤ j ∧ w.1 = 1 / (i:ℝ) + 1 / (j:ℝ) :=
  Iff.rfl

lemma V19_mem_iff {I : Set ℕ} {P : ℕ → Set ℝ} {w : Example1619Space} :
    w ∈ V19 I P ↔ (∀ i ∈ I, w.1 ∉ example1619Col i) ∧ ∀ i, w.1 ∉ P i :=
  Iff.rfl

lemma T19_col {i k : ℕ} (hk : i^2 ≤ k) {w : Example1619Space} (hw : w ∈ T19 i k) :
    w.1 ∈ example1619Col i := by
  rcases T19_mem_iff.1 hw with h | ⟨j, hj, h⟩
  · exact e19_col_iff.2 (Or.inl h)
  · exact e19_col_iff.2 (Or.inr ⟨j, le_trans hk hj, h⟩)

lemma T19_mono {i k₁ k₂ : ℕ} (h : k₁ ≤ k₂) : T19 i k₂ ⊆ T19 i k₁ := by
  intro w hw
  rcases T19_mem_iff.1 hw with h' | ⟨j, hj, h'⟩
  · exact T19_mem_iff.2 (Or.inl h')
  · exact T19_mem_iff.2 (Or.inr ⟨j, le_trans h hj, h'⟩)

lemma V19_not_col {I : Set ℕ} {P : ℕ → Set ℝ} {w : Example1619Space} (hw : w ∈ V19 I P)
    {i : ℕ} (hi : i ∈ I) : w.1 ∉ example1619Col i :=
  (V19_mem_iff.1 hw).1 i hi

lemma V19_not_P {I : Set ℕ} {P : ℕ → Set ℝ} {w : Example1619Space} (hw : w ∈ V19 I P)
    (i : ℕ) : w.1 ∉ P i :=
  (V19_mem_iff.1 hw).2 i

lemma V19_zero_mem {w : Example1619Space} {I : Set ℕ} {P : ℕ → Set ℝ} (h0 : w.1 = 0)
    (hIpos : ∀ i ∈ I, 0 < i)
    (hP : ∀ i, (P i).Finite ∧ P i ⊆ example1619Iso ∩ example1619Col i) :
    w ∈ V19 I P := by
  refine V19_mem_iff.2 ⟨fun i hi hcol => ?_, fun i hPi => ?_⟩
  · have h1 := (e19_col_bounds (hIpos i hi) hcol).1
    have h2 := e19_recip_pos (hIpos i hi)
    linarith
  · have h1 := e19_iso_pos ((hP i).2 hPi).1
    linarith

lemma nbhd_mem_V19 {z : Example1619Space} (hz : z.1 = 0) (I : Set ℕ) (hI : I.Finite)
    (hIpos : ∀ i ∈ I, 0 < i) (P : ℕ → Set ℝ)
    (hP : ∀ i, (P i).Finite ∧ P i ⊆ example1619Iso ∩ example1619Col i) :
    V19 I P ∈ example1619Nbhd z := by
  simp only [example1619Nbhd, Set.mem_ofPred_eq]
  exact Or.inl ⟨hz, I, hI, hIpos, P, hP, rfl⟩

lemma nbhd_mem_T19 {z : Example1619Space} {i : ℕ} (hi : 0 < i) (hz : z.1 = 1 / (i:ℝ))
    (k : ℕ) (hk : i^2 ≤ k) : T19 i k ∈ example1619Nbhd z := by
  simp only [example1619Nbhd, Set.mem_ofPred_eq]
  exact Or.inr (Or.inl ⟨i, hi, hz, k, hk, rfl⟩)

lemma nbhd_eq_single {z : Example1619Space} (h0 : z.1 ≠ 0)
    (h1 : ¬ ∃ m : ℕ, 0 < m ∧ z.1 = 1 / (m:ℝ)) :
    example1619Nbhd z = {({z} : Set Example1619Space)} := by
  ext U
  simp only [example1619Nbhd, Set.mem_ofPred_eq, Set.mem_singleton_iff]
  constructor
  · rintro (⟨h, -⟩ | ⟨i, hi, hzi, -⟩ | ⟨-, -, hU⟩)
    · exact absurd h h0
    · exact absurd ⟨i, hi, hzi⟩ h1
    · exact hU
  · rintro rfl
    exact Or.inr (Or.inr ⟨h0, h1, rfl⟩)

lemma nbhd_zero_form {x : Example1619Space} (hx : x.1 = 0) {V : Set Example1619Space}
    (hV : V ∈ example1619Nbhd x) :
    ∃ I : Set ℕ, I.Finite ∧ (∀ i ∈ I, 0 < i) ∧ ∃ P : ℕ → Set ℝ,
      (∀ i, (P i).Finite ∧ P i ⊆ example1619Iso ∩ example1619Col i) ∧ V = V19 I P := by
  simp only [example1619Nbhd, Set.mem_ofPred_eq] at hV
  rcases hV with ⟨-, I, hI, hIpos, P, hP, hVeq⟩ | ⟨i, hi, hxi, -⟩ | ⟨h, -⟩
  · exact ⟨I, hI, hIpos, P, hP, hVeq⟩
  · exfalso
    linarith [e19_recip_pos hi]
  · exact absurd hx h

lemma nbhd_recip_form {x : Example1619Space} {m : ℕ} (hm : 0 < m) (hxm : x.1 = 1 / (m:ℝ))
    {U : Set Example1619Space} (hU : U ∈ example1619Nbhd x) :
    ∃ k : ℕ, m^2 ≤ k ∧ U = T19 m k := by
  simp only [example1619Nbhd, Set.mem_ofPred_eq] at hU
  rcases hU with ⟨h0, -⟩ | ⟨i, hi, hxi, k, hk, hUeq⟩ | ⟨h0, h1, -⟩
  · exfalso
    linarith [e19_recip_pos hm]
  · have hii : i = m := e19_recip_inj (hxi.symm.trans hxm)
    subst hii
    exact ⟨k, hk, hUeq⟩
  · exact absurd ⟨m, hm, hxm⟩ h1

lemma T19_sub_of_nbhd {x : Example1619Space} {i : ℕ} (hi : 0 < i) (hxi : x.1 = 1 / (i:ℝ))
    {V : Set Example1619Space} (hV : V ∈ example1619Nbhd x) :
    ∃ k : ℕ, T19 i k ⊆ V := by
  simp only [example1619Nbhd, Set.mem_ofPred_eq] at hV
  rcases hV with ⟨h0, -⟩ | ⟨i', hi', hxi', k, hk, hVeq⟩ | ⟨h0, h1, -⟩
  · exfalso
    linarith [e19_recip_pos hi]
  · have hii : i' = i := e19_recip_inj (hxi'.symm.trans hxi)
    subst hii
    exact ⟨k, fun w hw => by rw [hVeq]; exact hw⟩
  · exact absurd ⟨i, hi, hxi⟩ h1

lemma nbhd_mem_self {x : Example1619Space} {U : Set Example1619Space}
    (hU : U ∈ example1619Nbhd x) : x ∈ U := by
  simp only [example1619Nbhd, Set.mem_ofPred_eq] at hU
  rcases hU with ⟨h0, I, hI, hIpos, P, hP, hUeq⟩ | ⟨i, hi, hxi, k, hk, hUeq⟩ | ⟨h0, h1, hUeq⟩
  · rw [hUeq]
    exact V19_zero_mem h0 hIpos hP
  · rw [hUeq]
    exact Or.inl hxi
  · rw [hUeq]
    exact Set.mem_singleton x

lemma nbhd_trans_aux (x y : Example1619Space) (U : Set Example1619Space) (hxU : x ∈ U)
    (hU : U ∈ example1619Nbhd y) : ∃ V ∈ example1619Nbhd x, V ⊆ U := by
  simp only [example1619Nbhd, Set.mem_ofPred_eq] at hU
  rcases hU with ⟨hy0, I, hI, hIpos, P, hP, hUeq⟩ | ⟨i, hi, hyi, k, hk, hUeq⟩ | ⟨hy0, hy1, hUeq⟩
  · obtain rfl : U = V19 I P := hUeq
    have hxU' : (∀ i ∈ I, x.1 ∉ example1619Col i) ∧ ∀ i, x.1 ∉ P i := hxU
    by_cases hx0 : x.1 = 0
    · exact ⟨V19 I P, nbhd_mem_V19 hx0 I hI hIpos P hP, fun w hw => hw⟩
    · by_cases hr : ∃ m : ℕ, 0 < m ∧ x.1 = 1 / (m:ℝ)
      · obtain ⟨m, hm, hxm⟩ := hr
        obtain ⟨N, hN⟩ := e19_tail_avoid m (P m) (hP m).1
        refine ⟨T19 m (m^2 + N), nbhd_mem_T19 hm hxm (m^2 + N) (Nat.le_add_right _ _), ?_⟩
        intro w hw
        have hwcol : w.1 ∈ example1619Col m := T19_col (Nat.le_add_right _ _) hw
        refine V19_mem_iff.2 ⟨fun i hi hcol => ?_, fun i hPi => ?_⟩
        · have him : i ≠ m := fun h =>
            hxU'.1 i hi (by rw [hxm, h]; exact e19_col_iff.2 (Or.inl rfl))
          exact Set.disjoint_left.1 (e19_col_disjoint hm (hIpos i hi) (Ne.symm him)) hwcol hcol
        · by_cases him : i = m
          · rw [him] at hPi
            rcases T19_mem_iff.1 hw with hw1 | ⟨j, hj, hwj⟩
            · exact e19_iso_ne_recip ((hP m).2 hPi).1 m hw1
            · exact hN j (le_trans (Nat.le_add_left N (m^2)) hj) (by rw [← hwj]; exact hPi)
          · have hcolI := ((hP i).2 hPi).2
            have hi0 := e19_iso_col_pos ((hP i).2 hPi).1 hcolI
            exact Set.disjoint_left.1 (e19_col_disjoint hm hi0 (Ne.symm him)) hwcol hcolI
      · refine ⟨{x}, ?_, Set.singleton_subset_iff.2 hxU⟩
        rw [nbhd_eq_single hx0 hr]
        exact Set.mem_singleton _
  · obtain rfl : U = T19 i k := hUeq
    have hxU' : x.1 = 1 / (i:ℝ) ∨ ∃ j : ℕ, k ≤ j ∧ x.1 = 1 / (i:ℝ) + 1 / (j:ℝ) := hxU
    rcases hxU' with hxi | ⟨j, hj, hxj⟩
    · exact ⟨T19 i k, nbhd_mem_T19 hi hxi k hk, fun w hw => hw⟩
    · have hiso : x.1 ∈ example1619Iso := e19_iso_iff.2 ⟨i, j, hi, le_trans hk hj, hxj⟩
      have hn := nbhd_eq_single (e19_iso_pos hiso).ne'
        (fun ⟨m, _, hm⟩ => e19_iso_ne_recip hiso m hm)
      refine ⟨{x}, ?_, Set.singleton_subset_iff.2 hxU⟩
      rw [hn]
      exact Set.mem_singleton _
  · obtain rfl : U = {y} := hUeq
    have hxy : x = y := Set.mem_singleton_iff.1 hxU
    subst hxy
    refine ⟨{x}, ?_, subset_rfl⟩
    rw [nbhd_eq_single hy0 hy1]
    exact Set.mem_singleton _

lemma nbhd_inter_aux (x : Example1619Space) (U₁ U₂ : Set Example1619Space)
    (h₁ : U₁ ∈ example1619Nbhd x) (h₂ : U₂ ∈ example1619Nbhd x) :
    ∃ U ∈ example1619Nbhd x, U ⊆ U₁ ∩ U₂ := by
  by_cases hx0 : x.1 = 0
  · obtain ⟨I₁, hI₁, hpos₁, P₁, hP₁, rfl⟩ := nbhd_zero_form hx0 h₁
    obtain ⟨I₂, hI₂, hpos₂, P₂, hP₂, rfl⟩ := nbhd_zero_form hx0 h₂
    refine ⟨V19 (I₁ ∪ I₂) (fun i => P₁ i ∪ P₂ i),
      nbhd_mem_V19 hx0 (I₁ ∪ I₂) (hI₁.union hI₂) ?_ (fun i => P₁ i ∪ P₂ i) ?_, ?_⟩
    · intro i hi
      rcases hi with h | h
      · exact hpos₁ i h
      · exact hpos₂ i h
    · intro i
      exact ⟨(hP₁ i).1.union (hP₂ i).1, Set.union_subset (hP₁ i).2 (hP₂ i).2⟩
    · intro w hw
      obtain ⟨hw1, hw2⟩ := hw
      exact ⟨V19_mem_iff.2 ⟨fun i hi => hw1 i (Or.inl hi), fun i h => hw2 i (Or.inl h)⟩,
        V19_mem_iff.2 ⟨fun i hi => hw1 i (Or.inr hi), fun i h => hw2 i (Or.inr h)⟩⟩
  · by_cases hr : ∃ m : ℕ, 0 < m ∧ x.1 = 1 / (m:ℝ)
    · obtain ⟨m, hm, hxm⟩ := hr
      obtain ⟨k₁, hk₁, rfl⟩ := nbhd_recip_form hm hxm h₁
      obtain ⟨k₂, hk₂, rfl⟩ := nbhd_recip_form hm hxm h₂
      refine ⟨T19 m (max k₁ k₂), nbhd_mem_T19 hm hxm _ (le_trans hk₁ (le_max_left _ _)), ?_⟩
      exact Set.subset_inter (T19_mono (le_max_left _ _)) (T19_mono (le_max_right _ _))
    · have hn := nbhd_eq_single hx0 hr
      rw [hn, Set.mem_singleton_iff] at h₁ h₂
      refine ⟨{x}, ?_, ?_⟩
      · rw [hn]
        exact Set.mem_singleton _
      · rw [h₁, h₂]
        exact Set.subset_inter subset_rfl subset_rfl

lemma e19_sep_symm {x y : Example1619Space}
    (h : ∃ U ∈ example1619Nbhd y, ∃ V ∈ example1619Nbhd x, U ∩ V = ∅) :
    ∃ U ∈ example1619Nbhd x, ∃ V ∈ example1619Nbhd y, U ∩ V = ∅ := by
  obtain ⟨U, hU, V, hV, huv⟩ := h
  exact ⟨V, hV, U, hU, by rw [Set.inter_comm]; exact huv⟩

lemma e19_sep_zero_recip {x y : Example1619Space} (hx : x.1 = 0) {j : ℕ} (hj : 0 < j)
    (hy : y.1 = 1 / (j:ℝ)) :
    ∃ U ∈ example1619Nbhd x, ∃ V ∈ example1619Nbhd y, U ∩ V = ∅ := by
  refine ⟨V19 {j} (fun _ => ∅), nbhd_mem_V19 hx {j} (Set.finite_singleton j)
    (fun i hi => by rw [Set.mem_singleton_iff.1 hi]; exact hj) (fun _ => ∅)
    (fun _ => ⟨Set.finite_empty, Set.empty_subset _⟩),
    T19 j (j^2), nbhd_mem_T19 hj hy (j^2) le_rfl, ?_⟩
  refine e19_inter_empty (fun w hU hV => ?_)
  exact V19_not_col hU (Set.mem_singleton j) (T19_col le_rfl hV)

lemma e19_sep_zero_three {x y : Example1619Space} (hx : x.1 = 0) (hy0 : y.1 ≠ 0)
    (hy1 : ¬ ∃ j : ℕ, 0 < j ∧ y.1 = 1 / (j:ℝ)) :
    ∃ U ∈ example1619Nbhd x, ∃ V ∈ example1619Nbhd y, U ∩ V = ∅ := by
  have hyiso : y.1 ∈ example1619Iso :=
    e19_iso_of_set y.2 hy0 (fun m hm h => hy1 ⟨m, hm, h⟩)
  obtain ⟨a, ha, hya⟩ := e19_iso_mem_col hyiso
  have hP : ∀ m : ℕ, ({y.1} ∩ example1619Col m : Set ℝ).Finite ∧
      ({y.1} ∩ example1619Col m : Set ℝ) ⊆ example1619Iso ∩ example1619Col m := fun m =>
    ⟨(Set.finite_singleton y.1).subset Set.inter_subset_left,
      fun t ht => ⟨by rw [Set.mem_singleton_iff.1 ht.1]; exact hyiso, ht.2⟩⟩
  refine ⟨V19 ∅ (fun m => {y.1} ∩ example1619Col m),
    nbhd_mem_V19 hx ∅ Set.finite_empty (fun i hi => absurd hi (by simp))
      (fun m => {y.1} ∩ example1619Col m) hP,
    {y}, ?_, ?_⟩
  · rw [nbhd_eq_single hy0 hy1]
    exact Set.mem_singleton _
  · refine e19_inter_empty (fun w hU hV => ?_)
    have hwy : w = y := Set.mem_singleton_iff.1 hV
    exact V19_not_P hU a ⟨Set.mem_singleton_iff.2 (congrArg Subtype.val hwy), by rw [hwy]; exact hya⟩

lemma e19_sep_recip_recip {x y : Example1619Space} {i j : ℕ} (hi : 0 < i) (hj : 0 < j)
    (hij : i ≠ j) (hx : x.1 = 1 / (i:ℝ)) (hy : y.1 = 1 / (j:ℝ)) :
    ∃ U ∈ example1619Nbhd x, ∃ V ∈ example1619Nbhd y, U ∩ V = ∅ := by
  refine ⟨T19 i (i^2), nbhd_mem_T19 hi hx _ le_rfl, T19 j (j^2),
    nbhd_mem_T19 hj hy _ le_rfl, ?_⟩
  exact e19_inter_empty (fun w hU hV =>
    Set.disjoint_left.1 (e19_col_disjoint hi hj hij) (T19_col le_rfl hU) (T19_col le_rfl hV))

lemma e19_sep_recip_three {x y : Example1619Space} {i : ℕ} (hi : 0 < i) (hx : x.1 = 1 / (i:ℝ))
    (hy0 : y.1 ≠ 0) (hy1 : ¬ ∃ j : ℕ, 0 < j ∧ y.1 = 1 / (j:ℝ)) :
    ∃ U ∈ example1619Nbhd x, ∃ V ∈ example1619Nbhd y, U ∩ V = ∅ := by
  have hyiso : y.1 ∈ example1619Iso :=
    e19_iso_of_set y.2 hy0 (fun m hm h => hy1 ⟨m, hm, h⟩)
  obtain ⟨a, b, ha, hab, hyab⟩ := e19_iso_iff.1 hyiso
  have hk : i^2 ≤ i^2 + b + 1 := le_trans (Nat.le_add_right (i^2) b) (Nat.le_succ _)
  refine ⟨T19 i (i^2 + b + 1), nbhd_mem_T19 hi hx _ hk, {y}, ?_, ?_⟩
  · rw [nbhd_eq_single hy0 hy1]
    exact Set.mem_singleton _
  · refine e19_inter_empty (fun w hU hV => ?_)
    have hwy : w = y := Set.mem_singleton_iff.1 hV
    rcases T19_mem_iff.1 hU with h1 | ⟨j, hj, h2⟩
    · exact e19_iso_ne_recip hyiso i ((congrArg Subtype.val hwy).symm.trans h1)
    · have heq : 1 / (a:ℝ) + 1 / (b:ℝ) = 1 / (i:ℝ) + 1 / (j:ℝ) :=
        hyab.symm.trans ((congrArg Subtype.val hwy).symm.trans h2)
      have hij2 : i^2 ≤ j := le_trans hk hj
      have hbj := (e19_iso_eq ha hi hab hij2 heq).2
      rw [← hbj] at hj
      omega

lemma e19_sep_three_three {x y : Example1619Space} (hx0 : x.1 ≠ 0)
    (hx1 : ¬ ∃ i : ℕ, 0 < i ∧ x.1 = 1 / (i:ℝ)) (hy0 : y.1 ≠ 0)
    (hy1 : ¬ ∃ j : ℕ, 0 < j ∧ y.1 = 1 / (j:ℝ)) (hxy : x ≠ y) :
    ∃ U ∈ example1619Nbhd x, ∃ V ∈ example1619Nbhd y, U ∩ V = ∅ := by
  refine ⟨{x}, ?_, {y}, ?_, ?_⟩
  · rw [nbhd_eq_single hx0 hx1]
    exact Set.mem_singleton _
  · rw [nbhd_eq_single hy0 hy1]
    exact Set.mem_singleton _
  · refine e19_inter_empty (fun w hU hV => ?_)
    exact hxy ((Set.mem_singleton_iff.1 hU).symm.trans (Set.mem_singleton_iff.1 hV))

lemma nbhd_separated_aux' (x y : Example1619Space) (hxy : x ≠ y) :
    ∃ U ∈ example1619Nbhd x, ∃ V ∈ example1619Nbhd y, U ∩ V = ∅ := by
  by_cases hx0 : x.1 = 0
  · by_cases hy0 : y.1 = 0
    · exact absurd (Subtype.ext (hx0.trans hy0.symm)) hxy
    · by_cases hyr : ∃ j : ℕ, 0 < j ∧ y.1 = 1 / (j:ℝ)
      · obtain ⟨j, hj, hyj⟩ := hyr
        exact e19_sep_zero_recip hx0 hj hyj
      · exact e19_sep_zero_three hx0 hy0 hyr
  · by_cases hxr : ∃ i : ℕ, 0 < i ∧ x.1 = 1 / (i:ℝ)
    · obtain ⟨i, hi, hxi⟩ := hxr
      by_cases hy0 : y.1 = 0
      · exact e19_sep_symm (e19_sep_zero_recip hy0 hi hxi)
      · by_cases hyr : ∃ j : ℕ, 0 < j ∧ y.1 = 1 / (j:ℝ)
        · obtain ⟨j, hj, hyj⟩ := hyr
          by_cases hij : i = j
          · subst hij
            exact absurd (Subtype.ext (hxi.trans hyj.symm)) hxy
          · exact e19_sep_recip_recip hi hj hij hxi hyj
        · exact e19_sep_recip_three hi hxi hy0 hyr
    · by_cases hy0 : y.1 = 0
      · exact e19_sep_symm (e19_sep_zero_three hy0 hx0 hxr)
      · by_cases hyr : ∃ j : ℕ, 0 < j ∧ y.1 = 1 / (j:ℝ)
        · obtain ⟨j, hj, hyj⟩ := hyr
          exact e19_sep_symm (e19_sep_recip_three hj hyj hx0 hxr)
        · exact e19_sep_three_three hx0 hxr hy0 hyr hxy

end Nbhd

/-! ### Basic topology of the space -/

section Topo

lemma nbhdAx : NbhdSystemAxioms example1619Nbhd :=
  ⟨fun x => by
      by_cases h0 : x.1 = 0
      · exact ⟨_, nbhd_mem_V19 h0 ∅ Set.finite_empty (fun i hi => absurd hi (by simp))
          (fun _ => ∅) (fun _ => ⟨Set.finite_empty, Set.empty_subset _⟩)⟩
      · by_cases h1 : ∃ m : ℕ, 0 < m ∧ x.1 = 1 / (m:ℝ)
        · obtain ⟨m, hm, hxm⟩ := h1
          exact ⟨_, nbhd_mem_T19 hm hxm (m^2) le_rfl⟩
        · exact ⟨{x}, by rw [nbhd_eq_single h0 h1]; exact Set.mem_singleton _⟩,
    fun x U hU => nbhd_mem_self hU,
    fun x y U hxU hU => nbhd_trans_aux x y U hxU hU,
    fun x U₁ h₁ U₂ h₂ => nbhd_inter_aux x U₁ U₂ h₁ h₂⟩

lemma nbhd_isNbhd {x : Example1619Space} {U : Set Example1619Space}
    (hU : U ∈ example1619Nbhd x) : IsNbhd x U :=
  (nbhdAx.isNbhdSystem x).1 U hU

lemma isOpen_of_mem {x : Example1619Space} {U : Set Example1619Space}
    (hU : U ∈ example1619Nbhd x) : IsOpen U :=
  (nbhd_isNbhd hU).1

lemma nbhd_exists_sub {x : Example1619Space} {U : Set Example1619Space} (hU : IsNbhd x U) :
    ∃ V ∈ example1619Nbhd x, V ⊆ U := by
  obtain ⟨V, hV, -, hVU⟩ := (nbhdAx.isNbhdSystem x).2 U hU
  exact ⟨V, hV, hVU⟩

lemma nbhd_disj_aux (z : Example1619Space) {U : Set Example1619Space}
    (hU : U ∈ example1619Nbhd z) (w : Example1619Space) (hw : w ∉ U) :
    ∃ V ∈ example1619Nbhd w, V ∩ U = ∅ := by
  by_cases hz0 : z.1 = 0
  · obtain ⟨I, hI, hIpos, P, hP, rfl⟩ := nbhd_zero_form hz0 hU
    by_cases hw0 : w.1 = 0
    · exact absurd (V19_zero_mem hw0 hIpos hP) hw
    · by_cases hwr : ∃ m : ℕ, 0 < m ∧ w.1 = 1 / (m:ℝ)
      · obtain ⟨m, hm, hwm⟩ := hwr
        have hmI : m ∈ I := by
          by_contra hmI
          apply hw
          refine V19_mem_iff.2 ⟨fun i hi hcol => ?_, fun i hPi => ?_⟩
          · have him : i ≠ m := fun h => hmI (h ▸ hi)
            exact Set.disjoint_left.1 (e19_col_disjoint (hIpos i hi) hm him) hcol
              (e19_col_iff.2 (Or.inl hwm))
          · by_cases him : i = m
            · rw [him] at hPi
              exact e19_iso_ne_recip ((hP m).2 hPi).1 m hwm
            · have hcolI := ((hP i).2 hPi).2
              have hi0 := e19_iso_col_pos ((hP i).2 hPi).1 hcolI
              exact Set.disjoint_left.1 (e19_col_disjoint hm hi0 (Ne.symm him))
                (e19_col_iff.2 (Or.inl hwm)) hcolI
        refine ⟨T19 m (m^2), nbhd_mem_T19 hm hwm (m^2) le_rfl, e19_inter_empty (fun v hv hvU => ?_)⟩
        exact V19_not_col hvU hmI (T19_col le_rfl hv)
      · refine ⟨{w}, ?_, e19_inter_empty (fun v hv hvU => ?_)⟩
        · rw [nbhd_eq_single hw0 hwr]
          exact Set.mem_singleton _
        · have hvw : v = w := Set.mem_singleton_iff.1 hv
          rw [hvw] at hvU
          exact absurd hvU hw
  · simp only [example1619Nbhd, Set.mem_ofPred_eq] at hU
    by_cases hzr : ∃ i : ℕ, 0 < i ∧ z.1 = 1 / (i:ℝ)
    · obtain ⟨i, hi, hzi⟩ := hzr
      rcases hU with ⟨h0, -⟩ | ⟨i', hi', hzi', k, hk, hUeq⟩ | ⟨h0, h1, -⟩
      · exact absurd h0 hz0
      · obtain rfl : U = T19 i' k := hUeq
        have hii : i' = i := e19_recip_inj (hzi'.symm.trans hzi)
        subst hii
        by_cases hw0 : w.1 = 0
        · refine ⟨V19 {i'} (fun _ => ∅), nbhd_mem_V19 hw0 {i'} (Set.finite_singleton i')
            (fun m hm => by rw [Set.mem_singleton_iff.1 hm]; exact hi') (fun _ => ∅)
            (fun _ => ⟨Set.finite_empty, Set.empty_subset _⟩), ?_⟩
          exact e19_inter_empty (fun v hv hvT =>
            V19_not_col hv (Set.mem_singleton i') (T19_col hk hvT))
        · by_cases hwr : ∃ m : ℕ, 0 < m ∧ w.1 = 1 / (m:ℝ)
          · obtain ⟨m, hm, hwm⟩ := hwr
            have hmi : m ≠ i' := by
              rintro rfl
              exact hw (T19_mem_iff.2 (Or.inl hwm))
            refine ⟨T19 m (m^2), nbhd_mem_T19 hm hwm (m^2) le_rfl,
              e19_inter_empty (fun v hv hvT => ?_)⟩
            exact Set.disjoint_left.1 (e19_col_disjoint hm hi' hmi) (T19_col le_rfl hv)
              (T19_col hk hvT)
          · refine ⟨{w}, ?_, e19_inter_empty (fun v hv hvT => ?_)⟩
            · rw [nbhd_eq_single hw0 hwr]
              exact Set.mem_singleton _
            · have hvw : v = w := Set.mem_singleton_iff.1 hv
              rw [hvw] at hvT
              exact absurd hvT hw
      · exact absurd ⟨i, hi, hzi⟩ h1
    · rcases hU with ⟨h0, -⟩ | ⟨i, hi, hzi, -⟩ | ⟨-, -, hUeq⟩
      · exact absurd h0 hz0
      · exact absurd ⟨i, hi, hzi⟩ hzr
      · obtain rfl : U = {z} := hUeq
        have hwz : w ≠ z := fun h => hw (by rw [h]; exact Set.mem_singleton z)
        obtain ⟨U', hU', V', hV', hUV⟩ := nbhd_separated_aux' w z hwz
        refine ⟨U', hU', e19_inter_empty (fun v hv hvz => ?_)⟩
        have hvz' : v = z := Set.mem_singleton_iff.1 hvz
        have hzmem : z ∈ U' ∩ V' := ⟨by rw [← hvz']; exact hv, nbhd_mem_self hV'⟩
        rw [hUV] at hzmem
        simp at hzmem

lemma nbhd_isClosed_aux {z : Example1619Space} {U : Set Example1619Space}
    (hU : U ∈ example1619Nbhd z) : IsClosed U := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_exists_isNbhd_subset]
  intro w hw
  obtain ⟨V, hV, hVU⟩ := nbhd_disj_aux z hU w hw
  refine ⟨V, nbhd_isNbhd hV, fun v hv hvU => ?_⟩
  have hmem : v ∈ V ∩ U := ⟨hv, hvU⟩
  rw [hVU] at hmem
  simp at hmem

lemma t1_aux : T1Space Example1619Space := by
  rw [t1Space_iff_exists_open]
  intro x y hxy
  obtain ⟨U, hU, V, hV, hUV⟩ := nbhd_separated_aux' x y hxy
  refine ⟨U, isOpen_of_mem hU, nbhd_mem_self hU, ?_⟩
  intro hyU
  have hmem : y ∈ U ∩ V := ⟨hyU, nbhd_mem_self hV⟩
  rw [hUV] at hmem
  simp at hmem

lemma regular_aux : IsRegularSpace Example1619Space := by
  refine ⟨t1_aux, fun x F hF hx => ?_⟩
  obtain ⟨V, hV, hVF⟩ := nbhd_exists_sub (x := x) (U := Fᶜ) ⟨hF.isOpen_compl, hx⟩
  refine ⟨V, Vᶜ, isOpen_of_mem hV, (nbhd_isClosed_aux hV).isOpen_compl, nbhd_mem_self hV,
    fun y hy hyV => hVF hyV hy, ?_⟩
  exact e19_inter_empty (fun w h1 h2 => h2 h1)

lemma countable_col_aux (i : ℕ) : (example1619Col i).Countable := by
  refine Set.Countable.union (Set.countable_singleton _) ?_
  refine Set.Countable.mono ?_ (Set.countable_range (fun j : ℕ => 1 / (i:ℝ) + 1 / (j:ℝ)))
  rintro y ⟨j, _, rfl⟩
  exact ⟨j, rfl⟩

lemma countable_set_aux : example1619Set.Countable := by
  refine Set.Countable.union (Set.countable_singleton _) ?_
  exact Set.countable_iUnion fun i => countable_col_aux i.1

lemma countable_aux : Countable Example1619Space :=
  countable_set_aux.to_subtype

lemma perfectlyNormal_aux : IsPerfectlyNormal Example1619Space := by
  have := countable_aux
  refine ⟨isNormalSpace_of_countable_of_isRegularSpace Example1619Space inferInstance regular_aux,
    fun F hF => ?_⟩
  have hex : ∀ w : Example1619Space, ∃ G : Set Example1619Space,
      IsOpen G ∧ F ⊆ G ∧ (w ∉ F → w ∉ G) := by
    intro w
    by_cases hw : w ∈ F
    · exact ⟨univ, isOpen_univ, fun y _ => mem_univ y, fun h => absurd hw h⟩
    · obtain ⟨V, hV, hVF⟩ := nbhd_exists_sub (x := w) (U := Fᶜ) ⟨hF.isOpen_compl, hw⟩
      exact ⟨Vᶜ, (nbhd_isClosed_aux hV).isOpen_compl, fun y hy hyV => hVF hyV hy,
        fun _ hwV => hwV (nbhd_mem_self hV)⟩
  choose G hGo hFG hwG using hex
  have hEq : F = ⋂ w, G w := by
    apply Set.Subset.antisymm
    · intro y hy
      exact Set.mem_iInter.2 fun w => hFG w hy
    · intro y hy
      by_contra hyF
      exact hwG y hyF (Set.mem_iInter.1 hy y)
  rw [hEq]
  exact IsGδ.iInter_of_isOpen hGo

end Topo

/-! ### The point `0` and sequences -/

section Seq

lemma zero_closure_aux (z : Example1619Space) (hz : z.1 = 0) :
    z ∈ closure {w : Example1619Space | w.1 ≠ 0 ∧ ∀ i : ℕ, 0 < i → w.1 ≠ 1 / (i : ℝ)} := by
  rw [mem_closure_iff_forall_isNbhd]
  intro U hU
  obtain ⟨V, hV, hVU⟩ := nbhd_exists_sub hU
  obtain ⟨I, hI, hIpos, P, hP, rfl⟩ := nbhd_zero_form hz hV
  obtain ⟨N₁, hN₁⟩ := hI.bddAbove
  obtain ⟨m, hm_def⟩ : ∃ m : ℕ, m = N₁ + 1 := ⟨_, rfl⟩
  have hm : 0 < m := by omega
  have hmI : m ∉ I := fun h => by
    have := hN₁ h
    omega
  obtain ⟨N₂, hN₂⟩ := e19_tail_avoid m (P m) (hP m).1
  obtain ⟨j, hj_def⟩ : ∃ j : ℕ, j = m^2 + N₂ := ⟨_, rfl⟩
  have hjm : m^2 ≤ j := by
    rw [hj_def]
    exact Nat.le_add_right _ _
  have hjN : N₂ ≤ j := by
    rw [hj_def]
    exact Nat.le_add_left _ _
  have hwmem : (1:ℝ) / (m:ℝ) + 1 / (j:ℝ) ∈ example1619Col m :=
    e19_col_iff.2 (Or.inr ⟨j, hjm, rfl⟩)
  have hwiso : (1:ℝ) / (m:ℝ) + 1 / (j:ℝ) ∈ example1619Iso :=
    e19_iso_iff.2 ⟨m, j, hm, hjm, rfl⟩
  let w : Example1619Space := ⟨1 / (m:ℝ) + 1 / (j:ℝ), e19_col_subset hm hwmem⟩
  have hwV : w ∈ V19 I P := by
    refine V19_mem_iff.2 ⟨fun i hi hcol => ?_, fun i hPi => ?_⟩
    · have him : i ≠ m := fun h => hmI (h ▸ hi)
      exact Set.disjoint_left.1 (e19_col_disjoint (hIpos i hi) hm him) hcol hwmem
    · by_cases him : i = m
      · rw [him] at hPi
        exact hN₂ j hjN hPi
      · have hcolI := ((hP i).2 hPi).2
        have hi0 := e19_iso_col_pos ((hP i).2 hPi).1 hcolI
        exact Set.disjoint_left.1 (e19_col_disjoint hm hi0 (Ne.symm him)) hwmem hcolI
  refine ⟨w, hVU hwV, ?_⟩
  exact ⟨(e19_iso_pos hwiso).ne', fun i _ => e19_iso_ne_recip hwiso i⟩

lemma not_seqLim_aux (s : ℕ → Example1619Space)
    (hs : ∀ n, s n ∈ {w : Example1619Space | w.1 ≠ 0 ∧ ∀ i : ℕ, 0 < i → w.1 ≠ 1 / (i : ℝ)})
    (z : Example1619Space) (hz : z.1 = 0) : z ∉ seqLim s := by
  intro hlim
  have hT : Tendsto s atTop (𝓝 z) := mem_seqLim_iff.1 hlim
  have hisoS : ∀ n, (s n).1 ∈ example1619Iso := by
    intro n
    have hn : (s n).1 ≠ 0 ∧ ∀ i : ℕ, 0 < i → (s n).1 ≠ 1 / (i : ℝ) := hs n
    exact e19_iso_of_set (s n).2 hn.1 (fun m hm => hn.2 m hm)
  by_cases hA : ∃ m : ℕ, 0 < m ∧ {n | (s n).1 ∈ example1619Col m}.Infinite
  · obtain ⟨m, hm, hinf⟩ := hA
    have hU : V19 {m} (fun _ => ∅) ∈ example1619Nbhd z :=
      nbhd_mem_V19 hz {m} (Set.finite_singleton m)
        (fun i hi => by rw [Set.mem_singleton_iff.1 hi]; exact hm) (fun _ => ∅)
        (fun _ => ⟨Set.finite_empty, Set.empty_subset _⟩)
    have hzU : z ∈ V19 {m} (fun _ => ∅) := nbhd_mem_self hU
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (tendsto_nhds.1 hT _ (isOpen_of_mem hU) hzU)
    apply hinf
    refine (Set.finite_lt_nat N).subset ?_
    intro n hn
    show n < N
    by_contra hnN
    have hsn := hN n (Nat.le_of_not_lt hnN)
    exact V19_not_col hsn (Set.mem_singleton m) hn
  · have hfin : ∀ m : ℕ, {n | (s n).1 ∈ example1619Col m}.Finite := by
      intro m
      by_cases hm : 0 < m
      · by_contra hcon
        exact hA ⟨m, hm, hcon⟩
      · have hm0 : m = 0 := by omega
        subst hm0
        refine Set.finite_empty.subset ?_
        intro n hn
        exact (e19_iso_not_col_zero (hisoS n) hn).elim
    obtain ⟨Pf, hPf⟩ : ∃ Pf : ℕ → Set ℝ,
        ∀ m, Pf m = (fun n => (s n).1) '' {n | (s n).1 ∈ example1619Col m} :=
      ⟨_, fun m => rfl⟩
    have hPfin : ∀ m, (Pf m).Finite ∧ Pf m ⊆ example1619Iso ∩ example1619Col m := by
      intro m
      rw [hPf]
      refine ⟨(hfin m).image _, ?_⟩
      rintro y ⟨n, hn, rfl⟩
      exact ⟨hisoS n, hn⟩
    have hU2 : V19 ∅ Pf ∈ example1619Nbhd z :=
      nbhd_mem_V19 hz ∅ Set.finite_empty (fun i hi => absurd hi (by simp)) Pf hPfin
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.1
      (tendsto_nhds.1 hT _ (isOpen_of_mem hU2) (nbhd_mem_self hU2))
    have hsN := hN N le_rfl
    obtain ⟨a, ha, hacol⟩ := e19_iso_mem_col (hisoS N)
    have hmemPf : (s N).1 ∈ Pf a := by
      rw [hPf]
      exact ⟨N, hacol, rfl⟩
    exact V19_not_P hsN a hmemPf

lemma not_frechet_aux : ¬ IsFrechetSpace Example1619Space := by
  intro h
  have h0 : (0:ℝ) ∈ example1619Set := Set.mem_union_left _ (Set.mem_singleton _)
  let z0 : Example1619Space := ⟨0, h0⟩
  obtain ⟨s, hs, hlim⟩ := h
    {w : Example1619Space | w.1 ≠ 0 ∧ ∀ i : ℕ, 0 < i → w.1 ≠ 1 / (i : ℝ)} z0
    (zero_closure_aux z0 rfl)
  exact not_seqLim_aux s hs z0 rfl hlim

lemma recip_mem_of_closure {A : Set Example1619Space}
    (H : ∀ s : ℕ → Example1619Space, (∀ n, s n ∈ A) → ∀ x ∈ seqLim s, x ∈ A)
    {x : Example1619Space} (hx : x ∈ closure A) {i : ℕ} (hi : 0 < i)
    (hxi : x.1 = 1 / (i:ℝ)) : x ∈ A := by
  have hex : ∀ n : ℕ, ∃ a : Example1619Space, a ∈ A ∧ a ∈ T19 i (i^2 + n) := by
    intro n
    obtain ⟨a, haT, haA⟩ := mem_closure_iff_forall_isNbhd.1 hx _
      (nbhd_isNbhd (nbhd_mem_T19 hi hxi (i^2 + n) (Nat.le_add_right _ _)))
    exact ⟨a, haA, haT⟩
  choose a haA haT using hex
  apply H a haA x
  rw [mem_seqLim_iff, tendsto_nhds]
  intro V hVo hxV
  obtain ⟨V', hV', hV'V⟩ := nbhd_exists_sub (⟨hVo, hxV⟩ : IsNbhd x V)
  obtain ⟨k, hk⟩ := T19_sub_of_nbhd hi hxi hV'
  show ∀ᶠ n in atTop, a n ∈ V
  refine Filter.eventually_atTop.2 ⟨k, fun n hn => hV'V (hk ?_)⟩
  rcases T19_mem_iff.1 (haT n) with h | ⟨j, hj, h⟩
  · exact T19_mem_iff.2 (Or.inl h)
  · exact T19_mem_iff.2 (Or.inr ⟨j, le_trans hn (le_trans (Nat.le_add_left n (i^2)) hj), h⟩)

lemma isSequential_aux : IsSequentialSpace Example1619Space := by
  intro A
  constructor
  · intro hA s hs x hx
    exact hA.mem_of_tendsto (mem_seqLim_iff.1 hx) (Filter.Eventually.of_forall hs)
  · intro H
    rw [← closure_subset_iff_isClosed]
    intro x hx
    by_cases hx0 : x.1 = 0
    · by_contra hxA
      obtain ⟨J, hJdef⟩ : ∃ J : Set ℕ,
          J = {i : ℕ | 0 < i ∧ ∃ w : Example1619Space, w ∈ closure A ∧ w.1 = 1 / (i:ℝ)} :=
        ⟨_, rfl⟩
      have hJ : ∀ i, i ∈ J ↔ (0 < i ∧ ∃ w : Example1619Space, w ∈ closure A ∧ w.1 = 1 / (i:ℝ)) := by
        intro i
        rw [hJdef]
        rfl
      by_cases hJf : J.Finite
      · obtain ⟨Pf, hPf⟩ : ∃ Pf : ℕ → Set ℝ, ∀ i, Pf i = {y | y ∈ example1619Iso ∧
            y ∈ example1619Col i ∧ (∃ w ∈ A, w.1 = y) ∧ i ∉ J} := ⟨_, fun i => rfl⟩
        have hPfin : ∀ i, (Pf i).Finite ∧ Pf i ⊆ example1619Iso ∩ example1619Col i := by
          intro i
          refine ⟨?_, fun y hy => ?_⟩
          · by_cases hiJ : i ∈ J
            · refine Set.finite_empty.subset (fun y hy => ?_)
              rw [hPf] at hy
              exact absurd hiJ hy.2.2.2
            · by_cases hi0 : i = 0
              · refine Set.finite_empty.subset (fun y hy => ?_)
                rw [hPf] at hy
                subst hi0
                exact (e19_iso_not_col_zero hy.1 hy.2.1).elim
              · have hpos : 0 < i := Nat.pos_of_ne_zero hi0
                obtain ⟨p, hp⟩ : ∃ p : Example1619Space, p.1 = 1 / (i:ℝ) :=
                  ⟨⟨_, e19_col_subset hpos (e19_col_iff.2 (Or.inl rfl))⟩, rfl⟩
                have hpc : p ∉ closure A := fun h => hiJ ((hJ i).2 ⟨hpos, p, h, hp⟩)
                have hsep : ∃ o, IsOpen o ∧ p ∈ o ∧ o ∩ A = ∅ := by
                  by_contra hcon
                  apply hpc
                  rw [mem_closure_iff]
                  intro o ho hpo
                  by_contra hne
                  exact hcon ⟨o, ho, hpo, Set.not_nonempty_iff_eq_empty.1 hne⟩
                obtain ⟨o, ho, hpo, hoA⟩ := hsep
                obtain ⟨V', hV', hV'o⟩ := nbhd_exists_sub (⟨ho, hpo⟩ : IsNbhd p o)
                obtain ⟨k, hk⟩ := T19_sub_of_nbhd hpos hp hV'
                refine Set.Finite.subset
                  ((Set.finite_Ico (i^2) k).image (fun j : ℕ => 1 / (i:ℝ) + 1 / (j:ℝ)))
                  (fun y hy => ?_)
                rw [hPf] at hy
                obtain ⟨hyiso, hycol, ⟨w, hwA, hwy⟩, -⟩ := hy
                have hwT : w ∉ T19 i k := fun h => by
                  have hwo : w ∈ o ∩ A := ⟨hV'o (hk h), hwA⟩
                  rw [hoA] at hwo
                  simp at hwo
                rcases e19_col_iff.1 hycol with h1 | ⟨j, hj, h2⟩
                · exact absurd h1 (e19_iso_ne_recip hyiso i)
                · refine ⟨j, ⟨hj, ?_⟩, h2.symm⟩
                  by_contra hjk
                  exact hwT (T19_mem_iff.2 (Or.inr ⟨j, not_lt.1 hjk, hwy.trans h2⟩))
          · rw [hPf] at hy
            exact ⟨hy.1, hy.2.1⟩
        have hVfin : V19 J Pf ∈ example1619Nbhd x :=
          nbhd_mem_V19 hx0 J hJf (fun i hi => ((hJ i).1 hi).1) Pf hPfin
        obtain ⟨w, hwV, hwA⟩ := mem_closure_iff_forall_isNbhd.1 hx _ (nbhd_isNbhd hVfin)
        by_cases hw0 : w.1 = 0
        · have hwx : w = x := Subtype.ext (hw0.trans hx0.symm)
          exact hxA (by rw [← hwx]; exact hwA)
        · rcases e19_set_classify w.2 with h | ⟨i, hi, hwi⟩
          · exact hw0 h
          · rcases e19_col_iff.1 hwi with h1 | ⟨j, hj, h2⟩
            · exact V19_not_col hwV ((hJ i).2 ⟨hi, w, subset_closure hwA, h1⟩) hwi
            · by_cases hiJ : i ∈ J
              · exact V19_not_col hwV hiJ hwi
              · have hiso : w.1 ∈ example1619Iso := e19_iso_iff.2 ⟨i, j, hi, hj, h2⟩
                have hmem : w.1 ∈ Pf i := by
                  rw [hPf]
                  exact ⟨hiso, hwi, ⟨w, hwA, rfl⟩, hiJ⟩
                exact V19_not_P hwV i hmem
      · have hJ' : (Set.ofPred fun i : ℕ => i ∈ J).Infinite := hJf
        obtain ⟨e, hemem, hstrict⟩ : ∃ e : ℕ → ℕ, (∀ n, e n ∈ J) ∧ StrictMono e :=
          ⟨Nat.nth (fun i => i ∈ J), Nat.nth_mem_of_infinite hJ', Nat.nth_strictMono hJ'⟩
        have hen : ∀ n, n ≤ e n := fun n => hstrict.id_le n
        have hsAll : ∀ n, ∃ w : Example1619Space, w ∈ A ∧ w.1 = 1 / ((e n : ℕ) : ℝ) := by
          intro n
          obtain ⟨hpos, w, hwc, hwv⟩ := (hJ (e n)).1 (hemem n)
          exact ⟨w, recip_mem_of_closure H hwc hpos hwv, hwv⟩
        choose s hsA hsv using hsAll
        apply hxA
        apply H s hsA x
        rw [mem_seqLim_iff, tendsto_nhds]
        intro V hVo hxV
        obtain ⟨V', hV', hV'V⟩ := nbhd_exists_sub (⟨hVo, hxV⟩ : IsNbhd x V)
        obtain ⟨I, hI, hIpos, P, hP, rfl⟩ := nbhd_zero_form hx0 hV'
        obtain ⟨M, hM⟩ := hI.bddAbove
        show ∀ᶠ n in atTop, s n ∈ V
        refine Filter.eventually_atTop.2 ⟨M + 1, fun n hn => hV'V ?_⟩
        have heI : e n ∉ I := fun h => by
          have h1 := hM h
          have h2 := hen n
          omega
        have hepos : 0 < e n := ((hJ (e n)).1 (hemem n)).1
        refine V19_mem_iff.2 ⟨fun i hi hcol => ?_, fun i hPi => ?_⟩
        · rw [hsv n] at hcol
          have h3 := e19_recip_col_eq hepos (hIpos i hi) hcol
          exact heI (h3 ▸ hi)
        · rw [hsv n] at hPi
          exact e19_iso_ne_recip ((hP i).2 hPi).1 (e n) rfl
    · by_cases hr : ∃ i : ℕ, 0 < i ∧ x.1 = 1 / (i:ℝ)
      · obtain ⟨i, hi, hxi⟩ := hr
        exact recip_mem_of_closure H hx hi hxi
      · have hn := nbhd_eq_single hx0 hr
        have hopen : IsOpen ({x} : Set Example1619Space) :=
          isOpen_of_mem (by rw [hn]; exact Set.mem_singleton _)
        obtain ⟨y, hyx, hyA⟩ := mem_closure_iff.1 hx {x} hopen (Set.mem_singleton x)
        rw [Set.mem_singleton_iff.1 hyx] at hyA
        exact hyA

end Seq

/-! ### The theorems of Engelking 1.6.19 -/


/-! ### The theorems of Engelking 1.6.19 -/

/-- Engelking 1.6.19. The columns `X_i` (for `i ≥ 1`) of the space of Example 1.6.19 are
pairwise disjoint. -/
theorem disjoint_example1619Col {i k : ℕ} (hi : 0 < i) (hk : 0 < k) (hik : i ≠ k) :
    Disjoint (example1619Col i) (example1619Col k) :=
  e19_col_disjoint hi hk hik

/-- Engelking 1.6.19. A point of the form `1/i + 1/j` has neighbourhood system `{{x}}`
(its only neighbourhood is the singleton). -/
theorem example1619Nbhd_of_mem_iso (z : Example1619Space) (hz : z.1 ∈ example1619Iso) :
    example1619Nbhd z = {({z} : Set Example1619Space)} :=
  nbhd_eq_single (e19_iso_pos hz).ne' (fun ⟨m, _, h⟩ => e19_iso_ne_recip hz m h)

/-- Engelking 1.6.19. A point of the form `1/i + 1/j` is an isolated point of the space,
i.e. its singleton is open. -/
theorem isOpen_singleton_of_mem_example1619Iso (z : Example1619Space)
    (hz : z.1 ∈ example1619Iso) :
    IsOpen ({z} : Set Example1619Space) :=
  isOpen_of_mem (by rw [example1619Nbhd_of_mem_iso z hz]; exact Set.mem_singleton _)

/-- Engelking 1.6.19. The neighbourhood system `example1619Nbhd` satisfies (BP1)-(BP3). -/
theorem nbhdSystemAxioms_example1619Nbhd : NbhdSystemAxioms example1619Nbhd :=
  nbhdAx

/-- Engelking 1.6.19. The neighbourhood system `example1619Nbhd` satisfies (BP4). -/
theorem nbhdSystemSeparated_example1619Nbhd : NbhdSystemSeparated example1619Nbhd :=
  fun x y hxy => nbhd_separated_aux' x y hxy

/-- Engelking 1.6.19. The space of Example 1.6.19 is Hausdorff. -/
theorem t2Space_example1619 : T2Space Example1619Space :=
  ⟨fun x y hxy => by
    obtain ⟨U, hU, V, hV, hUV⟩ := nbhd_separated_aux' x y hxy
    exact ⟨U, V, isOpen_of_mem hU, isOpen_of_mem hV, nbhd_mem_self hU, nbhd_mem_self hV,
      Set.disjoint_iff_inter_eq_empty.2 hUV⟩⟩

/-- Engelking 1.6.19. Every member of the neighbourhood system of every point of the space of
Example 1.6.19 is an open-and-closed set. -/
theorem isClopen_of_mem_example1619Nbhd (z : Example1619Space)
    (U : Set Example1619Space) (hU : U ∈ example1619Nbhd z) :
    IsClopen U :=
  ⟨nbhd_isClosed_aux hU, isOpen_of_mem hU⟩

/-- Engelking 1.6.19. The space of Example 1.6.19 is regular. -/
theorem isRegularSpace_example1619 : IsRegularSpace Example1619Space :=
  regular_aux

/-- Engelking 1.6.19. The space of Example 1.6.19 is perfectly normal. -/
theorem isPerfectlyNormal_example1619 : IsPerfectlyNormal Example1619Space :=
  perfectlyNormal_aux

/-- Engelking 1.6.19. The space of Example 1.6.19 is countable. -/
theorem countable_example1619 : Countable Example1619Space :=
  countable_aux

/-- Engelking 1.6.19. The space of Example 1.6.19 is not first-countable. -/
theorem not_firstCountable_example1619 : ¬ FirstCountable Example1619Space :=
  fun h => not_frechet_aux (isFrechetSpace_of_firstCountable h)

/-- Engelking 1.6.19. The point `0` of the space of Example 1.6.19 lies in the closure of the
set of points other than `0` and the points `1/i` (`i ≥ 1`). -/
theorem zero_mem_closure_example1619 (z : Example1619Space) (hz : z.1 = 0) :
    z ∈ closure {w : Example1619Space | w.1 ≠ 0 ∧ ∀ i : ℕ, 0 < i → w.1 ≠ 1 / (i : ℝ)} :=
  zero_closure_aux z hz

/-- Engelking 1.6.19. No sequence of points of the set of points other than `0` and the points
`1/i` (`i ≥ 1`) converges to `0` in the space of Example 1.6.19. -/
theorem not_seqLim_zero_example1619 (s : ℕ → Example1619Space)
    (hs : ∀ n, s n ∈ {w : Example1619Space | w.1 ≠ 0 ∧ ∀ i : ℕ, 0 < i → w.1 ≠ 1 / (i : ℝ)})
    (z : Example1619Space) (hz : z.1 = 0) :
    z ∉ seqLim s :=
  not_seqLim_aux s hs z hz

/-- Engelking 1.6.19. The space of Example 1.6.19 is not a Fréchet space. -/
theorem not_isFrechetSpace_example1619 : ¬ IsFrechetSpace Example1619Space :=
  not_frechet_aux

/-- Engelking 1.6.19. The space of Example 1.6.19 is a sequential space. -/
theorem isSequentialSpace_example1619 : IsSequentialSpace Example1619Space :=
  isSequential_aux

end Engelking
