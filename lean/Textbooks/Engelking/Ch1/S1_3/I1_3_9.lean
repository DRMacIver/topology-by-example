import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_8
open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: the rational numbers as a subset of the real line. Used for the rationals of `ℝ`
-- and of the Sorgenfrey line (the latter has the same underlying set as `ℝ`).
/-- The set of rational numbers, as a subset of `ℝ`. -/
def ratSet : Set ℝ := Set.range ((↑) : ℚ → ℝ)

-- LOCAL DEF: the irrational numbers, as the complement of the rationals in `ℝ`.
/-- The set of irrational numbers, as a subset of `ℝ`. -/
def irratSet : Set ℝ := ratSetᶜ

/-! ### Real-number helpers -/

private lemma inv_nat_pos {i : ℕ} (hi : 0 < i) : (0 : ℝ) < 1 / (i : ℝ) :=
  one_div_pos.2 (by exact_mod_cast hi)

/-- Approximating a point of `ℝ²` by a point with rational coordinates. -/
private lemma rat_near (c1 c2 ε : ℝ) (hε : 0 < ε) :
    ∃ q1 q2 : ℚ, (↑q1 - c1) ^ 2 + (↑q2 - c2) ^ 2 < ε ^ 2 := by
  obtain ⟨q1, h1, h1'⟩ := exists_rat_btwn (show c1 - ε / 2 < c1 + ε / 2 by linarith)
  obtain ⟨q2, h2, h2'⟩ := exists_rat_btwn (show c2 - ε / 2 < c2 + ε / 2 by linarith)
  refine ⟨q1, q2, ?_⟩
  have a1 : (↑q1 - c1) ^ 2 < (ε / 2) ^ 2 := by nlinarith
  have a2 : (↑q2 - c2) ^ 2 < (ε / 2) ^ 2 := by nlinarith
  nlinarith [sq_nonneg ε]

/-- If `x > 0`, `0 ≤ ε ≤ x` and `(y - x)² < ε²`, then `y > 0`. -/
private lemma lower_pos {x y ε : ℝ} (hx : 0 < x) (hε : 0 ≤ ε) (hεx : ε ≤ x)
    (h : (y - x) ^ 2 < ε ^ 2) : 0 < y := by
  by_contra hy
  push Not at hy
  nlinarith [mul_nonneg hx.le (neg_nonneg.2 hy), sq_nonneg y, mul_le_mul hεx hεx hε hx.le]

/-- A Cauchy–Schwarz type estimate for sums of vectors in `ℝ²` (squared form). -/
private lemma cross_lt {u1 u2 w1 w2 p q : ℝ} (hp : 0 ≤ p) (hq : 0 ≤ q)
    (hu : u1 ^ 2 + u2 ^ 2 ≤ p ^ 2) (hw : w1 ^ 2 + w2 ^ 2 < q ^ 2) :
    (u1 + w1) ^ 2 + (u2 + w2) ^ 2 < (p + q) ^ 2 := by
  have hcs : (u1 * w1 + u2 * w2) ^ 2 ≤ (u1 ^ 2 + u2 ^ 2) * (w1 ^ 2 + w2 ^ 2) := by
    nlinarith [sq_nonneg (u1 * w2 - u2 * w1)]
  have hprod : (u1 ^ 2 + u2 ^ 2) * (w1 ^ 2 + w2 ^ 2) ≤ p ^ 2 * q ^ 2 :=
    mul_le_mul hu hw.le (by positivity) (by positivity)
  have hsq : (u1 * w1 + u2 * w2) ^ 2 ≤ (p * q) ^ 2 := by
    rw [mul_pow]; linarith
  have hdot : u1 * w1 + u2 * w2 ≤ p * q := by
    nlinarith [mul_nonneg hp hq]
  nlinarith

/-- Given a disc of radius `R` about `(c, d)` containing `(a, b)`, a small disc about `(a, b)`
lies in the bigger disc. -/
private lemma exists_ball_sub {a b c d R : ℝ} (hR : 0 < R)
    (h : (a - c) ^ 2 + (b - d) ^ 2 < R ^ 2) :
    ∃ j : ℕ, 0 < j ∧ ∀ z1 z2 : ℝ, (z1 - a) ^ 2 + (z2 - b) ^ 2 < (1 / (j : ℝ)) ^ 2 →
      (z1 - c) ^ 2 + (z2 - d) ^ 2 < R ^ 2 := by
  set p := Real.sqrt ((a - c) ^ 2 + (b - d) ^ 2) with hp_def
  have hp0 : 0 ≤ p := Real.sqrt_nonneg _
  have hp2 : p ^ 2 = (a - c) ^ 2 + (b - d) ^ 2 := Real.sq_sqrt (by positivity)
  have hpR : p < R := by nlinarith
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 hpR)
  refine ⟨n + 1, Nat.succ_pos n, fun z1 z2 hz => ?_⟩
  have hq : 1 / ((n + 1 : ℕ) : ℝ) < R - p := by push_cast; exact hn
  have hq0 : 0 ≤ 1 / ((n + 1 : ℕ) : ℝ) := by positivity
  have key := cross_lt (u1 := a - c) (u2 := b - d) (w1 := z1 - a) (w2 := z2 - b) hp0 hq0
    hp2.symm.le hz
  have e1 : (a - c) + (z1 - a) = z1 - c := by ring
  have e2 : (b - d) + (z2 - b) = z2 - d := by ring
  rw [e1, e2] at key
  have hsum : p + 1 / ((n + 1 : ℕ) : ℝ) < R := by linarith
  have hsum0 : 0 ≤ p + 1 / ((n + 1 : ℕ) : ℝ) := by linarith
  nlinarith

