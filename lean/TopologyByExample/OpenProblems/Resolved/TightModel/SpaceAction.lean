/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Action
public import TopologyByExample.OpenProblems.Resolved.TightModel.SelectionSize

/-!
# Answering the space request

A failure of countable spread in the extension by the selection
order and the tree gives an uncountable set of columns isolated
by the bits of the argument.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}


open LevelSelection TreePromises SmallCompact

variable {x T a t h : ZFSet.{u}} {ψ : ZFFormula} {H : Set ZFSet.{u}}

/-- A solution in the candidate class at a prefix. -/
def Available (M : CTM.{u}) (ψ : ZFFormula) (x : ZFSet.{u}) :=
  ∃ Q : ForcingPoset M.carrier, Q.one = ∅ ∧ IsPicIn M.carrier Q ∧
    HasInjectionIn M.carrier Q.P (aleph2In M.carrier) ∧
    ∀ G, ∀ hg : IsGeneric Q G, Action ψ (M.extend _ hg).carrier (genericSet Q G) x

/-- Correctness of the guessed table for a space name. -/
structure SpaceGuess (D : Reading V) (x : ZFSet.{u}) : Prop where
  /-- The actual argument is internal. -/
  mem : x ∈ V
  /-- Tree tag. -/
  tag : Marked x D.T
  /-- Space mode. -/
  mode : ¬ flag x
  /-- Exactly the points are active. -/
  active : ∀ a, bit x a (aleph1In V) D.T ↔ a ∈ D.X
  /-- Each ordinary bit labels an actual incidence. -/
  openAt : ∀ a ∈ D.X, ∀ i ∈ aleph1In V, ∀ t ∈ D.T,
    bit x a i t ↔ i ∈ D.I ∧ ZFSet.pair t (ZFSet.pair i a) ∈ D.R

namespace SpaceGuess

variable {D : Reading V} {E : Reading M.carrier}

/-- Incidences on the branch are exactly the indicated bits. -/
theorem path (d : SpaceGuess D x) (hG : ∀ t ∈ G, t ∈ D.T)
    (hh : ∀ t, t ∈ h ↔ t ∈ G) (ha : a ∈ D.X) (hi : i ∈ aleph1In V) :
    onPath h x a i ↔ i ∈ D.I ∧ D.InOpen G a i := by
  constructor
  · rintro ⟨t, ht, hbit⟩
    have htg := (hh t).mp ht
    obtain ⟨hi', h⟩ := (d.openAt a ha i hi t (hG t htg)).mp hbit
    exact ⟨hi', t, htg, h⟩
  rintro ⟨hi', t, ht, h⟩
  exact ⟨t, (hh t).mpr ht, (d.openAt a ha i hi t (hG t ht)).mpr ⟨hi', h⟩⟩

/-- A discrete witness to failure of the thinness test realizes the requested effect. -/
theorem realizes (d : SpaceGuess D x) {W : Set ZFSet.{u}} [TransitiveModel W]
    (hind : D.I ⊆ aleph1In V) (hω : aleph1In W = aleph1In V) (hG : ∀ t ∈ G, t ∈ D.T)
    (hh : ∀ t, t ∈ h ↔ t ∈ G) (hthin : ¬ ThinAt W ZFSet.omega D.X (D.basis G)) :
    Scattered W h x D.T := by
  unfold ThinAt at hthin
  push Not at hthin
  obtain ⟨A, ha, hs, hd, hn⟩ := hthin
  unfold Scattered
  rw [hω]
  refine ⟨A, ha, hn, fun a ha ↦ ⟨(d.active a).mpr (hs ha), ?_⟩⟩
  obtain ⟨U, hu, hx, hu'⟩ := hd a ha
  obtain ⟨i, hi, rfl⟩ := D.basis_index hu
  refine ⟨i, hind hi, (d.path hG hh (hs ha) (hind hi)).mpr
    ⟨hi, (ZFSet.mem_sep.mp hx).2⟩, fun b hb h' ↦ hu' b hb ?_⟩
  exact ZFSet.mem_sep.mpr ⟨hs hb, ((d.path hG hh (hs hb) (hind hi)).mp h').2⟩

/-- A valid space guess obliges the iteration to act. -/
theorem available (d : SpaceGuess E x) (hc : CHIn M.carrier) (hb : PowBound M.carrier)
    (hv : E.Valid) (hψ : Interprets.{u} ψ Effect) : Available M ψ x := by
  obtain ⟨Q⟩ := E.selects hc hv
  refine ⟨_, rfl, Q.pic, SelectionSize.bound Q hb, fun G hg ↦ ?_⟩
  obtain ⟨hs, hsol⟩ := E.solves hv Q G hg
  let N := M.extend Q.poset hg
  have hω := proper_preserves_aleph1 M _ Q.proper hg
  have hn : M.carrier ⊆ N.carrier := subset_genericExtension _ hg.one_mem
  refine (action_iff N hψ (hn E.tree) (hn d.mem) d.tag).mpr ⟨hs, fun H hh ↦ ?_⟩
  have hd : E.Traces H E.X (E.basis H) :=
    ⟨fun _ h ↦ h, fun i hi ↦ ⟨_, E.mem_basis hi, fun _ ha ↦
      ZFSet.mem_sep.trans (and_iff_right ha)⟩⟩
  refine effect_of d.tag (fun hf ↦ (d.mode hf).elim) fun _ ↦ ?_
  exact d.realizes hv.indices ((souslinTree_aleph1In_eq N _ _ hh).trans hω)
    (fun _ h ↦ hh.subset h) (fun _ ↦ mem_genericSet hh.subset)
    (hsol N (Set.Subset.refl _) hω _ hs H hh _ _ hd)

end SpaceGuess

end TopologyByExample.Forcing.TightIteration
