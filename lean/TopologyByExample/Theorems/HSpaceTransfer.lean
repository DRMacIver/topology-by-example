/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SuspensionSphereGadgets

/-!
# Transferring H-space structures without homogeneity

`hSpace_of_fiber_paths` transfers an H-space structure from `Y` to a retract `X` of `Y` whose
fibres are joined by paths to the section; it assumes `X` homogeneous, only to move a vertex
admitting a retraction of `X × I` onto `X × {0} ∪ {e} × I` to the image of the unit. Here the
homogeneity is replaced by such a retraction at every point.

* **Point retractions.** A point `e` with a continuous radial function `ρ ≥ 0`, `ρ e = 0`, and a
  deformation `P` of the identity that collapses `{ρ ≤ s (1 - ρ)}` to `e` at time `s` admits such
  a retraction. Points with a Euclidean chart (an open embedding of a ball of a
  finite-dimensional normed space) admit one, and so do the two cone points of a suspension.
* **The suspended projective plane** admits a point retraction at every point: at the cone
  points by the cone structure, elsewhere by a chart from a chart of `ℝP²` and the height.
* **Gadgets.** If `Z` retracts onto such an `X` with path-connected fibres and `X` admits no
  H-space structure, then neither does `Z` with an oscillating cylinder or an arc attached at a
  point, nor the prism over `Z` with oscillating cylinders at its two ends.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.HSpaceTransfer

open CWComplexes CWManifolds Wild GraphStick

/-! ### Point retractions -/

section Retraction

variable {X : Type*} [TopologicalSpace X]

/-- `X × I` retracts onto `X × {0} ∪ {e} × I`, fixing both pieces. -/
def HasPointRetraction (e : X) : Prop :=
  ∃ R : C(X × I, X × I), (∀ p, (R p).2 = 0 ∨ (R p).1 = e) ∧ (∀ x, R (x, 0) = (x, 0)) ∧
    ∀ t, R (e, t) = (e, t)

/-- Point retractions are carried along homeomorphisms. -/
theorem HasPointRetraction.map {Y : Type*} [TopologicalSpace Y] {e : X}
    (h : HasPointRetraction e) (φ : X ≃ₜ Y) : HasPointRetraction (φ e) := by
  obtain ⟨R, h1, h2, h3⟩ := h
  refine ⟨⟨fun p ↦ (φ (R (φ.symm p.1, p.2)).1, (R (φ.symm p.1, p.2)).2), by fun_prop⟩,
    fun p ↦ ?_, fun x ↦ ?_, fun t ↦ ?_⟩
  · rcases h1 (φ.symm p.1, p.2) with h | h
    · exact Or.inl h
    · exact Or.inr (congrArg φ h)
  · change (φ (R (φ.symm x, 0)).1, (R (φ.symm x, 0)).2) = (x, 0)
    rw [h2]
    simp
  · change (φ (R (φ.symm (φ e), t)).1, (R (φ.symm (φ e), t)).2) = (φ e, t)
    rw [φ.symm_apply_apply, h3]