/-- If `z` lies in the tangent disc of radius `ρ` at `a` (on the line `b = 0`), then `z` is
within distance `2ρ` of the point `(a, 0)` in squared form. -/
private lemma tangent_pos {a ρ z1 z2 : ℝ} (hρ : 0 < ρ)
    (h : (z1 - a) ^ 2 + (z2 - ρ) ^ 2 < ρ ^ 2) : 0 < z2 := by
  by_contra hc
  push Not at hc
  nlinarith [sq_nonneg (z1 - a), sq_nonneg z2, mul_nonneg hρ.le (neg_nonneg.2 hc)]

private lemma tangent_sq_le {a ρ z1 z2 : ℝ} (hρ : 0 < ρ)
    (h : (z1 - a) ^ 2 + (z2 - ρ) ^ 2 < ρ ^ 2) : (z1 - a) ^ 2 + (z2 - 0) ^ 2 < (2 * ρ) ^ 2 := by
  have hz : 0 < z2 := tangent_pos hρ h
  have hlt : z2 < 2 * ρ := by nlinarith
  nlinarith [mul_lt_mul_of_pos_left hlt hρ]

/-! ### Discrete spaces -/

/-- Engelking 1.3.9. In a discrete space every boundary is empty. -/
theorem frontier_eq_empty_of_discrete {X : Type u} [TopologicalSpace X] [DiscreteTopology X]
    (A : Set X) : frontier A = ∅ :=
  (isClopen_discrete A).frontier_eq

/-- Engelking 1.3.9. In a discrete space every derived set is empty. -/
theorem derived_eq_empty_of_discrete {X : Type u} [TopologicalSpace X] [DiscreteTopology X]
    (A : Set X) : Engelking.derived A = ∅ := by
  ext x
  simp only [Set.mem_empty_iff_false, iff_false]
  rw [mem_derived_iff, (isClosed_discrete _).closure_eq]
  intro h
  exact h.2 rfl

/-- Engelking 1.3.9. In a discrete space, a set is dense only if it is the whole space. -/
theorem dense_iff_eq_univ_of_discrete {X : Type u} [TopologicalSpace X] [DiscreteTopology X]
    (A : Set X) : Dense A ↔ A = univ := by
  rw [dense_iff_closure_eq, (isClosed_discrete _).closure_eq]

/-- Engelking 1.3.9. A discrete space is separable iff its cardinality is at most `ℵ₀`. -/
theorem separable_iff_card_le_aleph0_of_discrete {X : Type u} [TopologicalSpace X]
    [DiscreteTopology X] : Engelking.Separable X ↔ Cardinal.mk X ≤ Cardinal.aleph0 := by
  rw [Engelking.separable_iff, Cardinal.mk_le_aleph0_iff]
  constructor
  · intro h
    obtain ⟨s, hs, hd⟩ := h.exists_countable_dense
    have hsu : s = univ := (dense_iff_eq_univ_of_discrete s).1 hd
    rw [hsu] at hs
    exact Set.countable_univ_iff.1 hs
  · intro h
    exact ⟨⟨univ, Set.countable_univ_iff.2 h, dense_univ⟩⟩

/-! ### The real line, rationals and irrationals -/

/-- Engelking 1.3.9. The rationals are dense in the real line. -/
theorem dense_ratSet_real : Dense ratSet :=
  Rat.denseRange_cast

/-- Engelking 1.3.9. The rationals are co-dense in the real line. -/
theorem coDense_ratSet_real : Engelking.CoDense ratSet := by
  unfold Engelking.CoDense
  rw [← compl_eq_univ_sdiff]
  exact dense_irrational

/-- Engelking 1.3.9. The irrationals are dense in the real line. -/
theorem dense_irratSet_real : Dense irratSet :=
  dense_irrational

