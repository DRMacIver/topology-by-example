/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Mix
public import TopologyByExample.Forcing.TreeIteration.FusionStage
import TopologyByExample.Forcing.Proper.CountableWitnesses

/-!
# Internal formation of the mixed function

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreeIterMix

variable [TreeIteration.{u}]

/-- Data for countably many possible tails above a chosen prefix. -/
structure Data (M : CTM.{u}) {δ β : ZFSet.{u}}
    (hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (p r A f : ZFSet.{u}) : Prop where
  sub : δ ⊆ β
  hp : p ∈ (csIterPoset M (TreeIteration.spec M) hβ).P
  hr : (csIterPoset M (TreeIteration.spec M) hδ).Le r (restrict p δ)
  hA : A ∈ M.carrier
  hc : IsCountableIn M.carrier (ran f)
  ha : (csIterPoset M (TreeIteration.spec M) hδ).IsAntichain A
  hd : IsPredenseBelow (csIterPoset M (TreeIteration.spec M) hδ) A r
  hf : f ∈ M.carrier
  hfun : ZFSet.IsFunc A (csIterPoset M (TreeIteration.spec M) hβ).P f
  hres : ∀ a ∈ A, (csIterPoset M (TreeIteration.spec M) hδ).Le a (restrict (apply f a) δ)
  hle : ∀ a ∈ A, (csIterPoset M (TreeIteration.spec M) hβ).Le (apply f a) p

/-- The underlying choice of a mixture for the tail names. -/
abbrev Selected (M : CTM.{u}) := CSIterMix.Selected (TreeIteration.spec M)

variable {M : CTM.{u}} {δ β p r A f q : ZFSet.{u}}
  {hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  (H : Data M hδ hβ p r A f)

/-- An antichain of exact restrictions works when the antichain itself is countable. -/
theorem Data.of_countable (hδβ : δ ⊆ β)
    (hp : p ∈ (csIterPoset M (TreeIteration.spec M) hβ).P)
    (hr : (csIterPoset M (TreeIteration.spec M) hδ).Le r (restrict p δ))
    (hA : A ∈ M.carrier) (hc : IsCountableIn M.carrier A)
    (ha : (csIterPoset M (TreeIteration.spec M) hδ).IsAntichain A)
    (hd : IsPredenseBelow (csIterPoset M (TreeIteration.spec M) hδ) A r)
    (hf : f ∈ M.carrier) (hfun : ZFSet.IsFunc A (csIterPoset M (TreeIteration.spec M) hβ).P f)
    (hres : ∀ a ∈ A, restrict (apply f a) δ = a)
    (hle : ∀ a ∈ A, (csIterPoset M (TreeIteration.spec M) hβ).Le (apply f a) p) :
    Data M hδ hβ p r A f := by
  refine ⟨hδβ, hp, hr, hA, countable_ran_of_isFunction hf (isFunction_of_isFunc hfun) ?_,
    ha, hd, hf, hfun, ?_, hle⟩
  · rw [dom_eq_of_isFunc hfun]
    exact hc
  intro a h
  rw [hres a h]
  exact .refl (ha.1 h)

include H in
/-- The data for countable-range mixing without any protected levels. -/
theorem Data.core : CSIterMix.Data (TreeIteration.spec M) hδ hβ r A f :=
  ⟨H.sub, H.hr.mem_left, H.hA, H.hc, H.ha, H.hd, H.hf, H.hfun, H.hres⟩

end TopologyByExample.Forcing.TreeIterMix
