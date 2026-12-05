import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_6.I1_6_19

open Set Topology

namespace Engelking

-- LOCAL DEF: the underlying subset `(0, 1/2] ∪ {1} ∪ {1 + 1/n : n ≥ 2}` of `ℝ` for the space of 2.4.17.
-- It is not in the glossary because it is defined only inside this example.
/-- Engelking 2.4.17 (local): the set `(0, 1/2] ∪ {1, 1 + 1/2, 1 + 1/3, …}` of real numbers. -/
noncomputable def ex217Set : Set ℝ :=
  Set.Ioc 0 (1 / 2) ∪ ({1} ∪ {y | ∃ n : ℕ, 2 ≤ n ∧ y = 1 + 1 / (n : ℝ)})

-- LOCAL DEF: the space `X` of 2.4.17, the subspace of `ℝ` on `ex217Set`.
/-- Engelking 2.4.17 (local): the space `X`, carrying the subspace topology from `ℝ`. -/
abbrev Ex217X : Type := ↥ex217Set

/-- Engelking 2.4.17 (helper, proved): every point of `ex217Set` lies in `(0, 3/2]`. -/
theorem ex217_bounds {x : ℝ} (hx : x ∈ ex217Set) : 0 < x ∧ x ≤ 3 / 2 := by
  rcases hx with h | h | h
  · exact ⟨h.1, by linarith [h.2]⟩
  · have hx1 : x = 1 := h
    subst hx1
    norm_num
  · obtain ⟨n, hn, rfl⟩ := h
    have h2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
    have hnpos : (0 : ℝ) < n := by linarith
    have hpos : 0 < 1 / (n : ℝ) := one_div_pos.mpr hnpos
    have hle : 1 / (n : ℝ) ≤ 1 / 2 := one_div_le_one_div_of_le (by norm_num) h2
    constructor <;> linarith

-- LOCAL DEF: the equivalence relation `x E y ⇔ x = y ∨ |x - y| = 1` on `X` of 2.4.17.
/-- Engelking 2.4.17 (local): the equivalence relation `E` on `X`, with `x E y` iff `x = y` or `|x - y| = 1`.
Reflexivity, symmetry and transitivity are proved here, using the bounds of `ex217_bounds`. -/
def ex217Setoid : Setoid Ex217X where
  r x y := x.1 = y.1 ∨ |x.1 - y.1| = 1
  iseqv := by
    refine ⟨fun x => Or.inl rfl, ?_, ?_⟩
    · intro x y h
      rcases h with h | h
      · exact Or.inl h.symm
      · exact Or.inr (by rw [abs_sub_comm]; exact h)
    · intro x y z hxy hyz
      rcases hxy with h1 | h1
      · rw [h1]
        exact hyz
      · rcases hyz with h2 | h2
        · rw [← h2]
          exact Or.inr h1
        · left
          obtain ⟨hx1, hx2⟩ := ex217_bounds x.2
          obtain ⟨hz1, hz2⟩ := ex217_bounds z.2
          rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 1)).mp h1 with h1' | h1' <;>
            rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 1)).mp h2 with h2' | h2' <;>
            linarith

-- LOCAL DEF: the set `A = {1} ∪ ((0, 1/2] \ {1/2, 1/3, …})` of 2.4.17, as a subset of `X`.
/-- Engelking 2.4.17 (local): the set `A = {1} ∪ ((0, 1/2] \ {1/n : n ≥ 2})`, a subset of `X`. -/
def ex217A : Set Ex217X :=
  {x | x.1 = 1 ∨ (x.1 ∈ Set.Ioc 0 (1 / 2) ∧ ∀ n : ℕ, 2 ≤ n → x.1 ≠ 1 / (n : ℝ))}

-- LOCAL DEF: the point `1 ∈ X`.
/-- Engelking 2.4.17 (local): the point `1` of `X`. -/
def ex217One : Ex217X := ⟨1, by simp [ex217Set]⟩

-- LOCAL DEF: the point `1` viewed as a point of the subspace `A`.
/-- Engelking 2.4.17 (local): the point `1` of the subspace `A`. -/
def ex217Pt : ↥ex217A := ⟨ex217One, Or.inl rfl⟩

