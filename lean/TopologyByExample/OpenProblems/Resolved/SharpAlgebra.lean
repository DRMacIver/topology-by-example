/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SharpSpace
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.TinyBundle071
import Mathlib.Topology.Algebra.Group.Basic

/-!
# The homeomorphism groups of uniquely homogeneous graphs

We determine when the homeomorphism group of a uniquely homogeneous graph is abelian or periodic,
and when the space is compact, separable, metrizable, countable dense homogeneous, bihomogeneous
or homeomorphic to a topological group.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace Cardinal
open scoped unitInterval NNReal

namespace TopologyByExample.SharpGraphs

/-- An uncountable separable space on which homeomorphisms act sharply transitively is not
countable dense homogeneous. -/
theorem not_cdh_of_uniquelyHomogeneous {X : Type} [TopologicalSpace X]
    (hX : UniquelyHomogeneousSpace X) [SeparableSpace X] (hu : Uncountable X) :
    ¬ CountableDenseHomogeneousSpace X := by
  intro hcdh
  obtain ⟨D, hD, hd⟩ := exists_countable_dense X
  have hne : Nonempty X := inferInstance
  let x₀ : X := Classical.arbitrary X
  choose g hg using fun x ↦ (hX.out x₀ x).exists
  let Γ : Subgroup (X ≃ₜ X) := Subgroup.closure (g '' D)
  have hΓ : (Γ : Set (X ≃ₜ X)).Countable :=
    SatD.countable_closure_subgroup (hD.image g)
  let D₁ : Set X := (fun γ : X ≃ₜ X ↦ γ x₀) '' Γ
  have hD₁ : D₁.Countable := hΓ.image _
  have hsub : D ⊆ D₁ := fun x hx ↦ ⟨g x, Subgroup.subset_closure ⟨x, hx, rfl⟩, hg x⟩
  obtain ⟨p, hp⟩ : ∃ p, p ∉ D₁ := by
    by_contra! h
    exact not_countable_iff.mpr hu (countable_univ_iff.mp (hD₁.mono fun x _ ↦ h x))
  obtain ⟨h, hh⟩ := hcdh.out D₁ (insert p D₁) hD₁ (hd.mono hsub) (hD₁.insert p)
    (hd.mono (hsub.trans (subset_insert _ _)))
  have h0 : x₀ ∈ insert p D₁ := .inr ⟨1, Γ.one_mem, rfl⟩
  rw [← hh] at h0
  obtain ⟨_, ⟨γ, hγ, rfl⟩, h1⟩ := h0
  have h2 : h * γ = 1 := (hX.out x₀ x₀).unique h1 rfl
  have h3 : h ∈ Γ := by
    rw [eq_inv_of_mul_eq_one_left h2]
    exact Γ.inv_mem hγ
  have h4 : p ∈ insert p D₁ := mem_insert _ _
  rw [← hh] at h4
  obtain ⟨_, ⟨δ, hδ, rfl⟩, h5⟩ := h4
  exact hp ⟨h * δ, Γ.mul_mem h3 hδ, h5⟩

private theorem admits_addSubgroup {E : Type} [TopologicalSpace E] [AddCommGroup E]
    [IsTopologicalAddGroup E] (H : AddSubgroup E) : AdmitsTopologicalGroupStructure H :=
  ⟨inferInstanceAs (Group (Multiplicative H)),
    inferInstanceAs (IsTopologicalGroup (Multiplicative H))⟩

/-- A space without a countable dense set is vacuously countable dense homogeneous. -/
theorem cdh_of_not_separable {X : Type} [TopologicalSpace X] (h : ¬ SeparableSpace X) :
    CountableDenseHomogeneousSpace X :=
  ⟨fun D _ hD hd _ _ ↦ (h ⟨D, hD, hd⟩).elim⟩

section

