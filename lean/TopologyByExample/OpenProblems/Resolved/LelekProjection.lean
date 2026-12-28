/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.CompactDispersionRemainder
import TopologyByExample.Theorems.PolishSpacesOperators
import all TopologyByExample.Spaces.RSWPol
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Tactic.Choose

/-!
# A Lelek projection preserving given coordinates

Compress the Hilbert cube coordinates near the remainder of a prescribed
Gδ subset. Outside that subset, only finitely many coordinates survive.
This is Lelek's construction as used in the library's formalization of
Pol's compactum, with two extra coordinates retained throughout. They
will encode a section parameter and the two faces to be separated.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.VanMillPol


open PolishSpaces Metric

variable {E D : Type} [TopologicalSpace E] [TopologicalSpace D]

private theorem weights [MetrizableSpace E] {S : Set E} (hs : IsGδ S) :
    ∃ w : ℕ → E → unitInterval, (∀ n, Continuous (w n)) ∧
      (∀ x ∈ S, ∀ n, 0 < (w n x : ℝ)) ∧
      ∀ x ∉ S, ∃ m, ∀ n ≥ m, w n x = 0 := by
  let := metrizableSpaceMetric E
  obtain ⟨O, ho, he⟩ := hs.eq_iInter_nat
  let C (n : ℕ) := ⋃ k ∈ Finset.range (n + 1), (O k)ᶜ
  have hc (n) : IsClosed (C n) :=
    isClosed_biUnion_finset fun k _ ↦ (ho k).isClosed_compl
  have hw (n) : ∃ w : E → unitInterval, Continuous w ∧ (∀ x ∉ C n, 0 < (w x : ℝ)) ∧
      ∀ x ∈ C n, w x = 0 := by
    rcases (C n).eq_empty_or_nonempty with h | h
    · exact ⟨fun _ ↦ 1, continuous_const, fun _ _ ↦ zero_lt_one, fun x hx ↦
        False.elim (h.subset hx)⟩
    let w (x : E) : unitInterval :=
      ⟨min 1 (infDist x (C n)), le_min zero_le_one infDist_nonneg, min_le_left _ _⟩
    refine ⟨w, (continuous_const.min (continuous_infDist_pt _)).subtype_mk _, fun x hx ↦
      lt_min zero_lt_one (((hc n).notMem_iff_infDist_pos h).mp hx), fun x hx ↦ ?_⟩
    apply Subtype.ext
    change min (1 : ℝ) (infDist x (C n)) = 0
    rw [infDist_zero_of_mem hx, min_eq_right zero_le_one]
  choose w hw hp hz using hw
  refine ⟨w, hw, fun x hx n ↦ hp n x ?_, fun x hx ↦ ?_⟩
  · intro hh
    obtain ⟨k, _, hk⟩ := mem_iUnion₂.mp hh
    exact hk (mem_iInter.mp (he.subset hx) k)
  · have : ∃ m, x ∉ O m := by
      by_contra! h
      exact hx (he.symm.subset (mem_iInter.mpr h))
    obtain ⟨m, hm⟩ := this
    exact ⟨m, fun n hn ↦ hz n x (mem_iUnion₂.mpr ⟨m,
      Finset.mem_range.mpr (Nat.lt_succ_of_le hn), hm⟩)⟩

private theorem embedding [CompactSpace E] [T2Space D] {g : E → D} (hg : Continuous g)
    {S : Set E} (hi : ∀ x ∈ S, ∀ y, g x = g y → x = y) :
    IsEmbedding (g ∘ (Subtype.val : S → E)) := by
  refine ⟨⟨le_antisymm (hg.comp continuous_subtypeVal).le_induced ?_⟩,
    fun a b h ↦ Subtype.ext (hi a a.property b h)⟩
  intro U hu
  obtain ⟨V, hv, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.mp hu
  refine ⟨(g '' Vᶜ)ᶜ, (hv.isClosed_compl.isCompact.image hg).isClosed.isOpen_compl, ?_⟩
  ext x
  constructor
  · intro hh
    by_contra h
    exact hh ⟨x.val, h, rfl⟩
  · intro h
    rintro ⟨y, hy, he⟩
    exact hy (hi _ x.property y he.symm ▸ (show x.val ∈ V from h))

private def pad (m : ℕ) (f : Fin m → unitInterval) (n : ℕ) : unitInterval :=
  if h : n < m then f ⟨n, h⟩ else 0

private theorem pad_cont (m) : Continuous (pad m) := by
  apply continuous_pi
  intro n
  by_cases h : n < m
  · simpa only [pad, dite_eq_left h] using
      (continuous_apply (⟨n, h⟩ : Fin m) : Continuous fun f : Fin m → unitInterval ↦ f ⟨n, h⟩)
  · simp only [pad, dite_eq_right h]
    exact continuous_const

private theorem pad_eq {m} {x : ℕ → unitInterval} (hx : ∀ n ≥ m, x n = 0) :
    pad m (fun i ↦ x i.val) = x := by
  funext n
  by_cases h : n < m
  · simp [pad, h]
  · simp [pad, h, hx n (le_of_not_gt h)]

/-- Ambient space with retained coordinates, weights and weighted coordinates. -/
abbrev Ambient (D : Type) := D × unitInterval × (ℕ → unitInterval) × (ℕ → unitInterval)

