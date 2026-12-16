/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.General.Bundle05
import all TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.General.Bundle04
public import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle01

/-!
# `TopologyByExample.Theorems.General.Bundle06`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.AxisRestriction
section _Consolidated_001

/-!
# Recovering the axis blocks from proper closed subsets

Assume each proper closed set inherits its topology from the ambient product
and is closed there. A closed irreducible subset of the product is stable under
replacing one coordinate of a point by the corresponding coordinate of another
point. In an infinite such set, some coordinate takes infinitely many values.
The resulting line slice contains a whole incidence block.

Thus, if the blocks themselves are closed, they are precisely the minimal
infinite closed irreducible sets. The rigidity theorem for labelled axes now
determines every homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set Topology

namespace TopologyByExample.Spaces.Incidence.BoundedAxes

open Axes

variable (M : ℕ → Model)

private theorem embed_line (x : GroupOf M) (i : ℕ) :
    embed M ∘ lineMap x i =
      Function.update (embed M x) i ∘ left (M i).S (x.val i) := by
  funext a j
  by_cases h : j = i
  · subst j
    simp only [Function.comp_apply, Function.update_self]
    apply Point.ext
    change x.val i * (put (M := M) i a.val).val i = x.val i * a.val
    rw [put_same]
  · simp only [Function.comp_apply, Function.update_of_ne h]
    exact Point.ext (line_coord (mem_range_self _) h)

/-- The image of an incidence block on a coordinate line is closed in the product. -/
public theorem closed_block_image (B : Set (GroupOf M)) (hb : B ∈ blocks M) :
    IsClosed (embed M '' B) := by
  obtain ⟨x, i, a, rfl⟩ := hb
  rw [← image_comp, embed_line, image_comp]
  exact (isClosedEmbedding_update (embed M x) i).isClosedMap _
    ((left (M i).S (x.val i)).isClosedMap _ (block_closed (M i).labels (M i).fc a))

private theorem replace_coord {A : Set (E M)} (hc : IsClosed A) (hr : IsPreirreducible A)
    {x y : E M} (hx : x ∈ A) (hy : y ∈ A) (i : ℕ) :
    Function.update x i (y i) ∈ A := by
  let u (p : E M × E M) := Function.update p.1 i (p.2 i)
  have hu : Continuous u := continuous_fst.update i ((continuous_apply i).comp continuous_snd)
  by_contra hn
  obtain ⟨V, W, hv, hw, hxv, hyw, hs⟩ :=
    isOpen_prod_iff.mp (hc.isOpen_compl.preimage hu) x y hn
  obtain ⟨z, hz, hvz, hwz⟩ := hr V W hv hw ⟨x, hx, hxv⟩ ⟨y, hy, hyw⟩
  exact hs (show (z, z) ∈ V ×ˢ W from ⟨hvz, hwz⟩) (by simpa [u] using hz)

private theorem infinite_coord {A : Set (E M)} (hi : A.Infinite) (hr : IsPreirreducible A) :
    ∃ i, ((fun x : E M ↦ x i) '' A).Infinite := by
  obtain ⟨x, hx, y, hy, hne⟩ := hi.nontrivial
  by_contra! hf
  apply hne
  funext i
  have hp := hr.image _ (continuous_apply i).continuousOn
  exact (hf i).isDiscrete.subsingleton_of_isPreirreducible hp
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

private theorem coordinate_block (N : Model) {A : Set N.X}
    (hc : IsClosed A) (hi : A.Infinite) : ∃ a, block N.S a ⊆ A := by
  by_cases hu : A = univ
  · exact ⟨1, hu.symm ▸ subset_univ _⟩
  have hs : Small A := by
    simpa using (Incidence.isOpen_iff.mp hc.isOpen_compl).1 (nonempty_compl.mpr hu)
  have hex : ∃ a, (A ∩ block N.S a).Infinite := by
    by_contra! hf
    exact hi (by simpa using hs.finite_of_inter (B := A) hf)
  obtain ⟨a, ha⟩ := hex
  exact ⟨a, whole hc ha⟩

