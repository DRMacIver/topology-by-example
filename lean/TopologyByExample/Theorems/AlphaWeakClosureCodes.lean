/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerQSet
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.Separation

/-!
# Discrete sets of sequential limits

Complete normality separates disjoint pieces of the discrete set itself.
No global uniqueness condition on sequence limits is needed for the
coding argument.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.GammaTowers

open PsiPartitions

universe u

variable {X : Type u} [TopologicalSpace X] [CompletelyNormalSpace X]

/-- Code a discrete family of limits by the graphs of their sequences. -/
theorem codes_of_seqClosure {C D : Set X} (hc : C.Countable) (hd : IsDiscrete D)
    (h : D ⊆ seqClosure C) :
    ∃ c : D → Bits, Function.Injective c ∧ QSet (range c) := by
  classical
  obtain ⟨f, hf⟩ := countable_iff_exists_injOn.mp hc
  choose v hv ht using fun i : D ↦ h i.property
  let b (i : D) (n : ℕ) := Nat.pair n (f (v i n))
  let c (i : D) : Bits := fun m ↦ decide (m ∈ range (b i))
  have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hd
  have recognize (S : Set D) : ∃ Z : Set ℕ, ∀ i : D,
      i ∈ S ↔ ({m | c i m = true} ∩ Z).Infinite := by
    let A := Subtype.val '' S
    have ha : A ⊆ D := by rintro _ ⟨i, _, rfl⟩; exact i.property
    have hsep : SeparatedNhds A (D \ A) := by
      refine separatedNhds_iff_disjoint.mpr (completely_normal ?_ ?_)
      · exact disjoint_left.mpr fun _ hx hy ↦ hy.2
          (closure_inter_subset_of_discreteTopology ha ⟨hx, hy.1⟩)
      exact disjoint_left.mpr fun _ hx hy ↦
        (closure_inter_subset_of_discreteTopology (sdiff_subset : D \ A ⊆ D) ⟨hy, ha hx⟩).2 hx
    obtain ⟨U, V, ho, hp, hU, hV, hdv⟩ := hsep
    let Z := {m : ℕ | (Nat.unpair m).2 ∈ f '' (U ∩ C)}
    refine ⟨Z, fun i ↦ ?_⟩
    have hb (n : ℕ) : b i n ∈ Z ↔ v i n ∈ U := by
      simp only [b, Z, mem_ofPred_eq, Nat.unpair_pair]
      exact ⟨fun ⟨_, hz, he⟩ ↦ hf hz.2 (hv i n) he ▸ hz.1,
        fun hn ↦ mem_image_of_mem _ ⟨hn, hv i n⟩⟩
    simp only [c, decide_eq_true_eq, ofPred_mem_eq]
    constructor
    · intro hi
      obtain ⟨k, hk⟩ := eventually_atTop.mp
        ((ht i).eventually (ho.mem_nhds (hU (mem_image_of_mem _ hi))))
      have hin : Function.Injective (b i) := fun _ _ he ↦ (Nat.pair_eq_pair.mp he).1
      exact ((Set.Ici_infinite k).image hin.injOn).mono (by
        rintro _ ⟨n, hn, rfl⟩
        exact ⟨mem_range_self _, (hb n).mpr (hk n hn)⟩)
    intro hi
    by_contra hn
    have hj : i.val ∈ V := hV ⟨i.property, fun h' ↦
      hn ((Subtype.val_injective.mem_set_image).mp h')⟩
    obtain ⟨k, hk⟩ := eventually_atTop.mp ((ht i).eventually (hp.mem_nhds hj))
    apply hi
    refine ((finite_Iio k).image (b i)).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    exact ⟨n, lt_of_not_ge fun hle ↦ disjoint_left.mp hdv ((hb n).mp hn) (hk n hle), rfl⟩
  refine ⟨c, ?_, fun S ↦ ?_⟩
  · intro i j he
    obtain ⟨Z, hz⟩ := recognize {j}
    exact (hz i).mpr (he.symm ▸ (hz j).mp rfl)
  obtain ⟨Z, hz⟩ := recognize (rangeFactorization c ⁻¹' S)
  apply isGδ_of_recognition (Z := Z)
  rintro ⟨_, i, rfl⟩
  exact hz i

/-- Every discrete set of limits from a countable set is countable if all
Q-sets are countable. -/
theorem countable_limits (hq : ¬ LargeQ) {C D : Set X} (hc : C.Countable) (hd : IsDiscrete D)
    (h : D ⊆ seqClosure C) : D.Countable := by
  obtain ⟨c, hi, hqset⟩ := codes_of_seqClosure hc hd h
  have hcount : (range c).Countable := by_contra fun h ↦ hq ⟨_, h, hqset⟩
  exact countable_coe_iff.mp (countable_univ_iff.mp
    ((hcount.preimage hi).mono fun _ _ ↦ mem_range_self _))

/-- A countable dense set suffices for all points in a Fréchet–Urysohn space. -/
theorem spread_of_limits [SeparableSpace X] [FrechetUrysohnSpace X]
    (hq : ¬ LargeQ) : CountableSpread X := by
  obtain ⟨C, hc, hd⟩ := exists_countable_dense X
  exact ⟨fun D hD ↦ countable_limits hq hc hD fun _ _ ↦ mem_closure_iff_seq_limit.mp (hd _)⟩

/-- Under the strict power inequality use Jones's inequality directly. -/
theorem spread_of_powers [SeparableSpace X]
    (hp : ¬ (2 : Cardinal.{0}) ^ aleph 1 = 𝔠) : CountableSpread X := by
  constructor
  intro D hd
  have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hd
  by_contra hn
  have hD : aleph 1 ≤ #D := by
    rw [← succ_aleph0]
    exact Order.succ_le_of_lt (lt_of_not_ge (mt le_aleph0_iff_set_countable.mp hn))
  have he : (2 : Cardinal.{u}) ^ aleph 1 ≤ 𝔠 :=
    (power_le_power_left two_ne_zero hD).trans two_pow_mk_le_continuum_of_completelyNormalSpace
  apply hp
  apply le_antisymm
  · exact Cardinal.lift_le.{u, 0}.mp (by
      simpa only [Cardinal.lift_power, Cardinal.lift_ofNat, Cardinal.lift_aleph,
        Ordinal.lift_one, Cardinal.lift_continuum] using he)
  rw [← Cardinal.two_power_aleph0]
  exact power_le_power_left two_ne_zero aleph0_lt_aleph_one.le

end TopologyByExample.GammaTowers
