/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.FibreLocal
public import TopologyByExample.Forcing.Miller.FibreEval

/-!
# Initial model data for thinning a single Miller cone

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MillerApprox

open TransitiveModel

/-- Internal candidates, their trees and the table of possible prefixes at
a fixed node. Protection of later coordinates is built into the candidate
set. The number of possible prefixes at a child can be bounded independently
of that child. -/
theorem cone_inputs (a : Site.{u}) {K : Set ZFSet.{u}} (hK : IsGeneric a.P K)
    {p x : ZFSet.{u}} (hp : p ∈ a.R.P) (ha : a.α ∈ dom p)
    (hg : restrict p a.α ∈ K) (hxm : x ∈ a.M.carrier) (hxn : IsName a.R.P x)
    (n : ℕ) (L : Finset ZFSet.{u}) (hl : ∀ ξ ∈ L, ξ ∈ dom p ∧ ξ ∉ a.δ) (s : ZFSet.{u}) :
    ∃ I ∈ (a.M.extend _ hK).carrier, ∃ E ∈ (a.M.extend _ hK).carrier,
      ∃ P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
        (∀ c, c ∈ I ↔ Candidate a n L p c ∧ restrict c a.α ∈ K) ∧
        ZFSet.IsFunc I (millerP (a.M.extend _ hK).carrier) E ∧
        (∀ c ∈ I, apply E c = val K (apply c a.α)) ∧
        Definable3 (a.M.extend _ hK).carrier P ∧
        (∀ c ∈ I, ∀ k ∈ ZFSet.omega, ∀ z ∈ powersetIn (a.M.extend _ hK).carrier k,
          P k z c ↔ Possible a.R x k z c) ∧
        (∀ c ∈ I, ∀ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, k ⊆ i →
          ∀ z ∈ powersetIn (a.M.extend _ hK).carrier k, P k z c →
            ∃ y ∈ powersetIn (a.M.extend _ hK).carrier i, P i y c ∧ Match k z y) ∧
        (∀ i ∈ ZFSet.omega, snoc s i ∈ val K (apply p a.α) → ∃ c ∈ I,
          (millerPoset (a.M.extend _ hK).carrier).Le (apply E c)
            (millerSubtree (val K (apply p a.α)) (snoc s i)) ∧
          ∃ f : Fin (millerWidth n ^ L.card) → ZFSet.{u},
            ∀ y ∈ powersetIn (a.M.extend _ hK).carrier i, P i y c → ∃ j, f j = y) := by
  obtain ⟨I, hi, hi'⟩ := candidate_fibre a hK hp n L (fun ξ h ↦ (hl ξ h).1)
  have hh (c) (hc : c ∈ I) : c ∈ a.R.P ∧ a.α ∈ dom c ∧ restrict c a.α ∈ K := by
    obtain ⟨h, hg⟩ := (hi' c).mp hc
    exact ⟨h.1.mem_left, Site.active h.1 ha, hg⟩
  obtain ⟨E, he, hE, hval⟩ := fibre_graph a hK hi hh
  refine ⟨I, hi, E, he, prefixTable a x, hi', hE, hval, prefixTable_def a hK hxm hxn,
    fun c hc k hk z hz ↦ ?_, fun _ _ _ _ _ hi hs _ _ hp ↦ ?_, fun i hin ht ↦ ?_⟩
  · exact prefixTable_iff a (hh c hc).1 hk ((mem_powersetIn (trans omega_mem hk)).mp hz).2
  · exact prefixTable_coherent a hK hi hs hp
  · obtain ⟨c, hc, hg, hm, hw⟩ := child_candidate a hK hp ha hg hxm hxn n L hl hin ht
    have hc' := (hi' c).mpr ⟨hc, hg⟩
    exact ⟨c, hc', by rw [hval c hc']; exact hm, hw⟩

end TopologyByExample.Forcing.MillerApprox
