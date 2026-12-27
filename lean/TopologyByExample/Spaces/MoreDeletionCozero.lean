/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionExtremal
public import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.Separation

/-!
# Closures as zero sets in a countable-deletion refinement

Every exterior is an original open set minus a clopen set. When
original open sets are cozero, refined exteriors are cozero as well.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

open ZeroSets

variable {X : Type} [TopologicalSpace X] [HereditarilyLindelofSpace X] [RegularSpace X]

/-- The closure of every refined open set is a zero set. -/
theorem zero_closure {U : Set (CountableDeletion X)} (hu : IsOpen U) :
    IsZeroSet (closure U) := by
  classical
  have : PerfectlyNormalSpace X :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  obtain ⟨V, hv, hs, hc⟩ := open_difference (isClosed_closure (s := U)).isOpen_compl
  let A := out ⁻¹' V ∩ U
  have ha : IsClopen A := by
    refine ⟨isClosedOfCountable ?_, (hv.preimage continuousOut).inter hu⟩
    apply hc.mono
    intro x hx
    exact ⟨hx.1, fun hn ↦ hn (subset_closure hx.2)⟩
  have he : closure U = out ⁻¹' Vᶜ ∪ A := by
    ext x
    refine ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
    · by_cases h : out x ∈ V
      · right
        by_contra hn
        obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx _
          ((hv.preimage continuousOut).inter ha.1.isOpen_compl) ⟨h, hn⟩
        exact hy.2 ⟨hy.1, hy'⟩
      exact Or.inl h
    rcases hx with h | h
    · exact by_contra fun hn ↦ h (hs hn)
    exact subset_closure h.2
  rw [he]
  refine (IsZeroSet.preimage continuousOut
    (isZeroSet_of_closed_perfectlyNormal hv.isClosed_compl)).union ?_
  refine ⟨Aᶜ.indicator (fun _ ↦ 1), ha.compl.continuous_indicator continuous_const, ?_⟩
  ext x
  by_cases hx : x ∈ A <;> simp [hx]

/-- Every open set of the refinement has cozero exterior. -/
theorem cozero_exterior {U : Set (CountableDeletion X)} (hu : IsOpen U) :
    IsCozero (closure U)ᶜ := by
  unfold IsCozero
  rw [compl_compl]
  exact zero_closure hu

/-- In particular the refinement is cozero complemented. -/
theorem cozero_complemented : CozeroComplementedSpace (CountableDeletion X) := by
  constructor
  intro U hu
  refine ⟨(closure U)ᶜ, cozero_exterior hu.isOpen,
    disjoint_compl_right.mono_left subset_closure, ?_⟩
  intro x
  rw [closure_union]
  exact (em (x ∈ closure U)).imp_right fun hx ↦ subset_closure hx

/-- For these refinements, the F-space condition would force extremal
disconnection. -/
theorem extremally_of_f [FSpace (CountableDeletion X)] :
    ExtremallyDisconnected (CountableDeletion X) := by
  have : CozeroComplementedSpace (CountableDeletion X) := cozero_complemented
  have : BasicallyDisconnectedSpace (CountableDeletion X) :=
    fSpace_cozeroComplemented_basicallyDisconnected
  constructor
  intro U hu
  let V := (closure U)ᶜ
  have hv : IsOpen V := isClosed_closure.isOpen_compl
  have he : closure U = closure (closure V)ᶜ := by
    apply Subset.antisymm
    · refine closure_mono fun x hx h ↦ ?_
      obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp h U hu hx
      exact hy' (subset_closure hy)
    exact closure_minimal (fun x hx ↦ by_contra fun hn ↦ hx (subset_closure hn)) isClosed_closure
  rw [he]
  exact BasicallyDisconnectedSpace.out _ (cozero_exterior hv)

/-- In the presence of a large open region and the Fréchet property,
the refinement fails the F-space condition. -/
theorem not_f_space [T2Space X] [FrechetUrysohnSpace X] (h : HasLargeOpen X) :
    ¬ FSpace (CountableDeletion X) :=
  fun _ ↦ not_extremallyDisconnected h extremally_of_f

end TopologyByExample.CountableDeletion
