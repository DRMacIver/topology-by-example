/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.Definability.Choice

/-!
# A bound from unique witnesses

The ground relation need not be functional. It suffices that every
point we need to cover is uniquely identified by some witness. The set
of all points so identified is internal, and internal choice gives an
injection into the witness set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.SmallChange

open ZFSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D Z W : ZFSet.{u}}
variable {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The witness w identifies x uniquely among all members of Z. -/
def Identifies (R : ZFSet.{u} → ZFSet.{u} → Prop) (Z x w : ZFSet.{u}) : Prop :=
  R x w ∧ ∀ y ∈ Z, R y w → y = x

theorem identifies_definable (hZ : Z ∈ M) (hr : Definable2 M R) :
    Definable2 M (Identifies R Z) := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  exact hr.and (DefinablePred.ball_const ht hZ
    ((hr.reindex (fun | 0 => 0 | _ => 2)).imp (DefinablePred.eq hn 0 1)))

theorem unique_cover (hZ : Z ∈ M) (hW : W ∈ M) (hr : Definable2 M R)
    (hd : D ⊆ Z) (he : ∀ x ∈ D, ∃ w ∈ W, Identifies R Z x w) :
    ∃ C ∈ M, D ⊆ C ∧ C ⊆ Z ∧ HasInjectionIn M C W := by
  have hi := identifies_definable hZ hr
  let P (x : ZFSet.{u}) := ∃ w ∈ W, Identifies R Z x w
  have hp : Definable1 M P := DefinablePred.bex_const TransitiveModel.trans hW
    (hi.reindex (fun | 0 => 1 | _ => 0))
  let C := ZFSet.sep P Z
  have hc : C ∈ M := TransitiveModel.sep_mem_of_definable hp hZ
  obtain ⟨g, hg, hf, hs⟩ := exists_selector_of_definable hc hW hi (fun _ h => (mem_sep.mp h).2)
  refine ⟨C, hc, fun x hx => mem_sep.mpr ⟨hd hx, he x hx⟩, sep_subset, g, hg, hf, ?_⟩
  intro x hx y hy w _ hw hw'
  have hu := hs x hx
  have hv := hs y hy
  rw [apply_eq_of_mem (isFunction_of_isFunc hf) hw] at hu
  rw [apply_eq_of_mem (isFunction_of_isFunc hf) hw'] at hv
  exact hv.2 x (sep_subset hx) hu.1

end TopologyByExample.Forcing.Reflection.SmallChange
