/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DoubleFibres
import TopologyByExample.Theorems.CutPointCharacterisations
import Mathlib.Topology.Order.Compact

/-!
# The critical itinerary of a two-to-one interval map

A continuous surjection on a nondegenerate compact interval which
identifies exactly the orbits of an involution with one fixed point
must send that point to an endpoint. The next image is the opposite
endpoint and is fixed. The proof uses non-cut points and works for
any compact connected space admitting an injective continuous
coordinate in a linear order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [ConnectedSpace X] [Nontrivial X]
  {α : Type*} [LinearOrder α] [TopologicalSpace α] [OrderClosedTopology α]

/-- A nontrivial continuum with an injective continuous coordinate in
a linear order has exactly two non-cut points. -/
theorem exists_two_endpoints_of_injective (e : C(X, α)) (he : Injective e) :
    ∃ a b : X, a ≠ b ∧ ∀ x, IsPreconnected ({x}ᶜ : Set X) ↔ x = a ∨ x = b := by
  obtain ⟨u, -, hu⟩ := isCompact_univ.exists_isMinOn univ_nonempty e.continuous.continuousOn
  obtain ⟨v, -, hv⟩ := isCompact_univ.exists_isMaxOn univ_nonempty e.continuous.continuousOn
  have h (x : X) (hx : IsPreconnected ({x}ᶜ : Set X)) : x = u ∨ x = v := by
    by_contra! hn
    obtain ⟨y, hy, heq⟩ := hx.intermediate_value
      (show u ∈ ({x}ᶜ : Set X) from Ne.symm hn.1)
      (show v ∈ ({x}ᶜ : Set X) from Ne.symm hn.2)
      e.continuous.continuousOn (show e x ∈ Icc (e u) (e v) from
        ⟨hu (mem_univ x), hv (mem_univ x)⟩)
    exact hy (he heq)
  obtain ⟨a, b, hab, ha, hb⟩ :=
    Characterisations.exists_two_nonCutPoints_of_compact_connected_t2
      (not_subsingleton_iff_nontrivial.mpr (inferInstance : Nontrivial X))
  refine ⟨a, b, hab, fun x ↦ ⟨fun hx ↦ ?_, ?_⟩⟩
  · have := h a ha
    have := h b hb
    have := h x hx
    grind
  · rintro (rfl | rfl)
    · exact ha
    · exact hb

/-- A continuous self-map with the fibres of an involution with at
most one fixed point sends the critical point to one endpoint and
then to the other. The latter is fixed. -/
theorem critical_orbit_of_involutive_fibres (f s : C(X, X))
    (hf : Surjective f) (hs : Involutive s)
    (ho : ∀ x, f (s x) = f x) (hp : ∀ x y, f x = f y → x = y ∨ x = s y)
    (hu : ∀ x y, s x = x → s y = y → x = y)
    (e : C(X, α)) (he : Injective e) :
    ∃ p, s p = p ∧ f p ≠ p ∧ f (f p) = s (f p) ∧ f (s (f p)) = s (f p) ∧
      ∀ z : X, IsPreconnected ({z}ᶜ : Set X) ↔ z = f p ∨ z = s (f p) := by
  obtain ⟨p, hsp⟩ := exists_fixedPoint_of_involutive s hs e fun _ h ↦ he h
  obtain ⟨u, v, huv, hend⟩ := exists_two_endpoints_of_injective e he
  obtain ⟨a, b, ha, hb, heq, hcov⟩ :=
    exists_sections_of_involutive f hf s hs ho hp e fun _ h ↦ he h
  have hap : a (f p) = p := (hp _ _ (ha (f p))).elim id (fun h ↦ h.trans hsp)
  have hmeet : a (f p) = b (f p) := by rw [heq, hap, hsp]
  have lift (y : X) (hy : IsPreconnected ({y}ᶜ : Set X)) (h : y ≠ f p) :
      a y ≠ b y ∧ (a y = u ∨ a y = v) ∧ (b y = u ∨ b y = v) := by
    have hne : a y ≠ b y := by
      intro he
      have he' := hu (a y) p ((heq y).symm.trans he.symm) hsp
      exact h ((ha y).symm.trans (congrArg f he'))
    exact ⟨hne, (hend _).mp (isPreconnected_compl_of_sections ha hb hcov ⟨_, hmeet⟩ hy hne),
      (hend _).mp (isPreconnected_compl_of_sections hb ha (fun z ↦ (hcov z).symm)
        ⟨_, hmeet.symm⟩ hy hne.symm)⟩
  have hu' := (hend u).mpr (Or.inl rfl)
  have hv' := (hend v).mpr (Or.inr rfl)
  have hfp : f p = u ∨ f p = v := by
    by_contra! hn
    obtain ⟨h1, h2, h3⟩ := lift u hu' hn.1.symm
    obtain ⟨-, h4, -⟩ := lift v hv' hn.2.symm
    have h5 := ha u
    have h6 := hb u
    have h7 := ha v
    grind
  obtain ⟨y, hy, hn⟩ : ∃ y, IsPreconnected ({y}ᶜ : Set X) ∧ y ≠ f p := by
    rcases hfp with h | h
    · exact ⟨v, hv', h.symm ▸ huv.symm⟩
    · exact ⟨u, hu', h.symm ▸ huv⟩
  obtain ⟨h1, h2, h3⟩ := lift y hy hn
  have h4 := (hend _).mp hy
  have h5 := heq y
  have h6 : s (b y) = a y := by rw [heq, hs]
  have h7 := ha y
  have h8 := hb y
  have hn' : s (f p) = y := by grind
  have hff : f (f p) = y := by grind
  refine ⟨p, hsp, fun h ↦ hn (hn'.symm.trans (by rw [h, hsp])),
    hff.trans hn'.symm, (ho _).trans (hff.trans hn'.symm), fun z ↦ ?_⟩
  rw [hend, hn']
  grind

end TopologyByExample
