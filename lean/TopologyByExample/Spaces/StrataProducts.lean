/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CrownSheets
public import TopologyByExample.Spaces.OneDenseSet
public import TopologyByExample.Spaces.StratifiedStrip

/-!
# Products of refinements by dense stratifications

The product of the refinements of `X` and `Y` by dense stratifications over `P` and `Q` is the
refinement of `X × Y` by a dense stratification over `P × Q`. Hence it is metacompact if `X × Y`
is pseudometrizable and the orders are finite, and it is pseudocompact if `X × Y` is pseudocompact
and the orders are connected. We apply this to the products of some of our spaces with the Cantor
set or the Hilbert cube in which one dense set is declared open.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace DenseStrata

variable {X Y P Q : Type*} [TopologicalSpace X] [TopologicalSpace Y] [PartialOrder P]
  [PartialOrder Q] (D : DenseStrata X P) (E : DenseStrata Y Q)

/-- The product of two dense stratifications. -/
def prod : DenseStrata (X × Y) (P × Q) where
  rank x := (D.rank x.1, E.rank x.2)
  dense_fibre p := ((D.dense_fibre p.1).prod (E.dense_fibre p.2)).mono (by
    rintro x ⟨h₁, h₂⟩
    exact Prod.ext h₁ h₂)

/-- The refinement of the product is the product of the refinements. -/
def prodHomeomorph : (D.prod E).Space ≃ₜ D.Space × E.Space where
  toEquiv := (D.prod E).forget.trans (D.forget.symm.prodCongr E.forget.symm)
  continuous_toFun := by
    refine continuous_iff_continuousAt.2 fun x ↦ ContinuousAt.prodMk ?_ ?_ <;> intro s hs <;>
      obtain ⟨U, hU, hxU, hUs⟩ := (mem_nhds_iff _).1 hs
    · exact (mem_nhds_iff _).2 ⟨_, hU.preimage continuous_fst, hxU,
        fun y hy h ↦ hUs _ hy h.1⟩
    · exact (mem_nhds_iff _).2 ⟨_, hU.preimage continuous_snd, hxU,
        fun y hy h ↦ hUs _ hy h.2⟩
  continuous_invFun := by
    refine continuous_iff_continuousAt.2 fun x ↦ ?_
    intro s hs
    obtain ⟨O, hO, hxO, hOs⟩ := (mem_nhds_iff _).1 hs
    obtain ⟨U, V, hU, hV, hxU, hxV, hUV⟩ := isOpen_prod_iff.1 hO _ _ hxO
    have hA := (D.isOpen_basic hU (D.rank (D.forget x.1))).mem_nhds (x := x.1) ⟨hxU, le_rfl⟩
    have hB := (E.isOpen_basic hV (E.rank (E.forget x.2))).mem_nhds (x := x.2) ⟨hxV, le_rfl⟩
    have h : _ ×ˢ _ ∈ 𝓝 (x.1, x.2) := prod_mem_nhds hA hB
    exact mem_of_superset h fun y hy ↦ hOs _ (hUV ⟨hy.1.1, hy.2.1⟩) ⟨hy.1.2, hy.2.2⟩

theorem _root_.TopologyByExample.OrderConnected.prod (hP : OrderConnected P)
    (hQ : OrderConnected Q) : OrderConnected (P × Q) := fun p q ↦
  ((hP p.1 q.1).lift (fun r ↦ (r, p.2)) fun _ _ h ↦ h.imp (⟨·, le_rfl⟩) (⟨·, le_rfl⟩)).trans
    ((hQ p.2 q.2).lift (fun r ↦ (q.1, r)) fun _ _ h ↦ h.imp (⟨le_rfl, ·⟩) (⟨le_rfl, ·⟩))

theorem _root_.TopologyByExample.OrderConnected.of_orderBot [OrderBot P] : OrderConnected P :=
  fun p _ ↦ (Relation.ReflTransGen.single (.inr (bot_le : ⊥ ≤ p))).tail (.inl bot_le)

theorem metacompactSpace_prod [PseudoMetrizableSpace X] [PseudoMetrizableSpace Y] [Finite P]
    [Finite Q] : MetacompactSpace (D.Space × E.Space) :=
  (Homeomorph.metacompactSpace_iff (D.prodHomeomorph E)).1
    ((D.prod E).metacompactSpace fun _ ↦ toFinite _)

theorem pseudocompactSpace_prod [CompactSpace X] [CompactSpace Y] (hP : OrderConnected P)
    (hQ : OrderConnected Q) : PseudocompactSpace (D.Space × E.Space) :=
  (Homeomorph.pseudocompactSpace_iff (D.prodHomeomorph E)).1
    (((D.prod E).pseudocompactSpace_iff_of_orderConnected (hP.prod hQ)).2 ⟨fun f ↦
      ⟨(isCompact_range f.continuous).bddAbove, (isCompact_range f.continuous).bddBelow⟩⟩)

end DenseStrata

instance {X J : Type*} [TopologicalSpace X] [CompactSpace X] [Nonempty J] :
    CompactSpace (Sheets X J) :=
  ⟨Sheets.isInducing_fst.isCompact_iff.2 (by
    rw [image_univ, Sheets.surjective_fst.range_eq]
    exact isCompact_univ)⟩

namespace StrataProducts

theorem crownCantor_metacompactSpace :
    MetacompactSpace (CrownCantor.Space × OneDenseCantor.Space) :=
  DenseStrata.metacompactSpace_prod _ _

theorem crownCantor_pseudocompactSpace :
    PseudocompactSpace (CrownCantor.Space × OneDenseCantor.Space) :=
  DenseStrata.pseudocompactSpace_prod _ _ Crown.orderConnected .of_orderBot

theorem smallCrownCantor_metacompactSpace :
    MetacompactSpace (SmallCrownCantor.Space × OneDenseCantor.Space) :=
  DenseStrata.metacompactSpace_prod _ _

theorem smallCrownCantor_pseudocompactSpace :
    PseudocompactSpace (SmallCrownCantor.Space × OneDenseCantor.Space) :=
  DenseStrata.pseudocompactSpace_prod _ _ Crown.orderConnected .of_orderBot

theorem crownCube_metacompactSpace :
    MetacompactSpace (CrownCube.Space × OneDenseCube.Space) :=
  DenseStrata.metacompactSpace_prod _ _

theorem crownCube_pseudocompactSpace :
    PseudocompactSpace (CrownCube.Space × OneDenseCube.Space) :=
  DenseStrata.pseudocompactSpace_prod _ _ Crown.orderConnected .of_orderBot

theorem smallCrownCube_metacompactSpace :
    MetacompactSpace (SmallCrownCube.Space × OneDenseCube.Space) :=
  DenseStrata.metacompactSpace_prod _ _

theorem smallCrownCube_pseudocompactSpace :
    PseudocompactSpace (SmallCrownCube.Space × OneDenseCube.Space) :=
  DenseStrata.pseudocompactSpace_prod _ _ Crown.orderConnected .of_orderBot

theorem strip_metacompactSpace :
    MetacompactSpace (StratifiedStrip.Space × OneDenseCantor.Space) :=
  DenseStrata.metacompactSpace_prod _ _

theorem strip_pseudocompactSpace :
    PseudocompactSpace (StratifiedStrip.Space × OneDenseCantor.Space) :=
  DenseStrata.pseudocompactSpace_prod _ _ .of_orderBot .of_orderBot

end StrataProducts

end TopologyByExample
