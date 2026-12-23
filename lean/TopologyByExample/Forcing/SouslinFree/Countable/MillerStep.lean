/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinFree.Countable.Requirements
public import TopologyByExample.Forcing.Miller.Fusion
public import TopologyByExample.Forcing.Miller.Select
import all TopologyByExample.Forcing.LaverHitting.Fusion
import TopologyByExample.Forcing.Internal.ElementarySeparation

/-!
# Miller forcing is row preserving

Suppose that countably many sets are dense in the part of Miller forcing which lies in a
countable elementary submodel. A fusion in which the trees grafted at each step belong to
the submodel gives a condition below which all these sets are predense.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RowHitting

open TransitiveModel
open LaverHitting (definable2_predense)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N E T : ZFSet.{u}}

/-- Below each cone of the tree T there is a condition of N. -/
def ConesMeet (V : Set ZFSet.{u}) [TransitiveModel V] (N T : ZFSet.{u}) : Prop :=
  ∀ v ∈ T, ∃ W ∈ N, (millerPoset V).Le W T ∧ ∀ x ∈ W, x ⊆ v ∨ v ⊆ x

private theorem definable_conesMeet (hN : N ∈ V) : Definable1 V (ConesMeet V N) :=
  DefinablePred.ball trans 0 (DefinablePred.bex_const trans hN
    (((millerPoset V).delta0_le 0 2).toDefinable.and
      (PureDelta0.ball 0 ((PureDelta0.subset 0 2).or (PureDelta0.subset 2 0))).toDefinablePred))

private theorem ConesMeet.le (h : ConesMeet V N T) (hT : IsMillerTree V T) {v : ZFSet.{u}}
    (hv : v ∈ T) : ∃ W ∈ N, (millerPoset V).Le W (millerSubtree T v) := by
  obtain ⟨W, hW, hWT, hc⟩ := h v hv
  obtain ⟨hWt, -, hs⟩ := millerPoset_le_iff.mp hWT
  exact ⟨W, hW, millerPoset_le_iff.mpr ⟨hWt, hT.subtree hv,
    fun x hx ↦ ZFSet.mem_sep.mpr ⟨hs hx, hc x hx⟩⟩⟩

/-- One step of the fusion: graft members of N below which E is predense. -/
private theorem refine_level (hT : IsMillerTree V T) {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega)
    (hN : N ∈ V) (hE : E ∈ V)
    (hcone : ∀ W ∈ N, IsMillerTree V W → ∀ v ∈ W, millerSubtree W v ∈ N)
    (hd : ∀ W ∈ N, W ∈ (millerPoset V).P → ∃ X ∈ N, X ∈ E ∧ (millerPoset V).Le X W)
    (h : ConesMeet V N T) :
    ∃ S, MillerLeAt V n S T ∧ ConesMeet V N S ∧ IsPredenseBelow (millerPoset V) E S := by
  have hi := millerSite_mem (trans omega_mem hn) hT.1
  obtain ⟨F, hF, hFQ⟩ := (millerSites_all T hn).select hT hi
    (Q := fun X ↦ X ∈ N ∧ X ∈ E)
    ((DefinablePred.mem_const hN 0).and (DefinablePred.mem_const hE 0)) fun v hv ↦ by
      obtain ⟨W, hW, hWT⟩ := h.le hT (ZFSet.mem_sep.mp hv).1
      obtain ⟨X, hX, hXE, hXW⟩ := hd W hW hWT.mem_left
      exact ⟨X, hXW.trans hWT, hX, hXE⟩
  have hpiece {v : ZFSet.{u}} (hv : v ∈ _) : apply F v ⊆ ZFSet.sUnion (ran F) :=
    fun x hx ↦ hF.mem_iff.mpr ⟨v, hv, hx⟩
  refine ⟨_, hF.leAt, fun x hx ↦ ?_, fun R hR ↦ ?_⟩
  · obtain ⟨v, hv, hxv⟩ := hF.mem_iff.mp hx
    have hp := hF.piece hv
    refine ⟨_, hcone _ (hFQ v hv).1 hp x hxv, millerPoset_le_iff.mpr ⟨hp.subtree hxv,
      hF.union_tree, fun y hy ↦ hpiece hv (ZFSet.mem_sep.mp hy).1⟩,
      fun y hy ↦ (ZFSet.mem_sep.mp hy).2⟩
  obtain ⟨v, hv, hc⟩ := hF.predense hn hR
  exact ⟨_, (hFQ v hv).2, hc⟩

