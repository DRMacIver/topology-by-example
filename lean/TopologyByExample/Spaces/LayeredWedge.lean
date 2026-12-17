/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NetworkWedge
public import TopologyByExample.Spaces.FanWedge
public import TopologyByExample.Operators.Sum

/-!
# Wedges with countably many layers

At the common point require all sufficiently high layers of arms, with countably
many arms excepted. The tails make the point a Gδ while the countable exceptions
prevent countable tightness. Away from the tip the arms are disjoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.LayeredWedge
open ExceptionWedge ExceptionWedge.Space

variable {X Y I : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem perfect [NormalSpace Y] [PerfectlyNormalSpace X]
    {f : X → Y} (hf : IsOpenEmbedding f) {p : Y} (he : range f = {p}ᶜ)
    (hp : IsGδ ({p} : Set Y)) : PerfectlyNormalSpace Y where
  closed_gdelta S hs := by
    have hg : IsGδ (S ∩ range f) := by
      rw [← image_preimage_eq_inter_range]
      obtain ⟨u, hu, e⟩ := (hs.preimage hf.continuous).isGδ.eq_iInter_nat
      rw [e, hf.injective.injOn.image_iInter_eq]
      exact IsGδ.iInter_of_isOpen fun n ↦ hf.isOpenMap _ (hu n)
    rw [he] at hg
    by_cases h : p ∈ S
    · rw [show S = (S ∩ {p}ᶜ) ∪ {p} by grind]
      exact hg.union hp
    · rwa [inter_eq_left.mpr (show S ⊆ {p}ᶜ by grind)] at hg

private theorem para [RegularSpace Y] [ParacompactSpace X]
    {f : X → Y} (hf : IsOpenEmbedding f) {p : Y} (he : range f = {p}ᶜ) :
    ParacompactSpace Y where
  locallyFinite_refinement α u ho hc := by
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hc p
    obtain ⟨K, hk, hcl, sub⟩ := exists_mem_nhds_isClosed_subset ((ho i).mem_nhds hi)
    obtain ⟨v, vo, vc, vl, vs⟩ := precise_refinement (fun j ↦ f ⁻¹' u j)
      (fun j ↦ (ho j).preimage hf.continuous) (by rw [← preimage_iUnion, hc, preimage_univ])
    let w (j : α) := f '' v j \ K
    have hw : LocallyFinite w := by
      intro y
      by_cases h : y = p
      · subst y
        refine ⟨K, hk, finite_empty.subset ?_⟩
        rintro j ⟨z, ⟨_, hz⟩, hzk⟩
        exact (hz hzk).elim
      obtain ⟨x, rfl⟩ := (show y ∈ range f by rw [he]; exact h)
      obtain ⟨t, ht, fin⟩ := vl x
      refine ⟨f '' t, hf.isOpenMap.image_mem_nhds ht, fin.subset ?_⟩
      rintro j ⟨_, ⟨⟨z, hz, rfl⟩, _⟩, hzt⟩
      exact ⟨z, hz, hf.injective.mem_set_image.mp hzt⟩
    refine ⟨Option α, Option.elim' (u i) w, ?_, ?_, hw.option_elim' _, ?_⟩
    · rintro (_ | j)
      · exact ho i
      · exact (hf.isOpenMap _ (vo j)).sdiff hcl
    · apply iUnion_eq_univ_iff.mpr
      intro y
      by_cases h : y ∈ K
      · exact ⟨none, sub h⟩
      have hy : y ≠ p := fun e ↦ h (e.symm ▸ mem_of_mem_nhds hk)
      obtain ⟨x, rfl⟩ := (show y ∈ range f by rw [he]; exact hy)
      obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp vc x
      exact ⟨some j, mem_image_of_mem _ hj, h⟩
    · rintro (_ | j)
      · exact ⟨i, Subset.rfl⟩
      · exact ⟨j, sdiff_subset.trans (image_subset_iff.mpr (vs j))⟩

/-- Arbitrary countable exceptions are allowed within the tail of layers. -/
def policy (I : Type) : Policy (I × ℕ) where
  filter := comap Prod.snd atTop ⊓ cocountable
  avoid i := mem_of_superset (inter_mem_inf (univ_mem : univ ∈ comap Prod.snd atTop)
    (show {i}ᶜ ∈ cocountable from mem_cocountable.mpr (by simp))) fun _ h ↦ h.2

instance [Uncountable I] : (policy I).filter.NeBot := by
  apply neBot_iff.mpr
  intro h
  obtain ⟨s, hs, t, ht, e⟩ := mem_inf_iff.mp (show (∅ : Set (I × ℕ)) ∈
    comap Prod.snd atTop ⊓ cocountable by change ∅ ∈ (policy I).filter; rw [h]; trivial)
  obtain ⟨u, hu, sub⟩ := mem_comap.mp hs
  obtain ⟨n, hn⟩ := mem_atTop_sets.mp hu
  have hc := (mem_cocountable.mp ht).image Prod.fst
  apply not_countable_univ (α := I)
  apply hc.mono
  intro i _
  refine ⟨(i,n), fun hi ↦ ?_, rfl⟩
  exact (show (i,n) ∈ (∅ : Set (I × ℕ)) from e.symm ▸
    (show (i,n) ∈ s ∩ t from ⟨sub (hn n le_rfl), hi⟩))

/-- The wedge with the layered filter at its tip. -/
abbrev Wedge (I : Type) {X : Type} (x : X) := Space (I × ℕ) (policy I) x

variable {x : X}

theorem not_tight [Uncountable I] [Nontrivial X] [T1Space X] :
    ¬CountablyTightSpace (Wedge I x) :=
  not_tight_of_filter inf_le_right

instance [MetrizableSpace X] : ParacompactSpace (Wedge I x) := by
  obtain ⟨_, hf, he⟩ := punctured (c := policy I) (x := x)
  have : ParacompactSpace {y : X // y ≠ x} :=
    paracompactSpace_of_pseudoMetrizableSpace (X := ↥({x}ᶜ : Set X))
  exact para hf he

private theorem tip_gdelta [MetrizableSpace X] : IsGδ ({tip} : Set (Wedge I x)) := by
  obtain ⟨u, ho, he⟩ := (isClosed_singleton (x := x)).isGδ.eq_iInter_nat
  let v (n : ℕ) : Set (Wedge I x) := {z | match z with
    | tip => True
    | pt i y => n ≤ i.2 ∨ y.val ∈ ⋂ k ≤ n, u k}
  have hx (n) : x ∈ u n := mem_iInter.mp (he ▸ mem_singleton x) n
  have hv (n : ℕ) : IsOpen (v n) := by
    constructor
    · intro i
      have heq : arm i ⁻¹' v n = if n ≤ i.2 then univ else ⋂ k ≤ n, u k := by
        ext y
        by_cases hy : y = x
        · subst y
          split <;> simp [v, arm, hx]
        · by_cases h : n ≤ i.2 <;> simp [arm, v, hy, h]
      rw [heq]
      split
      · exact isOpen_univ
      · simpa using isOpen_biInter_finset (s := Finset.Iic n) (fun k _ ↦ ho k)
    · intro _
      have ht : ∀ᶠ i in (policy I).filter, n ≤ i.2 :=
        (tendsto_comap.mono_left inf_le_left).eventually (eventually_ge_atTop n)
      refine ht.mono fun i hi y ↦ ?_
      by_cases h : y = x <;> simp [arm, v, h, hi]
  refine isGδ_iff_eq_iInter_nat.mpr ⟨v, hv, ?_⟩
  ext z
  cases z with
  | tip => simp [v]
  | pt i y =>
    simp only [mem_singleton_iff, reduceCtorEq, mem_iInter, v, mem_ofPred_eq, false_iff]
    intro h
    have htail (n : ℕ) (hn : i.2 < n) := (h n).resolve_left hn.not_ge
    exact y.property (show y.val ∈ ({x} : Set X) by
      rw [he]
      exact mem_iInter.mpr fun n ↦ htail (n + i.2 + 1) (by omega) n (by omega))

instance [MetrizableSpace X] : PerfectlyNormalSpace (Wedge I x) := by
  obtain ⟨_, hf, he⟩ := punctured (c := policy I) (x := x)
  have : PerfectlyNormalSpace {y : X // y ≠ x} :=
    inferInstanceAs (PerfectlyNormalSpace ↥({x}ᶜ : Set X))
  exact perfect hf he tip_gdelta

omit [TopologicalSpace X] in
theorem cardinality [Infinite I] [Nontrivial X] (h : #X ≤ #I) :
    #(Wedge I x) = #I := by
  have he : #(I × ℕ) = #I := by
    rw [mk_prod, lift_id, lift_id, mk_nat, mul_aleph0_eq (aleph0_le_mk I)]
  exact (card (by rw [he]; exact h)).trans he

theorem size [Infinite I] (b : Bool) (h : 𝔠 ≤ #I) : #(Wedge I (origin b)) = #I :=
  cardinality (cardinal_mk_le_continuum_of_secondCountable_t0.trans h)

end TopologyByExample.LayeredWedge
