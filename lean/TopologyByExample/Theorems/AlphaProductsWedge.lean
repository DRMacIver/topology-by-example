/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsPowers
public import TopologyByExample.Theorems.AlphaProductsClosed
public import TopologyByExample.Operators.WedgeOfCopies
public import TopologyByExample.Theorems.CompactHausdorffCore
import all TopologyByExample.Operators.AlphaTransfers
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Wedges of copies and the α-properties

Away from the vertex the product test applies. At the vertex the labels
are invisible to neighbourhoods, so one instead uses the same product
with the indiscrete topology on the label factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter Function TopologicalSpace

namespace TopologyByExample.Alpha

open Copies

variable {X L N : Type*} [TopologicalSpace X] [TopologicalSpace L] [TopologicalSpace N]
  {k : Kind}

private theorem copies_from_products [T1Space X] [IndiscreteTopology N]
    (t : X) (e : L ↪ N) (h : Space k (X × L)) (hv : Space k (X × N)) :
    Space k (Copies {t} L) := by
  have hoff : Space k (Off t L) := of_embedding IsEmbedding.subtypeVal
  constructor
  intro z s hs hd
  rcases vertex_or z with hz | ⟨p, rfl⟩
  · choose r hr using (mk_surjective {t} : Surjective (mk {t} : X × L → _))
    let g (w : Copies {t} L) := ((r w).1, e (r w).2)
    have hg : Injective g := by
      intro a b he
      have he' : r a = r b := Prod.ext (Prod.mk.inj he).1 (e.injective (Prod.mk.inj he).2)
      exact (hr a).symm.trans ((congrArg _ he').trans (hr b))
    have hproj (w : Copies {t} L) : (g w).1 = proj t w :=
      (proj_mk (x₀ := t) (r w)).symm.trans (congrArg _ (hr w))
    have ht (n) : Converges (g z) (g '' s n) := by
      intro W hw
      rw [isInducing_fst_of_indiscreteTopology.nhds_eq_comap, hproj, hz] at hw
      obtain ⟨V, hV, hsub⟩ := mem_comap.mp hw
      have hm : proj t ⁻¹' V ∈ 𝓝 z := (mem_nhds_vertex hz).mpr ⟨V, hV, Subset.rfl⟩
      apply (((hs n).2.2 _ hm).image g).subset
      rintro _ ⟨⟨a, ha, rfl⟩, hn⟩
      exact ⟨a, ⟨ha, fun he ↦ hn (hsub (show (g a).1 ∈ V from hproj a ▸ he))⟩, rfl⟩
    obtain ⟨A, ha, hc, hi, ht, hk⟩ := hv.out (g z) (fun n ↦ g '' s n)
      (fun n ↦ ⟨(hs n).1.image g, (hs n).2.1.image hg.injOn, ht n⟩)
      (fun h i j hij ↦ disjoint_image_of_injective hg (hd h hij))
    rw [← image_iUnion] at ha
    have he := image_preimage_eq_of_subset (ha.trans (image_subset_range _ _))
    refine ⟨g ⁻¹' A, (image_subset_image_iff hg).mp (by rwa [he]), hc.preimage hg,
      .of_image g (by rwa [he]), ?_, captures_image hg (by rwa [he])⟩
    intro W hw
    obtain ⟨V, hv, hsub⟩ := (mem_nhds_vertex hz).mp hw
    have hm : Prod.fst ⁻¹' V ∈ 𝓝 (g z) :=
      continuous_fst.continuousAt.preimage_mem_nhds (by rwa [hproj, hz])
    exact ((ht _ hm).preimage hg.injOn).subset fun a ha ↦
      ⟨ha.1, fun hn ↦ ha.2 (hsub (show proj t a ∈ V from hproj a ▸ hn))⟩
  exact amalgamate isOpenEmbedding_of hoff p s hs hd

/-- A T₁ base and the two product tests suffice. For α₁.₅ the
extra vertex test holds if labels are finite or if the base has α₁. -/
theorem wedge_copies [T1Space X] [Nonempty X] (hx : Space k X) (h : Space k (X × L))
    (hh : k = .half → Finite L ∨ Space .one X) : Space k (WedgeOfCopies X L) := by
  change Space k (Copies (WedgeOfCopies.base X) L)
  rw [WedgeOfCopies.base_eq X]
  let : TopologicalSpace (ULift.{0} L) := ⊤
  have : IndiscreteTopology (ULift.{0} L) := ⟨rfl⟩
  have hn : Space .one (ULift.{0} L) := firstCountable
  refine copies_from_products _ Equiv.ulift.symm.toEmbedding h ?_
  cases k with
  | one => exact one_prod
  | half =>
    rcases hh rfl with hf | h1
    · exact half_prod_of_no_sequence hx CompactHausdorff.finite_not_hasNontrivialConvergentSequence
    exact one_half one_prod
  | two => exact two_prod hx (one_two hn)
  | three => exact three_prod hx (two_three (one_two hn))
  | four =>
    exact (space_iff (Homeomorph.prodComm _ _)).mpr (three_four_prod (two_three (one_two hn)) hx)

/-- Fixing any one label embeds the base. -/
theorem of_copies_left [Nonempty X] [Nonempty L] (h : Space k (WedgeOfCopies X L)) :
    Space k X := by
  change Space k (Copies (WedgeOfCopies.base X) L) at h
  rw [WedgeOfCopies.base_eq X] at h
  exact of_embedding (isEmbedding_slice (x₀ := WedgeOfCopies.basePoint X) (Classical.arbitrary L))

/-- The labels occur as a subspace over any nonvertex point of the base. -/
theorem of_copies_right [T1Space X] [Nontrivial X] (h : Space k (WedgeOfCopies X L)) :
    Space k L := by
  change Space k (Copies (WedgeOfCopies.base X) L) at h
  rw [WedgeOfCopies.base_eq X] at h
  obtain ⟨x, hx⟩ := exists_ne (WedgeOfCopies.basePoint X)
  exact of_embedding (isClosedEmbedding_fibre hx).isEmbedding

/-- The product theorems for α₁, α₂ and α₃ carry over to wedges of copies. -/
theorem copies_same [T1Space X] [Nonempty X] (hk : k = .one ∨ k = .two ∨ k = .three)
    (hx : Space k X) (hl : Space k L) : Space k (WedgeOfCopies X L) := by
  refine wedge_copies hx ?_ (fun he ↦ ?_)
  · rcases hk with rfl | rfl | rfl
    · exact one_prod
    · exact two_prod hx hl
    exact three_prod hx hl
  simp [he] at hk

/-- An α₃ base can be copied over an α₄ label space. -/
theorem copies_three_four [T1Space X] [Nonempty X] (hx : Space .three X) (hl : Space .four L) :
    Space .four (WedgeOfCopies X L) :=
  wedge_copies (three_four hx) (three_four_prod hx hl) (by simp)

/-- An α₄ base can be copied over an α₃ label space. -/
theorem copies_four_three [T1Space X] [Nonempty X] (hx : Space .four X) (hl : Space .three L) :
    Space .four (WedgeOfCopies X L) :=
  wedge_copies hx ((space_iff (Homeomorph.prodComm _ _)).mpr (three_four_prod hl hx)) (by simp)

/-- Finite labels preserve α₁.₅. -/
theorem copies_half_finite [T1Space X] [Nonempty X] [Finite L] (hx : Space .half X) :
    Space .half (WedgeOfCopies X L) :=
  wedge_copies hx (half_prod_of_no_sequence hx
    CompactHausdorff.finite_not_hasNontrivialConvergentSequence) (fun _ ↦ .inl ‹_›)

/-- An α₁.₅ label space suffices when the base has no convergent sequence of
distinct points. -/
theorem copies_half_no_sequence [T1Space X] [Nonempty X] (hl : Space .half L)
    (hx : ¬HasNontrivialConvergentSequence X) : Space .half (WedgeOfCopies X L) :=
  wedge_copies (one_half (of_no_sequence hx)) ((space_iff (Homeomorph.prodComm _ _)).mpr
    (half_prod_of_no_sequence hl hx)) (fun _ ↦ .inr (of_no_sequence hx))

end TopologyByExample.Alpha
