/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Skeleton
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Uniquely homogeneous graphs

The graph of a quadratic function over the subspaces of the diagonal construction is a uniquely
homogeneous space. A visible coordinate may also be reflected: in this case the subspace is
replaced by its union with one translate. We describe all homeomorphisms explicitly.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace Cardinal
open scoped unitInterval NNReal

namespace TopologyByExample.SharpGraphs

/-- A quadratic function on `M` with values in `U`, given with its polar form. The polar form is
continuous in the second variable. -/
structure Quadratic (F M U : Type) [Field F] [AddCommGroup M] [Module F M] [TopologicalSpace M]
    [AddCommGroup U] [Module F U] [TopologicalSpace U] where
  /-- The function. -/
  Q : M → U
  /-- The polar form. -/
  polar : M → M → U
  /-- The polar form is continuous in the second variable. -/
  continuous_polar : ∀ a, Continuous (polar a)
  /-- The defining property of the polar form. -/
  map_add : ∀ a c, Q (a + c) = Q a + Q c + polar a c
  /-- The function is homogeneous of degree two. -/
  map_smul : ∀ (t : F) a, Q (t • a) = (t * t) • Q a

namespace Quadratic

variable {F M U : Type} [Field F] [AddCommGroup M] [Module F M] [TopologicalSpace M]
  [AddCommGroup U] [Module F U] [TopologicalSpace U]

theorem map_zero (q : Quadratic F M U) : q.Q 0 = 0 := by
  have := q.map_smul 0 0
  simpa using this

/-- The zero function. -/
def zero : Quadratic F M U where
  Q _ := 0
  polar _ _ := 0
  continuous_polar _ := continuous_const
  map_add _ _ := by simp
  map_smul _ _ := by simp

end Quadratic

section

