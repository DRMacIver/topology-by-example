/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.Theorems.CountablyParacompactCwh
import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
import TopologyByExample.Theorems.LeafBundle026

/-!
# Locally connected countably paracompact Moore spaces

Under diamond for stationary systems, Watson's separation theorem rules out a
right-separated sequence of length ω₁ in which each point belongs to the closure
of a union of countable sets assigned to earlier stages. This makes every component
of a locally compact countably paracompact Moore space Lindelöf. When the components
are open, metrizability follows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Cardinal Order
open TopologyByExample.SetTheory TopologyByExample.OrdinalCombinatorics
open scoped TopologyByExample

namespace TopologyByExample.OpenProblems.Resolved.WatsonComponents

private abbrev I := OrdinalCombinatorics.OmegaOne

private noncomputable local instance : OrderBot I := WellFoundedLT.toOrderBot I

variable {X : Type} [TopologicalSpace X] [T2Space X] [CountablyParacompactSpace X]
  [Develop.Developable X]

/-- Split the sequence into countably many closed discrete sets and separate each one. -/
private theorem separate (h : DiamondForStationarySystems)
    (x : I → X) (U : I → Set X) (ho : ∀ i, IsOpen (U i)) (hx : ∀ i, x i ∈ U i)
    (ha : ∀ i j, i < j → x j ∉ U i) :
    ∃ (n : I → ℕ) (W : I → Set X), (∀ i, IsOpen (W i) ∧ x i ∈ W i) ∧
      ∀ i j, i ≠ j → n i = n j → Disjoint (W i) (W j) := by
  classical
  let : FirstCountableTopology X := Develop.first
  obtain ⟨D⟩ := Develop.exists_development (X := X)
  choose n hn using fun i => D.refines (x i) (U i) (ho i) (hx i)
  let A (k : ℕ) := {i : I | n i = k}
  let S (k : ℕ) := x '' A k
  have hu (k : ℕ) (p : X) : ∃ V, IsOpen V ∧ p ∈ V ∧ (V ∩ S k).Subsingleton := by
    obtain ⟨V, hv, hp⟩ := D.exists_mem k p
    refine ⟨V, D.isOpen k _ hv, hp, ?_⟩
    rintro _ ⟨hi, i, (hik : n i = k), rfl⟩ _ ⟨hj, j, (hjk : n j = k), rfl⟩
    rcases lt_trichotomy i j with hlt | rfl | hlt
    · exact (ha i j hlt (hn i V (hik.symm ▸ hv) hi hj)).elim
    · rfl
    · exact (ha j i hlt (hn j V (hjk.symm ▸ hv) hj hi)).elim
  have hc (k : ℕ) : IsClosed (S k) := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro p hp
    obtain ⟨V, hv, hV, hsub⟩ := hu k p
    exact Filter.mem_of_superset ((hv.sdiff hsub.finite.isClosed).mem_nhds
      ⟨hV, fun a => hp a.2⟩) fun _ hy h' => hy.2 ⟨hy.1, h'⟩
  have hd (k : ℕ) : IsDiscrete (S k) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun p hp => ?_
    obtain ⟨V, hv, hV, hsub⟩ := hu k p
    exact ⟨V, hv, hsub.eq_singleton_of_mem ⟨hV, hp⟩⟩
  have hcard (k : ℕ) : #(S k) ≤ ℵ₁ :=
    (mk_image_le.trans (mk_set_le _)).trans_eq (by simp [I])
  choose V hv hp using fun k =>
    CountablyParacompactCwh.diamondStat_aleph_one_countablyParacompact_firstCountable_separated
      (h _ aleph0_lt_aleph_one isRegular_aleph_one) (hc k) (hd k) (hcard k)
  have hm (i : I) : x i ∈ S (n i) := ⟨i, rfl, rfl⟩
  refine ⟨n, fun i => V (n i) ⟨x i, hm i⟩, fun i => hv _ _, ?_⟩
  intro i j hij he
  have ne : x i ≠ x j := by
    intro hh
    rcases hij.lt_or_gt with h₁ | h₁
    · exact ha i j h₁ (hh ▸ hx i)
    · exact ha j i h₁ (hh.symm ▸ hx j)
  have hdis (k l : ℕ) (hkl : k = l) (hi : x i ∈ S k) (hj : x j ∈ S l) :
      Disjoint (V k ⟨x i, hi⟩) (V l ⟨x j, hj⟩) := by
    subst l
    exact hp _ fun h' => ne (congrArg Subtype.val h')
  exact hdis _ _ he _ _

