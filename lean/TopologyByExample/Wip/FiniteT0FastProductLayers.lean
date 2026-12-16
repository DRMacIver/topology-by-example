/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart07
public import TopologyByExample.Wip.FiniteT0FastSeparate
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Recovering a rigid semiregular factor in a product

In the circle and sphere orders the two bottom points have identical strict
upper sets. In a product with a semiregular order, any pair of distinct points
with identical strict upper sets lies over maximal points of the second factor.
This detects when two maximal points have the same second coordinate. Inclusion
of the sets of maximal points above a given point then recovers the second
coordinate up to automorphism. Rigidity fixes that coordinate, so automorphisms
can only exchange the two points at each level of the first factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set
namespace TopologyByExample.FinitePoset.SphereProduct
open FiniteT0 Rigidify Decoration Pi1Cert.Examples

variable {A Y Z : Type} [PartialOrder A] [PartialOrder Y] [PartialOrder Z]

private def Paired (z : Z) : Prop :=
  ∃ t : Z, t ≠ z ∧ ∀ u, z < u ↔ t < u

private theorem strict {e : Equiv.Perm Z} (h : PreservesOrder e) (x y : Z) :
    e x < e y ↔ x < y := by
  rw [lt_iff_le_not_ge, lt_iff_le_not_ge, h, h]

private theorem Paired.map {e : Equiv.Perm Z} {z : Z} (p : Paired z) (h : PreservesOrder e) :
    Paired (e z) := by
  obtain ⟨t, ne, ht⟩ := p
  refine ⟨e t, e.injective.ne ne, fun u ↦ ?_⟩
  obtain ⟨v, rfl⟩ := e.surjective u
  rw [strict h, strict h, ht]

private def Related (p q : Z) : Prop :=
  ∀ m, q ≤ m → IsMax m → ∃ n, p ≤ n ∧ ∃ t, Paired t ∧ t ≤ m ∧ t ≤ n

private theorem Related.map {e : Equiv.Perm Z} {p q : Z} (r : Related p q)
    (h : PreservesOrder e) : Related (e p) (e q) := by
  intro m qm hm
  obtain ⟨v, rfl⟩ := e.surjective m
  obtain ⟨n, pn, t, ht, tv, tn⟩ :=
    r v ((h q v).mp qm) ((isMax_apply_iff_of_preservesOrder h _).mp hm)
  exact ⟨e n, (h _ _).mpr pn, e t, ht.map h, (h _ _).mpr tv, (h _ _).mpr tn⟩

variable [TopologicalSpace Y] [Topology.IsUpperSet Y]

private theorem pairedMax (hs : SemiregularSpace Y) {p : A × Y} (hp : Paired p) :
    IsMax p.2 := by
  obtain ⟨t, ne, ht⟩ := hp
  intro y hy
  by_contra hn
  have up : p < (p.1, y) := lt_of_le_not_ge ⟨le_rfl, hy⟩ fun h ↦ hn h.2
  have above := ((ht _).mp up).le
  have le : t.2 ≤ p.2 := by
    apply semiregularSpace_iff_common_upper_bounds.mp hs
    intro v hv
    by_cases h : v ≤ p.2
    · exact ⟨y, above.2, h.trans hy⟩
    have hlt : p < (p.1, v) := lt_of_le_not_ge ⟨le_rfl, hv⟩ fun e ↦ h e.2
    exact ⟨v, ((ht _).mp hlt).le.2, le_rfl⟩
  have lt : t < p := lt_of_le_of_ne ⟨above.1, le⟩ ne
  exact (lt_irrefl p) ((ht p).mpr lt)

/-- Two-point levels of a finite sphere, with no beat points at either extreme. -/
structure Layers (F : Frame A) : Prop where
  above : ∀ a : A, IsMax a → F.a ≤ a
  same : ∀ a : A, F.a < a ↔ F.b < a
  orbit : ∀ a b : A, (IsMin b ↔ IsMin a) → (IsMax b ↔ IsMax a) → b = a ∨ b = F.swap a
  beat : ∀ a : A, IsMax a → ¬ IsDownBeatPoint a
  up : ∀ a : A, IsMin a → (∃ b, a < b) ∧ ¬ ∃ b, a < b ∧ ∀ c, a < c → b ≤ c

