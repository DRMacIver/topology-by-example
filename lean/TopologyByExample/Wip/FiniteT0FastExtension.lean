/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart07
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01

/-!
# Rigid extensions of finite spaces

Dismantling to a known space transfers both the fixed-point property and the
homotopy invariants. The added points can distinguish orbits of automorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Code

/-- Certify a connected rigid extension of a nonaspherical space. -/
theorem realisesExtension {a c : Code} {u w t : ℕ} {ups emb : List ℕ} {l : List (ℕ × ℕ)}
    (p : c.Space) (h : a.RealisesWord32 u) (hu : c.upsOK ups = true)
    (hd : c.checkDismantle ups (2 ^ c.n - 1) l t = true)
    (he : c.embedCheck a emb t = true) (hr : RigidSpace c.Space)
    (hc : c.cheapAgrees w = true) (hn : c.cheapCheck .connected = some true)
    (hz : (c.euler == 0) = bit w 31) (hrig : w.testBit 6 = true)
    (hab : w.testBit 7 = true) (hf : u.testBit 19 = w.testBit 19)
    (hhf : w.testBit 20 = true) (hh : w.testBit 21 = false)
    (hasp : u.testBit 23 = false) (hw : h.data.values.matchesWord w = true) :
    c.RealisesWord32 w := by
  have : Nonempty c.Space := ⟨p⟩
  have dis := dismantles_univ hu hd
  obtain ⟨e, ho⟩ := exists_equiv_of_embedCheck he
  let f := homeomorphOfOrderEquiv e ho
  let g := (homotopyEquivOfDismantles dis).trans f.symm.toHomotopyEquiv
  have hg := h.data.agrees.of_homotopyEquiv g
  have : PreconnectedSpace c.Space := (holds_iff_of_cheapCheck hn).mpr rfl
  refine c.realisesWord32_of w hc (iff_of_true hr hrig)
    (iff_of_true (UpperBound.abelianHomeomorphismGroup_of_rigidSpace _) hab) ?_
    (iff_of_true (UpperBound.homeomorphismFixedPointProperty_of_rigidSpace _) hhf)
    (iff_of_false ?_ (by simp [hh])) hz hg hw
  · rw [fixedPointProperty_iff_of_dismantles dis, ← fixedPointProperty_iff, ← hf]
    exact (Homeomorph.fixedPointProperty_iff
      ((finsetCoeHomeomorph _).trans f.symm)).trans (h 19)
  · intro hs
    have := FiniteT0.contractibleSpace_of_admitsHSpaceStructure hs
    exact Bool.false_ne_true
      (hasp.symm.trans (hg.aspherical.mp CWComplexes.contractible_aspherical))

end TopologyByExample.FinitePoset.Code
