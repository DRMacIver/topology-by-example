/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Rows.Requirements
public import TopologyByExample.Forcing.PartitionTight.Closure
public import TopologyByExample.Forcing.FarRelationRows.CopyForm
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# Copies of row preserving posets

A copy `R` of a poset `Q` need not have a copy map in a countable elementary submodel which contains
`R`. If the poset `Q` belongs to every such submodel, then a copy map does also
(`IsCopy.exists_mem_submodel`). This is the case for posets which are definable without parameters.
Then generic conditions for the submodel can be moved from `Q` to `R`, and `R` is row preserving if
`Q` is (`IsCopy.indexedRowPreserving`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration CanjarIteration NamedOrder PPointLimit PartitionTight
open LaverHitting (choices)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R Q : ForcingPoset V} {π θ N : ZFSet.{u}}

/-- The poset `Q` belongs to all suitable submodels which contain `R`. -/
def InSubmodels (R Q : ForcingPoset V) : Prop :=
  ∀ θ N, Model V θ N → powersetIn V R.P ∈ heredCardLtIn V θ → R.P ∈ N → R.le ∈ N →
    Q.P ∈ N ∧ Q.le ∈ N

/-- The formula for copy maps describes them. -/
theorem isCopy_iff_mapsF : IsCopy R Q π ↔ π ∈ V ∧ MapsF R.P R.le Q.P Q.le π := by
  constructor
  · refine fun C ↦ ⟨C.mem, C.func, fun q hq ↦ ?_, fun a ha b hb q _ q' _ h1 h2 ↦ ?_⟩
    · obtain ⟨a, ha, h⟩ := C.onto q hq
      exact ⟨a, ha, (C.pair_iff ha).mpr h⟩
    · obtain rfl := (C.pair_iff ha).mp h1
      obtain rfl := (C.pair_iff hb).mp h2
      exact C.le_iff a ha b hb
  · rintro ⟨hπ, h1, h2, h3⟩
    have hf := isFunction_of_isFunc h1
    have hp {a} (ha : a ∈ R.P) := pair_apply_mem hf ((dom_eq_of_isFunc h1).symm ▸ ha)
    refine ⟨hπ, h1, fun q hq ↦ ?_, fun a ha b hb ↦ ?_⟩
    · obtain ⟨a, ha, h⟩ := h2 q hq
      exact ⟨a, ha, apply_eq_of_mem hf h⟩
    · exact h3 a ha b hb _ (apply_mem_codomain h1 ha) _ (apply_mem_codomain h1 hb) (hp ha) (hp hb)

theorem pureDelta0_mapsF : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    MapsF (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 0) :=
  (PureDelta0.isFunc 1 3 0).and ((PureDelta0.ball 3 (PureDelta0.bex 2
    (PureDelta0.pair_mem 0 1 2))).and (PureDelta0.ball 1 (PureDelta0.ball 2 (PureDelta0.ball 5
      (PureDelta0.ball 6 ((PureDelta0.pair_mem 3 1 4).imp ((PureDelta0.pair_mem 2 0 4).imp
        ((PureDelta0.pair_mem 3 2 6).iff (PureDelta0.pair_mem 1 0 8)))))))))

section

variable (C : IsCopy R Q π)

include C

