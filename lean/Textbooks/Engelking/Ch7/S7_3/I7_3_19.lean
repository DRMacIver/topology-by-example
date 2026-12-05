import Engelking.Glossary.Ch7
import Engelking.Ch2.S2_1.I2_1_13
import Engelking.Ch7.S7_1.I7_1_3
import Engelking.Ch7.S7_3.I7_3_3
import Engelking.Ch7.S7_3.I7_3_12
import Engelking.Ch7.S7_3.I7_3_13
import Engelking.Ch7.S7_3.I7_3_18
open Set Topology
namespace Engelking

/-- Helper: `Ind X` is never below `-1`. -/
private theorem Ind_ge_neg_one_aux (X : Type) [TopologicalSpace X] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind X := by
  unfold Ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- Helper: an open set `U` of a pseudo-metric space is the positivity set of a continuous function
with values in `[0,1]`. -/
private theorem exists_pos_iff_mem_aux {X : Type} [PseudoMetricSpace X] {U : Set X} (hU : IsOpen U) :
    ∃ p : X → ℝ, Continuous p ∧ (∀ x, p x ∈ Icc (0 : ℝ) 1) ∧ ∀ x, 0 < p x ↔ x ∈ U := by
  by_cases hUc : Uᶜ.Nonempty
  · refine ⟨fun x => min 1 (Metric.infDist x Uᶜ), ?_, ?_, ?_⟩
    · exact continuous_const.min (Metric.continuous_infDist_pt Uᶜ)
    · intro x
      exact ⟨le_min zero_le_one Metric.infDist_nonneg, min_le_left _ _⟩
    · intro x
      have hc : IsClosed Uᶜ := hU.isClosed_compl
      rw [lt_min_iff, ← hc.notMem_iff_infDist_pos hUc]
      simp
  · refine ⟨fun _ => 1, continuous_const, fun _ => ⟨zero_le_one, le_rfl⟩, fun x => ⟨fun _ => ?_, fun _ => one_pos⟩⟩
    by_contra h
    exact hUc ⟨x, h⟩

