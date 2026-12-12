/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0898.Criterion
public import TopologyByExample.OpenProblems.Solutions.TbeOp0898.Completion
public import TopologyByExample.OpenProblems.Solutions.TbeOp0898.Metrizable
public import TopologyByExample.OpenProblems.TopologicalGroups

/-!
# TBE-OP-0898: the square of a countably compact minimal group is minimal

`proved`: if `G` is a countably compact minimal Hausdorff topological group, then `G × G` is
minimal. No commutativity is assumed.

The proof:

* `G` is a dense topological subgroup of a compact Hausdorff group `K`
  (`exists_compact_completion`).
* For a dense subgroup of a compact group, minimality is equivalent to meeting every
  nontrivial closed normal subgroup nontrivially (`essential_of_minimal`,
  `minimal_of_essential`).
* Every nontrivial closed central subgroup of `K × K` is a nontrivial compact abelian group, so
  it contains a nontrivial closed first-countable subgroup
  (`exists_closed_firstCountable_subgroup`); with this, countable compactness of `G` shows that
  `G × G` meets every nontrivial closed normal subgroup of `K × K` (`square_essential`), and
  `G × G` is minimal (`minimal_square_of_compact_subgroups`).
* Minimality is transported along the topological isomorphisms between `G` and its image in `K`
  and between `G × G` and its image in `K × K` (`isMinimalGroup_of_mulEquiv`).

The conclusion follows from Dikranjan and Megrelishvili, *Minimality conditions in
topological groups*, Theorem 3.20, or Dikranjan and Uspenskij, *Countably compact groups
having minimal infinite powers*, Lemma 2.7. Both results apply to nonabelian groups and
require sequential completeness in place of countable compactness.
The minimality criterion for dense
subgroups of compact groups is standard. The criterion `minimal_of_essential` and the square
argument `square_essential` were written by OpenAI's Codex (GPT-6.2 Astra); the compact
completion, the metrizable subgroups and the transfers were written by Claude.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0898

/-- The topology induced by a group isomorphism from a Hausdorff group topology is a Hausdorff
group topology. -/
theorem induced_isTopologicalGroup_t2 {X Y : Type} [Group X] [Group Y] (t : TopologicalSpace Y)
    [IsTopologicalGroup Y] [T2Space Y] (e : X ≃* Y) :
    @IsTopologicalGroup X (t.induced e) _ ∧ @T2Space X (t.induced e) :=
  ⟨isTopologicalGroup_induced (e : X →* Y), by
    let _ : TopologicalSpace X := t.induced e
    exact (IsEmbedding.induced e.injective).t2Space⟩

/-- Two topologies with the same topology induced along an equivalence are equal. -/
theorem eq_of_induced_eq {X Y : Type} (e : X ≃ Y) (t₁ t₂ : TopologicalSpace Y)
    (h : t₁.induced e = t₂.induced e) : t₁ = t₂ := by
  have ecomp : (e ∘ e.symm : Y → Y) = id := funext e.apply_symm_apply
  have := congrArg (fun t => t.induced e.symm) h
  simp only [induced_compose, ecomp, induced_id] at this
  exact this

