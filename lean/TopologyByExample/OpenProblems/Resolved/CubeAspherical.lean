/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeQuotient
public import TopologyByExample.Theorems.DoubleAspherical
public import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.CWCompact1D
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.DoubleAspherical
import Mathlib.Topology.Homotopy.Product

/-!
# Asphericity of the cubical space of a graph

The cubical space of a finite graph is aspherical. Cut it along the points at which one
coordinate `v` vanishes. Either side retracts to the cubical space without that coordinate.
The common part is the product of the cubical space of the neighbours of `v` with a finite
discrete space, and it is detected on fundamental groups by setting all other coordinates to
one. So the union theorem for aspherical spaces applies, by induction on the number of
coordinates. Small boxes around a point are star-shaped, which provides the local
contractibility needed for a simply connected covering.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.CubeManifold

open AsphericalUnion Wedge Wedge.IsOpenWedge

section General

variable {X Y D : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace D]

private theorem injective_of_equiv (e : ContinuousMap.HomotopyEquiv Y X) (y : Y) :
    Function.Injective (FundamentalGroup.map e.toFun y) := by
  let E := FundamentalGroupoidFunctor.equivOfHomotopyEquiv e
  intro a b hab
  apply CategoryTheory.End.ext
  apply E.functor.map_injective
  exact congrArg CategoryTheory.End.asHom hab

theorem aspherical_of_discrete [DiscreteTopology D] : AsphericalSpace D where
  out x n hn := by
    refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ ?_⟩
    have hc (p : GenLoop (Fin n) D x) (t : Fin n → I) : p t = x := by
      have h0 : (fun _ ↦ 0 : Fin n → I) ∈ Cube.boundary (Fin n) :=
        ⟨⟨0, by omega⟩, Or.inl rfl⟩
      exact (p.val.continuous.isConst_of_preconnectedSpace t _).trans (p.property _ h0)
    rw [show p = q from GenLoop.ext _ _ fun t ↦ (hc p t).trans (hc q t).symm]

theorem fst_injective [DiscreteTopology D] (z : X × D) :
    Function.Injective (FundamentalGroup.map (ContinuousMap.fst : C(X × D, X)) z) := by
  rintro ⟨a⟩ ⟨b⟩ hab
  replace hab := congrArg End.asHom hab
  congr 1
  induction a using Path.Homotopic.Quotient.ind with | mk γ =>
  induction b using Path.Homotopic.Quotient.ind with | mk δ =>
  have h : (γ.map continuous_fst).Homotopic (δ.map continuous_fst) :=
    Path.Homotopic.Quotient.exact hab
  apply Path.Homotopic.Quotient.eq.mpr
  have hc (γ : Path z z) (t : I) : (γ t).2 = z.2 := by
    have : (γ t).2 = (γ 0).2 :=
      (continuous_snd.comp γ.continuous).isConst_of_preconnectedSpace t 0
    rw [this, γ.source]
  obtain ⟨H⟩ := h
  refine ⟨⟨⟨⟨fun p ↦ (H p, z.2), by fun_prop⟩, fun t ↦ ?_, fun t ↦ ?_⟩, fun s t ht ↦ ?_⟩⟩
  · exact Prod.ext (H.apply_zero t) (hc γ t).symm
  · exact Prod.ext (H.apply_one t) (hc δ t).symm
  · exact Prod.ext (H.eq_fst s ht) (hc γ t).symm

private theorem homotopic_of_eq {f g : C(X, Y)} (h : f = g) : f.Homotopic g := by rw [h]

private theorem small {s t : ℝ} (hs : s < 1 / 2) (h0 : 0 ≤ t) (h1 : t ≤ 1) :
    (1 - t) * s < 1 / 2 := by
  rcases h0.eq_or_lt with rfl | h
  · simpa using hs
  · nlinarith [mul_nonneg (sub_nonneg.mpr h1) (sub_nonneg.mpr hs.le)]

end General

variable {V : Type} {adj : V → V → Prop} {S : Set V}

