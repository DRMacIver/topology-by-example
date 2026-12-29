/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Dust
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Bases

/-!
# Dense slices of an open dense set

Choose a countable basis in the second variable. Meeting each basic
open set is a dense open condition on the first variable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

open TopologicalSpace in
/-- An open dense subset of the plane has dense sections for a dense set of parameters. -/
theorem dense_sections {F : Set (ℝ × ℝ)} (ho : IsOpen F) (hd : Dense F) :
    Dense {x | Dense {y | (x, y) ∈ F}} := by
  let G (U : countableBasis ℝ) := Prod.fst '' (F ∩ Prod.snd ⁻¹' (U : Set ℝ))
  have hG (U) : IsOpen (G U) :=
    isOpenMap_fst _ (ho.inter ((isOpen_of_mem_countableBasis U.property).preimage
      continuous_snd))
  have hG' (U) : Dense (G U) := by
    apply dense_iff_inter_open.mpr
    intro V hv hn
    have hu := isOpen_of_mem_countableBasis U.property
    obtain ⟨p, ⟨hx, hy⟩, hp⟩ := hd.inter_open_nonempty _ (hv.prod hu)
      (hn.prod (nonempty_of_mem_countableBasis U.property))
    exact ⟨p.1, hx, p, ⟨hp, hy⟩, rfl⟩
  apply (dense_iInter_of_isOpen hG hG').mono
  intro x hx
  refine (isBasis_countableBasis ℝ).dense_iff.mpr fun U hu _ ↦ ?_
  obtain ⟨⟨x', y⟩, ⟨hf, hy⟩, rfl⟩ := mem_iInter.mp hx (⟨U, hu⟩ : countableBasis ℝ)
  exact ⟨y, hy, hf⟩

namespace Dust

theorem subset (h : Dust D) (hk : IsCompact K) (hs : K ⊆ D) : Dust K :=
  ⟨hk, fun i ↦ (h.dense i).mono (compl_subset_compl.mpr (image_mono hs))⟩

theorem union (h : Dust D) (h' : Dust E) : Dust (D ∪ E) := by
  refine ⟨h.compact.union h'.compact, fun i ↦ ?_⟩
  rw [image_union, compl_union]
  exact (h.dense i).inter_of_isOpen_left (h'.dense i)
    (h.compact.image (continuous_apply _)).isClosed.isOpen_compl

theorem empty : Dust ∅ := by
  refine ⟨isCompact_empty, fun i ↦ ?_⟩
  simp

end Dust

end TopologyByExample.FixedPointIndex.Cubical
