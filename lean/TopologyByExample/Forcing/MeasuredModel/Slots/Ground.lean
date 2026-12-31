/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Slots.Construction

/-!
# Recursing with independent digits

A later stage eventually honours each of the earlier votes and so escapes the corresponding
slalom. The resulting ground system has the original avoidance and test properties as well
as tagged slaloms and identifiable values.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MeasuredModel.Slots

open RandomGuess TransitiveModel CreatureQSet MeasuredQSet PartitionTight Filter

variable {G G' A B : Set ℕ} {V : Set ZFSet.{u}} [TransitiveModel V] {ι r : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ}

/-- The condition on the slalom required by the measured tree argument. -/
theorem Record.tagged (h : Record G A) : Tagged (slalom A) := by
  choose d hd using h.reports
  have he : slalom A = fun q ↦ slit q (radix q * slot (row A 3) q + d q) :=
    funext fun q ↦ Set.ext fun v ↦ (h.cover q v).trans (covered_iff (hd q))
  rw [he]
  exact Slots.tagged _

/-- A record eventually misses the slalom of any stage among the inputs, and always
misses its own. -/
theorem Record.misses (h : Record G A) (h' : Record G' B)
    (he : B = A ∨ ∃ n, row G n = B) :
    ∀ᶠ q in atTop, ∀ v ∈ row (row A 2) q, v ∉ slalom B q := by
  obtain ⟨j, hj⟩ : ∃ j, entry G (row A 3) j = row B 3 := by
    rcases he with rfl | ⟨n, hn⟩
    · exact ⟨0, by simp [entry]⟩
    · exact ⟨n + 1, by simp [entry, hn]⟩
  have hf := eventually_first G (row A 3) j
  rw [hj] at hf
  filter_upwards [hf] with q hq v hv hs
  obtain ⟨r, hr⟩ := h'.reports q
  apply (covered_iff hr).mp ((h'.cover q v).mp hs)
  exact Or.inr ((carries_iff (slot_le _ _) hr.1).mpr
    ((h.fits q v hv).2 _ (slot_le _ _) _ (hq r hr)))

/-- A measured ground family with independent digit assignments. -/
structure Ground (V : Set ZFSet.{u}) [TransitiveModel V] (ι r : ZFSet.{u})
    (U : ZFSet.{u} → Set ℕ) : Prop extends IsBase V ι r U where
  records : ∀ α ∈ aleph1In V, ∃ G, Record G (U α) ∧ ∀ β ∈ α, ∃ n, row G n = U β

/-- **The ground family exists under CH.** -/
theorem exists_ground (hCH : CHIn V) : ∃ ι r U, Ground V ι r U := by
  obtain ⟨ι, r, U, h, hr⟩ := exists_isBase_of hCH definable_record (fun _ ↦ exists_record)
    (fun h ↦ h.toStageData) (fun h h' ↦ h.misses h')
  exact ⟨ι, r, U, h, hr⟩

namespace Ground

variable {α β : ZFSet.{u}}

theorem tagged (h : Ground V ι r U) (hα : α ∈ aleph1In V) : Tagged (slalom (U α)) := by
  obtain ⟨_, h, -⟩ := h.records α hα
  exact h.tagged

/-- The identifying reals are all different. -/
theorem distinct (h : Ground V ι r U) (ha : α ∈ aleph1In V) (hb : β ∈ aleph1In V)
    (hne : α ≠ β) : row (U α) 3 ≠ row (U β) 3 := by
  have ho := isOrdinal_aleph1In (M := V)
  rcases (ho.mem ha).mem_trichotomous (ho.mem hb) with hlt | he | hlt
  · obtain ⟨G, hg, he⟩ := h.records β hb
    obtain ⟨n, hn⟩ := he _ hlt
    exact (hn ▸ hg.fresh.ne n).symm
  · exact (hne he).elim
  · obtain ⟨G, hg, he⟩ := h.records α ha
    obtain ⟨n, hn⟩ := he _ hlt
    exact hn ▸ hg.fresh.ne n

/-- The final digit eventually tells us the full slot number. -/
theorem identifies (h : Ground V ι r U) (ha : α ∈ aleph1In V) :
    ∀ᶠ q in atTop, ∀ v ∈ row (row (U α) 2) q, digit q v (q + 1) = slot (row (U α) 3) q := by
  obtain ⟨G, hg, -⟩ := h.records α ha
  filter_upwards [eventually_le_radix narrow_succ] with q hq v hv
  exact ((hg.fits q v hv).1 _ rfl).trans (Nat.mod_eq_of_lt
    ((Nat.lt_succ_of_le (slot_le _ _)).trans_le hq))

end Ground

end TopologyByExample.Forcing.MeasuredModel.Slots
