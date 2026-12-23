/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWide.Closed
public import TopologyByExample.Forcing.CaptureEvents.Global
public import TopologyByExample.Forcing.CaptureEvents.Indexed

/-!
# Countably many possible labels

Suppose some labels appear along a generic filter, and altogether they
form a countable set in each extension. If the forcing is ccc then one
countable set in the ground model covers every possibility.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel

open CapturePatterns

variable {M : CTM.{u}} {G H H' : Set ZFSet.{u}}
variable {X B p q x y z : ZFSet.{u}}

open TreePoset (ctbl ctbl_mem mem_ctbl)
variable {P : ForcingPoset M.carrier} {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A countable set of values of a definable relation below all conditions
in a generic filter can be covered uniformly. -/
theorem possible (hc : HasCCC M.carrier P) (hx : X ∈ M.carrier) (hr : Definable2 M.carrier R)
    (hd : ∀ p q, P.Le q p → ∀ x, R p x → R q x)
    (hthin : ∀ G (hG : IsGeneric P G), ∃ A ∈ (M.extend P hG).carrier, A ⊆ X ∧
      IsCountableIn (M.extend P hG).carrier A ∧ ∀ p ∈ G, ∀ x ∈ X, R p x → x ∈ A) :
    ∃ B ∈ M.carrier, B ⊆ X ∧ IsCountableIn M.carrier B ∧ ∀ p ∈ P.P, ∀ x ∈ X, R p x → x ∈ B := by
  let Bound (p B : ZFSet.{u}) := ∀ q ∈ P.P, P.Le q p → ∀ x ∈ X, R q x → x ∈ B
  have hP := P.P_mem
  have hB := ctbl_mem hx
  have hD : Definable2 M.carrier Bound := by unfold Bound; zfdef [hr, le_def P]
  have hQ : Definable1 M.carrier fun p ↦ ∃ B ∈ ctbl M.carrier X, Bound p B := by zfdef [hD]
  obtain ⟨D, hD', -, hcnt, hs, hh⟩ := CaptureEvents.pieces hc hQ (by
    rintro p q h ⟨B, hb, ht⟩
    exact ⟨B, hb, fun r hr hl ↦ ht r hr (hl.trans h)⟩) (by
      intro G hG
      obtain ⟨A, ha, ha', hcnt, he⟩ := hthin G hG
      obtain ⟨B, hb, hb', hbc, hab⟩ := CaptureEvents.cover hc hG hx ha ha' hcnt
      obtain ⟨p, hp, h⟩ := eventually_below hG
        (R := fun p ↦ ∀ x ∈ X, R p x → x ∈ B) (by zfdef [hr])
        (fun p hp x hx h ↦ hab (he p hp x hx h))
      exact ⟨p, hp, B, (mem_ctbl hx).mpr ⟨hb, hb', hbc⟩, h⟩)
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable hD' hB hD hs
  have hm {B} (hb : B ∈ ran f) : B ∈ ctbl M.carrier X :=
    (ZFSet.pair_mem_prod.mp (hff.1 (mem_ran.mp hb).choose_spec)).2
  have hc' := isCountableIn_sUnion_of_isCountableIn (ran_mem hf)
    (values_countable hD' hcnt hf hff) fun _ hb ↦ ((mem_ctbl hx).mp (hm hb)).2.2
  refine ⟨_, sUnion_mem (ran_mem hf), ?_, hc', ?_⟩
  · intro x hx'
    obtain ⟨B, hb, h⟩ := ZFSet.mem_sUnion.mp hx'
    exact ((mem_ctbl hx).mp (hm hb)).2.1 h
  intro p hp x hx' h
  obtain ⟨G, hG, hp⟩ := exists_generic M P hp
  obtain ⟨q, hq, hq'⟩ := hh _ hG
  obtain ⟨r, hr, hl, hr'⟩ := hG.directed hp hq'
  exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, CaptureVertices.graph hff hq⟩,
    he q hq r (hG.subset hr) hr' x hx' (hd p r hl x h)⟩

end TopologyByExample.Forcing.CaptureWide
