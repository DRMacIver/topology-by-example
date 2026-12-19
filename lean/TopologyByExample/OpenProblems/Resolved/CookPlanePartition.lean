/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A lower bound for partitions of the plane under Martin's axiom for σ-centred orders

Any path joining different pieces of a closed partition gives a partition of the interval
into closed sets. Remove their interiors. Each piece has nowhere dense trace on the remaining
compact set by local connectedness. The nonempty open subsets form a σ-centred
forcing order, so fewer than continuum many such traces cannot cover it.

For the interval theorem under Martin's axiom see the closing remark in A. W. Miller,
*Covering 2^ω with ω₁ disjoint closed sets*, Kleene Symposium (1980), pp. 415–421, reporting
results of Booth and Weiss. We give a direct proof using only the σ-centred case.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace
open scoped Cardinal
open TopologyByExample.SetTheory

namespace TopologyByExample.OpenProblems.Resolved.CookPlanePartition

/-- Under MA for σ-centred orders, a nonempty separable compact Hausdorff space cannot
be covered by fewer than continuum many closed sets with empty interior. -/
theorem not_cover_of_ma {X ι : Type} [TopologicalSpace X] [Nonempty X] [T2Space X]
    [CompactSpace X] [SeparableSpace X] (hMA : MartinsAxiomSigmaCentredFull)
    (hι : #ι < 𝔠) (F : ι → Set X) (hF : ∀ i, IsClosed (F i))
    (he : ∀ i, interior (F i) = ∅) : (⋃ i, F i) ≠ univ := by
  let P := {U : Set X // IsOpen U ∧ U.Nonempty}ᵒᵈ
  let val : P → Set X := fun p ↦ p.val
  have : Nonempty P := ⟨⟨univ, isOpen_univ, univ_nonempty⟩⟩
  have hσ : IsSigmaCentred P := by
    let B (n : ℕ) := {p : P | denseSeq X n ∈ val p}
    refine ⟨range B, countable_range _, ?_, eq_univ_of_forall fun p ↦ ?_⟩
    · rintro _ ⟨n, rfl⟩ T hT
      have hs : IsOpen (⋂ p ∈ T, val p) := isOpen_biInter_finset fun p _ ↦ p.property.1
      have ht : denseSeq X n ∈ ⋂ p ∈ T, val p := mem_iInter₂.mpr fun p hp ↦ hT hp
      exact ⟨⟨_, hs, _, ht⟩, fun p hp ↦ iInter₂_subset p hp⟩
    · obtain ⟨n, hn⟩ := (denseRange_denseSeq X).exists_mem_open p.property.1 p.property.2
      exact ⟨B n, mem_range_self n, hn⟩
  let D (i : ι) := {p : P | closure (val p) ⊆ (F i)ᶜ}
  have hd : ∀ d ∈ range D, IsUpperSet d ∧ IsCofinal d := by
    rintro _ ⟨i, rfl⟩
    refine ⟨fun p q hpq hp ↦ (closure_mono (show val q ⊆ val p from hpq)).trans hp, ?_⟩
    intro p
    have hn : ¬ val p ⊆ F i := by
      intro hs
      obtain ⟨x, hx⟩ := p.property.2
      exact (he i ▸ interior_maximal hs p.property.1 hx : x ∈ (∅ : Set X))
    obtain ⟨x, hx, hxF⟩ := not_subset.mp hn
    obtain ⟨U, ⟨hxu, hu⟩, hcl⟩ := (hasBasis_opens_closure x).mem_iff.mp
      ((p.property.1.inter (hF i).isOpen_compl).mem_nhds ⟨hx, hxF⟩)
    exact ⟨⟨U, hu, x, hxu⟩, hcl.trans inter_subset_right,
      subset_closure.trans (hcl.trans inter_subset_left)⟩
  obtain ⟨G, hG, hm⟩ := hMA _ hι P hσ (range D) hd Cardinal.mk_range_le
  have : Nonempty G := hG.1.to_subtype
  have hdir : Directed (· ⊇ ·) (fun p : G ↦ closure (val p.val)) := by
    intro p q
    obtain ⟨r, hr, hp, hq⟩ := hG.2.1 p.val p.property q.val q.property
    exact ⟨⟨r, hr⟩, closure_mono hp, closure_mono hq⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _
    hdir (fun p ↦ p.val.property.2.mono subset_closure)
    (fun _ ↦ isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
  intro hcov
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hcov x
  obtain ⟨p, hp, hd'⟩ := hm (D i) (mem_range_self i)
  exact hd' (mem_iInter.mp hx ⟨p, hp⟩) hi

/-- In a closed partition, a piece has empty interior relative to the set of points
where no piece is a neighbourhood. -/
theorem empty_interior_trace {X ι : Type} [TopologicalSpace X] [LocallyConnectedSpace X]
    (F : ι → Set X) (hF : ∀ i, IsClosed (F i))
    (hd : Pairwise fun i j ↦ Disjoint (F i) (F j)) (hcov : (⋃ i, F i) = univ) (i : ι) :
    let S := (⋃ j, interior (F j))ᶜ
    interior ((Subtype.val : S → X) ⁻¹' F i) = ∅ := by
  intro S
  rw [eq_empty_iff_forall_notMem]
  intro x hx
  obtain ⟨W, hw, hwo, hxw⟩ := mem_interior.mp hx
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hwo
  let V := connectedComponentIn U x.val
  have hxV : x.val ∈ V := mem_connectedComponentIn hxw
  have hxF : x.val ∈ F i := hw hxw
  have hsub : V ⊆ F i := by
    intro y hy
    obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp hcov y
    by_cases h : i = j
    · exact h.symm ▸ hj
    have hsep : V ⊆ (F j)ᶜ ∪ interior (F j) := by
      intro z hz
      by_cases hzj : z ∈ F j
      · right
        by_contra hzi
        have hzS : z ∈ S := by
          intro hz'
          obtain ⟨k, hk⟩ := mem_iUnion.mp hz'
          by_cases hkj : k = j
          · exact hzi (hkj ▸ hk)
          · exact disjoint_left.mp (hd hkj) (interior_subset hk) hzj
        exact disjoint_left.mp (hd h) (hw (a := ⟨z, hzS⟩) (connectedComponentIn_subset U _ hz)) hzj
      · exact Or.inl hzj
    have hun : V ⊆ (F j)ᶜ := isPreconnected_connectedComponentIn.subset_left_of_subset_union
      (hF j).isOpen_compl isOpen_interior (disjoint_left.mpr fun _ a b ↦ a (interior_subset b))
      hsep ⟨_, hxV, disjoint_left.mp (hd h) hxF⟩
    exact (hun hy hj).elim
  exact x.property (mem_iUnion.mpr ⟨i, interior_maximal hsub hu.connectedComponentIn hxV⟩)

/-- In a partition of the interval into fewer than continuum many closed sets, each
nonempty piece is the whole interval, assuming MA for σ-centred orders. -/
theorem interval_of_ma {ι : Type} (hMA : MartinsAxiomSigmaCentredFull) (hι : #ι < 𝔠)
    (F : ι → Set unitInterval) (hF : ∀ i, IsClosed (F i))
    (hd : Pairwise fun i j ↦ Disjoint (F i) (F j)) (hcov : (⋃ i, F i) = univ)
    (i : ι) (hi : (F i).Nonempty) : F i = univ := by
  have : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
  let S := (⋃ j, interior (F j))ᶜ
  have hc : IsClosed S := (isOpen_iUnion fun _ ↦ isOpen_interior).isClosed_compl
  have : CompactSpace S := isCompact_iff_compactSpace.mp hc.isCompact
  by_contra hn
  have : Nonempty S := by
    have hf : (frontier (F i)).Nonempty := by
      rw [← ne_empty_iff_nonempty, ne_eq, ← isClopen_iff_frontier_eq_empty, isClopen_iff]
      exact fun h ↦ h.elim hi.ne_empty hn
    rw [frontier, (hF i).closure_eq] at hf
    obtain ⟨x, hx, hxi⟩ := hf
    refine ⟨⟨x, fun h ↦ ?_⟩⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp h
    by_cases heq : i = j
    · exact hxi (heq.symm ▸ hj)
    · exact disjoint_left.mp (hd heq) hx (interior_subset hj)
  apply not_cover_of_ma hMA hι (fun i ↦ (Subtype.val : S → unitInterval) ⁻¹' F i)
    (fun i ↦ (hF i).preimage continuous_subtypeVal) (empty_interior_trace F hF hd hcov)
  rw [← preimage_iUnion, hcov, preimage_univ]

/-- A path stays in its starting piece of any closed partition of size below
the continuum under MA for σ-centred orders. There are no separation assumptions
on the ambient space. -/
theorem mem_of_joined {X : Type*} [TopologicalSpace X] {ι : Type}
    (hMA : MartinsAxiomSigmaCentredFull) (hι : #ι < 𝔠)
    (F : ι → Set X) (hF : ∀ i, IsClosed (F i))
    (hd : Pairwise fun i j ↦ Disjoint (F i) (F j)) (hcov : (⋃ i, F i) = univ)
    {x y : X} (hxy : Joined x y) {i : ι} (hi : x ∈ F i) : y ∈ F i := by
  obtain ⟨p⟩ := hxy
  have h : p ⁻¹' F i = univ := interval_of_ma hMA hι (fun j ↦ p ⁻¹' F j)
    (fun j ↦ (hF j).preimage p.continuous)
    (fun _ _ h ↦ (hd h).preimage _) (by rw [← preimage_iUnion, hcov, preimage_univ])
    i ⟨0, by simpa only [mem_preimage, Path.source] using hi⟩
  have ht : p 1 ∈ F i := show 1 ∈ p ⁻¹' F i from h.symm ▸ mem_univ _
  exact p.target ▸ ht

/-- The positive consistency direction of TBE-OP-0915. A compact piece of a
partition as in the question would have to contain the entire plane. -/
theorem cook_of_ma (hMA : MartinsAxiomSigmaCentredFull) :
    HoustonAndNadlerContinua.CookPlanePartitionFewerThanContinuumContinua := by
  intro ι K hι hd hK hcov
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hcov 0
  have he : K i = univ := eq_univ_of_forall fun y ↦
    mem_of_joined hMA hι K (fun j ↦ (hK j).1.isClosed) hd hcov
      (PathConnectedSpace.joined 0 y) hi
  exact not_compactSpace_iff.mpr inferInstance (isCompact_univ_iff.mp (he ▸ (hK i).1))

assert_standard_axioms mem_of_joined
assert_standard_axioms cook_of_ma

end TopologyByExample.OpenProblems.Resolved.CookPlanePartition
