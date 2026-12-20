/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScottRelations
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.MetricSpace.PiNat

/-!
# A Markov Menger Scott space with only countable compact sets

Each level is relatively compact, since a neighbourhood of a fully cut
code contains an ordinary neighbourhood of its centre in the preceding
level. In a compact set, the highest uncountable level would have a
countable set of codes above members of higher levels. Away from those
codes its trace splits into countably many metrically discrete pieces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order TopologicalSpace PiNat

namespace TopologyByExample.ScottTower

private theorem nbhd {n : ℕ} {x : C} {U : Set Space} (ho : IsOpen U)
    (h : Space.mk (n + 1) (endCode x) ∈ U) :
    ∃ k, cylinder x k ⊆ Space.mk n ⁻¹' U := by
  by_contra! hn
  choose a ha hmiss using fun k ↦ not_subset.mp (hn k)
  obtain ⟨y, hy, hg⟩ := encode x a (fun i ↦ ha i)
  obtain ⟨hu, hd⟩ :=
    (Topology.IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ)).mp ho
  rw [← hy] at h
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := hd trivial (range_nonempty _)
    (cut_mono _ _).directed_le.directedOn_range (end_lub _ y) h
  exact hmiss k (hu (le_of_jump (hg k)) hk)

/-- A finite subfamily of each open cover suffices for any one level. -/
theorem sigma_relative : CoverGames.SigmaRelative Space := by
  classical
  refine ⟨fun n ↦ range (Space.mk n), eq_univ_of_forall ?_, ?_⟩
  · rintro ⟨n, x⟩
    exact mem_iUnion.mpr ⟨n, mem_range_self x⟩
  intro n U hU
  have aux (x : C) : ∃ u ∈ U, ∃ k, cylinder x k ⊆ Space.mk n ⁻¹' u := by
    let p := Space.mk (n + 1) (endCode x)
    obtain ⟨u, hu, hp⟩ := hU.2.2.2 {p} ⟨p, rfl⟩
    exact ⟨u, hu, nbhd (hU.2.1 u hu) (hp (mem_singleton p))⟩
  choose u hu k hk using aux
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun x : C ↦ cylinder x (k x))
    (fun _ ↦ isOpen_cylinder (fun _ ↦ Bool) _ _)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, self_mem_cylinder _ _⟩)
  refine ⟨u '' s, image_subset_iff.mpr fun x _ ↦ hu x, s.finite_toSet.image u, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hy, hk y hx⟩

private theorem initial_open (n : ℕ) : IsOpen {p : Space | p.level ≤ n} :=
  open_of_cuts (fun _ _ h hp ↦ (level_le h).trans hp) fun _ _ h ↦ ⟨0, h⟩

private def avoids (n : ℕ) (B : Set C) := {p : Space | ∀ y ∈ B, ¬p ≤ Space.mk n y}

private theorem avoids_upper (n : ℕ) (B : Set C) : IsUpperSet (avoids n B) :=
  fun _ _ h hp y hy g ↦ hp y hy (h.trans g)

private theorem avoids_open (n : ℕ) {B : Set C} (hc : IsClosed B) : IsOpen (avoids n B) := by
  apply open_of_cuts (avoids_upper _ _)
  intro m x hx
  have closed : IsClosed {a : C × C | Space.mk m a.1 ≤ ⟨n, a.2⟩ ∧ a.2 ∈ B} :=
    (isClosed_le m n).inter (hc.preimage continuous_snd)
  have hm : endCode (centre x) ∉ Prod.fst '' {a : C × C |
      Space.mk m a.1 ≤ ⟨n, a.2⟩ ∧ a.2 ∈ B} := by
    rintro ⟨⟨z, y⟩, ⟨h, hy⟩, he⟩
    change z = _ at he
    subst z
    exact hx _ hy h
  obtain ⟨k, hk⟩ := ((tendsto_cut x).eventually
    ((closed.isCompact.image continuous_fst).isClosed.isOpen_compl.eventually_mem hm)).exists
  exact ⟨k, fun y hy h ↦ hk ⟨(_, y), ⟨h, hy⟩, rfl⟩⟩

