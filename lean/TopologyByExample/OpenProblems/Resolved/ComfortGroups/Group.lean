/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ComfortGroups.Thin
import Mathlib.Topology.Algebra.Group.Basic

/-!
# A compactness test group for a selective ultrafilter

The linear tests form a subgroup because the prescribed set of change
points can be thinned twice. The group is compact along a selective
ultrafilter by diagonalization. Compactness along a second ultrafilter
forces agreement on the binary tests after a further thinning.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.ComfortGroups

open Set Filter Topology

open Opit1GeneralContinuaAlgCp UltrafilterProperties

/-- The Boolean group of linear tests. -/
def tests (p : BetaNatRemainder) : AddSubgroup Point where
  carrier := {x | Good p x}
  zero_mem' := by
    refine ⟨⟨rfl, by simp, by simp⟩, fun C hc ↦ ⟨C, Subset.rfl, hc, ?_⟩⟩
    exact fun _ _ _ ↦ rfl
  add_mem' := by
    intro x y hx hy
    change Good p x at hx
    change Good p y at hy
    refine ⟨⟨?_, fun f g ↦ ?_, fun b f ↦ ?_⟩, ?_⟩
    · simp [hx.1.1, hy.1.1]
    · simp only [Pi.add_apply, hx.1.2.1, hy.1.2.1]
      abel
    · simp only [Pi.add_apply, hx.1.2.2, hy.1.2.2, mul_add]
    intro C hc
    obtain ⟨D, hd, hi, hv⟩ := hx.2 C hc
    obtain ⟨E, he, hj, hw⟩ := hy.2 D hi
    refine ⟨E, he.trans hd, hj, fun f hf h ↦ ?_⟩
    rw [Pi.add_apply, vanishes_mono hv he f hf h, hw f hf h, add_zero]
  neg_mem' := by
    intro x hx
    change Good p x at hx
    refine ⟨⟨?_, fun f g ↦ ?_, fun b f ↦ ?_⟩, ?_⟩
    · simp [hx.1.1]
    · simp only [Pi.neg_apply, hx.1.2.1, neg_add]
    · simp only [Pi.neg_apply, hx.1.2.2, mul_neg]
    intro C hc
    obtain ⟨D, hd, hi, hv⟩ := hx.2 C hc
    refine ⟨D, hd, hi, fun f hf h ↦ ?_⟩
    rw [Pi.neg_apply, hv f hf h, neg_zero]

variable {p q : BetaNatRemainder}

/-- The test group is compact along the original selective ultrafilter. -/
theorem tests_compact (hp : IsSelective p.val) : IsPCompact p (tests p) := by
  intro x
  choose y hy using fun f ↦ exists_constant_member (U := p.val) (fun n ↦ (x n).val f)
  have hg := good_limit hp (x := fun n ↦ (x n).val) (fun n ↦ (x n).property) (y := y) hy
  exact ⟨⟨y, hg⟩, tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun f ↦
    tendsto_nhds_of_eventually_eq (hy f))⟩

/-- A lower ultrafilter agrees on the vanishing of partial sums on some thinning. -/
theorem agree (hp : IsSelective p.val) (hle : ComfortGroupLe q p)
    (C : Set ℕ) (hc : C.Infinite) :
    ∃ D ⊆ C, D.Infinite ∧ ∀ f, On D f → (∀ᶠ n in (p.val : Filter ℕ), read n f = 0) →
      ∀ᶠ n in (q.val : Filter ℕ), read n f = 0 := by
  have hq : IsPCompact q (tests p) :=
    hle (Multiplicative (tests p)) inferInstance inferInstance (tests_compact hp)
  obtain ⟨x, hx⟩ := hq (fun n ↦ ⟨read n, read_good p n⟩)
  obtain ⟨D, hd, hi, hv⟩ := (show Good p x.val from x.property).2 C hc
  refine ⟨D, hd, hi, fun f hf h ↦ ?_⟩
  have ht : Tendsto (fun n ↦ read n f) (q.val : Filter ℕ) (𝓝 (x.val f)) :=
    tendsto_pi_nhds.mp (tendsto_subtype_rng.mp hx) f
  rw [hv f hf h, nhds_discrete] at ht
  exact ht.eventually (show ∀ᶠ y in pure (0 : Bit), y = 0 from eventually_pure.mpr rfl)

end TopologyByExample.OpenProblems.Resolved.ComfortGroups
