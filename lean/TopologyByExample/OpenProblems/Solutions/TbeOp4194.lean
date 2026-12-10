/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.RecentProgress3Part1

/-!
# TBE-OP-4194: the affine group over a strictly minimal field is minimal

Dikranjan and Megrelishvili (*Minimality conditions in topological groups*, in *Recent Progress in
General Topology III*, Question 4.38) ask for which topological fields `K` the groups `K^n ⋊ H` are
minimal, and in particular when `K ⋊ K*` is minimal. The catalogue statement
`NonDiscreteMinimalFieldAffineGroupIsMinimal` asks this for every non-discrete Hausdorff field that
is strictly minimal in Nachbin's sense (no strictly coarser Hausdorff topological vector space
topology on `K` over itself). For such fields the answer is yes, by a short argument.

In a coarser Hausdorff group topology, conjugation by dilations acts on the translation subgroup by
scalar multiplication; continuity at the scalar `0` follows from `T(a x) = T((1 + a) x) T(x)⁻¹`. So
the induced topology on translations is a Hausdorff vector space topology, hence the original one
by strict minimality. Conjugating translation by `1` recovers the multiplier, and removing the
dilation recovers the translation part, so the coarser topology is the original one. This settles
only the strictly minimal case singled out by the catalogue statement; the source's general
question (which fields `K`) is not addressed.

The proof was found and formalized by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by
Claude agents and by Lean. No published source recording this answer was found; the result is not
claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.RecentProgress3Part1

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4194

