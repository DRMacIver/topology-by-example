/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofBranches.Reserve

/-!
# Labels for a Lindelöf square

The graph square meets the closure of every nonthin set of compatible pairs. Indeed, the
condition of compatibility is a countable union of closed conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.LindelofBranches

open TopologicalSpace

/-- A partial graph of ordinary labels with continuum many special branches outside it. -/
structure Palette where
  /-- Ordinary labels. -/
  base : Set Label
  /-- Each ordinary branch has a unique profile. -/
  graph : InjOn Prod.fst base
  /-- Special branches. -/
  special : Bits → Bits
  /-- Special branches are distinct. -/
  unique : Injective special
  /-- A special branch carries no ordinary label. -/
  apart : ∀ p ∈ base, ∀ x, p.1 ≠ special x
  /-- Every nonthin closed compatible relation meets the graph square. -/
  meets : ∀ s : Set Frame, IsClosed s → (∀ p ∈ s, Compatible p) →
    Disjoint s (base ×ˢ base) → Thin s

private theorem same_side {s : Entry} (h : Compatible s.pair) (b c : Bool)
    (he : (s.side b).1 = (s.side c).1) : s.side b = s.side c := by
  cases b <;> cases c
  · rfl
  · exact h he
  · exact (h he.symm).symm
  · rfl

/-- The choices along the initial ordinal give the required graph. -/
theorem exists_palette : Nonempty Palette := by
  obtain ⟨F, hF⟩ := schedule
  obtain ⟨s, hs, ha⟩ := reserve F
  obtain ⟨e⟩ := Cardinal.eq.mp (show #Bits = #Stage from mk_bits.trans (mk_ord_toType _).symm)
  let B := range (fun p : Stage × Bool => (s p.1).side p.2)
  have he {i j : Stage} {a b : Option Bool} (h : (s i).key a = (s j).key b) : i = j := by
    exact le_antisymm (le_of_not_gt fun h' => ha h' b a h.symm)
      (le_of_not_gt fun h' => ha h' a b h)
  refine ⟨⟨B, ?_, fun b => (s (e b)).spare, ?_, ?_, ?_⟩⟩
  · rintro _ ⟨⟨i, b⟩, rfl⟩ _ ⟨⟨j, c⟩, rfl⟩ h
    have h' := he (i := i) (j := j) (a := some b) (b := some c) h
    subst j
    exact same_side (hs i).1 b c h
  · intro x y h
    exact e.injective (he (a := none) (b := none) h)
  · rintro _ ⟨⟨i, b⟩, rfl⟩ x h
    have h' := he (i := i) (j := e x) (a := some b) (b := none) h
    subst i
    exact (hs _).2.1 b h
  · intro S hS hc hd
    by_contra ht
    obtain ⟨i, hi⟩ := hF ⟨S, hS⟩
    have hp : (s i).pair ∈ S := by
      have h := (hs i).2.2
      rw [hi] at h
      exact h ht hc
    exact disjoint_left.mp hd hp ⟨⟨(i, false), rfl⟩, ⟨(i, true), rfl⟩⟩

private def part : Option ℕ → Set Frame
  | none => {p | p.1 = p.2}
  | some n => {p | p.1.1 n ≠ p.2.1 n}

private theorem part_closed (i : Option ℕ) : IsClosed (part i) := by
  cases i with
  | none => exact isClosed_eq continuous_fst continuous_snd
  | some n =>
    have h : IsClosed {p : Bool × Bool | p.1 ≠ p.2} := isClosed_discrete _
    have hc : Continuous (fun p : Frame => (p.1.1 n, p.2.1 n)) := by fun_prop
    exact h.preimage hc

private theorem part_valid (i : Option ℕ) (p : Frame) (hp : p ∈ part i) : Compatible p := by
  cases i with
  | none => exact fun _ => hp
  | some n => exact fun e => (hp (congrFun e n)).elim

/-- Any compatible subset of a closed set missing the ordinary square is thin. -/
theorem Palette.thin (P : Palette) (S : Set Frame) (hS : IsClosed S)
    (hd : Disjoint S (P.base ×ˢ P.base)) : Thin {p ∈ S | Compatible p} := by
  have h := thin_union univ countable_univ (fun i => S ∩ part i) fun i _ =>
    P.meets _ (hS.inter (part_closed i)) (fun p hp => part_valid _ _ hp.2)
      (hd.mono_left inter_subset_left)
  refine h.mono fun p hp => ?_
  by_cases e : p.1.1 = p.2.1
  · exact mem_iUnion₂.mpr ⟨none, trivial, hp.1, hp.2 e⟩
  · obtain ⟨i, hi⟩ := Function.ne_iff.mp e
    exact mem_iUnion₂.mpr ⟨some i, trivial, hp.1, hi⟩

end TopologyByExample.OpenProblems.Resolved.LindelofBranches
