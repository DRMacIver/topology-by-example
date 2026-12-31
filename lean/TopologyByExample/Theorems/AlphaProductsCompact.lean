/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudoRelative
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.SparseTwin009

/-!
# Sequential products via relative sequential compactness

In a regular countably compact sequential space we can work with
closed neighbourhoods. In a core-compact sequential space use
interpolation of open sets way below other open sets instead.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Alpha.CompactProducts

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every sequence in V has a subsequence converging in U. -/
def Extracts (V U : Set X) : Prop :=
  ∀ u : ℕ → X, (∀ n, u n ∈ V) →
    ∃ z ∈ U, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 z)

/-- Closed subsets of a sequentially compact space give the required limits. -/
theorem closed [SeqCompactSpace X] {V U : Set X} (hc : IsClosed V) (h : V ⊆ U) :
    Extracts V U := by
  intro u hu
  obtain ⟨z, φ, hφ, hz⟩ := SeqCompactSpace.tendsto_subseq u
  exact ⟨z, h (hc.mem_of_tendsto hz (Eventually.of_forall fun n ↦ hu (φ n))), φ, hφ, hz⟩

/-- For open sets the way-below relation also gives the required limits. -/
theorem below [SequentialSpace X] {V U : Set X} (hu : IsOpen U) (hb : WayBelowOpen V U) :
    Extracts V U := by
  have : RadialMore.Pseudo X := RadialMore.pseudo_seq
  exact fun _ hs ↦ RadialMore.Pseudo.subsequence_of_wayBelow hb hu (Eventually.of_forall hs)

variable [SequentialSpace X] [SequentialSpace Y]

private theorem sequential_of_relation (R : Set X → Set X → Prop)
    (sub : ∀ V U, R V U → V ⊆ U)
    (base : ∀ U, IsOpen U → ∀ x ∈ U, ∃ V ∈ 𝓝 x, R V U)
    (next : ∀ V U, IsOpen U → R V U →
      ∃ W, Extracts W U ∧ ∀ U', W ⊆ U' → R V U') :
    SequentialSpace (X × Y) := by
  refine ⟨fun A ha ↦ isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)⟩
  rintro ⟨x, y⟩ hxy
  let fibre (z : Y) := {w : X | (w, z) ∉ A}
  have ho (z) : IsOpen (fibre z) := by
    apply isClosed_compl_iff.mp
    exact IsSeqClosed.isClosed fun u w hu ht ↦ fun h ↦
      h (ha (fun n ↦ not_not.mp (hu n)) (ht.prodMk_nhds tendsto_const_nhds))
  obtain ⟨V, hv, hr⟩ := base _ (ho y) x hxy
  have hb : IsClosed {z | ¬R V (fibre z)} := by
    refine IsSeqClosed.isClosed fun u z hu ht h ↦ ?_
    obtain ⟨W, hw, hh⟩ := next V _ (ho z) h
    choose v hvw hvu using fun n ↦ not_subset.mp fun e ↦ hu n (hh _ e)
    obtain ⟨w, hws, φ, hφ, ht'⟩ := hw v hvw
    exact hws (ha (fun n ↦ not_not.mp (hvu (φ n))) (ht'.prodMk_nhds
      (ht.comp hφ.tendsto_atTop)))
  exact mem_of_superset (prod_mem_nhds hv (hb.isOpen_compl.mem_nhds
    (show y ∈ {z | ¬R V (fibre z)}ᶜ from not_not.mpr hr))) fun p hp ↦
      sub V _ (not_not.mp hp.2) hp.1

/-- A regular countably compact sequential factor preserves sequentiality. -/
theorem sequential [RegularSpace X] [CountablyCompactSpace X] :
    SequentialSpace (X × Y) := by
  refine sequential_of_relation (fun V U ↦ IsClosed V ∧ V ⊆ U) (fun _ _ h ↦ h.2)
    (fun _ hu _ hx ↦ exists_mem_nhds_isClosed_subset (hu.mem_nhds hx))
    fun V _ _ h ↦ ⟨V, closed h.1 h.2, fun _ hv ↦ ⟨h.1, hv⟩⟩

/-- A core-compact sequential factor preserves sequentiality. -/
theorem sequential_core [CoreCompactSpace X] : SequentialSpace (X × Y) := by
  refine sequential_of_relation WayBelowOpen (fun _ _ h ↦ h.1) ?_ ?_
  · intro U hu x hx
    obtain ⟨V, hv, hV, hb⟩ := CoreCompactSpace.exists_wayBelowOpen U hu x hx
    exact ⟨V, hv.mem_nhds hV, hb⟩
  intro V U hu h
  obtain ⟨W, -, hvw, hwu⟩ := CoreCompactSpace.interpolate hu h
  exact ⟨W, below hu hwu, fun _ h' ↦ WayBelowOpen.mono Subset.rfl hvw h'⟩

end TopologyByExample.Alpha.CompactProducts
