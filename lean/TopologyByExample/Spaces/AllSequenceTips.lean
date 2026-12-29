/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import Mathlib.Topology.Spectral.Prespectral
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Compactness.LocallyFinite

/-!
# A tip for each injective sequence of reals

Isolate the real points and attach a distinct limit to each injective sequence.
The resulting space is first countable, locally countable, T₁ and σ-discrete,
with a compact open basis and dense isolated points. Each π-base must include
all isolated singletons. Only finitely many of these can occur together in
a locally finite family, so no σ-locally finite π-base exists.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.AllSequenceTips

/-- Isolated real points and tips indexed by injective sequences. -/
inductive Space
  | pt (x : ℝ)
  | tip (s : ℕ ↪ ℝ)

open Space

instance : Nontrivial Space := ⟨pt 0, pt 1, fun h ↦ zero_ne_one (pt.inj h)⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ s, tip s ∈ U → ∀ᶠ n in atTop, pt (s n) ∈ U
  isOpen_univ _ _ := Eventually.of_forall fun _ ↦ trivial
  isOpen_inter _ _ hu hv s hs := (hu s hs.1).and (hv s hs.2)
  isOpen_sUnion _ ho s hs := by
    obtain ⟨U, hu, h⟩ := mem_sUnion.mp hs
    exact (ho U hu s h).mono fun _ hn ↦ mem_sUnion.mpr ⟨U, hu, hn⟩

/-- Each real point is isolated. -/
theorem isOpen_pt (x : ℝ) : IsOpen ({pt x} : Set Space) := by
  intro s hs
  cases (show tip s = pt x from hs)

instance : T1Space Space where
  t1 p := by
    apply isOpen_compl_iff.mp
    intro s _
    cases p with
    | tip t => exact Eventually.of_forall fun n h ↦ by cases (show pt (s n) = tip t from h)
    | pt x =>
      by_cases h : x ∈ range s
      · obtain ⟨k, rfl⟩ := h
        filter_upwards [eventually_gt_atTop k] with n hn
        exact fun he ↦ hn.ne' (s.injective (pt.inj he))
      exact Eventually.of_forall fun n he ↦ h ⟨n, pt.inj he⟩

/-- The tip together with the indicated tail of its sequence. -/
def basic (s : ℕ ↪ ℝ) (k : ℕ) : Set Space :=
  insert (tip s) (range fun n ↦ pt (s (k + n)))

theorem isOpen_basic (s : ℕ ↪ ℝ) (k : ℕ) : IsOpen (basic s k) := by
  rintro t (h | ⟨n, h⟩)
  · obtain rfl := tip.inj h
    filter_upwards [eventually_ge_atTop k] with m hm
    obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le hm
    exact Or.inr ⟨n, rfl⟩
  cases h

/-- Neighbourhoods of a tip contain a tail together with that tip. -/
theorem tip_basis (s : ℕ ↪ ℝ) :
    (𝓝 (tip s)).HasBasis (fun _ : ℕ ↦ True) (basic s) := by
  refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
  · obtain ⟨V, hv, ho, hs⟩ := mem_nhds_iff.mp hu
    obtain ⟨k, hk⟩ := eventually_atTop.mp (ho s hs)
    refine ⟨k, trivial, insert_subset (hv hs) ?_⟩
    rintro _ ⟨n, rfl⟩
    exact hv (hk _ (Nat.le_add_right k n))
  rintro ⟨k, -, hk⟩
  exact mem_of_superset ((isOpen_basic s k).mem_nhds (mem_insert _ _)) hk

instance : FirstCountableTopology Space where
  nhds_generated_countable p := by
    cases p with
    | pt x =>
      rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (isOpen_pt x)]
      infer_instance
    | tip s => exact (tip_basis s).isCountablyGenerated

instance : LocallyCountableSpace Space where
  out p := by
    cases p with
    | pt x => exact ⟨_, (isOpen_pt x).mem_nhds rfl, countable_singleton _⟩
    | tip s =>
      exact ⟨_, (isOpen_basic s 0).mem_nhds (mem_insert _ _), (countable_range _).insert _⟩

