/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Product.Coordinates
public import TopologyByExample.Theorems.Transversal.Symmetric.Binary
public import TopologyByExample.Theorems.SmallClasses
import Mathlib.Topology.Constructions.SumProd

/-!
# From two factors to a single square

Take the two axes through the pair of nonisolated points. They have
both dichotomies and their square contains the original product.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

private theorem seq_image [FrechetUrysohnSpace X] {e : X → Z} {x : X} {S : Set Z}
    (he : IsEmbedding e) (h : e x ∈ closure (e '' (e ⁻¹' S))) : e x ∈ seqClosure S := by
  have ht : x ∈ closure (e ⁻¹' S) := by
    rwa [he.closure_eq_preimage_closure_image, mem_preimage]
  obtain ⟨f, hf, hlim⟩ := mem_closure_iff_seq_limit.mp ht
  exact ⟨e ∘ f, hf, he.continuous.continuousAt.tendsto.comp hlim⟩

private theorem frechet_cross [FrechetUrysohnSpace X] [FrechetUrysohnSpace Y]
    {e : X → Z} {g : Y → Z} {x : X} {y : Y} {z : Z}
    (he : IsEmbedding e) (hg : IsEmbedding g) (hx : e x = z) (hy : g y = z)
    (hc : ∀ p, p ∈ range e ∨ p ∈ range g)
    (ho : ∀ p ≠ z, IsOpen ({p} : Set Z)) : FrechetUrysohnSpace Z := by
  constructor
  intro S p hp
  by_cases h : p = z
  · subst p
    have heq : S = e '' (e ⁻¹' S) ∪ g '' (g ⁻¹' S) := by
      refine Subset.antisymm (fun t ht ↦ ?_)
        (union_subset (image_preimage_subset _ _) (image_preimage_subset _ _))
      rcases hc t with ⟨a, rfl⟩ | ⟨b, rfl⟩
      · exact .inl ⟨a, ht, rfl⟩
      exact .inr ⟨b, ht, rfl⟩
    rw [heq, closure_union] at hp
    rcases hp with h | h
    · rw [← hx] at h ⊢
      exact seq_image he h
    rw [← hy] at h ⊢
    exact seq_image hg h
  obtain ⟨v, hv, hm⟩ := mem_closure_iff.mp hp _ (ho p h) rfl
  exact subset_seqClosure ((show v = p from hv) ▸ hm)

private theorem fibre {a : X} {p : Z → X} (hp : Continuous p) (ha : IsOpen ({a} : Set X))
    {z : Z} (hez : p z = a) (hu : ∀ u, p u = a → u = z) : IsOpen ({z} : Set Z) := by
  have h : p ⁻¹' {a} = {z} := by
    ext u
    exact ⟨hu u, fun e ↦ (show u = z from e).symm ▸ hez⟩
  exact h ▸ ha.preimage hp

/-- The two axes through the given pair of nonisolated points. -/
theorem axes_of_failure [T2Space X] [T2Space Y]
    [FrechetUrysohnSpace X] [FrechetUrysohnSpace Y]
    {x : X} {y : Y} (hnx : ¬IsOpen ({x} : Set X)) (hox : ∀ a ≠ x, IsOpen ({a} : Set X))
    (hoy : ∀ b ≠ y, IsOpen ({b} : Set Y))
    (hp : PartialTransversalDichotomy X) (hq : PartialTransversalDichotomy Y)
    (hn : ¬PartialTransversalDichotomy (X × Y)) :
    let W := {p : X × Y | p.2 = y ∨ p.1 = x}
    FrechetUrysohnSpace W ∧ AlmostDiscreteSpace W ∧
      PartialTransversalDichotomy W ∧ ¬PartialTransversalDichotomy (W × W) := by
  let W := {p : X × Y | p.2 = y ∨ p.1 = x}
  let w : W := ⟨(x, y), Or.inl rfl⟩
  let e (a : X) : W := ⟨(a, y), Or.inl rfl⟩
  let g (b : Y) : W := ⟨(x, b), Or.inr rfl⟩
  have he : IsEmbedding e :=
    (IsEmbedding.of_comp_iff (f := e) IsEmbedding.subtypeVal).mp (isEmbedding_prodMkLeft y)
  have hg : IsEmbedding g :=
    (IsEmbedding.of_comp_iff (f := g) IsEmbedding.subtypeVal).mp (isEmbedding_prodMkRight x)
  have hc : ∀ p, p ∈ range e ∨ p ∈ range g := by
    rintro ⟨⟨a, b⟩, h | h⟩
    · change b = y at h
      subst b
      exact .inl ⟨a, rfl⟩
    change a = x at h
    subst a
    exact .inr ⟨b, rfl⟩
  have ho (p : W) (h : p ≠ w) : IsOpen ({p} : Set W) := by
    rcases hc p with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · have ha : a ≠ x := fun h' ↦ h (congrArg e h')
      refine fibre (p := fun z : W ↦ z.val.1) (continuous_fst.comp continuous_subtypeVal)
        (hox a ha) rfl fun u hu ↦ Subtype.ext (Prod.ext hu ?_)
      exact u.property.resolve_right (fun hx ↦ ha (hu.symm.trans hx))
    have hb : b ≠ y := fun h' ↦ h (congrArg g h')
    refine fibre (p := fun z : W ↦ z.val.2) (continuous_snd.comp continuous_subtypeVal)
      (hoy b hb) rfl fun u hu ↦ Subtype.ext (Prod.ext ?_ hu)
    exact u.property.resolve_left (fun hy ↦ hb (hu.symm.trans hy))
  have hw : ¬IsOpen ({w} : Set W) := by
    intro h
    have heq : e ⁻¹' {w} = {x} := by
      ext a
      exact ⟨fun h' ↦ he.injective (show e a = e x from h'), fun h' ↦
        congrArg e (show a = x from h')⟩
    exact hnx (heq ▸ h.preimage he.continuous)
  have h' := partialAt_iff_binary he.injective hg.injective
    (converges_image_iff he (show e x = w from rfl))
    (converges_image_iff hg (show g y = w from rfl)) hc
  exact ⟨frechet_cross he hg (x := x) (y := y) rfl rfl hc ho, ⟨w, hw, ho⟩,
    (partial_iff_at ho).mpr (h'.mpr ⟨hp.out x, hq.out y⟩),
    fun h ↦ hn (h.of_embedding (he.prodMap hg))⟩

/-- If the product fails the partial dichotomy, the two axes form
a subspace with the partial dichotomy whose square lacks it. -/
theorem exists_axes_of_failure [T2Space X] [T2Space Y]
    [FrechetUrysohnSpace X] [FrechetUrysohnSpace Y] [AlmostDiscreteSpace X]
    [AlmostDiscreteSpace Y] (hp : PartialTransversalDichotomy X)
    (hq : PartialTransversalDichotomy Y) (hn : ¬PartialTransversalDichotomy (X × Y)) :
    ∃ W : Set (X × Y), FrechetUrysohnSpace W ∧ AlmostDiscreteSpace W ∧
      PartialTransversalDichotomy W ∧ ¬PartialTransversalDichotomy (W × W) := by
  obtain ⟨x, hnx, hox⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  obtain ⟨y, -, hoy⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := Y)
  exact ⟨{p : X × Y | p.2 = y ∨ p.1 = x}, axes_of_failure hnx hox hoy hp hq hn⟩

/-- A counterexample to preservation of the partial dichotomy under
products of two countable almost discrete spaces gives one under squares.
The unrestricted full dichotomy can be retained throughout. -/
theorem exists_square_of_failure [Countable X] [Countable Y] [T2Space X] [T2Space Y]
    [FrechetUrysohnSpace X] [FrechetUrysohnSpace Y] [AlmostDiscreteSpace X]
    [AlmostDiscreteSpace Y] (hx : UnrestrictedFullTransversalDichotomy X)
    (hy : UnrestrictedFullTransversalDichotomy Y) (hp : PartialTransversalDichotomy X)
    (hq : PartialTransversalDichotomy Y) (hn : ¬PartialTransversalDichotomy (X × Y)) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), Countable Z ∧ T2Space Z ∧
      FrechetUrysohnSpace Z ∧ AlmostDiscreteSpace Z ∧
      UnrestrictedFullTransversalDichotomy Z ∧ PartialTransversalDichotomy Z ∧
      ¬PartialTransversalDichotomy (Z × Z) := by
  obtain ⟨W, hf, ha, hb, he⟩ := exists_axes_of_failure hp hq hn
  exact ⟨W, _, inferInstance, inferInstance, hf, ha,
    (hx.prod hy).of_inducing IsEmbedding.subtypeVal.isInducing, hb, he⟩

/-- Any power with at least two factors contains the square. -/
theorem not_partial_power_of_not_square {X I : Type} [TopologicalSpace X] [Nontrivial I]
    (h : ¬PartialTransversalDichotomy (X × X)) : ¬PartialTransversalDichotomy (I → X) := by
  classical
  obtain ⟨a, b, hab⟩ := exists_pair_ne I
  let e (z : X × X) (i : I) := if i = a then z.1 else z.2
  have he : Continuous e := continuous_pi fun i ↦ by
    by_cases h : i = a
    · simpa only [e, ite_eq_left h] using (continuous_fst : Continuous (Prod.fst : X × X → X))
    simpa only [e, ite_eq_right h] using (continuous_snd : Continuous (Prod.snd : X × X → X))
  have hl : LeftInverse (fun t : I → X ↦ (t a, t b)) e := fun z ↦ by simp [e, hab.symm]
  exact fun ht ↦ h (ht.of_embedding
    (hl.isEmbedding ((continuous_apply a).prodMk (continuous_apply b)) he))

end TopologyByExample.Alpha
