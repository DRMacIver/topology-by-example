/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofBranches.Collectionwise
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# A separable space with a Lindelöf square and a continuous weak selection

Every possible linear order of the words has one special branch where its comparisons
alternate along two sequences with different limits. Thus no order on the space can have
open rays. The same example answers both questions about orderability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.LindelofBranches

open TopologicalSpace

open Solutions.TbeOp0906 RecentProgress3Part2

private theorem stable {X : Type} [TopologicalSpace X] [LinearOrder X]
    (ho : ∀ a : X, IsOpen {y : X | y < a} ∧ IsOpen {y : X | a < y})
    {x y : X} {u v : ℕ → X} (h : x < y) (hu : Tendsto u atTop (𝓝 x))
    (hv : Tendsto v atTop (𝓝 y)) : ∀ᶠ n in atTop, u n < v n := by
  by_cases ha : ∃ a, x < a ∧ a < y
  · obtain ⟨a, hx, hy⟩ := ha
    filter_upwards [hu.eventually ((ho a).1.mem_nhds hx),
      hv.eventually ((ho a).2.mem_nhds hy)] with n hn hm using lt_trans hn hm
  · filter_upwards [hu.eventually ((ho y).1.mem_nhds h),
      hv.eventually ((ho x).2.mem_nhds h)] with n hn hm
    exact lt_of_le_of_lt (le_of_not_gt fun h' => ha ⟨_, h', hn⟩) hm

/-- The two endpoints on the branch assigned to the induced order of words obstruct
compatibility of that order with convergence. -/
theorem Canopy.no_order (P : Palette) : ¬IsWeaklyOrderable (Canopy P) := by
  rintro ⟨o, ho⟩
  let := o
  let W (n : ℕ) : Canopy P := word (code.symm n)
  have hi : Injective W := fun _ _ h => code.symm.injective (word.inj h)
  let r : Orders :=
    ⟨fun m n => W m < W n,
      fun _ => lt_irrefl _, fun _ _ _ => lt_trans, fun _ _ h => lt_or_gt_of_ne (hi.ne h)⟩
  let f (b : Bool) (n : ℕ) : Canopy P :=
    W (node (P.address r) ((P.track r).pos b n))
  have ht (b : Bool) : Tendsto (f b) atTop (𝓝 (tip r b)) := by
    simpa [f, W, node, path] using tip_limit (P := P) r b
  have hn : (tip r false : Canopy P) ≠ tip r true := by simp
  rcases lt_or_gt_of_ne hn with h | h
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (stable ho h (ht false) (ht true))
    have odd : ¬Even (2 * N + 1) := Nat.not_even_iff_odd.mpr (odd_two_mul_add_one N)
    exact (hN (2 * N + 1) (by omega)).not_gt ((P.track r).odd _ odd)
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (stable ho h (ht true) (ht false))
    exact (hN (2 * N) (by omega)).not_gt ((P.track r).even _ (even_two_mul N))

/-- A Lindelöf square and continuous weak selection need not give a weak order. -/
theorem op3436 : ¬ GutevWeakSelectionLindelofSquareWeaklyOrderable := by
  intro h
  obtain ⟨P⟩ := exists_palette
  exact Canopy.no_order P (h (Canopy P) inferInstance (Canopy.selection P) (Canopy.square P))

/-- A separable collectionwise Hausdorff space with a continuous weak selection need
not admit a weak order. -/
theorem op3748 : ¬ GutevSeparableCwhWeakSelectionWeaklyOrderable := by
  intro h
  obtain ⟨P⟩ := exists_palette
  exact Canopy.no_order P
    (h (Canopy P) inferInstance inferInstance (Canopy.cwh P) (Canopy.selection P))

end TopologyByExample.OpenProblems.Resolved.LindelofBranches
