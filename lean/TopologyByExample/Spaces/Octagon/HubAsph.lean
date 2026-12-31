/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.HubDetach
public import TopologyByExample.Spaces.Octagon.BridgeAsph
import TopologyByExample.Theorems.CWCompact1D
import Mathlib.SetTheory.Cardinal.NatCard

/-!
# Asphericity of a star of mapping cylinders

Attach one leg at a time and keep the fundamental group injection of the
center. Thus every subsequent attaching map remains injective on loops.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.Hub

open Bridge CWComplexes

variable {ι : Type} {X : Type} [TopologicalSpace X] {A Y : ι → Type}
  [∀ i, TopologicalSpace (A i)] [∀ i, TopologicalSpace (Y i)]
  [Finite ι] [CompactSpace X] [T2Space X] [∀ i, CompactSpace (A i)]
  [∀ i, T2Space (A i)] [∀ i, CompactSpace (Y i)] [∀ i, T2Space (Y i)]
  {f : ∀ i, C(A i, X)} {g : ∀ i, C(A i, Y i)}

theorem empty [IsEmpty ι] [AsphericalSpace X] :
    AsphericalSpace (Hub f g) ∧ Incompressible (base f g) := by
  have h : Bijective (base f g) := by
    refine ⟨fun _ _ e ↦ left.inj e, ?_⟩
    rintro (x | ⟨i, _⟩ | ⟨_, i, _⟩)
    · exact ⟨x, rfl⟩
    · exact False.elim (isEmptyElim i)
    · exact False.elim (isEmptyElim i)
  let e := (Equiv.ofBijective _ h).toHomeomorphOfContinuousClosed
    (base f g).continuous (base f g).continuous.isClosedMap
  exact ⟨asphericalSpace_of_homotopyEquiv e.symm.toHomotopyEquiv, .homeo e⟩

variable [PathConnectedSpace X] [∀ i, PathConnectedSpace (A i)] [∀ i, PathConnectedSpace (Y i)]
  [AsphericalSpace X] [∀ i, AsphericalSpace (A i)] [∀ i, AsphericalSpace (Y i)]

omit [AsphericalSpace X] in
theorem extend [CWComplexSpace (Hub f g)] (i : ι) (hf : Incompressible (f i))
    (hg : Incompressible (g i))
    (h : AsphericalSpace (Hub (fun j : Others i ↦ f j.val) (fun j ↦ g j.val)) ∧
      Incompressible (base (fun j : Others i ↦ f j.val) (fun j ↦ g j.val))) :
    AsphericalSpace (Hub f g) ∧ Incompressible (base f g) := by
  obtain ⟨hs, hb⟩ := h
  have := pathConnected (fun j : Others i ↦ f j.val) (fun j ↦ g j.val)
  let e := decomposition f g i
  have := cwComplexSpace_of_homeomorph e.symm
  have hm : Incompressible (attach f g i) := hb.comp hf
  obtain ⟨ht, hu, -⟩ := Bridge.amalgam hm hg
  exact ⟨asphericalSpace_of_homotopyEquiv e.symm.toHomotopyEquiv,
    (Incompressible.homeo e).comp (hu.comp hb)⟩

theorem aspherical {d : ∀ i, A i → ℕ} {e : ∀ i, Y i → ℕ} {l : X → ℕ}
    (hf : ∀ i a, l (f i a) ≤ d i a) (hg : ∀ i a, e i (g i a) ≤ d i a)
    (hd : ∀ i, Paved (d i)) (hl : Paved l) (he : ∀ i, Paved (e i))
    (h₁ : ∀ i, Incompressible (f i)) (h₂ : ∀ i, Incompressible (g i)) :
    AsphericalSpace (Hub f g) ∧ Incompressible (base f g) := by
  obtain ⟨n, hn⟩ : ∃ n, Nat.card ι = n := ⟨_, rfl⟩
  induction n using Nat.strong_induction_on generalizing ι with
  | ind n ih =>
    rcases isEmpty_or_nonempty ι with h | h
    · exact empty
    let i := Classical.choice h
    have hlt : Nat.card (Others i) < n := by
      rw [← hn]
      exact Finite.card_subtype_lt (p := fun j ↦ j ≠ i) (x := i) (not_not.mpr rfl)
    have := pathConnected f g
    have := (paved hf hg hd hl he).cw
    apply extend i (h₁ i) (h₂ i)
    exact ih _ hlt (ι := Others i) (f := fun j ↦ f j.val) (g := fun j ↦ g j.val)
      (d := fun j ↦ d j.val) (e := fun j ↦ e j.val) (fun j ↦ hf j.val) (fun j ↦ hg j.val)
      (fun j ↦ hd j.val) (fun j ↦ he j.val) (fun j ↦ h₁ j.val) (fun j ↦ h₂ j.val) rfl

end TopologyByExample.CWOctagon.Hub
