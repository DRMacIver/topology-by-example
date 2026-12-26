/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Codes
public import TopologyByExample.Forcing.Capture.Frame.Patterns.CCC
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Assignment

/-!
# Countable distributivity of the pattern orders

Countable relations suffice to name countable subsets of a ground set
in a ccc extension. One generic pattern decides membership in the filter
for all the conditions of such a relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {M : CTM.{u}} {G : Set ZFSet.{u}}
variable {D E B A X : ZFSet.{u}}

/-- Read a ground code inside any model containing the filter. -/
theorem read_code {P : ForcingPoset V} (hG : IsGeneric P G)
    (hA : A ∈ V) (hB : B ∈ V) (hs : X ⊆ A)
    (h : ∀ y ∈ A, y ∈ X ↔ ∃ p ∈ G, ZFSet.pair p y ∈ B) :
    X ∈ genericExtension V P.P G := by
  let W := genericExtension V P.P G
  have : TransitiveModel W := transitiveModel_genericExtension hG
  have hsub : V ⊆ W := subset_genericExtension P hG.one_mem
  have hb := hsub hB
  have hg : genericSet P G ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
  have he : X = ZFSet.sep (fun y ↦ ∃ p ∈ genericSet P G, ZFSet.pair p y ∈ B) A := by
    ext y
    rw [ZFSet.mem_sep]
    exact ⟨fun hy ↦ ⟨hs hy, by
      obtain ⟨p, hp, hpy⟩ := (h y (hs hy)).mp hy
      exact ⟨p, (mem_genericSet hG.subset).mpr hp, hpy⟩⟩, fun ⟨hy, p, hp, hpy⟩ ↦
        (h y hy).mpr ⟨p, (mem_genericSet hG.subset).mp hp, hpy⟩⟩
  rw [he]
  exact sep_mem_of_definable (M := W) (by zfdef) (hsub hA)

/-- A ccc pattern order adds no countable subsets of a ground set. -/
theorem System.noNew {H : System M.carrier D B} {hE : E ∈ M.carrier}
    (hc : HasCCC M.carrier (H.poset hE)) : NoNewReals.NoNew (H.poset hE) := by
  intro G hG A hA X hX hs hcnt
  obtain ⟨R, hR, hsub, hrc, h⟩ := countable_code hc hG hA hX hs hcnt
  have hp : dom R ⊆ (H.poset hE).P :=
    fun _ h ↦ (ZFSet.pair_mem_prod.mp (hsub (mem_dom.mp h).choose_spec)).1
  obtain ⟨q, hq, htest⟩ := System.tests hG (dom_mem hR) hp (dom_countable hR hrc)
  have hqm := trans (H.poset hE).P_mem (hG.subset hq)
  have hd := dom_mem hR
  have he : X = ZFSet.sep (fun y ↦ ∃ p ∈ dom R,
      (H.poset hE).Le q p ∧ ZFSet.pair p y ∈ R) A := by
    ext y
    rw [ZFSet.mem_sep]
    constructor
    · intro hy
      obtain ⟨p, hp, hpy⟩ := (h y (hs hy)).mp hy
      have hd := mem_dom.mpr ⟨y, hpy⟩
      exact ⟨hs hy, p, hd, (htest p hd).mp hp, hpy⟩
    · rintro ⟨hy, p, hp, hl, hpy⟩
      exact (h y hy).mpr ⟨p, (htest p hp).mpr hl, hpy⟩
  rw [he]
  exact sep_mem_of_definable (by zfdef [definable_le (H.poset hE)]) hA

/-- Each pattern order in the preparation extension adds no countable subsets
of a ground set. -/
theorem poset_noNew {hD : D ∈ M.carrier} (hG : IsGeneric (prep hD) G)
    (hE : E ∈ (M.extend _ hG).carrier) :
    NoNewReals.NoNew ((generic_system hG).poset hE) :=
  System.noNew (poset_ccc hG hE)

end TopologyByExample.Forcing.CapturePatterns
