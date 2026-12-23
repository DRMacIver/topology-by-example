/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBranch.Reflect
public import TopologyByExample.Forcing.CaptureBranch.Value

/-!
# Pure answers at a tree stage

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureIteration CaptureIteration.Plan CapturePatterns

variable {M : CTM.{u}} {C : Plan M.carrier true} {G H K : Set ZFSet.{u}}
variable {i j k f g p q r e e' n ξ η Z d m y U X a b c x t s T E F Y S L D : ZFSet.{u}}

namespace Link

variable {I : C.Iter f (insert j j)} (B : Link I U X)

open CaptureEvents

/-- The pure value at the given guide is exactly the existence of a
matching successor condition forcing the event with prefix in the filter. -/
theorem value_iff (hg : IsGeneric I.prev.poset G) (hs : IsFunction s)
    (hn : n ∈ C.indices) (hsn : ZFSet.pair j n ∈ s)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code I.poset T E) :
    (B.system hg).Value (B.guide hg n) (B.pull hg T E) t ↔
    ∃ p ∈ I.poset.P, restrict p j ∈ G ∧ Matches j (insert j j) s p C.indices ∧
      CaptureEvents.Forces I.poset E p t := by
  constructor
  · rintro ⟨a, ha, hm, hf⟩
    obtain ⟨ξ, hξ, rfl⟩ := B.table.tag hg hn ha hm
    have he := (mem_entries (wide := true)).mpr ⟨hn, hξ⟩
    obtain ⟨u, hu, hf'⟩ := (B.forces_pull hg he hT ht hE).mp hf
    have hp := I.prev.mem_iff.mp (hg.subset hu)
    exact ⟨_, I.mem_iff.mpr (hp.push I.last_mem he), by rw [push_cut hp]; exact hu,
      push_matches hp I.last_mem hn hξ hsn, hf'⟩
  rintro ⟨p, hp, hu, hm, hf⟩
  obtain ⟨ξ, hξ, hl⟩ := I.push_matching (I.mem_iff.mp hp) hs hn hsn hm
  obtain ⟨ha, hm⟩ := B.table.valid hg hn hξ
  exact ⟨_, ha, hm, (B.forces_pull hg (mem_entries.mpr ⟨hn, hξ⟩) hT ht hE).mpr
    ⟨_, hu, hf.mono hl⟩⟩

/-- A marked region forcing a slice gives a matching witness. -/
theorem witness_of_value (hg : IsGeneric I.prev.poset G) (hs : IsFunction s)
    (hn : n ∈ C.indices) (hsn : ZFSet.pair j n ∈ s)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code I.augmented T E)
    (hy : y ∈ (C.sys.tail I.mem).P) (hys : y ⊆ s)
    (hv : (B.system hg).Value (B.guide hg n) (B.pull hg T (I.slice y T E)) t) :
    I.Witness j G s E t := by
  obtain ⟨p, hp, hu, hm, hf⟩ :=
    (B.value_iff hg hs hn hsn hT ht (I.slice_code hy hT hE)).mp hv
  exact ⟨p, hp, hu, hm, y, hy, hys, I.forces_of_slice hE hf⟩

include B in
/-- A tree row supplies pure answers over its preceding cut. -/
theorem answers (hc : C.Sound f (insert j j)) : Answers I.prev I := by
  intro s hs G hg T E t hT ht hE
  obtain ⟨n, hn, hsn⟩ := hs.value I.last_mem (ZFSet.mem_irrefl _)
  obtain ⟨A, D⟩ := I.decision hE.mem (trans hT ht)
  obtain ⟨y, hy, hys, hd⟩ := (hs.tail I.prev.mem I.mem (sub_succ _)).spans D hc
  have hN := opposite_code I.augmented hT hE.mem
  have hYes := B.pull_code hg hT (I.slice_code hy hT hE).mem
  have hNo := B.pull_code hg hT (I.slice_code hy hT hN).mem
  have hT' : T ∈ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem hT
  have ht' := trans hT' ht
  obtain ⟨_, _, panel⟩ := (B.table.tree.data _ hg).guides
  rcases (B.system hg).decides (panel.family _ hn) hT' hYes ht with hv | ⟨a, ha, hm, hf⟩
  · exact .inl (B.witness_of_value hg hs.fn hn hsn hT ht hE hy hys hv)
  refine .inr (B.witness_of_value hg hs.fn hn hsn hT ht hN hy hys
    ⟨a, ha, hm, (CaptureEvents.forces_iff (M := M.extend _ hg) hNo ht').mpr ?_⟩)
  intro K hk hak
  have hn := hf.truth (opposite_code _ hT' hYes.mem).mem ht' hk hak
  exact (B.happens_pull hg hk ht).mpr
    ((D.slices (B.assemble_generic hg hk) hy hd hT ht hE).resolve_left fun h ↦
      ((happens_opposite hT' hYes hk ht).mp hn) ((B.happens_pull hg hk ht).mpr h))

end Link


end TopologyByExample.Forcing.CaptureBranch
