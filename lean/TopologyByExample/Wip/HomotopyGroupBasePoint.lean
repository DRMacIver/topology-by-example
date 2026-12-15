/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.HomotopyGroup
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
public import TopologyByExample.Wip.FiniteHomotopyGroups

/-!
# Change of base point for homotopy groups

A path `γ` from `x` to `y` induces an isomorphism `HomotopyGroup N X x ≃* HomotopyGroup N X y`
for every finite nonempty index type `N`. A generalized loop `p` at `x` is sent to the loop which
carries `p`, rescaled, on the cube of half the size about the centre, and runs along `γ` on the
shell between that cube and the boundary, with the parameter of `γ` given by the sup-distance to
the centre.

* `cubeRadius`, `cubeScale`: twice the sup-distance to the centre of the cube, and the rescaling
  of the cube about its centre;
* `genLoopTransport γ p`: the generalized loop described above;
* `FreelyHomotopicAlong c f g`: a homotopy from `f` to `g` that sends the boundary of the cube to
  `c s` at time `s`; if `f` and `g` are freely homotopic along `c` then `g` is homotopic to
  `genLoopTransport c f` (`FreelyHomotopicAlong.homotopic_genLoopTransport`), and `p` is freely
  homotopic to `genLoopTransport γ p` along `γ` (`freelyHomotopicAlong_genLoopTransport`);
* `homotopyGroupTransportEquiv γ`, `homotopyGroupTransport γ`: the induced bijection and group
  isomorphism;
* `nonempty_homotopyGroup_mulEquiv_of_joined`: points joined by a path have isomorphic homotopy
  groups `π_{n+1}`.

The last section applies this to finite order complexes and the connected Babel cube:

* `McCord.Realization.pathConnectedSpace`: the order complex of a finite partial order with
  connected upper set topology is path-connected;
* `ConnectedBabelCube.infinite_setOf_homotopyGroup_mulEquiv_realization_at`: for every connected
  finite order complex and every point `w` of it, infinitely many factors of the connected Babel
  cube have `π_{n+1}` at the given point isomorphic to `π_{n+1}` of the complex at `w`.

That section is the only part of this file that needs the Babel cube; the rest depends only on
Mathlib.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology unitInterval

namespace TopologyByExample

/-! ### Radius and rescaling in the cube -/

section Cube

variable {N : Type*}

/-- The centre of the cube `I^N`. -/
def cubeCenter : I^N := fun _ ↦ ⟨1 / 2, by norm_num, by norm_num⟩

/-- The affine map of ratio `1 / a` about the centre of the cube, clamped to the cube. -/
def cubeScale (a : ℝ) (t : I^N) : I^N :=
  fun i ↦ projIcc 0 1 zero_le_one (1 / 2 + ((t i : ℝ) - 1 / 2) / a)

/-- Rescaling by ratio `1` is the identity. -/
@[simp]
theorem cubeScale_one (t : I^N) : cubeScale 1 t = t := by
  ext i
  simp [cubeScale]

/-- Rescaling is jointly continuous in a nonzero ratio and the point. -/
theorem Continuous.cubeScale {Y : Type*} [TopologicalSpace Y] {a : Y → ℝ} {t : Y → I^N}
    (ha : Continuous a) (ht : Continuous t) (h0 : ∀ y, a y ≠ 0) :
    Continuous fun y ↦ TopologyByExample.cubeScale (a y) (t y) :=
  continuous_pi fun i ↦ continuous_projIcc.comp <| continuous_const.add <|
    ((continuous_subtypeVal.comp ((continuous_apply i).comp ht)).sub continuous_const).div ha h0

/-- The distance from a coordinate to the centre. -/
theorem dist_cubeCenter_apply (t : I^N) (i : N) :
    dist (t i) (cubeCenter i) = |(t i : ℝ) - 1 / 2| := by
  rw [Subtype.dist_eq, Real.dist_eq]
  rfl

variable [Fintype N]

