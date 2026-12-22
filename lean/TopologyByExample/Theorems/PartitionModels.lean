/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PartitionActions
public import TopologyByExample.Theorems.PartitionLocal
public import TopologyByExample.Theorems.PartitionSingletons
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.ArtinianInflationSize

/-!
# A family of partition spaces

Take a set of singleton blocks and, for each term of a sequence of
cardinals above one, infinitely many blocks of that cardinality. Their
multiplicity is independent of the number of singleton blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ

namespace TopologyByExample.PartitionModels

/-- The tests for a mixed partition. Here `s` is the number of singleton blocks,
`b` the number of other blocks and `k` the total number of points. -/
structure Profile (Y : Type) [TopologicalSpace Y] (k s b : Cardinal.{0})
    (small countableBlocks paths few : Prop) : Prop where
  /-- All open sets are closed. -/
  partition : PartitionTopologySpace Y
  /-- Infinitely many open sets. -/
  opens : ¬Finite (Opens Y)
  /-- At least two different block sizes. -/
  mixed : ¬HomogeneousSpace Y
  /-- The size of the union. -/
  size : #Y = k
  /-- The countable base test. -/
  second : SecondCountableTopology Y ↔ max s b ≤ ℵ₀
  /-- The weight bound. -/
  weight : WeightAtMostContinuum Y ↔ max s b ≤ 𝔠
  /-- Isolated points correspond to singletons. -/
  isolated : HasIsolatedPoint Y ↔ s ≠ 0
  /-- A unique singleton is fixed. -/
  fixed : HomeomorphismFixedPointProperty Y ↔ s = 1
  /-- Limit point compactness. -/
  limit : (∀ D : Set Y, D.Infinite → ∃ y, AccPt y (𝓟 D)) ↔ s < ℵ₀
  /-- Countable extent. -/
  extent : (∀ D : Set Y, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) ↔ s ≤ ℵ₀
  /-- Large closed discrete subsets. -/
  large : (∃ D : Set Y, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) ↔ 𝔠 ≤ s
  /-- Finiteness of all blocks. -/
  locallyFinite : LocallyFiniteSpace Y ↔ small
  /-- Countability of all blocks. -/
  locallyCountable : LocallyCountableSpace Y ↔ countableBlocks
  /-- Local injective path connectedness. -/
  localPaths : LocallyInjectivelyPathConnectedSpace Y ↔ paths
  /-- Dispersion is controlled by the nonsingleton blocks. -/
  dispersion : HasCountableDispersionSet Y ↔ countableBlocks ∧ b ≤ ℵ₀
  /-- Finiteness of the set of block sizes. -/
  orbits : FinitelyManyOrbitsSpace Y ↔ few

