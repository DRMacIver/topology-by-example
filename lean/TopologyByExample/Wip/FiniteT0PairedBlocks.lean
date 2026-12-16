/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart02
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart07
public import TopologyByExample.Wip.FiniteT0SmallFibres
public import TopologyByExample.Wip.AsphericalUnionCodeTables
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Homotopy coordinates of paired wedges around a sphere

The central sphere forces nonasphericity and nonzero rational homology.
A summand only needs its fundamental group coordinates, trivial first
homology and the torsion coordinate of its integral homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.FinitePoset.PairedBlocks

open Pi1Cert CWComplexes Wedge AsphericalUnion

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- A simply connected or nonabelian summand with trivial first homology. -/
structure Block (X : Type) [TopologicalSpace X] (sc fin tf th : Bool) : Prop where
  group : Pi1Values.Agrees ⟨sc, sc, fin, tf⟩ X
  first : TrivialFirstHomologySpace X
  torsion : TorsionFreeHomologySpace X ↔ th = true

variable {sc fin tf th s f t d : Bool}

theorem Block.transport (a : Block X sc fin tf th) (e : SameWeakHomotopyCoordinates Y X) :
    Block Y sc fin tf th where
  group := ⟨(e .simplyConnected rfl).trans a.group.simplyConnected,
    (e .abelianFundamentalGroup rfl).trans a.group.abelianFundamentalGroup,
    (e .finiteFundamentalGroup rfl).trans a.group.finiteFundamentalGroup,
    (e .torsionFreeFundamentalGroup rfl).trans a.group.torsionFreeFundamentalGroup⟩
  first := (e .trivialFirstHomology rfl).mpr a.first
  torsion := (e .torsionFreeHomology rfl).trans a.torsion

/-- Coordinates of the wedge after the first group has been attached. -/
def values (fin tf th : Bool) : HomotopyValues :=
  ⟨false, false, false, fin, tf, false, false, th, true⟩

/-- Finiteness is inherited across simply connected summands. -/
def finiteBit (sc fin s f : Bool) := if sc then f else if s then fin else false

section

variable [PartialOrder X] [Topology.IsUpperSet X]
  {U V : Set X} {p : X} [PathConnectedSpace U] [PathConnectedSpace V]
  [PathConnectedSpace X]

