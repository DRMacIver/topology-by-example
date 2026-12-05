import Engelking.Glossary.Ch7
import Engelking.Ch6.S6_2.I6_2_18
import Engelking.Ch7.S7_1.I7_1_1
open Set Topology
namespace Engelking

universe u

/-! Helpers for the circle. A point of `Circle` is a pair `(p 0, p 1)` with `p 0 ^ 2 + p 1 ^ 2 = 1`. -/

private lemma circ_sq (p : Circle) : p.1 0 ^ 2 + p.1 1 ^ 2 = 1 := by
  have h := p.2
  simpa [unitSphere, Fin.sum_univ_two] using h

/-- Rotation of the point `x` by the angle `t`, as a point of the circle. -/
private noncomputable def rotPt (x : Circle) (t : ℝ) : Circle :=
  ⟨![Real.cos t * x.1 0 - Real.sin t * x.1 1, Real.sin t * x.1 0 + Real.cos t * x.1 1], by
    have hx := circ_sq x
    simp [unitSphere, Fin.sum_univ_two]
    linear_combination (x.1 0 ^ 2 + x.1 1 ^ 2) * Real.sin_sq_add_cos_sq t + hx⟩

private lemma rotPt_coe0 (x : Circle) (t : ℝ) :
    (rotPt x t).1 0 = Real.cos t * x.1 0 - Real.sin t * x.1 1 := rfl

private lemma rotPt_coe1 (x : Circle) (t : ℝ) :
    (rotPt x t).1 1 = Real.sin t * x.1 0 + Real.cos t * x.1 1 := rfl

private lemma continuous_rotPt (x : Circle) : Continuous (rotPt x) := by
  unfold rotPt
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  fin_cases i <;> simp <;> fun_prop

private lemma cont_cap (x : Circle) :
    Continuous fun p : Circle => p.1 0 * x.1 0 + p.1 1 * x.1 1 := by
  have h0 : Continuous fun p : Circle => p.1 0 := (continuous_apply 0).comp continuous_subtype_val
  have h1 : Continuous fun p : Circle => p.1 1 := (continuous_apply 1).comp continuous_subtype_val
  exact (h0.mul continuous_const).add (h1.mul continuous_const)

private lemma cap_open (x : Circle) (c : ℝ) :
    IsOpen {p : Circle | c < p.1 0 * x.1 0 + p.1 1 * x.1 1} :=
  isOpen_lt continuous_const (cont_cap x)

