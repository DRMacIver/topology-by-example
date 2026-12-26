/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Absorption
public import TopologyByExample.Theorems.UnknotExtension

/-!
# One step of the relative compact absorption argument

Extend a matching of compact subsets of two absorbing boundaries by
one compactum on each side. The two compacta may intersect the pieces
already matched. Relative embedding keeps those pieces fixed, while
relative unknotting also fixes a compactum in the complement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.Banach

open Unknot

/-- A partial correspondence of compact subsets of two boundaries,
with an additional protected pair in their complements. -/
structure BoundaryMatch (F G A B : Set Cube) where
  /-- Current ambient homeomorphism. -/
  h : Cube ≃ₜ Cube
  /-- Matched source. -/
  s : Set Cube
  /-- Matched target. -/
  t : Set Cube
  /-- Compactness of the source. -/
  ks : IsCompact s
  /-- Compactness of the target. -/
  kt : IsCompact t
  /-- The source lies in the first boundary. -/
  hs : s ⊆ F
  /-- The target lies in the second boundary. -/
  ht : t ⊆ G
  /-- The matched sets correspond. -/
  matched : h '' s = t
  /-- The protected sets correspond. -/
  fixed : h '' A = B

namespace BoundaryMatch

variable {F G A B : Set Cube}

/-- Reverse a partial correspondence. -/
def symm (m : BoundaryMatch F G A B) : BoundaryMatch G F B A :=
  ⟨m.h.symm, m.t, m.s, m.kt, m.ks, m.ht, m.hs,
    by rw [← m.matched, m.h.image_symm, m.h.injective.preimage_image],
    (congrArg (Set.image m.h.symm) m.fixed.symm).trans
      (by rw [m.h.image_symm, m.h.injective.preimage_image])⟩

/-- Extend the matched compacta preserving the previous values. -/
def Extends (m n : BoundaryMatch F G A B) : Prop :=
  m.s ⊆ n.s ∧ m.t ⊆ n.t ∧ EqOn n.h m.h (m.s ∪ A)

theorem Extends.refl (m : BoundaryMatch F G A B) : m.Extends m :=
  ⟨Subset.rfl, Subset.rfl, fun _ _ ↦ rfl⟩

theorem Extends.trans {m n l : BoundaryMatch F G A B} (h : m.Extends n) (k : n.Extends l) :
    m.Extends l :=
  ⟨h.1.trans k.1, h.2.1.trans k.2.1, fun _ hx ↦
    (k.2.2 (union_subset_union_left A h.1 hx)).trans (h.2.2 hx)⟩

theorem Extends.symm {m n : BoundaryMatch F G A B} (h : m.Extends n) :
    m.symm.Extends n.symm := by
  refine ⟨h.2.1, h.1, ?_⟩
  change EqOn n.h.symm m.h.symm (m.t ∪ B)
  rw [show m.t ∪ B = m.h '' (m.s ∪ A) by rw [image_union, m.matched, m.fixed]]
  rintro _ ⟨x, hx, rfl⟩
  rw [m.h.symm_apply_apply, ← h.2.2 hx, n.h.symm_apply_apply]