/-- Helper: for `A ⊆ U ⊆ closure U ⊆ Bᶜ` with `A`, `B` closed and `U` open, there is a continuous
`F : X → [0,1]` equal to `1` on `A`, to `0` on `B`, and with `F x = 1/2` only on `frontier U`. -/
private theorem exists_separating_fun_aux {X : Type} [PseudoMetricSpace X] {A B U : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hU : IsOpen U) (hAU : A ⊆ U) (hUB : closure U ⊆ Bᶜ) :
    ∃ F : X → ℝ, Continuous F ∧ (∀ x, F x ∈ Icc (0 : ℝ) 1) ∧ EqOn F 1 A ∧ EqOn F 0 B ∧
      ∀ x, F x = 1 / 2 → x ∈ frontier U := by
  obtain ⟨u, hu0, hu1, huI⟩ := exists_continuous_zero_one_of_isClosed hU.isClosed_compl hA
    (Set.disjoint_left.2 fun x hx hxA => hx (hAU hxA))
  obtain ⟨v, hv0, hv1, hvI⟩ := exists_continuous_zero_one_of_isClosed (isClosed_closure (s := U)) hB
    (Set.disjoint_left.2 fun x hx hxB => hUB hx hxB)
  obtain ⟨p, hpc, hpI, hp⟩ := exists_pos_iff_mem_aux hU
  obtain ⟨q, hqc, hqI, hq⟩ := exists_pos_iff_mem_aux (isClosed_closure (s := U)).isOpen_compl
  have hu' : Continuous fun x => u x := u.continuous
  have hv' : Continuous fun x => v x := v.continuous
  have hcu : ∀ x, 0 ≤ max (u x) (p x) ∧ max (u x) (p x) ≤ 1 := fun x =>
    ⟨le_max_of_le_left (huI x).1, max_le (huI x).2 (hpI x).2⟩
  have hcv : ∀ x, 0 ≤ max (v x) (q x) ∧ max (v x) (q x) ≤ 1 := fun x =>
    ⟨le_max_of_le_left (hvI x).1, max_le (hvI x).2 (hqI x).2⟩
  refine ⟨fun x => 1 / 2 + (max (u x) (p x) - max (v x) (q x)) / 2, ?_, ?_, ?_, ?_, ?_⟩
  · exact continuous_const.add (((hu'.max hpc).sub (hv'.max hqc)).div_const 2)
  · intro x
    obtain ⟨a0, a1⟩ := hcu x
    obtain ⟨b0, b1⟩ := hcv x
    simp only [Set.mem_Icc]
    constructor <;> linarith
  · intro x hx
    have h1 : u x = 1 := hu1 hx
    have h2 : v x = 0 := hv0 (subset_closure (hAU hx))
    have h3 : q x = 0 :=
      le_antisymm (not_lt.1 fun h => (hq x).1 h (subset_closure (hAU hx))) (hqI x).1
    show 1 / 2 + (max (u x) (p x) - max (v x) (q x)) / 2 = (1 : ℝ)
    rw [h1, h2, h3, max_eq_left (hpI x).2]
    norm_num
  · intro x hx
    have hxU : x ∉ U := fun hxU => hUB (subset_closure hxU) hx
    have h1 : u x = 0 := hu0 hxU
    have h2 : p x = 0 := le_antisymm (not_lt.1 fun h => hxU ((hp x).1 h)) (hpI x).1
    have h3 : v x = 1 := hv1 hx
    show 1 / 2 + (max (u x) (p x) - max (v x) (q x)) / 2 = (0 : ℝ)
    rw [h1, h2, h3, max_eq_left (hqI x).2]
    norm_num
  · intro x hF
    have hF' : 1 / 2 + (max (u x) (p x) - max (v x) (q x)) / 2 = 1 / 2 := hF
    have hxU : x ∉ U := by
      intro hxU
      have hp0 : 0 < p x := (hp x).2 hxU
      have hxc : x ∈ closure U := subset_closure hxU
      have h2 : v x = 0 := hv0 hxc
      have h3 : q x = 0 := le_antisymm (not_lt.1 fun h => (hq x).1 h hxc) (hqI x).1
      have ha : 0 < max (u x) (p x) := lt_of_lt_of_le hp0 (le_max_right _ _)
      have hb : max (v x) (q x) = 0 := by rw [h2, h3]; simp
      rw [hb] at hF'
      linarith
    rw [frontier, hU.interior_eq]
    refine ⟨?_, hxU⟩
    by_contra hc
    have hq0 : 0 < q x := (hq x).2 hc
    have h1 : u x = 0 := hu0 hxU
    have h2 : p x = 0 := le_antisymm (not_lt.1 fun h => hxU ((hp x).1 h)) (hpI x).1
    have ha : max (u x) (p x) = 0 := by rw [h1, h2]; simp
    have hb : 0 < max (v x) (q x) := lt_of_lt_of_le hq0 (le_max_right _ _)
    rw [ha] at hF'
    linarith

/-- Helper: in a finite nonempty product of reals, the sup norm is attained at a coordinate. -/
private theorem exists_norm_apply_eq_aux {k : ℕ} (v : Fin (k + 1) → ℝ) :
    ∃ j, ‖v j‖ = ‖v‖ := by
  obtain ⟨j, -, hj⟩ :=
    (Finset.univ : Finset (Fin (k + 1))).exists_mem_eq_sup Finset.univ_nonempty (fun b => ‖v b‖₊)
  refine ⟨j, ?_⟩
  have h : ‖v‖ = ((Finset.univ.sup fun b => ‖v b‖₊ : NNReal) : ℝ) := rfl
  rw [h, hj]
  exact (coe_nnNorm _).symm

