/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Ray

/-!
# Compact labels for successive turns of the ray

Each successive unit of the ray has two labels, its initial height and its
residue modulo three. At the limiting triod all three residues occur.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped Fin.CommRing

/-- A unit arc of the ray, or one of three limiting edges. -/
abbrev Block := {b : unitInterval × L //
  b.1.val = 0 ∨ ∃ k : ℕ, b.1.val = z k ∧ b.2 = (k : L)}

/-- Height label of a block. -/
def R (b : Block) : ℝ := b.val.1.val

/-- Residue label of a block. -/
def I (b : Block) : L := b.val.2

theorem R_c : Continuous R := continuous_subtypeVal.comp continuous_subtypeVal.fst

theorem I_c : Continuous I := continuous_subtypeVal.snd

/-- The block at time `k`. -/
def block (k : ℕ) : Block :=
  ⟨(⟨z k, z_mem (by positivity)⟩, k), Or.inr ⟨k, rfl, rfl⟩⟩

/-- The limiting edge labelled `i`. -/
def rim (i : L) : Block := ⟨(0, i), Or.inl rfl⟩

@[simp] theorem R_block (k : ℕ) : R (block k) = z k := rfl
@[simp] theorem I_block (k : ℕ) : I (block k) = k := rfl
@[simp] theorem R_rim (i : L) : R (rim i) = 0 := rfl
@[simp] theorem I_rim (i : L) : I (rim i) = i := rfl

theorem block_cases (b : Block) : R b = 0 ∨ ∃ k, b = block k :=
  b.property.imp_right fun ⟨k, h1, h2⟩ => ⟨k, Subtype.ext (Prod.ext (Subtype.ext h1) h2)⟩

/-- The two nonzero barycentric weights along the indicated edge of the triangle. -/
def weights (i : L) (u : unitInterval) : V := arm i (1 - (u : ℝ)) + arm (i + 1) u

theorem weights_c (i : L) : Continuous (weights i) :=
  ((arm_c i).comp (continuous_const.sub continuous_subtypeVal)).add
    ((arm_c _).comp continuous_subtypeVal)

instance : CompactSpace Block := by
  change CompactSpace ↥{b : unitInterval × L | b.1.val = 0 ∨
    ∃ k : ℕ, b.1.val = z k ∧ b.2 = (k : L)}
  apply isCompact_iff_compactSpace.mp
  apply IsClosed.isCompact
  let C (n : ℕ) : Set (unitInterval × L) :=
    {b | b.1.val ≤ z n} ∪ range (fun k : Fin n => (block k.val).val)
  have hc (n) : IsClosed (C n) :=
    (isClosed_le (continuous_subtypeVal.comp continuous_fst) continuous_const).union
      (finite_range _).isClosed
  convert! isClosed_iInter hc using 1
  ext b
  rw [mem_iInter]
  constructor
  · rintro (h | ⟨k, hk, hi⟩) n
    · exact Or.inl (h.trans_le (z_mem (by positivity : 0 ≤ (n : ℝ))).1)
    · rcases lt_or_ge k n with hkn | hkn
      · exact Or.inr ⟨⟨k, hkn⟩, Prod.ext (Subtype.ext hk.symm) hi.symm⟩
      · exact Or.inl (hk.trans_le (z_anti.antitoneOn
          (show 0 ≤ (n : ℝ) by positivity) (by change 0 ≤ (k : ℝ); positivity)
          (Nat.cast_le.mpr hkn)))
  · intro h
    by_cases hz : b.1.val = 0
    · exact Or.inl hz
    have ht : Tendsto (fun n : ℕ => z n) atTop (𝓝 0) := by
      simpa only [z, add_comm (1 : ℝ), one_div] using
        (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
    obtain ⟨n, hn⟩ := (ht.eventually
      (gt_mem_nhds (lt_of_le_of_ne b.1.property.1 (Ne.symm hz)))).exists
    obtain ⟨k, rfl⟩ := (h n).resolve_left hn.not_ge
    exact (block k.val).property

end TopologyByExample.OpenProblems.Solutions.TbeOp0928
