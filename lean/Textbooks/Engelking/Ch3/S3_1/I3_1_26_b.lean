import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-! ### Rotations and arcs of `C₁` -/

private lemma rotPlane_add (s t : ℝ) (p : ℝ × ℝ) :
    rotPlane s (rotPlane t p) = rotPlane (s + t) p := by
  simp only [rotPlane, Real.cos_add, Real.sin_add, Prod.mk.injEq]
  constructor <;> ring

private lemma rotPlane_zero (p : ℝ × ℝ) : rotPlane 0 p = p := by
  simp [rotPlane]

private lemma rotPlane_sq (t : ℝ) (p : ℝ × ℝ) :
    (rotPlane t p).1 ^ 2 + (rotPlane t p).2 ^ 2 = p.1 ^ 2 + p.2 ^ 2 := by
  simp only [rotPlane]
  linear_combination (p.1 ^ 2 + p.2 ^ 2) * Real.sin_sq_add_cos_sq t

/-- A nontrivial small rotation has no fixed point on the circle. -/
private lemma rotPlane_fix (p : ℝ × ℝ) (hp : p.1 ^ 2 + p.2 ^ 2 = 1) (s : ℝ)
    (hs : |s| < 2 * Real.pi) (h : rotPlane s p = p) : s = 0 := by
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp only [rotPlane] at h1 h2
  have hc : Real.cos s = 1 := by
    linear_combination p.1 * h1 + p.2 * h2 - (Real.cos s - 1) * hp
  obtain ⟨hs1, hs2⟩ := abs_lt.1 hs
  exact (Real.cos_eq_one_iff_of_lt_of_lt hs1 hs2).1 hc

private lemma circleC1_disjoint {p : ℝ × ℝ} (h1 : p ∈ circleC1) (h2 : p ∈ circleC2) : False := by
  have a : p.1 ^ 2 + p.2 ^ 2 = 1 := h1
  have b : p.1 ^ 2 + p.2 ^ 2 = 2 := h2
  linarith

