import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_11
import Engelking.Ch7.S7_1.I7_1_19
import Engelking.Ch7.S7_2.I7_2_7
import Engelking.Ch7.S7_2.I7_2_8
import Engelking.Ch7.S7_2.I7_2_9
import Engelking.Ch7.S7_1.I7_1_1
import Engelking.Ch7.S7_1.I7_1_19b
import Engelking.Ch7.S7_1.I7_1_D_ind_homeo
open Set Topology
namespace Engelking

/-! Helpers. The level value of any predicate is at least `-1`, so a dimension lying in `[-1, 1]`
and different from `-1` and `0` equals `1`. A Lindelöf space with `ind X = 1` has `Ind X = 1` (7.2.9),
and covering dimension `dim X` lies between `0`-exclusion (7.1.11) and `ind X` (7.2.7). -/

/-- The level value of any predicate is at least `-1`. -/
private lemma c7210_levelValue_ge (P : ℕ → Prop) :
    ((-1 : ℤ) : WithTop ℤ) ≤ levelValue P := by
  classical
  unfold levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    have := Nat.zero_le (Nat.find h)
    omega
  · exact le_top

/-- The covering dimension is at least `-1`. -/
private lemma c7210_dim_ge (X : Type) [TopologicalSpace X] :
    ((-1 : ℤ) : WithTop ℤ) ≤ dim X := by
  unfold dim
  exact c7210_levelValue_ge _

/-- An element of `WithTop ℤ` lying in `[-1, 1]` and different from `-1` and `0` is `1`. -/
private lemma c7210_eq_one_of_bounds {x : WithTop ℤ} (h1 : ((-1 : ℤ) : WithTop ℤ) ≤ x)
    (h2 : x ≤ ((1 : ℤ) : WithTop ℤ)) (hn1 : x ≠ ((-1 : ℤ) : WithTop ℤ))
    (hn0 : x ≠ ((0 : ℤ) : WithTop ℤ)) : x = ((1 : ℤ) : WithTop ℤ) := by
  induction x using WithTop.recTopCoe with
  | top => simp at h2
  | coe m =>
    have hm1 : (-1 : ℤ) ≤ m := by exact_mod_cast h1
    have hm2 : m ≤ 1 := by exact_mod_cast h2
    have hn1' : m ≠ -1 := fun e => hn1 (by rw [e])
    have hn0' : m ≠ 0 := fun e => hn0 (by rw [e])
    have hm : m = 1 := by omega
    rw [hm]

/-- A nonempty Lindelöf space with `ind X = 1` has covering dimension `1`. -/
private lemma c7210_dim_eq_one {X : Type} [TopologicalSpace X] [Nonempty X]
    (hX : IsLindelofSpace X) (hind : ind X = ((1 : ℤ) : WithTop ℤ)) :
    dim X = ((1 : ℤ) : WithTop ℤ) := by
  have hle : dim X ≤ ((1 : ℤ) : WithTop ℤ) := by
    have := dim_le_ind_of_isLindelofSpace hX
    rwa [hind] at this
  have hne0 : dim X ≠ ((0 : ℤ) : WithTop ℤ) := by
    intro h
    have hI : Ind X = ((0 : ℤ) : WithTop ℤ) := (isLindelofSpace_Ind_eq_zero_iff_dim_eq_zero hX).2 h
    have hi : ind X = ((0 : ℤ) : WithTop ℤ) := (isLindelofSpace_ind_eq_zero_iff_Ind_eq_zero hX).2 hI
    rw [hind] at hi
    norm_num at hi
  have hne1 : dim X ≠ ((-1 : ℤ) : WithTop ℤ) := by
    intro h
    have hE : IsEmpty X := (dimLE_neg_one_iff X).1 ((dim_eq_neg_one_iff X).1 h)
    exact (not_isEmpty_of_nonempty X) hE
  exact c7210_eq_one_of_bounds (c7210_dim_ge X) hle hne1 hne0

/-- The real line is a Lindelöf space. -/
private lemma c7210_isLindelofSpace_real : IsLindelofSpace ℝ :=
  isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩

/-- The circle is a Lindelöf space (it is compact). -/
private lemma c7210_isLindelofSpace_circle : IsLindelofSpace Circle :=
  isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩

/-- The closed unit interval is a Lindelöf space (it is compact). -/
private lemma c7210_isLindelofSpace_unitInterval : IsLindelofSpace unitInterval :=
  isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 7.2.10. The large inductive dimension of the real line is `1`. -/
theorem Ind_real_eq_one : Ind ℝ = ((1 : ℤ) : WithTop ℤ) :=
  (ind_eq_one_iff_Ind_eq_one_of_isLindelofSpace c7210_isLindelofSpace_real).1 ind_real_eq_one

/-- Engelking 7.2.10. The large inductive dimension of the circle `S¹` is `1`. -/
theorem Ind_circle_eq_one : Ind Circle = ((1 : ℤ) : WithTop ℤ) :=
  (ind_eq_one_iff_Ind_eq_one_of_isLindelofSpace c7210_isLindelofSpace_circle).1 ind_circle_eq_one

