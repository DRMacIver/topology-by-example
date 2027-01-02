/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.SeqPacket.Counterexample

/-!
# Where increasing choices fail

Countable lists of tests miss even comparisons inside a single principal
ideal. Moreover no directed set can meet all the dense height opens.

The rank avoidance argument is adapted from the conditional construction
in SequentialScott.Counterexample.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.SeqPacket

open PacketScott

variable {R : Type} [LinearOrder R] {G : Grid R}

/-- A copy at a new rank passes all the given tests. -/
theorem fresh {x : X G} {E : Board R} (hp : Strict G x.ht E) (hs : E ⊆ x.E)
    (U : ℕ → Set (X G)) (ho : ∀ n, IsOpen (U n)) (hx : ∀ n, x ∈ U n) :
    ∃ a : R, ∃ ha : Below E a, (∀ n, label hp ha ∈ U n) ∧ ¬x ≤ label hp ha := by
  classical
  choose s F hw he using fun n ↦ basis (ho n) (hx n)
  let D := fun n ↦ insert x.rk ((F n).image fun z ↦ z.2.1)
  have hD (n) : (D n).Nonempty := ⟨_, Finset.mem_insert_self _ _⟩
  obtain ⟨a, ha⟩ := G.later fun n ↦ (D n).max' (hD n)
  have hle (n) (b) (hb : b ∈ D n) : b < a := (Finset.le_max' _ _ hb).trans_lt (ha n)
  have hr : x.rk < a := hle 0 _ (Finset.mem_insert_self _ _)
  have hb : Below E a := fun _ _ h ↦ (x.bounds.2.2.2 _ _ (h.mono hs)).trans_lt hr
  refine ⟨a, hb, fun n ↦ he n ⟨(hw n).1, ?_⟩, fun h ↦ hr.not_ge (X.ranti h)⟩
  intro z hz h
  have e : z.2.1 = a := (Or.resolve_right h (fun h' ↦ (hw n).2 _ hz (hs h'))).2
  exact (hle n _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hz))).ne e

theorem no_gdelta (x : X G) : ¬ IsGδ (Ici x) := by
  intro h
  obtain ⟨U, ho, he⟩ := isGδ_iff_eq_iInter_nat.mp h
  have hx : x ∈ ⋂ n, U n := he ▸ self_mem_Ici
  obtain ⟨a, ha, hm, hn⟩ := fresh (strict_empty G x.ht) (empty_subset x.E) U ho (mem_iInter.mp hx)
  exact hn (show label (strict_empty G x.ht) ha ∈ Ici x from he.symm ▸ mem_iInter.mpr hm)

theorem escape_below {x b : X G} (h : x ≤ b) (ht : x.ht < b.ht)
    (U : ℕ → Set (X G)) (ho : ∀ n, IsOpen (U n)) (hx : ∀ n, x ∈ U n) :
    ∃ y ≤ b, (∀ n, y ∈ U n) ∧ ¬ x ≤ y := by
  obtain ⟨a, ha, hm, hn⟩ := fresh (b.strict ht) h U ho hx
  exact ⟨_, fun _ hz ↦ Or.inr hz, hm, hn⟩

theorem no_bounded_tests (b : X G) :
    ∃ x ≤ b, ∀ U : ℕ → Set (X G), (∀ n, IsOpen (U n)) → (∀ n, x ∈ U n) →
      ∃ y ≤ b, (∀ n, y ∈ U n) ∧ ¬ x ≤ y := by
  obtain ⟨s, hs⟩ := exists_lt b.ht
  let x := label (b.strict hs) (b.strict hs).wide.bound.choose_spec
  have h : x ≤ b := fun _ hz ↦ Or.inr hz
  exact ⟨x, h, escape_below h hs⟩

/-- The open requiring a height above n. -/
def heightOpen (G : Grid R) (n : ℕ) := {x : X G | (n : ℚ) < x.ht}

theorem dense_height (G : Grid R) (n : ℕ) :
    IsOpen (heightOpen G n) ∧ Dense (heightOpen G n) := by
  obtain ⟨t, ht⟩ := exists_gt (n : ℚ)
  exact ⟨open_height _, (open_height n).dense ⟨peak G t, ht⟩⟩

theorem misses {D : Set (X G)} (hd : DirectedOn (· ≤ ·) D) :
    ∃ n : ℕ, Disjoint D (heightOpen G n) := by
  rcases D.eq_empty_or_nonempty with he | hn
  · exact ⟨0, by simp [he]⟩
  obtain ⟨x, hx⟩ := complete hn hd
  obtain ⟨n, h⟩ := exists_nat_gt x.ht
  exact ⟨n, Set.disjoint_left.mpr fun _ hy ht ↦
    h.not_ge ((show (n : ℚ) < _ from ht).le.trans (X.hmono (hx.lub.1 hy)))⟩

