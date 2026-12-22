/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
import Mathlib.Topology.Order.IsLocallyClosed
public import TopologyByExample.Spaces.LeafBundle005
public import TopologyByExample.Theorems.PointGames

/-!
# Radiality and compact subsets of the cocountable hedgehog

At the centre a set accumulating on countably many spines must approach zero
along one spine. Uncountably many occupied spines give a convergent well-ordered
net, although the endpoints alone already evade all compact tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatW2CocountableHedgehog

/-- The centre belongs to the hedgehog. -/
theorem nonempty : Nonempty Hedgehog := ⟨.center⟩

/-- Points of the hedgehog can be joined by an injective path. -/
theorem injective_paths : InjectivelyPathConnectedSpace Hedgehog := by
  have h := injectivelyPathConnectedSpace_starNhd ∅ (fun _ ↦ 1)
  have he : starNhd ∅ (fun _ ↦ 1) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    cases x with
    | center => exact Or.inl rfl
    | spine i t => exact Or.inr ⟨i, t, rfl, Or.inl (notMem_empty _)⟩
  rw [he] at h
  exact injectivelyPathConnectedSpace_of_homeomorph (Homeomorph.Set.univ _) h

/-- Uncountably many occupied spines give a transfinite sequence to the centre. -/
private theorem approach {A : Set Hedgehog} (C : Set OmegaOne)
    (hc : ¬C.Countable) (ha : ∀ i : C, ∃ t, Hedgehog.spine i.val t ∈ A) :
    ∃ f : C → Hedgehog, (∀ i, f i ∈ A) ∧ Tendsto f atTop (𝓝 Hedgehog.center) := by
  choose t ht using ha
  refine ⟨fun i ↦ Hedgehog.spine i.val (t i), ht, tendsto_nhds.mpr ?_⟩
  intro U hu hx
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hu.2 hx).1
  obtain ⟨i, hi, hi'⟩ := Set.not_subset.mp
    (show ¬ C ⊆ Iic b from fun h ↦ hc ((OmegaOne.countable_Iic b).mono h))
  exact (eventually_ge_atTop (⟨i, hi⟩ : C)).mono fun j hj ↦
    by_contra fun hn ↦ hi' (le_trans (show i ≤ j.val from hj) (hb ⟨t j, hn⟩))

/-- The hedgehog is radial even at the centre. -/
theorem radial : RadialSpace Hedgehog := by
  constructor
  intro A x hx
  by_cases h : x ∈ A
  · exact exists_wellOrdered_subset_of_net (f := fun _ : ℕ ↦ x) (fun _ ↦ h) tendsto_const_nhds
  cases x with
  | spine i t =>
    have ht : t ∈ closure (Hedgehog.spine i ⁻¹' A) := by
      refine mem_closure_iff.mpr fun U hu htu ↦ ?_
      obtain ⟨_, ⟨z, hz, rfl⟩, hzA⟩ := mem_closure_iff.mp hx _ (isOpen_spine_image i hu)
        (mem_image_of_mem _ htu)
      exact ⟨z, hz, hzA⟩
    obtain ⟨u, hu, ht'⟩ := mem_closure_iff_seq_limit.mp ht
    exact exists_wellOrdered_subset_of_net (f := Hedgehog.spine i ∘ u) hu
      (((continuous_spine i).tendsto t).comp ht')
  | center =>
    let C := {i : OmegaOne | ∃ t, Hedgehog.spine i t ∈ A}
    by_cases hc : C.Countable
    · have near : ∃ i : OmegaOne, ∀ ε > (0 : ℝ),
          ∃ t : Ioc (0 : ℝ) 1, t.val < ε ∧ Hedgehog.spine i t ∈ A := by
        by_contra! hn
        choose ε hε he using hn
        obtain ⟨x, hx', hxA⟩ := mem_closure_iff.mp hx _ (isOpen_starNhd hc hε) (Or.inl rfl)
        rcases hx' with rfl | ⟨i, t, rfl, hi | hi⟩
        · exact h hxA
        · exact hi ⟨t, hxA⟩
        · exact he i t hi hxA
      obtain ⟨i, hi⟩ := near
      let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
      choose t ht ha using fun n ↦ hi (r n) (by unfold r; positivity)
      refine exists_wellOrdered_subset_of_net (f := fun n ↦ Hedgehog.spine i (t n)) ha
        (tendsto_nhds.mpr fun U hu hx' ↦ ?_)
      obtain ⟨ε, hε, he⟩ := (hu.2 hx').2 i
      have hr : Tendsto r atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
      exact (hr.eventually (gt_mem_nhds hε)).mono fun n hn ↦ he _ ((ht n).trans hn)
    · have : Nonempty C := Set.nonempty_coe_sort.mpr (by
        by_contra hn
        exact hc ((Set.not_nonempty_iff_eq_empty.mp hn) ▸ countable_empty))
      obtain ⟨f, hf, ht⟩ := approach C hc (fun i ↦ i.property)
      exact exists_wellOrdered_subset_of_net hf ht

/-- The endpoints meet every compact subset in a finite set but accumulate at the centre. -/
theorem not_coherent : ¬CompactlyCoherentSpace Hedgehog := by
  intro h
  have hc : IsClosed (range spineEnd) := by
    refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun K hk ↦ Set.Finite.isClosed ?_
    refine (((finite_spineEnd_inter_isCompact hk).image spineEnd).preimage
      Subtype.val_injective.injOn).subset ?_
    rintro x ⟨i, hi⟩
    exact ⟨i, show spineEnd i ∈ K from hi.symm ▸ x.property, hi⟩
  have hn : Hedgehog.center ∉ range spineEnd := by
    rintro ⟨i, hi⟩
    exact center_ne_spine hi.symm
  refine not_countable_univ ((hc.isOpen_compl.2 hn).1.mono fun i _ ↦ ?_)
  exact ⟨⟨1, zero_lt_one, le_rfl⟩, fun h ↦ h (mem_range_self i)⟩

/-- Once a marked point leaves the centre, play compact neighbourhoods on its spine. -/
theorem strongly_choquet : StronglyChoquetSpace Hedgehog := by
  refine StronglyChoquetSpace.compact_part ({Hedgehog.center}ᶜ) id Function.injective_id.injOn
    (fun x hx ↦ ?_) (fun x hx U hu ↦ ?_)
  · have h : x = Hedgehog.center := not_not.mp hx
    refine Filter.mem_of_superset univ_mem fun y _ ↦ ?_
    by_cases hy : y = Hedgehog.center
    · exact Or.inl (hy.trans h.symm)
    · exact Or.inr hy
  cases x with
  | center => exact (hx rfl).elim
  | spine i t =>
    have : LocallyCompactSpace (Ioc (0 : ℝ) 1) := isLocallyClosed_Ioc.locallyCompactSpace
    have ho : IsOpenMap (Hedgehog.spine i) := fun _ h ↦ isOpen_spine_image _ h
    obtain ⟨V, hv, hm, hs⟩ := exists_compact_subset isOpen_interior
      (mem_interior_iff_mem_nhds.mpr ((continuous_spine i).continuousAt.preimage_mem_nhds hu))
    refine ⟨Hedgehog.spine i '' V, ho.image_mem_nhds (mem_interior_iff_mem_nhds.mp hm),
      image_subset_iff.mpr (hs.trans interior_subset), ?_, ?_⟩
    · rintro _ ⟨_, -, rfl⟩ h
      exact center_ne_spine (Eq.symm h)
    · simpa using hv.image (continuous_spine i)

end TopologyByExample.SatW2CocountableHedgehog
