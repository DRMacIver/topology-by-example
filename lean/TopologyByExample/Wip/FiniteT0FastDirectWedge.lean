/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastMarked
public import TopologyByExample.Wip.FiniteT0FastMarkedPair
public import TopologyByExample.Wip.FiniteT0FastMarkedWedge
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Rigid wedges without labels

Identify two maxima with largest principal ideals. The ideal of the identified
point is strictly larger than every other ideal, so every automorphism fixes
that point. If one summand stays connected after removing the point, it could
move into the other summand only as a retract. Cardinality or torsion in
the fundamental group rules this out for the examples below.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.FinitePoset.PerfectWedge
variable {X Y Z : Type} [PartialOrder X] [PartialOrder Y] [PartialOrder Z]
  {x : X} {y : Y}

/-- The comparability graph stays connected when this point is removed. -/
def Uncut (x : X) : Prop :=
  ∀ s : X → Prop, (∀ a b, a ≠ x → b ≠ x → a ≤ b → (s a ↔ s b)) →
    ∀ a b, a ≠ x → b ≠ x → (s a ↔ s b)

/-- A point whose principal ideal has greatest cardinality. -/
def Largest (x : X) : Prop := ∀ a : X, (Iic a).ncard ≤ (Iic x).ncard

private def left (x : X) (y : Y) (a : X) : axes x y := ⟨(a, y), Or.inl rfl⟩
private def right (x : X) (y : Y) (b : Y) : axes x y := ⟨(x, b), Or.inr rfl⟩

private theorem larger [Finite X] [Finite Z] (i : X → Z) (hi : Function.Injective i)
    (mono : Monotone i) (d : Largest x)
    (z : Z) (hz : z ≤ i x) (hne : ∀ a, i a ≠ z) (u : Z)
    (p : Z → X) (hp : ∀ a, a ≤ u → i (p a) = a)
    (hm : Monotone p) :
    (Iic u).ncard < (Iic (i x)).ncard := by
  have h : (Iic u).ncard ≤ (Iic (p u)).ncard :=
    ncard_le_ncard_of_injOn p (fun _ ha ↦ hm ha)
      (fun a ha b hb e ↦ (hp a ha).symm.trans ((congrArg i e).trans (hp b hb)))
  refine lt_of_le_of_lt (h.trans (d _)) ?_
  rw [← ncard_image_of_injective (Iic x) hi]
  refine ncard_lt_ncard ?_
  refine ⟨image_subset_iff.mpr fun _ ha ↦ mono ha, fun hsub ↦ ?_⟩
  obtain ⟨a, _, he⟩ := hsub hz
  exact hne a he

private theorem largestJoint [Finite X] [Finite Y] (hx : IsMax x) (hy : IsMax y)
    (dx : Largest x) (dy : Largest y) (lx : ∃ a, a < x) (ly : ∃ b, b < y)
    (u : axes x y) (ne : u ≠ left x y x) :
    (Iic u).ncard < (Iic (left x y x)).ncard := by
  obtain ⟨a, ha⟩ := lx
  obtain ⟨b, hb⟩ := ly
  rcases u.property with l | r
  · refine larger (Z := axes x y) (left x y) (fun _ _ h ↦ congrArg (fun t : axes x y ↦ t.val.1) h)
      (by exact fun _ _ h ↦ ⟨h, le_rfl⟩) dx (right x y b) (by exact ⟨le_rfl, hb.le⟩)
      (fun _ h ↦ hb.ne (congrArg (fun t : axes x y ↦ t.val.2) h.symm))
      _ (fun t ↦ t.val.1) ?_ (by exact fun _ _ h ↦ h.1)
    intro t ht
    refine Subtype.ext (Prod.ext rfl ?_)
    rcases t.property with e | e
    · exact e.symm
    · have le := le_trans (le_of_eq e.symm) ht.1
      exact (ne (Subtype.ext (Prod.ext (le_antisymm (hx le) le) l))).elim
  · refine larger (Z := axes x y) (right x y) (fun _ _ h ↦ congrArg (fun t : axes x y ↦ t.val.2) h)
      (by exact fun _ _ h ↦ ⟨le_rfl, h⟩) dy (left x y a) (by exact ⟨ha.le, le_rfl⟩)
      (fun _ h ↦ ha.ne (congrArg (fun t : axes x y ↦ t.val.1) h.symm))
      _ (fun t ↦ t.val.2) ?_ (by exact fun _ _ h ↦ h.2)
    intro t ht
    refine Subtype.ext (Prod.ext ?_ rfl)
    rcases t.property with e | e
    · have le := le_trans (le_of_eq e.symm) ht.2
      exact (ne (Subtype.ext (Prod.ext r (le_antisymm (hy le) le)))).elim
    · exact e.symm

