/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JoinTests
public import TopologyByExample.Theorems.MixedPowersProducts
import TopologyByExample.Cardinals.StandardPlank

/-!
# Tightness transfer for tests of eventual values

We use the eventual sequence group of Lucas Wiman's construction and the
tests from the work on joins of Fréchet groups. An arbitrary surjective
additive test yields an open quotient. For nontrivial T₁ targets the
product of any family of tested groups has precisely the tightness
of the product of the targets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace Filter Function
open TopologyByExample.Cardinals TopologyByExample.Cardinals.Standard

namespace TopologyByExample.MixedPowers
open FrechetJoin OpenProblems.Solutions.OkunevProduct

/-- An open continuous surjection does not increase tightness. -/
theorem tightness_of_open_quotient {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsOpenQuotientMap f) : tightness Y ≤ tightness X := by
  have hk := aleph0_le_tightness X
  rw [tightness_le_iff hk]
  intro A y hy
  obtain ⟨x, rfl⟩ := hf.surjective y
  have hx : x ∈ closure (f ⁻¹' A) := hf.isOpenMap.preimage_closure_subset_closure_preimage hy
  obtain ⟨B, hb, hm, h⟩ := (tightness_le_iff hk).mp le_rfl _ _ hx
  exact ⟨f '' B, image_subset_iff.mpr hb, (mk_image_le).trans hm,
    image_closure_subset_closure_image hf.continuous (mem_image_of_mem f h)⟩

variable {D G : Type} [AddCommGroup D] [AddCommGroup G] [TopologicalSpace G]

/-- One can prescribe any eventual letter whose test lies in an appropriate
neighbourhood, regardless of finitely many inspected terms. -/
theorem tested_local (h : D →+ G) {O : Set (Egrp D)} (ho : IsOpen[tested h] O)
    {x : Egrp D} (hx : x ∈ O) :
    ∃ V ∈ 𝓝 (value h x), ∀ d, h d ∈ V → ∃ z ∈ O, z.val.1 = d := by
  obtain ⟨U, hu, rfl⟩ := ho
  have hn := hu.mem_nhds (show (value h x, terms x) ∈ U from hx)
  rw [nhds_prod_eq, mem_prod_iff] at hn
  obtain ⟨V, hv, W, hw, hsub⟩ := hn
  obtain ⟨F, hf⟩ := exists_finset_of_mem_nhds hw
  refine ⟨V, hv, fun d hd ↦ ?_⟩
  obtain ⟨z, hz, he⟩ := prescribe (terms x) F d
  exact ⟨z, hsub ⟨show h z.val.1 ∈ V by rwa [hz], hf _ he⟩, hz⟩

/-- The tested value itself is an open quotient whenever the test is onto. -/
theorem tested_open (h : D →+ G) (hs : Surjective h) :
    letI := tested h
    IsOpenQuotientMap (value h) := by
  let := tested h
  refine ⟨hs.comp surjective_proj, (tested_continuous h).1, ?_⟩
  intro O ho
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨V, hv, he⟩ := tested_local h ho hx
  refine mem_of_superset hv fun y hy ↦ ?_
  obtain ⟨d, rfl⟩ := hs y
  obtain ⟨z, hz, he⟩ := he d hy
  exact ⟨z, hz, congrArg h he⟩

private def separate {J : Type} {Y : J → Type} [∀ j, TopologicalSpace (Y j)]
    (Z : Type) [TopologicalSpace Z] :
    ((j : J) → Y j × Z) ≃ₜ (((j : J) → Y j) × (J → Z)) where
  toFun x := (fun j ↦ (x j).1, fun j ↦ (x j).2)
  invFun p j := (p.1 j, p.2 j)
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_pi fun j ↦ (continuous_apply j).fst).prodMk
    (continuous_pi fun j ↦ (continuous_apply j).snd)
  continuous_invFun := continuous_pi fun j ↦ ((continuous_apply j).comp continuous_fst).prodMk
    ((continuous_apply j).comp continuous_snd)

/-- Countable products of surjectively tested groups have the same tightness as
the products of the target spaces. The tests need not be independent. -/
theorem tested_product {J : Type} [Countable J] {Y : J → Type} [∀ j, AddCommGroup (Y j)]
    [∀ j, TopologicalSpace (Y j)] (h : (j : J) → D →+ Y j) (hs : ∀ j, Surjective (h j)) :
    letI := Pi.topologicalSpace (Y := fun _ : J ↦ ↥(Egrp D)) (t₂ := fun j ↦ tested (h j))
    tightness (J → Egrp D) = tightness ((j : J) → Y j) := by
  let t : (j : J) → TopologicalSpace ((fun _ : J ↦ ↥(Egrp D)) j) := fun j ↦ tested (h j)
  let e (j : J) := ((value (h j)).prod terms : Egrp D →+ Y j × (ℕ → Disc D))
  have he := IsEmbedding.piMap (T := t) (f := fun j ↦ ⇑(e j)) (fun j ↦ tested_embedding _)
  have ho := IsOpenQuotientMap.piMap (T := t) (f := fun j ↦ ⇑(value (h j)))
    (fun j ↦ tested_open _ (hs j))
  refine le_antisymm ?_ (tightness_of_open_quotient ho)
  refine (tightness_le_of_isEmbedding
    ((separate (Y := Y) (ℕ → Disc D)).isEmbedding.comp he)).trans ?_
  exact tightness_prod_le le_rfl
    ((character_eq_aleph0_iff.mpr inferInstance).le.trans (aleph0_le_tightness _))

/-- With nontrivial T₁ targets there is no restriction on the number of tests.
Their product tightness already bounds the number of terms. -/
theorem tested_product_all {J : Type} {Y : J → Type} [∀ j, AddCommGroup (Y j)]
    [∀ j, TopologicalSpace (Y j)] [∀ j, Nontrivial (Y j)] [∀ j, T1Space (Y j)]
    (h : (j : J) → D →+ Y j) (hs : ∀ j, Surjective (h j)) :
    letI := Pi.topologicalSpace (Y := fun _ : J ↦ ↥(Egrp D)) (t₂ := fun j ↦ tested (h j))
    tightness (J → Egrp D) = tightness ((j : J) → Y j) := by
  let t := fun j ↦ tested (h j)
  have ho := IsOpenQuotientMap.piMap (T := t) (f := fun j ↦ ⇑(value (h j)))
    (fun j ↦ tested_open _ (hs j))
  refine le_antisymm ?_ (tightness_of_open_quotient ho)
  apply @product_le J (fun _ ↦ ↥(Egrp D)) t _ (aleph0_le_tightness _) (index_le Y)
  exact fun F ↦ (tested_product (Y := fun j : F ↦ Y j) (fun j ↦ h j)
    (fun j ↦ hs j)).trans_le (finite_product_le Y F)

end TopologyByExample.MixedPowers