/-- The frontier of the open cap `{p | c < p · x}` on the circle is the two points
`rotPt x (± arccos c)`. -/
private lemma frontier_cap (x : Circle) {c : ℝ} (hc0 : 0 ≤ c) (hc1 : c < 1) :
    frontier {p : Circle | c < p.1 0 * x.1 0 + p.1 1 * x.1 1} =
      {rotPt x (Real.arccos c), rotPt x (-Real.arccos c)} := by
  have hx := circ_sq x
  have hfc := cont_cap x
  have hUo := cap_open x c
  have hcl : closure {p : Circle | c < p.1 0 * x.1 0 + p.1 1 * x.1 1} ⊆
      {p : Circle | c ≤ p.1 0 * x.1 0 + p.1 1 * x.1 1} :=
    closure_minimal (fun p hp => show c ≤ p.1 0 * x.1 0 + p.1 1 * x.1 1 from le_of_lt hp) (isClosed_le continuous_const hfc)
  set α := Real.arccos c with hα
  have hcos : Real.cos α = c := Real.cos_arccos (by linarith) hc1.le
  have hsin : Real.sin α = Real.sqrt (1 - c ^ 2) := Real.sin_arccos c
  have hαpos : 0 < α := Real.arccos_pos.2 hc1
  have hαle : α ≤ Real.pi := Real.arccos_le_pi c
  have hs2 : Real.sqrt (1 - c ^ 2) ^ 2 = 1 - c ^ 2 := Real.sq_sqrt (by nlinarith)
  have hfrot : ∀ t, (rotPt x t).1 0 * x.1 0 + (rotPt x t).1 1 * x.1 1 = Real.cos t := by
    intro t
    rw [rotPt_coe0, rotPt_coe1]
    linear_combination (Real.cos t) * hx
  have hsub : ∀ t ∈ Ioo (-α) α,
      rotPt x t ∈ {p : Circle | c < p.1 0 * x.1 0 + p.1 1 * x.1 1} := by
    intro t ht
    show c < (rotPt x t).1 0 * x.1 0 + (rotPt x t).1 1 * x.1 1
    rw [hfrot]
    have h1 : |t| < α := abs_lt.2 ht
    have h2 := Real.cos_lt_cos_of_nonneg_of_le_pi (abs_nonneg t) hαle h1
    rw [Real.cos_abs, hcos] at h2
    exact h2
  have hmem : ∀ t ∈ Icc (-α) α,
      rotPt x t ∈ closure {p : Circle | c < p.1 0 * x.1 0 + p.1 1 * x.1 1} := by
    intro t ht
    have ht' : t ∈ closure (Ioo (-α) α) := by
      rw [closure_Ioo (by linarith : -α < α).ne]
      exact ht
    have himg := image_closure_subset_closure_image (continuous_rotPt x) ⟨t, ht', rfl⟩
    exact closure_mono (by rintro _ ⟨s, hs, rfl⟩; exact hsub s hs) himg
  ext p
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
  rw [frontier, hUo.interior_eq]
  constructor
  · rintro ⟨hpcl, hpU⟩
    have hfp : c ≤ p.1 0 * x.1 0 + p.1 1 * x.1 1 := hcl hpcl
    have hfeq : p.1 0 * x.1 0 + p.1 1 * x.1 1 = c := le_antisymm (not_lt.1 hpU) hfp
    have hp := circ_sq p
    have hg : (-p.1 0 * x.1 1 + p.1 1 * x.1 0 - Real.sqrt (1 - c ^ 2)) *
        (-p.1 0 * x.1 1 + p.1 1 * x.1 0 + Real.sqrt (1 - c ^ 2)) = 0 := by
      linear_combination (x.1 0 ^ 2 + x.1 1 ^ 2) * hp + hx
        - (p.1 0 * x.1 0 + p.1 1 * x.1 1 + c) * hfeq - hs2
    rcases mul_eq_zero.1 hg with h | h
    · left
      have hg' : -p.1 0 * x.1 1 + p.1 1 * x.1 0 = Real.sqrt (1 - c ^ 2) := by linarith
      apply Subtype.ext
      funext i
      fin_cases i
      · show p.1 0 = (rotPt x α).1 0
        rw [rotPt_coe0, hcos, hsin]
        linear_combination (-(p.1 0)) * hx + x.1 0 * hfeq - x.1 1 * hg'
      · show p.1 1 = (rotPt x α).1 1
        rw [rotPt_coe1, hcos, hsin]
        linear_combination (-(p.1 1)) * hx + x.1 1 * hfeq + x.1 0 * hg'
    · right
      have hg' : -p.1 0 * x.1 1 + p.1 1 * x.1 0 = -Real.sqrt (1 - c ^ 2) := by linarith
      apply Subtype.ext
      funext i
      fin_cases i
      · show p.1 0 = (rotPt x (-α)).1 0
        rw [rotPt_coe0, Real.cos_neg, Real.sin_neg, hcos, hsin]
        linear_combination (-(p.1 0)) * hx + x.1 0 * hfeq - x.1 1 * hg'
      · show p.1 1 = (rotPt x (-α)).1 1
        rw [rotPt_coe1, Real.cos_neg, Real.sin_neg, hcos, hsin]
        linear_combination (-(p.1 1)) * hx + x.1 1 * hfeq + x.1 0 * hg'
  · rintro (rfl | rfl)
    · refine ⟨hmem α ⟨by linarith, le_rfl⟩, ?_⟩
      intro h
      have h' : c < (rotPt x α).1 0 * x.1 0 + (rotPt x α).1 1 * x.1 1 := h
      rw [hfrot, hcos] at h'
      exact lt_irrefl _ h'
    · refine ⟨hmem (-α) ⟨le_rfl, by linarith⟩, ?_⟩
      intro h
      have h' : c < (rotPt x (-α)).1 0 * x.1 0 + (rotPt x (-α)).1 1 * x.1 1 := h
      rw [hfrot, Real.cos_neg, hcos] at h'
      exact lt_irrefl _ h'

