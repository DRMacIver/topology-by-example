import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_5.I1_5_2

open Set Topology

namespace Engelking

/-! Engelking 3.1.26 (Alexandroff double circle).

The glossary's `arcOfC1` takes the closed arc, which makes (BP2) fail at endpoints (see the note below).
The statements here use the open-arc reading of `V_j` and are about that neighbourhood system. -/

-- LOCAL DEF: the open arc of `C₁` centred at `z` of length `1/j` (half-angle `1/(2j)`, endpoints excluded).
noncomputable def openArcOfC1 (z : ℝ × ℝ) (j : ℕ+) : Set (ℝ × ℝ) :=
  {w | ∃ t : ℝ, |t| < 1 / (2 * (j : ℝ)) ∧ w = rotPlane t z}

-- LOCAL DEF: `U_j(z) = V_j ∪ p(V_j \ {z})` with the open arc `V_j`, as a subset of the double circle.
noncomputable def openDoubleCircleU (z : AlexandroffDoubleCircle) (j : ℕ+) : Set AlexandroffDoubleCircle :=
  {q | q.1 ∈ openArcOfC1 z.1 j ∪ projC1ToC2 '' (openArcOfC1 z.1 j \ {z.1})}

-- LOCAL DEF: the neighbourhood system `𝓑(z)` of Engelking 3.1.26 with open arcs `V_j`.
noncomputable def openDoubleCircleNbhd (z : AlexandroffDoubleCircle) : Set (Set AlexandroffDoubleCircle) :=
  {U | (z.1 ∈ circleC1 ∧ ∃ j : ℕ+, U = openDoubleCircleU z j) ∨ (z.1 ∈ circleC2 ∧ U = {z})}

/-! ### Auxiliary facts (all private) -/

private lemma mem_arc_iff {z w : ℝ × ℝ} {j : ℕ+} :
    w ∈ openArcOfC1 z j ↔ ∃ t : ℝ, |t| < 1 / (2 * (j : ℝ)) ∧ w = rotPlane t z :=
  Iff.rfl

private lemma mem_doubleU_iff {z q : AlexandroffDoubleCircle} {j : ℕ+} :
    q ∈ openDoubleCircleU z j ↔
      q.1 ∈ openArcOfC1 z.1 j ∪ projC1ToC2 '' (openArcOfC1 z.1 j \ {z.1}) :=
  Iff.rfl

private lemma arc_radius_pos (j : ℕ+) : (0 : ℝ) < 1 / (2 * (j : ℝ)) := by
  have hj : (0 : ℝ) < (j : ℝ) := by exact_mod_cast j.pos
  exact one_div_pos.2 (mul_pos two_pos hj)

private lemma rot_zero' (p : ℝ × ℝ) : rotPlane 0 p = p := by
  simp [rotPlane]

private lemma rot_add' (a b : ℝ) (p : ℝ × ℝ) :
    rotPlane a (rotPlane b p) = rotPlane (a + b) p := by
  simp only [rotPlane, Real.cos_add, Real.sin_add, Prod.mk.injEq]
  constructor <;> ring

private lemma rot_norm (t : ℝ) (p : ℝ × ℝ) :
    (rotPlane t p).1 ^ 2 + (rotPlane t p).2 ^ 2 = p.1 ^ 2 + p.2 ^ 2 := by
  simp only [rotPlane]
  linear_combination (p.1 ^ 2 + p.2 ^ 2) * Real.sin_sq_add_cos_sq t

/-- Squared Euclidean distance in the plane. -/
private def alexSq (a b : ℝ × ℝ) : ℝ := (a.1 - b.1) ^ 2 + (a.2 - b.2) ^ 2

private lemma alexSq_pos {p q : ℝ × ℝ} (h : p ≠ q) : 0 < alexSq p q := by
  unfold alexSq
  by_contra hcon
  rw [not_lt] at hcon
  apply h
  have h1 : (p.1 - q.1) ^ 2 = 0 :=
    le_antisymm (by linarith [sq_nonneg (p.2 - q.2)]) (sq_nonneg _)
  have h2 : (p.2 - q.2) ^ 2 = 0 :=
    le_antisymm (by linarith [sq_nonneg (p.1 - q.1)]) (sq_nonneg _)
  have e1 : p.1 - q.1 = 0 := (pow_eq_zero_iff two_ne_zero).1 h1
  have e2 : p.2 - q.2 = 0 := (pow_eq_zero_iff two_ne_zero).1 h2
  exact Prod.ext (by linarith) (by linarith)