/-- Engelking 7.2.10. The large inductive dimension of the closed unit interval `I` is `1`. -/
theorem Ind_unitInterval_eq_one : Ind unitInterval = ((1 : ℤ) : WithTop ℤ) :=
  (ind_eq_one_iff_Ind_eq_one_of_isLindelofSpace c7210_isLindelofSpace_unitInterval).1
    ind_unitInterval_eq_one

/-- Engelking 7.2.10. The covering dimension of the real line is `1`. -/
theorem dim_real_eq_one : dim ℝ = ((1 : ℤ) : WithTop ℤ) :=
  c7210_dim_eq_one c7210_isLindelofSpace_real ind_real_eq_one

/-- Engelking 7.2.10. The covering dimension of the circle `S¹` is `1`. -/
theorem dim_circle_eq_one : dim Circle = ((1 : ℤ) : WithTop ℤ) := by
  have : Nonempty Circle := ⟨⟨![1, 0], by simp [unitSphere, Fin.sum_univ_two]⟩⟩
  exact c7210_dim_eq_one c7210_isLindelofSpace_circle ind_circle_eq_one

/-- Engelking 7.2.10. The covering dimension of the closed unit interval `I` is `1`. -/
theorem dim_unitInterval_eq_one : dim unitInterval = ((1 : ℤ) : WithTop ℤ) :=
  c7210_dim_eq_one c7210_isLindelofSpace_unitInterval ind_unitInterval_eq_one

/-! Helpers copied from the boundary-claim proof of 7.1.19b (its private declarations are not visible here). -/

