/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import Mathlib.Topology.Compactification.OnePoint.Basic
import TopologyByExample.Theorems.TinyBundle005

/-!
# A closed embedding into a projectively countable space

Remove the corner (p, ∞) from the product of a one-point extension with a
convergent sequence and its limit. For a continuous map into a metric space,
only countably many lists of values on the finite levels occur. Each list
determines the limiting value when the limit point is present.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Resolved.PuncturedProduct

open QagtPartQ1 SelectionPrinciples

variable {Y : Type} [TopologicalSpace Y] {p : Y}

private theorem countable_image (hp : ∀ U, IsOpen U → p ∈ U → Uᶜ.Countable)
    {M : Type} [TopologicalSpace M] [MetrizableSpace M] {f : Y → M} (hf : Continuous f) :
    (range f).Countable := by
  obtain ⟨U, ho, hu⟩ := (isClosed_singleton (x := f p)).isGδ.eq_iInter_nat
  let D := ⋃ n, (f ⁻¹' U n)ᶜ
  have hd : D.Countable := countable_iUnion fun n ↦ hp _ ((ho n).preimage hf)
    (mem_iInter.mp (hu ▸ mem_singleton _) n)
  apply ((hd.image f).insert (f p)).mono
  rintro _ ⟨x, rfl⟩
  by_cases hx : x ∈ D
  · exact .inr (mem_image_of_mem f hx)
  left
  apply mem_singleton_iff.mp
  rw [hu]
  exact mem_iInter.mpr fun n ↦ by_contra fun h ↦ hx (mem_iUnion.mpr ⟨n, h⟩)

private abbrev Space (p : Y) := {w : Y × OnePoint ℕ // w.2 = ∞ → w.1 ≠ p}

private def level (p : Y) (n : ℕ) (y : Y) : Space p :=
  ⟨(y, n), fun h ↦ (OnePoint.coe_ne_infty n h).elim⟩

private theorem continuous_level (p : Y) (n : ℕ) : Continuous (level p n) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

private theorem tends (x : Space p) (hx : x.val.2 = ∞) :
    Tendsto (fun n ↦ level p n x.val.1) atTop (𝓝 x) := by
  have ht := OnePoint.tendsto_coe_infty (X := ℕ)
  rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop, ← hx] at ht
  apply (tendsto_subtype_rng (p := fun w : Y × OnePoint ℕ ↦ w.2 = ∞ → w.1 ≠ p)).mpr
  exact tendsto_const_nhds.prodMk_nhds ht

private theorem range_countable (hp : ∀ U, IsOpen U → p ∈ U → Uᶜ.Countable)
    {M : Type} [TopologicalSpace M] [MetrizableSpace M]
    {f : Space p → M} (hf : Continuous f) : Countable (range f) := by
  let g (y : Y) (n : ℕ) := f (level p n y)
  have hg : Continuous g := continuous_pi fun n ↦ hf.comp (continuous_level _ _)
  have : Countable (range g) := countable_image hp hg
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have ht (x y : Space p) (hs : x.val.2 = y.val.2) (he : g x.val.1 = g y.val.1) :
      f x = f y := by
    by_cases hx : x.val.2 = ∞
    · have hu : Tendsto (g x.val.1) atTop (𝓝 (f x)) :=
        (hf.tendsto _).comp (tends x hx)
      rw [he] at hu
      exact tendsto_nhds_unique hu ((hf.tendsto _).comp (tends y (hs.symm.trans hx)))
    obtain ⟨n, hn⟩ := OnePoint.ne_infty_iff_exists.mp hx
    have hx' : level p n x.val.1 = x := Subtype.ext (Prod.ext rfl hn)
    have hy' : level p n y.val.1 = y := Subtype.ext (Prod.ext rfl (hn.trans hs))
    exact (congrArg f hx').symm.trans ((congrFun he n).trans (congrArg f hy'))
  choose x hx using fun v : range f ↦ v.property
  let code (v : range f) : OnePoint ℕ × range g :=
    ((x v).val.2, ⟨_, mem_range_self (x v).val.1⟩)
  apply Function.Injective.countable (f := code)
  intro u v he
  have he' := ht (x u) (x v) (congrArg Prod.fst he)
    (congrArg (fun t ↦ t.2.val) he)
  exact Subtype.ext ((hx u).symm.trans (he'.trans (hx v)))

/-- Removing the corner leaves a projectively Rothberger space containing the
remainder of the first factor as a closed subspace. -/
public theorem exists_embedding [T35Space Y] (hp : ∀ U, IsOpen U → p ∈ U → Uᶜ.Countable)
    {Z : Type} [TopologicalSpace Z] {e : Z → Y} (he : IsEmbedding e) (hr : range e = {p}ᶜ) :
    ∃ (X : Type) (_ : TopologicalSpace X) (v : Z → X),
      IsProjectivelyRothberger X ∧ IsClosedEmbedding v := by
  let v (z : Z) : Space p := ⟨(e z, ∞), fun _ ↦
    show e z ∈ ({p} : Set Y)ᶜ from hr ▸ mem_range_self z⟩
  refine ⟨Space p, inferInstance, v, ⟨inferInstance, ?_⟩, ?_, ?_⟩
  · intro M t f _ _ hf
    have := range_countable hp hf
    exact rothberger_of_countable
  · have hv : Continuous v := (he.continuous.prodMk continuous_const).subtype_mk _
    exact IsEmbedding.of_comp hv (continuous_fst.comp continuous_subtypeVal) he
  have h : range v = {x : Space p | x.val.2 = ∞} := by
    ext x
    constructor
    · rintro ⟨z, rfl⟩
      rfl
    intro hx
    have hy : x.val.1 ∈ range e := hr.symm ▸ x.property hx
    obtain ⟨z, hz⟩ := hy
    exact ⟨z, Subtype.ext (Prod.ext hz (Eq.symm hx))⟩
  rw [h]
  exact isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const

end TopologyByExample.OpenProblems.Resolved.PuncturedProduct
