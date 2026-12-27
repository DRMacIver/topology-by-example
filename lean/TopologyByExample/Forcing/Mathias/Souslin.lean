/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mathias.Spec
public import TopologyByExample.Forcing.Mathias.SouslinChain
public import TopologyByExample.Forcing.ProperPreservation.TreeSouslin
import TopologyByExample.Forcing.ProperIteration.Iterands

/-!
# Mathias forcing preserves Souslin trees

Given a dense set of pairs of a condition and a node of a Souslin tree, there are a node and an
`n`-extension of a given condition, such that the conditions paired with this node are predense
below the extension. The infinite part is found by a fusion, all of whose steps are made at one
node of the tree. So Mathias forcing and its countable support iterations preserve Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Mathias

namespace Mathias

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S D s A x y x₀ p q : ZFSet.{u}}

/-- Steps are monotone in the relation. -/
theorem Step.mono {R R' : ZFSet.{u} → ZFSet.{u} → Prop} {X Y : ZFSet.{u}}
    (h : Step s A R X Y) (hR : ∀ t ∈ nodes s A, R t Y → R' t Y) : Step s A R' X Y :=
  ⟨h.1, fun m hm hl ↦ ⟨(h.2 m hm hl).1, fun t ht hv ↦ hR t ht ((h.2 m hm hl).2 t ht hv)⟩⟩

/-- The condition `q` lies below a condition paired with the node `x`. -/
private def Below (N : Set ZFSet.{u}) [TransitiveModel N] (D q x : ZFSet.{u}) : Prop :=
  ∃ d ∈ (mathiasPoset N).P, ZFSet.pair d x ∈ D ∧ (mathiasPoset N).Le q d

/-- Either the condition `t, X` lies below a condition paired with `x`, or no pure extension
lies below a condition paired with a node above `x`. -/
private def Settled (N : Set ZFSet.{u}) [TransitiveModel N] (S A D x t X : ZFSet.{u}) : Prop :=
  Below N D (code t X) x ∨ ∀ z ∈ S, x ⊆ z → ∀ Y ∈ parts N A, Y ⊆ X → ¬ Below N D (code t Y) z

private theorem definable_settled (hS : S ∈ N) (hA : A ∈ N) (hD : D ∈ N) :
    Definable3 N (Settled N S A D) := by
  have hT : IsTransitiveClass N := trans
  have hB : Definable2 N (Below N D) :=
    (DefinablePred.bex_const hT (mathiasPoset N).P_mem
      ((Delta0Pred.pair_mem_const hT nonempty hD 0 2).toDefinable.and
        ((mathiasPoset N).delta0_le 1 0).toDefinable)).of_iff fun _ _ ↦ Iff.rfl
  have hc (t X x : ℕ) : DefinablePred N (fun ρ ↦ Below N D (code (ρ t) (ρ X)) (ρ x)) :=
    (definable_subst (g := fun ρ ↦ code (ρ t) (ρ X)) (definable_eq_code 0 (t + 1) (X + 1))
      (fun _ h ↦ code_mem (h t) (h X)) (hB.reindex (fun | 0 => 0 | _ => x + 1))).of_iff
        fun _ _ ↦ Iff.rfl
  exact ((hc 1 2 0).or (DefinablePred.ball_const hT hS
    ((PureDelta0.subset 1 0).toDefinablePred.imp (DefinablePred.ball_const hT (parts_mem hA)
      ((PureDelta0.subset 0 4).toDefinablePred.imp (hc 3 0 1).not))))).of_iff fun _ _ ↦ Iff.rfl

/-- The pairs in `D` meet all pairs of a condition below `p` and a node. -/
private def Dense (N : Set ZFSet.{u}) [TransitiveModel N] (S D p : ZFSet.{u}) : Prop :=
  ∀ r, (mathiasPoset N).Le r p → ∀ x ∈ S,
    ∃ r' y, (mathiasPoset N).Le r' r ∧ y ∈ S ∧ x ⊆ y ∧ ZFSet.pair r' y ∈ D

/-- A row of `D` is predense below a pure extension. -/
private theorem exists_pure_row (hS : S ∈ N) (hT : IsBinarySouslinTreeIn N S)
    (h : Cond N s A) (hD : D ∈ N) (hd : Dense N S D (code s A))
    (hm : ∀ r y z, ZFSet.pair r y ∈ D → y ⊆ z → z ∈ S → ZFSet.pair r z ∈ D) (hx : x₀ ∈ S) :
    ∃ x ∈ S, x₀ ⊆ x ∧ ∃ B, Cond N s B ∧ B ⊆ A ∧
      IsPredenseBelow (mathiasPoset N) (TreeFusion.row (mathiasPoset N).P D x) (code s B) := by
  let P := mathiasPoset N
  let ι := {x : ZFSet.{u} // x ∈ S}
  let : Preorder ι := {
    le := fun x y ↦ x.val ⊆ y.val
    le_refl := fun _ _ h ↦ h
    le_trans := fun _ _ _ h k _ hx ↦ k (h hx) }
  let R (x : ι) := Settled N S A D x.val
  have hmono : ∀ i j : ι, ∀ t X, i ≤ j → Node s A t → R i t X → R j t X := by
    intro i j t X hij _ hR
    refine hR.imp (fun ⟨d, hd, h1, h2⟩ ↦ ⟨d, hd, hm _ _ _ h1 hij j.property, h2⟩) fun hR z hz hjz ↦
      hR z hz fun _ h ↦ hjz (hij h)
  have hher : ∀ i : ι, Hereditary N s A (R i) := fun i t X Y _ hX hY _ hYX hR ↦
    hR.imp (fun ⟨d, hd, h1, h2⟩ ↦ ⟨d, hd, h1, (hX.le_shrink hY hYX).trans h2⟩)
      fun hR z hz hiz Z hZ hZY ↦ hR z hz hiz Z hZ fun _ h ↦ hYX (hZY h)
  have hatt : ∀ i : ι, ∀ t X, Node s A t → Cond N t X → X ⊆ A →
      ∃ j ≥ i, ∃ Y, Cond N t Y ∧ Y ⊆ X ∧ R j t Y := by
    intro i t X _ hX _
    by_cases he : ∃ z ∈ S, i.val ⊆ z ∧ ∃ Y ∈ parts N A, Y ⊆ X ∧ Below N D (code t Y) z
    · obtain ⟨z, hz, hiz, Y, hY, hYX, hb⟩ := he
      obtain ⟨hYN, -, hYi⟩ := (mem_parts h.mem).mp hY
      exact ⟨⟨z, hz⟩, hiz, Y, hX.shrink hYN hYi hYX, hYX, .inl hb⟩
    · exact ⟨i, le_refl i, X, hX, fun _ h ↦ h, .inr fun z hz hiz Y hY hYX hb ↦
        he ⟨z, hz, hiz, Y, hY, hYX, hb⟩⟩
  obtain ⟨x₁, hx₁, X₀, hX₀, hXA, h0⟩ := hatt ⟨x₀, hx⟩ s A .base h fun _ h ↦ h
  obtain ⟨x, hxS, hxx, f, hf, hf0, hfs⟩ := hT.exists_chain hS (parts_mem h.mem)
    (Step := fun X x Y ↦ Step s A (Settled N S A D x) X Y)
    (((definable_step h (definable_settled hS h.mem hD)).reindex
      (fun | 0 => 1 | 1 => 0 | _ => 2)).of_iff fun _ _ ↦ Iff.rfl)
    (fun X x y Y hxy hy hst ↦ by
      by_cases hxS : x ∈ S
      · exact hst.mono fun t ht ↦ hmono ⟨x, hxS⟩ ⟨y, hy⟩ t Y hxy
          ((mem_nodes h.seq h.inf.1).mp ht)
      · refine hst.mono fun t ht hR ↦ hR.imp
          (fun ⟨d, hd, h1, h2⟩ ↦ ⟨d, hd, hm _ _ _ h1 hxy hy, h2⟩) fun hR z hz hjz ↦
            hR z hz fun _ h ↦ hjz (hxy h))
    (fun X hX y hy ↦ by
      obtain ⟨j, hj, Y, hY, hst⟩ := exists_step h hmono hher hatt ⟨y, hy⟩ hX
      exact ⟨j.val, j.property, hj, Y, hY, hst⟩)
    ((mem_parts h.mem).mpr ⟨hX₀.mem, hXA, hX₀.inf⟩) x₁.property
  obtain ⟨B, hB, hBA, hall⟩ := fusion_of_chain h (hher ⟨x, hxS⟩) hf
    (hf0.symm ▸ hmono x₁ ⟨x, hxS⟩ s X₀ hxx .base h0) hfs
  refine ⟨x, hxS, fun _ h ↦ hxx (hx₁ h), B, hB, hBA, fun r hr ↦ ?_⟩
  obtain ⟨r', y, hr', hy, hxy, hrD⟩ := hd r (hr.trans (h.le_shrink hB hBA)) x hxS
  obtain ⟨t, X, hX, rfl, ht, hXB⟩ := cond_of_le hB (hr'.trans hr)
  have hXt := hX.subset_tail hXB
  obtain ⟨d, hdP, hdD, hle⟩ := (hall t ht).resolve_right fun hno ↦ hno y hy hxy X
    ((mem_parts h.mem).mpr ⟨hX.mem, fun _ h ↦ hBA (hXB h), hX.inf⟩) hXt
      ⟨_, code_mem_P hX, hrD, .refl (code_mem_P hX)⟩
  exact ⟨d, ZFSet.mem_sep.mpr ⟨hdP, hdD⟩, _, code_mem_P hX, hr',
    ((hB.node ht).le_shrink hX hXt).trans hle⟩

/-- A row of `D` is predense below an `n`-extension. -/
private theorem exists_row (n : ℕ) (hS : S ∈ N) (hT : IsBinarySouslinTreeIn N S)
    (hp : p ∈ (mathiasPoset N).P) (hD : D ∈ N) (hd : Dense N S D p)
    (hm : ∀ r y z, ZFSet.pair r y ∈ D → y ⊆ z → z ∈ S → ZFSet.pair r z ∈ D) (hx : x₀ ∈ S) :
    ∃ x ∈ S, x₀ ⊆ x ∧ ∃ q, LeAt N (zfNat n) q p ∧
      IsPredenseBelow (mathiasPoset N) (TreeFusion.row (mathiasPoset N).P D x) q := by
  let P := mathiasPoset N
  obtain ⟨s, A, h, rfl⟩ := mem_mathiasP.mp hp
  let ι := {x : ZFSet.{u} // x ∈ S}
  let : Preorder ι := {
    le := fun x y ↦ x.val ⊆ y.val
    le_refl := fun _ _ h ↦ h
    le_trans := fun _ _ _ h k _ hx ↦ k (h hx) }
  obtain ⟨j, hj, B, hB, hBA, hk, F, hF, hr⟩ := keep_pieces (ι := ι)
    (P := fun x q ↦ IsPredenseBelow P (TreeFusion.row P.P D x.val) q)
    (fun i j q hij hi r hr ↦ by
      obtain ⟨d, hdr, hc⟩ := hi r hr
      obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hdr
      exact ⟨d, ZFSet.mem_sep.mpr ⟨h1, hm _ _ _ h2 hij j.property⟩, hc⟩) n h
    (fun i t X ht hX hXA ↦ by
      obtain ⟨x, hx, hix, Y, hY, hYX, hpr⟩ := exists_pure_row hS hT hX hD
        (fun r hr ↦ hd r (hr.trans (code_le_code h hX ht hXA))) hm i.property
      exact ⟨⟨x, hx⟩, hix, Y, hY, hYX, hpr⟩) ⟨x₀, hx⟩
  refine ⟨j.val, j.property, hj, _, (leAt_code_iff h hB).mpr ⟨hBA, hk⟩, fun r hrB ↦ ?_⟩
  obtain ⟨r', h1, k, h2⟩ := hr r hrB
  obtain ⟨d, hdr, w, hw, h3, h4⟩ := hF k r' h2
  exact ⟨d, hdr, w, hw, h3.trans h1, h4⟩

end Mathias

/-- **Mathias forcing preserves Souslin trees.** -/
theorem PartitionForcing.preservesSouslin_mathias (N : CTM.{u}) :
    PartitionForcing.Different.PreservesSouslin N (mathiasPoset N.carrier) :=
  letI := mathiasTreeFusion.{u}
  TreeFusion.preservesSouslin N (fun n hS hT hp hD hd hm hx ↦ exists_row n hS hT hp hD hd hm hx)
    mathiasPoset_isProper

/-- Souslin trees of the ground model remain Souslin after the iteration of Mathias forcing. -/
theorem mathiasIter_preserves_binarySouslinTree (M : CTM.{u}) {T : ZFSet.{u}}
    (hTM : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T)
    {G : Set ZFSet.{u}} (hG : IsGeneric (mathiasIterPoset M) G) :
    IsBinarySouslinTreeIn (M.extend (mathiasIterPoset M) hG).carrier T :=
  (ProperIteration.supplies_mathias.mono fun _ _ h ↦
    h ▸ PartitionForcing.preservesSouslin_mathias _).preserves_binarySouslinTree
      (mathiasIterSpec_allProper M) hTM hT hG

end TopologyByExample.Forcing
