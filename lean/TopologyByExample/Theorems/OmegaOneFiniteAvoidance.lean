/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne

/-!
# Avoiding finite sets along an unbounded subset of the countable ordinals

Given finite sets indexed by an unbounded set of countable ordinals, every finite
set sufficiently far out is disjoint from unboundedly many of them. The cutoff
can be chosen uniformly for countably many assignments. Applied to finite sublevel
sets of finite-to-one maps, this gives the marked-row argument for Dowker traces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.OmegaOne

/-- A finite set meeting every sufficiently late value of a finite-set assignment
on an unbounded set must contain a coordinate below a fixed bound. -/
theorem finite_avoidance {U : Set OmegaOne} (hu : ¬ BddAbove U)
    (L : OmegaOne → Set OmegaOne) (hl : ∀ a ∈ U, (L a).Finite) :
    ∃ b : OmegaOne, ∀ F : Set OmegaOne, F.Finite → F ⊆ Ioi b →
      ¬ BddAbove {a ∈ U | Disjoint F (L a)} := by
  classical
  by_contra! hn
  choose F hf hs hb using hn
  choose q hq using hb
  choose d hd using fun b ↦ ((hf b).insert b).bddAbove
  let r : ℕ → OmegaOne := Nat.rec ⊥ fun _ b ↦ d b
  obtain ⟨c, hc⟩ := bddAbove_of_countable (countable_range fun n ↦ q (r n))
  obtain ⟨a, ha, hca⟩ := not_bddAbove_iff.mp hu c
  have hit (n : ℕ) : ¬ Disjoint (F (r n)) (L a) := by
    intro he
    exact hca.not_ge ((hq (r n) ⟨ha, he⟩).trans (hc (mem_range_self n)))
  choose y hy hy' using fun n ↦ not_disjoint_iff.mp (hit n)
  have mono : StrictMono y := strictMono_nat_of_lt_succ fun n ↦
    lt_of_le_of_lt (hd (r n) (mem_insert_of_mem _ (hy n))) (hs _ (hy (n + 1)))
  exact (infinite_range_of_injective mono.injective)
    ((hl a ha).subset (range_subset_iff.mpr hy'))

/-- For finite-to-one rows, beyond one cutoff every finite family of coordinates
simultaneously avoids any bounded set of values on unboundedly many marked rows.
At each ordinal in the unbounded set only finitely many marks may be missing. -/
theorem eventually_avoids_finite_coordinates {U : Set OmegaOne} (hu : ¬ BddAbove U)
    {e : OmegaOne → OmegaOne → ℕ} (he : ∀ a n, {y | y < a ∧ e a y ≤ n}.Finite)
    (marked : OmegaOne → OmegaOne → Prop)
    (hm : ∀ a ∈ U, {r | r < a ∧ ¬ marked a r}.Finite) :
    ∃ b : OmegaOne, ∀ r > b, ∀ m : ℕ, ∀ F : Set OmegaOne, F.Finite → F ⊆ Ici r →
      ¬ BddAbove {a ∈ U | r < a ∧ marked a r ∧ ∀ y ∈ F, y < a → m < e a y} := by
  classical
  choose d hd using fun m : ℕ ↦ finite_avoidance hu
    (fun a ↦ {r | r < a ∧ ¬ marked a r} ∪ {y | y < a ∧ e a y ≤ m})
    (fun a ha ↦ (hm a ha).union (he a m))
  obtain ⟨b, hb⟩ := bddAbove_of_countable (countable_range d)
  refine ⟨b, fun r hr m F hf hs ↦ ?_⟩
  have hmr := (hb (mem_range_self m)).trans_lt hr
  have sub : insert r F ⊆ Ioi (d m) :=
    insert_subset hmr fun _ hy ↦ hmr.trans_le (hs hy)
  intro h
  obtain ⟨q, hq⟩ := h
  obtain ⟨a, ⟨ha, hdis⟩, hqa⟩ := not_bddAbove_iff.mp (hd m _ (hf.insert r) sub) (max q r)
  have hra := (le_max_right q r).trans_lt hqa
  have mark : marked a r := by
    by_contra hn
    exact disjoint_left.mp hdis (mem_insert _ _) (Or.inl ⟨hra, hn⟩)
  apply hqa.not_ge
  apply le_trans _ (le_max_left q r)
  exact hq ⟨ha, hra, mark, fun y hy hya ↦ lt_of_not_ge fun he' ↦
    disjoint_left.mp hdis (mem_insert_of_mem _ hy) (Or.inr ⟨hya, he'⟩)⟩

end TopologyByExample.OmegaOne