/-- Engelking 1.3.9. The irrationals are co-dense in the real line. -/
theorem coDense_irratSet_real : Engelking.CoDense irratSet := by
  unfold Engelking.CoDense
  rw [← compl_eq_univ_sdiff]
  unfold irratSet
  rw [compl_compl]
  exact Rat.denseRange_cast

/-! ### The Sorgenfrey line -/

/-- A point of an open set of the Sorgenfrey line lies in a basic interval `[a, q[` inside the set. -/
private lemma sorg_nbhd {U : Set SorgenfreyLine} (hU : IsOpen U) {x : ℝ}
    (hx : x ∈ (U : Set ℝ)) :
    ∃ a : ℝ, ∃ q : ℚ, a ≤ x ∧ x < q ∧ Set.Ico a q ⊆ (U : Set ℝ) := by
  obtain ⟨A, hA, hUA⟩ := (isOpen_sorgenfreyLine_iff U).1 hU
  have hxA : x ∈ ⋃₀ A := by rw [← hUA]; exact hx
  obtain ⟨B, hBA, hxB⟩ := Set.mem_sUnion.1 hxA
  obtain ⟨a, q, -, rfl⟩ := hA hBA
  refine ⟨a, q, hxB.1, hxB.2, ?_⟩
  rw [hUA]
  exact Set.subset_sUnion_of_mem hBA

/-- Engelking 1.3.9. The rationals are dense in the Sorgenfrey line. -/
theorem dense_ratSet_sorgenfrey : @Dense SorgenfreyLine _ (ratSet : Set SorgenfreyLine) := by
  refine dense_iff_inter_open.2 ?_
  rintro U hU ⟨x, hx⟩
  obtain ⟨a, q, hax, hxq, hsub⟩ := sorg_nbhd hU hx
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hxq
  exact ⟨(r : ℝ), hsub ⟨hax.trans hr1.le, hr2⟩, ⟨r, rfl⟩⟩

/-- Engelking 1.3.9. The irrationals are dense in the Sorgenfrey line. -/
theorem dense_irratSet_sorgenfrey : @Dense SorgenfreyLine _ (irratSet : Set SorgenfreyLine) := by
  refine dense_iff_inter_open.2 ?_
  rintro U hU ⟨x, hx⟩
  obtain ⟨a, q, hax, hxq, hsub⟩ := sorg_nbhd hU hx
  obtain ⟨z, hz, hxz, hzq⟩ := exists_irrational_btwn hxq
  exact ⟨z, hsub ⟨hax.trans hxz.le, hzq⟩, hz⟩

/-- Engelking 1.3.9. The rationals are co-dense in the Sorgenfrey line. -/
theorem coDense_ratSet_sorgenfrey : @Engelking.CoDense SorgenfreyLine _ (ratSet : Set SorgenfreyLine) := by
  unfold Engelking.CoDense
  refine dense_iff_inter_open.2 ?_
  rintro U hU ⟨x, hx⟩
  obtain ⟨a, q, hax, hxq, hsub⟩ := sorg_nbhd hU hx
  obtain ⟨z, hz, hxz, hzq⟩ := exists_irrational_btwn hxq
  exact ⟨z, hsub ⟨hax.trans hxz.le, hzq⟩, mem_univ _, hz⟩

/-- Engelking 1.3.9. The irrationals are co-dense in the Sorgenfrey line. -/
theorem coDense_irratSet_sorgenfrey : @Engelking.CoDense SorgenfreyLine _ (irratSet : Set SorgenfreyLine) := by
  unfold Engelking.CoDense
  refine dense_iff_inter_open.2 ?_
  rintro U hU ⟨x, hx⟩
  obtain ⟨a, q, hax, hxq, hsub⟩ := sorg_nbhd hU hx
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hxq
  exact ⟨(r : ℝ), hsub ⟨hax.trans hr1.le, hr2⟩, mem_univ _, fun h => h ⟨r, rfl⟩⟩

/-! ### The Niemytzki plane

The topology of the Niemytzki plane is generated by `niemytzkiNbhd`.  The axioms (BP1)-(BP3) for
that neighbourhood system are proved here directly (they are not taken from Example 1.2.4). -/

private lemma mem_niem_iff {x : NiemytzkiPlane} {V : Set NiemytzkiPlane} :
    V ∈ niemytzkiNbhd x ↔
      (x.1.2 = 0 ∧ ∃ i : ℕ, 0 < i ∧ V = tangentDisc x.1.1 (1 / (i : ℝ)) ∪ {x}) ∨
      (0 < x.1.2 ∧ ∃ i : ℕ, 0 < i ∧ V = centredDisc x (1 / (i : ℝ))) := Iff.rfl

