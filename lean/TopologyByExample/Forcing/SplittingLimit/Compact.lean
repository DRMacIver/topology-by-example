/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Filter
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Consequences of compactness for the levels

If the entire fibre above a point is contained in a basic open set, this is already true above
some basic neighbourhood of that point. A perfect set remains dense in itself after the removal
of any countable set of points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a b K D C x y U f : ZFSet.{u}}

theorem exists_refine_ne (hb : b ∈ V) (hx : x ⊆ b) (hy : y ⊆ b) (hn : x ≠ y)
    (hU : U ∈ basic V b) (hu : Hits x U) :
    ∃ W ∈ basic V b, Hits x W ∧ ¬Hits y W ∧ ∀ z, Hits z W → Hits z U := by
  have hi : ∃ i ∈ b, ¬(i ∈ y ↔ i ∈ x) := by
    by_contra! hh
    apply hn
    ext i
    exact ⟨fun h ↦ (hh i (hx h)).mpr h, fun h ↦ (hh i (hy h)).mp h⟩
  obtain ⟨i, hi, he⟩ := hi
  have hw := insert_mem_finSubsetsIn hb hi (mem_basic hU).2.1
  exact ⟨_, hood_mem hb hw, hits_self, fun h ↦ he (hits_hood.mp h i (ZFSet.mem_insert _ _)),
    fun _ hz ↦ hu.of_hood (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hz⟩

/-- A whole fibre in an open set has an open neighbourhood made of whole fibres. -/
theorem Closed.exists_basic (h : Closed V b K) (hb : b ∈ V) (ha : a ∈ V) (hab : a ⊆ b)
    (hK : K ∈ V) (hx : x ∈ K) (hU : U ∈ basic V b) (hh : ∀ y ∈ K, y ∩ a = x ∩ a → Hits y U) :
    ∃ W ∈ basic V a, Hits x W ∧ ∀ y ∈ K, Hits y W → Hits y U := by
  by_contra! hn
  have hxV := trans hK hx
  have hUV := trans (basic_mem hb) hU
  let R (i y : ZFSet.{u}) := (i ∈ a → (i ∈ y ↔ i ∈ x)) ∧ ¬Hits y U
  have hr : Definable2 V R := by unfold R; zfdef [definable_hits]
  obtain ⟨y, hy, he⟩ := h.clusterFor hb hK (insert_mem ha ha) hr fun S hS _ ↦ by
    obtain ⟨d, hd, hds⟩ := exists_mem_finSubsetsIn ha
      (hS.subset (show {i | i ∈ S ∧ i ∈ a} ⊆ S from fun _ h ↦ h.1)) (fun _ h ↦ h.2)
    obtain ⟨z, hz, hz', hzU⟩ := hn _ (hood_mem ha hd) hits_self
    exact ⟨z, hz, fun i hi ↦ ⟨fun h ↦ hits_hood.mp hz' i ((hds i).mpr ⟨hi, h⟩), hzU⟩⟩
  have hyx : y ∩ a = x ∩ a := by
    ext i
    rw [ZFSet.mem_inter, ZFSet.mem_inter]
    refine and_congr_left fun hi ↦ ?_
    have hs := singleton_mem_finSubsetsIn hb (hab hi)
    obtain ⟨z, _, hz, hu, _⟩ := he _ (hood_mem hb hs) hits_self i (ZFSet.mem_insert_of_mem _ hi)
    exact (hits_hood.mp hz i (ZFSet.mem_singleton.mpr rfl)).symm.trans (hu hi)
  obtain ⟨_, _, hz, _, hn'⟩ := he U hU (hh _ hy hyx) _ (ZFSet.mem_insert _ _)
  exact hn' hz

/-- Every sequence in a closed level has a cluster point. -/
theorem Closed.cluster (h : Closed V b K) (hb : b ∈ V) (hK : K ∈ V)
    (hf : f ∈ V) (hs : ZFSet.IsFunc ZFSet.omega K f) :
    ∃ x ∈ K, ∀ U ∈ basic V b, Hits x U → ∀ n ∈ ZFSet.omega,
      ∃ m ∈ ZFSet.omega, n ∈ m ∧ Hits (apply f m) U := by
  let R (i y : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, i ∈ n ∧ apply f n = y
  have hr : Definable2 V R := by unfold R; zfdef
  obtain ⟨x, hx, he⟩ := h.clusterFor hb hK omega_mem hr fun _ hS hsub ↦ by
    obtain ⟨m, hm, h⟩ := exists_omega_bound_finite hS hsub
    exact ⟨_, apply_mem_codomain hs hm, fun i hi ↦ ⟨m, hm, h i hi, rfl⟩⟩
  refine ⟨x, hx, ?_⟩
  intro U hU hu n hn
  obtain ⟨_, _, hy, m, hm, hnm, rfl⟩ := he U hU hu n hn
  exact ⟨m, hm, hnm, hy⟩

/-- Each relatively open part of a perfect set escapes every countable set. -/
theorem Perfect.exists_outside (h : Perfect V b D) (hb : b ∈ V) (hD : D ∈ V)
    (hU : U ∈ basic V b) (hu : ∃ x ∈ D, Hits x U) (hC : C ∈ V) (hc : IsCountableIn V C) :
    ∃ x ∈ D, Hits x U ∧ x ∉ C := by
  obtain ⟨e, he, hi⟩ := hc
  let A := ZFSet.sep (fun W ↦ ∃ x ∈ D, Hits x W) (basic V b)
  have ha : A ∈ V := sep_mem_of_definable (by zfdef [definable_hits]) (basic_mem hb)
  have hu' : U ∈ A := ZFSet.mem_sep.mpr ⟨hU, hu⟩
  let R (n W Y : ZFSet.{u}) :=
    ∀ x ∈ D, Hits x Y → Hits x W ∧ (x ∈ C → apply e x ≠ n)
  have hr : Definable3 V R := by unfold R; zfdef [definable_hits]
  have ht (n) (_ : n ∈ ZFSet.omega) (W) (hW : W ∈ A) : ∃ Y ∈ A, R n W Y := by
    by_cases hn : ∃ y ∈ D, Hits y W ∧ y ∈ C ∧ apply e y = n
    · obtain ⟨y, hy, hyw, hyc, rfl⟩ := hn
      have hw := (ZFSet.mem_sep.mp hW).1
      obtain ⟨z, hz, hne, hzw⟩ := h.2.2 y hy W hw hyw
      have hs (x) (hx : x ∈ D) := ((mem_powersetIn hb).mp (h.1.1 hx)).2
      obtain ⟨Y, hY, hzy, hny, hs'⟩ := exists_refine_ne hb (hs _ hz) (hs _ hy) hne hw hzw
      exact ⟨Y, ZFSet.mem_sep.mpr ⟨hY, z, hz, hzy⟩, fun x _ hx ↦
        ⟨hs' x hx, fun hc he ↦ hny (hi.apply_inj hc hyc he ▸ hx)⟩⟩
    exact ⟨W, hW, fun x hx hx' ↦ ⟨hx', fun hc he ↦ hn ⟨x, hx, hx', hc, he⟩⟩⟩
  obtain ⟨f, hf, hff, hf0, hs⟩ := exists_sequence_of_definable ha hu' hr ht
  have hn (i) (him : i ∈ ZFSet.omega) : ∀ k ∈ i, ∀ x ∈ D, Hits x (apply f i) →
      Hits x (apply f k) := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp him
    clear him
    induction n with
    | zero => exact fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    | succ n ih =>
      intro k hk x hx hx'
      have h' := (hs _ (zfNat_mem_omega n) x hx hx').1
      rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
      exacts [h', ih k hk x hx h']
  have hd : Definable2 V fun i x ↦ Hits x (apply f i) := by zfdef [definable_hits]
  obtain ⟨x, hx, hh⟩ := h.1.clusterFor hb hD omega_mem hd fun _ hS hsub ↦ by
    obtain ⟨m, hm, h⟩ := exists_omega_bound_finite hS hsub
    obtain ⟨y, hy, hy'⟩ := (ZFSet.mem_sep.mp (apply_mem_codomain hff hm)).2
    exact ⟨y, hy, fun i hi ↦ hn _ hm i (h i hi) _ hy hy'⟩
  have hv (i) (him : i ∈ ZFSet.omega) : Hits x (apply f i) := by
    have hw := (ZFSet.mem_sep.mp (apply_mem_codomain hff him)).1
    obtain ⟨y, _, hy, hy'⟩ := hh _ (hood_mem hb (mem_basic hw).2.1) hits_self i him
    exact hy'.congr fun j hj ↦ (hits_hood.mp hy j hj).symm
  refine ⟨x, hx, hf0 ▸ hv _ ZFSet.omega_zero, fun hc ↦ ?_⟩
  have hm := apply_mem_codomain hi.1 hc
  exact (hs _ hm _ hx (hv _ (ZFSet.omega_succ hm))).2 hc rfl

end TopologyByExample.Forcing.SplittingLimit
