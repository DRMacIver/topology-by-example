/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianForkProducts
import all TopologyByExample.Theorems.ArtinianAttachmentProduct

/-!
# Two successive attachments over disconnected finite spaces

Connectedness of the finite factor is unnecessary for the action
and dimension calculations. For a disconnected factor the extension
cannot have a cut point. With a generic point in the second factor
we also obtain an exact dimension test without ultraconnectedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ForkArms

open ChainAttachment
open MarkedFibres.InfiniteBase (Controlled)

universe u

variable {F Y : Type u} [TopologicalSpace F] [TopologicalSpace Y] {m : Fin 3}
  [Finite F] [Nonempty F] [T0Space F]
  [Infinite Y] [ArtinianSpace Y] [T0Space Y]

private theorem ultra_of_dim (hb : HasGenericPoint Y)
    (hd : DimAtMostOneSpace (Product F Y m)) : UltraconnectedSpace Y := by
  obtain ⟨b, hb⟩ := hb.out
  have : AlexandrovDiscrete Y := ArtinianSpace.alexandrov
  have ho : IsOpen ({b} : Set Y) := by
    have he : nhdsKer {b} = {b} := Set.Subset.antisymm (fun _ hy ↦
      ((mem_nhdsKer_singleton.mp hy).antisymm (hb _)).eq : nhdsKer {b} ⊆ {b})
        subset_nhdsKer
    rw [← he]
    exact isOpen_nhdsKer
  obtain ⟨c⟩ := finite_closed_nonempty (F := F)
  let i : MultiMarks.Indices F Y := (c, ⟨b, ho⟩)
  let D := First (MultiMarks.point (F := F) (Y := Y))
  let f : F × Y → D := old
  have ht : DimAtMostOneSpace D := ⟨dimension_restrict hd.out⟩
  refine ⟨fun y z ↦ ?_⟩
  by_contra hn
  have hdis : Disjoint (closure {y}) (closure {z}) := disjoint_left.mpr
    fun t hy hz ↦ hn ⟨t, hy, hz⟩
  have hcl : IsClosedEmbedding f := old_closed
  have hsep (S : Set (F × Y)) : Disjoint ({arm i ⊤} : Set D) (f '' S) := by
    simp [f, D, First]
  have hp (t : Y) : (arm i 0 : D) ⤳ old (c.val, t) := across.mpr
    ⟨Fin.zero_le _, specializes_prod.mpr ⟨specializes_rfl, hb _⟩⟩
  exact ChainAttachment.three (arm_isClosed.mpr ⟨rfl, by decide⟩)
    (hcl.isClosedMap _ (isClosed_closure.preimage continuous_snd))
    (hcl.isClosedMap _ (isClosed_closure.preimage continuous_snd))
    (hsep _) (hsep _) (disjoint_image_of_injective hcl.injective (hdis.preimage Prod.snd))
    (arm i 0) ⟨_, mem_singleton _, arm_spec.mpr ⟨rfl, le_top⟩⟩
    ⟨_, mem_image_of_mem f (show (c.val, y) ∈ Prod.snd ⁻¹' closure {y}
      from subset_closure (mem_singleton _)), hp _⟩
    ⟨_, mem_image_of_mem f (show (c.val, z) ∈ Prod.snd ⁻¹' closure {z}
      from subset_closure (mem_singleton _)), hp _⟩ ht

/-- The two-stage construction over a disconnected finite factor retains all
agreement properties, including the action, and has no cut points. -/
theorem disconnected [PreconnectedSpace Y] (hf : ¬PreconnectedSpace F)
    (h : InitialChains Y (Nat.card F))
    (hn : ¬HasClosedPoint Y) (hm : m < ⊤) :
    Agreement (Product F Y m) (F × Y) ∧
    ¬PreconnectedSpace (Product F Y m) ∧ HasClosedPoint (Product F Y m) ∧
    ¬HasCutPoint (Product F Y m) ∧ Controlled (univ : Set (Product F Y m)) ∧
    ¬CollectionwiseHausdorffSpace (Product F Y m) ∧ ¬PseudonormalSpace (Product F Y m) ∧
    ¬NormalSpace (Product F Y m) ∧ ¬ExtremallyDisconnected (Product F Y m) ∧
    (∀ d, CoveringDimLe (Product F Y m) d → CoveringDimLe (F × Y) d) ∧
    (UltraconnectedSpace Y → ∀ d, 1 ≤ d →
      (CoveringDimLe (Product F Y m) d ↔ CoveringDimLe (F × Y) d)) ∧
    (UltraconnectedSpace Y → (DimAtMostOneSpace (Product F Y m) ↔ DimAtMostOneSpace (F × Y))) ∧
    (HasGenericPoint Y → (DimAtMostOneSpace (Product F Y m) ↔
      DimAtMostOneSpace (F × Y) ∧ UltraconnectedSpace Y)) := by
  have : ArtinianSpace F := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens F))
  have : ArtinianSpace (F × Y) := ArtinianSpace.prod
  have : Nonempty (MultiMarks.Indices F Y) := MultiMarks.nonempty
  have : Finite (MultiMarks.Indices F Y) := MultiMarks.finite
  have hl : RigidChainProduct.PreservesLines F Y := h.preserves
  have hc : ¬HasClosedPoint (F × Y) := product_no_closed hn
  have hp : ¬PseudonormalSpace (Product F Y m) := not_pseudonormal hm
  have ha : Agreement (Product F Y m) (F × Y) :=
    agreement hc hm MultiMarks.antichain (MultiMarks.permuted hl)
  have hh : ¬PreconnectedSpace (Product F Y m) := by
    intro he
    have : PreconnectedSpace (F × Y) := ha.algebraic.connected.mp he
    apply hf
    apply preconnectedSpace_iff_univ.mpr
    rw [← (Prod.fst_surjective (β := Y) (α := F)).range_eq, ← image_univ]
    exact isPreconnected_univ.image _ continuous_fst.continuousOn
  have hd (_ : UltraconnectedSpace Y) (d : ℕ) (h' : 1 ≤ d) :
      CoveringDimLe (Product F Y m) d ↔ CoveringDimLe (F × Y) d :=
    (dimension h').trans (MultiMarks.terminal_dimension h')
  have ho (hu : UltraconnectedSpace Y) :
      DimAtMostOneSpace (Product F Y m) ↔ DimAtMostOneSpace (F × Y) :=
    ⟨fun h' ↦ ⟨(hd hu 1 le_rfl).mp h'.out⟩, fun h' ↦ ⟨(hd hu 1 le_rfl).mpr h'.out⟩⟩
  refine ⟨ha, hh, new_closed hm, fun h' ↦ hh h'.toPreconnectedSpace,
    controlled hc hm MultiMarks.antichain (MultiMarks.permuted hl)
      (MultiMarks.controlled_product hl (MultiMarks.controlled h hn)),
    not_collectionwise hc hm, hp, fun _ ↦ hp PseudonormalSpace.of_normal, not_extremal,
    fun _ h' ↦ dimension_restrict (dimension_restrict h'), hd, ho, fun hb ↦ ?_⟩
  exact ⟨fun h' ↦ ⟨(ho (ultra_of_dim hb h')).mp h', ultra_of_dim hb h'⟩,
    fun h' ↦ (ho h'.2).mpr h'.1⟩

end TopologyByExample.ForkArms
