/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastSemi
public import TopologyByExample.Wip.FiniteT0FullFixedPoint
public import TopologyByExample.Slices.FiniteT0.UpperBoundMaps
public import TopologyByExample.Slices.FiniteT0.Components

/-!
# Certifying rigid wedges

Use the summands' rows to obtain the fixed-point and homotopy information.
Only the order, rigidity and Euler characteristic need checking on the new space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.FinitePoset.Code

variable {c a b : Code} {u v w : ℕ}

/-- The homotopy coordinates contained in a full row. -/
def RealisesWord32.data (h : a.RealisesWord32 u) : ComponentHomotopyData a :=
  ⟨⟨u.testBit 22, u.testBit 23, u.testBit 24, u.testBit 25, u.testBit 26,
    u.testBit 27, u.testBit 28, u.testBit 29, u.testBit 30⟩,
    ⟨h 22, h 23, h 24, h 25, h 26, h 27, h 28, h 29, h 30⟩⟩

private theorem fpp_embedding {e : List ℕ} {m : ℕ} (h : c.embedCheck a e m = true) :
    OrderFixedPointProperty (↑(c.maskSet m) : Set c.Space) ↔ FixedPointProperty a.Space := by
  obtain ⟨f, hf⟩ := exists_equiv_of_embedCheck h
  rw [← fixedPointProperty_iff]
  exact Homeomorph.fixedPointProperty_iff
    ((finsetCoeHomeomorph _).trans (homeomorphOfOrderEquiv f hf).symm)

private theorem cross {A B : Set c.Space} {p : c.Space} (h : Wedge.IsOpenWedge A B p)
    (x : c.Space) (hx : x ∈ A) (y : c.Space) (hy : y ∈ B) (hxy : x ≤ y) :
    x ≤ p ∧ p ≤ y := by
  have hA := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp h.isOpen_left
  have := h.eq_of_mem_of_mem (hA hxy hx) hy
  exact this ▸ And.intro hxy le_rfl

private theorem rigidWedge {m n : ℕ} {e f : List ℕ} (p : c.Space)
    (ha : a.RealisesWord32 u) (hb : b.RealisesWord32 v)
    (hea : c.embedCheck a e m = true) (heb : c.embedCheck b f n = true)
    (hu : c.upperMask m = true) (hv : c.upperMask n = true)
    (hcov : m ||| n = 2 ^ c.n - 1) (hpt : m &&& n = 2 ^ p.val)
    (hac : u.testBit 27 = true) (hB : PathConnectedSpace (↑(c.maskSet n) : Set c.Space))
    {d : HomotopyValues} (hg : d.Agrees c.Space) (hasp : d.aspherical = false)
    (sa : u.testBit 10 = true) (sb : v.testBit 10 = true)
    (ho : c.checksExceptSemiregular w = true) (hr : RigidSpace c.Space)
    (heuler : (c.euler == 0) = bit w 31)
    (hrig : w.testBit 6 = true) (hab : w.testBit 7 = true)
    (hfpp : (u.testBit 19 && v.testBit 19) = w.testBit 19)
    (hhf : w.testBit 20 = true) (hh : w.testBit 21 = false)
    (hw : d.matchesWord w = true) : c.RealisesWord32 w := by
  have h := wedge_of_masks p hu hv hcov hpt
  have hA := (agrees_of_embedding ha.data hea).acyclic.mpr hac
  have : PathConnectedSpace c.Space := by
    rw [pathConnectedSpace_iff_univ, ← h.union_eq]
    exact (isPathConnected_iff_pathConnectedSpace.mpr hA.pathConnected).union
      (isPathConnected_iff_pathConnectedSpace.mpr inferInstance) ⟨p, h.mem_inter⟩
  have hs := semi_wedge p hea heb hu hv hcov hpt ((ha 10).mpr sa) ((hb 10).mpr sb)
  refine c.realisesWord32_of w (cheap_of_semi hs ho) (iff_of_true hr hrig)
    (iff_of_true (UpperBound.abelianHomeomorphismGroup_of_rigidSpace _) hab) ?_
    (iff_of_true (UpperBound.homeomorphismFixedPointProperty_of_rigidSpace _) hhf)
    (iff_of_false ?_ (by simp [hh])) heuler hg hw
  · have hall (x : c.Space) : x ∈ (↑(c.maskSet m) : Set c.Space) ∪ ↑(c.maskSet n) := by
      rw [h.union_eq]
      exact mem_univ _
    rw [fixedPointProperty_wedge_iff h.mem_left h.mem_right
        hall (cross h) (cross h.symm),
      fpp_embedding hea, fpp_embedding heb, ← hfpp, Bool.and_eq_true]
    exact and_congr (ha 19) (hb 19)
  · intro hspace
    have := FiniteT0.contractibleSpace_of_admitsHSpaceStructure hspace
    exact Bool.false_ne_true
      (hasp.symm.trans (hg.aspherical.mp CWComplexes.contractible_aspherical))