/-- Minimality transfers along an isomorphism of groups which is a topological inducing map
(hence a homeomorphism). -/
theorem isMinimalGroup_of_mulEquiv {X Y : Type} [Group X] [tX : TopologicalSpace X] [Group Y]
    [tY : TopologicalSpace Y] [IsTopologicalGroup Y] [T2Space Y] (e : X ≃* Y)
    (he : IsInducing e) (hX : IsMinimalGroup X) : IsMinimalGroup Y := by
  have hX' : tX = tY.induced e := he.eq_induced
  refine ⟨inferInstance, inferInstance, fun t' hle htg ht2 => ?_⟩
  have h1 : t'.induced e = tX := by
    refine hX.2.2 _ ?_ ?_ ?_
    · rw [hX']
      exact induced_mono hle
    · exact (@induced_isTopologicalGroup_t2 X Y _ _ t' htg ht2 e).1
    · exact (@induced_isTopologicalGroup_t2 X Y _ _ t' htg ht2 e).2
  exact eq_of_induced_eq e.toEquiv t' tY (h1.trans hX')

/-- Minimality transfers back along an isomorphism of groups which is a topological inducing
map. -/
theorem isMinimalGroup_of_mulEquiv_symm {X Y : Type} [Group X] [tX : TopologicalSpace X]
    [IsTopologicalGroup X] [T2Space X] [Group Y] [tY : TopologicalSpace Y] (e : X ≃* Y)
    (he : IsInducing e) (hY : IsMinimalGroup Y) : IsMinimalGroup X := by
  have ecomp : (e ∘ e.symm : Y → Y) = id := funext e.apply_symm_apply
  refine isMinimalGroup_of_mulEquiv e.symm ⟨?_⟩ hY
  rw [he.eq_induced, induced_compose, ecomp, induced_id]

/-- In a compact Hausdorff group `L`, every nontrivial closed central subgroup contains a
nontrivial compact first-countable subgroup. -/
theorem exists_compact_firstCountable_of_central {L : Type} [Group L] [TopologicalSpace L]
    [IsTopologicalGroup L] [CompactSpace L] [T2Space L] (N : Subgroup L)
    (hN : IsClosed (N : Set L)) (hc : N ≤ Subgroup.center L) (hne : N ≠ ⊥) :
    ∃ C : Subgroup L, C ≤ N ∧ C ≠ ⊥ ∧ IsCompact (C : Set L) ∧ FirstCountableTopology C := by
  let _ : CommGroup N :=
    { (inferInstance : Group N) with
      mul_comm := fun a b => Subtype.ext (Subgroup.mem_center_iff.mp (hc b.property) a) }
  have _ : CompactSpace N := isCompact_iff_compactSpace.mp hN.isCompact
  obtain ⟨a, ha⟩ := (Subgroup.ne_bot_iff_exists_ne_one).mp hne
  obtain ⟨C', hC'c, hC'ne, _⟩ := exists_closed_firstCountable_subgroup (A := N) ha
  refine ⟨C'.map N.subtype, Subgroup.map_subtype_le _, ?_, ?_, ?_⟩
  · intro h
    exact hC'ne ((Subgroup.map_eq_bot_iff_of_injective _ N.subtype_injective).mp h)
  · rw [Subgroup.coe_map]
    exact hC'c.isCompact.image continuous_subtypeVal
  · let g : C'.map N.subtype → C' := fun x =>
      ⟨⟨x.val, Subgroup.map_subtype_le _ x.property⟩, by
        obtain ⟨y, hy, hyx⟩ := Subgroup.mem_map.mp x.property
        have : y = ⟨x.val, Subgroup.map_subtype_le _ x.property⟩ := Subtype.ext hyx
        exact this ▸ hy⟩
    have hind : IsInducing ((Subtype.val : N → L) ∘ (Subtype.val : C' → N)) :=
      IsInducing.subtypeVal.comp IsInducing.subtypeVal
    have hg : IsInducing g := by
      rw [← hind.of_comp_iff]
      exact IsInducing.subtypeVal
    exact hg.firstCountableTopology

/-- Positive answer to `TBE-OP-0898`: the square of a countably compact minimal Hausdorff
topological group is minimal. -/
theorem proved : TopologicalGroups.DikranjanHePengMinimalCountablyCompactSquareMinimal := by
  intro G _ _ hG _
  have _ : IsTopologicalGroup G := hG.1
  have _ : T2Space G := hG.2.1
  obtain ⟨K, _, _, _, _, _, ι, hemb, hdense⟩ := exists_compact_completion G
  let H : Subgroup K := ι.range
  let e : G ≃* H := MulEquiv.ofBijective ι.rangeRestrict
    ⟨MonoidHom.rangeRestrict_injective_iff.mpr hemb.injective, ι.rangeRestrict_surjective⟩
  have heInd : IsInducing e := by
    rw [← IsInducing.subtypeVal.of_comp_iff]
    exact hemb.isInducing
  have hHmin : IsMinimalGroup H := isMinimalGroup_of_mulEquiv e heInd hG
  have hHd : Dense (H : Set K) := by
    rw [MonoidHom.coe_range]
    exact hdense
  have hHcc : IsCountablyCompact (H : Set K) := by
    rw [MonoidHom.coe_range, ← image_univ]
    exact (CountablyCompactSpace.isCountablyCompact_univ).image hemb.continuous
  have hsq := minimal_square_of_compact_subgroups H hHd hHmin hHcc
    (fun N hN hc hne => exists_compact_firstCountable_of_central N hN hc hne)
  let e2 : G × G ≃* H.prod H := (e.prodCongr e).trans (Subgroup.prodEquiv H H).symm
  have he2 : IsInducing e2 := by
    rw [← IsInducing.subtypeVal.of_comp_iff]
    exact hemb.isInducing.prodMap hemb.isInducing
  exact isMinimalGroup_of_mulEquiv_symm e2 he2 hsq

end TopologyByExample.OpenProblems.Solutions.TbeOp0898
