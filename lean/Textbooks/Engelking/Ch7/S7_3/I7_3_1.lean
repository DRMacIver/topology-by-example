import Engelking.Glossary.Ch7
import Engelking.Ch5.S5_1.I5_1_3
import Engelking.Ch7.S7_1.I7_1_6
import Engelking.Ch7.S7_1.I7_1_8
import Engelking.Ch7.S7_2.I7_2_2
open Set Topology
namespace Engelking

universe u

/-! ### Helpers on metrics -/

private theorem p731_rho_self {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x : X) :
    ρ x x = 0 :=
  hρ.1.1.1 x

private theorem p731_rho_symm {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x y : X) :
    ρ x y = ρ y x :=
  hρ.1.1.2.2.1 x y

private theorem p731_rho_tri {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) (x y z : X) :
    ρ x z ≤ ρ x y + ρ y z :=
  hρ.1.1.2.2.2 x y z

private theorem p731_isOpen_ball {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (x : X) (r : ℝ) : IsOpen {y | ρ x y < r} := by
  rw [← hρ.2, isOpen_metricTopology_iff]
  intro z hz
  have hz2 : ρ x z < r := hz
  refine ⟨r - ρ x z, by linarith, fun y hy => ?_⟩
  show ρ x y < r
  have h1 := p731_rho_tri hρ x z y
  linarith

private theorem p731_isOpen_gt {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (x : X) (r : ℝ) : IsOpen {y | r < ρ x y} := by
  rw [← hρ.2, isOpen_metricTopology_iff]
  intro z hz
  have hz2 : r < ρ x z := hz
  refine ⟨ρ x z - r, by linarith, fun y hy => ?_⟩
  show r < ρ x y
  have h1 := p731_rho_tri hρ x y z
  have h2 := p731_rho_symm hρ z y
  linarith

private theorem p731_isClosed_le {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (x : X) (r : ℝ) : IsClosed {y | ρ x y ≤ r} := by
  rw [← isOpen_compl_iff]
  have h : {y | ρ x y ≤ r}ᶜ = {y | r < ρ x y} := by ext y; simp
  rw [h]
  exact p731_isOpen_gt hρ x r

private theorem p731_exists_ball {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ r : ℝ, 0 < r ∧ ∀ y, ρ x y < r → y ∈ U := by
  rw [← hρ.2, isOpen_metricTopology_iff] at hU
  obtain ⟨r, hr, h⟩ := hU x hx
  exact ⟨r, hr, h⟩

private theorem p731_isNormal {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) :
    IsNormalSpace X := by
  have : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  exact isNormalSpace_iff_t4Space.2 inferInstance

private theorem p731_isOpen_of_funOpen {X : Type u} [TopologicalSpace X] {A : Set X}
    (h : IsFunctionallyOpen A) : IsOpen A := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 h
  exact isOpen_compl_singleton.preimage hg

/-! ### Shrinking of locally finite covers of dimension `≤ n` (from 7.2.2) -/

private theorem p731_shrink {X : Type u} [TopologicalSpace X] {S : Type u}
    (hX : IsNormalSpace X) (n : ℕ) (hdim : dim X ≤ ((n : ℤ) : WithTop ℤ))
    (U : S → Set X) (hU : IsOpenCover U) (hlf : LocallyFiniteFamily U) :
    ∃ V : S → Set X, IsOpenShrinking U V ∧ OrderLE V (n : ℤ) := by
  classical
  have hfin : ∀ x : X, {s : S | x ∈ U s}.Finite := by
    intro x
    obtain ⟨N, hN, hfinN⟩ := hlf x
    exact hfinN.subset fun s hs => ⟨x, hN.2, hs⟩
  let F : Finset S → Set X := fun T =>
    (⋂ s ∈ T, closure (U s)) ∩ ⋂ (s : S) (_ : s ∉ T), (U s)ᶜ
  have hFc : ∀ T, IsClosed (F T) := by
    intro T
    refine IsClosed.inter (isClosed_biInter fun s _ => isClosed_closure) ?_
    exact isClosed_iInter fun s => isClosed_iInter fun _ => (hU.2 s).isClosed_compl
  have hFcov : IsClosedCover F := by
    refine ⟨eq_univ_of_forall fun x => ?_, hFc⟩
    refine mem_iUnion.2 ⟨(hfin x).toFinset, ⟨?_, ?_⟩⟩
    · exact mem_iInter₂.2 fun s hs => subset_closure ((hfin x).mem_toFinset.1 hs)
    · exact mem_iInter₂.2 fun s hs hx => hs ((hfin x).mem_toFinset.2 hx)
  have hFdim : ∀ T, dim ↥(F T) ≤ ((n : ℤ) : WithTop ℤ) := fun T =>
    (dim_closedSubspace_le_dim_of_isNormalSpace hX (F T) (hFc T)).trans hdim
  have hFmeet : ∀ T, {s : S | (F T ∩ U s).Nonempty}.Finite := by
    intro T
    refine T.finite_toSet.subset fun s hs => ?_
    obtain ⟨y, hyF, hyU⟩ := hs
    by_contra hsT
    exact (mem_iInter₂.1 hyF.2 s hsT) hyU
  have hFlf : LocallyFiniteFamily F := by
    intro x
    obtain ⟨N, hN, hfinN⟩ := hlf x
    refine ⟨N, hN, ?_⟩
    refine (hfinN.toFinset.powerset.finite_toSet).subset fun T hT => ?_
    obtain ⟨y, hyN, hyF⟩ := hT
    show T ∈ hfinN.toFinset.powerset
    rw [Finset.mem_powerset]
    intro s hs
    exact hfinN.mem_toFinset.2 (mem_closure_iff.1 (mem_iInter₂.1 hyF.1 s hs) N hN.1 hyN)
  exact exists_isOpenShrinking_orderLE_of_locallyFinite_closed_cover hX U hU F hFcov hFlf n
    hFdim hFmeet

/-! ### Functionally open shrinkings of finite open covers of normal spaces -/

private theorem p731_funOpen_shrink {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    {ι : Type*} [Finite ι] (V : ι → Set X) (hVo : ∀ j, IsOpen (V j))
    (hVc : ⋃ j, V j = univ) :
    ∃ W : ι → Set X, (∀ j, IsFunctionallyOpen (W j)) ∧ (∀ j, W j ⊆ V j) ∧ ⋃ j, W j = univ := by
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  obtain ⟨v, hvcov, _, hvV⟩ := exists_subset_iUnion_closure_subset isClosed_univ hVo
    (fun x _ => Set.toFinite _) (by rw [hVc])
  have hfun : ∀ j, ∃ f : C(X, ℝ), EqOn f 0 (V j)ᶜ ∧ EqOn f 1 (closure (v j)) ∧
      ∀ x, f x ∈ Set.Icc (0:ℝ) 1 := fun j =>
    exists_continuous_zero_one_of_isClosed (hVo j).isClosed_compl isClosed_closure
      (Set.disjoint_left.2 fun x hx hx' => hx (hvV j hx'))
  choose f hf0 hf1 _ using hfun
  refine ⟨fun j => (f j : X → ℝ) ⁻¹' ({0}ᶜ : Set ℝ), fun j =>
    isFunctionallyOpen_iff_exists_real.2 ⟨f j, (f j).continuous, rfl⟩, ?_, ?_⟩
  · intro j x hx
    by_contra hxV
    exact (show f j x ≠ 0 from hx) (by simpa using hf0 j hxV)
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hvcov (mem_univ x))
    refine mem_iUnion.2 ⟨j, ?_⟩
    show f j x ≠ 0
    simp [hf1 j (subset_closure hj)]

/-! ### Order and choice helpers -/

private theorem p731_orderLE_mono {X : Type u} [TopologicalSpace X] {ι : Type*}
    {A B : ι → Set X} {n : ℤ} (hBA : ∀ j, B j ⊆ A j) (hA : OrderLE A n) : OrderLE B n := by
  intro F hF
  apply Set.eq_empty_of_subset_empty
  rw [← hA F hF]
  exact Set.iInter₂_mono fun j _ => hBA j

private theorem p731_choose_congr {X : Type u} {ι : Type*} (H : ι → Set X) {V V' : Set X}
    (h : ∃ j, V ⊆ H j) (h' : ∃ j, V' ⊆ H j) (e : V = V') :
    Classical.choose h = Classical.choose h' := by
  subst e
  rfl

private theorem p731_inter_empty_of_ordSet {X : Type u} {𝒜 : Set (Set X)} {n : ℕ}
    (h : ordSet 𝒜 ≤ ((n : ℤ) : WithTop ℤ)) (G : Finset (Set X)) (hG : ∀ A ∈ G, A ∈ 𝒜)
    (hc : n + 2 ≤ G.card) : ⋂ A ∈ G, A = ∅ := by
  classical
  have hO : OrderLE (fun U : 𝒜 => (U : Set X)) (n : ℤ) := (ord_le_iff _ n).1 h
  have hF : (G.subtype (· ∈ 𝒜)).card = G.card := by
    rw [Finset.card_subtype, Finset.filter_true_of_mem hG]
  have hE := hO (G.subtype (· ∈ 𝒜)) (by rw [hF]; exact_mod_cast hc)
  refine Set.eq_empty_iff_forall_notMem.2 fun y hy => ?_
  apply Set.eq_empty_iff_forall_notMem.1 hE y
  rw [Set.mem_iInter₂] at hy ⊢
  intro s hs
  exact hy s.1 (Finset.mem_subtype.1 hs)

/-! ### Iterated parent maps -/

private def p731_ancF {X : Type u} (par : ℕ → Set X → Set X) (i : ℕ) : ℕ → Set X → Set X
  | 0 => fun A => A
  | d + 1 => fun A => p731_ancF par i d (par (i + d) A)

private def p731_anc {X : Type u} (par : ℕ → Set X → Set X) (i k : ℕ) (A : Set X) : Set X :=
  p731_ancF par i (k - i) A

private theorem p731_ancF_mem {X : Type u} {W : ℕ → Set (Set X)} {par : ℕ → Set X → Set X}
    (hpar : ∀ k (A : Set X), A ∈ W (k + 1) → par k A ∈ W k ∧ A ⊆ par k A) (i : ℕ) :
    ∀ (d : ℕ) (A : Set X), A ∈ W (i + d) → p731_ancF par i d A ∈ W i ∧ A ⊆ p731_ancF par i d A
  | 0, A, hA => ⟨hA, subset_rfl⟩
  | d + 1, A, hA => by
    obtain ⟨h1, h2⟩ := hpar (i + d) A hA
    obtain ⟨h3, h4⟩ := p731_ancF_mem hpar i d (par (i + d) A) h1
    exact ⟨h3, h2.trans h4⟩

private theorem p731_ancF_add {X : Type u} (par : ℕ → Set X → Set X) (i d : ℕ) :
    ∀ (e : ℕ) (A : Set X), p731_ancF par i (d + e) A = p731_ancF par i d (p731_ancF par (i + d) e A)
  | 0, A => rfl
  | e + 1, A => by
    have ih := p731_ancF_add par i d e (par (i + (d + e)) A)
    have hidx : i + (d + e) = i + d + e := by omega
    show p731_ancF par i (d + e) (par (i + (d + e)) A) =
      p731_ancF par i d (p731_ancF par (i + d) e (par (i + d + e) A))
    rw [ih, hidx]

private theorem p731_anc_mem {X : Type u} {W : ℕ → Set (Set X)} {par : ℕ → Set X → Set X}
    (hpar : ∀ k (A : Set X), A ∈ W (k + 1) → par k A ∈ W k ∧ A ⊆ par k A) {i k : ℕ} (hik : i ≤ k)
    {A : Set X} (hA : A ∈ W k) : p731_anc par i k A ∈ W i ∧ A ⊆ p731_anc par i k A := by
  have h : i + (k - i) = k := by omega
  unfold p731_anc
  exact p731_ancF_mem hpar i (k - i) A (by rw [h]; exact hA)

private theorem p731_anc_self {X : Type u} (par : ℕ → Set X → Set X) (k : ℕ) (A : Set X) :
    p731_anc par k k A = A := by
  unfold p731_anc
  rw [Nat.sub_self]
  rfl

private theorem p731_anc_comp {X : Type u} (par : ℕ → Set X → Set X) {i m k : ℕ}
    (him : i ≤ m) (hmk : m ≤ k) (A : Set X) :
    p731_anc par i k A = p731_anc par i m (p731_anc par m k A) := by
  unfold p731_anc
  have h1 : k - i = (m - i) + (k - m) := by omega
  have h2 : i + (m - i) = m := by omega
  rw [h1, p731_ancF_add, h2]

/-! ### Stars, the sets `X_k`, levels and the families `𝒱_i` -/

private def p731_starW {X : Type u} (W : ℕ → Set (Set X)) (k : ℕ) (A : Set X) : Set X :=
  ⋃₀ {B | B ∈ W k ∧ (B ∩ A).Nonempty}

private def p731_Xs {X : Type u} {ι : Type*} (W : ℕ → Set (Set X)) (H : ι → Set X) (k : ℕ) :
    Set X :=
  ⋃₀ {A | A ∈ W k ∧ ∃ j, p731_starW W k A ⊆ H j}

private noncomputable def p731_lvl {X : Type u} {ι : Type*} (W : ℕ → Set (Set X)) (H : ι → Set X)
    (par : ℕ → Set X → Set X) (k : ℕ) (A : Set X) : ℕ :=
  sInf {i | i ≤ k ∧ (p731_anc par i k A ∩ p731_Xs W H i).Nonempty}

private def p731_Vset {X : Type u} {ι : Type*} (W : ℕ → Set (Set X)) (H : ι → Set X) (i : ℕ)
    (V : Set X) : Prop :=
  V ∈ W i ∧ (V ∩ p731_Xs W H i).Nonempty ∧ ∀ m < i, V ∩ p731_Xs W H m = ∅

private def p731_Vstar {X : Type u} {ι : Type*} (W : ℕ → Set (Set X)) (H : ι → Set X)
    (par : ℕ → Set X → Set X) (i : ℕ) (V : Set X) : Set X :=
  ⋃ (k : ℕ) (A : Set X) (_ : i ≤ k ∧ A ∈ W k ∧ (A ∩ p731_Xs W H k).Nonempty ∧
      p731_lvl W H par k A = i ∧ p731_anc par i k A = V), A ∩ p731_Xs W H k

private def p731_Vfam {X : Type u} {ι : Type*} (W : ℕ → Set (Set X)) (H : ι → Set X)
    (par : ℕ → Set X → Set X) (j : ι) : Set X :=
  ⋃ (i : ℕ) (V : Set X) (_ : p731_Vset W H i V ∧ ∃ h : (∃ j', V ⊆ H j'), Classical.choose h = j),
    p731_Vstar W H par i V

private theorem p731_isOpen_Xs {X : Type u} [TopologicalSpace X] {ι : Type*}
    {W : ℕ → Set (Set X)} (hopen : ∀ k, ∀ A ∈ W k, IsOpen A) (H : ι → Set X) (k : ℕ) :
    IsOpen (p731_Xs W H k) := by
  unfold p731_Xs
  apply isOpen_sUnion
  rintro A ⟨hA, _⟩
  exact hopen k A hA

private theorem p731_lvl_mem {X : Type u} {ι : Type*} {W : ℕ → Set (Set X)} {H : ι → Set X}
    {par : ℕ → Set X → Set X} {k : ℕ} {A : Set X} (hne : (A ∩ p731_Xs W H k).Nonempty) :
    p731_lvl W H par k A ≤ k ∧
      (p731_anc par (p731_lvl W H par k A) k A ∩ p731_Xs W H (p731_lvl W H par k A)).Nonempty := by
  have hS : ({i | i ≤ k ∧ (p731_anc par i k A ∩ p731_Xs W H i).Nonempty} : Set ℕ).Nonempty := by
    refine ⟨k, le_rfl, ?_⟩
    rw [p731_anc_self]
    exact hne
  exact Nat.sInf_mem hS

private theorem p731_lvl_empty {X : Type u} {ι : Type*} {W : ℕ → Set (Set X)} {H : ι → Set X}
    {par : ℕ → Set X → Set X} {k : ℕ} {A : Set X} (hlk : p731_lvl W H par k A ≤ k) (m : ℕ)
    (hm : m < p731_lvl W H par k A) : p731_anc par m k A ∩ p731_Xs W H m = ∅ := by
  rw [← Set.not_nonempty_iff_eq_empty]
  intro hne
  have hm' : m < sInf {i | i ≤ k ∧ (p731_anc par i k A ∩ p731_Xs W H i).Nonempty} := hm
  have hnot := Nat.notMem_of_lt_sInf hm'
  exact hnot ⟨by omega, hne⟩

private theorem p731_Vset_lvl {X : Type u} [TopologicalSpace X] {ι : Type*}
    {W : ℕ → Set (Set X)} {H : ι → Set X} {par : ℕ → Set X → Set X}
    (hpar : ∀ k (A : Set X), A ∈ W (k + 1) → par k A ∈ W k ∧ A ⊆ par k A) {k : ℕ} {A : Set X}
    (hA : A ∈ W k) (hne : (A ∩ p731_Xs W H k).Nonempty) :
    p731_Vset W H (p731_lvl W H par k A) (p731_anc par (p731_lvl W H par k A) k A) := by
  obtain ⟨hlk, hLne⟩ := p731_lvl_mem (par := par) hne
  have hVW := (p731_anc_mem hpar hlk hA).1
  refine ⟨hVW, hLne, fun m hm => ?_⟩
  have e : p731_anc par m k A = p731_anc par m (p731_lvl W H par k A)
      (p731_anc par (p731_lvl W H par k A) k A) := p731_anc_comp par hm.le hlk A
  have hsub : p731_anc par (p731_lvl W H par k A) k A ⊆ p731_anc par m k A := by
    rw [e]
    exact (p731_anc_mem hpar hm.le hVW).2
  refine Set.eq_empty_iff_forall_notMem.2 fun y hy => ?_
  exact (Set.eq_empty_iff_forall_notMem.1 (p731_lvl_empty (par := par) hlk m hm)) y
    ⟨hsub hy.1, hy.2⟩

private theorem p731_exists_subset_of_Vset {X : Type u} [TopologicalSpace X] {ι : Type*}
    {W : ℕ → Set (Set X)} {H : ι → Set X} {i : ℕ} {V : Set X}
    (hV : p731_Vset W H i V) : ∃ j, V ⊆ H j := by
  obtain ⟨hVW, ⟨y, hyV, hyX⟩, _⟩ := hV
  unfold p731_Xs at hyX
  obtain ⟨B, ⟨_, j, hj⟩, hyB⟩ := hyX
  exact ⟨j, fun z hz => hj (mem_sUnion.2 ⟨V, ⟨hVW, y, hyV, hyB⟩, hz⟩)⟩

private theorem p731_Vstar_subset {X : Type u} [TopologicalSpace X] {ι : Type*}
    {W : ℕ → Set (Set X)} {H : ι → Set X} {par : ℕ → Set X → Set X}
    (hpar : ∀ k (A : Set X), A ∈ W (k + 1) → par k A ∈ W k ∧ A ⊆ par k A) (i : ℕ) (V : Set X) :
    p731_Vstar W H par i V ⊆ V := by
  intro x hx
  unfold p731_Vstar at hx
  obtain ⟨k, hx⟩ := mem_iUnion.1 hx
  obtain ⟨A, hx⟩ := mem_iUnion.1 hx
  obtain ⟨⟨hik, hAW, _, _, heq⟩, hx⟩ := mem_iUnion.1 hx
  rw [← heq]
  exact (p731_anc_mem hpar hik hAW).2 hx.1

/-! ### The cover `{X_k}` -/

private theorem p731_exists_mem_Xs {X : Type u} [TopologicalSpace X] {ι : Type*} {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) {W : ℕ → Set (Set X)} (H : ι → Set X) (hH : ∀ j, IsOpen (H j))
    (hHc : ⋃ j, H j = univ) (hcov : ∀ k, ⋃₀ W k = univ)
    (hsmall : ∀ k, ∀ A ∈ W k, ∀ x ∈ A, ∀ y ∈ A, ρ x y < 1 / ((k : ℝ) + 1)) (x : X) :
    ∃ k, x ∈ p731_Xs W H k := by
  have hxH : x ∈ ⋃ j, H j := by rw [hHc]; exact mem_univ x
  obtain ⟨j, hxj⟩ := mem_iUnion.1 hxH
  obtain ⟨r, hr, hball⟩ := p731_exists_ball hρ (hH j) hxj
  obtain ⟨k, hk⟩ := exists_nat_gt (2 / r)
  refine ⟨k, ?_⟩
  have hkpos : (0:ℝ) < (k : ℝ) + 1 := by positivity
  have hsm2 : 2 * (1 / ((k : ℝ) + 1)) < r := by
    rw [mul_one_div, div_lt_iff₀ hkpos]
    rw [div_lt_iff₀ hr] at hk
    nlinarith
  have hxW : x ∈ ⋃₀ W k := by rw [hcov k]; exact mem_univ x
  obtain ⟨A, hA, hxA⟩ := hxW
  unfold p731_Xs
  refine mem_sUnion.2 ⟨A, ⟨hA, j, ?_⟩, hxA⟩
  intro y hy
  apply hball y
  unfold p731_starW at hy
  obtain ⟨B, ⟨hB, z, hzB, hzA⟩, hyB⟩ := hy
  have h1 := hsmall k A hA x hxA z hzA
  have h2 := hsmall k B hB z hzB y hyB
  have h3 := p731_rho_tri hρ x z y
  linarith

/-! ### The core construction (the book's argument for (iii) implies (i)) -/

private theorem p731_core {X : Type u} [TopologicalSpace X] {ι : Type*} {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (n : ℕ) (W : ℕ → Set (Set X)) (par : ℕ → Set X → Set X)
    (hopen : ∀ k, ∀ A ∈ W k, IsOpen A) (hcov : ∀ k, ⋃₀ W k = univ)
    (hord : ∀ k (G : Finset (Set X)), (∀ A ∈ G, A ∈ W k) → n + 2 ≤ G.card → ⋂ A ∈ G, A = ∅)
    (hsmall : ∀ k, ∀ A ∈ W k, ∀ x ∈ A, ∀ y ∈ A, ρ x y < 1 / ((k : ℝ) + 1))
    (hpar : ∀ k (A : Set X), A ∈ W (k + 1) → par k A ∈ W k ∧ A ⊆ par k A)
    (H : ι → Set X) (hH : ∀ j, IsOpen (H j)) (hHc : ⋃ j, H j = univ) :
    ∃ V : ι → Set X, (∀ j, IsOpen (V j)) ∧ (∀ j, V j ⊆ H j) ∧ ⋃ j, V j = univ ∧
      OrderLE V (n : ℤ) := by
  classical
  refine ⟨p731_Vfam W H par, ?_, ?_, ?_, ?_⟩
  · intro j
    unfold p731_Vfam
    refine isOpen_iUnion fun i => isOpen_iUnion fun V => isOpen_iUnion fun _ => ?_
    unfold p731_Vstar
    refine isOpen_iUnion fun k => isOpen_iUnion fun A => isOpen_iUnion fun hA => ?_
    exact (hopen k A hA.2.1).inter (p731_isOpen_Xs hopen H k)
  · intro j x hx
    unfold p731_Vfam at hx
    obtain ⟨i, hx⟩ := mem_iUnion.1 hx
    obtain ⟨V, hx⟩ := mem_iUnion.1 hx
    obtain ⟨hcond, hx⟩ := mem_iUnion.1 hx
    obtain ⟨h, hh⟩ := hcond.2
    have hVH : V ⊆ H j := by
      have := Classical.choose_spec h
      rwa [hh] at this
    exact hVH (p731_Vstar_subset hpar i V hx)
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨k, hxk⟩ := p731_exists_mem_Xs hρ H hH hHc hcov hsmall x
    have hxk' := hxk
    unfold p731_Xs at hxk'
    obtain ⟨A, ⟨hA, _⟩, hxA⟩ := hxk'
    have hne : (A ∩ p731_Xs W H k).Nonempty := ⟨x, hxA, hxk⟩
    obtain ⟨hlk, _⟩ := p731_lvl_mem (par := par) hne
    have hVs := p731_Vset_lvl hpar hA hne
    obtain hex : ∃ j, p731_anc par (p731_lvl W H par k A) k A ⊆ H j :=
      p731_exists_subset_of_Vset hVs
    refine mem_iUnion.2 ⟨Classical.choose hex, ?_⟩
    unfold p731_Vfam
    refine mem_iUnion.2 ⟨p731_lvl W H par k A, mem_iUnion.2 ⟨p731_anc par (p731_lvl W H par k A) k A,
      mem_iUnion.2 ⟨⟨hVs, hex, rfl⟩, ?_⟩⟩⟩
    unfold p731_Vstar
    exact mem_iUnion.2 ⟨k, mem_iUnion.2 ⟨A, mem_iUnion.2 ⟨⟨hlk, hA, hne, rfl, rfl⟩, ⟨hxA, hxk⟩⟩⟩⟩
  · intro F hF
    have hF' : n + 2 ≤ F.card := by omega
    refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
    have hdat : ∀ j ∈ F, ∃ i k A, i ≤ k ∧ A ∈ W k ∧ (A ∩ p731_Xs W H k).Nonempty ∧
        p731_lvl W H par k A = i ∧ x ∈ A ∩ p731_Xs W H k ∧
        ∃ h : (∃ j', p731_anc par i k A ⊆ H j'), Classical.choose h = j := by
      intro j hj
      have hxj := mem_iInter₂.1 hx j hj
      unfold p731_Vfam at hxj
      obtain ⟨i, hxj⟩ := mem_iUnion.1 hxj
      obtain ⟨V, hxj⟩ := mem_iUnion.1 hxj
      obtain ⟨⟨_, hlab⟩, hxj⟩ := mem_iUnion.1 hxj
      unfold p731_Vstar at hxj
      obtain ⟨k, hxj⟩ := mem_iUnion.1 hxj
      obtain ⟨A, hxj⟩ := mem_iUnion.1 hxj
      obtain ⟨⟨hik, hAW, hne, hlvl, hV⟩, hxA⟩ := mem_iUnion.1 hxj
      subst hV
      exact ⟨i, k, A, hik, hAW, hne, hlvl, hxA, hlab⟩
    choose! Ii Kk Aa hIK hAW hAne hlvl hxA hlab using hdat
    obtain ⟨k0, hk0, hk0min⟩ : ∃ k0, x ∈ p731_Xs W H k0 ∧ ∀ m < k0, x ∉ p731_Xs W H m :=
      ⟨Nat.find (p731_exists_mem_Xs hρ H hH hHc hcov hsmall x),
        Nat.find_spec (p731_exists_mem_Xs hρ H hH hHc hcov hsmall x),
        fun m hm => Nat.find_min _ hm⟩
    have hKk0 : ∀ j ∈ F, k0 ≤ Kk j := fun j hj => by
      by_contra h
      exact hk0min (Kk j) (not_le.1 h) (hxA j hj).2
    have hIk0 : ∀ j ∈ F, Ii j ≤ k0 := fun j hj => by
      by_contra h
      have hlt : k0 < Ii j := not_le.1 h
      have hle : p731_lvl W H par (Kk j) (Aa j) ≤ Kk j := by
        rw [hlvl j hj]; exact hIK j hj
      have hemp := p731_lvl_empty (par := par) hle k0 (by rw [hlvl j hj]; exact hlt)
      exact (Set.eq_empty_iff_forall_notMem.1 hemp) x
        ⟨(p731_anc_mem hpar (hKk0 j hj) (hAW j hj)).2 (hxA j hj).1, hk0⟩
    have hBW : ∀ j ∈ F, p731_anc par k0 (Kk j) (Aa j) ∈ W k0 := fun j hj =>
      (p731_anc_mem hpar (hKk0 j hj) (hAW j hj)).1
    have hxB : ∀ j ∈ F, x ∈ p731_anc par k0 (Kk j) (Aa j) := fun j hj =>
      (p731_anc_mem hpar (hKk0 j hj) (hAW j hj)).2 (hxA j hj).1
    have hkey : ∀ j ∈ F, p731_lvl W H par k0 (p731_anc par k0 (Kk j) (Aa j)) = Ii j := by
      intro j hj
      have hne1 := (p731_lvl_mem (par := par) (hAne j hj)).2
      rw [hlvl j hj] at hne1
      have ha : p731_lvl W H par k0 (p731_anc par k0 (Kk j) (Aa j)) ≤ Ii j :=
        Nat.sInf_le ⟨hIk0 j hj, by
          rw [← p731_anc_comp par (hIk0 j hj) (hKk0 j hj) (Aa j)]
          exact hne1⟩
      have hLne := (p731_lvl_mem (par := par) (⟨x, hxB j hj, hk0⟩ :
        (p731_anc par k0 (Kk j) (Aa j) ∩ p731_Xs W H k0).Nonempty)).2
      have hLk0 := (p731_lvl_mem (par := par) (⟨x, hxB j hj, hk0⟩ :
        (p731_anc par k0 (Kk j) (Aa j) ∩ p731_Xs W H k0).Nonempty)).1
      have hb : Ii j ≤ p731_lvl W H par k0 (p731_anc par k0 (Kk j) (Aa j)) := by
        have h2 : p731_lvl W H par (Kk j) (Aa j) ≤
            p731_lvl W H par k0 (p731_anc par k0 (Kk j) (Aa j)) := by
          apply Nat.sInf_le
          refine ⟨le_trans hLk0 (hKk0 j hj), ?_⟩
          rw [p731_anc_comp par hLk0 (hKk0 j hj) (Aa j)]
          exact hLne
        rw [hlvl j hj] at h2
        exact h2
      exact le_antisymm ha hb
    have hinj : Set.InjOn (fun j => p731_anc par k0 (Kk j) (Aa j)) (F : Set ι) := by
      intro j hj j' hj' hBeq
      have hBeq' : p731_anc par k0 (Kk j) (Aa j) = p731_anc par k0 (Kk j') (Aa j') := hBeq
      have hI : Ii j = Ii j' := by
        calc Ii j = p731_lvl W H par k0 (p731_anc par k0 (Kk j) (Aa j)) := (hkey j hj).symm
          _ = p731_lvl W H par k0 (p731_anc par k0 (Kk j') (Aa j')) := by rw [hBeq']
          _ = Ii j' := hkey j' hj'
      have hVeq : p731_anc par (Ii j) (Kk j) (Aa j) = p731_anc par (Ii j') (Kk j') (Aa j') := by
        calc p731_anc par (Ii j) (Kk j) (Aa j)
            = p731_anc par (Ii j) k0 (p731_anc par k0 (Kk j) (Aa j)) :=
              p731_anc_comp par (hIk0 j hj) (hKk0 j hj) (Aa j)
          _ = p731_anc par (Ii j') k0 (p731_anc par k0 (Kk j') (Aa j')) := by rw [hI, hBeq']
          _ = p731_anc par (Ii j') (Kk j') (Aa j') :=
              (p731_anc_comp par (hIk0 j' hj') (hKk0 j' hj') (Aa j')).symm
      obtain ⟨h, hh⟩ := hlab j hj
      obtain ⟨h', hh'⟩ := hlab j' hj'
      exact hh.symm.trans ((p731_choose_congr H h h' hVeq).trans hh')
    have hcard : (F.image (fun j => p731_anc par k0 (Kk j) (Aa j))).card = F.card :=
      Finset.card_image_of_injOn hinj
    have hG := hord k0 (F.image (fun j => p731_anc par k0 (Kk j) (Aa j))) (by
      intro A hA
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hA
      exact hBW j hj) (by rw [hcard]; exact hF')
    have hxG : x ∈ ⋂ A ∈ F.image (fun j => p731_anc par k0 (Kk j) (Aa j)), A := by
      refine mem_iInter₂.2 fun A hA => ?_
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hA
      exact hxB j hj
    rw [hG] at hxG
    exact hxG

/-! ### Covers of (i) implies (ii) -/

private abbrev p731_good {X : Type u} [TopologicalSpace X] (ρ : X → X → ℝ) (n m : ℕ)
    (P Q : Set (Set X)) : Prop :=
  IsOpenCoverSet Q ∧ LocallyFiniteSet Q ∧ ordSet Q ≤ ((n : ℤ) : WithTop ℤ) ∧
    (∀ U ∈ Q, ∃ c : ℝ, c < 1 / ((m + 1 : ℕ) : ℝ) ∧ ∀ x ∈ U, ∀ y ∈ U, ρ x y ≤ c) ∧
    (∀ U ∈ Q, ∃ V ∈ P, closure U ⊆ V)

private theorem p731_exists_good {X : Type u} [TopologicalSpace X] {ρ : X → X → ℝ}
    (hρ : IsMetricOn ρ) (hN : IsNormalSpace X) (hP : IsParacompact X) (n : ℕ)
    (hdim : dim X ≤ ((n : ℤ) : WithTop ℤ)) (m : ℕ) (P : Set (Set X)) (hPc : IsOpenCoverSet P) :
    ∃ Q, p731_good ρ n m P Q := by
  classical
  have hball : ∀ x : X, ∃ r : ℝ, 0 < r ∧ r ≤ 1 / (3 * ((m : ℝ) + 1)) ∧
      ∃ V ∈ P, ∀ y, ρ x y ≤ r → y ∈ V := by
    intro x
    obtain ⟨hPcov, hPo⟩ := hPc
    obtain ⟨V, hVP, hxV⟩ : ∃ V ∈ P, x ∈ V := by
      have hx : x ∈ ⋃₀ P := by rw [hPcov]; exact mem_univ x
      exact mem_sUnion.1 hx
    obtain ⟨r0, hr0, hr0V⟩ := p731_exists_ball hρ (hPo V hVP) hxV
    refine ⟨min (r0 / 2) (1 / (3 * ((m : ℝ) + 1))), lt_min (by linarith) (by positivity),
      min_le_right _ _, V, hVP, fun y hy => hr0V y
        (lt_of_le_of_lt (hy.trans (min_le_left _ _)) (by linarith))⟩
  choose r hr0 hrle V hVP hVball using hball
  have hBo : ∀ x : X, IsOpen {y | ρ x y < r x} := fun x => p731_isOpen_ball hρ x (r x)
  have hBc : ⋃ x, {y | ρ x y < r x} = univ := by
    refine eq_univ_of_forall fun y => mem_iUnion.2 ⟨y, ?_⟩
    show ρ y y < r y
    rw [p731_rho_self hρ]
    exact hr0 y
  obtain ⟨T, W, hWc, hWref, hWlf⟩ := hP.2 X (fun x => {y | ρ x y < r x}) ⟨hBc, hBo⟩
  obtain ⟨Vs, hVs, hVsord⟩ := p731_shrink hN n hdim W hWc hWlf
  obtain ⟨⟨hVsc, hVsub⟩, hVso⟩ := hVs
  refine ⟨Set.range Vs, ⟨⟨?_, ?_⟩, ?_, ?_, ?_, ?_⟩⟩
  · unfold IsCoverSet
    rw [sUnion_range]
    exact hVsc
  · rintro _ ⟨t, rfl⟩
    exact hVso t
  · intro y
    obtain ⟨N, hN', hfin⟩ := hWlf y
    refine ⟨N, hN', ?_⟩
    refine (hfin.image (fun t => (⟨Vs t, t, rfl⟩ : ↥(Set.range Vs)))).subset ?_
    intro A hA
    obtain ⟨t, ht⟩ : ∃ t, Vs t = (A : Set X) := A.2
    refine ⟨t, ?_, Subtype.ext ht⟩
    obtain ⟨z, hzN, hzA⟩ := hA
    have hzA' : z ∈ Vs t := by rw [ht]; exact hzA
    exact ⟨z, hzN, hVsub t hzA'⟩
  · unfold ordSet
    rw [ord_le_iff]
    intro F hF
    have hch : ∀ A : ↥(Set.range Vs), ∃ t, Vs t = (A : Set X) := fun A => A.2
    choose g hg using hch
    have hinj : Function.Injective g := fun A B h =>
      Subtype.ext (by rw [← hg A, ← hg B, h])
    have hcard : (F.image g).card = F.card := Finset.card_image_of_injective _ hinj
    have hempty := hVsord (F.image g) (by rw [hcard]; exact hF)
    refine Set.eq_empty_iff_forall_notMem.2 fun y hy => ?_
    apply Set.eq_empty_iff_forall_notMem.1 hempty y
    rw [Set.mem_iInter₂] at hy ⊢
    intro t ht
    obtain ⟨A, hA, rfl⟩ := Finset.mem_image.1 ht
    rw [hg A]
    exact hy A hA
  · rintro U ⟨t, rfl⟩
    obtain ⟨s, hs⟩ := hWref t
    refine ⟨2 * r s, ?_, ?_⟩
    · have hm1 : (0:ℝ) < (m : ℝ) + 1 := by positivity
      rw [Nat.cast_succ]
      have hr := hrle s
      have hlt : 2 * (1 / (3 * ((m : ℝ) + 1))) < 1 / ((m : ℝ) + 1) := by
        rw [mul_one_div, div_lt_div_iff₀ (by positivity) hm1]
        nlinarith
      linarith
    · intro y hy z hz
      have h1 : ρ s y < r s := hs (hVsub t hy)
      have h2 : ρ s z < r s := hs (hVsub t hz)
      have h3 := p731_rho_tri hρ y s z
      have h4 := p731_rho_symm hρ y s
      linarith
  · rintro U ⟨t, rfl⟩
    obtain ⟨s, hs⟩ := hWref t
    refine ⟨V s, hVP s, ?_⟩
    have hsub1 : {y | ρ s y < r s} ⊆ {y | ρ s y ≤ r s} :=
      fun y (hy : ρ s y < r s) => (le_of_lt hy : ρ s y ≤ r s)
    have hcl : closure {y | ρ s y < r s} ⊆ V s :=
      fun y hy => hVball s y (closure_minimal hsub1 (p731_isClosed_le hρ s (r s)) hy)
    exact (closure_mono (fun y hy => hs (hVsub t hy))).trans hcl

private noncomputable def p731_seq {X : Type u} (Qf : ℕ → Set (Set X) → Set (Set X)) :
    ℕ → Set (Set X)
  | 0 => {Set.univ}
  | m + 1 => Qf m (p731_seq Qf m)

/-- Engelking 7.3.1. For a metrizable space `X` and a natural number `n`, the following are equivalent:
(i) `dim X ≤ n`; (ii) for every metric `ρ` inducing the topology of `X` there is a sequence `𝒰₁, 𝒰₂, …` of
locally finite open covers of order at most `n`, with `δ_ρ(U) < 1/i` for `U ∈ 𝒰ᵢ`, such that each member of
`𝒰ᵢ₊₁` has its closure inside some member of `𝒰ᵢ`; (iii) some metric `ρ` inducing the topology of `X` admits
a sequence `𝒲₁, 𝒲₂, …` of open covers of order at most `n`, with `δ_ρ(W) < 1/i` for `W ∈ 𝒲ᵢ`, where `𝒲ᵢ₊₁`
refines `𝒲ᵢ`. Sequences are indexed by the positive integers `ℕ+`, as in the book (`i ≥ 1`).
Metrics are functions `ρ : X → X → ℝ` with `IsMetricOn ρ`. The clause `δ_ρ(U) < 1/i` is read as the book's
(finite diameter below `1/i`, with `δ = ∞` for ρ-unbounded sets): there is a real `c < 1/i` with `ρ x y ≤ c` for all
`x, y ∈ U`. This is stated explicitly because `diamWith ρ U` is a supremum that is `0` on unbounded sets. The covers are unindexed
(`Set (Set X)`), with orders and refinements read through D1. -/
theorem metrizable_dim_le_tfae {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (n : ℕ) :
    [ dim X ≤ ((n : ℤ) : WithTop ℤ),
      ∀ ρ : X → X → ℝ, IsMetricOn ρ →
        ∃ 𝒰 : ℕ+ → Set (Set X), ∀ i : ℕ+,
          IsOpenCoverSet (𝒰 i) ∧ LocallyFiniteSet (𝒰 i) ∧ ordSet (𝒰 i) ≤ ((n : ℤ) : WithTop ℤ) ∧
          (∀ U ∈ 𝒰 i, ∃ c : ℝ, c < 1 / ((i : ℕ) : ℝ) ∧ ∀ x ∈ U, ∀ y ∈ U, ρ x y ≤ c) ∧
          (∀ U ∈ 𝒰 (i + 1), ∃ V ∈ 𝒰 i, closure U ⊆ V),
      ∃ ρ : X → X → ℝ, IsMetricOn ρ ∧
        ∃ 𝒲 : ℕ+ → Set (Set X), ∀ i : ℕ+,
          IsOpenCoverSet (𝒲 i) ∧ ordSet (𝒲 i) ≤ ((n : ℤ) : WithTop ℤ) ∧
          (∀ W ∈ 𝒲 i, ∃ c : ℝ, c < 1 / ((i : ℕ) : ℝ) ∧ ∀ x ∈ W, ∀ y ∈ W, ρ x y ≤ c) ∧
          IsRefinement (fun W : 𝒲 (i + 1) => (W : Set X)) (fun V : 𝒲 i => (V : Set X)) ].TFAE := by
  tfae_have 1 → 2 := by
    intro hdim ρ hρ
    have hN := p731_isNormal hX
    have hP := isParacompact_of_isMetrizable hX
    have hstep : ∀ (m : ℕ) (P : Set (Set X)), ∃ Q : Set (Set X),
        IsOpenCoverSet P → p731_good ρ n m P Q := by
      intro m P
      by_cases hPc : IsOpenCoverSet P
      · obtain ⟨Q, hQ⟩ := p731_exists_good hρ hN hP n hdim m P hPc
        exact ⟨Q, fun _ => hQ⟩
      · exact ⟨∅, fun h => absurd h hPc⟩
    choose Qf hQf using hstep
    have hseqc : ∀ m, IsOpenCoverSet (p731_seq Qf m) := by
      intro m
      induction m with
      | zero =>
        exact ⟨sUnion_singleton _, fun A hA => by
          rw [mem_singleton_iff.1 hA]
          exact isOpen_univ⟩
      | succ m ih => exact (hQf m _ ih).1
    refine ⟨fun i => p731_seq Qf (i : ℕ), fun i => ?_⟩
    obtain ⟨m, hm⟩ : ∃ m, (i : ℕ) = m + 1 := ⟨(i : ℕ) - 1, by have := i.pos; omega⟩
    have hG := hQf m _ (hseqc m)
    have hG2 := hQf (m + 1) _ (hseqc (m + 1))
    have hi1 : ((i + 1 : ℕ+) : ℕ) = m + 1 + 1 := by simp [PNat.add_coe, hm]
    dsimp only
    rw [hm, hi1]
    exact ⟨hG.1, hG.2.1, hG.2.2.1, hG.2.2.2.1, hG2.2.2.2.2⟩
  tfae_have 2 → 3 := by
    intro h
    obtain ⟨ρ, hρ⟩ := hX
    obtain ⟨𝒰, h𝒰⟩ := h ρ hρ
    refine ⟨ρ, hρ, 𝒰, fun i => ⟨(h𝒰 i).1, (h𝒰 i).2.2.1, (h𝒰 i).2.2.2.1, fun t => ?_⟩⟩
    obtain ⟨V, hV, hsub⟩ := (h𝒰 i).2.2.2.2 t.1 t.2
    exact ⟨⟨V, hV⟩, (subset_closure : (t.1 : Set X) ⊆ closure t.1).trans hsub⟩
  tfae_have 3 → 1 := by
    rintro ⟨ρ, hρ, 𝒲, h𝒲⟩
    have hN := p731_isNormal hX
    have hopen : ∀ k : ℕ, ∀ A ∈ 𝒲 k.succPNat, IsOpen A := fun k A hA => by
      obtain ⟨_, ho⟩ := (h𝒲 k.succPNat).1
      exact ho A hA
    have hcov : ∀ k : ℕ, ⋃₀ 𝒲 k.succPNat = univ := fun k => by
      obtain ⟨hc, _⟩ := (h𝒲 k.succPNat).1
      exact hc
    have hord : ∀ k : ℕ, ∀ (G : Finset (Set X)), (∀ A ∈ G, A ∈ 𝒲 k.succPNat) → n + 2 ≤ G.card →
        ⋂ A ∈ G, A = ∅ := fun k G hG hc =>
      p731_inter_empty_of_ordSet (h𝒲 k.succPNat).2.1 G hG hc
    have hsmall : ∀ k : ℕ, ∀ A ∈ 𝒲 k.succPNat, ∀ x ∈ A, ∀ y ∈ A, ρ x y < 1 / ((k : ℝ) + 1) := by
      intro k A hA x hx y hy
      obtain ⟨c, hc, hcle⟩ := (h𝒲 k.succPNat).2.2.1 A hA
      have e : ((k.succPNat : ℕ) : ℝ) = (k : ℝ) + 1 := by simp
      rw [e] at hc
      exact lt_of_le_of_lt (hcle x hx y hy) hc
    have hsucc : ∀ k : ℕ, k.succPNat + 1 = (k + 1).succPNat := fun k => PNat.eq (by simp)
    have hex : ∀ k : ℕ, ∀ (A : Set X), ∃ B : Set X,
        A ∈ 𝒲 (k + 1).succPNat → B ∈ 𝒲 k.succPNat ∧ A ⊆ B := by
      intro k A
      by_cases hA : A ∈ 𝒲 (k + 1).succPNat
      · have hA' : A ∈ 𝒲 (k.succPNat + 1) := by rw [hsucc k]; exact hA
        obtain ⟨⟨B, hB⟩, hsub⟩ := (h𝒲 k.succPNat).2.2.2 ⟨A, hA'⟩
        exact ⟨B, fun _ => ⟨hB, hsub⟩⟩
      · exact ⟨A, fun h => absurd h hA⟩
    choose par hpar using hex
    have hDim : DimLE (n : ℤ) X := by
      intro k U hU
      obtain ⟨hUc, hUf⟩ := hU
      have hUc' : ⋃ j, U j = univ := hUc
      have hUo : ∀ j, IsOpen (U j) := fun j => p731_isOpen_of_funOpen (hUf j)
      obtain ⟨V, hVo, hVU, hVc, hVord⟩ := p731_core hρ n (fun k => 𝒲 k.succPNat) par hopen
        hcov hord hsmall hpar U hUo hUc'
      obtain ⟨V', hV'f, hV'V, hV'c⟩ := p731_funOpen_shrink hN V hVo hVc
      exact ⟨k, V', ⟨hV'c, hV'f⟩, fun j => ⟨j, (hV'V j).trans (hVU j)⟩,
        p731_orderLE_mono hV'V hVord⟩
    exact (dim_le_iff X n).2 hDim
  tfae_finish

end Engelking