-- LOCAL DEF: the restriction `q_B : A → q(A)` of the natural map `q : X → X/E`, with codomain `q(A)`.
/-- Engelking 2.4.17 (local): the restriction of the natural map `q` to `A`, as a map onto `q(A)`. -/
def ex217QB : ↥ex217A → ↥(Quotient.mk ex217Setoid '' ex217A) :=
  Set.MapsTo.restrict (Quotient.mk ex217Setoid) ex217A (Quotient.mk ex217Setoid '' ex217A)
    (fun _ hx => Set.mem_image_of_mem _ hx)

/-! Auxiliary facts for 2.4.17. -/

private lemma ex217_mk_of_rel {x y : Ex217X} (h : x.1 = y.1 ∨ |x.1 - y.1| = 1) :
    Quotient.mk ex217Setoid x = Quotient.mk ex217Setoid y :=
  Quotient.sound h

private lemma ex217_of_mk_eq {x y : Ex217X} (h : Quotient.mk ex217Setoid x = Quotient.mk ex217Setoid y) :
    x.1 = y.1 ∨ |x.1 - y.1| = 1 :=
  Quotient.exact h

private lemma ex217_mem_A_iff {a : Ex217X} :
    a ∈ ex217A ↔ a.1 = 1 ∨ ((0 < a.1 ∧ a.1 ≤ 1 / 2) ∧ ∀ n : ℕ, 2 ≤ n → a.1 ≠ 1 / (n : ℝ)) :=
  Iff.rfl

private lemma ex217_mem_A_small {a : Ex217X} (ha : a ∈ ex217A) :
    a.1 = 1 ∨ (0 < a.1 ∧ a.1 ≤ 1 / 2) :=
  (ex217_mem_A_iff.1 ha).imp id (fun h => h.1)

/-- Two points of `A` are never at distance one. -/
private lemma ex217_abs_ne_one {a b : ℝ} (ha : a = 1 ∨ (0 < a ∧ a ≤ 1 / 2))
    (hb : b = 1 ∨ (0 < b ∧ b ≤ 1 / 2)) : |a - b| ≠ 1 := by
  intro h
  rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 1)).1 h with h' | h' <;>
    rcases ha with rfl | ⟨ha1, ha2⟩ <;> rcases hb with rfl | ⟨hb1, hb2⟩ <;> linarith

/-- A positive integer-indexed small reciprocal. -/
private lemma ex217_exists_small (ε : ℝ) (hε : 0 < ε) : ∃ m : ℕ, 2 ≤ m ∧ 1 / (m : ℝ) < ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  refine ⟨n + 2, by omega, lt_of_le_of_lt ?_ hn⟩
  apply one_div_le_one_div_of_le (by positivity)
  push_cast
  linarith

/-- Engelking 2.4.17. The set `A` is saturated: it equals the preimage under the natural map `q`
of its image `q(A)`. -/
theorem ex217A_eq_preimage_image :
    ex217A = Quotient.mk ex217Setoid ⁻¹' (Quotient.mk ex217Setoid '' ex217A) := by
  ext x
  simp only [Set.mem_preimage]
  constructor
  · intro hx
    exact Set.mem_image_of_mem _ hx
  · rintro ⟨a, ha, hax⟩
    rcases ex217_of_mk_eq hax with h | h
    · have hx : x = a := Subtype.ext h.symm
      rw [hx]
      exact ha
    · exfalso
      obtain ⟨hb0, hb1⟩ := ex217_bounds x.2
      rcases ex217_mem_A_iff.1 ha with ha1 | ⟨⟨ha2, ha3⟩, ha4⟩
      · rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 1)).1 h with h' | h' <;>
          linarith
      · rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 1)).1 h with h' | h'
        · linarith
        · rcases x.2 with hx | hx | ⟨n, hn, hxn⟩
          · linarith [hx.2]
          · have hx1 : x.1 = 1 := hx
            linarith
          · exact ha4 n hn (by linarith)

/-- Engelking 2.4.17. The restriction of the natural map `q` to `A`, as a map onto `q(A)`, is one-to-one. -/
theorem ex217QB_injective : Function.Injective ex217QB := by
  intro a b h
  have h2 : Quotient.mk ex217Setoid a.1 = Quotient.mk ex217Setoid b.1 := congrArg Subtype.val h
  rcases ex217_of_mk_eq h2 with hr | hr
  · exact Subtype.ext (Subtype.ext hr)
  · exact absurd hr (ex217_abs_ne_one (ex217_mem_A_small a.2) (ex217_mem_A_small b.2))