variable {F : Frame A}

omit [TopologicalSpace Y] [Topology.IsUpperSet Y] in
private theorem pairedBottom (l : Layers F) {y : Y} (hy : IsMax y) : Paired (F.a, y) := by
  refine ⟨(F.b, y), fun e ↦ F.ab (congrArg Prod.fst e.symm), ?_⟩
  rintro ⟨a, b⟩
  by_cases h : y ≤ b
  · have e := hy.eq_of_le h
    subst b
    simpa only [Prod.mk_lt_mk, lt_self_iff_false, le_refl, and_true, and_false, or_false]
      using l.same a
  · exact iff_of_false (fun e ↦ h e.le.2) (fun e ↦ h e.le.2)

private theorem related_iff [Finite A] [Finite Y] (l : Layers F) (hs : SemiregularSpace Y)
    (p q : A × Y) : Related p q ↔ p.2 ≤ q.2 := by
  constructor
  · intro h
    apply semiregularSpace_iff_common_upper_bounds.mp hs
    intro z hz
    obtain ⟨m, b, hm⟩ := Finite.exists_le_maximal (p := fun _ : A × Y ↦ True)
      (a := (q.1, z)) trivial
    have hmax : IsMax m := fun _ he ↦ hm.2 trivial he
    obtain ⟨n, pn, t, ht, tm, tn⟩ := h m (le_trans (show q ≤ (q.1, z) from ⟨le_rfl, hz⟩) b) hmax
    exact ⟨n.2, pn.2, b.2.trans (((pairedMax hs ht) tm.2).trans tn.2)⟩
  · intro le m qm hm
    obtain ⟨a, pa, ha⟩ := Finite.exists_le_maximal (p := fun _ : A ↦ True) (a := p.1) trivial
    obtain ⟨m1, m2⟩ := Prod.isMax_iff.mp hm
    exact ⟨(a, m.2), ⟨pa, le.trans qm.2⟩, (F.a, m.2), pairedBottom l m2,
      ⟨l.above _ m1, le_rfl⟩, ⟨l.above _ (fun _ h ↦ ha.2 trivial h), le_rfl⟩⟩

variable [Finite A] [Finite Y]

/-- An automorphism preserves the rigid semiregular coordinate. -/
theorem second (l : Layers F) (hs : SemiregularSpace Y) (hr : OrderRigid Y)
    (e : Equiv.Perm (A × Y)) (he : PreservesOrder e) (p : A × Y) : (e p).2 = p.2 := by
  have mono {f : Equiv.Perm (A × Y)} (h : PreservesOrder f) {u v : A × Y}
      (le : u.2 ≤ v.2) : (f u).2 ≤ (f v).2 :=
    (related_iff l hs _ _).mp (((related_iff l hs u v).mpr le).map h)
  have eq {f : Equiv.Perm (A × Y)} (h : PreservesOrder f) (u : A × Y) :
      (f (F.a, u.2)).2 = (f u).2 :=
    le_antisymm (mono h le_rfl) (mono h le_rfl)
  let k : Equiv.Perm Y := {
    toFun y := (e (F.a, y)).2
    invFun y := (e.symm (F.a, y)).2
    left_inv y := by dsimp only; rw [eq he.symm, e.symm_apply_apply]
    right_inv y := by dsimp only; rw [eq he, e.apply_symm_apply] }
  have hk : PreservesOrder k := by
    intro u v
    change (e (F.a, u)).2 ≤ (e (F.a, v)).2 ↔ u ≤ v
    refine ⟨fun h ↦ ?_, fun h ↦ mono he h⟩
    simpa only [e.symm_apply_apply] using mono he.symm h
  exact (eq he p).symm.trans (hr k hk _)

