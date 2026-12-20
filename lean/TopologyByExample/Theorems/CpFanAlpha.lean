/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.CoverGames

/-!
# Fan tightness of Fréchet–Urysohn spaces

In a Fréchet–Urysohn space both selection rules are equivalent to α₄.
We isolate points belonging to every neighbourhood so no separation axiom is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace FanTightness

private theorem convergent_subset [FrechetUrysohnSpace X] {x : X} {s : Set X}
    (hs : x ∈ closure s) (hp : ∀ y ∈ s, x ∉ closure ({y} : Set X)) :
    ∃ A ⊆ s, A.Countable ∧ A.Infinite ∧ Alpha.Converges x A := by
  obtain ⟨f, hf, he⟩ := mem_closure_iff_seq_limit.mp hs
  refine ⟨range f, range_subset_iff.mpr hf, countable_range _, ?_, ?_⟩
  · intro hfin
    have hc : IsClosed (⋃ y ∈ range f, closure ({y} : Set X)) :=
      hfin.isClosed_biUnion fun _ _ ↦ isClosed_closure
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hc.mem_of_tendsto he
      (Eventually.of_forall fun i ↦ mem_iUnion₂.mpr ⟨_, mem_range_self i, subset_closure rfl⟩))
    exact hp y (range_subset_iff.mpr hf hy) hxy
  intro U hu
  have hfin : (f ⁻¹' U)ᶜ.Finite := mem_cofinite.mp (by
    rw [Nat.cofinite_eq_atTop]
    exact he hu)
  exact (hfin.image f).subset (by rintro _ ⟨⟨k, rfl⟩, hk⟩; exact ⟨k, hk, rfl⟩)

/-- In a Fréchet–Urysohn space α₄ implies countable strong fan tightness. -/
theorem of_frechet_alphaFour [FrechetUrysohnSpace X] (ha : Alpha.Space .four X) :
    FanTightness .one X := by
  classical
  constructor
  intro x S hS
  have hnon (n : ℕ) : (S n).Nonempty := by
    obtain ⟨y, -, hy⟩ := mem_closure_iff.mp (hS n) _ isOpen_univ (mem_univ _)
    exact ⟨y, hy⟩
  by_cases hp : ∃ n, ∃ y ∈ S n, x ∈ closure ({y} : Set X)
  · obtain ⟨n, y, hy, hx⟩ := hp
    choose f hm using hnon
    let g := Function.update f n y
    refine ⟨fun i ↦ {g i}, fun i ↦ singleton_subset_iff.mpr ?_, fun i ↦ ⟨g i, rfl⟩,
      closure_mono (singleton_subset_iff.mpr (mem_iUnion.mpr ⟨n, ?_⟩)) hx⟩
    · by_cases hi : i = n
      · subst i
        simpa [g] using hy
      simpa [g, hi] using hm i
    simp [g]
  choose A hA hc hi ht using fun n ↦ convergent_subset (hS n)
    fun y hy he ↦ hp ⟨n, y, hy, he⟩
  obtain ⟨f, hinj, hm⟩ := Alpha.choose_distinct (fun m ↦ A m.unpair.1) fun _ ↦ hi _
  let T (n : ℕ) := range fun i ↦ f (Nat.pair n i)
  have hT (n : ℕ) : T n ⊆ A n := by
    rintro _ ⟨i, rfl⟩
    simpa only [Nat.unpair_pair] using hm (Nat.pair n i)
  have hI (n : ℕ) : (T n).Infinite :=
    infinite_range_of_injective fun _ _ he ↦ (Nat.pair_eq_pair.mp (hinj he)).2
  have hconv (n) : Alpha.Converges x (T n) := fun U hu ↦
    (ht n U hu).subset (sdiff_subset_sdiff_left (hT n))
  obtain ⟨B, -, -, -, hb, hh⟩ := ha.out x T
    (fun n ↦ ⟨(hc n).mono (hT n), hI n, hconv n⟩) (by simp)
  let J := {n | (T n ∩ B).Nonempty}
  have ex (n : ℕ) : ∃ y ∈ S n, n ∈ J → y ∈ T n ∩ B := by
    by_cases hn : n ∈ J
    · obtain ⟨y, hy⟩ := hn
      exact ⟨y, hA n (hT n hy.1), fun _ ↦ hy⟩
    obtain ⟨y, hy⟩ := hnon n
    exact ⟨y, hy, fun he ↦ (hn he).elim⟩
  choose g hg hgb using ex
  have hg' : InjOn g J := by
    intro i hi j hj he
    obtain ⟨k, hk⟩ := (hgb i hi).1
    obtain ⟨l, hl⟩ := (hgb j hj).1
    exact (Nat.pair_eq_pair.mp (hinj (hk.trans (he.trans hl.symm)))).1
  refine ⟨fun n ↦ {g n}, fun n ↦ singleton_subset_iff.mpr (hg n),
    fun n ↦ ⟨_, rfl⟩, mem_closure_iff_nhds.mpr fun U hu ↦ ?_⟩
  obtain ⟨_, ⟨n, hn, rfl⟩, hu'⟩ := (Set.Infinite.image hg' hh).exists_notMem_finite (hb U hu)
  exact ⟨g n, by_contra fun h ↦ hu' ⟨(hgb n hn).2, h⟩, mem_iUnion.mpr ⟨n, rfl⟩⟩