/-- One may choose points converging to every point at once, but no
increasing choice is possible. -/
theorem choice_fails (G : Grid R) :
    (∀ n, IsOpen (heightOpen G n) ∧ Dense (heightOpen G n)) ∧
    (∃ r : ℕ → X G, (∀ n, r n ∈ heightOpen G n) ∧ (∀ x, Tendsto r atTop (𝓝 x))) ∧
    ¬∃ r : ℕ → X G, Monotone r ∧ ∀ n, r n ∈ heightOpen G n := by
  refine ⟨dense_height G, ⟨fun n ↦ peaks G (n + 1), ?_, ?_⟩, ?_⟩
  · intro n
    exact (show (n : ℚ) < ↑(n + 1 : ℕ) by exact_mod_cast Nat.lt_succ_self n)
  · exact fun x ↦ (all_limits x).comp (tendsto_add_atTop_nat 1)
  rintro ⟨r, hr, he⟩
  have hd : DirectedOn (· ≤ ·) (range r) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact ⟨_, mem_range_self (max i j), hr (le_max_left _ _), hr (le_max_right _ _)⟩
  obtain ⟨n, hn⟩ := misses hd
  exact Set.disjoint_left.mp hn (mem_range_self n) (he n)

/-- The height opens form a countable pi-base. -/
theorem pi_basis {U : Set (X G)} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ n, heightOpen G n ⊆ U := by
  classical
  obtain ⟨x, hx⟩ := hu
  obtain ⟨s, F, _, h⟩ := basis ho hx
  obtain ⟨M, hm⟩ := (F.image (fun z ↦ z.1.1)).exists_le
  obtain ⟨n, hn⟩ := exists_nat_gt (max M s)
  refine ⟨n, fun y hy ↦ h ⟨((le_max_right _ _).trans_lt hn).trans hy, ?_⟩⟩
  intro z hz he
  exact (((hm _ (Finset.mem_image_of_mem _ hz)).trans (le_max_left M s)).trans_lt
    (hn.trans hy)).not_ge (y.bounds.2.2.1 _ he)

theorem peak_max (G : Grid R) (s : ℚ) : IsMax (peak G s) := by
  intro y hy
  obtain ⟨i, hi⟩ := y.bounds.2.1
  obtain ⟨e, ha⟩ : (y.ht, i) = (s, 0) ∧ y.rk = (peak G s).rk :=
    Or.resolve_right (hy (hi (0, 0))) (fun h ↦ h.elim)
  intro z hz
  obtain ⟨hc, hr⟩ : z.1 = (s, 0) ∧ z.2.1 = (peak G s).rk :=
    Or.resolve_right hz (fun h ↦ h.elim)
  have h : ((y.ht, i), y.rk, z.2.2) ∈ y.E := hi z.2.2
  rwa [e, ha, ← hc, ← hr] at h

/-- A concrete witness against countable well-filteredness. -/
theorem compact_tails (G : Grid R) :
    ∃ K : ℕ → Set (X G), Antitone K ∧
      (∀ n, IsCompact (K n) ∧ IsSaturated (K n) ∧ (K n).Nonempty) ∧ (⋂ n, K n) = ∅ := by
  let u (n m : ℕ) := peaks G (m + n)
  refine ⟨fun n ↦ range (u n), ?_, fun n ↦ ⟨?_, ?_, range_nonempty _⟩, ?_⟩
  · rintro m n h _ ⟨i, rfl⟩
    exact ⟨i + n - m, by unfold u; rw [Nat.sub_add_cancel (by omega : m ≤ i + n)]⟩
  · have ht : Tendsto (u n) atTop (𝓝 (u n 0)) :=
      (all_limits _).comp (tendsto_add_atTop_nat n)
    simpa only [insert_eq_of_mem (mem_range_self 0)] using ht.isCompact_insert_range
  · apply isSaturated_iff_forall_specLE.mpr
    rintro _ ⟨i, rfl⟩ y hy
    have he : u n i = y := le_antisymm (spec_iff.mp hy) (peak_max G _ (spec_iff.mp hy))
    exact ⟨i, he⟩
  apply Set.iInter_eq_empty_iff.mpr
  intro x
  obtain ⟨n, hn⟩ := exists_nat_gt x.ht
  refine ⟨n, ?_⟩
  rintro ⟨i, rfl⟩
  exact hn.not_ge (show (n : ℚ) ≤ ↑(i + n) from Nat.cast_le.mpr (by omega))

end TopologyByExample.SeqPacket
