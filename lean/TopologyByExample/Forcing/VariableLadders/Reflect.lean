/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Prediction

/-!
# Reflecting requests below the height of a countable model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K T s γ j m : ZFSet.{u}}

/-- An empty-condition request at the height already has a witness in the model,
at a first coordinate as high as prescribed below that height. -/
theorem reflect_request (hK : Model V θ K) (hT : T ∈ K) (hs : s ∈ K)
    (hγ : γ ∈ Model.height V K) (hj : j ∈ ZFSet.omega) (hm : m ∈ aleph1In V)
    (ht : ticket s (Model.height V K) j m ∅ ∈ T) :
    ∃ x ∈ Model.height V K, ∃ l ∈ ZFSet.omega, ∃ y ∈ Model.height V K,
      γ ∈ x ∧ ticket s x l y ∅ ∈ T := by
  -- After unpacking: l, x, y, (x,l), mark, s', t, request, ticket, s, γ, ω₁, ω, ∅.
  have hR := PureDelta0.bex_pair.{u} 0 (.bex_pair 1 (.bex_pair 0 (.bex_pair 1
    ((PureDelta0.eq 5 9).and ((PureDelta0.eq 6 13).and ((PureDelta0.mem 10 1).and
      ((PureDelta0.mem 1 11).and ((PureDelta0.mem 0 12).and (PureDelta0.mem 2 11)))))))))
  let P (z : ZFSet.{u}) : Prop := ∃ u t, z = ZFSet.pair u t ∧ ∃ s' v, u = ZFSet.pair s' v ∧
    ∃ a y, v = ZFSet.pair a y ∧ ∃ x l, a = ZFSet.pair x l ∧ s' = s ∧ t = ∅ ∧ γ ∈ x ∧
      x ∈ aleph1In V ∧ l ∈ ZFSet.omega ∧ y ∈ aleph1In V
  have he := (ZFSet.mem_inter.mp (height_positive hK hs)).1
  have hw := hK.aleph1 hs
  have ho := hK.omega_mem hs
  have hg := (ZFSet.mem_inter.mp hγ).1
  obtain ⟨z, hz, ht', u, t, rfl, s', v, rfl, a, y, rfl, x, l, rfl, rfl, rfl, hx, hxo, hl, hy⟩ :=
    hK.witness hT (P := P) hR [s, γ, aleph1In V, ZFSet.omega, ∅] (by simp [hs, hg, hw, ho, he])
      (fun _ _ ↦ Iff.rfl)
      ⟨_, ht, _, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, rfl, rfl, hγ, hK.height_mem, hj, hm⟩
  have hv := hK.unpair (hK.unpair (hK.unpair hz).1).2
  exact ⟨x, ZFSet.mem_inter.mpr ⟨(hK.unpair hv.1).1, hxo⟩, l, hl, y,
    ZFSet.mem_inter.mpr ⟨hv.2, hy⟩, hx, ht'⟩

end TopologyByExample.Forcing.VariableLadders
