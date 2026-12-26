/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.IdealAtCut

/-!
# The stationary-domain P₂₂ dichotomy after the iteration and tree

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

open IdealCase StationaryIdeal

/-- In the last tree extension every P-ideal on a stationary subset of ω₁
has a homogeneous stationary subset of its domain. -/
theorem Campaign.p22 (c : Campaign hg T) (hm : Merging T)
    (hp : PowBound (M.extend _ hg).carrier)
    (hh : IsGeneric (b3SouslinTreePoset T c.last c.souslin) H) :
    StationaryIdeal.InModel ((M.extend _ hg).extend _ hh).carrier := by
  intro S hs hst J hj hi
  by_contra hn
  obtain ⟨E, he, hv, hS, hJ⟩ := reading c.last c.souslin hm hh hs hj
    (tall_of_failure hst hj hi hn)
  obtain ⟨n⟩ := numbers hp
  obtain ⟨δ, hd, x, d, h⟩ := at_cut c E he n
  have hd' := d.toRestriction
  have hguess := hd'.guess
  have hact := h.effect (.inl ⟨_, hguess, d.valid hv⟩) hh
  have hpos := (hact T (subset_genericExtension _ hh.one_mem c.last)
    ((h.tag T).mpr rfl)).1 hguess.mode
  subst T
  have hH : ∀ t ∈ H, t ∈ E.T := fun _ ht ↦ hh.subset ht
  apply hn
  exact hguess.outcome ((souslinTree_aleph1In_eq _ _ _ hh).trans d.lift.one)
    hH (fun _ ↦ mem_genericSet hh.subset)
    (by rw [hd'.same_domain, hS])
    (fun _ h ↦ hJ ▸ ((hd'.mem_ideal hH).mp h).2) hj hi hpos

end TopologyByExample.Forcing.TightIteration