/-- **Point retractions from a shrinking deformation.** -/
theorem hasPointRetraction_of_shrink {e : X} (ρ : C(X, ℝ)) (hρ : ∀ y, 0 ≤ ρ y) (he : ρ e = 0)
    (P : C(X × I, X)) (hP0 : ∀ y, P (y, 0) = y)
    (hP : ∀ y (s : I), ρ y ≤ s * (1 - ρ y) → P (y, s) = e) : HasPointRetraction e := by
  let amt : X × I → ℝ := fun p ↦ max 0 ((p.2 : ℝ) * max 0 (1 - ρ p.1) - ρ p.1)
  have hσc : Continuous amt := by fun_prop
  have hσ (p : X × I) : amt p ∈ I := by
    refine ⟨le_max_left _ _, max_le zero_le_one ?_⟩
    have h1 : max 0 (1 - ρ p.1) ≤ 1 := max_le zero_le_one (by linarith [hρ p.1])
    have h2 : (p.2 : ℝ) * max 0 (1 - ρ p.1) ≤ 1 := by
      simpa using mul_le_mul p.2.property.2 h1 (le_max_left _ _) zero_le_one
    linarith [hρ p.1]
  refine ⟨⟨fun p ↦ (P p, ⟨amt p, hσ p⟩), P.continuous.prodMk (hσc.subtype_mk _)⟩,
    fun p ↦ ?_, fun y ↦ ?_, fun t ↦ ?_⟩
  · by_cases h : amt p = 0
    · exact Or.inl (Subtype.ext h)
    right
    change P p = e
    have hpos : 0 < (p.2 : ℝ) * max 0 (1 - ρ p.1) - ρ p.1 := by
      by_contra hn
      exact h (max_eq_left (not_lt.mp hn))
    have hm : max 0 (1 - ρ p.1) = 1 - ρ p.1 := by
      by_contra hn
      have : max 0 (1 - ρ p.1) = 0 := by
        rcases max_choice 0 (1 - ρ p.1) with h' | h'
        · exact h'
        · exact (hn h').elim
      rw [this, mul_zero] at hpos
      linarith [hρ p.1]
    rw [hm] at hpos
    exact hP p.1 p.2 (by linarith)
  · refine Prod.ext (hP0 y) (Subtype.ext ?_)
    change max 0 ((0 : ℝ) * max 0 (1 - ρ y) - ρ y) = 0
    rw [zero_mul, zero_sub]
    exact max_eq_left (neg_nonpos.mpr (hρ y))
  · refine Prod.ext (hP e t (by rw [he]; simpa using t.property.1)) (Subtype.ext ?_)
    change max 0 ((t : ℝ) * max 0 (1 - ρ e) - ρ e) = t
    rw [he]
    simp [t.property.1]

end Retraction

/-! ### Transferring H-space structures -/

section Transfer

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- **H-space structures pass to retracts with path-connected fibres** when every point of the
retract admits a point retraction. -/
theorem hSpace_of_fiber_paths_of_retraction [T2Space X] (hR : ∀ x : X, HasPointRetraction x)
    (r₀ : C(Y, X)) (i : C(X, Y)) (hi : ∀ x, r₀ (i x) = x)
    (hpaths : ∀ y, ∃ γ : C(I, Y), γ 0 = i (r₀ y) ∧ γ 1 = y ∧ ∀ t, r₀ (γ t) = r₀ y)
    (h : AdmitsHSpaceStructure Y) : AdmitsHSpaceStructure X := by
  classical
  obtain ⟨m⟩ := h.out
  let e := r₀ m.e
  obtain ⟨R, himg, hzero, he⟩ := hR e
  obtain ⟨γ, hγ₀, hγ₁, hγr⟩ := hpaths m.e
  let p : C(X, X) := ⟨fun x ↦ (R (x, 1)).1, by fun_prop⟩
  let s : C(X, I) := ⟨fun x ↦ (R (x, 1)).2, by fun_prop⟩
  have hs : s e = 1 := by simp [s, he]
  have hps (x : X) : s x = 0 ∨ p x = e := himg (x, 1)
  let j : C(X, Y) := ⟨fun x ↦ if s x = 0 then i (p x) else γ (s x), by
    have hcover : {x | s x = 0} ∪ {x | p x = e} = univ := eq_univ_of_forall hps
    rw [← continuousOn_univ, ← hcover]
    refine ContinuousOn.union_of_isClosed ?_ ?_ (isClosed_eq s.continuous continuous_const)
      (isClosed_eq p.continuous continuous_const)
    · exact (i.continuous.comp p.continuous).continuousOn.congr fun _ hx ↦ ite_eq_left hx
    · refine (γ.continuous.comp s.continuous).continuousOn.congr ?_
      intro x hx
      change p x = e at hx
      change (if s x = 0 then i (p x) else γ (s x)) = γ (s x)
      split_ifs with h
      · rw [hx, h, hγ₀]
      · rfl⟩
  have hj : j e = m.e := by simp [j, hs, hγ₁]
  have hrj : r₀.comp j = p := by
    ext x
    change r₀ (if s x = 0 then i (p x) else γ (s x)) = p x
    split_ifs with k
    · rw [hi]
    · rw [hγr, (hps x).resolve_left k]
  refine hSpace_of_pointed_domination m r₀ j e rfl hj ?_
  rw [hrj]
  exact
    { toFun := fun z ↦ (R (z.2, z.1)).1
      continuous_toFun := by fun_prop
      map_zero_left := fun x ↦ by simp [hzero]
      map_one_left := fun _ ↦ rfl
      prop' := by
        intro t x hx
        have hx' : x = e := hx
        subst x
        simp [he] }

/-- Fibre paths extend over a wedge with a path-connected space attached. -/
theorem wedge_extend_path {Z C : Type} [TopologicalSpace Z] [TopologicalSpace C]
    [PathConnectedSpace C] {z : Z} {c : C} {r : C(Z, X)} {j : C(X, Z)} (hr : ∀ y, r (j y) = y)
    (hp : ∀ y, JoinedIn {a | r a = r y} (j (r y)) y) :
    ∃ (R : C(WedgeAt Z C z c, X)) (J : C(X, WedgeAt Z C z c)), (∀ y, R (J y) = y) ∧
      ∀ y, JoinedIn {a | R a = R y} (J (R y)) y := by
  let R : C(WedgeAt Z C z c, X) :=
    ⟨fun y ↦ r (WedgeAt.retractLeft y), r.continuous.comp WedgeAt.continuous_retractLeft⟩
  let J : C(X, WedgeAt Z C z c) := ⟨fun u ↦ WedgeAt.inl (j u),
    WedgeAt.continuous_inl.comp j.continuous⟩
  refine ⟨R, J, fun u ↦ by simp [R, J, hr], fun y ↦ ?_⟩
  have aux (b : Z) : JoinedIn {a | R a = r b} (J (r b)) (WedgeAt.inl b) := by
    obtain ⟨γ, hγ⟩ := hp b
    refine ⟨γ.map WedgeAt.continuous_inl, fun t ↦ ?_⟩
    change r (WedgeAt.retractLeft (WedgeAt.inl (γ t) : WedgeAt Z C z c)) = r b
    rw [WedgeAt.retractLeft_inl]
    exact hγ t
  have hy : y ∈ range WedgeAt.inl ∪ range WedgeAt.inr := by
    rw [WedgeAt.range_inl_union_range_inr]; trivial
  rcases hy with ⟨b, rfl⟩ | ⟨b, rfl⟩
  · rw [show R (WedgeAt.inl b) = r b by simp [R]]
    exact aux b
  · rw [show R (WedgeAt.inr b) = r z by simp [R]]
    apply (aux z).trans
    obtain ⟨γ⟩ := PathConnectedSpace.joined c b
    rw [WedgeAt.inl_base, ← WedgeAt.inr_base (x₀ := z)]
    refine ⟨γ.map WedgeAt.continuous_inr, fun t ↦ ?_⟩
    change r (WedgeAt.retractLeft (WedgeAt.inr (γ t) : WedgeAt Z C z c)) = r z
    rw [WedgeAt.retractLeft_inr]

/-- A retraction with fibre paths in the form used by `hSpace_of_fiber_paths_of_retraction`. -/
theorem not_hSpace_of_joined [T2Space X] (hR : ∀ x : X, HasPointRetraction x)
    (hX : ¬AdmitsHSpaceStructure X) (R : C(Y, X)) (J : C(X, Y)) (hR' : ∀ y, R (J y) = y)
    (hJ : ∀ y, JoinedIn {a | R a = R y} (J (R y)) y) : ¬AdmitsHSpaceStructure Y := by
  intro h
  refine hX (hSpace_of_fiber_paths_of_retraction hR R J hR' (fun y ↦ ?_) h)
  obtain ⟨γ, hγ⟩ := hJ y
  exact ⟨γ.toContinuousMap, γ.source, γ.target, hγ⟩

variable {Z : Type} [TopologicalSpace Z] {r : C(Z, X)} {j : C(X, Z)}

/-- The oscillating attachment admits no H-space structure. -/
theorem attach_not_hSpace [T2Space X] (hR : ∀ x : X, HasPointRetraction x)
    (hX : ¬AdmitsHSpaceStructure X)
    (hr : ∀ y, r (j y) = y) (hp : ∀ y, JoinedIn {a | r a = r y} (j (r y)) y) (z : Z) :
    ¬AdmitsHSpaceStructure (Attach z) := by
  have := OscillatingCylinder.contractible
  obtain ⟨R, J, hR', hJ⟩ := wedge_extend_path (z := z) (c := origin) hr hp
  exact not_hSpace_of_joined hR hX R J hR' hJ

/-- The stick admits no H-space structure. -/
theorem stick_not_hSpace [T2Space X] (hR : ∀ x : X, HasPointRetraction x)
    (hX : ¬AdmitsHSpaceStructure X)
    (hr : ∀ y, r (j y) = y) (hp : ∀ y, JoinedIn {a | r a = r y} (j (r y)) y) (z : Z) :
    ¬AdmitsHSpaceStructure (CWStick Z z) := by
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  obtain ⟨R, J, hR', hJ⟩ := wedge_extend_path (z := z) (c := (0 : I)) hr hp
  exact not_hSpace_of_joined hR hX R J hR' hJ

/-- The paired construction admits no H-space structure. -/
theorem paired_not_hSpace [T2Space X] (hR : ∀ x : X, HasPointRetraction x)
    (hX : ¬AdmitsHSpaceStructure X)
    (hr : ∀ y, r (j y) = y) (hp : ∀ y, JoinedIn {a | r a = r y} (j (r y)) y) (z : Z) :
    ¬AdmitsHSpaceStructure (Paired z) := by
  have := OscillatingCylinder.contractible
  let r' : C(Z × I, X) := r.comp ContinuousMap.fst
  let j' : C(X, Z × I) := ⟨fun u ↦ (j u, 0), by fun_prop⟩
  have hr' : ∀ y, r' (j' y) = y := fun y ↦ hr y
  have hp' : ∀ y, JoinedIn {a | r' a = r' y} (j' (r' y)) y := by
    intro y
    obtain ⟨γ, hγ⟩ := hp y.1
    refine (JoinedIn.trans (y := (y.1, 0)) ⟨γ.map (continuous_id.prodMk continuous_const),
      fun t ↦ hγ t⟩ ?_)
    refine ⟨⟨⟨fun t ↦ (y.1, t * y.2), by fun_prop⟩, ?_, ?_⟩, fun t ↦ rfl⟩
    · exact Prod.ext rfl (zero_mul y.2)
    · exact Prod.ext rfl (one_mul y.2)
  obtain ⟨R₁, J₁, hR₁, hJ₁⟩ := wedge_extend_path (z := (z, (0 : I))) (c := origin) hr' hp'
  obtain ⟨R, J, hR', hJ⟩ := wedge_extend_path
    (z := (WedgeAt.inl (z, (1 : I)) : Attach (z, (0 : I)))) (c := origin) hR₁ hJ₁
  exact not_hSpace_of_joined hR hX R J hR' hJ

end Transfer

/-! ### Euclidean charts -/

section Chart

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Move a vector towards the origin by `max a 0`, stopping at the origin. -/
def shrink (p : E × ℝ) : E := (max 0 (‖p.1‖ - max p.2 0) / ‖p.1‖) • p.1

theorem norm_shrink (p : E × ℝ) : ‖shrink p‖ = max 0 (‖p.1‖ - max p.2 0) := by
  rcases eq_or_ne p.1 0 with h | h
  · simp [shrink, h]
  · rw [shrink, norm_smul, Real.norm_eq_abs, abs_div, abs_of_nonneg (le_max_left _ _),
      abs_norm, div_mul_cancel₀ _ (norm_ne_zero_iff.mpr h)]

theorem norm_shrink_le (p : E × ℝ) : ‖shrink p‖ ≤ ‖p.1‖ := by
  rw [norm_shrink]
  exact max_le (norm_nonneg _) (by linarith [le_max_right p.2 0])

theorem shrink_zero (v : E) : shrink (v, 0) = v := by
  rcases eq_or_ne v 0 with h | h
  · simp [shrink, h]
  · simp [shrink, norm_ne_zero_iff.mpr h]

theorem shrink_eq_zero {v : E} {a : ℝ} (h : ‖v‖ ≤ a) : shrink (v, a) = 0 := by
  rw [← norm_eq_zero, norm_shrink]
  exact max_eq_left (by linarith [le_max_left a 0])

theorem continuous_shrink : Continuous (shrink (E := E)) := by
  refine continuous_iff_continuousAt.mpr fun ⟨v, a⟩ ↦ ?_
  rcases eq_or_ne v 0 with h | h
  · subst h
    rw [ContinuousAt, show shrink ((0 : E), a) = 0 by simp [shrink]]
    refine tendsto_zero_iff_norm_tendsto_zero.mpr (squeeze_zero (fun _ ↦ norm_nonneg _)
      (fun p ↦ norm_shrink_le p) ?_)
    have : Filter.Tendsto (fun p : E × ℝ ↦ ‖p.1‖) (𝓝 (0, a)) (𝓝 ‖(0 : E)‖) :=
      (continuous_norm.comp continuous_fst).continuousAt
    simpa using this
  · have hv : ‖v‖ ≠ 0 := norm_ne_zero_iff.mpr h
    unfold shrink
    fun_prop (disch := exact hv)

variable [FiniteDimensional ℝ E] {X : Type*} [TopologicalSpace X] [T2Space X]

/-- **Points with a Euclidean chart admit point retractions.** -/
theorem hasPointRetraction_of_chart {r : ℝ} (hr : 0 < r) {e : Metric.ball (0 : E) r → X}
    (he : IsOpenEmbedding e) : HasPointRetraction (e ⟨0, Metric.mem_ball_self hr⟩) := by
  classical
  let W := range e
  have hW : IsOpen W := he.isOpen_range
  let H : Metric.ball (0 : E) r ≃ₜ W := he.isEmbedding.toHomeomorph
  have hH (y : W) : e (H.symm y) = y := congrArg Subtype.val (H.apply_symm_apply y)
  have hHe (w : Metric.ball (0 : E) r) : H.symm ⟨e w, mem_range_self w⟩ = w :=
    H.symm_apply_eq.mpr rfl
  let v : W → E := fun y ↦ (H.symm y).val
  have hv : Continuous v := continuous_subtypeVal.comp H.symm.continuous
  have hvr (y : W) : ‖v y‖ < r := mem_ball_zero_iff.mp (H.symm y).property
  -- the compact core of the chart
  let K : Set X := e '' {w | ‖w.val‖ ≤ r / 2}
  have hK : IsClosed K := by
    refine IsCompact.isClosed (IsCompact.image ?_ he.continuous)
    rw [Subtype.isCompact_iff]
    convert isCompact_closedBall (0 : E) (r / 2) using 1
    ext w
    simp only [mem_image, mem_ofPred_eq, Subtype.exists, exists_and_right, exists_eq_right,
      Metric.mem_closedBall, dist_zero_right]
    exact ⟨fun ⟨_, h⟩ ↦ h, fun h ↦ ⟨mem_ball_zero_iff.mpr (by linarith), h⟩⟩
  have hKW : K ⊆ W := image_subset_range _ _
  have hout (y : W) (hy : y.val ∉ K) : r / 2 < ‖v y‖ := by
    by_contra hn
    exact hy ⟨H.symm y, not_lt.mp hn, hH y⟩
  -- radial function and deformation
  let ρW : W → ℝ := fun y ↦ min 1 (2 * ‖v y‖ / r)
  let ρ : X → ℝ := fun y ↦ if h : y ∈ W then ρW ⟨y, h⟩ else 1
  let a : W × I → ℝ := fun p ↦ p.2 * max 0 (1 - ρW p.1) * (r / 2)
  let PW : W × I → X := fun p ↦ e ⟨shrink (v p.1, a p), mem_ball_zero_iff.mpr
    ((norm_shrink_le _).trans_lt (hvr p.1))⟩
  let P : X × I → X := fun p ↦ if h : p.1 ∈ W then PW (⟨p.1, h⟩, p.2) else p.1
  have hρW : Continuous ρW := by fun_prop
  have haW : Continuous a := by fun_prop
  have hPW : Continuous PW := he.continuous.comp
    ((continuous_shrink.comp (hv.comp continuous_fst |>.prodMk haW)).subtype_mk _)
  have hρout (y : W) (hy : y.val ∉ K) : ρW y = 1 := by
    have := hout y hy
    exact min_eq_left ((le_div_iff₀ hr).mpr (by linarith))
  have hPout (y : W) (hy : y.val ∉ K) (s : I) : PW (y, s) = y := by
    change e ⟨shrink (v y, s * max 0 (1 - ρW y) * (r / 2)), _⟩ = y
    simp only [hρout y hy, sub_self, max_self, mul_zero, zero_mul]
    simp only [shrink_zero]
    exact hH y
  have cover (y : X) : y ∈ W ∨ y ∈ Kᶜ := by
    by_cases h : y ∈ K
    · exact Or.inl (hKW h)
    · exact Or.inr h
  have hρc : Continuous ρ := by
    refine continuous_iff_continuousAt.mpr fun y ↦ ?_
    rcases cover y with h | h
    · have hc : ContinuousAt (ρ ∘ Subtype.val) (⟨y, h⟩ : W) := by
        refine (hρW.congr fun z ↦ ?_).continuousAt
        change ρW z = ρ z.val
        simp [ρ, z.property]
      exact hW.isOpenEmbedding_subtypeVal.continuousAt_iff.mp hc
    · refine (continuousOn_const (c := (1 : ℝ)).congr ?_).continuousAt
        (hK.isOpen_compl.mem_nhds h)
      intro z hz
      by_cases hzW : z ∈ W
      · simp only [ρ, hzW, dite_true]
        exact hρout ⟨z, hzW⟩ hz
      · simp [ρ, hzW]
  have hPc : Continuous P := by
    refine continuous_iff_continuousAt.mpr fun p ↦ ?_
    rcases cover p.1 with h | h
    · have hE : IsOpenEmbedding (Prod.map Subtype.val id : W × I → X × I) :=
        hW.isOpenEmbedding_subtypeVal.prodMap IsOpenEmbedding.id
      have hc : ContinuousAt (P ∘ Prod.map Subtype.val id) ((⟨p.1, h⟩ : W), p.2) := by
        refine (hPW.congr fun q ↦ ?_).continuousAt
        change PW q = P (q.1.val, q.2)
        simp [P, q.1.property]
      exact hE.continuousAt_iff.mp hc
    · have hO : IsOpen (Kᶜ ×ˢ (univ : Set I)) := hK.isOpen_compl.prod isOpen_univ
      refine (continuous_fst.continuousOn.congr ?_).continuousAt (hO.mem_nhds ⟨h, trivial⟩)
      rintro ⟨z, s⟩ ⟨hz, -⟩
      by_cases hzW : z ∈ W
      · simp only [P, hzW, dite_true]
        exact hPout ⟨z, hzW⟩ hz s
      · simp [P, hzW]
  have he0 : e ⟨0, Metric.mem_ball_self hr⟩ ∈ W := mem_range_self _
  refine hasPointRetraction_of_shrink ⟨ρ, hρc⟩ (fun y ↦ ?_) ?_ ⟨P, hPc⟩ (fun y ↦ ?_)
    (fun y s hs ↦ ?_)
  · change 0 ≤ ρ y
    by_cases h : y ∈ W
    · simp only [ρ, h, dite_true]
      exact le_min zero_le_one (by positivity)
    · simp [ρ, h]
  · change ρ _ = 0
    simp only [ρ, he0, dite_true, ρW, v, hHe]
    simp
  · change P (y, 0) = y
    by_cases h : y ∈ W
    · simp only [P, h, dite_true, PW, a]
      simp only [Set.Icc.coe_zero, zero_mul, shrink_zero]
      exact hH ⟨y, h⟩
    · simp [P, h]
  · change ρ y ≤ s * (1 - ρ y) at hs
    change P (y, s) = e ⟨0, Metric.mem_ball_self hr⟩
    by_cases h : y ∈ W
    · simp only [ρ, h, dite_true] at hs
      simp only [P, h, dite_true, PW]
      congr 1
      apply Subtype.ext
      change shrink (v ⟨y, h⟩, a (⟨y, h⟩, s)) = 0
      apply shrink_eq_zero
      have hρ1 : ρW ⟨y, h⟩ < 1 := by
        by_contra hn
        have h1 : ρW ⟨y, h⟩ = 1 := le_antisymm (min_le_left _ _) (not_lt.mp hn)
        rw [h1] at hs
        linarith
      have hρeq : ρW ⟨y, h⟩ = 2 * ‖v ⟨y, h⟩‖ / r := by
        rcases min_choice 1 (2 * ‖v ⟨y, h⟩‖ / r) with h' | h'
        · exact absurd (h'.symm ▸ hρ1 : (1 : ℝ) < 1) (lt_irrefl 1)
        · exact h'
      change ‖v ⟨y, h⟩‖ ≤ s * max 0 (1 - ρW ⟨y, h⟩) * (r / 2)
      rw [max_eq_right (by linarith)]
      rw [hρeq] at hs ⊢
      have : ‖v ⟨y, h⟩‖ = 2 * ‖v ⟨y, h⟩‖ / r * (r / 2) := by field_simp
      nlinarith
    · simp only [ρ, h, dite_false] at hs
      have := s.property.1
      nlinarith

end Chart

/-! ### The suspended projective plane -/

section Suspension

open CWSuspension

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- Lowering the height near the bottom cone point. -/
def lower (t s : ℝ) : ℝ := max 0 (t - s * max 0 (1 - 2 * t))

theorem lower_mem (t s : I) : lower t s ∈ I := by
  refine ⟨le_max_left _ _, max_le zero_le_one ?_⟩
  have := mul_nonneg s.property.1 (le_max_left 0 (1 - 2 * (t : ℝ)))
  linarith [t.property.2]

/-- The deformation of the suspension lowering points near the bottom cone point. -/
def poleShrink (p : CWSuspension X × I) : CWSuspension X :=
  q (base p.1, ⟨lower (ht p.1) p.2, lower_mem _ _⟩)

theorem poleShrink_q (x : X) (t s : I) :
    poleShrink (q (x, t), s) = q (x, ⟨lower t s, lower_mem _ _⟩) := by
  apply (eq_iff _ _ _ _).mpr
  refine ⟨rfl, ?_⟩
  by_cases h0 : t = 0
  · subst t
    left
    apply Subtype.ext
    simp [lower, s.property.1]
  by_cases h1 : t = 1
  · subst t
    right; left
    apply Subtype.ext
    simp [lower]
  · exact Or.inr (Or.inr (base_q h0 h1))

theorem continuous_poleShrink : Continuous (poleShrink (X := X)) := by
  apply quotient.continuous_lift_prod_left
  have : (fun p : (X × I) × I ↦ poleShrink (q p.1, p.2)) =
      fun p ↦ q (p.1.1, ⟨lower p.1.2 p.2, lower_mem _ _⟩) := by
    funext p
    exact poleShrink_q _ _ _
  rw [this]
  have hc : Continuous fun p : (X × I) × I ↦ (⟨lower p.1.2 p.2, lower_mem _ _⟩ : I) :=
    Continuous.subtype_mk (by unfold lower; fun_prop) _
  exact quotient.continuous.comp ((continuous_fst.comp continuous_fst).prodMk hc)

/-- The bottom cone point admits a point retraction. -/
theorem hasPointRetraction_bottom (x : X) : HasPointRetraction (q (x, 0)) := by
  refine hasPointRetraction_of_shrink ⟨fun z ↦ 2 * (ht z : ℝ), by fun_prop⟩
    (fun z ↦ by have := (ht z).property.1; change 0 ≤ 2 * (ht z : ℝ); linarith) (by simp)
    ⟨poleShrink, continuous_poleShrink⟩ (fun z ↦ ?_) (fun z s hs ↦ ?_)
  · change poleShrink (z, 0) = z
    obtain ⟨⟨y, t⟩, rfl⟩ := onto z
    rw [poleShrink_q]
    congr 2
    apply Subtype.ext
    simp [lower, t.property.1]
  · change poleShrink (z, s) = q (x, 0)
    obtain ⟨⟨y, t⟩, rfl⟩ := onto z
    change 2 * (t : ℝ) ≤ s * (1 - 2 * (t : ℝ)) at hs
    rw [poleShrink_q]
    have hl : (⟨lower t s, lower_mem _ _⟩ : I) = 0 := by
      apply Subtype.ext
      change lower t s = 0
      have ht0 := t.property.1
      have hs0 := s.property.1
      have hm : max 0 (1 - 2 * (t : ℝ)) = 1 - 2 * t := by
        apply max_eq_right
        by_contra hn
        have hn' := lt_of_not_ge hn
        nlinarith
      rw [lower, hm]
      exact max_eq_left (by nlinarith)
    exact (eq_iff _ _ _ _).mpr ⟨hl, Or.inl hl⟩

/-- The top cone point admits a point retraction. -/
theorem hasPointRetraction_top (x : X) : HasPointRetraction (q (x, 1)) := by
  have h := (hasPointRetraction_bottom x).map
    (action (Homeomorph.refl X) unitInterval.symmHomeomorph)
  change HasPointRetraction (move _ _ (q (x, 0))) at h
  have e1 : unitInterval.symmHomeomorph (0 : I) = 1 := unitInterval.symm_zero
  rwa [move_q, Homeomorph.refl_apply, e1] at h

end Suspension

section SuspendedPlane

open CWSuspension

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space

/-- The chart of `ΣRP²` at height `t₀` around the centre of the affine chart of `ℝP²`. -/
def heightChart (t₀ : ℝ) :
    Metric.ball (0 : EuclideanSpace ℝ (Fin 2) × ℝ) (min t₀ (1 - t₀)) → RealProjectivePlane ×
      Ioo (0 : ℝ) 1 :=
  fun w ↦ ((rp2OpenUHomeomorph.symm w.val.1 : RealProjectivePlane), ⟨t₀ + w.val.2, by
    have h2 : ‖w.val.2‖ < min t₀ (1 - t₀) :=
      (norm_snd_le w.val).trans_lt (mem_ball_zero_iff.mp w.property)
    rw [Real.norm_eq_abs] at h2
    have h3 := lt_min_iff.mp h2
    have h4 := abs_lt.mp h3.1
    have h5 := abs_lt.mp h3.2
    exact ⟨by linarith [h4.1], by linarith [h5.2]⟩⟩)

theorem heightChart_isOpenEmbedding (t₀ : ℝ) : IsOpenEmbedding (heightChart t₀) := by
  let F : EuclideanSpace ℝ (Fin 2) × ℝ → RealProjectivePlane × ℝ :=
    Prod.map (fun v ↦ (rp2OpenUHomeomorph.symm v : RealProjectivePlane)) (fun τ ↦ t₀ + τ)
  have hF : IsOpenEmbedding F :=
    (isOpen_rp2OpenU.isOpenEmbedding_subtypeVal.comp
      rp2OpenUHomeomorph.symm.isOpenEmbedding).prodMap (Homeomorph.addLeft t₀).isOpenEmbedding
  have hG : IsOpenEmbedding (Prod.map id Subtype.val :
      RealProjectivePlane × Ioo (0 : ℝ) 1 → RealProjectivePlane × ℝ) :=
    IsOpenEmbedding.id.prodMap isOpen_Ioo.isOpenEmbedding_subtypeVal
  refine (IsOpenEmbedding.of_comp_iff _ hG).mp ?_
  exact hF.comp Metric.isOpen_ball.isOpenEmbedding_subtypeVal

/-- Points of `ΣRP²` away from the cone points admit point retractions. -/
theorem hasPointRetraction_middle (x : RealProjectivePlane) (t : I) (h0 : t ≠ 0) (h1 : t ≠ 1) :
    HasPointRetraction (q (x, t)) := by
  have ht₀ : (t : ℝ) ∈ Ioo (0 : ℝ) 1 :=
    ⟨lt_of_le_of_ne t.property.1 (fun h ↦ h0 (Subtype.ext h.symm)),
      lt_of_le_of_ne t.property.2 (fun h ↦ h1 (Subtype.ext h))⟩
  have hr : 0 < min (t : ℝ) (1 - t) := lt_min ht₀.1 (by linarith [ht₀.2])
  let e := fun w ↦ ((middle (X := RealProjectivePlane)).symm (heightChart t w) :
    SuspendedPlane)
  have he : IsOpenEmbedding e :=
    (((open_away 1).inter (open_away 0)).isOpenEmbedding_subtypeVal.comp
      middle.symm.isOpenEmbedding).comp (heightChart_isOpenEmbedding t)
  have h := hasPointRetraction_of_chart hr he
  let x₁ : RealProjectivePlane := rp2OpenUHomeomorph.symm 0
  have hx : e ⟨0, Metric.mem_ball_self hr⟩ = q (x₁, t) := by
    change q (x₁, ⟨t + 0, _⟩) = q (x₁, t)
    congr 2
    exact Subtype.ext (add_zero _)
  rw [hx] at h
  obtain ⟨f, hf⟩ := realProjectivePlane_homogeneous.out x₁ x
  have h' := h.map (action f (Homeomorph.refl I))
  change HasPointRetraction (move _ _ (q (x₁, t))) at h'
  rwa [move_q, hf] at h'

/-- **Every point of `ΣRP²` admits a point retraction.** -/
theorem suspendedPlane_hasPointRetraction (z : SuspendedPlane) : HasPointRetraction z := by
  rw [← base_spec z]
  by_cases h0 : ht z = 0
  · rw [h0]; exact hasPointRetraction_bottom _
  by_cases h1 : ht z = 1
  · rw [h1]; exact hasPointRetraction_top _
  exact hasPointRetraction_middle _ _ h0 h1

end SuspendedPlane

end TopologyByExample.HSpaceTransfer
