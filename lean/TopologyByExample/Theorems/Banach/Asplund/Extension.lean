/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Asplund.Transfer
public import TopologyByExample.Theorems.Banach.Operators.SeparableLift
public import TopologyByExample.Theorems.Banach.Operators.DualExtension
public import Mathlib.Analysis.Normed.Group.Quotient
public import Mathlib.Topology.Algebra.Module.ContinuousLinearMap.Quotient

/-!
# Asplundness as a three-space property

A real Banach space is Asplund exactly when a closed subspace and the
quotient by it are Asplund. For the extension direction, enlarge a
separable subspace so that its image is closed, then apply the separable
dual version to the restricted map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.Banach

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {q : E →L[ℝ] F}

/-- Banach quotients of Asplund spaces are Asplund. -/
theorem IsAsplund.of_surjective (h : IsAsplund E) (hq : Surjective q) : IsAsplund F := by
  intro Y hc _
  obtain ⟨A, ha, hs, p, hp, -⟩ := exists_separable_lift hq Y hc
  have : CompleteSpace A := ha.completeSpace_coe
  have : CompleteSpace Y := hc.completeSpace_coe
  have := h A ha hs
  exact (isClosedEmbedding_transpose_of_surjective hp).isEmbedding.separableSpace

/-- Asplundness is preserved by extensions of real Banach spaces. -/
theorem isAsplund_of_ker_of_surjective (hq : Surjective q)
    (hk : IsAsplund q.ker) (hf : IsAsplund F) : IsAsplund E := by
  intro W _ _
  let u := q.comp W.subtypeL
  let Y := u.range.topologicalClosure
  have hc : IsClosed (Y : Set F) := u.range.isClosed_topologicalClosure
  have : CompleteSpace Y := hc.completeSpace_coe
  have : SeparableSpace Y := (isSeparable_range u.continuous).closure.separableSpace
  have hd : IsSeparable (W : Set E) := IsSeparable.of_subtype _
  obtain ⟨A, ha, hs, hW, p, hp, he⟩ := exists_separable_lift_containing hq Y hc hd
    (fun x hx ↦ u.range.le_topologicalClosure ⟨⟨x, hx⟩, rfl⟩)
  have : CompleteSpace A := ha.completeSpace_coe
  have hm (x : p.ker) : (x.val : E) ∈ q.ker := by
    change q x.val = 0
    rw [← he, show p x.val = 0 from x.property]
    rfl
  let i := (A.subtypeL.comp p.ker.subtypeL).codRestrict q.ker hm
  have hi : IsEmbedding i := .of_comp i.continuous q.ker.subtypeL.continuous
    (A.isEmbedding_subtypeL.comp p.ker.isEmbedding_subtypeL)
  have := hk.separableSpace_dual_of_isEmbedding hi
  have := hf.separableSpace_dual_closure_range u
  have := separableSpace_dual_of_surjective hp
  let j := W.subtypeL.codRestrict A fun x ↦ hW x.property
  exact separableSpace_dual_of_isEmbedding (i := j)
    (.of_comp j.continuous A.subtypeL.continuous W.isEmbedding_subtypeL)

/-- The three-space theorem in terms of an arbitrary surjection. -/
theorem isAsplund_iff_of_surjective (hq : Surjective q) :
    IsAsplund E ↔ IsAsplund q.ker ∧ IsAsplund F :=
  ⟨fun h ↦ ⟨h.of_isEmbedding q.ker.isEmbedding_subtypeL, h.of_surjective hq⟩,
    fun h ↦ isAsplund_of_ker_of_surjective hq h.1 h.2⟩

/-- The three-space theorem in terms of a closed submodule and the quotient. -/
theorem isAsplund_iff_submodule_quotient (S : Submodule ℝ E) [IsClosed (S : Set E)] :
    IsAsplund E ↔ IsAsplund S ∧ IsAsplund (E ⧸ S) := by
  have h := isAsplund_iff_of_surjective (q := S.mkQL) S.mkQ_surjective
  rwa [show S.mkQL.ker = S from S.ker_mkQ] at h

end TopologyByExample.Banach