private theorem singletons {A B : Type} {m : A ⊕ B → Cardinal.{0}}
    (hl : ∀ a, m (.inl a) = 1) (hr : ∀ b, m (.inr b) ≠ 1) :
    #{x // m x = 1} = #A ∧ #{x // m x ≠ 1} = #B := by
  let i : A → {x // m x = 1} := fun a ↦ ⟨.inl a, hl a⟩
  let j : B → {x // m x ≠ 1} := fun b ↦ ⟨.inr b, hr b⟩
  constructor
  · refine (mk_congr (Equiv.ofBijective i ⟨fun _ _ e ↦ Sum.inl.inj
      (congrArg Subtype.val e), ?_⟩)).symm
    rintro ⟨a | b, h⟩
    · exact ⟨a, rfl⟩
    · exact (hr b h).elim
  · refine (mk_congr (Equiv.ofBijective j ⟨fun _ _ e ↦ Sum.inr.inj
      (congrArg Subtype.val e), ?_⟩)).symm
    rintro ⟨a | b, h⟩
    · exact (h (hl a)).elim
    · exact ⟨b, rfl⟩

/-- The quotient has one index for each singleton and `b` indices for
each term of the sequence of sizes. -/
def Blocks (Y : Type) [TopologicalSpace Y] (s b : Cardinal.{0}) (f : ℕ → Cardinal.{0}) : Prop :=
  let X := s.out ⊕ (ℕ × b.out)
  ∃ (_ : TopologicalSpace X) (p : Y → X), DiscreteTopology X ∧
    IndiscreteFibres (Sum.elim (fun _ ↦ 1) (fun a ↦ f a.1)) p

/-- Repeat each size in `f` with infinite multiplicity `b` and add `s` isolated points. -/
theorem repeat_blocks (k s b : Cardinal.{0}) (f : ℕ → Cardinal.{0})
    (hb : ℵ₀ ≤ b) (hs : s ≤ k) (hk : b ≤ k) (hf : ∀ n, 1 < f n)
    (hu : ∀ n, f n ≤ k) (ha : max s b = k ∨ ∃ n, f n = k)
    (hm : s ≠ 0 ∨ ∃ i j, f i ≠ f j) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Blocks Y s b f ∧ Profile Y k s b
      (∀ n, f n < ℵ₀) (∀ n, f n ≤ ℵ₀) (∀ n, 𝔠 ≤ f n) (range f).Finite := by
  let X := s.out ⊕ (ℕ × b.out)
  let m : X → Cardinal.{0} := Sum.elim (fun _ ↦ 1) (fun a ↦ f a.1)
  have hB : #(ℕ × b.out) = b := by
    rw [mk_prod, lift_id, lift_id, mk_nat, mk_out, Cardinal.mul_eq_right hb hb aleph0_ne_zero]
  have hX : #X = max s b := by
    rw [mk_sum, lift_id, lift_id, mk_out, hB, add_eq_max' hb]
  have hi : Infinite X := infinite_iff.mpr (hX.symm ▸ hb.trans (le_max_right s b))
  obtain ⟨u⟩ : Nonempty b.out := mk_ne_zero_iff.mp (by
    rw [mk_out]; exact (aleph0_pos.trans_le hb).ne')
  have hr (v : ℕ × b.out) : m (.inr v) ≠ 1 := (hf v.1).ne'
  obtain ⟨hs₁, hb₁⟩ := singletons (A := s.out) (m := m) (fun _ ↦ rfl) hr
  rw [mk_out] at hs₁
  rw [hB] at hb₁
  let : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  have : PartitionTopologySpace X := PartitionTopologySpace.of_discrete
  have : LocallyFiniteSpace X := LocallyFiniteSpace.of_discrete
  have : LocallyCountableSpace X := LocallyFiniteSpace.locally_countable
  obtain ⟨Y, t, p, h⟩ := IndiscreteFibres.exists_with_sizes m (by
    rintro (a | v)
    · exact zero_lt_one
    · exact zero_lt_one.trans (hf v.1))
  have hall (P : Cardinal.{0} → Prop) (hP : P 1) : (∀ x, P (m x)) ↔ ∀ n, P (f n) := by
    refine ⟨fun he n ↦ he (.inr (n, u)), ?_⟩
    rintro he (a | v)
    · exact hP
    · exact he v.1
  have hcnt : (∀ x, m x ≤ ℵ₀) ↔ ∀ n, f n ≤ ℵ₀ := hall (· ≤ ℵ₀) one_le_aleph0
  refine ⟨Y, t, ⟨_, p, inferInstance, h⟩, PartitionTopologySpace.of_inducing h.inducing,
    fun ho ↦ (h.finiteOpens_iff.mp ho).false, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    ?_, ?_, ?_, ?_, ?_⟩
  · intro hh
    have hc := (h.homogeneous_iff.mp hh).2
    rcases hm with h₀ | ⟨i, j, hij⟩
    · obtain ⟨a⟩ : Nonempty s.out := mk_ne_zero_iff.mp ((mk_out s).symm ▸ h₀)
      exact hr (0, u) (hc (.inr (0, u)) (.inl a))
    exact hij (hc (.inr (i, u)) (.inr (j, u)))
  · apply le_antisymm
    · exact (h.cardinality_le (hb.trans hk)).mpr
        ⟨hX.le.trans (max_le hs hk), (hall (· ≤ k) (one_le_aleph0.trans (hb.trans hk))).mpr hu⟩
    rcases ha with e | ⟨n, hn⟩
    · exact (hX.trans e).ge.trans (mk_le_of_surjective h.surjective)
    exact hn.ge.trans (h.fibre_le (.inr (n, u)))
  · rw [h.second_iff, ← mk_le_aleph0_iff, hX]
  · rw [h.weight_iff, hX]
  · rw [h.endpoints.1, ← hs₁, mk_ne_zero_iff]
    exact ⟨fun ⟨x, _, hx⟩ ↦ ⟨x, hx⟩, fun ⟨x, hx⟩ ↦ ⟨x, isOpen_discrete _, hx⟩⟩
  · rw [h.partition_hfpp, hs₁]
  · rw [h.partition_lpc, hs₁]
  · rw [h.partition_extent, hs₁]
  · rw [h.partition_closed_discrete, hs₁]
  · rw [h.locallyFinite_iff, and_iff_right (inferInstance : LocallyFiniteSpace X)]
    exact hall (· < ℵ₀) one_lt_aleph0
  · rw [h.locallyCountable_iff, and_iff_right (inferInstance : LocallyCountableSpace X), hcnt]
  · rw [h.partition_paths]
    refine ⟨fun g n ↦ g (.inr (n, u)) (hr _), ?_⟩
    rintro g (a | v) hv
    · exact (hv rfl).elim
    · exact g v.1
  · rw [h.partition_dispersion, hcnt, hb₁]
  · rw [h.partition_orbits]
    constructor
    · exact fun hg ↦ hg.subset fun _ ⟨n, hn⟩ ↦ ⟨.inr (n, u), hn⟩
    intro hg
    apply (hg.insert 1).subset
    rintro _ ⟨a | v, rfl⟩
    · exact Or.inl rfl
    · exact Or.inr (mem_range_self v.1)

end TopologyByExample.PartitionModels