/-- Engelking 2.4.17. The point `1` is an isolated point of the subspace `A`. -/
theorem ex217_one_isIsolatedPoint : Engelking.IsIsolatedPoint ex217Pt := by
  rw [Engelking.isIsolatedPoint_iff_isOpen_singleton]
  refine isOpen_induced_iff.2 ⟨Subtype.val ⁻¹' Set.Ioi (3 / 4), isOpen_Ioi.preimage continuous_subtype_val, ?_⟩
  ext x
  simp only [Set.mem_preimage, Set.mem_Ioi, Set.mem_singleton_iff]
  constructor
  · intro hx
    apply Subtype.ext
    apply Subtype.ext
    rcases ex217_mem_A_small x.2 with h | ⟨_, h2⟩
    · exact h
    · exfalso
      linarith
  · intro hx
    rw [hx]
    show (3 : ℝ) / 4 < 1
    norm_num

/-- Engelking 2.4.17. The image of the point `1` under the restricted natural map is not an isolated
point of the subspace `q(A)` of `X/E`. -/
theorem ex217QB_one_not_isIsolatedPoint : ¬ Engelking.IsIsolatedPoint (ex217QB ex217Pt) := by
  intro hiso
  rw [Engelking.isIsolatedPoint_iff_isOpen_singleton] at hiso
  obtain ⟨V, hV, hpre⟩ := isOpen_induced_iff.1 hiso
  have hUo : IsOpen (Quotient.mk ex217Setoid ⁻¹' V) := isOpen_quotient_iff.1 hV
  obtain ⟨W, hW, hUW⟩ := isOpen_induced_iff.1 hUo
  have key : ∀ z : Ex217X, z.1 ∈ W ↔ Quotient.mk ex217Setoid z ∈ V :=
    fun z => Set.ext_iff.1 hUW z
  have key2 : ∀ w : ↥(Quotient.mk ex217Setoid '' ex217A),
      w.1 ∈ V ↔ w = ex217QB ex217Pt :=
    fun w => Set.ext_iff.1 hpre w
  have hp : Quotient.mk ex217Setoid ex217One ∈ V := (key2 (ex217QB ex217Pt)).2 rfl
  have h1W : (1 : ℝ) ∈ W := (key ex217One).2 hp
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hW 1 h1W
  obtain ⟨m, hm2, hmε⟩ := ex217_exists_small ε hε
  have hmpos : (0 : ℝ) < m := by exact_mod_cast (by omega : 0 < m)
  have hm2r : (2 : ℝ) ≤ m := by exact_mod_cast hm2
  have hm_half : 1 / (m : ℝ) ≤ 1 / 2 := one_div_le_one_div_of_le (by norm_num) hm2r
  have hm_mem : (1 / (m : ℝ)) ∈ ex217Set := Or.inl ⟨one_div_pos.2 hmpos, hm_half⟩
  have hy_mem : (1 + 1 / (m : ℝ)) ∈ ex217Set := Or.inr (Or.inr ⟨m, hm2, rfl⟩)
  have hdist : dist (1 + 1 / (m : ℝ)) 1 < ε := by
    rw [Real.dist_eq, show (1 + 1 / (m : ℝ)) - 1 = 1 / (m : ℝ) by ring,
      abs_of_pos (one_div_pos.2 hmpos)]
    exact hmε
  have hyW : (1 + 1 / (m : ℝ)) ∈ W := hball (Metric.mem_ball.2 hdist)
  have hmk_y : Quotient.mk ex217Setoid (⟨1 + 1 / (m : ℝ), hy_mem⟩ : Ex217X) ∈ V :=
    (key ⟨1 + 1 / (m : ℝ), hy_mem⟩).1 hyW
  have heq1 : Quotient.mk ex217Setoid (⟨1 + 1 / (m : ℝ), hy_mem⟩ : Ex217X) =
      Quotient.mk ex217Setoid (⟨1 / (m : ℝ), hm_mem⟩ : Ex217X) := by
    apply ex217_mk_of_rel
    right
    show |(1 + 1 / (m : ℝ)) - 1 / (m : ℝ)| = 1
    rw [show (1 + 1 / (m : ℝ)) - 1 / (m : ℝ) = 1 by ring]
    exact abs_one
  have hmk_m : Quotient.mk ex217Setoid (⟨1 / (m : ℝ), hm_mem⟩ : Ex217X) ∈ V := by
    rw [← heq1]
    exact hmk_y
  have h1mW : (1 / (m : ℝ)) ∈ W := (key ⟨1 / (m : ℝ), hm_mem⟩).2 hmk_m
  obtain ⟨δ, hδ, hballm⟩ := Metric.isOpen_iff.1 hW (1 / (m : ℝ)) h1mW
  have hmax : max 0 (1 / (m : ℝ) - δ) < 1 / (m : ℝ) :=
    max_lt (one_div_pos.2 hmpos) (by linarith)
  obtain ⟨a, ha_irr, ha_lo, ha_hi⟩ := exists_irrational_btwn hmax
  have ha0 : 0 < a := lt_of_le_of_lt (le_max_left _ _) ha_lo
  have ha_lo' : 1 / (m : ℝ) - δ < a := lt_of_le_of_lt (le_max_right _ _) ha_lo
  have ha_half : a ≤ 1 / 2 := by linarith
  have ha_mem : a ∈ ex217Set := Or.inl ⟨ha0, ha_half⟩
  have haW : a ∈ W := hballm (Metric.mem_ball.2 (by
    rw [Real.dist_eq]
    exact abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩))
  have haA : (⟨a, ha_mem⟩ : Ex217X) ∈ ex217A := by
    refine ex217_mem_A_iff.2 (Or.inr ⟨⟨ha0, ha_half⟩, fun n _ h => ha_irr ⟨1 / (n : ℚ), ?_⟩⟩)
    push_cast
    exact h.symm
  have hmkA : Quotient.mk ex217Setoid (⟨a, ha_mem⟩ : Ex217X) ∈ V := (key ⟨a, ha_mem⟩).1 haW
  have hw : (⟨Quotient.mk ex217Setoid (⟨a, ha_mem⟩ : Ex217X), Set.mem_image_of_mem _ haA⟩ :
      ↥(Quotient.mk ex217Setoid '' ex217A)) = ex217QB ex217Pt :=
    (key2 _).1 hmkA
  have hval : Quotient.mk ex217Setoid (⟨a, ha_mem⟩ : Ex217X) = Quotient.mk ex217Setoid ex217One :=
    congrArg Subtype.val hw
  rcases ex217_of_mk_eq hval with h1 | h1
  · have h1' : a = 1 := h1
    linarith
  · have h1' : |a - 1| = 1 := h1
    rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 1)).1 h1' with h2 | h2 <;> linarith

