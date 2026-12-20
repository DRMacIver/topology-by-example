/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.PseudoRelative
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Data.Nat.Pairing
import Mathlib.Basic.Denumerable

/-!
# Strong fan tightness from subsequences

In a pseudoradial space, a countable family of finite selections retaining
a given closure point can be thinned to singleton selections at that point
if the space has countable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.FanTightness

variable {X : Type*} [TopologicalSpace X] {A : ℕ → Set X} {x : X}

-- Visit the prescribed limits infinitely often, always taking a fresh row.
private theorem combine {C : Set X} (hc : C.Countable) (hne : C.Nonempty)
    {d u : ℕ → X} (hd : ∀ n, d n ∈ A n) {r : ℕ → ℕ} (hr : ∀ n, u n ∈ A (r n))
    (hs : ∀ y ∈ C, ∃ φ : ℕ → ℕ, StrictMono (r ∘ φ) ∧ Tendsto (u ∘ φ) atTop (𝓝 y)) :
    ∃ t : ℕ → X, (∀ n, t n ∈ A n) ∧ C ⊆ closure (range t) := by
  have : Countable C := hc
  have : Nonempty C := hne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat C
  let z (k : ℕ) := e (Nat.unpair k).1
  choose φ hφ ht using fun y : C ↦ hs y y.property
  let b : ℕ → ℕ := Nat.rec 0 fun k m ↦ r (φ (z k) m) + 1
  let g (k : ℕ) := r (φ (z k) (b k))
  have hb : StrictMono b := strictMono_nat_of_lt_succ fun k ↦
    Nat.lt_succ_of_le ((hφ (z k)).id_le (b k))
  have hg : StrictMono g := strictMono_nat_of_lt_succ fun k ↦
    lt_of_lt_of_le (Nat.lt_succ_self (g k)) ((hφ (z (k + 1))).id_le (b (k + 1)))
  let t := Function.extend g (fun k ↦ u (φ (z k) (b k))) d
  refine ⟨t, ?_, ?_⟩
  · intro n
    by_cases hn : ∃ k, g k = n
    · obtain ⟨k, rfl⟩ := hn
      unfold t
      rw [hg.injective.extend_apply]
      exact hr _
    unfold t
    rw [Function.extend_apply' _ _ _ hn]
    exact hd n
  intro y hy
  obtain ⟨i, hi⟩ := he ⟨y, hy⟩
  refine mem_closure_iff.mpr fun U hu hyu ↦ ?_
  obtain ⟨N, hN⟩ := eventually_atTop.mp (ht ⟨y, hy⟩ (hu.mem_nhds hyu))
  let k := Nat.pair i N
  have hk : z k = ⟨y, hy⟩ := by simp only [z, k, Nat.unpair_pair, hi]
  refine ⟨t (g k), ?_, mem_range_self _⟩
  unfold t
  rw [hg.injective.extend_apply, hk]
  exact hN _ ((Nat.right_le_pair i N).trans (hb.id_le k))

-- No finite set of terms suffices, so every neighbourhood meets infinitely many.
private theorem enumerate {B : ℕ → Set X} (hb : ∀ n, (B n).Finite)
    (hx : x ∈ closure (⋃ n, B n))
    (hn : ∀ y ∈ ⋃ n, B n, x ∉ closure ({y} : Set X)) :
    ∃ (u : ℕ → X) (r : ℕ → ℕ), (∀ n, u n ∈ B (r n)) ∧
      Tendsto r atTop atTop ∧ MapClusterPt x atTop u := by
  let D := ⋃ n, B n
  have hinf : ∀ T ⊆ D, x ∈ closure T → T.Infinite := by
    intro T hT hxT ht
    have he : (⋃ y ∈ T, ({y} : Set X)) = T := by simp
    rw [← he, ht.closure_biUnion] at hxT
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hxT
    exact hn y (hT hy) hxy
  have : Infinite D := infinite_coe_iff.mpr (hinf D Subset.rfl hx)
  have : Countable D := countable_iUnion fun n ↦ (hb n).countable
  obtain ⟨e⟩ : Nonempty (ℕ ≃ D) := nonempty_equiv_of_countable
  let u (n : ℕ) := (e n).val
  choose r hr using fun n ↦ mem_iUnion.mp (e n).property
  refine ⟨u, r, hr, tendsto_atTop.mpr fun m ↦ ?_, mapClusterPt_iff_frequently.mpr ?_⟩
  · have hu : Function.Injective u := Subtype.val_injective.comp e.injective
    have hf := ((finite_Iio m).biUnion fun n _ ↦ hb n).preimage hu.injOn
    rw [← Nat.cofinite_eq_atTop]
    filter_upwards [hf.eventually_cofinite_notMem] with n hn
    exact le_of_not_gt fun h ↦ hn (mem_iUnion₂.mpr ⟨r n, h, hr n⟩)
  intro U hu
  rw [Nat.frequently_atTop_iff_infinite]
  intro hf
  have hc : x ∈ closure (D ∩ U) := ((mem_closure_iff_frequently.mp hx).and_eventually
    (show ∀ᶠ y in 𝓝 x, y ∈ U from hu)).mem_closure
  apply hinf _ inter_subset_left hc
  refine (hf.image u).subset ?_
  rintro y ⟨hy, hyu⟩
  obtain ⟨n, hn⟩ := e.surjective ⟨y, hy⟩
  have he : u n = y := congrArg Subtype.val hn
  exact ⟨n, show u n ∈ U from he.symm ▸ hyu, he⟩

variable [RadialMore.Pseudo X]

private theorem thin [CountablyTightSpace X] {B : ℕ → Set X}
    (ha : ∀ n, x ∈ closure (A n)) (hba : ∀ n, B n ⊆ A n)
    (hb : ∀ n, (B n).Finite) (hx : x ∈ closure (⋃ n, B n)) :
    ∃ t : ℕ → X, (∀ n, t n ∈ A n) ∧ x ∈ closure (range t) := by
  choose d hd using fun n ↦ mem_closure_iff.mp (ha n) univ isOpen_univ (mem_univ x)
  by_cases h : ∃ y ∈ ⋃ n, B n, x ∈ closure ({y} : Set X)
  · obtain ⟨y, hy, hxy⟩ := h
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    refine ⟨fun n ↦ if n = i then y else d n, ?_, closure_mono ?_ hxy⟩
    · intro n
      change (if n = i then y else d n) ∈ A n
      split
      · subst n
        exact hba i hi
      exact (hd n).2
    exact singleton_subset_iff.mpr ⟨i, by simp⟩
  push Not at h
  obtain ⟨u, r, hr, ht, hcluster⟩ := enumerate hb hx h
  let S := {y : X | ∃ φ : ℕ → ℕ, StrictMono (r ∘ φ) ∧ Tendsto (u ∘ φ) atTop (𝓝 y)}
  have hxs : x ∈ closure S := by
    refine mem_closure_iff.mpr fun U hu hxu ↦ ?_
    obtain ⟨y, hy, φ, hφ, hlim⟩ :=
      RadialMore.Pseudo.subsequence_in_open hu hxu hcluster
    obtain ⟨ψ, hψ, hm⟩ := strictMono_subseq_of_tendsto_atTop (ht.comp hφ.tendsto_atTop)
    exact ⟨y, hy, φ ∘ ψ, hm, hlim.comp hψ.tendsto_atTop⟩
  obtain ⟨C, hC, hc, hxC⟩ := CountablyTightSpace.out S x hxs
  obtain ⟨y, -, hy⟩ := mem_closure_iff.mp hxC univ isOpen_univ (mem_univ x)
  obtain ⟨t, hta, hcl⟩ := combine (A := A) (d := d) (u := u) (r := r) hc ⟨y, hy⟩
    (fun n ↦ (hd n).2) (fun n ↦ hba _ (hr n)) fun _ h ↦ hC h
  exact ⟨t, hta, closure_minimal hcl isClosed_closure hxC⟩

/-- In a pseudoradial space, countable fan tightness implies its strong form. -/
theorem strong_of_pseudoradial (hf : FanTightness .fin X) : FanTightness .one X := by
  have := hf.countablyTight
  constructor
  intro x A ha
  obtain ⟨B, hba, hb, hx⟩ := hf.out x A ha
  obtain ⟨t, ht, hxt⟩ := thin ha hba hb hx
  refine ⟨fun n ↦ {t n}, fun n ↦ singleton_subset_iff.mpr (ht n),
    fun n ↦ CoverGames.Size.allows_singleton _ _, ?_⟩
  exact closure_mono (range_subset_iff.mpr fun n ↦ mem_iUnion.mpr ⟨n, rfl⟩) hxt

end TopologyByExample.FanTightness
