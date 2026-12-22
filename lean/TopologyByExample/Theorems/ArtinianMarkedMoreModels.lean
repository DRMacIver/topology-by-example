/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.ArtinianMarkedMore
import Mathlib.Tactic.NormNum

/-!
# Marking comparable endpoints of a finite space

A single open or closed point can be retained in a disconnected
space by choosing a strict comparable pair. If there is a failure
of collectionwise Hausdorffness we can locate the retained closed
point so that pseudonormality still fails.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

variable [T0Space X] [Finite X]

/-- Prescribed isolated and closed points over a finite non-discrete T₀
space without a focal or cut point. There is no connectedness assumption. -/
theorem realize_strict (hd : ¬DiscreteTopology X) (hn : ¬HasFocalPoint X)
    (hc : ¬HasCutPoint X) {κ : Cardinal.{u}} (hk : 3 ≤ κ) (A B : Prop) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Realizes X Y κ A B ∧
      ¬VanDouwenDSpace Y ∧
      (LocallyInjectivelyPathConnectedSpace Y ↔ 𝔠 ≤ κ ∧ ¬A) ∧
      (¬ CollectionwiseHausdorffSpace X → B → ¬PseudonormalSpace Y) := by
  classical
  have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
  obtain ⟨a, b, c, ha, hb, hcl, hab, hne, hcb, hac⟩ := choose_strict hd hn
  have hna : ¬IsClosed ({a} : Set X) :=
    fun ha' ↦ hne.symm (hab.mem_closed ha' (mem_singleton a))
  have hnb : ¬IsOpen ({b} : Set X) :=
    fun hb' ↦ hne (hab.mem_open hb' (mem_singleton b))
  obtain ⟨Y, t, p, m, h, hs, hr, hm⟩ :=
    with_marks (fun x ↦ (A ∧ x = a) ∨ (B ∧ x = b)) (lt_of_lt_of_le (by norm_num) hk)
  have ho (x : X) (hx : IsOpen ({x} : Set X)) : m x = 1 ↔ A ∧ x = a := by
    have hx' : x ≠ b := fun e ↦ hnb (e ▸ hx)
    simp [hs, hx']
  have hclosed (x : X) (hx : IsClosed ({x} : Set X)) : m x = 1 ↔ B ∧ x = b := by
    have hx' : x ≠ a := fun e ↦ hna (e ▸ hx)
    simp [hs, hx']
  have hc' : m c ≠ 1 := fun he ↦ hcb (((hclosed c hcl).mp he).2)
  obtain ⟨hl, hf, he⟩ := size h hm ⟨c, hr c hc'⟩
  have hp := paths h ha hna (fun hA ↦ (ho a ha).mpr ⟨hA, rfl⟩)
    (fun x hx he ↦ ((ho x hx).mp he).1) (hm a) hr
  refine ⟨Y, t, ⟨⟨h.quotientHomeomorph⟩, hl, hf, he, ?_, ?_,
    iff_of_false (no_cut h hc) hc, ?_, nonabelian h (x := c) ((hr c hc').symm ▸ hk), ?_, ?_,
    fun h₁ h₂ ↦ hp.mpr ⟨h₁, h₂⟩⟩, not_dSpace h hcl hc', hp, ?_⟩
  · rw [h.endpoints.1]
    exact ⟨fun ⟨x, hx, h₁⟩ ↦ ((ho x hx).mp h₁).1,
      fun hA ↦ ⟨a, ha, (ho _ ha).mpr ⟨hA, rfl⟩⟩⟩
  · rw [h.endpoints.2]
    exact ⟨fun ⟨x, hx, h₁⟩ ↦ ((hclosed x hx).mp h₁).1,
      fun hB ↦ ⟨b, hb, (hclosed _ hb).mpr ⟨hB, rfl⟩⟩⟩
  · constructor
    · intro hfix
      obtain ⟨x, -, hx⟩ := h.hfpp_iff.mp hfix (Homeomorph.refl _) (fun _ ↦ rfl)
      exact ((hs x).mp hx).imp And.left And.left
    rintro (hA | hB)
    · exact fixed_of_open h ha fun x hx ↦ by simp [ho x hx, hA]
    exact fixed_of_closed h hb fun x hx ↦ by simp [hclosed x hx, hB]
  · apply h.collectionwiseHausdorff_iff.mpr
    intro x y z _ _ hy h₁ hz h₂
    exact ((hclosed y hy).mp h₁).2.trans ((hclosed z hz).mp h₂).2.symm
  · intro hu hB
    apply pseudo h
    intro x hx
    rw [hr x fun he' ↦ hB (((hclosed x hx).mp he').1)]
    exact hu
  intro hbad hB
  apply not_pseudo h hab (hac hbad) hb hcl hcb
  rw [(hclosed b hb).mpr ⟨hB, rfl⟩]
  exact one_le_aleph0

end TopologyByExample.MarkedFibres