private theorem contains_block {A : Set (GroupOf M)} (hi : A.Infinite)
    (hc : IsClosed (embed M '' A)) (hr : IsPreirreducible (embed M '' A)) :
    ∃ B ∈ blocks M, B ⊆ A := by
  obtain ⟨x, hx⟩ := hi.nonempty
  obtain ⟨i, hproj⟩ := infinite_coord M (hi.image (embed_injective M).injOn) hr
  let f := left (M i).S (x.val i)
  let S := (embed M ∘ lineMap x i) ⁻¹' (embed M '' A)
  have hs : IsClosed S := by
    apply hc.preimage
    rw [embed_line]
    exact (isClosedEmbedding_update _ _).continuous.comp f.continuous
  have hiS : S.Infinite := by
    intro hf
    apply hproj
    apply (hf.image f).subset
    rintro _ ⟨y, hy, rfl⟩
    refine ⟨f.symm (y i), ?_, f.apply_symm_apply _⟩
    change (embed M ∘ lineMap x i) _ ∈ embed M '' A
    rw [embed_line, Function.comp_apply]
    change Function.update (embed M x) i (f (f.symm (y i))) ∈ embed M '' A
    rw [f.apply_symm_apply]
    exact replace_coord M hc hr (mem_image_of_mem _ hx) hy i
  obtain ⟨a, ha⟩ := coordinate_block (M i) hs hiS
  refine ⟨_, ⟨x, i, a, rfl⟩, ?_⟩
  rintro _ ⟨z, hz, rfl⟩
  exact (embed_injective M).mem_set_image.mp (ha hz)

variable [t : TopologicalSpace (GroupOf M)]
  (closed_image : ∀ A : Set (GroupOf M), IsClosed A → A ≠ univ → IsClosed (embed M '' A))

include closed_image in
private theorem line_continuous (x : GroupOf M) (i : ℕ) : Continuous (lineMap x i) := by
  apply continuous_iff_isClosed.mpr
  intro A hc
  by_cases ha : A = univ
  · simp [ha]
  have he : lineMap x i ⁻¹' A = (embed M ∘ lineMap x i) ⁻¹' (embed M '' A) := by
    rw [preimage_comp, preimage_image_eq _ (embed_injective M)]
  rw [he, embed_line]
  exact (closed_image _ hc ha).preimage
    ((isClosedEmbedding_update (embed M x) i).continuous.comp
      (left (M i).S (x.val i)).continuous)

omit t in
private theorem block_proper {B : Set (GroupOf M)} (hb : B ∈ blocks M) : B ≠ univ := by
  obtain ⟨x, i, a, rfl⟩ := hb
  intro he
  have hsub : block (M i).S a = univ := by
    apply eq_univ_of_forall
    intro z
    apply (lineMap_inj x i).mem_set_image.mp
    rw [he]
    trivial
  exact not_small (M i).labels (M i).fc (hsub ▸ block_small a)

include closed_image in
private theorem whole_block {A B : Set (GroupOf M)} (hc : IsClosed A) (hb : B ∈ blocks M)
    (hi : (A ∩ B).Infinite) : B ⊆ A := by
  obtain ⟨x, i, a, rfl⟩ := hb
  apply image_subset_iff.mpr
  apply whole (hc.preimage (line_continuous M closed_image x i))
  intro hf
  apply hi
  apply (hf.image (lineMap x i)).subset
  rintro _ ⟨hz, z, ha, rfl⟩
  exact ⟨z, ⟨hz, ha⟩, rfl⟩

include closed_image in
private theorem block_preirreducible {B : Set (GroupOf M)} (hb : B ∈ blocks M) :
    IsPreirreducible B := by
  have fin (U : Set (GroupOf M)) (hu : IsOpen U) (hne : (B ∩ U).Nonempty) :
      (Uᶜ ∩ B).Finite := by
    by_contra hi
    obtain ⟨x, hx, hx'⟩ := hne
    exact whole_block M closed_image hu.isClosed_compl hb hi hx hx'
  intro U V hu hv hx hy
  obtain ⟨z, hz, hn⟩ := ((block_infinite hb).sdiff
    ((fin U hu hx).union (fin V hv hy))).nonempty
  exact ⟨z, hz, by_contra fun h ↦ hn (Or.inl ⟨h, hz⟩),
    by_contra fun h ↦ hn (Or.inr ⟨h, hz⟩)⟩

variable (closed_subset : ∀ A : Set (GroupOf M), IsClosed A → A ≠ univ →
    ∀ B, B ⊆ A → IsClosed (embed M '' B) → IsClosed B)
  (closed_block : ∀ B ∈ blocks M, IsClosed B)

