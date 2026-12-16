/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Slices.FiniteT0.MapSearchCode
public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01
import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart03
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart07
public import TopologyByExample.Slices.FiniteT0.UpperBoundHomotopy
import TopologyByExample.Slices.FiniteT0.VanKampenCover

/-!
# `TopologyByExample.Slices.FiniteT0.FixedPointModelsPart02`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Wip.FiniteT0FastFixedWedge
section _Consolidated_001

/-!
# Wedges of spaces with the fixed-point property

The first summand supplies an infinite nonabelian fundamental group.
The second has torsion in homology and either is simply connected or
has torsion in its fundamental group. Homology in positive degrees
splits, while the fixed-point property passes to the wedge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.FixedWedge

open Wedge Set CWComplexes Pi1Cert PerfectWedge FiniteT0

variable {T X Y : Type} [TopologicalSpace T] [TopologicalSpace X] [TopologicalSpace Y]
    {U V : Set T} {p : T}

private theorem split_sub (h : IsOpenWedge U V p) (a : U ≃ₜ X) (b : V ≃ₜ Y)
    (R : Type) [CommRing R] (n : ℕ) :
    Subsingleton (SingularHomology R T (n + 1)) ↔
      Subsingleton (SingularHomology R X (n + 1)) ∧
      Subsingleton (SingularHomology R Y (n + 1)) := by
  rw [(PerfectWedge.split h a b R n).toEquiv.subsingleton_congr]
  constructor
  · intro ht
    exact ⟨⟨fun x y ↦ congrArg Prod.fst (ht.elim (x, 0) (y, 0))⟩,
      ⟨fun x y ↦ congrArg Prod.snd (ht.elim (0, x) (0, y))⟩⟩
  · rintro ⟨_, _⟩
    infer_instance

variable [PathConnectedSpace T] [PathConnectedSpace X] [PathConnectedSpace Y]

private theorem rational (h : IsOpenWedge U V p) (a : U ≃ₜ X) (b : V ≃ₜ Y) :
    RationallyAcyclicSpace T ↔ RationallyAcyclicSpace X ∧ RationallyAcyclicSpace Y := by
  constructor
  · intro ht
    have aux (n : ℕ) (hn : 1 ≤ n) : Subsingleton (SingularHomology ℚ X n) ∧
        Subsingleton (SingularHomology ℚ Y n) := by
      obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
      exact (split_sub h a b ℚ m).mp (ht.vanish _ hn)
    exact ⟨⟨inferInstance, fun n hn ↦ (aux n hn).1⟩, ⟨inferInstance, fun n hn ↦ (aux n hn).2⟩⟩
  · rintro ⟨hx, hy⟩
    refine ⟨inferInstance, fun n hn ↦ ?_⟩
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
    exact (split_sub h a b ℚ m).mpr ⟨hx.vanish _ hn, hy.vanish _ hn⟩

/-- Homotopy coordinates for this class of wedges. -/
@[expose] def combine (l r : HomotopyValues) : HomotopyValues :=
  ⟨false, false, false, false, r.simplyConnected && l.torsionFreeFundamentalGroup, false,
    l.rationallyAcyclic && r.rationallyAcyclic, false,
    l.trivialFirstHomology && r.trivialFirstHomology⟩

theorem agrees (h : IsOpenWedge U V p) (a : U ≃ₜ X) (b : V ≃ₜ Y)
    {l r : HomotopyValues} (hx : l.Agrees X) (hy : r.Agrees Y)
    (na : l.abelianFundamentalGroup = false) (nf : l.finiteFundamentalGroup = false)
    (ns : r.aspherical = false) (nt : r.torsionFreeHomology = false)
    (grp : r.simplyConnected = true ∨ r.torsionFreeFundamentalGroup = false) :
    (combine l r).Agrees T := by
  have hu := hx.of_homotopyEquiv a.toHomotopyEquiv
  have hv := hy.of_homotopyEquiv b.toHomotopyEquiv
  have nab : ¬ AbelianFundamentalGroupSpace T := fun ht ↦
    Bool.false_ne_true (na.symm.trans (hu.abelianFundamentalGroup.mp (h.abelian_left ht)))
  have nth : ¬ TorsionFreeHomologySpace T := fun ht ↦ Bool.false_ne_true
    (nt.symm.trans (hy.torsionFreeHomology.mp ((torsion h a b).mp ht).2))
  have nh : TrivialFirstHomologySpace T ↔ (l.trivialFirstHomology = true ∧
      r.trivialFirstHomology = true) := by
    rw [← hx.trivialFirstHomology, ← hy.trivialFirstHomology]
    exact ⟨fun ht ↦ ⟨⟨((split_sub h a b ℤ 0).mp ht.out).1⟩,
      ⟨((split_sub h a b ℤ 0).mp ht.out).2⟩⟩,
      fun ⟨u, v⟩ ↦ ⟨(split_sub h a b ℤ 0).mpr ⟨u.out, v.out⟩⟩⟩
  refine ⟨iff_of_false (fun _ ↦ nab ⟨fun _ _ _ ↦ Subsingleton.elim _ _⟩) Bool.false_ne_true,
    iff_of_false (fun _ ↦ Bool.false_ne_true (ns.symm.trans
      (hv.aspherical.mp h.asphericalSpace_right))) Bool.false_ne_true,
    iff_of_false nab Bool.false_ne_true,
    iff_of_false (fun ht ↦ Bool.false_ne_true (nf.symm.trans
      (hu.finiteFundamentalGroup.mp (h.finite_left ht)))) Bool.false_ne_true,
    ?_, ?_, (rational h a b).trans ((and_congr hx.rationallyAcyclic hy.rationallyAcyclic).trans
      (by simp [combine])), iff_of_false nth Bool.false_ne_true, ?_⟩
  · have := a.symm.surjective.pathConnectedSpace a.symm.continuous
    by_cases sc : r.simplyConnected = true
    · have := hv.simplyConnected.mpr sc
      let e := (MulEquiv.ofBijective _ h.bijective_incl).symm
      let f := MulEquiv.refl (FundamentalGroup U ⟨p, h.mem_left⟩)
      exact (torsionFreeFundamentalGroupSpace_iff_of_mulEquiv e).trans
        ((torsionFreeFundamentalGroupSpace_iff_of_mulEquiv f).symm.trans
          (hu.torsionFreeFundamentalGroup.trans (by simp [combine, sc])))
    exact iff_of_false (fun ht ↦ Bool.false_ne_true ((grp.resolve_left sc).symm.trans
      (hv.torsionFreeFundamentalGroup.mp (h.symm.torsionFree_left ht)))) (by simp [combine, sc])
  · apply iff_of_false _ Bool.false_ne_true
    intro ht
    apply nth
    exact acyclic_torsionFreeHomology
  · simpa only [combine, Bool.and_eq_true] using nh

variable [PartialOrder T] [Topology.IsUpperSet T]

omit [PathConnectedSpace T] in
private theorem cross (h : IsOpenWedge U V p) (x : T) (hx : x ∈ U) (y : T) (hy : y ∈ V)
    (hxy : x ≤ y) : x ≤ p ∧ p ≤ y := by
  have hU := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp h.isOpen_left
  have := h.eq_of_mem_of_mem (hU hxy hx) hy
  exact this ▸ And.intro hxy le_rfl

omit [PathConnectedSpace T] [PathConnectedSpace X] [PathConnectedSpace Y] in
theorem fixed_iff (h : IsOpenWedge U V p) (a : U ≃ₜ X) (b : V ≃ₜ Y) :
    FixedPointProperty T ↔ FixedPointProperty X ∧ FixedPointProperty Y := by
  have hall (x : T) : x ∈ U ∪ V := h.union_eq.symm ▸ mem_univ x
  rw [fixedPointProperty_wedge_iff h.mem_left h.mem_right hall (cross h) (cross h.symm),
    ← fixedPointProperty_iff, ← fixedPointProperty_iff,
    Homeomorph.fixedPointProperty_iff a, Homeomorph.fixedPointProperty_iff b]

omit [PathConnectedSpace T] [PathConnectedSpace X] [PathConnectedSpace Y] in
theorem fixed (h : IsOpenWedge U V p) (a : U ≃ₜ X) (b : V ≃ₜ Y)
    (hx : FixedPointProperty X) (hy : FixedPointProperty Y) : FixedPointProperty T := by
  exact (fixed_iff h a b).mpr ⟨hx, hy⟩

assert_standard_axioms fixed
assert_standard_axioms agrees

end TopologyByExample.FinitePoset.FixedWedge

end

end _Consolidated_001

-- Source: TopologyByExample.Wip.FiniteT0FastFixedRows
section _Consolidated_002

/-!
# Fixed-point witnesses by marking a wedge

After forming the wedge, mark its points to break every symmetry.
This avoids any enumeration of self-maps or automorphisms of the wedge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.FixedWedge

open FiniteT0 UpperBound PerfectWedge CWComplexes

/-- The connected profile with the indicated symmetry coordinates. -/
@[expose] def markedProfile (v : HomotopyValues) (eu rig ab semi fp hf : Bool) :
    Slices.Row 32 :=
  ![false, false, false, false, false, false, rig, ab, false, false, semi, false,
    false, true, false, false, false, false, false, fp, hf, false,
    v.simplyConnected, v.aspherical, v.abelianFundamentalGroup, v.finiteFundamentalGroup,
    v.torsionFreeFundamentalGroup, v.acyclic, v.rationallyAcyclic, v.torsionFreeHomology,
    v.trivialFirstHomology, eu]

/-- Mark all points with distinct labels and make the result semiregular. -/
@[expose] def breakSymmetry (p : Model) : Model := Rigidify.semi p (Equiv.refl _)

open scoped Classical in
theorem raw_agrees (p : Model) [PathConnectedSpace p.carrier]
    (hd : ¬ DimAtMostOneSpace p.carrier)
    {fp : Bool} (hf : FixedPointProperty p.carrier ↔ fp = true)
    {v : HomotopyValues} (hh : v.Agrees p.carrier)
    (ns : v.simplyConnected = false) {eu : Bool}
    (he : EulerCharacteristicZeroSpace p.carrier ↔ eu = true)
    : ∀ i, (coordinate i).holds p.carrier ↔
      markedProfile v eu (decide (RigidSpace p.carrier))
        (decide (AbelianHomeomorphismGroup p.carrier))
        (decide (SemiregularSpace p.carrier)) fp
        (decide (HomeomorphismFixedPointProperty p.carrier)) i = true := by
  let P := p.carrier
  classical
  have := t0Space_of_isUpperSet (α := P)
  have nh : ¬ AdmitsHSpaceStructure P := by
    intro h
    have := contractibleSpace_of_admitsHSpaceStructure' h
    exact Bool.false_ne_true (ns.symm.trans (hh.simplyConnected.mp inferInstance))
  have n8 : ¬ NormalSpace P := fun _ ↦ nh admitsHSpaceStructure_of_normalSpace
  have n11 : ¬ ExtremallyDisconnected P := fun _ ↦
    nh admitsHSpaceStructure_of_extremallyDisconnected
  let rig := decide (RigidSpace P)
  let ab := decide (AbelianHomeomorphismGroup P)
  let semi := decide (SemiregularSpace P)
  let homeo := decide (HomeomorphismFixedPointProperty P)
  have hp : ∀ i, (coordinate i).holds P ↔ markedProfile v eu rig ab semi fp homeo i = true := by
    intro i
    obtain ⟨n0, n1, n2, n3, n4, n5, n9, n14, n15, n16, n17, n18⟩ := FastCap.negative n8 n11
    fin_cases i
    exacts [iff_of_false n0 Bool.false_ne_true, iff_of_false n1 Bool.false_ne_true,
      iff_of_false n2 Bool.false_ne_true, iff_of_false n3 Bool.false_ne_true,
      iff_of_false n4 Bool.false_ne_true, iff_of_false n5 Bool.false_ne_true,
      decide_eq_true_iff.symm, decide_eq_true_iff.symm, iff_of_false n8 Bool.false_ne_true,
      iff_of_false n9 Bool.false_ne_true, decide_eq_true_iff.symm,
      iff_of_false n11 Bool.false_ne_true,
      iff_of_false hd Bool.false_ne_true, iff_of_true (inferInstanceAs (PreconnectedSpace P)) rfl,
      iff_of_false n14 Bool.false_ne_true, iff_of_false n15 Bool.false_ne_true,
      iff_of_false n16 Bool.false_ne_true, iff_of_false n17 Bool.false_ne_true,
      iff_of_false n18 Bool.false_ne_true, hf,
      decide_eq_true_iff.symm, iff_of_false nh Bool.false_ne_true,
      hh.simplyConnected, hh.aspherical, hh.abelianFundamentalGroup, hh.finiteFundamentalGroup,
      hh.torsionFreeFundamentalGroup, hh.acyclic, hh.rationallyAcyclic, hh.torsionFreeHomology,
      hh.trivialFirstHomology, he]
  exact hp

/-- Place a path under the order before making it semiregular. -/
@[expose] def fenced (p : Model) {n : ℕ} (w : Fence.Walk p.carrier n) : Model :=
  let q := Fence.model p w
  q.decorate {x | ¬ IsMax x} (fun x ↦ @instDecidableNot _ (q.maxDec x))

theorem fenced_agrees (p : Model) [PathConnectedSpace p.carrier]
    (hd : ¬ DimAtMostOneSpace p.carrier)
    {fp : Bool} (hf : FixedPointProperty p.carrier ↔ fp = true)
    {v : HomotopyValues} (hh : v.Agrees p.carrier)
    (ns : v.simplyConnected = false) {eu : Bool}
    (he : EulerCharacteristicZeroSpace p.carrier ↔ eu = true)
    {n : ℕ} (w : Fence.Walk p.carrier n) :
    ∀ i, (coordinate i).holds (fenced p w).carrier ↔
      markedProfile v eu true true true fp true i = true := by
  have h := raw_agrees p hd hf hh ns he
  have r := Fence.agrees w h rfl rfl rfl rfl
  intro i
  refine (r i).trans ?_
  fin_cases i <;> rfl

