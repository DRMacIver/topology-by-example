/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Joint.Recipe

/-!
# Two individual recipes with no joint generic

Ask of two conditions whether they belong to the generic. The pair
is realizable exactly when the conditions are compatible. In Cohen
forcing choose two incompatible conditions. Either positive answer
separately admits a strict recipe, but their joint meet vanishes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Joint

open ZFSet

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {p q : ZFSet.{u}}
  {G : Set ZFSet.{u}} (hp : p ∈ P.P) (hq : q ∈ P.P)

/-- Ask positively for a specified condition to lie in the generic. -/
def hit : Request P :=
  .ofNames (.mem 0 1) ((P.checkName (trans P.P_mem hp)).cons fun _ ↦ P.genericName)

theorem hit_holds (hg : IsGeneric P G) : (hit hp).Holds G ↔ p ∈ G := by
  change val G (check P.one p) ∈ val G (gDot P.P P.one) ↔ _
  rw [val_check hg.one_mem, val_gDot hg.toIsFilter, mem_genericSet hg.subset]

theorem hit_value : (hit hp).value = P.atCondition hp := by
  forcing_ext G hg [hit_holds hp hg]

theorem hit_pair_iff : value [hit hp, hit hq] ≠ ⊥ ↔ P.Compat p q := by
  rw [value_cons, value_singleton, hit_value, hit_value, ForcingPoset.inf_atCondition_ne_bot_iff]

theorem hit_next (h : P.Splits) : M.Next (Endpoint [hit hp]) := by
  rw [next_iff, strict_value_of_splits _ h, value_singleton, hit_value]
  exact fun he => RO.principal_ne_bot (P.cond p hp) (congrArg Subtype.val he)

/-- Two positive requests can each admit a strict recipe over the very
same ground while their joint certificate is zero. -/
theorem separate_not_joint (h : P.Splits) :
    ∃ r s : Request P, r.sign = true ∧ s.sign = true ∧
      M.Next (Endpoint [r]) ∧ M.Next (Endpoint [s]) ∧
      value [r, s] = ⊥ ∧ ¬ ∃ G, IsGeneric P G ∧ Holds [r, s] G := by
  obtain ⟨_, ha, _, hb, _, _, hn⟩ := h _ P.one_mem_P
  have he := not_ne_iff.mp (mt (hit_pair_iff ha hb).mp hn)
  exact ⟨hit ha, hit hb, rfl, rfl, hit_next ha h, hit_next hb h, he,
    fun hs => (value_ne_bot_iff_exists_generic _).mpr hs he⟩

theorem cohen_separate_not_joint (M : CTM.{u}) :
    let P := cohenPoset M.carrier omega omega_mem
    ∃ r s : Request P, r.sign = true ∧ s.sign = true ∧
      M.Next (Endpoint [r]) ∧ M.Next (Endpoint [s]) ∧
      value [r, s] = ⊥ ∧ ¬ ∃ G, IsGeneric P G ∧ Holds [r, s] G :=
  separate_not_joint (cohenPoset_splits omega_mem (zfNat_mem_omega 0))

end TopologyByExample.Forcing.Joint