private theorem avoid_part_open (n : ℕ) {i : Option ℕ} {B : Set C} (hB : B ⊆ part i) :
    IsOpen ({p : Space | p.level ≤ n} ∩ avoids n B) := by
  refine open_of_cuts (fun _ _ h hp ↦ ⟨(level_le h).trans hp.1, avoids_upper _ _ h hp.2⟩) ?_
  rintro m x ⟨hle, hx⟩
  change m ≤ n at hle
  rcases hle.eq_or_lt with rfl | hlt
  · by_contra h
    have aux (k : ℕ) : ∃ y ∈ B, Space.mk m (cut k x) ≤ ⟨m, y⟩ := by
      by_contra! hn
      exact h ⟨k, Nat.le_refl m, hn⟩
    obtain ⟨y, hy, h0⟩ := aux 0
    apply hx y hy
    apply (end_lub m x).2
    rintro _ ⟨k, rfl⟩
    obtain ⟨z, hz, hk⟩ := aux k
    have he := unique_of_mem (hB hy) (hB hz) (le_same_iff.mp h0)
      (le_same_iff.mp ((cut_mono m x (Nat.zero_le k)).trans hk))
    exact he.symm ▸ hk
  exact ⟨0, hlt.le, fun _ _ h ↦ hlt.not_ge (level_le h)⟩

private theorem closed_cylinder (x : C) (k : ℕ) : IsClosed (cylinder x k) := by
  have eq : cylinder x k = ⋂ i, ⋂ _ : i < k, {y : C | y i = x i} := by
    ext y
    simp
  rw [eq]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply _) continuous_const

private theorem find_avoid {n : ℕ} {x : C} {p : Space} (h : ¬ p ≤ Space.mk n x) :
    ∃ k, p ∈ avoids n (cylinder x k) := by
  have hc : IsClosed {y : C | p ≤ Space.mk n y} :=
    (isClosed_le p.level n).preimage (continuous_const.prodMk continuous_id)
  obtain ⟨k, hk⟩ := exists_disjoint_cylinder hc h
  exact ⟨k, fun _ hy hle ↦ disjoint_left.mp hk hle hy⟩