private lemma proj_mem_C2 (w : ℝ × ℝ) (hw : w.1 ^ 2 + w.2 ^ 2 = 1) : projC1ToC2 w ∈ circleC2 := by
  have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  show (projC1ToC2 w).1 ^ 2 + (projC1ToC2 w).2 ^ 2 = 2
  simp only [projC1ToC2, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  linear_combination (w.1 ^ 2 + w.2 ^ 2) * h2 + 2 * hw

/-- Points of `C₁` on an open arc of half-angle `δ` around `p` are exactly the points of the
circle whose inner product with `p` exceeds `cos δ`. -/
private lemma mem_arc_iff (p : ℝ × ℝ) (hp : p.1 ^ 2 + p.2 ^ 2 = 1) (δ : ℝ) (hδ : 0 < δ)
    (hδπ : δ ≤ Real.pi) (w : ℝ × ℝ) :
    (∃ t, |t| < δ ∧ w = rotPlane t p) ↔
      (w.1 ^ 2 + w.2 ^ 2 = 1 ∧ Real.cos δ < w.1 * p.1 + w.2 * p.2) := by
  constructor
  · rintro ⟨t, ht, rfl⟩
    refine ⟨by rw [rotPlane_sq]; exact hp, ?_⟩
    have hc : (rotPlane t p).1 * p.1 + (rotPlane t p).2 * p.2 = Real.cos t := by
      simp only [rotPlane]
      linear_combination (Real.cos t) * hp
    rw [hc, ← Real.cos_abs t]
    exact Real.cos_lt_cos_of_nonneg_of_le_pi (abs_nonneg t) hδπ ht
  · rintro ⟨hw, hc⟩
    obtain ⟨z, hzre, hzim⟩ : ∃ z : ℂ, z.re = w.1 * p.1 + w.2 * p.2 ∧
        z.im = w.2 * p.1 - w.1 * p.2 := ⟨⟨_, _⟩, rfl, rfl⟩
    have hnorm2 : ‖z‖ ^ 2 = 1 := by
      rw [Complex.sq_norm, Complex.normSq_apply, hzre, hzim]
      linear_combination (w.1 ^ 2 + w.2 ^ 2) * hp + hw
    have hn : ‖z‖ = 1 := (pow_eq_one_iff_of_nonneg (norm_nonneg z) two_ne_zero).1 hnorm2
    have hz0 : z ≠ 0 := by
      intro h0
      rw [h0, norm_zero] at hn
      norm_num at hn
    have hcos : Real.cos (Complex.arg z) = w.1 * p.1 + w.2 * p.2 := by
      rw [Complex.cos_arg hz0, hn, div_one, hzre]
    have hsin : Real.sin (Complex.arg z) = w.2 * p.1 - w.1 * p.2 := by
      rw [Complex.sin_arg, hn, div_one, hzim]
    have hlt : |Complex.arg z| < δ := by
      by_contra hne
      rw [not_lt] at hne
      have h1 := Real.cos_le_cos_of_nonneg_of_le_pi hδ.le (Complex.abs_arg_le_pi z) hne
      rw [Real.cos_abs, hcos] at h1
      linarith
    refine ⟨Complex.arg z, hlt, ?_⟩
    apply Prod.ext
    · simp only [rotPlane]
      rw [hcos, hsin]
      linear_combination -w.1 * hp
    · simp only [rotPlane]
      rw [hcos, hsin]
      linear_combination -w.2 * hp

private lemma arc_delta_pos (j : ℕ+) : (0 : ℝ) < 1 / (2 * (j : ℝ)) := by
  have hj : (0 : ℝ) < (j : ℝ) := Nat.cast_pos.2 j.pos
  exact div_pos one_pos (by linarith)

private lemma arc_delta_le (j : ℕ+) : 1 / (2 * (j : ℝ)) ≤ 1 / 2 := by
  have hj : (1 : ℝ) ≤ (j : ℝ) := Nat.one_le_cast.2 j.pos
  exact one_div_le_one_div_of_le (by norm_num) (by linarith)

private lemma mem_arcOfC1_iff (p : ℝ × ℝ) (hp : p.1 ^ 2 + p.2 ^ 2 = 1) (j : ℕ+) (w : ℝ × ℝ) :
    w ∈ arcOfC1 p j ↔
      (w.1 ^ 2 + w.2 ^ 2 = 1 ∧ Real.cos (1 / (2 * (j : ℝ))) < w.1 * p.1 + w.2 * p.2) :=
  mem_arc_iff p hp _ (arc_delta_pos j) ((arc_delta_le j).trans (by linarith [Real.pi_gt_three])) w

private lemma arcOfC1_anti (p : ℝ × ℝ) {j m : ℕ+} (h : j ≤ m) : arcOfC1 p m ⊆ arcOfC1 p j := by
  rintro w ⟨t, ht, rfl⟩
  refine ⟨t, lt_of_lt_of_le ht ?_, rfl⟩
  have hj : (0 : ℝ) < (j : ℝ) := Nat.cast_pos.2 j.pos
  have hjm : (j : ℝ) ≤ (m : ℝ) := by exact_mod_cast h
  exact one_div_le_one_div_of_le (by linarith) (by linarith)

/-- Close points of `C₁` on an arc: the coordinates are within `δ` of those of `p`. -/
private lemma close_of_cos (p w : ℝ × ℝ) (hp : p.1 ^ 2 + p.2 ^ 2 = 1) (hw : w.1 ^ 2 + w.2 ^ 2 = 1)
    {δ : ℝ} (hδ : 0 < δ) (h : Real.cos δ < w.1 * p.1 + w.2 * p.2) :
    |w.1 - p.1| < δ ∧ |w.2 - p.2| < δ := by
  have hcos := Real.one_sub_sq_div_two_le_cos (x := δ)
  have key : (w.1 - p.1) ^ 2 + (w.2 - p.2) ^ 2 < δ ^ 2 := by nlinarith
  have h1 : (w.1 - p.1) ^ 2 < δ ^ 2 := by nlinarith [sq_nonneg (w.2 - p.2)]
  have h2 : (w.2 - p.2) ^ 2 < δ ^ 2 := by nlinarith [sq_nonneg (w.1 - p.1)]
  exact ⟨abs_lt_of_sq_lt_sq h1 hδ.le, abs_lt_of_sq_lt_sq h2 hδ.le⟩

/-! ### The neighbourhoods `U_j(z)` -/

private lemma mem_doubleCircleU (z q : AlexandroffDoubleCircle) (j : ℕ+) :
    q ∈ doubleCircleU z j ↔ q.1 ∈ arcOfC1 z.1 j ∪ projC1ToC2 '' (arcOfC1 z.1 j \ {z.1}) :=
  Iff.rfl

private lemma doubleCircleU_anti (z : AlexandroffDoubleCircle) {j m : ℕ+} (h : j ≤ m) :
    doubleCircleU z m ⊆ doubleCircleU z j := by
  intro q hq
  rw [mem_doubleCircleU] at hq ⊢
  rcases hq with hq | ⟨w, hw, hwq⟩
  · exact Or.inl (arcOfC1_anti _ h hq)
  · exact Or.inr ⟨w, ⟨arcOfC1_anti _ h hw.1, hw.2⟩, hwq⟩

/-- A point of `C₁` lying in `U_k(y)` lies on the arc of `y` (the `C₂`-part is disjoint). -/
private lemma arc_of_mem (y x : AlexandroffDoubleCircle) (k : ℕ+) (hy : y.1 ∈ circleC1)
    (hx : x.1 ∈ circleC1) (h : x ∈ doubleCircleU y k) : x.1 ∈ arcOfC1 y.1 k := by
  rw [mem_doubleCircleU] at h
  rcases h with h | ⟨w, hw, hwx⟩
  · exact h
  · exfalso
    have hwC1 := ((mem_arcOfC1_iff y.1 hy k w).1 hw.1).1
    have h2 := proj_mem_C2 w hwC1
    rw [hwx] at h2
    exact circleC1_disjoint hx h2

private lemma mem_self_doubleCircleU (x : AlexandroffDoubleCircle) (_hx : x.1 ∈ circleC1) (k : ℕ+) :
    x ∈ doubleCircleU x k := by
  rw [mem_doubleCircleU]
  exact Or.inl ⟨0, by rw [abs_zero]; exact arc_delta_pos k, (rotPlane_zero _).symm⟩

private lemma nbhd_exists (x : AlexandroffDoubleCircle) : ∃ G, G ∈ doubleCircleNbhd x := by
  by_cases h : x.1 ∈ circleC2
  · exact ⟨{x}, Or.inr ⟨h, rfl⟩⟩
  · have hx1 : x.1 ∈ circleC1 := x.2.resolve_right h
    exact ⟨doubleCircleU x 1, Or.inl ⟨hx1, 1, rfl⟩⟩

private lemma mem_nbhd_C1 {x : AlexandroffDoubleCircle} (hx : x.1 ∈ circleC1)
    {G : Set AlexandroffDoubleCircle} (hG : G ∈ doubleCircleNbhd x) :
    ∃ j, G = doubleCircleU x j := by
  rcases hG with ⟨_, j, rfl⟩ | ⟨hx2, _⟩
  · exact ⟨j, rfl⟩
  · exact absurd hx2 (fun h => circleC1_disjoint hx h)

private lemma isOpen_doubleCircleU (x : AlexandroffDoubleCircle) (hx : x.1 ∈ circleC1) (k : ℕ+) :
    IsOpen (doubleCircleU x k) :=
  TopologicalSpace.isOpen_generateFrom_of_mem (Set.mem_iUnion.2 ⟨x, Or.inl ⟨hx, k, rfl⟩⟩)

private lemma isOpen_singleton_C2 (x : AlexandroffDoubleCircle) (hx : x.1 ∈ circleC2) :
    IsOpen ({x} : Set AlexandroffDoubleCircle) :=
  TopologicalSpace.isOpen_generateFrom_of_mem (Set.mem_iUnion.2 ⟨x, Or.inr ⟨hx, rfl⟩⟩)

/-- Every open set is a union of members of the neighbourhood system around each of its points. -/
private lemma nbhd_of_generateOpen (V : Set AlexandroffDoubleCircle)
    (hV : TopologicalSpace.GenerateOpen (⋃ x, doubleCircleNbhd x) V) :
    ∀ x ∈ V, ∃ G ∈ doubleCircleNbhd x, G ⊆ V := by
  induction hV with
  | basic s hs =>
    obtain ⟨y, hy⟩ := Set.mem_iUnion.1 hs
    rcases hy with ⟨hy1, k, rfl⟩ | ⟨hy2, rfl⟩
    · intro x hx
      by_cases hx2 : x.1 ∈ circleC2
      · exact ⟨{x}, Or.inr ⟨hx2, rfl⟩, Set.singleton_subset_iff.2 hx⟩
      · have hx1 : x.1 ∈ circleC1 := x.2.resolve_right hx2
        obtain ⟨a, ha, hxa⟩ := arc_of_mem y x k hy1 hx1 hx
        by_cases hxy : x.1 = y.1
        · refine ⟨doubleCircleU x k, Or.inl ⟨hx1, k, rfl⟩, ?_⟩
          intro q hq
          rw [mem_doubleCircleU] at hq ⊢
          rw [hxy] at hq
          exact hq
        · have ha0 : a ≠ 0 := by
            rintro rfl
            apply hxy
            rw [hxa, rotPlane_zero]
          have hapos : 0 < |a| := abs_pos.2 ha0
          have hkle := arc_delta_le k
          have hdpos : 0 < min |a| (1 / (2 * (k : ℝ)) - |a|) := lt_min hapos (by linarith)
          obtain ⟨n, hn⟩ := exists_nat_one_div_lt hdpos
          obtain ⟨j, hj⟩ : ∃ j : ℕ+, 1 / (2 * (j : ℝ)) < min |a| (1 / (2 * (k : ℝ)) - |a|) := by
            refine ⟨⟨n + 1, Nat.succ_pos n⟩, ?_⟩
            show 1 / (2 * ((n + 1 : ℕ) : ℝ)) < _
            push_cast
            calc 1 / (2 * ((n : ℝ) + 1)) ≤ 1 / ((n : ℝ) + 1) :=
                  one_div_le_one_div_of_le (by positivity) (by linarith)
              _ < _ := hn
          have hj1 : 1 / (2 * (j : ℝ)) < |a| := lt_of_lt_of_le hj (min_le_left _ _)
          have hj2 : 1 / (2 * (j : ℝ)) < 1 / (2 * (k : ℝ)) - |a| :=
            lt_of_lt_of_le hj (min_le_right _ _)
          have transfer : ∀ w ∈ arcOfC1 x.1 j, w ∈ arcOfC1 y.1 k := by
            rintro w ⟨t, ht, rfl⟩
            refine ⟨t + a, ?_, ?_⟩
            · have := abs_add_le t a
              linarith
            · rw [hxa, rotPlane_add]
          have key : ∀ w ∈ arcOfC1 x.1 j, w ≠ y.1 := by
            rintro w ⟨t, ht, rfl⟩ hwy
            have hfix : rotPlane (t + a) y.1 = y.1 := by
              rw [← rotPlane_add, ← hxa]
              exact hwy
            have hs : |t + a| < 2 * Real.pi := by
              have := abs_add_le t a
              have := arc_delta_le j
              have := arc_delta_le k
              linarith [Real.pi_gt_three]
            have hta : t + a = 0 := rotPlane_fix y.1 hy1 (t + a) hs hfix
            have habs : |t| = |a| := by
              rw [show t = -a by linarith, abs_neg]
            linarith
          refine ⟨doubleCircleU x j, Or.inl ⟨hx1, j, rfl⟩, ?_⟩
          intro q hq
          rw [mem_doubleCircleU] at hq ⊢
          rcases hq with hq | ⟨w, hw, hwq⟩
          · exact Or.inl (transfer _ hq)
          · exact Or.inr ⟨w, ⟨transfer w hw.1, key w hw.1⟩, hwq⟩
    · intro x hx
      rw [Set.mem_singleton_iff] at hx
      subst hx
      exact ⟨{x}, Or.inr ⟨hy2, rfl⟩, subset_rfl⟩
  | univ =>
    intro x _
    obtain ⟨G, hG⟩ := nbhd_exists x
    exact ⟨G, hG, Set.subset_univ _⟩
  | inter s t _ _ ihs iht =>
    intro x hx
    by_cases hx2 : x.1 ∈ circleC2
    · exact ⟨{x}, Or.inr ⟨hx2, rfl⟩, Set.singleton_subset_iff.2 ⟨hx.1, hx.2⟩⟩
    · have hx1 : x.1 ∈ circleC1 := x.2.resolve_right hx2
      obtain ⟨G1, hG1, hG1s⟩ := ihs x hx.1
      obtain ⟨G2, hG2, hG2t⟩ := iht x hx.2
      obtain ⟨j, rfl⟩ := mem_nbhd_C1 hx1 hG1
      obtain ⟨k, rfl⟩ := mem_nbhd_C1 hx1 hG2
      refine ⟨doubleCircleU x (max j k), Or.inl ⟨hx1, _, rfl⟩, ?_⟩
      exact Set.subset_inter
        (fun q hq => hG1s (doubleCircleU_anti x (le_max_left j k) hq))
        (fun q hq => hG2t (doubleCircleU_anti x (le_max_right j k) hq))
  | sUnion S _ ih =>
    intro x hx
    obtain ⟨s, hs, hxs⟩ := hx
    obtain ⟨G, hG, hGs⟩ := ih s hs x hxs
    exact ⟨G, hG, hGs.trans (Set.subset_sUnion_of_mem hs)⟩

private lemma nbhd_of_isOpen {U : Set AlexandroffDoubleCircle} (hU : IsOpen U) :
    ∀ x ∈ U, ∃ G ∈ doubleCircleNbhd x, G ⊆ U :=
  nbhd_of_generateOpen U hU

/-! ### Subspace `C₂` -/

/-- Engelking 3.1.26.b. The subspace `C₂` of the Alexandroff double circle is a discrete space. -/
theorem discreteTopology_circleC2_subspace :
    DiscreteTopology ↥{x : AlexandroffDoubleCircle | x.1 ∈ circleC2} := by
  rw [discreteTopology_iff_isOpen_singleton]
  rintro ⟨x, hx⟩
  rw [isOpen_induced_iff]
  refine ⟨{x}, isOpen_singleton_C2 x hx, ?_⟩
  ext y
  simp [Subtype.ext_iff]

private lemma sq_lt_two_of_mem {a : ℝ} (ha : a ∈ Set.Ioo (-Real.sqrt 2) (Real.sqrt 2)) :
    a ^ 2 < 2 := by
  have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  nlinarith [ha.1, ha.2, Real.sqrt_nonneg 2]

/-- Engelking 3.1.26.b. The subspace `C₂` of the Alexandroff double circle has cardinality `𝔠`. -/
theorem mk_circleC2_subspace :
    Cardinal.mk ↥{x : AlexandroffDoubleCircle | x.1 ∈ circleC2} = Cardinal.continuum := by
  let e : ↥{x : AlexandroffDoubleCircle | x.1 ∈ circleC2} ≃ ↥circleC2 :=
    { toFun := fun x => ⟨x.1.1, x.2⟩
      invFun := fun p => ⟨⟨p.1, Or.inr p.2⟩, p.2⟩
      left_inv := fun x => rfl
      right_inv := fun p => rfl }
  rw [Cardinal.mk_congr e]
  apply le_antisymm
  · calc Cardinal.mk ↥circleC2 ≤ Cardinal.mk (ℝ × ℝ) := Cardinal.mk_subtype_le _
      _ = Cardinal.continuum := by
        simp [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.continuum_mul_self]
  · have hmem : ∀ a : Set.Ioo (-Real.sqrt 2) (Real.sqrt 2),
        (a.1, Real.sqrt (2 - a.1 ^ 2)) ∈ circleC2 := by
      intro a
      have h := sq_lt_two_of_mem a.2
      show a.1 ^ 2 + (Real.sqrt (2 - a.1 ^ 2)) ^ 2 = 2
      rw [Real.sq_sqrt (by linarith)]
      ring
    let f : Set.Ioo (-Real.sqrt 2) (Real.sqrt 2) → ↥circleC2 :=
      fun a => ⟨(a.1, Real.sqrt (2 - a.1 ^ 2)), hmem a⟩
    have hf : Function.Injective f := by
      intro a b hab
      have := congrArg (fun p : ↥circleC2 => p.1.1) hab
      exact Subtype.ext this
    have hlt : -Real.sqrt 2 < Real.sqrt 2 := by
      have := Real.sqrt_pos.2 (show (0 : ℝ) < 2 by norm_num)
      linarith
    calc Cardinal.continuum = Cardinal.mk (Set.Ioo (-Real.sqrt 2) (Real.sqrt 2)) :=
          (Cardinal.mk_Ioo_real hlt).symm
      _ ≤ Cardinal.mk ↥circleC2 := Cardinal.mk_le_of_injective hf

/-- Engelking 3.1.26.b. The subspace `C₂` of the Alexandroff double circle is an open subset. -/
theorem isOpen_circleC2_subspace :
    IsOpen {x : AlexandroffDoubleCircle | x.1 ∈ circleC2} := by
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  exact ⟨{x}, Set.singleton_subset_iff.2 hx, isOpen_singleton_C2 x hx, rfl⟩

/-- Engelking 3.1.26.b. The subspace `C₂` of the Alexandroff double circle is a dense subset. -/
theorem dense_circleC2_subspace :
    Dense {x : AlexandroffDoubleCircle | x.1 ∈ circleC2} := by
  rw [dense_iff_inter_open]
  intro U hU hne
  obtain ⟨x, hxU⟩ := hne
  by_cases hx2 : x.1 ∈ circleC2
  · exact ⟨x, hxU, hx2⟩
  · have hx1 : x.1 ∈ circleC1 := x.2.resolve_right hx2
    obtain ⟨G, hG, hGU⟩ := nbhd_of_isOpen hU x hxU
    obtain ⟨k, rfl⟩ := mem_nbhd_C1 hx1 hG
    have hk0 : (0 : ℝ) < (k : ℝ) := Nat.cast_pos.2 k.pos
    have hspos : 0 < 1 / (4 * (k : ℝ)) := div_pos one_pos (by linarith)
    have hs_lt : |1 / (4 * (k : ℝ))| < 1 / (2 * (k : ℝ)) := by
      rw [abs_of_pos hspos]
      exact one_div_lt_one_div_of_lt (by linarith) (by linarith)
    have hwC1 : (rotPlane (1 / (4 * (k : ℝ))) x.1).1 ^ 2 + (rotPlane (1 / (4 * (k : ℝ))) x.1).2 ^ 2
        = 1 := by
      rw [rotPlane_sq]
      exact hx1
    have hwne : rotPlane (1 / (4 * (k : ℝ))) x.1 ≠ x.1 := by
      intro h
      have hbound : |1 / (4 * (k : ℝ))| < 2 * Real.pi :=
        lt_of_lt_of_le hs_lt (le_trans (arc_delta_le k) (by linarith [Real.pi_gt_three]))
      have hfix := rotPlane_fix x.1 hx1 _ hbound h
      linarith
    have hzmem : projC1ToC2 (rotPlane (1 / (4 * (k : ℝ))) x.1) ∈ circleC2 := proj_mem_C2 _ hwC1
    let z : AlexandroffDoubleCircle := ⟨projC1ToC2 (rotPlane (1 / (4 * (k : ℝ))) x.1), Or.inr hzmem⟩
    have hz : z ∈ doubleCircleU x k := by
      rw [mem_doubleCircleU]
      exact Or.inr ⟨rotPlane (1 / (4 * (k : ℝ))) x.1,
        ⟨⟨1 / (4 * (k : ℝ)), hs_lt, rfl⟩, hwne⟩, rfl⟩
    exact ⟨z, hGU hz, hzmem⟩

/-! ### Subspace `C₁` is homeomorphic to `S¹` -/

private lemma sphere_of_C1 (p : ℝ × ℝ) (hp : p ∈ circleC1) :
    (![p.1, p.2] : Fin 2 → ℝ) ∈ unitSphere 1 := by
  show ∑ i : Fin (1 + 1), ((![p.1, p.2] : Fin 2 → ℝ) i) ^ 2 = 1
  rw [Fin.sum_univ_succ, Fin.sum_univ_one]
  have hp' : p.1 ^ 2 + p.2 ^ 2 = 1 := hp
  simpa using hp'

private lemma C1_of_sphere (q : Circle) : (q.1 0, q.1 1) ∈ circleC1 := by
  have h : ∑ i : Fin (1 + 1), q.1 i ^ 2 = 1 := q.2
  rw [Fin.sum_univ_succ, Fin.sum_univ_one] at h
  exact h

private def circleEquiv : {x : AlexandroffDoubleCircle | x.1 ∈ circleC1} ≃ Circle where
  toFun x := ⟨![x.1.1.1, x.1.1.2], sphere_of_C1 x.1.1 x.2⟩
  invFun q := ⟨⟨(q.1 0, q.1 1), Or.inl (C1_of_sphere q)⟩, C1_of_sphere q⟩
  left_inv x := Subtype.ext (Subtype.ext (Prod.ext rfl rfl))
  right_inv q := Subtype.ext (funext fun i => by fin_cases i <;> rfl)

/-- The inverse map is continuous when `C₁` carries the subspace topology. -/
private lemma continuous_F :
    Continuous (fun x : {x : AlexandroffDoubleCircle | x.1 ∈ circleC1} =>
      (![x.1.1.1, x.1.1.2] : Fin 2 → ℝ)) := by
  rw [continuous_iff_continuousAt]
  intro x
  rw [ContinuousAt, Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨k, hk⟩ : ∃ k : ℕ+, 1 / (2 * (k : ℝ)) < ε := by
    refine ⟨⟨n + 1, Nat.succ_pos n⟩, ?_⟩
    show 1 / (2 * ((n + 1 : ℕ) : ℝ)) < ε
    push_cast
    calc 1 / (2 * ((n : ℝ) + 1)) ≤ 1 / ((n : ℝ) + 1) :=
          one_div_le_one_div_of_le (by positivity) (by linarith)
      _ < ε := hn
  have hx1 : x.1.1 ∈ circleC1 := x.2
  have hnhd : doubleCircleU x.1 k ∈ 𝓝 x.1 :=
    (isOpen_doubleCircleU x.1 hx1 k).mem_nhds (mem_self_doubleCircleU x.1 hx1 k)
  have hev := (continuous_subtype_val.tendsto x).eventually
    (p := fun z => z ∈ doubleCircleU x.1 k) hnhd
  filter_upwards [hev] with y hy
  have hyC1 : y.1.1 ∈ circleC1 := y.2
  have harc := arc_of_mem x.1 y.1 k hx1 hyC1 hy
  obtain ⟨h1, h2⟩ := close_of_cos x.1.1 y.1.1 hx1 hyC1 (arc_delta_pos k)
    ((mem_arcOfC1_iff x.1.1 hx1 k y.1.1).1 harc).2
  rw [dist_pi_lt_iff hε]
  intro i
  fin_cases i
  · show dist y.1.1.1 x.1.1.1 < ε
    rw [Real.dist_eq]
    linarith
  · show dist y.1.1.2 x.1.1.2 < ε
    rw [Real.dist_eq]
    linarith

private lemma continuous_circleEquiv : Continuous circleEquiv := by
  show Continuous (fun x : {x : AlexandroffDoubleCircle | x.1 ∈ circleC1} =>
    (⟨![x.1.1.1, x.1.1.2], sphere_of_C1 x.1.1 x.2⟩ : Circle))
  exact Continuous.subtype_mk continuous_F _

/-- The point of the Alexandroff double circle with underlying point `p`. -/
private def mkX (p : ℝ × ℝ) (h : p ∈ circleC1 ∪ circleC2) : AlexandroffDoubleCircle := ⟨p, h⟩

/-- The map from the circle into the subspace `C₁` is continuous: its preimages of the
generators are open arcs of the circle. -/
private lemma continuous_ofCircle :
    Continuous (fun q : Circle => mkX (q.1 0, q.1 1) (Or.inl (C1_of_sphere q))) := by
  refine continuous_generateFrom_iff.2 ?_
  intro s hs
  obtain ⟨x, hx⟩ := Set.mem_iUnion.1 hs
  rcases hx with ⟨hx1, k, rfl⟩ | ⟨hx2, rfl⟩
  · have hset : ((fun q : Circle => mkX (q.1 0, q.1 1) (Or.inl (C1_of_sphere q))) ⁻¹'
          doubleCircleU x k) =
        {q : Circle | Real.cos (1 / (2 * (k : ℝ))) < q.1 0 * x.1.1 + q.1 1 * x.1.2} := by
      ext q
      simp only [Set.mem_preimage, Set.mem_ofPred_eq]
      rw [mem_doubleCircleU]
      constructor
      · rintro (h | ⟨w, hw, hwq⟩)
        · exact ((mem_arcOfC1_iff x.1 hx1 k _).1 h).2
        · exfalso
          have hwC1 := ((mem_arcOfC1_iff x.1 hx1 k w).1 hw.1).1
          have h' : (q.1 0, q.1 1) ∈ circleC2 := by
            have := proj_mem_C2 w hwC1
            rw [hwq] at this
            exact this
          exact circleC1_disjoint (C1_of_sphere q) h'
      · intro h
        exact Or.inl ((mem_arcOfC1_iff x.1 hx1 k _).2 ⟨C1_of_sphere q, h⟩)
    rw [hset]
    have hc0 : Continuous fun q : Circle => q.1 0 := (continuous_apply 0).comp continuous_subtype_val
    have hc1 : Continuous fun q : Circle => q.1 1 := (continuous_apply 1).comp continuous_subtype_val
    exact isOpen_lt continuous_const ((hc0.mul continuous_const).add (hc1.mul continuous_const))
  · have hset : ((fun q : Circle => mkX (q.1 0, q.1 1) (Or.inl (C1_of_sphere q))) ⁻¹' {x}) = ∅ := by
      ext q
      simp only [Set.mem_preimage, Set.mem_singleton_iff, Set.mem_empty_iff_false, iff_false]
      intro h
      have h' : (q.1 0, q.1 1) = x.1 := congrArg Subtype.val h
      exact circleC1_disjoint (C1_of_sphere q) (by rw [h']; exact hx2)
    rw [hset]
    exact isOpen_empty

private lemma continuous_circleEquiv_symm : Continuous circleEquiv.symm := by
  show Continuous (fun q : Circle =>
    (⟨mkX (q.1 0, q.1 1) (Or.inl (C1_of_sphere q)), C1_of_sphere q⟩ :
      {x : AlexandroffDoubleCircle | x.1 ∈ circleC1}))
  exact Continuous.subtype_mk continuous_ofCircle _

private lemma isCompact_unitSphere : IsCompact (unitSphere 1) := by
  apply IsCompact.of_isClosed_subset
    (isCompact_univ_pi fun _ : Fin (1 + 1) => isCompact_Icc (a := (-1 : ℝ)) (b := 1))
  · unfold unitSphere
    exact isClosed_eq (by fun_prop) continuous_const
  · intro x hx
    have h2 : ∑ j, x j ^ 2 = 1 := hx
    have hle : ∀ i, x i ^ 2 ≤ 1 := by
      intro i
      have h1 := Finset.single_le_sum (f := fun j => x j ^ 2)
        (fun j _ => sq_nonneg (x j)) (Finset.mem_univ i)
      linarith
    rw [Set.mem_pi]
    intro i _
    rw [Set.mem_Icc]
    constructor <;> nlinarith [hle i]

private lemma compactSpace_K : CompactSpace ↥{x : AlexandroffDoubleCircle | x.1 ∈ circleC1} := by
  have : CompactSpace Circle := isCompact_iff_compactSpace.1 isCompact_unitSphere
  have h1 : IsCompact (Set.univ : Set Circle) := isCompact_univ
  have h2 := h1.image continuous_circleEquiv_symm
  rw [Set.image_univ, Set.range_eq_univ.2 circleEquiv.symm.surjective] at h2
  exact isCompact_univ_iff.1 h2

/-- Engelking 3.1.26.b. The subspace `C₁` of the Alexandroff double circle is homeomorphic to the
unit circle `S¹` with its usual topology (`Circle`). -/
theorem nonempty_homeomorph_circleC1_subspace_circle :
    Nonempty (↥{x : AlexandroffDoubleCircle | x.1 ∈ circleC1} ≃ₜ Circle) := by
  have := compactSpace_K
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := circleEquiv) continuous_circleEquiv⟩

/-- Engelking 3.1.26.b. The subspace `C₁` of the Alexandroff double circle is a compact subspace. -/
theorem isCompact_circleC1_subspace :
    IsCompact {x : AlexandroffDoubleCircle | x.1 ∈ circleC1} :=
  isCompact_iff_compactSpace.2 compactSpace_K

end Engelking
