/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Readings
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Generic

/-!
# The product chain condition after the preparation

For any ground set with a definable irreflexive incompatibility relation
and countable antichains, the same holds for the product with the pattern
order in the generic extension. We work with the relation directly so it
need not come from a forcing order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
variable {M : CTM.{u}} {G : Set ZFSet.{u}}
variable {A D Z p a b s t v y z w τ : ZFSet.{u}}
variable {F I : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A definable property true throughout a generic filter holds below one member. -/
theorem eventually_below (hG : IsGeneric P G) {R : ZFSet.{u} → Prop}
    (hR : Definable1 V R) (hg : ∀ a ∈ G, R a) :
    ∃ p ∈ G, ∀ a ∈ P.P, P.Le a p → R a := by
  have hP := P.P_mem
  have hd : Definable1 V (fun p ↦ ¬ R p ∨ ∀ a ∈ P.P, P.Le a p → R a) := by
    zfdef [hR, definable_le P]
  obtain ⟨p, hp, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem hd (by
    intro q hq _
    by_cases h : ∀ a ∈ P.P, P.Le a q → R a
    · exact ⟨_, hq, P.le_refl _ hq, .inr h⟩
    push Not at h
    obtain ⟨a, ha, hl, h⟩ := h
    exact ⟨a, ha, hl, .inl h⟩)
  exact ⟨p, hp, h.resolve_left (not_not.mpr (hg p hp))⟩

/-- Definability of the relation between a condition and a ground element
it forces into a name. -/
theorem forces_check_def (P : ForcingPoset V) (hτ : τ ∈ V) :
    Definable2 V (fun a y ↦ ForcesMem P a (check P.one y) τ) := by
  have h : Definable2 V (fun a y ↦ ∃ c ∈ V, c = check P.one y ∧ ForcesMem P a c τ) := by
    zfdef [definable2_check P.one_mem, definable3_forcesMem P]
  exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, he, hf⟩ ↦ by rw [he] at hf; exact hf,
    fun hf ↦ ⟨_, check_mem P.one_mem (hρ 1), rfl, hf⟩⟩

private theorem seal_generic {hD : D ∈ V} (hG : IsGeneric (prep hD) G)
    (hZ : Z ∈ V) (hi : ∀ z ∈ Z, ¬ I z z) (hI : Definable2 V I) (hc : Thin V Z I)
    (hF : Definable2 V F) (hs : ∀ a ∈ G, Safe hD Z I F a)
    (hm : ∀ b a, (prep hD).Le b a → ∀ y, F a y → F b y) :
    ∃ B ∈ ctbl V (ZFSet.prod (assignments V D) Z),
      ∀ t ∈ anchors hG, ∀ z ∈ Z, (∃ a ∈ G, F a (ZFSet.pair t z)) → ZFSet.pair t z ∈ B := by
  obtain ⟨p, hp, hs'⟩ := eventually_below hG (safe_def hD hZ hI hF) hs
  have hP := (prep hD).P_mem
  have hB := ctbl_mem (prod_mem (assignments_mem (wide := false) hD) hZ)
  have hd : Definable1 V (fun q ↦ ∃ B ∈ ctbl V (ZFSet.prod (assignments V D) Z),
      ∀ b ∈ (prep hD).P, (prep hD).Le b q → ∀ t ∈ b, ∀ z ∈ Z,
        F b (ZFSet.pair t z) → ZFSet.pair t z ∈ B) := by
    zfdef [hF, definable_le (prep hD)]
  obtain ⟨q, hq, ⟨B, hB, h⟩, -⟩ := hG.meets_definable_denseBelow hp hd
    (fun r hr hl ↦ seal_readings hr hZ hi hc hF (fun a ha h ↦ hs' a ha (h.trans hl)) hm)
  refine ⟨B, hB, ?_⟩
  rintro t ht z hz ⟨a, ha, hf⟩
  obtain ⟨b, hb, ht⟩ := mem_anchors.mp ht
  obtain ⟨c, hc, hca, hcb⟩ := hG.directed ha hb
  obtain ⟨d, hd, hdc, hdq⟩ := hG.directed hc hq
  exact h d (hG.subset hd) hdq t ((prep_le.mp (hdc.trans hcb)).2.2 ht) z hz
    (hm d a (hdc.trans hca) _ hf)

/-- In the extension by the preparation, any antichain of pairs of patterns
and ground labels is countable. Only the implication from agreement to
incompatibility of distinct pairs is required. -/
theorem pattern_pairs_countable {hD : D ∈ M.carrier} (hG : IsGeneric (prep hD) G)
    (hZ : Z ∈ M.carrier) (hi : ∀ z ∈ Z, ¬ I z z) (hI : Definable2 M.carrier I)
    (hc : Thin M.carrier Z I) (hA : A ∈ (M.extend _ hG).carrier)
    (hsub : A ⊆ ZFSet.prod (anchors hG) Z)
    (hanti : ∀ s t z w, ZFSet.pair s z ∈ A → ZFSet.pair t w ∈ A →
      ZFSet.pair s z ≠ ZFSet.pair t w → Agree s t → I z w) :
    IsCountableIn (M.extend _ hG).carrier A := by
  have hAM := hA
  obtain ⟨τ, hτ, hn, rfl⟩ := hA
  let P := prep hD
  let F (a y : ZFSet.{u}) := ForcesMem P a (check P.one y) τ
  have hread {y} (hy : y ∈ M.carrier) : y ∈ val G τ ↔ ∃ a ∈ G, F a y := by
    have h := truth_mem hG (check_mem P.one_mem hy) hτ (isName_check P.one_mem_P y) hn
    rw [val_check hG.one_mem] at h
    exact h
  have hT := assignments_mem (wide := false) hD
  have hs : ∀ a ∈ G, Safe hD Z I F a := by
    intro a ha s hs t ht z hz w hw hf hg
    exact hanti s t z w
      ((hread (pair_mem (trans hT hs) (trans hZ hz))).mpr ⟨a, ha, hf⟩)
      ((hread (pair_mem (trans hT ht) (trans hZ hw))).mpr ⟨a, ha, hg⟩)
  obtain ⟨B, hB, h⟩ := seal_generic hG hZ hi hI hc (forces_check_def P hτ) hs
    (fun _ _ hl _ hf ↦ ForcesMem.mono hf hl)
  obtain ⟨hm, -, ⟨e, he, hi⟩⟩ := (mem_ctbl (prod_mem hT hZ)).mp hB
  have hV : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension P hG.one_mem
  refine isCountableIn_of_subset hAM (hV hm) ?_ ⟨e, hV he, hi⟩
  intro y hy
  obtain ⟨t, ht, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hsub hy)
  exact h _ ht _ hz ((hread (pair_mem (trans hT (anchors_sub hG ht)) (trans hZ hz))).mp hy)

end TopologyByExample.Forcing.CapturePatterns
