/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactification.StoneCech
public import TopologyByExample.Spaces.DiagonalSequenceLine
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.ExtremallyDisconnectedDense
public import TopologyByExample.Theorems.GridProperties

/-!
# The preimage of the diagonal sequence line in `βD`

Let `X` be the diagonal sequence line and `D` the underlying set of `X` with the discrete topology,
so that `βD` is the space `Ultrafilter X`. The identity `D → X ⊆ αX` into the one-point
compactification of `X` has a continuous extension `φ : βD → αX`. The space
`TopologyByExample.SequenceLinePreimageInBetaD` is `φ⁻¹(X)`, an open subspace of `βD`.

It is Hausdorff and locally compact (an open subspace of a compact Hausdorff space), and extremally
disconnected (a dense subspace of the extremally disconnected space `βD`). The map `φ` restricts to
a closed continuous surjection onto `X`, which is not countably metacompact; closed images reflect
the failure, so the space is not countably metacompact either. It maps continuously and onto the
real line, so it is not pseudocompact and has at least `𝔠` points.

## Main results

* `SequenceLinePreimageInBetaD.t2Space`, `locallyCompactSpace`, `extremallyDisconnected`
* `SequenceLinePreimageInBetaD.not_countablyMetacompactSpace`, `not_pseudocompactSpace`,
  `not_mk_lt_continuum`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

open DiagonalSequenceLine

/-- The continuous extension `βD → αX` of the identity of the diagonal sequence line into its
one-point compactification. -/
def sequenceLineExtension :
    Ultrafilter DiagonalSequenceLine → OnePoint DiagonalSequenceLine :=
  Ultrafilter.extend ((↑) : DiagonalSequenceLine → OnePoint DiagonalSequenceLine)

theorem continuous_sequenceLineExtension : Continuous sequenceLineExtension :=
  continuous_ultrafilter_extend _

@[simp] theorem sequenceLineExtension_pure (x : DiagonalSequenceLine) :
    sequenceLineExtension (pure x) = (x : OnePoint DiagonalSequenceLine) :=
  ultrafilter_extend_pure _ x