/-- The level swaps give a marking of the product by a rigid semiregular space. -/
def marking (l : Layers F) (hs : SemiregularSpace Y) (hr : OrderRigid Y) :
    Marking (A × Y) false [] where
  e := Equiv.prodCongr (⟨F.swap, F.swap, F.twice, F.twice⟩ : Equiv.Perm A) (Equiv.refl _)
  order u v := and_congr (F.order u.1 v.1) Iff.rfl
  twice _ := Prod.ext (F.twice _) rfl
  fixed p := iff_of_false (fun h ↦ F.free _ (congrArg Prod.fst h)) Bool.false_ne_true
  keeps := by simp
  orbit e he _ p := by
    have snd := second l hs hr e he
    have inv := second l hs hr _ he.symm
    have back (a : A) : ((e (a, p.2)).1, p.2) = e (a, p.2) := Prod.ext rfl (snd (a, p.2)).symm
    have forth (a : A) : ((e.symm (a, p.2)).1, p.2) = e.symm (a, p.2) :=
      Prod.ext rfl (inv (a, p.2)).symm
    let f : Equiv.Perm A := {
      toFun a := (e (a, p.2)).1
      invFun a := (e.symm (a, p.2)).1
      left_inv a := by dsimp only; rw [back, e.symm_apply_apply]
      right_inv a := by dsimp only; rw [forth, e.apply_symm_apply] }
    have hf : PreservesOrder f := by
      intro a b
      refine ⟨fun h ↦ ?_, fun h ↦ ((he (a, p.2) (b, p.2)).mpr ⟨h, le_rfl⟩).1⟩
      have cmp : e (a, p.2) ≤ e (b, p.2) := by
        rw [← back a, ← back b]
        exact ⟨h, le_rfl⟩
      exact ((he _ _).mp cmp).1
    have low : IsMin (f p.1) ↔ IsMin p.1 :=
      isMax_apply_iff_of_preservesOrder (P := Aᵒᵈ) (σ := f)
        (fun a b ↦ hf b a) p.1
    have orbit := l.orbit p.1 (f p.1) low (isMax_apply_iff_of_preservesOrder hf _)
    exact orbit.imp (fun h ↦ Prod.ext h (snd p)) (fun h ↦ Prod.ext h (snd p))

/-- The marking swaps only the sphere coordinate. -/
theorem marking_e (l : Layers F) (hs : SemiregularSpace Y) (hr : OrderRigid Y) (x : A × Y) :
    (marking l hs hr).e x = (F.swap x.1, x.2) := by rfl

omit [TopologicalSpace Y] [Topology.IsUpperSet Y] [Finite A] [Finite Y] in
/-- Original product maxima cannot be confused with attached leaves. -/
theorem noBeat (l : Layers F) (p : A × Y) (hp : IsMax p) : ¬ IsDownBeatPoint p := by
  obtain ⟨ha, _⟩ := Prod.isMax_iff.mp hp
  rintro ⟨z, hz, greatest⟩
  have below (a : A) (h : a < p.1) : (a, p.2) ≤ z :=
    greatest _ (lt_of_le_not_ge ⟨h.le, le_rfl⟩ fun e ↦ h.not_ge e.1)
  have lt : F.a < p.1 :=
    lt_of_le_of_ne (l.above _ ha) (fun h ↦ by
      have eq := ha.eq_of_le (le_trans (le_of_eq h.symm) F.ad)
      exact F.cd ((ha.eq_of_le (le_trans (le_of_eq h.symm) F.ac)).symm.trans eq))
  exact l.beat _ ha ⟨z.1, lt_of_le_not_ge hz.le.1
    (fun h ↦ hz.not_ge ⟨h, (below _ lt).2⟩), fun a h ↦ (below a h).1⟩

/-- The six-point sphere has three two-point levels. -/
theorem sphereLayers : Layers sphereFrame := by
  constructor
  all_goals try unfold IsMax
  all_goals try unfold IsMin
  all_goals try unfold IsDownBeatPoint
  all_goals decide +kernel

/-- The four-point circle has two two-point levels. -/
theorem circleLayers : Layers circleFrame := by
  constructor
  all_goals try unfold IsMax
  all_goals try unfold IsMin
  all_goals try unfold IsDownBeatPoint
  all_goals decide +kernel

