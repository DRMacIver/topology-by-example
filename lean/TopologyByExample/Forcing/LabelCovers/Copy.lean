/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Order
import TopologyByExample.Forcing.LabelCovers.Many

/-!
# Preservation for the full order and for copies of a partial order

The class used in the iteration contains the full relation at every stage. It also contains
any pullback to the first uncountable ordinal of a forcing satisfying the three tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B H R π : ZFSet.{u}}
  {S : ZFSet.{u} → ZFSet.{u} → Prop}

private theorem full_hits
    (h : ∀ n ∈ ZFSet.omega, ∀ J ∈ V, J ⊆ aleph1In V → IsCofinalAleph1In V J →
      ∀ f ∈ V, ZFSet.IsFunc J (funsIn V n B) f → Many V S H n J f) :
    OrderHits V (aleph1In V) (ZFSet.prod (aleph1In V) (aleph1In V)) B H S := by
  intro n hn J hJ hs hu f hf hff p _ hpf
  obtain ⟨i, hi, ξ, hξ, hh⟩ := h n hn J hJ hs hu f hf hff
  refine ⟨i, hi, i, hs hi, ZFSet.pair_mem_prod.mpr ⟨hs hi, apply_mem_codomain hpf hi⟩,
    ξ, hξ, fun t ht _ D hD hξD ↦ ?_⟩
  obtain ⟨j, hj, hjξ, hij, -, ha⟩ := hh D hD hξD D hD
  exact ⟨j, hj, hjξ, hij, ha, t, ht, ZFSet.pair_mem_prod.mpr ⟨ht, ht⟩,
    ZFSet.pair_mem_prod.mpr ⟨ht, apply_mem_codomain hpf hj⟩⟩

theorem Good.full (h : Good V B H) :
    Preserves V (aleph1In V) (ZFSet.prod (aleph1In V) (aleph1In V)) B H := by
  refine ⟨full_hits fun _ hn _ hJ hs hu _ hf hff ↦ h.many_left hn hJ hs hu hf hff,
    full_hits fun _ hn _ hJ hs hu _ hf hff ↦ h.many_right hn hJ hs hu hf hff, ?_⟩
  intro J hJ hs hu f hf hff hh p _ hpf
  obtain ⟨i, hi, F, hF, hsF, hc⟩ := h.cover J hJ hs hu f hf hff hh
  exact ⟨i, hi, F, hF, hsF, hc, i, hs hi,
    ZFSet.pair_mem_prod.mpr ⟨hs hi, apply_mem_codomain hpf hi⟩, fun j hj ↦
      ZFSet.pair_mem_prod.mpr ⟨hs hi, apply_mem_codomain hpf (ZFSet.mem_inter.mp (hsF hj)).1⟩⟩

variable {Q : ForcingPoset V} (hπ : π ∈ V) (hπf : ZFSet.IsFunc (aleph1In V) Q.P π)
  (hπs : ∀ q ∈ Q.P, ∃ ξ ∈ aleph1In V, apply π ξ = q)
  (hR : ∀ ξ ∈ aleph1In V, ∀ η ∈ aleph1In V,
    ZFSet.pair ξ η ∈ R ↔ Q.Le (apply π ξ) (apply π η))

include hπ hπf in
private theorem composed {J p : ZFSet.{u}} (hJ : J ∈ V) (hp : p ∈ V)
    (hpf : ZFSet.IsFunc J (aleph1In V) p) :
    ∃ q ∈ V, ZFSet.IsFunc J Q.P q ∧ ∀ i ∈ J, apply q i = apply π (apply p i) := by
  refine ⟨_, compFunc_mem hJ aleph1In_mem Q.P_mem hp hπ, isFunc_compFunc hpf hπf,
    fun i hi ↦ (pair_mem_iff_apply_eq (isFunc_compFunc hpf hπf) hi).mp ?_⟩
  have hm := apply_mem_codomain hpf hi
  exact pair_mem_compFunc.mpr ⟨hi, apply_mem_codomain hπf hm, _, hm,
    pair_apply_mem_of_isFunc hpf hi, pair_apply_mem_of_isFunc hπf hm⟩

include hπ hπf hπs hR

theorem Hits.copy (h : Hits Q B H S) : OrderHits V (aleph1In V) R B H S := by
  intro n hn J hJ hs hu f hf hff p hp hpf
  obtain ⟨q, hq, hqf, he⟩ := composed hπ hπf hJ hp hpf
  obtain ⟨i, hi, r, hr, hri, ξ, hξ, hh⟩ := h n hn J hJ hs hu f hf hff q hq hqf
  obtain ⟨a, ha, rfl⟩ := hπs r hr
  refine ⟨i, hi, a, ha, (hR a ha _ (apply_mem_codomain hpf hi)).mpr (he i hi ▸ hri),
    ξ, hξ, fun t ht hta D hD hξD ↦ ?_⟩
  obtain ⟨j, hj, hjξ, hij, hm, s, hs, hst, hsj⟩ :=
    hh _ (apply_mem_codomain hπf ht) ((hR t ht a ha).mp hta) D hD hξD
  obtain ⟨b, hb, rfl⟩ := hπs s hs
  exact ⟨j, hj, hjξ, hij, hm, b, hb, (hR b hb t ht).mpr hst,
    (hR b hb _ (apply_mem_codomain hpf hj)).mpr (he j hj ▸ hsj)⟩

theorem Keeps.copy (h : Keeps Q B H) : Preserves V (aleph1In V) R B H := by
  refine ⟨h.left.copy hπ hπf hπs hR, h.right.copy hπ hπf hπs hR, ?_⟩
  intro J hJ hs hu f hf hff hh p hp hpf
  obtain ⟨q, hq, hqf, he⟩ := composed hπ hπf hJ hp hpf
  obtain ⟨i, hi, F, hF, hsF, hc, r, hr, hri, hle⟩ :=
    h.cover J hJ hs hu f hf hff hh q hq hqf
  obtain ⟨a, ha, rfl⟩ := hπs r hr
  refine ⟨i, hi, F, hF, hsF, hc, a, ha,
    (hR a ha _ (apply_mem_codomain hpf hi)).mpr (he i hi ▸ hri), fun j hj ↦ ?_⟩
  have hj' := (ZFSet.mem_inter.mp (hsF hj)).1
  exact (hR a ha _ (apply_mem_codomain hpf hj')).mpr (he j hj' ▸ hle j hj)

end TopologyByExample.Forcing.LabelCovers
