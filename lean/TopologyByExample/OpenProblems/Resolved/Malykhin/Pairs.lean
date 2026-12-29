/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.Kept
public import TopologyByExample.Forcing.MartinAxiom.Centred

/-!
# Preserving tests on pairs

Let a subset of a countable ground set be large when it meets every
member of a given family of pairs. For a name for a large set and a
centred family of conditions, the possible values common to all the
conditions form a large set. Countably many such sets suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X E T O : ZFSet.{u}}

/-- The preservation property for a family of two-point tests follows from
σ-centredness of the iterand. -/
theorem hitsBelow_pairs (Q : ForcingPoset V) (hQ : IsSigmaCentredIn V Q)
    (hX : X ∈ V) (hT : T ∈ V) (hO : O ∈ V) (ho : ZFSet.IsOrdinal O)
    (hOb : ∀ K ∈ V, IsCountableIn V K → K ⊆ O → ∃ ξ ∈ O, K ⊆ ξ)
    (he : ∀ e ∈ E, ∃ x ∈ X, ∃ y ∈ X, e = ({x, y} : ZFSet.{u}))
    (h : EventuallyHits V X E T O) :
    HitsBelow V Q.P Q.le X E T O := by
  intro Y hY _ _ hd
  obtain ⟨𝒞, h𝒞, hc, hcen, hcov⟩ := hQ
  have hp := Q.P_mem
  have hl := Q.le_mem
  let R (C ξ : ZFSet.{u}) := ∀ η ∈ O, ξ ∈ η → ∀ a ∈ ran T, ZFSet.pair η a ∈ T →
    ∃ i ∈ a, i ∈ X ∧ ∀ p ∈ C, ∃ q ∈ Q.P, ZFSet.pair q p ∈ Q.le ∧ ZFSet.pair q i ∈ Y
  have hR : Definable2 V R := by unfold R; zfdef
  have bound (C) (hC : C ∈ 𝒞) : ∃ ξ ∈ O, R C ξ := by
    let A := ZFSet.sep (fun i ↦ ∀ p ∈ C, ∃ q ∈ Q.P, ZFSet.pair q p ∈ Q.le ∧
      ZFSet.pair q i ∈ Y) X
    have hCV := trans h𝒞 hC
    have hA : A ∈ V := sep_mem_of_definable (by zfdef) hX
    have ha (e) (hee : e ∈ E) : ∃ i ∈ e, i ∈ A := by
      obtain ⟨x, hx, y, hy, rfl⟩ := he e hee
      by_contra bad
      have miss (i) (hi : i ∈ X) (hie : i ∈ ({x, y} : ZFSet.{u})) :
          ∃ p ∈ C, ∀ q ∈ Q.P, Q.Le q p → ZFSet.pair q i ∉ Y := by
        by_contra! h'
        exact bad ⟨i, hie, ZFSet.mem_sep.mpr ⟨hi, h'⟩⟩
      obtain ⟨p, hpC, hpx⟩ := miss x hx (ZFSet.mem_pair.mpr (.inl rfl))
      obtain ⟨q, hqC, hqy⟩ := miss y hy (ZFSet.mem_pair.mpr (.inr rfl))
      have hpq := upair_mem (trans hCV hpC) (trans hCV hqC)
      obtain ⟨r, hr, hrle⟩ := (hcen C hC).2 {p, q} hpq
        (fun z hz ↦ (ZFSet.mem_pair.mp hz).elim (· ▸ hpC) (· ▸ hqC))
        (isFiniteIn_of_finite hpq ((Set.toFinite {p, q}).subset fun _ hz ↦ ZFSet.mem_pair.mp hz))
      obtain ⟨t, ht, i, hi, hti⟩ := hd r hr _ hee
      have htP := (ZFSet.pair_mem_prod.mp (Q.le_subset ht)).1
      rcases ZFSet.mem_pair.mp hi with rfl | rfl
      · exact hpx t htP (Q.le_trans ht (hrle p (ZFSet.mem_pair.mpr (.inl rfl)))) hti
      · exact hqy t htP (Q.le_trans ht (hrle q (ZFSet.mem_pair.mpr (.inr rfl)))) hti
    obtain ⟨ξ, hξ, hit⟩ := h A hA ZFSet.sep_subset ha
    refine ⟨ξ, hξ, fun η hη hlt a _ ha' ↦ ?_⟩
    obtain ⟨i, hi, hiA⟩ := hit η hη hlt a ha'
    exact ⟨i, hi, ZFSet.mem_sep.mp hiA⟩
  obtain ⟨ρ, hρ, hh⟩ := exists_bound_of_definable hO omega_mem hOb h𝒞 hc hR bound
  refine ⟨ρ, hρ, fun η hη hρη a ha p hpp ↦ ?_⟩
  obtain ⟨C, hC, hpC⟩ := hcov _ hpp
  obtain ⟨ξ, hξ, hit⟩ := hh _ hC
  obtain ⟨i, hi, -, hia⟩ := hit η hη ((ho.mem hη).isTransitive _ hρη hξ) a
    (mem_ran.mpr ⟨η, ha⟩) ha
  obtain ⟨q, -, hqp, hqi⟩ := hia p hpC
  exact ⟨q, hqp, i, hi, hqi⟩

end TopologyByExample.Forcing.Malykhin
