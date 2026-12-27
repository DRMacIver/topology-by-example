/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidHI.Critical
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Connectedness and local dimension of minimal obstructions

A separation would allow us to interpolate two extensions.
A low-dimensional closed neighborhood in a minimal carrier
would allow us to remove the zeros on that neighborhood.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.RigidHI

open HyperspaceDimension

variable {X : Type*} [TopologicalSpace X]

/-- Every closed subspace of dimension at most one is nowhere dense. -/
def Pure (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ K : Set X, IsClosed K → CoveringDimLe K 1 → interior K = ∅

theorem Pure.not_low [Nonempty X] (h : Pure X) : ¬CoveringDimLe X 1 := by
  intro hd
  have e := h univ isClosed_univ
    (PolishSpaces.coveringDimLe_of_isClosedEmbedding (Homeomorph.Set.univ X).isClosedEmbedding hd)
  rw [interior_univ] at e
  exact univ_nonempty.ne_empty e

namespace Prescription.Critical

variable [CompactSpace X] [T2Space X] {P : Prescription X} {K : Set X}

omit [CompactSpace X] [T2Space X] in
private theorem interp {u v : C(X, ℂ)} (hu : EqOn u P.g P.A) (hv : EqOn v P.g P.A)
    (t : C(X, ℝ)) :
    EqOn (fun x ↦ (1 - (t x : ℂ)) * u x + t x * v x) P.g P.A := by
  intro x hx
  dsimp only
  rw [hu hx, hv hx]
  ring

theorem connected (h : P.Critical K) : IsConnected K := by
  refine ⟨h.nonempty, isPreconnected_closed_iff.mpr ?_⟩
  rintro A B ha hb he ⟨a, hak, haa⟩ ⟨b, hbk, hbb⟩
  by_contra hh
  have hd : Disjoint (K ∩ A) (K ∩ B) :=
    disjoint_left.mpr fun x hx hy ↦ hh ⟨x, hx.1, hx.2, hy.2⟩
  obtain ⟨u, hu, h₀⟩ := h.erase (h.closed.inter ha) inter_subset_left
    (fun e ↦ disjoint_left.mp hd (e hbk) ⟨hbk, hbb⟩)
  obtain ⟨v, hv, h₁⟩ := h.erase (h.closed.inter hb) inter_subset_left
    (fun e ↦ disjoint_left.mp hd ⟨hak, haa⟩ (e hak))
  obtain ⟨t, ht, ht', _⟩ := exists_continuous_zero_one_of_isClosed
    (h.closed.inter ha) (h.closed.inter hb) hd
  let f : C(X, ℂ) := ⟨fun x ↦ (1 - (t x : ℂ)) * u x + t x * v x, by fun_prop⟩
  obtain ⟨x, hx, hx'⟩ := h.1.2 f (interp hu hv t)
  rcases he hx with hxA | hxB
  · exact h₀ x ⟨hx, hxA⟩ (by simpa [f, show t x = 0 from ht ⟨hx, hxA⟩] using hx')
  · exact h₁ x ⟨hx, hxB⟩ (by simpa [f, show t x = 1 from ht' ⟨hx, hxB⟩] using hx')

theorem pure (h : P.Critical K) : Pure K := by
  intro B hb hd
  have : CompactSpace K := isCompact_iff_compactSpace.mp h.closed.isCompact
  have hi := h.closed.isClosedEmbedding_subtypeVal
  let L := Subtype.val '' (interior B)ᶜ
  have hl : IsClosed L := hi.isClosedMap _ isOpen_interior.isClosed_compl
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  have hL : ¬K ⊆ L := fun hh ↦ (Subtype.val_injective.mem_set_image.mp
    (hh x.property)) hx
  obtain ⟨f, hf, hn⟩ := h.erase hl (by rintro _ ⟨x, _, rfl⟩; exact x.property) hL
  have hm : CoveringDimLe (Subtype.val '' B) 1 :=
    PolishSpaces.coveringDimLe_of_isClosedEmbedding
      (hi.isEmbedding.homeomorphImage B).symm.isClosedEmbedding hd
  have he (z) (hz : z ∈ P.A ∪ L) : f z ≠ 0 :=
    hz.elim (fun h ↦ (hf h).trans_ne (P.ne z h)) (hn z)
  have : CompactSpace (Subtype.val '' B) := isCompact_iff_compactSpace.mp
    (hi.isClosedMap _ hb).isCompact
  obtain ⟨g, hg, hxg⟩ := (avoids_iff.mpr hm).near (hi.isClosedMap _ hb)
    f (P.closed.union hl) he
  obtain ⟨z, hz, eg⟩ := h.1.2 g (fun _ h ↦ (hxg (.inl h)).trans (hf h))
  by_cases hB : (⟨z, hz⟩ : K) ∈ interior B
  · exact hg z ⟨_, interior_subset hB, rfl⟩ eg
  · have hzL : z ∈ L := ⟨⟨z, hz⟩, hB, rfl⟩
    exact hn z hzL ((hxg (.inr hzL)).symm.trans eg)

end Prescription.Critical

end TopologyByExample.RigidHI
