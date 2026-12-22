/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAttachmentCuts
public import TopologyByExample.Theorems.ArtinianMarkedCutBase

/-!
# Locating the cut points of a chain attachment

A preceding point at every closed point makes exactly those closed
points cuts. For terminal attachments over a space without closed
points only the first member of an arm can be a cut.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.ChainAttachment

open MarkedFibres.InfiniteBase

universe u

variable {X ι : Type u} [TopologicalSpace X] {a : ι → X} {n : ℕ} {m : Fin (n + 1)}

private theorem puncture_links [PreconnectedSpace X] (hc : ¬HasCutPoint X)
    (p : ChainAttachment a m) (hmark : ∀ i, ∃ x, old x ≠ p ∧ a i ⤳ x)
    (harm : ∀ i j, arm i j ≠ p → arm i 0 ≠ p) :
    IsPreconnected ({p}ᶜ : Set (ChainAttachment a m)) := by
  let D := (old : X → ChainAttachment a m) ⁻¹' {p}ᶜ
  have hd : IsPreconnected D := by
    cases p with
    | old x =>
      rw [show D = {x}ᶜ by ext; simp [D]]
      exact by_contra fun h ↦ hc ⟨x, h⟩
    | arm i j =>
      rw [show D = univ by ext; simp [D]]
      exact isPreconnected_univ
  refine preconnected_of_links (image_preimage_subset _ _)
    (hd.image _ old_closed.continuous.continuousOn) ?_
  rintro (x | ⟨i, j⟩) hz
  · exact ⟨_, hz, _, mem_image_of_mem _ (show x ∈ D from hz), specializes_rfl, specializes_rfl⟩
  obtain ⟨x, hx, hs⟩ := hmark i
  exact ⟨arm i 0, harm i j hz, _, mem_image_of_mem _ (show x ∈ D from hx),
    arm_spec.mpr ⟨rfl, Fin.zero_le _⟩, across.mpr ⟨Fin.zero_le _, hs⟩⟩

private theorem puncture_mark [Nontrivial X] (i : ι) (hi : IsClosed ({a i} : Set X)) :
    ¬IsPreconnected ({old (a i)}ᶜ : Set (ChainAttachment a (0 : Fin 1))) := by
  obtain ⟨x, hx⟩ := exists_ne (a i)
  let U := range (arm i : _ → ChainAttachment a (0 : Fin 1))
  let V := Uᶜ ∩ ({old (a i)} : Set (ChainAttachment a (0 : Fin 1)))ᶜ
  have hv : IsOpen V := by
    refine ⟨?_, ?_, ?_⟩
    · rw [show old ⁻¹' V = {a i}ᶜ by ext; simp [V, U]]
      exact hi.isOpen_compl
    · intro l j k _ hk
      exact (show k = j by omega) ▸ hk
    intro l hl
    have hn : i ≠ l := fun h ↦ hl.2 (h ▸ rfl)
    simp [V, U, hn]
  intro hp
  obtain ⟨z, _, hu, ht⟩ := hp U V (open_arm _) hv
    (fun z hz ↦ or_iff_not_imp_left.mpr fun h ↦ ⟨h, hz⟩)
    ⟨arm i 0, by simp, mem_range_self _⟩ ⟨old x, by simp [hx], by simp [V, U, hx]⟩
  exact ht.1 hu

/-- By adding one predecessor to each closed point of a nontrivial
connected space without cuts, the cut points become exactly the
closed points. -/
theorem closed_cuts [PreconnectedSpace X] [Nontrivial X] (hc : ¬HasCutPoint X)
    (hm : ∀ i, IsClosed ({a i} : Set X)) (ha : ∀ x : X, IsClosed ({x} : Set X) → ∃ i, a i = x) :
    ClosedCuts (ChainAttachment a (0 : Fin 1)) := by
  intro p
  constructor
  · intro hp
    by_contra hn
    apply hp
    apply puncture_links hc
    · intro i
      exact ⟨a i, fun he ↦ hn (he ▸ old_isClosed.mpr (hm i)), specializes_rfl⟩
    intro i j h
    exact (show j = 0 by omega) ▸ h
  cases p with
  | old x =>
    intro h
    obtain ⟨i, rfl⟩ := ha x (old_isClosed.mp h)
    exact puncture_mark i (hm _)
  | arm i j =>
    intro h
    exact ((arm_isClosed.mp h).2.ne (by omega)).elim

/-- In the absence of closed points and cut points in the old space,
any cut of an attachment is the first point of one of its chains. -/
theorem isolated_cuts [PreconnectedSpace X] (hc : ¬HasCutPoint X) (hn : ¬HasClosedPoint X) :
    IsolatedCuts (ChainAttachment a m) := by
  intro p hp
  have hmark (i : ι) : ∃ x, old x ≠ p ∧ a i ⤳ x := by
    by_cases ha : old (a i) = p
    · by_contra! ht
      apply hn
      refine ⟨a i, isClosed_of_closure_subset fun x hx ↦ ?_⟩
      exact old.inj ((not_not.mp (fun he ↦ ht x he (specializes_iff_mem_closure.mpr hx))).trans
        ha.symm)
    exact ⟨a i, ha, specializes_rfl⟩
  have hfirst : ∃ i, arm i 0 = p := by
    by_contra! h
    exact hp (puncture_links hc p hmark (fun i _ _ ↦ h i))
  obtain ⟨i, rfl⟩ := hfirst
  constructor
  · have hi : Iic (0 : Fin (n + 1)) = {0} := by
      ext j
      exact ⟨fun h ↦ le_antisymm h (Fin.zero_le _), fun h ↦ (show j = 0 from h).le⟩
    simpa [hi] using open_segment (a := a) (m := m) i 0
  intro h
  have he : (old (a i) : ChainAttachment a m) = arm i 0 :=
    (below i (Fin.zero_le _)).mem_closed h (mem_singleton _)
  contradiction

end TopologyByExample.ChainAttachment
