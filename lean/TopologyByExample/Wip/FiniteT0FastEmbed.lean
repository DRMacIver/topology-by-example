/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastPerm
public import TopologyByExample.Slices.FiniteT0.DismantleCode

/-!
# Column certificates for embeddings of finite orders

Compare the order on a labelled subset with the source order one column at
a time. Preservation and reflection of the order already imply injectivity
by antisymmetry, so no pairwise comparison of labels is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Code

/-- Use equally wide rows for both matrices, with extra zero columns on the source side. -/
def packedEmbedding (c k : Code) (g : List ℕ) (t : ℕ) : Bool :=
  let a := packRows c.n k.rows
  let b := packRows c.n (g.map c.row)
  let mask := packRows c.n (List.replicate k.n 1)
  Nat.beq g.length k.n && Nat.ble k.n c.n &&
    allIdx (fun _ v ↦ Nat.blt v c.n) g 0 &&
    Nat.beq (orIdx (fun _ e ↦ 2 ^ e) g 0) t &&
    allIdx (fun i v ↦ Nat.beq ((a >>> i) &&& mask) ((b >>> v) &&& mask)) g 0

theorem embedCheck_of_packed {c k : Code} {g : List ℕ} {t : ℕ}
    (h : c.packedEmbedding k g t = true) : c.embedCheck k g t = true := by
  simp only [packedEmbedding, Bool.and_eq_true, Nat.beq_eq, Nat.ble_eq] at h
  obtain ⟨⟨⟨⟨hlen, hle⟩, hlt⟩, hor⟩, hc⟩ := h
  have he (j : ℕ) (hj : j < k.rows.length) (i : ℕ) (hi : i < g.length) :
      bit k.rows[j] i = bit (c.row (g.getD j 0)) g[i] := by
    have hi' : i < c.n := lt_of_lt_of_le (hlen ▸ hi : i < k.n) hle
    have hv := Nat.blt_eq.mp (allIdx_eq_true.mp hlt i hi)
    have hm : j < (List.replicate k.n 1).length := by simpa using (show j < k.n from hj)
    have hb : j < (g.map c.row).length := by rw [List.length_map, hlen]; exact hj
    have eq := Nat.eq_of_beq_eq_true (allIdx_eq_true.mp hc i hi)
    have eq' := congrArg (fun m : ℕ ↦ m.testBit (j * c.n)) eq
    have mask : (packRows c.n (List.replicate k.n 1)).testBit (j * c.n) = true := by
      simpa using packRows_bit (show 0 < c.n by omega) hm
    rw [bit_eq_testBit, bit_eq_testBit, List.getD_eq_getElem _ _ (show j < g.length by
      rw [hlen]; exact hj)]
    simpa only [Nat.testBit_and, mask, Bool.and_true, Nat.testBit_shiftRight, Nat.zero_add,
      packRows_bit hi' hj, packRows_bit hv hb, List.getElem_map] using eq'
  have below (i j : ℕ) (hi : i < g.length) (hj : j < g.length) (eq : g[i] = g[j]) :
      (⟨i, hlen ▸ hi⟩ : k.Space) ≤ ⟨j, hlen ▸ hj⟩ := by
    have hj' : j < k.n := hlen ▸ hj
    change (k.row j).testBit i = true
    rw [k.row_eq_getElem hj', ← bit_eq_testBit, he j hj' i hi, eq, ← he j hj' j hj,
      bit_eq_testBit, ← k.row_eq_getElem hj']
    exact le_refl (⟨j, hj'⟩ : k.Space)
  simp only [embedCheck, Bool.and_eq_true, Nat.beq_eq]
  refine ⟨⟨⟨⟨hlen, hlt⟩, hor⟩, ?_⟩, ?_⟩
  · apply allIdx_eq_true.mpr
    intro i hi
    apply allIdx_eq_true.mpr
    intro j hj
    simp only [Nat.zero_add, Bool.or_eq_true, Nat.beq_eq, Bool.not_eq_eq_eq_not, Bool.not_true]
    by_cases eq : g[i] = g[j]
    · have heq := le_antisymm (below i j hi hj eq) (below j i hj hi eq.symm)
      exact Or.inl (congrArg (fun a : k.Space ↦ a.val) heq)
    · exact Or.inr (Bool.eq_false_iff.mpr (fun h ↦ eq (Nat.beq_eq.mp h)))
  · apply allIdx_eq_true.mpr
    intro j hj
    apply allIdx_eq_true.mpr
    intro i hi
    rw [Nat.zero_add, Nat.zero_add, beq_iff_eq]
    exact he j hj i hi

end TopologyByExample.FinitePoset.Code