private lemma rotPt_ne (x : Circle) {c : ℝ} (hc0 : 0 ≤ c) (hc1 : c < 1) :
    rotPt x (Real.arccos c) ≠ rotPt x (-Real.arccos c) := by
  have hx := circ_sq x
  have hcos : Real.cos (Real.arccos c) = c := Real.cos_arccos (by linarith) hc1.le
  have hsin : Real.sin (Real.arccos c) = Real.sqrt (1 - c ^ 2) := Real.sin_arccos c
  have hs : 0 < Real.sqrt (1 - c ^ 2) := Real.sqrt_pos.2 (by nlinarith)
  intro h
  have h0 := congrArg (fun q : Circle => q.1 0) h
  have h1 := congrArg (fun q : Circle => q.1 1) h
  simp only [rotPt_coe0, rotPt_coe1, Real.cos_neg, Real.sin_neg, hcos, hsin] at h0 h1
  have e0 : Real.sqrt (1 - c ^ 2) * x.1 1 = 0 := by linarith
  have e1 : Real.sqrt (1 - c ^ 2) * x.1 0 = 0 := by linarith
  have hz : Real.sqrt (1 - c ^ 2) = 0 := by
    linear_combination x.1 0 * e1 + x.1 1 * e0 - (Real.sqrt (1 - c ^ 2)) * hx
  exact hs.ne' hz

theorem circle_exists_nbhd_frontier_twoPoint (x : Circle) (V : Set Circle) (hV : IsNbhd x V) :
    ∃ U : Set Circle, IsNbhd x U ∧ U ⊆ V ∧ ∃ a b : Circle, a ≠ b ∧ frontier U = {a, b} := by
  obtain ⟨hVo, hxV⟩ := hV
  obtain ⟨W, hWo, hWV⟩ := isOpen_induced_iff.1 hVo
  have hxW : x.1 ∈ W := by rw [← hWV] at hxV; exact hxV
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hWo x.1 hxW
  have hm0 : 0 < min (ε ^ 2 / 4) 1 := lt_min (by positivity) one_pos
  have hmle : min (ε ^ 2 / 4) 1 ≤ ε ^ 2 / 4 := min_le_left _ _
  have hm1 : min (ε ^ 2 / 4) 1 ≤ 1 := min_le_right _ _
  set c : ℝ := 1 - min (ε ^ 2 / 4) 1 with hc
  have hc0 : 0 ≤ c := by linarith
  have hc1 : c < 1 := by linarith
  have hx := circ_sq x
  have hxx : x.1 0 * x.1 0 + x.1 1 * x.1 1 = 1 := by rw [← hx]; ring
  refine ⟨{p : Circle | c < p.1 0 * x.1 0 + p.1 1 * x.1 1}, ⟨cap_open x c, ?_⟩, ?_,
    rotPt x (Real.arccos c), rotPt x (-Real.arccos c), rotPt_ne x hc0 hc1,
    frontier_cap x hc0 hc1⟩
  · show c < x.1 0 * x.1 0 + x.1 1 * x.1 1
    rw [hxx]
    exact hc1
  · intro p hp
    have hp' : c < p.1 0 * x.1 0 + p.1 1 * x.1 1 := hp
    have hpsq := circ_sq p
    have hsum : (p.1 0 - x.1 0) ^ 2 + (p.1 1 - x.1 1) ^ 2 < ε ^ 2 := by
      nlinarith
    have hpW : p.1 ∈ W := by
      refine hball ?_
      rw [Metric.mem_ball, dist_pi_lt_iff hε]
      intro i
      rw [Real.dist_eq]
      fin_cases i
      · show |p.1 0 - x.1 0| < ε
        exact abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg (p.1 1 - x.1 1)]) hε.le
      · show |p.1 1 - x.1 1| < ε
        exact abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg (p.1 0 - x.1 0)]) hε.le
    rw [← hWV]
    exact hpW

/-! Helpers for the real line and the general dimension bounds. -/

private lemma real_frontier_Ioo_nbhd (x : ℝ) (V : Set ℝ) (hV : IsNbhd x V) :
    ∃ U : Set ℝ, IsNbhd x U ∧ U ⊆ V ∧ ∃ a b : ℝ, a ≠ b ∧ frontier U = {a, b} := by
  obtain ⟨hVo, hxV⟩ := hV
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hVo x hxV
  refine ⟨Ioo (x - ε / 2) (x + ε / 2), ⟨isOpen_Ioo, ⟨by linarith, by linarith⟩⟩, ?_,
    x - ε / 2, x + ε / 2, (by linarith : x - ε / 2 < x + ε / 2).ne,
    frontier_Ioo (by linarith)⟩
  intro y hy
  apply hball
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  constructor <;> linarith [hy.1, hy.2]