private abbrev Scalars (K : Type) [Field K] := {a : K // a ≠ 0}

private theorem continuous_scalar {K G Z : Type} [Field K] [TopologicalSpace K] [T2Space K]
    [ContinuousAdd K] [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [TopologicalSpace Z]
    (i : K → G) (d : Scalars K → G) (hd : Continuous d)
    (hadd : ∀ x y, i (x + y) = i x * i y)
    (hact : ∀ a : Scalars K, ∀ y, d a * i y * (d a)⁻¹ = i (a.val * y))
    (f v : Z → K) (hf : Continuous f) (hv : Continuous (fun z ↦ i (v z))) :
    Continuous (fun z ↦ i (f z * v z)) := by
  have away (a : Z → K) (ha : Continuous a) (z : Z) (hz : a z ≠ 0) :
      ContinuousAt (fun w ↦ i (a w * v w)) z := by
    let U := {w : Z | a w ≠ 0}
    have hu : IsOpen U := isClosed_singleton.isOpen_compl.preimage ha
    have h₁ : Continuous (fun w : U ↦ (⟨a w, w.property⟩ : Scalars K)) :=
      (ha.comp continuous_subtypeVal).subtype_mk _
    have h₂ := hd.comp h₁
    apply ContinuousOn.continuousAt (s := U) _ (hu.mem_nhds hz)
    apply continuousOn_iff_continuous_domRestrict.mpr
    exact (h₂.mul (hv.comp continuous_subtypeVal) |>.mul h₂.inv).congr
      (fun w ↦ hact ⟨a w, w.property⟩ _)
  apply continuous_iff_continuousAt.mpr
  intro z
  by_cases hz : f z = 0
  · have hc := away (fun w ↦ 1 + f w) (continuous_const.add hf) z (by simp [hz])
    have he (w : Z) : i ((1 + f w) * v w) * (i (v w))⁻¹ = i (f w * v w) := by
      rw [add_mul, one_mul, add_comm, hadd, mul_inv_cancel_right]
    exact (hc.mul hv.continuousAt.inv).congr (Filter.Eventually.of_forall he)
  · exact away f hf z hz

private theorem recover_coordinates {K G : Type} [Field K] [t : TopologicalSpace K]
    [T2Space K] [ContinuousAdd K] [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    (e : G ≃ K × Scalars K) (i : K → G) (d : Scalars K → G)
    (hi : Continuous i) (hinj : Function.Injective i) (hd : Continuous d)
    (hadd : ∀ x y, i (x + y) = i x * i y) (hneg : ∀ x, i (-x) = (i x)⁻¹)
    (hact : ∀ a : Scalars K, ∀ y, d a * i y * (d a)⁻¹ = i (a.val * y))
    (hmult : ∀ g, g * i 1 * g⁻¹ = i (e g).2.val)
    (htrans : ∀ g, g * (d (e g).2)⁻¹ = i (e g).1)
    (strict : ∀ t' : TopologicalSpace K, t ≤ t' → @T2Space K t' →
      @Continuous (K × K) K (@instTopologicalSpaceProd K K t' t') t' (fun p ↦ p.1 + p.2) →
      @Continuous K K t' t' (fun x ↦ -x) →
      @Continuous (K × K) K (@instTopologicalSpaceProd K K t t') t' (fun p ↦ p.1 * p.2) →
      t' = t) : Continuous e := by
  let t' := TopologicalSpace.induced i inferInstance
  let : TopologicalSpace K := t
  have hj : @Continuous K G t' _ i := continuous_induced_dom
  have emb : @IsEmbedding K G t' _ i := IsEmbedding.induced hinj
  have ht : t' = t := by
    apply strict t' (continuous_iff_le_induced.mp hi) (@IsEmbedding.t2Space K G t' _ _ i emb)
    · let : TopologicalSpace K := t'
      apply continuous_induced_rng.mpr
      exact ((hj.comp continuous_fst).mul (hj.comp continuous_snd)).congr fun z ↦ (hadd ..).symm
    · let : TopologicalSpace K := t'
      apply continuous_induced_rng.mpr
      exact hj.inv.congr fun z ↦ (hneg z).symm
    · let : TopologicalSpace (K × K) := @instTopologicalSpaceProd K K t t'
      apply continuous_induced_rng.mpr
      exact continuous_scalar i d hd hadd hact Prod.fst Prod.snd (@continuous_fst K K t t')
        (@Continuous.comp _ _ _ _ t' _ _ _ hj (@continuous_snd K K t t'))
  have ind : IsInducing i := ⟨ht.symm⟩
  have h₂ : Continuous (fun g ↦ (e g).2.val) := ind.continuous_iff.mpr
    (((continuous_id.mul continuous_const).mul continuous_id.inv).congr hmult)
  have hd' : Continuous (fun g ↦ (e g).2) := h₂.subtype_mk _
  have h₁ : Continuous (fun g ↦ (e g).1) := ind.continuous_iff.mpr
    ((continuous_id.mul (hd.comp hd').inv).congr htrans)
  exact h₁.prodMk hd'

/-- The affine group of a strictly minimal nondiscrete Hausdorff field is minimal. -/
theorem proved : NonDiscreteMinimalFieldAffineGroupIsMinimal := by
  intro K _ t _ _ hadd _ _ _ strict G _ orig e hgroup law
  let : ContinuousAdd K := ⟨hadd⟩
  let i (x : K) := e.symm (x, ⟨1, one_ne_zero⟩)
  let d (a : Scalars K) := e.symm (0, a)
  have ei x : e (i x) = (x, ⟨1, one_ne_zero⟩) := e.apply_symm_apply _
  have ed a : e (d a) = (0, a) := e.apply_symm_apply _
  have hi : @Continuous K G t orig i :=
    e.symm.continuous.comp (continuous_id.prodMk continuous_const)
  have hd : @Continuous (Scalars K) G _ orig d :=
    e.symm.continuous.comp (continuous_const.prodMk continuous_id)
  have ij : Function.Injective i := fun _ _ h ↦ by
    have he := congrArg (fun g ↦ (e g).1) h
    simpa only [ei] using he
  have ia x y : i (x + y) = i x * i y := by
    apply e.injective
    apply Prod.ext
    · simp [law, ei]
    · exact Subtype.ext (by simp [law, ei])
  have i0 : i 0 = 1 := by simpa using (ia 0 0).symm
  have iNeg x : i (-x) = (i x)⁻¹ := by
    apply eq_inv_of_mul_eq_one_left
    rw [← ia, neg_add_cancel, i0]
  have conj (g : G) (y : K) : g * i y * g⁻¹ = i ((e g).2.val * y) := by
    apply (mul_inv_eq_iff_eq_mul).mpr
    apply e.injective
    apply Prod.ext
    · simp [law, ei, add_comm]
    · exact Subtype.ext (by simp [law, ei])
  have splitcoord (g : G) : g * (d (e g).2)⁻¹ = i (e g).1 := by
    apply (mul_inv_eq_iff_eq_mul).mpr
    apply e.injective
    apply Prod.ext
    · simp [law, ei, ed]
    · exact Subtype.ext (by simp [law, ei, ed])
  let E := e.toEquiv
  have hinv : Continuous E.symm := e.symm.continuous
  have mone (g : G) : g * i 1 * g⁻¹ = i (E g).2.val := by simpa [E] using conj g 1
  refine ⟨hgroup, e.isEmbedding.t2Space, fun coarse hle hg ht ↦ ?_⟩
  have coarserId : @Continuous G G orig coarse id := continuous_id_iff_le.mpr hle
  have coord : @Continuous G (K × Scalars K) coarse _ E := by
    let : TopologicalSpace G := coarse
    apply recover_coordinates E i d (@Continuous.comp _ _ _ t orig coarse _ _ coarserId hi) ij
      (@Continuous.comp _ _ _ _ orig coarse _ _ coarserId hd) ia iNeg
      (fun a y ↦ by simpa [ed] using conj (d a) y)
      mone splitcoord strict
  have hback := @Continuous.comp _ _ _ coarse _ orig _ _ hinv coord
  have heq : E.symm ∘ E = id := funext E.symm_apply_apply
  rw [heq] at hback
  exact le_antisymm (continuous_id_iff_le.mp hback) hle

end TopologyByExample.OpenProblems.Solutions.TbeOp4194
