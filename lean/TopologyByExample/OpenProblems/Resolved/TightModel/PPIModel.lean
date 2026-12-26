/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.SpaceAtCut

/-!
# The small-space principle after the iteration and tree

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection TreePromises LevelSelection CoherentTree

variable {T α β γ δ Ω μ a b e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

/-- Every regular Hausdorff sequentially compact space with basis of
size at most ω₁ and countable spread is compact in the final model. -/
theorem Campaign.smallPPI (c : Campaign hg T) (hm : Merging T)
    (hh : IsGeneric (b3SouslinTreePoset T c.last c.souslin) H)
    (hp : PowBound ((M.extend _ hg).extend _ hh).carrier) :
    SmallCompact.InModel ((M.extend _ hg).extend _ hh).carrier := by
  by_contra hn
  obtain ⟨E, he, hx, hi, hall, hthin⟩ := SpaceCase.reading c.last c.souslin hm hh hp hn
  obtain ⟨δ, hd, x, d, hv, h⟩ := SpaceCase.at_cut c E he hm (hx.trans c.two) (hi.trans c.one) hall
  have hguess := d.guess
  have hact := h.effect (.inr ⟨_, hguess, hv⟩) hh
  have hsc := (hact T (subset_genericExtension _ hh.one_mem c.last)
    ((h.tag T).mpr rfl)).2 hguess.mode
  subst T
  have hH : ∀ t ∈ H, t ∈ E.T := fun _ ht ↦ hh.subset ht
  have hω := (souslinTree_aleph1In_eq _ _ _ hh).trans (c.lift hd).one
  exact hguess.not_thin hω hH (fun _ ↦ mem_genericSet hh.subset) (d.agrees hH).traces hsc hthin

end TopologyByExample.Forcing.TightIteration
