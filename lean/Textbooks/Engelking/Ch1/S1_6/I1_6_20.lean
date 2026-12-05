import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_6.I1_6_19
open Set Topology
namespace Engelking

-- LOCAL DEF
/-- Engelking 1.6.20. The points `1/i` (`i ≥ 1`) of the space of Example 1.6.19; these are the
points removed in the modification. -/
def example1620Removed : Set Example1619Space := {x | ∃ i : ℕ, 0 < i ∧ x.1 = 1 / (i : ℝ)}

-- LOCAL DEF
/-- Engelking 1.6.20. The modified space `Y = X \ {1, 1/2, 1/3, …}` of Example 1.6.19, carrying
the subspace topology (its open sets are the intersections `Y ∩ U` with `U` open in `X`). -/
abbrev Example1620Space : Type := ↥(example1620Removed)ᶜ

/-! ### Auxiliary facts about the space of Example 1.6.19 -/

section Aux

theorem ex1620_one_div_pos {i : ℕ} (hi : 0 < i) : (0:ℝ) < 1 / (i:ℝ) := by
  have : (0:ℝ) < i := by exact_mod_cast hi
  positivity

theorem ex1620_mem_removed {x : Example1619Space} :
    x ∈ example1620Removed ↔ ∃ i : ℕ, 0 < i ∧ x.1 = 1 / (i:ℝ) := Iff.rfl

theorem ex1620_le_of_mem_col {x : ℝ} {i : ℕ} (hx : x ∈ example1619Col i) :
    1 / (i:ℝ) ≤ x := by
  rcases hx with hx | ⟨j, -, rfl⟩
  · exact le_of_eq (Set.mem_singleton_iff.1 hx).symm
  · have : (0:ℝ) ≤ 1 / (j:ℝ) := by positivity
    linarith

