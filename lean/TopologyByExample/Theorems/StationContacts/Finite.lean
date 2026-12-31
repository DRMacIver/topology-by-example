/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationContacts.Translate
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Finitely many regular crossings in a panel

For a regular germ, two pairs with zero offset in the same affine piece
must coincide. Compactness then gives finiteness. This converts the
edge hypothesis into a perturbation result for the full panel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.StationContacts

variable {X : Type*} {F G : V → X} {D U : Set V} {ε : ℝ}

/-- Near a regular contact, equal stations and the two normal equations
determine the pair uniquely. -/
theorem Regular.unique (hg : Injective G) {p : V × V}
    (he : F p.1 = G p.2) (hp : offset p.1 p.2 = 0) (hr : Regular F G p.1) :
    ∀ᶠ x in 𝓝 p.1, ∀ y, F x = G y → offset x y = 0 → (x, y) = p := by
  obtain ⟨A, b, ht, hb⟩ := hr
  have h₀ := hg (he.symm.trans hb.self_of_nhds)
  rw [h₀, offset_affine] at hp
  filter_upwards [hb] with x hx y hxy ho
  have h := hg (hxy.symm.trans hx)
  rw [h, offset_affine] at ho
  have eq := ht (add_right_cancel (ho.trans hp.symm))
  exact Prod.ext eq (hg (hxy.symm.trans ((congrArg F eq).trans he)))

variable [TopologicalSpace X] [T2Space X]

theorem finite_contacts (hd : IsCompact D) (hp : ∀ x ∈ D, x.2.1 = 0)
    (hf : Continuous F) (hg : Continuous G) (hi : Injective G)
    (hr : ∀ p ∈ contacts D F G, Regular F G p.1) : (contacts D F G).Finite := by
  refine (compact_contacts hd hf hg).induction_on finite_empty
    (fun _ _ h h' ↦ h'.subset h) (fun _ _ h h' ↦ h.union h') ?_
  intro p h
  have h₀ := (hr p h).unique hi h.2 (zero_offset hp h.1)
  refine ⟨{p}, ?_, finite_singleton _⟩
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
    (continuous_fst.continuousAt.eventually h₀)] with q hq hh
  exact hh _ hq.2 (zero_offset hp hq.1)
/-- Affine position along finite families of lines suffices for finite
regular equal-station contacts on the whole compact panel. -/
theorem Lines.regular (hl : Lines D U F G) (hf : Continuous F) (hg : Continuous G)
    (hi : Injective G) (hd : IsCompact D) (hp : ∀ p ∈ D, p.2.1 = 0) (hu : IsOpen U)
    (hs : ∀ p ∈ U, p.2.1 = 0 → p ∈ D) (ht : pairs D F G ⊆ U ×ˢ U) (he : 0 < ε) :
    ∃ P Q : V ≃ₜ V, Small P U ε ∧ Small Q U ε ∧
      (contacts D (F ∘ P) (G ∘ Q)).Finite ∧
      ∀ p ∈ contacts D (F ∘ P) (G ∘ Q), Regular (F ∘ P) (G ∘ Q) p.1 := by
  obtain ⟨d, hd', hd₀⟩ := control (hd.prod hd) hf hg (hu.prod hu)
    (fun p h h' ↦ ht ⟨h, h'⟩)
  obtain ⟨P, Q, hP, hQ, hm⟩ := hl.position hf hg hd hp hu hs ht
    (lt_min hd' (half_pos he))
  have ht' : contacts D (F ∘ P) (G ∘ Q) ⊆ U ×ˢ U := by
    intro p h
    exact hd₀ p h.1.1 _ _ (lt_min_iff.mp (hP.small _)).1 (lt_min_iff.mp (hQ.small _)).1 h.2
  obtain ⟨P', Q', hP', hQ', hr⟩ := translate (hf.comp P.continuous)
    (hg.comp Q.continuous) (hi.comp Q.injective) hd hp hu ht' (fun p h ↦ hm p h.1 h.2)
    (half_pos he)
  refine ⟨P'.trans P, Q'.trans Q, hP'.trans ⟨hP.inside, fun x ↦ (lt_min_iff.mp
    (hP.small x)).2⟩, hQ'.trans ⟨hQ.inside, fun x ↦ (lt_min_iff.mp (hQ.small x)).2⟩, ?_, hr⟩
  exact finite_contacts hd hp (hf.comp (P'.trans P).continuous)
    (hg.comp (Q'.trans Q).continuous) (hi.comp (Q'.trans Q).injective) hr

assert_standard_axioms finite_contacts
assert_standard_axioms Lines.regular

end TopologyByExample.FixedPointIndex.StationContacts