/-- Engelking 2.4.17. The restriction `q_B : A → q(A)` of the natural map is not a homeomorphism. -/
theorem ex217QB_not_isHomeomorphism : ¬ Engelking.IsHomeomorphism ex217QB := by
  intro hh
  apply ex217QB_one_not_isIsolatedPoint
  have h1 := ex217_one_isIsolatedPoint
  rw [Engelking.isIsolatedPoint_iff_isOpen_singleton] at h1
  have himg := (Engelking.isHomeomorphism_iff.1 hh).isOpenMap _ h1
  rw [Set.image_singleton] at himg
  rw [Engelking.isIsolatedPoint_iff_isOpen_singleton]
  exact himg

/-- Engelking 2.4.17. The restriction `q_B : A → q(A)` of the natural map is not a quotient mapping. -/
theorem ex217QB_not_isQuotientMapping : ¬ Engelking.IsQuotientMapping ex217QB := by
  intro hq
  have hq' := (Engelking.isQuotientMapping_iff.1 hq).2
  apply ex217QB_one_not_isIsolatedPoint
  have h1 := ex217_one_isIsolatedPoint
  rw [Engelking.isIsolatedPoint_iff_isOpen_singleton] at h1
  rw [Engelking.isIsolatedPoint_iff_isOpen_singleton, ← hq'.isOpen_preimage]
  have hpre : ex217QB ⁻¹' {ex217QB ex217Pt} = {ex217Pt} := by
    ext x
    simp only [Set.mem_preimage, Set.mem_singleton_iff]
    exact ex217QB_injective.eq_iff
  rw [hpre]
  exact h1

end Engelking
