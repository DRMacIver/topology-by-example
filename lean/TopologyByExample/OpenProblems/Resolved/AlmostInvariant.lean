/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DisjointMass
public import TopologyByExample.OpenProblems.Resolved.RowTools
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Adding a point to a compact space

Let `X` be a compact space such that `C_p(X)` is linearly homeomorphic to `C_p(X ⊕ 1)`. The
homeomorphism is given by a matrix `A` with finitely supported rows. We show that there are points
`x k` of `X` and disjoint finite sets `G k` with `x k ∉ G k` such that the mass of the row of `x k`
on `G k` is bounded away from zero. Otherwise there would be a finite set `F` whose rows are
concentrated on `F`, and a dimension count gives a contradiction.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Function Filter

namespace TopologyByExample.OpenProblems.Resolved.FewOperators

open MutualClosed

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

omit [TopologicalSpace X] in
/-- The value of a row at a function which vanishes outside of a set. -/
theorem abs_pair_le {r : X →₀ ℝ} {f : X → ℝ} {A : Set X} {M : ℝ} (hM : ∀ x, |f x| ≤ M)
    (h : ∀ x ∈ r.support, x ∉ A → f x = 0) : |pair r f| ≤ mass r A * M := by
  classical
  rw [mass_eq, Finset.sum_mul]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun x hx ↦ ?_)
  by_cases hA : x ∈ A
  · rw [indicator_of_mem hA, abs_mul]
    exact mul_le_mul_of_nonneg_left (hM x) (abs_nonneg _)
  · rw [indicator_of_notMem hA, h x hx hA, mul_zero, abs_zero, zero_mul]

/-- The rows over a compact space are uniformly bounded. -/
theorem exists_uniform_bound [T35Space X] [CompactSpace Y] {a : Y → X →₀ ℝ} (ha : IsRows a) :
    ∃ C : ℝ, 0 < C ∧ ∀ y, mass (a y) univ ≤ C := by
  simp only [mass_univ]
  by_contra! h
  choose u hu using fun n : ℕ ↦ h (n + 1) (by positivity)
  obtain ⟨C, hC⟩ := Solutions.TbeOp0449.rows_bound
    (fun f ↦ ⟨fun y ↦ pair (a y) f.val, ha _ f.property⟩) a (fun _ _ ↦ rfl) u fun f ↦ by
      obtain ⟨C, hC⟩ := (isCompact_range f.property.abs).bddAbove
      exact ⟨C, fun n ↦ hC (mem_range_self (u n))⟩
  obtain ⟨n, hn⟩ := exists_nat_ge C
  linarith [hu n, hC n]

/-- Rows of a linear homeomorphism, with the inverse. -/
private theorem exists_inverse_rows [T35Space X] [T35Space Y] (h : LEquivalent X Y) :
    ∃ (a : Y → X →₀ ℝ) (c : X → Y →₀ ℝ), IsRows a ∧ IsRows c ∧
      ∀ g : Y → ℝ, Continuous g → ∀ y, pair (a y) (fun x ↦ pair (c x) g) = g y := by
  obtain ⟨e, he1, he2⟩ := h
  have hl : CpLinear.IsLinearCp e := ⟨he1, he2⟩
  have hl' : CpLinear.IsLinearCp e.symm := by
    constructor
    · intro f g y
      have h1 : e.symm (CpLinear.linAdd f g) = CpLinear.linAdd (e.symm f) (e.symm g) := by
        rw [e.symm_apply_eq]
        refine Subtype.ext (funext fun x ↦ ?_)
        refine Eq.trans ?_ (hl.1 _ _ x).symm
        simp [CpLinear.linAdd]
      rw [h1]
      rfl
    · intro r f y
      have h1 : e.symm (CpLinear.linSmul r f) = CpLinear.linSmul r (e.symm f) := by
        rw [e.symm_apply_eq]
        refine Subtype.ext (funext fun x ↦ ?_)
        refine Eq.trans ?_ (hl.2 _ _ x).symm
        simp [CpLinear.linSmul]
      rw [h1]
      rfl
  obtain ⟨a, ha⟩ := Solutions.TbeOp0449.has_rows e e.continuous hl
  obtain ⟨c, hc⟩ := Solutions.TbeOp0449.has_rows e.symm e.symm.continuous hl'
  refine ⟨a, c, fun f hf ↦ (e ⟨f, hf⟩).property.congr fun y ↦ ha ⟨f, hf⟩ y,
    fun f hf ↦ (e.symm ⟨f, hf⟩).property.congr fun y ↦ hc ⟨f, hf⟩ y, fun g hg y ↦ ?_⟩
  have h1 := ha (e.symm ⟨g, hg⟩) y
  rw [e.apply_symm_apply] at h1
  refine Eq.trans ?_ h1.symm
  exact Finset.sum_congr rfl fun x _ ↦ congrArg _ (hc ⟨g, hg⟩ x).symm

