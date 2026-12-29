/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.Iso
public import TopologyByExample.Forcing.TraceAut.Cofinal

/-!
# Matching the cuts at a real and its complement

Select representatives for a countable cofinal family of each cut. Their
images are directed and orthogonal, so an interpolant over the range gives
a matching real.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {F x y a b c P Q : ZFSet.{u}}

private theorem join_subset (ha : a ⊆ ZFSet.omega) (hb : b ⊆ ZFSet.omega)
    (hac : AlmostSubset a c) (hbc : AlmostSubset b c) : AlmostSubset (a ∪ b) c := by
  obtain ⟨k, hk, h⟩ := hac
  obtain ⟨l, hl, g⟩ := hbc
  obtain ⟨m, hm, hkl⟩ := omega_max hk hl
  refine ⟨m, hm, fun i hi hmi ↦ ?_⟩
  rcases ZFSet.mem_union.mp hi with hi | hi
  · exact h i hi (hkl _ (ha hi) hmi).1
  exact g i hi (hkl _ (hb hi) hmi).2

private theorem cross (ha : a ⊆ ZFSet.omega) (hax : AlmostSubset a x)
    (hbx : AlmostSubset b (ZFSet.omega \ x)) : AlmostSubset a (ZFSet.omega \ b) := by
  obtain ⟨k, hk, h⟩ := hax
  obtain ⟨l, hl, g⟩ := hbx
  obtain ⟨m, hm, hkl⟩ := omega_max hk hl
  refine ⟨m, hm, fun i hi hmi ↦ ZFSet.mem_sdiff.mpr ⟨ha hi, fun h' ↦ ?_⟩⟩
  obtain ⟨hki, hli⟩ := hkl _ (ha hi) hmi
  exact (ZFSet.mem_sdiff.mp (g i h' hli)).2 (h i hi hki)

private structure ImageBasis (F x P : ZFSet.{u}) : Prop where
  lift : ∀ p ∈ P, ∃ a, ZFSet.pair a p ∈ F ∧ AlmostSubset a x
  covers : ∀ {a b}, ZFSet.pair a b ∈ F → AlmostSubset a x → ∃ p ∈ P, AlmostSubset b p

private theorem image_basis (hf : F ∈ V) (h : Ready V F) (hx : x ∈ subsets V) :
    ∃ P ∈ V, IsCountableIn V P ∧ ∅ ∈ P ∧ ImageBasis F x P := by
  obtain ⟨C, hc, hs, hcc, ht, hu⟩ := h.2.1 x hx
  obtain ⟨f, hm, hff, hfs⟩ := exists_selector_of_definable hc (ran_mem hf)
    (P := fun a b ↦ ZFSet.pair a b ∈ F) (by zfdef) fun a ha ↦ by
      obtain ⟨b, hb⟩ := mem_dom.mp (hs ha)
      exact ⟨b, mem_ran.mpr ⟨a, hb⟩, hb⟩
  refine ⟨_, insert_mem (empty_mem _) (ran_mem hm), isCountableIn_insert (empty_mem _)
    (ran_mem hm) (countable_ran hm hc hff hcc), ZFSet.mem_insert _ _,
    fun p hp ↦ ?_, fun {a b} hab hax ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hp with rfl | hp
    · exact ⟨_, h.1.zero, AlmostSubset.of_subset (ZFSet.empty_subset _)⟩
    obtain ⟨i, hi, rfl⟩ := (mem_ran_iff (isFunction_of_isFunc hff)).mp hp
    rw [dom_eq_of_isFunc hff] at hi
    exact ⟨i, hfs i hi, ht i hi⟩
  obtain ⟨c, hcm, hac⟩ := hu a (mem_dom.mpr ⟨b, hab⟩) hax
  exact ⟨_, ZFSet.mem_insert_of_mem _ (apply_mem_ran_of_isFunc hff hcm),
    (h.1.iff hab (hfs _ hcm)).mp hac⟩

private theorem ImageBasis.sub (h : ImageBasis F x P) : P ⊆ ran F := by
  intro p hp
  obtain ⟨a, ha, -⟩ := h.lift p hp
  exact mem_ran.mpr ⟨a, ha⟩

private theorem ImageBasis.directed (h : ImageBasis F x P) (hf : Iso V F) :
    ∀ p ∈ P, ∀ q ∈ P, ∃ r ∈ P, AlmostSubset (p ∪ q) r := by
  intro p hp q hq
  obtain ⟨a, ha, hax⟩ := h.lift p hp
  obtain ⟨b, hb, hbx⟩ := h.lift q hq
  exact h.covers (hf.join ha hb) (join_subset (mem_subsets.mp (hf.left ha)).2
    (mem_subsets.mp (hf.left hb)).2 hax hbx)

private theorem ImageBasis.iff (h : ImageBasis F x P) (hf : Iso V F)
    (hab : ZFSet.pair a b ∈ F) :
    AlmostSubset a x ↔ ∃ p ∈ P, AlmostSubset b p := by
  refine ⟨h.covers hab, ?_⟩
  rintro ⟨p, hp, hbp⟩
  obtain ⟨c, hc, hcx⟩ := h.lift p hp
  exact ((hf.iff hab hc).mpr hbp).trans hcx (mem_subsets.mp (hf.left hab)).2

theorem Ready.exists_match (hi : Interpolates V) (hf : F ∈ V) (h : Ready V F)
    (hs : HasInjectionIn V (ran F) (aleph1In V)) (hx : x ∈ subsets V) :
    ∃ y ∈ subsets V, Matches F x y := by
  obtain ⟨P, hp, hpc, hp0, hP⟩ := image_basis hf h hx
  obtain ⟨Q, hq, hqc, hq0, hQ⟩ := image_basis hf h (compl_mem hx)
  have horth : ∀ p ∈ P, ∀ q ∈ Q, AlmostSubset p (ZFSet.omega \ q) := by
    intro p hp q hq
    obtain ⟨a, ha, hax⟩ := hP.lift p hp
    obtain ⟨b, hb, hbx⟩ := hQ.lift q hq
    exact (h.1.iff ha (h.1.compl hb)).mp (cross (mem_subsets.mp (h.1.left ha)).2 hax hbx)
  obtain ⟨y, hy, hY⟩ := hi _ (ran_mem hf) h.1.ran hs P hp hP.sub hpc hp0
    (hP.directed h.1) Q hq hQ.sub hqc hq0 (hQ.directed h.1) horth
  refine ⟨y, hy, fun {a b} hab ↦ ?_⟩
  obtain ⟨hp', hq'⟩ := hY b (mem_ran.mpr ⟨_, hab⟩)
  exact ⟨(hP.iff h.1 hab).trans hp'.symm, (hQ.iff h.1 hab).trans hq'.symm⟩

end TopologyByExample.Forcing.TraceAut
