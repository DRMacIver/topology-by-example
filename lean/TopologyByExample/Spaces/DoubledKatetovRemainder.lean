/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenAlgebras
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.FunctionallyCountableScattered
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.Paracompactness

/-!
# A Katětov extension with doubled remainder

Each free ultrafilter on the natural numbers supplies a pair of points with
the same neighbourhoods. Each such point accumulates at its twin, while
sequences of natural numbers cluster along ultrafilters. Collapsing each pair
to its label gives a continuous surjection onto the Stone–Čech compactification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.DoubledKatetovRemainder

/-- The free ultrafilters on the natural numbers. -/
abbrev Free := {q : Ultrafilter ℕ // (q : Filter ℕ) ≤ cofinite}

/-- The isolated natural numbers and the doubled free ultrafilters. -/
inductive Space
  | base (n : ℕ)
  | remote (q : Free) (i : Bool)

open Space

instance : Nontrivial Space := ⟨base 0, base 1, by simp⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ q i, remote q i ∈ U → (∀ j, remote q j ∈ U) ∧ base ⁻¹' U ∈ q.val
  isOpen_univ _ _ _ := ⟨fun _ ↦ trivial, univ_mem⟩
  isOpen_inter U V hu hv q i h := by
    obtain ⟨h₁, h₂⟩ := hu q i h.1
    obtain ⟨h₃, h₄⟩ := hv q i h.2
    exact ⟨fun j ↦ ⟨h₁ j, h₃ j⟩, inter_mem h₂ h₄⟩
  isOpen_sUnion S hs q i h := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp h
    obtain ⟨h₁, h₂⟩ := hs U hu q i hx
    exact ⟨fun j ↦ subset_sUnion_of_mem hu (h₁ j),
      mem_of_superset h₂ (preimage_mono (subset_sUnion_of_mem hu))⟩

/-- Isolated points map to principal ultrafilters, and both copies of each
free ultrafilter map to that ultrafilter. -/
def project : Space → Ultrafilter ℕ
  | base n => pure n
  | remote q _ => q.val

private theorem trace_mem {U : Set Space} (ho : IsOpen U) {x : Space} (hx : x ∈ U) :
    base ⁻¹' U ∈ project x := by
  cases x with
  | base _ => exact hx
  | remote q i => exact (ho q i hx).2

/-- The projection to the Stone–Čech compactification is a continuous surjection. -/
theorem projection : Continuous project ∧ Surjective project := by
  constructor
  · refine continuous_def.mpr fun U hu q i hi ↦ ⟨fun _ ↦ hi, ?_⟩
    exact q.val.tendsto_pure_self (hu.mem_nhds hi)
  intro q
  rcases q.le_cofinite_or_eq_pure with h | ⟨n, rfl⟩
  · exact ⟨remote ⟨q, h⟩ false, rfl⟩
  exact ⟨base n, rfl⟩

/-- The inverse image of a basic clopen under the projection. -/
def lift (A : Set ℕ) : Set Space := {x | A ∈ project x}

/-- Clopen sets of the Stone–Čech compactification pull back to clopen sets. -/
theorem isClopen_lift (A : Set ℕ) : IsClopen (lift A) :=
  ⟨(ultrafilter_isClosed_basic A).preimage projection.1,
    (ultrafilter_isOpen_basic A).preimage projection.1⟩

/-- The closure of an open set is determined by its trace on the isolated points. -/
theorem closure_eq_lift {U : Set Space} (hu : IsOpen U) : closure U = lift (base ⁻¹' U) := by
  refine Subset.antisymm (closure_minimal (fun _ hx ↦ trace_mem hu hx)
    (isClopen_lift _).isClosed) ?_
  intro x hx
  refine mem_closure_iff.mpr fun V hv hxv ↦ ?_
  have hm : base ⁻¹' U ∈ project x := hx
  obtain ⟨n, hn, hn'⟩ := Filter.nonempty_of_mem (inter_mem (trace_mem hv hxv) hm)
  exact ⟨base n, hn, hn'⟩

/-- Each open set has clopen closure. -/
theorem extremallyDisconnected : ExtremallyDisconnected Space where
  open_closure _ hu := by
    rw [closure_eq_lift hu]
    exact (isClopen_lift _).isOpen

/-- All subsets of the natural numbers have distinct clopen lifts. -/
theorem not_countablyManyClopenSets : ¬ CountablyManyClopenSets Space := by
  intro h
  let f (A : Set ℕ) : {U : Set Space | IsClopen U} := ⟨lift A, isClopen_lift A⟩
  have hf : Injective f := fun _ _ he ↦
    congrArg (Set.preimage base) (congrArg Subtype.val he)
  have : Uncountable (Set ℕ) := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_set]
    exact (Cardinal.aleph0_le_mk ℕ).trans_lt (Cardinal.cantor _)
  exact not_countable (α := Set ℕ) hf.countable

/-- Functional countability would make the Stone–Čech image scattered. -/
theorem not_functionallyCountable : ¬ FunctionallyCountable Space :=
  fun h ↦ StoneCechNaturals.not_scatteredSpace (h.image projection.1 projection.2).scattered

private theorem base_open (n : ℕ) : IsOpen ({base n} : Set Space) :=
  fun _ _ h ↦ nomatch (show remote _ _ = base n from h)

private theorem base_dense : Dense (range base) := by
  refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
  obtain ⟨x, hx⟩ := hn
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (trace_mem ho hx)
  exact ⟨base n, hn, mem_range_self n⟩

/-- Every nonempty open set contains an isolated natural number. -/
theorem denseIsolated : DenseIsolatedPoints Space := by
  refine base_dense.mono ?_
  rintro _ ⟨n, rfl⟩
  exact base_open n

private def patch (q : Free) := range base ∪ range (remote q)

private theorem patch_open (q : Free) : IsOpen (patch q) := by
  intro p i hp
  rcases hp with ⟨n, h⟩ | ⟨j, h⟩
  · cases h
  cases h
  exact ⟨fun _ ↦ Or.inr (mem_range_self _),
    mem_of_superset univ_mem fun n _ ↦ Or.inl (mem_range_self n)⟩

/-- Each pair has a countable neighbourhood consisting of the pair and the natural numbers. -/
theorem locallyCountable : LocallyCountableSpace Space := by
  constructor
  rintro (n | ⟨q, i⟩)
  · exact ⟨_, (base_open n).mem_nhds rfl, countable_singleton _⟩
  exact ⟨patch q, (patch_open q).mem_nhds (Or.inr (mem_range_self i)),
    (countable_range _).union (countable_range _)⟩

/-- The pairs form a locally finite family. Adding one isolated singleton
to each copy of this family gives the layers of a network. -/
theorem sigmaLocallyFiniteNetwork : SigmaLocallyFiniteNetwork Space := by
  let B (n : ℕ) : Set (Set Space) := insert {base n} (range fun q ↦ range (remote q))
  refine ⟨B, ?_, fun n ↦ locallyFinite_subtype_iff.mpr ?_⟩
  · rintro (k | ⟨q, i⟩) U hu hx
    · exact ⟨{base k}, mem_iUnion.mpr ⟨k, Or.inl rfl⟩, rfl, singleton_subset_iff.mpr hx⟩
    exact ⟨range (remote q), mem_iUnion.mpr ⟨0, Or.inr ⟨q, rfl⟩⟩, mem_range_self i,
      range_subset_iff.mpr (hu q i hx).1⟩
  rintro (k | ⟨q, i⟩)
  · refine ⟨_, (base_open k).mem_nhds rfl, (finite_singleton {base n}).subset ?_⟩
    rintro U ⟨rfl | ⟨p, rfl⟩, h⟩
    · exact rfl
    obtain ⟨_, ⟨i, rfl⟩, he⟩ := h
    cases (show remote p i = base k from he)
  refine ⟨_, (patch_open q).mem_nhds (Or.inr (mem_range_self i)),
    ((finite_singleton (range (remote q))).insert {base n}).subset ?_⟩
  rintro U ⟨rfl | ⟨p, rfl⟩, h⟩
  · exact Or.inl rfl
  obtain ⟨_, ⟨j, rfl⟩, ⟨k, he⟩ | ⟨b, he⟩⟩ := h
  · cases he
  cases he
  exact Or.inr rfl

/-- A closed set becomes open on adjoining any tail of the isolated sequence. -/
theorem gDelta : GDeltaSpace Space := by
  constructor
  intro F hf
  refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ F ∪ base '' Ici n, ?_, ?_⟩
  · intro n q i hi
    have h : remote q i ∈ F := hi.resolve_right (by simp)
    refine ⟨fun j ↦ Or.inl (by_contra fun hn ↦ (hf.isOpen_compl q j hn).1 i h), ?_⟩
    have hc : Ici n ∈ (cofinite : Filter ℕ) := by
      rw [Nat.cofinite_eq_atTop]
      exact Ici_mem_atTop n
    exact mem_of_superset (q.property hc) fun _ hm ↦ Or.inr (mem_image_of_mem _ hm)
  refine Subset.antisymm (subset_iInter fun _ ↦ subset_union_left) ?_
  rintro (n | ⟨q, i⟩) hx
  · simpa using mem_iInter.mp hx (n + 1)
  simpa using mem_iInter.mp hx 0

private theorem cluster (u : ℕ → ℕ) : ∃ x, MapClusterPt x atTop (base ∘ u) := by
  obtain ⟨x, hx⟩ := projection.2 ((hyperfilter ℕ).map u)
  have hu : Tendsto u (hyperfilter ℕ) (project x) := by rw [hx]; exact le_rfl
  have hb : Tendsto base (project x) (𝓝 x) :=
    tendsto_nhds.mpr fun _ ho hm ↦ trace_mem ho hm
  exact ⟨x, (hb.comp hu).mapClusterPt.mono Nat.hyperfilter_le_atTop⟩

/-- Every sequence of natural numbers clusters at a point over its image
ultrafilter along a free ultrafilter on the indices. -/
theorem countablyPracompact : CountablyPracompactSpace Space := by
  refine ⟨_, base_dense, fun u hu ↦ ?_⟩
  choose v hv using hu
  rw [show u = base ∘ v from (funext hv).symm]
  exact cluster v

/-- A set meeting the remainder accumulates at a twin. Every infinite set of
isolated points has a cluster point of an injective sequence in it. -/
theorem limitPointCompact : ∀ S : Set Space, S.Infinite → ∃ x, AccPt x (𝓟 S) := by
  intro S hs
  by_cases h : ∃ q i, remote q i ∈ S
  · obtain ⟨q, i, hi⟩ := h
    refine ⟨remote q (!i), accPt_iff_nhds.mpr fun U hu ↦ ?_⟩
    obtain ⟨V, hsub, ho, hm⟩ := mem_nhds_iff.mp hu
    exact ⟨remote q i, ⟨hsub ((ho q _ hm).1 i), hi⟩, by cases i <;> simp⟩
  have hi : (base ⁻¹' S).Infinite := by
    intro hf
    refine hs ((hf.image base).subset ?_)
    rintro (n | ⟨q, i⟩) hx
    · exact ⟨n, hx, rfl⟩
    exact (h ⟨q, i, hx⟩).elim
  let e := hi.natEmbedding _
  let u (n) := (e n).val
  have hinj : Injective (base ∘ u) :=
    (show Injective base from fun _ _ he ↦ Space.base.inj he).comp
      (Subtype.val_injective.comp e.injective)
  obtain ⟨x, hx⟩ := cluster u
  have he : ∀ᶠ n in atTop, base (u n) ≠ x :=
    (hinj.tendsto_cofinite.mono_left atTop_le_cofinite) (finite_singleton x).compl_mem_cofinite
  refine ⟨x, accPt_iff_nhds.mpr fun V hv ↦ ?_⟩
  obtain ⟨n, hn, hne⟩ := ((mapClusterPt_iff_frequently.mp hx V hv).and_eventually he).exists
  exact ⟨_, ⟨hn, (e n).property⟩, hne⟩

end TopologyByExample.DoubledKatetovRemainder