/-- Small boxes are star-shaped. -/
theorem localContractible [Finite V] : LocalHomotopy.LocalContractible (Cubes adj S) := by
  have := Fintype.ofFinite V
  intro x u hu
  obtain ⟨u', hu', hs⟩ := (mem_nhds_subtype _ _ _).mp hu
  obtain ⟨e, he, hb⟩ := Metric.mem_nhds_iff.mp hu'
  let W : Set V := {v | |x.val v| ≠ 1}
  let d (v : V) : ℝ := if |x.val v| = 1 then 1 else 1 - |x.val v|
  have hd (v : V) : 0 < d v := by
    by_cases h : |x.val v| = 1
    · simp [d, h]
    · have := lt_of_le_of_ne (x.property.1 v) h
      simp only [d, h, ite_false]
      linarith
  let N : Set (Cubes adj S) := {y | dist y.val x.val < e ∧ ∀ v, |y.val v - x.val v| < d v}
  have hc (v : V) : Continuous fun y : Cubes adj S ↦ y.val v :=
    (continuous_apply v).comp continuous_subtypeVal
  have ho : IsOpen N := by
    have hd' : Continuous fun y : Cubes adj S ↦ dist y.val x.val :=
      continuous_subtypeVal.dist continuous_const
    change IsOpen ({y : Cubes adj S | dist y.val x.val < e} ∩
      {y : Cubes adj S | ∀ v, |y.val v - x.val v| < d v})
    refine (isOpen_lt hd' continuous_const).inter ?_
    have : {y : Cubes adj S | ∀ v, |y.val v - x.val v| < d v} =
        ⋂ v, {y : Cubes adj S | |y.val v - x.val v| < d v} := by
      ext y; simp
    change IsOpen {y : Cubes adj S | ∀ v, |y.val v - x.val v| < d v}
    rw [this]
    refine isOpen_iInter_of_finite fun v ↦ ?_
    have hv : Continuous fun y : Cubes adj S ↦ |y.val v - x.val v| :=
      ((hc v).sub continuous_const).abs
    exact isOpen_lt hv continuous_const
  have hx : x ∈ N := ⟨by simpa using he, fun v ↦ by simpa using hd v⟩
  refine ⟨N, ho.mem_nhds hx, ho, fun y hy ↦ hs (hb hy.1), ?_⟩
  have hfree {y : Cubes adj S} (hy : y ∈ N) (v : V) (hv : |y.val v| = 1) : |x.val v| = 1 := by
    by_contra hne
    have := hy.2 v
    simp only [d, hne, ite_false] at this
    have h1 := abs_sub_abs_le_abs_sub (y.val v) (x.val v)
    linarith
  have hseg (y : N) (t : I) : (1 - (t : ℝ)) • y.val.val + (t : ℝ) • x.val ∈ Cubes adj S := by
    by_cases ht : (t : ℝ) = 1
    · rw [ht, sub_self, zero_smul, zero_add, one_smul]
      exact x.property
    refine mem_of_clique {v | |y.val.val v| ≠ 1} (fun v ↦ ?_) (fun v hv ↦ ?_)
      (fun u hu v hv huv ↦ y.val.property.2.2 u v huv hu hv) fun v hv hv' ↦ ?_
    · have a := abs_le.mp (y.val.property.1 v)
      have b := abs_le.mp (x.property.1 v)
      have h0 := t.property.1
      have h1 := t.property.2
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      rw [abs_le]
      constructor <;> nlinarith
    · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, y.val.property.2.1 v hv,
        x.property.2.1 v hv]
      ring
    · apply hv
      have hx1 := hfree y.property v hv'
      have hd1 := y.property.2 v
      simp only [d, hx1, ite_true] at hd1
      have : y.val.val v = x.val v := by
        rcases (abs_eq zero_le_one).mp hv' with a | a <;>
          rcases (abs_eq zero_le_one).mp hx1 with b | b <;> rw [a, b] at hd1 ⊢ <;>
          norm_num at hd1
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, ← this]
      rw [show (1 - (t : ℝ)) * y.val.val v + t * y.val.val v = y.val.val v by ring]
      exact hv'
  have hnear (y : N) (t : I) (v : V) :
      |((1 - (t : ℝ)) • y.val.val + (t : ℝ) • x.val) v - x.val v| ≤ |y.val.val v - x.val v| := by
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    rw [show (1 - (t : ℝ)) * y.val.val v + t * x.val v - x.val v =
      (1 - t) * (y.val.val v - x.val v) by ring, abs_mul]
    have h0 := t.property.1
    have h1 := t.property.2
    exact mul_le_of_le_one_left (abs_nonneg _) (by rw [abs_le]; constructor <;> linarith)
  have hN (y : N) (t : I) : (⟨_, hseg y t⟩ : Cubes adj S) ∈ N := by
    refine ⟨lt_of_le_of_lt ?_ y.property.1, fun v ↦ (hnear y t v).trans_lt (y.property.2 v)⟩
    exact (dist_pi_le_iff dist_nonneg).mpr fun v ↦
      (hnear y t v).trans (dist_le_pi_dist y.val.val x.val v)
  change ContractibleSpace N
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨⟨x, hx⟩, ⟨⟨⟨fun p ↦ ⟨⟨_, hseg p.2 p.1⟩, hN p.2 p.1⟩, ?_⟩, fun y ↦ ?_, fun y ↦ ?_⟩⟩⟩
  · refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
    fun_prop
  · exact Subtype.ext (Subtype.ext (by simp))
  · exact Subtype.ext (Subtype.ext (by simp))

