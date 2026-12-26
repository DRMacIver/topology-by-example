/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.Normed.Group.Quotient
public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.Topology.Instances.Int
public import Mathlib.Analysis.PSeries
public import Mathlib.Data.Finsupp.Encodable

/-!
# A quotient of a weighted integral sequence group

The index set consists of the nodes `(A, n)`, thought of as the finite set `A ∪ {n}` with largest
element `n`, and of all finite sets `b` of natural numbers. The summable real families whose
coordinates are integral multiples of prescribed weights form a closed subgroup of `ℓ¹`.
Dividing by the common kernel of one functional for each node and of one further functional `phi`
gives an abelian Polish group. Every element on which all the node functionals vanish has an
integral value of `phi`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open scoped NNReal

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TreePolishGroup

/-- The length of the step at `n`. -/
def w (n : ℕ) : ℝ≥0 := 1 / ((n : ℝ≥0) + 2)

theorem w_pos (n : ℕ) : 0 < w n := by unfold w; positivity

theorem w_anti : Antitone w := fun a b h ↦ by
  unfold w
  gcongr

theorem w_le_one (n : ℕ) : w n ≤ 1 := by
  unfold w
  rw [div_le_one (by positivity)]
  exact le_trans (by norm_num) (le_add_of_nonneg_left zero_le)

/-- Finite sequences with a distinguished last step. -/
abbrev Node := Finset ℕ × ℕ

/-- The index set of the sequence group. -/
abbrev Idx := Node ⊕ Finset ℕ

/-- The total length of a finite set of steps. -/
def len (b : Finset ℕ) : ℝ := ∑ n ∈ b, (w n : ℝ)

/-- The weight of a coordinate. -/
def wt : Idx → ℝ
  | .inl s => w s.2
  | .inr b => |1 - len b| + (b.sup w : ℝ≥0)

theorem le_wt_inr {b : Finset ℕ} {n : ℕ} (h : n ∈ b) : (w n : ℝ) ≤ wt (.inr b) := by
  have : w n ≤ b.sup w := Finset.le_sup h
  have h2 : (w n : ℝ) ≤ (b.sup w : ℝ≥0) := by exact_mod_cast this
  exact h2.trans (le_add_of_nonneg_left (abs_nonneg _))

theorem wt_empty : wt (.inr ∅) = 1 := by simp [wt, len]

theorem wt_pos (i : Idx) : 0 < wt i := by
  rcases i with s | b
  · exact_mod_cast w_pos s.2
  · rcases b.eq_empty_or_nonempty with rfl | ⟨n, hn⟩
    · rw [wt_empty]; exact one_pos
    · exact lt_of_lt_of_le (by exact_mod_cast w_pos n) (le_wt_inr hn)

/-- The node is an initial segment of the finite set. -/
def Below (s : Node) (b : Finset ℕ) : Prop := s.2 ∈ b ∧ s.1 = b.filter (· < s.2)

/-- The ambient space of summable families. -/
abbrev E := lp (fun _ : Idx ↦ ℝ) 1

theorem summable_abs (x : E) : Summable fun i ↦ |x i| := by
  simpa using (lp.memℓp x).summable (by simp)

theorem norm_eq (x : E) : ‖x‖ = ∑' i, |x i| := by
  simpa using lp.norm_eq_tsum_rpow (p := 1) (by simp) x

theorem summable_coef {a : Idx → ℝ} {C : ℝ} (h : ∀ i, |a i| ≤ C) (x : E) :
    Summable fun i ↦ a i * x i := by
  refine Summable.of_norm_bounded ((summable_abs x).mul_left C) fun i ↦ ?_
  rw [Real.norm_eq_abs, abs_mul]
  exact mul_le_mul_of_nonneg_right (h i) (abs_nonneg _)

/-- The functional with a bounded coefficient family. -/
def func (a : Idx → ℝ) (C : ℝ) (h : ∀ i, |a i| ≤ C) : E →L[ℝ] ℝ :=
  LinearMap.mkContinuous
    { toFun := fun x ↦ ∑' i, a i * x i
      map_add' := fun x y ↦ by
        rw [← (summable_coef h x).tsum_add (summable_coef h y)]
        simp [mul_add]
      map_smul' := fun c x ↦ by
        rw [RingHom.id_apply, smul_eq_mul, ← tsum_mul_left]
        congr 1; ext i; simp; ring } C fun x ↦ by
    change ‖∑' i, a i * x i‖ ≤ C * ‖x‖
    rw [norm_eq, ← tsum_mul_left]
    refine tsum_of_norm_bounded ((summable_abs x).mul_left C).hasSum fun i ↦ ?_
    rw [Real.norm_eq_abs, abs_mul]
    exact mul_le_mul_of_nonneg_right (h i) (abs_nonneg _)