theorem real_exists_nbhd_frontier_twoPoint (x : ℝ) (V : Set ℝ) (hV : IsNbhd x V) :
    ∃ U : Set ℝ, IsNbhd x U ∧ U ⊆ V ∧ ∃ a b : ℝ, a ≠ b ∧ frontier U = {a, b} :=
  real_frontier_Ioo_nbhd x V hV

/-- A space that is finite and `T1` has level `1` of `IndLEShift`: singletons are clopen. -/
private lemma indLEShift_one_of_finite_t1 (X : Type u) [TopologicalSpace X] [T1Space X] [Finite X] :
    IndLEShift 1 X := by
  intro x V hV
  have hopen : IsOpen ({x} : Set X) := by
    have h := isOpen_compl_iff.2 (Set.toFinite ({x} : Set X)ᶜ).isClosed
    rwa [compl_compl] at h
  have hclopen : IsClopen ({x} : Set X) := ⟨isClosed_singleton, hopen⟩
  refine ⟨{x}, ⟨hopen, rfl⟩, Set.singleton_subset_iff.2 hV.2, ?_⟩
  have hfr : frontier ({x} : Set X) = ∅ := isClopen_iff_frontier_eq_empty.1 hclopen
  show IsEmpty ↥(frontier ({x} : Set X))
  rw [hfr]
  exact ⟨fun y => y.2⟩

private lemma indLEShift_one_of_frontier_finite {X : Type u} [TopologicalSpace X] [T1Space X]
    (U : Set X) (hU : (frontier U).Finite) : IndLEShift 1 ↥(frontier U) := by
  have : Finite ↥(frontier U) := hU.to_subtype
  exact indLEShift_one_of_finite_t1 ↥(frontier U)

/-- A connected `T1` space with two distinct points has `ind ≥ 1`. -/
private lemma one_le_ind_of_connected {X : Type u} [TopologicalSpace X] [ConnectedSpace X]
    [T1Space X] (x y : X) (hxy : x ≠ y) : ((1 : ℤ) : WithTop ℤ) ≤ ind X := by
  by_contra hlt
  rw [not_le] at hlt
  have hle0 : ind X ≤ (((0 : ℕ) : ℤ) : WithTop ℤ) := by
    have hfin : ind X ≠ ⊤ := ne_top_of_lt hlt
    obtain ⟨n, hn⟩ := WithTop.ne_top_iff_exists.1 hfin
    rw [← hn] at hlt ⊢
    have : n < 1 := WithTop.coe_lt_coe.1 hlt
    rw [Nat.cast_zero]
    exact WithTop.coe_le_coe.2 (by omega)
  have h1 : IndLEShift (0 + 1) X := (ind_le_iff X 0).1 hle0
  obtain ⟨U, hU, hUV, hfr⟩ := h1 x {z | z ≠ y} ⟨isOpen_ne, hxy⟩
  have hE : IsEmpty ↥(frontier U) := hfr
  have hfr0 : frontier U = ∅ := isEmpty_coe_sort.1 hE
  have hUu : U = univ := (isClopen_iff_frontier_eq_empty.2 hfr0).eq_univ ⟨x, hU.2⟩
  have hyU : y ∈ U := by rw [hUu]; exact mem_univ y
  exact hUV hyU rfl

/-! Connectedness of the circle. -/

private def circE : Circle := ⟨![1, 0], by simp [unitSphere, Fin.sum_univ_two]⟩

private def circW : Circle := ⟨![-1, 0], by simp [unitSphere, Fin.sum_univ_two]⟩

private lemma rotPt_circE_apply0 (t : ℝ) : (rotPt circE t).1 0 = Real.cos t := by
  show Real.cos t * 1 - Real.sin t * 0 = Real.cos t
  ring

private lemma rotPt_circE_apply1 (t : ℝ) : (rotPt circE t).1 1 = Real.sin t := by
  show Real.sin t * 1 + Real.cos t * 0 = Real.sin t
  ring