section Side

variable (v : V)

/-- One side of the hyperplane, slightly enlarged. -/
def Side (adj : V → V → Prop) (S : Set V) (v : V) (b : Bool) : Set (Cubes adj S) :=
  {x | sg b * x.val v < 1 / 2}

theorem isOpen_side (b : Bool) : IsOpen (Side adj S v b) :=
  isOpen_lt (continuous_const.mul ((continuous_apply v).comp continuous_subtypeVal))
    continuous_const

/-- Homotopies inside a set of points which is closed under the segments used. -/
private theorem homotopic_in {A : Set (Cubes adj S)} (f g : C(A, A))
    (h : ∀ x, ∃ F : Set V, (∀ u ∈ F, ∀ v ∈ F, u ≠ v → adj u v) ∧
      ∀ v, v ∉ F → (f x).val.val v = (g x).val.val v ∧ |(f x).val.val v| = 1)
    (hA : ∀ x : A, ∀ t : I, ∀ y : Cubes adj S,
      y.val = (1 - (t : ℝ)) • (f x).val.val + (t : ℝ) • (g x).val.val → y ∈ A) :
    f.Homotopic g := by
  have hm (p : I × A) : (1 - (p.1 : ℝ)) • (f p.2).val.val + (p.1 : ℝ) • (g p.2).val.val ∈
      Cubes adj S := by
    obtain ⟨F, hF, hv⟩ := h p.2
    exact segment_mem (f p.2).val.property (g p.2).val.property F hF hv
      p.1.property.1 p.1.property.2
  refine ⟨⟨⟨fun p ↦ ⟨⟨_, hm p⟩, hA p.2 p.1 _ rfl⟩, ?_⟩, fun x ↦ ?_, fun x ↦ ?_⟩⟩
  · refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
    fun_prop
  · exact Subtype.ext (Subtype.ext (by simp))
  · exact Subtype.ext (Subtype.ext (by simp))

variable [DecidableEq V]

theorem abs_neg_sg (b : Bool) : |-sg b| = 1 := by rw [abs_neg, abs_sg]

theorem put_mem_side (hv : v ∈ S) (b : Bool) (y : Cubes adj (S \ {v})) :
    put v (-sg b) (abs_neg_sg b) hv y ∈ Side adj S v b := by
  change sg b * Function.update y.val v (-sg b) v < 1 / 2
  rw [Function.update_self]
  cases b <;> norm_num [sg]

/-- The face opposite to the hyperplane, inside one side. -/
def putSide (hv : v ∈ S) (b : Bool) : C(Cubes adj (S \ {v}), Side adj S v b) :=
  ⟨fun y ↦ ⟨put v (-sg b) (abs_neg_sg b) hv y, put_mem_side v hv b y⟩,
    (put v (-sg b) (abs_neg_sg b) hv).continuous.subtype_mk _⟩

