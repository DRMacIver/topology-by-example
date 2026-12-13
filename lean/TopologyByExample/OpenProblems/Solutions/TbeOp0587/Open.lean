/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0587.Base

/-!
# Openness for a single marked compact set

Shrink the upper Vietoris condition to an open neighborhood with closure inside it.
Nearby target compact sets lift by taking the full preimage inside this closure. The
open map supplies lifts of the marks there satisfying any prescribed finite list of
open conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0587

open TopologicalSpace Topology Set Function Filter

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  [CompactSpace X] [T2Space X] [T2Space Y] {f : X → Y}

/-- A neighborhood of a compactum admits lifts containing every choice of lifts
of the marks inside a common open set. -/
private theorem lift_compacts (hf : Continuous f) (ho : IsOpenMap f)
    (K : NonemptyCompacts X) {U : Set (NonemptyCompacts X)} (hU : U ∈ 𝓝 K) :
    ∃ V : Set X, IsOpen V ∧ (K : Set X) ⊆ V ∧
      ∀ᶠ B : NonemptyCompacts Y in 𝓝 (NonemptyCompacts.map f hf K), (B : Set Y) ⊆ f '' V ∧
        ∃ A ∈ U, NonemptyCompacts.map f hf A = B ∧ V ∩ f ⁻¹' (B : Set Y) ⊆ A := by
  obtain ⟨_, ⟨u, ⟨hu, _, huopen⟩, rfl⟩, ⟨hsub, hmeet⟩, hle⟩ :=
    NonemptyCompacts.isTopologicalBasis.mem_nhds_iff.mp hU
  obtain ⟨V, hV, hKV, hcl⟩ :=
    normal_exists_closure_subset K.isCompact.isClosed (isOpen_sUnion huopen) hsub
  refine ⟨V, hV, hKV, ?_⟩
  have hUpper : ∀ᶠ B : NonemptyCompacts Y in 𝓝 (NonemptyCompacts.map f hf K),
      (B : Set Y) ⊆ f '' V :=
    (NonemptyCompacts.isOpen_subsets_of_isOpen (ho _ hV)).mem_nhds (image_mono (f := f) hKV)
  have hLower : ∀ᶠ B : NonemptyCompacts Y in 𝓝 (NonemptyCompacts.map f hf K),
      ∀ R ∈ u, ((B : Set Y) ∩ f '' (R ∩ V)).Nonempty := by
    refine hu.eventually_all.mpr fun R hR ↦
      (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen (ho _ ((huopen R hR).inter hV))).mem_nhds ?_
    obtain ⟨x, hx, hxR⟩ := hmeet R hR
    exact ⟨f x, ⟨x, hx, rfl⟩, x, ⟨hxR, hKV hx⟩, rfl⟩
  filter_upwards [hUpper, hLower] with B hB hmeetB
  let S := closure V ∩ f ⁻¹' (B : Set Y)
  have hS : IsCompact S := (isClosed_closure.inter (B.isCompact.isClosed.preimage hf)).isCompact
  have hSB : f '' S = B := by
    rw [image_inter_preimage, inter_eq_right.mpr (hB.trans (image_mono subset_closure))]
  have hne : S.Nonempty := by
    have : (f '' S).Nonempty := hSB.symm ▸ B.nonempty
    exact this.of_image
  refine ⟨hB, ⟨⟨S, hS⟩, hne⟩, hle ⟨inter_subset_left.trans hcl, ?_⟩,
    NonemptyCompacts.ext hSB, inter_subset_inter_left _ subset_closure⟩
  intro R hR
  obtain ⟨_, hy, x, ⟨hxR, hxV⟩, rfl⟩ := hmeetB R hR
  exact ⟨x, ⟨subset_closure hxV, hy⟩, hxR⟩

