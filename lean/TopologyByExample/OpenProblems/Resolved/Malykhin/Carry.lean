/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Defeat

/-!
# Transporting the two tests

Code the pairs associated to f and A as an old family of subsets of
the naturals, and the tails of the second sequence of rows as a table.
Preserving hits on this table and narrowness of the enlarged first
sequence suffices to preserve the two tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I O R e H D C f X Y Z s t p q r a b z u v k i j m φ ψ : ZFSet.{u}}

variable {A L T E : ZFSet.{u}}

/-- Encode the two choices given by f for each a in A. -/
theorem exists_pairs (ha : A ∈ V) (hf : f ∈ V) :
    ∃ E ∈ V, (∀ e ∈ E, ∃ b ∈ ZFSet.omega, ∃ z ∈ ZFSet.omega, e = ({b, z} : ZFSet.{u})) ∧
      ∀ X, Meets A f X ↔ ∀ e ∈ E, ∃ i ∈ e, i ∈ X := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  let E := ZFSet.sep (fun e ↦ ∃ a ∈ A, ∃ b ∈ ZFSet.omega, ∃ z ∈ ZFSet.omega,
    ZFSet.pair (ZFSet.pair a b) z ∈ f ∧ e = ({b, z} : ZFSet.{u}))
    (powersetIn V ZFSet.omega)
  have he : E ∈ V := sep_mem_of_definable (by zfdef) (powersetIn_mem hw)
  refine ⟨E, he, fun e h ↦ ?_, fun X ↦ ⟨fun hm e h ↦ ?_, fun h a hA b hb z hz hp ↦ ?_⟩⟩
  · obtain ⟨-, _, -, b, hb, z, hz, -, he⟩ := ZFSet.mem_sep.mp h
    exact ⟨b, hb, z, hz, he⟩
  · obtain ⟨-, a, hA, b, hb, z, hz, hp, rfl⟩ := ZFSet.mem_sep.mp h
    rcases hm a hA b hb z hz hp with h | h
    · exact ⟨b, ZFSet.mem_pair.mpr (.inl rfl), h⟩
    exact ⟨z, ZFSet.mem_pair.mpr (.inr rfl), h⟩
  · have hv := upair_mem (trans hw hb) (trans hw hz)
    have hs : ({b, z} : ZFSet.{u}) ⊆ ZFSet.omega := fun _ h ↦
      (ZFSet.mem_pair.mp h).elim (· ▸ hb) (· ▸ hz)
    obtain ⟨i, hi, hx⟩ := h {b, z} (ZFSet.mem_sep.mpr ⟨(mem_powersetIn hw).mpr ⟨hv, hs⟩,
      a, hA, b, hb, z, hz, hp, rfl⟩)
    rcases ZFSet.mem_pair.mp hi with rfl | rfl
    · exact .inl hx
    exact .inr hx

theorem Defeats.preserve {U : Set ZFSet.{u}} (h : Defeats V O D C f A)
    (ho : O ∈ V) (hv : V ⊆ U)
    (hn : ∀ L ∈ V, Tower.Narrow V L O → Tower.Narrow U L O)
    (hp : ∀ E ∈ V, ∀ T ∈ V,
      (∀ e ∈ E, ∃ b ∈ ZFSet.omega, ∃ z ∈ ZFSet.omega, e = ({b, z} : ZFSet.{u})) →
      EventuallyHits V ZFSet.omega E T O → EventuallyHits U ZFSet.omega E T O) :
    Defeats U O D C f A := by
  obtain ⟨ha, hs, hf, ⟨L, hl, hr, hL⟩, T, ht, hr', hT⟩ := h
  refine ⟨hv ha, hs, hv hf, ⟨L, hv hl, hr, hn _ (enlarged_mem ho hl ha) hL⟩,
    T, hv ht, hr', fun X hx hs hm ↦ ?_⟩
  obtain ⟨E, he, he', hh⟩ := exists_pairs ha hf
  obtain ⟨_, -, S, hS, hseg⟩ := Tower.exists_segments ht ho
  have h0 : EventuallyHits V ZFSet.omega E S O := by
    intro Y hy hys hye
    obtain ⟨ξ, hξ, hh⟩ := hT _ hy hys ((hh Y).mpr hye)
    exact ⟨ξ, hξ, fun η hη hlt ↦ (hseg.hits _ η hη).mpr (hh η hη hlt)⟩
  obtain ⟨ξ, hξ, hh⟩ := hp E he S hS he' h0 X hx hs ((hh X).mp hm)
  exact ⟨ξ, hξ, fun η hη hlt ↦ (hseg.hits _ η hη).mp (hh η hη hlt)⟩

end TopologyByExample.Forcing.Malykhin
