/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Towers.Basic
public import TopologyByExample.Theorems.TsabanSelection.Gaps

/-!
# Common gaps in the supports of generalized tower labels

For any prescribed right endpoints there is an infinite set of left
endpoints giving gaps eventually in every support outside a countable
exceptional family. This also witnesses unboundedness of the enumerations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.Alpha.GeneralizedTower

open ScaleSets CardinalCharacteristics

variable {X : Set (ℕ → ℕ)}

/-- Common gaps with prescribed right endpoints for the coded tower with
all finite supports. Only a countable set of tower labels can be exceptional. -/
theorem common_gaps (h : GeneralizedTower X) (g : ℕ → ℕ) :
    ∃ K : Set ℕ, K.Infinite ∧ ∃ E : Set (ℕ → Bool), E.Countable ∧ E ⊆ rangeCode '' X ∧
      ∀ x ∈ ScaleSets.finiteSupport ∪ rangeCode '' X, x ∉ E →
        ∀ᶠ k in atTop, k ∈ K → Gap (support x) k (g k) := by
  let a : ℕ → ℕ := Nat.rec 0 fun _ k ↦ max k (g k) + 1
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun _ ↦
    Nat.lt_succ_of_le (le_max_left _ _)
  obtain ⟨U, hu, C, hc, hh⟩ := h.2.2 a ha
  let code (x : X) := rangeCode x.val
  refine ⟨_, hu.image ha.injective.injOn, _, hc.image code, ?_, ?_⟩
  · rintro _ ⟨x, _, rfl⟩
    exact mem_image_of_mem rangeCode x.property
  rintro x (hx | ⟨y, hy, rfl⟩) he
  · exact (Gap.of_finite hx).mono fun _ hk _ ↦ hk _
  obtain ⟨b, hb⟩ := (hh ⟨y, hy⟩ (fun h' ↦ he ⟨⟨y, hy⟩, h', rfl⟩)).bddAbove
  filter_upwards [eventually_gt_atTop b] with k hk hK
  obtain ⟨n, hn, rfl⟩ := hK
  rw [support_rangeCode]
  intro i hi h₁ h₂
  have h₃ : g (a n) ≤ a (n + 1) := (le_max_right _ _).trans (Nat.le_succ _)
  exact hk.not_ge (h₁.trans (hb ⟨hi, mem_iUnion₂.mpr ⟨n, hn, h₁, h₂.trans_le h₃⟩⟩))

/-- Range coding preserves the size of a generalized tower. -/
theorem cardinal_codes (h : GeneralizedTower X) : #(rangeCode '' X) = #X :=
  mk_image_eq_of_injOn _ _ fun _ hx _ hy ↦
    rangeCode_injective_on_strictMono (h.2.1 _ hx) (h.2.1 _ hy)

/-- Adjoining all finite supports preserves the size of the tower. -/
theorem cardinal_labels (h : GeneralizedTower X) :
    #(ScaleSets.finiteSupport ∪ rangeCode '' X : Set (ℕ → Bool)) = #X := by
  have hx := aleph0_lt_aleph_one.le.trans h.1
  refine le_antisymm ?_ (h.cardinal_codes.ge.trans (mk_le_mk_of_subset subset_union_right))
  exact (mk_union_le _ _).trans ((add_le_add countable_finiteSupport.le_aleph0
    h.cardinal_codes.le).trans (Cardinal.add_eq_right hx hx).le)

/-- A common eventual bound would preclude gaps in every member of the tower. -/
theorem unbounded_enumerations (h : GeneralizedTower X) : IsUnbounded X := by
  rintro ⟨g, hg⟩
  obtain ⟨K, hk, E, he, _, hc⟩ := h.common_gaps fun k ↦ g k + 1
  have hs : rangeCode '' X ⊆ E := by
    rintro _ ⟨x, hx, rfl⟩
    by_contra hn
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      ((hg x hx).and (hc _ (.inr (mem_image_of_mem _ hx)) hn))
    obtain ⟨k, hK, hkn⟩ := hk.exists_gt N
    obtain ⟨hle, hgap⟩ := hN k hkn.le
    rw [support_rangeCode] at hgap
    exact hgap hK (x k) (mem_range_self k) ((h.2.1 _ hx).id_le k) (Nat.lt_succ_of_le hle)
  exact (aleph0_lt_aleph_one.trans_le h.1).not_ge
    (h.cardinal_codes.ge.trans (he.mono hs).le_aleph0)

end TopologyByExample.Alpha.GeneralizedTower
