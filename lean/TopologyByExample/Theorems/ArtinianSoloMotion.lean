/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianSoloActions
public import TopologyByExample.Theorems.ArtinianTwinMotion
public import TopologyByExample.Theorems.ArtinianActionEquiv

/-!
# Moving only points of a single branch

Mark the points moved in the branch. No isolated, closed or cut point
of the full space is marked.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.Branches

universe u

open MarkedFibres.Moving

variable {X T : Type u} [TopologicalSpace X] [TopologicalSpace T] {x : X}

private theorem tip_not_cut [PreconnectedSpace X] (i : PUnit.{u + 1}) (t : T) :
    IsPreconnected ({tip i t}ᶜ : Set (Solo x T)) := by
  refine ChainAttachment.preconnected_of_links ?_
    (isPreconnected_univ.image _ old_closed.continuous.continuousOn) ?_
  · rintro _ ⟨_, _, rfl⟩
    simp
  rintro (z | j | ⟨j, y⟩) hz
  · exact ⟨_, hz, _, mem_image_of_mem _ (mem_univ z), specializes_rfl, specializes_rfl⟩
  · exact ⟨_, hz, _, mem_image_of_mem _ (mem_univ x), specializes_rfl, to_mark j⟩
  exact ⟨joint j, by simp, _, mem_image_of_mem _ (mem_univ x), to_tip _ _, to_mark _⟩

/-- Finiteness and torsion of the branch group give the same upper bounds
for the full group. The moved points give controlled marks missing every
isolated, closed and cut point. -/
theorem solo_marks [Finite X] [PreconnectedSpace X] [T0Space X] [RigidSpace X]
    [Nonempty T] [AbelianHomeomorphismGroup T] (ht : ¬HasClosedPoint T)
    {g : T ≃ₜ T} (hg : FixedByAll g) (hne : g ≠ Homeomorph.refl T)
    (hx : IsClosed ({x} : Set X)) :
    (FiniteHomeomorphismGroup T → FiniteHomeomorphismGroup (Solo x T)) ∧
    (TorsionHomeomorphismGroup T → TorsionHomeomorphismGroup (Solo x T)) ∧
    ∃ P : Solo x T → Prop, Marks P False False True False False ∧
      MarkedFibres.Controlled P ∧ ({t | g t = t}.Finite → {z | ¬P z}.Finite) ∧
      (¬TorsionHomeomorphismGroup T → Nonperiodic P) := by
  have : CompactSpace X := ⟨(toFinite _).isCompact⟩
  obtain ⟨F, hold, hj, ht'⟩ := solo_actions ht x
  let f := F g
  let i := PUnit.unit.{u + 1}
  have hf : FixedByAll f := by
    intro e
    obtain ⟨d, rfl⟩ := F.surjective e
    rintro (y | j | ⟨j, t⟩) h
    · exact hold _ _
    · exact hj _ _
    rw [ht']
    exact congrArg (tip j) (hg d _ (tip.inj ((ht' _ _ _).symm.trans h)).2)
  have hne' : f ≠ Homeomorph.refl (Solo x T) := by
    change F g ≠ 1
    rw [← F.map_one, F.injective.ne_iff]
    exact hne
  have hc (z : Solo x T) (hz : IsClosed ({z} : Set (Solo x T))) : f z = z := by
    cases z with
    | old y => exact hold _ _
    | joint j => exact hj _ _
    | tip j t => exact (no_closed_tip ht specializes_rfl hz).elim
  have : AbelianHomeomorphismGroup (Solo x T) :=
    HomeoGroups.abelian_of_iso F inferInstance
  have ho : IsClosed ({old x} : Set (Solo x T)) := by
    rw [← image_singleton]
    exact old_closed.isClosedMap _ hx
  refine ⟨fun h ↦ ?_, HomeoGroups.torsion_of_iso F, active f,
    ⟨⟨old x, not_not.mpr (hold _ _)⟩,
      ⟨f, hne', active_iff hf f, fun _ h ↦ h⟩, ⟨joint i, open_joint i, ?_, False.elim⟩,
      ?_, iff_of_false (fun ⟨z, hz, h⟩ ↦ h (hc z hz)) id,
      iff_of_true (fun _ _ _ _ _ hz h ↦ (h (hc _ hz)).elim) trivial,
      iff_of_false (fun h ↦ h (old x) ho (hold _ _)) id, ?_⟩,
    active_controlled hf, ?_, ?_⟩
  · have := h.out
    exact ⟨Finite.of_surjective F F.surjective⟩
  · intro h
    have he : (old x : Solo x T) = joint i := (to_mark i).mem_closed h (mem_singleton _)
    contradiction
  · rintro (y | j | ⟨j, t⟩) hz hm
    · exact hm (hold _ _)
    · exact hm (hj _ _)
    have he : (joint j : Solo x T) = tip j t := (to_tip j t).mem_open hz (mem_singleton _)
    contradiction
  · refine iff_of_false ?_ id
    rintro ⟨_, (y | j | ⟨j, t⟩), hi, hm⟩
    · exact hm (hold _ _)
    · exact hm (hj _ _)
    exact hi (tip_not_cut j t)
  · intro h
    refine (((finite_range old).union (finite_range joint)).union (h.image (tip i))).subset ?_
    rintro (y | j | ⟨⟨⟩, t⟩) hz
    · exact Or.inl (Or.inl (mem_range_self _))
    · exact Or.inl (Or.inr (mem_range_self _))
    exact Or.inr ⟨t, (tip.inj ((ht' _ _ _).symm.trans (not_not.mp hz))).2, rfl⟩
  intro hn
  by_contra hp
  exact hn (HomeoGroups.torsion_of_iso F.symm
    ⟨fun d ↦ by_contra fun h ↦ hp ⟨d, active_iff hf d, h⟩⟩)

end TopologyByExample.Branches