private lemma mem_niem_L1 {x : NiemytzkiPlane} (hx : x.1.2 = 0) {V : Set NiemytzkiPlane} :
    V ∈ niemytzkiNbhd x ↔ ∃ i : ℕ, 0 < i ∧ V = tangentDisc x.1.1 (1 / (i : ℝ)) ∪ {x} := by
  rw [mem_niem_iff]
  constructor
  · rintro (⟨_, h⟩ | ⟨h, _⟩)
    · exact h
    · exact absurd hx h.ne'
  · exact fun h => Or.inl ⟨hx, h⟩

private lemma mem_niem_L2 {x : NiemytzkiPlane} (hx : 0 < x.1.2) {V : Set NiemytzkiPlane} :
    V ∈ niemytzkiNbhd x ↔ ∃ i : ℕ, 0 < i ∧ V = centredDisc x (1 / (i : ℝ)) := by
  rw [mem_niem_iff]
  constructor
  · rintro (⟨h, _⟩ | ⟨_, h⟩)
    · exact absurd h hx.ne'
    · exact h
  · exact fun h => Or.inr ⟨hx, h⟩

private lemma mem_tangent {a r : ℝ} {z : NiemytzkiPlane} :
    z ∈ tangentDisc a r ↔ (z.1.1 - a) ^ 2 + (z.1.2 - r) ^ 2 < r ^ 2 := Iff.rfl

private lemma mem_centred {x z : NiemytzkiPlane} {r : ℝ} :
    z ∈ centredDisc x r ↔ (z.1.1 - x.1.1) ^ 2 + (z.1.2 - x.1.2) ^ 2 < r ^ 2 := Iff.rfl