private theorem discrete_part {K : Set Space} (hc : IsCompact K) {n : ℕ} {i : Option ℕ}
    {B : Set C} (hb : B ⊆ part i) (hk : B ⊆ Space.mk n ⁻¹' K)
    (ht : ∀ x ∈ B, ∀ p ∈ K, n < p.level → ¬p ≤ Space.mk n x) :
    IsDiscrete B := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  let W := {p : Space | p.level ≤ n} ∩ avoids n (B \ {x})
  let U (k : ℕ) := W ∪ avoids n (cylinder x k)
  have ho (k : ℕ) : IsOpen (U k) :=
    (avoid_part_open n (sdiff_subset.trans hb)).union (avoids_open n (closed_cylinder _ _))
  have hcov : K ⊆ ⋃ k, U k := by
    rintro ⟨m, z⟩ hz
    by_cases h : Space.mk m z ≤ Space.mk n x
    · have hle : m ≤ n := le_of_not_gt fun hl ↦ ht x hx _ hz hl h
      obtain rfl := le_antisymm hle (level_le h)
      refine mem_iUnion.mpr ⟨0, .inl ⟨hle, ?_⟩⟩
      rintro y ⟨hy, hne⟩ h'
      exact hne (unique_of_mem (hb hy) (hb hx) (le_same_iff.mp h') (le_same_iff.mp h))
    obtain ⟨k, ha⟩ := find_avoid h
    exact mem_iUnion.mpr ⟨k, .inr ha⟩
  have hmono : Monotone U :=
    fun _ _ h ↦ union_subset_union_right W (fun _ hp y hy ↦ hp y (cylinder_anti x h hy))
  obtain ⟨k, hsub⟩ := hc.elim_directed_cover U ho hcov hmono.directed_le
  refine ⟨cylinder x k, isOpen_cylinder (fun _ ↦ Bool) _ _, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨self_mem_cylinder _ _, hx⟩)⟩
  rintro y ⟨hy, hyb⟩
  rcases hsub (hk hyb) with h | h
  · exact not_not.mp fun hne ↦ h.2 y ⟨hyb, hne⟩ le_rfl
  exact False.elim (h _ hy le_rfl)

private theorem countable_level {K : Set Space} (hc : IsCompact K) (n : ℕ)
    (ha : {p ∈ K | n < p.level}.Countable) : {p ∈ K | n ≤ p.level}.Countable := by
  let T := ⋃ p ∈ {p ∈ K | n < p.level}, {x : C | p ≤ Space.mk n x}
  have hT : T.Countable := ha.biUnion fun p _ ↦ countable_above _ p
  let B (i : Option ℕ) := {x ∈ part i | Space.mk n x ∈ K ∧ x ∉ T}
  have hB (i) : (B i).Countable := by
    have hd : IsDiscrete (B i) := discrete_part hc (fun _ h ↦ h.1)
      (fun _ h ↦ h.2.1) fun _ hx p hp hn hle ↦
        hx.2.2 (mem_iUnion₂.mpr ⟨p, ⟨hp, hn⟩, hle⟩)
    have hl : IsLindelof (B i) := isLindelof_iff_lindelofSpace.mpr inferInstance
    exact hl.countable_of_isDiscrete hd
  refine (ha.union ((hT.union (countable_iUnion hB)).image (Space.mk n))).mono ?_
  rintro ⟨m, x⟩ ⟨hx, hn⟩
  change n ≤ m at hn
  rcases hn.eq_or_lt with rfl | h
  · refine .inr ⟨x, ?_, rfl⟩
    by_cases hx' : x ∈ T
    · exact .inl hx'
    obtain ⟨i, hi⟩ := mem_part x
    exact .inr (mem_iUnion.mpr ⟨i, hi, hx, hx'⟩)
  exact .inl ⟨hx, h⟩

/-- Compact sets have only countably many points. -/
theorem countable_compact {K : Set Space} (hc : IsCompact K) : K.Countable := by
  let U (n : ℕ) := {p : Space | p.level ≤ n}
  have hmono : Monotone U := fun _ _ h _ hp ↦ le_trans hp h
  obtain ⟨n, hn⟩ := hc.elim_directed_cover U initial_open
    (fun p _ ↦ mem_iUnion.mpr ⟨p.level, Nat.le_refl p.level⟩) hmono.directed_le
  have aux (i : ℕ) : {p ∈ K | n - i ≤ p.level}.Countable := by
    induction i with
    | zero =>
      simp only [Nat.sub_zero]
      apply countable_level hc
      exact countable_empty.mono fun p h ↦ (h.2.not_ge (hn h.1)).elim
    | succ i ih =>
      apply countable_level hc
      apply ih.mono
      rintro p ⟨hp, hl⟩
      exact ⟨hp, by omega⟩
  apply (aux n).mono
  intro p hp
  exact ⟨hp, by omega⟩

/-- A single level has cardinality continuum. -/
theorem uncountable : ¬Countable Space := by
  intro h
  have hinj : Function.Injective (Space.mk 0) := fun _ _ he ↦ congrArg Space.val he
  have := hinj.countable
  obtain ⟨f, hf⟩ := exists_surjective_nat C
  obtain ⟨n, hn⟩ := hf (fun i ↦ !(f i i))
  have he := congrFun hn n
  cases hfn : f n n <;> simp [hfn] at he

/-- No countable family of compact sets suffices to cover the tower. -/
theorem not_sigma_compact : ¬SigmaCompactSpace Space := by
  intro h
  obtain ⟨K, hc, he⟩ := SigmaCompactSpace.exists_compact_covering (X := Space)
  have hu := countable_iUnion fun i ↦ countable_compact (hc i)
  rw [he] at hu
  exact uncountable (countable_univ_iff.mp hu)

end TopologyByExample.ScottTower