/-- Either side is homotopy equivalent to the space without the coordinate. -/
def sideEquiv (hv : v ∈ S) (b : Bool) :
    ContinuousMap.HomotopyEquiv (Side adj S v b) (Cubes adj (S \ {v})) where
  toFun := (drop v).comp (incl (Side adj S v b))
  invFun := putSide v hv b
  left_inv := by
    refine ContinuousMap.Homotopic.symm (homotopic_in _ _ (fun x ↦ ?_) fun x t y hy ↦ ?_)
    · refine ⟨{u | |x.val.val u| ≠ 1}, fun u hu w hw huw ↦ x.val.property.2.2 u w huw hu hw,
        fun u hu ↦ ?_⟩
      have hu' : |x.val.val u| = 1 := not_not.mp hu
      refine ⟨?_, hu'⟩
      change x.val.val u = Function.update (Function.update x.val.val v 1) v (-sg b) u
      by_cases e : u = v
      · subst e
        have hx : sg b * x.val.val u < 1 / 2 := x.property
        rw [Function.update_self]
        rcases (abs_eq zero_le_one).mp hu' with a | a <;> rw [a] at hx ⊢ <;>
          cases b <;> first | (exfalso; norm_num [sg] at hx; done) | norm_num [sg]
      · simp [e]
    · have hx : sg b * x.val.val v < 1 / 2 := x.property
      change sg b * y.val v < 1 / 2
      rw [hy]
      change sg b * ((1 - (t : ℝ)) * x.val.val v +
        t * Function.update (Function.update x.val.val v 1) v (-sg b) v) < 1 / 2
      rw [Function.update_self]
      have h0 := t.property.1
      have h1 := t.property.2
      have h2 : sg b * sg b = 1 := by cases b <;> norm_num [sg]
      have h3 := small hx h0 h1
      linarith [show sg b * ((1 - (t : ℝ)) * x.val.val v + t * -sg b) =
        (1 - (t : ℝ)) * (sg b * x.val.val v) - t by linear_combination (-(t : ℝ)) * h2]
  right_inv := by
    refine homotopic_of_eq (ContinuousMap.ext fun x ↦ Subtype.ext (funext fun u ↦ ?_))
    change Function.update (Function.update x.val v (-sg b)) v 1 u = x.val u
    by_cases e : u = v
    · subst e
      simp [x.property.2.1 u fun h ↦ h.2 rfl]
    · simp [e]

end Side

section Middle

variable (adj S) in
/-- The neighbours of `v` in `S`. -/
def Nbr (v : V) : Set V := {u | u ∈ S ∧ u ≠ v ∧ adj v u}

variable (adj S) in
/-- The possible signs of the coordinates of `S` not adjacent to `v`. -/
def Signs (v : V) : Set (V → ℝ) :=
  {d | (∀ u, |d u| = 1) ∧ ∀ u, u ∉ S \ {v} ∨ adj v u → d u = 1}

instance [Finite V] (v : V) : Finite (Signs adj S v) := by
  have := Fintype.ofFinite V
  refine Set.Finite.subset (Set.Finite.pi' (t := fun _ : V ↦ ({1, -1} : Set ℝ))
    fun _ ↦ Set.toFinite _) fun d hd u ↦ ?_
  exact (abs_eq zero_le_one).mp (hd.1 u)

variable (hs : ∀ u w, adj u w → adj w u) (v : V) (hv : v ∈ S)

open scoped Classical in
/-- Setting all coordinates outside a smaller set to one. -/
def restrict (N : Set V) (_hN : N ⊆ S) : C(Cubes adj S, Cubes adj N) where
  toFun x := ⟨fun u ↦ if u ∈ N then x.val u else 1, by
    refine mem_of_clique {u | |x.val u| ≠ 1 ∧ u ∈ N} (fun u ↦ ?_) (fun u hu ↦ by simp [hu])
      (fun u hu w hw huw ↦ x.property.2.2 u w huw hu.1 hw.1) fun u hu ↦ ?_
    · split_ifs
      · exact x.property.1 u
      · simp
    · by_cases h : u ∈ N
      · exact ⟨by simpa [h] using hu, h⟩
      · simp [h] at hu⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun u ↦ ?_) _
    split_ifs
    · exact (continuous_apply u).comp continuous_subtypeVal
    · exact continuous_const