variable {F : Type} [NormedField F] [TrivialNorm F] [Countable F] [CompleteSpace F]
  {M' : Type} [AddCommGroup M'] [Module F M']
  [TopologicalSpace M'] [IsTopologicalAddGroup M'] [ContinuousConstSMul F M']
  [IsCompletelyMetrizableSpace M'] {M : Submodule F M'} [PathConnectedSpace M]
  {K U : Type} [Countable K] {k₀ : K}
  [AddCommGroup U] [Module F U] [TopologicalSpace U] [IsTopologicalAddGroup U] [T2Space U]
  [ContinuousConstSMul F U] [PathConnectedSpace U]
  {q : Quadratic F M U} {A : K → Type} {a : ∀ k, A k → M} {w : A k₀ → U}
  {S : Skeleton M K k₀ U q.Q a w} {refl : K → Prop}

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [IsTopologicalAddGroup M']
  [ContinuousConstSMul F M'] [IsCompletelyMetrizableSpace M'] [PathConnectedSpace ↥M]
  [Countable K] [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U]
  [PathConnectedSpace U] in
/-- Every point of the sheet is the visible coordinate of a point of the graph. -/
theorem exists_vis_eq (k : K) {v : Visible F M'} (hv : v ∈ Sheet S refl k) :
    ∃ x : Sharp S refl, vis k x.val = v := by
  classical
  refine ⟨mkPoint (update 0 k v) fun j ↦ ?_, by simp⟩
  by_cases h : j = k
  · subst h
    simpa using hv
  · simpa [h] using zero_mem_sheet j

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [IsTopologicalAddGroup M']
  [ContinuousConstSMul F M'] [IsCompletelyMetrizableSpace M'] [PathConnectedSpace ↥M]
  [Countable K] [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U]
  [PathConnectedSpace U] in
/-- The graph is uncountable. -/
theorem uncountable_sharp (S : Skeleton M K k₀ U q.Q a w) (refl : K → Prop) :
    Uncountable (Sharp S refl) := by
  choose r _ x hx _ h using fun s : I ↦ exists_near (refl := refl) S
    ((fun _ ↦ ((Pi.single 2 (Base.upTo s.val) : Fin 5 → Base F), 0)), 0)
    (right_mem_Ioc.mpr zero_lt_one)
  have hi : Injective fun s ↦ (⟨x s, hx s⟩ : Sharp S refl) := by
    intro s t hst
    have h1 : x s = x t := congrArg Subtype.val hst
    have h2 : ((x s).1 k₀).1 2 = ((x t).1 k₀).1 2 := by rw [h1]
    rw [(h s k₀).2, (h t k₀).2] at h2
    simp only [Pi.add_apply, Pi.single_eq_same, ne_eq, Fin.reduceEq, not_false_eq_true,
      Pi.single_eq_of_ne, add_zero] at h2
    exact Subtype.ext (upTo_injOn s.property t.property h2)
  have : Uncountable I := by
    rw [← not_countable_iff]
    intro h
    have h0 := Cardinal.le_aleph0_iff_set_countable.mpr (countable_coe_iff.mp h)
    rw [Cardinal.mk_Icc_real zero_lt_one] at h0
    exact Cardinal.aleph0_lt_continuum.not_ge h0
  exact hi.uncountable

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [IsCompletelyMetrizableSpace M']
  [PathConnectedSpace ↥M] [Countable K] [T2Space U] [PathConnectedSpace U] in
/-- The homeomorphism group is uncountable. -/
theorem not_countableHomeo (hc : Compatible q refl k₀) :
    ¬ CountableHomeomorphismGroup (Sharp S refl) := by
  intro h
  have := h.out
  have := uncountable_sharp S refl
  refine not_countable (α := Sharp S refl) (Injective.countable (f := move hc) fun x y h ↦ ?_)
  have := congrArg (fun f : Sharp S refl ≃ₜ Sharp S refl ↦ f origin) h
  simpa only [move_apply, act_origin] using this

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [IsTopologicalAddGroup M']
  [ContinuousConstSMul F M'] [IsCompletelyMetrizableSpace M'] [PathConnectedSpace ↥M]
  [Countable K] [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U]
  [PathConnectedSpace U] in
/-- The visible coordinates of the points of the graph are dense. -/
theorem mem_closure_vis (S : Skeleton M K k₀ U q.Q a w) (refl : K → Prop) (k : K)
    {v : Visible F M'} (hv : v.2 ∈ M) :
    v ∈ closure (range fun x : Sharp S refl ↦ vis k x.val) := by
  choose r hr x hx _ h using fun n : ℕ ↦ exists_near (refl := refl) S
    ((fun _ ↦ (v.1, ⟨v.2, hv⟩)), 0) (δ := 1 / ((n : ℝ) + 1))
    ⟨by positivity, by
      rw [div_le_one (by positivity)]
      linarith [n.cast_nonneg (α := ℝ)]⟩
  have hu : Tendsto (fun n : ℕ ↦ (Base.upTo (1 / ((n : ℝ) + 1) * r n) : Base F)) atTop (𝓝 0) := by
    refine squeeze_zero_norm (a := fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) (fun n ↦ ?_)
      tendsto_one_div_add_atTop_nhds_zero_nat
    have h0 : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    have h1 : 1 / ((n : ℝ) + 1) ≤ 1 := by
      rw [div_le_one (by positivity)]
      linarith [n.cast_nonneg (α := ℝ)]
    have h2 : 1 / ((n : ℝ) + 1) * r n ≤ 1 / ((n : ℝ) + 1) :=
      mul_le_of_le_one_right h0.le (hr n).2
    rw [Base.norm_upTo ⟨mul_nonneg h0.le (hr n).1, h2.trans h1⟩]
    exact h2
  refine mem_closure_of_tendsto (f := fun n ↦ vis k (x n)) (b := atTop) ?_
    (Eventually.of_forall fun n ↦ ⟨⟨x n, hx n⟩, rfl⟩)
  have e (n) : vis k (x n) = (v.1 +
      (Pi.single 1 (Base.upTo (1 / ((n : ℝ) + 1) * r n)) : Fin 5 → Base F), v.2) := by
    unfold vis
    rw [(h n k).2]
  simp only [e]
  refine Tendsto.prodMk_nhds ?_ tendsto_const_nhds
  have h1 := ((continuous_single (A := fun _ : Fin 5 ↦ Base F) 1).tendsto 0).comp hu
  rw [Pi.single_zero] at h1
  simpa using h1.const_add v.1

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [IsTopologicalAddGroup M']
  [ContinuousConstSMul F M'] [PathConnectedSpace ↥M] [Countable K] [IsTopologicalAddGroup U]
  [T2Space U] [ContinuousConstSMul F U] [PathConnectedSpace U] in
/-- The space is not compact. -/
theorem not_compactSpace (S : Skeleton M K k₀ U q.Q a w) (refl : K → Prop) :
    ¬ CompactSpace (Sharp S refl) := by
  intro hcomp
  obtain ⟨j, hj, hjc, hji⟩ := exists_cantor_unit
  have hc : Continuous fun z ↦ (Base.upTo (j z) : Base F) :=
    (continuous_upTo.comp hjc).congr fun z ↦ by
      rw [comp_apply, projIcc_of_mem _ (hj z)]
  have hcs (i : Fin 5) : Continuous fun z ↦ (Pi.single i (Base.upTo (j z)) : Fin 5 → Base F) :=
    (continuous_single (A := fun _ : Fin 5 ↦ Base F) i).comp hc
  have hinj {z z'} (h : (Base.upTo (j z) : Base F) = Base.upTo (j z')) : z = z' :=
    hji (upTo_injOn (hj z) (hj z') h)
  obtain ⟨z, -, -, h⟩ := S.escapes k₀
    (fun z ↦ ((fun _ ↦ ((Pi.single 1 (Base.upTo (j z)) : Fin 5 → Base F), 0)), 0))
    (fun z ↦ ((Pi.single 2 (Base.upTo (j z)) : Fin 5 → Base F), 0))
    (continuous_to_ambient (fun _ ↦ hcs 1) (fun _ ↦ continuous_const (y := (0 : M')))
      (continuous_const (y := (0 : U))))
    ((hcs 2).prodMk continuous_const)
    (fun k z z' h ↦ hinj (by
      have := congrFun (Prod.ext_iff.mp h).1 1
      simpa [vis] using this))
    (fun t z z' h ↦ hinj (by
      have := congrFun (Prod.ext_iff.mp h).1 2
      simpa [vis] using this))
  have hcl : IsClosed (range fun x : Sharp S refl ↦ vis k₀ x.val) :=
    (isCompact_range ((continuous_vis k₀).comp continuous_subtypeVal)).isClosed
  have hm := mem_closure_vis S refl k₀
    (v := ((Pi.single 2 (Base.upTo (j z)) : Fin 5 → Base F), 0)) M.zero_mem
  rw [hcl.closure_eq] at hm
  obtain ⟨x, hx⟩ := hm
  refine h ?_
  change vis k₀ x.val = _ at hx
  rw [← hx]
  exact sheet_subset_span k₀ (x.property.1 k₀)

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [IsTopologicalAddGroup M']
  [ContinuousConstSMul F M'] [PathConnectedSpace ↥M] [Countable K] [IsTopologicalAddGroup U]
  [T2Space U] [ContinuousConstSMul F U] [PathConnectedSpace U] in
/-- The graph is not separable if one of the visible factors is not. -/
theorem not_separableSpace (S : Skeleton M K k₀ U q.Q a w) (refl : K → Prop)
    (h : ¬ SeparableSpace M) : ¬ SeparableSpace (Sharp S refl) := by
  intro hs
  have h1 : IsSeparable (range fun x : Sharp S refl ↦ vis k₀ x.val) :=
    isSeparable_range ((continuous_vis k₀).comp continuous_subtypeVal)
  have h2 : IsSeparable (Prod.snd '' closure (range fun x : Sharp S refl ↦ vis k₀ x.val)) :=
    h1.closure.image continuous_snd
  have h3 : IsSeparable (M : Set M') := h2.mono fun m hm ↦
    ⟨(0, m), mem_closure_vis S refl k₀ hm, rfl⟩
  let := upgradeIsCompletelyMetrizable M'
  exact h h3.separableSpace

/-! ### Algebraic properties -/

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [IsTopologicalAddGroup M']
  [ContinuousConstSMul F M'] [IsCompletelyMetrizableSpace M'] [PathConnectedSpace ↥M]
  [Countable K] [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U]
  [PathConnectedSpace U] in
theorem sign_of_not_refl {x : Sharp S refl} {k : K} (h : ¬ refl k) : sign x k = 1 := by
  rcases sign_eq x k with ⟨-, e⟩ | ⟨hr, -⟩
  · exact e
  · exact (h hr).elim

omit [T2Space U] in
/-- Without reflections the homeomorphism group is abelian. -/
theorem abelian (hc : Compatible q refl k₀) (ha : Anchored S refl) (hr : ∀ k, ¬ refl k) :
    AbelianHomeomorphismGroup (Sharp S refl) := by
  refine ⟨fun f g ↦ ?_⟩
  rw [eq_move hc ha f, eq_move hc ha g]
  ext1 x
  refine sharp_ext fun k ↦ ?_
  simp only [Homeomorph.trans_apply, move_apply, vis_act, sign_of_not_refl (hr k), one_smul]
  exact add_right_comm _ _ _

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [IsTopologicalAddGroup M']
  [ContinuousConstSMul F M'] [IsCompletelyMetrizableSpace M'] [PathConnectedSpace ↥M]
  [Countable K] [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U]
  [PathConnectedSpace U] in
theorem theta_mem_sheet {k : K} (h : refl k) : (theta : Visible F M') ∈ Sheet S refl k :=
  .inr ⟨h, by simp⟩

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [IsCompletelyMetrizableSpace M']
  [PathConnectedSpace ↥M] [Countable K] [T2Space U] [PathConnectedSpace U] in
/-- A reflection makes the homeomorphism group nonabelian, unless the characteristic is two. -/
theorem not_abelian (hc : Compatible q refl k₀) {k : K} (hr : refl k) (h2 : (2 : F) ≠ 0) :
    ¬ AbelianHomeomorphismGroup (Sharp S refl) := by
  intro hab
  obtain ⟨v, hv, hv0⟩ := exists_mem_ne_zero S k
  obtain ⟨x, hx⟩ := exists_vis_eq (S := S) (refl := refl) k (theta_mem_sheet hr)
  obtain ⟨y, hy⟩ := exists_vis_eq (S := S) (refl := refl) k (.inl hv)
  have h := congrArg (fun f : Sharp S refl ≃ₜ Sharp S refl ↦ vis k (f origin).val)
    (hab.out (move hc x) (move hc y))
  have hsx : sign x k = -1 := by
    rcases sign_eq x k with ⟨h, -⟩ | ⟨-, -, e⟩
    · exact (S.theta_notMem k (hx ▸ h)).elim
    · exact e
  have hsy : sign y k = 1 := by
    unfold sign
    rw [ite_eq_left (hy.symm ▸ hv)]
  simp only [Homeomorph.trans_apply, move_apply, act_origin, vis_act, hsx, hsy, hx, hy, one_smul,
    neg_one_smul] at h
  have h3 : (2 : F) • v = 0 := by
    rw [two_smul]
    have := sub_eq_zero.mpr h
    rw [← this]
    abel
  exact hv0 ((smul_eq_zero.mp h3).resolve_left h2)

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [IsTopologicalAddGroup M']
  [ContinuousConstSMul F M'] [IsCompletelyMetrizableSpace M'] [PathConnectedSpace ↥M]
  [Countable K] [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U]
  [PathConnectedSpace U] in
private theorem act_twice_iterate (x y : Sharp S refl) (k : K) (n : ℕ) :
    vis k (((act x)^[2])^[n] y).val =
      vis k y.val + (n : F) • ((sign x k + 1) • vis k x.val) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [iterate_succ_apply']
    change vis k (act x (act x _)).val = _
    rw [vis_act, vis_act, ih, smul_add, smul_smul, sign_sq, one_smul, Nat.cast_succ, add_smul
      (n : F), one_smul, add_smul (sign x k), one_smul]
    abel

omit [T2Space U] in
/-- In positive characteristic the homeomorphism group is periodic. -/
theorem torsion (hc : Compatible q refl k₀) (ha : Anchored S refl) {n : ℕ} (hn : 0 < n)
    (h : (n : F) = 0) : TorsionHomeomorphismGroup (Sharp S refl) := by
  refine ⟨fun f ↦ ⟨2 * n, by positivity, funext fun x ↦ ?_⟩⟩
  rw [eq_move hc ha f, iterate_mul]
  refine sharp_ext fun k ↦ ?_
  refine (act_twice_iterate (f origin) x k n).trans ?_
  rw [h, zero_smul, add_zero, id]

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [IsCompletelyMetrizableSpace M']
  [PathConnectedSpace ↥M] [Countable K] [T2Space U] [PathConnectedSpace U] in
/-- In characteristic zero the homeomorphism group is not periodic. -/
theorem not_torsion (hc : Compatible q refl k₀) [CharZero F] :
    ¬ TorsionHomeomorphismGroup (Sharp S refl) := by
  intro ht
  obtain ⟨v, hv, hv0⟩ := exists_mem_ne_zero S k₀
  obtain ⟨x, hx⟩ := exists_vis_eq (S := S) (refl := refl) k₀ (.inl hv)
  obtain ⟨n, hn, h⟩ := ht.out (move hc x)
  have hs : sign x k₀ = 1 := by
    unfold sign
    rw [ite_eq_left (hx.symm ▸ hv)]
  have h1 : ((act x)^[2])^[n] origin = origin := by
    rw [← iterate_mul, mul_comm, iterate_mul]
    change ((move hc x)^[n])^[2] origin = origin
    rw [h, iterate_id, id]
  have h2 := act_twice_iterate x origin k₀ n
  rw [h1, vis_origin, hs, hx, zero_add, smul_smul, eq_comm] at h2
  have h3 := (smul_eq_zero.mp h2).resolve_right hv0
  rw [one_add_one_eq_two] at h3
  exact mul_ne_zero (Nat.cast_ne_zero.mpr hn.ne') two_ne_zero h3

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [IsCompletelyMetrizableSpace M']
  [PathConnectedSpace ↥M] [Countable K] [T2Space U] [PathConnectedSpace U] in
/-- In characteristic two any two points are interchanged by a homeomorphism. -/
theorem bihomogeneous (hc : Compatible q refl k₀) (hr : ∀ k, ¬ refl k) (h2 : (2 : F) = 0) :
    BihomogeneousSpace (Sharp S refl) := by
  have two (v : Visible F M') : v + v = 0 := by rw [← two_smul F, h2, zero_smul]
  have hB (x : Sharp S refl) (k : K) : vis k x.val ∈ S.B k :=
    (x.property.1 k).resolve_right fun h ↦ hr k h.1
  refine ⟨fun x y ↦ ?_⟩
  let z : Sharp S refl := mkPoint (fun k ↦ vis k x.val + vis k y.val)
    fun k ↦ .inl (add_mem (hB x k) (hB y k))
  refine ⟨move hc z, sharp_ext fun k ↦ ?_, sharp_ext fun k ↦ ?_⟩
  · rw [move_apply, vis_act, sign_of_not_refl (hr k), one_smul]
    change vis k x.val + (vis k x.val + vis k y.val) = _
    rw [← add_assoc, two, zero_add]
  · rw [move_apply, vis_act, sign_of_not_refl (hr k), one_smul]
    change vis k y.val + (vis k x.val + vis k y.val) = _
    rw [add_left_comm, two, add_zero]

omit [T2Space U] in
/-- In other characteristics the space is not bihomogeneous. -/
theorem not_bihomogeneous (hc : Compatible q refl k₀) (ha : Anchored S refl) (h2 : (2 : F) ≠ 0) :
    ¬ BihomogeneousSpace (Sharp S refl) := by
  intro hb
  obtain ⟨v, hv, hv0⟩ := exists_mem_ne_zero S k₀
  obtain ⟨x, hx⟩ := exists_vis_eq (S := S) (refl := refl) k₀ (.inl hv)
  obtain ⟨h, h0, h1⟩ := hb.out origin x
  have hs : sign x k₀ = 1 := by
    unfold sign
    rw [ite_eq_left (hx.symm ▸ hv)]
  rw [eq_move hc ha h, h0, move_apply] at h1
  have h3 := congrArg (fun y : Sharp S refl ↦ vis k₀ y.val) h1
  simp only [vis_act, hs, one_smul, hx, vis_origin] at h3
  rw [← two_smul F] at h3
  exact hv0 ((smul_eq_zero.mp h3).resolve_left h2)

omit [TrivialNorm F] [Countable F] [CompleteSpace F] [ContinuousConstSMul F M']
  [IsCompletelyMetrizableSpace M'] [PathConnectedSpace ↥M] [Countable K] [T2Space U]
  [ContinuousConstSMul F U] [PathConnectedSpace U] in
/-- Without reflections and with a vanishing quadratic function the graph is a topological
group. -/
theorem admitsTopologicalGroup (hr : ∀ k, ¬ refl k) (hq : ∀ m, q.Q m = 0) :
    AdmitsTopologicalGroupStructure (Sharp S refl) := by
  have hB {x : Ambient F M K U} (hx : x ∈ graph S refl) (k : K) : vis k x ∈ S.B k :=
    (hx.1 k).resolve_right fun h ↦ hr k h.1
  let H : AddSubgroup (Ambient F M K U) :=
    { carrier := graph S refl
      zero_mem' := origin_val (S := S) (refl := refl) ▸ (origin : Sharp S refl).property
      add_mem' := fun {x y} hx hy ↦ ⟨fun k ↦ .inl (add_mem (hB hx k) (hB hy k)), by
        have : vis k₀ (x + y) = vis k₀ x + vis k₀ y := rfl
        rw [Prod.snd_add, hx.2, hy.2, this, map_add, hq, hq, hq]
        abel⟩
      neg_mem' := fun {x} hx ↦ ⟨fun k ↦ .inl (neg_mem (hB hx k)), by
        have : vis k₀ (-x) = -vis k₀ x := rfl
        rw [Prod.snd_neg, hx.2, this, map_neg, hq, hq]
        abel⟩ }
  exact admits_addSubgroup H

omit [T2Space U] in
/-- If two sequences tend to the base point, but the values of the first homeomorphisms at the
second points do not, then the space carries no topological group structure. -/
theorem not_admitsTopologicalGroup (hc : Compatible q refl k₀) (ha : Anchored S refl)
    (hr : ∀ k, ¬ refl k) {s t : ℕ → Sharp S refl} (hs : Tendsto s atTop (𝓝 origin))
    (ht : Tendsto t atTop (𝓝 origin)) (hst : ¬ Tendsto (fun n ↦ act (s n) (t n)) atTop
      (𝓝 origin)) : ¬ AdmitsTopologicalGroupStructure (Sharp S refl) := by
  rintro ⟨hG, hT⟩
  let e : Sharp S refl := 1
  have hab {x y z : Sharp S refl} : act x (act y z) = act y (act x z) :=
    sharp_ext fun k ↦ by
      simp only [vis_act, sign_of_not_refl (hr k), one_smul]
      exact add_right_comm _ _ _
  have key (x y : Sharp S refl) : act e x * act e y = act e (act x y) := by
    have h1 : Homeomorph.mulLeft (act e x) = move hc x := by
      refine ((uniquelyHomogeneous hc ha).out e (act e x)).unique ?_ ?_
      · exact mul_one _
      · change act x e = act e x
        conv_lhs => rw [← act_origin e]
        rw [hab, act_origin]
    change Homeomorph.mulLeft (act e x) (act e y) = _
    rw [h1, move_apply, hab]
  have h1 {u : ℕ → Sharp S refl} (hu : Tendsto u atTop (𝓝 origin)) :
      Tendsto (fun n ↦ act e (u n)) atTop (𝓝 1) := by
    have := ((move hc e).continuous.tendsto origin).comp hu
    rwa [move_apply, act_origin] at this
  have h2 := (h1 hs).mul (h1 ht)
  rw [mul_one] at h2
  simp only [key] at h2
  refine hst ?_
  have h3 := ((move hc e).symm.continuous.tendsto _).comp h2
  have h4 : (move hc e).symm (1 : Sharp S refl) = origin := by
    rw [Homeomorph.symm_apply_eq, move_apply, act_origin]
  rw [h4] at h3
  refine h3.congr fun n ↦ ?_
  exact (move hc e).symm_apply_apply _

end

end TopologyByExample.SharpGraphs