/-- Miller forcing meets countably many traces on a countable elementary submodel. -/
theorem meetsTraces_miller : MeetsTraces V (millerPoset V) := by
  intro θ N A T hθ hr hw hn hP hl ha hc hd hTN hTP
  have hT := mem_millerP.mp hTP
  have hNV := hn.1
  rcases (isCountableIn_iff_empty_or_surj ha).mp hc with rfl | ⟨g, hg, hfunc, hsur⟩
  · exact ⟨T, .refl hTP, fun E hE ↦ (ZFSet.notMem_empty E hE).elim⟩
  have hcone : ∀ W ∈ N, IsMillerTree V W → ∀ v ∈ W, millerSubtree W v ∈ N := by
    intro W hW hWT v hv
    have hvN := elemSubmodel_countable_subset hθ hr hw hn.2.2 hW
      (isCountableIn_of_subset hWT.1 (finSeqs_mem_of_mem omega_mem) hWT.2.1
        isCountableIn_finSeqs_omega) hv
    exact elemSubmodel_sep_mem_of_pureDelta0 hθ hr hw hn hW
      ((PureDelta0.subset 0 1).or (PureDelta0.subset 1 0)) [v] (by simpa using hvN)
      fun _ _ ↦ Iff.rfl
  let B := ZFSet.sep (ConesMeet V N) (millerP V)
  have hb : B ∈ V := sep_mem_of_definable (definable_conesMeet hNV) millerP_mem
  have htB : T ∈ B := ZFSet.mem_sep.mpr ⟨hTP, fun v hv ↦ ⟨_, hcone T hTN hT v hv,
    millerSubtree_le hT hv, fun y hy ↦ (ZFSet.mem_sep.mp hy).2⟩⟩
  let R (j U W : ZFSet.{u}) := (j ∈ ZFSet.omega ∧ MillerLeAt V j W U) ∧
    ∃ E ∈ A, ZFSet.pair j E ∈ g ∧ IsPredenseBelow (millerPoset V) E W
  have hR : Definable3 V R :=
    ((DefinablePred.mem_const omega_mem 0).and (DefinablePred.millerLeAt 0 2 1)).and
      (DefinablePred.bex_const trans ha
        ((Delta0Pred.pair_mem_const trans nonempty hg 1 0).toDefinable.and
          ((definable2_predense (millerPoset V)).reindex (fun | 0 => 0 | _ => 3))))
  obtain ⟨f, hf, hF, hstart, hstep⟩ := exists_sequence_of_definable hb htB hR
    (fun j hj U hu ↦ by
      obtain ⟨hu', hu''⟩ := ZFSet.mem_sep.mp hu
      have he := apply_mem_codomain hfunc hj
      obtain ⟨W, hW, hWc, hWp⟩ := refine_level (mem_millerP.mp hu') hj hNV (trans ha he)
        hcone (hd _ he) hu''
      exact ⟨W, ZFSet.mem_sep.mpr ⟨hW.le.mem_left, hWc⟩, ⟨hj, hW⟩, _, he,
        pair_apply_mem (isFunction_of_isFunc hfunc) ((dom_eq_of_isFunc hfunc).symm ▸ hj), hWp⟩)
  have hF' : ZFSet.IsFunc ZFSet.omega (millerP V) f := by
    refine ⟨fun p hp ↦ ?_, hF.2⟩
    obtain ⟨j, hj, U, hu, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hj, (ZFSet.mem_sep.mp hu).1⟩
  obtain ⟨S, -, hs⟩ := miller_fusion hf hF' (fun j hj ↦ (hstep j hj).1.2)
  refine ⟨S, hstart ▸ (hs ∅ ZFSet.omega_zero).le, fun E he ↦ ?_⟩
  obtain ⟨j, hj, hjE⟩ := hsur E he
  obtain ⟨E', _, hjE', hh⟩ := (hstep j hj).2
  have heq : E = E' := (apply_eq_of_mem (isFunction_of_isFunc hfunc) hjE).symm.trans
    (apply_eq_of_mem (isFunction_of_isFunc hfunc) hjE')
  subst E'
  exact fun W hW ↦ hh W (hW.trans (hs _ (ZFSet.omega_succ hj)).le)

/-- Miller forcing is row preserving. -/
theorem rowPreserving_miller : RowPreserving V (millerPoset V) :=
  meetsTraces_miller.rowPreserving

end TopologyByExample.Forcing.RowHitting
