/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.MauldinMatching
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

/-!
# A comeager-section Borel relation without a Borel matching

A Borel relation in the unit square can have comeager sections in both directions and still
contain no graph of a Borel automorphism of the interval. Our interval construction gives the
phenomenon exhibited for Cantor space by
Debs and Saint Raymond in *Sélections boréliennes injectives*. See Mauldin and Schlee,
*Borel measurable selections and applications of the boundedness principle*, Section 8,
Theorem 18 and Example 2, for the distinction between comeager sections and dense Gδ sections.

Choose a meagre set of input points with Borel coordinates `(z, a)`, containing every pair
of a real index and a code. At these points the allowed outputs are the dense intersection
coded by `a`. All other inputs allow every output. If a Borel matching existed, images of
the disjoint slices with fixed `z` would be pairwise disjoint Borel sets. Some such image
is meagre. Choosing a code whose set misses it forces the output at `(z, a)` to lie both
inside and outside the image.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0765

open MauldinMatching

private theorem borel_iff {X : Type} [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X]
    (S : Set X) : IsBorelSet S ↔ MeasurableSet S := by
  constructor
  · intro hs
    exact hs {A | MeasurableSet A} (fun _ ho ↦ ho.measurableSet)
      (fun A hc ↦ show MeasurableSet Aᶜ from (show MeasurableSet A from hc).compl)
      (fun A hu ↦ show MeasurableSet (⋃ n, A n) from MeasurableSet.iUnion (fun n ↦ hu n))
  · intro hm
    have hB : @MeasurableSet X (borel X) S := by rwa [← BorelSpace.measurable_eq (α := X)]
    intro B ho hc hu
    let m : MeasurableSpace X := ⟨(· ∈ B), ho _ isOpen_empty, hc, hu⟩
    have le : borel X ≤ m := MeasurableSpace.generateFrom_le (fun u ou ↦ ho u ou)
    exact le _ hB

private noncomputable def param : Site ≃ᵐ ℝ × ℝ × Code :=
  PolishSpace.measurableEquivOfNotCountable
    (fun h ↦ (by norm_num : ¬ (1 : ℝ) ≤ 0)
      (Cardinal.Real.Icc_countable_iff.mp (Set.countable_coe_iff.mp h)))
    (fun h ↦ Cardinal.not_countable_real (countable_univ_iff.mpr
      (show Countable ℝ from (show Injective (fun x : ℝ ↦ ((x, 0, 0) : ℝ × ℝ × Code)) from
        (fun _ _ e ↦ congrArg Prod.fst e)).countable)))

private theorem first_meas (i : ℝ) : MeasurableSet {x : Site | (param x).1 = i} := by
  have h : Measurable (fun x : Site ↦ (param x).1) := measurable_fst.comp param.measurable
  exact h (measurableSet_singleton i)

private theorem second_meas (z : ℝ) : MeasurableSet {x : Site | (param x).2.1 = z} := by
  have h : Measurable (fun x : Site ↦ (param x).2.1) :=
    measurable_fst.comp (measurable_snd.comp param.measurable)
  exact h (measurableSet_singleton z)

/-- In a Borel relation with comeager sections in both directions there need not be
even one Borel bijection whose entire graph lies inside the relation. -/
theorem no_matching : ∃ B : Set (Site × Site), MeasurableSet B ∧
    (∀ x : Site, IsMeagre ({y : Site | (x, y) ∈ B}ᶜ)) ∧
    (∀ y : Site, IsMeagre ({x : Site | (x, y) ∈ B}ᶜ)) ∧
    B.Nonempty ∧ ∀ f : Site ≃ Site, IsBorelIso f → ¬ ∀ x, (x, f x) ∈ B := by
  classical
  obtain ⟨i, hi⟩ := some_meagre (fun j ↦ {x : Site | (param x).1 = j}) first_meas
    (fun _ _ h ↦ Set.disjoint_left.mpr fun _ e g ↦ h (e.symm.trans g))
  let B : Set (Site × Site) := {p | (param p.1).1 ≠ i ∨ p.2 ∈ row (param p.1).2.2}
  have bmeas : MeasurableSet B := by
    have hcode : Measurable (fun p : Site × Site ↦ ((param p.1).2.2, p.2)) :=
      (measurable_snd.comp (measurable_snd.comp (param.measurable.comp measurable_fst))).prodMk
        measurable_snd
    exact (measurable_fst (first_meas i).compl).union (hcode row_measurable)
  refine ⟨B, bmeas, fun x ↦ ?_, fun y ↦ ?_, ?_, ?_⟩
  · apply IsMeagre.mono (s := (row (param x).2.2)ᶜ)
    · exact fun y hy h ↦ hy (Or.inr h)
    · simpa only [IsMeagre, compl_compl] using row_residual (param x).2.2
  · apply hi.mono
    intro x hx
    exact not_not.mp (fun h ↦ hx (Or.inl h))
  · refine ⟨(param.symm (i+1, 0, 0), 0), Or.inl ?_⟩
    simp [param.apply_symm_apply]
  · intro f hf hgraph
    let slice (z : ℝ) : Set Site := {x | (param x).1 = i ∧ (param x).2.1 = z}
    have mh : Measurable f.symm := measurable_of_isOpen fun _ h ↦ (borel_iff _).mp (hf.2 _ h)
    have img (z) : MeasurableSet (f '' slice z) := by
      rw [f.image_eq_preimage_symm]
      exact mh ((first_meas i).inter (second_meas z))
    have dis : Pairwise (fun z w ↦ Disjoint (f '' slice z) (f '' slice w)) := by
      intro z w hn
      apply Set.disjoint_left.mpr
      rintro _ ⟨p, hp, rfl⟩ ⟨q, hq, he⟩
      obtain rfl := f.injective he
      exact hn (hp.2.symm.trans hq.2)
    obtain ⟨z, hz⟩ := some_meagre _ img dis
    obtain ⟨a, ha⟩ := row_refines hz
    let x := param.symm (i, z, a)
    have e : param x = (i, z, a) := param.apply_symm_apply _
    have H := hgraph x
    change (param x).1 ≠ i ∨ f x ∈ row (param x).2.2 at H
    exact ha (by simpa only [e, ne_self_iff_false, false_or] using H)
        (mem_image_of_mem f (show x ∈ slice z from ⟨congrArg Prod.fst e,
          congrArg (fun v : ℝ × ℝ × Code ↦ v.2.1) e⟩))

/-- The negative answer to Mauldin’s stated comeager-section question. -/
theorem disproved : ¬ MauldinComeagerBorelSquareFilledByBorelIsoGraphs := by
  intro H
  obtain ⟨B, hm, hx, hy, ⟨p, hp⟩, hno⟩ := no_matching
  obtain ⟨ι, f, hf, _, H⟩ := H B ((borel_iff _).mpr hm) hx hy
  rw [H] at hp
  obtain ⟨j, _⟩ := mem_iUnion.mp hp
  exact hno (f j) (hf j) (fun x ↦ H ▸ mem_iUnion.mpr ⟨j, rfl⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0765
