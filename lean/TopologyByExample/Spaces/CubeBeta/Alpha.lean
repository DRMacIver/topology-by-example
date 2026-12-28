/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Core
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The α₄ property of the space of clopen tests

At a limit of an infinite convergent set every neighbourhood covers
cofinitely many points outside the core. Hence for the α₄ selection one
can either use those points alone, or work entirely within the core.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.CubeBeta

open Space

variable {K L : Type} [TopologicalSpace K] {D : Diagram K L}

private theorem off_core (D : Diagram K L) (G : Finset L) :
    ((range (inside D))ᶜ \ wing D G).Finite := by
  have h : ((leaf '' (G : Set L) ∪ joint '' (G : Set L)) : Set (Space D)).Finite :=
    (G.finite_toSet.image _).union (G.finite_toSet.image _)
  refine h.subset ?_
  rintro (⟨⟩ | ⟨⟩ | l | l | x) ⟨hz, hn⟩
  · exact (hn (hub_mem _ _)).elim
  · exact (hn (tip_mem _ _)).elim
  · exact Or.inl ⟨l, not_not.mp (mt leaf_mem.mpr hn), rfl⟩
  · exact Or.inr ⟨l, not_not.mp (mt joint_mem.mpr hn), rfl⟩
  exact (hz (mem_range_self _)).elim

private theorem converges_off {y : Space D} {T : Set (Space D)} (ht : T.Infinite)
    (hc : Alpha.Converges y T) : Alpha.Converges y (range (inside D))ᶜ := by
  intro U hu
  obtain ⟨G, hg, hs⟩ := nhds_basis hu
  have hne : ¬(basic y G).Finite := by
    intro h
    have hf := hc _ ((open_basic _ _).mem_nhds hg)
    exact ht ((hf.union h).subset fun z hz ↦ by
      by_cases he : z ∈ basic y G
      · exact Or.inr he
      exact Or.inl ⟨hz, he⟩)
  have hw : basic y G = wing D G := by
    cases y with
    | tip | core _ => rfl
    | _ => exact (hne (by simp [basic, fork])).elim
  rw [hw] at hs
  exact (off_core D G).subset fun _ h ↦ ⟨h.1, fun he ↦ h.2 (hs he)⟩

theorem alpha_four [CompactSpace K] [Nonempty L] (D : Diagram K L)
    (ha : Alpha.Space .four K) : Alpha.Space .four (Space D) := by
  constructor
  intro z S hs _
  let C := range (inside D)
  let s := {n | (S n \ C).Infinite}
  by_cases hin : s.Infinite
  · let A := (⋃ n, S n) \ C
    obtain ⟨n, hn⟩ := hin.nonempty
    have hc := converges_off (hs 0).2.1 (hs 0).2.2
    refine ⟨A, sdiff_subset, (countable_iUnion (fun n ↦ (hs n).1)).mono sdiff_subset,
      Set.Infinite.mono ?_ hn, fun U hu ↦ (hc _ hu).subset ?_, hin.mono ?_⟩
    · exact fun _ h ↦ ⟨mem_iUnion_of_mem n h.1, h.2⟩
    · exact fun _ h ↦ ⟨h.1.2, h.2⟩
    intro m hm
    obtain ⟨p, hp, hp'⟩ := Set.Infinite.nonempty hm
    exact ⟨p, hp, mem_iUnion_of_mem m hp, hp'⟩
  have hf : s.Finite := not_not.mp hin
  obtain ⟨N, hn⟩ := hf.bddAbove
  let j := fun n ↦ N + 1 + n
  have hi (n) : (S (j n) ∩ C).Infinite := by
    have hne : j n ∉ s := fun h ↦ (show N < j n by unfold j; omega).not_ge (hn h)
    have hfin : (S (j n) \ C).Finite := not_not.mp hne
    intro h
    exact (hs _).2.1 ((hfin.union h).subset fun z hz ↦ by
      by_cases he : z ∈ C
      · exact Or.inr ⟨hz, he⟩
      exact Or.inl ⟨hz, he⟩)
  have hz : z ∈ C := by
    by_contra h
    exact hi 0 (((hs (j 0)).2.2 _ ((closed_core D).isOpen_compl.mem_nhds h)).subset
      fun _ he ↦ ⟨he.1, fun hn ↦ hn he.2⟩)
  obtain ⟨x, rfl⟩ := hz
  let T := fun n ↦ inside D ⁻¹' S (j n)
  have ht (n) : (T n).Countable ∧ (T n).Infinite ∧ Alpha.Converges x (T n) := by
    refine ⟨(hs _).1.preimage (embedding D).injective, ?_, ?_⟩
    · intro h
      have h' := h.image (inside D)
      unfold T at h'
      rw [image_preimage_eq_inter_range] at h'
      exact hi n h'
    intro U hu
    rw [(embedding D).isInducing.nhds_eq_comap] at hu
    obtain ⟨V, hv, hv'⟩ := mem_comap.mp hu
    exact (((hs (j n)).2.2 _ hv).preimage (embedding D).injective.injOn).subset
      fun _ h ↦ ⟨h.1, fun he ↦ h.2 (hv' he)⟩
  obtain ⟨A, hA, hc, hiA, htA, hk⟩ := ha.out x T ht (by simp)
  refine ⟨inside D '' A, ?_, hc.image _, hiA.image (embedding D).injective.injOn, ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hA hp)
    exact mem_iUnion_of_mem (j n) hn
  · intro U hu
    refine ((htA _ ((continuous_inside D).continuousAt.preimage_mem_nhds hu)).image
      (inside D)).subset ?_
    rintro _ ⟨⟨p, hp, rfl⟩, hn⟩
    exact ⟨p, ⟨hp, hn⟩, rfl⟩
  change {n | (T n ∩ A).Nonempty}.Infinite at hk
  have hj : Injective j := fun _ _ he ↦ Nat.add_left_cancel he
  refine (hk.image hj.injOn).mono ?_
  rintro _ ⟨n, ⟨p, hp, hp'⟩, rfl⟩
  exact ⟨_, hp, mem_image_of_mem _ hp'⟩

theorem alpha_four_iff [CompactSpace K] [Nonempty L] (D : Diagram K L) :
    Alpha.Space .four (Space D) ↔ Alpha.Space .four K :=
  ⟨fun _ ↦ Alpha.of_embedding (embedding D), alpha_four D⟩

end TopologyByExample.CubeBeta