/-- Twice the sup-distance from the centre of the cube: `0` at the centre and `1` on the
boundary. -/
def cubeRadius (t : I^N) : ℝ :=
  2 * dist t cubeCenter

/-- The radius is continuous. -/
theorem continuous_cubeRadius : Continuous (cubeRadius : (I^N) → ℝ) :=
  continuous_const.mul (continuous_id.dist continuous_const)

/-- The radius is at most `1`. -/
theorem cubeRadius_le_one (t : I^N) : cubeRadius t ≤ 1 := by
  have : dist t cubeCenter ≤ 1 / 2 := by
    refine (dist_pi_le_iff (by norm_num)).2 fun i ↦ ?_
    rw [dist_cubeCenter_apply, abs_le]
    have := unitInterval.nonneg (t i)
    have := unitInterval.le_one (t i)
    constructor <;> linarith
  unfold cubeRadius
  linarith

/-- The radius is `1` on the boundary. -/
theorem cubeRadius_eq_one {t : I^N} (ht : t ∈ Cube.boundary N) : cubeRadius t = 1 := by
  obtain ⟨i, hi⟩ := ht
  refine le_antisymm (cubeRadius_le_one t) ?_
  have h := dist_le_pi_dist t cubeCenter i
  rw [dist_cubeCenter_apply] at h
  unfold cubeRadius
  rcases hi with hi | hi <;> rw [hi] at h <;> norm_num at h <;> linarith

/-- Rescaling by a ratio `1 / a` sends the points at radius at least `a` to the boundary. -/
theorem cubeScale_mem_boundary {a : ℝ} (ha : 0 < a) {t : I^N} (h : a ≤ cubeRadius t) :
    cubeScale a t ∈ Cube.boundary N := by
  by_contra hb
  have key : ∀ i, |(t i : ℝ) - 1 / 2| < a / 2 := by
    intro i
    by_contra hi
    push Not at hi
    apply hb
    refine ⟨i, ?_⟩
    rcases le_abs'.1 hi with hi | hi
    · left
      have : ((t i : ℝ) - 1 / 2) / a ≤ -(1 / 2) := by
        rw [div_le_iff₀ ha]
        linarith
      exact projIcc_of_le_left _ (by linarith)
    · right
      have : 1 / 2 ≤ ((t i : ℝ) - 1 / 2) / a := by
        rw [le_div_iff₀ ha]
        linarith
      exact projIcc_of_right_le _ (by linarith)
  have : dist t cubeCenter < a / 2 :=
    (dist_pi_lt_iff (by positivity)).2 fun i ↦ by rw [dist_cubeCenter_apply]; exact key i
  unfold cubeRadius at h
  linarith

