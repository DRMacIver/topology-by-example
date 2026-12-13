/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0696.Family
public import TopologyByExample.OpenProblems.Solutions.TbeOp0696.Rim

/-!
# Filling faces by unions of compact sets

Taking a union over a compact connected parameter space preserves compactness,
connectedness when required, and bounds on the Hausdorff distance to a fixed set.
Applied to a sweep of the boundary, this deforms any boundary map to a constant.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0696

open TbeOp0508

open Metric

variable {X K Z : Type} [MetricSpace X] [TopologicalSpace K] [CompactSpace K]
  [ConnectedSpace K] [TopologicalSpace Z] {P : Prop}

omit [CompactSpace K] in
private theorem joined (f : K → Family X P) (hf : Continuous f) :
    P → IsConnected (⋃ k, (f k).val : Set X) := by
  classical
  intro hP
  have hm (k : K) : ((f k).val : Set X) ⊆ ⋃ k, ((f k).val : Set X) :=
    subset_iUnion (fun j ↦ ((f j).val : Set X)) k
  refine ⟨((f (Classical.arbitrary K)).val.nonempty).mono (hm _), ?_⟩
  intro U V hu hv huv hU hV
  let hit (A : Set X) := {k | (((f k).val : Set X) ∩ A).Nonempty}
  have ho (A : Set X) (ha : IsOpen A) : IsOpen (hit A) :=
    (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen ha).preimage hf.subtypeVal
  have het (A : Set X) (ha : ((⋃ k, ((f k).val : Set X)) ∩ A).Nonempty) :
      (univ ∩ hit A).Nonempty := by
    obtain ⟨x, hx, hxa⟩ := ha
    obtain ⟨k, hk⟩ := mem_iUnion.mp hx
    exact ⟨k, mem_univ _, x, hk, hxa⟩
  have he : univ ⊆ hit U ∪ hit V := by
    intro k _
    obtain ⟨x, hx⟩ := (f k).val.nonempty
    exact (huv (hm k hx)).imp (fun h ↦ ⟨x, hx, h⟩) (fun h ↦ ⟨x, hx, h⟩)
  obtain ⟨k, _, ku, kv⟩ := isPreconnected_univ _ _ (ho U hu) (ho V hv) he
    (het U hU) (het V hV)
  obtain ⟨x, hx, h⟩ := ((f k).property hP).2 U V hu hv ((hm k).trans huv) ku kv
  exact ⟨x, hm k hx, h⟩

private def total (f : K → Family X P) (hf : Continuous f) : Family X P :=
  ⟨⟨⟨⋃ k, ((f k).val : Set X), by
    simpa only [biUnion_range] using NonemptyCompacts.isCompact_biUnion_coe_of_isCompact
      (isCompact_range hf.subtypeVal)⟩, by
    exact (f (Classical.arbitrary K)).val.nonempty.mono (subset_iUnion _ _)⟩, joined f hf⟩

