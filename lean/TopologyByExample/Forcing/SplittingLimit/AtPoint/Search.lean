/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Run
public import TopologyByExample.Forcing.SplittingLimit.Frame.Play

/-!
# Reading the pages at a point-family stage

Assuming visibility of the point and plate tests, take a run securing all of them.
The same run still carries all the commitments for a common descent.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.AtPoint

open TransitiveModel TreePoset PPointLimit PointProduct PointProduct.Single FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {A : Diagram Q} {H J θ K N T σ b C E p e z a I : ZFSet.{u}}
  {G : Set ZFSet.{u}} (h : AtPoint A H J θ K N T σ b C E)
  (ha : a ∈ N) (hv : ∀ c ∈ C, apply E c = val G c)
  (hg : Good V H J K {∅}) (hw : ∀ R ∈ K, ∀ q ∈ Q.P, q ∈ K → (window A q).Visible H J R)

include h ha hv hg hw

theorem plays (he : Schedule V K e) (hz : Schedule V (ZFSet.prod K (ZFSet.prod N N)) z)
    (hp : p ∈ Diagram.active Q C E) : (h.search he hz hp).Plays Q H J θ K (value E) := by
  intro R hR n hn x hx
  let l : Extension V V := ⟨fun _ h ↦ h, rfl, fun _ _ _ h _ _ ↦ h⟩
  have hq : value E x ∈ Q.P ∧ value E x ∈ K := by
    obtain ⟨q, hq, L, -, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨hq, hq'⟩ := ZFSet.mem_sep.mp hq
    rw [value, fst_pair]
    exact ⟨hq', h.names.sub _ hq⟩
  refine ⟨V, inferInstance, l, K, h.model, fun _ h ↦ h, rfl, hg, window A _,
    internal A h.model h.conditions h.order hq.1 hq.2, hw R hR _ hq.1 hq.2, ?_⟩
  intro D hD
  obtain ⟨y, hy, hs, hd⟩ := h.task_deciding (apply_mem_codomain hz.func hn) hx hD
  refine ⟨y, hy, hs, fun f hf m hm hm' ↦ ?_⟩
  have hgen := generates hf hv
  have ht := trace hf hv ha
  have hy' := (descends hf).mem hgen hm
  rw [hm'] at hy'
  exact ⟨_, hgen, ht, hd _ ht hy'⟩

theorem run (hi : Instructions V I H J) (hp : p ∈ C) (hpQ : val G p ∈ Q.P) :
    ∃ W ∈ V, W ⊆ C ∧ p ∈ W ∧ Good V H J K (generatedTrace Q K G W) ∧
      (∀ x ∈ W, val G x ∈ Q.P) ∧
      (∀ D ∈ K, D ⊆ Q.P → Q.IsDense D → ∃ x ∈ W, val G x ∈ D) ∧
      ∃ r : ℕ → ZFSet.{u}, (∀ x, x ∈ W ↔ ∃ n, x = r n) ∧ Descent A N T (val G) r := by
  have h₀ := (h.frame _ h.conditions).zero
  obtain ⟨e, he⟩ := exists_schedule h.model.elem.1 h.model.elem.2.1 h₀
  have hNN := prod_mem h.aux h.aux
  obtain ⟨z, hz⟩ := exists_schedule (prod_mem h.model.elem.1 hNN)
    (isCountableIn_prod h.model.elem.1 hNN h.model.elem.2.1
      (isCountableIn_prod h.aux h.aux h.countAux h.countAux))
    (ZFSet.pair_mem_prod.mpr ⟨h₀, ZFSet.pair_mem_prod.mpr ⟨ha, ha⟩⟩)
  have hp' : p ∈ Diagram.active Q C E := ZFSet.mem_sep.mpr ⟨hp, (hv p hp).symm ▸ hpQ⟩
  have hplays := h.plays ha hv hg hw he hz hp'
  obtain ⟨f, hf, hgood⟩ := hplays.run h.frame he rfl h₀ hi (h.total he hz hp')
  obtain ⟨hm, hs, hpW, hd⟩ := descent hf hv ha
  exact ⟨_, hm, hs, hpW, hgood _ (generates hf hv), hd⟩

end TopologyByExample.Forcing.SplittingLimit.AtPoint
