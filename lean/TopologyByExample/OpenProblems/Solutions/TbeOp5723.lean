/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS

/-!
# TBE-OP-5723: the right order topology on the rational unit interval is its Scott topology

We prove `FrontierMined.PartialMatchRightOrderRationalUnitIntervalHasScott`. The specialisation
order of the right order topology is the usual order. An open set `U` containing the supremum `s`
of a directed set `D` contains a basic open set, the complement of the lower closure of a finite
set `t`; if `D` missed `U`, every element of `D` would lie below the largest element of `t`, and so
would `s`. Conversely, a Scott-open set `U` is an upper set, and for `x` in `U` other than `0`, the
points below `x` form a directed set with supremum `x` (the rationals are dense), so some `d < x`
lies in `U`, and the open set of points above `d` contains `x` and lies in `U`. A short argument;
not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5723

open Set Filter Topology
open TopologyByExample TopologyByExample.OpenProblems

/-- The right order topology on the rational unit interval. -/
private abbrev X := Topology.WithUpper (Icc (0 : ℚ) 1)

/-- The specialisation preorder is the order. -/
private theorem specLE_iff {x y : X} : SpecLE x y ↔ x ≤ y := by
  unfold SpecLE
  rw [Topology.IsUpper.closure_singleton]
  rfl

/-- The order is dense. -/
private theorem exists_mid {u x : X} (h : u < x) : ∃ d : X, u < d ∧ d < x := by
  obtain ⟨d, hud, hdx⟩ := exists_between (show (u.val : ℚ) < x.val from h)
  exact ⟨⟨d, u.property.1.trans hud.le, hdx.le.trans x.property.2⟩, hud, hdx⟩

/-- TBE-OP-5723: the right order topology on the rational unit interval is its Scott topology. -/
theorem proved : FrontierMined.PartialMatchRightOrderRationalUnitIntervalHasScott := by
  refine ⟨fun U ↦ ⟨fun hU ↦ ⟨hU.isSaturated, fun D hDne _ s hs hsU ↦ ?_⟩, fun ⟨hsat, hdir⟩ ↦ ?_⟩⟩
  · obtain ⟨B, ⟨t, ht, rfl⟩, hsB, hBU⟩ :=
      Topology.IsUpper.isTopologicalBasis.exists_subset_of_mem_open hsU hU
    by_contra hDU
    rw [not_nonempty_iff_eq_empty] at hDU
    have hDt : ∀ d ∈ D, ∃ a ∈ t, d ≤ a := fun d hd ↦ by
      by_contra h
      have : d ∈ (lowerClosure t : Set X)ᶜ := fun ⟨a, ha, hda⟩ ↦ h ⟨a, ha, hda⟩
      exact (hDU ▸ (⟨hd, hBU this⟩ : d ∈ D ∩ U) : d ∈ (∅ : Set X))
    obtain ⟨d₀, hd₀⟩ := hDne
    obtain ⟨a₀, ha₀, -⟩ := hDt d₀ hd₀
    obtain ⟨m, hm, hmax⟩ := exists_max_image t id ht ⟨a₀, ha₀⟩
    have hsm : SpecLE s m := hs.2 m fun d hd ↦ by
      obtain ⟨a, ha, hda⟩ := hDt d hd
      exact specLE_iff.2 (hda.trans (hmax a ha))
    exact hsB ⟨m, hm, specLE_iff.1 hsm⟩
  · have hup : IsUpperSet U := fun a b hab ha ↦
      isSaturated_iff_forall_specLE.1 hsat a ha b (specLE_iff.2 hab)
    refine isOpen_iff_forall_mem_open.2 fun x hx ↦ ?_
    by_cases hx0 : (x.val : ℚ) = 0
    · refine ⟨univ, fun y _ ↦ hup (show (x.val : ℚ) ≤ y.val by rw [hx0]; exact y.property.1) hx,
        isOpen_univ, mem_univ x⟩
    have hpos : (0 : ℚ) < x.val := lt_of_le_of_ne x.property.1 (Ne.symm hx0)
    let bot : X := Topology.WithUpper.toUpper ⟨0, le_rfl, by norm_num⟩
    have hlub : IsSpecLUB (Iio x) x := by
      refine ⟨fun d hd ↦ specLE_iff.2 (le_of_lt hd), fun u hu ↦ specLE_iff.2 ?_⟩
      by_contra hux
      push Not at hux
      obtain ⟨d, hud, hdx⟩ := exists_mid hux
      exact (not_le.2 hud) (specLE_iff.1 (hu d hdx))
    have hdirD : DirectedOn SpecLE (Iio x) := by
      intro a ha b hb
      rcases le_total a b with hab | hba
      · exact ⟨b, hb, specLE_iff.2 hab, specLE_iff.2 le_rfl⟩
      · exact ⟨a, ha, specLE_iff.2 le_rfl, specLE_iff.2 hba⟩
    obtain ⟨d, hdx, hdU⟩ := hdir (Iio x) ⟨bot, show (0 : ℚ) < x.val from hpos⟩ hdirD x hlub hx
    exact ⟨(Iic d)ᶜ, fun y hy ↦ hup (le_of_lt (not_le.1 hy)) hdU, isClosed_Iic.isOpen_compl,
      fun h ↦ (not_le.2 (show d < x from hdx)) h⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5723
