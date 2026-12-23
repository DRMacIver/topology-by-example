/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Poset
public import TopologyByExample.Forcing.Sacks.Tree
public import TopologyByExample.Forcing.FarRelationRows.RowsOfCopies
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.PFADefs
import all TopologyByExample.Forcing.Examples.PFADefs
import TopologyByExample.Forcing.Miller.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# Copies of Miller forcing and Sacks forcing

The posets of Miller trees and of Sacks trees are definable without parameters. So they belong to
every suitable elementary submodel which contains a copy of them (`inSubmodels_miller`,
`inSubmodels_sacks`). The copy is used only to see that the poset is hereditarily small.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration CanjarIteration NamedOrder PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R Q : ForcingPoset V} {π θ N X S : ZFSet.{u}}

/-- A hereditarily small set given by a bounded formula with parameters in the submodel belongs to
the submodel. -/
theorem mem_submodel_of_def (hm : Model V θ N) (hX : X ∈ heredCardLtIn V θ)
    {F : (ℕ → ZFSet.{u}) → Prop} (hF : PureDelta0 F) {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ N)
    (h : ∀ T ∈ V, T ∈ X ↔ F (envCons T ρ)) : X ∈ N := by
  have ht := heredCardLtIn_isTransitive hm.mem hm.regular.1
  have hV {x : ZFSet.{u}} (hx : x ∈ heredCardLtIn V θ) : x ∈ V :=
    ((mem_heredCardLtIn hm.mem hm.regular.1).mp hx).1
  obtain ⟨φ, hφ⟩ := PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff
    (hF.reindex fun n ↦ if n = 0 then 0 else n + 1).toPureFormula)
  refine elemSubmodel_mem_of_unique_def hm.elem.2.2 (φ := φ) hρ hX fun Y hY ↦ ?_
  rw [hφ {z | z ∈ heredCardLtIn V θ} (fun _ _ hu hv ↦ ht _ hu hv) _ (fun j ↦ by
    cases j with
    | zero => exact hY
    | succ j => exact hm.elem.2.2.1 (hρ j))]
  have he (T : ZFSet.{u}) : (envCons T (envCons Y ρ) ∘ fun n ↦ if n = 0 then 0 else n + 1) =
      envCons T ρ := by
    funext n
    cases n <;> rfl
  simp only [he]
  change (∀ T ∈ heredCardLtIn V θ, T ∈ Y ↔ F (envCons T ρ)) ↔ Y = X
  constructor
  · exact fun h' ↦ ZFSet.ext fun T ↦
      ⟨fun hT ↦ (h T (hV (ht _ hY hT))).mpr ((h' T (ht _ hY hT)).mp hT),
        fun hT ↦ (h' T (ht _ hX hT)).mpr ((h T (hV (ht _ hX hT))).mp hT)⟩
  · rintro rfl T hT
    exact h T (hV hT)

/-- If a copy of a poset is hereditarily small, then so is the poset, provided that its conditions
are hereditarily small. -/
theorem _root_.TopologyByExample.Forcing.NamedOrder.IsCopy.carrier_mem_hered
    (C : IsCopy R Q π) (hm : Model V θ N)
    (hs : powersetIn V R.P ∈ heredCardLtIn V θ) (hQ : ∀ q ∈ Q.P, q ∈ heredCardLtIn V θ) :
    Q.P ∈ heredCardLtIn V θ := by
  have hPR := powersetIn_mem R.P_mem
  have hPV := R.P_mem
  have hQV := Q.P_mem
  have hπV := C.mem
  refine mem_heredCardLtIn_of_subset hm.mem hm.regular hm.omega hQV hQ ?_
  obtain ⟨-, μ, hμ, hi⟩ := (mem_heredCardLtIn hm.mem hm.regular.1).mp hs
  refine ⟨μ, hμ, hasInjectionIn_trans hQV hPR (trans hm.mem hμ) ?_
    (hasInjectionIn_trans hPR (tc_mem hPR) (trans hm.mem hμ)
      (hasInjectionIn_of_subset hPR (subset_tc _)) hi)⟩
  let E (q d : ZFSet.{u}) : Prop := ∀ a ∈ R.P, a ∈ d ↔ ZFSet.pair a q ∈ π
  have hE {q d : ZFSet.{u}} (h : ZFSet.pair q d ∈ ZFSet.pairSep E Q.P (powersetIn V R.P)) :
      q ∈ Q.P ∧ d ∈ powersetIn V R.P ∧ E q d := by
    obtain ⟨_, hq, _, hd, heq, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hq, hd, h⟩
  refine ⟨ZFSet.pairSep E Q.P (powersetIn V R.P), pairSep_mem (by unfold E; zfdef) hQV hPR,
    ⟨fun z hz ↦ by
      obtain ⟨c, hc, d, hd, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hc, hd⟩, fun q hq ↦ ?_⟩, fun q hq q' hq' d _ h h' ↦ ?_⟩
  · have hqV := trans hQV hq
    have hE' : E q (ZFSet.sep (fun a ↦ ZFSet.pair a q ∈ π) R.P) := fun a ha ↦
      ZFSet.mem_sep.trans (and_iff_right ha)
    refine ⟨_, ZFSet.mem_pairSep.mpr ⟨q, hq, _, (mem_powersetIn hPV).mpr
      ⟨sep_mem_of_definable (by zfdef) hPV, ZFSet.sep_subset⟩, rfl, hE'⟩, fun d hd ↦ ?_⟩
    obtain ⟨-, hd', h⟩ := hE hd
    ext a
    constructor
    · intro ha
      have haP := ((mem_powersetIn hPV).mp hd').2 ha
      exact (hE' a haP).mpr ((h a haP).mp ha)
    · intro ha
      have haP := (ZFSet.mem_sep.mp ha).1
      exact (h a haP).mpr ((hE' a haP).mp ha)
  · obtain ⟨a, ha, rfl⟩ := C.onto q hq
    exact (C.pair_iff ha).mp (((hE h').2.2 a ha).mp
      (((hE h).2.2 a ha).mpr ((C.pair_iff ha).mpr rfl)))

/-- **Definable tree posets.** If the conditions of `Q` are the subsets of `S` with a property given
by a bounded formula with parameters in all submodels, and the order is inclusion, then `Q` belongs
to all suitable submodels which contain a copy of it. -/
theorem _root_.TopologyByExample.Forcing.NamedOrder.IsCopy.inSubmodels
    (C : IsCopy R Q π) {F : (ℕ → ZFSet.{u}) → Prop} (hF : PureDelta0 F)
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ θ N, Model V θ N → R.P ∈ N → ∀ i, ρ i ∈ N)
    (hS : ∀ θ N, Model V θ N → R.P ∈ N → S ∈ N) (hsub : ∀ T ∈ Q.P, T ⊆ S)
    (h : ∀ T ∈ V, T ∈ Q.P ↔ F (envCons T ρ))
    (hle : ∀ z, z ∈ Q.le ↔ ∃ s ∈ Q.P, ∃ t ∈ Q.P, z = ZFSet.pair s t ∧ s ⊆ t) :
    InSubmodels R Q := by
  intro θ N hm hs hP _
  have hSN := hS θ N hm hP
  have hH := C.carrier_mem_hered hm hs fun T hT ↦ subset_mem_heredCardLtIn_of_mem hm.mem
    hm.regular.1 (trans Q.P_mem hT) (hm.elem.2.2.1 hSN) (hsub T hT)
  have hQN := mem_submodel_of_def hm hH hF (hρ θ N hm hP) h
  have hne : ∃ x, x ∈ N := ⟨_, hP⟩
  refine ⟨hQN, ?_⟩
  have he : Q.le = ZFSet.sep (fun z ↦ ∃ s ∈ Q.P, ∃ t ∈ Q.P, z = ZFSet.pair s t ∧ ∀ x ∈ s, x ∈ t)
      (ZFSet.prod Q.P Q.P) := by
    ext z
    rw [ZFSet.mem_sep]
    refine (hle z).trans ⟨fun h ↦ ⟨?_, h⟩, fun h ↦ h.2⟩
    obtain ⟨s, hs, t, ht, rfl, -⟩ := h
    exact ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩
  rw [he]
  exact sep_mem_model hm (prod_mem_submodel hm hQN hQN) (by bdef hne)

section Parameters

variable (hm : Model V θ N) (hne : ∃ x, x ∈ N)

include hm hne

private theorem nat_mem' (n : ℕ) : zfNat.{u} n ∈ N :=
  elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 hne (zfNat_mem_omega n)

private theorem omega_mem' : ZFSet.omega.{u} ∈ N :=
  elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 hne

private theorem finSeqs_mem' {a : ZFSet.{u}} (ha : a ∈ N) : finSeqs a ∈ N :=
  elemSubmodel_finSeqs_mem hm.mem hm.regular hm.omega hm.elem.2.2 ha (omega_mem' hm hne)

end Parameters

/-- **Miller forcing** belongs to all suitable submodels which contain a copy of it. -/
theorem inSubmodels_miller (C : IsCopy R (millerPoset V) π) : InSubmodels R (millerPoset V) := by
  refine C.inSubmodels (S := finSeqs ZFSet.omega) ((PureDelta0.subset 0 2).and
    PureDelta0.millerShape) (ρ := fun | 0 => ∅ | 1 => finSeqs ZFSet.omega | _ => ZFSet.omega)
    (fun θ N hm hP i ↦ ?_) (fun θ N hm hP ↦ finSeqs_mem' hm ⟨_, hP⟩ (omega_mem' hm ⟨_, hP⟩))
    (fun T hT ↦ (mem_millerP.mp hT).2.1) (fun T hT ↦ ?_) fun z ↦ ⟨fun hz ↦ ?_, ?_⟩
  · have hne : ∃ x, x ∈ N := ⟨_, hP⟩
    rcases i with _ | _ | i
    · exact elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 hne
    · exact finSeqs_mem' hm hne (omega_mem' hm hne)
    · exact omega_mem' hm hne
  · exact mem_millerP.trans (and_iff_right hT)
  · obtain ⟨h, s, t, rfl, hst⟩ := ZFSet.mem_sep.mp (show z ∈ millerLe V from hz)
    obtain ⟨hs, ht⟩ := ZFSet.pair_mem_prod.mp h
    exact ⟨s, hs, t, ht, rfl, hst⟩
  · rintro ⟨s, hs, t, ht, rfl, hst⟩
    exact mem_millerLe.mpr ⟨mem_millerP.mp hs, mem_millerP.mp ht, hst⟩

/-- **Sacks forcing** belongs to all suitable submodels which contain a copy of it. -/
theorem inSubmodels_sacks (C : IsCopy R (sacksPoset V) π) : InSubmodels R (sacksPoset V) := by
  refine C.inSubmodels (S := rndBinSeqs) ((PureDelta0.subset 0 4).and PureDelta0.sacksShape)
    (ρ := fun | 0 => ∅ | 1 => zfNat 1 | 2 => finSeqs ZFSet.omega | _ => rndBinSeqs)
    (fun θ N hm hP i ↦ ?_) (fun θ N hm hP ↦ finSeqs_mem' hm ⟨_, hP⟩ (nat_mem' hm ⟨_, hP⟩ 2))
    (fun T hT ↦ (mem_sacksP.mp hT).2.1) (fun T hT ↦ ?_) fun z ↦ ⟨fun hz ↦ ?_, ?_⟩
  · have hne : ∃ x, x ∈ N := ⟨_, hP⟩
    rcases i with _ | _ | _ | i
    · exact elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 hne
    · exact nat_mem' hm hne 1
    · exact finSeqs_mem' hm hne (omega_mem' hm hne)
    · exact finSeqs_mem' hm hne (nat_mem' hm hne 2)
  · exact mem_sacksP.trans (and_iff_right hT)
  · obtain ⟨h, s, t, rfl, hst⟩ := ZFSet.mem_sep.mp (show z ∈ sacksLe V from hz)
    obtain ⟨hs, ht⟩ := ZFSet.pair_mem_prod.mp h
    exact ⟨s, hs, t, ht, rfl, hst⟩
  · rintro ⟨s, hs, t, ht, rfl, hst⟩
    exact mem_sacksLe.mpr ⟨mem_sacksP.mp hs, mem_sacksP.mp ht, hst⟩

end TopologyByExample.Forcing.FarRelationRows
