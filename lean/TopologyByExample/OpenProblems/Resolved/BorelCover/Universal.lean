/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelCover.Dominating
public import TopologyByExample.OpenProblems.Resolved.BorelCover.Selector
import TopologyByExample.Theorems.Consolidated.OcaTrivial

/-!
# Nonmeagreness and domination do not suffice for a universal Borel family under CH

Use a Luzin set and a dominating family with meagre Borel images.
Kuratowski–Ulam gives a single point that evades all but countably many
of the sections indexed by the Luzin set. A Borel selector outside the
sections has meagre image on the dominating family. Together these give
a meagre set missed by every proposed section in TBE-OP-2624.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.BorelCover

open Set Filter Cardinal SetTheory SelectionAndReals Solutions.OcaTrivial

local notation "B" => (ℕ → ℕ)

/-- Simultaneously evade a Borel family of meagre sections by a Borel function. -/
theorem avoiding {H : Set (B × B)} (hb : MeasurableSet H)
    (hm : ∀ x, IsMeagre {y | (x, y) ∈ H}) :
    ∃ g : B → B, Measurable g ∧ ∀ x, (x, g x) ∉ H := by
  have ha : Approx H := by
    rw [BorelSpace.measurable_eq (α := B × B)] at hb
    change MeasurableSpace.GenerateMeasurable {U : Set (B × B) | IsOpen U} H at hb
    clear hm
    induction hb with
    | basic _ h => exact Approx.of_open h
    | empty => exact Approx.of_open isOpen_empty
    | compl _ _ ih => exact ih.compl
    | iUnion _ _ ih => exact Approx.iUnion ih
  obtain ⟨W, D, hd, hw⟩ := ha
  obtain ⟨g, hg, h⟩ := selector D hd
  refine ⟨g, hg, fun x hx ↦ ?_⟩
  have hgW := (hw x _ (h x)).mp hx
  have hr : {y | (x, y) ∉ H} ∩ (⋂ n, (D n).read x) ∈ residual B :=
    inter_mem (hm x) (countable_iInter_mem.mpr fun n ↦
      residual_of_dense_open ((D n).isOpen_read x) (hd n x))
  obtain ⟨y, hy, hn, hy'⟩ := dense_iff_inter_open.mp (dense_of_mem_residual hr) _
    (W.isOpen_read x) ⟨_, hgW⟩
  exact hn ((hw x y (mem_iInter.mp hy')).mpr hy)

/-- A counterexample to the universal parametrization of TBE-OP-2624 under CH. -/
theorem op2624 (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ NonMeagrePlusDominatingUniversalBorelMeagre := by
  obtain ⟨X, hu, hX⟩ := existsLuzinSet_of_ch hch
  obtain ⟨Y, hd, hY⟩ := dominating hch
  have hn : ¬ IsMeagre X := fun h ↦ hu (by simpa using hX X h)
  intro h
  obtain ⟨H, hb, hm, hc⟩ := h X Y hn hd
  have hb' : MeasurableSet H := hb {A | MeasurableSet A}
    (fun _ h ↦ h.measurableSet)
    (fun A h ↦ show MeasurableSet Aᶜ from MeasurableSet.compl h)
    (fun f h ↦ show MeasurableSet (⋃ n, f n) from MeasurableSet.iUnion h)
  obtain ⟨g, hg, hev⟩ := avoiding hb' hm
  have hm' : IsMeagre H := mem_residual_of_sections hb'.compl.baireMeasurableSet
    (Eventually.of_forall fun x ↦ hm x)
  obtain ⟨z, hz⟩ := (dense_of_mem_residual (isMeagre_sections_of_isMeagre' hm')).nonempty
  let E := X ∩ {x | (x, z) ∈ H}
  have hE : E.Countable := hX _ hz
  have hM : IsMeagre (insert z (g '' E) ∪ g '' Y) :=
    (countable_meagre ((hE.image g).insert z)).union (hY g hg)
  obtain ⟨x, hx | hx, hs⟩ := hc _ hM
  · have hxe : x ∈ E := ⟨hx, hs (Or.inl (mem_insert z _))⟩
    exact hev x (hs (Or.inl (Or.inr (mem_image_of_mem g hxe))))
  · exact hev x (hs (Or.inr (mem_image_of_mem g hx)))

end TopologyByExample.OpenProblems.Resolved.BorelCover
