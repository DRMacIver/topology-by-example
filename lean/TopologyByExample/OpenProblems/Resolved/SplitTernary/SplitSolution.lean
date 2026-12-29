/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitTernary.Separate

/-!
# Obstructing weak orders by dense cycles

Any proposed weak order would partition the underlying branches into countably many sets,
according to a neighbourhood length and the order of the two copies. On each such set
the comparisons of minus copies must respect the ternary tournament locally, possibly
reversed. Baire category gives a directed triangle violating transitivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SplitTernary

open TopologicalSpace

open RecentProgress3Part2

/-- Changing just the n-th digit gives a sequence approaching the original branch. -/
theorem change_digit (x : Branch) (b : Fin 3) :
    Tendsto (fun n => update x n b) atTop (𝓝 x) := by
  refine tendsto_pi_nhds.mpr fun i => tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop i] with n hn using (update_of_ne hn.ne b x).symm

/-- A set dense in a nonempty open set realizes arbitrarily small directed triangles. -/
theorem triangle {S : Set Branch} (h : (interior (closure S)).Nonempty) (k : ℕ) :
    ∃ f : Fin 3 → Branch, (∀ b, f b ∈ S) ∧ ∀ a b, Beats a b →
      Same (f a) (f b) k ∧ Ahead (f a) (f b) := by
  obtain ⟨x, hx⟩ := h
  have he : ∀ᶠ n in atTop, ∀ b : Fin 3, update x n b ∈ closure S :=
    eventually_all.mpr fun b => (change_digit x b).eventually
      (mem_interior_iff_mem_nhds.mp hx)
  obtain ⟨n, hn, hk⟩ := (he.and (eventually_ge_atTop k)).exists
  have ha (b : Fin 3) : ∃ y ∈ S, Same x y n ∧ y n = b := by
    obtain ⟨y, hy, hs⟩ := mem_closure_iff.mp (hn b) _
      (cylinder_open (update x n b) (n + 1)) (fun _ _ => rfl)
    refine ⟨y, hs, fun i hi => ?_, ?_⟩
    · exact (update_of_ne hi.ne b x).symm.trans (hy i (hi.trans n.lt_succ_self))
    · exact (hy n n.lt_succ_self).symm.trans (update_self _ _ _)
  choose f hf hs hb using ha
  refine ⟨f, hf, fun a b hab => ?_⟩
  have h := (hs a).symm.trans (hs b)
  exact ⟨h.mono hk, n, h, by rw [hb, hb]; exact hab⟩

/-- The split space admits no linear order with open rays. -/
theorem no_order : ¬IsWeaklyOrderable Point := by
  rintro ⟨o, ho⟩
  let := o
  let lo (x : Branch) : Point := ⟨x, false⟩
  let hi (x : Branch) : Point := ⟨x, true⟩
  let A (c : ℕ × Bool) := {x : Branch | ∀ y, Same x y c.1 → Ahead x y →
    if c.2 then lo x < lo y else lo y < lo x}
  have hcov : ⋃ c, closure (A c) = univ := by
    refine eq_univ_of_forall fun x => ?_
    have hne : lo x ≠ hi x := by simp [lo, hi]
    rcases lt_or_gt_of_ne hne with h | h
    · obtain ⟨n, hn⟩ := (ho (lo x)).2 (hi x) h
      exact mem_iUnion.mpr ⟨(n, true), subset_closure
        (fun y he hxy => hn (lo y) he (Or.inr (Or.inr ⟨rfl, hxy⟩)))⟩
    · obtain ⟨n, hn⟩ := (ho (lo x)).1 (hi x) h
      exact mem_iUnion.mpr ⟨(n, false), subset_closure
        (fun y he hxy => hn (lo y) he (Or.inr (Or.inr ⟨rfl, hxy⟩)))⟩
  obtain ⟨⟨n, b⟩, h⟩ := nonempty_interior_of_iUnion_of_closed (fun _ => isClosed_closure) hcov
  obtain ⟨f, hf, htri⟩ := triangle h n
  have hc (i j : Fin 3) (hij : Beats i j) :
      if b then lo (f i) < lo (f j) else lo (f j) < lo (f i) :=
    hf i _ (htri i j hij).1 (htri i j hij).2
  have h01 := hc 0 1 (Or.inl ⟨rfl, rfl⟩)
  have h12 := hc 1 2 (Or.inr (Or.inl ⟨rfl, rfl⟩))
  have h20 := hc 2 0 (Or.inr (Or.inr ⟨rfl, rfl⟩))
  cases b
  · exact lt_asymm (lt_trans h12 h01) h20
  · exact lt_asymm (lt_trans h01 h12) h20

/-- A compact Hausdorff space with a separately continuous weak selection need not
admit a weak order. -/
theorem op2615 : ¬ ArticoCompactSeparatelyContWeakSelectionWeaklyOrderable :=
  fun h => no_order (h Point inferInstance inferInstance selection)

/-- The same counterexample also settles the countably compact variant. -/
theorem op3744 : ¬ ArticoCountablyCompactSeparatelyContWeakSelectionWeaklyOrderable :=
  fun h => no_order (h Point inferInstance inferInstance selection)

end TopologyByExample.OpenProblems.Resolved.SplitTernary
