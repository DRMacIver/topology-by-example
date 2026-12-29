/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WayBelowUltrafilter
public import TopologyByExample.Theorems.ClosureCovers
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.FunctionallyCountableScattered
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Spaces.StoneCechNaturals
import all TopologyByExample.Theorems.CozeroComplements
import Mathlib.Data.Rat.Encodable

/-!
# Discrete levels over βℕ indexed by rational intervals

The projection onto βℕ is continuous and each level is discrete. A threshold
below the upper endpoint of a level forces all levels with lower endpoint
above the threshold over a clopen patch. An intermediate interval lets an
ultrafilter on a smaller neighbourhood converge in a larger one.

The space is T_D, σ-discrete, core-compact, extremally disconnected and
quasi-H-closed. The isolated points are countable and dense, but the
projection gives uncountable real images and a nonclosed cozero set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RationalUltrafilterLevels

/-- The levels are the nonempty rational intervals. -/
abbrev Level := {i : ℚ × ℚ // i.1 < i.2}

/-- The isolated naturals and one copy of the ultrafilters at each level. -/
inductive Space
  | dot (n : ℕ)
  | node (p : Ultrafilter ℕ) (i : Level)

open Space

instance : Nontrivial Space := ⟨dot 0, dot 1, fun h ↦ zero_ne_one (dot.inj h)⟩

/-- Project each level to βℕ and send isolated points to principal ultrafilters. -/
def proj : Space → Ultrafilter ℕ
  | dot n => pure n
  | node p _ => p

theorem surjective_proj : Function.Surjective proj :=
  fun p ↦ ⟨node p ⟨(0, 1), zero_lt_one⟩, rfl⟩

/-- The dots lie above every threshold. -/
def above (t : ℚ) : Set Space :=
  {x | match x with
    | dot _ => True
    | node _ i => t < i.val.1}

/-- Restrict to the levels above the threshold over a basic clopen patch. -/
def tail (A : Set ℕ) (t : ℚ) : Set Space := {z | A ∈ proj z ∧ z ∈ above t}

private theorem above_mono {r t : ℚ} (h : r ≤ t) : above t ⊆ above r := by
  rintro (n | ⟨p, i⟩) hz
  · trivial
  exact h.trans_lt hz

instance : TopologicalSpace Space where
  IsOpen U := ∀ p i, node p i ∈ U → ∃ A ∈ p, ∃ t < i.val.2, tail A t ⊆ U
  isOpen_univ _ i _ := ⟨_, univ_mem, i.val.1, i.property, subset_univ _⟩
  isOpen_inter _ _ hu hv p i h := by
    obtain ⟨A, ha, r, hr, hs⟩ := hu p i h.1
    obtain ⟨B, hb, t, ht, hw⟩ := hv p i h.2
    refine ⟨_, inter_mem ha hb, max r t, max_lt hr ht, fun z hz ↦ ?_⟩
    have hm := inter_mem_iff.mp hz.1
    exact ⟨hs ⟨hm.1, above_mono (le_max_left _ _) hz.2⟩,
      hw ⟨hm.2, above_mono (le_max_right _ _) hz.2⟩⟩
  isOpen_sUnion _ h p i hp := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hp
    obtain ⟨A, ha, t, ht, hs⟩ := h U hu p i hx
    exact ⟨_, ha, _, ht, hs.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_iff {U : Set Space} : IsOpen U ↔
    ∀ p i, node p i ∈ U → ∃ A ∈ p, ∃ t < i.val.2, tail A t ⊆ U := Iff.rfl

theorem isOpen_dot (n : ℕ) : IsOpen ({dot n} : Set Space) :=
  fun _ _ h ↦ by cases h

theorem isOpen_tail (A : Set ℕ) (t : ℚ) : IsOpen (tail A t) :=
  fun _ j h ↦ ⟨A, h.1, t, (show t < j.val.1 from h.2).trans j.property, Subset.rfl⟩

/-- Adjoin the centre to a tail. -/
def basic (p : Ultrafilter ℕ) (i : Level) (A : Set ℕ) (t : ℚ) : Set Space :=
  {node p i} ∪ tail A t

theorem isOpen_basic {p : Ultrafilter ℕ} {i : Level} {A : Set ℕ} {t : ℚ}
    (ha : A ∈ p) (ht : t < i.val.2) : IsOpen (basic p i A t) := by
  intro q j h
  rcases h with he | h
  · obtain ⟨rfl, rfl⟩ := node.inj (mem_singleton_iff.mp he)
    exact ⟨A, ha, t, ht, subset_union_right⟩
  exact ⟨A, h.1, t, (show t < j.val.1 from h.2).trans j.property, subset_union_right⟩

theorem continuous_proj : Continuous proj := by
  rw [continuous_generateFrom_iff]
  rintro _ ⟨A, rfl⟩
  exact fun p i hp ↦ ⟨A, hp, i.val.1, i.property, fun _ hz ↦ hz.1⟩

/-- The trace on the dots of any open neighbourhood belongs to its
centre's ultrafilter. -/
theorem trace_mem {U : Set Space} (ho : IsOpen U) {x : Space} (hx : x ∈ U) :
    dot ⁻¹' U ∈ proj x := by
  cases x with
  | dot n => exact hx
  | node p i =>
    obtain ⟨A, ha, _, -, hs⟩ := ho p i hx
    exact mem_of_superset ha fun _ hn ↦ hs ⟨hn, trivial⟩

/-- The closure is determined just by the dots. -/
theorem closure_eq {U : Set Space} (ho : IsOpen U) :
    closure U = proj ⁻¹' {p | dot ⁻¹' U ∈ p} := by
  refine Subset.antisymm (closure_minimal (fun _ ↦ trace_mem ho)
    ((ultrafilter_isClosed_basic _).preimage continuous_proj)) fun x hx ↦ ?_
  refine mem_closure_iff.mpr fun V hv hxv ↦ ?_
  obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem (inter_mem (trace_mem hv hxv) hx)
  exact ⟨dot n, hn⟩

