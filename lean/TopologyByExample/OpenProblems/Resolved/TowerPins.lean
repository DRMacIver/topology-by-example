/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CosetSpace
public import TopologyByExample.OpenProblems.Resolved.TightBase
public import Mathlib.Topology.Compactification.StoneCech

/-!
# Countable tightness expressed by ultrafilter tests

Let H be a compact subgroup of G. Countable tightness at the identity
coset in a Hausdorff compactification says, in particular, that a family
of ultrafilters collectively meeting every neighbourhood of H has a
countable subfamily doing the same. We pass to the ultrafilter limits in
the compactification and use the compactness of H to compare neighbourhoods.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.TightCosets

variable {G : Type} [Group G] [TopologicalSpace G] {H : Subgroup G}

/-- Countable selection for families of ultrafilters near a subgroup. -/
def Selection (H : Subgroup G) : Prop :=
  ∀ {I : Type} (p : I → Ultrafilter G),
    (∀ W ∈ 𝓝ˢ (H : Set G), ∃ i, W ∈ p i) →
    ∃ t : ℕ → I, ∀ W ∈ 𝓝ˢ (H : Set G), ∃ n, W ∈ p (t n)

variable [IsTopologicalGroup G]

/-- Symmetric neighbourhoods of a compact subgroup can be shrunk
so that products still lie in a prescribed neighbourhood. -/
theorem shrink (hH : IsCompact (H : Set G)) {W : Set G} (hw : W ∈ 𝓝ˢ (H : Set G)) :
    ∃ V ∈ 𝓝ˢ (H : Set G), (∀ a ∈ V, a⁻¹ ∈ V) ∧ ∀ a ∈ V, ∀ b ∈ V, a * b ∈ W := by
  obtain ⟨D, hd, hHD, hsub⟩ := mem_nhdsSet_iff_exists.mp hw
  obtain ⟨U, V, hu, hv, hU, hV, h⟩ := generalized_tube_lemma hH hH
    (hd.preimage continuous_mul) (fun z hz ↦ hHD (H.mul_mem hz.1 hz.2))
  let A := U ∩ V
  have ha : IsOpen A := hu.inter hv
  have hA : (H : Set G) ⊆ A := subset_inter hU hV
  refine ⟨A ∩ (fun x ↦ x⁻¹) ⁻¹' A,
    (ha.inter (ha.preimage continuous_inv)).mem_nhdsSet.mpr
      (fun x hx ↦ ⟨hA hx, hA (H.inv_mem hx)⟩), ?_, ?_⟩
  · exact fun a ha ↦ ⟨ha.2, show a⁻¹⁻¹ ∈ A by simpa using ha.1⟩
  exact fun a ha b hb ↦ hsub (h (show (a, b) ∈ U ×ˢ V from ⟨ha.1.1, hb.1.2⟩))

variable {Q B : Type} [TopologicalSpace Q] [TopologicalSpace B] {q : G → Q} {e : Q → B}

/-- Pulling back neighbourhoods of the identity coset yields exactly
the neighbourhoods of the compact subgroup. -/
theorem coset_comap (hq : IsQuotientMap q)
    (hqH : ∀ x y : G, q x = q y ↔ x⁻¹ * y ∈ H) (hH : IsCompact (H : Set G))
    (he : IsEmbedding e) :
    𝓝ˢ (H : Set G) = comap (e ∘ q) (𝓝 (e (q 1))) := by
  rw [← comap_comap, ← he.nhds_eq_comap]
  ext W
  rw [mem_comap]
  constructor
  · intro hw
    obtain ⟨V, hv, -, hmul⟩ := shrink hH hw
    obtain ⟨U, hu, hHU, hsub⟩ := mem_nhdsSet_iff_exists.mp hv
    refine ⟨q '' U, (CompactCosets.isOpenMap hq hqH _ hu).mem_nhds
      (mem_image_of_mem _ (hHU H.one_mem)), ?_⟩
    rintro x ⟨y, hy, e⟩
    have h := hmul y (hsub hy) (y⁻¹ * x) (hsub (hHU ((hqH y x).mp e)))
    simpa using h
  rintro ⟨U, hu, hU⟩
  apply mem_nhdsSet_iff_forall.mpr
  intro x hx
  have h : q x = q 1 := (hqH 1 x).mpr (by simpa using hx) |>.symm
  exact mem_of_superset ((hq.continuous.tendsto x) (show U ∈ 𝓝 (q x) by rwa [h])) hU

/-- Countable tightness at the identity coset supplies countable selection. -/
theorem selection [CompactSpace B] [T2Space B] (hq : IsQuotientMap q)
    (hqH : ∀ x y : G, q x = q y ↔ x⁻¹ * y ∈ H) (hH : IsCompact (H : Set G))
    (he : IsEmbedding e) (ht : TightBase.TightAt (e (q 1))) : Selection H := by
  intro I p hit
  let f := e ∘ q
  let a := e (q 1)
  let u (i : I) := Ultrafilter.extend f (p i)
  have hu (i : I) : Tendsto f (p i) (𝓝 (u i)) := ultrafilter_extend_eq_iff.mp rfl
  have hco : 𝓝ˢ (H : Set G) = comap f (𝓝 a) := coset_comap hq hqH hH he
  have hcl : a ∈ closure (range u) := by
    refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
    obtain ⟨D, hd, hdc, hsub⟩ := exists_mem_nhds_isClosed_subset hw
    obtain ⟨i, hi⟩ := hit (f ⁻¹' D) (by rw [hco]; exact mem_comap.mpr ⟨D, hd, subset_rfl⟩)
    exact ⟨u i, hsub (hdc.mem_of_tendsto (hu i) hi), mem_range_self i⟩
  obtain ⟨C, hc, hcount, hmem⟩ := ht _ hcl
  obtain ⟨c, heq⟩ := hcount.exists_eq_range (closure_nonempty_iff.mp ⟨a, hmem⟩)
  rw [heq] at hc hmem
  choose t ht using fun n ↦ hc (mem_range_self n)
  refine ⟨t, fun W hw ↦ ?_⟩
  rw [hco] at hw
  obtain ⟨D, hd, hsub⟩ := mem_comap.mp hw
  obtain ⟨U, hU, ho, ha⟩ := mem_nhds_iff.mp hd
  obtain ⟨_, h, n, rfl⟩ := mem_closure_iff.mp hmem U ho ha
  have h' : u (t n) ∈ U := by rwa [ht]
  exact ⟨n, mem_of_superset ((hu (t n)) (ho.mem_nhds h')) ((preimage_mono hU).trans hsub)⟩

end TopologyByExample.OpenProblems.Resolved.TightCosets
