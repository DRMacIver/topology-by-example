/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiScott
public import TopologyByExample.Theorems.QuasiForward
public import TopologyByExample.Theorems.RightOrderTopologies

/-!
# Convergent play in the upper topology on the countable ordinals

A sequence of countable ordinals has a countable supremum, yielding
the chain criterion. The whole space has no upper bound. A compatible
quasi-metric would have to keep unboundedly many successor steps a
fixed positive distance apart in reverse, which is impossible at the
supremum of any increasing sequence of such steps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample.RightOrderTopologies

local notation "R" => WithUpper OmegaOne

private theorem spec {x y : R} : SpecLE x y ↔ x ≤ y :=
  specLE_iff_specializes.trans IsUpper.specializes_iff

/-- In the upper topology on ω₁ each basic ray has a least element. -/
theorem bSpace_omegaOne : BSpace R where
  exists_open_saturation U ho x hx := by
    rcases IsUpper.exists_Ioi_subset_of_mem_nhds (ho.mem_nhds hx) with
      ⟨a, ha, hs⟩ | rfl
    · let b : R := WithUpper.toUpper (Order.succ (WithUpper.ofUpper a))
      have he : saturation {b} = Ioi a := by
        rw [saturation_singleton_eq]
        ext y
        exact spec.trans (Order.succ_le_iff (a := WithUpper.ofUpper a)
          (b := WithUpper.ofUpper y))
      refine ⟨b, hs (Order.lt_succ (WithUpper.ofUpper a)), ?_, ?_⟩
      · rw [he]
        exact isOpen_Ioi
      · rw [he]
        exact ha
    · let b : R := WithUpper.toUpper (⊥ : OmegaOne)
      have he : saturation {b} = univ := by
        rw [saturation_singleton_eq]
        exact eq_univ_of_forall fun y ↦ spec.mpr (bot_le (a := WithUpper.ofUpper y))
      exact ⟨b, mem_univ _, he.symm ▸ isOpen_univ, he.symm ▸ mem_univ _⟩

/-- Countable suprema of countable ordinals give a convergent strategy. -/
theorem convergentlyStronglyChoquet_omegaOne : ConvergentlyStronglyChoquetSpace R := by
  have := bSpace_omegaOne
  have := cSpace_of_bSpace (X := R)
  refine .of_chains fun u _ ↦ ?_
  let a (n : ℕ) := WithUpper.ofUpper (u n)
  have hb := OmegaOne.bddAbove_of_countable (countable_range a)
  let x := WithUpper.toUpper (⨆ n, a n)
  refine ⟨x, mem_closure_iff.mpr ?_, fun n ↦ spec.mpr (le_ciSup hb n)⟩
  intro U ho hu
  rcases IsUpper.exists_Ioi_subset_of_mem_nhds (ho.mem_nhds hu) with
    ⟨b, hb', hs⟩ | rfl
  · obtain ⟨n, hn⟩ := (lt_ciSup_iff hb).mp
      (show WithUpper.ofUpper b < ⨆ n, a n from hb')
    exact ⟨u n, hs hn, mem_range_self n⟩
  · exact ⟨u 0, mem_univ _, mem_range_self _⟩

/-- A nonempty chain without a top fails directed completeness. -/
theorem not_dSpace_of_noMaxOrder {X : Type*} [LinearOrder X] [Nonempty X] [NoMaxOrder X] :
    ¬DSpace (WithUpper X) := by
  have : NoMaxOrder (WithUpper X) := ‹NoMaxOrder X›
  have : Nonempty (WithUpper X) := ‹Nonempty X›
  have sp {x y : WithUpper X} : SpecLE x y ↔ x ≤ y :=
    specLE_iff_specializes.trans IsUpper.specializes_iff
  intro h
  have hd : DirectedOn SpecLE (univ : Set (WithUpper X)) := fun x _ y _ ↦
    ⟨max x y, mem_univ _, sp.mpr (le_max_left _ _), sp.mpr (le_max_right _ _)⟩
  obtain ⟨z, hz, _⟩ := h.exists_lub_and_mem_closure _ univ_nonempty hd
  obtain ⟨y, hy⟩ := exists_gt z
  exact hy.not_ge (sp.mp (hz.1 y (mem_univ _)))

private theorem unbounded_steps (q : CompatibleQuasiMetric R) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ a : OmegaOne, ∃ b > a,
      ε ≤ q.d (WithUpper.toUpper (Order.succ b)) (WithUpper.toUpper b) := by
  let d (b : OmegaOne) := q.d (WithUpper.toUpper (Order.succ b)) (WithUpper.toUpper b)
  have hp (b) : 0 < d b := by
    refine lt_of_le_of_ne (q.nonneg _ _) fun h ↦ ?_
    exact (Order.lt_succ b).not_ge ((IsUpper.specializes_iff (α := R)).mp
      ((q.zero_iff _ _).mp h.symm))
  let F (n : ℕ) := {b | 1 / (n + 1 : ℝ) ≤ d b}
  have h : ∃ n, ¬BddAbove (F n) := by
    by_contra! hn
    have hc (n) : (F n).Countable := by
      obtain ⟨a, ha⟩ := hn n
      exact (OmegaOne.countable_Iic a).mono fun _ hb ↦ ha hb
    apply not_countable_univ (α := OmegaOne)
    refine (countable_iUnion hc).mono fun b _ ↦ ?_
    obtain ⟨n, hlt⟩ := exists_nat_one_div_lt (hp b)
    exact mem_iUnion.mpr ⟨n, hlt.le⟩
  obtain ⟨n, hn⟩ := h
  refine ⟨1 / (n + 1 : ℝ), by positivity, fun a ↦ ?_⟩
  obtain ⟨b, hb, hab⟩ := not_bddAbove_iff.mp hn a
  exact ⟨b, hab, hb⟩

/-- Reverse successor distances must shrink along each increasing sequence,
contradicting the existence of unboundedly many uniformly large steps. -/
theorem not_quasiMetrizable_omegaOne : ¬QuasiMetrizableSpace R := by
  rintro ⟨q⟩
  obtain ⟨ε, he, hf⟩ := unbounded_steps q
  choose f hlt hd using hf
  let u : ℕ → OmegaOne := Nat.rec ⊥ fun _ a ↦ f a
  have hb := OmegaOne.bddAbove_of_countable (countable_range u)
  let y := WithUpper.toUpper (⨆ n, u n)
  have h : ∃ n, q.d y (WithUpper.toUpper (u (n + 1))) < ε := by
    rcases IsUpper.exists_Ioi_subset_of_mem_nhds ((q.basis y).mem_of_mem he) with
      ⟨b, hb', hs⟩ | hu
    · obtain ⟨n, hn⟩ := (lt_ciSup_iff hb).mp
        (show WithUpper.ofUpper b < ⨆ n, u n from hb')
      exact ⟨n, hs (hn.trans (hlt _))⟩
    · exact ⟨0, (Set.eq_univ_iff_forall.mp hu) _⟩
  obtain ⟨n, hn⟩ := h
  let z := WithUpper.toUpper (Order.succ (u (n + 1)))
  have hzy : q.d z y = 0 := by
    rw [q.zero_iff, IsUpper.specializes_iff]
    exact (Order.succ_le_of_lt (hlt _)).trans (le_ciSup hb (n + 2))
  have ht := q.triangle z y (WithUpper.toUpper (u (n + 1)))
  rw [hzy, zero_add] at ht
  exact (hd (u n)).not_gt (ht.trans_lt hn)

end TopologyByExample.RightOrderTopologies