theorem prepared_agrees (p : Model) [PathConnectedSpace p.carrier]
    (hd : ¬ DimAtMostOneSpace p.carrier)
    {fp : Bool} (hf : FixedPointProperty p.carrier ↔ fp = true)
    {v : HomotopyValues} (hh : v.Agrees p.carrier)
    (ns : v.simplyConnected = false) {eu : Bool}
    (he : EulerCharacteristicZeroSpace p.carrier ↔ eu = true)
    (direct : Bool) (ok : direct = true → RigidSpace p.carrier ∧ SemiregularSpace p.carrier) :
    ∀ i, (coordinate i).holds (if direct then p else breakSymmetry p).carrier ↔
      markedProfile v eu true true true fp true i = true := by
  let P := p.carrier
  classical
  have := t0Space_of_isUpperSet (α := P)
  let rig := decide (RigidSpace P)
  let ab := decide (AbelianHomeomorphismGroup P)
  let semi := decide (SemiregularSpace P)
  let homeo := decide (HomeomorphismFixedPointProperty P)
  have hp : ∀ i, (coordinate i).holds P ↔ markedProfile v eu rig ab semi fp homeo i = true :=
    raw_agrees p hd hf hh ns he
  cases direct
  case true =>
    obtain ⟨hr, hs⟩ := ok rfl
    change RigidSpace P at hr
    change SemiregularSpace P at hs
    have ha : AbelianHomeomorphismGroup P := HomeoGroups.rigid_abelianHomeomorphismGroup
    have hfpp : HomeomorphismFixedPointProperty P := HomeoGroups.rigid_nonempty_hfpp
    change ∀ i, (coordinate i).holds P ↔ markedProfile v eu true true true fp true i = true
    simpa only [rig, ab, semi, homeo, decide_eq_true hr, decide_eq_true ha, decide_eq_true hs,
      decide_eq_true hfpp] using hp
  change ∀ i, (coordinate i).holds (breakSymmetry p).carrier ↔
    markedProfile v eu true true true fp true i = true
  have eq : FastCap.decoratedRow (markedProfile v eu rig ab semi fp homeo) true true true true =
      markedProfile v eu true true true fp true := by
    funext i
    fin_cases i <;> rfl
  rw [← eq]
  exact Rigidify.semi_agrees p hp rfl rfl rfl (Equiv.refl _)
    (fun _ _ ↦ Iff.rfl) (fun _ ↦ rfl) (fun _ ↦ iff_of_true rfl rfl)

theorem marked_agrees (p : Model) [PathConnectedSpace p.carrier]
    (hd : ¬ DimAtMostOneSpace p.carrier)
    {fp : Bool} (hf : FixedPointProperty p.carrier ↔ fp = true)
    {v : HomotopyValues} (hh : v.Agrees p.carrier)
    (ns : v.simplyConnected = false) {eu : Bool}
    (he : EulerCharacteristicZeroSpace p.carrier ↔ eu = true) :
    ∀ i, (coordinate i).holds (breakSymmetry p).carrier ↔
      markedProfile v eu true true true fp true i = true := by
  exact prepared_agrees p hd hf hh ns he false (by simp)

theorem marked_mem {P : Type} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]
    [Finite P] [PathConnectedSpace P] (hd : ¬ DimAtMostOneSpace P)
    {fp : Bool} (hf : FixedPointProperty P ↔ fp = true) {v : HomotopyValues} (hh : v.Agrees P)
    (ns : v.simplyConnected = false) {eu : Bool}
    (he : EulerCharacteristicZeroSpace P ↔ eu = true) :
    markedProfile v eu true true true fp true ∈ realisedRows := by
  let p := SphereProduct.listed P
  have : PathConnectedSpace p.carrier := inferInstanceAs (PathConnectedSpace P)
  exact ⟨(breakSymmetry p).carrier, inferInstance, inferInstance, inferInstance,
    marked_agrees p hd hf hh ns he⟩

/-- Specialisation to spaces with the fixed-point property. -/
@[expose] def profile (v : HomotopyValues) (eu rig ab semi : Bool) : Slices.Row 32 :=
  markedProfile v eu rig ab semi true true

theorem fixed_mem {P : Type} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]
    [Finite P] [PathConnectedSpace P] (hd : ¬ DimAtMostOneSpace P)
    (hf : FixedPointProperty P) {v : HomotopyValues} (hh : v.Agrees P)
    (ns : v.simplyConnected = false) {eu : Bool}
    (he : EulerCharacteristicZeroSpace P ↔ eu = true) :
    profile v eu true true true ∈ realisedRows := by
  exact marked_mem hd (iff_of_true hf rfl) hh ns he

theorem connected {c : Code} {w : ℕ} (h : c.RealisesWord32 w)
    (hc : w.testBit 13 = true) (hf : w.testBit 19 = true) : PathConnectedSpace c.Space := by
  have : PreconnectedSpace c.Space := (h 13).mpr hc
  have : PathPreconnectedSpace c.Space :=
    FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr inferInstance
  obtain ⟨x, _⟩ := fixedPointProperty_iff.mp ((h 19).mpr hf) id monotone_id
  have : Nonempty c.Space := ⟨x⟩
  exact PathPreconnectedSpace.pathConnectedSpace

/-- Join two spaces at the first maximum of each, then mark the result. -/
@[expose] def build (a b : Model) [Nonempty a.carrier] [Nonempty b.carrier] : Model :=
  breakSymmetry (joined a b (firstMax a).val (firstMax b).val)

/-- Explicit fixed-point wedge of two codes. -/
@[expose] def certified {a b : Code} {u v w : ℕ} (ha : a.RealisesWord32 u) (hb : b.RealisesWord32 v)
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
  have : Nonempty l.carrier := inferInstanceAs (Nonempty a.Space)
  have : Nonempty r.carrier := inferInstanceAs (Nonempty b.Space)
  refine ⟨build l r, ?_⟩
  unfold Model.Realises
  rw [← funext hw]
  let x : a.Space := (firstMax l).val
  let y : b.Space := (firstMax r).val
  have hx : IsMax x := (firstMax l).property
  have hy : IsMax y := (firstMax r).property
  obtain ⟨ht, wide, U, V, p, h, ⟨f⟩, ⟨g⟩⟩ :=
    axes_data hx hy (fun d ↦ Bool.false_ne_true (hd.symm.trans ((ha 12).mp d)))
  have := t0Space_of_isUpperSet (α := axes x y)
  have : PathConnectedSpace (joined l r x y).carrier := ht
  exact marked_agrees (joined l r x y) wide
    (iff_of_true (fixed h f g ((ha 19).mpr fa) ((hb 19).mpr fb)) rfl)
    (agrees h f g ha.data.agrees hb.data.agrees na nf ns nt grp) rfl (by
      change EulerCharacteristicZeroSpace (axes x y) ↔ _
      rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, euler h f g,
        Code.eulerNumber_space, Code.eulerNumber_space, decide_eq_true_iff])

theorem wedge_word {a b : Code} {u v w : ℕ} (ha : a.RealisesWord32 u) (hb : b.RealisesWord32 v)
    (hc : u.testBit 13 = true ∧ v.testBit 13 = true ∧ u.testBit 19 = true ∧
      v.testBit 19 = true ∧ u.testBit 12 = false ∧ u.testBit 24 = false ∧
      u.testBit 25 = false ∧ v.testBit 23 = false ∧ v.testBit 29 = false ∧
      (v.testBit 22 = true ∨ v.testBit 26 = false))
    (hw : ∀ i : Fin 32, profile (combine ha.data.values hb.data.values)
      (decide (a.euler + b.euler - 1 = 0)) true true true i = wordRow32 w i) :
    wordRow32 w ∈ realisedRows := by
  exact (certified ha hb hc hw).mem

assert_standard_axioms wedge_word

end TopologyByExample.FinitePoset.FixedWedge

end

end _Consolidated_002

-- Source: TopologyByExample.Wip.FiniteT0FastFixedAbelianCodes
section _Consolidated_003

/-!
# Two fixed-point models with infinite abelian fundamental group and torsion

In both edge presentations the remaining generators a and b commute
and satisfy ab³ab = 1. Replacing a by bab exhibits the group as ℤ × ℤ/2.
The search certificates rule out fixed-point-free monotone endomorphisms.

Generated by `tools/gen_finite_t0_fixed_abelian.py`. Regenerate this file with that script.