/-- Fodor's lemma fixes one countable set met by uncountably many neighbourhoods. -/
private theorem obstruction (h : DiamondForStationarySystems)
    (x : I → X) (U : I → Set X) (ho : ∀ i, IsOpen (U i)) (hx : ∀ i, x i ∈ U i)
    (ha : ∀ i j, i < j → x j ∉ U i) (S : I → Set X) (hc : ∀ i, (S i).Countable)
    (hs : ∀ i, ⊥ < i → x i ∈ closure (⋃ j : Iio i, S j.val)) : False := by
  classical
  obtain ⟨n, W, hw, hd⟩ := separate h x U ho hx ha
  have hit (i : I) (hi : ⊥ < i) : ∃ j < i, (W i ∩ S j).Nonempty := by
    obtain ⟨p, hp, hmem⟩ := mem_closure_iff.mp (hs i hi) _ (hw i).1 (hw i).2
    obtain ⟨j, hj⟩ := mem_iUnion.mp hmem
    exact ⟨j.val, j.property, p, hp, hj⟩
  let f (i : I) := if hi : ⊥ < i then (hit i hi).choose else ⊥
  have hf (i : I) (hi : ⊥ < i) : f i < i ∧ (W i ∩ S (f i)).Nonempty := by
    simpa only [f, hi, ↓reduceDIte] using (hit i hi).choose_spec
  have hstat : IsStationary (Ioi (⊥ : I)) := by
    intro C hC
    obtain ⟨i, hi, _⟩ := (hC.inter omegaOne_cof_ne_aleph0 (isClub_Ioi ⊥)).isCofinal ⊥
    exact ⟨i, hi.2, hi.1⟩
  obtain ⟨j, hj⟩ := CompactHausdorff.fodor_omegaOne hstat (g := f) fun i hi => (hf i hi).1
  let B := {i ∈ Ioi (⊥ : I) | f i = j}
  have hB (i : B) : ∃ a : S j, a.val ∈ W i.val := by
    obtain ⟨p, hp, hs'⟩ := (hf _ i.property.1).2
    exact ⟨⟨p, i.property.2 ▸ hs'⟩, hp⟩
  choose a ha' using hB
  let : Countable (S j) := (hc j).to_subtype
  have hi : Function.Injective (fun i : B => (n i.val, a i)) := by
    intro i k he
    obtain ⟨he₁, he₂⟩ := Prod.mk.inj he
    apply Subtype.ext
    by_contra hne
    exact disjoint_left.mp (hd _ _ hne he₁) (ha' i)
      (show (a i).val ∈ W k.val by rw [he₂]; exact ha' k)
  exact uncountable_of_isStationary hj (countable_coe_iff.mp hi.countable)

/-- Every subset of a separable subspace is Lindelöf. -/
private theorem lindelof (h : DiamondForStationarySystems)
    {D S : Set X} (hc : D.Countable) (hd : S ⊆ closure D) : IsLindelof S := by
  classical
  refine isLindelof_iff_countable_subcover.mpr fun {ι} V hv hs => ?_
  by_contra hbad
  have step (i : I) (f : ∀ j < i, X × ι) :
      ∃ p : X × ι, p.1 ∈ S ∧ p.1 ∈ V p.2 ∧ ∀ j (hji : j < i), p.1 ∉ V (f j hji).2 := by
    let t := range fun j : Iio i => (f j.val j.property).2
    obtain ⟨x, hx, hmiss⟩ := not_subset.mp
      (show ¬ S ⊆ ⋃ k ∈ t, V k from fun hh => hbad ⟨t, countable_range _, hh⟩)
    obtain ⟨k, hk⟩ := mem_iUnion.mp (hs hx)
    exact ⟨(x, k), hx, hk, fun j hji h' => hmiss (mem_iUnion₂.mpr
      ⟨_, ⟨⟨j, hji⟩, rfl⟩, h'⟩)⟩
  choose next hn using step
  let p : I → X × ι := wellFounded_lt.fix next
  have hp (i : I) : (p i).1 ∈ S ∧ (p i).1 ∈ V (p i).2 ∧
      ∀ j < i, (p i).1 ∉ V (p j).2 := by
    have e : p i = next i (fun j _ => p j) := wellFounded_lt.fix_eq _ i
    rw [e]
    exact hn _ _
  refine obstruction h (fun i => (p i).1) (fun i => V (p i).2) (fun _ => hv _)
    (fun i => (hp i).2.1) (fun i j h' => (hp j).2.2 i h') (fun _ => D) (fun _ => hc) ?_
  intro i hi
  exact closure_mono (subset_iUnion (fun _ : Iio i => D) ⟨⊥, hi⟩) (hd (hp i).1)

/-- Grow a countable set along its boundary until its closure is clopen. -/
private theorem component_lindelof (h : DiamondForStationarySystems)
    [LocallyCompactSpace X] (p : X) : IsLindelof (connectedComponent p) := by
  classical
  have local_sep (x : X) : ∃ D : Set X, D.Countable ∧ p ∈ D ∧ x ∈ interior (closure D) := by
    obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
    have : CompactSpace K := isCompact_iff_compactSpace.mp hk
    have : Develop.Developable K := Develop.embedding IsEmbedding.subtypeVal
    have : SecondCountableTopology K := Develop.second_countable
    obtain ⟨D, hd, _, hsub⟩ := exists_countable_dense_subset K
    exact ⟨insert p D, hd.insert _, mem_insert _ _, mem_interior_iff_mem_nhds.mpr
      (Filter.mem_of_superset hx (hsub.trans (closure_mono (subset_insert _ _))))⟩
  by_contra hbad
  let A := {D : Set X // D.Countable ∧ p ∈ D}
  let S (i : I) (f : ∀ j < i, X × A) :=
    insert p (⋃ j : Iio i, (f j.val j.property).2.val)
  have step (i : I) (f : ∀ j < i, X × A) :
      ∃ a : X × A, a.1 ∈ interior (closure a.2.val) ∧ a.1 ∈ closure (S i f) ∧
        a.1 ∉ interior (closure (S i f)) := by
    have hc : (S i f).Countable :=
      (countable_iUnion fun j : Iio i => (f j.val j.property).2.property.1).insert _
    have ho : ¬ IsOpen (closure (S i f)) := by
      intro h'
      have ht : IsClopen (closure (S i f)) := ⟨isClosed_closure, h'⟩
      exact hbad (lindelof h hc (ht.connectedComponent_subset (subset_closure (mem_insert _ _))))
    obtain ⟨x, hx, hn⟩ := not_subset.mp
      (show ¬ closure (S i f) ⊆ interior (closure (S i f)) from
        fun h' => ho (interior_eq_iff_isOpen.mp (Subset.antisymm interior_subset h')))
    obtain ⟨D, hd, hp, hD⟩ := local_sep x
    exact ⟨(x, ⟨D, hd, hp⟩), hD, hx, hn⟩
  choose next hn using step
  let a : I → X × A := wellFounded_lt.fix next
  let D (i : I) := (a i).2.val
  let T (i : I) := insert p (⋃ j : Iio i, D j.val)
  have ha (i : I) : (a i).1 ∈ interior (closure (D i)) ∧ (a i).1 ∈ closure (T i) ∧
      (a i).1 ∉ interior (closure (T i)) := by
    have e : a i = next i (fun j _ => a j) := wellFounded_lt.fix_eq _ i
    unfold D
    rw [e]
    exact hn i (fun j _ => a j)
  refine obstruction h (fun i => (a i).1) (fun i => interior (closure (D i)))
    (fun _ => isOpen_interior) (fun i => (ha i).1) ?_ D (fun i => (a i).2.property.1) ?_
  · intro i j hij hu
    have hs : D i ⊆ T j := (subset_iUnion (fun k : Iio j => D k.val) ⟨i, hij⟩).trans
      (subset_insert _ _)
    exact (ha j).2.2 (interior_mono (closure_mono hs) hu)
  · intro i hi
    exact closure_mono (insert_subset (mem_iUnion.mpr ⟨⟨⊥, hi⟩, (a ⊥).2.property.2⟩)
      Subset.rfl) (ha i).2.1

/-- TBE-OP-0298 under diamond for stationary systems. -/
public theorem op0298 (h : DiamondForStationarySystems) :
    GeneralAndOrdered.GalwayLocallyCompactCountablyParacompactMoore := by
  intro Y _ _ _ _ hm
  obtain ⟨hr, ht, G, hg, hs⟩ := hm
  have : Develop.Developable Y := by
    have hex (n : ℕ) (y : Y) : ∃ V ∈ G n, y ∈ V :=
      mem_sUnion.mp (show y ∈ ⋃₀ G n from (hg n).2 ▸ mem_univ y)
    choose V hv hy using hex
    refine ⟨V, fun n y => ⟨(hg n).1 _ (hv n y), hy n y⟩, fun y U hu => ?_⟩
    obtain ⟨n, hn⟩ := hs y _ isOpen_interior (mem_interior_iff_mem_nhds.mpr hu)
    exact ⟨n, fun z hz p hp => interior_subset (hn (mem_sUnion.mpr
      ⟨_, ⟨hv n z, hz⟩, hp⟩))⟩
  let C := range (connectedComponent : Y → Set Y)
  have hm (c : C) : MetrizableSpace c.val := by
    obtain ⟨s, y, rfl⟩ := c
    have : LindelofSpace (connectedComponent y) :=
      isLindelof_iff_lindelofSpace.mp (component_lindelof h y)
    have : Develop.Developable (connectedComponent y) := Develop.embedding IsEmbedding.subtypeVal
    have : SecondCountableTopology (connectedComponent y) := Develop.second_countable
    exact metrizableSpace_of_t3_secondCountable _
  have hu : (⋃ c : C, c.val) = Set.univ := eq_univ_of_forall fun y =>
    mem_iUnion.mpr ⟨⟨_, y, rfl⟩, mem_connectedComponent⟩
  have he : ∀ c : C, ∃ U ∈ 𝓝ˢ c.val, ∀ d : C, d ≠ c → Disjoint U d.val := by
    rintro ⟨_, y, rfl⟩
    refine ⟨connectedComponent y, (isOpen_connectedComponent.mem_nhdsSet.mpr Subset.rfl), ?_⟩
    rintro ⟨_, z, rfl⟩ hne
    exact connectedComponent_disjoint (fun h' => hne (Subtype.ext h'.symm))
  let _ := fun c : C => metrizableSpaceMetric c.val
  let m : MetricSpace (Σ c : C, c.val) := Metric.Sigma.metricSpace
  have : MetrizableSpace (Σ c : C, c.val) :=
    @EMetricSpace.metrizableSpace _ (@MetricSpace.toEMetricSpace _ m)
  have hsum := (Homeomorph.Set.iUnion he).isEmbedding.metrizableSpace
  rw [hu] at hsum
  exact (Homeomorph.Set.univ Y).symm.isEmbedding.metrizableSpace

end TopologyByExample.OpenProblems.Resolved.WatsonComponents
