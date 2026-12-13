/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0607.Section

/-!
# Uncountably many one-sided points in each open set

Prefix replacement gives a copy of the splitting set in every cone. At a one-sided
point a basis must provide a set with that minimum. This rules out any nonempty open
subspace with a countable base.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp0149

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0607

variable {Y : Set Cantor}

open QagtPartQ3 PiNat
open scoped Cardinal

private theorem split_not_ordinary {y : Cantor} (hy : y ∈ Y)
    {x : ℝ} (he : value y = scale x) : x ∉ ordinary Y := by
  intro h
  have hr := h (mk y false) he
  exact Bool.false_ne_true ((side_mk false hy).symm.trans hr.1)

/-- Every nonempty open set meets uncountably many splits. -/
theorem many_splits (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hu : ¬Y.Countable)
    {U : Set ℝ} (ho : IsOpen[hattoriTop (ordinary Y)] U) (hn : U.Nonempty) :
    ¬(U ∩ (ordinary Y)ᶜ).Countable := by
  let := hattoriTop (ordinary Y)
  obtain ⟨i, hi, hr, hp⟩ := section_embedding hY
  obtain ⟨V, hv, rfl⟩ := hi.toIsInducing.isOpen_iff.mp ho
  obtain ⟨x, hx⟩ := hn
  obtain ⟨q, j, hq⟩ := exists_coneSet_subset hY (hv.mem_nhds (show i x ∈ V from hx))
  let r := repl 0 (flip (base q) j) (j + 1)
  have hrinj : Function.Injective r := by
    have h := repl_injOn (s := base q) (m := 0) (flip (base q) j) (j + 1)
    rwa [cylinder_zero, injOn_univ] at h
  intro hc
  refine hu (((hc.image (base ∘ i)).preimage hrinj).mono fun y hy ↦ ?_)
  have hy' : r y ∈ Y := (repl_mem_iff hs _ _ _ _).mpr hy
  have hc' : r y ∈ cone (base q) j := by
    rw [cone_eq_cylinder]
    exact repl_mem_cylinder _ _ _ _
  obtain ⟨z, hz⟩ : mk (Y := Y) (r y) true ∈ range i := hr.symm ▸ right_model hY hy'
  have he : value (r y) = scale z := (congrArg proj hz).symm.trans (hp z)
  exact ⟨z, ⟨show i z ∈ V from hz.symm ▸ hq (mem_coneSet_mk hc' true),
    split_not_ordinary hy' he⟩, congrArg base hz⟩

theorem dense_splits (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hu : ¬Y.Countable) :
    Dense (ordinary Y)ᶜ := by
  refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
  by_contra h
  exact many_splits hs hY hu (finer _ ho) hn
    ((not_nonempty_iff_eq_empty.mp h).symm ▸ countable_empty)

theorem size_splits (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hu : ¬Y.Countable) :
    ℵ₀ < #((ordinary Y)ᶜ : Set ℝ) := by
  let := hattoriTop (ordinary Y)
  have hn := many_splits hs hY hu isOpen_univ univ_nonempty
  rw [univ_inter] at hn
  exact lt_of_not_ge fun h ↦ hn (countable_coe_iff.mp (Cardinal.mk_le_aleph0_iff.mp h))

/-- No candidate containing a nonempty second-countable open summand can be the line. -/
theorem excludes_summand (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hu : ¬Y.Countable)
    {X Z : Type} [TopologicalSpace X] [SecondCountableTopology X] [Nonempty X]
    [tZ : TopologicalSpace Z] {g : X → Z} (hgc : Continuous g) (hgo : IsOpenMap g) :
    ¬IsHomeoWith (hattoriTop (ordinary Y)) tZ := by
  let := hattoriTop (ordinary Y)
  rintro ⟨e, he, he'⟩
  let h : ℝ ≃ₜ Z := ⟨e, he, he'⟩
  let f := h.symm ∘ g
  have hf : Continuous f := h.symm.continuous.comp hgc
  have ho : IsOpen (range f) := (h.symm.isOpenMap.comp hgo).isOpen_range
  apply many_splits hs hY hu ho (range_nonempty f)
  refine ((countable_countableBasis X).image (fun V ↦ sInf (f '' V))).mono ?_
  rintro _ ⟨⟨x, rfl⟩, hx⟩
  obtain ⟨V, hv, hxv, hsub⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
    (show x ∈ f ⁻¹' Ici (f x) from le_rfl) ((upper_ray _ hx).preimage hf)
  refine ⟨V, hv, IsLeast.csInf_eq ⟨⟨x, hxv, rfl⟩, ?_⟩⟩
  rintro _ ⟨z, hz, rfl⟩
  exact hsub hz

end TopologyByExample.OpenProblems.Solutions.TbeOp0607
