import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_1
import Engelking.Ch7.S7_1.I7_1_D_ind_homeo
open Set Topology
namespace Engelking

universe u

/-- Helper for 7.1.19b: a homeomorphism carries the level condition `IndLEShift k` from `X` to `Y`.
(Same argument as the homeomorphism invariance of `ind`, copied here as a private helper.) -/
private theorem indLEShift_of_homeo_19b (k : ℕ) :
    ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y],
      (X ≃ₜ Y) → IndLEShift k X → IndLEShift k Y := by
  induction k with
  | zero =>
    intro X Y _ _ f h
    have h' : IsEmpty X := h
    exact ⟨fun y => isEmptyElim (f.symm y)⟩
  | succ k ih =>
    intro X Y _ _ f hX y V hV
    have hW : IsNbhd (f.symm y) (f ⁻¹' V) :=
      ⟨hV.1.preimage f.continuous, by simpa using hV.2⟩
    obtain ⟨U, hU, hUW, hfr⟩ := hX (f.symm y) (f ⁻¹' V) hW
    refine ⟨f '' U, ⟨f.isOpenMap U hU.1, ⟨f.symm y, hU.2, by simp⟩⟩, ?_, ?_⟩
    · rintro _ ⟨z, hz, rfl⟩
      exact hUW hz
    · have h_iff : ∀ z : X, z ∈ frontier U ↔ f z ∈ frontier (f '' U) := by
        intro z
        rw [← f.image_frontier]
        exact f.injective.mem_set_image.symm
      exact ih _ _ (f.subtype (p := fun z => z ∈ frontier U)
        (q := fun z => z ∈ frontier (f '' U)) h_iff) hfr

/-- Helper for 7.1.19b: if the frontier of a set is empty, the level `IndLEShift 0` (emptiness) holds for it. -/
private theorem indLEShift_zero_of_frontier_empty {X : Type u} [TopologicalSpace X] {U : Set X}
    (h : frontier U = ∅) : IndLEShift 0 ↥(frontier U) := by
  show IsEmpty ↥(frontier U)
  exact ⟨fun z => by simpa [h] using z.2⟩

/-- Helper for 7.1.19b: a point of the zero-sphere has its single coordinate squared equal to `1`. -/
private theorem unitSphere_zero_sq (y : ↥(unitSphere 0)) : y.1 0 ^ 2 = 1 := by
  have h : ∑ i : Fin 1, (y.1 i) ^ 2 = 1 := y.2
  rw [Fin.sum_univ_one] at h
  exact h

/-- Engelking 7.1.19b. Cited from Section 7.3: every point `x` of Euclidean `(n+1)`-space and every
neighbourhood `V` of `x` admit a neighbourhood `U` of `x` inside `V` whose frontier is homeomorphic to
the unit `n`-sphere `S^n`. The book states this here and gives its proof in Section 7.3. -/
def Cited.euclidean_nbhd_frontier_sphere : Prop :=
  ∀ (n : ℕ) (x : Fin (n + 1) → ℝ) (V : Set (Fin (n + 1) → ℝ)), IsNbhd x V →
    ∃ U : Set (Fin (n + 1) → ℝ), IsNbhd x U ∧ U ⊆ V ∧
      Homeomorphic ↥(frontier U) ↥(unitSphere n)

/-- Engelking 7.1.19b. Cited from Section 7.3: every point `x` of the unit `(n+1)`-sphere and every
neighbourhood `V` of `x` in the sphere admit a neighbourhood `U` of `x` inside `V` whose frontier is
homeomorphic to the unit `n`-sphere `S^n`. The book states this here and gives its proof in Section 7.3. -/
def Cited.unitSphere_nbhd_frontier_sphere : Prop :=
  ∀ (n : ℕ) (x : ↥(unitSphere (n + 1))) (V : Set ↥(unitSphere (n + 1))), IsNbhd x V →
    ∃ U : Set ↥(unitSphere (n + 1)), IsNbhd x U ∧ U ⊆ V ∧
      Homeomorphic ↥(frontier U) ↥(unitSphere n)

/-- Engelking 7.1.19b (deferred equality, cited from Section 7.3). The small inductive dimension of
Euclidean `n`-space is exactly `n`. -/
def Cited.ind_euclidean_eq : Prop :=
  ∀ n : ℕ, ind (Fin n → ℝ) = ((n : ℤ) : WithTop ℤ)

/-- Engelking 7.1.19b (deferred equality, cited from Section 7.3). The large inductive dimension of
Euclidean `n`-space is exactly `n`. -/
def Cited.Ind_euclidean_eq : Prop :=
  ∀ n : ℕ, Ind (Fin n → ℝ) = ((n : ℤ) : WithTop ℤ)

/-- Engelking 7.1.19b (deferred equality, cited from Section 7.3). The covering dimension of
Euclidean `n`-space is exactly `n`. -/
def Cited.dim_euclidean_eq : Prop :=
  ∀ n : ℕ, dim (Fin n → ℝ) = ((n : ℤ) : WithTop ℤ)

/-- Engelking 7.1.19b (deferred equality, cited from Section 7.3). The small inductive dimension of the
unit `n`-sphere is exactly `n`. -/
def Cited.ind_unitSphere_eq : Prop :=
  ∀ n : ℕ, ind ↥(unitSphere n) = ((n : ℤ) : WithTop ℤ)

/-- Engelking 7.1.19b (deferred equality, cited from Section 7.3). The large inductive dimension of the
unit `n`-sphere is exactly `n`. -/
def Cited.Ind_unitSphere_eq : Prop :=
  ∀ n : ℕ, Ind ↥(unitSphere n) = ((n : ℤ) : WithTop ℤ)

/-- Engelking 7.1.19b (deferred equality, cited from Section 7.3). The covering dimension of the unit
`n`-sphere is exactly `n`. -/
def Cited.dim_unitSphere_eq : Prop :=
  ∀ n : ℕ, dim ↥(unitSphere n) = ((n : ℤ) : WithTop ℤ)

/-- Engelking 7.1.19b (deferred equality, cited from Section 7.3). The small inductive dimension of the unit
`n`-cube is exactly `n`. -/
def Cited.ind_unitCube_eq : Prop :=
  ∀ n : ℕ, ind (Fin n → unitInterval) = ((n : ℤ) : WithTop ℤ)

/-- Engelking 7.1.19b (deferred equality, cited from Section 7.3). The large inductive dimension of the unit
`n`-cube is exactly `n`. -/
def Cited.Ind_unitCube_eq : Prop :=
  ∀ n : ℕ, Ind (Fin n → unitInterval) = ((n : ℤ) : WithTop ℤ)

/-- Engelking 7.1.19b (deferred equality, cited from Section 7.3). The covering dimension of the unit
`n`-cube is exactly `n`. -/
def Cited.dim_unitCube_eq : Prop :=
  ∀ n : ℕ, dim (Fin n → unitInterval) = ((n : ℤ) : WithTop ℤ)

/-- Engelking 7.1.19b. The case `n = 0` of the boundary claim for Euclidean space: `ℝ⁰` is a point, every
neighbourhood `V` of it is the whole space, and `U = ℝ⁰` has empty frontier, the book's `S^{-1} = ∅`. -/
theorem euclidean_zero_exists_nbhd_frontier_empty (x : Fin 0 → ℝ) (V : Set (Fin 0 → ℝ)) (hV : IsNbhd x V) :
    ∃ U : Set (Fin 0 → ℝ), IsNbhd x U ∧ U ⊆ V ∧ frontier U = ∅ := by
  refine ⟨Set.univ, ⟨isOpen_univ, Set.mem_univ x⟩, ?_, frontier_univ⟩
  intro y _
  have : y = x := Subsingleton.elim y x
  rw [this]
  exact hV.2

/-- Engelking 7.1.19b. The case `n = 0` of the boundary claim for spheres: the `0`-sphere `S⁰` is two points,
every point has a neighbourhood `U` that is also closed, so its frontier is empty, the book's `S^{-1} = ∅`. -/
theorem unitSphere_zero_exists_nbhd_frontier_empty (x : ↥(unitSphere 0)) (V : Set ↥(unitSphere 0))
    (hV : IsNbhd x V) :
    ∃ U : Set ↥(unitSphere 0), IsNbhd x U ∧ U ⊆ V ∧ frontier U = ∅ := by
  -- The sign of the single coordinate separates the two points: `y₀ x₀ > 0` iff `y = x`.
  set g : ↥(unitSphere 0) → ℝ := fun y => y.1 0 * x.1 0 with hg
  have hgc : Continuous g := by
    rw [hg]
    exact ((continuous_apply 0).comp continuous_subtype_val).mul continuous_const
  have hset : ({x} : Set ↥(unitSphere 0)) = g ⁻¹' Set.Ioi 0 := by
    ext y
    simp only [Set.mem_singleton_iff, Set.mem_preimage, Set.mem_Ioi, hg]
    constructor
    · intro h
      rw [h]
      have hx := unitSphere_zero_sq x
      nlinarith [hx]
    · intro hpos
      have hy := unitSphere_zero_sq y
      have hx := unitSphere_zero_sq x
      apply Subtype.ext
      funext i
      fin_cases i
      show y.1 0 = x.1 0
      have h1 : (y.1 0 - x.1 0) * (y.1 0 + x.1 0) = 0 := by nlinarith
      rcases mul_eq_zero.1 h1 with h | h
      · linarith
      · exfalso
        have : y.1 0 = -x.1 0 := by linarith
        rw [this] at hpos
        nlinarith [sq_nonneg (x.1 0)]
  have hopen : IsOpen ({x} : Set ↥(unitSphere 0)) := by
    rw [hset]
    exact isOpen_Ioi.preimage hgc
  have hclosed : IsClosed ({x} : Set ↥(unitSphere 0)) := isClosed_singleton
  refine ⟨{x}, ⟨hopen, Set.mem_singleton x⟩, ?_, ?_⟩
  · rw [Set.singleton_subset_iff]
    exact hV.2
  · rw [hopen.frontier_eq, hclosed.closure_eq, Set.sdiff_self]

/-- Engelking 7.1.19b. The small inductive dimension of the unit `n`-sphere is at most `n`, by induction on `n`,
using the boundary claim for spheres (`Cited.unitSphere_nbhd_frontier_sphere`) and that the boundaries are
spheres of one lower dimension. -/
theorem ind_unitSphere_le (n : ℕ) (hS : Cited.unitSphere_nbhd_frontier_sphere) :
    ind ↥(unitSphere n) ≤ ((n : ℤ) : WithTop ℤ) := by
  -- Induction showing the level `IndLEShift (n + 1)` for the sphere `S^n`.
  have key : ∀ m : ℕ, IndLEShift (m + 1) ↥(unitSphere m) := by
    intro m
    induction m with
    | zero =>
      intro x V hV
      obtain ⟨U, hU, hUV, hfr⟩ := unitSphere_zero_exists_nbhd_frontier_empty x V hV
      exact ⟨U, hU, hUV, indLEShift_zero_of_frontier_empty hfr⟩
    | succ m ih =>
      intro x V hV
      obtain ⟨U, hU, hUV, hhom⟩ := hS m x V hV
      obtain ⟨e⟩ := homeomorphic_iff_nonempty.1 hhom
      exact ⟨U, hU, hUV, indLEShift_of_homeo_19b (m + 1) _ _ e.symm ih⟩
  exact (ind_le_iff _ n).2 (key n)

/-- Engelking 7.1.19b. The small inductive dimension of Euclidean `n`-space is at most `n`, by induction on `n`,
using the boundary claim for Euclidean space (`Cited.euclidean_nbhd_frontier_sphere`) and the bound for spheres
(`ind_unitSphere_le`). -/
theorem ind_euclidean_le (n : ℕ) (hE : Cited.euclidean_nbhd_frontier_sphere)
    (hS : Cited.unitSphere_nbhd_frontier_sphere) :
    ind (Fin n → ℝ) ≤ ((n : ℤ) : WithTop ℤ) := by
  rw [ind_le_iff]
  cases n with
  | zero =>
    intro x V hV
    obtain ⟨U, hU, hUV, hfr⟩ := euclidean_zero_exists_nbhd_frontier_empty x V hV
    exact ⟨U, hU, hUV, indLEShift_zero_of_frontier_empty hfr⟩
  | succ m =>
    intro x V hV
    obtain ⟨U, hU, hUV, hhom⟩ := hE m x V hV
    obtain ⟨e⟩ := homeomorphic_iff_nonempty.1 hhom
    have hS' : IndLEShift (m + 1) ↥(unitSphere m) := (ind_le_iff _ m).1 (ind_unitSphere_le m hS)
    exact ⟨U, hU, hUV, indLEShift_of_homeo_19b (m + 1) _ _ e.symm hS'⟩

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

/-- Helper for 7.1.19b: the Euclidean boundary claim, with the open ball replaced by the sublevel set of
the squared distance (the topology of `Fin n → ℝ` is that of the sup norm, so balls are handled by hand). -/
private theorem euclidean_claim_19b : Cited.euclidean_nbhd_frontier_sphere := by
  intro n x V hV
  obtain ⟨hVo, hxV⟩ := hV
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hVo x hxV
  set r : ℝ := δ / 2 with hr
  have hr0 : 0 < r := by rw [hr]; positivity
  set g : (Fin (n + 1) → ℝ) → ℝ := fun y => ∑ i, (y i - x i) ^ 2 with hg
  have hgc : Continuous g := by
    rw [hg]
    fun_prop
  set U : Set (Fin (n + 1) → ℝ) := {z | -r ^ 2 < -g z} with hU
  have hUo : IsOpen U := isOpen_lt continuous_const hgc.neg
  have hxU : x ∈ U := by
    show -r ^ 2 < -g x
    have : g x = 0 := by simp [hg]
    rw [this]
    nlinarith
  have hUV : U ⊆ V := by
    intro y hy
    have hy' : g y < r ^ 2 := by
      have : -r ^ 2 < -g y := hy
      linarith
    apply hball
    rw [Metric.mem_ball, dist_pi_lt_iff (by linarith)]
    intro i
    rw [Real.dist_eq]
    have hi : (y i - x i) ^ 2 ≤ g y :=
      Finset.single_le_sum (f := fun i => (y i - x i) ^ 2) (fun j _ => sq_nonneg _) (Finset.mem_univ i)
    have habs : |y i - x i| < r := abs_lt_of_sq_lt_sq (by linarith) hr0.le
    linarith
  have hfr : frontier U = {z | -g z = -r ^ 2} := by
    have := frontier_gt_eq_19b (f := fun z => -g z) hgc.neg (-r ^ 2) (by
      intro y hy
      have hy' : g y = r ^ 2 := by
        have : -g y = -r ^ 2 := hy
        linarith
      let γ : ℝ → (Fin (n + 1) → ℝ) := fun t i => x i + t * (y i - x i)
      have hγc : Continuous γ := by
        simp only [γ]
        fun_prop
      have hγ1 : γ 1 = y := by
        funext i
        simp [γ]
      have htend : Filter.Tendsto γ (nhdsWithin 1 (Set.Iio 1)) (nhds y) := by
        rw [← hγ1]
        exact (hγc.tendsto 1).mono_left nhdsWithin_le_nhds
      refine mem_closure_of_tendsto htend ?_
      filter_upwards [Ioo_mem_nhdsLT (zero_lt_one' ℝ)] with t ht
      have hgt : g (γ t) = t ^ 2 * g y := by
        have key : ∀ i, (γ t i - x i) ^ 2 = t ^ 2 * (y i - x i) ^ 2 := fun i => by
          simp only [γ]; ring
        simp only [hg, key, ← Finset.mul_sum]
      show -r ^ 2 < -g (γ t)
      rw [hgt, hy']
      have h1 : t ^ 2 < 1 := by nlinarith [ht.1, ht.2]
      nlinarith [mul_pos (pow_pos hr0 2) (sub_pos.2 h1)])
    rw [hU]
    exact this
  refine ⟨U, ⟨hUo, hxU⟩, hUV, ?_⟩
  rw [hfr]
  have hr' : r ≠ 0 := hr0.ne'
  have memInv : ∀ v : ↥(unitSphere n), (fun i => x i + r * v.1 i) ∈ {z : Fin (n + 1) → ℝ | -g z = -r ^ 2} := by
    intro v
    have hv : ∑ i, v.1 i ^ 2 = 1 := v.2
    show -g (fun i => x i + r * v.1 i) = -r ^ 2
    have : g (fun i => x i + r * v.1 i) = r ^ 2 * ∑ i, v.1 i ^ 2 := by
      simp only [hg, add_sub_cancel_left, mul_pow, ← Finset.mul_sum]
    rw [this, hv]
    ring
  have memTo : ∀ p : ↥{z : Fin (n + 1) → ℝ | -g z = -r ^ 2}, (fun i => (p.1 i - x i) / r) ∈ unitSphere n := by
    intro p
    have hp : -g p.1 = -r ^ 2 := p.2
    show ∑ i, ((p.1 i - x i) / r) ^ 2 = 1
    have hp2 : ∑ i, (p.1 i - x i) ^ 2 = r ^ 2 := by
      have : g p.1 = ∑ i, (p.1 i - x i) ^ 2 := rfl
      linarith
    simp only [div_pow, ← Finset.sum_div, hp2]
    exact div_self (pow_ne_zero 2 hr')
  have hc1 : Continuous fun p : ↥{z : Fin (n + 1) → ℝ | -g z = -r ^ 2} =>
      (fun i => (p.1 i - x i) / r : Fin (n + 1) → ℝ) := by
    refine continuous_pi fun i => ?_
    have hpi : Continuous fun p : ↥{z : Fin (n + 1) → ℝ | -g z = -r ^ 2} => p.1 i :=
      (continuous_apply i).comp continuous_subtype_val
    exact (hpi.sub continuous_const).div_const r
  have hc2 : Continuous fun v : ↥(unitSphere n) => (fun i => x i + r * v.1 i : Fin (n + 1) → ℝ) := by
    refine continuous_pi fun i => ?_
    exact continuous_const.add (continuous_const.mul ((continuous_apply i).comp continuous_subtype_val))
  exact homeomorphic_iff_nonempty.2 ⟨{
    toFun := fun p => ⟨fun i => (p.1 i - x i) / r, memTo p⟩
    invFun := fun v => ⟨fun i => x i + r * v.1 i, memInv v⟩
    left_inv := fun p => by
      apply Subtype.ext
      funext i
      show x i + r * ((p.1 i - x i) / r) = p.1 i
      field_simp
      ring
    right_inv := fun v => by
      apply Subtype.ext
      funext i
      show ((x i + r * v.1 i) - x i) / r = v.1 i
      field_simp
      ring
    continuous_toFun := Continuous.subtype_mk hc1 memTo
    continuous_invFun := Continuous.subtype_mk hc2 memInv }⟩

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
private theorem unitSphere_claim_19b : Cited.unitSphere_nbhd_frontier_sphere := by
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

/-- Engelking 7.1.19b. The small inductive dimension of the unit `n`-cube is at most `n`, by an easy induction
on `n` (the book's "by an easy induction", not spelled out there). -/
theorem ind_unitCube_le (n : ℕ) :
    ind (Fin n → unitInterval) ≤ ((n : ℤ) : WithTop ℤ) := by
  have hE : Cited.euclidean_nbhd_frontier_sphere := euclidean_claim_19b
  have hS : Cited.unitSphere_nbhd_frontier_sphere := unitSphere_claim_19b
  let f : (Fin n → unitInterval) → (Fin n → ℝ) := fun y i => (y i : ℝ)
  have hf : Topology.IsEmbedding f := Topology.IsEmbedding.piMap (fun _ => Topology.IsEmbedding.subtypeVal)
  have hhom : Homeomorphic (Fin n → unitInterval) ↥(Set.range f) :=
    homeomorphic_iff_nonempty.2 ⟨hf.toHomeomorph⟩
  have hreg : IsRegularSpace (Fin n → unitInterval) := isRegularSpace_iff_t3Space.2 inferInstance
  have h1 : ind (Fin n → unitInterval) = ind ↥(Set.range f) := ind_eq_of_homeomorphic hreg hhom
  have h2 : ind ↥(Set.range f) ≤ ind (Fin n → ℝ) :=
    ind_subspace_le_ind (isRegularSpace_iff_t3Space.2 inferInstance) (Set.range f)
  have h3 : ind (Fin n → ℝ) ≤ ((n : ℤ) : WithTop ℤ) := ind_euclidean_le n hE hS
  rw [h1]
  exact h2.trans h3

end Engelking