The generator was written by Codex (OpenAI's AI model) using certificate generators by
Claude (Anthropic's AI model), both working under the direction of David R. MacIver,
who reviews this work and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Pi1Cert.Examples

open TopologyByExample.GroupCert TopologyByExample.GroupCert.Examples MapSearch

set_option linter.longDeclaration false

/-- The space: fixed-point model. -/
def fixedAbelian0Code : Code :=
  ⟨[
    1, 2, 4, 8, 16, 35, 73, 137, 262, 524, 1036, 2068, 4116, 8210, 16402, 32792, 65560, 131079,
    274710, 559644, 1117212, 2248727, 4235387, 8437947, 16859934, 33759327, 67322015, 134390815],
      by decide +kernel⟩

/-- A BFS spanning tree of the comparability graph of `fixedAbelian0Code`. -/
def fixedAbelian0Tree : TreeData :=
  ⟨0,
  [
    0, 5, 17, 6, 21, 0, 0, 0, 1, 3, 27, 2, 21, 22, 21, 22, 25, 0, 1, 3, 3, 0, 0, 0, 1, 0, 0, 0],
  [
    0, 2, 2, 2, 2, 1, 1, 1, 3, 3, 2, 3, 2, 2, 2, 2, 2, 1, 3, 3, 3, 1, 1, 1, 3, 1, 1, 1]⟩

theorem fixedAbelian0Tree_check : fixedAbelian0Tree.check fixedAbelian0Code = true := by
    decide +kernel

/-- The strictly comparable pairs of `fixedAbelian0Code`. -/
def fixedAbelian0Pairs : List (ℕ × ℕ) :=
  [
    (0, 5), (1, 5), (0, 6), (3, 6), (0, 7), (3, 7), (1, 8), (2, 8), (2, 9), (3, 9), (2, 10),
    (3, 10), (2, 11), (4, 11), (2, 12), (4, 12), (1, 13), (4, 13), (1, 14), (4, 14), (3, 15),
    (4, 15), (3, 16), (4, 16), (0, 17), (1, 17), (2, 17), (1, 18), (2, 18), (4, 18), (8, 18),
    (12, 18), (13, 18), (2, 19), (3, 19), (4, 19), (9, 19), (11, 19), (15, 19), (2, 20), (3, 20),
    (4, 20), (10, 20), (11, 20), (16, 20), (0, 21), (1, 21), (2, 21), (4, 21), (12, 21), (14, 21),
    (17, 21), (0, 22), (1, 22), (3, 22), (4, 22), (5, 22), (6, 22), (13, 22), (15, 22), (0, 23),
    (1, 23), (3, 23), (4, 23), (5, 23), (7, 23), (14, 23), (15, 23), (1, 24), (2, 24), (3, 24),
    (4, 24), (8, 24), (9, 24), (14, 24), (16, 24), (0, 25), (1, 25), (2, 25), (3, 25), (4, 25),
    (6, 25), (13, 25), (16, 25), (17, 25), (0, 26), (1, 26), (2, 26), (3, 26), (4, 26), (7, 26),
    (14, 26), (16, 26), (17, 26), (0, 27), (1, 27), (2, 27), (3, 27), (4, 27), (10, 27), (13, 27),
    (15, 27), (17, 27)]

theorem fixedAbelian0Pairs_eq : edgeList fixedAbelian0Code = fixedAbelian0Pairs := by decide +kernel

/-- The generator indices of `fixedAbelian0Pairs`, packed. -/
def fixedAbelian0Index : IdxTable :=
  ⟨7, ofChunks [
      2260595906707456, 864691128455135232, 15376978496612466688, 6917529577396895755,
      14411523789747650560, 6515661570712797292, 191, 3783427079, 16664726002503788301,
      11583258241596918805, 7097673012738803712, 8964359533619314689, 50018, 3047961619175833600,
      5151798576663707671, 808552, 0, 580401401977372672, 0, 0, 64176294690029568, 10368, 0,
      2305843009213693952, 23592968, 0, 32212254720, 18432, 0, 79164837199872, 299008, 0,
      189151184349560832, 13606456393728, 0, 3119305691907489792, 0, 0, 2181431069507584, 392, 0,
      36028797018963968, 56297812841627648, 0, 0, 6403875762442240, 0, 0, 14555634031879258188, 0,
      0, 1669088337778098176, 0, 0, 8547832093177020416, 205]⟩

theorem fixedAbelian0Index_check : fixedAbelian0Index.checkFrom fixedAbelian0Code.n 0
    fixedAbelian0Pairs = true := by
  decide +kernel

/-- The edge-path presentation of `fixedAbelian0Code`. -/
def fixedAbelian0Edge : Pres :=
  ⟨103, [
    [0, 112, 105], [0, 128, 121], [2, 112, 107], [2, 128, 123], [4, 114, 105], [4, 162, 153],
    [6, 114, 109], [6, 162, 159], [8, 130, 121], [8, 180, 171], [10, 130, 125], [10, 180, 177],
    [12, 60, 55], [12, 144, 137], [14, 60, 57], [14, 144, 139], [16, 72, 67], [16, 146, 139],
    [18, 72, 69], [18, 146, 141], [20, 84, 79], [20, 198, 193], [22, 84, 81], [22, 198, 195],
    [24, 74, 67], [24, 86, 79], [26, 74, 71], [26, 86, 83], [28, 62, 57], [28, 98, 95],
    [30, 62, 59], [30, 98, 97], [32, 64, 55], [32, 116, 107], [32, 164, 155], [32, 200, 191],
    [34, 64, 59], [34, 116, 111], [34, 164, 161], [34, 200, 197], [36, 100, 93], [36, 132, 123],
    [36, 148, 137], [36, 182, 173], [38, 100, 97], [38, 132, 127], [38, 148, 143], [38, 182, 179],
    [40, 76, 69], [40, 118, 109], [40, 134, 125], [40, 202, 195], [42, 76, 71], [42, 118, 111],
    [42, 134, 127], [42, 202, 197], [44, 88, 81], [44, 150, 141], [44, 166, 159], [44, 184, 177],
    [46, 88, 83], [46, 150, 143], [46, 166, 161], [46, 184, 179], [48, 102, 91], [48, 168, 153],
    [48, 186, 171], [48, 204, 189], [50, 102, 93], [50, 168, 155], [50, 186, 173], [50, 204, 191],
    [52, 102, 95], [52, 168, 157], [52, 186, 175], [52, 204, 193], [2], [52], [6], [96], [0], [4],
    [8], [12], [18], [198], [24], [98], [116], [100], [118], [166], [48], [54], [68], [80], [90],
    [104], [120], [136], [152], [170], [188]]⟩

theorem fixedAbelian0Edge_eq : edgePres fixedAbelian0Code fixedAbelian0Tree = fixedAbelian0Edge :=
    by
  rw [edgePres_eq_edgePresT fixedAbelian0Pairs_eq fixedAbelian0Index_check fixedAbelian0Tree_check]
  exact Pres.eq_of_gens_rels (by decide +kernel) (by decide +kernel)

set_option linter.longDeclaration false in
/-- A derivation over `fixedAbelian0Edge`. -/
def fixedAbelian0Deriv : Derivation :=
  ⟨[
    [
      [0, 112, 105], [0, 128, 121], [2, 112, 107], [2, 128, 123], [4, 114, 105], [4, 162, 153],
      [6, 114, 109], [6, 162, 159], [8, 130, 121], [8, 180, 171], [10, 130, 125], [10, 180, 177],
      [12, 60, 55], [12, 144, 137], [14, 60, 57], [14, 144, 139]],
    [
      [16, 72, 67], [16, 146, 139], [18, 72, 69], [18, 146, 141], [20, 84, 79], [20, 198, 193],
      [22, 84, 81], [22, 198, 195], [24, 74, 67], [24, 86, 79], [26, 74, 71], [26, 86, 83],
      [28, 62, 57], [28, 98, 95], [30, 62, 59], [30, 98, 97]],
    [
      [32, 64, 55], [32, 116, 107], [32, 164, 155], [32, 200, 191], [34, 64, 59], [34, 116, 111],
      [34, 164, 161], [34, 200, 197], [36, 100, 93], [36, 132, 123], [36, 148, 137],
      [36, 182, 173], [38, 100, 97], [38, 132, 127], [38, 148, 143], [38, 182, 179]],
    [
      [40, 76, 69], [40, 118, 109], [40, 134, 125], [40, 202, 195], [42, 76, 71], [42, 118, 111],
      [42, 134, 127], [42, 202, 197], [44, 88, 81], [44, 150, 141], [44, 166, 159], [44, 184, 177],
      [46, 88, 83], [46, 150, 143], [46, 166, 161], [46, 184, 179]],
    [
      [48, 102, 91], [48, 168, 153], [48, 186, 171], [48, 204, 189], [50, 102, 93], [50, 168, 155],
      [50, 186, 173], [50, 204, 191], [52, 102, 95], [52, 168, 157], [52, 186, 175],
      [52, 204, 193], [2], [52], [6], [96]],
    [
      [0], [4], [8], [12], [18], [198], [24], [98], [116], [100], [118], [166], [48], [54], [68],
      [80]],
    [
      [90], [104], [120], [136], [152], [170], [188], [112, 107], [128, 123], [102, 95],
      [168, 157], [186, 175], [204, 193], [114, 109], [162, 159], [30, 98]],
    [
      [38, 100], [112, 105], [128, 121], [114, 105], [162, 153], [130, 121], [180, 171], [60, 55],
      [144, 137], [72, 69], [146, 141], [20, 193], [22, 195], [74, 67], [86, 79], [28, 95]],
    [
      [30], [62, 59], [32, 107], [34, 111], [36, 93], [38], [132, 127], [148, 143], [182, 179],
      [40, 109], [42, 111], [44, 159], [46, 161], [102, 91], [168, 153], [186, 171]],
    [
      [204, 189], [60], [32, 64], [14, 57], [72], [40, 76], [16, 67], [22, 84], [44, 88], [102],
      [50, 93], [95], [94], [28], [62, 57], [112]],
    [
      [114], [107], [106], [32], [109], [108], [40], [64], [164, 155], [200, 191], [34, 59], [76],
      [134, 125], [202, 195], [42, 71], [128]],
    [
      [130], [123], [122], [36, 132], [10, 125], [144], [36, 148], [14, 139], [162], [168], [159],
      [158], [44], [88], [150, 141], [184, 177]],
    [
      [46, 83], [50, 155], [157], [156], [180], [186], [10, 177], [50, 173], [175], [174], [204],
      [50, 191], [193], [192], [20], [84, 79]],
    [
      [124, 11], [134, 11], [176, 11], [184, 11], [56, 15], [62, 15], [138, 15], [16, 146, 15],
      [66, 17], [74, 17], [16, 140, 15], [22, 78], [78, 22], [86, 22], [194, 23], [202, 23]],
    [
      [26, 16, 71], [14, 59], [58, 15], [34, 15], [34, 154, 161], [34, 190, 197], [14, 111],
      [14, 154, 161], [14, 190, 197], [110, 15], [42, 15], [92, 37], [50, 37], [132, 36],
      [37, 127], [148, 36]],
    [
      [37, 143], [126, 36], [142, 36], [46, 150, 36], [36, 178, 173], [42, 22, 197], [70, 43],
      [26, 16, 43], [26, 16, 15], [14, 22, 197], [46, 140, 36], [46, 10, 179], [82, 47], [160, 47],
      [14, 154, 47], [36, 155]],
    [
      [36, 173], [36, 191], [154, 37], [14, 36, 47], [172, 37], [178], [46, 10], [14, 36, 10],
      [11, 140, 36], [190, 37], [14, 36, 197], [140, 15, 16], [11, 17, 14, 36], [36, 10, 14],
      [11, 197], [11, 17, 11]],
    [
      [196, 10], [14, 22, 10], [22, 10, 14], [16, 10, 10], [26, 11, 11, 15], [140, 15, 11, 11],
      [190, 10, 14], [172, 10, 14], [154, 10, 14], [50, 10, 14], [160, 10], [82, 10],
      [150, 15, 11, 11], [70, 15], [202, 10, 14], [182]],
    [
      [142, 15, 11], [126, 15, 11], [148, 15, 11], [132, 15, 11], [92, 10, 14], [200, 10, 14],
      [164, 10, 14], [86, 15, 11], [74, 10, 10], [194, 10, 14], [78, 15, 11], [84, 15, 11],
      [146, 15, 11, 11], [66, 10, 10]]],
  [
    [⟨[], 76, true⟩, ⟨[], 2, false⟩], [⟨[], 76, true⟩, ⟨[], 3, false⟩],
    [⟨[], 77, true⟩, ⟨[], 72, false⟩], [⟨[], 77, true⟩, ⟨[], 73, false⟩],
    [⟨[], 77, true⟩, ⟨[], 74, false⟩], [⟨[], 77, true⟩, ⟨[], 75, false⟩],
    [⟨[], 78, true⟩, ⟨[], 6, false⟩], [⟨[], 78, true⟩, ⟨[], 7, false⟩],
    [⟨[30, 98, 97], 79, false⟩, ⟨[], 31, false⟩], [⟨[38, 100, 97], 79, false⟩, ⟨[], 44, false⟩],
    [⟨[], 80, true⟩, ⟨[], 0, false⟩], [⟨[], 80, true⟩, ⟨[], 1, false⟩],
    [⟨[], 81, true⟩, ⟨[], 4, false⟩], [⟨[], 81, true⟩, ⟨[], 5, false⟩],
    [⟨[], 82, true⟩, ⟨[], 8, false⟩], [⟨[], 82, true⟩, ⟨[], 9, false⟩],
    [⟨[], 83, true⟩, ⟨[], 12, false⟩], [⟨[], 83, true⟩, ⟨[], 13, false⟩],
    [⟨[], 84, true⟩, ⟨[], 18, false⟩], [⟨[], 84, true⟩, ⟨[], 19, false⟩],
    [⟨[20], 85, true⟩, ⟨[], 21, false⟩], [⟨[22], 85, true⟩, ⟨[], 23, false⟩],
    [⟨[], 86, true⟩, ⟨[], 24, false⟩], [⟨[], 86, true⟩, ⟨[], 25, false⟩],
    [⟨[28], 87, true⟩, ⟨[], 29, false⟩], [⟨[30], 87, true⟩, ⟨[], 111, false⟩],
    [⟨[], 128, true⟩, ⟨[], 30, false⟩], [⟨[32], 88, true⟩, ⟨[], 33, false⟩],
    [⟨[34], 88, true⟩, ⟨[], 37, false⟩], [⟨[36], 89, true⟩, ⟨[], 40, false⟩],
    [⟨[38], 89, true⟩, ⟨[], 112, false⟩], [⟨[], 133, true⟩, ⟨[], 45, false⟩],
    [⟨[], 133, true⟩, ⟨[], 46, false⟩], [⟨[], 133, true⟩, ⟨[], 47, false⟩],
    [⟨[40], 90, true⟩, ⟨[], 49, false⟩], [⟨[42], 90, true⟩, ⟨[], 53, false⟩],
    [⟨[44], 91, true⟩, ⟨[], 58, false⟩], [⟨[46], 91, true⟩, ⟨[], 62, false⟩],
    [⟨[], 92, true⟩, ⟨[], 64, false⟩], [⟨[], 92, true⟩, ⟨[], 65, false⟩],
    [⟨[], 92, true⟩, ⟨[], 66, false⟩], [⟨[], 92, true⟩, ⟨[], 67, false⟩],
    [⟨[60, 55], 93, false⟩, ⟨[], 119, false⟩], [⟨[32, 64, 55], 93, false⟩, ⟨[], 32, false⟩],
    [⟨[14], 145, true⟩, ⟨[], 14, false⟩], [⟨[72, 69], 94, false⟩, ⟨[], 121, false⟩],
    [⟨[40, 76, 69], 94, false⟩, ⟨[], 48, false⟩], [⟨[16], 148, true⟩, ⟨[], 16, false⟩],
    [⟨[22, 84, 81], 95, false⟩, ⟨[], 22, false⟩], [⟨[44, 88, 81], 95, false⟩, ⟨[], 56, false⟩],
    [⟨[102, 91], 96, false⟩, ⟨[], 141, false⟩], [⟨[50], 153, true⟩, ⟨[], 68, false⟩],
    [⟨[], 153, true⟩, ⟨[], 105, false⟩], [⟨[], 155, true⟩],
    [⟨[28, 95], 156, false⟩, ⟨[], 127, false⟩], [⟨[], 157, true⟩, ⟨[], 28, false⟩],
    [⟨[112, 105], 97, false⟩, ⟨[], 113, false⟩], [⟨[114, 105], 97, false⟩, ⟨[], 115, false⟩],
    [⟨[], 159, true⟩, ⟨[], 103, false⟩], [⟨[], 161, true⟩],
    [⟨[32, 107], 162, false⟩, ⟨[], 130, false⟩], [⟨[], 160, true⟩, ⟨[], 109, false⟩],
    [⟨[], 164, true⟩], [⟨[40, 109], 165, false⟩, ⟨[], 137, false⟩],
    [⟨[], 163, true⟩, ⟨[], 146, false⟩], [⟨[], 163, true⟩, ⟨[], 34, false⟩],
    [⟨[], 163, true⟩, ⟨[], 35, false⟩], [⟨[34], 167, true⟩, ⟨[], 36, false⟩],
    [⟨[], 166, true⟩, ⟨[], 149, false⟩], [⟨[], 166, true⟩, ⟨[], 50, false⟩],
    [⟨[], 166, true⟩, ⟨[], 51, false⟩], [⟨[42], 171, true⟩, ⟨[], 52, false⟩],
    [⟨[128, 121], 98, false⟩, ⟨[], 114, false⟩], [⟨[130, 121], 98, false⟩, ⟨[], 117, false⟩],
    [⟨[], 175, true⟩, ⟨[], 104, false⟩], [⟨[], 177, true⟩],
    [⟨[36, 132, 123], 178, false⟩, ⟨[], 41, false⟩], [⟨[10], 176, true⟩, ⟨[], 10, false⟩],
    [⟨[144, 137], 99, false⟩, ⟨[], 120, false⟩], [⟨[36, 148, 137], 99, false⟩, ⟨[], 42, false⟩],
    [⟨[14], 181, true⟩, ⟨[], 15, false⟩], [⟨[162, 153], 100, false⟩, ⟨[], 116, false⟩],
    [⟨[168, 153], 100, false⟩, ⟨[], 142, false⟩], [⟨[], 184, true⟩, ⟨[], 110, false⟩],
    [⟨[], 186, true⟩], [⟨[44, 159], 187, false⟩, ⟨[], 139, false⟩],
    [⟨[], 188, true⟩, ⟨[], 152, false⟩], [⟨[], 188, true⟩, ⟨[], 57, false⟩],
    [⟨[], 188, true⟩, ⟨[], 59, false⟩], [⟨[46], 189, true⟩, ⟨[], 60, false⟩],
    [⟨[50], 185, true⟩, ⟨[], 69, false⟩], [⟨[], 185, true⟩, ⟨[], 106, false⟩], [⟨[], 194, true⟩],
    [⟨[180, 171], 101, false⟩, ⟨[], 118, false⟩], [⟨[186, 171], 101, false⟩, ⟨[], 143, false⟩],
    [⟨[10], 196, true⟩, ⟨[], 11, false⟩], [⟨[50], 197, true⟩, ⟨[], 70, false⟩],
    [⟨[], 197, true⟩, ⟨[], 107, false⟩], [⟨[], 200, true⟩],
    [⟨[204, 189], 102, false⟩, ⟨[], 144, false⟩], [⟨[50], 202, true⟩, ⟨[], 71, false⟩],
    [⟨[], 202, true⟩, ⟨[], 108, false⟩], [⟨[], 204, true⟩],
    [⟨[20, 193], 205, false⟩, ⟨[], 123, false⟩], [⟨[], 206, true⟩, ⟨[], 20, false⟩],
    [⟨[], 180, true⟩], [⟨[134, 125], 208, false⟩, ⟨[], 172, false⟩], [⟨[], 198, true⟩],
    [⟨[184, 177], 210, false⟩, ⟨[], 191, false⟩], [⟨[], 147, true⟩],
    [⟨[62, 57], 212, false⟩, ⟨[], 158, false⟩], [⟨[], 183, true⟩],
    [⟨[16, 146, 139], 214, false⟩, ⟨[], 17, false⟩], [⟨[], 150, true⟩],
    [⟨[74, 67], 216, false⟩, ⟨[], 125, false⟩], [⟨[16], 122, true⟩, ⟨[], 215, false⟩],
    [⟨[22], 207, true⟩, ⟨[], 151, false⟩], [⟨[23], 219, false⟩],
    [⟨[86, 79], 220, false⟩, ⟨[], 126, false⟩], [⟨[], 124, true⟩],
    [⟨[202, 195], 222, false⟩, ⟨[], 173, false⟩], [⟨[26], 217, true⟩, ⟨[], 26, false⟩],
    [⟨[], 213, true⟩, ⟨[], 129, false⟩], [⟨[], 225, true⟩],
    [⟨[34, 59], 226, false⟩, ⟨[], 170, false⟩], [⟨[34], 168, true⟩, ⟨[], 38, false⟩],
    [⟨[34], 169, true⟩, ⟨[], 39, false⟩], [⟨[], 227, true⟩, ⟨[], 131, false⟩],
    [⟨[], 227, true⟩, ⟨[], 228, false⟩], [⟨[], 227, true⟩, ⟨[], 229, false⟩], [⟨[], 230, true⟩],
    [⟨[42, 111], 233, false⟩, ⟨[], 138, false⟩], [⟨[], 132, true⟩],
    [⟨[50, 93], 235, false⟩, ⟨[], 154, false⟩], [⟨[37], 179, false⟩],
    [⟨[], 237, true⟩, ⟨[], 134, false⟩], [⟨[37], 182, false⟩], [⟨[], 239, true⟩, ⟨[], 135, false⟩],
    [⟨[], 238, true⟩], [⟨[], 240, true⟩], [⟨[46, 150, 143], 242, false⟩, ⟨[], 61, false⟩],
    [⟨[36], 136, true⟩, ⟨[], 43, false⟩], [⟨[42], 223, true⟩, ⟨[], 55, false⟩], [⟨[], 174, true⟩],
    [⟨[26, 16, 71], 246, false⟩, ⟨[], 224, false⟩], [⟨[26, 16, 43], 234, false⟩, ⟨[], 247, false⟩],
    [⟨[], 234, true⟩, ⟨[], 245, false⟩], [⟨[46], 190, true⟩, ⟨[], 243, false⟩],
    [⟨[46], 211, true⟩, ⟨[], 63, false⟩], [⟨[], 192, true⟩], [⟨[], 140, true⟩],
    [⟨[14, 154, 161], 253, false⟩, ⟨[], 231, false⟩], [⟨[], 236, true⟩, ⟨[], 193, false⟩],
    [⟨[], 236, true⟩, ⟨[], 199, false⟩], [⟨[], 236, true⟩, ⟨[], 203, false⟩], [⟨[], 255, true⟩],
    [⟨[14], 258, true⟩, ⟨[], 254, false⟩], [⟨[], 256, true⟩],
    [⟨[178, 173], 260, false⟩, ⟨[37], 244, false⟩],
    [⟨[46, 10, 179], 261, false⟩, ⟨[], 251, false⟩],
    [⟨[14, 36, 47], 262, false⟩, ⟨[], 259, false⟩], [⟨[], 262, true⟩, ⟨[], 250, false⟩],
    [⟨[], 257, true⟩], [⟨[14], 265, true⟩, ⟨[], 232, false⟩], [⟨[17], 218, false⟩],
    [⟨[11], 267, true⟩, ⟨[], 264, false⟩], [⟨[15], 263, false⟩],
    [⟨[14], 269, true⟩, ⟨[], 266, false⟩], [⟨[11, 17, 14], 269, true⟩, ⟨[], 268, false⟩],
    [⟨[], 270, true⟩], [⟨[14, 22, 197], 272, false⟩, ⟨[], 249, false⟩], [⟨[15], 273, false⟩],
    [⟨[11], 271, true⟩], [⟨[], 248, false⟩, ⟨[14, 17], 275, true⟩],
    [⟨[], 267, false⟩, ⟨[17], 275, true⟩], [⟨[], 265, false⟩, ⟨[], 269, false⟩],
    [⟨[], 260, false⟩, ⟨[], 269, false⟩], [⟨[], 258, false⟩, ⟨[], 269, false⟩],
    [⟨[], 236, false⟩, ⟨[], 269, false⟩], [⟨[], 253, false⟩, ⟨[], 262, false⟩],
    [⟨[], 252, false⟩, ⟨[], 262, false⟩], [⟨[], 190, false⟩, ⟨[], 277, false⟩],
    [⟨[], 246, false⟩, ⟨[], 234, false⟩], [⟨[], 223, false⟩, ⟨[], 274, false⟩],
    [⟨[], 136, false⟩, ⟨[], 261, false⟩], [⟨[], 242, false⟩, ⟨[37], 269, true⟩],
    [⟨[], 241, false⟩, ⟨[37], 269, true⟩], [⟨[], 239, false⟩, ⟨[37], 269, true⟩],
    [⟨[], 237, false⟩, ⟨[37], 269, true⟩], [⟨[], 235, false⟩, ⟨[], 269, false⟩],
    [⟨[], 169, false⟩, ⟨[], 278, false⟩], [⟨[], 168, false⟩, ⟨[], 280, false⟩],
    [⟨[], 221, false⟩, ⟨[23], 274, true⟩], [⟨[], 217, false⟩, ⟨[], 275, false⟩],
    [⟨[], 222, false⟩, ⟨[], 274, false⟩], [⟨[], 220, false⟩, ⟨[23], 274, true⟩],
    [⟨[], 207, false⟩, ⟨[], 298, false⟩], [⟨[], 122, false⟩, ⟨[], 277, false⟩],
    [⟨[], 216, false⟩, ⟨[], 275, false⟩]]⟩

theorem fixedAbelian0Deriv_check : fixedAbelian0Deriv.check fixedAbelian0Edge = true := by
    decide +kernel

theorem fixedAbelian0TargetDeriv_check : (Derivation.ofRels zTimesZ2).check zTimesZ2 = true := by
  decide +kernel

/-- A Tietze isomorphism from `fixedAbelian0Edge` to `zTimesZ2`. -/
def fixedAbelian0Tietze : Tietze :=
  ⟨[
    [], [], [], [], [], [0], [], [1, 2, 1], [1, 1], [], [], [0, 3], [], [1, 2, 0], [], [], [],
    [1, 2, 1], [0, 3], [], [], [1, 2, 1], [], [1], [], [0, 3], [], [], [1, 2, 1], [1, 2, 1], [],
    [1, 2, 1], [], [1, 1], [], [1, 2, 1], [], [1, 1], [], [2, 1], [], [1], [2, 1], [2, 1], [], [],
    [0, 3], [], [], [], [], [], [], [], [], [1, 2, 1], [], [], [], [], [], [], [0], [2, 1], [], [],
    [2, 1], [0], [], [1, 2, 1], [0, 2, 1], [2, 1], [], [0, 2, 1], [2, 1], [0, 2, 1], [], [0, 3],
    [], [], [1], [], [0, 3], [], [], [], [0, 3], [], [0], [], [], [], [0], [], [], [0, 3], [],
    [0, 3], [1], [], [0, 3], [0, 3], []],
  [
    [10], [10, 14, 10]],
  [
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [⟨[2, 1, 3], 0, true⟩, ⟨[], 1, false⟩], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [⟨[2, 1, 3], 0, true⟩], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [
    [⟨[10], 54, true⟩, ⟨[10], 234, false⟩, ⟨[10, 14], 209, false⟩, ⟨[10, 14, 10, 127], 289, true⟩],
    [⟨[], 54, true⟩, ⟨[], 234, false⟩, ⟨[14], 209, false⟩, ⟨[14, 10, 127], 289, true⟩, ⟨[14, 10,
      10, 10, 14, 83], 283, false⟩, ⟨[14, 10, 10], 295, true⟩, ⟨[], 276, true⟩, ⟨[], 27, false⟩]],
  [
    [⟨[], 80, true⟩], [⟨[], 76, true⟩], [⟨[], 81, true⟩], [⟨[], 78, true⟩], [⟨[], 82, true⟩], [],
    [⟨[], 83, true⟩], [], [⟨[], 275, true⟩], [⟨[], 84, true⟩], [⟨[], 206, true⟩],
    [⟨[], 274, true⟩], [⟨[], 86, true⟩], [⟨[], 276, true⟩], [⟨[], 157, true⟩], [⟨[], 128, true⟩],
    [⟨[], 163, true⟩], [⟨[], 227, true⟩], [⟨[], 269, true⟩], [⟨[], 133, true⟩], [⟨[], 166, true⟩],
    [⟨[], 234, true⟩], [⟨[], 188, true⟩], [⟨[], 262, true⟩], [⟨[], 92, true⟩], [⟨[], 281, true⟩],
    [⟨[], 77, true⟩], [⟨[], 93, true⟩], [⟨[], 212, true⟩], [⟨[], 226, true⟩], [⟨[], 145, true⟩],
    [⟨[], 213, true⟩], [⟨[], 167, true⟩], [⟨[], 301, true⟩], [⟨[], 94, true⟩], [⟨[], 285, true⟩],
    [⟨[], 148, true⟩], [⟨[], 296, true⟩], [⟨[], 171, true⟩], [⟨[], 298, true⟩], [⟨[], 95, true⟩],
    [⟨[], 283, true⟩], [⟨[], 299, true⟩], [⟨[], 295, true⟩], [⟨[], 189, true⟩], [⟨[], 96, true⟩],
    [⟨[], 292, true⟩], [⟨[], 156, true⟩], [⟨[], 79, true⟩], [⟨[], 87, true⟩], [⟨[], 89, true⟩],
    [⟨[], 153, true⟩], [⟨[], 97, true⟩], [⟨[], 162, true⟩], [⟨[], 165, true⟩], [⟨[], 233, true⟩],
    [⟨[], 159, true⟩], [⟨[], 160, true⟩], [⟨[], 88, true⟩], [⟨[], 90, true⟩], [⟨[], 98, true⟩],
    [⟨[], 178, true⟩], [⟨[], 208, true⟩], [⟨[], 289, true⟩], [⟨[], 175, true⟩], [⟨[], 176, true⟩],
    [⟨[], 291, true⟩], [⟨[], 209, true⟩], [⟨[], 99, true⟩], [⟨[], 214, true⟩], [⟨[], 277, true⟩],
    [⟨[], 288, true⟩], [⟨[], 181, true⟩], [⟨[], 300, true⟩], [⟨[], 290, true⟩], [⟨[], 284, true⟩],
    [⟨[], 100, true⟩], [⟨[], 280, true⟩], [⟨[], 195, true⟩], [⟨[], 187, true⟩], [⟨[], 282, true⟩],
    [⟨[], 184, true⟩], [⟨[], 294, true⟩], [⟨[], 91, true⟩], [⟨[], 185, true⟩], [⟨[], 101, true⟩],
    [⟨[], 279, true⟩], [⟨[], 201, true⟩], [⟨[], 210, true⟩], [⟨[], 261, true⟩], [⟨[], 196, true⟩],
    [⟨[], 287, true⟩], [⟨[], 211, true⟩], [⟨[], 197, true⟩], [⟨[], 102, true⟩], [⟨[], 278, true⟩],
    [⟨[], 205, true⟩], [⟨[], 297, true⟩], [⟨[], 272, true⟩], [⟨[], 85, true⟩], [⟨[], 293, true⟩],
    [⟨[], 286, true⟩], [⟨[], 202, true⟩]],
  [
    [], []]⟩

theorem fixedAbelian0Tietze_check :
    fixedAbelian0Tietze.check fixedAbelian0Edge zTimesZ2 fixedAbelian0Deriv (Derivation.ofRels
      zTimesZ2) = true := by
  decide +kernel

/-- The space of `fixedAbelian0Code` is path-connected. -/
theorem fixedAbelian0_pathConnectedSpace : PathConnectedSpace fixedAbelian0Code.Space :=
  pathConnectedSpace fixedAbelian0Tree fixedAbelian0Tree_check

/-- The fundamental group of `fixedAbelian0Code` is presented by `zTimesZ2`. -/
noncomputable def fixedAbelian0Pi1 :
    FundamentalGroup fixedAbelian0Code.Space (fixedAbelian0Tree.rootPoint fixedAbelian0Tree_check)
      ≃* zTimesZ2.Group :=
  (fundamentalGroupMulEquiv fixedAbelian0Tree fixedAbelian0Tree_check).trans <|
    (Pres.congrMulEquiv fixedAbelian0Edge_eq).trans <|
      Tietze.mulEquiv fixedAbelian0Deriv_check fixedAbelian0TargetDeriv_check
        fixedAbelian0Tietze_check

/-- The four fundamental-group coordinates of `fixedAbelian0Code`. -/
theorem fixedAbelian0_pi1Values : (⟨false, true, false,
    false⟩ : Pi1Values).Agrees fixedAbelian0Code.Space :=
  haveI := fixedAbelian0_pathConnectedSpace
  Pi1Values.agrees_of_mulEquiv fixedAbelian0Pi1 _
    (iff_of_false (not_subsingleton_of_infinite zTimesZ2_infinite) Bool.false_ne_true)
    (iff_of_true (zTimesZ2_mul_comm) rfl)
    (iff_of_false (not_finite_of_infinite zTimesZ2_infinite) Bool.false_ne_true)
    (iff_of_false (zTimesZ2_not_torsionFree) Bool.false_ne_true)

/-- The search problem `fixedAbelian0CodeProblem`. -/
def fixedAbelian0CodeProblem : Problem where
  n := 28
  downs := ofLimbs [903902677208224677215147617194854131129767232142031445819393,
      112988023219815692090621111083323036678372680636773489967112,
      9024966551788646322489820878719616245852861679455940116544,
      12275774783204398894336425557820611815607248708446126629]
  ups := ofLimbs [14123502867400923390710634701711484350010341756274179440865,
      4027589843544044636056953821479529674824833513175078404104,
      1532495543720384249087196687874826522316479832518926400,
      12259964349763073992697430258480519574901951546662060544]
  edges := [(0, 5), (1, 5), (0, 6), (3, 6), (0, 7), (3, 7), (1, 8), (2, 8), (2, 9), (3, 9), (2,
      10), (3, 10), (2, 11), (4, 11), (2, 12), (4, 12), (1, 13), (4, 13), (1, 14), (4, 14), (3,
      15), (4, 15), (3, 16), (4, 16), (0, 17), (1, 17), (2, 17), (8, 18), (12, 18), (13, 18), (9,
      19), (11, 19), (15, 19), (10, 20), (11, 20), (16, 20), (12, 21), (14, 21), (17, 21), (5,
      22), (6, 22), (13, 22), (15, 22), (5, 23), (7, 23), (14, 23), (15, 23), (8, 24), (9, 24),
      (14, 24), (16, 24), (6, 25), (13, 25), (16, 25), (17, 25), (7, 26), (14, 26), (16, 26), (17,
      26), (10, 27), (13, 27), (15, 27), (17, 27)]
  strict := false
  accepted := []
  fuel := 64

theorem fixedAbelian0Code_matches : fixedAbelian0CodeProblem.Matches fixedAbelian0Code = true := by
    decide +kernel

/-- Search tree excluding a monotone self-map without fixed points. -/
def fixedAbelian0CodeTokens : List ℕ := [2, 4, 0, 2, 0, 1, 2, 17, 5, 0, 2, 17, 13, 0, 2, 17, 14,
    0, 2, 17, 22, 0, 0, 2, 0, 3, 2, 22, 7, 0, 2, 22, 23, 0, 2, 22, 25, 0, 2, 22, 26, 2, 6, 7, 0,
    0, 0, 2, 0, 4, 2, 21, 22, 2, 12, 0, 0, 2, 12, 5, 0, 2, 12, 6, 2, 17, 15, 0, 0, 2, 17, 15, 0,
    0, 2, 21, 23, 2, 17, 15, 0, 0, 2, 21, 25, 2, 14, 6, 0, 2, 7, 13, 0, 2, 1, 3, 0, 0, 2, 14, 7,
    0, 0, 2, 0, 13, 0, 2, 0, 14, 0, 2, 0, 15, 0, 0, 2, 4, 1, 2, 1, 0, 2, 13, 5, 0, 0, 2, 1, 2, 0,
    0, 2, 4, 2, 2, 2, 1, 2, 1, 2, 0, 0, 2, 2, 3, 2, 11, 9, 0, 2, 20, 24, 0, 2, 20, 25, 0, 2, 20,
    26, 0, 0, 2, 2, 4, 2, 11, 12, 2, 19, 12, 2, 9, 4, 0, 0, 2, 19, 18, 2, 20, 12, 2, 10, 4, 0, 0,
    2, 20, 18, 2, 9, 4, 0, 2, 9, 12, 0, 2, 9, 13, 0, 0, 2, 3, 1, 0, 2, 3, 2, 0, 0, 2, 20, 12, 2,
    10, 4, 0, 0, 2, 20, 18, 2, 3, 1, 0, 2, 3, 2, 0, 0, 2, 9, 4, 0, 0, 2, 11, 18, 2, 9, 4, 0, 2, 9,
    12, 0, 2, 9, 13, 0, 0, 2, 11, 21, 2, 9, 4, 0, 0, 2, 11, 24, 0, 2, 11, 25, 0, 2, 11, 26, 0, 0,
    2, 2, 13, 0, 2, 2, 14, 0, 2, 2, 15, 0, 0, 2, 4, 3, 2, 3, 0, 2, 15, 6, 0, 0, 2, 3, 1, 0, 2, 3,
    2, 0, 0, 2, 4, 5, 0, 2, 4, 6, 0, 2, 4, 7, 0, 2, 4, 8, 0, 2, 4, 9, 0, 2, 4, 10, 0, 0]

theorem fixedAbelian0Code_fpp : OrderFixedPointProperty fixedAbelian0Code.Space :=
  MapSearch.Code.orderFixedPointProperty_of_run fixedAbelian0Code_matches (tokens :=
    fixedAbelian0CodeTokens)
    (by decide +kernel) rfl rfl

/-- The space: fixed-point model. -/
def fixedAbelian1Code : Code :=
  ⟨[
    1, 2, 4, 8, 16, 32, 67, 137, 265, 518, 1036, 2060, 4132, 8228, 16418, 32802, 65576, 131112,
    262151, 524336, 1048624, 2097200, 4219430, 8459308, 16914476, 33857575, 67191019, 134316395,
    268600878, 537280687, 1074168111, 2147829807, 4296540208, 8592556080, 17183014960, 34362884144,
    120262230064, 167507394608, 322126217264], by decide +kernel⟩

/-- A BFS spanning tree of the comparability graph of `fixedAbelian1Code`. -/
def fixedAbelian1Tree : TreeData :=
  ⟨0,
  [
    0, 6, 18, 7, 19, 25, 0, 0, 0, 1, 3, 31, 2, 25, 26, 25, 26, 29, 0, 5, 5, 5, 1, 3, 3, 0, 0, 0, 1,
    0, 0, 0, 5, 5, 5, 5, 5, 5, 5],
  [
    0, 2, 2, 2, 4, 2, 1, 1, 1, 3, 3, 2, 3, 2, 2, 2, 2, 2, 1, 3, 3, 3, 3, 3, 3, 1, 1, 1, 3, 1, 1, 1,
    3, 3, 3, 3, 3, 3, 3]⟩

theorem fixedAbelian1Tree_check : fixedAbelian1Tree.check fixedAbelian1Code = true := by
    decide +kernel

/-- The strictly comparable pairs of `fixedAbelian1Code`. -/
def fixedAbelian1Pairs : List (ℕ × ℕ) :=
  [
    (0, 6), (1, 6), (0, 7), (3, 7), (0, 8), (3, 8), (1, 9), (2, 9), (2, 10), (3, 10), (2, 11),
    (3, 11), (2, 12), (5, 12), (2, 13), (5, 13), (1, 14), (5, 14), (1, 15), (5, 15), (3, 16),
    (5, 16), (3, 17), (5, 17), (0, 18), (1, 18), (2, 18), (4, 19), (5, 19), (4, 20), (5, 20),
    (4, 21), (5, 21), (1, 22), (2, 22), (5, 22), (9, 22), (13, 22), (14, 22), (2, 23), (3, 23),
    (5, 23), (10, 23), (12, 23), (16, 23), (2, 24), (3, 24), (5, 24), (11, 24), (12, 24), (17, 24),
    (0, 25), (1, 25), (2, 25), (5, 25), (13, 25), (15, 25), (18, 25), (0, 26), (1, 26), (3, 26),
    (5, 26), (6, 26), (7, 26), (14, 26), (16, 26), (0, 27), (1, 27), (3, 27), (5, 27), (6, 27),
    (8, 27), (15, 27), (16, 27), (1, 28), (2, 28), (3, 28), (5, 28), (9, 28), (10, 28), (15, 28),
    (17, 28), (0, 29), (1, 29), (2, 29), (3, 29), (5, 29), (7, 29), (14, 29), (17, 29), (18, 29),
    (0, 30), (1, 30), (2, 30), (3, 30), (5, 30), (8, 30), (15, 30), (17, 30), (18, 30), (0, 31),
    (1, 31), (2, 31), (3, 31), (5, 31), (11, 31), (14, 31), (16, 31), (18, 31), (4, 32), (5, 32),
    (19, 32), (20, 32), (4, 33), (5, 33), (19, 33), (21, 33), (4, 34), (5, 34), (20, 34), (21, 34),
    (4, 35), (5, 35), (20, 35), (21, 35), (4, 36), (5, 36), (20, 36), (21, 36), (34, 36), (35, 36),
    (4, 37), (5, 37), (19, 37), (20, 37), (21, 37), (32, 37), (33, 37), (34, 37), (4, 38), (5, 38),
    (19, 38), (20, 38), (21, 38), (32, 38), (33, 38), (35, 38)]

theorem fixedAbelian1Pairs_eq : edgeList fixedAbelian1Code = fixedAbelian1Pairs := by decide +kernel

/-- The generator indices of `fixedAbelian1Pairs`, packed. -/
def fixedAbelian1Index : IdxTable :=
  ⟨8, ofChunks [
      144115188075855872, 4, 1572864, 7231463787738051328, 0, 1099511627776, 5084141766836230,
      36283883723008, 28530485445737268, 0, 504403158265495552, 235670024, 3831761884944531482,
      112551032193024, 0, 648523856784392192, 6214439720189963, 4323506391609245696, 443964279876,
      0, 0, 1945555039024054272, 7965, 8752026163829800960, 9143165, 936748722493063168,
      2169609219623555343, 5567923817242239776, 9113727029788303190, 35972, 0, 0, 77232101916672,
      0, 0, 0, 0, 24488324030791680, 0, 0, 0, 0, 27021598955405312, 0, 0, 0, 39582418599936,
      1308622848, 0, 0, 0, 46179488366592, 5177344, 0, 0, 0, 52776558133248, 450971566080, 0, 0, 0,
      211174817792, 0, 0, 0, 0, 236223210752, 0, 0, 0, 0, 6341068550215565350, 27136, 0, 0, 0,
      6989674891850547200, 0, 0, 0, 3170534137668829184, 7710162563287285760, 0, 0, 0,
      3602879701896396800, 108135750565888, 0, 0, 0, 4107282860161892352, 119173967511552, 0, 0, 0,
      0, 32491668112408576, 2374303744, 0, 0, 0, 8896580069930041344, 9340543, 0, 0, 0,
      9258407373578436608, 36743, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
      40681930227712000, 0, 0, 0, 0, 160017596547072, 0, 0, 0, 0, 2323709952, 0, 0, 0, 0,
      2449506816]⟩

theorem fixedAbelian1Index_check : fixedAbelian1Index.checkFrom fixedAbelian1Code.n 0
    fixedAbelian1Pairs = true := by
  decide +kernel

/-- The edge-path presentation of `fixedAbelian1Code`. -/
def fixedAbelian1Edge : Pres :=
  ⟨147, [
    [0, 124, 117], [0, 140, 133], [2, 124, 119], [2, 140, 135], [4, 126, 117], [4, 174, 165],
    [6, 126, 121], [6, 174, 171], [8, 142, 133], [8, 192, 183], [10, 142, 137], [10, 192, 189],
    [12, 72, 67], [12, 156, 149], [14, 72, 69], [14, 156, 151], [16, 84, 79], [16, 158, 151],
    [18, 84, 81], [18, 158, 153], [20, 96, 91], [20, 210, 205], [22, 96, 93], [22, 210, 207],
    [24, 86, 79], [24, 98, 91], [26, 86, 83], [26, 98, 95], [28, 74, 69], [28, 110, 107],
    [30, 74, 71], [30, 110, 109], [32, 76, 67], [32, 128, 119], [32, 176, 167], [32, 212, 203],
    [34, 76, 71], [34, 128, 123], [34, 176, 173], [34, 212, 209], [36, 112, 105], [36, 144, 135],
    [36, 160, 149], [36, 194, 185], [38, 112, 109], [38, 144, 139], [38, 160, 155], [38, 194, 191],
    [40, 88, 81], [40, 130, 121], [40, 146, 137], [40, 214, 207], [42, 88, 83], [42, 130, 123],
    [42, 146, 139], [42, 214, 209], [44, 100, 93], [44, 162, 153], [44, 178, 171], [44, 196, 189],
    [46, 100, 95], [46, 162, 155], [46, 178, 173], [46, 196, 191], [48, 114, 103], [48, 180, 165],
    [48, 198, 183], [48, 216, 201], [50, 114, 105], [50, 180, 167], [50, 198, 185], [50, 216, 203],
    [52, 114, 107], [52, 180, 169], [52, 198, 187], [52, 216, 205], [54, 222, 219], [54, 230, 227],
    [54, 266, 263], [54, 282, 279], [56, 222, 221], [56, 230, 229], [56, 266, 265], [56, 282, 281],
    [58, 224, 219], [58, 238, 235], [58, 246, 243], [58, 254, 251], [58, 268, 263], [58, 284, 279],
    [60, 224, 221], [60, 238, 237], [60, 246, 245], [60, 254, 253], [60, 268, 265], [60, 284, 281],
    [62, 232, 227], [62, 240, 235], [62, 248, 243], [62, 256, 251], [62, 270, 263], [62, 286, 279],
    [64, 232, 229], [64, 240, 237], [64, 248, 245], [64, 256, 253], [64, 270, 265], [64, 286, 281],
    [218, 272, 263], [218, 288, 279], [220, 272, 265], [220, 288, 281], [222, 272, 267],
    [222, 288, 283], [224, 272, 269], [224, 288, 285], [226, 274, 263], [226, 290, 279],
    [228, 274, 265], [228, 290, 281], [230, 274, 267], [230, 290, 283], [232, 274, 271],
    [232, 290, 287], [234, 258, 251], [234, 276, 263], [236, 258, 253], [236, 276, 265],
    [238, 258, 255], [238, 276, 269], [240, 258, 257], [240, 276, 271], [242, 260, 251],
    [242, 292, 279], [244, 260, 253], [244, 292, 281], [246, 260, 255], [246, 292, 285],
    [248, 260, 257], [248, 292, 287], [2], [52], [6], [54], [108], [0], [4], [8], [12], [18],
    [210], [24], [110], [128], [112], [130], [178], [48], [56], [60], [64], [66], [80], [92],
    [102], [116], [132], [148], [164], [182], [200], [220], [228], [236], [244], [252], [264],
    [280]]⟩

theorem fixedAbelian1Edge_eq : edgePres fixedAbelian1Code fixedAbelian1Tree = fixedAbelian1Edge :=
    by
  rw [edgePres_eq_edgePresT fixedAbelian1Pairs_eq fixedAbelian1Index_check fixedAbelian1Tree_check]
  exact Pres.eq_of_gens_rels (by decide +kernel) (by decide +kernel)

set_option linter.longDeclaration false in
/-- A derivation over `fixedAbelian1Edge`. -/
def fixedAbelian1Deriv : Derivation :=
  ⟨[
    [
      [0, 124, 117], [0, 140, 133], [2, 124, 119], [2, 140, 135], [4, 126, 117], [4, 174, 165],
      [6, 126, 121], [6, 174, 171], [8, 142, 133], [8, 192, 183], [10, 142, 137], [10, 192, 189],
      [12, 72, 67], [12, 156, 149], [14, 72, 69], [14, 156, 151]],
    [
      [16, 84, 79], [16, 158, 151], [18, 84, 81], [18, 158, 153], [20, 96, 91], [20, 210, 205],
      [22, 96, 93], [22, 210, 207], [24, 86, 79], [24, 98, 91], [26, 86, 83], [26, 98, 95],
      [28, 74, 69], [28, 110, 107], [30, 74, 71], [30, 110, 109]],
    [
      [32, 76, 67], [32, 128, 119], [32, 176, 167], [32, 212, 203], [34, 76, 71], [34, 128, 123],
      [34, 176, 173], [34, 212, 209], [36, 112, 105], [36, 144, 135], [36, 160, 149],
      [36, 194, 185], [38, 112, 109], [38, 144, 139], [38, 160, 155], [38, 194, 191]],
    [
      [40, 88, 81], [40, 130, 121], [40, 146, 137], [40, 214, 207], [42, 88, 83], [42, 130, 123],
      [42, 146, 139], [42, 214, 209], [44, 100, 93], [44, 162, 153], [44, 178, 171],
      [44, 196, 189], [46, 100, 95], [46, 162, 155], [46, 178, 173], [46, 196, 191]],
    [
      [48, 114, 103], [48, 180, 165], [48, 198, 183], [48, 216, 201], [50, 114, 105],
      [50, 180, 167], [50, 198, 185], [50, 216, 203], [52, 114, 107], [52, 180, 169],
      [52, 198, 187], [52, 216, 205], [54, 222, 219], [54, 230, 227], [54, 266, 263],
      [54, 282, 279]],
    [
      [56, 222, 221], [56, 230, 229], [56, 266, 265], [56, 282, 281], [58, 224, 219],
      [58, 238, 235], [58, 246, 243], [58, 254, 251], [58, 268, 263], [58, 284, 279],
      [60, 224, 221], [60, 238, 237], [60, 246, 245], [60, 254, 253], [60, 268, 265],
      [60, 284, 281]],
    [
      [62, 232, 227], [62, 240, 235], [62, 248, 243], [62, 256, 251], [62, 270, 263],
      [62, 286, 279], [64, 232, 229], [64, 240, 237], [64, 248, 245], [64, 256, 253],
      [64, 270, 265], [64, 286, 281], [218, 272, 263], [218, 288, 279], [220, 272, 265],
      [220, 288, 281]],
    [
      [222, 272, 267], [222, 288, 283], [224, 272, 269], [224, 288, 285], [226, 274, 263],
      [226, 290, 279], [228, 274, 265], [228, 290, 281], [230, 274, 267], [230, 290, 283],
      [232, 274, 271], [232, 290, 287], [234, 258, 251], [234, 276, 263], [236, 258, 253],
      [236, 276, 265]],
    [
      [238, 258, 255], [238, 276, 269], [240, 258, 257], [240, 276, 271], [242, 260, 251],
      [242, 292, 279], [244, 260, 253], [244, 292, 281], [246, 260, 255], [246, 292, 285],
      [248, 260, 257], [248, 292, 287], [2], [52], [6], [54]],
    [
      [108], [0], [4], [8], [12], [18], [210], [24], [110], [128], [112], [130], [178], [48], [56],
      [60]],
    [
      [64], [66], [80], [92], [102], [116], [132], [148], [164], [182], [200], [220], [228], [236],
      [244], [252]],
    [
      [264], [280], [124, 119], [140, 135], [114, 107], [180, 169], [198, 187], [216, 205],
      [126, 121], [174, 171], [222, 219], [230, 227], [266, 263], [282, 279], [30, 110], [38, 112]],
    [
      [124, 117], [140, 133], [126, 117], [174, 165], [142, 133], [192, 183], [72, 67], [156, 149],
      [84, 81], [158, 153], [20, 205], [22, 207], [86, 79], [98, 91], [28, 107], [30]],
    [
      [74, 71], [32, 119], [34, 123], [36, 105], [38], [144, 139], [160, 155], [194, 191],
      [40, 121], [42, 123], [44, 171], [46, 173], [114, 103], [180, 165], [198, 183], [216, 201]],
    [
      [222, 221], [230, 229], [266, 265], [282, 281], [224, 221], [238, 237], [246, 245],
      [254, 253], [232, 229], [72], [32, 76], [14, 69], [84], [40, 88], [16, 79], [22, 96]],
    [
      [44, 100], [114], [50, 105], [107], [106], [28], [74, 69], [124], [126], [119], [118], [32],
      [121], [120], [40], [76]],
    [
      [176, 167], [212, 203], [34, 71], [88], [146, 137], [214, 207], [42, 83], [140], [142],
      [135], [134], [36, 144], [10, 137], [156], [36, 160], [14, 151]],
    [
      [174], [180], [171], [170], [44], [100], [162, 153], [196, 189], [46, 95], [50, 167], [169],
      [168], [192], [198], [10, 189], [50, 185]],
    [
      [187], [186], [216], [50, 203], [205], [204], [20], [96, 91], [222], [224], [219], [218],
      [58, 224], [272, 263], [288, 279], [58]],
    [
      [238, 235], [246, 243], [254, 251], [268, 263], [284, 279], [230], [232], [227], [226],
      [62, 232], [274, 263], [290, 279], [62], [240, 235], [248, 243], [256, 251]],
    [
      [270, 263], [286, 279], [238], [235], [234], [240], [258, 251], [276, 263], [246], [243],
      [242], [248], [260, 251], [292, 279], [254], [251]],
    [
      [250], [256], [258], [260], [266], [263], [262], [268], [270], [272], [274], [276], [282],
      [279], [278], [284]],
    [
      [286], [288], [290], [292], [136, 11], [146, 11], [188, 11], [196, 11], [68, 15], [74, 15],
      [150, 15], [16, 158, 15], [78, 17], [86, 17], [16, 152, 15], [22, 90]],
    [
      [90, 22], [98, 22], [206, 23], [214, 23], [26, 16, 83], [14, 71], [70, 15], [34, 15],
      [34, 166, 173], [34, 202, 209], [14, 123], [14, 166, 173], [14, 202, 209], [122, 15],
      [42, 15], [104, 37]],
    [
      [50, 37], [144, 36], [37, 139], [160, 36], [37, 155], [138, 36], [154, 36], [46, 162, 36],
      [36, 190, 185], [42, 22, 209], [82, 43], [26, 16, 43], [26, 16, 15], [14, 22, 209],
      [46, 152, 36], [46, 10, 191]],
    [
      [94, 47], [172, 47], [14, 166, 47], [36, 167], [36, 185], [36, 203], [166, 37], [14, 36, 47],
      [184, 37], [190], [46, 10], [14, 36, 10], [11, 152, 36], [202, 37], [14, 36, 209],
      [152, 15, 16]],
    [
      [11, 17, 14, 36], [36, 10, 14], [11, 209], [11, 17, 11], [208, 10], [14, 22, 10],
      [22, 10, 14], [16, 10, 10], [26, 11, 11, 15], [152, 15, 11, 11], [202, 10, 14],
      [184, 10, 14], [166, 10, 14], [50, 10, 14], [172, 10], [94, 10]],
    [
      [162, 15, 11, 11], [82, 15], [214, 10, 14], [194], [154, 15, 11], [138, 15, 11],
      [160, 15, 11], [144, 15, 11], [104, 10, 14], [212, 10, 14], [176, 10, 14], [98, 15, 11],
      [86, 10, 10], [206, 10, 14], [90, 15, 11], [96, 15, 11]],
    [
      [158, 15, 11, 11], [78, 10, 10]]],
  [
    [⟨[], 140, true⟩, ⟨[], 2, false⟩], [⟨[], 140, true⟩, ⟨[], 3, false⟩],
    [⟨[], 141, true⟩, ⟨[], 72, false⟩], [⟨[], 141, true⟩, ⟨[], 73, false⟩],
    [⟨[], 141, true⟩, ⟨[], 74, false⟩], [⟨[], 141, true⟩, ⟨[], 75, false⟩],
    [⟨[], 142, true⟩, ⟨[], 6, false⟩], [⟨[], 142, true⟩, ⟨[], 7, false⟩],
    [⟨[], 143, true⟩, ⟨[], 76, false⟩], [⟨[], 143, true⟩, ⟨[], 77, false⟩],
    [⟨[], 143, true⟩, ⟨[], 78, false⟩], [⟨[], 143, true⟩, ⟨[], 79, false⟩],
    [⟨[30, 110, 109], 144, false⟩, ⟨[], 31, false⟩],
    [⟨[38, 112, 109], 144, false⟩, ⟨[], 44, false⟩], [⟨[], 145, true⟩, ⟨[], 0, false⟩],
    [⟨[], 145, true⟩, ⟨[], 1, false⟩], [⟨[], 146, true⟩, ⟨[], 4, false⟩],
    [⟨[], 146, true⟩, ⟨[], 5, false⟩], [⟨[], 147, true⟩, ⟨[], 8, false⟩],
    [⟨[], 147, true⟩, ⟨[], 9, false⟩], [⟨[], 148, true⟩, ⟨[], 12, false⟩],
    [⟨[], 148, true⟩, ⟨[], 13, false⟩], [⟨[], 149, true⟩, ⟨[], 18, false⟩],
    [⟨[], 149, true⟩, ⟨[], 19, false⟩], [⟨[20], 150, true⟩, ⟨[], 21, false⟩],
    [⟨[22], 150, true⟩, ⟨[], 23, false⟩], [⟨[], 151, true⟩, ⟨[], 24, false⟩],
    [⟨[], 151, true⟩, ⟨[], 25, false⟩], [⟨[28], 152, true⟩, ⟨[], 29, false⟩],
    [⟨[30], 152, true⟩, ⟨[], 190, false⟩], [⟨[], 207, true⟩, ⟨[], 30, false⟩],
    [⟨[32], 153, true⟩, ⟨[], 33, false⟩], [⟨[34], 153, true⟩, ⟨[], 37, false⟩],
    [⟨[36], 154, true⟩, ⟨[], 40, false⟩], [⟨[38], 154, true⟩, ⟨[], 191, false⟩],
    [⟨[], 212, true⟩, ⟨[], 45, false⟩], [⟨[], 212, true⟩, ⟨[], 46, false⟩],
    [⟨[], 212, true⟩, ⟨[], 47, false⟩], [⟨[40], 155, true⟩, ⟨[], 49, false⟩],
    [⟨[42], 155, true⟩, ⟨[], 53, false⟩], [⟨[44], 156, true⟩, ⟨[], 58, false⟩],
    [⟨[46], 156, true⟩, ⟨[], 62, false⟩], [⟨[], 157, true⟩, ⟨[], 64, false⟩],
    [⟨[], 157, true⟩, ⟨[], 65, false⟩], [⟨[], 157, true⟩, ⟨[], 66, false⟩],
    [⟨[], 157, true⟩, ⟨[], 67, false⟩], [⟨[], 158, true⟩, ⟨[], 80, false⟩],
    [⟨[], 158, true⟩, ⟨[], 81, false⟩], [⟨[], 158, true⟩, ⟨[], 82, false⟩],
    [⟨[], 158, true⟩, ⟨[], 83, false⟩], [⟨[], 159, true⟩, ⟨[], 90, false⟩],
    [⟨[], 159, true⟩, ⟨[], 91, false⟩], [⟨[], 159, true⟩, ⟨[], 92, false⟩],
    [⟨[], 159, true⟩, ⟨[], 93, false⟩], [⟨[], 160, true⟩, ⟨[], 102, false⟩],
    [⟨[72, 67], 161, false⟩, ⟨[], 198, false⟩], [⟨[32, 76, 67], 161, false⟩, ⟨[], 32, false⟩],
    [⟨[14], 233, true⟩, ⟨[], 14, false⟩], [⟨[84, 81], 162, false⟩, ⟨[], 200, false⟩],
    [⟨[40, 88, 81], 162, false⟩, ⟨[], 48, false⟩], [⟨[16], 236, true⟩, ⟨[], 16, false⟩],
    [⟨[22, 96, 93], 163, false⟩, ⟨[], 22, false⟩], [⟨[44, 100, 93], 163, false⟩, ⟨[], 56, false⟩],
    [⟨[114, 103], 164, false⟩, ⟨[], 220, false⟩], [⟨[50], 241, true⟩, ⟨[], 68, false⟩],
    [⟨[], 241, true⟩, ⟨[], 180, false⟩], [⟨[], 243, true⟩],
    [⟨[28, 107], 244, false⟩, ⟨[], 206, false⟩], [⟨[], 245, true⟩, ⟨[], 28, false⟩],
    [⟨[124, 117], 165, false⟩, ⟨[], 192, false⟩], [⟨[126, 117], 165, false⟩, ⟨[], 194, false⟩],
    [⟨[], 247, true⟩, ⟨[], 178, false⟩], [⟨[], 249, true⟩],
    [⟨[32, 119], 250, false⟩, ⟨[], 209, false⟩], [⟨[], 248, true⟩, ⟨[], 184, false⟩],
    [⟨[], 252, true⟩], [⟨[40, 121], 253, false⟩, ⟨[], 216, false⟩],
    [⟨[], 251, true⟩, ⟨[], 234, false⟩], [⟨[], 251, true⟩, ⟨[], 34, false⟩],
    [⟨[], 251, true⟩, ⟨[], 35, false⟩], [⟨[34], 255, true⟩, ⟨[], 36, false⟩],
    [⟨[], 254, true⟩, ⟨[], 237, false⟩], [⟨[], 254, true⟩, ⟨[], 50, false⟩],
    [⟨[], 254, true⟩, ⟨[], 51, false⟩], [⟨[42], 259, true⟩, ⟨[], 52, false⟩],
    [⟨[140, 133], 166, false⟩, ⟨[], 193, false⟩], [⟨[142, 133], 166, false⟩, ⟨[], 196, false⟩],
    [⟨[], 263, true⟩, ⟨[], 179, false⟩], [⟨[], 265, true⟩],
    [⟨[36, 144, 135], 266, false⟩, ⟨[], 41, false⟩], [⟨[10], 264, true⟩, ⟨[], 10, false⟩],
    [⟨[156, 149], 167, false⟩, ⟨[], 199, false⟩], [⟨[36, 160, 149], 167, false⟩, ⟨[], 42, false⟩],
    [⟨[14], 269, true⟩, ⟨[], 15, false⟩], [⟨[174, 165], 168, false⟩, ⟨[], 195, false⟩],
    [⟨[180, 165], 168, false⟩, ⟨[], 221, false⟩], [⟨[], 272, true⟩, ⟨[], 185, false⟩],
    [⟨[], 274, true⟩], [⟨[44, 171], 275, false⟩, ⟨[], 218, false⟩],
    [⟨[], 276, true⟩, ⟨[], 240, false⟩], [⟨[], 276, true⟩, ⟨[], 57, false⟩],
    [⟨[], 276, true⟩, ⟨[], 59, false⟩], [⟨[46], 277, true⟩, ⟨[], 60, false⟩],
    [⟨[50], 273, true⟩, ⟨[], 69, false⟩], [⟨[], 273, true⟩, ⟨[], 181, false⟩], [⟨[], 282, true⟩],
    [⟨[192, 183], 169, false⟩, ⟨[], 197, false⟩], [⟨[198, 183], 169, false⟩, ⟨[], 222, false⟩],
    [⟨[10], 284, true⟩, ⟨[], 11, false⟩], [⟨[50], 285, true⟩, ⟨[], 70, false⟩],
    [⟨[], 285, true⟩, ⟨[], 182, false⟩], [⟨[], 288, true⟩],
    [⟨[216, 201], 170, false⟩, ⟨[], 223, false⟩], [⟨[50], 290, true⟩, ⟨[], 71, false⟩],
    [⟨[], 290, true⟩, ⟨[], 183, false⟩], [⟨[], 292, true⟩],
    [⟨[20, 205], 293, false⟩, ⟨[], 202, false⟩], [⟨[], 294, true⟩, ⟨[], 20, false⟩],
    [⟨[222, 221], 171, false⟩, ⟨[], 224, false⟩], [⟨[224, 221], 171, false⟩, ⟨[], 228, false⟩],
    [⟨[], 296, true⟩, ⟨[], 186, false⟩], [⟨[], 298, true⟩],
    [⟨[58, 224, 219], 299, false⟩, ⟨[], 84, false⟩], [⟨[], 299, true⟩, ⟨[], 108, false⟩],
    [⟨[], 299, true⟩, ⟨[], 109, false⟩], [⟨[58], 297, true⟩, ⟨[], 300, false⟩],
    [⟨[], 303, true⟩, ⟨[], 85, false⟩], [⟨[], 303, true⟩, ⟨[], 86, false⟩],
    [⟨[], 303, true⟩, ⟨[], 87, false⟩], [⟨[], 303, true⟩, ⟨[], 88, false⟩],
    [⟨[], 303, true⟩, ⟨[], 89, false⟩], [⟨[230, 229], 172, false⟩, ⟨[], 225, false⟩],
    [⟨[232, 229], 172, false⟩, ⟨[], 232, false⟩], [⟨[], 309, true⟩, ⟨[], 187, false⟩],
    [⟨[], 311, true⟩], [⟨[62, 232, 227], 312, false⟩, ⟨[], 96, false⟩],
    [⟨[], 312, true⟩, ⟨[], 116, false⟩], [⟨[], 312, true⟩, ⟨[], 117, false⟩],
    [⟨[62], 310, true⟩, ⟨[], 313, false⟩], [⟨[], 316, true⟩, ⟨[], 97, false⟩],
    [⟨[], 316, true⟩, ⟨[], 98, false⟩], [⟨[], 316, true⟩, ⟨[], 99, false⟩],
    [⟨[], 316, true⟩, ⟨[], 100, false⟩], [⟨[], 316, true⟩, ⟨[], 101, false⟩],
    [⟨[238, 237], 173, false⟩, ⟨[], 229, false⟩], [⟨[], 322, true⟩, ⟨[], 304, false⟩],
    [⟨[], 323, true⟩], [⟨[240, 235], 324, false⟩, ⟨[], 317, false⟩],
    [⟨[], 324, true⟩, ⟨[], 124, false⟩], [⟨[], 324, true⟩, ⟨[], 125, false⟩],
    [⟨[246, 245], 174, false⟩, ⟨[], 230, false⟩], [⟨[], 328, true⟩, ⟨[], 305, false⟩],
    [⟨[], 329, true⟩], [⟨[248, 243], 330, false⟩, ⟨[], 318, false⟩],
    [⟨[], 330, true⟩, ⟨[], 132, false⟩], [⟨[], 330, true⟩, ⟨[], 133, false⟩],
    [⟨[254, 253], 175, false⟩, ⟨[], 231, false⟩], [⟨[], 334, true⟩, ⟨[], 306, false⟩],
    [⟨[], 335, true⟩], [⟨[256, 251], 336, false⟩, ⟨[], 319, false⟩],
    [⟨[258, 251], 336, false⟩, ⟨[], 326, false⟩], [⟨[260, 251], 336, false⟩, ⟨[], 332, false⟩],
    [⟨[266, 265], 176, false⟩, ⟨[], 226, false⟩], [⟨[], 340, true⟩, ⟨[], 188, false⟩],
    [⟨[], 341, true⟩], [⟨[268, 263], 342, false⟩, ⟨[], 307, false⟩],
    [⟨[270, 263], 342, false⟩, ⟨[], 320, false⟩], [⟨[272, 263], 342, false⟩, ⟨[], 301, false⟩],
    [⟨[274, 263], 342, false⟩, ⟨[], 314, false⟩], [⟨[276, 263], 342, false⟩, ⟨[], 327, false⟩],
    [⟨[282, 281], 177, false⟩, ⟨[], 227, false⟩], [⟨[], 348, true⟩, ⟨[], 189, false⟩],
    [⟨[], 349, true⟩], [⟨[284, 279], 350, false⟩, ⟨[], 308, false⟩],
    [⟨[286, 279], 350, false⟩, ⟨[], 321, false⟩], [⟨[288, 279], 350, false⟩, ⟨[], 302, false⟩],
    [⟨[290, 279], 350, false⟩, ⟨[], 315, false⟩], [⟨[292, 279], 350, false⟩, ⟨[], 333, false⟩],
    [⟨[], 268, true⟩], [⟨[146, 137], 356, false⟩, ⟨[], 260, false⟩], [⟨[], 286, true⟩],
    [⟨[196, 189], 358, false⟩, ⟨[], 279, false⟩], [⟨[], 235, true⟩],
    [⟨[74, 69], 360, false⟩, ⟨[], 246, false⟩], [⟨[], 271, true⟩],
    [⟨[16, 158, 151], 362, false⟩, ⟨[], 17, false⟩], [⟨[], 238, true⟩],
    [⟨[86, 79], 364, false⟩, ⟨[], 204, false⟩], [⟨[16], 201, true⟩, ⟨[], 363, false⟩],
    [⟨[22], 295, true⟩, ⟨[], 239, false⟩], [⟨[23], 367, false⟩],
    [⟨[98, 91], 368, false⟩, ⟨[], 205, false⟩], [⟨[], 203, true⟩],
    [⟨[214, 207], 370, false⟩, ⟨[], 261, false⟩], [⟨[26], 365, true⟩, ⟨[], 26, false⟩],
    [⟨[], 361, true⟩, ⟨[], 208, false⟩], [⟨[], 373, true⟩],
    [⟨[34, 71], 374, false⟩, ⟨[], 258, false⟩], [⟨[34], 256, true⟩, ⟨[], 38, false⟩],
    [⟨[34], 257, true⟩, ⟨[], 39, false⟩], [⟨[], 375, true⟩, ⟨[], 210, false⟩],
    [⟨[], 375, true⟩, ⟨[], 376, false⟩], [⟨[], 375, true⟩, ⟨[], 377, false⟩], [⟨[], 378, true⟩],
    [⟨[42, 123], 381, false⟩, ⟨[], 217, false⟩], [⟨[], 211, true⟩],
    [⟨[50, 105], 383, false⟩, ⟨[], 242, false⟩], [⟨[37], 267, false⟩],
    [⟨[], 385, true⟩, ⟨[], 213, false⟩], [⟨[37], 270, false⟩], [⟨[], 387, true⟩, ⟨[], 214, false⟩],
    [⟨[], 386, true⟩], [⟨[], 388, true⟩], [⟨[46, 162, 155], 390, false⟩, ⟨[], 61, false⟩],
    [⟨[36], 215, true⟩, ⟨[], 43, false⟩], [⟨[42], 371, true⟩, ⟨[], 55, false⟩], [⟨[], 262, true⟩],
    [⟨[26, 16, 83], 394, false⟩, ⟨[], 372, false⟩], [⟨[26, 16, 43], 382, false⟩, ⟨[], 395, false⟩],
    [⟨[], 382, true⟩, ⟨[], 393, false⟩], [⟨[46], 278, true⟩, ⟨[], 391, false⟩],
    [⟨[46], 359, true⟩, ⟨[], 63, false⟩], [⟨[], 280, true⟩], [⟨[], 219, true⟩],
    [⟨[14, 166, 173], 401, false⟩, ⟨[], 379, false⟩], [⟨[], 384, true⟩, ⟨[], 281, false⟩],
    [⟨[], 384, true⟩, ⟨[], 287, false⟩], [⟨[], 384, true⟩, ⟨[], 291, false⟩], [⟨[], 403, true⟩],
    [⟨[14], 406, true⟩, ⟨[], 402, false⟩], [⟨[], 404, true⟩],
    [⟨[190, 185], 408, false⟩, ⟨[37], 392, false⟩],
    [⟨[46, 10, 191], 409, false⟩, ⟨[], 399, false⟩],
    [⟨[14, 36, 47], 410, false⟩, ⟨[], 407, false⟩], [⟨[], 410, true⟩, ⟨[], 398, false⟩],
    [⟨[], 405, true⟩], [⟨[14], 413, true⟩, ⟨[], 380, false⟩], [⟨[17], 366, false⟩],
    [⟨[11], 415, true⟩, ⟨[], 412, false⟩], [⟨[15], 411, false⟩],
    [⟨[14], 417, true⟩, ⟨[], 414, false⟩], [⟨[11, 17, 14], 417, true⟩, ⟨[], 416, false⟩],
    [⟨[], 418, true⟩], [⟨[14, 22, 209], 420, false⟩, ⟨[], 397, false⟩], [⟨[15], 421, false⟩],
    [⟨[11], 419, true⟩], [⟨[], 396, false⟩, ⟨[14, 17], 423, true⟩],
    [⟨[], 415, false⟩, ⟨[17], 423, true⟩], [⟨[], 413, false⟩, ⟨[], 417, false⟩],
    [⟨[], 408, false⟩, ⟨[], 417, false⟩], [⟨[], 406, false⟩, ⟨[], 417, false⟩],
    [⟨[], 384, false⟩, ⟨[], 417, false⟩], [⟨[], 401, false⟩, ⟨[], 410, false⟩],
    [⟨[], 400, false⟩, ⟨[], 410, false⟩], [⟨[], 278, false⟩, ⟨[], 425, false⟩],
    [⟨[], 394, false⟩, ⟨[], 382, false⟩], [⟨[], 371, false⟩, ⟨[], 422, false⟩],
    [⟨[], 215, false⟩, ⟨[], 409, false⟩], [⟨[], 390, false⟩, ⟨[37], 417, true⟩],
    [⟨[], 389, false⟩, ⟨[37], 417, true⟩], [⟨[], 387, false⟩, ⟨[37], 417, true⟩],
    [⟨[], 385, false⟩, ⟨[37], 417, true⟩], [⟨[], 383, false⟩, ⟨[], 417, false⟩],
    [⟨[], 257, false⟩, ⟨[], 426, false⟩], [⟨[], 256, false⟩, ⟨[], 428, false⟩],
    [⟨[], 369, false⟩, ⟨[23], 422, true⟩], [⟨[], 365, false⟩, ⟨[], 423, false⟩],
    [⟨[], 370, false⟩, ⟨[], 422, false⟩], [⟨[], 368, false⟩, ⟨[23], 422, true⟩],
    [⟨[], 295, false⟩, ⟨[], 446, false⟩], [⟨[], 201, false⟩, ⟨[], 425, false⟩],
    [⟨[], 364, false⟩, ⟨[], 423, false⟩]]⟩

theorem fixedAbelian1Deriv_check : fixedAbelian1Deriv.check fixedAbelian1Edge = true := by
    decide +kernel

theorem fixedAbelian1TargetDeriv_check : (Derivation.ofRels zTimesZ2).check zTimesZ2 = true := by
  decide +kernel

/-- A Tietze isomorphism from `fixedAbelian1Edge` to `zTimesZ2`. -/
def fixedAbelian1Tietze : Tietze :=
  ⟨[
    [], [], [], [], [], [0], [], [1, 2, 1], [1, 1], [], [], [0, 3], [], [1, 2, 0], [], [], [],
    [1, 2, 1], [0, 3], [], [], [1, 2, 1], [], [1], [], [0, 3], [], [], [], [], [], [], [], [],
    [1, 2, 1], [1, 2, 1], [], [1, 2, 1], [], [1, 1], [], [1, 2, 1], [], [1, 1], [], [2, 1], [],
    [1], [2, 1], [2, 1], [], [], [0, 3], [], [], [], [], [], [], [], [], [1, 2, 1], [], [], [], [],
    [], [], [0], [2, 1], [], [], [2, 1], [0], [], [1, 2, 1], [0, 2, 1], [2, 1], [], [0, 2, 1],
    [2, 1], [0, 2, 1], [], [0, 3], [], [], [1], [], [0, 3], [], [], [], [0, 3], [], [0], [], [],
    [], [0], [], [], [0, 3], [], [0, 3], [1], [], [0, 3], [0, 3], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], []],
  [
    [10], [10, 14, 10]],
  [
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [⟨[2, 1, 3], 0, true⟩, ⟨[], 1, false⟩], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [⟨[2, 1, 3], 0, true⟩], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [
    [⟨[10], 54, true⟩, ⟨[10], 382, false⟩, ⟨[10, 14], 357, false⟩, ⟨[10, 14, 10, 139], 437, true⟩],
    [⟨[], 54, true⟩, ⟨[], 382, false⟩, ⟨[14], 357, false⟩, ⟨[14, 10, 139], 437, true⟩, ⟨[14, 10,
      10, 10, 14, 95], 431, false⟩, ⟨[14, 10, 10], 443, true⟩, ⟨[], 424, true⟩, ⟨[], 27, false⟩]],
  [
    [⟨[], 145, true⟩], [⟨[], 140, true⟩], [⟨[], 146, true⟩], [⟨[], 142, true⟩], [⟨[], 147, true⟩],
    [], [⟨[], 148, true⟩], [], [⟨[], 423, true⟩], [⟨[], 149, true⟩], [⟨[], 294, true⟩],
    [⟨[], 422, true⟩], [⟨[], 151, true⟩], [⟨[], 424, true⟩], [⟨[], 245, true⟩], [⟨[], 207, true⟩],
    [⟨[], 251, true⟩], [⟨[], 375, true⟩], [⟨[], 417, true⟩], [⟨[], 212, true⟩], [⟨[], 254, true⟩],
    [⟨[], 382, true⟩], [⟨[], 276, true⟩], [⟨[], 410, true⟩], [⟨[], 157, true⟩], [⟨[], 429, true⟩],
    [⟨[], 141, true⟩], [⟨[], 143, true⟩], [⟨[], 158, true⟩], [⟨[], 303, true⟩], [⟨[], 159, true⟩],
    [⟨[], 316, true⟩], [⟨[], 160, true⟩], [⟨[], 161, true⟩], [⟨[], 360, true⟩], [⟨[], 374, true⟩],
    [⟨[], 233, true⟩], [⟨[], 361, true⟩], [⟨[], 255, true⟩], [⟨[], 449, true⟩], [⟨[], 162, true⟩],
    [⟨[], 433, true⟩], [⟨[], 236, true⟩], [⟨[], 444, true⟩], [⟨[], 259, true⟩], [⟨[], 446, true⟩],
    [⟨[], 163, true⟩], [⟨[], 431, true⟩], [⟨[], 447, true⟩], [⟨[], 443, true⟩], [⟨[], 277, true⟩],
    [⟨[], 164, true⟩], [⟨[], 440, true⟩], [⟨[], 244, true⟩], [⟨[], 144, true⟩], [⟨[], 152, true⟩],
    [⟨[], 154, true⟩], [⟨[], 241, true⟩], [⟨[], 165, true⟩], [⟨[], 250, true⟩], [⟨[], 253, true⟩],
    [⟨[], 381, true⟩], [⟨[], 247, true⟩], [⟨[], 248, true⟩], [⟨[], 153, true⟩], [⟨[], 155, true⟩],
    [⟨[], 166, true⟩], [⟨[], 266, true⟩], [⟨[], 356, true⟩], [⟨[], 437, true⟩], [⟨[], 263, true⟩],
    [⟨[], 264, true⟩], [⟨[], 439, true⟩], [⟨[], 357, true⟩], [⟨[], 167, true⟩], [⟨[], 362, true⟩],
    [⟨[], 425, true⟩], [⟨[], 436, true⟩], [⟨[], 269, true⟩], [⟨[], 448, true⟩], [⟨[], 438, true⟩],
    [⟨[], 432, true⟩], [⟨[], 168, true⟩], [⟨[], 428, true⟩], [⟨[], 283, true⟩], [⟨[], 275, true⟩],
    [⟨[], 430, true⟩], [⟨[], 272, true⟩], [⟨[], 442, true⟩], [⟨[], 156, true⟩], [⟨[], 273, true⟩],
    [⟨[], 169, true⟩], [⟨[], 427, true⟩], [⟨[], 289, true⟩], [⟨[], 358, true⟩], [⟨[], 409, true⟩],
    [⟨[], 284, true⟩], [⟨[], 435, true⟩], [⟨[], 359, true⟩], [⟨[], 285, true⟩], [⟨[], 170, true⟩],
    [⟨[], 426, true⟩], [⟨[], 293, true⟩], [⟨[], 445, true⟩], [⟨[], 420, true⟩], [⟨[], 150, true⟩],
    [⟨[], 441, true⟩], [⟨[], 434, true⟩], [⟨[], 290, true⟩], [⟨[], 299, true⟩], [⟨[], 171, true⟩],
    [⟨[], 296, true⟩], [⟨[], 297, true⟩], [⟨[], 312, true⟩], [⟨[], 172, true⟩], [⟨[], 309, true⟩],
    [⟨[], 310, true⟩], [⟨[], 324, true⟩], [⟨[], 173, true⟩], [⟨[], 322, true⟩], [⟨[], 325, true⟩],
    [⟨[], 330, true⟩], [⟨[], 174, true⟩], [⟨[], 328, true⟩], [⟨[], 331, true⟩], [⟨[], 336, true⟩],
    [⟨[], 175, true⟩], [⟨[], 334, true⟩], [⟨[], 337, true⟩], [⟨[], 338, true⟩], [⟨[], 339, true⟩],
    [⟨[], 342, true⟩], [⟨[], 176, true⟩], [⟨[], 340, true⟩], [⟨[], 343, true⟩], [⟨[], 344, true⟩],
    [⟨[], 345, true⟩], [⟨[], 346, true⟩], [⟨[], 347, true⟩], [⟨[], 350, true⟩], [⟨[], 177, true⟩],
    [⟨[], 348, true⟩], [⟨[], 351, true⟩], [⟨[], 352, true⟩], [⟨[], 353, true⟩], [⟨[], 354, true⟩],
    [⟨[], 355, true⟩]],
  [
    [], []]⟩

theorem fixedAbelian1Tietze_check :
    fixedAbelian1Tietze.check fixedAbelian1Edge zTimesZ2 fixedAbelian1Deriv (Derivation.ofRels
      zTimesZ2) = true := by
  decide +kernel

/-- The space of `fixedAbelian1Code` is path-connected. -/
theorem fixedAbelian1_pathConnectedSpace : PathConnectedSpace fixedAbelian1Code.Space :=
  pathConnectedSpace fixedAbelian1Tree fixedAbelian1Tree_check

/-- The fundamental group of `fixedAbelian1Code` is presented by `zTimesZ2`. -/
noncomputable def fixedAbelian1Pi1 :
    FundamentalGroup fixedAbelian1Code.Space (fixedAbelian1Tree.rootPoint fixedAbelian1Tree_check)
      ≃* zTimesZ2.Group :=
  (fundamentalGroupMulEquiv fixedAbelian1Tree fixedAbelian1Tree_check).trans <|
    (Pres.congrMulEquiv fixedAbelian1Edge_eq).trans <|
      Tietze.mulEquiv fixedAbelian1Deriv_check fixedAbelian1TargetDeriv_check
        fixedAbelian1Tietze_check

/-- The four fundamental-group coordinates of `fixedAbelian1Code`. -/
theorem fixedAbelian1_pi1Values : (⟨false, true, false,
    false⟩ : Pi1Values).Agrees fixedAbelian1Code.Space :=
  haveI := fixedAbelian1_pathConnectedSpace
  Pi1Values.agrees_of_mulEquiv fixedAbelian1Pi1 _
    (iff_of_false (not_subsingleton_of_infinite zTimesZ2_infinite) Bool.false_ne_true)
    (iff_of_true (zTimesZ2_mul_comm) rfl)
    (iff_of_false (not_finite_of_infinite zTimesZ2_infinite) Bool.false_ne_true)
    (iff_of_false (zTimesZ2_not_torsionFree) Bool.false_ne_true)

/-- The search problem `fixedAbelian1CodeProblem`. -/
def fixedAbelian1CodeProblem : Problem where
  n := 39
  downs := ofLimbs [1461501637332232146199470957515006442444899221505,
      18831305207638670901152118665066896535906720183645712154625,
      1667355149926621616573119717820222069283681467816986279937,
      73559787423198107004624022735751819397699933861299879937,
      14517665493495588238115624037123434104734368537579991597057,
      637971609498844849974782442795410474656976091646632050689,
      147121818251409521027286997850383395244746788368710393345,
      1557706804902438651761660249113625345]
  ups := ofLimbs [49824830259493551301571389975075846233147916329771140907457,
      778221853353868602704336741381981848568087023221464961,
      245814344887602680933264943175157166265557176251850753,
      1185290981390117472072411278791613509822424496795071489,
      1461501637332232146199470957515290169221424074753,
      1461501637332232146199470957515006442444899221505,
      18999521285366870108441480968888468421610318069761, 1329227995786124798723422788966678539]
  edges := [(0, 6), (1, 6), (0, 7), (3, 7), (0, 8), (3, 8), (1, 9), (2, 9), (2, 10), (3, 10), (2,
      11), (3, 11), (2, 12), (5, 12), (2, 13), (5, 13), (1, 14), (5, 14), (1, 15), (5, 15), (3,
      16), (5, 16), (3, 17), (5, 17), (0, 18), (1, 18), (2, 18), (4, 19), (5, 19), (4, 20), (5,
      20), (4, 21), (5, 21), (9, 22), (13, 22), (14, 22), (10, 23), (12, 23), (16, 23), (11, 24),
      (12, 24), (17, 24), (13, 25), (15, 25), (18, 25), (6, 26), (7, 26), (14, 26), (16, 26), (6,
      27), (8, 27), (15, 27), (16, 27), (9, 28), (10, 28), (15, 28), (17, 28), (7, 29), (14, 29),
      (17, 29), (18, 29), (8, 30), (15, 30), (17, 30), (18, 30), (11, 31), (14, 31), (16, 31),
      (18, 31), (19, 32), (20, 32), (19, 33), (21, 33), (20, 34), (21, 34), (20, 35), (21, 35),
      (34, 36), (35, 36), (32, 37), (33, 37), (34, 37), (32, 38), (33, 38), (35, 38)]
  strict := false
  accepted := []
  fuel := 64

theorem fixedAbelian1Code_matches : fixedAbelian1CodeProblem.Matches fixedAbelian1Code = true := by
    decide +kernel

/-- Search tree excluding a monotone self-map without fixed points. -/
def fixedAbelian1CodeTokens : List ℕ := [2, 5, 0, 2, 0, 1, 2, 18, 6, 0, 2, 18, 14, 0, 2, 18, 15,
    0, 2, 18, 26, 0, 0, 2, 0, 3, 2, 26, 8, 0, 2, 26, 27, 0, 2, 26, 29, 0, 2, 26, 30, 2, 7, 8, 0,
    0, 0, 2, 0, 5, 2, 25, 26, 2, 13, 0, 0, 2, 13, 6, 0, 2, 13, 7, 2, 18, 16, 0, 0, 2, 18, 16, 0,
    0, 2, 25, 27, 2, 18, 16, 0, 0, 2, 25, 29, 2, 15, 7, 0, 2, 8, 14, 0, 2, 1, 3, 0, 0, 2, 15, 8,
    0, 0, 2, 0, 14, 0, 2, 0, 15, 0, 2, 0, 16, 0, 0, 2, 5, 1, 2, 1, 0, 2, 14, 6, 0, 0, 2, 1, 2, 0,
    0, 2, 5, 2, 2, 2, 1, 2, 1, 2, 0, 0, 2, 2, 3, 2, 12, 10, 0, 2, 24, 28, 0, 2, 24, 29, 0, 2, 24,
    30, 0, 0, 2, 2, 5, 2, 12, 13, 2, 23, 13, 2, 10, 5, 0, 0, 2, 23, 22, 2, 24, 13, 2, 11, 5, 0, 0,
    2, 24, 22, 2, 10, 5, 0, 2, 10, 13, 0, 2, 10, 14, 0, 0, 2, 3, 1, 0, 2, 3, 2, 0, 0, 2, 24, 13,
    2, 11, 5, 0, 0, 2, 24, 22, 2, 3, 1, 0, 2, 3, 2, 0, 0, 2, 10, 5, 0, 0, 2, 12, 22, 2, 10, 5, 0,
    2, 10, 13, 0, 2, 10, 14, 0, 0, 2, 12, 25, 2, 10, 5, 0, 0, 2, 12, 28, 0, 2, 12, 29, 0, 2, 12,
    30, 0, 0, 2, 2, 14, 0, 2, 2, 15, 0, 2, 2, 16, 0, 0, 2, 5, 3, 2, 3, 0, 2, 16, 7, 0, 0, 2, 3, 1,
    0, 2, 3, 2, 0, 0, 2, 5, 4, 2, 20, 19, 0, 2, 20, 21, 2, 21, 19, 0, 0, 0, 2, 5, 6, 0, 2, 5, 7,
    0, 2, 5, 8, 0, 2, 5, 9, 0, 2, 5, 10, 0, 2, 5, 11, 0, 0]

theorem fixedAbelian1Code_fpp : OrderFixedPointProperty fixedAbelian1Code.Space :=
  MapSearch.Code.orderFixedPointProperty_of_run fixedAbelian1Code_matches (tokens :=
    fixedAbelian1CodeTokens)
    (by decide +kernel) rfl rfl

end TopologyByExample.FinitePoset.Pi1Cert.Examples

end

end _Consolidated_003

-- Source: TopologyByExample.Wip.FiniteT0FastFixedAbelian
section _Consolidated_004

/-!
# Fixed-point rows with infinite abelian fundamental group and torsion

Torsion in the fundamental group obstructs asphericity and forces
covering dimension at least two. Since the group is abelian, the same
torsion occurs in integral homology. Infinitude rules out rational acyclicity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.FixedAbelian

open FiniteT0 UpperBound CWComplexes Pi1Cert Pi1Cert.Examples

/-- Homotopy coordinates shared by both marked abelian examples. -/
@[expose] def data : HomotopyValues :=
  ⟨false, false, true, false, false, false, false, false, false⟩

theorem pack {c : Code} {n : ℕ} (w : Fence.Walk c.Space n) (h : PathConnectedSpace c.Space)
    (p : (⟨false, true, false, false⟩ : Pi1Values).Agrees c.Space)
    (f : OrderFixedPointProperty c.Space) {eu : Bool} (e : decide (c.euler = 0) = eu) :
    ∀ i, (coordinate i).holds (FixedWedge.fenced (.ofCode c) w).carrier ↔
      FixedWedge.profile data eu true true true i = true := by
  have := p.abelianFundamentalGroup.mpr rfl
  have nt : ¬ TorsionFreeFundamentalGroupSpace c.Space :=
    fun t ↦ Bool.false_ne_true (p.torsionFreeFundamentalGroup.mp t)
  have nq : ¬ RationallyAcyclicSpace c.Space := fun _ ↦
    Bool.false_ne_true (p.finiteFundamentalGroup.mp
      finiteFundamentalGroup_of_rationallyAcyclic_of_abelian)
  have nd : ¬ DimAtMostOneSpace c.Space := fun _ ↦
    nt (dimAtMostOneSpace_torsionFreeFundamentalGroup doubleOverlapCoverFreeFundamentalGroup)
  have : PathConnectedSpace (Model.ofCode c).carrier := h
  refine FixedWedge.fenced_agrees (.ofCode c) nd
    (iff_of_true (show FixedPointProperty c.Space from fixedPointProperty_iff.mpr f) rfl)
    ?_ rfl ?_ w
  · change data.Agrees c.Space
    exact ⟨p.simplyConnected, iff_of_false (fun _ ↦
      nt torsionFreeFundamentalGroupSpace_of_aspherical) Bool.false_ne_true,
      p.abelianFundamentalGroup, p.finiteFundamentalGroup, p.torsionFreeFundamentalGroup,
      iff_of_false (fun _ ↦ nq acyclic_rationallyAcyclic) Bool.false_ne_true,
      iff_of_false nq Bool.false_ne_true, iff_of_false (fun _ ↦
        nt torsionFreeFundamentalGroup_of_abelian_of_torsionFreeHomology) Bool.false_ne_true,
      iff_of_false (fun _ ↦ nt torsionFreeFundamentalGroup_of_abelian_of_trivialFirstHomology)
        Bool.false_ne_true⟩
  · change EulerCharacteristicZeroSpace c.Space ↔ _
    rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, Code.eulerNumber_space, ← e,
      decide_eq_true_iff]

/-- A path visiting every point of the 28-point order. -/
@[expose] def path0 : Fence.Walk fixedAbelian0Code.Space 28 :=
  Fence.Data.walk
    ⟨[0, 5, 1, 8, 2, 17, 6, 3, 7, 9, 10, 11, 4, 12, 13, 14, 15, 16, 18, 19, 20, 21, 22, 23, 24,
      25, 26, 27],
    [0, 1, 1, 2, 2, 0, 3, 3, 3, 3, 2, 4, 4, 4, 4, 4, 4, 4, 4, 11, 4, 4, 15, 14, 16, 17, 17, 27],
    [0, 2, 4, 7, 12, 1, 6, 8, 3, 9, 10, 11, 13, 14, 15, 16, 17, 5, 18, 19, 20, 21, 22, 23, 24,
      25, 26, 27]⟩
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- The rigid finite order for profile 18359488. -/
@[expose] def nonzeroModel : Certified 18359488 := by
  refine ⟨FixedWedge.fenced (.ofCode fixedAbelian0Code) path0, ?_⟩
  unfold Model.Realises
  have eq : FixedWedge.profile data false true true true = wordRow32 18359488 := by
    funext i
    fin_cases i <;> rfl
  rw [← eq]
  exact pack path0 fixedAbelian0_pathConnectedSpace fixedAbelian0_pi1Values fixedAbelian0Code_fpp
    (by decide +kernel)

theorem nonzero : wordRow32 18359488 ∈ realisedRows := nonzeroModel.mem

/-- A path visiting every point of the 39-point order. -/
@[expose] def path1 : Fence.Walk fixedAbelian1Code.Space 39 :=
  Fence.Data.walk
    ⟨[0, 6, 1, 9, 2, 18, 7, 3, 8, 10, 11, 12, 5, 13, 14, 15, 16, 17, 22, 23, 24, 25, 26, 27, 28,
      29, 30, 31, 19, 4, 20, 21, 32, 33, 34, 35, 36, 37, 38],
    [0, 1, 1, 2, 2, 0, 3, 3, 3, 3, 2, 5, 5, 5, 5, 5, 5, 5, 5, 12, 5, 5, 16, 15, 17, 18, 18, 5,
      4, 4, 5, 5, 19, 21, 21, 35, 34, 33, 38],
    [0, 2, 4, 7, 29, 12, 1, 6, 8, 3, 9, 10, 11, 13, 14, 15, 16, 17, 5, 28, 30, 31, 18, 19, 20,
      21, 22, 23, 24, 25, 26, 27, 32, 33, 34, 35, 36, 37, 38]⟩
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- The rigid finite order for profile 2165843136. -/
@[expose] def zeroModel : Certified 2165843136 := by
  refine ⟨FixedWedge.fenced (.ofCode fixedAbelian1Code) path1, ?_⟩
  unfold Model.Realises
  have eq : FixedWedge.profile data true true true true = wordRow32 2165843136 := by
    funext i
    fin_cases i <;> rfl
  rw [← eq]
  exact pack path1 fixedAbelian1_pathConnectedSpace fixedAbelian1_pi1Values fixedAbelian1Code_fpp
    (by decide +kernel)

theorem zero : wordRow32 2165843136 ∈ realisedRows := zeroModel.mem

assert_standard_axioms nonzero
assert_standard_axioms zero

end TopologyByExample.FinitePoset.FixedAbelian

end

end _Consolidated_004
