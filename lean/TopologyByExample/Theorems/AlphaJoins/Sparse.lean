/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBreaks
public import TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Simultaneous removal of repeated projected values

Given fewer than 𝔟 continuous maps and a sequence of rows, select
one point per row so each map becomes injective after discarding
the neighbourhood kernel of its limit and finitely many points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics

namespace Fusion

variable {I : Type} {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X}
    {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

private theorem choices (hi : #I < boundingNumber) (D : I → ℕ → ℕ → Set ℕ)
    (hd : ∀ i n m, (D i n m).Finite) :
    ∃ v : ℕ → ℕ, Monotone v ∧ ∀ i, ∀ᶠ n in atTop, v (n + 1) ∉ D i (n + 1) (v n) := by
  choose b hb using fun i n m ↦ (hd i n m).bddAbove
  let B (i : I) (k : ℕ) := b i k.unpair.1 k.unpair.2
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
    ((mk_range_le (f := B)).trans_lt hi)
  let v : ℕ → ℕ := Nat.rec 0 (fun n m ↦ max m (g (Nat.pair (n + 1) m) + 1))
  refine ⟨v, monotone_nat_of_le_succ (fun n ↦ le_max_left _ _), fun i ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hg _ (mem_range_self i))
  filter_upwards [eventually_ge_atTop N] with n hn
  intro h
  have h' := hN (Nat.pair (n + 1) (v n))
    (hn.trans ((Nat.le_succ n).trans (Nat.left_le_pair _ _)))
  simp only [B, Nat.unpair_pair] at h'
  exact (not_lt_of_ge ((hb i _ _ h).trans h')) (Nat.lt_of_succ_le (le_max_right _ _))

/-- Select distinct points, one per row. For every map, away from
the intersection of the neighbourhoods of its limit, only finitely
many selected points must be discarded to make it injective. -/
theorem avoid_collisions (hs : Rows x s) (hi : #I < boundingNumber) (f : ∀ i, X → Y i)
    (hf : ∀ i, Continuous (f i)) :
    ∃ b : ℕ → X, Injective b ∧ (∀ n, b n ∈ s n) ∧ ∀ i, ∃ D : Set X, D.Finite ∧
      InjOn (f i) ((range b \ D) \ {y | ∀ U ∈ 𝓝 (f i x), f i y ∈ U}) := by
  classical
  obtain ⟨p, hp, hp'⟩ := choose_distinct (fun k ↦ s k.unpair.1) fun _ ↦ (hs _).2.1
  let a (n m) := p (Nat.pair n m)
  have ha (n m) : a n m ∈ s n := by simpa only [a, Nat.unpair_pair] using hp' (Nat.pair n m)
  have hai (n) : Injective (a n) := fun _ _ h ↦ (Nat.pair_eq_pair.mp (hp h)).2
  let K (i) := {y | ∀ U ∈ 𝓝 (f i x), f i y ∈ U}
  let E (i : I) (n : ℕ) (y : X) := {k | y ∉ K i ∧ f i (a n k) = f i y}
  have he (i n y) : (E i n y).Finite := by
    by_cases h : y ∈ K i
    · exact finite_empty.subset fun _ he ↦ (he.1 h).elim
    have h' : ¬∀ U ∈ 𝓝 (f i x), f i y ∈ U := h
    push Not at h'
    obtain ⟨U, hu, hn⟩ := h'
    have hc := (hs n).2.2 _ ((hf i).continuousAt.preimage_mem_nhds hu)
    refine (hc.preimage (hai n).injOn).subset fun k hk ↦ ⟨ha n k, ?_⟩
    exact fun h ↦ hn (hk.2 ▸ (show f i (a n k) ∈ U from h))
  let D (i n m) := ⋃ j ∈ Iio n, ⋃ l ∈ Iic m, E i n (a j l)
  obtain ⟨v, hv, hv'⟩ := choices hi D fun i n m ↦ (finite_Iio n).biUnion fun _ _ ↦
    (finite_Iic m).biUnion fun _ _ ↦ he _ _ _
  let b (n) := a n (v n)
  refine ⟨b, fun _ _ h ↦ (Nat.pair_eq_pair.mp (hp h)).1, fun _ ↦ ha _ _, fun i ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hv' i)
  have hne {j n : ℕ} (hj : N < j) (hjn : j < n) (hj' : b j ∉ K i) :
      f i (b n) ≠ f i (b j) := by
    intro he
    cases n with
    | zero => exact (Nat.not_lt_zero j hjn).elim
    | succ n =>
      have hle : j ≤ n := Nat.le_of_lt_succ hjn
      exact hN n (hj.le.trans hle) (mem_iUnion₂.mpr
        ⟨j, hjn, mem_iUnion₂.mpr ⟨v j, hv hle, hj', he⟩⟩)
  refine ⟨_, (finite_Iic N).image b, ?_⟩
  rintro _ ⟨⟨⟨j, rfl⟩, hj⟩, hj'⟩ _ ⟨⟨⟨n, rfl⟩, hn⟩, hn'⟩ he
  rcases lt_trichotomy j n with h | rfl | h
  · exact (hne (lt_of_not_ge fun h' ↦ hj (mem_image_of_mem _ h')) h hj' he.symm).elim
  · rfl
  exact (hne (lt_of_not_ge fun h' ↦ hn (mem_image_of_mem _ h')) h hn' he).elim

end Fusion

end TopologyByExample.Alpha