/-- One extra point above each nonmaximum. -/
@[expose] def spread (p : Model) : Model :=
  p.decorate {x | ¬ IsMax x} (fun x ↦ @instDecidableNot _ (p.maxDec x))

omit [Finite Y] in
private theorem notSemi [TopologicalSpace A] [Topology.IsUpperSet A] [Nonempty Y] (l : Layers F) :
    ¬ SemiregularSpace (A × Y) := by
  intro h
  obtain ⟨y⟩ := ‹Nonempty Y›
  have cmp : (F.a, y) ≤ (F.b, y) := by
    apply semiregularSpace_iff_common_upper_bounds.mp h
    intro z hz
    obtain ⟨a, za, ma⟩ :=
      Finite.exists_le_maximal (p := fun _ : A ↦ True) (a := z.1) trivial
    exact ⟨(a, z.2), ⟨l.above _ (fun _ le ↦ ma.2 trivial le), hz.2⟩, za, le_rfl⟩
  exact F.ab (le_antisymm cmp.1 (F.mb cmp.1))

omit [Finite Y] [Finite A] [TopologicalSpace Y] [Topology.IsUpperSet Y] in
private theorem noncommuting (a : A) (h : ¬ OrderAutomorphismsCommute Y) :
    ¬ OrderAutomorphismsCommute (A × Y) := by
  intro hc
  apply h
  intro e f he hf y
  exact congrArg Prod.snd (hc (Equiv.prodCongr (Equiv.refl A) e)
    (Equiv.prodCongr (Equiv.refl A) f) (fun p q ↦ and_congr Iff.rfl (he p.2 q.2))
    (fun p q ↦ and_congr Iff.rfl (hf p.2 q.2)) (a, y))

private def Symmetry (Y : Type) [PartialOrder Y] [TopologicalSpace Y] (ab : Bool) :=
  if ab then SemiregularSpace Y ∧ OrderRigid Y else ¬ OrderAutomorphismsCommute Y

/-- Add leaves exactly when a semiregular output is requested. -/
@[expose] def prepare (reg : Bool) (p : Model) := if reg then spread p else p

