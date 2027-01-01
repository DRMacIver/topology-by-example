/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottSequenceConditions
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.GDelta.Basic

/-!
# Transporting compact antichains along an unbounded sequence

Suppose the first factor has a sequence satisfying the conditions
with an exception for a greatest point. Take in the second factor an
unbounded sequence converging to every point, with a common predecessor
and with upper bounds for its finite subsets. Pairing terms removes
the exception while retaining even the antichains and their limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Cardinal
open TopologyByExample.ScottLowerBounds

namespace TopologyByExample.ScottSequences

universe u

variable {X : Type u} [TopologicalSpace X]

namespace Antichains

/-- Some countable subset fails to be a countable intersection of opens. -/
def CountableNonGdelta (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ S : Set X, S.Countable ∧ ¬ IsGδ S

/-- Pulling an intersection of opens back along a continuous injection
would exhibit the original countable set as such an intersection. -/
theorem CountableNonGdelta.map {Y : Type*} [TopologicalSpace Y] (h : CountableNonGdelta X)
    {f : X → Y} (hf : Continuous f) (hi : Function.Injective f) : CountableNonGdelta Y := by
  obtain ⟨S, hs, hn⟩ := h
  refine ⟨f '' S, hs.image f, fun hg ↦ hn ?_⟩
  simpa only [preimage_image_eq _ hi] using hg.preimage hf

/-- An injective sequence in the set converges to every point of the set. -/
def UniversalLimits (A : Set X) : Prop :=
  ∃ a : ℕ → X, Function.Injective a ∧ range a ⊆ A ∧ ∀ x ∈ A, Tendsto a atTop (𝓝 x)

/-- For a set of size continuum the limits outside the range still
have cardinality continuum. -/
theorem UniversalLimits.outside {A : Set X} (h : UniversalLimits A) (hs : #A = continuum) :
    ∃ a : ℕ → X, Function.Injective a ∧ range a ⊆ A ∧
      #(A \ range a : Set X) = continuum ∧ ∀ x ∈ A, Tendsto a atTop (𝓝 x) := by
  obtain ⟨a, ha, hr, hl⟩ := h
  have hc : ℵ₀ < #A := hs.symm ▸ aleph0_lt_continuum
  exact ⟨a, ha, hr, (mk_sdiff_eq_left (aleph0_le_mk_set.mp hc.le)
    ((le_aleph0_iff_set_countable.mpr (countable_range a)).trans_lt hc)).trans hs, hl⟩

/-- A single sequence witnesses every finite number of distinct limits. -/
theorem UniversalLimits.manyLimits {A : Set X} (h : UniversalLimits A) (hs : #A = continuum)
    (n : ℕ) : ManyLimits A n := by
  obtain ⟨a, ha, hr, he, hl⟩ := h.outside hs
  have hi : (A \ range a).Infinite := aleph0_le_mk_set.mp (by
    rw [he]
    exact aleph0_lt_continuum.le)
  let f := hi.natEmbedding _
  exact ⟨a, fun i ↦ (f i.val).val, ha,
    Subtype.val_injective.comp (f.injective.comp Fin.val_injective), hr,
    fun i ↦ ⟨(f i.val).property, hl _ (f i.val).property.1⟩⟩

end Antichains

open Antichains

/-- Fixed compact antichains below the terms, eventually lying entirely
inside each nonempty open. Each has size continuum, has no countable
order tests, has a countable subset that is not a relative Gδ and
contains a sequence converging to all of its points. -/
def HasLayers (p : ℕ → X) : Prop :=
  ∃ A : ℕ → Set X,
    (∀ i, IsCompact (A i) ∧ A i ⊆ closure {p i} ∧ IsAntichain SpecLE (A i) ∧
      #(A i) = continuum ∧ ¬ Tests (A i) ∧ CountableNonGdelta (A i) ∧ UniversalLimits (A i)) ∧
    ∀ V, IsOpen V → V.Nonempty → ∀ᶠ i in atTop, A i ⊆ V

/-- The unbounded configuration together with the specified compact antichains. -/
def ConfigurationWithLayers (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ (x : X) (p : ℕ → X), ConfigurationAt x p ∧ HasLayers p

/-- A sequence converging to every point, with a single lower bound
and upper bounds for all finite subsets but none for the whole sequence. -/
def UnboundedWithFiniteBounds (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ p : ℕ → X, (∀ y, Tendsto p atTop (𝓝 y)) ∧ (∃ x, ∀ i, SpecLE x (p i)) ∧
    (¬ ∃ z, ∀ i, SpecLE (p i) z) ∧
    ∀ F : Set ℕ, F.Finite → ∃ z, ∀ i ∈ F, SpecLE (p i) z

theorem ConfigurationWithLayers.configuration (h : ConfigurationWithLayers X) :
    Configuration X := by
  obtain ⟨x, p, hc, -⟩ := h
  exact ⟨x, p, hc⟩

theorem Configuration.unboundedWithFiniteBounds (h : Configuration X) :
    UnboundedWithFiniteBounds X := by
  obtain ⟨x, p, -, hx, hl, hf, -, hb⟩ := h
  refine ⟨p, hl, ⟨x, hx⟩, ?_, ?_⟩
  · rintro ⟨z, hz⟩
    exact infinite_univ ((hf z (notMem_empty _)).subset fun i _ ↦ hz i)
  intro F hF
  obtain ⟨a, -, hu, -⟩ := hb F hF
  exact ⟨a 0, fun i hi ↦ hu i hi 0⟩

variable {Y : Type u} [TopologicalSpace Y]

private theorem pair {a b : X} {x y : Y} (ha : SpecLE a b) (hx : SpecLE x y) :
    SpecLE (a, x) (b, y) :=
  specLE_iff_specializes.mpr
    ((specLE_iff_specializes.mp ha).prod (specLE_iff_specializes.mp hx))

/-- The second coordinate may vary with the term. Its universal
convergence ensures eventual containment of the entire antichain. -/
theorem HasLayers.prod {p : ℕ → X} (h : HasLayers p)
    {q : ℕ → Y} (hq : ∀ y, Tendsto q atTop (𝓝 y)) :
    HasLayers (fun i ↦ (p i, q i)) := by
  obtain ⟨A, ha, he⟩ := h
  let f (i : ℕ) (x : X) := (x, q i)
  have hc (i) : Continuous (f i) := continuous_id.prodMk continuous_const
  have hi (i) : Function.Injective (f i) := fun _ _ e ↦ congrArg Prod.fst e
  refine ⟨fun i ↦ f i '' A i, fun i ↦ ?_, ?_⟩
  · obtain ⟨hk, hs, hant, hm, ht, hg, a, hinj, hr, hl⟩ := ha i
    refine ⟨hk.image (hc i), image_subset_iff.mpr (fun _ hx ↦ pair (hs hx) (specLE_refl _)),
      ?_, (mk_image_eq (hi i)).trans hm, ?_, ?_, f i ∘ a, (hi i).comp hinj, ?_, ?_⟩
    · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hne hle
      exact hant hx hy (fun e ↦ hne (congrArg (f i) e)) (hle.map continuous_fst)
    · rintro ⟨U, hu, hun⟩
      refine ht ⟨fun j ↦ f i ⁻¹' U j, fun j ↦ (hu j).preimage (hc i), ?_⟩
      intro x hx y hy hxy
      exact hi i (hun _ (mem_image_of_mem _ hx) _ (mem_image_of_mem _ hy) hxy)
    · let g (x : A i) : f i '' A i := ⟨f i x, mem_image_of_mem _ x.property⟩
      have hgc : Continuous g := ((hc i).comp continuous_subtypeVal).subtype_mk _
      exact hg.map hgc (fun _ _ e ↦ Subtype.ext (hi i (congrArg Subtype.val e)))
    · rintro _ ⟨j, rfl⟩
      exact mem_image_of_mem _ (hr (mem_range_self _))
    · rintro _ ⟨x, hx, rfl⟩
      exact ((hc i).tendsto x).comp (hl x hx)
  rintro V hv ⟨⟨x, y⟩, hxy⟩
  obtain ⟨U, W, hu, hw, hx, hy, hs⟩ := isOpen_prod_iff.mp hv x y hxy
  filter_upwards [he U hu ⟨x, hx⟩, (hq y).eventually (hw.mem_nhds hy)] with i hiU hiW
  rintro _ ⟨z, hz, rfl⟩
  exact hs ⟨hiU hz, hiW⟩

/-- Pairing with an unbounded sequence removes all exceptions from
the finite domination condition. Decreasing upper bounds come from
the first factor, holding a finite upper bound in the second fixed. -/
theorem ConfigurationAt.prod {x : X} {p : ℕ → X} {E : Set X}
    (h : ConfigurationAt x p E) (ha : HasLayers p) (hu : UnboundedWithFiniteBounds Y) :
    ConfigurationWithLayers (X × Y) := by
  obtain ⟨ht, hx, hl, -, hanti, hb⟩ := h
  obtain ⟨q, hq, ⟨y, hy⟩, htop, hf⟩ := hu
  have conv (z : X × Y) : Tendsto (fun i ↦ (p i, q i)) atTop (𝓝 z) :=
    (hl z.1).prodMk_nhds (hq z.2)
  refine ⟨(x, y), fun i ↦ (p i, q i),
    ⟨?_, fun i ↦ pair (hx i) (hy i), conv, ?_, ?_, ?_⟩, ha.prod hq⟩
  · rintro ⟨U, ho, hsep⟩
    let f (a : X) := (a, y)
    have hc : Continuous f := continuous_id.prodMk continuous_const
    refine ht ⟨fun i ↦ f ⁻¹' U i, fun i ↦ (ho i).preimage hc, ?_⟩
    intro a b haa hbb hab
    exact (hsep (f a) (f b) (pair haa (specLE_refl _))
      (pair hbb (specLE_refl _)) hab).map continuous_fst
  · intro z _
    exact finite_below conv fun hz ↦ htop ⟨z.2, fun i ↦ (hz (p i, q i)).map continuous_snd⟩
  · intro i j hij
    exact ⟨fun h ↦ (hanti i j hij).1 (h.map continuous_fst),
      fun h ↦ (hanti i j hij).2 (h.map continuous_fst)⟩
  intro F hF
  obtain ⟨a, hd, hm, hs⟩ := hb F hF
  obtain ⟨b, hq'⟩ := hf F hF
  refine ⟨fun k ↦ (a k, b), fun k ↦ pair (hd k) (specLE_refl _),
    fun i hi k ↦ pair (hm i hi k) (hq' i hi), ?_⟩
  intro i j hij z hz hi hj
  exact hs i j hij z.1 (fun k ↦ (hz k).map continuous_fst)
    (hi.map continuous_fst) (hj.map continuous_fst)

end TopologyByExample.ScottSequences
