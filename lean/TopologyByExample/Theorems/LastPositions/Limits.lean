/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LastPositions.Basic

/-!
# Limits of labelled patches

At a countable stage, compactness allows imposing one further requirement
at each step while eventually respecting every old test. This produces both
points hitting prescribed labels and uniform patches for open families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LastPositions

variable {G : Set Test} {A : Set C} {s : Finset ℕ}

private theorem branch (hc : G.Countable) (hv : Valid G) (hA : Patch G A)
    (hs : (core A s).Nonempty) (R : Finset ℕ → Prop) (hr : R s) (W : ℕ → Set C)
    (step : ∀ n B t, B ⊆ A → Patch G B → (core B t).Nonempty → R t →
      ∃ E u, E ⊆ A ∧ Patch G E ∧ (core E u).Nonempty ∧ R u ∧
        zone E u ⊆ zone B t ∩ W n) :
    ∃ x, Eligible G x ∧ ∀ n, x ∈ W n := by
  classical
  let I := {p : Set C × Finset ℕ // p.1 ⊆ A ∧ Patch G p.1 ∧
    (core p.1 p.2).Nonempty ∧ R p.2}
  let Z (i : I) := zone i.val.1 i.val.2
  let o := enumerateCountable hc (fun _ ↦ univ)
  have refine_old (i : I) (n : ℕ) : ∃ j : I, Z j ⊆ Z i ∧
      (o n ∈ G → ∀ x ∈ Z j, ∀ᶠ k in atTop, x ∈ o n k) := by
    by_cases hn : o n ∈ G
    · obtain ⟨x, hx, hxa, hxs⟩ := i.property.2.2.1
      obtain ⟨N, hN⟩ := eventually_atTop.mp ((hv _ hn).2 x hx)
      let j : I := ⟨(i.val.1 ∩ tail (o n) N, i.val.2),
        fun _ h ↦ i.property.1 h.1, i.property.2.1.cut hn N,
        ⟨x, hx, ⟨hxa, hN⟩, hxs⟩, i.property.2.2.2⟩
      exact ⟨j, fun _ h ↦ ⟨h.1.1, h.2⟩,
        fun _ _ h ↦ eventually_atTop.mpr ⟨N, h.1.2⟩⟩
    exact ⟨i, Subset.rfl, fun h ↦ (hn h).elim⟩
  have refine_both (n : ℕ) (i : I) : ∃ j : I, Z j ⊆ Z i ∩ W n ∧
      (o n ∈ G → ∀ x ∈ Z j, ∀ᶠ k in atTop, x ∈ o n k) := by
    obtain ⟨a, ha, ht⟩ := refine_old i n
    obtain ⟨E, u, he, hp, hc', hr', hz⟩ :=
      step n _ _ a.property.1 a.property.2.1 a.property.2.2.1 a.property.2.2.2
    exact ⟨⟨(E, u), he, hp, hc', hr'⟩, fun _ h ↦ ⟨ha (hz h).1, (hz h).2⟩,
      fun hn _ h ↦ ht hn _ (hz h).1⟩
  choose next hnext ht using refine_both
  let i : ℕ → I := Nat.rec ⟨(A, s), Subset.rfl, hA, hs, hr⟩ next
  have hcl (n) : IsClosed (Z (i n)) := closed_zone (i n).property.2.1 hv _
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ Z (i n)) (fun n _ h ↦ (hnext n (i n) h).1)
    (fun n ↦ (i n).property.2.2.1.mono inter_subset_right) (hcl 0).isCompact hcl
  refine ⟨x, ?_, fun n ↦ (hnext n (i n) (mem_iInter.mp hx (n + 1))).2⟩
  intro v hv'
  obtain ⟨n, rfl⟩ := subset_range_enumerate hc (fun _ ↦ univ) hv'
  exact ht n (i n) hv' x (mem_iInter.mp hx (n + 1))

