/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicTree
public import TopologyByExample.Theorems.DispersionPoint

/-!
# Connectedness and a dispersion point in the dyadic tree

Neighbourhoods of adjacent nodes on a line share an odd child. Off the tip
a connected set has a fixed list coordinate and each line is discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DyadicTree

open DyadicTree.Tree

variable {F : Filter ℕ} [F.NeBot]

private theorem overlap {U V : Set (Tree F)} (hu : IsOpen U) (hv : IsOpen V)
    {s : List ℕ} {n : ℤ} (hx : node s n ∈ U) (hy : node s (n + 1) ∈ V) :
    (U ∩ V).Nonempty := by
  obtain ⟨i, hi, hj⟩ := ((hu.2 _ _ hx).and (hv.2 _ _ hy)).exists
  exact ⟨node (i :: s) (2 * n + 1), hi _ (by omega) le_rfl, hj _ (by omega) (by omega)⟩

/-- Adjacent nodes cannot be separated by open sets. -/
theorem not_t2 : ¬ T2Space (Tree F) := by
  intro _
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
    t2_separation (show node (F := F) [] 0 ≠ node [] (0 + 1) by simp)
  obtain ⟨_, h, k⟩ := overlap hu hv hx hy
  exact disjoint_left.mp hd h k

private theorem clopen_tip {U : Set (Tree F)} (hu : IsClopen U) (ht : tip ∈ U) : U = univ := by
  obtain ⟨N, hn⟩ := hu.isOpen.1 ht
  refine eq_univ_of_forall ?_
  rintro (_ | ⟨s, n⟩)
  · exact ht
  have h (k : ℕ) : node s (cut N s + k) ∈ U := by
    induction k with
    | zero => exact hn (.inr ⟨s, _, rfl, by simp⟩)
    | succ k ih =>
      rw [Nat.cast_succ, ← add_assoc]
      by_contra he
      obtain ⟨_, hx, hy⟩ := overlap hu.isOpen hu.compl.isOpen ih he
      exact hy hx
  by_cases he : n ≤ cut N s
  · exact hn (.inr ⟨s, n, rfl, he⟩)
  have hh := h (n - cut N s).toNat
  rwa [show cut N s + ((n - cut N s).toNat : ℤ) = n by omega] at hh

/-- The tip and overlap of adjacent neighbourhoods force connectedness. -/
theorem preconnected : PreconnectedSpace (Tree F) := by
  refine preconnectedSpace_iff_clopen.mpr fun U hu ↦ ?_
  by_cases h : tip ∈ U
  · exact .inr (clopen_tip hu h)
  exact .inl (by simpa using congrArg (fun A : Set (Tree F) ↦ Aᶜ) (clopen_tip hu.compl h))

private theorem test_cons (s : List ℕ) (k j i : ℕ) (hi : i ≠ j) :
    (i :: s).reverse[k]? = some j ↔ s.reverse[k]? = some j := by
  rw [List.reverse_cons]
  by_cases h : k < s.reverse.length
  · rw [List.getElem?_append_left h]
  rw [List.getElem?_append_right (le_of_not_gt h), List.getElem?_eq_none (le_of_not_gt h)]
  cases k - s.reverse.length <;> simp [hi]

variable [Fact (F ≤ cofinite)]

private def test (k j : ℕ) (P : Prop → Prop) : Set (Tree F) := {x | match x with
  | tip => False
  | node s _ => P (s.reverse[k]? = some j)}

omit [F.NeBot] in
private theorem open_test (k j : ℕ) (P : Prop → Prop) : IsOpen (test (F := F) k j P) := by
  refine ⟨fun h ↦ (show False from h).elim, fun s n h ↦ ?_⟩
  have he : ∀ᶠ i in F, i ≠ j :=
    ‹Fact (F ≤ cofinite)›.out (eventually_cofinite_ne j)
  refine he.mono fun i hi m _ _ ↦ ?_
  change P ((i :: s).reverse[k]? = some j)
  rw [test_cons s k j i hi]
  exact h

