/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Basic
public import TopologyByExample.Forcing.Model.Quotient
public import TopologyByExample.Forcing.Model.RelabelSets
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The Kolmogorov quotient in ZF

A point in the quotient is its actual class of indistinguishable points.
Although the point map need not be injective, the induced change of
coordinates on open sets is injective. This gives the full correspondence
on families of opens without selecting any representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal.Space

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] (S : Space M)
  {x y U V A B C : ZFSet.{u}}

/-- Indistinguishability with respect to the given topology. -/
def Same (x y : ZFSet.{u}) := ∀ U ∈ S.opens, x ∈ U ↔ y ∈ U

theorem same_equivalence : Equivalence S.Same :=
  ⟨fun _ _ _ ↦ Iff.rfl, fun h _ hu ↦ (h _ hu).symm,
    fun h k _ hu ↦ (h _ hu).trans (k _ hu)⟩

namespace Kolmogorov

/-- The map of points. -/
def proj := QuotientSet.block S.carrier S.Same

/-- The set of equivalence classes. -/
def carrier := QuotientSet.space S.carrier S.Same

/-- Send a subset to its direct image. -/
def send (U : ZFSet.{u}) := imageOf U (proj S)

theorem carrier_mem : carrier S ∈ M := by
  have := S.opens_mem
  exact QuotientSet.space_mem S.carrier_mem (by unfold Same; zfdef)

theorem mem_carrier : A ∈ carrier S ↔ ∃ x ∈ S.carrier, A = proj S x := QuotientSet.mem_space

theorem maps (hx : x ∈ S.carrier) : proj S x ∈ carrier S := QuotientSet.proj hx

theorem proj_eq (hx : x ∈ S.carrier) : proj S x = proj S y ↔ S.Same x y :=
  QuotientSet.block_eq_iff S.same_equivalence hx

theorem mem_send : A ∈ send S U ↔ ∃ x ∈ U, A = proj S x := mem_imageOf

theorem send_mem (hx : x ∈ U) : proj S x ∈ send S U :=
  (mem_send S).mpr ⟨x, hx, rfl⟩

theorem send_subset (hu : U ∈ S.opens) : send S U ⊆ carrier S := by
  intro A ha
  obtain ⟨x, hx, rfl⟩ := (mem_send S).mp ha
  exact maps S (S.topology.subset hu hx)

theorem proj_mem (hu : U ∈ S.opens) (hx : x ∈ S.carrier) : proj S x ∈ send S U ↔ x ∈ U := by
  refine ⟨fun h ↦ ?_, send_mem S⟩
  obtain ⟨y, hy, he⟩ := (mem_send S).mp h
  exact ((proj_eq S hx).mp he _ hu).mpr hy

/-- Distinct opens remain distinct on the set of classes. -/
def openLabels : Relabel M S.opens where
  mem := S.opens_mem
  label := send S
  term := by
    have := S.opens_mem
    have := S.carrier_mem
    unfold send proj QuotientSet.block Same
    zfdef
  inj := by
    intro U hu V hv he
    ext x
    change send S U = send S V at he
    exact ⟨fun hx ↦ (proj_mem S hv (S.topology.subset hu hx)).mp (he ▸ send_mem S hx),
      fun hx ↦ (proj_mem S hu (S.topology.subset hv hx)).mp (he.symm ▸ send_mem S hx)⟩

theorem send_inter (hu : U ∈ S.opens) (hv : V ∈ S.opens) :
    send S U ∩ send S V = send S (U ∩ V) := by
  ext A
  rw [ZFSet.mem_inter, mem_send S (U := U), mem_send S (U := U ∩ V)]
  constructor
  · rintro ⟨⟨x, hx, rfl⟩, h⟩
    exact ⟨x, ZFSet.mem_inter.mpr ⟨hx, (proj_mem S hv (S.topology.subset hu hx)).mp h⟩, rfl⟩
  · rintro ⟨x, hx, rfl⟩
    obtain ⟨h, k⟩ := ZFSet.mem_inter.mp hx
    exact ⟨⟨x, h, rfl⟩, send_mem S k⟩

theorem send_union : ZFSet.sUnion ((openLabels S).image B) = send S (ZFSet.sUnion B) := by
  ext A
  rw [ZFSet.mem_sUnion, (openLabels S).exists_image, mem_send]
  constructor
  · rintro ⟨U, hu, ha⟩
    obtain ⟨x, hx, rfl⟩ := (mem_send S).mp ha
    exact ⟨x, ZFSet.mem_sUnion.mpr ⟨U, hu, hx⟩, rfl⟩
  · rintro ⟨x, hx, rfl⟩
    obtain ⟨U, hu, hx⟩ := ZFSet.mem_sUnion.mp hx
    exact ⟨U, hu, send_mem S hx⟩

/-- The quotient by topological indistinguishability. -/
def space : Space M where
  carrier := carrier S
  opens := (openLabels S).image S.opens
  carrier_mem := carrier_mem S
  opens_mem := (openLabels S).image_mem S.opens_mem
  topology := by
    let r := openLabels S
    refine ⟨r.forall_image.mpr (fun _ hu ↦ send_subset S hu), r.maps S.topology.univ_open,
      r.forall_image.mpr ?_, r.forall_power.mpr ?_⟩
    · intro U hu
      refine r.forall_image.mpr fun V hv ↦ ?_
      exact (send_inter S hu hv).symm ▸ r.maps (S.topology.inter hu hv)
    · intro C hc
      exact (send_union S).symm ▸ r.maps (S.topology.sUnion hc)

theorem mem_opens : A ∈ (space S).opens ↔ ∃ U ∈ S.opens, A = send S U :=
  (openLabels S).mem_image

theorem isOpen (hu : U ∈ S.opens) : send S U ∈ (space S).opens :=
  (openLabels S).maps hu

end Kolmogorov

end TopologyByExample.Forcing.Internal.Space
