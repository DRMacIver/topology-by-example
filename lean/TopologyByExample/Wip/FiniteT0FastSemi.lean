/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastWedge
public import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# Semiregularity of open wedges

In an upper-set topology, a common upper bound of points on different
sides must be the shared point. Use semiregularity on the side of the
second point to detect the order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.FinitePoset.Code

variable {c a b : Code} {p : c.Space} {A B : Set c.Space}

theorem semi_side {T : Type} [PartialOrder T] [TopologicalSpace T] [Topology.IsUpperSet T]
    {A B : Set T} {p : T} (h : Wedge.IsOpenWedge A B p)
    (sa : SemiregularSpace A)
    (x y : T) (hy : y ∈ A) (hc : ∀ z, y ≤ z → ∃ w, x ≤ w ∧ z ≤ w) : x ≤ y := by
  have up := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp h.isOpen_left
  have side (u : A) (hs : ∀ z, y ≤ z → ∃ w, u.val ≤ w ∧ z ≤ w) : u.val ≤ y := by
    apply FiniteT0.semiregularSpace_iff_common_upper_bounds.mp sa u ⟨y, hy⟩
    intro z hz
    obtain ⟨w, hw, hw'⟩ := hs z hz
    exact ⟨⟨w, up hw u.property⟩, hw, hw'⟩
  by_cases hx : x ∈ A
  · exact side ⟨x, hx⟩ hc
  have hb := h.mem_right_of_notMem_left hx
  have hp (z) (hz : y ≤ z) : x ≤ p ∧ z ≤ p := by
    obtain ⟨w, hw, hw'⟩ := hc z hz
    have eq := h.eq_of_mem_of_mem (up (hz.trans hw') hy)
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp h.isOpen_right hw hb)
    exact eq ▸ And.intro hw hw'
  exact (hp y le_rfl).1.trans (side ⟨p, h.mem_left⟩ fun z hz ↦ ⟨p, le_rfl, (hp z hz).2⟩)

private theorem semi_embedding {l : List ℕ} {m : ℕ} (he : c.embedCheck a l m = true)
    (hs : SemiregularSpace a.Space) :
    SemiregularSpace (↑(c.maskSet m) : Set c.Space) := by
  obtain ⟨g, hg⟩ := exists_equiv_of_embedCheck he
  exact (Homeomorph.semiregularSpace_iff
    ((homeomorphOfOrderEquiv g hg).trans (finsetCoeHomeomorph _).symm)).mp hs

theorem semi_wedge {m n : ℕ} {l r : List ℕ} (p : c.Space)
    (hea : c.embedCheck a l m = true) (heb : c.embedCheck b r n = true)
    (hu : c.upperMask m = true) (hv : c.upperMask n = true)
    (hcov : m ||| n = 2 ^ c.n - 1) (hpt : m &&& n = 2 ^ p.val)
    (sa : SemiregularSpace a.Space) (sb : SemiregularSpace b.Space) :
    c.checkSemiregular = true := by
  have h := wedge_of_masks p hu hv hcov hpt
  rw [checkSemiregular_eq_true_iff, FiniteT0.semiregularSpace_iff_common_upper_bounds]
  intro x y hy
  by_cases ha : y ∈ c.maskSet m
  · exact semi_side h (semi_embedding hea sa) x y ha hy
  · exact semi_side h.symm (semi_embedding heb sb) x y (h.mem_right_of_notMem_left ha) hy

/-- Check the remaining coordinates when semiregularity is known. -/
def checksExceptSemiregular (c : Code) (w : ℕ) : Bool :=
  c.checkDiscrete == bit w 0 && c.checkIndiscrete == bit w 1 && c.checkEmpty == bit w 2 &&
    c.checkSizeOne == bit w 3 && c.checkAlmostDiscrete == bit w 4 &&
    c.checkUniquelyHomogeneous == bit w 5 && c.checkNormal == bit w 8 &&
    c.checkCompletelyNormal == bit w 9 && true == bit w 10 &&
    c.checkExtremallyDisconnected == bit w 11 && c.checkDimAtMostOne == bit w 12 &&
    c.checkConnected == bit w 13 && c.checkHereditarilyConnected == bit w 14 &&
    c.checkHyperconnected == bit w 15 && c.checkUltraconnected == bit w 16 &&
    c.checkBiconnected == bit w 17 && c.checkDispersionPoint == bit w 18

theorem cheap_of_semi {w : ℕ} (hs : c.checkSemiregular = true)
    (ho : c.checksExceptSemiregular w = true) : c.cheapAgrees w = true := by
  rwa [cheapAgrees, hs]

end TopologyByExample.FinitePoset.Code
