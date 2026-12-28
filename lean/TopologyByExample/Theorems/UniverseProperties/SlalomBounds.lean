/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
import TopologyByExample.Theorems.LeafBundle030

/-!
# Families of slaloms and the cardinals `𝔡` and `non(ℳ)`

A slalom assigns to each `n` a set of at most `n + 1` natural numbers. If each function is captured,
for almost all `n`, by a slalom of a given family, then the family has at least `𝔡` and at least
`non(ℳ)` members: these are the inequalities `𝔡 ≤ cof(𝒩)` and `non(ℳ) ≤ cof(𝒩)` of Cichoń's
diagram, in terms of slaloms. The second one is Bartoszyński's, and we use the construction of a
nonmeagre set in `RearrangementNumber.nonM_le_bounding_mul_blockSlalomNumber`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set

namespace TopologyByExample.CardinalCharacteristics

variable {ι : Type} {S : ι → ℕ → Finset ℕ}

/-- A family of slaloms which captures all functions has at least `𝔡` members: the maxima of the
sets of the slaloms are a dominating family. -/
theorem dominatingNumber_le_of_slaloms (h : ∀ f : ℕ → ℕ, ∃ a, ∀ᶠ n in atTop, f n ∈ S a n) :
    dominatingNumber ≤ #ι := by
  have hD : IsDominating (range fun a n ↦ (S a n).sup id) := fun g ↦ by
    obtain ⟨a, ha⟩ := h g
    exact ⟨_, ⟨a, rfl⟩, ha.mono fun n hn ↦ Finset.le_sup (f := id) hn⟩
  exact hD.dominatingNumber_le.trans mk_range_le

/-- A family of slaloms which captures all functions has at least `non(ℳ)` members, if it is
infinite. -/
theorem meagreUniformityNumber_le_of_slaloms (hι : ℵ₀ ≤ #ι) (hS : ∀ a n, (S a n).card ≤ n + 1)
    (h : ∀ f : ℕ → ℕ, ∃ a, ∀ᶠ n in atTop, f n ∈ S a n) : meagreUniformityNumber ≤ #ι := by
  open RearrangementNumber in
  obtain ⟨F, hF, hFc⟩ := slalom_cover_to_strong_coincidence (fun n ↦ n + 1) (fun n ↦ n.succ_pos)
    (range fun a ↦ ⟨S a, hS a⟩) fun f ↦ by
      obtain ⟨a, ha⟩ := h f
      exact ⟨_, ⟨a, rfl⟩, ha.frequently⟩
  obtain ⟨B, hB, hBm, hBg⟩ := exists_gap_unbounded_family
  have hb : RearrangementNumber.boundingNumber ≤ #ι := by
    refine (RearrangementNumber.boundingRelation.norm_le
      (s := range fun a n ↦ (S a n).sup id + 1) fun f ↦ ?_).trans mk_range_le
    obtain ⟨a, ha⟩ := h f
    exact ⟨_, ⟨a, rfl⟩, (ha.mono fun n hn ↦
      Nat.lt_succ_of_le (Finset.le_sup (f := id) hn)).frequently⟩
  calc
    meagreUniformityNumber = nonM := meagreUniformityNumberOf_real.symm
    _ ≤ nonMeagreCardinal (ℕ → Bool) := nonM_le_nonMeagreCardinal_bool
    _ ≤ #B * #F := nonMeagreCardinal_le_product_of_gap_and_coincidence ⟨hBm, hBg⟩ hFc
    _ ≤ #ι * #ι := mul_le_mul' (hB.trans hb) (hF.trans mk_range_le)
    _ = #ι := mul_eq_self hι

/-- Under the continuum hypothesis there are `ℵ₁` slaloms which capture all functions, given by an
enumeration of the functions. -/
theorem exists_slaloms_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) (hι : #ι = ℵ₁) :
    ∃ S : ι → ℕ → Finset ℕ, (∀ a n, (S a n).card ≤ n + 1) ∧
      ∀ f : ℕ → ℕ, ∃ a, ∀ᶠ n in atTop, f n ∈ S a n := by
  obtain ⟨e⟩ : Nonempty (ι ≃ (ℕ → ℕ)) := Cardinal.eq.mp (by simp [hι, h])
  exact ⟨fun a n ↦ {e a n}, fun a n ↦ by simp, fun f ↦
    ⟨e.symm f, .of_forall fun n ↦ by simp⟩⟩

end TopologyByExample.CardinalCharacteristics