private theorem spread_agrees (abelian regular : Bool) (a y : Model) [PathConnectedSpace a.carrier]
    [PathConnectedSpace y.carrier] (F : Frame a.carrier) (l : Layers F)
    (sym : Symmetry y.carrier abelian)
    (nn : ¬ NormalSpace y.carrier) {v : HomotopyValues} (hh : v.Agrees (a.carrier × y.carrier))
    {eu : Bool} (he : EulerCharacteristicZeroSpace (a.carrier × y.carrier) ↔ eu = true) :
    ∀ i, (coordinate i).holds (prepare regular (product a y)).carrier ↔
      profile v eu abelian regular i = true := by
  let P := a.carrier × y.carrier
  let turn : Equiv.Perm P := turnFirst a y F
  have ho : PreservesOrder turn := fun x y ↦ and_congr (F.order x.1 y.1) Iff.rfl
  have free (x : P) : turn x ≠ x := fun h ↦ F.free x.1 (congrArg Prod.fst h)
  obtain ⟨n8, n11, n12⟩ := constraints F nn
  have pc : PathConnectedSpace (product a y).carrier := inferInstanceAs (PathConnectedSpace P)
  have nx : ¬ AdmitsHSpaceStructure P := by
    intro hp
    have := FiniteT0.contractibleSpace_of_admitsHSpaceStructure hp
    obtain ⟨x, hx⟩ := fixedPointProperty_iff.mp UpperBound.fixedPointProperty_of_contractibleSpace
      turn (fun a b ↦ (ho a b).mpr)
    exact free x hx
  obtain ⟨ab, reg, hp⟩ := rawSymmetry (product a y) n8 n11 n12 hh he
    (iff_of_true inferInstance rfl) (iff_of_false nx Bool.false_ne_true) turn ho free
  let S : Set P := {p | ¬ IsMax p}
  have comm : (OrderAutomorphismsCommute P ↔ abelian = true) ∧
      (OrderAutomorphismsCommute (Decoration P S) ↔ abelian = true) := by
    cases abelian with
    | true =>
      have h : SemiregularSpace y.carrier ∧ OrderRigid y.carrier := sym
      let m := marking l h.1 h.2
      exact ⟨iff_of_true m.commutes rfl, iff_of_true (m.semi (noBeat l)).commutes rfl⟩
    | false =>
      have hn : ¬ OrderAutomorphismsCommute P := noncommuting F.a sym
      exact ⟨iff_of_false hn Bool.false_ne_true, iff_of_false
        (Decoration.not_orderAutomorphismsCommute (fun _ ↦ Iff.rfl) hn) Bool.false_ne_true⟩
  cases regular with
  | false =>
    have e : ab = abelian := Bool.eq_iff_iff.mpr
      ((hp 7).symm.trans (show AbelianHomeomorphismGroup P ↔ _ from
        abelianHomeomorphismGroup_iff.trans comm.1))
    have t : reg = false := Bool.eq_false_iff.mpr fun h ↦ notSemi (Y := y.carrier) l ((hp 10).mpr h)
    subst ab reg
    exact hp
  | true =>
    have keep : ∀ p, turn p ∈ S ↔ p ∈ S :=
      fun p ↦ not_congr (isMax_apply_iff_of_preservesOrder ho p)
    have nf : ¬ OrderAutomorphismFixedPointProperty (Decoration P S) := by
      intro h
      obtain ⟨x, hx⟩ := h (extend turn keep) (preservesOrder_extend _ ho)
      cases x with
      | of x => exact free x (of_injective hx)
      | top u => exact free u.val (congrArg Subtype.val (top.inj hx))
    have nr : ¬ OrderRigid (Decoration P S) := by
      intro h
      obtain ⟨x⟩ := (inferInstance : Nonempty P)
      exact nf (fun e he ↦ ⟨of x, h e he (of x)⟩)
    have eq : FastCap.decoratedRow (profile v eu ab reg) false abelian true false =
        profile v eu abelian true := by
      funext i
      fin_cases i <;> rfl
    rw [← eq]
    exact FastCap.decorated (S := S) hp rfl rfl (iff_of_false nr Bool.false_ne_true)
      comm.2 (iff_of_true (Decoration.semiregularSpace fun _ ↦ Iff.rfl) rfl)
      (iff_of_false nf Bool.false_ne_true)

/-- A rigid semiregular second factor needs no orbit labels. -/
@[expose] def layered (circle regular : Bool) (y : Model) : Model :=
  if circle then prepare regular (product (.ofCode circle4Code) y)
  else prepare regular (product (.ofCode sphereCode) y)

private theorem layerTransfer {p : Model} {t u : Slices.Row 32}
    (ht : ∀ i, (coordinate i).holds p.carrier ↔ t i = true) (h : t = u) :
    ∀ i, (coordinate i).holds p.carrier ↔ u i = true := h ▸ ht

/-- Profile of the product, with independent group and semiregularity flags. -/
@[expose] def layerWord (circle abelian regular : Bool) (w : ℕ) :=
  (if regular then 1024 else 0) ||| (if abelian then 128 else 0) ||| 8192 |||
    (if circle then 2147483648 ||| (629145600 &&& w) else 3879731200 &&& w)

