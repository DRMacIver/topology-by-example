/-
Copyright (c) 2026 Kaarel Kurik, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Kaarel Kurik, David R. MacIver
-/
module

public import MLC.HybridCharts.Slices

@[expose] public section

/-! # HybridCharts, Paths

Original formalization by Claude (Anthropic's AI model) for Kaarel Kurik.
Adapted by Codex (OpenAI's AI model) under the direction of David R. MacIver.
See the ComplexDynamics port notes for sources and changes.
-/

namespace MLC
namespace HC

section
open Set Filter Topology Metric Asymptotics Polynomial

/-! ## The normalized return -/

/-- `A(c) = ½ (f_c^p)''(0) = 2^{p-1} z_1 ⋯ z_{p-1}`. -/
noncomputable def A (p : ℕ) (c : ℂ) : ℂ := 2 ^ (p - 1) * ∏ j ∈ Finset.Ico 1 p, (f c)^[j] 0

/-- `R_c(Z) = A f_c^p(Z / A)`, [Jas26a, Section 8]. -/
noncomputable def Ret (p : ℕ) (c : ℂ) : ℂ → ℂ := sc (A p c)⁻¹ ((f c)^[p])

lemma Ret_apply (p : ℕ) (c z : ℂ) : Ret p c z = A p c * (f c)^[p] (z / A p c) := by
  rw [Ret, sc, inv_inv, div_eq_inv_mul]

lemma Ret_zero (p : ℕ) (c : ℂ) : Ret p c 0 = (Bpoly p).eval c := by
  rw [Ret_apply, zero_div, Bpoly, eval_mul, eval_mul, eval_C, eval_prod, eval_Zpoly]
  simp only [eval_Zpoly, A]

lemma continuous_A (p : ℕ) : Continuous (A p) :=
  continuous_const.mul (continuous_finsetProd _ fun j _ => continuous_orbit j)

lemma continuous_iter (n : ℕ) : Continuous fun q : ℂ × ℂ => (f q.1)^[n] q.2 := (contDiff_iterate n).continuous

lemma A_diff (p : ℕ) : Differentiable ℂ (A p) := by
  have h : A p = fun c => (Polynomial.C (2 ^ (p - 1)) * ∏ j ∈ Finset.Ico 1 p, Zpoly j).eval c := by
    funext c; simp [A, eval_prod, eval_Zpoly]
  rw [h]; exact Polynomial.differentiable _

lemma iter_expand {n : ℕ} (hn : 1 ≤ n) (c : ℂ) :
    (fun z => (f c)^[n] z - (f c)^[n] 0 - A n c * z ^ 2) =O[𝓝 0] fun z : ℂ => z ^ 3 := by
  induction n, hn using Nat.le_induction with
  | base => exact (isBigO_zero _ _).congr_left fun z => by simp [A, f]
  | succ n hn ih =>
    have hA : A (n + 1) c = 2 * (f c)^[n] 0 * A n c := by
      rw [A, A, Finset.prod_Ico_succ_top hn, Nat.add_sub_cancel]
      obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
      rw [Nat.add_sub_cancel]; ring
    set E := fun z => (f c)^[n] z - (f c)^[n] 0 - A n c * z ^ 2 with hE
    have hbd : ∀ {g : ℂ → ℂ}, ContinuousAt g 0 → (fun z => g z) =O[𝓝 0] fun _ => (1 : ℂ) := fun hg =>
      hg.tendsto.isBigO_one ℂ
    have hc : Continuous ((f c)^[n]) := (continuous_iter n).comp (Continuous.prodMk_right c)
    have h1 : (fun z => E z * ((f c)^[n] z + (f c)^[n] 0 + A n c * z ^ 2)) =O[𝓝 0] fun z : ℂ => z ^ 3 := by
      simpa using ih.mul (hbd (g := fun z => (f c)^[n] z + (f c)^[n] 0 + A n c * z ^ 2)
        (by fun_prop))
    have h2 : (fun z : ℂ => z ^ 3 * (A n c ^ 2 * z)) =O[𝓝 0] fun z : ℂ => z ^ 3 := by
      simpa using (isBigO_refl (fun z : ℂ => z ^ 3) (𝓝 0)).mul (hbd (g := fun z => A n c ^ 2 * z) (by fun_prop))
    refine (h1.add h2).congr_left fun z => ?_
    simp only [Function.iterate_succ_apply', hA, hE]
    simp only [f]; ring

lemma nrm_Ret {p : ℕ} (hp : 1 ≤ p) {c : ℂ} (hA : A p c ≠ 0) : Nrm (Ret p c) := by
  have h1 : Tendsto (fun z : ℂ => z / A p c) (𝓝 0) (𝓝 0) := by
    simpa using (continuous_id.div_const (A p c)).tendsto 0
  have h2 := ((iter_expand hp c).comp_tendsto h1).const_mul_left (A p c)
  have h3 : (fun z : ℂ => (z / A p c) ^ 3) =O[𝓝 0] fun z : ℂ => z ^ 3 :=
    ((isBigO_refl (fun z : ℂ => z ^ 3) (𝓝 0)).const_mul_left ((A p c)⁻¹ ^ 3)).congr_left fun z => by ring
  refine (h2.trans h3).congr_left fun z => ?_
  simp only [Function.comp_apply, Ret_apply, zero_div]
  field_simp

/-- `f_c^p(z)` as a polynomial in `z` with coefficients polynomials in `c`. -/
noncomputable def FF : ℕ → ℂ[X][X]
  | 0 => X
  | n + 1 => FF n ^ 2 + C X

lemma eval_FF (n : ℕ) (c z : ℂ) : ((FF n).map (evalRingHom c)).eval z = (f c)^[n] z := by
  induction n with
  | zero => simp [FF]
  | succ n ih => rw [Function.iterate_succ_apply']; simp [FF, f, ih]

/-- The `k`-th Taylor coefficient of `R_c`. -/
noncomputable def rc (p k : ℕ) (c : ℂ) : ℂ := A p c * (((FF p).coeff k).eval c * (A p c)⁻¹ ^ k)

lemma rc_diff (p k : ℕ) {c : ℂ} (hA : A p c ≠ 0) : DifferentiableAt ℂ (rc p k) c :=
  ((A_diff p) c).mul ((((FF p).coeff k).differentiable c).mul ((((A_diff p) c).inv hA).pow k))

/-- `R_c` as a polynomial. -/
noncomputable def RP (p : ℕ) (c : ℂ) : ℂ[X] := ∑ k ∈ Finset.range ((FF p).natDegree + 3), Polynomial.monomial k (rc p k c)

lemma eval_RP (p : ℕ) (c z : ℂ) : (RP p c).eval z = Ret p c z := by
  have h := eval_FF p c (z / A p c)
  rw [eval_eq_sum_range' (n := (FF p).natDegree + 3) ((natDegree_map_le).trans_lt (by omega))] at h
  rw [Ret_apply, ← h, Finset.mul_sum, RP, eval_finsetSum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [eval_monomial, coeff_map, rc, coe_evalRingHom, div_eq_mul_inv, mul_pow]; ring

lemma coeff_RP (p k : ℕ) (c : ℂ) : (RP p c).coeff k = rc p k c := by
  rw [RP, finsetSum_coeff]
  simp only [coeff_monomial, Finsupp.single_apply]
  rw [Finset.sum_ite_eq' (Finset.range _) k]
  split_ifs with h
  · rfl
  · rw [rc, coeff_eq_zero_of_natDegree_lt (by simp at h; omega)]; simp

lemma rc_one_two {p : ℕ} (hp : 1 ≤ p) {c : ℂ} (hA : A p c ≠ 0) : rc p 1 c = 0 ∧ rc p 2 c = 1 := by
  have h1 := (nrm_Ret hp hA).sub (poly_O (P := RP p c))
  have h2 : (fun t : ℂ => rc p 1 c * t + (rc p 2 c - 1) * t ^ 2) =O[𝓝 0] fun t : ℂ => t ^ 3 := by
    refine h1.congr_left fun z => ?_
    simp only [eval_RP, coeff_RP]; ring
  obtain ⟨h3, h4⟩ := pow_O_aux h2
  exact ⟨h3, sub_eq_zero.1 h4⟩

/-- `z^k` in the slice. -/
noncomputable def mono (U : Set ℂ) (k : ℕ) : Tan U :=
  open Classical in if h : ∃ h : Tan U, ∀ z : closure U, h.1 z = (z : ℂ) ^ k then h.choose else 0

lemma mono_apply {U : Set ℂ} (hb : Bornology.IsBounded U) {k : ℕ} (hk : k = 0 ∨ 3 ≤ k) (z : closure U) :
    (mono U k).1 z = (z : ℂ) ^ k := by
  have h : ∃ h : Tan U, ∀ z : closure U, h.1 z = (z : ℂ) ^ k := by
    refine exists_tan hb (F := fun z => z ^ k) (differentiable_pow k).diffContOnCl ?_
    rcases hk with rfl | hk
    · simpa using isBigO_zero _ _
    · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hk
      have : (fun z : ℂ => z ^ 3 * z ^ m) =O[𝓝 0] fun z : ℂ => z ^ 3 := by
        simpa using (isBigO_refl (fun z : ℂ => z ^ 3) (𝓝 0)).mul
          (((continuous_pow m).tendsto (0 : ℂ)).isBigO_one ℂ)
      refine this.congr_left fun z => ?_
      simp [pow_add]
  rw [mono, dite_eq_left h]
  exact h.choose_spec z

/-- The return `R_c` as a point of the slice `B(U)`. -/
noncomputable def hR (p : ℕ) (U : Set ℂ) (c : ℂ) : Tan U :=
  ∑ k ∈ Finset.range ((FF p).natDegree + 3), if k = 1 ∨ k = 2 then 0 else rc p k c • mono U k

lemma hR_diff (p : ℕ) (U : Set ℂ) {c : ℂ} (hA : A p c ≠ 0) : DifferentiableAt ℂ (hR p U) c := by
  refine DifferentiableAt.fun_sum fun k _ => ?_
  split_ifs
  · exact differentiableAt_const _
  · exact (rc_diff p k hA).smul_const _

lemma fn_hR {p : ℕ} (hp : 1 ≤ p) {U : Set ℂ} (hb : Bornology.IsBounded U) {c : ℂ} (hA : A p c ≠ 0) {z : ℂ}
    (hz : z ∈ closure U) : fn (hR p U c) z = Ret p c z := by
  obtain ⟨h1, h2⟩ := rc_one_two hp hA
  have h3 : (hR p U c).1 ⟨z, hz⟩ = ∑ k ∈ Finset.range ((FF p).natDegree + 3), if k = 1 ∨ k = 2 then 0 else rc p k c * z ^ k := by
    rw [hR]
    simp only [AddSubmonoidClass.coe_finsetSum, sum_apply]
    refine Finset.sum_congr rfl fun k _ => ?_
    split_ifs with hk
    · rfl
    · have h4 : k = 0 ∨ 3 ≤ k := by omega
      change rc p k c * (mono U k).1 ⟨z, hz⟩ = _
      rw [mono_apply hb h4]
  have h5 : z ^ 2 = ∑ k ∈ Finset.range ((FF p).natDegree + 3), if k = 2 then z ^ 2 else 0 := by
    rw [Finset.sum_ite_eq' (Finset.range _) 2 fun _ => z ^ 2, ite_eq_left (by simp)]
  rw [fn_of _ hz, h3, ← eval_RP, RP, eval_finsetSum, h5, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [eval_monomial]
  rcases eq_or_ne k 1 with rfl | hk1
  · simp [h1]
  rcases eq_or_ne k 2 with rfl | hk2
  · simp [h2]
  · simp [hk1, hk2]

/-! ## Admissible pairs and path classes -/

/-- An admissible pair for `c` ([Jas26a, Section 7.3]). -/
structure Adm (p : ℕ) (c : ℂ) (E V : Set ℂ) : Prop where
  ql : QL ((f c)^[p]) E V
  sub : V ⊆ ball 0 8
  zp : (f c)^[p] 0 ∈ E
  disj : ∀ i ∈ Finset.Ico 1 p, ∀ j ∈ Finset.Ico 1 p, i ≠ j → Disjoint ((f c)^[i] '' E) ((f c)^[j] '' E)
  disjV : ∀ i ∈ Finset.Ico 1 p, Disjoint ((f c)^[i] '' E) V
  im : ∀ i ∈ Finset.Ico 1 p, (f c)^[i] '' E ⊆ ball 0 8

/-- `X_p`, [Jas26a, Section 7.1]: `z_0, …, z_{p-1}` are pairwise distinct and `z_p ≠ z_i` for `1 ≤ i < p`. -/
def Xp (p : ℕ) : Set ℂ :=
  {c | (∀ i ∈ Finset.range p, ∀ j ∈ Finset.range p, i ≠ j → (f c)^[i] 0 ≠ (f c)^[j] 0) ∧
    ∀ i ∈ Finset.Ico 1 p, (f c)^[p] 0 ≠ (f c)^[i] 0}

/-- Pairs of a parameter `c ∈ X_p` and a path from `0` to `z_p` in `Y_c = ℂ ∖ {z_1, …, z_{p-1}}`. The covering `𝒞_p` of
[Jas26a, Section 7.1] is the quotient of this space by homotopy; two points of it lie in one component exactly when
representatives are joined by a path in `Cp p` ("a path in `𝒞_p` is represented by a path `c_s` in `X_p` and paths `γ_s` in
`Y_{c_s}` from `0` to `z_p(c_s)`, continuous in `s`"). -/
def Cp (p : ℕ) : Set (ℂ × C(unitInterval, ℂ)) :=
  {q | q.1 ∈ Xp p ∧ q.2 0 = 0 ∧ q.2 1 = (f q.1)^[p] 0 ∧ ∀ i ∈ Finset.Ico 1 p, ∀ t, q.2 t ≠ (f q.1)^[i] 0}

/-- The class of paths from `0` to `z_p` in `V` lies in the component of `𝒞_p` that contains the constant class at `a`. -/
def Linked (p : ℕ) (c : ℂ) (V : Set ℂ) (a : ℂ) : Prop :=
  ∃ γ : C(unitInterval, ℂ), (∀ t, γ t ∈ V) ∧ γ 0 = 0 ∧ γ 1 = (f c)^[p] 0 ∧
    JoinedIn (Cp p) (c, γ) (a, ContinuousMap.const _ 0)

lemma Adm.mark {p : ℕ} {c : ℂ} {E V : Set ℂ} (h : Adm p c E V) {i : ℕ} (hi : i ∈ Finset.Ico 1 p) :
    (f c)^[i] 0 ∉ V := fun hV =>
  disjoint_left.1 (h.disjV i hi) (mem_image_of_mem _ h.ql.zero_mem) hV

lemma Adm.mem_Xp {p : ℕ} {c : ℂ} {E V : Set ℂ} (h : Adm p c E V) : c ∈ Xp p := by
  have h0 := h.ql.zero_mem
  refine ⟨fun i hi j hj hij he => ?_, fun i hi he => h.mark hi (he ▸ h.ql.subset h.zp)⟩
  rw [Finset.mem_range] at hi hj
  rcases Nat.eq_zero_or_pos i with rfl | hi0
  · exact h.mark (i := j) (Finset.mem_Ico.2 ⟨by omega, hj⟩) (he ▸ h.ql.subset h0)
  · rcases Nat.eq_zero_or_pos j with rfl | hj0
    · exact h.mark (i := i) (Finset.mem_Ico.2 ⟨hi0, hi⟩) (he ▸ h.ql.subset h0)
    · exact disjoint_left.1 (h.disj i (Finset.mem_Ico.2 ⟨hi0, hi⟩) j (Finset.mem_Ico.2 ⟨hj0, hj⟩) hij)
        (mem_image_of_mem _ h0) (he ▸ mem_image_of_mem _ h0)

lemma joined_of {p : ℕ} (F : unitInterval × unitInterval → ℂ) (hF : Continuous F) (cs : unitInterval → ℂ)
    (hcs : Continuous cs) (h : ∀ s, (cs s, (⟨fun t => F (s, t), by fun_prop⟩ : C(unitInterval, ℂ))) ∈ Cp p)
    {γ₀ γ₁ : C(unitInterval, ℂ)} {c₀ c₁ : ℂ} (h0 : cs 0 = c₀) (h1 : cs 1 = c₁) (h0' : ∀ t, F (0, t) = γ₀ t)
    (h1' : ∀ t, F (1, t) = γ₁ t) : JoinedIn (Cp p) (c₀, γ₀) (c₁, γ₁) := by
  let P : unitInterval → ℂ × C(unitInterval, ℂ) := fun s => (cs s, ⟨fun t => F (s, t), by fun_prop⟩)
  have hP : Continuous P := hcs.prodMk (ContinuousMap.curry ⟨F, hF⟩).continuous
  exact ⟨⟨⟨P, hP⟩, Prod.ext h0 (ContinuousMap.ext h0'), Prod.ext h1 (ContinuousMap.ext h1')⟩, h⟩

/-- In a disk that misses the marked points all paths from `0` to `z_p` have one class. -/
lemma link_disk {p : ℕ} {c b : ℂ} {V : Set ℂ} {φ : ℂ → ℂ} (hφ : Unif φ V b) (hc : c ∈ Xp p)
    (hV : ∀ i ∈ Finset.Ico 1 p, (f c)^[i] 0 ∉ V) {γ γ' : C(unitInterval, ℂ)} (hγ : ∀ t, γ t ∈ V) (hγ' : ∀ t, γ' t ∈ V)
    (h0 : γ 0 = 0) (h1 : γ 1 = (f c)^[p] 0) (h0' : γ' 0 = 0) (h1' : γ' 1 = (f c)^[p] 0) :
    JoinedIn (Cp p) (c, γ) (c, γ') := by
  obtain ⟨χ, hχ, hm, hl, hr⟩ := hφ.exists_inv
  have hg : ∀ {δ : C(unitInterval, ℂ)}, (∀ t, δ t ∈ V) → Continuous fun t => χ (δ t) := fun hδ =>
    hχ.continuousOn.comp_continuous (map_continuous _) hδ
  let L : unitInterval × unitInterval → ℂ := fun q => (1 - (q.1 : ℝ)) • χ (γ q.2) + (q.1 : ℝ) • χ (γ' q.2)
  have hLm : ∀ q, L q ∈ ball (0 : ℂ) 1 := fun q => convex_ball (0 : ℂ) 1 (hm (hγ _)) (hm (hγ' _))
    (sub_nonneg.2 q.1.2.2) q.1.2.1 (by ring)
  have hLc : Continuous L :=
    ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).smul ((hg hγ).comp continuous_snd)).add
      ((continuous_subtypeVal.comp continuous_fst).smul ((hg hγ').comp continuous_snd))
  have hFc : Continuous fun q => φ (L q) := hφ.diff.continuousOn.comp_continuous hLc hLm
  have hFV : ∀ q, φ (L q) ∈ V := fun q => by rw [← hφ.image]; exact mem_image_of_mem _ (hLm q)
  refine joined_of (fun q => φ (L q)) hFc (fun _ => c) continuous_const (fun s => ⟨hc, ?_, ?_, fun i hi t he => ?_⟩) rfl rfl
    (fun t => ?_) (fun t => ?_)
  · have e : L (s, 0) = χ 0 := by simp only [L, h0, h0', ← add_smul]; simp
    simp only [ContinuousMap.coe_mk, e]; exact hr _ (h0 ▸ hγ 0)
  · have e : L (s, 1) = χ ((f c)^[p] 0) := by simp only [L, h1, h1', ← add_smul]; simp
    simp only [ContinuousMap.coe_mk, e]; exact hr _ (h1 ▸ hγ 1)
  · exact hV i hi (he ▸ hFV (s, t))
  · simp only [L]; simp [hr _ (hγ t)]
  · simp only [L]; simp [hr _ (hγ' t)]

/-- The path `γ` with its end point moved to `z_p(c)`. -/
noncomputable def mv (p : ℕ) (c₀ : ℂ) (γ : C(unitInterval, ℂ)) (c : ℂ) (t : unitInterval) : ℂ :=
  γ t + (t : ℝ) * ((f c)^[p] 0 - (f c₀)^[p] 0)

lemma mv_cont (p : ℕ) (c₀ : ℂ) (γ : C(unitInterval, ℂ)) : Continuous fun q : ℂ × unitInterval => mv p c₀ γ q.1 q.2 := by
  have h := (continuous_orbit p).comp (continuous_fst (X := ℂ) (Y := unitInterval))
  have h2 : Continuous fun q : ℂ × unitInterval => ((q.2 : ℝ) : ℂ) :=
    Complex.continuous_ofReal.comp (continuous_subtypeVal.comp continuous_snd)
  exact ((map_continuous γ).comp continuous_snd).add (h2.mul (h.sub continuous_const))

noncomputable def mvC (p : ℕ) (c₀ : ℂ) (γ : C(unitInterval, ℂ)) (c : ℂ) : C(unitInterval, ℂ) :=
  ⟨fun t => mv p c₀ γ c t, (map_continuous γ).add
    ((Complex.continuous_ofReal.comp continuous_subtypeVal).mul continuous_const)⟩

lemma eventually_forall_I {P : ℂ → unitInterval → Prop} {c₀ : ℂ} (hP : IsOpen {q : ℂ × unitInterval | P q.1 q.2})
    (h : ∀ t, P c₀ t) : ∀ᶠ c in 𝓝 c₀, ∀ t, P c t := by
  have := isCompact_univ (X := unitInterval).eventually_forall_of_forall_eventually (x₀ := c₀) (P := P)
    fun t _ => hP.mem_nhds (h t)
  exact this.mono fun c hc t => hc t (mem_univ t)

/-- `X_p` is open. -/
lemma isOpen_Xp (p : ℕ) : IsOpen (Xp p) := by
  have h : Xp p = (⋂ i ∈ Finset.range p, ⋂ j ∈ Finset.range p, ⋂ _ : i ≠ j, {c | (f c)^[i] 0 ≠ (f c)^[j] 0}) ∩
      ⋂ i ∈ Finset.Ico 1 p, {c | (f c)^[p] 0 ≠ (f c)^[i] 0} := by
    ext c; simp only [Xp, mem_inter_iff, mem_iInter, mem_ofPred_eq]
  rw [h]
  refine IsOpen.inter ?_ ?_
  · refine isOpen_biInter_finset fun i _ => isOpen_biInter_finset fun j _ => isOpen_iInter_of_finite fun _ => ?_
    exact isOpen_ne_fun (continuous_orbit i) (continuous_orbit j)
  · exact isOpen_biInter_finset fun i _ => isOpen_ne_fun (continuous_orbit p) (continuous_orbit i)

lemma joined_seg {p : ℕ} (F : ℂ → C(unitInterval, ℂ)) (hF : Continuous fun q : ℂ × unitInterval => F q.1 q.2) {c₀ c : ℂ}
    {ε : ℝ} (hc : c ∈ ball c₀ ε) (h : ∀ x ∈ ball c₀ ε, (x, F x) ∈ Cp p) : JoinedIn (Cp p) (c, F c) (c₀, F c₀) := by
  have hε : 0 < ε := pos_of_mem_ball hc
  obtain ⟨γ, hγ⟩ := ((convex_ball c₀ ε).isPathConnected ⟨c₀, mem_ball_self hε⟩).joinedIn c hc c₀ (mem_ball_self hε)
  have hP : Continuous fun s : unitInterval => (γ s, F (γ s)) :=
    γ.continuous.prodMk (ContinuousMap.continuous_of_continuous_uncurry _
      (hF.comp ((γ.continuous.comp continuous_fst).prodMk continuous_snd)))
  exact ⟨⟨⟨_, hP⟩, by simp, by simp⟩, fun t => h _ (hγ t)⟩

/-- Transport of a class to nearby parameters. -/
lemma link_local {p : ℕ} {c₀ : ℂ} {γ : C(unitInterval, ℂ)} (h : (c₀, γ) ∈ Cp p) :
    ∀ᶠ c in 𝓝 c₀, JoinedIn (Cp p) (c, mvC p c₀ γ c) (c₀, γ) := by
  obtain ⟨hX, h0, h1, h2⟩ := h
  have e1 : ∀ᶠ c in 𝓝 c₀, c ∈ Xp p := (isOpen_Xp p).mem_nhds hX
  have e2 : ∀ᶠ c in 𝓝 c₀, ∀ i ∈ Finset.Ico 1 p, ∀ t, mv p c₀ γ c t ≠ (f c)^[i] 0 := by
    rw [eventually_all_finset]
    intro i hi
    refine eventually_forall_I (P := fun c t => mv p c₀ γ c t ≠ (f c)^[i] 0)
      (isOpen_ne_fun (mv_cont p c₀ γ) ((continuous_orbit i).comp continuous_fst)) fun t => ?_
    simpa [mv] using h2 i hi t
  have e3 : ∀ x, mvC p c₀ γ x 0 = 0 := fun x => by simp [mvC, mv, h0]
  have e4 : ∀ x, mvC p c₀ γ x 1 = (f x)^[p] 0 := fun x => by simp [mvC, mv, h1]
  have e5 : mvC p c₀ γ c₀ = γ := by ext t; simp [mvC, mv]
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff_ball.1 (e1.and e2)
  filter_upwards [ball_mem_nhds c₀ hε] with c hc
  have := joined_seg (p := p) (mvC p c₀ γ) (mv_cont p c₀ γ) hc fun x hx => ⟨(hball x hx).1, e3 x, e4 x, (hball x hx).2⟩
  rwa [e5] at this

lemma mvC_mem {p : ℕ} {c₀ : ℂ} {γ : C(unitInterval, ℂ)} {Q : Set ℂ} (hQ : IsOpen Q) (h : ∀ t, γ t ∈ pre (A p c₀) Q) :
    ∀ᶠ c in 𝓝 c₀, ∀ t, mvC p c₀ γ c t ∈ pre (A p c) Q := by
  refine eventually_forall_I (P := fun c t => A p c * mv p c₀ γ c t ∈ Q)
    (hQ.preimage (((continuous_A p).comp continuous_fst).mul (mv_cont p c₀ γ))) fun t => ?_
  have h' : A p c₀ * γ t ∈ Q := h t
  simpa [mv] using h'

lemma mvC_ends {p : ℕ} {c₀ c : ℂ} {γ : C(unitInterval, ℂ)} (h0 : γ 0 = 0) (h1 : γ 1 = (f c₀)^[p] 0) :
    mvC p c₀ γ c 0 = 0 ∧ mvC p c₀ γ c 1 = (f c)^[p] 0 := by
  constructor <;> simp [mvC, mv, h0, h1]

/-- Condition (d) of [Jas26a, Section 8.3] is open. -/
lemma linked_open {p : ℕ} {c₀ a : ℂ} {Q : Set ℂ} (hQ : IsOpen Q) (h : Linked p c₀ (pre (A p c₀) Q) a) :
    ∀ᶠ c in 𝓝 c₀, Linked p c (pre (A p c) Q) a := by
  obtain ⟨γ, h1, h2, h3, h4⟩ := h
  filter_upwards [link_local h4.source_mem, mvC_mem hQ h1] with c h5 h6
  exact ⟨mvC p c₀ γ c, h6, (mvC_ends h2 h3).1, (mvC_ends h2 h3).2, h5.trans h4⟩

/-- Condition (d) passes to limits ([Jas26a, Lemma 8.3]). -/
lemma linked_closure {p : ℕ} {c₀ a b : ℂ} {Q : Set ℂ} {φ : ℂ → ℂ} (hφ : Unif φ Q b) (hX : c₀ ∈ Xp p) (hA : A p c₀ ≠ 0)
    (h0 : (0 : ℂ) ∈ Q) (hz : (f c₀)^[p] 0 ∈ pre (A p c₀) Q) (hm : ∀ i ∈ Finset.Ico 1 p, (f c₀)^[i] 0 ∉ pre (A p c₀) Q)
    (h : ∃ᶠ c in 𝓝 c₀, Linked p c (pre (A p c) Q) a ∧ ∀ i ∈ Finset.Ico 1 p, (f c)^[i] 0 ∉ pre (A p c) Q) :
    Linked p c₀ (pre (A p c₀) Q) a := by
  have hφ' := Unif.sc hA hφ
  have hpc : IsPathConnected (pre (A p c₀) Q) := by
    rw [← hφ'.image]
    exact ((convex_ball (0 : ℂ) 1).isPathConnected ⟨0, mem_ball_self one_pos⟩).image' hφ'.diff.continuousOn
  obtain ⟨γ, hγ⟩ := hpc.joinedIn 0 (by simpa [pre] using h0) _ hz
  have hmem : (c₀, γ.toContinuousMap) ∈ Cp p :=
    ⟨hX, γ.source, γ.target, fun i hi t he => hm i hi (he ▸ hγ t)⟩
  have hAn : ∀ᶠ c in 𝓝 c₀, A p c ≠ 0 := (continuous_A p).continuousAt.eventually_ne hA
  obtain ⟨c, ⟨⟨γ', h1, h2, h3, h4⟩, h5⟩, h6, h7, h8⟩ :=
    (h.and_eventually ((link_local hmem).and ((mvC_mem (γ := γ.toContinuousMap) (isOpen_unif hφ) hγ).and hAn))).exists
  obtain ⟨e0, e1⟩ := mvC_ends (p := p) (c₀ := c₀) (c := c) (γ := γ.toContinuousMap) γ.source γ.target
  refine ⟨γ.toContinuousMap, hγ, γ.source, γ.target, h6.symm.trans ((link_disk (Unif.sc h8 hφ) h4.source_mem.1 h5 h7 h1 e0 e1 h2 h3).trans h4)⟩

end

end HC
end MLC