omit [F.NeBot] in
private theorem same_list {S : Set (Tree F)} (hs : S ⊆ {tip}ᶜ) (hc : IsPreconnected S)
    {s t : List ℕ} {n m : ℤ} (hx : node s n ∈ S) (hy : node t m ∈ S) : s = t := by
  have aux (k j : ℕ) : s.reverse[k]? = some j ↔ t.reverse[k]? = some j := by
    let U := test (F := F) k j id
    let V := test (F := F) k j Not
    have cov : S ⊆ U ∪ V := by
      rintro (_ | ⟨w, a⟩) hw
      · exact (hs hw rfl).elim
      exact em (w.reverse[k]? = some j)
    have hd : S ∩ (U ∩ V) = ∅ := by
      apply eq_empty_of_forall_notMem
      rintro (_ | ⟨w, a⟩) ⟨hz, hu, hv⟩
      · exact hs hz rfl
      exact hv hu
    rcases isPreconnected_iff_subset_of_disjoint.mp hc U V
      (open_test _ _ _) (open_test _ _ _) cov hd with h | h
    · exact iff_of_true (h hx) (h hy)
    exact iff_of_false (h hx) (h hy)
  have he : s.reverse = t.reverse := by
    apply List.ext_getElem?
    intro k
    cases ha : s.reverse[k]? with
    | some j => exact ((aux k j).mp ha).symm
    | none =>
      cases hb : t.reverse[k]? with
      | none => rfl
      | some j =>
        have h := (aux k j).mpr hb
        simp [ha] at h
  simpa using congrArg List.reverse he

private def strip (s : List ℕ) (n : ℤ) : Set (Tree F) :=
  {x | ∃ t m, x = node t m ∧ (s.length < t.length ∨ (t = s ∧ m = n))}

omit [F.NeBot] [Fact (F ≤ cofinite)] in
private theorem open_strip (s : List ℕ) (n : ℤ) : IsOpen (strip (F := F) s n) := by
  constructor
  · rintro ⟨_, _, he, _⟩
    cases he
  rintro t m ⟨w, a, he, hl⟩
  obtain ⟨rfl, rfl⟩ := node.inj he
  have h : s.length ≤ t.length := hl.elim le_of_lt fun h ↦ by rw [h.1]
  exact Eventually.of_forall fun i k _ _ ↦ ⟨_, _, rfl, .inl (by simp; omega)⟩

omit [F.NeBot] in
/-- Removing the tip leaves only singleton connected subsets. -/
theorem punctured : IsTotallyDisconnected ({tip}ᶜ : Set (Tree F)) := by
  intro S hs hc
  rintro (_ | ⟨s, n⟩) hx (_ | ⟨t, m⟩) hy
  · exact (hs hx rfl).elim
  · exact (hs hx rfl).elim
  · exact (hs hy rfl).elim
  obtain rfl := same_list hs hc hx hy
  by_contra h
  have hn : node s n ∈ strip (F := F) s n := ⟨s, n, rfl, .inr ⟨rfl, rfl⟩⟩
  obtain ⟨z, hz, h₁, h₂⟩ := hc (strip s n) {node s n}ᶜ (open_strip _ _)
    isClosed_singleton.isOpen_compl (fun w _ ↦ by
      by_cases hw : w = node s n
      · exact .inl (hw.symm ▸ hn)
      exact .inr hw) ⟨_, hx, hn⟩ ⟨_, hy, Ne.symm h⟩
  obtain ⟨w, a, rfl, hl⟩ := h₁
  obtain rfl := same_list hs hc hx hz
  exact h₂ (congrArg (node s) (hl.resolve_left (lt_irrefl _)).2)

/-- The tip is a dispersion point. -/
theorem dispersion : HasDispersionPoint (Tree F) := by
  have : PreconnectedSpace (Tree F) := preconnected
  exact ⟨tip, punctured⟩

end TopologyByExample.DyadicTree
