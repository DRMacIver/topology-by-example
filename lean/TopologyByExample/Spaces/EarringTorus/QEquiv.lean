/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EarringTorus.Quotient
public import TopologyByExample.Spaces.EarringTorus.Equiv
import all TopologyByExample.Spaces.EarringTorus.Shift
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Homotopy type of the quotient earring attachment

The slide and shrink homotopies descend through the chart quotient since
the parameter interval is locally compact. The base can be any space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology unitInterval ContinuousMap

namespace TopologyByExample.EarringTorus

variable {K : Type} [TopologicalSpace K] {x : K} (a : Path x x)

private theorem continuous_qfamily (f : I → Data a (Space a))
    (hb : Continuous fun p : I × K ↦ pack a ((f p.1).onBase p.2))
    (hc : Continuous fun p : I × I × I ↦ pack a ((f p.1).onCollar p.2.1 p.2.2))
    (hs : Continuous fun p : I × I × HawaiianEarring ↦ pack a ((f p.1).onSheet p.2.1 p.2.2)) :
    Continuous fun p : I × QSpace a ↦ pack a ((f p.1).lift ((pack a).symm p.2)) := by
  apply (qglue a).continuous_lift_prod_right
  change Continuous fun p : I × Source K ↦ pack a ((f p.1).lift (glue a p.2))
  simp_rw [Data.lift_glue]
  exact continuous_on_sum _ hb (continuous_on_sum _ hc hs)

private theorem continuous_qturn {Y : Type} [TopologicalSpace Y] {r s t : Y → I}
    (hr : Continuous r) (hs : Continuous s) (ht : Continuous t) :
    Continuous fun p ↦ pack a (collar a (r p) (turn (s p) (t p))) := by
  unfold turn
  simp_rw [apply_ite (collar a _), apply_ite (pack a)]
  refine Continuous.if_le ((qcollar a).comp (hr.prodMk (by fun_prop)))
    ((qcollar a).comp (hr.prodMk (by fun_prop))) (by fun_prop) continuous_const ?_
  intro p h
  simp [h, collar_ends]

private theorem continuous_qmove :
    Continuous fun p : I × I × HawaiianEarring ↦ pack a (move a p.1 p.2.1 p.2.2) := by
  unfold move
  simp_rw [apply_ite (pack a)]
  refine Continuous.if_le ((qsheet a).comp (Continuous.prodMk (by fun_prop) continuous_snd.snd))
    ((qrim a).comp (by fun_prop)) (by fun_prop) continuous_const ?_
  intro p h
  simp [h]

/-- Sliding the sheets to the rim is continuous in the quotient topology. -/
theorem continuous_qslide :
    Continuous fun p : I × QSpace a ↦ pack a ((slide a p.1).lift ((pack a).symm p.2)) :=
  continuous_qfamily a (slide a) ((qbase a).comp continuous_snd)
    (continuous_qturn a continuous_snd.fst (continuous_fst.mul continuous_snd.fst)
      continuous_snd.snd) (continuous_qmove a)

/-- Shrinking the twisted collar is continuous in the quotient topology. -/
theorem continuous_qshrink :
    Continuous fun p : I × QSpace a ↦ pack a ((shrink a p.1).lift ((pack a).symm p.2)) :=
  continuous_qfamily a (shrink a) ((qbase a).comp continuous_snd)
    (continuous_qturn a (continuous_fst.mul continuous_snd.fst)
      (continuous_fst.mul continuous_snd.fst) continuous_snd.snd)
    (continuous_qturn a continuous_fst continuous_fst continuous_snd.fst)

/-- Projection of the quotient earring attachment is a homotopy equivalence. -/
def qequiv : QSpace a ≃ₕ K := by
  let p : C(QSpace a, K) :=
    ⟨fun z ↦ proj a ((pack a).symm z), (proj a).continuous.comp (qunpack a)⟩
  let i : C(K, QSpace a) := ⟨fun y ↦ pack a (base a y), qbase a⟩
  let g : C(QSpace a, QSpace a) := ⟨fun z ↦ pack a ((shrink a 1).lift ((pack a).symm z)),
    (continuous_qshrink a).comp (continuous_const.prodMk continuous_id)⟩
  have h₁ : Homotopic (ContinuousMap.id _) g :=
    ⟨⟨⟨_, continuous_qslide a⟩,
      fun z ↦ congrArg (pack a) (slide_start a ((pack a).symm z)),
      fun z ↦ congrArg (pack a) (slide_finish a ((pack a).symm z))⟩⟩
  have h₂ : Homotopic (i.comp p) g :=
    ⟨⟨⟨_, continuous_qshrink a⟩,
      fun z ↦ congrArg (pack a) (shrink_start a ((pack a).symm z)), fun _ ↦ rfl⟩⟩
  exact ⟨p, i, h₂.trans h₁.symm, .refl _⟩

/-- Semilocal contractibility passes from the base to its quotient earring attachment. -/
theorem qsemi (h : LocalHomotopy.SemiContractible K) :
    LocalHomotopy.SemiContractible (QSpace a) := by
  intro z
  let e := qequiv a
  obtain ⟨s, hs, y, hy⟩ := h (e z)
  refine ⟨e ⁻¹' s, e.continuous.continuousAt.preimage_mem_nhds hs, e.invFun y, ?_⟩
  let j : C(↥(e ⁻¹' s), QSpace a) := ⟨Subtype.val, continuous_subtypeVal⟩
  let u : C(↥(e ⁻¹' s), s) :=
    ⟨fun v ↦ ⟨e v.val, v.property⟩, (e.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  exact (e.left_inv.symm.comp (.refl j)).trans (Homotopic.comp (.refl e.invFun) (hy.comp (.refl u)))

end TopologyByExample.EarringTorus
