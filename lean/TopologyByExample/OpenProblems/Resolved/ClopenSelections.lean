/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.QagtPartQ1
public import Mathlib.Topology.LocallyConstant.Basic
import all TopologyByExample.Theorems.StarCountableCovers
import TopologyByExample.Theorems.BiconnectedBridgeParacompact
import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.Choose

/-!
# Locally constant selections from an open cover

In a completely paracompact space a countable sequence of locally
constant labels from the original cover suffices to cover every point.
At a given index the label need only contain some points. What matters
is that each point eventually lies in one of its labels.

Use the countability of the components of a star-finite open cover
from David R. MacIver's `StarCountableCovers`. Within each component
the labels can be enumerated independently of the other components.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.StarInd

open QagtPartQ1

variable {X : Type} [TopologicalSpace X]

/-- Complete paracompactness implies paracompactness in the regular setting. -/
theorem para [RegularSpace X] (h : IsCompletelyParacompact X) : ParacompactSpace X := by
  refine paracompactSpace_of_sigma_locallyFinite fun U ho hu ↦ ?_
  obtain ⟨W, hw, V, hv, hc, hr⟩ := h U ho hu
  refine ⟨fun n ↦ W n ∩ V, fun n w hw' ↦ (hw n).1 _ hw'.1,
    eq_univ_of_forall fun x ↦ ?_, fun n x ↦ ?_, fun _ _ hw' ↦ hr _ hw'.2⟩
  · obtain ⟨w, hw', hx⟩ := mem_sUnion.mp (hc.ge (mem_univ x))
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hv hw')
    exact mem_iUnion.mpr ⟨n, mem_sUnion.mpr ⟨w, ⟨hn, hw'⟩, hx⟩⟩
  · obtain ⟨w, hw', hx⟩ := mem_sUnion.mp ((hw n).2.1.ge (mem_univ x))
    refine ⟨w, ((hw n).1 _ hw').mem_nhds hx,
      (((hw n).2.2 w hw').preimage Subtype.val_injective.injOn).subset ?_⟩
    rintro v ⟨y, hyv, hyw⟩
    exact ⟨v.property.1, y, hyw, hyv⟩

open Relation StarCountableCover

private theorem list_cover {W : Set (Set X)}
    (ho : ∀ w ∈ W, IsOpen w) (hc : ⋃₀ W = univ)
    (hf : ∀ w ∈ W, {v ∈ W | (w ∩ v).Nonempty}.Finite) :
    ∃ g : ℕ → X → Set X, (∀ n, IsLocallyConstant (g n)) ∧
      ∀ x w, w ∈ W → x ∈ w → ∃ n, g n x = w := by
  classical
  let U (i : W) := i.val
  have hw : StarCountableCover U := by
    refine ⟨fun i ↦ ho _ i.property, ?_, fun i ↦ ?_⟩
    · exact eq_univ_of_forall fun x ↦ by
        obtain ⟨w, h, hx⟩ := mem_sUnion.mp (hc.ge (mem_univ x))
        exact mem_iUnion.mpr ⟨⟨w, h⟩, hx⟩
    · refine ((hf _ i.property).preimage Subtype.val_injective.injOn).countable.mono ?_
      rintro j ⟨y, hyj, hyi⟩
      exact ⟨j.property, y, hyi, hyj⟩
  let B := {s : Set W // s.Countable ∧ s.Nonempty}
  let b (i : W) : B := ⟨component U i, hw.component_countable i, i, ReflTransGen.refl⟩
  have he {i j : W} (hij : (U j ∩ U i).Nonempty) : b i = b j := by
    apply Subtype.ext
    ext k
    change k ∈ component U i ↔ k ∈ component U j
    exact ⟨fun hk ↦ ReflTransGen.head (inter_comm _ _ ▸ hij) hk,
      fun hk ↦ ReflTransGen.head hij hk⟩
  choose l hl using fun s : B ↦ s.property.1.exists_eq_range s.property.2
  choose i hi using fun x ↦ mem_iUnion.mp (hw.cover.ge (mem_univ x))
  refine ⟨fun n x ↦ U (l (b (i x)) n), fun n S ↦ ?_, fun x w hw' hx ↦ ?_⟩
  · rw [isOpen_iff_forall_mem_open]
    intro x h
    refine ⟨U (i x), fun y hy ↦ ?_, hw.isOpen _, hi x⟩
    change U (l (b (i y)) n) ∈ S
    rw [he (show (U (i x) ∩ U (i y)).Nonempty from ⟨y, hy, hi y⟩)]
    exact h
  · have h : (⟨w, hw'⟩ : W) ∈ (b (i x)).val :=
      ReflTransGen.single (show (U ⟨w, hw'⟩ ∩ U (i x)).Nonempty from ⟨x, hx, hi x⟩)
    rw [hl] at h
    obtain ⟨n, hn⟩ := h
    exact ⟨n, congrArg U hn⟩

/-- Each point lies in at least one label. Empty labels allow unused indices. -/
theorem selections (h : IsCompletelyParacompact X) (U : Set (Set X))
    (ho : ∀ u ∈ U, IsOpen u) (hu : ⋃₀ U = univ) :
    ∃ L : ℕ → X → Set X, (∀ n, IsLocallyConstant (L n)) ∧
      (∀ n x, L n x ∈ U ∨ L n x = ∅) ∧ ∀ x, ∃ n, x ∈ L n x := by
  classical
  obtain ⟨W, hw, V, hv, hc, hr⟩ := h U ho hu
  choose g hg hg' using fun n ↦ list_cover (hw n).1 (hw n).2.1 (hw n).2.2
  let F (w : Set X) := if e : w ∈ V then (hr w e).choose else ∅
  let L (p : ℕ × ℕ) (x : X) := F (g p.1 p.2 x)
  let e := Nat.pairEquiv
  refine ⟨fun n ↦ L (e.symm n),
    fun n S ↦ hg (e.symm n).1 (e.symm n).2 (F ⁻¹' S), fun n x ↦ ?_, fun x ↦ ?_⟩
  · suffices ∀ w, F w ∈ U ∨ F w = ∅ from this _
    intro w
    unfold F
    split
    · rename_i h
      exact Or.inl (hr w h).choose_spec.1
    · exact Or.inr rfl
  · obtain ⟨w, hw', hx⟩ := mem_sUnion.mp (hc.ge (mem_univ x))
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hv hw')
    obtain ⟨k, hk⟩ := hg' n x w hn hx
    refine ⟨e (n, k), ?_⟩
    change x ∈ L (e.symm (e (n, k))) x
    rw [e.symm_apply_apply]
    change x ∈ F (g n k x)
    rw [hk, show F w = (hr w hw').choose from dite_eq_left hw']
    exact (hr w hw').choose_spec.2 hx

end TopologyByExample.OpenProblems.Resolved.StarInd
