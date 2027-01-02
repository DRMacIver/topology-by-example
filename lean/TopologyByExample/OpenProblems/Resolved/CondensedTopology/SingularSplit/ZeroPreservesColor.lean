/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SyntaxFlipAction
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.System
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.LocalColor
import TopologyByExample.Forcing.Boolean.Minimality
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Flips preserve the prefix model and the colors

Each flip and its inverse have a graph in the ground model. They generate
the same generic extension. On a smaller alphabet their actions agree with
the full action, which preserves the supports entering the color rule.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy.Flip

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V} {Q : ForcingPoset V}
  {I L w p E B l X : ZFSet.{u}} {G H : Set ZFSet.{u}}
  {hi : I ∈ V} {hl : L ∈ V} {hw : w ∈ V}

/-- The restricted motion preserves every support test on the full alphabet. -/
theorem codes_iff (hs : I ⊆ D.I) (ht : L ⊆ D.L) (hP : Q.P ⊆ (frame hi hl).W)
    (hm : (motion hi hl hw).Preserves Q) (hp : p ∈ Q.P) :
    (motion hi hl hw).fn p ∈ codesOn D Q.P E B ↔ p ∈ codesOn D Q.P E B := by
  rw [mem_codesOn, mem_codesOn, hm.mem, ← support_subset_iff isOrdinal_aleph1In,
    ← support_subset_iff isOrdinal_aleph1In, ← restrict D.memI D.memL hw hi hl hs ht (hP hp),
    support_iff D.memI D.memL hw (frame_mono hi hl D.memI D.memL hs ht (hP hp))]

/-- The sets used to assign the colors are unchanged by the action. -/
theorem hue_eq (hs : I ⊆ D.I) (ht : L ⊆ D.L) (hP : Q.P ⊆ (frame hi hl).W)
    (hm : (motion hi hl hw).Preserves Q) (hG : G ⊆ Q.P) :
    Hue D Q X ((motion hi hl hw).fn '' G) l = Hue D Q X G l := by
  have he (E B : ZFSet.{u}) :
      Rd Q X ((motion hi hl hw).fn '' G) (codesOn D Q.P E B) = Rd Q X G (codesOn D Q.P E B) :=
    (hm.outer hP).rd_image hG fun _ hp ↦ codes_iff hs ht hP hm hp
  rw [Hue, Hue, he, he]

/-- The generic set is transported by the graph in the ground model. -/
theorem extension_sub (hP : Q.P ⊆ (frame hi hl).W) (hm : (motion hi hl hw).Preserves Q)
    (hG : IsGeneric Q G) :
    genericExtension V Q.P ((motion hi hl hw).fn '' G) ⊆ genericExtension V Q.P G := by
  let N := genericExtension V Q.P G
  let : TransitiveModel N := transitiveModel_genericExtension hG
  have hs : V ⊆ N := subset_genericExtension Q hG.one_mem
  have hg : genericSet Q G ∈ N := genericSet_mem_genericExtension Q hG.toIsFilter
  obtain ⟨r, hr, _, he⟩ := exists_graph hi hl hw
  have hr' := hs hr
  have hsub : (motion hi hl hw).fn '' G ⊆ Q.P := by
    rintro _ ⟨p, hp, rfl⟩
    exact (hm.mem _).2 (hG.subset hp)
  apply genericExtension_subset_of_mem Q hsub hs
  have hd : Definable1 N fun p ↦ ∃ x ∈ genericSet Q G, apply r x = p := by zfdef
  have h : genericSet Q ((motion hi hl hw).fn '' G) =
      ZFSet.sep (fun p ↦ ∃ x ∈ genericSet Q G, apply r x = p) Q.P := by
    ext p
    rw [mem_genericSet hsub, ZFSet.mem_sep]
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨(hm.mem _).2 (hG.subset hx), x, (mem_genericSet hG.subset).2 hx,
        he x (hP (hG.subset hx))⟩
    rintro ⟨_, x, hx, rfl⟩
    have hx' := (mem_genericSet hG.subset).1 hx
    exact ⟨x, hx', (he x (hP (hG.subset hx'))).symm⟩
  rw [h]
  exact sep_mem_of_definable hd (hs Q.P_mem)

theorem extension_eq (hP : Q.P ⊆ (frame hi hl).W) (hm : (motion hi hl hw).Preserves Q)
    (hG : IsGeneric Q G) (hH : IsGeneric Q ((motion hi hl hw).fn '' G)) :
    genericExtension V Q.P ((motion hi hl hw).fn '' G) = genericExtension V Q.P G := by
  refine Set.Subset.antisymm (extension_sub hP hm hG) ?_
  have h := extension_sub hP hm hH
  rwa [Set.image_image,
    show (fun x ↦ (motion hi hl hw).fn ((motion hi hl hw).fn x)) = id from
    funext (motion_twice hi hl hw), Set.image_id] at h

variable {C C' T T' : ZFSet.{u}} {N : Set ZFSet.{u}} [TransitiveModel N]

/-- Equal colors on the Cantor points suffice for exact equality of the full tables. -/
theorem table_eq (hT : Rounds.Table N L C T) (hT' : Rounds.Table N L C' T')
    (h : ∀ x ∈ cantorRealsIn N, apply C x = apply C' x) : T = T' := by
  apply isFunc_ext hT.func hT'.func
  intro a ha
  rw [hT.value ha, hT'.value ha]
  unfold Rounds.row
  have he : TraceFamily.allowed N (cantorRealsIn N) C a =
      TraceFamily.allowed N (cantorRealsIn N) C' a := by
    ext K
    rw [TraceFamily.mem_allowed cantorRealsIn_mem, TraceFamily.mem_allowed cantorRealsIn_mem]
    refine and_congr_right fun hk ↦ ?_
    unfold TraceFamily.Bounded
    refine exists_congr fun S ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      exists_congr fun F ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        forall_congr' fun x ↦ forall_congr' fun hx ↦ ?_
    rw [h x (hk.2 hx)]
  rw [he]

assert_standard_axioms extension_eq

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy.Flip