/-- A rotation of `p ∈ C₁` moves it by at most its angle (in squared distance). -/
private lemma alexSq_rot_le (t : ℝ) (p : ℝ × ℝ) (hp : p.1 ^ 2 + p.2 ^ 2 = 1) :
    alexSq (rotPlane t p) p ≤ t ^ 2 := by
  have hc := Real.one_sub_sq_div_two_le_cos (x := t)
  have key : alexSq (rotPlane t p) p = 2 - 2 * Real.cos t := by
    simp only [alexSq, rotPlane]
    linear_combination ((Real.cos t - 1) ^ 2 + Real.sin t ^ 2) * hp + Real.sin_sq_add_cos_sq t
  rw [key]
  linarith

private lemma arc_norm {z w : ℝ × ℝ} {j : ℕ+} (hz : z.1 ^ 2 + z.2 ^ 2 = 1)
    (hw : w ∈ openArcOfC1 z j) : w.1 ^ 2 + w.2 ^ 2 = 1 := by
  obtain ⟨t, _, rfl⟩ := mem_arc_iff.1 hw
  rw [rot_norm]
  exact hz

private lemma arc_alexSq_le {p w : ℝ × ℝ} {N : ℕ+} (hp : p.1 ^ 2 + p.2 ^ 2 = 1)
    (hw : w ∈ openArcOfC1 p N) : alexSq w p ≤ (1 / (2 * (N : ℝ))) ^ 2 := by
  obtain ⟨s, hs, rfl⟩ := mem_arc_iff.1 hw
  have hb := abs_lt.1 hs
  have h1 := alexSq_rot_le s p hp
  have h2 : s ^ 2 ≤ (1 / (2 * (N : ℝ))) ^ 2 := sq_le_sq' hb.1.le hb.2.le
  linarith

private lemma exists_pnat_small {ε : ℝ} (hε : 0 < ε) : ∃ N : ℕ+, 1 / (2 * (N : ℝ)) < ε := by
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
  refine ⟨⟨n + 1, Nat.succ_pos n⟩, ?_⟩
  have h1 : 1 < (n : ℝ) * ε := (div_lt_iff₀ hε).1 hn
  show 1 / (2 * ((n + 1 : ℕ) : ℝ)) < ε
  push_cast
  rw [div_lt_iff₀ (by positivity)]
  nlinarith

/-- For `p ∈ C₁` and any `q`, small open arcs about `p` avoid `q` (apart from `p` itself). -/
private lemma exists_avoid {p : ℝ × ℝ} (hp : p.1 ^ 2 + p.2 ^ 2 = 1) (q : ℝ × ℝ) {ε : ℝ}
    (hε : 0 < ε) :
    ∃ N : ℕ+, 1 / (2 * (N : ℝ)) < ε ∧ ∀ w ∈ openArcOfC1 p N, w ≠ p → w ≠ q := by
  by_cases hq : q = p
  · obtain ⟨N, hN⟩ := exists_pnat_small hε
    exact ⟨N, hN, fun w _ hwp hwq => hwp (hwq.trans hq)⟩
  · have hD : 0 < alexSq q p := alexSq_pos hq
    obtain ⟨N, hN⟩ := exists_pnat_small (lt_min hε (lt_min one_pos hD))
    refine ⟨N, lt_of_lt_of_le hN (min_le_left _ _), fun w hw _ hwq => ?_⟩
    obtain ⟨t, ht, rfl⟩ := mem_arc_iff.1 hw
    have hsq := alexSq_rot_le t p hp
    rw [hwq] at hsq
    have hA : 1 / (2 * (N : ℝ)) < alexSq q p :=
      lt_of_lt_of_le hN ((min_le_right _ _).trans (min_le_right _ _))
    have hB : 1 / (2 * (N : ℝ)) ≤ 1 :=
      le_of_lt (lt_of_lt_of_le hN ((min_le_right _ _).trans (min_le_left _ _)))
    have hpos : 0 < 1 / (2 * (N : ℝ)) := by positivity
    have hbd := abs_lt.1 ht
    nlinarith [mul_pos (sub_pos.2 hbd.2) (show 0 < 1 / (2 * (N : ℝ)) + t by linarith [hbd.1]),
      mul_nonneg hpos.le (sub_nonneg.2 hB)]