private theorem union_continuous (f : Z → K → Family X P)
    (hf : Continuous fun p : Z × K ↦ f p.1 p.2)
    (h : ∀ z, Continuous (f z)) : Continuous fun z ↦ total (f z) (h z) := by
  let : TopologicalSpace (Set X) := TopologicalSpace.vietoris X
  apply Continuous.subtype_mk
  apply NonemptyCompacts.isEmbedding_coe.continuous_iff.mpr
  apply vietoris.continuous_iff.mpr
  have cp : Continuous fun p : Z × K ↦ ((f p.1 p.2).val : Set X) :=
    NonemptyCompacts.continuous_coe.comp hf.subtypeVal
  let B (A : Set X) := {p : Z × K | ((f p.1 p.2).val : Set X) ⊆ A}
  have eq (A : Set X) : (fun z ↦ ((total (f z) (h z)).val : Set X)) ⁻¹' 𝒫 A =
      (Prod.fst '' (B A)ᶜ)ᶜ := by
    ext z
    change (⋃ k, ((f z k).val : Set X)) ⊆ A ↔ _
    simp [B, iUnion_subset_iff]
  constructor
  · intro U hu
    rw [Function.comp_def]
    change IsOpen ((fun z ↦ ((total (f z) (h z)).val : Set X)) ⁻¹' 𝒫 U)
    rw [eq]
    exact (isClosedMap_fst_of_compactSpace _
      ((vietoris.continuous_iff.mp cp).1 U hu).isClosed_compl).isOpen_compl
  · intro F hF
    rw [Function.comp_def]
    change IsClosed ((fun z ↦ ((total (f z) (h z)).val : Set X)) ⁻¹' 𝒫 F)
    rw [eq]
    exact (isOpenMap_fst _ ((vietoris.continuous_iff.mp cp).2 F hF).isOpen_compl).isClosed_compl


private theorem bound (f : K → Family X P) (hf : Continuous f) (z : Family X P) (r : ℝ)
    (h : ∀ k, dist (f k) z ≤ r) : dist (total f hf) z ≤ r := by
  let j := Classical.arbitrary K
  have fin (a b : Family X P) : hausdorffEDist (a.val : Set X) (b.val : Set X) ≠ ⊤ :=
    hausdorffEDist_ne_top_of_nonempty_of_bounded a.val.nonempty b.val.nonempty
      a.val.isCompact.isBounded b.val.isCompact.isBounded
  change hausdorffDist (⋃ k, ((f k).val : Set X)) z.val ≤ r
  refine hausdorffDist_le_of_infDist (dist_nonneg.trans (h j)) ?_ ?_
  · intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact (infDist_le_hausdorffDist_of_mem hi (fin (f i) z)).trans (h i)
  · intro x hx
    have hj := h j
    rw [dist_comm] at hj
    exact (infDist_le_infDist_of_subset (subset_iUnion (fun k ↦ ((f k).val : Set X)) j)
      (f j).val.nonempty).trans ((infDist_le_hausdorffDist_of_mem hx (fin z (f j))).trans hj)

variable {ι : Type} {s : Finset ι}

/-- A continuous boundary map extends over the whole face, preserving every closed
Hausdorff ball containing the image of the boundary. -/
theorem fill (hs : 3 ≤ s.card) {f : (ι → I) → Family X P} (hf : ContinuousOn f (rim s)) :
    ∃ g : (ι → I) → Family X P, ContinuousOn g (face s) ∧ EqOn g f (rim s) ∧
      ∀ x ∈ face s, ∀ z r, (∀ y ∈ rim s, dist (f y) z ≤ r) → dist (g x) z ≤ r := by
  obtain ⟨L, ht, hc, hl, q, cq, h0, h1⟩ := sweep hs
  let F (p : I × ↥(rim s)) (k : L) := f (q (p.1, p.2, k)).val
  have cf : Continuous fun p : (I × ↥(rim s)) × L ↦ F p.1 p.2 :=
    (continuousOn_iff_continuous_domRestrict.mp hf).comp
      (cq.comp (continuous_fst.fst.prodMk (continuous_fst.snd.prodMk continuous_snd)))
  have c (p : I × ↥(rim s)) : Continuous (F p) :=
    cf.comp (continuous_const.prodMk continuous_id)
  refine extend_face (s := s) (by omega) (f := f)
    (P := fun a ↦ ∀ z r, (∀ y ∈ rim s, dist (f y) z ≤ r) → dist a z ≤ r)
    (fun p ↦ total (F p) (c p)) (union_continuous F cf c) ?_ ?_ ?_
  · intro x
    apply Subtype.ext
    apply NonemptyCompacts.ext
    change (⋃ k, ((F (0, x) k).val : Set X)) = (f x.val).val
    simp only [F, h0]
    exact le_antisymm (iUnion_subset fun _ ↦ Subset.rfl)
      (subset_iUnion (fun _ : L ↦ ((f x.val).val : Set X)) (Classical.arbitrary L))
  · intro x y
    have ht' (x : ↥(rim s)) : (⋃ k, ((F (1, x) k).val : Set X)) =
        ⋃ u : ↥(rim s), ((f u.val).val : Set X) := by
      ext a
      simp only [mem_iUnion, F]
      constructor
      · rintro ⟨k, hk⟩
        exact ⟨q (1, x, k), hk⟩
      · rintro ⟨u, hu⟩
        obtain ⟨k, hk⟩ := h1 x u
        exact ⟨k, by simpa only [hk] using hu⟩
    exact Subtype.ext (NonemptyCompacts.ext ((ht' x).trans (ht' y).symm))
  · intro t x z r h
    exact bound _ _ _ _ fun k ↦ h _ (q (t, x, k)).property

end TopologyByExample.OpenProblems.Solutions.TbeOp0696
