/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Reads

/-!
# Restrictions protecting the surviving rows of a promise

The restriction uses one earlier reading of the finite pattern. All
its target prefixes are shorter than the submodel height. For a
paired condition the point sets on the two sides agree, although the
actual lists of rows can be different.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open CoherentTree SouslinPair PPointLimit PartitionTight

namespace BranchLadder

variable (B : BranchLadder V)
  {s t d r i j p q a b x y z w u v e f α β γ δ : ZFSet.{u}}

variable {θ K L h Y : ZFSet.{u}}

/-- A proposed final addition preserves each individual promise already
issued in the submodel. -/
def Extra (K Y : ZFSet.{u}) : Prop :=
  ∀ p ∈ side B.table.forcing K, ∀ b u f a, B.table.ticket b u f a ∈ p →
    B.table.Live b f a (p ∪ Y)

/-- Without an extra insertion all the promises are already live. -/
theorem extra_empty (K : ZFSet.{u}) : B.Extra K ∅ := by
  intro p hp b u f a hx
  have h := (B.table.forcing.mem_conds.mp (ZFSet.mem_inter.mp hp).2).2.2.2 _ hx
  have hl := (B.table.issued.mp h).2.2.2.2.2
  exact B.table.restrict hl fun _ h _ ↦
    (ZFSet.mem_union.mp h).resolve_right (ZFSet.notMem_empty _)

/-- A condition of a submodel uses only short target prefixes. -/
theorem short (H : Model V θ K) (hp : p ∈ side B.table.forcing K)
    (hx : B.table.ticket b u f a ∈ p) : ∀ v ∈ u, dom v ⊆ Model.height V K := by
  obtain ⟨hk, hc⟩ := ZFSet.mem_inter.mp hp
  have hm := B.table.forcing.mem_conds.mp hc
  have hu : u ∈ b3FinSubsetsIn V B.T := (B.table.issued.mp (hm.2.2.2 _ hx)).2.1
  have hxk := H.countable_subset hk hm.2.2.1 hx
  have huk : u ∈ K := (H.unpair (H.unpair (H.unpair
    (H.unpair (H.unpair hxk).2).2).1).1).2
  intro v hv
  have hvt := ((mem_finSubsetsIn_iff B.tree).mp hu).1 hv
  have hvk := fin_subset H B.tree hu huk hv
  exact TreePoset.dom_subset_height H B.souslin hvt hvk

/-- A ticket on either side is ready for the individual inspection. -/
theorem prelive (C : Limits B.table.forcing θ K L h (B.masks (Model.height V K)))
    (hK : B.Extra K Y) (hL : B.Extra L Y)
    (hp : p ∈ side B.table.forcing K) (hx : B.table.ticket b u f a ∈ both h p) :
    b ∈ B.T ∧ u ∈ b3FinSubsetsIn V B.T ∧ f ∈ B.table.families ∧
      a ∈ powersetIn V B.X ∧ B.table.toScheme.Legal u f ∧
      (∀ v ∈ u, dom v ⊆ Model.height V K) ∧ B.table.Live b f a (both h p ∪ Y) := by
  obtain ⟨hk, hc⟩ := ZFSet.mem_inter.mp hp
  have hi : apply h p ∈ B.poset.P := C.fixed ▸ (C.iso.mem_iff hk C.left).mp hc
  have hq : apply h p ∈ side B.table.forcing L := ZFSet.mem_inter.mpr ⟨C.iso.image hk, hi⟩
  rcases ZFSet.mem_union.mp hx with hx | hx
  · obtain ⟨hb, hu, hf, ha, hl, -⟩ := B.table.issued.mp
      ((B.table.forcing.mem_conds.mp hc).2.2.2 _ hx)
    refine ⟨hb, hu, hf, ha, hl, B.short C.iso.model₁ hp hx, B.table.restrict
      (hK _ hp b u f a hx) ?_⟩
    intro y hy hyx
    exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hy).imp_left fun h ↦ B.same C hp h hyx)
  obtain ⟨hb, hu, hf, ha, hl, -⟩ := B.table.issued.mp
    ((B.table.forcing.mem_conds.mp hi).2.2.2 _ hx)
  refine ⟨hb, hu, hf, ha, hl, ?_, B.table.restrict (hL _ hq b u f a hx) ?_⟩
  · rw [C.iso.height_eq]
    exact B.short C.iso.model₂ hq hx
  intro y hy hyx
  exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hy).imp_left fun h ↦
    (B.agree C hp hyx).mp (B.same C hp h hyx))

/-- All surviving rows sufficiently high have a suitable colour at the
first model height. -/
theorem supply (C : Limits B.table.forcing θ K L h (B.masks (Model.height V K)))
    (hy : Y ∈ V) (hK : B.Extra K Y) (hL : B.Extra L Y) :
    B.table.Supply θ K L h (B.masks (Model.height V K)) Y := by
  have hδ := C.iso.model₁.height_mem
  refine ⟨C, B.souslin, B.masks_count hδ, hy, ?_⟩
  intro p hp b u f a hx
  obtain ⟨hb, hu, hf, ha, hl, hs, hm⟩ := B.prelive C hK hL hp hx
  refine ⟨hb, hu, hf, ha, hl, ?_⟩
  intro r hr hbr
  have ho := isOrdinal_aleph1In (M := V)
  obtain ⟨t, ht, hdt, hrt⟩ := B.souslin.2.2.2.2.1 _ hr _
    (union_mem_of_isOrdinal ho (B.souslin.isOrdinal_dom hr) hδ)
    (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  obtain ⟨d, hd, htd, y, hy', hf', hv⟩ := hm t ht (fun _ h ↦ hrt (hbr h))
  have hle : Model.height V K ⊆ dom d := by
    intro i hi
    have hit : i ∈ dom t := by rw [hdt]; exact ZFSet.mem_union.mpr (.inr hi)
    obtain ⟨b, hb⟩ := mem_dom.mp hit
    exact mem_dom.mpr ⟨b, htd hb⟩
  have hys : y ⊆ B.X := (B.table.toScheme.mem_sets.mp hy').2
  obtain ⟨-, -, -, e, he, heq⟩ := B.read_rule hys (hl _ hf')
  obtain ⟨z, hz, hcov⟩ := B.cover_row hδ hu hd hle hs he
  refine ⟨d, hd, fun _ h ↦ htd (hrt h), z, hz, y, hy', hf',
    (B.table.permits_iff C hp).mpr ⟨fun x hx ↦ hv x (ZFSet.mem_union.mpr (.inl hx)),
      fun x hx ↦ hv x (ZFSet.mem_union.mpr (.inr hx))⟩, ?_⟩
  intro x hx hxy
  obtain ⟨s, -, i, hi, rfl⟩ := ZFSet.mem_prod.mp (B.sub (hys hxy))
  have hiδ : i ∈ Model.height V K := by
    rcases ZFSet.mem_union.mp hx with hx | hx
    · exact ZFSet.mem_inter.mpr ⟨(C.iso.model₁.unpair hx).2, hi⟩
    rw [C.iso.height_eq]
    exact ZFSet.mem_inter.mpr ⟨(C.iso.model₂.unpair hx).2, hi⟩
  exact hcov s i hiδ (heq ▸ hxy)

end BranchLadder

end TopologyByExample.Forcing.TreePromises
