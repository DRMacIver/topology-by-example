/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.SouslinExtension.Cardinals
public import TopologyByExample.OpenProblems.Resolved.TightModel.Labels
public import TopologyByExample.OpenProblems.Resolved.TightModel.TallTest
public import TopologyByExample.OpenProblems.Resolved.TightModel.Truth

/-!
# A single valid ideal reading from one branch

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

variable {T α β γ δ Ω μ a b d e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

open TreeTrace IdealRead StationaryIdeal
namespace IdealCase
variable {J v s F Z : ZFSet.{u}} {K : Set ZFSet.{u}}

/-- Validity on all branches follows from validity on all branches
generic over a larger model in which the tree remains Souslin. -/
theorem valid_of_larger {N : CTM.{u}} (E : Data M.carrier) (l : M.carrier ⊆ N.carrier)
    (hs : IsBinarySouslinTreeIn N.carrier E.T)
    (h : ∀ K, ∀ hk : IsGeneric (b3SouslinTreePoset E.T (l E.tree) hs) K,
      Tall (M.extend _ (restrict_generic l E.tree E.souslin hk)).carrier
        (E.domain K) (E.ideal K)) : E.Valid := by
  have h0 := b2_empty_mem_souslinTree E.souslin
  intro H hh
  have h' := Through.all_branches (F := Tall) l E.tree E.souslin hs uniform
    (Through.name_mem E.tree aleph1In_mem E.points) (Through.name_mem E.tree pool_mem E.sets)
    (Through.named h0) (Through.named h0) (fun K hk ↦ by
      rw [Through.value (T := E.T) hk.one_mem (fun _ h ↦ hk.subset h),
        Through.value (T := E.T) hk.one_mem (fun _ h ↦ hk.subset h)]
      exact h K hk) hh
  rw [Through.value (T := E.T) hh.one_mem (fun _ h ↦ hh.subset h),
    Through.value (T := E.T) hh.one_mem (fun _ h ↦ hh.subset h)] at h'
  exact h'

/-- Transport the assertion across an equality of extensions. -/
theorem tall_eq (he : V = W) (h : Tall V S J) : Tall W S J := by
  subst W
  exact h

/-- Use one cone of correctness and the change of prefix to obtain
a globally valid name agreeing with the original values. -/
theorem reading (ht : T ∈ M.carrier) (hs : IsBinarySouslinTreeIn M.carrier T) (hm : Merging T)
    (hh : IsGeneric (b3SouslinTreePoset T ht hs) H)
    (hS : S ∈ (M.extend _ hh).carrier) (hJ : J ∈ (M.extend _ hh).carrier)
    (h : Tall (M.extend _ hh).carrier S J) :
    ∃ E : Data M.carrier, E.T = T ∧ E.Valid ∧ E.domain H = S ∧ E.ideal H = J := by
  have hsub : S ⊆ aleph1In M.carrier := souslinTree_aleph1In_eq M ht hs hh ▸ h.1.1
  have hj : J ⊆ pool M.carrier := fun _ ha ↦ old hh (trans hJ ha) (h.2.1.1 _ ha).2
    (fun _ hi ↦ hsub ((h.2.1.1 _ ha).1 hi))
  obtain ⟨X, hx, rfl⟩ := labels hh aleph1In_mem hS hsub
  obtain ⟨Y, hy, rfl⟩ := labels hh pool_mem hJ hj
  have h0 := b2_empty_mem_souslinTree hs
  obtain ⟨v, hv, hcone⟩ := Through.cone (F := Tall) uniform
    (Through.name_mem ht aleph1In_mem hx) (Through.name_mem ht pool_mem hy)
    (Through.named h0) (Through.named h0) hh (by
      rw [Through.value (T := T) hh.one_mem (fun _ h ↦ hh.subset h),
        Through.value (T := T) hh.one_mem (fun _ h ↦ hh.subset h)]
      exact h)
  have hv' : v ∈ T := hh.subset hv
  let E : Data M.carrier := ⟨T, _, _, ht, Through.pull_mem ht hv' aleph1In_mem hx,
    Through.pull_mem ht hv' pool_mem hy, hs, hm, Through.sub,
    fun _ _ _ ht h _ ↦ Through.persistent ht h⟩
  have he {K L : Set ZFSet.{u}} (d : Through.Shift T v K L)
      (hk : IsGeneric E.treePoset K) (hl : IsGeneric E.treePoset L) :
      E.domain K = traceOf (aleph1In M.carrier) X L ∧
        E.ideal K = traceOf (pool M.carrier) Y L :=
    ⟨d.trace (fun _ h ↦ hk.subset h) (fun _ h ↦ hl.subset h),
      d.trace (fun _ h ↦ hk.subset h) (fun _ h ↦ hl.subset h)⟩
  obtain ⟨K, hk, _, d, _⟩ := Through.shift ht hs hm hv' hh
  have heq := he d hh hk
  rw [d.same hv] at heq
  refine ⟨E, rfl, ?_, heq⟩
  intro K hk
  obtain ⟨L, hl, hvL, d, hw⟩ := Through.shift ht hs hm hv' hk
  have hgood := hcone L hl hvL
  rw [Through.value (T := T) hl.one_mem (fun _ h ↦ hl.subset h),
    Through.value (T := T) hl.one_mem (fun _ h ↦ hl.subset h)] at hgood
  rw [(he d hk hl).1, (he d hk hl).2]
  exact tall_eq hw hgood

end IdealCase

end TopologyByExample.Forcing.TightIteration
