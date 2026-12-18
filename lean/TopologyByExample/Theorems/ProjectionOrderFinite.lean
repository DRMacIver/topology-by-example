/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionOrderCap
import TopologyByExample.Theorems.BouquetClassical
import TopologyByExample.Theorems.NetworkKernels
import TopologyByExample.Theorems.DiscreteKernels
import TopologyByExample.Theorems.DowkerTransfers

/-!
# Order generators with a finite quotient

One indiscrete class has no closed points. Adding a least singleton
provides a closed point, and adding two incomparable intermediate points
instead changes complete normality as well. Increasing the size of the
indiscrete class affects only the cardinal bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Cardinal Topology

namespace TopologyByExample.IndependentProjection

namespace OrderAttach

variable {P : Type}

/-- Adding a continuum of generic points preserves the continuum bound. -/
theorem small_size (h : #P ≤ 𝔠) : #(Cap ℝ P) ≤ 𝔠 := by
  change #(ℝ ⊕ P) ≤ 𝔠
  rw [mk_sum, lift_id, lift_id, mk_real]
  exact Cardinal.add_eq_left aleph0_lt_continuum.le h |>.le

variable [TopologicalSpace P]

/-- In the presence of a nonempty lower part of size at most continuum,
adjoining the new generic points preserves its pattern. -/
theorem small [Nonempty P] [AlexandrovDiscrete P] (hs : #P ≤ 𝔠)
    (ho : ∀ (e : P ≃ₜ P) (x : P), e x ⤳ x → x ⤳ e x)
    (hu : (UltraconnectedSpace P ∧
      (HereditarilyConnectedSpace P ∨ SecondCountableTopology P)) ∨
      ∃ D : Set P, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) :
    Inputs (pattern P) := by
  have : CompactOpenHomeoGroup (Cap ℝ P) := Cap.compactOpen ho
  have eq : pattern (Cap ℝ P) = pattern P := by
    funext i
    apply propext
    simp only [pattern, Cap.ultra, Cap.lindelof, Cap.vanDouwen,
      and_iff_right (inferInstance : Nonempty P), Cap.focal, Cap.hereditary,
      Cap.countableDimension, (small_size hs).trans_lt (cantor _), hs.trans_lt (cantor _)]
  rw [← eq]
  apply inputs ⟨⟨Cap.top, Cap.top_injective⟩, Cap.generic⟩ (Or.inl (small_size hs))
  rcases hu with ⟨h, hc⟩ | ⟨D, hd, hd', hm⟩
  · refine Or.inl ⟨Cap.ultra.mpr h, ?_⟩
    rcases hc with hc | hc
    · have : HereditarilyConnectedSpace (Cap ℝ P) := Cap.hereditary.mpr hc
      exact countableSpread_of_hereditarilyConnected
    exact countableSpread_of_hereditarilyLindelof
  have he := Cap.embedding (T := ℝ) (P := P)
  exact Or.inr ⟨_, he.isClosedMap _ hd, hd'.image he.isInducing,
    hm.trans_eq (mk_image_eq he.injective).symm⟩

/-- A countable lower part satisfies the size hypothesis. -/
theorem cardinal_small (P : Type) [Countable P] : #P ≤ 𝔠 :=
  (mk_le_aleph0_iff.mpr inferInstance).trans aleph0_le_continuum

private theorem diamond_orbits (e : OpenExtension Bool ≃ₜ OpenExtension Bool)
    (x : OpenExtension Bool) (h : e x ⤳ x) : x ⤳ e x := by
  have he : e OpenExtension.point = OpenExtension.point := by
    apply OpenExtension.point_specializes_iff.mp
    simpa using (OpenExtension.specializes_point (e.symm OpenExtension.point)).map e.continuous
  cases x with
  | point => exact he.symm ▸ specializes_refl _
  | coe x =>
    generalize e (OpenExtension.some x) = y at h ⊢
    cases y with
    | point => exact OpenExtension.specializes_point _
    | coe y =>
      exact OpenExtension.some_specializes_some_iff.mpr
        (Specializes.of_eq (OpenExtension.some_specializes_some_iff.mp h).eq.symm)

end OrderAttach

open OrderAttach

/-- An indiscrete class attached to the sphere loses both the closed
retracts and van Douwen properties. -/
theorem inputs_order_indiscrete : Inputs (Generators.changes [5,7]) := by
  let : TopologicalSpace Empty := ⊥
  let D := Cap ℝ Empty
  have : CompactOpenHomeoGroup D := Cap.compactOpen fun _ x ↦ nomatch x
  have hs : #D ≤ 𝔠 := small_size (cardinal_small _)
  have hf : HasFocalPoint D := by
    refine ⟨Cap.top 0, fun z ↦ ?_⟩
    rcases z with t | p
    · exact Cap.generic t _
    nomatch p
  have hu : UltraconnectedSpace D := HasFocalPoint.ultraconnected
  have hh : HereditarilyConnectedSpace D := Cap.hereditary.mpr inferInstance
  have : CompactSpace D := HasFocalPoint.compact
  have hl : LindelofSpace D := inferInstance
  have hd : ¬ VanDouwenDSpace D := fun h ↦ isEmpty_iff.mp inferInstance
    (Cap.vanDouwen.mp h).1.some
  have hc : CountableDimensionalSpace D :=
    Cap.countableDimension.mpr countableDimensionalSpace_of_countable
  suffices pattern D = Generators.changes [5,7] by
    rw [← this]
    exact inputs ⟨⟨Cap.top, Cap.top_injective⟩, Cap.generic⟩ (.inl hs)
      (.inl ⟨hu, countableSpread_of_hereditarilyConnected⟩)
  funext i
  apply propext
  simp [pattern, hu, hh, hl, hd, hf, hc, hs.trans_lt (cantor _), Generators.changes,
    Fin.ext_iff, -Fin.val_eq_zero_iff]

/-- A least singleton under the new generic points leaves only the failure
of closed retracts. -/
theorem inputs_order_point : Inputs (Generators.changes [5]) := by
  have hf : HasFocalPoint Unit := ⟨(), fun x ↦ Specializes.of_eq (Subsingleton.elim _ _)⟩
  have hu : UltraconnectedSpace Unit := HasFocalPoint.ultraconnected
  have hh : HereditarilyConnectedSpace Unit := inferInstance
  have hd : VanDouwenDSpace Unit := VanDouwenDSpace.of_compact_t0
  have hl : LindelofSpace Unit := inferInstance
  have hc : CountableDimensionalSpace Unit := countableDimensionalSpace_of_countable
  suffices pattern Unit = Generators.changes [5] by
    rw [← this]
    exact small (cardinal_small _) (fun _ _ h ↦ Specializes.of_eq h.eq.symm)
      (.inl ⟨hu, .inl hh⟩)
  funext i
  apply propext
  simp only [pattern, hu, hh, hl, hd, hf, hc, (cardinal_small Unit).trans_lt (cantor _)]
  simp [Generators.changes, Fin.ext_iff, -Fin.val_eq_zero_iff]

/-- Enlarging the greatest class to cardinality `2 ^ 𝔠` leaves weight
unchanged. -/
theorem inputs_order_large : Inputs (Generators.changes [5,15]) := by
  let D := Cap (Set ℝ) Unit
  have : CompactOpenHomeoGroup D := Cap.compactOpen fun _ _ h ↦ Specializes.of_eq h.eq.symm
  have hs : 2 ^ 𝔠 ≤ #D := by
    simpa only [mk_set, mk_real] using
      (mk_le_of_injective (Cap.top_injective (P := Unit) (T := Set ℝ)))
  have hf : HasFocalPoint D := Cap.focal.mpr
    ⟨(), fun x ↦ Specializes.of_eq (Subsingleton.elim _ _)⟩
  have hu : UltraconnectedSpace D := HasFocalPoint.ultraconnected
  have hh : HereditarilyConnectedSpace D := Cap.hereditary.mpr inferInstance
  have hl : LindelofSpace D := Cap.lindelof.mpr inferInstance
  have hd : VanDouwenDSpace D := Cap.vanDouwen.mpr
    ⟨inferInstance, VanDouwenDSpace.of_compact_t0⟩
  have hc : CountableDimensionalSpace D :=
    Cap.countableDimension.mpr countableDimensionalSpace_of_countable
  suffices pattern D = Generators.changes [5,15] by
    rw [← this]
    exact inputs ⟨⟨fun r ↦ Cap.top {r}, Cap.top_injective.comp Set.singleton_injective⟩,
      fun r ↦ Cap.generic {r}⟩ (.inr ⟨hs, inferInstance⟩)
      (.inl ⟨hu, countableSpread_of_hereditarilyConnected⟩)
  funext i
  apply propext
  simp [pattern, hu, hh, hl, hd, hf, hc, hs.not_gt, Generators.changes, Fin.ext_iff,
    -Fin.val_eq_zero_iff]

/-- The diamond has a least point, but deleting it leaves incomparable
points which cannot be separated by open sets. -/
theorem inputs_order_diamond : Inputs (Generators.changes [5,27]) := by
  let D := OpenExtension Bool
  have hf : HasFocalPoint D := OpenExtension.hasFocalPoint
  have hu : UltraconnectedSpace D := HasFocalPoint.ultraconnected
  have hh : ¬ HereditarilyConnectedSpace D := by
    intro h
    have := OpenExtension.hereditarilyConnectedSpace_iff.mp h
    rcases HereditarilyConnectedSpace.specializes_or_specializes true false with ht | hf
    · exact Bool.noConfusion ht.eq
    exact Bool.noConfusion hf.eq
  have hl : LindelofSpace D := inferInstance
  have hd : VanDouwenDSpace D := VanDouwenDSpace.of_compact_t0
  have hc : CountableDimensionalSpace D := countableDimensionalSpace_of_countable
  suffices pattern D = Generators.changes [5,27] by
    rw [← this]
    exact small (cardinal_small _) diamond_orbits (.inl ⟨hu, .inr inferInstance⟩)
  funext i
  apply propext
  simp [pattern, hu, hh, hl, hd, hf, hc, (cardinal_small D).trans_lt (cantor _),
    Generators.changes, Fin.ext_iff, -Fin.val_eq_zero_iff]

end TopologyByExample.IndependentProjection
