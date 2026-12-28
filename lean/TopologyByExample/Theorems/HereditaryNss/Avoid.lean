/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Power
public import TopologyByExample.Theorems.HereditaryNss.Dual
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Baire.Lemmas

/-!
# Simultaneous detection on a countable family of characters

The kernel of each nonidentity character has empty interior. Baire's
theorem supplies one point outside all of these kernels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

open OpenProblems.Solutions.CompactAbelian

variable {A : Type} [CommGroup A] [TopologicalSpace A] [IsTopologicalGroup A]
  [T2Space A] [CompactSpace A]

local notation "Char" => ContinuousMonoidHom A Circle

omit [T2Space A] in
/-- One point detects all nontrivial characters of a countable family. -/
theorem avoids_kernels [ConnectedSpace A] {S : Set Char} (hs : S.Countable) :
    ∃ x : A, ∀ χ ∈ S, χ x = 1 → χ = 1 := by
  let I := {χ : Char | χ ∈ S ∧ χ ≠ 1}
  have : Countable I := (hs.mono (show I ⊆ S from fun _ h ↦ h.1)).to_subtype
  let T (χ : I) := (χ.val.toMonoidHom.ker : Set A)ᶜ
  have ho (χ : I) : IsOpen (T χ) :=
    (isClosed_eq χ.val.continuous continuous_const).isOpen_compl
  have hd (χ : I) : Dense (T χ) := by
    have : ∃ y, χ.val y ≠ 1 := by
      by_contra! hn
      exact χ.property.2 (ContinuousMonoidHom.ext hn)
    obtain ⟨y, hy⟩ := this
    exact dense_outside _ (x := y) hy
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  refine ⟨x, fun χ hχ he ↦ by_contra fun hn ↦ ?_⟩
  exact mem_iInter.mp hx ⟨χ, hχ, hn⟩ he

end TopologyByExample.HereditaryNss
