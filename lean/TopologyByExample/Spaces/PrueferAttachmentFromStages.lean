/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldLocalOld
public import TopologyByExample.Spaces.GoodManifoldPositiveAttachment
public import TopologyByExample.Spaces.PrueferAttachmentSelectedStage
public import TopologyByExample.Spaces.PrueferAttachmentUnselectedStage

/-!
# Constructing an attachment from coherent earlier stages

The actual glued old stage supplies the native strip, continuous blowdown,
closed countable origins, and retained fibre charts. At a limit stage the
forbidden origins are those of rank at least the new rank, and only the
one-level rank rises are selected. At other positive stages all old origins
are excluded. These choices instantiate the explicit attachment constructions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics PrueferAttachment

/-- A literal old origin never belongs to the original strip parametrization. -/
theorem oldOrigin_not_mem_native (a : PositiveIndex) (D : EarlierStages a.val)
    (b : OldOriginIndex a.val) : D.oldOrigin b ∉ range (nativeStripInOld a) := by
  rintro ⟨p, hp⟩
  have he : (p.2 : ℝ) = 1 := congrArg (fun y : old a.val ↦ height y.val) hp
  exact (ne_of_lt p.2.property.2) he

/-- Every coherent family of controlled earlier stages admits an actual controlled positive
attachment. All topology, chart, support, and compact-tail hypotheses are discharged here. -/
theorem exists_positiveAttachment_of_earlier (G : ClubGuessingStarSequence)
    (S : StationaryLevels) (a : PositiveIndex)
    (t : ∀ b, b < a.val → TopologicalSpace (stage b))
    (ht : ∀ b (hb : b < a.val), LocalControl G S b (t b hb))
    (hcoh : CoherentBefore a.val t) :
    let E := earlierStages G S a.val t ht hcoh
    letI : TopologicalSpace (old a.val) := inferInstanceAs (TopologicalSpace E.Old)
    Nonempty (PositiveAttachment G S a) := by
  let E := earlierStages G S a.val t ht hcoh
  let : TopologicalSpace (old a.val) := inferInstanceAs (TopologicalSpace E.Old)
  let eOld := Classical.choice (E.nonempty_homeomorph_old a.property)
  let : T2Space (old a.val) := eOld.isEmbedding.t2Space
  let : TopologicalSpace (OldOriginIndex a.val) :=
    TopologicalSpace.induced E.oldOrigin inferInstance
  have hs : IsOpenEmbedding (nativeStripInOld a) := E.isOpenEmbedding_piece none
  have hdense : DenseRange (nativeStripInOld a) :=
    LocalControl.denseRange_old_strip G S a.val t ht hcoh
  have hπ : Continuous (fun p : old a.val ↦ blowdown p.val) :=
    LocalControl.continuous_old_blowdown G S a.val t ht hcoh
  have ho : IsClosedEmbedding E.oldOrigin :=
    LocalControl.isClosedEmbedding_oldOrigin G S a.val t ht hcoh
  have hO : range E.oldOrigin = oldOriginSet a.val :=
    LocalControl.range_oldOrigin G S a.val t ht hcoh
  have horigin : ∀ b, E.oldOrigin b ∉ range (nativeStripInOld a) :=
    oldOrigin_not_mem_native a E
  by_cases hlim : IsSuccLimit a.val
  · let J : Set ℕ := {n | Active G S ⟨a.val, hlim⟩ n}
    let F := E.oldOrigin '' {q : OldOriginIndex a.val | S.level a.val ≤ S.level q.val.val}
    have hF : IsClosed F := LocalControl.isClosed_old_upper_rank G S a.val t ht hcoh _
    choose j hj hlabel using fun n ↦
      LocalControl.old_fibre_chart G S a.val t ht hcoh
        ⟨positiveLadder G ⟨a.val, hlim⟩ n, (G.ladder ⟨a.val, hlim⟩).below (n + 1)⟩
    have havoid : ∀ i : J, ∀ s : Fibre, oldLadderFibre G ⟨a.val, hlim⟩ i.val s ∉ F := by
      intro i s
      apply LocalControl.old_fibre_avoids_upper_rank G S a.val t ht hcoh (S.level a.val)
        ⟨positiveLadder G ⟨a.val, hlim⟩ i.val, (G.ladder ⟨a.val, hlim⟩).below (i.val + 1)⟩
      have hi := i.property
      change S.level ((G.ladder ⟨a.val, hlim⟩).point (i.val + 1)) + 1 = S.level a.val at hi
      change S.level ((G.ladder ⟨a.val, hlim⟩).point (i.val + 1)) < S.level a.val
      omega
    have hFM : F ⊆ (range (nativeStripInOld a))ᶜ := by
      rintro _ ⟨q, _, rfl⟩
      exact horigin q
    obtain ⟨C, hC, htail⟩ := @exists_selected_attachment G ⟨a.val, hlim⟩
      (inferInstanceAs (TopologicalSpace E.Old)) eOld.isEmbedding.t2Space
      (OldOriginIndex a.val) (TopologicalSpace.induced E.oldOrigin inferInstance) inferInstance
      J F hF j hj E.oldOrigin ho hlabel havoid hs hdense hπ horigin hFM
    refine ⟨⟨C, F, ?_, ?_, ?_⟩⟩
    · rw [← hO]
      exact hC
    · intro q hq hlevel
      exact ⟨⟨q, hq⟩, hlevel, rfl⟩
    · intro h K hK U hU
      obtain ⟨k, hk⟩ := eventually_atTop.mp (htail K hK U hU)
      refine ⟨k, ?_⟩
      intro n hn hactive
      exact hk n hn hactive
  · have hOM : oldOriginSet a.val ⊆ (range (nativeStripInOld a))ᶜ := by
      rw [← hO]
      rintro _ ⟨q, rfl⟩
      exact horigin q
    obtain ⟨C, hC⟩ := exists_unselected_attachment a hs hdense hπ (hO ▸ ho.isClosed_range) hOM
    refine ⟨⟨C, oldOriginSet a.val, hC, ?_, ?_⟩⟩
    · intro q hq _
      exact ⟨q, rfl⟩
    · intro h
      exact (hlim h).elim

end TopologyByExample.GoodManifold
