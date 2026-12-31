/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaThreeBounds
public import TopologyByExample.Theorems.AlphaThreeSelection
public import TopologyByExample.Spaces.GammaTowerQSet

/-!
# Discrete layers and Q-sets

A countable set whose closure consists of sequential limits supplies
codes for the points of every discrete layer. Complete normality
turns membership in any subset of the layer into a relative Gδ test
on the codes. This only needs sequences from the given countable set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics PsiPartitions

universe u

variable {X : Type u} [TopologicalSpace X] [CompletelyNormalSpace X] [T1Space X]

/-- A discrete set of limits of sequences from a countable set injects into
Cantor space with a Q-set as its image. -/
theorem codes_of_discrete_limits {C : Set X} (hc : C.Countable) (hseq : closure C ⊆ seqClosure C)
    {D : Set (closure C)} (hd : IsDiscrete D) :
    ∃ c : D → Bits, Function.Injective c ∧ QSet (range c) := by
  classical
  obtain ⟨f, hf⟩ := countable_iff_exists_injOn.mp hc
  choose u hu ht using fun i : D ↦ hseq i.val.property
  let v (i : D) (n : ℕ) : closure C := ⟨u i n, subset_closure (hu i n)⟩
  have hv (i : D) : Tendsto (v i) atTop (𝓝 i.val) := tendsto_subtype_rng.mpr (ht i)
  let c (i : D) : Bits := fun p ↦ decide (f (u i (Nat.unpair p).1) = (Nat.unpair p).2)
  let b (i : D) (n : ℕ) := Nat.pair n (f (u i n))
  have he (i j : D) (n : ℕ) : c i (b j n) = true ↔ v i n = v j n := by
    simp only [c, b, Nat.unpair_pair, decide_eq_true_eq]
    exact ⟨fun h ↦ Subtype.ext (hf (hu i n) (hu j n) h),
      fun h ↦ congrArg f (congrArg Subtype.val h)⟩
  refine ⟨c, ?_, ?_⟩
  · intro i j h
    have hvij : v i = v j := funext fun n ↦ (he i j n).mp (by rw [h]; exact (he j j n).mpr rfl)
    exact Subtype.ext (tendsto_nhds_unique (hvij ▸ hv i : Tendsto (v j) atTop (𝓝 i.val)) (hv j))
  intro S
  let A := Subtype.val '' (rangeFactorization c ⁻¹' S)
  have ha : A ⊆ D := by rintro _ ⟨i, _, rfl⟩; exact i.property
  have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hd
  have hsep : SeparatedNhds A (D \ A) := by
    refine separatedNhds_iff_disjoint.mpr (completely_normal ?_ ?_)
    · exact disjoint_left.mpr fun _ hx hy ↦ hy.2
        (closure_inter_subset_of_discreteTopology ha ⟨hx, hy.1⟩)
    exact disjoint_left.mpr fun _ hx hy ↦
      (closure_inter_subset_of_discreteTopology (sdiff_subset : D \ A ⊆ D) ⟨hy, ha hx⟩).2 hx
  obtain ⟨U, V, ho, hp, hU, hV, hdv⟩ := hsep
  let G (k : ℕ) := ⋃ n ≥ k, ⋃ i : D, ⋃ (_ : v i n ∈ U), {z : range c | z.val (b i n) = true}
  have hg (k) : IsOpen (G k) := isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦
    isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦
      (isOpen_discrete ({true} : Set Bool)).preimage
        ((continuous_apply (b i n)).comp (continuous_subtypeVal (p := (· ∈ range c))))
  refine isGδ_iff_eq_iInter_nat.mpr ⟨G, hg, ?_⟩
  ext ⟨_, i, rfl⟩
  constructor
  · intro hi
    have hx : i.val ∈ U := hU ⟨i, hi, rfl⟩
    refine mem_iInter.mpr fun k ↦ ?_
    obtain ⟨n, hn, hnu⟩ := ((eventually_ge_atTop k).and ((hv i).eventually (ho.mem_nhds hx))).exists
    exact mem_iUnion₂.mpr ⟨n, hn, mem_iUnion₂.mpr ⟨i, hnu, (he i i n).mpr rfl⟩⟩
  intro hi
  by_contra hnot
  have hx : i.val ∈ V := by
    refine hV ⟨i.property, ?_⟩
    rintro ⟨j, hj, hji⟩
    exact hnot (Subtype.val_injective hji ▸ (show rangeFactorization c j ∈ S from hj))
  obtain ⟨k, hk⟩ := eventually_atTop.mp ((hv i).eventually (hp.mem_nhds hx))
  obtain ⟨n, hn, hni⟩ := mem_iUnion₂.mp (show rangeFactorization c i ∈ G k from mem_iInter.mp hi k)
  obtain ⟨j, hju, hji⟩ := mem_iUnion₂.mp hni
  exact disjoint_left.mp hdv (((he i j n).mp hji).symm ▸ hju) (hk n hn)

variable [SigmaDiscreteSpace X]

/-- Without an uncountable Q-set all the discrete layers are countable. -/
private theorem small_of_no_largeQ (hq : ¬ GammaTowers.LargeQ) (C : Set X) (hc : C.Countable)
    (hv : WayBelowOpen C univ) (D : Set (closure C)) (hd : IsDiscrete D) :
    #D < Cardinal.lift.{u} boundingNumber := by
  obtain ⟨c, hi, hqset⟩ := codes_of_discrete_limits hc (seqClosure_of_countable_relative hc hv) hd
  have hcount : (range c).Countable := by_contra fun h ↦ hq ⟨_, h, hqset⟩
  have hD : (univ : Set D).Countable := (hcount.preimage hi).mono fun _ _ ↦ mem_range_self _
  exact small_of_countable (countable_coe_iff.mp (countable_univ_iff.mp hD))

/-- Without uncountable Q-sets the core-compact case yields the first α-property. -/
theorem one_of_no_largeQ_coreCompact [CoreCompactSpace X] (hq : ¬ GammaTowers.LargeQ) :
    Space .one X :=
  one_of_coreCompact_small (small_of_no_largeQ hq)

/-- Without uncountable Q-sets the game upgrades α₄ to α₁. -/
theorem one_of_no_largeQ_game [Space .four X] (hq : ¬ GammaTowers.LargeQ)
    (h : CoverGames.Wins .compact .fin .history X) : Space .one X :=
  one_of_game_small (small_of_no_largeQ hq) h

end TopologyByExample.Alpha