theorem layer_agrees (circle abelian regular : Bool) {w v : ℕ} (p : Model)
    (h : p.Realises w) (cond : if abelian then w.testBit 6 = true ∧ w.testBit 10 = true
      else w.testBit 7 = false)
    (hc : w.testBit 8 = false ∧ w.testBit 13 = true ∧ (circle = true ∨ w.testBit 23 = false) ∧
      layerWord circle abelian regular w = v) :
    (layered circle regular p).Realises v := by
  let Y := p.carrier
  let r := wordRow32 w
  have nn : ¬ NormalSpace Y := fun hp ↦ Bool.false_ne_true (hc.1.symm.trans ((h 8).mp hp))
  have : Nonempty Y := by
    by_contra! hem
    exact nn inferInstance
  have : PreconnectedSpace Y := (h 13).mpr hc.2.1
  have : PathPreconnectedSpace Y := FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr this
  have : PathConnectedSpace Y := PathPreconnectedSpace.pathConnectedSpace
  have hv : (⟨r 22, r 23, r 24, r 25, r 26, r 27, r 28, r 29, r 30⟩ :
      HomotopyValues).Agrees Y := ⟨h 22, h 23, h 24, h 25, h 26, h 27, h 28, h 29, h 30⟩
  have sym : Symmetry Y abelian := by
    cases abelian with
    | true =>
      simp only [ite_true] at cond
      exact ⟨(h 10).mpr cond.2, rigidSpace_iff.mp ((h 6).mpr cond.1)⟩
    | false =>
      simp only [Bool.false_eq_true, ite_false] at cond
      exact fun hc ↦ Bool.false_ne_true (cond.symm.trans
        ((h 7).mp (abelianHomeomorphismGroup_iff.mpr hc)))
  rw [← hc.2.2.2]
  cases circle with
  | true =>
    have : PathConnectedSpace (Model.ofCode circle4Code).carrier := circle4_pathConnectedSpace
    have he : EulerCharacteristicZeroSpace (circle4Code.Space × Y) ↔ true = true :=
      iff_of_true ((eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero _).mpr
        CircleProduct.euler) rfl
    have hr := spread_agrees abelian regular (.ofCode circle4Code) p circleFrame circleLayers sym nn
      (CircleProduct.values hv) he
    apply layerTransfer (p := layered true regular p) hr
    funext i
    unfold layerWord wordRow32
    simp only [ite_true, Nat.testBit_or, Nat.testBit_and]
    cases regular <;> cases abelian <;> fin_cases i <;> rfl
  | false =>
    have : PathConnectedSpace (Model.ofCode sphereCode).carrier := sphere_pathConnectedSpace
    have ha : r 23 = false := hc.2.2.1.resolve_left Bool.false_ne_true
    have he : EulerCharacteristicZeroSpace (sphereCode.Space × Y) ↔ r 31 = true := by
      apply Iff.trans _ (show EulerCharacteristicZeroSpace Y ↔ _ from h 31)
      rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero,
        eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, euler]
      omega
    have hr := spread_agrees abelian regular (.ofCode sphereCode) p sphereFrame sphereLayers sym nn
      (values hv ha) he
    apply layerTransfer (p := layered false regular p) hr
    funext i
    unfold layerWord wordRow32
    simp only [Bool.false_eq_true, ite_false, Nat.testBit_or, Nat.testBit_and]
    cases regular <;> cases abelian <;> fin_cases i <;> first | rfl | exact ha

/-- Use the product directly or add leaves to make it semiregular. -/
@[expose] def layeredCertified (circle abelian regular : Bool) {w v : ℕ} (h : Certified w)
    (hc : (if abelian then w.testBit 6 = true ∧ w.testBit 10 = true else w.testBit 7 = false) ∧
      w.testBit 8 = false ∧ w.testBit 13 = true ∧ (circle = true ∨ w.testBit 23 = false) ∧
      layerWord circle abelian regular w = v) : Certified v :=
  ⟨layered circle regular h.model, layer_agrees circle abelian regular h.model h.correct hc.1 hc.2⟩

assert_standard_axioms layeredCertified

omit [TopologicalSpace Y] [Topology.IsUpperSet Y] [Finite A] [Finite Y] in
private theorem noUp (l : Layers F) (p : (A × Y)ᵒᵈ) (hp : IsMax p) : ¬ IsDownBeatPoint p := by
  let q := OrderDual.ofDual p
  obtain ⟨ha, _⟩ := Prod.isMin_iff.mp (show IsMin q from hp)
  obtain ⟨⟨b, hb⟩, beat⟩ := l.up _ ha
  rintro ⟨z, hz, greatest⟩
  let t := OrderDual.ofDual z
  have above (a : A) (h : q.1 < a) : t ≤ (a, q.2) :=
    greatest (OrderDual.toDual (a, q.2))
      (show q < (a, q.2) from lt_of_le_not_ge ⟨h.le, le_rfl⟩ fun e ↦ h.not_ge e.1)
  apply beat
  have lt : q < t := hz
  exact ⟨t.1, lt_of_le_not_ge lt.le.1 (fun h ↦ lt.not_ge ⟨h, (above _ hb).2⟩),
    fun a h ↦ (above a h).1⟩