/-- **Copy maps in submodels.** A submodel containing a poset and a copy of it contains a map which
shows this. -/
theorem _root_.TopologyByExample.Forcing.NamedOrder.IsCopy.exists_mem_submodel
    (hm : Model V θ N) (hP : R.P ∈ N) (hle : R.le ∈ N) (hP' : Q.P ∈ N)
    (hle' : Q.le ∈ N) : ∃ π' ∈ N, IsCopy R Q π' := by
  obtain ⟨h, H, -⟩ := IsoPair.refl hm.mem hm.regular hm.large hm.elem
  obtain ⟨π', hπ', h⟩ := exists_mem_left H pureDelta0_mapsF
    (ρ := fun | 0 => R.P | 1 => R.le | 2 => Q.P | _ => Q.le)
    (fun i ↦ by rcases i with _ | _ | _ | i <;> assumption)
    ⟨π, subset_mem_heredCardLtIn_of_mem hm.mem hm.regular.1 C.mem
      (prod_mem_heredCardLtIn hm.mem hm.regular hm.omega (hm.elem.2.2.1 hP)
        (hm.elem.2.2.1 hP')) C.func.1, (isCopy_iff_mapsF.mp C).2⟩
  exact ⟨π', hπ', isCopy_iff_mapsF.mpr ⟨hm.trans hπ', h⟩⟩

/-- The conditions which are mapped to a given one form a class of equivalent conditions. -/
theorem _root_.TopologyByExample.Forcing.NamedOrder.IsCopy.le_of_eq
    {a b : ZFSet.{u}} (ha : a ∈ R.P) (hb : b ∈ R.P) (h : apply π a = apply π b) :
    R.Le a b :=
  (C.le_iff a ha b hb).mpr (h ▸ Q.le_refl _ (C.map_mem ha))

/-- The map preserves membership in the submodel. -/
theorem _root_.TopologyByExample.Forcing.NamedOrder.IsCopy.map_mem_submodel
    (hm : Model V θ N) (hπ : π ∈ N) (hP' : Q.P ∈ N) {a : ZFSet.{u}}
    (ha : a ∈ R.P) (haN : a ∈ N) : apply π a ∈ N := by
  have hne : ∃ x, x ∈ N := ⟨_, haN⟩
  obtain ⟨q, hqN, hq⟩ := hm.pick (sep_mem_model hm hP' (R := fun q ↦ ZFSet.pair a q ∈ π)
    (by bdef hne)) ⟨_, ZFSet.mem_sep.mpr ⟨C.map_mem ha, (C.pair_iff ha).mpr rfl⟩⟩
  exact (C.pair_iff ha).mp (ZFSet.mem_sep.mp hq).2 ▸ hqN

/-- **Generic conditions for the submodel** can be moved to the copy. -/
theorem _root_.TopologyByExample.Forcing.NamedOrder.IsCopy.isNGenericIn
    (hm : Model V θ N) (hπ : π ∈ N) (hP' : Q.P ∈ N) {a : ZFSet.{u}}
    (ha : a ∈ R.P) (h : IsNGenericIn V Q N (apply π a)) : IsNGenericIn V R N a := by
  have hne : ∃ x, x ∈ N := ⟨_, hπ⟩
  refine ⟨ha, fun D hD hs hd r hr ↦ ?_⟩
  obtain ⟨q, hq, w, hw, h1, h2⟩ := h.2 _ (sep_mem_model hm hP'
    (R := fun q ↦ ∃ d ∈ D, ZFSet.pair d q ∈ π) (by bdef hne)) ZFSet.sep_subset (fun q hq ↦ by
      obtain ⟨b, hb, rfl⟩ := C.onto q hq
      obtain ⟨d, hd, hdb⟩ := hd b hb
      exact ⟨_, ZFSet.mem_sep.mpr ⟨C.map_mem (hs hd), d, hd, (C.pair_iff (hs hd)).mpr rfl⟩,
        (C.le_iff _ (hs hd) _ hb).mp hdb⟩) _ ((C.le_iff r hr.mem_left a ha).mp hr)
  obtain ⟨hq, hqN⟩ := ZFSet.mem_inter.mp hq
  obtain ⟨-, d', hd', hdq'⟩ := ZFSet.mem_sep.mp hq
  obtain ⟨d, hdN, hds⟩ := hm.pick (sep_mem_model hm hD (R := fun d ↦ ZFSet.pair d q ∈ π)
    (by bdef hne)) ⟨d', ZFSet.mem_sep.mpr ⟨hd', hdq'⟩⟩
  obtain ⟨hdD, hdq⟩ := ZFSet.mem_sep.mp hds
  have he := (C.pair_iff (hs hdD)).mp hdq
  obtain ⟨v, hv, rfl⟩ := C.onto w hw
  exact ⟨d, ZFSet.mem_inter.mpr ⟨hdD, hdN⟩, v, hv, (C.le_iff v hv r hr.mem_left).mpr h1,
    (C.le_iff v hv d (hs hdD)).mpr (he.symm ▸ h2)⟩

/-- **Copies of row preserving posets are row preserving** if the poset belongs to all suitable
submodels which contain the copy. -/
theorem _root_.TopologyByExample.Forcing.NamedOrder.IsCopy.indexedRowPreserving
    (hd : InSubmodels R Q) (hQ : IndexedRows.RowPreserving V Q) :
    IndexedRows.RowPreserving V R := by
  intro J e θ N H T hθ hr h1 hs hn hP hle hJ he hme hH hit hT hTP
  have hm : Model V θ N := ⟨hθ, hr, h1, hn⟩
  obtain ⟨hP', hle'⟩ := hd θ N hm hs hP hle
  obtain ⟨π, hπ, C⟩ := C.exists_mem_submodel hm hP hle hP' hle'
  have hne : ∃ x, x ∈ N := ⟨_, hπ⟩
  have hω := elemSubmodel_omega_mem hθ hr hm.omega hn.2.2 hne
  obtain ⟨S, hS, hgen, hpre⟩ := hQ J e hθ hr h1
    (powerset_mem_of_copy C hθ hr hm.omega hs (hn.2.2.1 hP')) hn hP' hle' hJ he hme hH hit
      (C.map_mem_submodel hm hπ hP' hTP hT) (C.map_mem hTP)
  obtain ⟨a, ha, rfl⟩ := C.onto S hS.mem_left
  refine ⟨a, (C.le_iff a ha T hTP).mpr hS, C.isNGenericIn hm hπ hP' ha hgen, fun D hD hDt r hr ↦ ?_⟩
  obtain ⟨q, hq, w, hw, h1, h2⟩ := hpre _ (sep_mem_model hm (prod_mem_submodel hm hP' hω)
    (R := fun z ↦ ∃ q ∈ Q.P, ∃ i ∈ ZFSet.omega.{u}, z = ZFSet.pair q i ∧ ∃ a ∈ R.P,
      ZFSet.pair a q ∈ π ∧ ZFSet.pair a i ∈ D) (by bdef hne)) (fun q hq m hmJ ↦ by
      obtain ⟨b, hb, rfl⟩ := C.onto q hq
      obtain ⟨i, hi, hie, d, hd, hdb, hdi⟩ := hDt b hb m hmJ
      exact ⟨i, hi, hie, _, C.map_mem hd, (C.le_iff d hd b hb).mp hdb, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨C.map_mem hd, hi⟩, _, C.map_mem hd, i, hi, rfl, d, hd,
          (C.pair_iff hd).mpr rfl, hdi⟩⟩) _ ((C.le_iff r hr.mem_left a ha).mp hr)
  obtain ⟨-, i, hiH, hqi⟩ := ZFSet.mem_sep.mp hq
  obtain ⟨-, q', -, i', -, h, d, hd, hdq, hdi⟩ := ZFSet.mem_sep.mp hqi
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  have he := (C.pair_iff hd).mp hdq
  obtain ⟨v, hv, rfl⟩ := C.onto w hw
  exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, i, hiH, hdi⟩, v, hv, (C.le_iff v hv r hr.mem_left).mpr h1,
    (C.le_iff v hv d hd).mpr (he.symm ▸ h2)⟩

end

/-- Row preservation for all index sets implies row preservation. -/
theorem rowPreserving_of_indexed (h : IndexedRows.RowPreserving V Q) :
    RowHitting.RowPreserving V Q := by
  intro e θ N H T hθ hr h1 hs hn hP hle he hme hH hit hT hTP
  exact h ZFSet.omega e hθ hr h1 hs hn hP hle (elemSubmodel_omega_mem hθ hr
    (hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1) hn.2.2 ⟨_, hP⟩) he hme hH hit hT hTP

end TopologyByExample.Forcing.FarRelationRows
