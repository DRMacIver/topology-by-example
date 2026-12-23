/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.ProductChain
public import TopologyByExample.Forcing.TowerAutomorphisms.Coding
public import TopologyByExample.Forcing.TowerAutomorphisms.Merge
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.TowerAutomorphisms.Dense
import TopologyByExample.Forcing.TowerAutomorphisms.Exists
import TopologyByExample.Forcing.TowerAutomorphisms.Good

/-!
# Souslin trees and the iteration of tower forcings

Let `N` be a larger countable transitive model with the same cardinals `ω₁` and `ω₂`. The iteration
of tower forcings over `N` with the same coding has the same conditions and the same order as the
iteration over the ground model. So the iteration of the ground model has the countable chain
condition in `N`. For the extension `N` by a Souslin tree this shows that the product of the
iteration with the tree has the countable chain condition, and the tree is a Souslin tree in the
extension by each stage of the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel

variable {D : Code.{u}} {M N : CTM.{u}} {α : ZFSet.{u}}

/-- A larger model with the same cardinals `ω₁` and `ω₂`. -/
structure Larger (M N : CTM.{u}) : Prop where
  sub : M.carrier ⊆ N.carrier
  one : aleph1In N.carrier = aleph1In M.carrier
  two : aleph2In N.carrier = aleph2In M.carrier

namespace Larger

variable (h : Larger M N)

include h

/-- A larger model with the same `ω₁` has the same finite conditions. -/
theorem domain_eq (hα : α ∈ M.carrier) : fsDomain N.carrier α = fsDomain M.carrier α := by
  ext p
  rw [mem_fsDomain hα, mem_fsDomain (h.sub hα), h.one]
  constructor
  · rintro ⟨-, hs, hf, hfin⟩
    have hd := CohenSymmetry.finite_out hfin
    have hp : {x | x ∈ p}.Finite := by
      refine (hd.image fun x ↦ ZFSet.pair x (apply p x)).subset fun z hz ↦ ?_
      obtain ⟨x, y, rfl⟩ := hf.1 z hz
      exact ⟨x, mem_dom.mpr ⟨y, hz⟩, congrArg (ZFSet.pair x) (apply_eq_of_mem hf hz)⟩
    have hA := prod_mem hα (aleph1In_mem (M := M.carrier))
    obtain ⟨F, hF, he⟩ := CccPrecaliber.exists_finite_mem hA hp.toFinset fun x hx ↦
      hs (hp.mem_toFinset.mp hx)
    obtain rfl : F = p := ZFSet.ext fun x ↦ (he x).trans hp.mem_toFinset
    have hpM := ((mem_b3FinSubsetsIn hA).mp hF).1
    exact ⟨hpM, hs, hf, CohenSymmetry.finite_in (dom_mem hpM) hd⟩
  · rintro ⟨hp, hs, hf, hfin⟩
    exact ⟨h.sub hp, hs, hf, CohenSymmetry.finite_in (dom_mem (h.sub hp))
      (CohenSymmetry.finite_out hfin)⟩

/-- The coding can be used in the larger model. -/
theorem ok (ok : D.Ok M.carrier) : D.Ok N.carrier where
  S_mem := h.sub ok.S_mem
  E_mem := h.sub ok.E_mem
  X_mem := h.sub ok.X_mem
  sub := ok.sub
  stem := by rw [h.one, h.two]; exact ok.stem
  prom := by rw [h.one, h.two]; exact ok.prom
  surj := by rw [h.one, h.two]; exact ok.surj
  zero := by rw [h.two]; exact ok.zero
  finite := ok.finite
  name := by
    rw [h.two]
    intro L hL x hx
    obtain ⟨ζ, hζ, ν, he, hν⟩ := ok.name L hL x hx
    have hζM := trans aleph2In_mem hζ
    exact ⟨ζ, hζ, ν, he, by rwa [h.domain_eq (insert_mem hζM hζM)]⟩
  empty := ok.empty
  union := ok.union
  low := by rw [h.two]; exact ok.low