/-- Helper: `Ind (Fin n → ℝ) ≥ n`. The proof of Brouwer-Čech dimension lower bound by
Brouwer's fixed-point theorem (7.3.18), applied to the separating functions of 7.3.12. -/
private theorem nat_le_Ind_euclidean (n : ℕ) : ((n : ℤ) : WithTop ℤ) ≤ Ind (Fin n → ℝ) := by
  by_contra hlt
  replace hlt := not_le.1 hlt
  rcases n with _ | m
  · -- the empty case: `Ind X` is `-1` only for empty `X`
    have h1 := Ind_ge_neg_one_aux (Fin 0 → ℝ)
    have h2 : Ind (Fin 0 → ℝ) ≠ ((-1 : ℤ) : WithTop ℤ) := fun h =>
      ((Ind_eq_neg_one_iff _).1 h).false 0
    obtain ⟨k, hk⟩ := WithTop.ne_top_iff_exists.1 (ne_top_of_lt hlt)
    rw [← hk] at hlt h1 h2
    have hk1 := WithTop.coe_lt_coe.1 hlt
    have hk2 := WithTop.coe_le_coe.1 h1
    have hk3 : k ≠ -1 := fun e => h2 (by rw [e])
    push_cast at hk1
    omega
  · have hkm : Ind (Fin (m + 1) → ℝ) ≤ ((m : ℤ) : WithTop ℤ) := by
      obtain ⟨k, hk⟩ := WithTop.ne_top_iff_exists.1 (ne_top_of_lt hlt)
      rw [← hk]
      have hk1 := WithTop.coe_lt_coe.1 (hk ▸ hlt)
      push_cast at hk1
      exact WithTop.coe_le_coe.2 (by omega)
    have hM : IsMetrizable (Fin (m + 1) → ℝ) := isMetrizable_iff_metrizableSpace.2 inferInstance
    have hAc : ∀ i : Fin (m + 1), IsClosed {x : Fin (m + 1) → ℝ | x i = 0} := fun i =>
      isClosed_eq (continuous_apply i) continuous_const
    have hBc : ∀ i : Fin (m + 1), IsClosed {x : Fin (m + 1) → ℝ | x i = 1} := fun i =>
      isClosed_eq (continuous_apply i) continuous_const
    have hAB : ∀ i : Fin (m + 1), Disjoint {x : Fin (m + 1) → ℝ | x i = 0}
        {x : Fin (m + 1) → ℝ | x i = 1} := fun i =>
      Set.disjoint_left.2 fun x (hx : x i = 0) (hx' : x i = 1) => zero_ne_one (hx.symm.trans hx')
    obtain ⟨U, hUo, hUsub, hInter⟩ :=
      exists_isOpen_seq_subset_closure_subset_compl_iInter_frontier_eq_empty hM m hkm
        (fun i => {x : Fin (m + 1) → ℝ | x i = 0}) (fun i => {x : Fin (m + 1) → ℝ | x i = 1})
        hAc hBc hAB
    have hF : ∀ i : Fin (m + 1), ∃ F : (Fin (m + 1) → ℝ) → ℝ, Continuous F ∧
        (∀ x, F x ∈ Icc (0 : ℝ) 1) ∧ EqOn F 1 {x : Fin (m + 1) → ℝ | x i = 0} ∧
        EqOn F 0 {x : Fin (m + 1) → ℝ | x i = 1} ∧ ∀ x, F x = 1 / 2 → x ∈ frontier (U i) :=
      fun i => exists_separating_fun_aux (hAc i) (hBc i) (hUo i) (hUsub i).1 (hUsub i).2.2
    choose F hFc hFI hFA hFB hFfr using hF
    have hex : ∀ z : Fin (m + 1) → ℝ, ∃ j, F j z ≠ 1 / 2 := by
      intro z
      by_contra hcon
      simp only [ne_eq, not_exists, not_not] at hcon
      have hmem : z ∈ ⋂ i, frontier (U i) := Set.mem_iInter.2 fun j => hFfr j z (hcon j)
      rw [hInter] at hmem
      simp at hmem
    -- the cube-valued coordinates of a point of `Iⁿ`
    obtain ⟨Z, hZ⟩ : ∃ Z : (Fin (m + 1) → unitInterval) → (Fin (m + 1) → ℝ),
        ∀ y j, Z y j = ((y j : unitInterval) : ℝ) := ⟨fun y j => ((y j : unitInterval) : ℝ), fun _ _ => rfl⟩
    have hZc : Continuous Z := by
      have hZeq : Z = fun y j => ((y j : unitInterval) : ℝ) :=
        funext fun y => funext fun j => hZ y j
      rw [hZeq]
      exact continuous_pi fun j => continuous_subtype_val.comp (continuous_apply j)
    obtain ⟨D, hD⟩ : ∃ D : (Fin (m + 1) → unitInterval) → (Fin (m + 1) → ℝ),
        ∀ y j, D y j = F j (Z y) - 1 / 2 := ⟨fun y j => F j (Z y) - 1 / 2, fun _ _ => rfl⟩
    have hDc : Continuous D := by
      have hDeq : D = fun y j => F j (Z y) - 1 / 2 := funext fun y => funext fun j => hD y j
      rw [hDeq]
      exact continuous_pi fun j => ((hFc j).comp hZc).sub continuous_const
    obtain ⟨M, hM'⟩ : ∃ M : (Fin (m + 1) → unitInterval) → ℝ, ∀ y, M y = ‖D y‖ :=
      ⟨fun y => ‖D y‖, fun _ => rfl⟩
    have hMc : Continuous M := by
      have hMeq : M = fun y => ‖D y‖ := funext hM'
      rw [hMeq]
      exact hDc.norm
    have hDne : ∀ y, D y ≠ 0 := by
      intro y h
      obtain ⟨j, hj⟩ := hex (Z y)
      have h' := congrFun h j
      rw [hD] at h'
      simp only [Pi.zero_apply] at h'
      exact hj (by linarith)
    have hMpos : ∀ y, 0 < M y := fun y => by
      rw [hM' y]
      exact norm_pos_iff.2 (hDne y)
    obtain ⟨G, hG⟩ : ∃ G : (Fin (m + 1) → unitInterval) → (Fin (m + 1) → unitInterval),
        ∀ y j, G y j = Set.projIcc (0 : ℝ) 1 zero_le_one (1 / 2 + D y j / (2 * M y)) :=
      ⟨fun y j => Set.projIcc (0 : ℝ) 1 zero_le_one (1 / 2 + D y j / (2 * M y)), fun _ _ => rfl⟩
    have hGc : Continuous G := by
      have hGeq : G = fun y j => Set.projIcc (0 : ℝ) 1 zero_le_one (1 / 2 + D y j / (2 * M y)) :=
        funext fun y => funext fun j => hG y j
      rw [hGeq]
      refine continuous_pi fun j => continuous_projIcc.comp ?_
      exact continuous_const.add
        (((continuous_apply j).comp hDc).div (continuous_const.mul hMc)
          (fun y => (mul_pos two_pos (hMpos y)).ne'))
    -- Brouwer's fixed-point theorem gives a point `y` with `G y = y`
    obtain ⟨y, hy⟩ := exists_fixedPoint_of_continuous_unitCube (m + 1) G hGc
    obtain ⟨j, hj⟩ := exists_norm_apply_eq_aux (D y)
    have hab : |D y j| = M y := by
      rw [← Real.norm_eq_abs, hj, hM' y]
    have hGj : G y j = y j := congrFun hy j
    rw [hG] at hGj
    rcases abs_cases (D y j) with ⟨hpos, _⟩ | ⟨hneg, _⟩
    · -- `D y j = M y`, so `G y j = 1`, hence `y j = 1`, hence `F j (Z y) = 0`
      have hDj : D y j = M y := hpos.symm.trans hab
      have hMne : M y ≠ 0 := (hMpos y).ne'
      have e : 1 / 2 + D y j / (2 * M y) = 1 := by
        rw [hDj, mul_comm, ← div_div, div_self hMne]
        norm_num
      rw [e, Set.projIcc_right] at hGj
      have hy1 : ((y j : unitInterval) : ℝ) = 1 := by rw [← hGj]
      have hz : Z y ∈ {x : Fin (m + 1) → ℝ | x j = 1} := by
        show Z y j = 1
        rw [hZ]
        exact hy1
      have h0 : F j (Z y) = 0 := hFB j hz
      have : D y j = -1 / 2 := by
        rw [hD, h0]
        ring
      linarith [hMpos y]
    · -- `D y j = -M y`, so `G y j = 0`, hence `y j = 0`, hence `F j (Z y) = 1`
      have hDj : D y j = -M y := by linarith
      have h2M : (2 * M y) ≠ 0 := by
        have := hMpos y
        positivity
      have e : 1 / 2 + D y j / (2 * M y) = 0 := by
        have : D y j / (2 * M y) = -1 / 2 := by
          rw [div_eq_iff h2M, hDj]
          ring
        rw [this]
        norm_num
      rw [e, Set.projIcc_left] at hGj
      have hy0 : ((y j : unitInterval) : ℝ) = 0 := by rw [← hGj]
      have hz : Z y ∈ {x : Fin (m + 1) → ℝ | x j = 0} := by
        show Z y j = 0
        rw [hZ]
        exact hy0
      have h1 : F j (Z y) = 1 := hFA j hz
      have : D y j = 1 / 2 := by
        rw [hD, h1]
        norm_num
      linarith [hMpos y]

/-- Helper: `Ind (Fin n → ℝ) = n`. -/
private theorem Ind_euclidean_eq_aux (n : ℕ) :
    Ind (Fin n → ℝ) = ((n : ℤ) : WithTop ℤ) :=
  le_antisymm (Ind_euclidean_le n) (nat_le_Ind_euclidean n)

/-- Engelking 7.3.19. For every natural number `n`, the small inductive dimension of Euclidean
`n`-space `ℝⁿ` is `n`. -/
theorem ind_euclidean_space_eq (n : ℕ) : ind (Fin n → ℝ) = ((n : ℤ) : WithTop ℤ) := by
  have hM : IsMetrizable (Fin n → ℝ) := isMetrizable_iff_metrizableSpace.2 inferInstance
  have hS : Separable (Fin n → ℝ) := separable_iff.2 inferInstance
  exact ((ind_eq_Ind_eq_dim_of_separable_metrizable hM hS).1).trans (Ind_euclidean_eq_aux n)

/-- Engelking 7.3.19. For every natural number `n`, the large inductive dimension of Euclidean
`n`-space `ℝⁿ` is `n`. -/
theorem Ind_euclidean_space_eq (n : ℕ) : Ind (Fin n → ℝ) = ((n : ℤ) : WithTop ℤ) :=
  Ind_euclidean_eq_aux n

/-- Engelking 7.3.19. For every natural number `n`, the covering dimension of Euclidean
`n`-space `ℝⁿ` is `n`. -/
theorem dim_euclidean_space_eq (n : ℕ) : dim (Fin n → ℝ) = ((n : ℤ) : WithTop ℤ) := by
  have hM : IsMetrizable (Fin n → ℝ) := isMetrizable_iff_metrizableSpace.2 inferInstance
  have hS : Separable (Fin n → ℝ) := separable_iff.2 inferInstance
  exact ((ind_eq_Ind_eq_dim_of_separable_metrizable hM hS).2).symm.trans (Ind_euclidean_eq_aux n)

end Engelking
