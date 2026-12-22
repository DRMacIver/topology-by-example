/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedMotionModels
public import TopologyByExample.Theorems.ArtinianAttachmentModels

/-!
# Moving marked points on finite terminal arms

Copy the status of the attachment point to each new point. A marked
terminal arm has a marked isolated point and a marked closed point.
It also prevents pseudonormality for every size of the omitted fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

open InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {P : X → Prop} {A B H D C : Prop}


open ChainAttachment

variable {ι : Type u} {a : ι → X} {n : ℕ} {m : Fin (n + 1)}

private theorem first_cut (i : ι) (hm : m < ⊤) (h0 : m = 0) :
    ¬IsPreconnected ({arm i m}ᶜ : Set (ChainAttachment a m)) := by
  let U := range (arm i : _ → ChainAttachment a m)
  let V := Uᶜ ∪ {arm i m}
  have hv : IsOpen V := by
    refine ⟨?_, ?_, ?_⟩
    · rw [show old ⁻¹' V = univ by ext; simp [V, U]]
      exact isOpen_univ
    · intro l j k hj hk
      by_cases hl : l = i
      · subst l
        have he := (show arm i k ∉ U ∨ arm i k = arm i m from hk).resolve_left
          (not_not.mpr (mem_range_self _))
        exact Or.inr (congrArg _ ((hj.trans_eq (arm.inj he).2).antisymm (h0 ▸ Fin.zero_le _)))
      exact Or.inl (by simp [U, Ne.symm hl])
    intro l _
    by_cases hl : l = i
    · subst l; exact Or.inr rfl
    exact Or.inl (by simp [U, Ne.symm hl])
  intro hp
  obtain ⟨z, hz, hu, ht⟩ := hp U V (open_arm _) hv
    (fun z _ ↦ or_iff_not_imp_left.mpr fun h ↦ Or.inl h)
    ⟨arm i ⊤, fun he ↦ hm.ne (arm.inj he).2.symm, mem_range_self _⟩
    ⟨old (a i), by simp, Or.inl (by simp [U])⟩
  exact hz (ht.resolve_left (not_not.mpr hu))

/-- The first point of an arm is isolated and nonclosed. -/
theorem first_arm (i : ι) :
    IsOpen ({arm i 0} : Set (ChainAttachment a m)) ∧
      ¬IsClosed ({arm i 0} : Set (ChainAttachment a m)) := by
  constructor
  · have hi : Iic (0 : Fin (n + 1)) = {0} := by
      ext j
      exact ⟨fun h ↦ le_antisymm h (Fin.zero_le _), fun h ↦ (show j = 0 from h).le⟩
    simpa [hi] using open_segment (a := a) (m := m) i 0
  intro h
  have he : (old (a i) : ChainAttachment a m) = arm i 0 :=
    (below i (Fin.zero_le _)).mem_closed h (mem_singleton _)
  contradiction

/-- A marked tip and the old part witness the marked cone obstruction. -/
theorem arm_conflict {Q : ChainAttachment a m → Prop} (i : ι) (hm : m < ⊤)
    (hi : Q (arm i ⊤)) : Conflict Q := by
  have ht : IsClosed ({arm i ⊤} : Set (ChainAttachment a m)) := arm_isClosed.mpr ⟨rfl, hm⟩
  have he (z : ChainAttachment a m) (hz : arm i ⊤ ⤳ z) : z = arm i ⊤ :=
    hz.mem_closed ht (mem_singleton _)
  refine ⟨arm i 0, arm i ⊤, old (a i), arm_spec.mpr ⟨rfl, le_top⟩, below i (Fin.zero_le _),
    by rw [ht.closure_eq]; exact countable_singleton _, fun z hz ↦ (he z hz).symm ▸ hi, ?_⟩
  rintro ⟨z, hz, hx⟩
  exact no_spec _ _ _ ((he z hz) ▸ hx)

/-- Mark all points of an arm exactly when the attachment point is marked. -/
@[expose] def armMarks (P : X → Prop) : ChainAttachment a m → Prop := P ∘ project

variable [ArtinianSpace X] [T0Space X] [Finite ι]

/-- Terminal arms on a space with moving marks, without closed points or
cuts. One connecting position produces a marked cut if the base is connected. -/
theorem terminal_marks (hn : ¬HasClosedPoint X) (hc : ¬HasCutPoint X) (hm : m < ⊤)
    (ha : ∀ i j, a i ⤳ a j → i = j)
    (hp : ∀ f : X ≃ₜ X, ∃ s : Equiv.Perm ι, ∀ i, f (a i) = a (s i))
    (f : Marks P A B H D C) (hi : ∃ i, P (a i)) :
    let Q := armMarks (a := a) (m := m) P
    Marks Q True True True (∀ i, P (a i)) (PreconnectedSpace X ∧ m = 0) ∧
      Extension P Q ∧ Conflict Q := by
  obtain ⟨i, hi⟩ := hi
  obtain ⟨he, hw⟩ := attached (preserves_of_no_closed hm hn) ha hp f
  obtain ⟨x, hx⟩ := f.omitted
  have ht (j : ι) : IsClosed ({arm j ⊤} : Set (ChainAttachment a m)) :=
    arm_isClosed.mpr ⟨rfl, hm⟩
  have ht' (z : ChainAttachment a m) (hz : IsClosed ({z} : Set (ChainAttachment a m))) :
      ∃ j : ι, z = arm j ⊤ := by
    cases z with
    | old x => exact (hn ⟨x, old_isClosed.mp hz⟩).elim
    | arm j k => exact ⟨j, congrArg _ (arm_isClosed.mp hz).1⟩
  refine ⟨⟨⟨old x, hx⟩, hw, ⟨arm i 0, (first_arm i).1, (first_arm i).2, fun _ ↦ hi⟩,
    fun _ _ _ ↦ trivial, iff_of_true ⟨arm i ⊤, ht i, hi⟩ trivial, ?_, ?_, ?_⟩, he,
    arm_conflict i hm hi⟩
  · refine iff_of_true ?_ trivial
    intro x y z hxy hxz hy _ hz _
    obtain ⟨j, rfl⟩ := ht' _ hy
    obtain ⟨k, rfl⟩ := ht' _ hz
    obtain ⟨l, rfl⟩ := hxy.mem_open (open_arm j) (mem_range_self ⊤)
    rw [(arm_spec.mp hxz).1]
  · refine ⟨fun h i ↦ h _ (ht i), ?_⟩
    intro h z hz
    obtain ⟨j, rfl⟩ := ht' _ hz
    exact h j
  constructor
  · rintro ⟨hh, z, hz, _⟩
    refine ⟨(properties (a := a) (m := m)).2.2.2.2.1.mp hh, ?_⟩
    exact (Fin.zero_le m).eq_or_lt.elim Eq.symm fun h ↦
      (ChainAttachment.no_cut (a := a) h hn hc ⟨z, hz⟩).elim
  rintro ⟨_, h⟩
  exact ⟨preconnected, arm i m, first_cut i hm h, hi⟩

end TopologyByExample.MarkedFibres.Moving
