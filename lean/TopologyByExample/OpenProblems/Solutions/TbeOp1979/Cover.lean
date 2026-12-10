/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp1979.Grid

/-!
# The twisted two-sheeted cover of the grid

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1979

open Set Filter Topology TopologicalSpace Function

noncomputable section

open scoped OnePoint

/-- The twist encoded by the third coordinate. -/
@[expose] def twisting : Place → Sheet
  | .node _ _ l => l.2
  | _ => 1

/-- Points in the two-sheeted cover, with the label in the row chart. -/
@[ext] structure Total where
  /-- The underlying place. -/
  place : Place
  /-- The sheet in the row chart or at an end. -/
  sheet : Sheet

/-- The base point and the two observable sheet labels. -/
@[expose] def model (z : Total) : Box × OnePoint (ℕ × Sheet) × OnePoint (Col × Sheet) :=
  (base z.place, tag z.sheet (base z.place).1,
    tag (z.sheet * twisting z.place) (base z.place).2.1)

instance : TopologicalSpace Total := induced model inferInstance

/-- The model is an embedding in a compact Hausdorff product. -/
theorem model_embedding : IsEmbedding model := by
  refine ⟨⟨rfl⟩, ?_⟩
  rintro ⟨p, s⟩ ⟨q, t⟩ h
  obtain rfl := base_embedding.injective (congrArg Prod.fst h)
  congr 1
  cases p with
  | row r => exact congrArg Prod.snd (OnePoint.coe_injective (congrArg (fun v ↦ v.2.1) h))
  | node r c l => exact congrArg Prod.snd (OnePoint.coe_injective (congrArg (fun v ↦ v.2.1) h))
  | col c =>
    have hh := congrArg Prod.snd (OnePoint.coe_injective (congrArg (fun v ↦ v.2.2) h))
    simpa [model, base, tag, twisting] using hh

instance : T35Space Total := model_embedding.t35Space

/-- Forgetting the sheet labels is continuous. -/
theorem place_cont : Continuous Total.place :=
  base_embedding.continuous_iff.mpr (continuous_fst.comp model_embedding.continuous)

/-- Left translation acts on the sheets. -/
@[expose] def act (g : Sheet) (z : Total) : Total := ⟨z.place, g * z.sheet⟩

private def shift {I : Type} (g : Sheet) : OnePoint (I × Sheet) → OnePoint (I × Sheet) :=
  OnePoint.map (fun v ↦ (v.1, g * v.2))

private theorem shift_tag {I : Type} (g s : Sheet) (v : OnePoint I) :
    shift g (tag s v) = tag (g * s) v := by cases v <;> rfl

private theorem continuous_shift {I : Type} [TopologicalSpace I] [DiscreteTopology I] (g : Sheet) :
    Continuous (shift (I := I) g) := by
  apply OnePoint.continuous_map continuous_of_discreteTopology
  have hi : Injective (fun v : I × Sheet ↦ (v.1, g * v.2)) := by
    rintro ⟨a, b⟩ ⟨c, d⟩ e
    simpa using e
  simpa [coclosedCompact_eq_cocompact, cocompact_eq_cofinite] using hi.tendsto_cofinite

/-- The finite group acts continuously and its orbits are exactly the fibers. -/
theorem action_spec : Opit2Ch38To55.IsGAction act ∧
    ∀ u v : Total, u.place = v.place ↔ ∃ g : Sheet, act g u = v := by
  constructor
  · refine ⟨continuous_prod_of_discrete_left.mpr (fun g ↦ ?_), ?_, ?_⟩
    · apply model_embedding.continuous_iff.mpr
      let e := model_embedding.continuous
      have hc := (continuous_fst.comp e).prodMk
        (((continuous_shift g).comp (continuous_fst.comp (continuous_snd.comp e))).prodMk
          ((continuous_shift g).comp (continuous_snd.comp (continuous_snd.comp e))))
      convert hc using 1
      ext1 z
      simp [model, act, shift_tag, mul_assoc, Function.comp_def]
    · rintro ⟨p, s⟩
      simp [act]
    · rintro g h ⟨p, s⟩
      simp [act, mul_assoc]
  · rintro ⟨p, s⟩ ⟨q, t⟩
    constructor
    · rintro (rfl : p = q)
      exact ⟨t * s⁻¹, by simp [act]⟩
    · rintro ⟨g, e⟩
      exact (show (act g ⟨p, s⟩).place = q from congrArg Total.place e)

private theorem finite_nhds {I : Type} [TopologicalSpace I] [DiscreteTopology I] (i : I) :
    ({(i : OnePoint I)} : Set (OnePoint I)) ∈ 𝓝 (i : OnePoint I) := by
  apply IsOpen.mem_nhds _ (mem_singleton _)
  simpa using OnePoint.isOpenMap_coe _ (isOpen_discrete ({i} : Set I))

private theorem node_at (r : ℕ) (c : Col) (l : Level) :
    ∀ᶠ p in 𝓝 (Place.node r c l), p = .node r c l := by
  have h := base_embedding.continuous.tendsto (.node r c l)
  filter_upwards [h.fst_nhds (finite_nhds r), h.snd_nhds.fst_nhds (finite_nhds c),
    h.snd_nhds.snd_nhds (finite_nhds l)] with p hr hc hl
  exact base_embedding.injective (Prod.ext hr (Prod.ext hc hl))

private theorem section_at (p : Place) : ∃ f : Place → Total,
    ContinuousAt f p ∧ ∀ q, (f q).place = q := by
  let rsec (q : Place) : Total := ⟨q, 1⟩
  let csec (q : Place) : Total := ⟨q, (twisting q)⁻¹⟩
  have hb := base_embedding.continuous.tendsto p
  cases p with
  | node r c l =>
    refine ⟨rsec, tendsto_const_nhds.congr' ((node_at r c l).mono fun _ h ↦ ?_), fun _ ↦ rfl⟩
    rw [h]
  | row r =>
    refine ⟨rsec, model_embedding.tendsto_nhds_iff.mpr ?_, fun _ ↦ rfl⟩
    exact hb.prodMk_nhds ((((continuous_tag 1).tendsto _).comp hb.fst_nhds).prodMk_nhds
      (tendsto_tag_infty hb.snd_nhds.fst_nhds (fun q ↦ 1 * twisting q)))
  | col c =>
    refine ⟨csec, model_embedding.tendsto_nhds_iff.mpr ?_, fun _ ↦ rfl⟩
    have hr := tendsto_tag_infty hb.fst_nhds (fun q ↦ (twisting q)⁻¹)
    have hc := ((continuous_tag 1).tendsto _).comp hb.snd_nhds.fst_nhds
    simpa [model, csec, Function.comp_def, twisting, base, tag] using
      hb.prodMk_nhds (hr.prodMk_nhds hc)

/-- Local sections continuous at each specified point certify the quotient topology. -/
theorem place_quotient : IsQuotientMap Total.place := by
  refine ⟨isCoinducing_iff.mpr (fun U ↦ ⟨fun h ↦ ?_, fun ho ↦ ho.preimage place_cont⟩),
    fun p ↦ ⟨⟨p, 1⟩, rfl⟩⟩
  apply isOpen_iff_mem_nhds.mpr
  intro p hp
  obtain ⟨f, hf, he⟩ := section_at p
  have hv := hf.preimage_mem_nhds (h.mem_nhds (x := f p) (by simpa [he] using hp))
  simpa [preimage_preimage, Function.comp_def, he] using hv

end

end TopologyByExample.OpenProblems.Solutions.TbeOp1979

