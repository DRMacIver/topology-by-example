/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Ambient.Collapse
public import TopologyByExample.Forcing.Cichon.Collapse.Poset

/-!
# Testing ambient forcing in countable generic extensions

A single elementary hull containing the parameters suffices, and the
criterion holds on a filter of such hulls. The ambient universe need
not carry any generic filter on the original order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Filter

variable {P : ForcingPoset (Set.univ : Set ZFSet.{u})} {p : ZFSet.{u}}
    {ρ : ℕ → ZFSet.{u}} {s : Hull.{u}} {Q : ForcingPoset s.model.carrier}

/-- A condition forces a formula in the ambient universe iff the formula
holds throughout its generic extensions over the collapsed hull. -/
theorem Restriction.generic_iff (h : Restriction s P Q) (hP : P.P ∈ s.carrier)
    (hle : P.le ∈ s.carrier) (φ : ZFFormula) (hp : p ∈ s.carrier)
    (hρ : ∀ i, ρ i ∈ s.carrier) (hcond : p ∈ P.P) (hn : ∀ i, IsName P.P (ρ i)) :
    Forces P φ p ρ ↔ ∀ G, ∀ hg : IsGeneric Q G, s.π p ∈ G →
      Realize (s.model.extend Q hg).carrier φ (val G ∘ s.π ∘ ρ) := by
  have hp' : s.π p ∈ Q.P := h.1.symm ▸ (s.mem_iff hp).mpr hcond
  have hn' (i) : IsName Q.P (s.π (ρ i)) := h.1.symm ▸ (s.isName_iff hP (hρ i)).mpr (hn i)
  exact (h.forces_iff hP hle φ hp hρ).symm.trans
    (forces_iff_forall_generic s.model Q φ hp' (fun i => s.mem_model (hρ i)) hn')

/-- Simplification to the ground parameters for canonical names. -/
theorem Restriction.generic_check_iff (h : Restriction s P Q) (hP : P.P ∈ s.carrier)
    (hle : P.le ∈ s.carrier) (ho : P.one ∈ s.carrier) (φ : ZFFormula)
    (hp : p ∈ s.carrier) (hρ : ∀ i, ρ i ∈ s.carrier) (hcond : p ∈ P.P) :
    Forces P φ p (check P.one ∘ ρ) ↔ ∀ G, ∀ hg : IsGeneric Q G, s.π p ∈ G →
      Realize (s.model.extend Q hg).carrier φ (s.π ∘ ρ) := by
  rw [h.generic_iff (ρ := check P.one ∘ ρ) hP hle φ hp
    (fun i => s.check_mem ho (hρ i)) hcond
    (fun i => isName_check P.one_mem_P (ρ i))]
  refine forall_congr' fun G => forall_congr' fun hg => imp_congr_right fun _ => ?_
  have he : val G ∘ s.π ∘ (check P.one ∘ ρ) = s.π ∘ ρ := by
    funext i
    simp only [Function.comp_apply, s.collapse_check ho (hρ i), ← h.2.2, val_check hg.one_mem]
  rw [he]

/-- Simultaneous visibility of all the data needed to compare forcing. -/
theorem eventually_order_data (P : ForcingPoset (Set.univ : Set ZFSet.{u}))
    (p : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) :
    ∀ᶠ s in hulls, P.P ∈ s.carrier ∧ P.le ∈ s.carrier ∧ P.one ∈ s.carrier ∧
      p ∈ s.carrier ∧ ∀ i, ρ i ∈ s.carrier := by
  filter_upwards [eventually_mem P.P, eventually_mem P.le, eventually_mem P.one,
    eventually_mem p, eventually_countable_forall.mpr (fun i => eventually_mem (ρ i))]
    with _ hP hle ho hp hρ using ⟨hP, hle, ho, hp, hρ⟩

/-- The ambient forcing relation can be calculated on sufficiently closed
hulls, without any restriction on the chain condition of the forcing. -/
theorem forces_iff_eventually (P : ForcingPoset (Set.univ : Set ZFSet.{u}))
    (φ : ZFFormula) (p : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) :
    Forces P φ p ρ ↔ ∀ᶠ s in hulls, ∃ Q, Restriction s P Q ∧ Forces Q φ (s.π p) (s.π ∘ ρ) := by
  constructor
  · intro h
    filter_upwards [eventually_order_data P p ρ] with s hs
    obtain ⟨hP, hl, ho, hp, hρ⟩ := hs
    obtain ⟨Q, hq⟩ := s.restrict P hP hl ho
    exact ⟨Q, hq, (hq.forces_iff hP hl φ hp hρ).mpr h⟩
  · intro h
    obtain ⟨s, ⟨hP, hl, _, hp, hρ⟩, Q, hq, hf⟩ := ((eventually_order_data P p ρ).and h).exists
    exact (hq.forces_iff hP hl φ hp hρ).mp hf

/-- An ambient forcing theorem via generics in elementary collapses. -/
theorem forces_iff_generics (φ : ZFFormula) (hp : p ∈ P.P) (hn : ∀ i, IsName P.P (ρ i)) :
    Forces P φ p ρ ↔ ∀ᶠ s in hulls, ∀ Q, Restriction s P Q →
      ∀ G, ∀ hg : IsGeneric Q G, s.π p ∈ G →
        Realize (s.model.extend Q hg).carrier φ (val G ∘ s.π ∘ ρ) := by
  constructor
  · intro h
    filter_upwards [eventually_order_data P p ρ] with s hs Q hq
    obtain ⟨hP, hl, _, hp', hρ⟩ := hs
    exact (hq.generic_iff hP hl φ hp' hρ hp hn).mp h
  · intro h
    obtain ⟨s, ⟨hP, hl, ho, hp', hρ⟩, hs⟩ := ((eventually_order_data P p ρ).and h).exists
    obtain ⟨Q, hq⟩ := s.restrict P hP hl ho
    exact (hq.generic_iff hP hl φ hp' hρ hp hn).mpr (hs Q hq)

/-- A formula with ground parameters is forced by the weakest condition
iff it holds in every generic extension over sufficiently closed hulls. -/
theorem forces_check_iff_generics (P : ForcingPoset (Set.univ : Set ZFSet.{u}))
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Forces P φ P.one (check P.one ∘ ρ) ↔ ∀ᶠ s in hulls, ∀ Q, Restriction s P Q →
      ∀ G, ∀ hg : IsGeneric Q G, Realize (s.model.extend Q hg).carrier φ (s.π ∘ ρ) := by
  constructor
  · intro h
    filter_upwards [eventually_order_data P P.one ρ] with s hs Q hq G hg
    obtain ⟨hP, hl, ho, _, hρ⟩ := hs
    exact (hq.generic_check_iff hP hl ho φ ho hρ P.one_mem_P).mp h G hg
      (hq.2.2 ▸ hg.one_mem)
  · intro h
    obtain ⟨s, ⟨hP, hl, ho, _, hρ⟩, hs⟩ := ((eventually_order_data P P.one ρ).and h).exists
    obtain ⟨Q, hq⟩ := s.restrict P hP hl ho
    exact (hq.generic_check_iff hP hl ho φ ho hρ P.one_mem_P).mpr fun G hg _ => hs Q hq G hg

end TopologyByExample.Forcing.Reflection