/-- Helper for 7.1.19b: if every point of the level set `f = c` is a limit of points where `f > c`, then the
frontier of `{f > c}` is the level set `{f = c}`. -/
private theorem frontier_gt_eq_19b {X : Type*} [TopologicalSpace X] {f : X → ℝ} (hf : Continuous f)
    (c : ℝ) (h : ∀ y, f y = c → y ∈ closure {z | c < f z}) :
    frontier {z | c < f z} = {z | f z = c} := by
  ext y
  constructor
  · intro hy
    rw [frontier, (isOpen_lt continuous_const hf).interior_eq] at hy
    have hsub : {z | c < f z} ⊆ {z | c ≤ f z} := by
      intro z hz
      have hz' : c < f z := hz
      exact le_of_lt hz'
    have h2 : c ≤ f y := closure_minimal hsub (isClosed_le continuous_const hf) hy.1
    have h3 : ¬ c < f y := hy.2
    exact le_antisymm (not_lt.1 h3) h2
  · intro hy
    have hy' : f y = c := hy
    rw [frontier, (isOpen_lt continuous_const hf).interior_eq]
    refine ⟨h y hy', ?_⟩
    intro hlt
    have hlt' : c < f y := hlt
    rw [hy'] at hlt'
    exact lt_irrefl _ hlt'

/-- Helper for 7.1.19b: the inner product on `Fin m → ℝ`. -/
private noncomputable def dot19b {m : ℕ} (z w : Fin m → ℝ) : ℝ := ∑ i, z i * w i

/-- Helper for 7.1.19b: the reflection `z ↦ z - (2 ⟨z,u⟩ / ⟨u,u⟩) u` (the identity when `u = 0`). -/
private noncomputable def hh19b {m : ℕ} (u : Fin m → ℝ) (z : Fin m → ℝ) : Fin m → ℝ :=
  fun i => z i - (2 * dot19b z u / dot19b u u) * u i

private theorem dot19b_comm {m : ℕ} (z w : Fin m → ℝ) : dot19b z w = dot19b w z := by
  unfold dot19b
  exact Finset.sum_congr rfl fun i _ => mul_comm _ _

private theorem dot19b_sub_smul {m : ℕ} (z u w : Fin m → ℝ) (a b : ℝ) :
    dot19b (fun i => z i - a * u i) (fun i => w i - b * u i)
      = dot19b z w - b * dot19b z u - a * dot19b u w + a * b * dot19b u u := by
  have key : ∀ i, (z i - a * u i) * (w i - b * u i)
      = z i * w i - b * (z i * u i) - a * (u i * w i) + a * b * (u i * u i) := fun i => by ring
  unfold dot19b
  simp only [key, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]

private theorem dot19b_sub_smul_left {m : ℕ} (z u : Fin m → ℝ) (a : ℝ) :
    dot19b (fun i => z i - a * u i) u = dot19b z u - a * dot19b u u := by
  have key : ∀ i, (z i - a * u i) * u i = z i * u i - a * (u i * u i) := fun i => by ring
  unfold dot19b
  simp only [key, Finset.sum_sub_distrib, ← Finset.mul_sum]

private theorem dot19b_hh {m : ℕ} (u z w : Fin m → ℝ) :
    dot19b (hh19b u z) (hh19b u w) = dot19b z w := by
  unfold hh19b
  rw [dot19b_sub_smul, dot19b_comm u w]
  by_cases hQ : dot19b u u = 0
  · rw [hQ]; simp
  · field_simp
    ring

private theorem hh19b_hh {m : ℕ} (u z : Fin m → ℝ) : hh19b u (hh19b u z) = z := by
  by_cases hQ : dot19b u u = 0
  · funext i
    simp [hh19b, hQ]
  · have hw : ∀ i, hh19b u z i = z i - (2 * dot19b z u / dot19b u u) * u i := fun i => rfl
    have hd : dot19b (hh19b u z) u = - dot19b z u := by
      have e : hh19b u z = fun i => z i - (2 * dot19b z u / dot19b u u) * u i := rfl
      rw [e, dot19b_sub_smul_left]
      field_simp
      ring
    funext i
    show hh19b u z i - (2 * dot19b (hh19b u z) u / dot19b u u) * u i = z i
    rw [hd, hw i]
    ring

/-- Helper for 7.1.19b: the first unit vector `e₀ = (1, 0, …, 0)` in `ℝ^{n+2}`. -/
private noncomputable def e19b (n : ℕ) : Fin (n + 1 + 1) → ℝ := fun i => if i = 0 then 1 else 0

private theorem dot19b_e19b {n : ℕ} (w : Fin (n + 1 + 1) → ℝ) : dot19b w (e19b n) = w 0 := by
  unfold dot19b e19b
  simp [mul_ite]

private theorem dot19b_of_mem {n : ℕ} {z : Fin (n + 1) → ℝ} (h : z ∈ unitSphere n) :
    dot19b z z = 1 := by
  have h' : ∑ i, z i ^ 2 = 1 := h
  unfold dot19b
  simpa only [sq] using h'

private theorem mem_of_dot19b {n : ℕ} {z : Fin (n + 1) → ℝ} (h : dot19b z z = 1) :
    z ∈ unitSphere n := by
  show ∑ i, z i ^ 2 = 1
  unfold dot19b at h
  simpa only [sq] using h

private theorem dot19b_sub_right {m : ℕ} (z w v : Fin m → ℝ) :
    dot19b z (fun i => w i - v i) = dot19b z w - dot19b z v := by
  have key : ∀ i, z i * (w i - v i) = z i * w i - z i * v i := fun i => by ring
  unfold dot19b
  simp only [key, Finset.sum_sub_distrib]

private theorem dot19b_sub_self {m : ℕ} (z w : Fin m → ℝ) :
    dot19b (fun i => z i - w i) (fun i => z i - w i)
      = dot19b z z - 2 * dot19b z w + dot19b w w := by
  have key : ∀ i, (z i - w i) * (z i - w i) = z i * z i - 2 * (z i * w i) + w i * w i :=
    fun i => by ring
  unfold dot19b
  simp only [key, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]

private theorem dot19b_sub_sq {m : ℕ} (z w : Fin m → ℝ) :
    ∑ i, (z i - w i) ^ 2 = dot19b z z - 2 * dot19b z w + dot19b w w := by
  have key : ∀ i, (z i - w i) ^ 2 = z i * z i - 2 * (z i * w i) + w i * w i :=
    fun i => by ring
  unfold dot19b
  simp only [key, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]

/-- Helper for 7.1.19b: the vector `x - e₀`, whose reflection sends `x` to `e₀`. -/
private noncomputable def nv19b {n : ℕ} (x : Fin (n + 1 + 1) → ℝ) : Fin (n + 1 + 1) → ℝ :=
  fun i => x i - e19b n i

private theorem dot19b_succ {n : ℕ} (w : Fin (n + 2) → ℝ) :
    dot19b w w = w 0 * w 0 + dot19b (fun i => w i.succ) (fun i => w i.succ) := by
  unfold dot19b
  rw [Fin.sum_univ_succ]

private theorem dot19b_cons {n : ℕ} (a b : ℝ) (v : Fin (n + 1) → ℝ) :
    dot19b (Fin.cons a (fun i => b * v i) : Fin (n + 2) → ℝ)
      (Fin.cons a (fun i => b * v i) : Fin (n + 2) → ℝ) = a * a + b * b * dot19b v v := by
  rw [dot19b_succ]
  simp only [Fin.cons_zero, Fin.cons_succ]
  unfold dot19b
  rw [Finset.mul_sum]
  congr 1
  exact Finset.sum_congr rfl fun i _ => by ring

/-- Helper for 7.1.19b: `(x - e₀)`-reflection sends the unit vector `x` to `e₀`. -/
private theorem hh_nv_x {n : ℕ} (x : Fin (n + 1 + 1) → ℝ) (hx : dot19b x x = 1) :
    hh19b (nv19b x) x = e19b n := by
  have hxe : dot19b x (e19b n) = x 0 := dot19b_e19b x
  have hee : dot19b (e19b n) (e19b n) = 1 := by
    rw [dot19b_e19b]
    simp [e19b]
  have hdot1 : dot19b x (nv19b x) = 1 - x 0 := by
    unfold nv19b
    rw [dot19b_sub_right, hx, hxe]
  have hQ : dot19b (nv19b x) (nv19b x) = 2 - 2 * x 0 := by
    unfold nv19b
    rw [dot19b_sub_self, hx, hxe, hee]
    ring
  by_cases h0 : x 0 = 1
  · have hz : dot19b (nv19b x) (nv19b x) = 0 := by rw [hQ, h0]; ring
    have hnv : ∀ i, nv19b x i = 0 := by
      have hterm : ∀ i ∈ (Finset.univ : Finset (Fin (n + 1 + 1))),
          0 ≤ nv19b x i * nv19b x i := fun i _ => mul_self_nonneg _
      have hsum := (Finset.sum_eq_zero_iff_of_nonneg hterm).1 (by
        unfold dot19b at hz
        exact hz)
      intro i
      exact mul_self_eq_zero.1 (hsum i (Finset.mem_univ i))
    funext i
    show x i - (2 * dot19b x (nv19b x) / dot19b (nv19b x) (nv19b x)) * nv19b x i = e19b n i
    have hi := hnv i
    rw [hi]
    have : x i = e19b n i := by
      unfold nv19b at hi
      linarith
    rw [mul_zero, sub_zero, this]
  · have hne : (2 - 2 * x 0) ≠ 0 := by
      intro h
      exact h0 (by linarith)
    have hcoef : 2 * dot19b x (nv19b x) / dot19b (nv19b x) (nv19b x) = 1 := by
      rw [hdot1, hQ, div_eq_one_iff_eq hne]
      ring
    funext i
    show x i - (2 * dot19b x (nv19b x) / dot19b (nv19b x) (nv19b x)) * nv19b x i = e19b n i
    rw [hcoef]
    unfold nv19b
    ring

/-- Helper for 7.1.19b: the reflection `hh19b` of a vector `y` has `0`-th coordinate `⟨y, x⟩`. -/
private theorem hh_nv_zero {n : ℕ} (x y : Fin (n + 1 + 1) → ℝ) (hx : dot19b x x = 1) :
    hh19b (nv19b x) y 0 = dot19b y x := by
  have h1 := dot19b_hh (nv19b x) y x
  rw [hh_nv_x x hx, dot19b_e19b] at h1
  exact h1

private theorem continuous_hh19b {m : ℕ} (u : Fin m → ℝ) : Continuous (hh19b u) := by
  unfold hh19b dot19b
  fun_prop

private theorem dot19b_div {m : ℕ} (a : Fin m → ℝ) (s : ℝ) :
    dot19b (fun i => a i / s) (fun i => a i / s) = dot19b a a / (s * s) := by
  unfold dot19b
  rw [Finset.sum_div]
  exact Finset.sum_congr rfl fun i _ => by ring

private theorem frontier_homeo19b {n : ℕ} (c : ℝ) (hc1 : -1 < c) (hc2 : c < 1)
    (nvec : Fin (n + 1 + 1) → ℝ) :
    Homeomorphic ↥{y : ↥(unitSphere (n + 1)) | hh19b nvec y.1 0 = c} ↥(unitSphere n) := by
  have hs2 : Real.sqrt (1 - c ^ 2) ^ 2 = 1 - c ^ 2 := Real.sq_sqrt (by nlinarith)
  have hs0 : 0 < Real.sqrt (1 - c ^ 2) := Real.sqrt_pos.2 (by nlinarith)
  set s : ℝ := Real.sqrt (1 - c ^ 2) with hsdef
  have hsz : s ≠ 0 := hs0.ne'
  have hss : s * s = 1 - c * c := by linear_combination hs2
  have memTo : ∀ p : ↥{y : ↥(unitSphere (n + 1)) | hh19b nvec y.1 0 = c},
      (fun i : Fin (n + 1) => hh19b nvec p.1.1 i.succ / s) ∈ unitSphere n := by
    intro p
    have hp : hh19b nvec p.1.1 0 = c := p.2
    have hdot : dot19b (hh19b nvec p.1.1) (hh19b nvec p.1.1) = 1 := by
      rw [dot19b_hh]
      exact dot19b_of_mem p.1.2
    have hdot' := dot19b_succ (hh19b nvec p.1.1)
    rw [hdot, hp] at hdot'
    apply mem_of_dot19b
    rw [dot19b_div]
    have htail : dot19b (fun i => hh19b nvec p.1.1 i.succ) (fun i => hh19b nvec p.1.1 i.succ)
        = 1 - c * c := by linarith
    rw [htail, hss]
    exact div_self (by nlinarith)
  let Cv : (Fin (n + 1) → ℝ) → (Fin (n + 1 + 1) → ℝ) := fun v =>
    (Fin.cons c (fun i => s * v i) : Fin (n + 1 + 1) → ℝ)
  have memInv : ∀ v : ↥(unitSphere n), hh19b nvec (Cv v.1) ∈ unitSphere (n + 1) := by
    intro v
    apply mem_of_dot19b
    rw [dot19b_hh]
    have hv := dot19b_of_mem v.2
    show dot19b (Cv v.1) (Cv v.1) = 1
    simp only [Cv]
    rw [dot19b_cons, hv]
    linear_combination hs2
  have condInv : ∀ v : ↥(unitSphere n), hh19b nvec (hh19b nvec (Cv v.1)) 0 = c := by
    intro v
    rw [hh19b_hh]
    simp [Cv]
  have hCv : Continuous Cv := by
    refine Continuous.finCons continuous_const ?_
    exact continuous_pi fun i => continuous_const.mul (continuous_apply i)
  have hCvS : Continuous fun v : ↥(unitSphere n) => Cv v.1 :=
    hCv.comp continuous_subtype_val
  have hC0 : ∀ p : ↥{y : ↥(unitSphere (n + 1)) | hh19b nvec y.1 0 = c},
      Cv (fun i : Fin (n + 1) => hh19b nvec p.1.1 i.succ / s) = hh19b nvec p.1.1 := by
    intro p
    have hp : hh19b nvec p.1.1 0 = c := p.2
    funext j
    refine Fin.cases ?_ (fun i => ?_) j
    · simp [Cv, hp]
    · simp only [Cv, Fin.cons_succ]
      field_simp
  have hcTo : Continuous fun p : ↥{y : ↥(unitSphere (n + 1)) | hh19b nvec y.1 0 = c} =>
      (fun i : Fin (n + 1) => hh19b nvec p.1.1 i.succ / s) := by
    refine continuous_pi fun i => ?_
    have h1 : Continuous fun p : ↥{y : ↥(unitSphere (n + 1)) | hh19b nvec y.1 0 = c} =>
        hh19b nvec p.1.1 := (continuous_hh19b nvec).comp (continuous_subtype_val.comp continuous_subtype_val)
    exact ((continuous_apply i.succ).comp h1).div_const s
  exact homeomorphic_iff_nonempty.2 ⟨{
    toFun := fun p => ⟨fun i => hh19b nvec p.1.1 i.succ / s, memTo p⟩
    invFun := fun v => ⟨⟨hh19b nvec (Cv v.1), memInv v⟩, condInv v⟩
    left_inv := fun p => by
      apply Subtype.ext
      apply Subtype.ext
      show hh19b nvec (Cv (fun i : Fin (n + 1) => hh19b nvec p.1.1 i.succ / s)) = p.1.1
      rw [hC0 p, hh19b_hh]
    right_inv := fun v => by
      apply Subtype.ext
      funext i
      show hh19b nvec (hh19b nvec (Cv v.1)) i.succ / s = v.1 i
      rw [hh19b_hh]
      simp only [Cv, Fin.cons_succ]
      field_simp
    continuous_toFun := Continuous.subtype_mk hcTo memTo
    continuous_invFun := Continuous.subtype_mk
      (Continuous.subtype_mk ((continuous_hh19b nvec).comp hCvS) memInv) condInv }⟩

/-- Helper for 7.1.19b: the clamped parameter `min (max u 0) ((1 - c) / 2)`, equal to `u` for small `u > 0`. -/
private noncomputable def kap19b (c u : ℝ) : ℝ := min (max u 0) ((1 - c) / 2)

/-- Helper for 7.1.19b: the scaling factor that keeps the curve on the sphere. -/
private noncomputable def rho19b (c u : ℝ) : ℝ :=
  Real.sqrt ((1 - (c + kap19b c u) ^ 2) / (1 - c ^ 2))

private theorem kap19b_nonneg {c : ℝ} (hc : c < 1) (u : ℝ) : 0 ≤ kap19b c u :=
  le_min (le_max_right _ _) (by linarith)

private theorem kap19b_le {c : ℝ} (u : ℝ) : kap19b c u ≤ (1 - c) / 2 :=
  min_le_right _ _

private theorem kap19b_zero {c : ℝ} (hc : c < 1) : kap19b c 0 = 0 := by
  unfold kap19b
  rw [max_self]
  exact min_eq_left (by linarith)

private theorem kap19b_eq {c u : ℝ} (h0 : 0 < u) (h1 : u ≤ (1 - c) / 2) : kap19b c u = u := by
  unfold kap19b
  rw [max_eq_left h0.le, min_eq_left h1]

private theorem kap19b_continuous (c : ℝ) : Continuous (fun u => kap19b c u) := by
  unfold kap19b
  exact (continuous_id.max continuous_const).min continuous_const

private theorem rho19b_sq {c : ℝ} (hc1 : -1 < c) (hc2 : c < 1) (u : ℝ) :
    rho19b c u * rho19b c u * (1 - c ^ 2) = 1 - (c + kap19b c u) ^ 2 := by
  have hk0 := kap19b_nonneg hc2 u
  have hk1 := kap19b_le (c := c) u
  have hA : 0 ≤ 1 - (c + kap19b c u) ^ 2 := by nlinarith
  have hB : 0 < 1 - c ^ 2 := by nlinarith
  unfold rho19b
  rw [Real.mul_self_sqrt (div_nonneg hA hB.le), div_mul_cancel₀ _ hB.ne']

private theorem rho19b_zero {c : ℝ} (hc1 : -1 < c) (hc2 : c < 1) : rho19b c 0 = 1 := by
  have hB : 0 < 1 - c ^ 2 := by nlinarith
  unfold rho19b
  rw [kap19b_zero hc2]
  simp only [add_zero]
  rw [div_self (by nlinarith), Real.sqrt_one]

private theorem rho19b_continuous (c : ℝ) : Continuous (fun u => rho19b c u) := by
  unfold rho19b
  have hk := kap19b_continuous c
  have h1 : Continuous fun u => (1 - (c + kap19b c u) ^ 2) / (1 - c ^ 2) := by
    refine Continuous.div_const ?_ _
    exact continuous_const.sub ((continuous_const.add hk).pow 2)
  exact Real.continuous_sqrt.comp h1

/-- Helper for 7.1.19b: points of the sphere level set `{y₀ = c}` are limits of points of the cap `{y₀ > c}`. -/
private theorem approx19b {n : ℕ} {c : ℝ} (hc1 : -1 < c) (hc2 : c < 1) (nvec : Fin (n + 1 + 1) → ℝ)
    (y : ↥(unitSphere (n + 1))) (hy : hh19b nvec y.1 0 = c) :
    y ∈ closure {z : ↥(unitSphere (n + 1)) | c < hh19b nvec z.1 0} := by
  have hw1 : dot19b (hh19b nvec y.1) (hh19b nvec y.1) = 1 := by
    rw [dot19b_hh]
    exact dot19b_of_mem y.2
  have hw0 : hh19b nvec y.1 0 = c := hy
  have hwtail : dot19b (fun i => hh19b nvec y.1 i.succ) (fun i => hh19b nvec y.1 i.succ)
      = 1 - c * c := by
    have := dot19b_succ (hh19b nvec y.1)
    rw [hw1, hw0] at this
    linarith
  set w : Fin (n + 1 + 1) → ℝ := hh19b nvec y.1 with hwdef
  let C : ℝ → (Fin (n + 1 + 1) → ℝ) := fun u =>
    (Fin.cons (c + kap19b c u) (fun i : Fin (n + 1) => rho19b c u * w i.succ) : Fin (n + 1 + 1) → ℝ)
  have hdotC : ∀ u, dot19b (C u) (C u) = 1 := by
    intro u
    simp only [C]
    rw [dot19b_cons, hwtail]
    linear_combination rho19b_sq hc1 hc2 u
  have memG : ∀ u, hh19b nvec (C u) ∈ unitSphere (n + 1) := fun u => by
    apply mem_of_dot19b
    rw [dot19b_hh, hdotC u]
  have hCc : Continuous C := by
    refine Continuous.finCons ((continuous_const).add (kap19b_continuous c)) ?_
    refine continuous_pi fun i => ?_
    exact (rho19b_continuous c).mul continuous_const
  let Γ : ℝ → ↥(unitSphere (n + 1)) := fun u => ⟨hh19b nvec (C u), memG u⟩
  have hΓc : Continuous Γ := Continuous.subtype_mk ((continuous_hh19b nvec).comp hCc) memG
  have hC0 : C 0 = w := by
    funext j
    refine Fin.cases ?_ (fun i => ?_) j
    · simp only [C, kap19b_zero hc2, add_zero, Fin.cons_zero]
      exact hw0.symm
    · simp only [C, Fin.cons_succ, rho19b_zero hc1 hc2, one_mul]
  have hΓ0 : Γ 0 = y := by
    apply Subtype.ext
    show hh19b nvec (C 0) = y.1
    rw [hC0, hwdef, hh19b_hh]
  have htend : Filter.Tendsto Γ (nhdsWithin 0 (Set.Ioi 0)) (nhds y) := by
    have ht := hΓc.tendsto 0
    rw [hΓ0] at ht
    exact ht.mono_left nhdsWithin_le_nhds
  have hev : ∀ᶠ u in nhdsWithin (0 : ℝ) (Set.Ioi 0), Γ u ∈ {z : ↥(unitSphere (n + 1)) | c < hh19b nvec z.1 0} := by
    filter_upwards [Ioo_mem_nhdsGT (show (0 : ℝ) < (1 - c) / 2 by linarith)] with u hu
    show c < hh19b nvec (hh19b nvec (C u)) 0
    rw [hh19b_hh]
    simp only [C, Fin.cons_zero]
    rw [kap19b_eq hu.1 hu.2.le]
    linarith [hu.1]
  exact mem_closure_of_tendsto htend hev

/-- Engelking 7.1.19b (helper): the sphere boundary claim for `S^{n+1}`, using the reflection that moves `x` to
the pole `e₀` and the cap `{y₀ > c}` there. -/
private theorem c7210_unitSphere_claim :
    ∀ (n : ℕ) (x : ↥(unitSphere (n + 1))) (V : Set ↥(unitSphere (n + 1))), IsNbhd x V →
      ∃ U : Set ↥(unitSphere (n + 1)), IsNbhd x U ∧ U ⊆ V ∧
        Homeomorphic ↥(frontier U) ↥(unitSphere n) := by
  intro n x V hV
  obtain ⟨hVo, hxV⟩ := hV
  obtain ⟨O, hO, hOV⟩ := isOpen_induced_iff.1 hVo
  have hxO : x.1 ∈ O := by
    rw [← hOV] at hxV
    exact hxV
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hO x.1 hxO
  set r : ℝ := min (δ / 2) 1 with hr
  have hr0 : 0 < r := lt_min (by linarith) one_pos
  have hrδ : r ≤ δ / 2 := min_le_left _ _
  have hr1 : r ≤ 1 := min_le_right _ _
  set c : ℝ := 1 - r ^ 2 / 2 with hc
  have hc1 : -1 < c := by nlinarith
  have hc2 : c < 1 := by nlinarith
  have hx1 : dot19b x.1 x.1 = 1 := dot19b_of_mem x.2
  have hcont : Continuous fun y : ↥(unitSphere (n + 1)) => hh19b (nv19b x.1) y.1 0 :=
    (continuous_apply 0).comp ((continuous_hh19b _).comp continuous_subtype_val)
  refine ⟨{y : ↥(unitSphere (n + 1)) | c < hh19b (nv19b x.1) y.1 0}, ⟨?_, ?_⟩, ?_, ?_⟩
  · exact isOpen_lt continuous_const hcont
  · show c < hh19b (nv19b x.1) x.1 0
    rw [hh_nv_x x.1 hx1]
    have h0 : e19b n 0 = 1 := by simp [e19b]
    rw [h0]
    exact hc2
  · intro y hy
    have hy' : c < hh19b (nv19b x.1) y.1 0 := hy
    rw [hh_nv_zero x.1 y.1 hx1] at hy'
    rw [← hOV]
    apply hball
    rw [Metric.mem_ball, dist_pi_lt_iff hδ]
    intro i
    rw [Real.dist_eq]
    have hy1 : dot19b y.1 y.1 = 1 := dot19b_of_mem y.2
    have hsum : ∑ j, (y.1 j - x.1 j) ^ 2 = 2 - 2 * dot19b y.1 x.1 := by
      rw [dot19b_sub_sq, hy1, hx1]
      ring
    have hi : (y.1 i - x.1 i) ^ 2 ≤ ∑ j, (y.1 j - x.1 j) ^ 2 :=
      Finset.single_le_sum (f := fun j => (y.1 j - x.1 j) ^ 2) (fun j _ => sq_nonneg _)
        (Finset.mem_univ i)
    have hlt : (y.1 i - x.1 i) ^ 2 < r ^ 2 := by linarith
    have habs : |y.1 i - x.1 i| < r := abs_lt_of_sq_lt_sq hlt hr0.le
    linarith
  · have hfr : frontier {y : ↥(unitSphere (n + 1)) | c < hh19b (nv19b x.1) y.1 0}
        = {y : ↥(unitSphere (n + 1)) | hh19b (nv19b x.1) y.1 0 = c} :=
      frontier_gt_eq_19b hcont c (fun y hy => approx19b hc1 hc2 (nv19b x.1) y hy)
    rw [hfr]
    exact frontier_homeo19b c hc1 hc2 (nv19b x.1)



/-! Upper bounds `ind ≤ n` for `ℝⁿ`, `Sⁿ`, `Iⁿ`; then `dim ≤ ind` for Lindelöf spaces (7.2.7). -/

/-- The Euclidean line maps into the closed unit interval by a rescaled order isomorphism onto `(-1, 1)`. -/
private noncomputable def c7210_toI (t : ℝ) : ℝ := (((orderIsoIooNegOneOne ℝ) t : ℝ) + 1) / 2

private lemma c7210_toI_mem (t : ℝ) : c7210_toI t ∈ unitInterval := by
  obtain ⟨h1, h2⟩ := ((orderIsoIooNegOneOne ℝ) t).2
  show (0 : ℝ) ≤ c7210_toI t ∧ c7210_toI t ≤ 1
  unfold c7210_toI
  constructor <;> linarith

private lemma c7210_isEmbedding_toI : Topology.IsEmbedding c7210_toI := by
  have h1 : Topology.IsEmbedding (fun t : ℝ => ((orderIsoIooNegOneOne ℝ) t : ℝ)) :=
    Topology.IsEmbedding.subtypeVal.comp (orderIsoIooNegOneOne ℝ).toHomeomorph.isEmbedding
  have h2 : Topology.IsEmbedding (fun s : ℝ => (s + 1) / 2) := by
    have e : (fun s : ℝ => (s + 1) / 2) = (fun s : ℝ => (1 / 2 : ℝ) * s) ∘ (fun s : ℝ => s + 1) := by
      funext s
      simp only [Function.comp]
      ring
    rw [e]
    exact (Homeomorph.mulLeft₀ (1 / 2 : ℝ) (by norm_num)).isEmbedding.comp
      (Homeomorph.addRight (1 : ℝ)).isEmbedding
  exact h2.comp h1

private lemma c7210_isEmbedding_toI_unitInterval :
    Topology.IsEmbedding (Set.codRestrict c7210_toI unitInterval c7210_toI_mem) :=
  c7210_isEmbedding_toI.codRestrict unitInterval c7210_toI_mem

/-- The coordinatewise embedding of `ℝⁿ` into the cube `Iⁿ`. -/
private noncomputable def c7210_F (n : ℕ) : (Fin n → ℝ) → (Fin n → unitInterval) :=
  fun x i => Set.codRestrict c7210_toI unitInterval c7210_toI_mem (x i)

private lemma c7210_isEmbedding_F (n : ℕ) : Topology.IsEmbedding (c7210_F n) :=
  Topology.IsEmbedding.piMap (fun _ => c7210_isEmbedding_toI_unitInterval)

/-- `ind ℝⁿ ≤ n`: `ℝⁿ` is homeomorphic to a subspace of the cube `Iⁿ`, and `ind Iⁿ ≤ n`. -/
private lemma c7210_ind_euclidean_le (n : ℕ) : ind (Fin n → ℝ) ≤ ((n : ℤ) : WithTop ℤ) := by
  have hhom : Homeomorphic (Fin n → ℝ) ↥(Set.range (c7210_F n)) :=
    homeomorphic_iff_nonempty.2 ⟨(c7210_isEmbedding_F n).toHomeomorph⟩
  have hregR : IsRegularSpace (Fin n → ℝ) := isRegularSpace_iff_t3Space.2 inferInstance
  have hregI : IsRegularSpace (Fin n → unitInterval) := isRegularSpace_iff_t3Space.2 inferInstance
  rw [ind_eq_of_homeomorphic hregR hhom]
  exact (ind_subspace_le_ind hregI _).trans (ind_unitCube_le n)

/-- The unit `n`-sphere is compact, as a closed and bounded subset of `ℝ^{n+1}`. -/
private lemma c7210_unitSphere_compact (n : ℕ) : CompactSpace ↥(unitSphere n) := by
  refine isCompact_iff_compactSpace.1 (Metric.isCompact_of_isClosed_isBounded ?_ ?_)
  · show IsClosed {x : Fin (n + 1) → ℝ | ∑ i, x i ^ 2 = 1}
    exact isClosed_eq (by fun_prop) continuous_const
  · refine isBounded_iff_forall_norm_le.2 ⟨1, fun x hx => ?_⟩
    have hx' : ∑ i, x i ^ 2 = 1 := hx
    rw [pi_norm_le_iff_of_nonneg zero_le_one]
    intro i
    have hi : x i ^ 2 ≤ 1 := by
      rw [← hx']
      exact Finset.single_le_sum (f := fun j => x j ^ 2) (fun j _ => sq_nonneg _) (Finset.mem_univ i)
    rw [Real.norm_eq_abs, abs_le]
    constructor <;> nlinarith

private lemma c7210_isLindelofSpace_sphere (n : ℕ) : IsLindelofSpace ↥(unitSphere n) := by
  have := c7210_unitSphere_compact n
  exact isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩

private lemma c7210_isLindelofSpace_pi_real (n : ℕ) : IsLindelofSpace (Fin n → ℝ) :=
  isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩

private lemma c7210_isLindelofSpace_cube (n : ℕ) : IsLindelofSpace (Fin n → unitInterval) :=
  isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩

/-- `ind Sⁿ ≤ n`, from 7.1.19b applied to the boundary claim above. -/
private lemma c7210_ind_sphere_le (n : ℕ) : ind ↥(unitSphere n) ≤ ((n : ℤ) : WithTop ℤ) :=
  ind_unitSphere_le n c7210_unitSphere_claim

/-- Engelking 7.2.10. For every natural number `n`, the covering dimension of Euclidean space `ℝⁿ` is at most `n`. -/
theorem dim_euclidean_space_le (n : ℕ) : dim (Fin n → ℝ) ≤ ((n : ℤ) : WithTop ℤ) :=
  (dim_le_ind_of_isLindelofSpace (c7210_isLindelofSpace_pi_real n)).trans (c7210_ind_euclidean_le n)

/-- Engelking 7.2.10. For every natural number `n`, the covering dimension of the unit `n`-sphere `Sⁿ` is at most `n`. -/
theorem dim_unitSphere_le (n : ℕ) : dim ↥(unitSphere n) ≤ ((n : ℤ) : WithTop ℤ) :=
  (dim_le_ind_of_isLindelofSpace (c7210_isLindelofSpace_sphere n)).trans (c7210_ind_sphere_le n)

/-- Engelking 7.2.10. For every natural number `n`, the covering dimension of the unit `n`-cube `Iⁿ` is at most `n`. -/
theorem dim_unitCube_le (n : ℕ) : dim (Fin n → unitInterval) ≤ ((n : ℤ) : WithTop ℤ) :=
  (dim_le_ind_of_isLindelofSpace (c7210_isLindelofSpace_cube n)).trans (ind_unitCube_le n)

end Engelking
