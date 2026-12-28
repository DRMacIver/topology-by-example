/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RigidOperatorsSymbol
public import TopologyByExample.OpenProblems.Resolved.RigidOperatorsIndex

/-!
# Multiplication of the induced operators

To control contributions from infinitely many rows, delay the images of disjoint
patches and apply a sliding hump lemma. This replaces the composition argument of
Koszmider (Studia Math. 212, 2012, §§4–5).

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open scoped BoundedContinuousFunction ZeroAtInfty

namespace TopologyByExample.OpenProblems.Resolved.Koszmider.System

open BetaNatOperators

variable {D A E B : Type} [TopologicalSpace D] [CompactSpace D]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup B] [NormedSpace ℝ B]
  {m : Marking D A} (p : System m E)

/-- Assemble null scalar output from the rows of an operator. -/
theorem assemble (T : B →L[ℝ] E) (f : Row D →L[ℝ] ℝ)
    (h : ∀ b, Tendsto (fun n ↦ f (p.row n (T b))) atTop (𝓝 0)) :
    ∃ u : B →L[ℝ] Z, ∀ b n, u b n = f (p.row n (T b)) := by
  refine ⟨LinearMap.mkContinuous
    { toFun := fun b ↦ seq _ (h b)
      map_add' := fun x y ↦ ZeroAtInftyContinuousMap.ext fun n ↦ by simp [seq]
      map_smul' := fun c x ↦ ZeroAtInftyContinuousMap.ext fun n ↦ by simp [seq] }
    (‖f‖ * ‖T‖) (fun b ↦ boundZ (by positivity) fun n ↦ ?_), fun _ _ ↦ rfl⟩
  change |f (p.row n (T b))| ≤ _
  rw [← Real.norm_eq_abs, mul_assoc]
  exact (f.le_opNorm _).trans (mul_le_mul_of_nonneg_left
    ((p.le _ _).trans (T.le_opNorm _)) (norm_nonneg _))

/-- A patch realizes the same scalar pair in every row it meets. -/
theorem realize {a : A} (w : Patch m a) :
    ∃ J : Pair →L[ℝ] E, ∀ v, p.Vanish (J v) ∧ (∀ n, p.read a n (J v) = val v n) ∧
      ∀ n, p.row n (J v) = (v.1 n • w.w, v.2 n • w.w) := by
  let u (n : ℕ) : Pair →ₗ[ℝ] Row D :=
    { toFun := fun v ↦ (v.1 n • w.w, v.2 n • w.w)
      map_add' := fun v z ↦ by simp [add_smul]
      map_smul' := fun c v ↦ by simp [smul_smul] }
  have h (n : ℕ) (x : Z) : ‖x n • w.w‖ ≤ ‖x‖ := by
    rw [norm_smul, Real.norm_eq_abs]
    exact (mul_le_of_le_one_right (abs_nonneg _) w.le).trans (point _ _)
  have ht (v : Pair) : Tendsto (fun n ↦ u n v) atTop (𝓝 0) := by
    simpa [u] using! ((null v.1).smul_const w.w).prodMk_nhds ((null v.2).smul_const w.w)
  obtain ⟨J, hJ⟩ := p.lift_null u (fun v n ↦ by
    rw [Prod.norm_def, Prod.norm_def]
    exact max_le_max (h _ _) (h _ _)) ht
  refine ⟨J, fun v ↦ ⟨(ht v).congr' (.of_forall fun n ↦ (hJ v n).symm), fun n ↦ ?_, hJ v⟩⟩
  have hw : m.q a w.w = 1 := by
    change w.w (m.pt a) - w.w m.base = _
    rw [w.one, w.base, sub_zero]
  change (m.q a).prodMap (m.q a) (p.row n (J v)) = _
  rw [hJ]
  simp [u, hw, val]

/-- An operator on the scalar columns, together with its action at generic branches. -/
structure Symbol (S : E →L[ℝ] E) where
  /-- The induced operator. -/
  op : Pair →L[ℝ] Pair
  /-- Exceptional branches. -/
  bad : Set A
  /-- There are only countably many exceptions. -/
  small : bad.Countable
  /-- Evaluation formula on sequences of rows tending to zero. -/
  formula : ∀ a ∉ bad, ∀ x v, p.Vanish x → (∀ n, p.read a n x = val v n) →
    ∀ n, p.read a n (S x) = val (op v) n

/-- Each operator has a symbol. -/
theorem symbol (hm : Rich m) (S : E →L[ℝ] E) : Nonempty (p.Symbol S) := by
  obtain ⟨s, hs, h⟩ := p.compare hm S
  obtain ⟨a, ha, ca⟩ := hm.fresh s hs (some false)
  obtain ⟨b, hb, cb⟩ := hm.fresh s hs (some true)
  obtain ⟨w⟩ := hm.patch a
  obtain ⟨z⟩ := hm.patch b
  obtain ⟨J, hJ⟩ := p.realize w
  obtain ⟨K, hK⟩ := p.realize z
  obtain ⟨f, hf⟩ := p.assemble (S ∘L J) (m.q a ∘L ContinuousLinearMap.fst ℝ _ _) fun v ↦ by
    have ht := p.test_null (some a) (S (J v))
    simp only [m.diff_left ca] at ht
    exact ht
  obtain ⟨g, hg⟩ := p.assemble (S ∘L K) (m.q b ∘L ContinuousLinearMap.snd ℝ _ _) fun v ↦ by
    have ht := p.test_null (some b) (S (K v))
    simp only [m.diff_right cb] at ht
    exact ht
  refine ⟨f.prod g, s, hs, fun c hc x v hx hv n ↦ Prod.ext ?_ ?_⟩
  · exact (congrArg Prod.fst (h c hc a ha x (J v) hx (hJ v).1
      (fun k ↦ (hv k).trans ((hJ v).2.1 k).symm) n)).trans (hf v n).symm
  · exact (congrArg Prod.snd (h c hc b hb x (K v) hx (hK v).1
      (fun k ↦ (hv k).trans ((hK v).2.1 k).symm) n)).trans (hg v n).symm

private theorem patch_sum {a : ℕ → A} (w : ∀ j, Patch m (a j))
    (hd : ∀ j k x, (w j).w x ≠ 0 → (w k).w x ≠ 0 → j = k)
    (b : ℕ →ᵇ ℝ) (F : Finset ℕ) (c : ℝ) :
    ‖∑ j ∈ F, b j • c • (w j).w‖ ≤ |c| * ‖b‖ := by
  apply (ContinuousMap.norm_le _ (by positivity)).mpr
  intro x
  rw [ContinuousMap.sum_apply]
  by_cases h : ∃ j ∈ F, (w j).w x ≠ 0
  · obtain ⟨j, hj, hj'⟩ := h
    rw [Finset.sum_eq_single_of_mem j hj fun k _ hk ↦ ?_]
    · simp only [ContinuousMap.smul_apply, smul_eq_mul, norm_mul]
      rw [mul_comm |c|]
      refine mul_le_mul (b.norm_coe_le_norm j) ?_ (by positivity) (norm_nonneg _)
      rw [Real.norm_eq_abs]
      exact mul_le_of_le_one_right (abs_nonneg c)
        (((w j).w.norm_coe_le_norm _).trans (w j).le)
    · have he : (w k).w x = 0 := not_ne_iff.mp fun he ↦ hk (hd _ _ x he hj')
      simp [he]
  · push Not at h
    rw [Finset.sum_eq_zero (fun j hj ↦ by simp [h j hj]), norm_zero]
    positivity

/-- Compute the composite at a cell, even though the intermediate image need not
have row norms tending to zero. -/
theorem product (hm : Rich m) {S V : E →L[ℝ] E} (s : p.Symbol S) (t : p.Symbol V)
    (v u : Pair) (hu : ∀ a x, p.Vanish x → (∀ n, p.read a n x = val v n) →
      ∀ n, p.read a n (V (S x)) = val u n) : t.op (s.op v) = u := by
  obtain ⟨a, w, ha, hd, ht⟩ := hm.many _ (s.small.union t.small)
  choose J hJ using fun j ↦ p.realize (w j)
  let z (j : ℕ) := S (J j v)
  have hz (b : ℕ →ᵇ ℝ) (F : Finset ℕ) :
      ‖∑ j ∈ F, b j • z j‖ ≤ ‖S‖ * ‖v‖ * ‖b‖ := by
    simp only [z, ← map_smul, ← map_sum]
    rw [mul_assoc]
    refine (S.le_opNorm _).trans (mul_le_mul_of_nonneg_left
      (p.bound _ _ (by positivity) fun n ↦ ?_) (norm_nonneg _))
    simp only [map_sum, map_smul, fun j ↦ (hJ j v).2.2 n, Prod.norm_def, Prod.fst_sum,
      Prod.snd_sum, Prod.smul_fst, Prod.smul_snd]
    exact max_le ((patch_sum w hd b F (v.1 n)).trans (mul_le_mul_of_nonneg_right
      ((point _ _).trans (le_max_left _ _)) (norm_nonneg _)))
      ((patch_sum w hd b F (v.2 n)).trans (mul_le_mul_of_nonneg_right
        ((point _ _).trans (le_max_right _ _)) (norm_nonneg _)))
  obtain ⟨r, W, hr, hW⟩ := p.delayed z _ (by positivity) hz
  let y (j : ℕ) := z j - W (ind {j})
  let v' (j : ℕ) := s.op v - trim (r j) (s.op v)
  have eq (j n : ℕ) : p.row n (y j) = if r j ≤ n then 0 else p.row n (z j) := by
    by_cases h : r j ≤ n <;> simp [y, hW, h]
  have aux (j n : ℕ) : p.read (a j) n (V (W (ind {j}))) = val u n - val (t.op (v' j)) n := by
    have h1 := hu (a j) (J j v) (hJ j v).1 (hJ j v).2.1 n
    have h2 := s.formula (a j) (fun h ↦ ha j (.inl h)) (J j v) v (hJ j v).1 (hJ j v).2.1
    have h3 : p.Vanish (y j) :=
      tendsto_const_nhds.congr' ((eventually_ge_atTop (r j)).mono fun k hk ↦ by simp [eq, hk])
    have h4 : ∀ k, p.read (a j) k (y j) = val (v' j) k := by
      intro k
      change (m.q _).prodMap (m.q _) (p.row k (y j)) = _
      by_cases h : r j ≤ k
      · rw [eq, ite_eq_left h, map_zero]
        simp [val, v', trim, h]
        rfl
      · rw [eq, ite_eq_right h]
        exact (h2 k).trans (by simp [val, v', trim, h])
    have h5 := t.formula (a j) (fun h ↦ ha j (.inr h)) (y j) (v' j) h3 h4 n
    rw [← h1, ← h5, show y j = S (J j v) - W (ind {j}) from rfl, map_sub, map_sub,
      sub_sub_cancel]
  have hv : Tendsto (fun j ↦ t.op (v' j)) atTop (𝓝 (t.op (s.op v))) := by
    apply (t.op.continuous.tendsto _).comp
    have hv' : Tendsto (fun j ↦ trim (r j) (s.op v)) atTop (𝓝 0) :=
      ((cut_null _).comp hr).prodMk_nhds ((cut_null _).comp hr)
    simpa using (tendsto_const_nhds (x := s.op v)).sub hv'
  have hval (n : ℕ) : val u n = val (t.op (s.op v)) n := by
    let e := (ev n).prodMap (ev n)
    have h0 : Tendsto (fun j ↦ p.read (a j) n (V (W (ind {j})))) atTop (𝓝 0) :=
      (null_diag (fun j ↦ ContinuousLinearMap.fst ℝ ℝ ℝ ∘L p.read (a j) n ∘L V ∘L W)
        (fun b ↦ ht (p.row n (V (W b))).1)).prodMk_nhds
      (null_diag (fun j ↦ ContinuousLinearMap.snd ℝ ℝ ℝ ∘L p.read (a j) n ∘L V ∘L W)
        (fun b ↦ ht (p.row n (V (W b))).2))
    exact sub_eq_zero.mp (tendsto_nhds_unique_of_eventuallyEq
      ((tendsto_const_nhds (x := val u n)).sub ((e.continuous.tendsto _).comp hv))
      h0 (.of_forall fun j ↦ (aux j n).symm))
  exact Prod.ext (ZeroAtInftyContinuousMap.ext fun n ↦ congrArg Prod.fst (hval n).symm)
    (ZeroAtInftyContinuousMap.ext fun n ↦ congrArg Prod.snd (hval n).symm)

end TopologyByExample.OpenProblems.Resolved.Koszmider.System