theorem func_apply (a : Idx → ℝ) (C : ℝ) (h : ∀ i, |a i| ≤ C) (x : E) :
    func a C h x = ∑' i, a i * x i := rfl

theorem func_single (a : Idx → ℝ) (C : ℝ) (h : ∀ i, |a i| ≤ C) (i : Idx) (r : ℝ) :
    func a C h (lp.single 1 i r) = a i * r := by
  rw [func_apply, tsum_eq_single i]
  · simp
  · intro j hj
    rw [lp.single_apply_ne _ _ _ hj, mul_zero]

/-- The integers inside the real line. -/
def intSub : AddSubgroup ℝ := (Int.castAddHom ℝ).range

theorem mem_intSub {r : ℝ} : r ∈ intSub ↔ ∃ m : ℤ, (m : ℝ) = r := Iff.rfl

theorem isClosed_intSub : IsClosed (intSub : Set ℝ) := by
  have : (intSub : Set ℝ) = range ((↑) : ℤ → ℝ) := by
    ext r; exact Iff.rfl
  rw [this]
  exact Int.isClosedEmbedding_coe_real.isClosed_range

theorem one_mem_intSub : (1 : ℝ) ∈ intSub := ⟨1, by simp⟩

open Classical in
/-- The coefficients of the functional belonging to a node. -/
def psiC (s : Node) : Idx → ℝ
  | .inl t => if t = s then 1 / (w s.2 : ℝ) else 0
  | .inr b => if Below s b then -1 / wt (.inr b) else 0

theorem psiC_le (s : Node) (i : Idx) : |psiC s i| ≤ 1 / (w s.2 : ℝ) := by
  have hw : (0 : ℝ) < w s.2 := by exact_mod_cast w_pos s.2
  rcases i with t | b
  · by_cases h : t = s
    · simp [psiC, h]
    · simp [psiC, h]
  · by_cases h : Below s b
    · simp only [psiC, h, ite_true, abs_div, abs_neg, abs_one, abs_of_pos (wt_pos (.inr b))]
      exact one_div_le_one_div_of_le hw (le_wt_inr h.1)
    · simp [psiC, h]

/-- The coefficients of the last functional. -/
def phiC : Idx → ℝ
  | .inl _ => 1
  | .inr b => (1 - len b) / wt (.inr b)

theorem phiC_le (i : Idx) : |phiC i| ≤ 1 := by
  rcases i with t | b
  · simp [phiC]
  · simp only [phiC, abs_div, abs_of_pos (wt_pos (.inr b))]
    rw [div_le_one (wt_pos _)]
    exact le_add_of_nonneg_right (NNReal.coe_nonneg _)

/-- The functional belonging to a node. -/
def psi (s : Node) : E →L[ℝ] ℝ := func (psiC s) _ (psiC_le s)

/-- The last functional. -/
def phi : E →L[ℝ] ℝ := func phiC 1 phiC_le

/-- Summable families whose coordinates are integral multiples of the weights. -/
def intLat : AddSubgroup E where
  carrier := {x | ∀ i, x i / wt i ∈ intSub}
  zero_mem' := fun i ↦ by simp
  add_mem' := fun {x y} hx hy i ↦ by
    simpa [add_div] using intSub.add_mem (hx i) (hy i)
  neg_mem' := fun {x} hx i ↦ by
    simpa [neg_div] using intSub.neg_mem (hx i)

theorem isClosed_intLat : IsClosed (intLat : Set E) := by
  have : (intLat : Set E) = ⋂ i, {x : E | x i / wt i ∈ (intSub : Set ℝ)} := by
    ext x; simp [intLat]
  rw [this]
  refine isClosed_iInter fun i ↦ isClosed_intSub.preimage ?_
  exact ((lp.lipschitzWith_one_eval 1 i).continuous).div_const _