private theorem fixJoint [Finite X] [Finite Y] (hx : IsMax x) (hy : IsMax y)
    (dx : Largest x) (dy : Largest y) (lx : ∃ a, a < x) (ly : ∃ b, b < y)
    (f : Equiv.Perm (axes x y)) (hf : PreservesOrder f) :
    f (left x y x) = left x y x := by
  let o := left x y x
  have h : (Iic o).ncard ≤ (Iic (f o)).ncard :=
    ncard_le_ncard_of_injOn f (fun _ ha ↦ (hf _ _).mpr ha) f.injective.injOn
  exact Classical.byContradiction fun ne ↦ h.not_gt (largestJoint hx hy dx dy lx ly _ ne)

/-- The first order cannot be realised as a retract of the second. -/
def NoRetraction (A B : Type) [PartialOrder A] [PartialOrder B] : Prop :=
  ∀ i : A → B, ∀ r : B → A, Monotone i → Monotone r → Function.LeftInverse r i → False

private theorem keepsLeft (hx : IsMax x) (hy : IsMax y)
    (cut : Uncut x) (big : NoRetraction X Y)
    (f : Equiv.Perm (axes x y)) (hf : PreservesOrder f)
    (fix : f (left x y x) = left x y x) (a : X) : (f (left x y a)).val.2 = y := by
  let i := left x y
  let s (t : X) := (f (i t)).val.2 = y
  have outside (t : X) (ht : t ≠ x) : f (i t) ≠ i x := by
    intro e
    exact ht (congrArg (fun z : axes x y ↦ z.val.1) (f.injective (e.trans fix.symm)))
  have stable (u v : X) (hu : u ≠ x) (hv : v ≠ x) (le : u ≤ v) : s u ↔ s v := by
    have cmp := (hf (i u) (i v)).mpr ⟨le, le_rfl⟩
    constructor
    · intro h
      have he : y ≤ (f (i v)).val.2 := le_trans (le_of_eq (Eq.symm h)) cmp.2
      exact le_antisymm (hy he) he
    · intro h
      rcases (f (i u)).property with h' | h'
      · exact h'
      · have he : x ≤ (f (i v)).val.1 := le_trans (le_of_eq (Eq.symm h')) cmp.1
        exact (outside v hv (Subtype.ext (Prod.ext (le_antisymm (hx he) he) h))).elim
  by_contra hn
  have ha : a ≠ x := by
    intro hax
    subst a
    exact hn (congrArg (fun t : axes x y ↦ t.val.2) fix)
  have rightSide (t : X) : (f (i t)).val.1 = x := by
    by_cases ht : t = x
    · subst t
      exact congrArg (fun z : axes x y ↦ z.val.1) fix
    exact (f (i t)).property.resolve_left fun h ↦ hn ((cut s stable t a ht ha).mp h)
  refine big (fun t ↦ (f (i t)).val.2) (fun t ↦ (f.symm (right x y t)).val.1)
    (fun a b e ↦ ((hf (i a) (i b)).mpr ⟨e, le_rfl⟩).2)
    (fun a b e ↦ ((hf.symm (right x y a) (right x y b)).mpr ⟨le_rfl, e⟩).1) ?_
  intro t
  have eq : right x y (f (i t)).val.2 = f (i t) :=
    Subtype.ext (Prod.ext (rightSide t).symm rfl)
  change (f.symm (right x y (f (i t)).val.2)).val.1 = t
  rw [eq, f.symm_apply_apply]
  rfl

theorem fixImageOf {i : X → Z} {p : Z → X} (inv : Function.LeftInverse p i)
    (mi : Monotone i) (mp : Monotone p)
    (f : Equiv.Perm Z) (hf : PreservesOrder f)
    (rig : ∀ e : Equiv.Perm X, PreservesOrder e →
      (∀ a, i (e a) = f (i a)) → ∀ a, e a = a)
    (keep : ∀ a, i (p (f (i a))) = f (i a))
    (back : ∀ a, i (p (f.symm (i a))) = f.symm (i a)) (a : X) : f (i a) = i a := by
  let e : Equiv.Perm X := {
    toFun t := p (f (i t))
    invFun t := p (f.symm (i t))
    left_inv t := by dsimp only; rw [keep, f.symm_apply_apply, inv t]
    right_inv t := by dsimp only; rw [back, f.apply_symm_apply, inv t] }
  have he : PreservesOrder e := by
    intro u v
    change p (f (i u)) ≤ p (f (i v)) ↔ u ≤ v
    refine ⟨fun h ↦ ?_, fun h ↦ mp ((hf _ _).mpr (mi h))⟩
    have h' := mi h
    rw [keep, keep] at h'
    simpa only [inv u, inv v] using mp ((hf _ _).mp h')
  exact (keep a).symm.trans (congrArg i (rig e he keep a))

theorem fixImage {i : X → Z} {p : Z → X} (inv : Function.LeftInverse p i)
    (mi : Monotone i) (mp : Monotone p) (rig : OrderRigid X)
    (f : Equiv.Perm Z) (hf : PreservesOrder f)
    (keep : ∀ a, i (p (f (i a))) = f (i a))
    (back : ∀ a, i (p (f.symm (i a))) = f.symm (i a)) (a : X) : f (i a) = i a :=
  fixImageOf inv mi mp f hf (fun e he _ ↦ rig e he) keep back a

theorem rigidAxes [Finite X] [Finite Y] (hx : IsMax x) (hy : IsMax y)
    (dx : Largest x) (dy : Largest y) (lx : ∃ a, a < x) (ly : ∃ b, b < y)
    (cut : Uncut x) (big : NoRetraction X Y)
    (rx : OrderRigid X) (ry : OrderRigid Y) : OrderRigid (axes x y) := by
  have keep (f : Equiv.Perm (axes x y)) (hf : PreservesOrder f) :=
    keepsLeft hx hy cut big f hf (fixJoint hx hy dx dy lx ly f hf)
  have keep' (f : Equiv.Perm (axes x y)) (hf : PreservesOrder f) (b : Y) :
      (f (right x y b)).val.1 = x := by
    rcases (f (right x y b)).property with e | e
    · let a := (f (right x y b)).val.1
      have eq : left x y a = f (right x y b) := Subtype.ext (Prod.ext rfl e.symm)
      have h := keep f.symm hf.symm a
      rw [eq, f.symm_apply_apply] at h
      change b = y at h
      subst b
      exact congrArg (fun z : axes x y ↦ z.val.1) (fixJoint hx hy dx dy lx ly f hf)
    · exact e
  intro f hf z
  rcases z.property with l | r
  · rw [show z = left x y z.val.1 from Subtype.ext (Prod.ext rfl l)]
    exact fixImage (Z := axes x y) (p := fun t : axes x y ↦ t.val.1) (i := left x y)
      (fun _ ↦ rfl) (by exact fun _ _ h ↦ ⟨h, le_rfl⟩) (by exact fun _ _ h ↦ h.1) rx f hf
      (fun a ↦ Subtype.ext (Prod.ext rfl (keep f hf a).symm))
      (fun a ↦ Subtype.ext (Prod.ext rfl (keep f.symm hf.symm a).symm)) _
  · rw [show z = right x y z.val.2 from Subtype.ext (Prod.ext r rfl)]
    exact fixImage (Z := axes x y) (p := fun t : axes x y ↦ t.val.2) (i := right x y)
      (fun _ ↦ rfl) (by exact fun _ _ h ↦ ⟨le_rfl, h⟩) (by exact fun _ _ h ↦ h.2) ry f hf
      (fun a ↦ Subtype.ext (Prod.ext (keep' f hf a).symm rfl))
      (fun a ↦ Subtype.ext (Prod.ext (keep' f.symm hf.symm a).symm rfl)) _

end TopologyByExample.FinitePoset.PerfectWedge
namespace TopologyByExample.FinitePoset.Code
open PerfectWedge
variable {c : Code}

/-- Check the ideal size and exclude singleton ideals. -/
def tallest (c : Code) (i : ℕ) : Bool :=
  let n := sparsePop c.n (c.row i)
  Nat.blt 1 n && allIdx (fun _ row ↦ Nat.ble (sparsePop c.n row) n) c.rows 0

private theorem pop_le (x : c.Space) : sparsePop c.n (c.row x.val) = (Iic x).ncard := by
  have bits (y : c.Space) : (c.row x.val).testBit y.val = true ↔ y ≤ x := Iff.rfl
  have hlt : c.row x.val < 2 ^ c.n :=
    (c.wf_spec x.lt).2.1.trans_le (Nat.pow_le_pow_right (by decide) x.lt)
  rw [sparsePop_eq hlt, popc_eq_card_filter bits, Set.ncard_eq_toFinset_card']
  congr 1
  ext y
  simp

theorem tallest_sound {x : c.Space} (h : c.tallest x.val = true) :
    IsMax x ∧ Largest x ∧ ∃ a, a < x := by
  unfold tallest at h
  dsimp only at h
  rw [Bool.and_eq_true, pop_le] at h
  have dx : Largest x := (allIdx_points (P := fun a : c.Space ↦
    (Iic a).ncard ≤ (Iic x).ncard) (f := fun _ row ↦ Nat.ble (sparsePop c.n row) (Iic x).ncard)
    (fun a ↦ by rw [pop_le, Nat.ble_eq])).mp h.2
  refine ⟨fun a ha ↦ ?_, dx, ?_⟩
  · by_contra ne
    exact (dx a).not_gt (ncard_lt_ncard (Iic_ssubset_Iic.mpr (lt_of_le_not_ge ha ne)))
  · by_contra! hn
    have sub : Iic x ⊆ {x} := fun a ha ↦
      le_antisymm ha (Classical.byContradiction fun h ↦ hn a (lt_of_le_not_ge ha h))
    exact (Nat.blt_eq.mp h.1).not_ge ((ncard_le_ncard sub).trans (by simp))

private theorem near {s : ℕ} {a : c.Space} (h : (c.step s).testBit a.val = true) :
    ∃ b : c.Space, s.testBit b.val = true ∧ (a ≤ b ∨ b ≤ a) := by
  rw [step, Nat.testBit_lor, Bool.or_eq_true, testBit_orIdx_points] at h
  simp only [bit_eq_testBit, Nat.beq_eq] at h
  rcases h with h | ⟨w, hw⟩
  · exact ⟨a, h, .inl le_rfl⟩
  split_ifs at hw with h1 h2
  · exact ⟨w, h1, .inl hw⟩
  · simp at hw
  · rw [Nat.testBit_two_pow, decide_eq_true_eq] at hw
    rw [← Space.ext hw]
    obtain ⟨i, hi⟩ : ∃ i, (c.row w.val &&& s).testBit i = true := by
      by_contra! hno
      exact h2 (Nat.eq_of_testBit_eq fun i ↦ by simpa using hno i)
    rw [Nat.testBit_land, Bool.and_eq_true] at hi
    exact ⟨⟨i, c.lt_of_testBit_row hi.1⟩, hi.2, .inr hi.1⟩

theorem uncut_sound (x a : c.Space) (k : ℕ) (ha : a ≠ x)
    (h : c.grow (2 ^ a.val) (2 ^ x.val) k = (2 ^ c.n - 1) ^^^ (2 ^ x.val)) :
    Uncut x := by
  intro s stable
  have all (n : ℕ) (z : c.Space)
      (hz : (c.grow (2 ^ a.val) (2 ^ x.val) n).testBit z.val = true) :
      z ≠ x ∧ (s z ↔ s a) := by
    induction n generalizing z with
    | zero =>
      rw [grow, Nat.testBit_two_pow, decide_eq_true_eq] at hz
      rw [← Space.ext hz]
      exact ⟨ha, Iff.rfl⟩
    | succ n ih =>
      rw [grow] at hz
      simp only [Nat.testBit_xor, Nat.testBit_and, Nat.testBit_two_pow] at hz
      have nz : z ≠ x := by
        rintro rfl
        simp at hz
      have hne : x.val ≠ z.val := fun eq ↦ nz (Space.ext eq.symm)
      simp only [hne, decide_false, Bool.and_false, Bool.bne_false] at hz
      obtain ⟨b, hb, cmp⟩ := near hz
      obtain ⟨nb, sb⟩ := ih b hb
      exact ⟨nz, (cmp.elim (stable z b nz nb) (fun e ↦ (stable b z nb nz e).symm)).trans sb⟩
  have each (z : c.Space) (hz : z ≠ x) : s z ↔ s a := by
    apply (all k z ?_).2
    have hne : x.val ≠ z.val := fun eq ↦ hz (Space.ext eq.symm)
    simp [h, Nat.testBit_xor, Nat.testBit_two_pow_sub_one, z.lt, hne]
  exact fun u v hu hv ↦ (each u hu).trans (each v hv).symm

end TopologyByExample.FinitePoset.Code

namespace TopologyByExample.FinitePoset.FixedWedge

open PerfectWedge FiniteT0

/-- Retain a largest principal ideal for a further wedge. -/
structure Pointed (w : ℕ) where
  /-- The verified model. -/
  space : Certified w
  /-- A distinguished maximum. -/
  point : space.model.carrier
  /-- Its ideal is largest and has a strict predecessor. -/
  spec : IsMax point ∧ Largest point ∧ ∃ a, a < point

/-- Count the predecessors of a point in an arbitrary enumerated model. -/
def predecessors (p : Model) (x : p.carrier) : Finset p.carrier :=
  (⟨p.points, p.nodup⟩ : Finset p.carrier).filter (· ≤ x)

theorem countIdeal (p : Model) (x : p.carrier) :
    (predecessors p x).card = (Iic x).ncard := by
  rw [← ncard_coe_finset]
  congr 1
  ext z
  rw [Finset.mem_coe, predecessors, Finset.mem_filter]
  exact and_iff_right (p.complete z)

/-- Select a maximum of largest ideal size without assuming a code for the order. -/
def choosePoint {v : ℕ} (b : Certified v) (hn : v.testBit 8 = false) : Pointed v := by
  let p := b.model
  let size (x : p.carrier) := (predecessors p x).card
  have nn : ¬ NormalSpace p.carrier :=
    fun n ↦ Bool.false_ne_true (hn.symm.trans ((b.correct 8).mp n))
  have somePoint : (p.points.argmax size).isSome := by
    rw [Option.isSome_iff_ne_none, Ne, List.argmax_eq_none]
    intro he
    apply nn
    apply normalSpace_iff_unique_minimum_below.mpr
    intro x
    have := p.complete x
    simp [he] at this
  let y := (p.points.argmax size).get somePoint
  refine ⟨b, y, ?_⟩
  have win : Largest y := by
    intro a
    rw [← countIdeal p, ← countIdeal p]
    exact List.le_of_mem_argmax (f := size) (p.complete a) (Option.get_mem somePoint)
  refine ⟨fun z hz ↦ ?_, win, ?_⟩
  · by_contra ne
    exact (win z).not_gt (ncard_lt_ncard (Iic_ssubset_Iic.mpr (lt_of_le_not_ge hz ne)))
  · by_contra! h
    apply nn
    have sub : Iic y ⊆ {y} := fun a ha ↦
      le_antisymm ha (Classical.byContradiction fun e ↦ h a (lt_of_le_not_ge ha e))
    apply normalSpace_iff_unique_minimum_below.mpr
    intro z a c _ _ az cz
    exact ncard_le_one_iff_subsingleton.mp
      ((win z).trans ((ncard_le_ncard sub).trans (by simp))) az cz

theorem sizeObstruction {a b : Code} {u v : ℕ}
    (_ : a.RealisesWord32 u) (_ : b.RealisesWord32 v) (big : b.n < a.n) :
    NoRetraction a.Space b.Space := by
  intro i _ _ _ h
  have lt : Nat.card b.Space < Nat.card a.Space := by
    rw [Code.natCard_space, Code.natCard_space]
    exact big
  exact lt.not_ge (Nat.card_le_card_of_injective i h.injective)

theorem modelSizeObstruction {a : Code} {u v : ℕ} (_ : a.RealisesWord32 u)
    (b : Certified v) (small : b.model.size < a.n) :
    NoRetraction a.Space b.model.carrier := by
  intro i _ _ _ h
  have lt : Nat.card b.model.carrier < Nat.card a.Space := by
    rw [Code.natCard_space, Model.card]
    exact small
  exact lt.not_ge (Nat.card_le_card_of_injective i h.injective)

theorem torsionObstruction {a : Code} {u v : ℕ} (ha : a.RealisesWord32 u)
    (b : Pointed v) (ht : u.testBit 26 = false ∧ v.testBit 26 = true) :
    NoRetraction a.Space b.space.model.carrier := by
  intro i r mi mr inv
  let f : C(a.Space, b.space.model.carrier) :=
    ⟨i, Topology.IsUpperSet.monotone_iff_continuous.mp mi⟩
  let g : C(b.space.model.carrier, a.Space) :=
    ⟨r, Topology.IsUpperSet.monotone_iff_continuous.mp mr⟩
  have tf : TorsionFreeFundamentalGroupSpace b.space.model.carrier := (b.space.correct 26).mpr ht.2
  refine Bool.false_ne_true (ht.1.symm.trans ((ha 26).mp ?_))
  refine ⟨fun x l n hn hl ↦ FastSum.injective_retract f g inv x ?_⟩
  rw [map_one]
  exact tf.out _ _ n hn (by rw [← map_pow, hl, map_one])

/-- Join at the chosen maxima, using a connectivity check only on the first side. -/
def directWedge {a : Code} {u v w : ℕ} (ha : a.RealisesWord32 u) (b : Pointed v)
    (eu : unitEuler ha) (x : a.Space) (cut : Uncut x)
    (tall : a.tallest x.val = true)
    (big : NoRetraction a.Space b.space.model.carrier)
    (rig : u.testBit 6 = true ∧ v.testBit 6 = true ∧
      u.testBit 10 = true ∧ v.testBit 10 = true)
    (hc : u.testBit 12 = false ∧ u.testBit 19 = true ∧ u.testBit 22 = false ∧
      u.testBit 24 = false ∧ u.testBit 27 = true ∧
      v.testBit 13 = true ∧ v.testBit 20 = true ∧
      ((v.testBit 22 = true ∧ v.testBit 23 = false) ∨
        (v.testBit 22 = false ∧ v.testBit 25 = false ∧ u.testBit 23 = false ∧
          u.testBit 26 = false) ∨
        (u.testBit 23 = true ∧ v.testBit 23 = true ∧ u.testBit 25 = false)))
    (hw : ∀ i : Fin 32, markedProfile (acyclicValues u v) (v.testBit 31)
      true true true (v.testBit 19) true i = wordRow32 w i) :
    Certified w := by
  let y := b.point
  let hb := b.space.correct
  refine ⟨joined (Model.ofCode a) b.space.model x y, ?_⟩
  obtain ⟨ra, rb, sa, sb⟩ := rig
  obtain ⟨hx, dx, lx⟩ := Code.tallest_sound (x := x) tall
  obtain ⟨hy, dy, ly⟩ := b.spec
  refine joined_agrees ha eu b.space hc hw x y hx hy true fun _ ↦ ?_
  constructor
  · exact rigidSpace_iff.mpr (rigidAxes hx hy dx dy lx ly cut big
      (rigidSpace_iff.mp ((ha 6).mpr ra)) (rigidSpace_iff.mp ((hb 6).mpr rb)))
  have := (ha.data.agrees.acyclic.mpr hc.2.2.2.2.1).pathConnected
  have : PreconnectedSpace b.space.model.carrier := (hb 13).mpr hc.2.2.2.2.2.1
  have : Nonempty b.space.model.carrier := ⟨y⟩
  have : PathPreconnectedSpace b.space.model.carrier :=
    pathPreconnectedSpace_iff_preconnectedSpace.mpr inferInstance
  have : PathConnectedSpace b.space.model.carrier := PathPreconnectedSpace.pathConnectedSpace
  obtain ⟨_, _, U, V, p, h, ⟨f⟩, ⟨g⟩⟩ := axes_data hx hy
    (fun d ↦ Bool.false_ne_true (hc.1.symm.trans ((ha 12).mp d)))
  apply semiregularSpace_iff_common_upper_bounds.mpr
  intro i j hj
  by_cases hu : j ∈ U
  · exact Code.semi_side h ((Homeomorph.semiregularSpace_iff f).mpr ((ha 10).mpr sa)) i j hu hj
  · exact Code.semi_side h.symm ((Homeomorph.semiregularSpace_iff g).mpr ((hb 10).mpr sb)) i j
      (h.mem_right_of_notMem_left hu) hj

assert_standard_axioms directWedge

/-- Wedge of two rigid fixed-point spaces with a distinguished joint. -/
def fixedDirect {a b : Code} {u v w : ℕ} (ha : a.RealisesWord32 u) (hb : b.RealisesWord32 v)
    (x : a.Space) (y : b.Space) (cut : Uncut x)
    (ta : a.tallest x.val = true) (tb : b.tallest y.val = true)
    (rig : u.testBit 6 = true ∧ v.testBit 6 = true ∧
      u.testBit 10 = true ∧ v.testBit 10 = true ∧ b.n < a.n)
    (hc : u.testBit 13 = true ∧ v.testBit 13 = true ∧ u.testBit 19 = true ∧
      v.testBit 19 = true ∧ u.testBit 12 = false ∧ u.testBit 24 = false ∧
      u.testBit 25 = false ∧ v.testBit 23 = false ∧ v.testBit 29 = false ∧
      (v.testBit 22 = true ∨ v.testBit 26 = false))
    (hw : ∀ i : Fin 32, profile (combine ha.data.values hb.data.values)
      (decide (a.euler + b.euler - 1 = 0)) true true true i = wordRow32 w i) :
    Certified w := by
  obtain ⟨ca, cb, fa, fb, hd, na, nf, ns, nt, grp⟩ := hc
  have := connected ha ca fa
  have := connected hb cb fb
  let l := Model.ofCode a
  let r := Model.ofCode b
  refine ⟨joined l r x y, ?_⟩
  unfold Model.Realises
  rw [← funext hw]
  obtain ⟨hx, dx, lx⟩ := Code.tallest_sound (x := x) ta
  obtain ⟨hy, dy, ly⟩ := Code.tallest_sound (x := y) tb
  obtain ⟨ht, wide, U, V, p, h, ⟨f⟩, ⟨g⟩⟩ :=
    axes_data hx hy (fun d ↦ Bool.false_ne_true (hd.symm.trans ((ha 12).mp d)))
  have := t0Space_of_isUpperSet (α := axes x y)
  have : PathConnectedSpace (joined l r x y).carrier := ht
  refine prepared_agrees (joined l r x y) wide
    (iff_of_true (fixed h f g ((ha 19).mpr fa) ((hb 19).mpr fb)) rfl)
    (agrees h f g ha.data.agrees hb.data.agrees na nf ns nt grp) rfl (by
      change EulerCharacteristicZeroSpace (axes x y) ↔ _
      rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, euler h f g,
        Code.eulerNumber_space, Code.eulerNumber_space, decide_eq_true_iff]) true fun _ ↦ ?_
  obtain ⟨ra, rb, sa, sb, big⟩ := rig
  change RigidSpace (axes x y) ∧ SemiregularSpace (axes x y)
  constructor
  · exact rigidSpace_iff.mpr (rigidAxes hx hy dx dy lx ly cut (sizeObstruction ha hb big)
      (rigidSpace_iff.mp ((ha 6).mpr ra)) (rigidSpace_iff.mp ((hb 6).mpr rb)))
  apply semiregularSpace_iff_common_upper_bounds.mpr
  intro i j hj
  by_cases hu : j ∈ U
  · exact Code.semi_side h ((Homeomorph.semiregularSpace_iff f).mpr ((ha 10).mpr sa)) i j hu hj
  · exact Code.semi_side h.symm ((Homeomorph.semiregularSpace_iff g).mpr ((hb 10).mpr sb)) i j
      (h.mem_right_of_notMem_left hu) hj

assert_standard_axioms fixedDirect

open CategoryTheory in
theorem homologyObstruction {X Y : Type} [PartialOrder X] [PartialOrder Y]
    [TopologicalSpace X] [TopologicalSpace Y] [Topology.IsUpperSet X] [Topology.IsUpperSet Y]
    (nx : ¬ TorsionFreeHomologySpace X) (ty : TorsionFreeHomologySpace Y) :
    NoRetraction X Y := by
  intro i r mi mr inv
  let f : C(X, Y) := ⟨i, Topology.IsUpperSet.monotone_iff_continuous.mp mi⟩
  let g : C(Y, X) := ⟨r, Topology.IsUpperSet.monotone_iff_continuous.mp mr⟩
  have comp : g.comp f = ContinuousMap.id X := ContinuousMap.ext inv
  apply nx
  refine ⟨fun n ↦ ?_⟩
  have undo (x : SingularHomology ℤ X n) :
      singularHomologyMap ℤ g n (singularHomologyMap ℤ f n x) = x := by
    rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, comp,
      singularHomologyMap_id, ConcreteCategory.id_apply]
  intro x k hk h
  have z : singularHomologyMap ℤ f n x = 0 :=
    ty.out n _ k hk (by rw [← map_nsmul, h, map_zero])
  rw [← undo x, z, map_zero]

theorem rigidSwap {X Y : Type} [PartialOrder X] [PartialOrder Y] {x : X} {y : Y}
    (hr : OrderRigid (axes y x)) : OrderRigid (axes x y) := by
  let i : axes y x → axes x y := fun z ↦ ⟨z.val.swap, z.property.symm⟩
  let p : axes x y → axes y x := fun z ↦ ⟨z.val.swap, z.property.symm⟩
  intro f hf a
  exact fixImage (i := i) (p := p) (fun _ ↦ rfl) (by exact fun _ _ h ↦ And.intro h.2 h.1)
    (by exact fun _ _ h ↦ And.intro h.2 h.1) hr f hf (fun _ ↦ rfl) (fun _ ↦ rfl) (p a)

/-- Join a torsion-free homology model of Euler number zero to a simply connected
order of Euler number one with torsion. The latter is the uncut summand. -/
def homologyWedge {b : Code} (a : Pointed 2753045696) (hb : b.RealisesWord32 1465398464)
    (y : b.Space) (cut : Uncut y) (tall : b.tallest y.val = true) (eu : b.euler = 1) :
    Certified 2216174784 := by
  let x := a.point
  let A := a.space.model.carrier
  have ha := a.space.correct
  have : PreconnectedSpace A := (ha 13).mpr rfl
  have : Nonempty A := ⟨x⟩
  have : PathPreconnectedSpace A := pathPreconnectedSpace_iff_preconnectedSpace.mpr inferInstance
  have : PathConnectedSpace A := PathPreconnectedSpace.pathConnectedSpace
  have := connected hb rfl rfl
  have := t0Space_of_isUpperSet (α := A)
  obtain ⟨hx, dx, lx⟩ := a.spec
  obtain ⟨hy, dy, ly⟩ := Code.tallest_sound (x := y) tall
  let q := joined a.space.model (.ofCode b) x y
  refine ⟨q, ?_⟩
  let l : HomotopyValues := ⟨false, false, false, false, true, false, false, true, false⟩
  have ah : l.Agrees A :=
    ⟨ha 22, ha 23, ha 24, ha 25, ha 26, ha 27, ha 28, ha 29, ha 30⟩
  let r : HomotopyValues := ⟨true, false, true, true, true, false, true, false, true⟩
  have bh : r.Agrees b.Space :=
    ⟨hb 22, hb 23, hb 24, hb 25, hb 26, hb 27, hb 28, hb 29, hb 30⟩
  have hd : ¬ DimAtMostOneSpace A := fun d ↦ Bool.false_ne_true ((ha 12).mp d)
  obtain ⟨ht, wide, U, V, p, h, ⟨f⟩, ⟨g⟩⟩ := axes_data hx hy hd
  have := t0Space_of_isUpperSet (α := axes x y)
  have : PathConnectedSpace q.carrier := ht
  have eq : profile (combine l r) true true true true = wordRow32 2216174784 := by
    funext i
    fin_cases i <;> rfl
  unfold Model.Realises
  rw [← eq]
  refine prepared_agrees q wide
    (iff_of_true (fixed h f g ((ha 19).mpr rfl) ((hb 19).mpr rfl)) rfl)
    (agrees h f g ah bh rfl rfl rfl rfl (Or.inl rfl)) rfl (by
      change EulerCharacteristicZeroSpace (axes x y) ↔ _
      have zero := (eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero A).mp ((ha 31).mpr rfl)
      rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, euler h f g,
        Code.eulerNumber_space, eu, zero]
      simp) true fun _ ↦ ?_
  change RigidSpace (axes x y) ∧ SemiregularSpace (axes x y)
  constructor
  · have big : NoRetraction b.Space A :=
      homologyObstruction (fun h ↦ Bool.false_ne_true ((hb 29).mp h)) ((ha 29).mpr rfl)
    exact rigidSpace_iff.mpr (rigidSwap (rigidAxes hy hx dy dx ly lx cut big
      (rigidSpace_iff.mp ((hb 6).mpr rfl)) (rigidSpace_iff.mp ((ha 6).mpr rfl))))
  apply semiregularSpace_iff_common_upper_bounds.mpr
  intro i j hj
  by_cases hu : j ∈ U
  · exact Code.semi_side h ((Homeomorph.semiregularSpace_iff f).mpr ((ha 10).mpr rfl)) i j hu hj
  · exact Code.semi_side h.symm ((Homeomorph.semiregularSpace_iff g).mpr ((hb 10).mpr rfl)) i j
      (h.mem_right_of_notMem_left hu) hj

assert_standard_axioms homologyWedge

end TopologyByExample.FinitePoset.FixedWedge
