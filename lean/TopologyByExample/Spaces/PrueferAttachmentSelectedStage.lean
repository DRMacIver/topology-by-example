/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferAttachmentStage

/-!
# Constructing a controlled attachment at a limit stage

Retained charts on the selected earlier fibres construct the supported motion,
the flat coefficient, and the relative slit completion. The resulting exact
sum topology has all new-stage controls and captures every fixed compact fibre
head along the selected ladder. Closed forbidden origins are avoided throughout.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Topology Filter

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics PrueferAttachment

attribute [local instance] oldPositiveLimitTopology

/-- The literal earlier fibre at one positive ladder point, in the old-stage carrier. -/
def oldLadderFibre (G : ClubGuessingStarSequence) (a : LimitStage) (n : ℕ)
    (s : Fibre) : old a.val :=
  ⟨fibrePoint (positiveLadder G a n) s, (G.ladder a).below (n + 1)⟩

/-- The actual controlled one-fibre attachment at a limit stage. The hypotheses concern
only already constructed old-stage topology and retained charts; the new topology,
ambient placement, and compact-tail behavior are constructed in the proof. -/
theorem exists_selected_attachment (G : ClubGuessingStarSequence) (a : LimitStage)
    [TopologicalSpace (old a.val)] [T2Space (old a.val)]
    {A : Type*} [TopologicalSpace A] [Countable A]
    (J : Set ℕ) (F : Set (old a.val)) (hF : IsClosed F)
    (j : ℕ → Attached planeSlit → old a.val) (hj : ∀ n, IsOpenEmbedding (j n))
    {o : A → old a.val} (ho : IsClosedEmbedding o)
    (hlabel : ∀ n s, j n (fibre planeSlit s) = oldLadderFibre G a n s)
    (havoid : ∀ i : J, ∀ s : Fibre, oldLadderFibre G a i.val s ∉ F)
    (hs : IsOpenEmbedding (nativeStripInOld (positiveLimit G a)))
    (hdense : DenseRange (nativeStripInOld (positiveLimit G a)))
    (hπ : Continuous (fun p : old a.val ↦ blowdown p.val))
    (horigin : ∀ b, o b ∉ range (nativeStripInOld (positiveLimit G a)))
    (hFM : F ⊆ (range (nativeStripInOld (positiveLimit G a)))ᶜ) :
    ∃ D : SlitCompletion.Data (old a.val) Fibre,
      AttachmentControl (positiveLimit G a) (range o) F D ∧
      ∀ K : Set Fibre, IsCompact K → ∀ W ∈ 𝓝 (D.fibre fibreZero),
        ∀ᶠ n : ℕ in atTop, n ∈ J → (D.old ∘ oldLadderFibre G a n) '' K ⊆ W := by
  let : T2Space (old (positiveLimit G a).val) := inferInstanceAs (T2Space (old a.val))
  obtain ⟨ε, H, c, hε, hinto, hfixF, _, horigfix, ⟨K, hK, hfixK, hpres⟩,
      hcont, hc, hzero, hshrink, hcentral⟩ :=
    exists_selected_nativePlacement G a J F hF (fun _ ↦ planeSlit) exhaustingHead j hj ho
      hlabel (fun i s _ ↦ by rw [hlabel]; exact havoid i s) hs hdense hπ
  let E := selectedFibreTubes J (fun _ ↦ planeSlit) exhaustingHead j ε
  let D := nativeSlitData (positiveLimit G a) hs H hπ c hcont hc hzero
  have hE : ∀ n, IsCompact (E n) := by
    intro n
    by_cases hn : n ∈ J
    · simpa only [E, selectedFibreTubes, selectedSets, dite_eq_left hn] using
        (isCompact_fibreTube planeSlit (exhaustingHead n) (ε ⟨n, hn⟩)).image (hj n).continuous
    · simp [E, selectedFibreTubes, hn]
  have hintoM : ∀ n, H '' E n ⊆ range (nativeStripInOld (positiveLimit G a)) :=
    fun n ↦ (hinto n).trans inter_subset_left
  have htailE : ∀ W ∈ 𝓝 (D.fibre fibreZero), ∀ᶠ n : ℕ in atTop, D.old '' E n ⊆ W :=
    fun _ hW ↦ nativeSlit_envelopes_shrink (positiveLimit G a) hs H hπ c hcont hc hzero
      E hintoM hshrink hW
  have hend := nativeJoinedChart_end (positiveLimit G a) hs.isEmbedding H hπ K
    (selectedOldBands G a J F) (fun n ↦ (hK n).1) (fun n ↦ (hK n).2)
    (fun _ hW ↦ selectedOldBands_shrink G a J F hW) hfixK hpres
  have hFU : F ⊆ (H ⁻¹' range (nativeStripInOld (positiveLimit G a)))ᶜ := by
    intro y hy hmem
    exact hFM hy (by simpa only [mem_preimage, hfixF hy, id_eq] using hmem)
  have htrace := joined_origin_trace (positiveLimit G a) o H E horigin hintoM horigfix
  have hcontrol : AttachmentControl (positiveLimit G a) (range o) F D := by
    apply nativeSlit_control (positiveLimit G a) hs hdense H hπ c hcont hc hzero hend hcentral
      ho.isClosed_range hF hFU (fun n ↦ range o ∩ E n)
      (fun n ↦ (hE n).inter_left ho.isClosed_range) htrace
    intro W hW
    filter_upwards [htailE W hW] with n hn
    exact (image_mono inter_subset_right).trans hn
  refine ⟨D, hcontrol, ?_⟩
  intro L hL W hW
  apply compactTail_of_cofinal_heads_selected
    (fun n ↦ D.old ∘ oldLadderFibre G a n) exhaustingHead (D.fibre fibreZero)
    (fun n ↦ n ∈ J) cofinal_exhaustingHead ?_ hL hW
  intro V hV
  filter_upwards [htailE V hV] with n hn hactive
  rintro _ ⟨s, hs, rfl⟩
  apply hn
  refine ⟨oldLadderFibre G a n s, ?_, rfl⟩
  change oldLadderFibre G a n s ∈ selectedFibreTubes J (fun _ ↦ planeSlit) exhaustingHead j ε n
  rw [selectedFibreTubes, selectedSets_mem J _ (⟨n, hactive⟩ : J)]
  rw [← hlabel n s]
  apply mem_image_of_mem
  exact interior_subset (fibre_initial_subset_interior_tube planeSlit (exhaustingHead n)
    (hε ⟨n, hactive⟩).1 ⟨s, hs, rfl⟩)

end TopologyByExample.GoodManifold