/-- Two distinct points of `C₁` have some small open arcs that are disjoint. -/
private lemma exists_arc_disjoint {p q : ℝ × ℝ} (hq : q.1 ^ 2 + q.2 ^ 2 = 1) (hpq : p ≠ q) :
    ∃ N : ℕ+, ∀ w ∈ openArcOfC1 p N, w ∉ openArcOfC1 q N := by
  have hD : 0 < alexSq p q := alexSq_pos hpq
  obtain ⟨N, hN⟩ :=
    exists_pnat_small (lt_min (by norm_num : (0 : ℝ) < 1 / 2) (by linarith : (0 : ℝ) < alexSq p q / 2))
  refine ⟨N, fun w hwp hwq => ?_⟩
  obtain ⟨s, hs, hweq⟩ := mem_arc_iff.1 hwp
  obtain ⟨r, hr, hreq⟩ := mem_arc_iff.1 hwq
  have hpeq : rotPlane (r - s) q = p := by
    rw [show r - s = -s + r by ring, ← rot_add', ← hreq, hweq, rot_add',
      show -s + s = 0 by ring, rot_zero']
  have hle : alexSq p q ≤ (r - s) ^ 2 := by
    rw [← hpeq]
    exact alexSq_rot_le _ _ hq
  set h := 1 / (2 * (N : ℝ)) with hh
  have hpos : 0 < h := by rw [hh]; positivity
  have hr' := abs_lt.1 hr
  have hs' := abs_lt.1 hs
  have h1 : -(2 * h) < r - s := by linarith [hr'.1, hs'.2]
  have h2 : r - s < 2 * h := by linarith [hr'.2, hs'.1]
  have hh12 : h < 1 / 2 := lt_of_lt_of_le hN (min_le_left _ _)
  have hD2 : h < alexSq p q / 2 := lt_of_lt_of_le hN (min_le_right _ _)
  nlinarith [mul_pos (show (0 : ℝ) < 2 * h - (r - s) by linarith)
      (show (0 : ℝ) < 2 * h + (r - s) by linarith),
    mul_nonneg hpos.le (show (0 : ℝ) ≤ 1 - 2 * h by linarith)]

private lemma proj_norm {w : ℝ × ℝ} (hw : w.1 ^ 2 + w.2 ^ 2 = 1) :
    (projC1ToC2 w).1 ^ 2 + (projC1ToC2 w).2 ^ 2 = 2 := by
  have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  simp only [projC1ToC2, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  linear_combination (w.1 ^ 2 + w.2 ^ 2) * h2 + 2 * hw

private lemma projC1ToC2_inj {w w' : ℝ × ℝ} (h : projC1ToC2 w = projC1ToC2 w') : w = w' := by
  have hs : Real.sqrt 2 ≠ 0 := by positivity
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp only [projC1ToC2, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at h1 h2
  exact Prod.ext (mul_left_cancel₀ hs h1) (mul_left_cancel₀ hs h2)

private lemma c1_norm {p : ℝ × ℝ} (h : p ∈ circleC1) : p.1 ^ 2 + p.2 ^ 2 = 1 := h

private lemma c2_norm {p : ℝ × ℝ} (h : p ∈ circleC2) : p.1 ^ 2 + p.2 ^ 2 = 2 := h

private lemma not_C1_C2 {p : ℝ × ℝ} (h1 : p ∈ circleC1) (h2 : p ∈ circleC2) : False := by
  have e1 := c1_norm h1
  have e2 := c2_norm h2
  linarith

private lemma x_in_C1_or_C2 (x : AlexandroffDoubleCircle) : x.1 ∈ circleC1 ∨ x.1 ∈ circleC2 :=
  (Set.mem_union _ _ _).1 x.2

private lemma inter_eq_empty_of_forall {α : Type*} {U V : Set α}
    (h : ∀ q, q ∈ U → q ∈ V → False) : U ∩ V = ∅ := by
  ext q
  exact ⟨fun hq => (h q hq.1 hq.2).elim, fun hq => False.elim hq⟩

private lemma mem_nbhd_C1 {z : AlexandroffDoubleCircle} (h : z.1 ∈ circleC1) (j : ℕ+) :
    openDoubleCircleU z j ∈ openDoubleCircleNbhd z :=
  Or.inl ⟨h, j, rfl⟩

private lemma mem_nbhd_C2 {z : AlexandroffDoubleCircle} (h : z.1 ∈ circleC2) :
    ({z} : Set AlexandroffDoubleCircle) ∈ openDoubleCircleNbhd z :=
  Or.inr ⟨h, rfl⟩

private lemma nbhd_cases {z : AlexandroffDoubleCircle} {U : Set AlexandroffDoubleCircle}
    (hU : U ∈ openDoubleCircleNbhd z) :
    (z.1 ∈ circleC1 ∧ ∃ j : ℕ+, U = openDoubleCircleU z j) ∨ (z.1 ∈ circleC2 ∧ U = {z}) :=
  hU

/-- The neighbourhoods `U_j(z)` shrink as `j` grows. -/
private lemma doubleU_anti {x : AlexandroffDoubleCircle} {a b : ℕ+} (hab : a ≤ b) :
    openDoubleCircleU x b ⊆ openDoubleCircleU x a := by
  have hle : 1 / (2 * (b : ℝ)) ≤ 1 / (2 * (a : ℝ)) := by
    have ha : (0 : ℝ) < (a : ℝ) := by exact_mod_cast a.pos
    have hab' : (a : ℝ) ≤ (b : ℝ) := by exact_mod_cast hab
    exact one_div_le_one_div_of_le (mul_pos two_pos ha) (by linarith)
  have harc : ∀ w ∈ openArcOfC1 x.1 b, w ∈ openArcOfC1 x.1 a := by
    intro w hw
    obtain ⟨t, ht, hteq⟩ := mem_arc_iff.1 hw
    exact mem_arc_iff.2 ⟨t, lt_of_lt_of_le ht hle, hteq⟩
  intro q hq
  rw [mem_doubleU_iff] at hq ⊢
  rcases hq with hA | ⟨w, ⟨hwV, hwne⟩, hw⟩
  · exact Or.inl (harc _ hA)
  · exact Or.inr ⟨w, ⟨harc w hwV, hwne⟩, hw⟩

/-- Engelking 3.1.26, the separation of a point of `C₁` from a point of `C₂`. -/
private lemma sep_C1_C2 (x y : AlexandroffDoubleCircle) (hx : x.1 ∈ circleC1)
    (hy : y.1 ∈ circleC2) :
    ∃ U ∈ openDoubleCircleNbhd x, ∃ V ∈ openDoubleCircleNbhd y, U ∩ V = ∅ := by
  have hs : Real.sqrt 2 ≠ 0 := by positivity
  obtain ⟨N, -, hN⟩ := exists_avoid (c1_norm hx) ((Real.sqrt 2)⁻¹ • y.1) one_pos
  refine ⟨openDoubleCircleU x N, mem_nbhd_C1 hx N, {y}, mem_nbhd_C2 hy,
    inter_eq_empty_of_forall ?_⟩
  intro q hqU hqy
  rw [Set.mem_singleton_iff] at hqy
  rw [hqy] at hqU
  rcases mem_doubleU_iff.1 hqU with hA | ⟨w, ⟨hwA, hwne⟩, hw⟩
  · have h1 := arc_norm (c1_norm hx) hA
    have h2 := c2_norm hy
    linarith
  · have hq0 : (Real.sqrt 2)⁻¹ • y.1 = w := by
      rw [← hw]
      unfold projC1ToC2
      rw [smul_smul, inv_mul_cancel₀ hs, one_smul]
    exact hN w hwA hwne hq0.symm

/-- Engelking 3.1.26, (BP1): every `𝓑(z)` is nonempty and each of its members contains `z`
(open-arc reading). -/
theorem alexandroffDoubleCircle_openNbhd_BP1 :
    (∀ z : AlexandroffDoubleCircle, (openDoubleCircleNbhd z).Nonempty) ∧
      ∀ z : AlexandroffDoubleCircle, ∀ U ∈ openDoubleCircleNbhd z, z ∈ U := by
  refine ⟨fun z => ?_, fun z U hU => ?_⟩
  · rcases x_in_C1_or_C2 z with h | h
    · exact ⟨_, mem_nbhd_C1 h 1⟩
    · exact ⟨_, mem_nbhd_C2 h⟩
  · rcases nbhd_cases hU with ⟨h, j, rfl⟩ | ⟨h, rfl⟩
    · exact mem_doubleU_iff.2 (Or.inl (mem_arc_iff.2 ⟨0, by rw [abs_zero]; exact arc_radius_pos j,
        (rot_zero' z.1).symm⟩))
    · exact Set.mem_singleton z

/-- Engelking 3.1.26, (BP2): if `x ∈ U ∈ 𝓑(y)` then some `V ∈ 𝓑(x)` satisfies `V ⊆ U`
(open-arc reading). -/
theorem alexandroffDoubleCircle_openNbhd_BP2 :
    ∀ x y : AlexandroffDoubleCircle, ∀ U : Set AlexandroffDoubleCircle,
      x ∈ U → U ∈ openDoubleCircleNbhd y → ∃ V ∈ openDoubleCircleNbhd x, V ⊆ U := by
  intro x y U hxU hU
  by_cases hx2 : x.1 ∈ circleC2
  · exact ⟨{x}, mem_nbhd_C2 hx2, Set.singleton_subset_iff.2 hxU⟩
  have hx1 : x.1 ∈ circleC1 := (x_in_C1_or_C2 x).resolve_right hx2
  rcases nbhd_cases hU with ⟨hy1, j, rfl⟩ | ⟨hy2, rfl⟩
  · by_cases hxy : x = y
    · subst hxy
      exact ⟨_, mem_nbhd_C1 hx1 j, subset_rfl⟩
    · have hyx : y.1 ≠ x.1 := fun h => hxy (Subtype.ext h).symm
      have hD : 0 < alexSq y.1 x.1 := alexSq_pos hyx
      rcases mem_doubleU_iff.1 hxU with hA | ⟨w, ⟨hwV, _⟩, hw⟩
      · obtain ⟨t, ht, hxt⟩ := mem_arc_iff.1 hA
        obtain ⟨N, hN⟩ := exists_pnat_small
          (lt_min (sub_pos.2 ht) (lt_min one_pos hD))
        have hδ : 1 / (2 * (N : ℝ)) < 1 / (2 * (j : ℝ)) - |t| :=
          lt_of_lt_of_le hN (min_le_left _ _)
        have hD' : 1 / (2 * (N : ℝ)) < alexSq y.1 x.1 :=
          lt_of_lt_of_le hN ((min_le_right _ _).trans (min_le_right _ _))
        have hB : 1 / (2 * (N : ℝ)) ≤ 1 :=
          le_of_lt (lt_of_lt_of_le hN ((min_le_right _ _).trans (min_le_left _ _)))
        have hpos : 0 < 1 / (2 * (N : ℝ)) := by positivity
        have hsub : ∀ w ∈ openArcOfC1 x.1 N, w ∈ openArcOfC1 y.1 j := by
          intro w hw
          obtain ⟨s, hs, hweq⟩ := mem_arc_iff.1 hw
          refine mem_arc_iff.2 ⟨s + t, ?_, ?_⟩
          · have := abs_add_le s t
            linarith
          · rw [hweq, hxt, rot_add']
        refine ⟨openDoubleCircleU x N, mem_nbhd_C1 hx1 N, ?_⟩
        intro q hq
        rw [mem_doubleU_iff] at hq ⊢
        rcases hq with hqA | ⟨w, ⟨hwV, _⟩, hw⟩
        · exact Or.inl (hsub _ hqA)
        · refine Or.inr ⟨w, ⟨hsub w hwV, ?_⟩, hw⟩
          intro hwm
          have hweq : w = y.1 := Set.mem_singleton_iff.1 hwm
          have h1 := arc_alexSq_le (c1_norm hx1) hwV
          rw [hweq] at h1
          nlinarith [mul_nonneg hpos.le (sub_nonneg.2 hB)]
      · exfalso
        have hn := proj_norm (arc_norm (c1_norm hy1) hwV)
        rw [hw] at hn
        linarith [c1_norm hx1]
  · have hxy : x = y := Set.mem_singleton_iff.1 hxU
    subst hxy
    exact absurd hy2 hx2

/-- Engelking 3.1.26, (BP3): for `U₁, U₂ ∈ 𝓑(x)` some `U ∈ 𝓑(x)` satisfies `U ⊆ U₁ ∩ U₂`
(open-arc reading). -/
theorem alexandroffDoubleCircle_openNbhd_BP3 :
    ∀ x : AlexandroffDoubleCircle, ∀ U₁ ∈ openDoubleCircleNbhd x, ∀ U₂ ∈ openDoubleCircleNbhd x,
      ∃ U ∈ openDoubleCircleNbhd x, U ⊆ U₁ ∩ U₂ := by
  intro x U₁ hU₁ U₂ hU₂
  by_cases hx2 : x.1 ∈ circleC2
  · have e1 : U₁ = {x} := by
      rcases nbhd_cases hU₁ with ⟨h, _⟩ | ⟨_, h⟩
      · exact (not_C1_C2 h hx2).elim
      · exact h
    have e2 : U₂ = {x} := by
      rcases nbhd_cases hU₂ with ⟨h, _⟩ | ⟨_, h⟩
      · exact (not_C1_C2 h hx2).elim
      · exact h
    refine ⟨{x}, mem_nbhd_C2 hx2, ?_⟩
    intro q hq
    rw [e1, e2]
    exact ⟨hq, hq⟩
  · have hx1 : x.1 ∈ circleC1 := (x_in_C1_or_C2 x).resolve_right hx2
    rcases nbhd_cases hU₁ with ⟨_, j1, rfl⟩ | ⟨h, _⟩
    · rcases nbhd_cases hU₂ with ⟨_, j2, rfl⟩ | ⟨h, _⟩
      · refine ⟨openDoubleCircleU x (max j1 j2), mem_nbhd_C1 hx1 _, ?_⟩
        exact Set.subset_inter (doubleU_anti (le_max_left _ _)) (doubleU_anti (le_max_right _ _))
      · exact (hx2 h).elim
    · exact (hx2 h).elim

/-- Engelking 3.1.26, (BP4): distinct points have disjoint members of their neighbourhood systems
(open-arc reading). -/
theorem alexandroffDoubleCircle_openNbhd_BP4 :
    NbhdSystemSeparated openDoubleCircleNbhd := by
  unfold NbhdSystemSeparated
  intro x y hxy
  have hxy' : x.1 ≠ y.1 := fun h => hxy (Subtype.ext h)
  rcases x_in_C1_or_C2 x with hx1 | hx2
  · rcases x_in_C1_or_C2 y with hy1 | hy2
    · obtain ⟨N, hN⟩ := exists_arc_disjoint (c1_norm hy1) hxy'
      refine ⟨openDoubleCircleU x N, mem_nbhd_C1 hx1 N, openDoubleCircleU y N,
        mem_nbhd_C1 hy1 N, inter_eq_empty_of_forall ?_⟩
      intro q hqx hqy
      rcases mem_doubleU_iff.1 hqx with hA | ⟨w, ⟨hwA, _⟩, hw⟩
      · rcases mem_doubleU_iff.1 hqy with hB | ⟨w', ⟨hwB, _⟩, hw'⟩
        · exact hN _ hA hB
        · have n1 := arc_norm (c1_norm hx1) hA
          have n2 := proj_norm (arc_norm (c1_norm hy1) hwB)
          rw [hw'] at n2
          linarith
      · rcases mem_doubleU_iff.1 hqy with hB | ⟨w', ⟨hwB, _⟩, hw'⟩
        · have n1 := proj_norm (arc_norm (c1_norm hx1) hwA)
          rw [hw] at n1
          have n2 := arc_norm (c1_norm hy1) hB
          linarith
        · have heq : w = w' := projC1ToC2_inj (hw.trans hw'.symm)
          exact hN w hwA (by rw [heq]; exact hwB)
    · exact sep_C1_C2 x y hx1 hy2
  · rcases x_in_C1_or_C2 y with hy1 | hy2
    · obtain ⟨U, hU, V, hV, h⟩ := sep_C1_C2 y x hy1 hx2
      exact ⟨V, hV, U, hU, by rw [Set.inter_comm]; exact h⟩
    · exact ⟨{x}, mem_nbhd_C2 hx2, {y}, mem_nbhd_C2 hy2,
        inter_eq_empty_of_forall fun q hqx hqy =>
          hxy ((Set.mem_singleton_iff.1 hqx).symm.trans (Set.mem_singleton_iff.1 hqy))⟩

/-- Engelking 3.1.26: the Alexandroff double circle, with the topology generated by the
neighbourhood system `𝓑` of open arcs, is Hausdorff. -/
theorem alexandroffDoubleCircle_openNbhd_t2Space :
    @T2Space AlexandroffDoubleCircle (topologyOfNbhdSystem openDoubleCircleNbhd) := by
  have hB : NbhdSystemAxioms openDoubleCircleNbhd :=
    ⟨alexandroffDoubleCircle_openNbhd_BP1.1, alexandroffDoubleCircle_openNbhd_BP1.2,
      alexandroffDoubleCircle_openNbhd_BP2, alexandroffDoubleCircle_openNbhd_BP3⟩
  exact t2Space_topologyOfNbhdSystem_of_nbhdSystemSeparated openDoubleCircleNbhd hB
    alexandroffDoubleCircle_openNbhd_BP4

end Engelking