private theorem unit_embedding :
    IsEmbedding (fun z : Obj Unit X ↦ (z.val.1 (), z.val.2)) := by
  have := compactSpace_obj Unit X
  have hc : Continuous (fun z : Obj Unit X ↦ (z.val.1 (), z.val.2)) := by fun_prop
  have hi : Injective (fun z : Obj Unit X ↦ (z.val.1 (), z.val.2)) := by
    intro z w h
    obtain ⟨ha, hb⟩ := Prod.mk.inj h
    exact Subtype.ext (Prod.ext (funext fun i ↦ ha) hb)
  exact (hc.isClosedEmbedding hi).isEmbedding

/-- Direct image on compact sets carrying a sequence of marks preserves openness. -/
theorem isOpenMap_act_unit (hf : Continuous f) (ho : IsOpenMap f) :
    IsOpenMap (act Unit f) := by
  refine isOpenMap_iff_nhds_le.mpr fun z S hS ↦ ?_
  rw [Filter.mem_map, unit_embedding.isInducing.nhds_eq_comap] at hS
  obtain ⟨R, hR, hRS⟩ := Filter.mem_comap.mp hS
  rw [nhds_prod_eq] at hR
  obtain ⟨U, hU, W, hW, hUW⟩ := Filter.mem_prod_iff.mp hR
  obtain ⟨V, hV, hKV, hLift⟩ := lift_compacts hf ho (z.val.1 ()) hU
  obtain ⟨_, ⟨G, F, hG, rfl⟩, hzG, hGW⟩ :=
    (isTopologicalBasis_pi (X := fun _ : ℕ ↦ X)
      fun _ ↦ isTopologicalBasis_opens).mem_nhds_iff.mp hW
  have hset : Tendsto (fun y : Obj Unit Y ↦ y.val.1 ()) (𝓝 (act Unit f z))
      (𝓝 (NonemptyCompacts.map f hf (z.val.1 ()))) := by
    rw [← act_sets hf]
    exact (show Continuous (fun y : Obj Unit Y ↦ y.val.1 ()) by fun_prop).tendsto _
  have hm : ∀ᶠ y in 𝓝 (act Unit f z), ∀ n ∈ F, y.val.2 n ∈ f '' (V ∩ G n) := by
    refine F.eventually_all.mpr fun n hn ↦ ?_
    have hc : Continuous (fun y : Obj Unit Y ↦ y.val.2 n) := by fun_prop
    refine ((ho _ (hV.inter (hG n hn))).preimage hc).mem_nhds ?_
    exact ⟨z.val.2 n, ⟨hKV (z.property () n), hzG n hn⟩, (act_marks hf z n).symm⟩
  filter_upwards [hset.eventually hLift, hm] with y hy hyG
  obtain ⟨hB, A, hA, hAB, hAV⟩ := hy
  have hseq (n : ℕ) : ∃ x ∈ V, (n ∈ F → x ∈ G n) ∧ f x = y.val.2 n := by
    by_cases hn : n ∈ F
    · obtain ⟨x, ⟨hx, hxG⟩, he⟩ := hyG n hn
      exact ⟨x, hx, fun _ ↦ hxG, he⟩
    · obtain ⟨x, hx, he⟩ := hB (y.property () n)
      exact ⟨x, hx, fun h ↦ (hn h).elim, he⟩
  choose x hx hxG he using hseq
  let w : Obj Unit X := ⟨(fun _ ↦ A, x), fun _ n ↦ hAV ⟨hx n, show f (x n) ∈ y.val.1 () by
    rw [he n]; exact y.property () n⟩⟩
  have hw : act Unit f w = y := by
    refine Subtype.ext (Prod.ext (funext fun i ↦ ?_) (funext fun n ↦ ?_))
    · exact (act_sets hf w i).trans hAB
    · exact (act_marks hf w n).trans (he n)
  have hwS : act Unit f w ∈ S := hRS (show (w.val.1 (), w.val.2) ∈ R from
    hUW ⟨hA, hGW hxG⟩)
  exact hw ▸ hwS

end TopologyByExample.OpenProblems.Solutions.TbeOp0587