include closed_image closed_subset in
private theorem continuous_on_closed {A : Set (GroupOf M)} (hc : IsClosed A) (hn : A ≠ univ) :
    ContinuousOn (embed M) A := by
  apply continuousOn_iff'.mpr
  intro U hu
  have hcl : IsClosed (A \ embed M ⁻¹' U) := by
    apply closed_subset A hc hn _ sdiff_subset
    rw [image_sdiff_preimage]
    exact (closed_image _ hc hn).sdiff hu
  refine ⟨_, hcl.isOpen_compl, ?_⟩
  ext x
  simp only [mem_inter_iff, mem_compl_iff, mem_sdiff]
  tauto

include closed_image closed_subset closed_block in
private theorem image_block (e : GroupOf M ≃ₜ GroupOf M) (B : Set (GroupOf M))
    (hb : B ∈ blocks M) : e '' B ∈ blocks M := by
  have hc := e.isClosedMap _ (closed_block B hb)
  have hn : e '' B ≠ univ := by
    intro he
    apply block_proper M hb
    rw [← preimage_image_eq B e.injective, he, preimage_univ]
  have hir := (block_preirreducible M closed_image hb).image e e.continuous.continuousOn
  obtain ⟨C, hC, hsub⟩ := contains_block M ((block_infinite hb).image e.injective.injOn)
    (closed_image _ hc hn) (hir.image _ (continuous_on_closed M closed_image closed_subset hc hn))
  have heq : e '' B = C := by
    refine Subset.antisymm (image_subset_iff.mpr ?_) hsub
    apply whole_block M closed_image ((closed_block _ hC).preimage e.continuous) hb
    intro hf
    apply block_infinite hC
    apply (hf.image e).subset
    intro z hz
    obtain ⟨y, hy, rfl⟩ := hsub hz
    exact ⟨y, ⟨hz, hy⟩, rfl⟩
  exact heq.symm ▸ hC

/-- When distinct axes carry nonhomeomorphic incidence spaces, the homeomorphisms
of any topology satisfying these closed-set conditions are left translations. -/
public theorem translations
    (distinct : ∀ i j, ((M i).X ≃ₜ (M j).X) → i = j)
    (closed_image : ∀ A, IsClosed A → A ≠ univ → IsClosed (embed M '' A))
    (closed_subset : ∀ A, IsClosed A → A ≠ univ →
      ∀ B, B ⊆ A → IsClosed (embed M '' B) → IsClosed B)
    (closed_block : ∀ B ∈ blocks M, IsClosed B)
    (e : GroupOf M ≃ₜ GroupOf M) : ∃ g, ∀ x, e x = g * x := by
  apply Axes.translations M distinct e.toEquiv
  intro B
  refine ⟨image_block M closed_image closed_subset closed_block e B, fun hb ↦ ?_⟩
  have hh := image_block M closed_image closed_subset closed_block e.symm (e '' B) hb
  rwa [e.image_symm, preimage_image_eq B e.injective] at hh

end TopologyByExample.Spaces.Incidence.BoundedAxes

end _Consolidated_001

-- Source: TopologyByExample.Theorems.BooleanAxes
section _Consolidated_002

/-!
# An uncountable Boolean group recognized by its blocks

Use the distinct spectra from the periodic incidence examples to label the
coordinate lines. Each coordinate group is countable. The directions are
indexed by all binary sequences, so the restricted product is uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Spaces.Incidence.Axes

attribute [local instance] multCountable multInfinite

/-- The Boolean coordinate model labelled by a binary sequence. -/
def family (i : ℕ → Bool) : Model where
  G := V 2
  S := Periodic.codes i
  labels := Periodic.codes_spec i
  fc := fc_comm _
  rigidity := Or.inl neg_two

/-- Only equal directions give homeomorphic coordinate models. -/
theorem family_distinct (i j : ℕ → Bool) (e : (family i).X ≃ₜ (family j).X) : i = j :=
  Periodic.spectrum.distinct i j e

/-- The coordinate blocks distinguish all permutations except translations. -/
def data : BlockData (GroupOf family) where
  blocks := blocks family
  nonempty := ⟨_, 1, fun _ ↦ false, 1, rfl⟩
  inf _ := block_infinite
  count _ := block_countable
  inter _ hb _ hc := distinct_finite hb hc
  left g _ := left_block g
  rigid := translations family family_distinct

/-- There are uncountably many independent directions. -/
instance family_uncountable : Uncountable (GroupOf family) := by
  have : Uncountable (ℕ → Bool) := by
    constructor
    intro h
    obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → Bool)
    obtain ⟨n, hn⟩ := hf (fun k ↦ !(f k k))
    have := congrFun hn n
    simp at this
  infer_instance

/-- Each tuple is its own inverse. -/
theorem family_inv (g : GroupOf family) : g⁻¹ = g :=
  Subtype.ext (funext fun i ↦ neg_two (g.val i))

/-- The restricted product is abelian. -/
theorem family_comm (g h : GroupOf family) : g * h = h * g := by
  rw [← family_inv (g * h), mul_inv_rev, family_inv, family_inv]

end TopologyByExample.Spaces.Incidence.Axes

end

end _Consolidated_002