theorem single_mem (i : Idx) : lp.single 1 i (wt i) ∈ intLat := by
  intro j
  by_cases h : j = i
  · subst h
    simpa [(wt_pos j).ne'] using one_mem_intSub
  · rw [lp.single_apply_ne _ _ _ h, zero_div]
    exact intSub.zero_mem

theorem psi_term_mem {x : E} (hx : x ∈ intLat) (s : Node) (i : Idx) :
    psiC s i * x i ∈ intSub := by
  rcases i with t | b
  · by_cases h : t = s
    · subst h
      have := hx (.inl t)
      simpa [psiC, wt, div_eq_inv_mul] using this
    · simp [psiC, h]
  · by_cases h : Below s b
    · have := intSub.neg_mem (hx (.inr b))
      simp only [psiC, h, ite_true]
      convert! this using 1
      ring
    · simp [psiC, h]

theorem psi_mem {x : E} (hx : x ∈ intLat) (s : Node) : psi s x ∈ intSub :=
  tsum_mem isClosed_intSub (psi_term_mem hx s)

/-- The coordinates reaching below `N`. -/
def Meets (N : ℕ) : Idx → Prop
  | .inl s => ∃ k ∈ insert s.2 s.1, k < N
  | .inr b => b = ∅ ∨ ∃ k ∈ b, k < N

theorem eventually_meets (i : Idx) : ∀ᶠ N in atTop, Meets N i := by
  rcases i with s | b
  · filter_upwards [eventually_gt_atTop s.2] with N hN
    exact ⟨s.2, Finset.mem_insert_self _ _, hN⟩
  · rcases b.eq_empty_or_nonempty with rfl | ⟨n, hn⟩
    · exact .of_forall fun _ ↦ .inl rfl
    · filter_upwards [eventually_gt_atTop n] with N hN
      exact .inr ⟨n, hn, hN⟩

theorem w_le_wt_of_meets {N : ℕ} {b : Finset ℕ} (h : Meets N (.inr b)) :
    (w N : ℝ) ≤ wt (.inr b) := by
  rcases h with rfl | ⟨k, hk, hkN⟩
  · rw [wt_empty]; exact_mod_cast w_le_one N
  · exact le_trans (by exact_mod_cast w_anti hkN.le) (le_wt_inr hk)

theorem meets_of_below {N : ℕ} {s : Node} {b : Finset ℕ} (h : Below s b)
    (hb : Meets N (.inr b)) : Meets N (.inl s) := by
  rcases hb with rfl | ⟨k, hk, hkN⟩
  · simp [Below] at h
  · rcases lt_or_ge k s.2 with hks | hks
    · refine ⟨k, Finset.mem_insert_of_mem ?_, hkN⟩
      rw [h.2]
      exact Finset.mem_filter.2 ⟨hk, hks⟩
    · exact ⟨s.2, Finset.mem_insert_self _ _, hks.trans_lt hkN⟩

theorem below_meets {N : ℕ} {s : Node} {b : Finset ℕ} (h : Below s b)
    (hs : Meets N (.inl s)) : Meets N (.inr b) := by
  obtain ⟨k, hk, hkN⟩ := hs
  refine .inr ⟨k, ?_, hkN⟩
  rcases Finset.mem_insert.1 hk with rfl | hk
  · exact h.1
  · rw [h.2] at hk
    exact (Finset.mem_filter.1 hk).1

theorem finite_support {x : E} (hx : x ∈ intLat) (N : ℕ) :
    {b : Finset ℕ | Meets N (.inr b) ∧ x (.inr b) ≠ 0}.Finite := by
  have hw : (0 : ℝ) < w N := by exact_mod_cast w_pos N
  have h1 := (summable_abs x).tendsto_cofinite_zero.eventually (gt_mem_nhds hw)
  have h2 : {i : Idx | ¬ |x i| < w N}.Finite := h1
  refine Set.Finite.subset (h2.preimage Sum.inr_injective.injOn) ?_
  rintro b ⟨hb, hxb⟩
  change ¬ _ < _
  rw [not_lt]
  obtain ⟨m, hm⟩ := hx (.inr b)
  have hm' : (m : ℝ) = x (.inr b) / wt (.inr b) := hm
  have hm0 : m ≠ 0 := by
    rintro rfl
    have := (div_eq_zero_iff.1 (by simpa using hm'.symm)).resolve_right (wt_pos _).ne'
    exact hxb this
  have hx' : x (.inr b) = m * wt (.inr b) := by
    rw [hm', div_mul_cancel₀ _ (wt_pos _).ne']
  rw [hx', abs_mul, abs_of_pos (wt_pos (.inr b))]
  have h3 : (1 : ℝ) ≤ |(m : ℝ)| := by exact_mod_cast Int.one_le_abs hm0
  calc (w N : ℝ) ≤ wt (.inr b) := w_le_wt_of_meets hb
    _ ≤ _ := le_mul_of_one_le_left (wt_pos _).le h3

theorem hasSum_below (b : Finset ℕ) (c : ℝ) [∀ s : Node, Decidable (Below s b)] :
    HasSum (fun s : Node ↦ if Below s b then c * w s.2 else 0) (c * len b) := by
  classical
  let j : ℕ → Node := fun n ↦ (b.filter (· < n), n)
  have hj : Function.Injective j := fun a a' h ↦ congrArg Prod.snd h
  have h1 : c * len b = ∑ s ∈ b.image j, if Below s b then c * (w s.2 : ℝ) else 0 := by
    rw [Finset.sum_image hj.injOn, len, Finset.mul_sum]
    refine Finset.sum_congr rfl fun n hn ↦ ?_
    rw [ite_eq_left ⟨hn, rfl⟩]
  rw [h1]
  refine hasSum_sum_of_ne_finset_zero fun s hs ↦ ite_eq_right fun h ↦ hs ?_
  exact Finset.mem_image.2 ⟨s.2, h.1, Prod.ext h.2.symm rfl⟩

theorem psi_eq (x : E) (s : Node) [∀ b, Decidable (Below s b)] :
    psi s x = x (.inl s) / w s.2 -
      ∑' b, if Below s b then x (.inr b) / wt (.inr b) else 0 := by
  classical
  have h := summable_coef (psiC_le s) x
  have h1 : Summable ((fun i ↦ psiC s i * x i) ∘ Sum.inl) := h.comp_injective Sum.inl_injective
  have h2 : Summable ((fun i ↦ psiC s i * x i) ∘ Sum.inr) := h.comp_injective Sum.inr_injective
  change ∑' i, psiC s i * x i = _
  rw [h1.tsum_sum h2, sub_eq_add_neg, ← tsum_neg]
  congr 1
  · rw [tsum_eq_single s]
    · simp [psiC, div_eq_inv_mul]
    · intro t ht
      simp [psiC, ht]
  · refine tsum_congr fun b ↦ ?_
    by_cases hb : Below s b
    · simp only [psiC, hb, ite_true]; ring
    · simp [psiC, hb]

theorem truncated_mem {x : E} (hx : x ∈ intLat) (h0 : ∀ s, psi s x = 0) (N : ℕ)
    [DecidablePred (Meets N)] :
    ∑' i, (if Meets N i then phiC i * x i else 0) ∈ intSub := by
  classical
  set B := (finite_support hx N).toFinset with hB
  have memB : ∀ b, b ∈ B ↔ Meets N (.inr b) ∧ x (.inr b) ≠ 0 := fun b ↦ by simp [hB]
  let c : Finset ℕ → ℝ := fun b ↦ x (.inr b) / wt (.inr b)
  have hr : HasSum ((fun i ↦ if Meets N i then phiC i * x i else 0) ∘ Sum.inr)
      (∑ b ∈ B, c b * (1 - len b)) := by
    have : ∑ b ∈ B, c b * (1 - len b) =
        ∑ b ∈ B, ((fun i ↦ if Meets N i then phiC i * x i else 0) ∘ Sum.inr) b := by
      refine Finset.sum_congr rfl fun b hb ↦ ?_
      simp only [Function.comp, ite_eq_left ((memB b).1 hb).1, phiC, c]
      ring
    rw [this]
    refine hasSum_sum_of_ne_finset_zero fun b hb ↦ ?_
    simp only [Function.comp]
    split_ifs with hm
    · have : x (.inr b) = 0 := by
        by_contra hne
        exact hb ((memB b).2 ⟨hm, hne⟩)
      rw [this, mul_zero]
    · rfl
  have hl : HasSum ((fun i ↦ if Meets N i then phiC i * x i else 0) ∘ Sum.inl)
      (∑ b ∈ B, c b * len b) := by
    have h1 := hasSum_sum fun b (_ : b ∈ B) ↦ hasSum_below b (c b)
    refine h1.congr_fun ?_
    intro s
    simp only [Function.comp]
    split_ifs with hm
    · have h2 := h0 s
      rw [psi_eq, sub_eq_zero, div_eq_iff (by exact_mod_cast (w_pos s.2).ne')] at h2
      rw [phiC, one_mul, h2, tsum_eq_sum (s := B), Finset.sum_mul]
      · exact Finset.sum_congr rfl fun b _ ↦ by split_ifs <;> simp [c]
      · intro b hb
        split_ifs with hsb
        · have : x (.inr b) = 0 := by
            by_contra hne
            exact hb ((memB b).2 ⟨below_meets hsb hm, hne⟩)
          rw [this, zero_div]
        · rfl
    · refine (Finset.sum_eq_zero fun b hb ↦ ite_eq_right fun hsb ↦ hm ?_).symm
      exact meets_of_below hsb ((memB b).1 hb).1
  rw [(hl.sum hr).tsum_eq, ← Finset.sum_add_distrib]
  refine sum_mem fun b _ ↦ ?_
  have : c b * len b + c b * (1 - len b) = c b := by ring
  rw [this]
  exact hx (.inr b)

/-- If all the node functionals vanish at an integral family, the last functional takes an
integral value there. -/
theorem phi_mem {x : E} (hx : x ∈ intLat) (h0 : ∀ s, psi s x = 0) : phi x ∈ intSub := by
  classical
  have ht : Tendsto (fun N ↦ ∑' i, (if Meets N i then phiC i * x i else 0)) atTop
      (𝓝 (∑' i, phiC i * x i)) := by
    refine tendsto_tsum_of_dominated_convergence (summable_abs x) (fun i ↦ ?_)
      (.of_forall fun N i ↦ ?_)
    · refine tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_meets i] with N hN
      rw [ite_eq_left hN]
    · split_ifs
      · rw [Real.norm_eq_abs, abs_mul]
        exact mul_le_of_le_one_left (abs_nonneg _) (phiC_le i)
      · simp
  exact isClosed_intSub.mem_of_tendsto ht (.of_forall fun N ↦ truncated_mem hx h0 N)

/-- The common kernel of all the functionals. -/
def ker : AddSubgroup intLat where
  carrier := {x | phi x.val = 0 ∧ ∀ s, psi s x.val = 0}
  zero_mem' := by simp
  add_mem' := fun {x y} hx hy ↦ by
    refine ⟨?_, fun s ↦ ?_⟩
    · simp [hx.1, hy.1]
    · simp [hx.2 s, hy.2 s]
  neg_mem' := fun {x} hx ↦ by
    refine ⟨?_, fun s ↦ ?_⟩
    · simp [hx.1]
    · simp [hx.2 s]

instance isClosed_ker : IsClosed (ker : Set intLat) := by
  have : (ker : Set intLat) =
      {x | phi x.val = 0} ∩ ⋂ s, {x : intLat | psi s x.val = 0} := by
    ext x; simp [ker]
  rw [this]
  refine IsClosed.inter ?_ (isClosed_iInter fun s ↦ ?_)
  · exact isClosed_eq (phi.continuous.comp continuous_subtypeVal) continuous_const
  · exact isClosed_eq ((psi s).continuous.comp continuous_subtypeVal) continuous_const

instance : CompleteSpace intLat := isClosed_intLat.completeSpace_coe

instance : TopologicalSpace.SeparableSpace intLat := by
  classical
  let g : (Idx →₀ ℤ) → intLat := fun f ↦
    f.sum fun i m ↦ m • ⟨lp.single 1 i (wt i), single_mem i⟩
  refine ⟨range g, countable_range g, fun x ↦ ?_⟩
  choose m hm using x.property
  have h1 := lp.hasSum_single (p := 1) (by simp) x.val
  have h2 : HasSum (fun i ↦ m i • (⟨lp.single 1 i (wt i), single_mem i⟩ : intLat)) x := by
    refine (Topology.IsInducing.hasSum_iff (g := intLat.subtype) .subtypeVal _ _).1 ?_
    refine h1.congr_fun fun i ↦ ?_
    have h3 : x.val i = m i * wt i := by
      have : (m i : ℝ) = x.val i / wt i := hm i
      rw [this, div_mul_cancel₀ _ (wt_pos i).ne']
    ext j
    by_cases hj : j = i
    · subst hj; simp [h3]
    · simp [Pi.single_eq_of_ne hj]
  refine mem_closure_of_tendsto h2 (.of_forall fun t ↦ ⟨Finsupp.onFinset t
    (fun i ↦ if i ∈ t then m i else 0) (by simp +contextual), ?_⟩)
  simp only [g]
  rw [Finsupp.onFinset_sum _ (by simp)]
  exact Finset.sum_congr rfl fun i hi ↦ by simp [hi]

/-- The Polish group. -/
abbrev G := intLat ⧸ ker

instance : CompleteSpace G := inferInstance

instance : TopologicalSpace.SeparableSpace G :=
  (QuotientAddGroup.mk_surjective (s := ker)).denseRange.separableSpace
    continuous_quotient_mk'

end TopologyByExample.OpenProblems.Resolved.TreePolishGroup