/-- A finite set whose rows are concentrated on the set does not exist. -/
private theorem no_almost_invariant [T35Space X] [T2Space X]
    {a : X ⊕ Unit → X →₀ ℝ} {c : X → X ⊕ Unit →₀ ℝ}
    (hinv : ∀ g : X ⊕ Unit → ℝ, Continuous g → ∀ y, pair (a y) (fun x ↦ pair (c x) g) = g y)
    {K : ℝ} (hK : 0 < K) (hc : ∀ x, mass (c x) univ ≤ K) {F : Finset X}
    (hF : (a (.inr ())).support ⊆ F)
    (h : ∀ x ∈ F, mass (a (.inl x)) (F : Set X)ᶜ ≤ 1 / (2 * K)) : False := by
  classical
  obtain ⟨U, hU, hd⟩ := F.finite_toSet.t2_separation
  choose b hbc hb1 hb0 hbx using fun x ↦ exists_bump ((hU x).2.mem_nhds (hU x).1)
  let g (v : (F → ℝ) × ℝ) : X ⊕ Unit → ℝ :=
    Sum.elim (fun x ↦ ∑ z : F, v.1 z * b z x) fun _ ↦ v.2
  have hg (v) : Continuous (g v) := Continuous.sumElim
    (continuous_finsetSum _ fun z _ ↦ continuous_const.mul (hbc z)) continuous_const
  let L : ((F → ℝ) × ℝ) →ₗ[ℝ] (F → ℝ) :=
    { toFun := fun v x ↦ pair (c x) (g v)
      map_add' := fun v w ↦ by
        ext x
        simp only [pair, Pi.add_apply, ← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun y _ ↦ ?_
        rw [← mul_add]
        refine congrArg _ ?_
        rcases y with y | y
        · simp only [g, Sum.elim_inl, Prod.fst_add, Pi.add_apply, add_mul, Finset.sum_add_distrib]
        · rfl
      map_smul' := fun r v ↦ by
        ext x
        simp only [pair, Pi.smul_apply, smul_eq_mul, Finset.mul_sum, RingHom.id_apply]
        refine Finset.sum_congr rfl fun y _ ↦ ?_
        rw [mul_left_comm]
        refine congrArg _ ?_
        rcases y with y | y
        · simp only [g, Sum.elim_inl, Prod.smul_fst, Pi.smul_apply, smul_eq_mul, Finset.mul_sum,
            mul_assoc]
        · rfl }
  have hker : LinearMap.ker L ≠ ⊥ := LinearMap.ker_ne_bot_of_finrank_lt (by simp)
  obtain ⟨v, hv, hv0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hker
  have hv' : ∀ x ∈ F, pair (c x) (g v) = 0 := fun x hx ↦
    congrFun (LinearMap.mem_ker.1 hv) ⟨x, hx⟩
  have h2 : v.2 = 0 := by
    have h1 := hinv (g v) (hg v) (.inr ())
    rw [pair_eq_sum (s := ∅) fun x _ ↦ ?_, Finset.sum_empty] at h1
    · exact h1.symm
    · by_cases hx : x ∈ F
      · rw [hv' x hx, mul_zero]
      · rw [Finsupp.notMem_support_iff.1 fun h ↦ hx (hF h), zero_mul]
  have h1 : v.1 ≠ 0 := fun h ↦ hv0 (Prod.ext h h2)
  obtain ⟨z₁, hz₁⟩ := Function.ne_iff.1 h1
  have : Nonempty F := ⟨z₁⟩
  obtain ⟨z₀, hz₀⟩ := Finite.exists_max fun z ↦ |v.1 z|
  have hpos : 0 < |v.1 z₀| := (abs_pos.2 hz₁).trans_le (hz₀ z₁)
  have hgM (y : X ⊕ Unit) : |g v y| ≤ |v.1 z₀| := by
    rcases y with x | y
    · change |∑ z : F, v.1 z * b z x| ≤ _
      by_cases hx : ∃ z : F, x ∈ U z
      · obtain ⟨z, hz⟩ := hx
        rw [Finset.sum_eq_single_of_mem z (Finset.mem_univ _) fun z' _ hne ↦ by
          rw [hb0 z' x fun h ↦ disjoint_left.1 (hd z'.property z.property fun h ↦
            hne (Subtype.ext h)) h hz, mul_zero], abs_mul]
        exact (mul_le_of_le_one_right (abs_nonneg _) (hb1 _ _)).trans (hz₀ z)
      · push Not at hx
        rw [Finset.sum_eq_zero fun z _ ↦ by rw [hb0 z x (hx z), mul_zero], abs_zero]
        exact abs_nonneg _
    · change |v.2| ≤ _
      rw [h2, abs_zero]
      exact abs_nonneg _
  have hgz : g v (.inl z₀) = v.1 z₀ := by
    change ∑ z : F, v.1 z * b z z₀ = _
    rw [Finset.sum_eq_single_of_mem z₀ (Finset.mem_univ _) fun z' _ hne ↦ by
      rw [hb0 z' _ fun h ↦ disjoint_left.1 (hd z'.property z₀.property fun h ↦
        hne (Subtype.ext h)) h (hU _).1, mul_zero], (hbx _).self_of_nhds, mul_one]
  have hf (x : X) : |pair (c x) (g v)| ≤ K * |v.1 z₀| := (abs_pair_le hgM
    fun _ _ h ↦ absurd (mem_univ _) h).trans
    (mul_le_mul_of_nonneg_right (hc x) hpos.le)
  have h3 := hinv (g v) (hg v) (.inl z₀)
  rw [hgz] at h3
  have h4 : |v.1 z₀| ≤ mass (a (.inl z₀)) (F : Set X)ᶜ * (K * |v.1 z₀|) := by
    have h5 := abs_pair_le (r := a (.inl z₀)) (A := (F : Set X)ᶜ) hf fun x _ hx ↦
      hv' x (not_not.1 hx)
    rwa [h3] at h5
  have h5 := h4.trans (mul_le_mul_of_nonneg_right (h z₀ z₀.property) (by positivity))
  have h6 : 1 / (2 * K) * (K * |v.1 z₀|) = |v.1 z₀| / 2 := by
    field_simp
  linarith