private theorem tail_cd [CountableDimensionalSpace D] {e : E → Ambient D}
    (he : IsEmbedding e) (ht : ∀ x, ∃ m, ∀ n ≥ m, (e x).2.2.1 n = 0 ∧ (e x).2.2.2 n = 0) :
    CountableDimensionalSpace E := by
  let S (m : ℕ) : Set E := {x | ∀ n ≥ m, (e x).2.2.1 n = 0 ∧ (e x).2.2.2 n = 0}
  refine countableDimensional_of_countable_cover S (eq_univ_of_forall fun x ↦
    mem_iUnion.mpr (ht x)) fun m ↦ ?_
  let H := Fin m → unitInterval
  have : CountableDimensionalSpace H := RSWPol.countableDimensional_fin_unitInterval m
  have : CountableDimensionalSpace (H × H) := prod_countableDimensional
  have : EmbeddableInRealLine unitInterval := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
  have : CountableDimensionalSpace unitInterval := embeddableInRealLine_countableDimensional
  have : CountableDimensionalSpace (unitInterval × H × H) := prod_countableDimensional
  have : CountableDimensionalSpace (D × unitInterval × H × H) := prod_countableDimensional
  let f := e ∘ (Subtype.val : S m → E)
  have hf : IsEmbedding f := he.comp IsEmbedding.subtypeVal
  let trim (x : S m) : D × unitInterval × H × H :=
    ((f x).1, (f x).2.1, fun i ↦ (f x).2.2.1 i.val, fun i ↦ (f x).2.2.2 i.val)
  let back (z : D × unitInterval × H × H) : Ambient D :=
    (z.1, z.2.1, pad m z.2.2.1, pad m z.2.2.2)
  have hb : Continuous back := continuous_fst.prodMk ((continuous_fst.comp continuous_snd).prodMk
    (((pad_cont m).comp (continuous_fst.comp (continuous_snd.comp continuous_snd))).prodMk
     ((pad_cont m).comp (continuous_snd.comp (continuous_snd.comp continuous_snd)))))
  have hc := hf.continuous
  have ht' : Continuous trim := hc.fst.prodMk (hc.snd.fst.prodMk
    ((continuous_pi fun i : Fin m ↦ (continuous_apply i.val).comp hc.snd.snd.fst).prodMk
     (continuous_pi fun i : Fin m ↦ (continuous_apply i.val).comp hc.snd.snd.snd)))
  have heq : back ∘ trim = f := by
    funext x
    exact Prod.ext rfl (Prod.ext rfl (Prod.ext
      (pad_eq fun n hn ↦ (x.property n hn).1) (pad_eq fun n hn ↦ (x.property n hn).2)))
  exact countableDimensionalSpace_of_isEmbedding
    (IsEmbedding.of_comp ht' hb (show IsEmbedding (back ∘ trim) from heq.symm ▸ hf))

private def weighted (a b : unitInterval) : unitInterval :=
  ⟨(a : ℝ) * b, mul_nonneg a.property.1 b.property.1,
    (mul_le_of_le_one_right a.property.1 b.property.2).trans a.property.2⟩

/-- Preserve the two coordinates, embed the given Gδ set and make
the rest of the image countable-dimensional. -/
theorem project [CompactSpace E] [MetrizableSpace E] [T2Space D]
    [CountableDimensionalSpace D] (p : E → D) (u : E → unitInterval)
    (hp : Continuous p) (hu : Continuous u) {S : Set E} (hs : IsGδ S) :
    ∃ W : Set (Ambient D), IsCompact W ∧ ∃ e : E → W, Continuous e ∧
      IsEmbedding (e ∘ (Subtype.val : S → E)) ∧ (∀ x, (e x).val.1 = p x) ∧
      (∀ x, (e x).val.2.1 = u x) ∧ CountableDimensionalSpace ((e '' S)ᶜ : Set W) := by
  obtain ⟨w, hc, hpos, hz⟩ := weights hs
  let := metrizableSpaceMetric E
  obtain ⟨j, hj⟩ := PiNatEmbed.exists_embedding_to_hilbert_cube (X := E)
  let g (x : E) : Ambient D :=
    (p x, u x, fun n ↦ w n x, fun n ↦ weighted (w n x) (j x n))
  have hg : Continuous g :=
    hp.prodMk (hu.prodMk ((continuous_pi hc).prodMk (continuous_pi fun n ↦
      ((continuous_subtypeVal.comp (hc n)).mul
       (continuous_subtypeVal.comp ((continuous_apply n).comp hj.continuous))).subtype_mk _)))
  let W := range g
  let e (x : E) : W := ⟨g x, mem_range_self x⟩
  have he : Continuous e := hg.subtype_mk _
  refine ⟨W, isCompact_range hg, e, he, embedding he ?_, fun x ↦ rfl, fun x ↦ rfl, ?_⟩
  · intro x hx y heq
    apply hj.injective
    funext n
    have ha : w n x = w n y := congrArg (fun z : W ↦ z.val.2.2.1 n) heq
    have hb : weighted (w n x) (j x n) = weighted (w n y) (j y n) :=
      congrArg (fun z : W ↦ z.val.2.2.2 n) heq
    rw [← ha] at hb
    exact Subtype.ext (mul_left_cancel₀ (hpos x hx n).ne' (congrArg Subtype.val hb))
  · let T := (e '' S)ᶜ
    let i := (Subtype.val : W → Ambient D) ∘ (Subtype.val : T → W)
    have hi : IsEmbedding i := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
    apply tail_cd hi
    intro x
    obtain ⟨z, heq⟩ := x.val.property
    have hnot : z ∉ S := fun h ↦ x.property ⟨z, h, Subtype.ext heq⟩
    obtain ⟨m, hm⟩ := hz z hnot
    refine ⟨m, fun n hn ↦ ?_⟩
    change x.val.val.2.2.1 n = 0 ∧ x.val.val.2.2.2 n = 0
    rw [← heq]
    exact ⟨hm n hn, Subtype.ext (by
      change (w n z : ℝ) * (j z n : ℝ) = 0
      rw [hm n hn]
      exact zero_mul _)⟩

end TopologyByExample.OpenProblems.Resolved.VanMillPol
