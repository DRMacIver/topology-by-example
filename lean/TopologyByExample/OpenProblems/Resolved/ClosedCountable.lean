/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Separation.CompletelyRegular

/-!
# A pseudocompact space in which countable sets are closed and discrete

There is an infinite pseudocompact Tychonoff space in which every countable set is closed and
discrete. It is a subspace of a power of the two-point space, of the kind constructed by
D. Shakhmatov (1986): it meets every set determined by countably many coordinates, and for each
sequence and each point there is a coordinate that isolates the point from the sequence.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ClosedCountable

/-- A set of size continuum. -/
private abbrev W : Type := ℕ → Bool

/-- The coordinates. -/
private abbrev B : Type := W × W

/-- The indices of the points: a sequence of coordinates with a sequence of values. -/
private abbrev P : Type := (ℕ → B) × (ℕ → Bool)

private theorem mk_W : #W = 𝔠 := by simp [W]

private theorem exists_code : ∃ c : (ℕ → P) × P → W, Function.Injective c := by
  have hP : #P = 𝔠 := by simp [P, B, W]
  have h : #((ℕ → P) × P) ≤ #W := by
    rw [mk_W]
    simp [hP]
  exact ⟨_, (Classical.choice (Cardinal.le_def _ _ |>.1 h)).injective⟩

private theorem exists_coordinate : ∃ β : (ℕ → P) × P → B, Function.Injective β ∧
    ∀ s η, (β (s, η) ∉ range η.1) ∧ ∀ n, β (s, η) ∉ range (s n).1 := by
  obtain ⟨c, hc⟩ := exists_code
  have h : ∀ q : (ℕ → P) × P, ∃ u : W,
      (c q, u) ∉ range q.2.1 ∪ ⋃ n, range (q.1 n).1 := fun q => by
    have hco : (range q.2.1 ∪ ⋃ n, range (q.1 n).1).Countable :=
      (countable_range _).union (countable_iUnion fun n => countable_range _)
    by_contra hne
    push Not at hne
    have h1 : (Set.univ : Set W).Countable := by
      refine (hco.preimage (f := fun u : W => (c q, u)) fun u v h => (Prod.mk.inj h).2).mono ?_
      exact fun u _ => hne u
    have h2 := (countable_univ_iff.1 h1)
    have h3 := mk_le_aleph0_iff.2 h2
    rw [mk_W] at h3
    exact h3.not_gt aleph0_lt_continuum
  choose u hu using h
  refine ⟨fun q => (c q, u q), fun q r h => hc (Prod.mk.inj h).1, fun s η => ⟨fun h => ?_, ?_⟩⟩
  · exact hu (s, η) (Or.inl h)
  · exact fun n h => hu (s, η) (Or.inr (mem_iUnion.2 ⟨n, h⟩))

open Classical in
/-- The point with a given index. -/
private noncomputable def pt (β : (ℕ → P) × P → B) (ξ : P) (b : B) : Bool :=
  if h : ∃ n, ξ.1 n = b then ξ.2 (Nat.find h) else decide (∃ s, β (s, ξ) = b)

open Classical in
private theorem isolate {β : (ℕ → P) × P → B} (hβ : Function.Injective β)
    (hβn : ∀ s η, (β (s, η) ∉ range η.1) ∧ ∀ n, β (s, η) ∉ range (s n).1) (σ : ℕ → P) (η : P) :
    pt β η (β (σ, η)) = true ∧ ∀ n, pt β (σ n) (β (σ, η)) = true → σ n = η := by
  refine ⟨?_, fun n hn => ?_⟩
  · have hno : ¬ ∃ n, η.1 n = β (σ, η) := (hβn σ η).1
    rw [pt, dite_eq_right hno]
    exact decide_eq_true ⟨σ, rfl⟩
  · have hno : ¬ ∃ m, (σ n).1 m = β (σ, η) := (hβn σ η).2 n
    rw [pt, dite_eq_right hno] at hn
    obtain ⟨t, ht⟩ := of_decide_eq_true hn
    exact (Prod.mk.inj (hβ ht)).2

/-- An infinite set of points in a power of the two-point space which meets every set determined by
countably many coordinates and in which countable sets are closed and discrete. -/
theorem exists_set : ∃ (B : Type) (X : Set (B → Bool)), Nonempty B ∧ X.Infinite ∧
    (∀ (a : ℕ → B) (z : B → Bool), ∃ x ∈ X, ∀ n, x (a n) = z (a n)) ∧
    ∀ (s : ℕ → B → Bool) (y : B → Bool), (∀ n, s n ∈ X) → y ∈ X →
      ∃ b, y b = true ∧ ∀ n, s n b = true → s n = y := by
  classical
  obtain ⟨β, hβ, hβn⟩ := exists_coordinate
  refine ⟨B, range (pt β), inferInstance, ?_,
    fun a z => ⟨_, mem_range_self (a, fun n => z (a n)), fun n => ?_⟩, ?_⟩
  · refine infinite_range_of_injective fun ξ η h => ?_
    obtain ⟨h1, h2⟩ := isolate hβ hβn (fun _ => ξ) η
    exact h2 0 (h ▸ h1)
  · have h : ∃ m, a m = a n := ⟨n, rfl⟩
    rw [pt, dite_eq_left h]
    exact congrArg z (Nat.find_spec h)
  · rintro s _ hs ⟨η, rfl⟩
    choose σ hσ using hs
    obtain ⟨h1, h2⟩ := isolate hβ hβn σ η
    refine ⟨β (σ, η), h1, fun n hn => ?_⟩
    rw [← hσ n] at hn ⊢
    rw [h2 n hn]

