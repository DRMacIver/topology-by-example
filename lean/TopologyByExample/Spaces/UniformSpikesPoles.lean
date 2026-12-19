/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformSpikes
public import Mathlib.Topology.Separation.Connected

/-!
# Recognising the poles of the metric hedgehog

A compact set of nonpoles meets only finitely many arms.
At a pole, arbitrarily nearby levels meet every arm. Consequently
the poles are precisely the points without compact neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.UniformSpikes

open Filter

variable (J : Type) (s : Bool)

/-- The levels which collapse. -/
def poles := {x : Space J s | width s (height J s x) = 0}

theorem finite_arms {K : Set (Space J s)} (hk : IsCompact K)
    (hp : ∀ x ∈ K, x ∉ poles J s) : {j | ∃ t, arm J s j t ∈ K}.Finite := by
  have hs : K ⊆ ⋃ j, strip J s j := by
    intro x hx
    obtain ⟨j, t, rfl⟩ := exists_arm J s x
    exact mem_iUnion.mpr ⟨j, (mem_strip _ _ _ _ _).mpr ⟨rfl, hp _ hx⟩⟩
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover _ (open_strip J s) hs
  refine F.finite_toSet.subset ?_
  rintro j ⟨t, ht⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hf ht)
  obtain ⟨his, hix⟩ := mem_iUnion.mp hi
  rw [((mem_strip _ _ _ _ _).mp hix).1]
  exact his

variable [Infinite J]

theorem no_compact {x : Space J s} (hx : x ∈ poles J s) {K : Set (Space J s)}
    (hk : IsCompact K) (hm : K ∈ 𝓝 x) : False := by
  obtain ⟨j, t, rfl⟩ := exists_arm J s x
  have hu := uniform_pole J s j hx hm
  obtain ⟨r, hr, hn⟩ := (infinite_of_mem_nhds _ hu).exists_notMem_finite
    ((finite_singleton (0 : I)).insert 1)
  have hw : width s r ≠ 0 := by
    intro h
    rcases (width_zero _ _).mp h with rfl | ⟨-, rfl⟩ <;> simp at hn
  let L := K ∩ height J s ⁻¹' {r}
  have hl : IsCompact L := hk.inter_right
    (isClosed_singleton.preimage (continuous_height J s))
  have hf := finite_arms J s hl (by
    intro y hy
    have he : height J s y = r := hy.2
    change width s (height J s y) ≠ 0
    rwa [he])
  exact infinite_univ (hf.subset (fun i _ ↦ ⟨r, hr i, rfl⟩))

theorem noncompact : ¬CompactSpace (Space J s) := by
  intro h
  have hp : axis J s 0 ∈ poles J s := (width_zero _ _).mpr (Or.inl rfl)
  exact no_compact J s hp isCompact_univ univ_mem

theorem preserves (f : Space J s ≃ₜ Space J s) : MapsTo f (poles J s) (poles J s) := by
  intro x hx
  by_contra hn
  obtain ⟨i, t, he⟩ := exists_arm J s (f x)
  have hm : f x ∈ strip J s i := by
    rw [← he] at hn ⊢
    exact (mem_strip _ _ _ _ _).mpr ⟨rfl, hn⟩
  apply no_compact J s hx ((isCompact_range (continuous_arm J s i)).image f.symm.continuous)
  have hh := ((open_strip J s i).preimage f.continuous).mem_nhds hm
  exact mem_of_superset hh fun y hy ↦
    ⟨f y, ⟨_, arm_of_mem J s hy⟩, f.symm_apply_apply y⟩

omit [Infinite J] in
theorem finite_poles [Nonempty J] : (poles J s).Finite := by
  refine (((finite_singleton (axis J s 0)).insert (axis J s 1))).subset ?_
  intro x hx
  obtain ⟨j, t, rfl⟩ := exists_arm J s x
  have ht : width s t = 0 := hx
  rcases (width_zero _ _).mp ht with rfl | ⟨-, rfl⟩
  · exact Or.inr (collapse J s j _ ht)
  exact Or.inl (collapse J s j _ ht)

theorem fixed : HomeomorphismFixedPointProperty (Space J false) := by
  constructor
  intro h
  let x := axis J false 0
  refine ⟨x, ?_⟩
  have hp := preserves J false h
    (show x ∈ poles J false from (width_zero _ _).mpr (Or.inl rfl))
  obtain ⟨j, t, ht⟩ := exists_arm J false (h x)
  rw [← ht] at hp
  have hz : t = 0 := hp
  subst t
  exact ht.symm.trans (collapse J false j _ hp)

theorem not_open : ¬OpenOrbitsSpace (Space J s) := by
  intro h
  let x := axis J s 0
  have hi := infinite_of_mem_nhds x ((h.out x).mem_nhds ⟨Homeomorph.refl _, rfl⟩)
  apply hi
  apply (finite_poles J s).subset
  rintro _ ⟨g, rfl⟩
  exact preserves J s g (show x ∈ poles J s from (width_zero _ _).mpr (Or.inl rfl))

theorem not_cdh [SeparableSpace (Space J s)] : ¬CountableDenseHomogeneousSpace (Space J s) := by
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (Space J s)
  let W := D \ poles J s
  have hw : Dense W := hd.sdiff_finite (finite_poles J s)
  have hc' : W.Countable := hc.mono sdiff_subset
  let x := axis J s 0
  obtain ⟨g, hg⟩ := h.out (insert x W) W (hc'.insert x) (hw.mono (subset_insert _ _)) hc' hw
  have hm : g x ∈ W := hg ▸ mem_image_of_mem g (mem_insert x W)
  exact hm.2 (preserves J s g (show x ∈ poles J s from (width_zero _ _).mpr (Or.inl rfl)))

end TopologyByExample.UniformSpikes