private theorem add (m : BoundaryMatch F G A B)
    (hf : IsAbsorbingBoundary F) (hg : IsAbsorbingBoundary G)
    (ha : A ⊆ Fᶜ) (hb : B ⊆ Gᶜ) (hk : IsCompact B)
    {P : Set Cube} (hp : IsCompact P) (hp' : P ⊆ F)
    {U : Set (Cube ≃ₜ Cube)} (hu : U ∈ 𝓝 m.h) :
    ∃ n : BoundaryMatch F G A B, m.Extends n ∧ P ⊆ n.s ∧ n.h ∈ U := by
  let S := m.s ∪ P
  have hs : IsCompact S := m.ks.union hp
  have hs' : S ⊆ F := union_subset m.hs hp'
  let : CompactSpace S := isCompact_iff_compactSpace.mp hs
  let f : C(S, Cube) := ⟨fun x ↦ m.h x.val, m.h.continuous.comp continuous_subtypeVal⟩
  have he : range f = m.h '' S := by
    change range (m.h ∘ (Subtype.val : S → Cube)) = _
    rw [range_comp, Subtype.range_coe]
  have hzf : IsZEmbedding f := ⟨f.continuous.isClosedEmbedding
    (m.h.injective.comp Subtype.val_injective), he.symm ▸ (hf.isZSet hs (.inl hs')).image m.h⟩
  have hdf : Disjoint (range f) B := by
    rw [he]
    apply Disjoint.mono_right m.fixed.symm.subset
    exact (disjoint_left.mpr (fun _ hx hy ↦ ha hy (hs' hx)) : Disjoint S A).image
      m.h.injective.injOn (subset_univ _) (subset_univ _)
  have hc : Continuous (fun u : Cube ≃ₜ Cube ↦ m.h.trans u) :=
    continuous_trans.comp (continuous_const.prodMk continuous_id)
  have hv : (fun u ↦ m.h.trans u) ⁻¹' U ∈ 𝓝 (Homeomorph.refl Cube) :=
    hc.continuousAt.preimage_mem_nhds hu
  obtain ⟨D, δ, hδ, ht⟩ := relative_unknotting (K := S) (hg.isZSet hk (.inr hb)) hv
  obtain ⟨p, hpi, hpg, hpf, hpc⟩ := hg.absorb m.t m.kt m.ht _
    (isOpen_close continuous_fst continuous_snd D δ) (Close.refl D hδ)
  let g : C(S, Cube) := ⟨p ∘ f, hpi.continuous.comp f.continuous⟩
  have hgs : range g ⊆ G := by rintro _ ⟨x, rfl⟩; exact hpg _
  have hzg : IsZEmbedding g := ⟨g.continuous.isClosedEmbedding
    (hpi.injective.comp hzf.1.injective), hg.isZSet (isCompact_range g.continuous) (.inl hgs)⟩
  have hdg : Disjoint (range g) B := disjoint_left.mpr fun _ hx hy ↦ hb hy (hgs hx)
  obtain ⟨u, hU, hu', huB⟩ := ht f g hzf hzg hdf hdg (fun x ↦ hpc (f x))
  let e := m.h.trans u
  have heq : EqOn e m.h A := fun x hx ↦ huB _ (m.fixed.subset (mem_image_of_mem m.h hx))
  have he' : e '' S ⊆ G := by
    rintro _ ⟨x, hx, rfl⟩
    exact (hu' ⟨x, hx⟩).symm ▸ hpg (f ⟨x, hx⟩)
  let n : BoundaryMatch F G A B :=
    ⟨e, S, e '' S, hs, hs.image e.continuous, hs', he', rfl, heq.image_eq.trans m.fixed⟩
  refine ⟨n, ⟨subset_union_left, ?_, ?_⟩, subset_union_right, hU⟩
  · rw [← m.matched]
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨x, .inl hx, (hu' ⟨x, .inl hx⟩).trans (hpf (m.matched ▸ mem_image_of_mem _ hx))⟩
  · intro x hx
    rcases hx with hx | hx
    · exact (hu' ⟨x, .inl hx⟩).trans (hpf (m.matched ▸ mem_image_of_mem _ hx))
    exact heq hx

/-- Enlarge both matched compacta by prescribed compact subsets, with
an arbitrarily small change to the homeomorphism and its inverse. -/
theorem add_pair (m : BoundaryMatch F G A B)
    (hf : IsAbsorbingBoundary F) (hg : IsAbsorbingBoundary G)
    (ha : A ⊆ Fᶜ) (hb : B ⊆ Gᶜ) (hka : IsCompact A) (hkb : IsCompact B)
    {P Q : Set Cube} (hp : IsCompact P) (hp' : P ⊆ F) (hq : IsCompact Q) (hq' : Q ⊆ G)
    {U : Set (Cube ≃ₜ Cube)} (hu : U ∈ 𝓝 m.h) :
    ∃ n : BoundaryMatch F G A B, m.Extends n ∧ P ⊆ n.s ∧ Q ⊆ n.t ∧ n.h ∈ U := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨l, hml, hlp, hl⟩ := m.add hf hg ha hb hkb hp hp' (ho.mem_nhds hx)
  have ht : (fun h : Cube ≃ₜ Cube ↦ h.symm) ⁻¹' V ∈ 𝓝 l.symm.h :=
    continuous_inverse.continuousAt.preimage_mem_nhds (ho.mem_nhds hl)
  obtain ⟨n, hln, hnq, hn⟩ := l.symm.add hg hf hb ha hka hq hq' ht
  exact ⟨n.symm, hml.trans hln.symm, hlp.trans hln.2.1, hnq, hv hn⟩

end BoundaryMatch

end TopologyByExample.Banach