instance : ExtremallyDisconnected Space where
  open_closure U ho := by
    rw [closure_eq ho]
    exact (ultrafilter_isOpen_basic _).preimage continuous_proj

theorem dense_dot : DenseRange dot := by
  refine dense_iff_inter_open.mpr fun U ho ⟨x, hx⟩ ↦ ?_
  obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem (trace_mem ho hx)
  exact ⟨dot n, hn, mem_range_self n⟩

instance : SeparableSpace Space := dense_dot.separableSpace continuous_of_discreteTopology

theorem denseIsolatedPoints : DenseIsolatedPoints Space :=
  Dense.mono (range_subset_iff.mpr isOpen_dot) dense_dot

/-- The clopen patches determined by the traces on the dots cover βℕ. -/
theorem quasiHClosed : QuasiHClosedSpace Space := by
  intro 𝒰 ho hc
  let B (U : Set Space) := {p : Ultrafilter ℕ | dot ⁻¹' U ∈ p}
  have h : (univ : Set (Ultrafilter ℕ)) ⊆ ⋃ U ∈ 𝒰, B U := by
    intro p _
    obtain ⟨x, rfl⟩ := surjective_proj p
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (hc.symm.subset (mem_univ x))
    exact mem_iUnion₂.mpr ⟨U, hu, trace_mem (ho _ hu) hx⟩
  obtain ⟨F, hf, hfin, hs⟩ := isCompact_univ.elim_finite_subcover_image
    (fun U _ ↦ ultrafilter_isOpen_basic (dot ⁻¹' U)) h
  refine ⟨F, hf, hfin, fun x ↦ ?_⟩
  obtain ⟨U, hu, hx⟩ := mem_iUnion₂.mp (hs (mem_univ (proj x)))
  exact ⟨U, hu, by rw [closure_eq (ho _ (hf hu))]; exact hx⟩

/-- An intermediate interval provides a limit for each ultrafilter carried
by the smaller neighbourhood. -/
theorem wayBelow_basic (p : Ultrafilter ℕ) (i : Level) (A : Set ℕ) {r t : ℚ} (h : r < t) :
    WayBelowOpen (basic p i A t) (basic p i A r) := by
  refine wayBelowOpen_iff_ultrafilter.mpr ⟨union_subset_union_right _ ?_, fun u hu ↦ ?_⟩
  · exact fun _ hx ↦ ⟨hx.1, above_mono h.le hx.2⟩
  rcases Ultrafilter.union_mem_iff.mp hu with hpt | ht
  · exact ⟨_, Or.inl rfl, (Filter.le_pure_iff.mpr hpt).trans (pure_le_nhds _)⟩
  have hA : {z | A ∈ proj z} ∈ u := mem_of_superset ht fun _ hz ↦ hz.1
  obtain ⟨q, hq, hlim⟩ := (ultrafilter_isClosed_basic A).isCompact.ultrafilter_le_nhds'
    (u.map proj) hA
  obtain ⟨a, hra, hat⟩ := exists_between h
  obtain ⟨b, hab, hbt⟩ := exists_between hat
  let j : Level := ⟨(a, b), hab⟩
  refine ⟨node q j, Or.inr ⟨hq, hra⟩, fun U hU ↦ ?_⟩
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hU
  obtain ⟨B, hb, s, hs, hw⟩ := ho q j hx
  have hm : {z | B ∈ proj z} ∈ u := hlim ((ultrafilter_isOpen_basic B).mem_nhds hb)
  exact mem_of_superset (inter_mem hm ht) fun _ hz ↦
    hv (hw ⟨hz.1, above_mono (hs.trans hbt).le hz.2.2⟩)

instance : CoreCompactSpace Space where
  exists_wayBelowOpen U ho x hx := by
    cases x with
    | dot n =>
      refine ⟨_, isOpen_dot n, rfl, singleton_subset_iff.mpr hx, fun 𝒰 _ hc ↦ ?_⟩
      obtain ⟨V, hv, hn⟩ := mem_sUnion.mp (hc hx)
      exact ⟨{V}, singleton_subset_iff.mpr hv, finite_singleton V,
        singleton_subset_iff.mpr (mem_sUnion.mpr ⟨V, rfl, hn⟩)⟩
    | node p i =>
      obtain ⟨A, ha, r, hr, hs⟩ := ho p i hx
      obtain ⟨t, hrt, ht⟩ := exists_between hr
      exact ⟨_, isOpen_basic ha ht, Or.inl rfl, WayBelowOpen.mono Subset.rfl
        (wayBelow_basic p i A hrt) (union_subset (singleton_subset_iff.mpr hx) hs)⟩

instance : TDSpace Space where
  isLocallyClosed_singleton := by
    rintro (n | ⟨p, i⟩)
    · exact (isOpen_dot n).isLocallyClosed
    have ho : IsOpen (basic p i univ i.val.1) := isOpen_basic univ_mem i.property
    refine ⟨_, _, ho, (isOpen_tail univ i.val.1).isClosed_compl, Subset.antisymm
      (singleton_subset_iff.mpr ⟨Or.inl rfl, fun h ↦ (lt_irrefl i.val.1) h.2⟩) ?_⟩
    exact fun _ h ↦ h.1.resolve_right h.2

theorem not_hasClosedPoint : ¬ HasClosedPoint Space := by
  rintro ⟨x, hx⟩
  cases x with
  | dot n =>
    let i : Level := ⟨(0, 1), zero_lt_one⟩
    obtain ⟨A, ha, _, -, hs⟩ := hx.isOpen_compl (pure n) i (by intro h; cases h)
    exact hs (show dot n ∈ tail A _ from ⟨ha, trivial⟩) rfl
  | node p i =>
    obtain ⟨b, hb⟩ := exists_lt i.val.1
    obtain ⟨a, ha⟩ := exists_lt b
    let j : Level := ⟨(a, b), ha⟩
    have hn : node p j ≠ node p i := fun h ↦
      (hb.trans i.property).ne (congrArg (fun k : Level ↦ k.val.2) (node.inj h).2)
    obtain ⟨A, hA, t, ht, hs⟩ := hx.isOpen_compl p j hn
    exact hs (show node p i ∈ tail A t from ⟨hA, ht.trans hb⟩) rfl

/-- The dots form one discrete layer, and the nodes of each fixed
interval form another. -/
instance : SigmaDiscreteSpace Space := by
  let D : Option Level → Set Space
    | none => range dot
    | some i => range fun p ↦ node p i
  have hd (j) : IsDiscrete (D j) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    cases j with
    | none =>
      rintro _ ⟨n, rfl⟩
      exact ⟨_, isOpen_dot n, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self n))⟩
    | some i =>
      rintro _ ⟨p, rfl⟩
      have ho : IsOpen (basic p i univ i.val.1) := isOpen_basic univ_mem i.property
      refine ⟨_, ho, Subset.antisymm ?_
        (singleton_subset_iff.mpr ⟨Or.inl rfl, mem_range_self p⟩)⟩
      rintro _ ⟨hx, q, rfl⟩
      exact hx.resolve_right fun h ↦ (lt_irrefl i.val.1) h.2
  obtain ⟨e, he⟩ := (countable_univ : (univ : Set (Option Level)).Countable).exists_eq_range
    univ_nonempty
  refine ⟨fun n ↦ D (e n), eq_univ_of_forall ?_, fun n ↦ hd (e n)⟩
  suffices ∀ x, ∃ j, x ∈ D j from fun x ↦ by
    obtain ⟨j, hj⟩ := this x
    obtain ⟨n, rfl⟩ := show j ∈ range e from he ▸ mem_univ _
    exact mem_iUnion.mpr ⟨n, hj⟩
  rintro (n | ⟨p, i⟩)
  · exact ⟨none, mem_range_self n⟩
  exact ⟨some i, mem_range_self p⟩

/-- The union of the fibres over principal ultrafilters is a proper
dense cozero set. -/
theorem nonclosed_cozero : ∃ U : Set Space, IsCozero U ∧ Dense U ∧ U ≠ univ := by
  let B (n : ℕ) := proj ⁻¹' {p : Ultrafilter ℕ | ({n} : Set ℕ) ∈ p}
  have hb (n) : IsClopen (B n) :=
    ⟨(ultrafilter_isClosed_basic _).preimage continuous_proj,
      (ultrafilter_isOpen_basic _).preimage continuous_proj⟩
  refine ⟨⋃₀ range B, isCozero_sUnion (countable_range _)
    (forall_mem_range.mpr fun n ↦ clopen_zero (hb n).compl), ?_, ?_⟩
  · refine Dense.mono (range_subset_iff.mpr fun n ↦ ?_) dense_dot
    exact mem_sUnion.mpr ⟨_, mem_range_self n, Ultrafilter.mem_pure.mpr rfl⟩
  intro he
  obtain ⟨x, hx⟩ := surjective_proj (hyperfilter ℕ)
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := mem_sUnion.mp (he.symm.subset (mem_univ x))
  exact (finite_singleton n).notMem_hyperfilter (hx ▸ (show ({n} : Set ℕ) ∈ proj x from hn))

theorem not_functionallyCountable : ¬ FunctionallyCountable Space :=
  fun h ↦ StoneCechNaturals.not_scatteredSpace (h.image continuous_proj surjective_proj).scattered

end TopologyByExample.RationalUltrafilterLevels
