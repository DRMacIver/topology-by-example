/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.CodedStage

/-!
# Surjections from the fixed base and their set-theoretic graphs

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Cardinal Order Record Expr CantorColouring

variable {μ : Cardinal.{0}}

open Forcing

variable {m a g d : Idx (succ μ)} {f : Table (Idx (succ μ))}

theorem key_surjection (hm : #(Iio m) = μ) (hd : m < d) :
    ∃ u, MapsTo u (keys m) (Iio d) ∧ SurjOn u (keys m) (Iio d) := by
  obtain ⟨e⟩ : Nonempty (Iio d ↪ Iio m) := (lt_succ_iff.mp (mk_before d)).trans_eq hm.symm
  let j (i : Iio d) := mark (e i).val
  have hj : Function.Injective j :=
    mark_strict.injective.comp (Subtype.val_injective.comp e.injective)
  let w := Function.extend j (id : Iio d → Iio d) (fun _ ↦ ⟨m, hd⟩)
  refine ⟨fun t ↦ (w t).val, fun t _ ↦ (w t).property, ?_⟩
  intro x hx
  let i : Iio d := ⟨x, hx⟩
  refine ⟨j i, ⟨_, (e i).property, rfl⟩, ?_⟩
  change (w (j i)).val = x
  rw [show w (j i) = i from hj.extend_apply _ _ i]

/-- The graph of a function on ordinal markers. -/
def graphSet (m : Idx (succ μ)) (u : Record (Idx (succ μ)) → Idx (succ μ)) : ZFSet.{0} :=
  ZFSet.range fun i : Iio m ↦
    ZFSet.pair (number i.val).toZFSet (number (u (mark i.val))).toZFSet

variable {u : Record (Idx (succ μ)) → Idx (succ μ)}

theorem graph_mem (hd : m < d) (hu : MapsTo u (keys m) (Iio d))
    (hL : SatisfiesAxLProp (univ : Set ZFSet.{0})) (h : ℵ₀ ≤ μ) :
    graphSet m u ∈ lStage (succ μ).ord :=
  (ordinal_envelope d).pairs hL h (lt_succ_iff.mp (mk_before m))
    (fun i ↦ ordinal_member (lt_trans i.property hd))
    (fun i ↦ ordinal_member (hu ⟨_, i.property, rfl⟩))

theorem Complete.graph_value (hf : Complete f) {x} (hx : x ∈ keys m) (y) :
    ((∃ b, y = mark b) ∧ ZFSet.pair (f x).value (f y).value ∈ graphSet m u) ↔
      y = mark (u x) := by
  obtain ⟨i, hi, rfl⟩ := hx
  constructor
  · rintro ⟨⟨j, rfl⟩, he⟩
    rw [hf.value_mark, hf.value_mark] at he
    obtain ⟨k, hk⟩ := ZFSet.mem_range.mp he
    obtain ⟨hl, hr⟩ := ZFSet.pair_inj.mp hk
    have hil := ordinal_point_inj hl
    have hj := ordinal_point_inj hr
    rw [← hil, hj]
  · rintro rfl
    refine ⟨⟨_, rfl⟩, ?_⟩
    rw [hf.value_mark, hf.value_mark]
    exact ZFSet.mem_range_self (f := fun i : Iio m ↦
      ZFSet.pair (number i.val).toZFSet (number (u (mark i.val))).toZFSet) ⟨i, hi⟩

end TopologyByExample.Approachability