/-- A rigid open wedge with an acyclic left summand and simply connected, nonaspherical
right summand. -/
theorem realisesWedge {m n : ℕ} {e f : List ℕ} (p : c.Space)
    (ha : a.RealisesWord32 u) (hb : b.RealisesWord32 v)
    (hea : c.embedCheck a e m = true) (heb : c.embedCheck b f n = true)
    (hu : c.upperMask m = true) (hv : c.upperMask n = true)
    (hcov : m ||| n = 2 ^ c.n - 1) (hpt : m &&& n = 2 ^ p.val)
    (hac : u.testBit 27 = true) (hsc : v.testBit 22 = true) (hasp : v.testBit 23 = false)
    (sa : u.testBit 10 = true) (sb : v.testBit 10 = true)
    (ho : c.checksExceptSemiregular w = true) (hr : RigidSpace c.Space)
    (heuler : (c.euler == 0) = bit w 31)
    (hrig : w.testBit 6 = true) (hab : w.testBit 7 = true)
    (hfpp : (u.testBit 19 && v.testBit 19) = w.testBit 19)
    (hhf : w.testBit 20 = true) (hh : w.testBit 21 = false)
    (hw : (ComponentHomotopyData.ofWedge ha.data hb.data p hea heb hu hv hcov hpt
      hac hsc hasp).values.matchesWord w = true) : c.RealisesWord32 w := by
  have hB := (agrees_of_embedding hb.data heb).simplyConnected.mpr hsc
  exact rigidWedge p ha hb hea heb hu hv hcov hpt hac inferInstance
    (ComponentHomotopyData.ofWedge ha.data hb.data p hea heb hu hv hcov hpt
      hac hsc hasp).agrees rfl sa sb ho hr heuler hrig hab hfpp hhf hh hw

/-- A rigid wedge with nonabelian torsion on the left and an infinite group on the right. -/
theorem realisesTorsionWedge {m n : ℕ} {e f : List ℕ} (p : c.Space)
    (ha : a.RealisesWord32 u) (hb : b.RealisesWord32 v)
    (hea : c.embedCheck a e m = true) (heb : c.embedCheck b f n = true)
    (hu : c.upperMask m = true) (hv : c.upperMask n = true)
    (hcov : m ||| n = 2 ^ c.n - 1) (hpt : m &&& n = 2 ^ p.val)
    (hac : u.testBit 27 = true) (hasp : u.testBit 23 = false)
    (hna : u.testBit 24 = false) (ht : u.testBit 26 = false)
    (hi : v.testBit 25 = false) (hconn : v.testBit 13 = true)
    (sa : u.testBit 10 = true) (sb : v.testBit 10 = true)
    (ho : c.checksExceptSemiregular w = true) (hr : RigidSpace c.Space)
    (heuler : (c.euler == 0) = bit w 31)
    (hrig : w.testBit 6 = true) (hab : w.testBit 7 = true)
    (hfpp : (u.testBit 19 && v.testBit 19) = w.testBit 19)
    (hhf : w.testBit 20 = true) (hh : w.testBit 21 = false)
    (hw : ({ hb.data.values with
      simplyConnected := false, aspherical := false, abelianFundamentalGroup := false,
      finiteFundamentalGroup := false, torsionFreeFundamentalGroup := false } :
        HomotopyValues).matchesWord w = true) : c.RealisesWord32 w := by
  have h := wedge_of_masks p hu hv hcov hpt
  obtain ⟨g, hg⟩ := exists_equiv_of_embedCheck heb
  let j := (homeomorphOfOrderEquiv g hg).trans (finsetCoeHomeomorph _).symm
  have : PreconnectedSpace b.Space := (hb 13).mpr hconn
  have : Nonempty b.Space := ⟨j.symm ⟨p, h.mem_right⟩⟩
  have : PathPreconnectedSpace b.Space :=
    FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr inferInstance
  have : PathConnectedSpace b.Space := PathPreconnectedSpace.pathConnectedSpace
  have hB := j.surjective.pathConnectedSpace j.continuous
  exact rigidWedge p ha hb hea heb hu hv hcov hpt hac hB
    (h.agrees_torsion (agrees_of_embedding ha.data hea) (agrees_of_embedding hb.data heb)
      hac hasp hna ht hi) rfl sa sb ho hr heuler hrig hab hfpp hhf hh hw

end TopologyByExample.FinitePoset.Code