/-- The preimage of the diagonal sequence line under the extension `βD → αX`: an open subspace of
`βD`. -/
def SequenceLinePreimageInBetaD : Type :=
  {F : Ultrafilter DiagonalSequenceLine // sequenceLineExtension F ≠ OnePoint.infty}

namespace SequenceLinePreimageInBetaD

instance instTopologicalSpace : TopologicalSpace SequenceLinePreimageInBetaD :=
  instTopologicalSpaceSubtype

/-- The inclusion into `βD`. -/
def toBeta : SequenceLinePreimageInBetaD → Ultrafilter DiagonalSequenceLine := Subtype.val

theorem isInducing_toBeta : IsInducing toBeta := ⟨rfl⟩

theorem isOpen_good : IsOpen {F : Ultrafilter DiagonalSequenceLine |
    sequenceLineExtension F ≠ OnePoint.infty} :=
  OnePoint.isClosed_infty.isOpen_compl.preimage continuous_sequenceLineExtension

/-- The point of the space over `x`, the principal ultrafilter. -/
def ofPoint (x : DiagonalSequenceLine) : SequenceLinePreimageInBetaD :=
  ⟨pure x, by simp⟩

instance : Nonempty SequenceLinePreimageInBetaD := ⟨ofPoint (mk 0)⟩

/-- The map `φ` restricted to the space, with values in the diagonal sequence line. -/
def proj (F : SequenceLinePreimageInBetaD) : DiagonalSequenceLine :=
  (OnePoint.ne_infty_iff_exists.1 F.property).choose

theorem coe_proj (F : SequenceLinePreimageInBetaD) :
    ((proj F : DiagonalSequenceLine) : OnePoint DiagonalSequenceLine) =
      sequenceLineExtension F.val :=
  (OnePoint.ne_infty_iff_exists.1 F.property).choose_spec

theorem continuous_proj : Continuous proj := by
  rw [OnePoint.isOpenEmbedding_coe.isEmbedding.continuous_iff]
  have : ((↑) : DiagonalSequenceLine → OnePoint DiagonalSequenceLine) ∘ proj =
      sequenceLineExtension ∘ Subtype.val := funext coe_proj
  rw [this]
  exact continuous_sequenceLineExtension.comp continuous_subtypeVal

theorem proj_ofPoint (x : DiagonalSequenceLine) : proj (ofPoint x) = x := by
  apply OnePoint.coe_injective
  rw [coe_proj]
  exact sequenceLineExtension_pure x

theorem surjective_proj : Function.Surjective proj := fun x ↦ ⟨ofPoint x, proj_ofPoint x⟩

theorem isClosedMap_proj : IsClosedMap proj := by
  intro C hC
  obtain ⟨t, ht, rfl⟩ := isClosed_induced_iff.1 hC
  have hcl : IsClosed (sequenceLineExtension '' t) :=
    (ht.isCompact.image continuous_sequenceLineExtension).isClosed
  have : proj '' (Subtype.val ⁻¹' t) =
      ((↑) : DiagonalSequenceLine → OnePoint DiagonalSequenceLine) ⁻¹'
        (sequenceLineExtension '' t) := by
    ext x
    constructor
    · rintro ⟨F, hF, rfl⟩
      exact ⟨F.val, hF, (coe_proj F).symm⟩
    · rintro ⟨G, hG, hGx⟩
      have hne : sequenceLineExtension G ≠ OnePoint.infty := by
        rw [hGx]
        exact OnePoint.coe_ne_infty x
      refine ⟨(⟨G, hne⟩ : SequenceLinePreimageInBetaD), hG, OnePoint.coe_injective ?_⟩
      exact (coe_proj (⟨G, hne⟩ : SequenceLinePreimageInBetaD)).trans hGx
  rw [this]
  exact hcl.preimage OnePoint.continuous_coe

instance t2Space : T2Space SequenceLinePreimageInBetaD :=
  inferInstanceAs (T2Space {F : Ultrafilter DiagonalSequenceLine //
    sequenceLineExtension F ≠ OnePoint.infty})

/-- The space is locally compact, being an open subspace of a compact Hausdorff space. -/
theorem locallyCompactSpace : LocallyCompactSpace SequenceLinePreimageInBetaD := by
  exact isOpen_good.locallyCompactSpace

/-- The space is extremally disconnected: it is a dense subspace of `βD`. -/
theorem extremallyDisconnected : ExtremallyDisconnected SequenceLinePreimageInBetaD := by
  have := extremallyDisconnected_ultrafilter DiagonalSequenceLine
  refine ExtremallyDisconnected.of_isInducing_of_denseRange isInducing_toBeta ?_
  refine (denseRange_pure (α := DiagonalSequenceLine)).mono ?_
  rintro _ ⟨x, rfl⟩
  exact ⟨ofPoint x, rfl⟩

/-- The space is not countably metacompact: a closed continuous image of it is the diagonal
sequence line, and the decreasing closed levels of the latter have no open supersets with empty
intersection. -/
theorem not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace SequenceLinePreimageInBetaD := by
  intro hcm
  have hm : Antitone fun n ↦ proj ⁻¹' high n := fun n m hnm F hF ↦ by
    obtain ⟨i, hi, he⟩ := hF
    exact ⟨i, hnm.trans_lt hi, he⟩
  obtain ⟨G, ho, hs, he⟩ := exists_open_supersets_of_countablyMetacompactSpace
    (fun n ↦ proj ⁻¹' high n) (fun n ↦ (high_closed n).preimage continuous_proj) hm (by
      rw [← preimage_iInter, high_empty, preimage_empty])
  let H : ℕ → Set DiagonalSequenceLine := fun n ↦ (proj '' (G n)ᶜ)ᶜ
  have hHo : ∀ n, IsOpen (H n) := fun n ↦ (isClosedMap_proj _ (ho n).isClosed_compl).isOpen_compl
  have hHs : ∀ n, high n ⊆ H n := by
    intro n x hx ⟨F, hF, hFx⟩
    exact hF (hs n (by simpa [hFx] using hx))
  have hHe : ⋂ n, H n = ∅ := by
    refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
    obtain ⟨F, rfl⟩ := surjective_proj x
    have : F ∈ ⋂ n, G n := mem_iInter.2 fun n ↦ by
      by_contra hF
      exact mem_iInter.1 hx n ⟨F, hF, rfl⟩
    rw [he] at this
    exact this
  apply ground_uncountable
  apply (countable_iUnion fun n ↦ ground_sdiff_countable n (hHo n) (hHs n)).mono
  intro r hr
  by_contra hn
  have hx : mk r ∈ ⋂ n, H n := mem_iInter.mpr fun n ↦
    by_contra fun h' ↦ hn (mem_iUnion.mpr ⟨n, hr, h'⟩)
  rw [hHe] at hx
  exact hx

/-- The space is not pseudocompact: composing with the coordinate gives an unbounded continuous
real function. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace SequenceLinePreimageInBetaD := by
  intro h
  let f : C(SequenceLinePreimageInBetaD, ℝ) := ⟨coord ∘ proj, continuous_coord.comp continuous_proj⟩
  have hr : range f = Set.univ := by
    refine Set.eq_univ_of_forall fun r ↦ ?_
    obtain ⟨F, hF⟩ := surjective_proj (mk r)
    exact ⟨F, by simp [f, hF]⟩
  have := (h.bddAbove_and_bddBelow_range f).1
  rw [hr] at this
  exact not_bddAbove_univ this

/-- The space has at least `𝔠` points. -/
theorem not_mk_lt_continuum : ¬(#SequenceLinePreimageInBetaD < 𝔠) := by
  rw [not_lt, ← cardinality]
  exact Cardinal.mk_le_of_surjective surjective_proj

end SequenceLinePreimageInBetaD

end TopologyByExample
