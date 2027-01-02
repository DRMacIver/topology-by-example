/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Pairing
import TopologyByExample.Forcing.FreeHechler.OpenCover
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Definability.Operations

/-!
# Synchronising Hechler forcing

Two conditions with the same stem can be extended in step, even over distinct models.
Meeting a given dense set subject to an extra bound is an open requirement on that
bound. Therefore its validity extends to bounds from outside the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {O R S e e' p q K D s φ : ZFSet.{u}}

/-- The stem and lower bound of a condition. -/
@[expose] def Code (V : Set ZFSet.{u}) [TransitiveModel V] (e p s φ : ZFSet.{u}) : Prop :=
  s ∈ natSeqs.{u} ∧ φ ∈ funsIn V natSeqs.{u} ZFSet.omega ∧ ZFSet.pair p (ZFSet.pair s φ) ∈ e

/-- Agreement of the finite parts. -/
@[expose] def Match (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (e e' p q : ZFSet.{u}) : Prop :=
  ∃ s φ ψ, Code V e p s φ ∧ Code W e' q s ψ

/-- Meet a dense set while also respecting a prescribed external bound. -/
theorem meet (h : IsCopy V R O e) (he : e ∈ V) (hr : R ∈ V) (ho : O ∈ V)
    (hp : p ∈ O)
    (hc : Code V e p s φ) (hd : D ∈ V) (dense : ∀ a ∈ O, ∃ b ∈ D, ZFSet.pair b a ∈ R)
    (pre : IsPre O R) {ψ : ZFSet.{u}} (hψ : ZFSet.IsFunc natSeqs ZFSet.omega ψ) :
    ∃ r ∈ D, ZFSet.pair r p ∈ R ∧ ∃ t χ, Code V e r t χ ∧ HLe t ψ s ψ := by
  have hF := natSeqs_mem (V := V)
  have hω := omega_mem (M := V)
  have hP := funsIn_mem hF hω
  have hS := trans hF hc.1
  have hpv := trans ho hp
  let P (B : ZFSet.{u}) := ∃ r ∈ D, ZFSet.pair r p ∈ R ∧ ∃ t ∈ natSeqs.{u},
    ∃ χ ∈ funsIn V natSeqs.{u} ZFSet.omega, ZFSet.pair r (ZFSet.pair t χ) ∈ e ∧ s ⊆ t ∧
    ∀ u ∈ natSeqs.{u}, ∀ k ∈ ZFSet.omega, s ⊆ u → snoc u k ⊆ t →
      ∃ a ∈ ZFSet.omega, ZFSet.pair u a ∈ B ∧ a ⊆ k
  have hcover (f) (hf : f ∈ V) (hff : ZFSet.IsFunc natSeqs ZFSet.omega f) :
      ∃ B ∈ finSubsetsIn V f, P B := by
    obtain ⟨g, hg, hb⟩ := exists_upper hc.2.1 ((mem_funsIn hF hω).mpr ⟨hf, hff⟩)
    obtain ⟨z, hz, hzg⟩ := h.surj _ hc.1 _ hg
    obtain ⟨r, hrd, hrz⟩ := dense z hz
    obtain ⟨t, ht, χ, hχ, het⟩ := h.total _ (pre.left hrz)
    have hle := (h.le_iff _ (pre.left hrz) _ hz _ ht _ hc.1 _ hχ _ hg het hzg).mp hrz
    have hzp := (h.le_iff _ hz _ hp _ hc.1 _ hc.1 _ hg _ hc.2.1 hzg hc.2.2).mpr
      (.of_values fun x hx ↦ (hb x hx).1)
    let L (m : ZFSet.{u}) := ZFSet.pair (restrict t m) (apply f (restrict t m))
    have hdm := finSeqs_dom_mem_omega ht
    obtain ⟨B, hB, hBe⟩ := exists_mem_finSubsetsIn hf
      ((finite_of_mem_omega hdm).image L) fun _ ⟨m, hm, eq⟩ ↦ by
        subst_vars
        have hm' : m ∈ dom t := hm
        exact (pair_mem_iff_eq_apply hff (restrict_mem_finSeqs ht
          ((isOrdinal_omega.mem hdm).isTransitive _ hm')
          (isOrdinal_omega.isTransitive _ hdm hm'))).mpr rfl
    refine ⟨_, hB, r, hrd, pre.trans _ _ _ hrz hzp, t, ht, χ, hχ, het, hle.1,
      fun u hu k hk hsu hut ↦ ⟨_, apply_mem_codomain hff hu, (hBe _).mpr ?_,
        (hb u hu).2.trans (hle.2.2 u hu k hk hsu hut)⟩⟩
    refine ⟨dom u, mem_dom.mpr ⟨k, hut (mem_snoc.mpr (.inl rfl))⟩, ?_⟩
    unfold L
    rw [finSeqs_restrict_subset hu ht ((subset_snoc _ _).trans hut)]
  obtain ⟨B, -, ⟨r, hrd, hrp, t, ht, χ, hχ, het, hst, hfit⟩, hb⟩ :=
    external_open_cover hF hω isCountableIn_finSeqs_omega isCountableIn_omega
      (fun h ↦ ZFSet.notMem_empty _ (h ▸ hc.1)) (P := P) (by
        unfold P
        zfdef
        exact DefTerm.snoc (.var 1) (.var 0)) hcover
      (g := apply ψ) fun _ h ↦ apply_mem_codomain hψ h
  refine ⟨r, hrd, hrp, t, χ, ⟨ht, hχ, het⟩, hst, fun _ _ _ hx ↦ hx, fun u hu k hk hsu hut ↦ ?_⟩
  obtain ⟨a, -, ha, hak⟩ := hfit u hu k hk hsu hut
  exact hb _ _ ha ▸ hak

/-- Synchronising stems permits dense extensions and transfers tests whose two codes agree. -/
theorem projects (h : IsCopy V R O e) (h' : IsCopy W S O e') (he : e ∈ V)
    (hr : R ∈ V) (ho : O ∈ V) (pre : IsPre O R) (hk : K ⊆ O)
    (agree : ∀ i ∈ K, ∃ t χ, Code V e i t χ ∧ Code W e' i t χ) :
    Pairing.Projects V O R S K (Match V W e e') where
  meet p hp q hq hm D hd hD := by
    obtain ⟨s, φ, ψ, hc, hc'⟩ := hm
    obtain ⟨r, hrd, hrp, t, χ, hrt, hle⟩ := meet h he hr ho hp hc hd hD pre
      ((mem_funsIn natSeqs_mem omega_mem).mp hc'.2.1).2
    obtain ⟨z, hz, hzt⟩ := h'.surj _ hrt.1 _ hc'.2.1
    exact ⟨r, hrd, z, hrp,
      (h'.le_iff _ hz _ hq _ hrt.1 _ hc'.1 _ hc'.2.1 _ hc'.2.1 hzt hc'.2.2).mpr hle,
      t, χ, ψ, hrt, hrt.1, hc'.2.1, hzt⟩
  test p hp q hq hm i hi hpi := by
    obtain ⟨s, φ, ψ, hc, hc'⟩ := hm
    obtain ⟨t, χ, hit, hit'⟩ := agree i hi
    have hle := (h.le_iff _ hp _ (hk hi) _ hc.1 _ hit.1 _ hc.2.1 _ hit.2.1 hc.2.2 hit.2.2).mp hpi
    obtain ⟨g, hg, hb⟩ := exists_upper hc'.2.1 hit'.2.1
    obtain ⟨z, hz, hzg⟩ := h'.surj _ hc'.1 _ hg
    exact ⟨z, (h'.le_iff _ hz _ hq _ hc'.1 _ hc'.1 _ hg _ hc'.2.1 hzg hc'.2.2).mpr
      (.of_values fun u hu ↦ (hb u hu).1),
      (h'.le_iff _ hz _ (hk hi) _ hc'.1 _ hit'.1 _ hg _ hit'.2.1 hzg hit'.2.2).mpr
        ⟨hle.1, fun u hu ↦ (hb u hu).2, hle.2.2⟩⟩

end TopologyByExample.Forcing.Hechler