/-- Every tail converges to its tip. -/
theorem tendsto_tip (s : ℕ ↪ ℝ) (k : ℕ) :
    Tendsto (fun n ↦ pt (s (k + n))) atTop (𝓝 (tip s)) := by
  apply tendsto_def.mpr
  intro U hu
  obtain ⟨V, hv, ho, hs⟩ := mem_nhds_iff.mp hu
  obtain ⟨m, hm⟩ := eventually_atTop.mp (ho s hs)
  exact eventually_atTop.mpr ⟨m, fun n hn ↦ hv (hm _ (hn.trans (Nat.le_add_left n k)))⟩

/-- A convergent sequence and its limit form a compact set. -/
theorem isCompact_basic (s : ℕ ↪ ℝ) (k : ℕ) : IsCompact (basic s k) :=
  (tendsto_tip s k).isCompact_insert_range

instance : PrespectralSpace Space where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
    rintro (x | s) U hp ho
    · exact ⟨_, ⟨isOpen_pt x, isCompact_singleton⟩, rfl, singleton_subset_iff.mpr hp⟩
    obtain ⟨k, -, hk⟩ := (tip_basis s).mem_iff.mp (ho.mem_nhds hp)
    exact ⟨_, ⟨isOpen_basic s k, isCompact_basic s k⟩, mem_insert _ _, hk⟩

/-- Every nonempty open set contains an isolated real point. -/
theorem denseIsolatedPoints : DenseIsolatedPoints Space := by
  apply DenseIsolatedPoints.iff.mpr
  rintro U hu ⟨x | s, h⟩
  · exact ⟨_, h, isOpen_pt x⟩
  obtain ⟨n, hn⟩ := (hu s h).exists
  exact ⟨_, hn, isOpen_pt _⟩

/-- Real points and tips are two discrete subspaces covering the space. -/
theorem sigmaDiscrete : SigmaDiscreteSpace Space := by
  let D : ℕ → Set Space
    | 0 => range pt
    | _ + 1 => range tip
  refine ⟨D, eq_univ_of_forall ?_, ?_⟩
  · rintro (x | s)
    · exact mem_iUnion.mpr ⟨0, mem_range_self x⟩
    exact mem_iUnion.mpr ⟨1, mem_range_self s⟩
  rintro (_ | n)
  · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨x, rfl⟩
    exact ⟨_, isOpen_pt x, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self x))⟩
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨s, rfl⟩
  refine ⟨_, isOpen_basic s 0, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨mem_insert _ _, mem_range_self _⟩)⟩
  rintro _ ⟨hx, t, rfl⟩
  rcases hx with he | ⟨k, he⟩
  · exact he
  cases he

/-- A locally finite family can contain only finitely many real singletons. -/
theorem finite_singletons {B : Set (Set Space)} (hl : LocallyFinite fun b : B ↦ b.val) :
    {x : ℝ | {pt x} ∈ B}.Finite := by
  by_contra hi
  let e := Set.Infinite.natEmbedding _ hi
  let s : ℕ ↪ ℝ := ⟨fun n ↦ (e n).val, Subtype.val_injective.comp e.injective⟩
  let b (n : ℕ) : B := ⟨{pt (s n)}, (e n).property⟩
  have hb : Function.Injective b := fun _ _ he ↦
    s.injective (pt.inj (singleton_injective (congrArg Subtype.val he)))
  have hf := (hl.comp_injective hb).finite_nonempty_inter_compact (isCompact_basic s 0)
  refine infinite_univ (α := ℕ) (hf.subset fun n _ ↦ ?_)
  exact ⟨pt (s n), rfl, Or.inr ⟨n, congrArg (fun m ↦ pt (s m)) (Nat.zero_add n)⟩⟩

/-- A π-base contains uncountably many isolated singletons. -/
theorem not_sigmaLocallyFinitePiBase : ¬ SigmaLocallyFinitePiBase Space := by
  rintro ⟨B, hb, hl⟩
  refine not_countable_univ (α := ℝ)
    ((countable_iUnion fun n ↦ (finite_singletons (hl n)).countable).mono ?_)
  intro x _
  obtain ⟨U, hu, hs⟩ := hb.2 _ (isOpen_pt x) (singleton_nonempty _)
  obtain rfl := (hb.1 _ hu).2.subset_singleton_iff.mp hs
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  exact mem_iUnion.mpr ⟨n, hn⟩

end TopologyByExample.AllSequenceTips
