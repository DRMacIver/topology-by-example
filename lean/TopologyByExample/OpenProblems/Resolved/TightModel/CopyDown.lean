/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Submodels.CountableModel
public import TopologyByExample.OpenProblems.Resolved.TightModel.CaptureModel
public import TopologyByExample.OpenProblems.Resolved.TightModel.MoveMaster

/-!
# Projection of the lower part of a finite list

For a list linked to a representing token, all the entries below
that token have copies in the represented model. They can be
chosen simultaneously without making a new commitment on the
upper part of the list.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

variable {D : Deck V} {x y z a b c d e f i j k p q r u v w m n K L θ h α β δ γ : ZFSet.{u}}

namespace Copies

variable (A : Copies D)

/-- Match the lower list through the cut. -/
structure Projection (K m q r : ZFSet.{u}) : Prop where
  /-- The projected list belongs to the model. -/
  mem : r ∈ K
  /-- It is a condition. -/
  list : r ∈ D.lists
  /-- The projected entries are compatible with every old entry. -/
  joint : ∀ y ∈ r, D.Fits y q
  /-- No heights were added. -/
  back : D.Keeps q r
  /-- Every entry below the cut has been copied. -/
  copy : ∀ x ∈ q, D.ht x ∈ D.ht m → ∃ y ∈ r, D.label x = D.label y ∧ A.same (D.ht m) x y

namespace Represents

variable {A} (H : A.Represents K m)
include H

/-- A projected entry fits the entire external list. -/
theorem projected_fits (hq : q ∈ D.lists) (hm : D.Fits m q)
    (hx : x ∈ q) (hl : D.ht x ∈ D.ht m)
    (hk : y ∈ K) (hy : y ∈ D.X) (he : D.label x = D.label y)
    (hs : A.same (D.ht m) x y) : D.Fits y q := by
  intro z hz
  have hz' := D.entry hq hz
  have high (ht : D.ht m ⊆ D.ht z) := H.above hk hy hz' ht (hm _ hz)
  rcases (D.ordinal hz').mem_trichotomous (D.ordinal H.valid) with h | h | h
  · exact A.relabel (D.entry hq hx) hy hz' he hs (D.ht_sub H.valid hl)
      (D.ht_sub H.valid h) (D.fits hq hx _ hz)
  · exact high (by rw [h])
  exact high (D.ht_sub hz' h)

/-- Project every entry strictly below the representing token. -/
theorem projection (M : PPointLimit.Model V θ K) (hK : D.lists ∈ K)
    (hq : q ∈ D.lists) (hm : D.Fits m q) : ∃ r, A.Projection K m q r := by
  let I := {x | x ∈ q ∧ D.ht x ∈ D.ht m}
  have hfin : I.Finite := (D.mem_lists.mp hq).2.1.subset fun _ h ↦ h.1
  have : Finite I := hfin.to_subtype
  choose f hf hv he hs using fun x : I ↦
    H.project (D.entry hq x.property.1) x.property.2 (D.flip (hm _ x.property.1))
  let r := ZFSet.range f
  have hr : {y | y ∈ r}.Finite := (Set.finite_univ.image f).subset fun _ h ↦ by
    obtain ⟨i, hi⟩ := ZFSet.mem_range.mp h
    exact ⟨i, Set.mem_univ _, hi⟩
  have hrk (y) (hy : y ∈ r) : y ∈ K := by
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hy
    exact hf i
  have joint (y) (hy : y ∈ r) : D.Fits y q := by
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hy
    exact H.projected_fits hq hm i.property.1 i.property.2 (hf i) (hv i) (he i) (hs i)
  refine ⟨r, M.finite_mem hK hr hrk, D.mem_lists.mpr ⟨?_, hr, ?_⟩, joint, ?_, ?_⟩
  · intro y hy
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hy
    exact hv i
  · intro y hy z hz
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hy
    obtain ⟨j, rfl⟩ := ZFSet.mem_range.mp hz
    exact A.relabel (D.entry hq i.property.1) (hv i) (hv j) (he i) (hs i)
      (D.ht_sub H.valid i.property.2)
      (D.ht_sub H.valid (H.height _ (hf j) (hv j)).1)
      (D.flip (joint _ (ZFSet.mem_range.mpr ⟨j, rfl⟩) _ i.property.1))
  · intro y hy
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hy
    exact ⟨_, i.property.1, he i⟩
  intro x hx hl
  let i : I := ⟨x, hx, hl⟩
  exact ⟨_, ZFSet.mem_range.mpr ⟨i, rfl⟩, he i, hs i⟩

end Represents

end Copies

end TopologyByExample.Forcing.LevelSelection
