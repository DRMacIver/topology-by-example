/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.PointGames

/-!
# Selecting from adaptive sequences of open covers

A countable cover is given at each state, with the next state determined by
the index chosen. In a Rothberger space a play can cover the space. In a
Menger space the same holds for increasing covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X S : Type*} [TopologicalSpace X]

private theorem legal_of_cover (hne : Nonempty X) {U : Set (Set X)}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ∀ x : X, ∃ u ∈ U, x ∈ u) :
    Legal .point U := by
  obtain ⟨u, hu, -⟩ := hc hne.some
  refine ⟨⟨u, hu⟩, ho, fun h ↦ (h rfl).elim, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨v, hv, hx⟩ := hc x
  exact ⟨v, hv, singleton_subset_iff.mpr hx⟩

private theorem menger_often (hw : Wins .point .fin .sequence X)
    (U : ℕ → Set (Set X)) (hl : ∀ n, Legal .point (U n)) :
    ∃ F : ℕ → Set (Set X), (∀ n, F n ⊆ U n ∧ (F n).Finite) ∧
      ∀ (x : X) (m : ℕ), ∃ n ≥ m, ∃ u ∈ F n, x ∈ u := by
  obtain ⟨R, -, hr⟩ := hw.out
  let A (m n : ℕ) := U (Nat.pair m n)
  have h (m) := hr (A m) fun _ ↦ hl _
  refine ⟨fun n ↦ R (A n.unpair.1) n.unpair.2, fun n ↦ ?_, fun x m ↦ ?_⟩
  · simpa only [A, Nat.pair_unpair, Size.allows] using (h n.unpair.1).1 n.unpair.2
  obtain ⟨u, hu, hx⟩ := (h m).2 {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  exact ⟨Nat.pair m n, Nat.left_le_pair _ _, u, by simpa only [Nat.unpair_pair] using hn, hx rfl⟩

private theorem consecutive (hw : Wins .point .fin .sequence X) (hne : Nonempty X)
    (V : ℕ → ℕ → Set X) (ho : ∀ i j, IsOpen (V i j))
    (hv : ∀ i, ∀ x, ∃ j, x ∈ V i j)
    (hmono : ∀ ⦃i j i' j'⦄, i ≤ i' → j' ≤ j → V i' j' ⊆ V i j) :
    ∃ g : ℕ → ℕ, StrictMono g ∧ ∀ x, {n | x ∈ V (g n) (g (n + 1))}.Infinite := by
  classical
  let U (n : ℕ) : Set (Set X) :=
    {u | ∃ a : ℕ → ℕ, a 0 = n ∧ u = ⋂ i ≤ n, V (a i) (a (i + 1))}
  have hl (n : ℕ) : Legal .point (U n) := by
    refine legal_of_cover hne ?_ fun x ↦ ?_
    · rintro _ ⟨a, -, rfl⟩
      exact (finite_Iic n).isOpen_biInter fun _ _ ↦ ho _ _
    choose next hnext using fun i ↦ hv i x
    let a : ℕ → ℕ := Nat.rec n (fun _ i ↦ next i)
    exact ⟨_, ⟨a, rfl, rfl⟩, mem_iInter₂.mpr fun i _ ↦ hnext (a i)⟩
  obtain ⟨F, hf, hcov⟩ := menger_often hw U hl
  choose! a ha hed using fun n u (hu : u ∈ F n) ↦ (hf n).1 hu
  choose b hb using fun n ↦ ((hf n).2.image fun u ↦ a n u (n + 1)).bddAbove
  let g : ℕ → ℕ := Nat.rec 0 fun n j ↦ max (j + 1) (b n)
  have hg : StrictMono g := strictMono_nat_of_lt_succ fun n ↦
    (Nat.lt_succ_self (g n)).trans_le (le_max_left _ _)
  refine ⟨g, hg, fun x ↦ ?_⟩
  intro hfin
  obtain ⟨l, hl⟩ := hfin.bddAbove
  let m := l + 1
  obtain ⟨n, hn, u, hu, hx⟩ := hcov x (g m)
  rw [hed n u hu] at hx
  have hi (i : ℕ) (hi : i ≤ n + 1) : g (m + i) ≤ a n u i := by
    induction i with
    | zero => simpa only [ha n u hu, Nat.add_zero] using hn
    | succ i ih =>
      by_contra! hlt
      have hmem := hmono (ih (by omega)) (le_of_lt hlt) (mem_iInter₂.mp hx i (by omega))
      have : m + i ≤ l := hl hmem
      omega
  have hlast : a n u (n + 1) ≤ g (n + 1) :=
    (hb n (mem_image_of_mem _ hu)).trans (le_max_right _ _)
  exact (not_lt_of_ge ((hi (n + 1) le_rfl).trans hlast))
    (hg (show n + 1 < m + (n + 1) by omega))

private theorem rothberger_thinning {J : Type*} [Nonempty J]
    (hw : Wins .point .one .sequence X) (hne : Nonempty X)
    (B : ℕ → J → Set X) (ho : ∀ i j, IsOpen (B i j))
    (hc : ∀ x, {i | ∃ j, x ∈ B i j}.Infinite) :
    ∃ f : ℕ → J, ∀ x, ∃ n, x ∈ B n (f n) := by
  classical
  let U (n : ℕ) := {u : Set X | ∃ (t : Finset ℕ) (f : ℕ → J),
    t.card = n + 1 ∧ u = ⋂ i ∈ t, B i (f i)}
  have hl (n : ℕ) : Legal .point (U n) := by
    refine legal_of_cover hne ?_ fun x ↦ ?_
    · rintro _ ⟨t, f, -, rfl⟩
      exact isOpen_biInter_finset fun _ _ ↦ ho _ _
    obtain ⟨t, ht, hcard⟩ := (hc x).exists_subset_card_eq (n + 1)
    choose! f hf using fun i (hi : i ∈ t) ↦ ht hi
    exact ⟨_, ⟨t, f, hcard, rfl⟩, mem_iInter₂.mpr hf⟩
  obtain ⟨R, -, hR⟩ := hw.out
  obtain ⟨hr, hcov⟩ := hR U hl
  choose u hu using fun n ↦ (hr n).2
  choose t f hcard he using fun n ↦ (hr n).1
    (show u n ∈ R U n by rw [hu]; exact rfl)
  obtain ⟨i, hi⟩ := WSpace.play (fun n p ↦ {j : ℕ | j ∈ t n ∧ j ∉ range p})
    fun n p ↦ by
      have hlt : (Finset.univ.image p).card < (t n).card :=
        Finset.card_image_le.trans_lt (by simp [hcard])
      obtain ⟨j, hj, hjp⟩ := Finset.exists_mem_notMem_of_card_lt_card hlt
      exact ⟨j, hj, by simpa using hjp⟩
  have hinj : Function.Injective i := by
    intro n m h
    rcases lt_trichotomy n m with hlt | heq | hgt
    · exact ((hi m).2 ⟨⟨n, hlt⟩, h⟩).elim
    · exact heq
    · exact ((hi n).2 ⟨⟨m, hgt⟩, h.symm⟩).elim
  refine ⟨fun j ↦ f (Function.invFun i j) j, fun x ↦ ?_⟩
  obtain ⟨v, hv, hx⟩ := hcov {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  rw [hu, mem_singleton_iff] at hn
  have hmem := hx (mem_singleton x)
  rw [hn, he] at hmem
  refine ⟨i n, ?_⟩
  change x ∈ B (i n) (f (Function.invFun i (i n)) (i n))
  rw [Function.leftInverse_invFun hinj n]
  exact mem_iInter₂.mp hmem _ (hi n).1

/-- For any rule presenting a countable open cover at each state and advancing
the state on each choice, there is a play covering a Rothberger space. In a
Menger space it suffices that each of the covers is increasing. -/
theorem adaptive_selection {r : Size} (hw : Wins .point r .sequence X) (hne : Nonempty X)
    (A : S → ℕ → Set X) (ho : ∀ s j, IsOpen (A s j))
    (hc : ∀ s x, ∃ j, x ∈ A s j)
    (hm : r = .fin → ∀ s, Monotone (A s)) (s₀ : S) (T : S → ℕ → S) :
    ∃ (s : ℕ → S) (j : ℕ → ℕ), s 0 = s₀ ∧
      (∀ n, s (n + 1) = T (s n) (j n)) ∧ ∀ x, ∃ n, x ∈ A (s n) (j n) := by
  classical
  have hmeng : Wins .point .fin .sequence X := by
    cases r
    · exact hw.finite
    · exact hw
  let E : ℕ → Finset S := Nat.rec {s₀} fun n e ↦
    e ∪ e.biUnion fun s ↦ (Finset.range (n + 2)).image (T s)
  have he : Monotone E := monotone_nat_of_le_succ fun _ ↦ Finset.subset_union_left
  let V (p q : ℕ) := ⋂ s ∈ E p, ⋃ j ≤ q, A s j
  have hv (p : ℕ) (x : X) : ∃ q, x ∈ V p q := by
    choose k hk using fun s ↦ hc s x
    exact ⟨(E p).sup k, mem_iInter₂.mpr fun s hs ↦
      mem_iUnion₂.mpr ⟨k s, Finset.le_sup (f := k) hs, hk s⟩⟩
  have hop (p q) : IsOpen (V p q) :=
    isOpen_biInter_finset fun _ _ ↦ isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ ho _ _
  obtain ⟨g, hg, hhit⟩ := consecutive hmeng hne V hop hv (by
    intro i j i' j' hi hj x hx
    refine mem_iInter₂.mpr fun s hs ↦ ?_
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp (mem_iInter₂.mp hx s (he hi hs))
    exact mem_iUnion₂.mpr ⟨k, hk.trans hj, hxk⟩)
  let B (n : ℕ) (f : S → ℕ) := ⋂ s ∈ E (g n), A s (min (f s) (g (n + 1)))
  have hb : ∃ f : ℕ → S → ℕ, ∀ x, ∃ n, x ∈ B n (f n) := by
    cases r
    · refine rothberger_thinning hw hne B (fun _ _ ↦ isOpen_biInter_finset fun _ _ ↦ ho _ _)
        fun x ↦ (hhit x).mono ?_
      intro n hn
      choose! k hk hx using fun s (hs : s ∈ E (g n)) ↦
        mem_iUnion₂.mp (mem_iInter₂.mp hn s hs)
      exact ⟨k, mem_iInter₂.mpr fun s hs ↦ by rw [min_eq_left (hk s hs)]; exact hx s hs⟩
    · refine ⟨fun n _ ↦ g (n + 1), fun x ↦ ?_⟩
      obtain ⟨n, hn⟩ := (hhit x).nonempty
      refine ⟨n, mem_iInter₂.mpr fun s hs ↦ ?_⟩
      obtain ⟨k, hk, hx⟩ := mem_iUnion₂.mp (mem_iInter₂.mp hn s hs)
      exact hm rfl s (le_min hk hk) hx
  obtain ⟨f, hf⟩ := hb
  let j (n : ℕ) (s : S) := min (f n s) (g (n + 1))
  let s : ℕ → S := Nat.rec s₀ fun n u ↦ T u (j n u)
  have hs (n : ℕ) : s n ∈ E (g n) := by
    induction n with
    | zero => exact he (Nat.zero_le _) (Finset.mem_singleton_self _)
    | succ n ih =>
      have hlt : g n < g (n + 1) := hg (Nat.lt_succ_self n)
      have hstep : s n ∈ E (g (n + 1) - 1) :=
        he (show g n ≤ g (n + 1) - 1 by omega) ih
      have hb : j n (s n) ≤ g (n + 1) := min_le_right _ _
      rw [show g (n + 1) = g (n + 1) - 1 + 1 by omega]
      exact Finset.mem_union_right _ (Finset.mem_biUnion.mpr
        ⟨s n, hstep, Finset.mem_image.mpr ⟨j n (s n), Finset.mem_range.mpr (by omega), rfl⟩⟩)
  refine ⟨s, fun n ↦ j n (s n), rfl, fun _ ↦ rfl, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hf x
  exact ⟨n, mem_iInter₂.mp hn _ (hs n)⟩

end TopologyByExample.CoverGames