/-- Attach lower leaves on the selected half of a product before spreading. -/
@[expose] def half (a y : Model) (choose : a.carrier → Bool) : Model :=
  Separate.model (product a y) {x | choose (OrderDual.ofDual x).1 = true}
    (fun x ↦ inferInstanceAs (Decidable (choose (OrderDual.ofDual x).1 = true)))

private theorem half_agrees (a y : Model) (f : Frame a.carrier) (l : Layers f)
    (choose : a.carrier → Bool) (swap : ∀ x, choose (f.swap x) = true ↔ choose x ≠ true)
    (hs : SemiregularSpace y.carrier) (hr : OrderRigid y.carrier)
    {u : ℕ} (h : (product a y).Realises u)
    (ok : u.testBit 8 = false ∧ u.testBit 11 = false ∧ u.testBit 12 = false ∧
      u.testBit 13 = true) :
    (half a y choose).Realises (1024 ||| Rigidify.word u) := by
  have pc : PreconnectedSpace (product a y).carrier := (h 13).mpr ok.2.2.2
  unfold Model.Realises
  rw [← semi_eq]
  exact Separate.agrees (S := {x | choose (OrderDual.ofDual x).1 = true})
    h ok.1 ok.2.1 ok.2.2.1 (marking l hs hr) (fun x ↦ swap (OrderDual.ofDual x).1)
    (noBeat l) (noUp l)

/-- Mark one of the two points at every level, over every point of the second factor. -/
@[expose] def separated (circle : Bool) (y : Model) : Model :=
  if circle then half (.ofCode circle4Code) y (fun x ↦ x.val.testBit 0)
  else half (.ofCode sphereCode) y (fun x ↦ x.val.testBit 0)

/-- Rigid semiregular product obtained by separating the two points at each level. -/
def separatedCertified (circle : Bool) {w v : ℕ} (h : Certified w)
    (hc : w.testBit 6 = true ∧ w.testBit 10 = true ∧ w.testBit 8 = false ∧
      w.testBit 13 = true ∧ (circle = true ∨ w.testBit 23 = false) ∧
      (1024 ||| Rigidify.word (layerWord circle true false w)) = v) : Certified v := by
  obtain ⟨rig, semi, nn, pc, hw, rfl⟩ := hc
  refine ⟨separated circle h.model, ?_⟩
  have hr := rigidSpace_iff.mp ((h.correct 6).mpr rig)
  have hs : SemiregularSpace h.model.carrier := (h.correct 10).mpr semi
  have raw := layer_agrees circle true false h.model h.correct ⟨rig, semi⟩ ⟨nn, pc, hw, rfl⟩
  let u := layerWord circle true false w
  have ok : u.testBit 8 = false ∧ u.testBit 11 = false ∧ u.testBit 12 = false ∧
      u.testBit 13 = true := by
    cases circle <;> simp only [u, layerWord, Bool.false_eq_true, ite_true, ite_false,
      Nat.testBit_or, Nat.testBit_and] <;>
      exact ⟨rfl, rfl, rfl, rfl⟩
  cases circle
  · exact half_agrees (.ofCode sphereCode) h.model sphereFrame sphereLayers
      (fun x ↦ x.val.testBit 0)
      (show ∀ x : sphereCode.Space, (sphereFrame.swap x).val.testBit 0 = true ↔
        x.val.testBit 0 ≠ true by decide +kernel) hs hr raw ok
  · exact half_agrees (.ofCode circle4Code) h.model circleFrame circleLayers
      (fun x ↦ x.val.testBit 0)
      (show ∀ x : circle4Code.Space, (circleFrame.swap x).val.testBit 0 = true ↔
        x.val.testBit 0 ≠ true by decide +kernel) hs hr raw ok

assert_standard_axioms separatedCertified

end TopologyByExample.FinitePoset.SphereProduct
