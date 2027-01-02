/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.OrderAutomorphisms
public import TopologyByExample.Forcing.Internal.Reals.Correspondence
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.SubsetRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomAutomorphisms.Lifts

/-!
# Triviality of automorphisms inside a transitive model

A relation with finite rows inducing an automorphism and a function inducing it by preimages
give equivalent descriptions of triviality. In the forward direction we select a predecessor
in each nonempty column. On any fixed set of the model this selector works modulo finite sets,
since the relation also induces the correct value on its complement. Conversely, transposing
the graph of a function gives a relation whose rows are finite by testing on singletons.

This identifies the two lifting criteria over ZF. A well-order of the reals then links both
of them to the statement about all quotient automorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open RandomAutomorphisms TransitiveModel Filter

variable {M : Set ZFSet.{u}} [TransitiveZF M] {F : ZFSet.{u}}

section

variable (hF : ZFSet.IsFunc (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega) F)
variable (hl : LiftsAut (powersetIn M ZFSet.omega) ZFSet.omega F)
include hF hl

/-- For each induced automorphism a single selector works for all the sets of the model. -/
theorem exists_givenByMap {G : ZFSet.{u}} (hG : G ∈ M)
    (hi : InducesMap (powersetIn M ZFSet.omega) ZFSet.omega F G) :
    ∃ g ∈ M, ZFSet.IsFunc ZFSet.omega ZFSet.omega g ∧
      GivenByMap ZFSet.omega (powersetIn M ZFSet.omega) F g := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨g, hg, hgf, hs⟩ := (WellOrderableIn.ordinal hw isOrdinal_omega).select hw hw
    (P := fun n m ↦ (∃ m' ∈ ZFSet.omega, ZFSet.pair m' n ∈ G) → ZFSet.pair m n ∈ G)
    (by zfdef) fun n hn ↦ by
      by_cases he : ∃ m ∈ ZFSet.omega, ZFSet.pair m n ∈ G
      · obtain ⟨m, hm, h⟩ := he
        exact ⟨m, hm, fun _ ↦ h⟩
      · exact ⟨n, hn, fun h ↦ (he h).elim⟩
  refine ⟨g, hg, hgf, fun x hx x' hx' hxx' ↦ eventually_iff_omega.mpr ?_⟩
  have h₁ := (mem_powersetIn hw).mp hx
  have hy : ZFSet.omega \ x ∈ powersetIn M ZFSet.omega :=
    (mem_powersetIn hw).mpr ⟨sdiff_mem hw h₁.1, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩
  have hy' := apply_mem_codomain hF hy
  have hyy' := pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hy)
  have he := hl.2.1 _ hx _ hx' _ hy _ hy' hxx' hyy' fun n hn ↦
    ZFSet.mem_sdiff.trans (and_iff_right hn)
  filter_upwards [eventually_iff_omega.mp (hi.2 _ hx _ hx' hxx'),
    eventually_iff_omega.mp (hi.2 _ hy _ hy' hyy'), eventually_iff_omega.mp he] with n h h' hc
  have hn := zfNat_mem_omega.{u} n
  have hm := apply_mem_codomain hgf hn
  have hg' := pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hn)
  constructor
  · intro hn'
    obtain ⟨a, ha, ha'⟩ := h.mpr hn'
    have hmn := hs _ hn ⟨_, h₁.2 ha, ha'⟩
    refine ⟨_, ?_, hg'⟩
    by_contra hmx
    exact hc.mp (h'.mp ⟨_, ZFSet.mem_sdiff.mpr ⟨hm, hmx⟩, hmn⟩) hn'
  · rintro ⟨m, hmx, hnm⟩
    by_contra hn'
    obtain ⟨a, ha, ha'⟩ := h'.mpr (hc.mpr hn')
    have hmn := hs _ hn ⟨_, (ZFSet.mem_sdiff.mp ha).1, ha'⟩
    rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hnm] at hmn
    exact hn' (h.mp ⟨m, hmx, hmn⟩)

/-- A map inducing an automorphism has finite fibres, so its transpose is a relation with
finite rows in the same model. -/
theorem exists_inducesMap {g : ZFSet.{u}} (hg : g ∈ M)
    (hi : GivenByMap ZFSet.omega (powersetIn M ZFSet.omega) F g) :
    ∃ G ∈ M, G ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
      InducesMap (powersetIn M ZFSet.omega) ZFSet.omega F G := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  let G := ZFSet.pairSep (fun m n ↦ ZFSet.pair n m ∈ g) ZFSet.omega ZFSet.omega
  have hG : G ∈ M :=
    pairSep_mem (P := fun m n ↦ ZFSet.pair n m ∈ g) (by zfdef) hw hw
  refine ⟨G, hG, ?_, fun m hm ↦ eventually_iff_omega.mpr ?_,
    fun x hx x' hx' hxx' ↦ ?_⟩
  · intro z hz
    obtain ⟨m, hm, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hm, hn⟩
  · have hx : ({m} : ZFSet.{u}) ∈ powersetIn M ZFSet.omega :=
      (mem_powersetIn hw).mpr ⟨singleton_mem (trans hw hm),
        fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hm⟩
    have hx' := apply_mem_codomain hF hx
    have hxx' := pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hx)
    have he := (hl.2.2.1 _ hx _ hx' hxx').mp ⟨m, hm, fun n _ hmn heq ↦
      ZFSet.mem_irrefl _ (ZFSet.mem_singleton.mp heq ▸ hmn)⟩
    filter_upwards [eventually_iff_omega.mp (hi _ hx _ hx' hxx'), eventually_iff_omega.mp he]
      with n hn hn'
    exact fun h ↦ hn' (hn.mpr ⟨m, ZFSet.mem_singleton.mpr rfl, (pair_mem_pairSep.mp h).2.2⟩)
  · obtain ⟨k, hk, h⟩ := hi _ hx _ hx' hxx'
    refine ⟨k, hk, fun n hn hkn ↦ Iff.trans ?_ (h n hn hkn).symm⟩
    exact ⟨fun ⟨m, hm, hmn⟩ ↦ ⟨m, hm, (pair_mem_pairSep.mp hmn).2.2⟩,
      fun ⟨m, hm, hnm⟩ ↦ ⟨m, hm, pair_mem_pairSep.mpr
        ⟨((mem_powersetIn hw).mp hx).2 hm, hn, hnm⟩⟩⟩

end

namespace Tr

/-- The finite-row condition is equivalent in ZF to triviality for lifts. -/
theorem lifts_iff_automorphismsInducedIn :
    ¬ NontrivialAutomorphismIn M ↔ AutomorphismsInducedIn M := by
  constructor
  · intro h F hFM hF hl
    by_contra h'
    refine h ⟨F, hFM, hF, (liftsOrderAut_iff_liftsAut hF).mpr hl, fun g hg _ hi ↦ ?_⟩
    exact h' (exists_inducesMap hF hl hg hi)
  · rintro h ⟨F, hFM, hF, ho, hn⟩
    have hl := (liftsOrderAut_iff_liftsAut hF).mp ho
    obtain ⟨G, hG, -, hi⟩ := h _ hFM hF hl
    obtain ⟨g, hg, hgf, hg'⟩ := exists_givenByMap hF hl hG hi
    exact hn g hg hgf hg'

theorem iff_induced_of_wellOrderable (hr : WellOrderableIn M (powersetIn M ZFSet.omega)) :
    Tr M ↔ AutomorphismsInducedIn M :=
  (iff_of_wellOrderable hr).trans lifts_iff_automorphismsInducedIn

/-- Recover the usual criterion for all automorphisms in a ZFC model. -/
theorem iff_automorphismsInducedIn {M : Set ZFSet.{u}} [TransitiveModel M] :
    Tr M ↔ AutomorphismsInducedIn M :=
  iff_induced_of_wellOrderable (wellOrderableIn (powersetIn_mem omega_mem))

end Tr

end TopologyByExample.Forcing.Internal
