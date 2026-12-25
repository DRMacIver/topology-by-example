/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Joint.Semantics
public import TopologyByExample.Forcing.Boolean.Strict
import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# Making strictness one more signed request

A generic yields a proper extension precisely when its set of
conditions is missing from the original ground. Ask for this by a
single negated membership formula involving the canonical name for
the generic. On a splitting poset this leaves the joint value unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Joint

open ZFSet

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
  {p : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Ask whether the generic is absent from the ground powerset of
the forcing conditions. -/
def strict (P : ForcingPoset M) : Request P where
  sign := false
  formula := .mem 0 1
  env := envCons (gDot P.P P.one) (fun _ => check P.one (powersetIn M P.P))
  mem
    | 0 => gDot_mem P
    | _ + 1 => check_mem P.one_mem (powersetIn_mem P.P_mem)
  name
    | 0 => isName_gDot P.one_mem_P
    | _ + 1 => isName_check P.one_mem_P _

theorem strict_holds_iff_new (hg : IsGeneric P G) :
    (strict P).Holds G ↔ genericSet P G ∉ M := by
  change (¬ val G (gDot P.P P.one) ∈ val G (check P.one (powersetIn M P.P))) ↔ _
  rw [val_gDot hg.toIsFilter, val_check hg.one_mem, mem_powersetIn P.P_mem]
  have hs : genericSet P G ⊆ P.P := fun _ he => hg.subset ((mem_genericSet hg.subset).mp he)
  rw [and_iff_left hs]

theorem strict_holds_iff (hg : IsGeneric P G) :
    (strict P).Holds G ↔ M ⊂ genericExtension M P.P G := by
  rw [strict_holds_iff_new hg]
  exact ⟨fun hn => ⟨subset_genericExtension P hg.one_mem, fun h =>
    hn (h (genericSet_mem_genericExtension P hg.toIsFilter))⟩, fun hs he =>
    hs.2 (genericExtension_subset_of_mem P hg.subset (Set.Subset.refl M) he)⟩

variable {V : CTM.{u}} {Q : ForcingPoset V.carrier} (rs : List (Request Q))

theorem strict_value_iff :
    value (strict Q :: rs) ≠ ⊥ ↔
      ∃ G, ∃ hg : IsGeneric Q G, V.carrier ⊂ (V.extend Q hg).carrier ∧ Holds rs G := by
  rw [value_ne_bot_iff_exists_generic]
  constructor
  · rintro ⟨G, hg, hs⟩
    rw [holds_cons, strict_holds_iff hg] at hs
    exact ⟨G, hg, hs⟩
  · rintro ⟨G, hg, hs⟩
    exact ⟨G, hg, (holds_cons _ _).mpr ⟨(strict_holds_iff hg).mpr hs.1, hs.2⟩⟩

theorem strict_value_of_splits (h : Q.Splits) : value (strict Q :: rs) = value rs := by
  apply ForcingPoset.eq_of_point
  intro G hg
  rw [point_value _ hg, point_value _ hg, holds_cons,
    and_iff_right ((strict_holds_iff_new hg).mpr (h.not_mem hg))]

end TopologyByExample.Forcing.Joint