/-- Rows with much mass on disjoint finite sets. -/
theorem exists_bad_sequence [T35Space X] [CompactSpace X] [T2Space X]
    (h : LEquivalent X (X ⊕ Unit)) : ∃ (a : X → X →₀ ℝ) (ε : ℝ) (x : ℕ → X) (G : ℕ → Finset X),
      IsRows a ∧ 0 < ε ∧ Pairwise (Disjoint on G) ∧ (∀ k, x k ∉ G k) ∧
      ∀ k, ε < mass (a (x k)) (G k) := by
  classical
  obtain ⟨a, c, ha, hc, hinv⟩ := exists_inverse_rows h
  obtain ⟨K, hK, hcK⟩ := exists_uniform_bound hc
  have h1 (F : {F : Finset X // (a (.inr ())).support ⊆ F}) :
      ∃ x ∈ F.val, 1 / (2 * K) < mass (a (.inl x)) (F.val : Set X)ᶜ := by
    by_contra! h1
    exact no_almost_invariant hinv hK hcK F.property h1
  choose x hx hx' using h1
  let S : ℕ → {F : Finset X // (a (.inr ())).support ⊆ F} := fun i ↦ Nat.rec
    ⟨_, Finset.Subset.refl _⟩ (fun _ F ↦ ⟨F.val ∪ (a (.inl (x F))).support,
      F.property.trans Finset.subset_union_left⟩) i
  have hmono : Monotone fun i ↦ (S i).val := monotone_nat_of_le_succ fun i ↦
    Finset.subset_union_left
  let G (i : ℕ) : Finset X := (a (.inl (x (S i)))).support \ (S i).val
  have hd {i j : ℕ} (hij : i < j) : Disjoint (G i) (G j) := Finset.disjoint_left.2 fun z hz hz' ↦
    (Finset.mem_sdiff.1 hz').2 (hmono (show i + 1 ≤ j from hij)
      (Finset.mem_union_right _ (Finset.mem_sdiff.1 hz).1))
  refine ⟨fun y ↦ a (.inl y), 1 / (2 * K), fun i ↦ x (S i), G,
    fun f hf ↦ (ha f hf).comp continuous_inl, by positivity, fun i j hij ↦ ?_,
    fun i hi ↦ (Finset.mem_sdiff.1 hi).2 (hx _), fun i ↦ (hx' (S i)).trans_le
      (mass_mono fun z hz hz' ↦ Finset.mem_sdiff.2 ⟨hz, hz'⟩)⟩
  rcases hij.lt_or_gt with h | h
  · exact hd h
  · exact (hd h).symm

end TopologyByExample.OpenProblems.Resolved.FewOperators

end
