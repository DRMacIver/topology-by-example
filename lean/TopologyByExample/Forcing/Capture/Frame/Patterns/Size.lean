/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Preparation
public import TopologyByExample.Forcing.Internal.CountableSubsets

/-!
# Sizes of the preparation and the pattern orders

Under CH the sets of countable subsets of a set of size at most `ℵ₁`
or at most `ℵ₂` satisfy the same bound. Apply this once for assignments
and once more for families of assignments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {D E X Y B : ZFSet.{u}}

/-- The cardinal bound for assignments. -/
theorem size_assignments (n : ℕ) (hCH : CHIn V) (hD : D ∈ V)
    (hd : HasInjectionIn V D (alephNatIn V (n + 1))) (wide : Bool := false) :
    HasInjectionIn V (assignments V D wide) (alephNatIn V (n + 1)) := by
  have hv := letters_mem (V := V) (wide := wide)
  have h := prod_mem hD hv
  have h₁ : aleph1In V ⊆ alephNatIn V (n + 1) := by
    cases n with
    | zero => exact fun _ h ↦ h
    | succ n =>
      exact (isOrdinal_alephNatIn (M := V) (n + 1 + 1)).isTransitive _
        (alephNatIn_mem_of_lt (by omega : 1 < n + 1 + 1))
  have hs := size_product (n + 1) hD hv hd
    (hasInjectionIn_of_subset hv fun _ h ↦ h₁ (letters_subset h))
  refine hasInjectionIn_trans (assignments_mem hD) (ctbl_mem h) (alephNatIn_mem _)
    (hasInjectionIn_of_subset (assignments_mem hD) ?_) (size_countable_subsets n hCH h hs)
  intro s hs
  obtain ⟨hm, hp, -, -⟩ := (mem_assignments hD).mp hs
  exact (mem_ctbl h).mpr ⟨hm, hp, assignment_countable hD hs⟩

/-- The cardinal bound for the preparation. In particular it has size
at most `ℵ₂` on `ω₂` coordinates and at most `ℵ₁` on any proper initial segment. -/
theorem size_prep (n : ℕ) (hCH : CHIn V) (hD : D ∈ V)
    (hd : HasInjectionIn V D (alephNatIn V (n + 1))) (wide : Bool := false) :
    HasInjectionIn V (prep hD wide).P (alephNatIn V (n + 1)) :=
  hasInjectionIn_trans (prep hD wide).P_mem (ctbl_mem (assignments_mem hD)) (alephNatIn_mem _)
    (hasInjectionIn_of_subset (prep hD wide).P_mem (fun _ h ↦ by
      obtain ⟨hm, hs, hc, -⟩ := mem_prep.mp h
      exact (mem_ctbl (assignments_mem hD)).mpr ⟨hm, hs, hc⟩))
    (size_countable_subsets n hCH (assignments_mem hD) (size_assignments n hCH hD hd wide))

end TopologyByExample.Forcing.CapturePatterns
