/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles

/-!
# Varying the size of the power set of the first uncountable cardinal

The optional collapse changes just one entry of the profile. It adds no sequences of
length `ω₁`. Keeping this fact in the conclusion lets us transport further properties
whether or not the model contains a Souslin tree. In general a last step could also be
forcing with a Souslin tree, which does add such a sequence.

The original argument with a Souslin tree was written by Claude (Anthropic's AI model).
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile

/-- From any profile with `𝔠 = ℵ₂ < 2^ℵ₁`, realise either size of `2^ℵ₁` over the same reals
and sequences of length `ω₁`. -/
theorem UniverseProfile.Holds.choosePower {v : UniverseProfile} {W : CTM.{u}}
    (h : v.Holds W.carrier) (hv : v.largePower = true) (hc : ContinuumEqAleph2In W.carrier)
    (power : Bool) :
    ∃ N, LastStep W N ∧ NoNewAleph1Sequences W.carrier N.carrier ∧
      ({v with largePower := power} : UniverseProfile).Holds N.carrier := by
  cases power
  · obtain ⟨G, hG, -⟩ := exists_generic W (powerCollapsePoset W.carrier) (ForcingPoset.one_mem_P _)
    exact ⟨W.extend _ hG, .collapse hG, collapseAleph2_noNewAleph1Sequences W _ hG,
      h.powerCollapse hv hc hG⟩
  · refine ⟨W, .refl, ⟨subset_rfl, fun _ _ _ hf _ ↦ hf⟩, ?_⟩
    rwa [← hv]

variable {s b d c n B P : Bool}

/-- Specialisation to a cell with a Souslin tree. -/
theorem exists_withTree_noNewAleph1Sequences (power : Bool)
    (W : CTM.{u}) (h : (withTree true s b d c n B P).Cell W.carrier)
    (hT : ExistsBinarySouslinTreeIn W.carrier) (hc : ContinuumEqAleph2In W.carrier) :
    ∃ N, LastStep W N ∧ NoNewAleph1Sequences W.carrier N.carrier ∧
      (withTree power s b d c n B P).Holds N.carrier :=
  (holds_of_power h hT).choosePower rfl hc power

/-- The no-`Q`-set profiles, parametrised by the size of `2^ℵ₁` and the presence of a Souslin
tree. The last seven arguments agree with `withTree` and `withoutTree`. -/
@[expose] def UniverseProfile.withoutQSet (power tree s b d c n B P : Bool) : UniverseProfile :=
  { withTree power s b d c n B P with souslinHypothesis := !tree }

/-- Choose the power-set size after fixing the cardinal characteristics and the tree value. -/
theorem InvariantValues.exists_withoutQSet {tree : Bool} {W : CTM.{u}}
    (h : InvariantValues W.carrier s b d c n B P) (hc : ContinuumEqAleph2In W.carrier)
    (hp : ¬ PowerAleph1EqContinuumIn W.carrier) (ht : tree ↔ ExistsBinarySouslinTreeIn W.carrier)
    (power : Bool) :
    ∃ N, LastStep W N ∧ NoNewAleph1Sequences W.carrier N.carrier ∧
      (withoutQSet power tree s b d c n B P).Holds N.carrier := by
  have hQ : ¬ ExistsQSetIn W.carrier := fun hQ ↦ hp hQ.powerAleph1EqContinuumIn
  have hW : (withoutQSet true tree s b d c n B P).Holds W.carrier := by
    refine holds_of_cell ?_ ?_ (iff_of_true rfl hQ) (tower hQ) rfl rfl
    · obtain ⟨a, b, c, d, e, f, g, i, j⟩ := h.cell_withTree true hc (iff_of_true rfl hp)
      exact ⟨a, b, c, d, e, f, g, i, j⟩
    · simp [withoutQSet, ← ht]
  exact hW.choosePower rfl hc power

end TopologyByExample.Forcing
