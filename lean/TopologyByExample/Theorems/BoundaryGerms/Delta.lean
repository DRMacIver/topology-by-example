/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Large
public import TopologyByExample.Theorems.DeltaSetSpaceRank
import TopologyByExample.Theorems.SparseTwin022
import TopologyByExample.Operators.PairedSpace

/-!
# A Δ-space obstruction from large separable closed subsets

If each uncountable closed set contains a separable closed
set of size continuum, we can colour those sets simultaneously
with all natural numbers. No map with closed initial segments
can majorise this colouring.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Coordinates

open UltrafilterRows Cardinal

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

theorem no_delta [Uncountable X] (hx : #X ≤ 𝔠)
    (h : ∀ F : Set X, IsClosed F → ¬ F.Countable →
      ∃ s : ℕ → X, closure (range s) ⊆ F ∧ 𝔠 ≤ #(closure (range s))) :
    ¬ DeltaSetSpace X := by
  let S := {s : ℕ → X // 𝔠 ≤ #(closure (range s))}
  have hs : #S ≤ 𝔠 := by
    refine (mk_le_of_injective (f := fun s : S ↦ s.val) Subtype.val_injective).trans ?_
    rw [mk_arrow, lift_uzero, mk_nat, lift_aleph0]
    exact (power_le_power_right hx).trans_eq continuum_power_aleph0
  have ht : #(S × ℕ) ≤ 𝔠 := by
    rw [mk_prod, lift_uzero, mk_nat, lift_aleph0]
    exact mul_le_of_le aleph0_le_continuum hs aleph0_le_continuum
  obtain ⟨f, hi, hf⟩ := exists_injective_choice
    (fun t : S × ℕ ↦ closure (range t.1.val)) (fun t ↦ ht.trans t.1.property)
  let b : X → ℕ := extend f Prod.snd (fun _ ↦ 0)
  intro hd
  obtain ⟨g, hg, hc⟩ := DeltaSetSpace.iff_majorants.mp hd b
  have hm (n : ℕ) : {x | g x ≤ n}.Countable := by
    by_contra hn
    obtain ⟨s, hs, ht⟩ := h _ (hc n) hn
    let t : S × ℕ := (⟨s, ht⟩, n + 1)
    have he : b (f t) = n + 1 := hi.extend_apply _ _ _
    exact (Nat.not_succ_le_self n) (he.symm.le.trans ((hg _).trans (hs (hf t))))
  exact not_countable_univ ((countable_iUnion hm).mono fun x _ ↦
    mem_iUnion.mpr ⟨g x, le_refl (g x)⟩)

variable [PolishSpace Y] {e : X → Y}

theorem large_separable (h : CommonClosure e) (hi : Injective e) (he : Continuous e)
    (F : Set X) (hc : IsClosed F) (hn : ¬ F.Countable) :
    ∃ s : ℕ → X, closure (range s) ⊆ F ∧ 𝔠 ≤ #(closure (range s)) := by
  obtain ⟨A, ha, hcount, hs⟩ := CommonClosure.approximate hi F
  have hu : ¬ (closure (e '' A)).Countable := by
    intro ht
    exact hn ((ht.preimage hi).mono fun x hx ↦ hs (subset_closure (mem_image_of_mem _ hx)))
  have hA : A.Nonempty := ne_empty_iff_nonempty.mp fun h ↦ hu (by simp [h])
  obtain ⟨s, rfl⟩ := hcount.exists_eq_range hA
  refine ⟨s, closure_minimal ha hc, ?_⟩
  have hh := large h hi he (fun _ ↦ range s) (by rw [iInter_const]; exact hu)
  rwa [iInter_const] at hh

theorem not_delta [Uncountable X] (h : CommonClosure e) (hi : Injective e)
    (he : Continuous e) : ¬ DeltaSetSpace X := by
  have hY : #Y ≤ 𝔠 := cardinal_mk_le_continuum_of_secondCountable_t0
  have hl := (lift_mk_le_lift_mk_of_injective hi).trans (Cardinal.lift_le.mpr hY)
  have hX : Cardinal.lift.{v} #X ≤ Cardinal.lift.{v} (𝔠 : Cardinal.{u}) := by
    rw [lift_continuum] at hl ⊢
    exact hl
  exact no_delta (Cardinal.lift_le.mp hX) (large_separable h hi he)

end Coordinates

end TopologyByExample.BoundaryGerms
