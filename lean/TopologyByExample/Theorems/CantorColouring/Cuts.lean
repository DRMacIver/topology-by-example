/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorColouring.Threshold
public import Mathlib.SetTheory.Cardinal.Cofinality.Club

/-!
# Colouring by a club of cuts

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CantorColouring

open Set Filter Topology TopologicalSpace Cardinal

variable {X L : Type} [TopologicalSpace X] [LinearOrder L] {r : X → L}

/-- At this cut every uncountable set below the cut has an uncountable subset
whose countable parts have sequential closures bounded strictly below the cut. -/
def GoodCut (r : X → L) (a : L) : Prop :=
  ∀ U : Set X, (∀ x ∈ U, r x < a) → ¬ U.Countable →
    ∃ V ⊆ U, ¬ V.Countable ∧ ∀ D ⊆ V, D.Countable →
      ∃ b < a, ∀ x ∈ seqClosure D, r x ≤ b

theorem GoodCut.capture {a : L} (h : GoodCut r a) :
    Captures (r ⁻¹' Iio a) {r ⁻¹' Iio a} := by
  intro U hs hu
  obtain ⟨V, hv, hn, hd⟩ := h U (fun _ h ↦ hs h) hu
  refine ⟨V, hv, hn, fun D hd' hc ↦ ?_⟩
  obtain ⟨b, hb, hdb⟩ := hd D hd' hc
  exact ⟨_, mem_singleton _, fun x hx ↦ (hdb x hx).trans_lt hb⟩

variable [WellFoundedLT L] {C : Set L}

/-- The limiting cut of the predecessors still belongs to the club, including
when the predecessors have a largest member. -/
theorem capture_before (hc : IsClub C) (h : ∀ a ∈ C, GoodCut r a) (i : C) :
    Captures (⋃ j : C, ⋃ (_ : j < i), r ⁻¹' Iio j.val)
      ((fun j : C ↦ r ⁻¹' Iio j.val) '' Iio i) := by
  intro U hs hu
  let T := Subtype.val '' Iio i
  have hx (x) (hx : x ∈ U) : ∃ a ∈ T, r x < a := by
    obtain ⟨j, hj, hjx⟩ := mem_iUnion₂.mp (hs hx)
    exact ⟨_, mem_image_of_mem _ hj, hjx⟩
  have hn : T.Nonempty := by
    have hn : U.Nonempty := ne_empty_iff_nonempty.mp fun e ↦ hu (e.symm ▸ countable_empty)
    obtain ⟨x, hxu⟩ := hn
    obtain ⟨_, ht, -⟩ := hx x hxu
    exact ⟨_, ht⟩
  have hb : (upperBounds T).Nonempty := by
    refine ⟨i, ?_⟩
    rintro _ ⟨j, hj, rfl⟩
    exact le_of_lt hj
  let a := wellFounded_lt.min (upperBounds T) hb
  have ha : IsLUB T a :=
    ⟨wellFounded_lt.min_mem _ hb, fun _ hj ↦ le_of_not_gt (wellFounded_lt.not_lt_min _ hj)⟩
  have hac : a ∈ C := hc.isLUB_mem (by rintro _ ⟨j, -, rfl⟩; exact j.property) hn ha
  have hl (x) (hu : x ∈ U) : r x < a := by
    obtain ⟨_, ht, he⟩ := hx x hu
    exact he.trans_le (ha.1 ht)
  obtain ⟨V, hv, hnv, hd⟩ := h a hac U hl hu
  refine ⟨V, hv, hnv, fun D hs hc ↦ ?_⟩
  obtain ⟨b, hb, hbd⟩ := hd D hs hc
  obtain ⟨_, ⟨j, hj, rfl⟩, hbj, -⟩ := ha.exists_between hb
  exact ⟨_, mem_image_of_mem _ hj, fun x hx ↦ (hbd x hx).trans_lt hbj⟩

theorem mk_seq [T2Space X] (D : Set X) : #(seqClosure D) ≤ #D ^ ℵ₀ := by
  have h (x : seqClosure D) : ∃ f : ℕ → D, Tendsto (fun n ↦ (f n).val) atTop (𝓝 x.val) := by
    obtain ⟨s, hs, ht⟩ := x.property
    exact ⟨fun n ↦ ⟨s n, hs n⟩, ht⟩
  choose f hf using h
  have hi : Function.Injective f := by
    intro x y he
    have hx := hf x
    rw [he] at hx
    exact Subtype.ext (tendsto_nhds_unique hx (hf y))
  simpa only [← power_def, mk_nat] using mk_le_of_injective hi

theorem of_club [T2Space X] (hr : 𝔠 < Order.cof L) (hc : IsClub C)
    (h : ∀ a ∈ C, GoodCut r a) (hs : ∀ a, Splittable (r ⁻¹' Iio a)) :
    Splittable (univ : Set X) := by
  let P (i : C) := r ⁻¹' Iio i.val
  refine of_layers P ?_ (fun i ↦ (h _ i.property).capture) (capture_before hc h)
    (fun i ↦ hs _)
  intro U _ hu
  refine ⟨U, Subset.rfl, hu, fun D _ hd ↦ ?_⟩
  have hm : #D ≤ 𝔠 := (le_aleph0_iff_set_countable.mpr hd).trans aleph0_le_continuum
  have hn := (mk_seq D).trans ((power_le_power_right hm).trans_eq continuum_power_aleph0)
  obtain ⟨i, hi⟩ := above (hn.trans_lt hr) (fun x : seqClosure D ↦ r x.val)
  obtain ⟨j, hj, hij⟩ := hc.isCofinal i
  exact ⟨_, mem_range_self (⟨j, hj⟩ : C), fun x hx ↦ (hi ⟨x, hx⟩).trans_le hij⟩

end TopologyByExample.CantorColouring
