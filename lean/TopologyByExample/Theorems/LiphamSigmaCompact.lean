/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# First-countable σ-compact countable dense homogeneous spaces

A separable first-countable space has a countable family refining all nonempty open sets.
For a compact cover by sets with empty interior, one can therefore choose a countable
dense set meeting each member in a finite set. Countable dense homogeneity then forces
all compact subspaces to be scattered.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.LiphamSigmaCompact

variable {X : Type*} [TopologicalSpace X]

private theorem countable_preperfect [FirstCountableTopology X] {S : Set X}
    (hp : Preperfect S) (hne : S.Nonempty) :
    ∃ T : Set X, T.Countable ∧ Preperfect T ∧ T.Nonempty := by
  choose B hB hb using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  have hnext (x : S) (n : ℕ) : ∃ y : S, y.val ∈ B x.val n ∧ y.val ≠ x.val := by
    obtain ⟨y, ⟨hy, hyS⟩, hyx⟩ := preperfect_iff_nhds.mp hp x.val x.property _
      ((hB x.val n).2.mem_nhds (hB x.val n).1)
    exact ⟨⟨y, hyS⟩, hy, hyx⟩
  choose f hf hne' using hnext
  let a : S := ⟨hne.some, hne.some_mem⟩
  let g := fun l : List ℕ ↦ (l.foldl f a).val
  refine ⟨range g, countable_range g, preperfect_iff_nhds.mpr ?_, range_nonempty g⟩
  rintro _ ⟨l, rfl⟩ U hU
  obtain ⟨n, -, hn⟩ := (hb (g l)).toHasBasis.mem_iff.mp hU
  refine ⟨(f (l.foldl f a) n).val, ⟨hn (hf _ _), l ++ [n], ?_⟩, hne' _ _⟩
  simp [g]