/-- The iterations of tower forcings over the two models have the same order. -/
theorem le_iff (ok' : D.Ok M.carrier) {B : Book M} {B' : Book N} (ht : IsTower D B)
    (ht' : IsTower D B') (hα : B.Index α) (hα' : B'.Index α) (p q : ZFSet.{u}) :
    (B'.poset hα').Le p q ↔ (B.poset hα).Le p q := by
  induction α using ZFSet.inductionOn generalizing p q with
  | _ α ih =>
  have hαM := B.index_mem hα
  refine (mem_fsIterLe_iff (B'.index_subset hα') (B'.index_mem hα')).trans
    (Iff.trans ?_ (mem_fsIterLe_iff (B.index_subset hα) hαM).symm)
  rw [h.domain_eq hαM]
  refine and_congr_right fun hp ↦ and_congr_right fun hq ↦ and_congr_right fun hd ↦
    forall₂_congr fun β hβ ↦ ?_
  have hβα := (cond_spec hα hq).2.2.1 hβ
  have hβ2 := B.index_subset hα hβα
  have hβ2' := B'.index_subset hα' hβα
  have hi := B.index_lt hβ2
  have hi' := B'.index_lt hβ2'
  have hβM := B.index_mem hi
  have ha := ((cond_spec hα hp).2.2.2 β (hd hβ)).1
  have hb := ((cond_spec hα hq).2.2.2 β hβ).1
  have hr := Book.restrict_mem_domain hα hi (B.subset_of_mem hα hβα) hp
  have hle := ih β hβα hi hi'
  have hD {x : ZFSet.{u}} : x ∈ fsDomain N.carrier β ↔ x ∈ fsDomain M.carrier β := by
    rw [h.domain_eq hβM]
  -- a filter which is generic over the larger model is generic over the smaller one
  have hgen {K : Set ZFSet.{u}} (hK : IsGeneric (B'.poset hi') K) : IsGeneric (B.poset hi) K := by
    refine ⟨⟨fun x hx ↦ hD.mp (hK.subset hx), hK.one_mem, fun x y hx hy hxy ↦
      hK.upward hx (hD.mpr hy) ((hle x y).mpr hxy), fun x y hx hy ↦ ?_⟩,
        fun E hE hEd ↦ hK.meets_dense E (h.sub hE) fun x hx ↦ ?_⟩
    · obtain ⟨z, hz, h1, h2⟩ := hK.directed hx hy
      exact ⟨z, hz, (hle z x).mp h1, (hle z y).mp h2⟩
    · obtain ⟨y, hy, h1⟩ := hEd x (hD.mp hx)
      exact ⟨y, hy, (hle y x).mpr h1⟩
  have hg' : B'.Good β := good (h.ok ok') ht' hβ2'
  have hg : B.Good β := good ok' ht hβ2
  refine (imp_iff_right hg').trans (Iff.trans ?_ (imp_iff_right hg).symm)
  have ha' : apply p β ∈ aleph1In N.carrier := h.one.symm ▸ ha
  have hb' : apply q β ∈ aleph1In N.carrier := h.one.symm ▸ hb
  refine (fsNameMem_iff_forall_generic N B'.mem B'.func hi' (Book.name_mem hβ2') (hD.mpr hr)
    ha' hb').trans ⟨fun hN ↦ ?_, fun hM K hK hpK ↦ ?_⟩
  · by_contra hno
    simp only [FSNameMem, not_forall, not_exists, not_and, exists_prop] at hno
    obtain ⟨s, hs, hsp, hno⟩ := hno
    obtain ⟨K, hK, hsK⟩ := exists_generic N (B'.poset hi') (hD.mpr hs)
    have hK' := hgen hK
    have hrel := (ht β hβ2 K hK' _ ha _ hb).mpr ((ht' β hβ2' K hK _ ha' _ hb').mp
      (hN K hK (hK'.upward hsK hr hsp)))
    obtain ⟨-, -, t, htF, htK⟩ := mem_fsEvalRel.mp hrel
    have htK := (mem_genericSet hK'.subset).mp htK
    obtain ⟨r, hrK, hrs, hrt⟩ := hK'.directed hsK htK
    exact hno r (hK'.subset hrK) hrs t htF (hK'.subset htK) hrt
  · exact (ht' β hβ2' K hK _ ha' _ hb').mpr ((ht β hβ2 K (hgen hK) _ ha _ hb).mp
      ((fsNameMem_iff_forall_generic M B.mem B.func hi (Book.name_mem hβ2) hr ha hb).mp hM K
        (hgen hK) hpK))

/-- The iteration of the smaller model has no uncountable antichain in the larger one. -/
theorem thinIn (ok' : D.Ok M.carrier) {B : Book M} (ht : IsTower D B) (hα : B.Index α) :
    ThinIn N.carrier (B.poset hα) := by
  intro A hA hAP hanti
  obtain ⟨B', ht'⟩ := exists_book (h.ok ok')
  have hα' : B'.Index α := by
    change α ∈ insert (aleph2In N.carrier) (aleph2In N.carrier)
    rw [h.two]
    exact hα
  have hD {x : ZFSet.{u}} : x ∈ fsDomain N.carrier α ↔ x ∈ fsDomain M.carrier α := by
    rw [h.domain_eq (B.index_mem hα)]
  refine fsIter_hasCCC N B'.mem B'.func α hα' A hA ⟨fun x hx ↦ hD.mpr (hAP hx),
    fun x hx y hy hne ⟨z, hz, h1, h2⟩ ↦ hanti x hx y hy hne ⟨z, hD.mp hz, ?_, ?_⟩⟩
  exacts [(h.le_iff ok' ht ht' hα hα' z x).mp h1, (h.le_iff ok' ht ht' hα hα' z y).mp h2]

end Larger

variable {B : Book M} {S : ZFSet.{u}}

/-- The product of each stage of the iteration with a Souslin tree is ccc. -/
theorem prod_hasCCC (ok : D.Ok M.carrier) (ht : IsTower D B) (hα : B.Index α)
    (hSM : S ∈ M.carrier) (hS : IsBinarySouslinTreeIn M.carrier S) :
    HasCCC M.carrier (b3ProdPoset (B.poset hα) (b3SouslinTreePoset S hSM hS)) := by
  have hc := b3SouslinTreePoset_hasCCC S hSM hS
  refine prod_hasCCC_of_thinIn hc fun H hH ↦ Larger.thinIn (D := D) ⟨?_, ?_, ?_⟩ ok ht hα
  exacts [subset_genericExtension _ hH.one_mem, ccc_aleph1In_eq M _ hc hH,
    ccc_aleph2In_eq M _ hc hH]

/-- Each stage of the iteration of tower forcings keeps every Souslin tree of the ground model. -/
theorem keeps_souslin (ok : D.Ok M.carrier) (ht : IsTower D B) (hα : B.Index α)
    (hSM : S ∈ M.carrier) (hS : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset hα) G) : IsBinarySouslinTreeIn (M.extend _ hG).carrier S :=
  b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hSM hS
    (prod_hasCCC ok ht hα hSM hS) hG

/-- **The iteration of tower forcings.** Over a model of the continuum hypothesis there is a finite
support iteration of tower forcings of length `ω₂` with a coding in which every countable name
occurs. All its stages are ccc and keep every Souslin tree of the ground model. -/
theorem exists_tower (M : CTM.{u}) (hCH : CHIn M.carrier) : ∃ (D : Code.{u}) (B : Book M),
    D.Ok M.carrier ∧ D.Full M.carrier ∧ IsTower D B ∧ (∀ η ∈ aleph2In M.carrier, B.Good η) ∧
      ∀ α (hα : B.Index α), HasCCC M.carrier (B.poset hα) ∧
        ∀ S ∈ M.carrier, IsBinarySouslinTreeIn M.carrier S → ∀ G (hG : IsGeneric (B.poset hα) G),
          IsBinarySouslinTreeIn (M.extend _ hG).carrier S := by
  obtain ⟨D, ok, hF⟩ := exists_code hCH
  obtain ⟨B, ht⟩ := exists_book ok
  exact ⟨D, B, ok, hF, ht, fun η hη ↦ good ok ht hη, fun α hα ↦
    ⟨fsIter_hasCCC M B.mem B.func α hα, fun S hSM hS G hG ↦ keeps_souslin ok ht hα hSM hS hG⟩⟩

end TopologyByExample.Forcing.Tower