theorem nbr_subset : Nbr adj S v ⊆ S := fun _ h ↦ h.1

/-- The points at which the coordinate is small. -/
abbrev Mid (adj : V → V → Prop) (S : Set V) (v : V) : Set (Cubes adj S) :=
  Side adj S v false ∩ Side adj S v true

theorem mid_free (x : Mid adj S v) : |x.val.val v| ≠ 1 := by
  have h1 : sg false * x.val.val v < 1 / 2 := x.property.1
  have h2 : sg true * x.val.val v < 1 / 2 := x.property.2
  simp only [sg, Bool.false_eq_true, ite_false, ite_true] at h1 h2
  intro h
  rcases (abs_eq zero_le_one).mp h with a | a <;> rw [a] at h1 h2
  · norm_num at h1
  · norm_num at h2

theorem mid_sign (x : Mid adj S v) (u : V) (hu : u ≠ v) (hn : u ∉ Nbr adj S v) :
    |x.val.val u| = 1 := by
  by_contra hc
  have hS : u ∈ S := by
    by_contra h
    exact hc (by rw [x.val.property.2.1 u h, abs_one])
  exact hn ⟨hS, hu, x.val.property.2.2 v u hu.symm (mid_free v x) hc⟩

open scoped Classical in
/-- The signs of the coordinates which cannot move together with `v`. -/
def signs : C(Mid adj S v, Signs adj S v) where
  toFun x := ⟨fun u ↦ if u = v ∨ u ∈ Nbr adj S v then 1 else x.val.val u, by
    refine ⟨fun u ↦ ?_, fun u hu ↦ ?_⟩ <;> dsimp only
    · split_ifs with h
      · simp
      · rw [not_or] at h
        exact mid_sign v x u h.1 h.2
    · split_ifs with h
      · rfl
      · rw [not_or] at h
        refine x.val.property.2.1 u fun hS ↦ ?_
        rcases hu with hu | hu
        · exact hu ⟨hS, h.1⟩
        · exact h.2 ⟨hS, h.1, hu⟩⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun u ↦ ?_) _
    split_ifs
    · exact continuous_const
    · exact (continuous_apply u).comp (continuous_subtypeVal.comp continuous_subtypeVal)

open scoped Classical in
include hs hv in
theorem join_mem (y : Cubes adj (Nbr adj S v)) (d : Signs adj S v) :
    (fun u ↦ if u = v then 0 else y.val u * d.val u) ∈ Cubes adj S := by
  have hy (u : V) (hu : |y.val u| ≠ 1) : u ∈ Nbr adj S v := by
    by_contra h
    exact hu (by rw [y.property.2.1 u h, abs_one])
  refine mem_of_clique {u | u = v ∨ |y.val u| ≠ 1} (fun u ↦ ?_) (fun u hu ↦ ?_) ?_ fun u hu ↦ ?_
  · split_ifs
    · simp
    · rw [abs_mul, d.property.1 u, mul_one]
      exact y.property.1 u
  · have h1 : u ≠ v := fun e ↦ hu (e ▸ hv)
    rw [ite_eq_right h1, y.property.2.1 u fun h ↦ hu h.1, d.property.2 u (Or.inl fun h ↦ hu h.1),
      one_mul]
  · rintro u (rfl | hu) w (rfl | hw) huw
    · exact absurd rfl huw
    · exact (hy w hw).2.2
    · exact hs _ _ (hy u hu).2.2
    · exact y.property.2.2 u w huw hu hw
  · by_cases h : u = v
    · exact Or.inl h
    · refine Or.inr fun h1 ↦ hu ?_
      rw [ite_eq_right h, abs_mul, d.property.1 u, h1, one_mul]

