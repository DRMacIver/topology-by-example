/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DualLabels
public import Mathlib.Topology.Homotopy.Contractible
import all TopologyByExample.Theorems.LabelCover
import all TopologyByExample.Theorems.PartialLabels
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Contracting finite partial labellings with the lower topology

Move the labels one position to the right and put the identity at zero.
Each label appears at its new position just as it leaves its old one, with
both positions occupied at the instant of transfer. The final labelling
restricts to the identity at zero, giving the last part of the contraction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.DualLabels

open LabelCover (cut cut_pos cut_lt_one)
open PartialLabels (cut_succ_lt)

variable {G : Type*}

private def positions (x : Total G) : Set ℕ :=
  insert 0 ({n | x.val n ≠ none} ∪ Nat.succ '' {n | x.val n ≠ none})

private theorem positions_finite (x : Total G) : (positions x).Finite :=
  (x.finite.union (x.finite.image Nat.succ)).insert 0

private theorem closed_test {X : Type*} [TopologicalSpace X] {U : Set X}
    (h : IsClosed U) (x : X) : ∀ᶠ y in 𝓝 x, y ∈ U → x ∈ U := by
  by_cases hx : x ∈ U
  · exact Eventually.of_forall fun _ _ ↦ hx
  filter_upwards [h.isOpen_compl.mem_nhds hx] with y hy using fun he ↦ (hy he).elim

variable [One G]

private def shifted (x : Total G) : ℕ → Option G
  | 0 => some 1
  | n + 1 => x.val n

private def entry (t : I) (x : Total G) (n : ℕ) : Option G :=
  if t.val ≤ cut (n + 1) then x.val n
  else if cut n ≤ t.val then shifted x n else none

private theorem entry_some (t : I) (x : Total G) (n : ℕ) (a : G) :
    entry t x n = some a ↔
      (t.val ≤ cut (n + 1) ∧ x.val n = some a) ∨ (cut n ≤ t.val ∧ shifted x n = some a) := by
  by_cases h : t.val ≤ cut (n + 1)
  · simp [entry, h, not_le.mpr (h.trans_lt (cut_succ_lt n))]
  by_cases h' : cut n ≤ t.val <;> simp [entry, h, h']

private theorem mem_positions {t : I} {x : Total G} {n : ℕ} (h : entry t x n ≠ none) :
    n ∈ positions x := by
  unfold entry at h
  split at h
  · exact Or.inr (Or.inl h)
  split at h
  · cases n with
    | zero => exact mem_insert _ _
    | succ n => exact Or.inr (Or.inr ⟨n, h, rfl⟩)
  exact (h rfl).elim

private def move (z : I × Total G) : Total G where
  val := entry z.1 z.2
  nonblank := by
    obtain ⟨n, a, ha⟩ := z.2.nonblank
    rcases le_total z.1.val (cut (n + 1)) with h | h
    · exact ⟨n, a, (entry_some ..).mpr (.inl ⟨h, ha⟩)⟩
    · exact ⟨n + 1, a, (entry_some ..).mpr (.inr ⟨h, ha⟩)⟩
  finite := (positions_finite z.2).subset fun _ h ↦ mem_positions h

private theorem entry_mono (t : I) {x y : Total G} (h : Restricts y x)
    (n : ℕ) (a : G) (ha : entry t y n = some a) : entry t x n = some a := by
  rw [entry_some] at ha ⊢
  rcases ha with ⟨ht, ha⟩ | ⟨ht, ha⟩
  · exact .inl ⟨ht, h n a ha⟩
  refine .inr ⟨ht, ?_⟩
  cases n with
  | zero => exact ha
  | succ n => exact h n a ha

private theorem entry_near (z : I × Total G) (n : ℕ) :
    ∀ᶠ w in 𝓝 z, ∀ a, entry w.1 z.2 n = some a → entry z.1 z.2 n = some a := by
  have hc : Continuous (fun w : I × Total G ↦ w.1.val) :=
    continuous_subtypeVal.comp continuous_fst
  filter_upwards [closed_test (isClosed_le hc (continuous_const (y := cut (n + 1)))) z,
    closed_test (isClosed_le (continuous_const (y := cut n)) hc) z] with w h₁ h₂
  intro a ha
  rw [entry_some] at ha ⊢
  exact ha.imp (fun h ↦ ⟨h₁ h.1, h.2⟩) fun h ↦ ⟨h₂ h.1, h.2⟩

private theorem continuous_move : Continuous (move (G := G)) := by
  apply continuous_def.mpr
  intro U hu
  refine isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
  have ht : ∀ᶠ w in 𝓝 z, ∀ n ∈ positions z.2, ∀ a,
      entry w.1 z.2 n = some a → entry z.1 z.2 n = some a :=
    (eventually_all_finite (positions_finite z.2)).mpr fun n _ ↦ entry_near z n
  have hx : ∀ᶠ w in 𝓝 z, Restricts w.2 z.2 :=
    ((open_principal z.2).preimage continuous_snd).mem_nhds (mem_principal z.2)
  filter_upwards [ht, hx] with w hw hy
  apply (isOpen_iff.mp hu) (move z) hz
  intro n a ha
  have he := entry_mono w.1 hy n a ha
  exact hw n (mem_positions (t := w.1) (by rw [he]; simp)) a he

/-- Shifting right frees position zero for the identity. Keeping only
that label then contracts the entire space. -/
theorem contractible : ContractibleSpace (Total G) := by
  let f : C(Total G, Total G) :=
    ⟨fun x ↦ move (1, x), continuous_move.comp (continuous_const.prodMk continuous_id)⟩
  have hm : (ContinuousMap.id (Total G)).Homotopic f := by
    refine ⟨⟨⟨move, continuous_move⟩, ?_, fun _ ↦ rfl⟩⟩
    intro x
    apply Total.ext
    funext n
    change entry 0 x n = x.val n
    simp [entry, (cut_pos _).le]
  have he : (ContinuousMap.const (Total G) (first G)).Homotopic f := by
    apply SpecializationContractions.homotopic_of_specializes
    intro x
    apply specializes_iff.mpr
    rintro (_ | n) a ha
    · exact (entry_some 1 x 0 a).mpr (.inr ⟨(cut_lt_one 0).le, ha⟩)
    · change none = some a at ha
      cases ha
  exact (contractible_iff_id_nullhomotopic _).mpr ⟨first G, hm.trans he.symm⟩

end TopologyByExample.DualLabels