private lemma tangent_mono {a r r' : ℝ} {z : NiemytzkiPlane} (hr' : r' ≤ r)
    (h : z ∈ tangentDisc a r') : z ∈ tangentDisc a r := by
  have hz : (0 : ℝ) ≤ z.1.2 := z.2
  have h' : (z.1.1 - a) ^ 2 + (z.1.2 - r') ^ 2 < r' ^ 2 := h
  show (z.1.1 - a) ^ 2 + (z.1.2 - r) ^ 2 < r ^ 2
  nlinarith [mul_nonneg hz (sub_nonneg.2 hr')]

private lemma centred_mono {x : NiemytzkiPlane} {r r' : ℝ} (hr : r' ≤ r) (hr' : 0 ≤ r') :
    centredDisc x r' ⊆ centredDisc x r := by
  intro z hz
  have h' := mem_centred.1 hz
  have h2 : r' ^ 2 ≤ r ^ 2 := by nlinarith
  exact mem_centred.2 (lt_of_lt_of_le h' h2)

/-- The neighbourhood system `niemytzkiNbhd` satisfies (BP1)-(BP3). -/
private lemma niem_BP : NbhdSystemAxioms niemytzkiNbhd where
  nonempty := by
    intro x
    rcases x.2.eq_or_lt with h | h
    · exact ⟨_, (mem_niem_L1 h.symm).2 ⟨1, one_pos, rfl⟩⟩
    · exact ⟨_, (mem_niem_L2 h).2 ⟨1, one_pos, rfl⟩⟩
  mem := by
    intro x U hU
    rcases mem_niem_iff.1 hU with ⟨_, i, _, rfl⟩ | ⟨h, i, hi, rfl⟩
    · exact Set.mem_union_right _ (Set.mem_singleton x)
    · refine mem_centred.2 ?_
      have h1 := pow_pos (inv_nat_pos hi) 2
      have e : (x.1.1 - x.1.1) ^ 2 + (x.1.2 - x.1.2) ^ 2 = 0 := by ring
      rw [e]
      exact h1
  trans := by
    intro x y U hxU hU
    rcases mem_niem_iff.1 hU with ⟨hy, i, hi, rfl⟩ | ⟨hy, i, hi, rfl⟩
    · have hr := inv_nat_pos hi
      rcases hxU with hxT | hxy
      · have hx2 : 0 < x.1.2 := tangent_pos hr (mem_tangent.1 hxT)
        obtain ⟨j, hj, hball⟩ := exists_ball_sub hr (mem_tangent.1 hxT)
        refine ⟨centredDisc x (1 / (j : ℝ)), (mem_niem_L2 hx2).2 ⟨j, hj, rfl⟩, ?_⟩
        intro w hw
        exact Set.mem_union_left _ (mem_tangent.2 (hball _ _ (mem_centred.1 hw)))
      · rw [mem_singleton_iff] at hxy
        refine ⟨tangentDisc y.1.1 (1 / (i : ℝ)) ∪ {y}, ?_, subset_rfl⟩
        rw [hxy]
        exact (mem_niem_L1 hy).2 ⟨i, hi, rfl⟩
    · have hr := inv_nat_pos hi
      obtain ⟨j, hj, hball⟩ := exists_ball_sub hr (mem_centred.1 hxU)
      rcases x.2.eq_or_lt with hx0 | hx0
      · refine ⟨tangentDisc x.1.1 (1 / ((2 * j : ℕ) : ℝ)) ∪ {x},
          (mem_niem_L1 hx0.symm).2 ⟨2 * j, by omega, rfl⟩, ?_⟩
        intro w hw
        rcases hw with hwT | hwx
        · have hρ : (0 : ℝ) < 1 / ((2 * j : ℕ) : ℝ) := inv_nat_pos (by omega)
          have h1 := tangent_sq_le hρ (mem_tangent.1 hwT)
          have h2 : 2 * (1 / ((2 * j : ℕ) : ℝ)) = 1 / (j : ℝ) := by
            have hj' : (j : ℝ) ≠ 0 := by positivity
            push_cast
            field_simp
          rw [h2] at h1
          have hxz : (w.1.1 - x.1.1) ^ 2 + (w.1.2 - x.1.2) ^ 2 < (1 / (j : ℝ)) ^ 2 := by
            rw [← hx0]
            exact h1
          exact mem_centred.2 (hball _ _ hxz)
        · rw [mem_singleton_iff] at hwx
          rw [hwx]
          exact hxU
      · refine ⟨centredDisc x (1 / (j : ℝ)), (mem_niem_L2 hx0).2 ⟨j, hj, rfl⟩, ?_⟩
        intro w hw
        exact mem_centred.2 (hball _ _ (mem_centred.1 hw))
  inter := by
    intro x U₁ h₁ U₂ h₂
    rcases x.2.eq_or_lt with hx0 | hx0
    · obtain ⟨i, hi, rfl⟩ := (mem_niem_L1 hx0.symm).1 h₁
      obtain ⟨i', hi', rfl⟩ := (mem_niem_L1 hx0.symm).1 h₂
      have hpos : (0 : ℝ) < (i : ℝ) := by exact_mod_cast hi
      have hpos' : (0 : ℝ) < (i' : ℝ) := by exact_mod_cast hi'
      have hle1 : 1 / ((i + i' : ℕ) : ℝ) ≤ 1 / (i : ℝ) :=
        one_div_le_one_div_of_le hpos (by push_cast; linarith)
      have hle2 : 1 / ((i + i' : ℕ) : ℝ) ≤ 1 / (i' : ℝ) :=
        one_div_le_one_div_of_le hpos' (by push_cast; linarith)
      refine ⟨tangentDisc x.1.1 (1 / ((i + i' : ℕ) : ℝ)) ∪ {x},
        (mem_niem_L1 hx0.symm).2 ⟨i + i', by omega, rfl⟩, ?_⟩
      intro z hz
      rw [Set.mem_union] at hz
      rcases hz with hzT | hzx
      · exact Set.mem_inter (Set.mem_union_left _ (tangent_mono hle1 hzT))
          (Set.mem_union_left _ (tangent_mono hle2 hzT))
      · rw [Set.mem_singleton_iff] at hzx
        rw [hzx]
        exact Set.mem_inter (Set.mem_union_right _ rfl) (Set.mem_union_right _ rfl)
    · obtain ⟨i, hi, rfl⟩ := (mem_niem_L2 hx0).1 h₁
      obtain ⟨i', hi', rfl⟩ := (mem_niem_L2 hx0).1 h₂
      have hpos : (0 : ℝ) < (i : ℝ) := by exact_mod_cast hi
      have hpos' : (0 : ℝ) < (i' : ℝ) := by exact_mod_cast hi'
      have hle1 : 1 / ((i + i' : ℕ) : ℝ) ≤ 1 / (i : ℝ) :=
        one_div_le_one_div_of_le hpos (by push_cast; linarith)
      have hle2 : 1 / ((i + i' : ℕ) : ℝ) ≤ 1 / (i' : ℝ) :=
        one_div_le_one_div_of_le hpos' (by push_cast; linarith)
      refine ⟨centredDisc x (1 / ((i + i' : ℕ) : ℝ)),
        (mem_niem_L2 hx0).2 ⟨i + i', by omega, rfl⟩, ?_⟩
      intro z hz
      exact Set.mem_inter
        (centred_mono hle1 (by positivity) hz) (centred_mono hle2 (by positivity) hz)

/-- The open sets of the Niemytzki plane are the sets such that each point has a basic
neighbourhood inside them. -/
private lemma niem_isOpen_iff {U : Set NiemytzkiPlane} :
    IsOpen U ↔ ∀ x ∈ U, ∃ V ∈ niemytzkiNbhd x, V ⊆ U := by
  have key : IsOpen U ↔ IsOpen[topologyOfNbhdSystem niemytzkiNbhd] U := Iff.rfl
  rw [key, NbhdSystemAxioms.isOpen_topologyOfNbhdSystem_iff niem_BP]
  constructor
  · rintro ⟨A, hA, rfl⟩ x hx
    obtain ⟨W, hWA, hxW⟩ := Set.mem_sUnion.1 hx
    obtain ⟨y, hy⟩ := mem_iUnion.1 (hA hWA)
    obtain ⟨V, hV, hVW⟩ := niem_BP.trans x y W hxW hy
    exact ⟨V, hV, hVW.trans (Set.subset_sUnion_of_mem hWA)⟩
  · intro h
    refine ⟨{W | ∃ x ∈ U, W ∈ niemytzkiNbhd x ∧ W ⊆ U}, ?_, ?_⟩
    · rintro W ⟨x, -, hW, -⟩
      exact mem_iUnion.2 ⟨x, hW⟩
    · ext z
      constructor
      · intro hz
        obtain ⟨V, hV, hVU⟩ := h z hz
        exact ⟨V, ⟨z, hz, hV, hVU⟩, niem_BP.mem z V hV⟩
      · rintro ⟨W, ⟨x, -, -, hWU⟩, hzW⟩
        exact hWU hzW

private lemma niem_T_open {x : NiemytzkiPlane} (hx : x.1.2 = 0) {R : ℝ} (hR : 0 < R) :
    IsOpen (tangentDisc x.1.1 R ∪ {x}) := by
  rw [niem_isOpen_iff]
  rintro z (hzT | hzx)
  · have hz2 : 0 < z.1.2 := tangent_pos hR (mem_tangent.1 hzT)
    obtain ⟨j, hj, hball⟩ := exists_ball_sub hR (mem_tangent.1 hzT)
    refine ⟨centredDisc z (1 / (j : ℝ)), (mem_niem_L2 hz2).2 ⟨j, hj, rfl⟩, ?_⟩
    intro w hw
    exact Set.mem_union_left _ (mem_tangent.2 (hball _ _ (mem_centred.1 hw)))
  · rw [Set.mem_singleton_iff] at hzx
    rw [hzx]
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hR
    have hle : 1 / ((n + 1 : ℕ) : ℝ) ≤ R := by push_cast; exact hn.le
    refine ⟨tangentDisc x.1.1 (1 / ((n + 1 : ℕ) : ℝ)) ∪ {x},
      (mem_niem_L1 hx).2 ⟨n + 1, Nat.succ_pos n, rfl⟩, ?_⟩
    intro w hw
    rcases hw with hwT | hwx
    · exact Set.mem_union_left _ (tangent_mono hle hwT)
    · rw [Set.mem_singleton_iff] at hwx
      rw [hwx]
      exact Set.mem_union_right _ rfl

/-- The half-plane `L₂ = {b > 0}` is open in the Niemytzki plane. -/
private lemma niem_L2_isOpen : IsOpen niemytzkiL2 := by
  rw [niem_isOpen_iff]
  intro x hx
  have hx' : 0 < x.1.2 := hx
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hx'
  have hr : 1 / ((n + 1 : ℕ) : ℝ) ≤ x.1.2 := by push_cast; exact hn.le
  have hr0 : (0 : ℝ) ≤ 1 / ((n + 1 : ℕ) : ℝ) := by positivity
  refine ⟨centredDisc x (1 / ((n + 1 : ℕ) : ℝ)), (mem_niem_L2 hx').2 ⟨n + 1, Nat.succ_pos n, rfl⟩, ?_⟩
  intro z hz
  have h' := mem_centred.1 hz
  have h2 : (z.1.2 - x.1.2) ^ 2 < (1 / ((n + 1 : ℕ) : ℝ)) ^ 2 := by
    nlinarith [sq_nonneg (z.1.1 - x.1.1)]
  show 0 < z.1.2
  exact lower_pos hx' hr0 hr h2

/-- Every non-empty open set of the Niemytzki plane meets `L₂`. -/
private lemma niem_meets_L2 {U : Set NiemytzkiPlane} (hU : IsOpen U) {x : NiemytzkiPlane}
    (hx : x ∈ U) : ∃ w ∈ U, 0 < w.1.2 := by
  rw [niem_isOpen_iff] at hU
  obtain ⟨V, hV, hVU⟩ := hU x hx
  rcases x.2.eq_or_lt with h0 | h0
  · obtain ⟨i, hi, rfl⟩ := (mem_niem_L1 h0.symm).1 hV
    have hr := inv_nat_pos hi
    let w : NiemytzkiPlane := ⟨(x.1.1, 1 / (i : ℝ)), hr.le⟩
    have hw : w ∈ tangentDisc x.1.1 (1 / (i : ℝ)) := by
      rw [mem_tangent]
      show (x.1.1 - x.1.1) ^ 2 + (1 / (i : ℝ) - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2
      nlinarith [mul_pos hr hr]
    exact ⟨w, hVU (Set.mem_union_left _ hw), hr⟩
  · exact ⟨x, hx, h0⟩

/-- Engelking 1.3.9. The set `L₂` is dense in the Niemytzki plane. -/
theorem dense_niemytzkiL2 : Dense niemytzkiL2 := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨x, hx⟩
  obtain ⟨w, hwU, hw⟩ := niem_meets_L2 hU hx
  exact ⟨w, hwU, hw⟩

/-- Engelking 1.3.9. The line `L₁` is nowhere dense in the Niemytzki plane. -/
theorem nowhereDense_niemytzkiL1 : Engelking.NowhereDense niemytzkiL1 := by
  unfold Engelking.NowhereDense
  rw [coDense_iff_interior_eq_empty, Set.eq_empty_iff_forall_notMem]
  intro w hw
  obtain ⟨w', hw'O, hw'2⟩ := niem_meets_L2 isOpen_interior hw
  have hcl : w' ∈ closure niemytzkiL1 := interior_subset hw'O
  obtain ⟨z, hzL2, hzL1⟩ := mem_closure_iff.1 hcl niemytzkiL2 niem_L2_isOpen hw'2
  have h1 : 0 < z.1.2 := hzL2
  have h2 : z.1.2 = 0 := hzL1
  linarith

/-- Engelking 1.3.9. The derived set of `L₁` in the Niemytzki plane is empty. -/
theorem derived_niemytzkiL1_eq_empty : Engelking.derived niemytzkiL1 = ∅ := by
  ext x
  simp only [Set.mem_empty_iff_false, iff_false]
  rw [mem_derived_iff]
  intro hx
  rcases x.2.eq_or_lt with h0 | h0
  · obtain ⟨z, hzU, hz⟩ := mem_closure_iff.1 hx (tangentDisc x.1.1 1 ∪ {x})
      (niem_T_open h0.symm one_pos) (Set.mem_union_right _ rfl)
    have hzL1 : z.1.2 = 0 := ((Set.mem_sdiff z).1 hz).1
    have hzx : z ∉ ({x} : Set NiemytzkiPlane) := ((Set.mem_sdiff z).1 hz).2
    rcases hzU with hzT | hzX
    · have hpos : 0 < z.1.2 := tangent_pos one_pos (mem_tangent.1 hzT)
      linarith
    · exact absurd hzX hzx
  · obtain ⟨z, hzU, hz⟩ := mem_closure_iff.1 hx niemytzkiL2 niem_L2_isOpen h0
    have h1 : 0 < z.1.2 := hzU
    have h2 : z.1.2 = 0 := ((Set.mem_sdiff z).1 hz).1
    linarith

/-- Engelking 1.3.9. `L₂` is dense in itself. -/
theorem denseInItself_niemytzkiL2 : Engelking.DenseInItself niemytzkiL2 := by
  unfold Engelking.DenseInItself
  intro x hx
  have hx' : 0 < x.1.2 := hx
  rw [mem_derived_iff_forall_isNbhd]
  rintro U ⟨hUo, hxU⟩
  rw [niem_isOpen_iff] at hUo
  obtain ⟨V, hV, hVU⟩ := hUo x hxU
  obtain ⟨i, hi, rfl⟩ := (mem_niem_L2 hx').1 hV
  have hr := inv_nat_pos hi
  have hpos : (0 : ℝ) ≤ x.1.2 + 1 / (i : ℝ) / 2 := by linarith
  let y : NiemytzkiPlane := ⟨(x.1.1, x.1.2 + 1 / (i : ℝ) / 2), hpos⟩
  have hyV : y ∈ centredDisc x (1 / (i : ℝ)) := by
    rw [mem_centred]
    show (x.1.1 - x.1.1) ^ 2 + (x.1.2 + 1 / (i : ℝ) / 2 - x.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2
    nlinarith [mul_pos hr hr]
  refine ⟨y, ⟨hVU hyV, ?_⟩, ?_⟩
  · show 0 < x.1.2 + 1 / (i : ℝ) / 2
    linarith
  · intro h
    have h2 : y.1.2 = x.1.2 := by rw [h]
    have h3 : y.1.2 = x.1.2 + 1 / (i : ℝ) / 2 := rfl
    linarith

/-- A countable dense subset of the Niemytzki plane: the points with rational coordinates. -/
private lemma niem_rat_dense :
    ∃ D : Set NiemytzkiPlane, D.Countable ∧ Dense D := by
  refine ⟨Set.range (fun p : {p : ℚ × ℚ // 0 ≤ p.2} =>
    (⟨((p.1.1 : ℝ), (p.1.2 : ℝ)), Rat.cast_nonneg.2 p.2⟩ : NiemytzkiPlane)),
    Set.countable_range _, ?_⟩
  rw [dense_iff_inter_open]
  rintro U hU ⟨x, hx⟩
  rw [niem_isOpen_iff] at hU
  obtain ⟨V, hV, hVU⟩ := hU x hx
  rcases x.2.eq_or_lt with h0 | h0
  · obtain ⟨i, hi, rfl⟩ := (mem_niem_L1 h0.symm).1 hV
    have hr := inv_nat_pos hi
    obtain ⟨q1, q2, hq⟩ := rat_near x.1.1 (1 / (i : ℝ)) (1 / (i : ℝ)) hr
    have hq2 : (0 : ℝ) < q2 := tangent_pos hr hq
    have hq2' : (0 : ℚ) < q2 := by exact_mod_cast hq2
    refine ⟨⟨((q1 : ℝ), (q2 : ℝ)), Rat.cast_nonneg.2 hq2'.le⟩,
      hVU (Set.mem_union_left _ (mem_tangent.2 hq)), ⟨⟨(q1, q2), hq2'.le⟩, rfl⟩⟩
  · obtain ⟨i, hi, rfl⟩ := (mem_niem_L2 h0).1 hV
    have hr := inv_nat_pos hi
    have hε : 0 < min (1 / (i : ℝ)) x.1.2 := lt_min hr h0
    obtain ⟨q1, q2, hq⟩ := rat_near x.1.1 x.1.2 _ hε
    have hq2 : (0 : ℝ) < q2 :=
      lower_pos h0 hε.le (min_le_right _ _) (by nlinarith [sq_nonneg ((q1 : ℝ) - x.1.1)])
    have hq2' : (0 : ℚ) < q2 := by exact_mod_cast hq2
    have hin : (q1 : ℝ) - x.1.1 = (q1 : ℝ) - x.1.1 := rfl
    refine ⟨⟨((q1 : ℝ), (q2 : ℝ)), Rat.cast_nonneg.2 hq2'.le⟩,
      hVU (mem_centred.2 ?_), ⟨⟨(q1, q2), hq2'.le⟩, rfl⟩⟩
    exact lt_of_lt_of_le hq (pow_le_pow_left₀ hε.le (min_le_left _ _) 2)

/-- Engelking 1.3.9. The Niemytzki plane is separable. -/
theorem separable_niemytzkiPlane : Engelking.Separable NiemytzkiPlane := by
  obtain ⟨D, hc, hd⟩ := niem_rat_dense
  exact Engelking.separable_iff.2 ⟨⟨D, hc, hd⟩⟩

/-! ### Example 1.1.8 -/

/-- Engelking 1.3.9 (Example 1.1.8). In the space of Example 1.1.8 (an infinite set with the
cofinite-at-a-point topology), the only accumulation point is the distinguished point `x₀`. -/
theorem derived_univ_cofiniteAtPoint {X : Type u} [Infinite X] (x₀ : X) :
    @Engelking.derived X (cofiniteAtPoint x₀) univ = {x₀} := by
  ext x
  have hinf : (univ \ {x} : Set X).Infinite := Set.infinite_univ.sdiff (Set.finite_singleton x)
  rw [@mem_derived_iff X (cofiniteAtPoint x₀), cofiniteAtPoint_closure_of_infinite x₀ hinf]
  simp

/-- Engelking 1.3.9 (Example 1.1.8). In the space of Example 1.1.8, every point other than `x₀`
is isolated. -/
theorem isIsolatedPoint_cofiniteAtPoint_of_ne {X : Type u} [Infinite X] (x₀ x : X)
    (hx : x ≠ x₀) : @Engelking.IsIsolatedPoint X (cofiniteAtPoint x₀) x := by
  unfold Engelking.IsIsolatedPoint Engelking.IsIsolatedPointOf
  refine ⟨Set.mem_univ x, ?_⟩
  rw [derived_univ_cofiniteAtPoint x₀]
  exact fun h => hx (Set.mem_singleton_iff.1 h)

/-! ### Separability -/

/-- Engelking 1.3.9. The real line is separable. -/
theorem separable_real : Engelking.Separable ℝ :=
  Engelking.separable_iff.2 ⟨⟨ratSet, Set.countable_range _, dense_ratSet_real⟩⟩

/-- Engelking 1.3.9. The interval `I = [0,1]` is separable. -/
theorem separable_unitInterval : Engelking.Separable unitInterval :=
  Engelking.separable_iff.2 inferInstance

/-- Engelking 1.3.9. The Sorgenfrey line is separable. -/
theorem separable_sorgenfreyLine : Engelking.Separable SorgenfreyLine :=
  Engelking.separable_iff.2 ⟨⟨ratSet, Set.countable_range _, dense_ratSet_sorgenfrey⟩⟩

end Engelking
