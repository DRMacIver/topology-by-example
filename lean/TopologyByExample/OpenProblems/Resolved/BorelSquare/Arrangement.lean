/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelSquare.Schedule

/-!
# Generic points with prescribed finite families of translations

In addition to the residual requirements for tuples, make all the
prescribed translates avoid all the earlier closed nowhere dense sets.
The extra requirements leave a residual set of choices and thus permit
the scheduled point to be placed in any given open region.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.TranslatedGamma

open TopologicalSpace

open LuzinPair

/-- Points with finite translation sets. Each finite pattern of translations
is represented densely on every tail. -/
structure Arrangement (R : Set ℝ) where
  /-- Points to be translated. -/
  x : OmegaOne → ℝ
  /-- Prescribed parameters for each point. -/
  D : OmegaOne → Finset R
  /-- Increasing tuples of points eventually meet every residual condition. -/
  generic : TailGeneric x
  /-- Every finite pattern occurs in each open region arbitrarily late. -/
  placement : ∀ (E : Finset R) (U : Set ℝ), IsOpen U → U.Nonempty →
    ∀ a, ∃ b ≥ a, D b = E ∧ x b ∈ U
  /-- The translates eventually belong to each residual set in the line. -/
  translated : ∀ U ∈ residual ℝ, ∃ a, ∀ b ≥ a, ∀ d ∈ D b, x b + d.val ∈ U

private theorem step (B E : Requirements ℝ) {V T : Set ℝ} (ho : IsOpen V)
    (hn : V.Nonempty) (ht : T ∈ residual ℝ) :
    ∃ p : Stage ℝ, p.1 ∈ V ∩ T ∧ E.val ⊆ p.2.2.val ∧ Meets B p.1 p.2.2 := by
  have hm : (⋂ R ∈ B.val, allowed R) ∈ residual ℝ :=
    (countable_bInter_mem B.property).mpr fun R _ ↦ allowed_mem R
  obtain ⟨x, hx, hxT, hxB⟩ :=
    (dense_of_mem_residual (inter_mem ht hm)).inter_open_nonempty V ho hn
  have hx' := mem_iInter₂.mp hxB
  let D : Requirements ℝ := ⟨E.val ∪ sections B x hx',
    E.property.union (countable_sections _ _ hx')⟩
  refine ⟨(x, 0, D), ⟨hx, hxT⟩, subset_union_left, fun R h ↦ ?_⟩
  exact ⟨hx' R h, Or.inr ⟨⟨R, h⟩, rfl⟩⟩

private theorem realize_open (hCH : 𝔠 = (ℵ₁ : Cardinal.{0}))
    (V T : OmegaOne → Set ℝ) (ho : ∀ a, IsOpen (V a))
    (hn : ∀ a, (V a).Nonempty) (ht : ∀ a, T a ∈ residual ℝ) :
    ∃ x : OmegaOne → ℝ, TailGeneric x ∧ ∀ a, x a ∈ V a ∩ T a := by
  choose F hF using fun n : ℕ ↦ LuzinCH.exists_enumeration (X := Fin n → ℝ) hCH
  let p : OmegaOne → Stage ℝ := wellFounded_lt.fix fun a old ↦
    (step (earlier a old) (requests F a) (ho a) (hn a) (ht a)).choose
  let D (a) := (p a).2.2
  let x (a) := (p a).1
  have spec (a) : x a ∈ V a ∩ T a ∧ (requests F a).val ⊆ (D a).val ∧
      ∀ b < a, Meets (D b) (x a) (D a) := by
    have eq : p a = (step (earlier a (fun b _ ↦ p b)) (requests F a)
        (ho a) (hn a) (ht a)).choose := by
      unfold p
      rw [WellFounded.fix_eq]
    have h := (step (earlier a (fun b _ ↦ p b)) (requests F a)
      (ho a) (hn a) (ht a)).choose_spec
    rw [← eq] at h
    exact ⟨h.1, h.2.1, fun b hb R hr ↦ h.2.2 R (mem_iUnion.mpr ⟨⟨b, hb⟩, hr⟩)⟩
  exact ⟨x, generic_of_meets x D hF (fun a ↦ (spec a).2.1)
    (fun b a h ↦ (spec a).2.2 b h), fun a ↦ (spec a).1⟩

/-- Realize the schedule using the continuum hypothesis. -/
theorem arrangement (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) (R : Set ℝ) :
    Nonempty (Arrangement R) := by
  obtain ⟨D, V, ho, hn, hd⟩ := schedule hCH R
  obtain ⟨H, hH⟩ := LuzinCH.exists_enumeration (X := ℝ) hCH
  let T (a : OmegaOne) :=
    ⋂ b ∈ Iio a, ⋂ d ∈ (D a : Set R), (fun z ↦ z + d.val) ⁻¹' (H b).valᶜ
  have ht (a) : T a ∈ residual ℝ := by
    refine (countable_bInter_mem (OmegaOne.countable_Iio a)).mpr fun b _ ↦
      (countable_bInter_mem (D a).finite_toSet.countable).mpr fun d _ ↦ ?_
    let e := Homeomorph.addRight d.val
    exact tendsto_residual_of_isOpenMap e.continuous e.isOpenMap (H b).property.2.isMeagre
  obtain ⟨x, hg, hx⟩ := realize_open hCH V T ho hn ht
  refine ⟨⟨x, D, hg, ?_, ?_⟩⟩
  · intro E U hu hU a
    obtain ⟨b, hb, he, hs⟩ := hd E U hu hU a
    exact ⟨b, hb, he, hs (hx b).1⟩
  intro U hU
  have hu : IsMeagre Uᶜ := by rwa [IsMeagre, compl_compl]
  obtain ⟨S, hS, hc, hs⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hu
  let := hc.to_subtype
  choose f hf using fun W : S ↦ hH
    ⟨closure W.val, isClosed_closure, (hS W W.property).closure⟩
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  obtain ⟨a, ha⟩ := exists_gt b
  refine ⟨a, fun t hat d hd ↦ ?_⟩
  by_contra h
  obtain ⟨W, hw, hw'⟩ := mem_sUnion.mp (hs h)
  let v : S := ⟨W, hw⟩
  have hlt : f v < t := lt_of_le_of_lt (hb (mem_range_self v)) (ha.trans_le hat)
  have hm : x t + d.val ∈ (H (f v)).valᶜ :=
    mem_iInter₂.mp (mem_iInter₂.mp (hx t).2 (f v) hlt) d hd
  rw [hf v] at hm
  exact hm (subset_closure hw')

end TopologyByExample.OpenProblems.Resolved.TranslatedGamma
