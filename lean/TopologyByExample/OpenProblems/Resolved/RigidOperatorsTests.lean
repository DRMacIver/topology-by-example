/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RigidOperatorsProduct
import Mathlib.Analysis.LocallyConvex.HahnBanach

/-!
# Three tests exclude a shift of one cell

We test the scalar matrix on both axes and on the diagonal. In the construction
inspired by Koszmider (Studia Math. 212, 2012) this forces the index to be even,
whereas deleting one cell would yield index one.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology Function Module
open scoped BoundedContinuousFunction ZeroAtInfty

namespace TopologyByExample.OpenProblems.Resolved.Koszmider.System

variable {D A E : Type} [TopologicalSpace D] [CompactSpace D]
  [NormedAddCommGroup E] [NormedSpace ℝ E] {m : Marking D A} (p : System m E)

private theorem test_extension {T : E →L[ℝ] E} (s : p.Symbol T)
    {a : A} (ha : a ∉ s.bad) (y : Row D) (hy : ∀ i, m.diff i y = 0)
    (L : Z →L[ℝ] Pair) (hl : ∀ (x : Z) n, (m.q a).prodMap (m.q a) (x n • y) = val (L x) n)
    (f : Row D →L[ℝ] ℝ) (g : Pair →L[ℝ] Z)
    (hf : ∀ x, Tendsto (fun n ↦ f (p.row n x)) atTop (𝓝 0))
    (hg : ∀ x v, (∀ n, p.read a n x = val v n) → ∀ n, f (p.row n x) = g v n) :
    Extends (g ∘L s.op ∘L L) := by
  let u (n : ℕ) : (ℕ →ᵇ ℝ) →ₗ[ℝ] Row D :=
    { toFun := fun b ↦ b n • y
      map_add' := fun b c ↦ by simp [add_smul]
      map_smul' := fun c b ↦ by simp [smul_smul] }
  obtain ⟨J, hJ⟩ := p.lift u ‖y‖ (norm_nonneg _) (fun b n ↦ by
    change ‖b n • y‖ ≤ _
    rw [norm_smul, mul_comm]
    exact mul_le_mul_of_nonneg_left (b.norm_coe_le_norm _) (norm_nonneg _))
    (fun b ε hε ↦ Eventually.of_forall fun n i ↦ by simp [p.test, u, hy, hε])
  obtain ⟨H, hH⟩ := p.assemble (T ∘L J) f fun b ↦ hf _
  refine ⟨H, fun x ↦ ZeroAtInftyContinuousMap.ext fun n ↦ (hH _ _).trans ?_⟩
  apply hg _ _ (s.formula a ha (J x.toBCF) (L x) ?_ ?_) n
  · unfold Vanish
    simp only [hJ]
    simpa [u] using! (null x).smul_const y
  · intro k
    change (m.q a).prodMap (m.q a) (p.row k (J x.toBCF)) = _
    rw [hJ]
    exact hl x k

private theorem other_test {a : A} (w : Patch m a) (c d : ℝ)
    (h : m.diff (some a) (c • w.w, d • w.w) = 0) :
    ∀ i, m.diff i (c • w.w, d • w.w) = 0 := by
  rintro (_ | b)
  · simp [Marking.diff_none, w.base]
  by_cases e : b = a
  · exact e.symm ▸ h
  cases hc : m.color b with
  | none => simp [m.diff_diag hc, w.off b e]
  | some k =>
    cases k
    · simp [m.diff_left hc, Marking.q, w.off b e, w.base]
    · simp [m.diff_right hc, Marking.q, w.off b e, w.base]

/-- The index of a Fredholm symbol is even. -/
theorem even (hm : Rich m) {T : E →L[ℝ] E} (s : p.Symbol T) (h : s.op.IsFredholm) :
    Even s.op.index := by
  apply index_even _ h
  · obtain ⟨a, ha, ca⟩ := hm.fresh _ s.small (some false)
    obtain ⟨w⟩ := hm.patch a
    have hw : m.q a w.w = 1 := by simp [Marking.q, w.one, w.base]
    apply p.test_extension s ha (0, w.w) _
      (ContinuousLinearMap.inr ℝ Z Z) _ (m.q a ∘L ContinuousLinearMap.fst ℝ _ _)
    · intro x
      simpa only [m.diff_left ca] using! p.test_null (some a) x
    · exact fun _ _ he n ↦ congrArg Prod.fst (he n)
    · simpa using other_test w 0 1 (by simp [m.diff_left ca])
    · intro x n
      simp [val, hw]
  · obtain ⟨a, ha, ca⟩ := hm.fresh _ s.small (some true)
    obtain ⟨w⟩ := hm.patch a
    have hw : m.q a w.w = 1 := by simp [Marking.q, w.one, w.base]
    apply p.test_extension s ha (w.w, 0) _
      (ContinuousLinearMap.inl ℝ Z Z) _ (m.q a ∘L ContinuousLinearMap.snd ℝ _ _)
    · intro x
      simpa only [m.diff_right ca] using! p.test_null (some a) x
    · exact fun _ _ he n ↦ congrArg Prod.snd (he n)
    · simpa using other_test w 1 0 (by simp [m.diff_right ca])
    · intro x n
      simp [val, hw]
  · obtain ⟨a, ha, ca⟩ := hm.fresh _ s.small none
    obtain ⟨w⟩ := hm.patch a
    have hw : m.q a w.w = 1 := by simp [Marking.q, w.one, w.base]
    apply p.test_extension s ha (w.w, w.w) _
      ((ContinuousLinearMap.id ℝ Z).prod (ContinuousLinearMap.id ℝ Z)) _
      ((m.q a ∘L ContinuousLinearMap.fst ℝ _ _) - (m.q a ∘L ContinuousLinearMap.snd ℝ _ _))
    · intro x
      have ht := (p.test_null (some a) x).sub (p.test_null none x)
      rw [sub_zero] at ht
      refine ht.congr' (.of_forall fun n ↦ ?_)
      simp only [m.diff_diag ca, m.diff_none]
      change _ = ((p.row n x).1 (m.pt a) - (p.row n x).1 m.base) -
        ((p.row n x).2 (m.pt a) - (p.row n x).2 m.base)
      abel
    · exact fun _ _ he n ↦ congrArg (fun u : ℝ × ℝ ↦ u.1 - u.2) (he n)
    · simpa using other_test w 1 1 (by simp [m.diff_diag ca])
    · intro x n
      simp [val, hw]

private theorem odd (U V : Pair →L[ℝ] Pair) (hu : ∀ x, U (V x) = x)
    (hv : ∀ x, V (U x) = (cut 1 x.1, x.2)) : U.IsFredholm ∧ U.index = 1 := by
  let d : Z := seq (fun n ↦ if n = 0 then 1 else 0)
    (tendsto_const_nhds.congr' ((eventually_gt_atTop 0).mono fun n hn ↦
      (ite_eq_right hn.ne').symm))
  let e : Pair := (d, 0)
  have he : e ≠ 0 := by
    intro he
    have h1 : (1 : ℝ) = 0 := congrArg (fun z : Pair ↦ z.1 0) he
    exact one_ne_zero h1
  have hk : U.ker = Submodule.span ℝ {e} := by
    ext x
    rw [LinearMap.mem_ker, Submodule.mem_span_singleton]
    constructor
    · intro hx
      have h1 := hv x
      change U x = 0 at hx
      rw [hx, map_zero] at h1
      refine ⟨x.1 0, Prod.ext (ZeroAtInftyContinuousMap.ext fun n ↦ ?_) ?_⟩
      · cases n with
        | zero => simp [e, d, seq]
        | succ n =>
          simpa [e, d, seq] using congrArg (fun y : Pair ↦ y.1 (n + 1)) h1
      · simpa [e] using congrArg Prod.snd h1
    · rintro ⟨c, rfl⟩
      have hz : V (U e) = 0 := by
        rw [hv]
        ext n <;> simp [e, d, seq]
        omega
      have h' := hu (U e)
      rw [hz, map_zero] at h'
      change U (c • e) = 0
      rw [map_smul, ← h', smul_zero]
  have hs : Surjective U := fun x ↦ ⟨_, hu x⟩
  have : FiniteDimensional ℝ U.ker := by rw [hk]; infer_instance
  refine ⟨(U.isQuotientMap hs).isFredholm
    (Submodule.ClosedComplemented.of_finiteDimensional _) this, ?_⟩
  rw [LinearMap.index_of_surjective hs, hk, finrank_span_singleton he, Nat.cast_one]

/-- No pair of operators can have one product the identity and the other the projection
deleting the first cell. -/
theorem obstruction (hm : Rich m) (T R : E →L[ℝ] E) (h : ∀ x, T (R x) = x)
    (h0 : ∀ x, p.row 0 (R (T x)) = (0, (p.row 0 x).2))
    (hs : ∀ x n, p.row (n + 1) (R (T x)) = p.row (n + 1) x) : False := by
  obtain ⟨t⟩ := p.symbol hm T
  obtain ⟨r⟩ := p.symbol hm R
  have h1 (v) : t.op (r.op v) = v :=
    p.product hm r t v v fun _ x _ he n ↦ by rw [h]; exact he n
  have h2 (v) : r.op (t.op v) = (cut 1 v.1, v.2) := by
    apply p.product hm t r
    intro a x _ he n
    cases n with
    | zero =>
      change (m.q a).prodMap (m.q a) (p.row 0 (R (T x))) = _
      rw [h0]
      apply Prod.ext
      · exact map_zero (m.q a)
      · have h' := congrArg Prod.snd (he 0)
        exact h'
    | succ n =>
      change (m.q a).prodMap (m.q a) (p.row (n + 1) (R (T x))) = _
      rw [hs]
      exact (he _).trans (by simp [val])
  obtain ⟨hf, hi⟩ := odd _ _ h1 h2
  obtain ⟨k, hk⟩ := p.even hm t hf
  omega

end TopologyByExample.OpenProblems.Resolved.Koszmider.System