/-- A space that meets every set determined by countably many coordinates is pseudocompact. -/
theorem bounded {B : Type} [Nonempty B] {X : Set (B → Bool)}
    (hX : ∀ (a : ℕ → B) (z : B → Bool), ∃ x ∈ X, ∀ n, x (a n) = z (a n))
    {h : X → ℝ} (hh : Continuous h) : ∃ M, ∀ x, |h x| ≤ M := by
  classical
  have hX' : ∀ (A : Set B), A.Countable → ∀ z : B → Bool, ∃ x : X, ∀ b ∈ A, x.val b = z b := by
    intro A hA z
    rcases A.eq_empty_or_nonempty with rfl | hne
    · obtain ⟨x, hx, -⟩ := hX (fun _ => Classical.arbitrary B) z
      exact ⟨⟨x, hx⟩, fun _ h => absurd h (notMem_empty _)⟩
    · obtain ⟨a, rfl⟩ := hA.exists_eq_range hne
      obtain ⟨x, hx, h⟩ := hX a z
      exact ⟨⟨x, hx⟩, forall_mem_range.2 h⟩
  have hloc : ∀ x : X, ∃ F : Finset B, ∀ y : X, (∀ b ∈ F, y.val b = x.val b) →
      |h y - h x| < 1 := by
    intro x
    have h1 : {y | |h y - h x| < 1} ∈ 𝓝 x :=
      (isOpen_lt ((hh.sub continuous_const).abs) continuous_const).mem_nhds (by simp)
    obtain ⟨U, hU, hUs⟩ := (mem_nhds_induced _ _ _).1 h1
    rw [nhds_pi] at hU
    obtain ⟨F, t, ht, hts⟩ := Filter.mem_pi'.1 hU
    refine ⟨F, fun y hy => hUs (hts fun b hb => ?_)⟩
    rw [hy b hb]
    exact mem_of_mem_nhds (ht b)
  by_contra hne
  push Not at hne
  choose p hp using fun n : ℕ => hne n
  choose F hF using hloc
  let A : Set B := ⋃ n, F (p n)
  have hA : A.Countable := countable_iUnion fun n => (F (p n)).countable_toSet
  obtain ⟨z, -, hz⟩ := isCompact_univ.exists_mapClusterPt (f := atTop)
    (u := fun n => (p n).val) (by simp)
  obtain ⟨z', hz'⟩ := hX' A hA z
  obtain ⟨N, hN⟩ := exists_nat_gt (|h z'| + 2)
  have hO : {w : B → Bool | ∀ b ∈ F z', w b = z b} ∈ 𝓝 z := by
    have : {w : B → Bool | ∀ b ∈ F z', w b = z b} = ⋂ b ∈ F z', {w | w b = z b} := by
      ext
      simp
    rw [this, biInter_finset_mem]
    intro b _
    have hopen : IsOpen ((fun w : B → Bool => w b) ⁻¹' {z b}) :=
      (isOpen_discrete ({z b} : Set Bool)).preimage (continuous_apply b)
    exact hopen.mem_nhds rfl
  obtain ⟨n, hNn, hn⟩ := frequently_atTop.1 (hz.frequently hO) N
  obtain ⟨w, hw⟩ := hX' ((F (p n) : Set B) ∪ F z')
    ((F (p n)).countable_toSet.union (F z').countable_toSet)
    fun b => if b ∈ F (p n) then (p n).val b else z'.val b
  have h1 := hF (p n) w fun b hb => by
    rw [hw b (Or.inl hb), ite_eq_left hb]
  have h2 := hF z' w fun b hb => by
    rw [hw b (Or.inr hb)]
    split_ifs with hbn
    · rw [hz' b (mem_iUnion.2 ⟨n, hbn⟩)]
      exact hn b hb
    · rfl
  have h3 := hp n
  have h4 : (N : ℝ) ≤ n := by exact_mod_cast hNn
  have h5 : |h (p n)| ≤ |h (p n) - h w| + |h w - h z'| + |h z'| := by
    calc |h (p n)| = |(h (p n) - h w) + (h w - h z') + h z'| := by ring_nf
      _ ≤ _ := (abs_add_le _ _).trans (by gcongr; exact abs_add_le _ _)
  rw [abs_sub_comm (h (p n))] at h5
  linarith

end TopologyByExample.OpenProblems.Resolved.ClosedCountable
