/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.ThinBranchStatement
public import TopologyByExample.Spaces.ThinBranchBasic
public import TopologyByExample.Forcing.CohenSymmetry.Maps
public import TopologyByExample.Forcing.Ambient.Ordinals

/-!
# Presentations of alphabets and sparse families

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.ThinBranch

open Cardinal CohenSymmetry TopologyByExample.ThinBranch

theorem coding (I : Type) : ∃ a, Nonempty (Coding I a) := by
  let o := (#I).ord
  have h : #I = #o.ToType := by rw [mk_toType, card_ord]
  obtain ⟨e⟩ := Cardinal.eq.mp h
  exact ⟨_, ⟨Coding.ofInjection
    (Subtype.val_injective.comp ((toZFSetOrderIso o).injective.comp e.injective))⟩⟩

variable {I : Type} {a : ZFSet.{0}} (e : Coding I a)

theorem count_iff (S : Set I) :
    HasInjectionIn Set.univ (e.image S) ZFSet.omega ↔ S.Countable := by
  rw [(e.restrict S).injection_iff Coding.naturals]
  change #S ≤ #ℕ ↔ _
  rw [mk_nat, le_aleph0_iff_set_countable]

theorem counted {S : ZFSet.{0}} (hs : S ⊆ a) (h : HasInjectionIn Set.univ S ZFSet.omega) :
    (e.pre S).Countable :=
  (count_iff e _).mp (by rw [e.image_pre hs]; exact h)

theorem image_mono {B S : Set I} (h : B ⊆ S) : e.image B ⊆ e.image S := by
  intro x hx
  obtain ⟨y, rfl⟩ := (e.restrict B).onto _ hx
  exact e.mem_image.mpr (h y.property)

theorem pre_sub {B : Set I} {S : ZFSet.{0}} (h : e.image B ⊆ S) : B ⊆ e.pre S :=
  fun _ hx ↦ h (e.mem_image.mpr hx)

theorem candidates_iff (D : Set (Set I)) :
    Candidates Set.univ ZFSet.omega a (e.power.image D) ↔
      Infinite I ∧ D ⊆ candidates I := by
  unfold Candidates
  rw [Coding.naturals.injection_iff e]
  constructor
  · rintro ⟨⟨u⟩, h⟩
    refine ⟨Infinite.of_injective u u.injective, fun b hb ↦ ?_⟩
    obtain ⟨-, ⟨i, hi, hi'⟩, hc⟩ := h _ (e.power.mem_image.mpr hb)
    obtain ⟨j, rfl⟩ := e.onto _ hi
    exact ⟨(count_iff e _).mp hc, j, e.mem_image.mp hi'⟩
  rintro ⟨hinf, h⟩
  refine ⟨⟨Infinite.natEmbedding I⟩, fun x hx ↦ ?_⟩
  obtain ⟨b, rfl⟩ := (e.power.restrict D).onto _ hx
  obtain ⟨hc, i, hi⟩ := h b.property
  exact ⟨e.image_sub _, ⟨_, e.mem i, e.mem_image.mpr hi⟩, (count_iff e _).mpr hc⟩

theorem few_iff (D : Set (Set I)) :
    Few Set.univ ZFSet.omega a (e.power.image D) ↔ Sparse D := by
  constructor
  · intro h S hs
    obtain ⟨A, -, ha, ht⟩ := h _ (Set.mem_univ _) (e.image_sub _) ((count_iff e S).mpr hs)
    let d := Coding.small A
    obtain ⟨u⟩ := (d.injection_iff Coding.naturals).mp ha
    let F := {b ∈ D | b ⊆ S}
    choose g hg using fun b : F ↦ d.onto _
      (ht _ (e.power.mem_image.mpr b.property.1) (image_mono e b.property.2))
    have hi : Function.Injective g := by
      intro x y hxy
      exact Subtype.ext (e.power.inj ((hg x).symm.trans ((congrArg d.enc hxy).trans (hg y))))
    exact Set.countable_coe_iff.mp ((u.injective.comp hi).countable)
  intro h S _ hs hc
  let F := {b ∈ D | b ⊆ e.pre S}
  refine ⟨_, Set.mem_univ _, (count_iff e.power F).mpr (h _ (counted e hs hc)), ?_⟩
  intro x hx
  obtain ⟨b, rfl⟩ := (e.power.restrict D).onto _ hx
  exact fun hb ↦ e.power.mem_image.mpr ⟨b.property, pre_sub e hb⟩

end TopologyByExample.Forcing.ThinBranch
