/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularPredicate

/-!
# Finite tuples and Cohen conditions between transitive models

A function with finite domain and all pairs in a transitive model belongs
to that model, by adjoining one pair at a time. This keeps the finite
tuple space and the entire Cohen order fixed between forcing extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]

private theorem finite_graph_ground {f : ZFSet.{u}} (hf : f ∈ N) (h : IsFunction f)
    (hfin : IsFiniteIn N (dom f)) (hpair : ∀ z ∈ f, z ∈ M) :
    f ∈ M ∧ IsFiniteIn M (dom f) := by
  obtain ⟨k, hbij⟩ := hfin
  induction k generalizing f with
  | zero =>
    have he : f = ∅ := by
      ext z
      rw [iff_false_intro (ZFSet.notMem_empty z), iff_false]
      intro hz
      obtain ⟨x, y, rfl⟩ := h.1 z hz
      obtain ⟨_, _, _, hs⟩ := hbij
      obtain ⟨a, ha, _⟩ := hs.2 x (mem_dom.mpr ⟨y, hz⟩)
      exact ZFSet.notMem_empty _ ha
    have hd : dom f = ∅ := by ext; simp [he, mem_dom]
    rw [hd, he]
    exact ⟨TransitiveModel.empty_mem M, isFiniteIn_empty⟩
  | succ k ih =>
    obtain ⟨x, hx, _⟩ := hbij.choose_spec.2.2.1.2 (zfNat k) (ZFSet.mem_insert _ _)
    have hxd := (ZFSet.pair_mem_prod.mp (hbij.choose_spec.2.2.1.1 hx)).2
    obtain ⟨y, hxy⟩ := mem_dom.mp hxd
    have hxM := TransitiveModel.trans (dom_mem (TransitiveModel.singleton_mem (hpair _ hxy)))
      (mem_dom.mpr ⟨y, ZFSet.mem_singleton.mpr rfl⟩)
    let d := dom f \ {x}
    have hdN : d ∈ N := TransitiveModel.sdiff_mem (dom_mem hf)
      (TransitiveModel.singleton_mem (TransitiveModel.trans (dom_mem hf) hxd))
    have hd : dom (restrict f d) = d := by
      rw [dom_restrict]
      ext z
      exact ZFSet.mem_inter.trans ⟨And.right, fun hz ↦ ⟨(ZFSet.mem_sdiff.mp hz).1, hz⟩⟩
    obtain ⟨hg, hfin⟩ := ih (restrict_mem hf hdN) (isFunction_restrict h)
      (fun _ hz ↦ hpair _ (mem_restrict.mp hz).1)
      (hd.symm ▸ hasBijectionIn_sdiff_singleton (dom_mem hf) hxd hbij)
    have he : f = insert (ZFSet.pair x y) (restrict f d) := by
      ext z
      rw [ZFSet.mem_insert_iff]
      constructor
      · intro hz
        obtain ⟨a, b, rfl⟩ := h.1 _ hz
        by_cases ha : a = x
        · subst a
          exact Or.inl (by rw [h.2 _ _ _ hz hxy])
        · exact Or.inr (pair_mem_restrict.mpr ⟨hz, ZFSet.mem_sdiff.mpr
            ⟨mem_dom.mpr ⟨b, hz⟩, fun hx ↦ ha (ZFSet.mem_singleton.mp hx)⟩⟩)
      · rintro (rfl | hz)
        · exact hxy
        · exact (mem_restrict.mp hz).1
    have he' : dom f = insert x (dom (restrict f d)) := by
      rw [hd]
      ext z
      rw [ZFSet.mem_insert_iff, ZFSet.mem_sdiff, ZFSet.mem_singleton]
      by_cases hz : z = x
      · subst z
        simp [hxd]
      · simp [hz]
    exact ⟨he.symm ▸ TransitiveModel.insert_mem (hpair _ hxy) hg,
      he'.symm ▸ isFiniteIn_insert hxM (dom_mem hg) hfin⟩

theorem tuple_ground {n A x : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hA : A ∈ M)
    (hx : x ∈ N) (h : ZFSet.IsFunc n A x) : x ∈ M := by
  have hnM : n ∈ M := TransitiveModel.trans TransitiveModel.omega_mem hn
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  exact (finite_graph_ground hx (isFunction_of_isFunc h)
    (by rw [dom_eq_of_isFunc h]; exact ⟨k, hasBijectionIn_refl
      (TransitiveModel.trans TransitiveModel.omega_mem hn)⟩)
    (fun _ hz ↦ TransitiveModel.trans (TransitiveModel.prod_mem hnM hA) (h.1 hz))).1

theorem cohen_absolute (hMN : M ⊆ N) {κ : ZFSet.{u}} (hκ : κ ∈ M) :
    (cohenPoset N κ (hMN hκ)).P = (cohenPoset M κ hκ).P ∧
    (cohenPoset N κ (hMN hκ)).le = (cohenPoset M κ hκ).le := by
  have he : (cohenPoset N κ (hMN hκ)).P = (cohenPoset M κ hκ).P := by
    ext p
    rw [mem_cohenPoset_P, mem_cohenPoset_P]
    constructor
    · rintro ⟨hp, hs, h, hf⟩
      have hD : ZFSet.prod (ZFSet.prod κ ZFSet.omega) (zfNat 2) ∈ M :=
        TransitiveModel.prod_mem (TransitiveModel.prod_mem hκ TransitiveModel.omega_mem)
          (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
      obtain ⟨hpm, hfm⟩ := finite_graph_ground hp h hf
        (fun _ hz ↦ TransitiveModel.trans hD (hs hz))
      exact ⟨hpm, hs, h, hfm⟩
    · rintro ⟨hp, hs, h, k, f, hf, hb⟩
      exact ⟨hMN hp, hs, h, k, f, hMN hf, hb⟩
  refine ⟨he, ?_⟩
  have he' : finPartialFunsIn N (ZFSet.prod κ ZFSet.omega) (zfNat 2) =
    finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat 2) := he
  ext z
  simp only [cohenPoset, ZFSet.mem_sep, he']

end TopologyByExample.Forcing.Singular
