/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.UnitCube
import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
import TopologyByExample.Theorems.CompactHausdorffClasses

/-!
# A compact inverse semigroup beyond Corson with Eberlein Clifford part

The units form a full Cantor cube. In contrast, the centralizer of
the idempotents embeds into a product of lines with finite support.
Use one coordinate to distinguish the full identity and one for each
pair to record a singleton identity within that pair.

Here the maximal Clifford semigroup means the centralizer of the
idempotents, as in Banakh and Bokalo, *On cardinal invariants and
metrizability of topological inverse semigroups* (2003), pp. 4–5.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch57To70

namespace TopologyByExample.OpenProblems.Resolved.IsolatedArrows

open Piece

private def code : Piece → ℕ
  | .left => 1
  | .right => 2
  | _ => 0

private theorem zero_full (x : Piece) : full x = true → code x = 0 := by
  cases x <;> decide

private theorem recover (x y : Piece) : x * x = x → y * y = y →
    (full x).toNat = (full y).toNat → code x = code y → x = y := by
  cases x <;> cases y <;> decide

private def coord (i : Option ℝ) (x : C) : ℕ :=
  match i with
  | .none => (full (x.val.val 0)).toNat
  | .some j => code (x.val.val j)

private theorem continuous_coord (i : Option ℝ) : Continuous (coord i) := by
  have h (j : ℝ) : Continuous (fun x : C => x.val.val j) :=
    (continuous_apply j).comp (continuous_subtypeVal.comp continuous_subtypeVal)
  cases i with
  | none =>
    exact (show Continuous (fun y : Piece => (full y).toNat) from
      continuous_of_discreteTopology).comp (h 0)
  | some j => exact (show Continuous code from continuous_of_discreteTopology).comp (h j)

private noncomputable def encode (x : C) (i : Option ℝ) : ℝ := coord i x

private theorem injective : Function.Injective encode := by
  intro x y he
  have h (i : Option ℝ) : coord i x = coord i y := Nat.cast_injective (R := ℝ) (congrFun he i)
  refine Subtype.ext (Subtype.ext (funext fun i => recover _ _
    (idem_coordinate x i) (idem_coordinate y i) ?_ (h (.some i))))
  rw [x.val.property.1 i 0, y.val.property.1 i 0]
  exact h .none

private theorem small (x : C) (ε : ℝ) (hε : 0 < ε) :
    {i | ε ≤ |encode x i|}.Finite := by
  let A := {i : ℝ | code (x.val.val i) ≠ 0}
  have ha : A.Subsingleton := by
    intro i hi j hj
    by_contra hne
    rcases x.val.property.2 i j (Ne.symm hne) with h | h | h
    · exact hi (zero_full _ h)
    · exact hi (by rw [h]; rfl)
    · exact hj (by rw [h]; rfl)
  apply ((ha.finite.image Option.some).insert (.none : Option ℝ)).subset
  rintro (_ | i) hi
  · exact mem_insert _ _
  refine mem_insert_of_mem _ (mem_image_of_mem _ ?_)
  intro h
  have hz : encode x (.some i) = 0 := by simp [encode, coord, h]
  exact hε.not_ge (by simpa only [hz, abs_zero] using (show ε ≤ |encode x (.some i)| from hi))

private theorem eberlein_part : EberleinCompactSpace C := by
  have := compact_part
  have hc : Continuous encode := continuous_pi fun i =>
    (show Continuous (fun n : ℕ => (n : ℝ)) from
      continuous_of_discreteTopology).comp (continuous_coord i)
  exact ⟨inferInstance, inferInstance, Option ℝ, encode,
    (hc.isClosedEmbedding injective).isEmbedding, small⟩

private def swapBit : Bool → Piece
  | false => .both
  | true => .flip

private theorem swapBit_full (b : Bool) : full (swapBit b) = true := by cases b <;> rfl

private def perm (x : ℝ → Bool) : T :=
  ⟨fun i => swapBit (x i), fun i j => (swapBit_full (x i)).trans (swapBit_full (x j)).symm,
    fun i _ _ => Or.inl (swapBit_full (x i))⟩

private theorem perm_embedding : IsEmbedding perm := by
  have hc : Continuous perm := by
    apply Continuous.subtype_mk
    exact continuous_pi fun i =>
      (show Continuous swapBit from continuous_of_discreteTopology).comp (continuous_apply i)
  refine (hc.isClosedEmbedding ?_).isEmbedding
  intro x y he
  have hi : Function.Injective swapBit := by
    intro a b
    cases a <;> cases b <;> decide
  exact funext fun i => hi (congrFun (congrArg Subtype.val he) i)

private theorem large_swaps : ¬ CorsonCompactSpace T := by
  intro h
  obtain ⟨_, _, Γ, e, he, hs⟩ := h.out
  exact CantorCubeContinuum.not_corsonCompactSpace ⟨inferInstance, inferInstance, Γ,
    e ∘ perm, he.comp perm_embedding, fun x => hs (perm x)⟩

/-- TBE-OP-3775. The large group of units prevents Corson compactness. -/
public theorem op3775 : ¬ LvivCompactInverseSemigroupCorsonFromClifford := by
  have := eberlein_part
  exact fun h => large_swaps (h T compactSwaps CompactHausdorff.eberleinCompact_corsonCompact)

/-- TBE-OP-3776. The Clifford part is Eberlein but the semigroup is not. -/
public theorem op3776 : ¬ LvivCompactInverseSemigroupEberleinFromClifford := by
  intro h
  have := h T compactSwaps eberlein_part
  exact large_swaps CompactHausdorff.eberleinCompact_corsonCompact

end TopologyByExample.OpenProblems.Resolved.IsolatedArrows