private theorem no_countable_preperfect [CompactSpace X] [T2Space X] {T : Set X}
    (hp : Preperfect T) (hne : T.Nonempty) (F : ℕ → Set X) (hf : ∀ n, IsClosed (F n))
    (hu : ⋃ n, F n = univ) (hfin : ∀ n, (T ∩ F n).Finite) : False := by
  let P := closure T
  have : CompactSpace P := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : Nonempty P := hne.closure.to_subtype
  obtain ⟨n, x, hx⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun n ↦ (Subtype.val ⁻¹' F n : Set P))
    (fun n ↦ (hf n).preimage continuous_subtypeVal) (by rw [← preimage_iUnion, hu, preimage_univ])
  obtain ⟨W, ho, hw⟩ := isOpen_induced_iff.mp
    (isOpen_interior (s := (Subtype.val ⁻¹' F n : Set P)))
  have hxW : x.val ∈ W := show x ∈ Subtype.val ⁻¹' W from hw.symm ▸ hx
  obtain ⟨y, hy⟩ := mem_closure_iff.mp x.property W ho hxW
  have ht : (W ∩ T).Finite := by
    refine (hfin n).subset fun z hz ↦ ⟨hz.2, ?_⟩
    let w : P := ⟨z, subset_closure hz.2⟩
    have hmw : w ∈ (Subtype.val ⁻¹' W : Set P) := hz.1
    rw [hw] at hmw
    exact interior_subset (s := (Subtype.val ⁻¹' F n : Set P)) hmw
  have hv := (ht.sdiff (t := {y})).isClosed.isOpen_compl.mem_nhds
    (x := y) (fun h ↦ h.2 rfl)
  obtain ⟨z, ⟨hz, hz'⟩, hzy⟩ := preperfect_iff_nhds.mp (hp.open_inter ho) y hy _ hv
  exact hz ⟨hz', hzy⟩

variable [FirstCountableTopology X] [SeparableSpace X] [SigmaCompactSpace X]
  [NowhereLocallyCompactSpace X]

private theorem exists_dense_finite_inter [Nonempty X] :
    ∃ D : Set X, D.Countable ∧ Dense D ∧ ∀ n, (D ∩ compactCovering X n).Finite := by
  obtain ⟨A, hc, hd⟩ := exists_countable_dense X
  have : Countable A := hc
  have : Nonempty A := hd.nonempty.to_subtype
  choose B hB hb using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  let f := fun i : A × ℕ ↦ B i.1.val i.2
  obtain ⟨b, he⟩ := (countable_range f).exists_eq_range (range_nonempty f)
  have hx (n : ℕ) : ∃ x, x ∈ b n ∧ x ∉ compactCovering X n := by
    obtain ⟨⟨a, k⟩, hk⟩ := show b n ∈ range f from he.symm ▸ mem_range_self n
    rw [← hk]
    by_contra! hall
    have hmem := interior_maximal hall (hB a.val k).2 (hB a.val k).1
    rw [NowhereLocallyCompactSpace.out _ (isCompact_compactCovering X n)] at hmem
    exact hmem
  choose x hxb hxk using hx
  refine ⟨range x, countable_range x, dense_iff_inter_open.mpr ?_, fun n ↦ ?_⟩
  · intro U hU hne
    obtain ⟨a, ha, haA⟩ := dense_iff_inter_open.mp hd U hU hne
    obtain ⟨k, -, hk⟩ := (hb a).toHasBasis.mem_iff.mp (hU.mem_nhds ha)
    obtain ⟨n, hn⟩ := show f (⟨a, haA⟩, k) ∈ range b from he ▸ mem_range_self _
    exact ⟨x n, hk (show x n ∈ f (⟨a, haA⟩, k) from hn ▸ hxb n), mem_range_self n⟩
  · refine ((finite_lt_nat n).image x).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hm⟩
    exact ⟨m, lt_of_not_ge fun h ↦ hxk m (compactCovering_subset X h hm), rfl⟩

/-- In a first-countable, separable, σ-compact Hausdorff CDH space with no compact
neighbourhoods, every compact subspace is scattered and the whole space is countable. -/
theorem countable [T2Space X] [CountableDenseHomogeneousSpace X] : Countable X := by
  obtain he | hne := isEmpty_or_nonempty X
  · infer_instance
  obtain ⟨D, hc, hd, hf⟩ := exists_dense_finite_inter (X := X)
  have hk (K : Set X) (hK : IsCompact K) : K.Countable := by
    have : CompactSpace K := isCompact_iff_compactSpace.mp hK
    suffices ScatteredSpace K by
      exact Set.countable_coe_iff.mp
        CompactHausdorff.compact_t2_scattered_firstCountable_countable
    refine ⟨fun S hp ↦ ?_⟩
    by_contra hne
    obtain ⟨T, ht, htp, htn⟩ := countable_preperfect hp (ne_empty_iff_nonempty.mp hne)
    obtain ⟨e, he⟩ := CountableDenseHomogeneousSpace.out (D ∪ Subtype.val '' T) D
      (hc.union (ht.image _)) (hd.mono subset_union_left) hc hd
    let f : K → X := e ∘ Subtype.val
    refine no_countable_preperfect htp htn (fun n ↦ f ⁻¹' compactCovering X n)
      (fun n ↦ (isCompact_compactCovering X n).isClosed.preimage
        (e.continuous.comp continuous_subtypeVal)) ?_ ?_
    · rw [← preimage_iUnion, iUnion_compactCovering, preimage_univ]
    · intro n
      have hi : Function.Injective f := e.injective.comp Subtype.val_injective
      refine ((hf n).preimage hi.injOn).subset fun x hx ↦ ⟨?_, hx.2⟩
      rw [← he]
      exact ⟨x.val, Or.inr ⟨x, hx.1, rfl⟩, rfl⟩
  exact countable_univ_iff.mp (iUnion_compactCovering X ▸
    countable_iUnion fun n ↦ hk _ (isCompact_compactCovering X n))

end TopologyByExample.LiphamSigmaCompact