/-- Some eligible point hits any prescribed diagonal of labels infinitely often. -/
public theorem exists_hits_diagonal (hc : G.Countable) (hv : Valid G) (hr : Rich G)
    (k : ℕ → ℕ) : ∃ x, Eligible G x ∧ ∀ n, ∃ j ≥ n, x ∈ label (Nat.pair j (k j)) := by
  have hn : (core univ ∅).Nonempty := by
    refine ⟨fun _ ↦ false, ?_, mem_univ _, by simp⟩
    change (ScaleSets.support (fun _ ↦ false)).Finite
    simp [ScaleSets.support]
  refine branch hc hv (.clopen isClopen_univ) hn (fun _ ↦ True) trivial
    (fun n ↦ {x | ∃ j ≥ n, x ∈ label (Nat.pair j (k j))}) ?_
  intro n B t _ hb ht _
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hr B hb t ht)
  have hf : ∀ᶠ j in atTop, ∀ i ∈ t, row i < j :=
    t.eventually_all.mpr fun i _ ↦ eventually_gt_atTop _
  obtain ⟨j, hj, hjn, hjN⟩ :=
    (hf.and ((eventually_ge_atTop n).and (eventually_ge_atTop N))).exists
  have hfree : Fresh t (Nat.pair j (k j)) := by
    intro i hi
    simpa only [row, Nat.unpair_pair] using (hj i hi).ne
  obtain ⟨x, ⟨hx, hxb, hxt⟩, hxj⟩ := hN _ (hjN.trans (Nat.left_le_pair _ _)) hfree
  refine ⟨B, insert (Nat.pair j (k j)) t, subset_univ _, hb,
    ⟨x, hx, hxb, ?_⟩, trivial, ?_⟩
  · intro i hi
    rcases Finset.mem_insert.mp hi with rfl | h
    · exact hxj
    exact hxt i h
  intro y hy
  have hyj := hy.2 _ (Finset.mem_insert_self _ _)
  have hyt := fun i (hi : i ∈ t) ↦ hy.2 i (Finset.mem_insert_of_mem hi)
  exact ⟨⟨hy.1, hyt⟩, j, hjn, hyj⟩

/-- On a suitable refinement of a labelled patch all sufficiently late
terms of a closed test contain the entire trace on the core. -/
public theorem uniform_patch (hc : G.Countable) (hv : Valid G) (hA : Patch G A)
    (hs : (core A s).Nonempty) {o : Test} (ho : ∀ n, IsClosed (o n))
    (ht : ∀ x, Eligible G x → ∀ᶠ n in atTop, x ∈ o n) :
    ∃ B, B ⊆ A ∧ Patch G B ∧ (core B s).Nonempty ∧ ∀ᶠ n in atTop, core B s ⊆ o n := by
  by_contra h
  have bad : ∃ x, Eligible G x ∧ ∀ n, ∃ j ≥ n, x ∉ o j := by
    refine branch hc hv hA hs (fun t ↦ t = s) rfl
      (fun n ↦ {x | ∃ j ≥ n, x ∉ o j}) ?_
    intro n B t hba hb ht he
    change t = s at he
    subst t
    obtain ⟨j, hj, x, ⟨hx, hxb, hxs⟩, hxo⟩ :
        ∃ j ≥ n, ∃ x ∈ core B s, x ∉ o j := by
      by_contra! hh
      exact h ⟨B, hba, hb, ht, eventually_atTop.mpr ⟨n, fun j hj _ hx ↦ hh j hj _ hx⟩⟩
    obtain ⟨U, hu, hxu, hsub⟩ := exists_isClopen_mem_of_isOpen (ho j).isOpen_compl hxo
    exact ⟨B ∩ U, s, inter_subset_left.trans hba, hb.restrict hu,
      ⟨x, hx, ⟨hxb, hxu⟩, hxs⟩, rfl,
      fun _ hy ↦ ⟨⟨hy.1.1, hy.2⟩, j, hj, hsub hy.1.2⟩⟩
  obtain ⟨x, hx, hh⟩ := bad
  obtain ⟨N, hN⟩ := eventually_atTop.mp (ht x hx)
  obtain ⟨j, hj, hn⟩ := hh N
  exact hn (hN j hj)

end TopologyByExample.LastPositions
