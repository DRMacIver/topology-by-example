/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWManifoldLandmarks
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.SparseTwin034`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CWRP2Lift
section _Consolidated_001

/-!
# H-space structures on universal covers

A multiplication lifts through the universal covering since the product of two
simply connected spaces is simply connected. Lifting the pointed unit homotopies
then gives a pointed multiplication upstairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.CWComplexes

variable {E B : Type*} [TopologicalSpace E] [TopologicalSpace B]
  [SimplyConnectedSpace E] [LocallyPathConnectedSpace E] {p : E → B}

private noncomputable def liftUnit (hp : IsCoveringMap p) {e : E} {b : B} (he : p e = b)
    (f : C(E, E)) (g : C(B, B)) (h : g.HomotopyRel (ContinuousMap.id B) {b})
    (hfe : f e = e) (hf : ∀ x, p (f x) = g (p x)) :
    f.HomotopyRel (ContinuousMap.id E) (p ⁻¹' {b}) := by
  let q : C(E, B) := ⟨p, hp.continuous⟩
  let H : (g.comp q).HomotopyRel q (p ⁻¹' {b}) :=
    { toHomotopy := h.toHomotopy.compContinuousMap q
      prop' := by
        intro t x hx
        exact h.eq_fst t hx }
  exact hp.liftHomotopyRel H ⟨e, he, hfe⟩ (funext hf) rfl

private noncomputable def atPoint {f g : C(E, E)} {e : E} {b : B} (he : p e = b)
    (H : f.HomotopyRel g (p ⁻¹' {b})) : f.HomotopyRel g {e} where
  toHomotopy := H.toHomotopy
  prop' t x hx := H.prop t x (show p x = b from (congrArg p (show x = e from hx)).trans he)

/-- A universal covering of an H-space carries a compatible H-space structure. -/
theorem universalCover_hSpace (hp : IsCoveringMap p) (hs : Function.Surjective p)
    [hb : AdmitsHSpaceStructure B] :
    ∃ (h : HSpace B) (k : HSpace E), p k.e = h.e ∧
      ∀ x y, p (k.hmul (x, y)) = h.hmul (p x, p y) := by
  obtain ⟨h⟩ := hb.out
  obtain ⟨e, he⟩ := hs h.e
  have : SimplyConnectedSpace (E × E) :=
    prod_simplyConnected_iff.mpr ⟨inferInstance, inferInstance⟩
  let q : C(E, B) := ⟨p, hp.continuous⟩
  let m : C(E × E, B) := h.hmul.comp (q.prodMap q)
  have hm : p e = m (e, e) := by
    change p e = h.hmul (p e, p e)
    rw [he, h.hmul_e_e]
  obtain ⟨μ, ⟨hμ, hμp⟩, _⟩ := hp.existsUnique_continuousMap_lifts m (e, e) e hm
  have hmul (x y : E) : p (μ (x, y)) = h.hmul (p x, p y) := congrFun hμp (x, y)
  refine ⟨h, {
    hmul := μ
    e := e
    hmul_e_e := hμ
    eHmul := atPoint he (liftUnit hp he _ _ h.eHmul hμ ?_)
    hmulE := atPoint he (liftUnit hp he _ _ h.hmulE hμ ?_) }, he, hmul⟩
  · intro x
    change p (μ (e, x)) = h.hmul (h.e, p x)
    rw [hmul, he]
  · intro x
    change p (μ (x, e)) = h.hmul (p x, h.e)
    rw [hmul, he]

/-- Every deck transformation of a universal covering of an H-space is homotopic
to the identity. The assertion holds for any continuous map over the base. -/
theorem deck_homotopic_id (hp : IsCoveringMap p) (hs : Function.Surjective p)
    [AdmitsHSpaceStructure B] (d : C(E, E)) (hd : ∀ x, p (d x) = p x) :
    d.Homotopic (ContinuousMap.id E) := by
  obtain ⟨h, k, he, hmul⟩ := universalCover_hSpace hp hs
  let L (a : E) := k.hmul.comp ((ContinuousMap.const E a).prodMk (ContinuousMap.id E))
  let R := k.hmul.comp ((ContinuousMap.id E).prodMk (ContinuousMap.const E k.e))
  have hr (x : E) : p (R x) = h.hmul (p x, h.e) := by
    change p (k.hmul (x, k.e)) = _
    rw [hmul, he]
  have HR := liftUnit hp he R _ h.hmulE k.hmul_e_e hr
  have hde : R (d k.e) = d k.e := HR.fst_eq_snd ((hd k.e).trans he)
  have hl : L (d k.e) = d.comp (L k.e) := by
    apply DFunLike.ext'
    apply hp.eq_of_comp_eq (L (d k.e)).continuous (d.comp (L k.e)).continuous _ k.e
    · change R (d k.e) = d (k.hmul (k.e, k.e))
      rw [hde, k.hmul_e_e]
    · funext x
      change p (k.hmul (d k.e, x)) = p (d (k.hmul (k.e, x)))
      rw [hd, hmul, hmul, hd]
  obtain ⟨γ⟩ := PathConnectedSpace.joined (d k.e) k.e
  let H : (L (d k.e)).Homotopy (L k.e) :=
    { toFun := fun z ↦ k.hmul (γ z.1, z.2)
      continuous_toFun := by fun_prop
      map_zero_left := fun x ↦ by rw [γ.source]; rfl
      map_one_left := fun x ↦ by rw [γ.target]; rfl }
  let H' : (L k.e).Homotopy (ContinuousMap.id E) := k.eHmul.toHomotopy
  have H'' : (d.comp (L k.e)).Homotopy d :=
    (ContinuousMap.Homotopy.refl d).comp H'
  exact ⟨(H''.symm.trans (H.cast hl rfl)).trans H'⟩

/-- In particular, an H-space structure on the real projective plane would lift to
the two-sphere. -/
theorem sphere_hSpace_of_realProjectivePlane (h : AdmitsHSpaceStructure RealProjectivePlane) :
    AdmitsHSpaceStructure (EuclSphere 2) := by
  have := CWManifolds.sphere_simplyConnected
  have := CWManifolds.sphere_cwComplexSpace
  have := cw_locallyPathConnected (X := EuclSphere 2)
  obtain ⟨_, k, _⟩ := universalCover_hSpace isCoveringMap_ofSphere
    RealProjectivePlane.surjective_ofSphere
  exact ⟨⟨k⟩⟩

end TopologyByExample.CWComplexes

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CWRP2Antipodal
section _Consolidated_002

/-!
# The real projective plane is not an H-space

On the two-sphere the antipodal map cannot be homotopic to the identity.
View the sphere as the unit imaginary quaternions. A homotopy from the
identity to the antipodal map would transport each point to its negative
by a continuous family of quaternionic conjugations. The imaginary parts
of the conjugating quaternions would be a nowhere vanishing tangent field.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Metric
open scoped unitInterval

namespace TopologyByExample.CWComplexes

local notation "S²" => EuclSphere 2
local notation "E₃" => EuclideanSpace ℝ (Fin 3)
local notation "Q" => Quaternion ℝ

private def imag (x : S²) : Q := ⟨0, x.val 0, x.val 1, x.val 2⟩

private lemma continuous_imag : Continuous imag := by
  have h : Continuous (fun x : S² ↦ (WithLp.toLp 2
      ![0, x.val 0, x.val 1, x.val 2] : EuclideanSpace ℝ (Fin 4))) := by
    refine (PiLp.continuous_toLp 2 (fun _ : Fin 4 ↦ ℝ)).comp (continuous_pi fun i ↦ ?_)
    fin_cases i
    · exact continuous_const
    · exact (EuclideanSpace.proj 0).continuous.comp continuous_subtypeVal
    · exact (EuclideanSpace.proj 1).continuous.comp continuous_subtypeVal
    · exact (EuclideanSpace.proj 2).continuous.comp continuous_subtypeVal
  exact Quaternion.linearIsometryEquivTuple.symm.continuous.comp h

private lemma imag_sq (x : S²) : imag x * imag x = -1 := by
  have hn : ‖(x : E₃)‖ ^ 2 = 1 := by rw [norm_eq_of_mem_sphere x, one_pow]
  rw [EuclideanSpace.norm_sq_eq, Fin.sum_univ_three] at hn
  simp only [Real.norm_eq_abs, sq_abs] at hn
  apply Quaternion.ext <;> simp [imag] <;> nlinarith

private def step (x y : S²) : Q := 1 - imag y * imag x

private lemma step_mul (x y : S²) : step x y * imag x = imag y * step x y := by
  unfold step
  rw [sub_mul, mul_sub, one_mul, mul_one, mul_assoc, imag_sq, ← mul_assoc, imag_sq]
  simp only [mul_neg, mul_one, sub_neg_eq_add, neg_mul, one_mul, add_comm]

private lemma step_ne (x : S²) : step x x ≠ 0 := by
  rw [step, imag_sq]
  intro h
  have := congrArg (fun q : Q ↦ q.re) h
  change (1 : ℝ) - -1 = 0 at this
  norm_num at this

/-- Along a homotopy, local conjugations between close points of the sphere
combine to give a continuous family of conjugations between its endpoints. -/
private lemma transport (F : C(I × S², S²)) :
    ∃ q : C(S², Q), ∀ x, q x ≠ 0 ∧ q x * imag (F (0, x)) = imag (F (1, x)) * q x := by
  let P : Set I := {t | ∃ q : C(S², Q), ∀ x, q x ≠ 0 ∧
    q x * imag (F (0, x)) = imag (F (t, x)) * q x}
  have move (s t : I) (hst : ∀ x, step (F (s, x)) (F (t, x)) ≠ 0) (hs : s ∈ P) :
      t ∈ P := by
    obtain ⟨q, hq⟩ := hs
    let r : C(S², Q) :=
      ⟨fun x ↦ step (F (s, x)) (F (t, x)),
        continuous_const.sub ((continuous_imag.comp
          (F.continuous.comp (continuous_const.prodMk continuous_id))).mul
          (continuous_imag.comp (F.continuous.comp (continuous_const.prodMk continuous_id))))⟩
    refine ⟨r * q, fun x ↦ ⟨mul_ne_zero (hst x) (hq x).1, ?_⟩⟩
    change step _ _ * q x * _ = _ * (step _ _ * q x)
    rw [mul_assoc, (hq x).2, ← mul_assoc, step_mul, mul_assoc]
  have nearby (s : I) : ∀ᶠ t in 𝓝 s, s ∈ P ↔ t ∈ P := by
    let O : Set (I × S²) := {z | step (F (s, z.2)) (F z) ≠ 0 ∧
      step (F z) (F (s, z.2)) ≠ 0}
    have h₁ := continuous_imag.comp F.continuous
    have h₂ : Continuous (fun z : I × S² ↦ imag (F (s, z.2))) :=
      h₁.comp ((continuous_const (y := s)).prodMk continuous_snd)
    have ho : IsOpen O :=
      (isOpen_ne_fun (continuous_const.sub (h₁.mul h₂)) continuous_const).inter
        (isOpen_ne_fun (continuous_const.sub (h₂.mul h₁)) continuous_const)
    have hsub : {s} ×ˢ (univ : Set S²) ⊆ O := by
      rintro ⟨a, x⟩ ⟨ha, _⟩
      change a = s at ha
      subst a
      exact ⟨step_ne _, step_ne _⟩
    obtain ⟨U, V, hU, _, hs, hV, hUV⟩ :=
      generalized_tube_lemma isCompact_singleton isCompact_univ ho hsub
    filter_upwards [hU.mem_nhds (hs rfl)] with t ht
    have h (x : S²) : (t, x) ∈ O := hUV (mk_mem_prod ht (hV (mem_univ x)))
    exact ⟨move s t (fun x ↦ (h x).1), move t s (fun x ↦ (h x).2)⟩
  have hp : IsClopen P := by
    constructor
    · rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      exact fun s hs ↦ (nearby s).mono fun _ h ↦ mt h.mpr hs
    · rw [isOpen_iff_mem_nhds]
      exact fun s hs ↦ (nearby s).mono fun _ h ↦ h.mp hs
  have h0 : (0 : I) ∈ P := ⟨1, by intro x; simp⟩
  exact (show (1 : I) ∈ P by rw [hp.eq_univ ⟨0, h0⟩]; trivial)

private def vec (q : Q) : E₃ := WithLp.toLp 2 ![q.imI, q.imJ, q.imK]

private lemma continuous_vec : Continuous vec := by
  refine (PiLp.continuous_toLp 2 (fun _ : Fin 3 ↦ ℝ)).comp (continuous_pi fun i ↦ ?_)
  fin_cases i
  · exact Quaternion.continuous_imI
  · exact Quaternion.continuous_imJ
  · exact Quaternion.continuous_imK

private lemma vec_tangent (x : S²) (q : Q) (h : q * imag x = -imag x * q) :
    inner ℝ (vec q) (x : E₃) = 0 := by
  have h₀ := congrArg (fun q : Q ↦ q.re) h
  rw [EuclideanSpace.inner_eq_star_dotProduct, star_trivial, dotProduct, Fin.sum_univ_three]
  change x.val 0 * q.imI + x.val 1 * q.imJ + x.val 2 * q.imK = 0
  simp only [imag, Nat.reduceAdd, Fin.isValue, Quaternion.re_mul, mul_zero, zero_sub,
      QuaternionAlgebra.neg_mk, neg_zero, zero_mul, neg_mul, sub_neg_eq_add, zero_add] at h₀
  nlinarith

private lemma vec_ne (x : S²) (q : Q) (hq : q ≠ 0) (h : q * imag x = -imag x * q) :
    vec q ≠ 0 := by
  intro he
  have hi : q.imI = 0 := congrArg (fun y : E₃ ↦ y 0) he
  have hj : q.imJ = 0 := congrArg (fun y : E₃ ↦ y 1) he
  have hk : q.imK = 0 := congrArg (fun y : E₃ ↦ y 2) he
  have hc : q * imag x = imag x * q := by
    apply Quaternion.ext <;> simp [hi, hj, hk, mul_comm]
  rw [neg_mul, ← hc] at h
  have hz : q * imag x = 0 := by
    have hsum := eq_neg_iff_add_eq_zero.mp h
    rw [← two_mul] at hsum
    apply (mul_eq_zero.mp hsum).resolve_left
    intro h₂
    rw [← one_add_one_eq_two] at h₂
    have := congrArg (fun z : Q ↦ z.re) h₂
    change (1 : ℝ) + 1 = 0 at this
    norm_num at this
  have hh := congrArg (fun y : Q ↦ y * imag x) hz
  simp only [mul_assoc, imag_sq, mul_neg, mul_one, zero_mul, neg_eq_zero] at hh
  exact hq hh

/-- The antipodal map of the two-sphere is not homotopic to the identity. -/
theorem sphere_not_homotopic_antipodal (d : C(S², S²))
    (hd : ∀ x, (d x).val = -x.val) : ¬d.Homotopic (ContinuousMap.id S²) := by
  rintro ⟨H⟩
  obtain ⟨q, hq⟩ := transport H.symm.toContinuousMap
  have hac (x : S²) : q x * imag x = -imag x * q x := by
    have h := (hq x).2
    change q x * imag (H.symm (0, x)) = imag (H.symm (1, x)) * q x at h
    rw [H.symm.apply_zero, H.symm.apply_one] at h
    have hneg : imag (d x) = -imag x := by
      apply Quaternion.ext <;> simp [imag, hd x]
    rw [hneg] at h
    exact h
  obtain ⟨x, hx⟩ := PolishSpaces.hairy_ball_sphere2 _ (continuous_vec.comp q.continuous)
    (fun y ↦ vec_tangent y (q y) (hac y))
  exact vec_ne x (q x) (hq x).1 (hac x) hx

/-- The real projective plane has no H-space structure, as the antipodal deck
transformation of its universal covering is not homotopic to the identity. -/
theorem realProjectivePlane_not_hSpace : ¬AdmitsHSpaceStructure RealProjectivePlane := by
  intro h
  have := CWManifolds.sphere_simplyConnected
  have := CWManifolds.sphere_cwComplexSpace
  have := cw_locallyPathConnected (X := S²)
  have hn (x : S²) : -x.val ∈ sphere (0 : E₃) 1 := by
    rw [mem_sphere_zero_iff_norm, norm_neg, norm_eq_of_mem_sphere x]
  let d : C(S², S²) := ⟨fun x ↦ ⟨-x.val, hn x⟩, continuous_subtypeVal.neg.subtype_mk hn⟩
  apply sphere_not_homotopic_antipodal d (fun _ ↦ rfl)
  exact deck_homotopic_id isCoveringMap_ofSphere RealProjectivePlane.surjective_ofSphere d
    (fun x ↦ (RealProjectivePlane.ofSphere_eq_iff _ _).mpr (Or.inr rfl))

end TopologyByExample.CWComplexes

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CWSuspensionBase
section _Consolidated_003

/-!
# The unreduced suspension of a compact Hausdorff space

A concrete model in a product of lines identifies the two end slices
separately. Its open middle is a product, and deleting either pole leaves
a contractible subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Multiply the evaluation embedding by a function vanishing at both poles. -/
def suspensionMap (p : X × I) : I × (C(X, ℝ) → ℝ) :=
  (p.2, fun f ↦ (p.2 : ℝ) * (1 - (p.2 : ℝ)) * f p.1)

/-- Collapse the top and bottom of the cylinder separately. -/
abbrev CWSuspension (X : Type*) [TopologicalSpace X] := ↥(range (suspensionMap (X := X)))

namespace CWSuspension

/-- Parametrisation of the suspension by the cylinder. -/
def q (p : X × I) : CWSuspension X := ⟨suspensionMap p, p, rfl⟩

/-- Height in the unit interval. -/
def ht (z : CWSuspension X) := z.val.1

@[simp] theorem ht_q (p : X × I) : ht (q p) = p.2 := rfl

@[fun_prop] theorem continuous_q : Continuous (q (X := X)) := by
  unfold q suspensionMap
  fun_prop

@[fun_prop] theorem continuous_ht : Continuous (ht (X := X)) :=
  continuous_fst.comp continuous_subtypeVal

theorem onto : Function.Surjective (q (X := X)) := by
  rintro ⟨_, x, rfl⟩
  exact ⟨x, rfl⟩

instance [CompactSpace X] : CompactSpace (CWSuspension X) :=
  Function.Surjective.compactSpace continuous_q onto

instance [Nonempty X] : Nonempty (CWSuspension X) := ⟨q (Classical.arbitrary X, 0)⟩

theorem bottom (x y : X) : q (x, 0) = q (y, 0) := by
  apply Subtype.ext
  simp only [q, suspensionMap, Icc.coe_zero, sub_zero, mul_one, zero_mul]

theorem top (x y : X) : q (x, 1) = q (y, 1) := by
  apply Subtype.ext
  simp only [q, suspensionMap, Icc.coe_one, sub_self, mul_zero, zero_mul]

variable [CompactSpace X] [T2Space X]

theorem eq_iff (x y : X) (t u : I) : q (x, t) = q (y, u) ↔
    t = u ∧ (t = 0 ∨ t = 1 ∨ x = y) := by
  constructor
  · intro he
    have ht' : t = u := congrArg ht he
    subst u
    refine ⟨rfl, or_iff_not_imp_left.mpr fun h0 ↦ or_iff_not_imp_left.mpr fun h1 ↦ ?_⟩
    by_contra hn
    obtain ⟨f, hf, hg, _⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (X := X) (x := x)) (isClosed_singleton (x := y))
      (by simpa using hn)
    have hx : f x = 0 := hf rfl
    have hy : f y = 1 := hg rfl
    have a : (t : ℝ) ≠ 0 := fun h ↦ h0 (Subtype.ext h)
    have b : (1 : ℝ) - t ≠ 0 := sub_ne_zero.mpr fun h ↦ h1 (Subtype.ext h.symm)
    have hh := congrArg (fun z : CWSuspension X ↦ z.val.2 f) he
    simp only [q, suspensionMap, hx, mul_zero, hy, mul_one, zero_eq_mul, a, b, or_self] at hh
  rintro ⟨rfl, rfl | rfl | rfl⟩
  · exact bottom _ _
  · exact top _ _
  · rfl

omit [T2Space X] in
theorem quotient : IsQuotientMap (q (X := X)) :=
  IsQuotientMap.of_surjective_continuous onto continuous_q


/-- A representative on the cylinder. -/
def base (z : CWSuspension X) : X := (onto z).choose.1

omit [CompactSpace X] [T2Space X] in
theorem base_spec (z : CWSuspension X) : q (base z, ht z) = z := by
  have h := (onto z).choose_spec
  rw [show ht z = (onto z).choose.2 from (congrArg ht h).symm]
  exact h

theorem base_q {x : X} {t : I} (h0 : t ≠ 0) (h1 : t ≠ 1) : base (q (x,t)) = x :=
  (((eq_iff _ _ t t).mp (base_spec (q (x,t)))).2.resolve_left h0).resolve_left h1

/-- The complement of a horizontal slice. -/
def away (a : I) : Set (CWSuspension X) := {z | ht z ≠ a}

omit [CompactSpace X] [T2Space X] in
theorem open_away (a : I) : IsOpen (away (X := X) a) :=
  isOpen_ne_fun continuous_ht continuous_const

private theorem shrink [Nonempty X] (a b : I) (hne : b ≠ a) (hb : b = 0 ∨ b = 1)
    (hab : ∀ t : I, t ≠ a → t ≠ b → t ≠ 0 ∧ t ≠ 1)
    (f : I × I → I) (hf : Continuous f) (ha : ∀ s t, t ≠ a → f (s,t) ≠ a)
    (hfix : ∀ s, f (s,b) = b) (h0 : ∀ t, f (0,t) = t) (h1 : ∀ t, f (1,t) = b) :
    ContractibleSpace (away (X := X) a) := by
  let x := Classical.arbitrary X
  have hp : ∀ y z : X, q (y,b) = q (z,b) := fun y z ↦
    (eq_iff _ _ _ _).mpr ⟨rfl, hb.imp_right Or.inl⟩
  let U := away (X := X) a
  let F : I × U → U := fun p ↦
    ⟨q (base p.2.val, f (p.1, ht p.2.val)), ha _ _ p.2.property⟩
  have hc : Continuous F := by
    apply (quotient.restrictPreimage_isOpen (open_away a)).continuous_lift_prod_right
    apply Continuous.subtype_mk
    have he : (fun p : I × (q ⁻¹' U) ↦
        q (base (q p.2.val), f (p.1, ht (q p.2.val)))) =
        fun p ↦ q (p.2.val.1, f (p.1, p.2.val.2)) := by
      funext p
      obtain ⟨s, ⟨⟨y,t⟩, ht'⟩⟩ := p
      change q (base (q (y,t)), f (s,t)) = q (y,f (s,t))
      by_cases h : t = b
      · rw [h, hfix]; exact hp _ _
      · obtain ⟨hu,hv⟩ := hab t ht' h
        rw [base_q hu hv]
    change Continuous (fun p : I × (q ⁻¹' U) ↦ q (base (q p.2.val), f (p.1, ht (q p.2.val))))
    rw [he]
    fun_prop
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨⟨q (x,b), hne⟩, ⟨{
    toFun := F
    continuous_toFun := hc
    map_zero_left := ?_
    map_one_left := ?_ }⟩⟩
  · intro z
    exact Subtype.ext (by change q (base z.val, f (0, ht z.val)) = z.val; rw [h0, base_spec])
  · intro z
    apply Subtype.ext
    simp only [F, h1]
    exact hp _ _


open unitInterval

private theorem mul_ne_one (s t : I) (h : t ≠ 1) : s * t ≠ 1 := by
  intro he
  exact h (le_antisymm t.prop.2 (he ▸ unitInterval.mul_le_right (x := s) (y := t)))

theorem lower_contractible [Nonempty X] : ContractibleSpace (away (X := X) 1) :=
  shrink 1 0 zero_ne_one (.inl rfl) (fun _ u v ↦ ⟨v,u⟩)
    (fun p ↦ σ p.1 * p.2) (by fun_prop)
    (fun _ _ h ↦ mul_ne_one _ _ h) (by simp) (by simp) (by simp)

theorem upper_contractible [Nonempty X] : ContractibleSpace (away (X := X) 0) :=
  shrink 0 1 one_ne_zero (.inr rfl) (fun _ u v ↦ ⟨u,v⟩)
    (fun p ↦ σ (σ p.1 * σ p.2)) (by fun_prop)
    (fun _ _ h he ↦ mul_ne_one _ _ (mt symm_eq_one.mp h) (symm_eq_zero.mp he))
    (by simp) (by simp) (by simp)

omit [CompactSpace X] [T2Space X] in
theorem cover : away (X := X) 1 ∪ away 0 = univ := by
  apply eq_univ_of_forall
  intro z
  change ht z ≠ 1 ∨ ht z ≠ 0
  by_cases h : ht z = 1 <;> simp [h]

theorem continuous_base : Continuous (fun z : (away (X := X) 1 ∩ away 0 :
    Set (CWSuspension X)) ↦ base z.val) := by
  let U : Set (CWSuspension X) := away 1 ∩ away 0
  apply (quotient.restrictPreimage_isOpen ((open_away 1).inter (open_away 0))).continuous_iff.mpr
  have he : (fun p : (q ⁻¹' U) ↦ base (q p.val)) = fun p ↦ p.val.1 := by
    funext p
    exact base_q p.property.2 p.property.1
  change Continuous (fun p : (q ⁻¹' U) ↦ base (q p.val))
  rw [he]
  fun_prop


/-- The overlap of the two cones is the cylinder with its ends removed. -/
def middle : (away (X := X) 1 ∩ away 0 : Set (CWSuspension X)) ≃ₜ X × Ioo (0 : ℝ) 1 where
  toFun z := (base z.val, ⟨ht z.val,
    lt_of_le_of_ne (ht z.val).prop.1 (fun h ↦ z.property.2 (Subtype.ext h.symm)),
    lt_of_le_of_ne (ht z.val).prop.2 (fun h ↦ z.property.1 (Subtype.ext h))⟩)
  invFun p := ⟨q (p.1, ⟨p.2.val, p.2.property.1.le, p.2.property.2.le⟩),
    fun h ↦ p.2.property.2.ne (congrArg Subtype.val h),
    fun h ↦ p.2.property.1.ne' (congrArg Subtype.val h)⟩
  left_inv z := Subtype.ext (base_spec z.val)
  right_inv p := Prod.ext (base_q
    (fun h ↦ p.2.property.1.ne' (congrArg Subtype.val h))
    (fun h ↦ p.2.property.2.ne (congrArg Subtype.val h))) rfl
  continuous_toFun := continuous_base.prodMk (by fun_prop)
  continuous_invFun := by fun_prop

universe u
variable {Y : Type u} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]

/-- The intersection of the cones retracts onto the equator. -/
def middleEquiv : ContinuousMap.HomotopyEquiv
    (away (X := Y) 1 ∩ away 0 : Set (CWSuspension Y)) Y := by
  letI : ContractibleSpace (ULift.{u} (Ioo (0 : ℝ) 1)) :=
    Homeomorph.ulift.contractibleSpace_iff.mpr
      ((convex_Ioo (0 : ℝ) 1).contractibleSpace (nonempty_Ioo.mpr zero_lt_one))
  exact (middle.trans ((Homeomorph.refl Y).prodCongr Homeomorph.ulift.symm)).toHomotopyEquiv.trans
    CWComplexes.prodHomotopyEquivOfContractibleRight


theorem simplyConnected [PathConnectedSpace X] : SimplyConnectedSpace (CWSuspension X) := by
  let := lower_contractible (X := X)
  let := upper_contractible (X := X)
  let : ContractibleSpace (Ioo (0 : ℝ) 1) :=
    (convex_Ioo (0 : ℝ) 1).contractibleSpace (nonempty_Ioo.mpr zero_lt_one)
  let := (middle (X := X)).symm.surjective.pathConnectedSpace middle.symm.continuous
  exact CWManifolds.simplyConnected_of_open_simplyConnected_cover
    (open_away 1) (open_away 0) cover

/-- Suspension shifts positive-dimensional homology up by one. -/
def shift (R : Type) [CommRing R] [Nonempty X] {n : ℕ} (hn : 1 ≤ n) :
    SingularHomology R (CWSuspension X) (n+1) ≃ₗ[R] SingularHomology R X n := by
  letI := lower_contractible (X := X)
  letI := upper_contractible (X := X)
  exact (mayerVietorisIsoOfContractibleCover R (open_away 1) (open_away 0) cover hn).trans
    (homotopyEquivSingularHomologyEquiv R middleEquiv n)

end CWSuspension
end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CWSuspensionCells
section _Consolidated_004

/-!
# Finite cell structures on suspensions

Give the poles two vertices and suspend each cell of the base.
The first coordinate of the parameter cube measures height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Metric
open scoped unitInterval

namespace TopologyByExample.CWSuspension

universe u
variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [Nonempty X] [CWComplex (univ : Set X)]

open RelCWComplex

/-- The cells of the suspension: two vertices, and the suspension of each cell of the base. -/
def Cell (X : Type u) [TopologicalSpace X] [CWComplex (univ : Set X)] : ℕ → Type u
  | 0 => ULift Bool
  | n+1 => cell (univ : Set X) n

/-- The height in the suspension of the first coordinate of a cube. -/
def level (r : ℝ) : I := projIcc 0 1 zero_le_one ((r+1)/2)

/-- The characteristic maps of the cells of the suspension. -/
def pt : {n : ℕ} → Cell X n → (Fin n → ℝ) → CWSuspension X
  | 0, i, _ => q (Classical.arbitrary X, if (show ULift Bool from i).down then 1 else 0)
  | n+1, i, v => q (RelCWComplex.map (C := (univ : Set X)) n i (Fin.tail v), level (v 0))


variable {n m : ℕ}

private lemma cube (v : Fin (n + 1) → ℝ) :
    v ∈ ball 0 1 ↔ (-1 < v 0 ∧ v 0 < 1) ∧ Fin.tail v ∈ ball 0 1 := by
  simp only [mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one, Real.norm_eq_abs,
    abs_lt, Fin.forall_fin_succ, Fin.tail]

lemma closed_cube (v : Fin (n + 1) → ℝ) :
    v ∈ closedBall 0 1 ↔ (-1 ≤ v 0 ∧ v 0 ≤ 1) ∧ Fin.tail v ∈ closedBall 0 1 := by
  simp only [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one,
    Real.norm_eq_abs, abs_le, Fin.forall_fin_succ, Fin.tail]

lemma level_val {r : ℝ} (h : -1 ≤ r ∧ r ≤ 1) : (level r : ℝ) = (r+1)/2 := by
  rw [level, projIcc_of_mem _ (show (r+1)/2 ∈ Icc (0:ℝ) 1 from ⟨by linarith, by linarith⟩)]

private lemma inner {r : ℝ} (h : -1 < r ∧ r < 1) : level r ≠ 0 ∧ level r ≠ 1 := by
  have he := level_val ⟨h.1.le, h.2.le⟩
  constructor <;> intro e <;> rw [e] at he <;> simp at he <;> linarith

lemma same (i : Cell X n) (j : Cell X m) {v : Fin n → ℝ} {w : Fin m → ℝ}
    (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1) (he : pt i v = pt j w) :
    (⟨n,i⟩ : Σ l, Cell X l) = ⟨m,j⟩ := by
  cases n <;> cases m
  · change ULift Bool at i j
    have := congrArg ht he
    cases i with | up a =>
      cases j with | up b => cases a <;> cases b <;> simp [pt] at this ⊢
  · have h := inner ((cube w).mp hw).1
    have := congrArg ht he
    simp only [pt, ht_q] at this
    split at this <;> grind
  · have h := inner ((cube v).mp hv).1
    have := congrArg ht he
    simp only [pt, ht_q] at this
    split at this <;> grind
  · rename_i a b
    have h := inner ((cube v).mp hv).1
    have hx := (((eq_iff _ _ _ _).mp he).2.resolve_left h.1).resolve_left h.2
    have he' : (⟨a,i⟩ : Σ l, cell (univ : Set X) l) = ⟨b,j⟩ :=
      eq_of_not_disjoint_openCell (not_disjoint_iff.mpr
        ⟨_, ⟨_, ((cube v).mp hv).2, hx⟩, ⟨_, ((cube w).mp hw).2, rfl⟩⟩)
    exact congrArg (fun p : Σ l, cell (univ : Set X) l ↦
      (⟨p.1+1,p.2⟩ : Σ l, Cell X l)) he'


lemma inject (i : Cell X n) : InjOn (pt i) (ball 0 1) := by
  intro v hv w hw he
  cases n with
  | zero => exact Subsingleton.elim _ _
  | succ n =>
    obtain ⟨av,bv⟩ := (cube v).mp hv
    obtain ⟨aw,bw⟩ := (cube w).mp hw
    obtain ⟨h,k⟩ := (eq_iff _ _ _ _).mp he
    have h0 := congrArg Subtype.val h
    rw [level_val ⟨av.1.le,av.2.le⟩, level_val ⟨aw.1.le,aw.2.le⟩] at h0
    have h1 : v 0 = w 0 := by linarith
    have h2 : Fin.tail v = Fin.tail w := by
      change cell (univ : Set X) n at i
      apply (RelCWComplex.map (C := (univ : Set X)) n i).injOn
      · rwa [source_eq]
      · rwa [source_eq]
      exact (k.resolve_left (inner av).1).resolve_left (inner av).2
    exact (Fin.cons_self_tail v).symm.trans (by rw [h1, h2, Fin.cons_self_tail])

/-- The characteristic map of a cell, as a partial equivalence. -/
def chart (i : Cell X n) : PartialEquiv (Fin n → ℝ) (CWSuspension X) :=
  (inject i).toPartialEquiv _ _

omit [CompactSpace X] [T2Space X] in
lemma pt_cont (i : Cell X n) : ContinuousOn (pt i) (closedBall 0 1) := by
  cases n with
  | zero => exact continuousOn_const
  | succ n =>
    apply continuous_q.comp_continuousOn
    apply ContinuousOn.prodMk
    · apply (RelCWComplex.continuousOn n i).comp
      · exact (continuous_pi fun j ↦ continuous_apply j.succ).continuousOn
      · exact fun v hv ↦ ((closed_cube v).mp hv).2
    · unfold level
      fun_prop

/-- Points lying in the image of the cells of dimension less than `n`. -/
def Lower (n : ℕ) (z : CWSuspension X) : Prop :=
  ∃ m < n, ∃ (j : Cell X m) (w : Fin m → ℝ), w ∈ ball 0 1 ∧ pt j w = z


omit [CompactSpace X] in
private lemma side (i : Cell X (n + 1)) (v : Fin (n + 1) → ℝ)
    (hv : v ∈ sphere 0 1) : Lower (n + 1) (pt i v) := by
  obtain ⟨ha,hb⟩ := (closed_cube v).mp (sphere_subset_closedBall hv)
  have ht := level_val ha
  rcases ha.1.eq_or_lt with he | hl
  · have h : level (v 0) = 0 := Subtype.ext (by rw [ht, ← he]; norm_num)
    refine ⟨0, Nat.zero_lt_succ _, ULift.up false, 0, mem_ball_self zero_lt_one, ?_⟩
    simp only [pt, h, Bool.false_eq_true, ↓reduceIte]
    exact bottom _ _
  rcases ha.2.eq_or_lt with he | hr
  · have h : level (v 0) = 1 := Subtype.ext (by rw [ht, he]; norm_num)
    refine ⟨0, Nat.zero_lt_succ _, ULift.up true, 0, mem_ball_self zero_lt_one, ?_⟩
    simp only [pt, h, ↓reduceIte]
    exact top _ _
  have hu : Fin.tail v ∈ sphere 0 1 := by
    apply le_antisymm (mem_closedBall.mp hb)
    exact le_of_not_gt fun h ↦ (mem_sphere.mp hv).not_lt
      (mem_ball.mp ((cube v).mpr ⟨⟨hl,hr⟩,h⟩))
  change cell (univ : Set X) n at i
  have hs := cellFrontier_subset_skeletonLT n i ⟨Fin.tail v, hu, rfl⟩
  obtain ⟨m,hm,j,w,hw,he⟩ := CWComplex.mem_skeletonLT_iff.mp hs
  refine ⟨m+1, Nat.succ_lt_succ (by exact_mod_cast hm), j, Fin.cons (v 0) w, ?_, ?_⟩
  · rw [cube, Fin.cons_zero, Fin.tail_cons]
    exact ⟨⟨hl,hr⟩,hw⟩
  · simp only [pt, Fin.tail_cons, Fin.cons_zero, he]

omit [CompactSpace X] in
lemma boundary (i : Cell X n) (v : Fin n → ℝ)
    (hv : v ∈ sphere 0 1) : Lower n (pt i v) := by
  cases n with
  | zero => rw [Subsingleton.elim v 0, mem_sphere, dist_self] at hv; exact (zero_ne_one hv).elim
  | succ k => exact side i v hv

lemma chart_symm (i : Cell X n) : ContinuousOn (chart i).symm (chart i).target := by
  rw [continuousOn_iff_isClosed]
  intro S hs
  refine ⟨chart i '' (closedBall 0 1 ∩ S),
    (((isCompact_closedBall _ _).inter_right hs).image_of_continuousOn
      ((pt_cont i).mono inter_subset_left)).isClosed, ?_⟩
  ext z
  constructor
  · rintro ⟨hz, ht⟩
    exact ⟨⟨_, ⟨ball_subset_closedBall ((chart i).map_target ht), hz⟩,
      (chart i).right_inv ht⟩, ht⟩
  · rintro ⟨⟨v, ⟨hv, hS⟩, rfl⟩, ht⟩
    have hv' : v ∈ ball 0 1 := by
      rcases (mem_closedBall.mp hv).lt_or_eq with h | h
      · exact h
      obtain ⟨m, hm, j, w, hw, he⟩ := boundary i v h
      obtain ⟨u, hu, hu'⟩ := (show chart i v ∈ pt i '' ball 0 1 from ht)
      have he' := same j i hw hu (he.trans hu'.symm)
      exact (hm.ne (congrArg Sigma.fst he')).elim
    exact ⟨by simpa only [mem_preimage, (chart i).left_inv hv'] using hS, ht⟩

/-- Suspend every cell of the base, adjoining two vertices. -/
@[instance_reducible] def cells : CWComplex (univ : Set (CWSuspension X)) := by
  letI := CWComplexes.cw_compact_finiteCells (X := X)
  refine CWComplex.mkFinite _ (Cell X) (fun _ i ↦ chart i) ?_ ?_ (fun _ _ ↦ rfl)
    (fun _ i ↦ pt_cont i) (fun _ i ↦ chart_symm i) ?_ ?_ ?_
  · obtain ⟨N,hN⟩ := Filter.eventually_atTop.mp
      (CWComplex.FiniteDimensional.eventually_isEmpty_cell (D := ∅) (C := (univ : Set X)))
    refine Filter.eventually_atTop.mpr ⟨N+1, fun n hn ↦ ?_⟩
    cases n with
    | zero => omega
    | succ n => exact hN n (by omega)
  · intro n
    cases n with
    | zero => exact inferInstanceAs (_root_.Finite (ULift.{u} Bool))
    | succ n => exact CWComplex.FiniteType.finite_cell (D := ∅) (C := (univ : Set X)) n
  · rintro ⟨n,i⟩ _ ⟨m,j⟩ _ hn
    apply disjoint_left.mpr
    rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
    exact hn (same i j hv hw he.symm)
  · intro n i v hv
    obtain ⟨m,hm,j,w,hw,he⟩ := boundary i v hv
    exact mem_iUnion₂.mpr ⟨m, hm, mem_iUnion.mpr ⟨j, _, ball_subset_closedBall hw, he⟩⟩
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨⟨x,t⟩,rfl⟩ := onto z
    obtain ⟨n,i,w,hw,rfl⟩ := mem_iUnion₂.mp
      (show x ∈ ⋃ n, ⋃ j : cell (univ : Set X) n, openCell n j by
        rw [CWComplex.iUnion_openCell_eq_complex]; trivial)
    let r : ℝ := 2 * t - 1
    have hr : -1 ≤ r ∧ r ≤ 1 := by
      unfold r
      constructor <;> linarith [t.prop.1,t.prop.2]
    refine mem_iUnion₂.mpr ⟨n+1,i,Fin.cons r w,?_,?_⟩
    · rw [closed_cube,Fin.cons_zero,Fin.tail_cons]
      exact ⟨hr,ball_subset_closedBall hw⟩
    · change pt (X := X) (n := n+1) i (Fin.cons r w) = _
      have h : level r = t := Subtype.ext (by rw [level_val hr]; unfold r; ring)
      simp only [pt, Fin.tail_cons, Fin.cons_zero, h]

theorem cw : CWComplexSpace (CWSuspension X) := ⟨inferInstance, ⟨cells⟩⟩

end TopologyByExample.CWSuspension

end
end _Consolidated_004