private theorem finite_iff (h : IsOpenWedge U V p)
    (a : Block U sc fin tf th) (b : Block V s f t d) :
    FiniteFundamentalGroupSpace X ↔ finiteBit sc fin s f = true := by
  unfold finiteBit
  split
  next hs =>
    have := a.group.simplyConnected.mpr hs
    let e := (MulEquiv.ofBijective _ h.symm.bijective_incl).symm
    let i := MulEquiv.refl (FundamentalGroup V ⟨p, h.mem_right⟩)
    exact (finiteFundamentalGroupSpace_iff_of_mulEquiv e).trans
      ((finiteFundamentalGroupSpace_iff_of_mulEquiv i).symm.trans b.group.finiteFundamentalGroup)
  next hs =>
    split
    next hs' =>
      have := b.group.simplyConnected.mpr hs'
      let e := (MulEquiv.ofBijective _ h.bijective_incl).symm
      let i := MulEquiv.refl (FundamentalGroup U ⟨p, h.mem_left⟩)
      exact (finiteFundamentalGroupSpace_iff_of_mulEquiv e).trans
        ((finiteFundamentalGroupSpace_iff_of_mulEquiv i).symm.trans a.group.finiteFundamentalGroup)
    next hs' =>
      exact iff_of_false (h.not_finite_of_nonabelian
        (fun g ↦ hs (a.group.abelianFundamentalGroup.mp g))
        (fun g ↦ hs' (b.group.abelianFundamentalGroup.mp g))) Bool.false_ne_true

theorem attach (h : IsOpenWedge U V p)
    (a : Block U sc fin tf th) (b : Block V s f t d) (hn : sc = false ∨ s = false)
    (ha : ¬ AsphericalSpace U) (hr : ¬ RationallyAcyclicSpace U) :
    (values (finiteBit sc fin s f) (tf && t) (th && d)).Agrees X := by
  let i := Homeomorph.refl U
  let j := Homeomorph.refl V
  have nab : ¬ AbelianFundamentalGroupSpace X := by
    intro g
    rcases hn with e | e
    · exact Bool.false_ne_true (e.symm.trans
        (a.group.abelianFundamentalGroup.mp (h.abelian_left g)))
    · exact Bool.false_ne_true (e.symm.trans
        (b.group.abelianFundamentalGroup.mp (h.symm.abelian_left g)))
  have nq : ¬ RationallyAcyclicSpace X := by
    intro hx
    apply hr
    refine ⟨inferInstance, fun n hn ↦ ?_⟩
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
    have := hx.vanish (m + 1) hn
    have := (PerfectWedge.split h i j ℚ m).symm.toEquiv.subsingleton
    exact ⟨fun x y ↦ congrArg Prod.fst (Subsingleton.elim
      ((x, 0) : SingularHomology ℚ U (m + 1) × SingularHomology ℚ V (m + 1)) (y, 0))⟩
  have := a.first.out
  have := b.first.out
  exact ⟨iff_of_false (fun _ ↦ nab ⟨fun _ _ _ ↦ Subsingleton.elim _ _⟩) Bool.false_ne_true,
    iff_of_false (fun _ ↦ ha h.asphericalSpace_left) Bool.false_ne_true,
    iff_of_false nab Bool.false_ne_true, finite_iff h a b,
    h.torsionFree_iff.trans ((and_congr a.group.torsionFreeFundamentalGroup
      b.group.torsionFreeFundamentalGroup).trans Bool.and_eq_true_iff.symm),
    iff_of_false (fun _ ↦ nq acyclic_rationallyAcyclic) Bool.false_ne_true,
    iff_of_false nq Bool.false_ne_true,
    (PerfectWedge.torsion h i j).trans ((and_congr a.torsion b.torsion).trans
      Bool.and_eq_true_iff.symm),
    iff_of_true ⟨(PerfectWedge.split h i j ℤ 0).toEquiv.subsingleton⟩ rfl⟩

end

/-- The central piece retains nonzero rational homology and higher homotopy. -/
structure Centre (X : Type) [TopologicalSpace X] (sc fin tf th : Bool)
    : Prop extends Block X sc fin tf th where
  higher : ¬ AsphericalSpace X
  rational : ¬ RationallyAcyclicSpace X

variable {a b c : Code} {e g : List ℕ}

theorem Block.reverse (x : Block a.Space sc fin tf th) (h : antiCheck b a e g = true) :
    Block b.Space sc fin tf th :=
  x.transport (sameWeakHomotopyCoordinates_of_anti (antiEquiv h) (antiEquiv_le_iff h))

theorem centreSphere (x : Block a.Space true true true true)
    (hr : ¬ RationallyAcyclicSpace a.Space) : Centre a.Space true true true true := by
  have := x.group.simplyConnected.mpr rfl
  exact ⟨x, fun h ↦ hr (acyclic_rationallyAcyclic
    (X := a.Space) (h := TopologyByExample.acyclic_of_simplyConnected_aspherical h)), hr⟩

theorem centreOfValues (x : (values fin tf th).Agrees X) : Centre X false fin tf th :=
  ⟨⟨⟨x.simplyConnected, x.abelianFundamentalGroup, x.finiteFundamentalGroup,
    x.torsionFreeFundamentalGroup⟩, x.trivialFirstHomology.mpr rfl, x.torsionFreeHomology⟩,
    fun h ↦ Bool.false_ne_true (x.aspherical.mp h),
    fun h ↦ Bool.false_ne_true (x.rationallyAcyclic.mp h)⟩

private theorem connected {m : ℕ} (he : c.embedCheck a e m = true)
    (hc : a.checkConnected = true) (z : ↑(c.maskSet m)) :
    PathConnectedSpace (↑(c.maskSet m) : Set c.Space) := by
  obtain ⟨u, hu⟩ := Code.exists_equiv_of_embedCheck he
  have : Nonempty a.Space := ⟨u.symm z⟩
  have := FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr
    (a.checkConnected_eq_true_iff.mp hc)
  have : PathConnectedSpace a.Space := PathPreconnectedSpace.pathConnectedSpace
  let i := ((finsetCoeHomeomorph _).trans (homeomorphOfOrderEquiv u hu).symm).symm
  exact i.surjective.pathConnectedSpace i.continuous

theorem attachCode {m n : ℕ} (x : Centre a.Space sc fin tf th)
    (y : Block b.Space s f t d) (p : c.Space)
    (ha : c.embedCheck a e m = true) (hb : c.embedCheck b g n = true)
    (hu : c.upperMask m = true) (hv : c.upperMask n = true)
    (hcov : m ||| n = 2 ^ c.n - 1) (hpt : m &&& n = 2 ^ p.val)
    (hc : a.checkConnected = true ∧ b.checkConnected = true ∧ (sc = false ∨ s = false)) :
    (values (finiteBit sc fin s f) (tf && t) (th && d)).Agrees c.Space := by
  have h := Code.wedge_of_masks p hu hv hcov hpt
  have := connected ha hc.1 ⟨p, h.mem_left⟩
  have := connected hb hc.2.1 ⟨p, h.mem_right⟩
  have hj (z : c.Space) : Joined p z := ⟨(h.route z).choose⟩
  have : PathConnectedSpace c.Space := ⟨⟨p⟩, fun u v ↦ (hj u).symm.trans (hj v)⟩
  obtain ⟨u, h₁⟩ := Code.exists_equiv_of_embedCheck ha
  obtain ⟨v, h₂⟩ := Code.exists_equiv_of_embedCheck hb
  have i := SameWeakHomotopyCoordinates.of_homeomorph
    ((finsetCoeHomeomorph _).trans (homeomorphOfOrderEquiv u h₁).symm)
  have j := SameWeakHomotopyCoordinates.of_homeomorph
    ((finsetCoeHomeomorph _).trans (homeomorphOfOrderEquiv v h₂).symm)
  exact attach h (x.toBlock.transport i) (y.transport j) hc.2.2
    (fun q ↦ x.higher ((i .aspherical rfl).mp q))
    (fun q ↦ x.rational ((i .rationallyAcyclic rfl).mp q))

theorem reverseValues {v : HomotopyValues} (x : v.Agrees a.Space) (h : antiCheck b a e g = true) :
    v.Agrees b.Space :=
  x.of_sameCoordinates (sameWeakHomotopyCoordinates_of_anti (antiEquiv h) (antiEquiv_le_iff h))

assert_standard_axioms attachCode
assert_standard_axioms reverseValues

end TopologyByExample.FinitePoset.PairedBlocks