/-- The general shell construction is continuous: the inner cube of radius `a z` carries `P`,
rescaled, and the shell outside it is given by `B` as a function of the radius. -/
theorem continuous_shell {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {P : Y × (I^N) → X} {B : Y × ℝ → X} {a : Y → ℝ} (hP : Continuous P) (hB : Continuous B)
    (ha : Continuous a) (h0 : ∀ y, 0 < a y)
    (hPB : ∀ y, ∀ t ∈ Cube.boundary N, P (y, t) = B (y, a y)) :
    Continuous fun z : Y × (I^N) ↦ if cubeRadius z.2 ≤ a z.1 then
      P (z.1, cubeScale (a z.1) z.2) else B (z.1, cubeRadius z.2) := by
  refine Continuous.if_le ?_ ?_ (continuous_cubeRadius.comp continuous_snd)
    (ha.comp continuous_fst) ?_
  · exact hP.comp (continuous_fst.prodMk
      (Continuous.cubeScale (ha.comp continuous_fst) continuous_snd fun z ↦ (h0 z.1).ne'))
  · exact hB.comp (continuous_fst.prodMk (continuous_cubeRadius.comp continuous_snd))
  · intro z hz
    rw [hPB _ _ (cubeScale_mem_boundary (h0 _) hz.ge), hz]

end Cube

/-! ### Transport of generalized loops along a path -/

section Transport

variable {N X : Type*} [TopologicalSpace X] [Fintype N] {x y : X}

/-- The generalized loop at `y` obtained from a generalized loop `p` at `x` and a path `γ` from
`x` to `y`: the cube of radius `1 / 2` about the centre carries `p`, rescaled, and the point at
radius `r ≥ 1 / 2` goes to `γ (2 r - 1)`. -/
def genLoopTransport (γ : Path x y) (p : GenLoop N X x) : GenLoop N X y :=
  ⟨⟨fun t ↦ if cubeRadius t ≤ 1 / 2 then p (cubeScale (1 / 2) t)
      else γ (projIcc 0 1 zero_le_one (2 * cubeRadius t - 1)), by
    have := continuous_shell (Y := Unit) (P := fun z ↦ p z.2)
      (B := fun z ↦ γ (projIcc 0 1 zero_le_one (2 * z.2 - 1))) (a := fun _ ↦ 1 / 2)
      (by fun_prop) (by fun_prop) continuous_const (fun _ ↦ by norm_num)
      (fun _ t ht ↦ by simp [GenLoop.boundary p t ht])
    exact (this.comp (continuous_const.prodMk continuous_id :
      Continuous fun t : I^N ↦ ((), t))).congr fun _ ↦ rfl⟩, fun t ht ↦ by
    norm_num [cubeRadius_eq_one ht]⟩

/-- The values of the transport of a generalized loop along a path. -/
theorem genLoopTransport_apply (γ : Path x y) (p : GenLoop N X x) (t : I^N) :
    genLoopTransport γ p t = if cubeRadius t ≤ 1 / 2 then p (cubeScale (1 / 2) t)
      else γ (projIcc 0 1 zero_le_one (2 * cubeRadius t - 1)) :=
  rfl

/-- Transport along a path preserves homotopy of generalized loops. -/
theorem genLoopTransport_homotopic (γ : Path x y) {p q : GenLoop N X x}
    (h : GenLoop.Homotopic p q) :
    GenLoop.Homotopic (genLoopTransport γ p) (genLoopTransport γ q) := by
  obtain ⟨K⟩ := h
  exact ⟨{ toFun := fun z ↦ if cubeRadius z.2 ≤ 1 / 2 then K (z.1, cubeScale (1 / 2) z.2)
              else γ (projIcc 0 1 zero_le_one (2 * cubeRadius z.2 - 1))
           continuous_toFun := continuous_shell (P := fun z ↦ K z)
              (B := fun z ↦ γ (projIcc 0 1 zero_le_one (2 * z.2 - 1))) (a := fun _ ↦ 1 / 2)
              K.continuous (by fun_prop) continuous_const (fun _ ↦ by norm_num)
              fun s t ht ↦ by simp [K.eq_fst s ht, GenLoop.boundary p t ht]
           map_zero_left := fun t ↦ by simp [genLoopTransport_apply]
           map_one_left := fun t ↦ by simp [genLoopTransport_apply]
           prop' := fun s t ht ↦ by norm_num [genLoopTransport_apply, cubeRadius_eq_one ht] }⟩

/-- A generalized loop `f` at `x` and a generalized loop `g` at `y` are *freely homotopic along*
a path `c` from `x` to `y` if there is a homotopy from `f` to `g` sending the boundary of the
cube to `c s` at time `s`. -/
def FreelyHomotopicAlong (c : Path x y) (f : GenLoop N X x) (g : GenLoop N X y) : Prop :=
  ∃ F : ContinuousMap.Homotopy f.val g.val, ∀ s, ∀ t ∈ Cube.boundary N, F (s, t) = c s

namespace FreelyHomotopicAlong

omit [Fintype N] in
/-- Reversing a free homotopy along `c` gives a free homotopy along the reverse path. -/
theorem symm {c : Path x y} {f : GenLoop N X x} {g : GenLoop N X y}
    (h : FreelyHomotopicAlong c f g) : FreelyHomotopicAlong c.symm g f := by
  obtain ⟨F, hF⟩ := h
  exact ⟨F.symm, fun s t ht ↦ by simp [hF _ t ht]⟩

/-- If `f` and `g` are freely homotopic along `c`, then `g` is homotopic to the transport of `f`
along `c`. -/
theorem homotopic_genLoopTransport {c : Path x y} {f : GenLoop N X x} {g : GenLoop N X y}
    (h : FreelyHomotopicAlong c f g) : GenLoop.Homotopic g (genLoopTransport c f) := by
  obtain ⟨F, hF⟩ := h
  refine ⟨{ toFun := fun z ↦ if cubeRadius z.2 ≤ 1 - (z.1 : ℝ) / 2 then
                F (σ z.1, cubeScale (1 - (z.1 : ℝ) / 2) z.2)
              else c (projIcc 0 1 zero_le_one (2 * cubeRadius z.2 - 1))
            continuous_toFun := continuous_shell (P := fun z ↦ F (σ z.1, z.2))
              (B := fun z ↦ c (projIcc 0 1 zero_le_one (2 * z.2 - 1)))
              (a := fun s ↦ 1 - (s : ℝ) / 2) (by fun_prop) (by fun_prop) (by fun_prop)
              (fun s ↦ by linarith [unitInterval.le_one s]) fun s t ht ↦ ?_
            map_zero_left := fun t ↦ by simp [cubeRadius_le_one]
            map_one_left := fun t ↦ by norm_num [genLoopTransport_apply]
            prop' := fun s t ht ↦ ?_ }⟩
  · have : 2 * (1 - (s : ℝ) / 2) - 1 = (σ s : ℝ) := by rw [coe_symm_eq]; ring
    simp only [hF _ t ht, this, projIcc_val]
  · change (if cubeRadius t ≤ 1 - (s : ℝ) / 2 then F (σ s, cubeScale (1 - (s : ℝ) / 2) t)
      else c (projIcc 0 1 zero_le_one (2 * cubeRadius t - 1))) = g t
    rw [GenLoop.boundary g t ht, cubeRadius_eq_one ht]
    split_ifs with hs
    · have h0 : (s : ℝ) = 0 := le_antisymm (by linarith) (unitInterval.nonneg s)
      obtain rfl : s = 0 := Subtype.ext h0
      rw [hF _ _ (cubeScale_mem_boundary (by norm_num) (by simp [cubeRadius_eq_one ht]))]
      simp
    · norm_num

omit [Fintype N] in
/-- Two free homotopies along the same path combine, along the `i`th coordinate, into a free
homotopy of the concatenations. -/
theorem transAt [DecidableEq N] (i : N) {c : Path x y} {f f' : GenLoop N X x}
    {g g' : GenLoop N X y} (h : FreelyHomotopicAlong c f g) (h' : FreelyHomotopicAlong c f' g') :
    FreelyHomotopicAlong c (GenLoop.transAt i f f') (GenLoop.transAt i g g') := by
  obtain ⟨F, hF⟩ := h
  obtain ⟨F', hF'⟩ := h'
  have hb : ∀ (t : I^N) (u : I), (u = 0 ∨ u = 1) → Function.update t i u ∈ Cube.boundary N :=
    fun t u hu ↦ ⟨i, by simpa using hu⟩
  refine ⟨{ toFun := fun z ↦ if (z.2 i : ℝ) ≤ 1 / 2 then
                F (z.1, Function.update z.2 i (projIcc 0 1 zero_le_one (2 * z.2 i)))
              else F' (z.1, Function.update z.2 i (projIcc 0 1 zero_le_one (2 * z.2 i - 1)))
            continuous_toFun := ?_
            map_zero_left := fun t ↦ ?_
            map_one_left := fun t ↦ ?_ }, fun s t ht ↦ ?_⟩
  · refine Continuous.if_le (by fun_prop) (by fun_prop) (by fun_prop) continuous_const ?_
    intro z hz
    rw [hF _ _ (hb _ _ (Or.inr ?_)), hF' _ _ (hb _ _ (Or.inl ?_))]
    · rw [hz]; norm_num
    · rw [hz]; norm_num
  · simp only [ContinuousMap.Homotopy.apply_zero]
    rfl
  · simp only [ContinuousMap.Homotopy.apply_one]
    rfl
  · change (if (t i : ℝ) ≤ 1 / 2 then
        F (s, Function.update t i (projIcc 0 1 zero_le_one (2 * t i)))
      else F' (s, Function.update t i (projIcc 0 1 zero_le_one (2 * t i - 1)))) = c s
    obtain ⟨j, hj⟩ := ht
    by_cases hji : j = i
    · subst hji
      rcases hj with hj | hj
      · rw [ite_eq_left (by rw [hj]; norm_num)]
        exact hF _ _ (hb _ _ (Or.inl (by rw [hj]; norm_num)))
      · rw [ite_eq_right (by rw [hj]; norm_num)]
        exact hF' _ _ (hb _ _ (Or.inr (by rw [hj]; norm_num)))
    · have hu : ∀ u, Function.update t i u ∈ Cube.boundary N :=
        fun u ↦ ⟨j, by rwa [Function.update_of_ne hji]⟩
      split_ifs
      exacts [hF _ _ (hu _), hF' _ _ (hu _)]

end FreelyHomotopicAlong

/-- A generalized loop is freely homotopic along `γ` to its transport along `γ`. -/
theorem freelyHomotopicAlong_genLoopTransport (γ : Path x y) (p : GenLoop N X x) :
    FreelyHomotopicAlong γ p (genLoopTransport γ p) := by
  refine ⟨{ toFun := fun z ↦ if cubeRadius z.2 ≤ 1 - (z.1 : ℝ) / 2 then
                p (cubeScale (1 - (z.1 : ℝ) / 2) z.2)
              else γ (projIcc 0 1 zero_le_one (2 * cubeRadius z.2 - 2 + z.1))
            continuous_toFun := continuous_shell (Y := I) (P := fun z ↦ p z.2)
              (B := fun z ↦ γ (projIcc 0 1 zero_le_one (2 * z.2 - 2 + z.1)))
              (a := fun s ↦ 1 - (s : ℝ) / 2) (by fun_prop) (by fun_prop) (by fun_prop)
              (fun s ↦ by linarith [unitInterval.le_one s]) fun s t ht ↦ ?_
            map_zero_left := fun t ↦ by simp [cubeRadius_le_one]
            map_one_left := fun t ↦ ?_ }, fun s t ht ↦ ?_⟩
  · have : 2 * (1 - (s : ℝ) / 2) - 2 + s = 0 := by ring
    simp [this, GenLoop.boundary p t ht]
  · have : ∀ r : ℝ, 2 * r - 2 + 1 = 2 * r - 1 := fun r ↦ by ring
    norm_num [genLoopTransport_apply, this]
  · change (if cubeRadius t ≤ 1 - (s : ℝ) / 2 then p (cubeScale (1 - (s : ℝ) / 2) t)
      else γ (projIcc 0 1 zero_le_one (2 * cubeRadius t - 2 + s))) = γ s
    rw [cubeRadius_eq_one ht]
    split_ifs with hs
    · have h0 : (s : ℝ) = 0 := le_antisymm (by linarith) (unitInterval.nonneg s)
      obtain rfl : s = 0 := Subtype.ext h0
      rw [GenLoop.boundary p _ (cubeScale_mem_boundary (by norm_num)
        (by simp [cubeRadius_eq_one ht]))]
      simp
    · norm_num

end Transport

/-! ### The induced isomorphism of homotopy groups -/

section HomotopyGroup

variable {N X : Type*} [TopologicalSpace X] [Fintype N] {x y : X}

/-- The bijection `HomotopyGroup N X x ≃ HomotopyGroup N X y` induced by a path from `x` to `y`;
its inverse is induced by the reverse path. -/
def homotopyGroupTransportEquiv (γ : Path x y) : HomotopyGroup N X x ≃ HomotopyGroup N X y where
  toFun := Quotient.map' (genLoopTransport γ) fun _ _ ↦ genLoopTransport_homotopic γ
  invFun := Quotient.map' (genLoopTransport γ.symm) fun _ _ ↦ genLoopTransport_homotopic γ.symm
  left_inv a := Quotient.inductionOn a fun p ↦ Quotient.sound
    (freelyHomotopicAlong_genLoopTransport γ p).symm.homotopic_genLoopTransport.symm
  right_inv b := Quotient.inductionOn b fun q ↦ Quotient.sound <| by
    have h := (freelyHomotopicAlong_genLoopTransport γ.symm q).symm
    rw [Path.symm_symm] at h
    exact h.homotopic_genLoopTransport.symm

/-- The bijection induced by a path sends the class of a generalized loop to the class of its
transport. -/
theorem homotopyGroupTransportEquiv_mk (γ : Path x y) (p : GenLoop N X x) :
    homotopyGroupTransportEquiv γ (⟦p⟧ : HomotopyGroup N X x) = ⟦genLoopTransport γ p⟧ :=
  rfl

/-- The inverse of the bijection induced by a path is the bijection induced by the reverse
path. -/
theorem homotopyGroupTransportEquiv_symm (γ : Path x y) :
    (homotopyGroupTransportEquiv γ : HomotopyGroup N X x ≃ _).symm =
      homotopyGroupTransportEquiv γ.symm :=
  Equiv.ext fun _ ↦ rfl

variable [DecidableEq N] [Nonempty N]

/-- The isomorphism `HomotopyGroup N X x ≃* HomotopyGroup N X y` induced by a path from `x` to
`y`, for a finite nonempty index type `N` (in particular `π_{n+1}(X, x) ≃* π_{n+1}(X, y)`). -/
def homotopyGroupTransport (γ : Path x y) : HomotopyGroup N X x ≃* HomotopyGroup N X y where
  toEquiv := homotopyGroupTransportEquiv γ
  map_mul' a b := Quotient.inductionOn₂ a b fun p q ↦ by
    let i : N := Classical.arbitrary N
    change homotopyGroupTransportEquiv γ
        (((· * ·) : HomotopyGroup N X x → _ → _) (Quotient.mk' p) (Quotient.mk' q)) =
      ((· * ·) : HomotopyGroup N X y → _ → _) (homotopyGroupTransportEquiv γ (Quotient.mk' p))
        (homotopyGroupTransportEquiv γ (Quotient.mk' q))
    erw [HomotopyGroup.mul_spec (i := i)]
    change (Quotient.mk' (genLoopTransport γ (GenLoop.transAt i q p)) :
        HomotopyGroup N X y) =
      ((· * ·) : HomotopyGroup N X y → _ → _) (Quotient.mk' (genLoopTransport γ p))
        (Quotient.mk' (genLoopTransport γ q))
    erw [HomotopyGroup.mul_spec (i := i)]
    exact Quotient.sound (((freelyHomotopicAlong_genLoopTransport γ q).transAt i
      (freelyHomotopicAlong_genLoopTransport γ p)).homotopic_genLoopTransport.symm)

/-- The isomorphism induced by a path sends the class of a generalized loop to the class of its
transport. -/
theorem homotopyGroupTransport_mk (γ : Path x y) (p : GenLoop N X x) :
    homotopyGroupTransport γ (⟦p⟧ : HomotopyGroup N X x) = ⟦genLoopTransport γ p⟧ :=
  rfl

/-- The inverse of the isomorphism induced by a path is the isomorphism induced by the reverse
path. -/
theorem homotopyGroupTransport_symm (γ : Path x y) :
    (homotopyGroupTransport γ : HomotopyGroup N X x ≃* _).symm = homotopyGroupTransport γ.symm :=
  MulEquiv.toEquiv_injective (homotopyGroupTransportEquiv_symm γ)

end HomotopyGroup

/-- Points joined by a path have bijective homotopy sets `HomotopyGroup N X ·`, for every finite
index type `N`. -/
theorem nonempty_homotopyGroup_equiv_of_joined {N X : Type*} [TopologicalSpace X] [Finite N]
    {x y : X} (h : Joined x y) : Nonempty (HomotopyGroup N X x ≃ HomotopyGroup N X y) :=
  have := Fintype.ofFinite N
  ⟨homotopyGroupTransportEquiv h.somePath⟩

/-- Points joined by a path have isomorphic homotopy groups `HomotopyGroup N X ·`, for every
finite nonempty index type `N`. -/
theorem nonempty_homotopyGroup_mulEquiv_of_joined_of_finite {N X : Type*} [TopologicalSpace X]
    [Finite N] [DecidableEq N] [Nonempty N] {x y : X} (h : Joined x y) :
    Nonempty (HomotopyGroup N X x ≃* HomotopyGroup N X y) :=
  have := Fintype.ofFinite N
  ⟨homotopyGroupTransport h.somePath⟩

/-- Points joined by a path have isomorphic homotopy groups `π_{n+1}`. -/
theorem nonempty_homotopyGroup_mulEquiv_of_joined {X : Type*} [TopologicalSpace X] {x y : X}
    (h : Joined x y) (n : ℕ) :
    Nonempty (HomotopyGroup.Pi (n + 1) X x ≃* HomotopyGroup.Pi (n + 1) X y) :=
  ⟨homotopyGroupTransport h.somePath⟩

/-- In a path-connected space all homotopy groups `π_{n+1}` are isomorphic. -/
theorem nonempty_homotopyGroup_mulEquiv_of_pathConnectedSpace {X : Type*} [TopologicalSpace X]
    [PathConnectedSpace X] (x y : X) (n : ℕ) :
    Nonempty (HomotopyGroup.Pi (n + 1) X x ≃* HomotopyGroup.Pi (n + 1) X y) :=
  nonempty_homotopyGroup_mulEquiv_of_joined (PathConnectedSpace.joined x y) n

/-! ### Finite order complexes and the connected Babel cube -/

namespace McCord.Realization

/-- The order complex of a finite partial order whose upper set topology is connected is
path-connected. -/
theorem pathConnectedSpace (α : Type*) [PartialOrder α] [Fintype α]
    [ConnectedSpace (WithUpperSet α)] : PathConnectedSpace (Realization α) := by
  have : Finite (WithUpperSet α) := inferInstanceAs (Finite α)
  have : PathConnectedSpace (WithUpperSet α) := .of_locallyPathConnectedSpace
  obtain ⟨a⟩ := (inferInstance : Nonempty (WithUpperSet α))
  exact ⟨⟨vertex (WithUpperSet.ofUpperSet a)⟩, fun w z ↦
    (joined_iff_comparison_joined w z).2 (PathConnectedSpace.joined _ _)⟩

end McCord.Realization

namespace ConnectedBabelCube

open BabelCube

/-- For every finite partial order `α` whose upper set topology is connected, every point `w` of
its order complex and every point `x` of the connected Babel cube, there are infinitely many
connected classes `i` for which `π_{n+1}(Factor i, x i)` is isomorphic to `π_{n+1}(|α|, w)`. -/
theorem infinite_setOf_homotopyGroup_mulEquiv_realization_at (x : ConnectedBabelCube) (n : ℕ)
    (α : Type) [PartialOrder α] [Fintype α] [ConnectedSpace (WithUpperSet α)]
    (w : McCord.Realization α) :
    {i : ConnectedIndex | Nonempty (HomotopyGroup.Pi (n + 1) (Factor i.val) (x i) ≃*
      HomotopyGroup.Pi (n + 1) (McCord.Realization α) w)}.Infinite := by
  have := McCord.Realization.pathConnectedSpace α
  refine (infinite_setOf_homotopyGroup_mulEquiv_realization x n α).mono ?_
  rintro i ⟨w', ⟨E⟩⟩
  obtain ⟨E'⟩ := nonempty_homotopyGroup_mulEquiv_of_pathConnectedSpace w' w n
  exact ⟨E.trans E'⟩

end ConnectedBabelCube

end TopologyByExample