theorem ex1620_col_le {k : ℕ} (hk : 0 < k) {x : ℝ} (hx : x ∈ example1619Col k) :
    x ≤ 1 / (k:ℝ) + 1 / ((k:ℝ))^2 := by
  have hk' : (0:ℝ) < k := by exact_mod_cast hk
  rcases hx with hx | ⟨j, hj, rfl⟩
  · have hx' := Set.mem_singleton_iff.1 hx
    rw [hx']
    have : (0:ℝ) ≤ 1 / ((k:ℝ))^2 := by positivity
    linarith
  · have hj' : ((k:ℝ))^2 ≤ (j:ℝ) := by exact_mod_cast hj
    have : 1 / (j:ℝ) ≤ 1 / ((k:ℝ))^2 := one_div_le_one_div_of_le (pow_pos hk' 2) hj'
    linarith

theorem ex1620_key {i k : ℕ} (hi : 0 < i) (hik : i < k) :
    1 / (k:ℝ) + 1 / ((k:ℝ))^2 < 1 / (i:ℝ) := by
  have hk : 0 < k := lt_trans hi hik
  have hi' : (0:ℝ) < i := by exact_mod_cast hi
  have hk' : (0:ℝ) < k := by exact_mod_cast hk
  have h3n : i + 1 ≤ k := hik
  have h3 : (i:ℝ) + 1 ≤ k := by exact_mod_cast h3n
  have h4 : (i:ℝ) < k := by exact_mod_cast hik
  have h5 : (0:ℝ) < (k:ℝ)^2 - k * i - i := by
    nlinarith [mul_le_mul_of_nonneg_left h3 hk'.le]
  rw [div_add_div _ _ hk'.ne' (pow_pos hk' 2).ne', div_lt_div_iff₀ (mul_pos hk' (pow_pos hk' 2)) hi']
  nlinarith [mul_pos hk' h5]

/-- Columns are pairwise disjoint. -/
theorem ex1620_col_disj {i k : ℕ} (hi : 0 < i) (hk : 0 < k) {x : ℝ}
    (hxi : x ∈ example1619Col i) (hxk : x ∈ example1619Col k) : i = k := by
  rcases lt_trichotomy i k with h | h | h
  · exfalso
    have h1 := ex1620_le_of_mem_col hxi
    have h2 := ex1620_col_le hk hxk
    have h3 := ex1620_key hi h
    linarith
  · exact h
  · exfalso
    have h1 := ex1620_le_of_mem_col hxk
    have h2 := ex1620_col_le hi hxi
    have h3 := ex1620_key hk h
    linarith

theorem ex1620_tail_avoid {i : ℕ} (_hi : 0 < i) {F : Set ℝ} (hF : F.Finite) :
    ∃ k : ℕ, i ^ 2 ≤ k ∧ ∀ j : ℕ, k ≤ j → (1 / (i:ℝ) + 1 / (j:ℝ)) ∉ F := by
  have hinj : Function.Injective (fun j : ℕ => 1 / (i:ℝ) + 1 / (j:ℝ)) := by
    intro a b hab
    have hab' : 1 / (i:ℝ) + 1 / (a:ℝ) = 1 / (i:ℝ) + 1 / (b:ℝ) := hab
    have h1 : (1:ℝ) / (a:ℝ) = 1 / (b:ℝ) := add_left_cancel hab'
    rcases Nat.eq_zero_or_pos a with rfl | ha <;> rcases Nat.eq_zero_or_pos b with rfl | hb
    · rfl
    · rw [Nat.cast_zero, div_zero] at h1
      have : (0:ℝ) < 1 / (b:ℝ) := ex1620_one_div_pos hb
      linarith
    · rw [Nat.cast_zero, div_zero] at h1
      have : (0:ℝ) < 1 / (a:ℝ) := ex1620_one_div_pos ha
      linarith
    · rw [one_div, one_div, inv_inj] at h1
      exact_mod_cast h1
  have hS : ((fun j : ℕ => 1 / (i:ℝ) + 1 / (j:ℝ)) ⁻¹' F).Finite := hF.preimage hinj.injOn
  obtain ⟨M, hM⟩ := hS.bddAbove
  refine ⟨max (i ^ 2) (M + 1), le_max_left _ _, fun j hj hjF => ?_⟩
  have h1 : j ≤ M := hM hjF
  have h2 : M + 1 ≤ j := le_trans (le_max_right _ _) hj
  omega

/-- Tail points `1/i + 1/j` (`j ≥ k`) of a column avoid the relevant removed sets. -/
theorem ex1620_tail {I : Set ℕ} {P : ℕ → Set ℝ} (hIpos : ∀ i ∈ I, 0 < i)
    (hP : ∀ i, (P i).Finite ∧ P i ⊆ example1619Col i) {i : ℕ} (hi : 0 < i)
    (hI : ∀ i' ∈ I, (1:ℝ) / (i:ℝ) ∉ example1619Col i') :
    ∃ k : ℕ, i ^ 2 ≤ k ∧ ∀ j : ℕ, k ≤ j →
      (∀ i' ∈ I, (1:ℝ) / (i:ℝ) + 1 / (j:ℝ) ∉ example1619Col i') ∧
      ∀ i' : ℕ, (1:ℝ) / (i:ℝ) + 1 / (j:ℝ) ∉ P i' := by
  have hFin : (P i ∪ P 0).Finite := ((hP i).1).union ((hP 0).1)
  obtain ⟨k, hk1, hk2⟩ := ex1620_tail_avoid hi hFin
  refine ⟨k, hk1, fun j hj => ⟨?_, fun i' hi'P => ?_⟩⟩
  · intro i' hi' hmem
    have hcolj : (1:ℝ) / (i:ℝ) + 1 / (j:ℝ) ∈ example1619Col i :=
      Or.inr ⟨j, le_trans hk1 hj, rfl⟩
    have heq := ex1620_col_disj hi (hIpos i' hi') hcolj hmem
    rw [← heq] at hi'
    exact hI i hi' (Or.inl (Set.mem_singleton _))
  · by_cases hi'i : i' = i
    · rw [hi'i] at hi'P
      exact hk2 j hj (Or.inl hi'P)
    by_cases hi'0 : i' = 0
    · rw [hi'0] at hi'P
      exact hk2 j hj (Or.inr hi'P)
    have hpos : 0 < i' := Nat.pos_of_ne_zero hi'0
    have hcolj : (1:ℝ) / (i:ℝ) + 1 / (j:ℝ) ∈ example1619Col i :=
      Or.inr ⟨j, le_trans hk1 hj, rfl⟩
    have hmem : (1:ℝ) / (i:ℝ) + 1 / (j:ℝ) ∈ example1619Col i' := (hP i').2 hi'P
    have heq := ex1620_col_disj hi hpos hcolj hmem
    exact hi'i heq.symm

/-- Nonzero points of Example 1.6.19 lie in some column. -/
theorem ex1620_exists_col {x : Example1619Space} (hx : x.1 ≠ 0) :
    ∃ i : ℕ, 0 < i ∧ x.1 ∈ example1619Col i := by
  have h := x.2
  rcases h with h | h
  · exact absurd (Set.mem_singleton_iff.1 h) hx
  · obtain ⟨⟨i, hi⟩, hc⟩ := Set.mem_iUnion.1 h
    exact ⟨i, hi, hc⟩

theorem ex1620_iso_of_col {x : Example1619Space} (_hne : x.1 ≠ 0)
    (hnot : ¬ ∃ i : ℕ, 0 < i ∧ x.1 = 1 / (i:ℝ)) {i : ℕ} (hi : 0 < i)
    (hcol : x.1 ∈ example1619Col i) : x.1 ∈ example1619Iso := by
  rcases hcol with h | ⟨j, hj, hv⟩
  · exact absurd ⟨i, hi, Set.mem_singleton_iff.1 h⟩ hnot
  · rw [example1619Iso, Set.mem_ofPred_eq]
    exact ⟨i, j, hi, hj, hv⟩

theorem ex1620_not_head {i j : ℕ} (hi : 0 < i) (hj : i ^ 2 ≤ j) :
    ¬ ∃ i' : ℕ, 0 < i' ∧ (1:ℝ) / (i:ℝ) + 1 / (j:ℝ) = 1 / (i':ℝ) := by
  rintro ⟨i', hi', heq⟩
  have hcolj : (1:ℝ) / (i:ℝ) + 1 / (j:ℝ) ∈ example1619Col i :=
    Or.inr ⟨j, hj, rfl⟩
  have hcol' : (1:ℝ) / (i:ℝ) + 1 / (j:ℝ) ∈ example1619Col i' := by
    rw [heq]; exact Or.inl (Set.mem_singleton _)
  have hii : i = i' := ex1620_col_disj hi hi' hcolj hcol'
  subst hii
  have hjpos : 0 < j := lt_of_lt_of_le (pow_pos hi 2) hj
  have : (0:ℝ) < 1 / (j:ℝ) := ex1620_one_div_pos hjpos
  linarith

theorem ex1620_iso_not_removed {x : Example1619Space}
    (hx : ∃ i j : ℕ, 0 < i ∧ i ^ 2 ≤ j ∧ x.1 = 1 / (i:ℝ) + 1 / (j:ℝ)) :
    x ∉ example1620Removed := by
  intro h
  obtain ⟨i', hi', hx'⟩ := ex1620_mem_removed.1 h
  obtain ⟨i, j, hi, hj, hv⟩ := hx
  exact ex1620_not_head hi hj ⟨i', hi', hv.symm.trans hx'⟩

theorem ex1620_not_head_of_Y (y : Example1620Space) :
    ¬ ∃ i : ℕ, 0 < i ∧ y.1.1 = 1 / (i:ℝ) :=
  fun h => y.2 (ex1620_mem_removed.2 h)

theorem ex1620_zero_not_col {i : ℕ} (hi : 0 < i) : (0:ℝ) ∉ example1619Col i := by
  intro h
  have hpos := ex1620_one_div_pos hi
  rcases h with h | ⟨j, -, h⟩
  · have h' := Set.mem_singleton_iff.1 h
    linarith
  · have : (0:ℝ) ≤ 1 / (j:ℝ) := by positivity
    linarith

/-- `{z | (∀ i ∈ I, z ∉ X_i) ∧ ∀ i, z ∉ P i}`. -/
def ex1620T (I : Set ℕ) (P : ℕ → Set ℝ) : Set Example1619Space :=
  {z | (∀ i ∈ I, z.1 ∉ example1619Col i) ∧ ∀ i, z.1 ∉ P i}

theorem mem_ex1620T {I : Set ℕ} {P : ℕ → Set ℝ} {z : Example1619Space} :
    z ∈ ex1620T I P ↔ (∀ i ∈ I, z.1 ∉ example1619Col i) ∧ ∀ i, z.1 ∉ P i := Iff.rfl

theorem ex1620T_mem_nbhd_zero {I : Set ℕ} {P : ℕ → Set ℝ} (hI : I.Finite)
    (hIpos : ∀ i ∈ I, 0 < i)
    (hP : ∀ i, (P i).Finite ∧ P i ⊆ example1619Iso ∩ example1619Col i)
    {z : Example1619Space} (hz : z.1 = 0) : ex1620T I P ∈ example1619Nbhd z := by
  rw [example1619Nbhd, Set.mem_ofPred_eq]
  exact Or.inl ⟨hz, I, hI, hIpos, P, hP, rfl⟩

/-- The neighbourhood-type set `{w | w = 1/i} ∪ {1/i + 1/j : j ≥ k}`. -/
def ex1620Tail (i k : ℕ) : Set Example1619Space :=
  {w | w.1 = 1 / (i:ℝ) ∨ ∃ j : ℕ, k ≤ j ∧ w.1 = 1 / (i:ℝ) + 1 / (j:ℝ)}

theorem ex1620Tail_mem_nbhd {i k : ℕ} (hi : 0 < i) (hk : i ^ 2 ≤ k) {z : Example1619Space}
    (hz : z.1 = 1 / (i:ℝ)) : ex1620Tail i k ∈ example1619Nbhd z := by
  rw [example1619Nbhd, Set.mem_ofPred_eq]
  exact Or.inr (Or.inl ⟨i, hi, hz, k, hk, rfl⟩)

theorem ex1620Single_mem_nbhd {z : Example1619Space} (hne : z.1 ≠ 0)
    (hnot : ¬ ∃ i : ℕ, 0 < i ∧ z.1 = 1 / (i:ℝ)) :
    ({z} : Set Example1619Space) ∈ example1619Nbhd z := by
  rw [example1619Nbhd, Set.mem_ofPred_eq]
  exact Or.inr (Or.inr ⟨hne, hnot, rfl⟩)

/-- A set is open in `X` as soon as each of its points has a neighbourhood inside it. -/
theorem ex1620_isOpen_of_nbhd (U : Set Example1619Space)
    (h : ∀ z ∈ U, ∃ V ∈ example1619Nbhd z, z ∈ V ∧ V ⊆ U) : IsOpen U := by
  have hU : U = ⋃₀ {V | (∃ x, V ∈ example1619Nbhd x) ∧ V ⊆ U} := by
    ext z
    constructor
    · intro hz
      obtain ⟨V, hV, hzV, hVU⟩ := h z hz
      exact ⟨V, ⟨⟨z, hV⟩, hVU⟩, hzV⟩
    · rintro ⟨V, ⟨-, hVU⟩, hzV⟩
      exact hVU hzV
  rw [hU]
  refine isOpen_sUnion fun V hV => ?_
  obtain ⟨⟨x, hx⟩, -⟩ := hV
  exact TopologicalSpace.isOpen_generateFrom_of_mem (Set.mem_iUnion.2 ⟨x, hx⟩)

/-- Every open set containing `0` contains a set of the form `ex1620T I P` with `I`, `P` as in
the neighbourhood system of `0`. -/
theorem ex1620_zero_of_isOpen (U : Set Example1619Space) (hU : IsOpen U) :
    ∀ z : Example1619Space, z.1 = 0 → z ∈ U → ∃ (I : Set ℕ) (P : ℕ → Set ℝ), I.Finite ∧
      (∀ i ∈ I, 0 < i) ∧ (∀ i, (P i).Finite ∧ P i ⊆ example1619Iso ∩ example1619Col i) ∧
      ex1620T I P ⊆ U := by
  have hU' : TopologicalSpace.GenerateOpen (⋃ x, example1619Nbhd x) U := hU
  clear hU
  induction hU' with
  | basic s hs =>
    obtain ⟨x, hx⟩ := Set.mem_iUnion.1 hs
    rw [example1619Nbhd, Set.mem_ofPred_eq] at hx
    rcases hx with ⟨hx0, I, hI, hIpos, P, hP, rfl⟩ | ⟨i, hi, hxi, k, hk, rfl⟩ |
      ⟨hxne, hxnot, rfl⟩
    · intro z _ hz
      exact ⟨I, P, hI, hIpos, hP, fun w hw => hw⟩
    · intro z hz0 hz
      exfalso
      have hpos := ex1620_one_div_pos hi
      rcases hz with h | ⟨j, -, h⟩
      · linarith
      · have : (0:ℝ) ≤ 1 / (j:ℝ) := by positivity
        linarith
    · intro z hz0 hz
      exfalso
      rw [Set.mem_singleton_iff] at hz
      subst hz
      exact hxne hz0
  | univ =>
    intro z _ _
    exact ⟨∅, fun _ => ∅, Set.finite_empty, fun i hi => by simp at hi,
      fun i => ⟨Set.finite_empty, Set.empty_subset _⟩, Set.subset_univ _⟩
  | inter s t _ _ ih1 ih2 =>
    intro z hz0 hz
    obtain ⟨I1, P1, hI1, hIpos1, hP1, hsub1⟩ := ih1 z hz0 hz.1
    obtain ⟨I2, P2, hI2, hIpos2, hP2, hsub2⟩ := ih2 z hz0 hz.2
    refine ⟨I1 ∪ I2, fun i => P1 i ∪ P2 i, hI1.union hI2, ?_,
      fun i => ⟨(hP1 i).1.union (hP2 i).1, Set.union_subset (hP1 i).2 (hP2 i).2⟩, ?_⟩
    · intro i hi
      rcases hi with hi | hi
      · exact hIpos1 i hi
      · exact hIpos2 i hi
    · intro w hw
      obtain ⟨hwI, hwP⟩ := mem_ex1620T.1 hw
      exact ⟨hsub1 (mem_ex1620T.2 ⟨fun i hi => hwI i (Or.inl hi), fun i h => hwP i (Or.inl h)⟩),
        hsub2 (mem_ex1620T.2 ⟨fun i hi => hwI i (Or.inr hi), fun i h => hwP i (Or.inr h)⟩)⟩
  | sUnion S _ ih =>
    intro z hz0 hz
    obtain ⟨s', hs'S, hzs'⟩ := hz
    obtain ⟨I, P, hI, hIpos, hP, hsub⟩ := ih s' hs'S z hz0 hzs'
    exact ⟨I, P, hI, hIpos, hP, hsub.trans (Set.subset_sUnion_of_mem hs'S)⟩

theorem ex1620T_isOpen {I : Set ℕ} {P : ℕ → Set ℝ} (hI : I.Finite) (hIpos : ∀ i ∈ I, 0 < i)
    (hP : ∀ i, (P i).Finite ∧ P i ⊆ example1619Iso ∩ example1619Col i) :
    IsOpen (ex1620T I P) := by
  apply ex1620_isOpen_of_nbhd
  intro z hz
  obtain ⟨hzI, hzP⟩ := mem_ex1620T.1 hz
  by_cases h0 : z.1 = 0
  · exact ⟨ex1620T I P, ex1620T_mem_nbhd_zero hI hIpos hP h0, hz, subset_rfl⟩
  · obtain ⟨i, hi, hcol⟩ := ex1620_exists_col (x := z) h0
    rcases hcol with hhead | ⟨j, hj, hval⟩
    · have hhead' := Set.mem_singleton_iff.1 hhead
      have hI' : ∀ i' ∈ I, (1:ℝ) / (i:ℝ) ∉ example1619Col i' := by
        intro i' hi' h
        rw [← hhead'] at h
        exact hzI i' hi' h
      have hP' : ∀ i', (P i').Finite ∧ P i' ⊆ example1619Col i' :=
        fun i' => ⟨(hP i').1, fun y hy => ((hP i').2 hy).2⟩
      obtain ⟨k, hk, hkT⟩ := ex1620_tail hIpos hP' hi hI'
      refine ⟨ex1620Tail i k, ex1620Tail_mem_nbhd hi hk hhead', ?_, ?_⟩
      · exact Or.inl hhead'
      · intro w hw
        rcases hw with hw | ⟨j, hj, hwj⟩
        · apply mem_ex1620T.2
          constructor
          · intro i' hi'
            rw [hw]
            exact hI' i' hi'
          · intro i'
            rw [hw, ← hhead']
            exact hzP i'
        · apply mem_ex1620T.2
          constructor
          · intro i' hi'
            rw [hwj]
            exact (hkT j hj).1 i' hi'
          · intro i'
            rw [hwj]
            exact (hkT j hj).2 i'
    · have hnot : ¬ ∃ i' : ℕ, 0 < i' ∧ z.1 = 1 / (i':ℝ) := by
        rw [hval]
        exact ex1620_not_head hi hj
      refine ⟨{z}, ex1620Single_mem_nbhd h0 hnot, Set.mem_singleton z,
        Set.singleton_subset_iff.2 hz⟩


theorem ex1620_isOpen_of_val {U : Set Example1619Space} (hU : IsOpen U) :
    IsOpen (Subtype.val ⁻¹' U : Set Example1620Space) :=
  hU.preimage continuous_subtype_val

theorem ex1620_isOpen_singleton (y : Example1620Space) (hy : y.1.1 ≠ 0) :
    IsOpen ({y} : Set Example1620Space) := by
  have hnot : ¬ ∃ i : ℕ, 0 < i ∧ y.1.1 = 1 / (i:ℝ) := ex1620_not_head_of_Y y
  have hU : IsOpen ({y.1} : Set Example1619Space) := by
    apply ex1620_isOpen_of_nbhd
    intro z hz
    rw [Set.mem_singleton_iff] at hz
    subst hz
    exact ⟨{y.1}, ex1620Single_mem_nbhd hy hnot, rfl, subset_rfl⟩
  have hpre : (Subtype.val ⁻¹' ({y.1} : Set Example1619Space) : Set Example1620Space) = {y} := by
    ext w
    simp [Subtype.ext_iff]
  rw [← hpre]
  exact ex1620_isOpen_of_val hU

theorem ex1620_isOpen_of_nonzero {A : Set Example1620Space} (h : ∀ a ∈ A, a.1.1 ≠ 0) :
    IsOpen A :=
  isOpen_iff_forall_mem_open.2 fun a ha =>
    ⟨{a}, Set.singleton_subset_iff.2 ha, ex1620_isOpen_singleton a (h a ha), rfl⟩

theorem ex1620_eq_of_zero {y y' : Example1620Space} (h : y.1.1 = 0) (h' : y'.1.1 = 0) :
    y = y' :=
  Subtype.ext (Subtype.ext (h.trans h'.symm))

/-- The set `{c}` placed at column `i0`, empty elsewhere. -/
def ex1620Pt (i0 : ℕ) (c : ℝ) (i : ℕ) : Set ℝ := if i = i0 then {c} else ∅

theorem ex1620Pt_elim {i0 i : ℕ} {c x : ℝ} (h : x ∈ ex1620Pt i0 c i) : i = i0 ∧ x = c := by
  unfold ex1620Pt at h
  split_ifs at h with hii
  · exact ⟨hii, Set.mem_singleton_iff.1 h⟩
  · simp at h

theorem ex1620Pt_ok {i0 : ℕ} {c : ℝ} (hc : c ∈ example1619Iso ∩ example1619Col i0) (i : ℕ) :
    (ex1620Pt i0 c i).Finite ∧ ex1620Pt i0 c i ⊆ example1619Iso ∩ example1619Col i := by
  unfold ex1620Pt
  split_ifs with h
  · subst h
    exact ⟨Set.finite_singleton _, Set.singleton_subset_iff.2 hc⟩
  · exact ⟨Set.finite_empty, Set.empty_subset _⟩

theorem ex1620_isOpen_compl_singleton (y : Example1620Space) :
    IsOpen ({y}ᶜ : Set Example1620Space) := by
  rw [isOpen_iff_forall_mem_open]
  intro w hw
  have hwy : w ≠ y := hw
  by_cases hw0 : w.1.1 = 0
  · have hy0 : y.1.1 ≠ 0 := fun h => hwy (ex1620_eq_of_zero hw0 h)
    obtain ⟨i, hi, hcol⟩ := ex1620_exists_col (x := y.1) hy0
    have hiso := ex1620_iso_of_col (x := y.1) hy0 (ex1620_not_head_of_Y y) hi hcol
    have hP := ex1620Pt_ok (i0 := i) ⟨hiso, hcol⟩
    refine ⟨Subtype.val ⁻¹' ex1620T ∅ (ex1620Pt i y.1.1),
      ?_, ex1620_isOpen_of_val (ex1620T_isOpen Set.finite_empty (by simp) hP), ?_⟩
    · intro v hv hvy
      have hvy' : v = y := hvy
      rw [hvy'] at hv
      have hv' := mem_ex1620T.1 (Set.mem_preimage.1 hv)
      apply hv'.2 i
      unfold ex1620Pt
      rw [ite_eq_left rfl]
      exact Set.mem_singleton _
    · apply Set.mem_preimage.2
      apply mem_ex1620T.2
      constructor
      · intro i' hi'
        simp at hi'
      · intro i' hmem
        obtain ⟨_, hx⟩ := ex1620Pt_elim hmem
        rw [hw0] at hx
        exact hy0 hx.symm
  · exact ⟨{w}, Set.singleton_subset_iff.2 hw, ex1620_isOpen_singleton w hw0, rfl⟩

instance ex1620_t1 : T1Space Example1620Space :=
  ⟨fun y => isOpen_compl_iff.1 (ex1620_isOpen_compl_singleton y)⟩

theorem ex1620_normal : Engelking.IsNormalSpace Example1620Space := by
  refine ⟨inferInstance, ?_⟩
  intro A B hA hB hAB
  by_cases hA0 : ∀ a ∈ A, a.1.1 ≠ 0
  · refine ⟨A, Aᶜ, ex1620_isOpen_of_nonzero hA0, hA.isOpen_compl, subset_rfl, ?_,
      Set.inter_compl_self A⟩
    intro b hb hbA
    have hmem : b ∈ A ∩ B := ⟨hbA, hb⟩
    rw [hAB] at hmem
    simp at hmem
  · push Not at hA0
    obtain ⟨a0, ha0A, ha0⟩ := hA0
    have hB0 : ∀ b ∈ B, b.1.1 ≠ 0 := by
      intro b hb hb0
      have hba : b = a0 := ex1620_eq_of_zero hb0 ha0
      have hmem : a0 ∈ A ∩ B := ⟨ha0A, hba ▸ hb⟩
      rw [hAB] at hmem
      simp at hmem
    refine ⟨Bᶜ, B, hB.isOpen_compl, ex1620_isOpen_of_nonzero hB0, ?_, subset_rfl,
      Set.compl_inter_self B⟩
    intro a ha hab
    have hmem : a ∈ A ∩ B := ⟨ha, hab⟩
    rw [hAB] at hmem
    simp at hmem

theorem ex1620_countable_col (i : ℕ) : (example1619Col i).Countable := by
  refine Set.Countable.mono ?_ ((Set.countable_singleton (1 / (i:ℝ))).union
    (Set.countable_range fun j : ℕ => 1 / (i:ℝ) + 1 / (j:ℝ)))
  rintro y (hy | ⟨j, -, rfl⟩)
  · exact Or.inl hy
  · exact Or.inr ⟨j, rfl⟩

theorem ex1620_countable_set : example1619Set.Countable := by
  have h : example1619Set ⊆ ({0} : Set ℝ) ∪ ⋃ i : {i : ℕ // 0 < i}, example1619Col i.1 := subset_rfl
  exact Set.Countable.mono h ((Set.countable_singleton 0).union
    (Set.countable_iUnion fun i => ex1620_countable_col i.1))

theorem ex1620_countable_Z : Countable Example1619Space :=
  ex1620_countable_set.to_subtype

/-- The image of a sequence, placed at column `i`. -/
def ex1620Img (s : ℕ → Example1620Space) (i : ℕ) : Set ℝ :=
  if 0 < i then (fun n => (s n).1.1) '' {n : ℕ | (s n).1.1 ∈ example1619Col i} else ∅

theorem ex1620_zero_mem : (0:ℝ) ∈ example1619Set := Or.inl (Set.mem_singleton _)

/-- The point `0` of Example 1.6.19. -/
def ex1620Z0 : Example1619Space := Subtype.mk (0:ℝ) ex1620_zero_mem

theorem ex1620_zero_not_removed : ex1620Z0 ∉ example1620Removed := by
  intro h
  obtain ⟨i, hi, hh⟩ := ex1620_mem_removed.1 h
  have h0 : (0:ℝ) = 1 / (i:ℝ) := hh
  have := ex1620_one_div_pos hi
  linarith

/-- The point `0` of the modified space. -/
def ex1620Y0 : Example1620Space := ⟨ex1620Z0, ex1620_zero_not_removed⟩

theorem ex1620_exists_iso_in_T {I : Set ℕ} {P : ℕ → Set ℝ} (hI : I.Finite)
    (hIpos : ∀ i ∈ I, 0 < i) (hP : ∀ i, (P i).Finite ∧ P i ⊆ example1619Col i) :
    ∃ z : Example1619Space, z ∈ ex1620T I P ∧
      ∃ i j : ℕ, 0 < i ∧ i ^ 2 ≤ j ∧ z.1 = 1 / (i:ℝ) + 1 / (j:ℝ) := by
  obtain ⟨M, hM⟩ := hI.bddAbove
  obtain ⟨i, hi_eq⟩ : ∃ i : ℕ, i = M + 1 := ⟨_, rfl⟩
  have hi : 0 < i := by omega
  have hI' : ∀ i' ∈ I, (1:ℝ) / (i:ℝ) ∉ example1619Col i' := by
    intro i' hi' h
    have h1 := ex1620_col_disj hi (hIpos i' hi') (Or.inl (Set.mem_singleton _)) h
    have h2 : i' ≤ M := hM hi'
    omega
  obtain ⟨k, hk, hkT⟩ := ex1620_tail hIpos hP hi hI'
  have hmem : (1:ℝ) / (i:ℝ) + 1 / (k:ℝ) ∈ example1619Set :=
    Or.inr (Set.mem_iUnion.2 ⟨⟨i, hi⟩, Or.inr ⟨k, hk, rfl⟩⟩)
  exact ⟨Subtype.mk ((1:ℝ) / (i:ℝ) + 1 / (k:ℝ)) hmem, mem_ex1620T.2 (hkT k le_rfl),
    i, k, hi, hk, rfl⟩

theorem ex1620_zero_mem_closure :
    ex1620Y0 ∈ closure {y : Example1620Space | y.1.1 ≠ 0} := by
  rw [mem_closure_iff]
  intro O hO hy0O
  obtain ⟨U, hU, hUO⟩ := isOpen_induced_iff.1 hO
  have hy0U : ex1620Z0 ∈ U := by
    rw [← hUO] at hy0O
    exact hy0O
  obtain ⟨I, P, hI, hIpos, hP, hsub⟩ := ex1620_zero_of_isOpen U hU ex1620Z0 rfl hy0U
  obtain ⟨z, hzT, i, j, hi, hj, hz⟩ := ex1620_exists_iso_in_T hI hIpos
    (fun i' => ⟨(hP i').1, fun y hy => ((hP i').2 hy).2⟩)
  have hzU : z ∈ U := hsub hzT
  have hzY : z ∉ example1620Removed := ex1620_iso_not_removed ⟨i, j, hi, hj, hz⟩
  refine ⟨⟨z, hzY⟩, ?_, ?_⟩
  · rw [← hUO]
    exact hzU
  · show z.1 ≠ 0
    rw [hz]
    have h1 := ex1620_one_div_pos hi
    have h2 : (0:ℝ) ≤ 1 / (j:ℝ) := by positivity
    intro h
    linarith

theorem ex1620_no_seq_to_zero (s : ℕ → Example1620Space) (hs : ∀ n, (s n).1.1 ≠ 0)
    (x : Example1620Space) (hx0 : x.1.1 = 0)
    (ht : Filter.Tendsto s Filter.atTop (nhds x)) : False := by
  by_cases hA : ∃ i : ℕ, 0 < i ∧ {n : ℕ | (s n).1.1 ∈ example1619Col i}.Infinite
  · obtain ⟨i, hi, hinf⟩ := hA
    have hT : IsOpen (ex1620T {i} (fun _ => ∅)) :=
      ex1620T_isOpen (Set.finite_singleton i)
        (fun i' hi' => (Set.mem_singleton_iff.1 hi') ▸ hi)
        (fun _ => ⟨Set.finite_empty, Set.empty_subset _⟩)
    have hO := ex1620_isOpen_of_val hT
    have hxO : x ∈ (Subtype.val ⁻¹' ex1620T {i} (fun _ => ∅) : Set Example1620Space) := by
      apply Set.mem_preimage.2
      apply mem_ex1620T.2
      constructor
      · intro i' hi' hc
        rw [Set.mem_singleton_iff.1 hi'] at hc
        rw [hx0] at hc
        exact ex1620_zero_not_col hi hc
      · intro i' hmem
        simp at hmem
    have hev : ∀ᶠ n in Filter.atTop, s n ∈ (Subtype.val ⁻¹' ex1620T {i} (fun _ => ∅) :
        Set Example1620Space) := ht.eventually (hO.mem_nhds hxO)
    have hfreq : ∃ᶠ n in Filter.atTop, (s n).1.1 ∈ example1619Col i :=
      Nat.frequently_atTop_iff_infinite.2 hinf
    obtain ⟨n, hn1, hn2⟩ := (hfreq.and_eventually hev).exists
    have hn2' := mem_ex1620T.1 (Set.mem_preimage.1 hn2)
    exact hn2'.1 i (Set.mem_singleton i) hn1
  · have hfin : ∀ i : ℕ, 0 < i → {n : ℕ | (s n).1.1 ∈ example1619Col i}.Finite := by
      intro i hi
      by_contra hc
      exact hA ⟨i, hi, hc⟩
    have hPfin : ∀ i, (ex1620Img s i).Finite := by
      intro i
      unfold ex1620Img
      split_ifs with hi
      · exact (hfin i hi).image _
      · exact Set.finite_empty
    have hPsub : ∀ i, ex1620Img s i ⊆ example1619Iso ∩ example1619Col i := by
      intro i
      unfold ex1620Img
      split_ifs with hi
      · rintro _ ⟨n, hn, rfl⟩
        exact ⟨ex1620_iso_of_col (hs n) (ex1620_not_head_of_Y (s n)) hi hn, hn⟩
      · exact Set.empty_subset _
    have hT : IsOpen (ex1620T ∅ (ex1620Img s)) :=
      ex1620T_isOpen Set.finite_empty (by simp) (fun i => ⟨hPfin i, hPsub i⟩)
    have hO := ex1620_isOpen_of_val hT
    have hxO : x ∈ (Subtype.val ⁻¹' ex1620T ∅ (ex1620Img s) : Set Example1620Space) := by
      apply Set.mem_preimage.2
      apply mem_ex1620T.2
      constructor
      · intro i' hi'
        simp at hi'
      · intro i' hmem
        unfold ex1620Img at hmem
        split_ifs at hmem with hi'
        · obtain ⟨n, -, hn⟩ := hmem
          exact hs n (hn.trans hx0)
        · simp at hmem
    have hev : ∀ᶠ n in Filter.atTop, s n ∈ (Subtype.val ⁻¹' ex1620T ∅ (ex1620Img s) :
        Set Example1620Space) := ht.eventually (hO.mem_nhds hxO)
    obtain ⟨n, hn⟩ := hev.exists
    have hTn := mem_ex1620T.1 (Set.mem_preimage.1 hn)
    obtain ⟨i, hi, hcol⟩ := ex1620_exists_col (x := (s n).1) (hs n)
    have hmemP : (s n).1.1 ∈ ex1620Img s i := by
      unfold ex1620Img
      rw [ite_eq_left hi]
      exact ⟨n, hcol, rfl⟩
    exact hTn.2 i hmemP

theorem ex1620_not_closed_nonzero :
    ¬ IsClosed {y : Example1620Space | y.1.1 ≠ 0} := by
  intro hc
  have h0 := ex1620_zero_mem_closure
  rw [hc.closure_eq] at h0
  exact (show ex1620Y0.1.1 ≠ 0 from h0) rfl

/-- Engelking 1.6.20. The modified space is countable. -/
theorem countable_example1620Space : Countable Example1620Space := by
  have : Countable Example1619Space := ex1620_countable_Z
  infer_instance

/-- Engelking 1.6.20. The modified space is perfectly normal. -/
theorem isPerfectlyNormal_example1620Space : Engelking.IsPerfectlyNormal Example1620Space := by
  refine ⟨ex1620_normal, fun F _ => ?_⟩
  have := countable_example1620Space
  have := (Set.to_countable Fᶜ).isGδ_compl
  simpa using this

/-- Engelking 1.6.20. The modified space is not a sequential space. -/
theorem not_isSequentialSpace_example1620Space :
    ¬ Engelking.IsSequentialSpace Example1620Space := by
  intro hseq
  have hseqcl : ∀ s : ℕ → Example1620Space,
      (∀ n, s n ∈ {y : Example1620Space | y.1.1 ≠ 0}) →
        ∀ x ∈ Engelking.seqLim s, x ∈ {y : Example1620Space | y.1.1 ≠ 0} := by
    intro s hs x hx
    rw [Engelking.mem_seqLim_iff] at hx
    show x.1.1 ≠ 0
    intro hx0
    exact ex1620_no_seq_to_zero s hs x hx0 hx
  exact ex1620_not_closed_nonzero ((hseq _).2 hseqcl)

/-- Engelking 1.6.20. There exists a countable perfectly normal space that is not sequential. -/
theorem exists_countable_perfectlyNormal_not_sequentialSpace :
    ∃ (X : Type) (_ : TopologicalSpace X),
      Countable X ∧ Engelking.IsPerfectlyNormal X ∧ ¬ Engelking.IsSequentialSpace X :=
  ⟨Example1620Space, inferInstance, countable_example1620Space, isPerfectlyNormal_example1620Space,
    not_isSequentialSpace_example1620Space⟩

end Aux

end Engelking
