/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicityComparisons
public import TopologyByExample.Theorems.DiscreteCovers
import all TopologyByExample.Theorems.BasisMultiplicityComponents

/-!
# A σ-disjoint basis on a σ-discrete space

Shrink the basic neighbourhoods assigned to centres in one discrete
layer so that their intersection graph has countable components.
Number each component separately to obtain disjoint families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

open HasLocallyCountableBase in
private theorem sigmaDisjoint_of_star_countable {ι : Type*} [Countable ι] [Nonempty ι]
    (C : ι → Set (Set X)) (hb : IsTopologicalBasis (⋃ i, C i))
    (hc : ∀ i, ∀ A ∈ C i, {D ∈ C i | (D ∩ A).Nonempty}.Countable) :
    HasSigmaDisjointBase X := by
  choose! f hf using fun S : Set (Set X) ↦
    fun hs : S.Countable ↦ countable_iff_exists_injOn.mp hs
  obtain ⟨p, hp⟩ := exists_surjective_nat (ι × ℕ)
  let c (i : ι) (A : Set X) := f (component (C i) A) A
  let B (n : ℕ) := {A ∈ C (p n).1 | c (p n).1 A = (p n).2}
  have he : (⋃ n, B n) = ⋃ i, C i := by
    ext A
    constructor
    · intro h
      obtain ⟨n, hn, -⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨_, hn⟩
    · intro h
      obtain ⟨i, hi⟩ := mem_iUnion.mp h
      obtain ⟨n, hn⟩ := hp (i, c i A)
      refine mem_iUnion.mpr ⟨n, ?_⟩
      unfold B
      rw [hn]
      exact ⟨hi, rfl⟩
  refine ⟨B, ?_, he.symm ▸ hb⟩
  rintro n A ⟨ha, han⟩ D ⟨hd, hdn⟩ hne
  refine disjoint_left.mpr fun x hx hy ↦ hne ?_
  have h := component_eq ha hd ⟨x, hx, hy⟩
  unfold c at han hdn
  rw [h] at han
  exact hf _ (countable_component (hc _) hd) (h ▸ self_mem _ A) (self_mem _ D)
    (han.trans hdn.symm)

/-- A σ-locally countable basis on a σ-discrete space admits a σ-disjoint replacement. -/
theorem HasSigmaLocallyCountableBase.sigmaDisjoint [SigmaDiscreteSpace X]
    (h : HasSigmaLocallyCountableBase X) : HasSigmaDisjointBase X := by
  have := h.pointCountable.firstCountable
  obtain ⟨B, hb, hc⟩ := h
  obtain ⟨D, he, hd⟩ := SigmaDiscreteSpace.out (X := X)
  choose d hx using fun x : X ↦ mem_iUnion.mp (he.symm.subset (mem_univ x))
  choose U hu hbase using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  have basic (x : X) (k : ℕ) :
      ∃ n V, V ∈ B n ∧ x ∈ V ∧ V ⊆ U x k ∧ ∀ y ∈ V, y ∈ D (d x) → y = x := by
    obtain ⟨O, ho, hi⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hd _) x (hx x)
    have hm : x ∈ O ∩ D (d x) := hi.symm ▸ mem_singleton x
    obtain ⟨V, hv, hy, hs⟩ := hb.exists_subset_of_mem_open
      (show x ∈ U x k ∩ O from ⟨(hu x k).1, hm.1⟩)
      ((hu x k).2.inter ho)
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    refine ⟨n, V, hn, hy, hs.trans inter_subset_left, fun y h h' ↦ ?_⟩
    exact hi.subset ⟨(hs h).2, h'⟩
  choose n V hv hy hs hi using basic
  have shrink (x : X) (k : ℕ) :
      ∃ W, IsOpen W ∧ x ∈ W ∧ W ⊆ V x k ∧
        {A ∈ B (n x k) | (A ∩ W).Nonempty}.Countable := by
    obtain ⟨O, ho, ht⟩ := hc (n x k) x
    have hm := (hb.isOpen (mem_iUnion.mpr ⟨_, hv x k⟩)).mem_nhds (hy x k)
    obtain ⟨W, hw, hwo, hxw⟩ := mem_nhds_iff.mp (inter_mem hm ho)
    refine ⟨W, hwo, hxw, hw.trans inter_subset_left, ht.mono ?_⟩
    rintro A ⟨ha, z, hz, hz'⟩
    exact ⟨ha, z, hz, (hw hz').2⟩
  choose W hw hz ht hl using shrink
  let S (p : ℕ × ℕ × ℕ) := {x | d x = p.1 ∧ n x p.2.1 = p.2.2}
  let C (p : ℕ × ℕ × ℕ) := range fun x : S p ↦ W x.val p.2.1
  refine sigmaDisjoint_of_star_countable C (isTopologicalBasis_of_isOpen_of_nhds ?_ ?_) ?_
  · intro A ha
    obtain ⟨_, x, rfl⟩ := mem_iUnion.mp ha
    exact hw _ _
  · intro x A hxa ha
    obtain ⟨k, hk⟩ := (hbase x).mem_iff.mp (ha.mem_nhds hxa)
    exact ⟨_, mem_iUnion.mpr ⟨(d x, k, n x k), ⟨x, rfl, rfl⟩, rfl⟩, hz x k,
      (ht x k).trans ((hs x k).trans hk)⟩
  · rintro p _ ⟨x, rfl⟩
    let k := p.2.1
    have hfi : Function.Injective (fun y : S p ↦ V y.val k) := by
      intro y z h
      have hdz : d z.val = d y.val := z.property.1.trans y.property.1.symm
      apply Subtype.ext
      change V y.val k = V z.val k at h
      exact hi z.val k y.val (h.subset (hy y.val k)) (hdz.symm ▸ hx y.val)
    refine (((hl x.val k).preimage hfi).image (fun y : S p ↦ W y.val k)).mono ?_
    rintro _ ⟨⟨y, rfl⟩, z, hzy, hzx⟩
    have hn : n y.val k = n x.val k := y.property.2.trans x.property.2.symm
    exact ⟨y, ⟨hn ▸ hv y.val k, z, ht _ _ hzy, hzx⟩, rfl⟩

end TopologyByExample