open scoped Classical in
/-- The middle part is the product of the space of the neighbours with a finite set. -/
def midEquiv : ContinuousMap.HomotopyEquiv (Mid adj S v)
    (Cubes adj (Nbr adj S v) × Signs adj S v) where
  toFun := ((restrict _ (nbr_subset v)).comp (incl (Mid adj S v))).prodMk (signs v)
  invFun := ⟨fun p ↦ ⟨⟨_, join_mem hs v hv p.1 p.2⟩, by
    constructor <;>
    · change _ * (if v = v then (0 : ℝ) else _) < 1 / 2
      norm_num⟩, by
    refine Continuous.subtype_mk (Continuous.subtype_mk (continuous_pi fun u ↦ ?_) _) _
    split_ifs
    · exact continuous_const
    · exact ((continuous_apply u).comp (continuous_subtypeVal.comp continuous_fst)).mul
        ((continuous_apply u).comp (continuous_subtypeVal.comp continuous_snd))⟩
  left_inv := by
    classical
    have hval (x : Mid adj S v) (u : V) : (if u = v then 0 else
        ((restrict (Nbr adj S v) (nbr_subset v)) x.val).val u * (signs v x).val u) =
        if u = v then 0 else x.val.val u := by
      change (if u = v then 0 else (if u ∈ Nbr adj S v then x.val.val u else 1) *
        if u = v ∨ u ∈ Nbr adj S v then 1 else x.val.val u) = _
      by_cases h : u = v
      · simp [h]
      · by_cases h' : u ∈ Nbr adj S v <;> simp [h, h']
    refine ContinuousMap.Homotopic.symm (homotopic_in _ _ (fun x ↦ ?_) fun x t y hy ↦ ?_)
    · refine ⟨{u | |x.val.val u| ≠ 1}, fun u hu w hw huw ↦ x.val.property.2.2 u w huw hu hw,
        fun u hu ↦ ?_⟩
      have hu' : |x.val.val u| = 1 := not_not.mp hu
      refine ⟨?_, hu'⟩
      refine Eq.trans ?_ (hval x u).symm
      have : u ≠ v := fun e ↦ mid_free v x (e ▸ hu')
      simp [this]
    · have hy' : y.val v = (1 - (t : ℝ)) * x.val.val v := by
        rw [hy]
        change (1 - (t : ℝ)) * x.val.val v + t * (if v = v then 0 else _) = _
        simp
      have h1 : sg false * x.val.val v < 1 / 2 := x.property.1
      have h2 : sg true * x.val.val v < 1 / 2 := x.property.2
      have h3 := t.property.1
      have h4 := t.property.2
      constructor
      · change sg false * y.val v < 1 / 2
        rw [hy', mul_left_comm]
        exact small h1 h3 h4
      · change sg true * y.val v < 1 / 2
        rw [hy', mul_left_comm]
        exact small h2 h3 h4
  right_inv := by
    classical
    refine homotopic_of_eq (ContinuousMap.ext fun p ↦ ?_)
    refine Prod.ext (Subtype.ext (funext fun u ↦ ?_)) (Subtype.ext (funext fun u ↦ ?_))
    · change (if u ∈ Nbr adj S v then (if u = v then 0 else p.1.val u * p.2.val u) else 1) =
        p.1.val u
      by_cases h : u ∈ Nbr adj S v
      · rw [ite_eq_left h, ite_eq_right h.2.1, p.2.property.2 u (Or.inr h.2.2), mul_one]
      · rw [ite_eq_right h, p.1.property.2.1 u h]
    · change (if u = v ∨ u ∈ Nbr adj S v then 1 else
        (if u = v then 0 else p.1.val u * p.2.val u)) = p.2.val u
      by_cases h : u = v
      · subst h
        simp [p.2.property.2 u (Or.inl fun h ↦ h.2 rfl)]
      · by_cases h' : u ∈ Nbr adj S v
        · simp [h', p.2.property.2 u (Or.inr h'.2.2)]
        · simp [h, h', p.1.property.2.1 u h']

end Middle

/-- The cubical space of a finite graph is aspherical. -/
theorem aspherical [Finite V] (hs : ∀ u w, adj u w → adj w u) (T : Finset V) :
    ∀ S : Set V, S = ↑T → AsphericalSpace (Cubes adj S) := by
  classical
  induction T using Finset.strongInduction with
  | H T ih =>
    intro S hS
    rcases T.eq_empty_or_nonempty with rfl | ⟨v, hvT⟩
    · have : Subsingleton (Cubes adj S) := ⟨fun x y ↦ Subtype.ext (funext fun u ↦ by
        rw [x.property.2.1 u (by simp [hS]), y.property.2.1 u (by simp [hS])])⟩
      exact aspherical_of_discrete
    have hv : v ∈ S := by simpa [hS] using hvT
    have h1 : AsphericalSpace (Cubes adj (S \ {v})) :=
      ih (T.erase v) (Finset.erase_ssubset hvT) _ (by simp [hS])
    have h2 : AsphericalSpace (Cubes adj (Nbr adj S v)) := by
      refine ih {u ∈ T | u ≠ v ∧ adj v u} ?_ _ ?_
      · refine Finset.filter_ssubset.mpr ⟨v, hvT, by simp⟩
      · ext u; simp [Nbr, hS]
    have := pathConnected (adj := adj) (S := S)
    have a1 (b : Bool) : AsphericalSpace (Side adj S v b) :=
      (CWComplexes.asphericalSpace_iff_of_homotopyEquiv (sideEquiv v hv b)).mpr h1
    have h3 : AsphericalSpace (Cubes adj (Nbr adj S v) × Signs adj S v) := by
      have : Nonempty (Cubes adj (Nbr adj S v)) := ⟨⟨1, one_mem⟩⟩
      have : Nonempty (Signs adj S v) := ⟨⟨fun _ ↦ 1, by simp [Signs]⟩⟩
      exact CWComplexes.prod_aspherical_iff.mpr ⟨h2, aspherical_of_discrete⟩
    have a2 : AsphericalSpace (Side adj S v false ∩ Side adj S v true : Set (Cubes adj S)) :=
      (CWComplexes.asphericalSpace_iff_of_homotopyEquiv (midEquiv hs v hv)).mpr h3
    have i1 (b : Bool) : PiOneInjective (Side adj S v b) :=
      piOneInjective_of_injectiveProjection (drop v) (injective_of_equiv (sideEquiv v hv b))
    have i2 : PiOneInjective (Side adj S v false ∩ Side adj S v true) := by
      apply piOneInjective_of_injectiveProjection (restrict (Nbr adj S v) (nbr_subset v))
      intro z a b hab
      apply injective_of_equiv (midEquiv hs v hv) z
      apply fst_injective
      have hc (p : FundamentalGroup _ z) :
          FundamentalGroup.map ((restrict (Nbr adj S v) (nbr_subset v)).comp
            (incl (Mid adj S v))) z p =
          FundamentalGroup.map ContinuousMap.fst (midEquiv hs v hv z)
            (FundamentalGroup.map (midEquiv hs v hv).toFun z p) := by
        rcases p with ⟨q⟩
        exact Quotient.inductionOn q fun _ ↦ rfl
      exact (hc a).symm.trans (hab.trans (hc b))
    refine aspherical_of_localContractible localContractible (isOpen_side v false)
      (isOpen_side v true) (eq_univ_of_forall fun x ↦ ?_) (i1 false) (i1 true) i2
    rcases lt_or_ge (x.val v) (1 / 2) with h | h
    · left
      change sg false * x.val v < 1 / 2
      simpa [sg] using h
    · right
      change sg true * x.val v < 1 / 2
      simp only [sg, ite_true]
      linarith

/-- The quotient by a free group of sign changes is aspherical. -/
theorem base_aspherical [Finite V] (hs : ∀ u w, adj u w → adj w u) {G : Subgroup (V → ℤˣ)}
    (hf : Free adj G) : AsphericalSpace (Base adj G) where
  out x n hn := by
    have := Fintype.ofFinite V
    have ha := aspherical (adj := adj) hs Finset.univ univ (by simp)
    obtain ⟨e, rfl⟩ := (covering hf).surjective x
    have := ha.out e n hn
    exact (CWComplexes.coveringHomotopyGroupEquiv (covering hf).isCoveringMap e
      hn).symm.injective.subsingleton

end TopologyByExample.OpenProblems.Resolved.CubeManifold
