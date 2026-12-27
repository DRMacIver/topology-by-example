/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinCategory

/-!
# A non-Baire section in ZFC

Every countable dense subset of the complex plane is meagre in itself.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

/-- Choose any countable dense subset of the complex plane. -/
noncomputable def thin : Set ℂ := (exists_countable_dense ℂ).choose

theorem thin_countable : thin.Countable := (exists_countable_dense ℂ).choose_spec.1

theorem thin_dense : Dense thin := (exists_countable_dense ℂ).choose_spec.2

theorem countable_not_baire {S : Set ℂ} (hc : S.Countable) (hd : Dense S) :
    ¬BaireSpace S := by
  intro _
  have := hc.to_subtype
  have := hd.nonempty.to_subtype
  have he (z : S) : Dense ({z}ᶜ : Set S) := by
    refine dense_iff_inter_open.mpr ?_
    rintro T ht ⟨v, hv⟩
    obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ht
    obtain ⟨w, hw'⟩ := (countable_singleton z.val).dense_compl ℂ |>.inter_open_nonempty
      _ hw ⟨v.val, hv⟩
    obtain ⟨u, ⟨hu, he⟩, hs⟩ := hd.inter_open_nonempty _ (hw.inter isOpen_compl_singleton)
      ⟨w, hw'⟩
    exact ⟨⟨u, hs⟩, hu, fun e ↦ he (congrArg Subtype.val (show (⟨u, hs⟩ : S) = z from e))⟩
  obtain ⟨z, hz⟩ := (dense_iInter_of_isOpen (fun _ ↦ isOpen_compl_singleton) he).nonempty
  exact mem_iInter.mp hz z rfl

end TopologyByExample.VerticalBernstein