/-- In a Fréchet–Urysohn space countable fan tightness implies α₄. -/
theorem alphaFour [FrechetUrysohnSpace X] (h : FanTightness .fin X) :
    Alpha.Space .four X := by
  classical
  constructor
  intro x S hS _
  let P := {y | x ∈ closure ({y} : Set X)}
  let J := {n | (S n ∩ P).Infinite}
  rcases J.finite_or_infinite with hJ | hJ
  case inr =>
    let A := (⋃ n, S n) ∩ P
    have hA (n) : S n ∩ P ⊆ A := fun y hy ↦ ⟨mem_iUnion.mpr ⟨n, hy.1⟩, hy.2⟩
    obtain ⟨n, hn⟩ := hJ.nonempty
    refine ⟨A, inter_subset_left, (countable_iUnion fun n ↦ (hS n).1).mono inter_subset_left,
      Set.Infinite.mono (hA n) hn, fun U hu ↦ ?_, Set.Infinite.mono ?_ hJ⟩
    · refine finite_empty.subset fun y hy ↦ ?_
      obtain ⟨_, hmem, rfl⟩ := mem_closure_iff_nhds.mp hy.1.2 U hu
      exact (hy.2 hmem).elim
    intro i hi
    obtain ⟨y, hy⟩ := Set.Infinite.nonempty hi
    exact ⟨y, hy.1, hA i hy⟩
  obtain ⟨N, hN⟩ := hJ.bddAbove
  let k (n : ℕ) := N + n + 1
  have hk : Function.Injective k := by
    intro i j he
    unfold k at he
    omega
  let T (n : ℕ) := S (k n) \ P
  have hc (n : ℕ) : x ∈ closure (T n) := by
    have hp : (S (k n) ∩ P).Finite := by
      by_contra hi
      have := hN (show k n ∈ J from hi)
      unfold k at this
      omega
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨y, hy, he⟩ := (hS (k n)).2.1.exists_notMem_finite (hp.union ((hS (k n)).2.2 U hu))
    exact ⟨y, by_contra fun h ↦ he (.inr ⟨hy, h⟩), hy, fun h ↦ he (.inl ⟨hy, h⟩)⟩
  obtain ⟨B, hb, hr, hx⟩ := h.out x T hc
  obtain ⟨A, ha, hc, hi, ht⟩ := convergent_subset hx (by
    intro y hy
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    exact (hb n hn).2)
  refine ⟨A, ha.trans (iUnion_subset fun n ↦
    ((hb n).trans sdiff_subset).trans (subset_iUnion S (k n))), hc, hi, ht, ?_⟩
  intro hfin
  have hpre := Set.Finite.preimage hk.injOn hfin
  refine hi ((hpre.biUnion (t := B) fun i _ ↦ hr i).subset fun y hy ↦ ?_)
  obtain ⟨n, hn⟩ := mem_iUnion.mp (ha hy)
  exact mem_iUnion₂.mpr ⟨n, ⟨y, (hb n hn).1, hy⟩, hn⟩

end FanTightness

end TopologyByExample