private lemma rotPt_circE_surj : Function.Surjective (rotPt circE) := by
  intro p
  have hp := circ_sq p
  have h1 : p.1 0 ≤ 1 := by nlinarith [sq_nonneg (p.1 1)]
  have h2 : -1 ≤ p.1 0 := by nlinarith [sq_nonneg (p.1 1)]
  have hcos : Real.cos (Real.arccos (p.1 0)) = p.1 0 := Real.cos_arccos h2 h1
  have hsin : Real.sin (Real.arccos (p.1 0)) = |p.1 1| := by
    rw [Real.sin_arccos, show 1 - p.1 0 ^ 2 = p.1 1 ^ 2 by linarith, Real.sqrt_sq_eq_abs]
  rcases le_total 0 (p.1 1) with hnn | hneg
  · refine ⟨Real.arccos (p.1 0), ?_⟩
    apply Subtype.ext
    funext i
    fin_cases i
    · show (rotPt circE _).1 0 = p.1 0
      rw [rotPt_circE_apply0, hcos]
    · show (rotPt circE _).1 1 = p.1 1
      rw [rotPt_circE_apply1, hsin, abs_of_nonneg hnn]
  · refine ⟨-Real.arccos (p.1 0), ?_⟩
    apply Subtype.ext
    funext i
    fin_cases i
    · show (rotPt circE _).1 0 = p.1 0
      rw [rotPt_circE_apply0, Real.cos_neg, hcos]
    · show (rotPt circE _).1 1 = p.1 1
      rw [rotPt_circE_apply1, Real.sin_neg, hsin, abs_of_nonpos hneg]
      ring

private lemma connectedSpace_circle : ConnectedSpace Circle :=
  Function.Surjective.connectedSpace rotPt_circE_surj (continuous_rotPt circE)

private lemma circE_ne_circW : circE ≠ circW := by
  intro h
  have h0 : (circE : Circle).1 0 = (circW : Circle).1 0 := by rw [h]
  norm_num [circE, circW] at h0

/-! Main results. -/

theorem ind_real_le_one : ind ℝ ≤ ((1 : ℤ) : WithTop ℤ) := by
  have h2 : IndLEShift 2 ℝ := by
    intro x V hV
    obtain ⟨U, hU, hUV, a, b, _, h⟩ := real_exists_nbhd_frontier_twoPoint x V hV
    refine ⟨U, hU, hUV, indLEShift_one_of_frontier_finite U ?_⟩
    rw [h]
    exact (Set.finite_singleton b).insert a
  have := (ind_le_iff ℝ 1).2 h2
  simpa using this

theorem ind_circle_le_one : ind Circle ≤ ((1 : ℤ) : WithTop ℤ) := by
  have h2 : IndLEShift 2 Circle := by
    intro x V hV
    obtain ⟨U, hU, hUV, a, b, _, h⟩ := circle_exists_nbhd_frontier_twoPoint x V hV
    refine ⟨U, hU, hUV, indLEShift_one_of_frontier_finite U ?_⟩
    rw [h]
    exact (Set.finite_singleton b).insert a
  have := (ind_le_iff Circle 1).2 h2
  simpa using this

theorem ind_real_eq_one : ind ℝ = ((1 : ℤ) : WithTop ℤ) :=
  le_antisymm ind_real_le_one (one_le_ind_of_connected (0 : ℝ) 1 (by norm_num))

theorem ind_circle_eq_one : ind Circle = ((1 : ℤ) : WithTop ℤ) := by
  have := connectedSpace_circle
  exact le_antisymm ind_circle_le_one (one_le_ind_of_connected circE circW circE_ne_circW)

theorem ind_unitInterval_eq_one : ind unitInterval = ((1 : ℤ) : WithTop ℤ) := by
  have hle : ind unitInterval ≤ ((1 : ℤ) : WithTop ℤ) :=
    (ind_subspace_le_ind (X := ℝ) (isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩) unitInterval).trans ind_real_le_one
  have hne : (0 : unitInterval) ≠ 1 := by
    intro h
    have h0 := congrArg (fun q : unitInterval => (q : ℝ)) h
    norm_num at h0
  exact le_antisymm hle (one_le_ind_of_connected (0 : unitInterval) 1 hne)

end Engelking