variable {F : Type} [NormedField F]
  {M' : Type} [AddCommGroup M'] [Module F M'] [TopologicalSpace M'] {M : Submodule F M'}
  {K U : Type} {k₀ : K} [AddCommGroup U] [Module F U] [TopologicalSpace U]
  {q : Quadratic F M U} {A : K → Type} {a : ∀ k, A k → M} {w : A k₀ → U}

/-- The visible part of the graph in one coordinate. If the coordinate is reflected, a translate
is added to the subspace. -/
def Sheet (S : Skeleton M K k₀ U q.Q a w) (refl : K → Prop) (k : K) : Set (Visible F M') :=
  {v | v ∈ S.B k ∨ refl k ∧ v - theta ∈ S.B k}

/-- The graph as a subset of the ambient space. -/
def graph (S : Skeleton M K k₀ U q.Q a w) (refl : K → Prop) : Set (Ambient F M K U) :=
  {e | (∀ k, vis k e ∈ Sheet S refl k) ∧ e.2 = q.Q (e.1 k₀).2 + S.lam (vis k₀ e)}

/-- The space obtained from the diagonal construction. -/
abbrev Sharp (S : Skeleton M K k₀ U q.Q a w) (refl : K → Prop) : Type := ↥(graph S refl)

variable {S : Skeleton M K k₀ U q.Q a w} {refl : K → Prop}

theorem sheet_mem_snd {k : K} {v : Visible F M'} (hv : v ∈ Sheet S refl k) : v.2 ∈ M := by
  rcases hv with h | ⟨-, h⟩
  · exact S.mem_of_mem k v h
  · have := S.mem_of_mem k _ h
    simpa using this

/-- Points of the graph are determined by their visible coordinates. -/
theorem sharp_ext {x y : Sharp S refl} (h : ∀ k, vis k x.val = vis k y.val) : x = y := by
  have h1 : x.val.1 = y.val.1 := funext fun k ↦ vis_inj (h k)
  exact Subtype.ext (Prod.ext h1 (by rw [x.property.2, y.property.2, h1, h k₀]))

/-- The point of the graph with given visible coordinates. -/
noncomputable def mkPoint (v : K → Visible F M') (hv : ∀ k, v k ∈ Sheet S refl k) : Sharp S refl :=
  ⟨(fun k ↦ ((v k).1, ⟨(v k).2, sheet_mem_snd (hv k)⟩),
    q.Q ⟨(v k₀).2, sheet_mem_snd (hv k₀)⟩ + S.lam (v k₀)), hv, rfl⟩

@[simp] theorem vis_mkPoint (v : K → Visible F M') (hv : ∀ k, v k ∈ Sheet S refl k) (k : K) :
    vis k (mkPoint v hv).val = v k := rfl

theorem zero_mem_sheet (k : K) : (0 : Visible F M') ∈ Sheet S refl k := .inl (zero_mem _)

/-- The base point. -/
noncomputable def origin : Sharp S refl := mkPoint 0 fun k ↦ zero_mem_sheet k

@[simp] theorem vis_origin (k : K) : vis k (origin : Sharp S refl).val = 0 := rfl

theorem origin_val : (origin : Sharp S refl).val = 0 := by
  refine Prod.ext (funext fun k ↦ rfl) ?_
  change q.Q 0 + S.lam 0 = 0
  rw [q.map_zero, _root_.map_zero, add_zero]

/-- The sign with which the homeomorphism belonging to `x` acts on a coordinate. -/
noncomputable def sign (x : Sharp S refl) (k : K) : F := by
  classical
  exact if vis k x.val ∈ S.B k then 1 else -1

theorem sign_eq (x : Sharp S refl) (k : K) :
    (vis k x.val ∈ S.B k ∧ sign x k = 1) ∨
      (refl k ∧ vis k x.val - theta ∈ S.B k ∧ sign x k = -1) := by
  unfold sign
  by_cases h : vis k x.val ∈ S.B k
  · exact .inl ⟨h, ite_eq_left h⟩
  · exact .inr ⟨(x.property.1 k).resolve_left h |>.1, (x.property.1 k).resolve_left h |>.2,
      ite_eq_right h⟩

theorem sign_sq (x : Sharp S refl) (k : K) : sign x k * sign x k = 1 := by
  rcases sign_eq x k with ⟨-, h⟩ | ⟨-, -, h⟩ <;> simp [h]

/-- The reflected or translated sheet is the same sheet. -/
theorem act_mem (x : Sharp S refl) (k : K) {v : Visible F M'} (hv : v ∈ Sheet S refl k) :
    sign x k • v + vis k x.val ∈ Sheet S refl k := by
  rcases sign_eq x k with ⟨h, e⟩ | ⟨hr, h, e⟩ <;> rw [e]
  · rcases hv with hv | ⟨hr, hv⟩
    · exact .inl (by simpa using add_mem hv h)
    · refine .inr ⟨hr, ?_⟩
      convert add_mem hv h using 1
      rw [one_smul]
      abel
  · rcases hv with hv | ⟨-, hv⟩
    · refine .inr ⟨hr, ?_⟩
      convert sub_mem h hv using 1
      rw [neg_one_smul]
      abel
    · refine .inl ?_
      convert sub_mem h hv using 1
      rw [neg_one_smul]
      abel

/-- The hypothesis on reflections: the distinguished coordinate is reflected only if the quadratic
function vanishes. -/
def Compatible (q : Quadratic F M U) (refl : K → Prop) (k₀ : K) : Prop :=
  refl k₀ → (∀ a, q.Q a = 0) ∧ ∀ a c, q.polar a c = 0

/-- The homeomorphism belonging to `x`, as a map. -/
noncomputable def act (x : Sharp S refl) (y : Sharp S refl) : Sharp S refl :=
  mkPoint (fun k ↦ sign x k • vis k y.val + vis k x.val) fun k ↦ act_mem x k (y.property.1 k)

@[simp] theorem vis_act (x y : Sharp S refl) (k : K) :
    vis k (act x y).val = sign x k • vis k y.val + vis k x.val := rfl

theorem act_snd (hc : Compatible q refl k₀) (x y : Sharp S refl) :
    (act x y).val.2 = sign x k₀ • y.val.2 + q.polar (x.val.1 k₀).2 (y.val.1 k₀).2 + x.val.2 := by
  have h1 : (act x y).val.2 = q.Q (sign x k₀ • (y.val.1 k₀).2 + (x.val.1 k₀).2) +
      S.lam (sign x k₀ • vis k₀ y.val + vis k₀ x.val) := rfl
  rw [h1, y.property.2, x.property.2, _root_.map_add, _root_.map_smul]
  rcases sign_eq x k₀ with ⟨-, e⟩ | ⟨hr, -, e⟩
  · rw [e, one_smul, one_smul, one_smul, add_comm (y.val.1 k₀).2, q.map_add]
    abel
  · obtain ⟨h, h'⟩ := hc hr
    simp only [h, h', zero_add, add_zero]

theorem act_origin (x : Sharp S refl) : act x origin = x :=
  sharp_ext fun k ↦ by simp

/-- The point whose homeomorphism is the inverse of the one belonging to `x`. -/
noncomputable def inv (x : Sharp S refl) : Sharp S refl :=
  mkPoint (fun k ↦ -(sign x k • vis k x.val)) fun k ↦ by
    rcases sign_eq x k with ⟨h, e⟩ | ⟨hr, h, e⟩ <;> rw [e]
    · exact .inl (by simpa using h)
    · exact .inr ⟨hr, by simpa using h⟩

theorem sign_inv (x : Sharp S refl) (k : K) : sign (inv x) k = sign x k := by
  have h : vis k (inv x).val = -(sign x k • vis k x.val) := rfl
  unfold sign
  congr 1
  rw [h, eq_iff_iff, neg_mem_iff]
  refine Submodule.smul_mem_iff _ fun h0 ↦ ?_
  have := sign_sq x k
  simp [h0] at this

theorem act_inv_act (x y : Sharp S refl) : act (inv x) (act x y) = y :=
  sharp_ext fun k ↦ by
    rw [vis_act, vis_act, sign_inv, smul_add, smul_smul, sign_sq, one_smul]
    exact add_neg_cancel_right _ _

theorem act_act_inv (x y : Sharp S refl) : act x (act (inv x) y) = y :=
  sharp_ext fun k ↦ by
    rw [vis_act, vis_act, sign_inv, smul_add, smul_smul, sign_sq, one_smul]
    change _ + sign x k • (-(sign x k • vis k x.val)) + _ = _
    rw [smul_neg, smul_smul, sign_sq, one_smul, neg_add_cancel_right]

section

variable [IsTopologicalAddGroup M'] [ContinuousConstSMul F M'] [IsTopologicalAddGroup U]
  [ContinuousConstSMul F U]

theorem continuous_act (hc : Compatible q refl k₀) (x : Sharp S refl) : Continuous (act x) := by
  have hv (k) : Continuous fun y : Sharp S refl ↦ vis k (act x y).val := by
    have h1 : Continuous fun y : Sharp S refl ↦ vis k y.val :=
      (continuous_vis k).comp continuous_subtypeVal
    exact (h1.const_smul (sign x k)).add continuous_const
  refine continuous_induced_rng.mpr (continuous_to_ambient (fun k ↦ (hv k).fst)
    (fun k ↦ (hv k).snd) ?_)
  change Continuous fun y ↦ (act x y).val.2
  simp_rw [act_snd hc]
  refine ((continuous_snd.comp continuous_subtypeVal).const_smul _ |>.add
    ((q.continuous_polar _).comp ?_)).add continuous_const
  exact continuous_snd.comp ((continuous_apply k₀).comp
    (continuous_fst.comp continuous_subtypeVal))

/-- The homeomorphism that takes the base point to `x`. -/
noncomputable def move (hc : Compatible q refl k₀) (x : Sharp S refl) :
    Sharp S refl ≃ₜ Sharp S refl where
  toFun := act x
  invFun := act (inv x)
  left_inv := act_inv_act x
  right_inv := act_act_inv x
  continuous_toFun := continuous_act hc x
  continuous_invFun := continuous_act hc _

@[simp] theorem move_apply (hc : Compatible q refl k₀) (x y : Sharp S refl) :
    move hc x y = act x y := rfl

end

/-! ### All homeomorphisms -/

/-- The condition which excludes multiplication by scalars in a coordinate that is not reflected:
either the only nonzero scalar is one, or the coordinate is the distinguished one and there are
points tending to the base point along which the quadratic function does not tend to zero. -/
def Anchored (S : Skeleton M K k₀ U q.Q a w) (refl : K → Prop) : Prop :=
  ∀ k, refl k ∨ (∀ t : F, t ≠ 0 → t = 1) ∨ (k = k₀ ∧ ∃ m : ℕ → M,
    Tendsto m atTop (𝓝 0) ∧ (∀ n, ((0, (m n).val) : Visible F M') ∈ S.B k₀) ∧
    (∀ n, S.lam (0, (m n).val) = -q.Q (m n)) ∧
    ∀ t : F, Tendsto (fun n ↦ t • q.Q (m n)) atTop (𝓝 0) → t = 0)

omit [Module F M'] [TopologicalSpace M'] in
theorem theta_ne_zero : (theta : Visible F M') ≠ 0 := by
  intro h
  exact upTo_one_ne_zero (F := F) (theta_fst_zero.symm.trans
    (congrFun (Prod.ext_iff.mp h).1 0))

variable [TrivialNorm F]

private theorem pathConnected_base : PathConnectedSpace (Base F) := by
  refine ⟨⟨0⟩, fun x y ↦ ?_⟩
  have key (x : Base F) : Joined 0 x := by
    refine ⟨⟨⟨fun t ↦ Base.mul (Base.upTo t) x, ?_⟩, ?_, ?_⟩⟩
    · refine Metric.continuous_iff.mpr fun s ε hε ↦ ⟨ε, hε, fun t ht ↦ ?_⟩
      rw [dist_eq_norm, ← LinearMap.sub_apply, ← _root_.map_sub]
      refine (Base.norm_mul_le_left _ _).trans_lt ?_
      rw [Base.norm_upTo_sub t.property s.property]
      exact ht
    · simp [Base.upTo_zero]
    · simp [Base.one_mul]
  exact (key x).symm.trans (key y)

omit [TrivialNorm F] in
theorem continuous_upTo :
    Continuous fun t : ℝ ↦ (Base.upTo (projIcc 0 1 zero_le_one t) : Base F) := by
  refine Metric.continuous_iff.mpr fun s ε hε ↦ ?_
  obtain ⟨δ, hδ, h⟩ := Metric.continuous_iff.mp
    (continuous_subtypeVal.comp (continuous_projIcc (h := zero_le_one (α := ℝ)))) s ε hε
  refine ⟨δ, hδ, fun t ht ↦ ?_⟩
  rw [dist_eq_norm, Base.norm_upTo_sub (Subtype.property _) (Subtype.property _)]
  exact h t ht

omit [TrivialNorm F] in
theorem upTo_injOn : InjOn (fun t : ℝ ↦ (Base.upTo t : Base F)) (Icc 0 1) := by
  intro s hs t ht h
  have := Base.norm_upTo_sub (F := F) hs ht
  rw [show (Base.upTo s : Base F) = Base.upTo t from h, sub_self, norm_zero] at this
  exact sub_eq_zero.mp (abs_eq_zero.mp this.symm)

omit [AddCommGroup U] [Module F U] in
theorem sharp_tripod [PathConnectedSpace M] [PathConnectedSpace U] (x : Fin 3 → Ambient F M K U) :
    Nonempty (Tripod (fun k ↦ vis (M := M) (U := U) k) x) := by
  have := pathConnected_base (F := F)
  refine nonempty_tripod (g := fun _ t ↦ Base.upTo (projIcc 0 1 zero_le_one t))
    (fun _ ↦ continuous_upTo) (fun _ s hs t ht h ↦ ?_) (fun _ ↦ ?_) (fun k ↦ vis k)
    (fun k e e' h ↦ (Prod.ext_iff.mp h).1) x
  · simp only [projIcc_of_mem _ hs, projIcc_of_mem _ ht] at h
    exact upTo_injOn hs ht h
  · simp [Base.upTo_zero]

omit [TrivialNorm F] in
theorem sharp_meets : MeetsCantor (fun k ↦ vis k) (graph S refl) := by
  intro φ hφ hi
  obtain ⟨z, h1, h2⟩ := S.meets φ hφ hi
  exact ⟨z, fun k ↦ .inl (h1 k), h2⟩

omit [TrivialNorm F] in
theorem sheet_subset_span (k : K) : Sheet S refl k ⊆
    Submodule.span F (insert theta (S.B k : Set (Visible F M'))) := by
  have hB : (S.B k : Set (Visible F M')) ⊆
      Submodule.span F (insert theta (S.B k : Set (Visible F M'))) :=
    fun _ hv ↦ Submodule.subset_span (mem_insert_of_mem _ hv)
  rintro v (h | ⟨-, h⟩)
  · exact hB h
  · have := add_mem (hB h) (Submodule.subset_span (mem_insert _ _) :
      theta ∈ Submodule.span F (insert theta (S.B k : Set (Visible F M'))))
    rwa [sub_add_cancel] at this

omit [TrivialNorm F] in
theorem sharp_escapes : Escapes F (fun k ↦ vis k) (graph S refl) := by
  intro k φ y hφ hy hi hd
  obtain ⟨z, h1, h2, h3⟩ := S.escapes k φ y hφ hy hi hd
  exact ⟨z, ⟨fun k ↦ .inl (h1 k), h2⟩, fun x hx h ↦ h3 (h ▸ sheet_subset_span k (hx.1 k))⟩

/-- The unit interval contains a Cantor set. -/
theorem exists_cantor_unit : ∃ j : (ℕ → Bool) → ℝ, (∀ z, j z ∈ Icc (0 : ℝ) 1) ∧ Continuous j ∧
    Injective j := by
  obtain ⟨j, hj, hjc, hji⟩ := isClosed_Icc.exists_nat_bool_injection_of_not_countable
    (C := Icc (0 : ℝ) 1) fun h ↦ by
      have h0 := Cardinal.le_aleph0_iff_set_countable.mpr h
      rw [Cardinal.mk_Icc_real zero_lt_one] at h0
      exact Cardinal.aleph0_lt_continuum.not_ge h0
  exact ⟨j, fun z ↦ hj (mem_range_self z), hjc, hji⟩

omit [TrivialNorm F] in
/-- Near every point of the ambient space there are points of the graph with the same invisible
coordinate; they differ from the given point only in one entry of each visible coordinate. -/
theorem exists_near (S : Skeleton M K k₀ U q.Q a w) (e : Ambient F M K U) {δ : ℝ}
    (hδ : δ ∈ Ioc (0 : ℝ) 1) : ∃ r ∈ Icc (0 : ℝ) 1, ∃ x ∈ graph S refl, x.2 = e.2 ∧
      ∀ k, vis k x ∈ S.B k ∧
        x.1 k = ((e.1 k).1 +
          (Pi.single 1 (Base.upTo (δ * r)) : Fin 5 → Base F), (e.1 k).2) := by
  obtain ⟨j, hj, hjc, hji⟩ := exists_cantor_unit
  have hjm (z) : δ * j z ∈ Icc (0 : ℝ) 1 := by
    have := hj z
    exact ⟨mul_nonneg hδ.1.le this.1, (mul_le_of_le_one_left this.1 hδ.2).trans this.2⟩
  have hc : Continuous fun z ↦ (Base.upTo (δ * j z) : Base F) := by
    have := continuous_upTo (F := F) |>.comp (continuous_const.mul hjc : Continuous fun z ↦ δ * j z)
    refine this.congr fun z ↦ ?_
    change (Base.upTo (projIcc 0 1 zero_le_one (δ * j z)) : Base F) = _
    rw [projIcc_of_mem _ (hjm z)]
  let φ (z : ℕ → Bool) : Ambient F M K U :=
    (fun k ↦ ((e.1 k).1 + (Pi.single 1 (Base.upTo (δ * j z)) : Fin 5 → Base F), (e.1 k).2), e.2)
  have hφ : Continuous φ := by
    refine continuous_to_ambient (fun k ↦ ?_)
      (fun k ↦ continuous_const (y := (e.1 k).2.val)) (continuous_const (y := e.2))
    exact (continuous_const (y := (e.1 k).1)).add
      ((continuous_single (A := fun _ : Fin 5 ↦ Base F) 1).comp hc)
  obtain ⟨z, h1, h2⟩ := S.meets φ hφ fun k z z' h ↦ by
    have h1 : (e.1 k).1 + (Pi.single 1 (Base.upTo (δ * j z)) : Fin 5 → Base F) =
        (e.1 k).1 + (Pi.single 1 (Base.upTo (δ * j z')) : Fin 5 → Base F) := congrArg Prod.fst h
    have h2 := upTo_injOn (F := F) (hjm z) (hjm z')
      (Pi.single_injective (M := fun _ : Fin 5 ↦ Base F) 1 (add_left_cancel h1))
    exact hji (mul_left_cancel₀ hδ.1.ne' h2)
  exact ⟨j z, hj z, φ z, ⟨fun k ↦ .inl (h1 k), h2⟩, rfl, fun k ↦ ⟨h1 k, rfl⟩⟩

omit [TrivialNorm F] in
/-- Each subspace contains a nonzero vector. -/
theorem exists_mem_ne_zero (S : Skeleton M K k₀ U q.Q a w) (k : K) : ∃ v ∈ S.B k, v ≠ 0 := by
  obtain ⟨r, -, x, -, -, h⟩ := exists_near (refl := fun _ ↦ False) S
    ((fun _ ↦ ((Pi.single 2 (Base.upTo 1) : Fin 5 → Base F), 0)), 0) (right_mem_Ioc.mpr zero_lt_one)
  refine ⟨_, (h k).1, fun h0 ↦ upTo_one_ne_zero (F := F) ?_⟩
  have h1 : (x.1 k).1 2 = 0 := congrFun (congrArg Prod.fst h0) 2
  rw [(h k).2] at h1
  simpa using h1

variable [Countable F] [CompleteSpace F] [IsTopologicalAddGroup M'] [ContinuousConstSMul F M']
  [IsCompletelyMetrizableSpace M'] [PathConnectedSpace M] [Countable K] [IsTopologicalAddGroup U]
  [T2Space U] [ContinuousConstSMul F U] [PathConnectedSpace U]

omit [IsTopologicalAddGroup U] [T2Space U] [ContinuousConstSMul F U] in
/-- A homeomorphism which fixes the base point is the identity. -/
theorem eq_id_of_fixes_origin (ha : Anchored S refl) (f : Sharp S refl ≃ₜ Sharp S refl)
    (hf : f origin = origin) (x : Sharp S refl) : f x = x := by
  classical
  refine sharp_ext fun k ↦ ?_
  obtain ⟨v, hv, hv0⟩ := exists_mem_ne_zero S k
  have hup (v : Visible F M') (hv : v ∈ Sheet S refl k) (j : K) :
      update (0 : K → Visible F M') k v j ∈ Sheet S refl j := by
    by_cases h : j = k
    · subst h
      simpa using hv
    · simpa [h] using zero_mem_sheet j
  let pt (v) (hv : v ∈ Sheet S refl k) : Sharp S refl := mkPoint _ (hup v hv)
  have hpt (v) (hv) : vis k (pt v hv).val = v := by simp [pt]
  obtain ⟨t, c, h⟩ := exists_affine (F := F) (fun k ↦ continuous_vis k)
    sharp_meets sharp_escapes sharp_tripod f f.continuous k
    ⟨pt v (.inl hv), origin, by rw [hpt _ (.inl hv)]; exact hv0⟩
  have hc : c = 0 := by simpa [hf] using (h origin).symm
  subst hc
  simp only [add_zero] at h
  suffices t = 1 by rw [h, this, one_smul]
  have ht0 : t ≠ 0 := by
    rintro rfl
    obtain ⟨y, hy⟩ := f.surjective (pt v (.inl hv))
    have := h y
    rw [hy, hpt _ (.inl hv), zero_smul] at this
    exact hv0 this
  rcases ha k with hr | h1 | ⟨rfl, m, hm, hmB, hmlam, hmQ⟩
  · have hθ : (theta : Visible F M') ∈ Sheet S refl k := .inr ⟨hr, by simp⟩
    have h1 := h (pt _ hθ)
    rw [hpt _ hθ] at h1
    have h2 := (f (pt _ hθ)).property.1 k
    rw [h1] at h2
    rcases h2 with h2 | ⟨-, h2⟩
    · exact (S.theta_notMem k ((Submodule.smul_mem_iff _ ht0).mp h2)).elim
    · by_contra hn
      refine S.theta_notMem k ((Submodule.smul_mem_iff _ (sub_ne_zero.mpr hn)).mp ?_)
      rwa [sub_smul, one_smul]
  · exact h1 t ht0
  · have hmS (n) : ((0, (m n).val) : Visible F M') ∈ Sheet S refl k := .inl (hmB n)
    let y (n : ℕ) : Sharp S refl := pt (0, (m n).val) (hmS n)
    have hy2 (n) : (y n).val.1 k = (0, m n) :=
      vis_inj (e' := ((fun _ ↦ (0, m n)), (0 : U))) (hpt _ (hmS n))
    have hyu (n) : (y n).val.2 = 0 := by
      rw [(y n).property.2, hpt _ (hmS n), hy2, hmlam]
      exact add_neg_cancel _
    have hylim : Tendsto y atTop (𝓝 origin) := by
      rw [tendsto_subtype_rng, origin_val]
      refine Tendsto.prodMk_nhds ?_ (tendsto_const_nhds.congr fun n ↦ (hyu n).symm)
      refine tendsto_pi_nhds.mpr fun j ↦ ?_
      by_cases hj : j = k
      · subst hj
        exact Tendsto.congr (fun n ↦ (hy2 n).symm) (tendsto_const_nhds.prodMk_nhds hm)
      · have : ∀ n, (y n).val.1 j = 0 := fun n ↦
          vis_inj (e' := (0 : Ambient F M K U)) (by
            change update (0 : K → Visible F M') k _ j = 0
            simp [hj])
        exact tendsto_const_nhds.congr fun n ↦ (this n).symm
    have h1 := (f.continuous.tendsto origin).comp hylim
    rw [hf] at h1
    have h2 := ((continuous_snd.comp continuous_subtypeVal).tendsto _).comp h1
    have h3 (n) : (f (y n)).val.2 = (t * t - t) • q.Q (m n) := by
      have h4 : (f (y n)).val.1 k = (0, t • m n) :=
        vis_inj (e' := ((fun _ ↦ (0, t • m n)), (0 : U))) (by
          rw [h, hpt _ (hmS n)]
          exact Prod.ext (smul_zero _) rfl)
      rw [(f (y n)).property.2, h, hpt _ (hmS n), h4, _root_.map_smul, hmlam, q.map_smul, smul_neg,
        ← sub_eq_add_neg, sub_smul]
    have h5 : Tendsto (fun n ↦ (t * t - t) • q.Q (m n)) atTop (𝓝 0) := by
      have e : (origin : Sharp S refl).val.2 = 0 := by rw [origin_val]; rfl
      refine Tendsto.congr h3 ?_
      rw [← e]
      exact h2
    have h6 := hmQ _ h5
    rw [show t * t - t = t * (t - 1) by ring] at h6
    exact sub_eq_zero.mp ((mul_eq_zero.mp h6).resolve_left ht0)

omit [T2Space U] in
/-- Every homeomorphism is the one belonging to its value at the base point. -/
theorem eq_move (hc : Compatible q refl k₀) (ha : Anchored S refl)
    (f : Sharp S refl ≃ₜ Sharp S refl) : f = move hc (f origin) := by
  have h : (f.trans (move hc (f origin)).symm) origin = origin := by
    rw [Homeomorph.trans_apply, Homeomorph.symm_apply_eq, move_apply, act_origin]
  ext1 x
  have := eq_id_of_fixes_origin ha _ h x
  rwa [Homeomorph.trans_apply, Homeomorph.symm_apply_eq] at this

omit [T2Space U] in
/-- The space is uniquely homogeneous. -/
theorem uniquelyHomogeneous (hc : Compatible q refl k₀) (ha : Anchored S refl) :
    UniquelyHomogeneousSpace (Sharp S refl) := by
  refine ⟨fun x y ↦ ⟨(move hc x).symm.trans (move hc y), ?_, fun h hxy ↦ ?_⟩⟩
  · have : (move hc x).symm x = origin := by
      rw [Homeomorph.symm_apply_eq, move_apply, act_origin]
    change move hc y ((move hc x).symm x) = y
    rw [this, move_apply, act_origin]
  · have h1 : ((move hc x).trans h) origin = y := by
      change h (act x origin) = y
      rw [act_origin, hxy]
    have h2 := eq_move hc ha ((move hc x).trans h)
    rw [h1] at h2
    rw [← h2]
    ext1 z
    simp

end

end TopologyByExample.SharpGraphs
