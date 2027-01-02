/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Bounds
public import TopologyByExample.OpenProblems.Resolved.TightModel.ConeTrace
public import TopologyByExample.OpenProblems.Resolved.TightModel.IdealSyntax
public import TopologyByExample.OpenProblems.Resolved.TightModel.Interpolate
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Merging

/-!
# Ground codes for names of ideals

Use a relation on the fixed tree and the ground countable subsets of
ω₁. The tree adds no countable sets of ordinals. Acceptance at a node
is defined by density of membership labels above that node.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel CohenSymmetry StationaryIdeal

namespace IdealRead

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B L U X Y S J R T D f g t s r i j k b a p Ω δ α β γ : ZFSet.{u}}

open TreeTrace CoherentTree SouslinPair

/-- Ground countable subsets of the first uncountable ordinal. -/
abbrev pool (V : Set ZFSet.{u}) [TransitiveModel V] := cntSubsetsIn V (aleph1In V)

/-- A set of codes for every possible ideal member. -/
theorem pool_mem : pool V ∈ V := cntSubsetsIn_mem aleph1In_mem

/-- The codes can be indexed by the countable ordinals under CH. -/
theorem index (h : CHIn V) : HasInjectionIn V (pool V) (aleph1In V) :=
  smallIn_countable_subsets (hasInjectionIn_refl aleph1In_mem) aleph1In_mem h

/-- A pair of names for the domain and the ideal. The ordinal labels
are closed under passing to a stronger condition. -/
structure Data (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The reading tree. -/
  T : ZFSet.{u}
  /-- Labels of ordinals in the domain. -/
  X : ZFSet.{u}
  /-- Labels of countable sets in the ideal. -/
  Y : ZFSet.{u}
  /-- The tree is internal. -/
  tree : T ∈ V
  /-- The ordinal labels are internal. -/
  points : X ∈ V
  /-- The countable set labels are internal. -/
  sets : Y ∈ V
  /-- The tree is Souslin. -/
  souslin : IsBinarySouslinTreeIn V T
  /-- The tree is closed under merging. -/
  merging : Merging T
  /-- The ordinal labels have the stated type. -/
  sub : X ⊆ ZFSet.prod T (aleph1In V)
  /-- Persistence of positive information about ordinals. -/
  mono : ∀ s ∈ T, ∀ t ∈ T, s ⊆ t → ∀ i, ZFSet.pair s i ∈ X → ZFSet.pair t i ∈ X

namespace Data

variable (D : Data V)

/-- Forcing with the reading tree. -/
abbrev treePoset := souslinTreePoset D.T D.tree D.souslin

/-- The domain on a branch. -/
def domain (G : Set ZFSet.{u}) := traceOf (aleph1In V) D.X G

/-- The ideal on a branch. -/
def ideal (G : Set ZFSet.{u}) := traceOf (pool V) D.Y G

/-- Every extension admits a label for A. -/
def Accept (t A : ZFSet.{u}) : Prop :=
  ∀ r ∈ D.T, t ⊆ r → ∃ w ∈ D.T, r ⊆ w ∧
    ∃ s ∈ D.T, s ⊆ w ∧ ZFSet.pair s A ∈ D.Y

/-- Acceptance is first order. -/
theorem accept_def : Definable2 V D.Accept := by
  have ht := D.tree
  have hy := D.sets
  unfold Accept
  zfdef

/-- Acceptance is persistent. -/
theorem accept_mono (hs : s ⊆ t) (h : D.Accept s A) : D.Accept t A :=
  fun r hr htr ↦ h r hr fun _ hx ↦ htr (hs hx)

/-- A labelled set is accepted. -/
theorem accept_label (hs : s ∈ D.T) (h : ZFSet.pair s A ∈ D.Y) : D.Accept s A :=
  fun r hr hsr ↦ ⟨r, hr, fun _ hx ↦ hx, s, hs, hsr, h⟩

variable {M : CTM.{u}} (E : Data M.carrier) {G : Set ZFSet.{u}} (hg : IsGeneric E.treePoset G)

include hg in
/-- The domain is a set in the tree extension. -/
theorem domain_mem : E.domain G ∈ (M.extend _ hg).carrier :=
  trace_mem hg (subset_genericExtension _ hg.one_mem aleph1In_mem)
    (subset_genericExtension _ hg.one_mem E.points)
    (genericSet_mem_genericExtension _ hg.toIsFilter)

include hg in
/-- The ideal is a set in the tree extension. -/
theorem ideal_mem : E.ideal G ∈ (M.extend _ hg).carrier :=
  trace_mem hg (subset_genericExtension _ hg.one_mem pool_mem)
    (subset_genericExtension _ hg.one_mem E.sets)
    (genericSet_mem_genericExtension _ hg.toIsFilter)

/-- The domain is stationary and the ideal contains an infinite
subset of every stationary part of the domain. -/
def Valid : Prop :=
  ∀ G, ∀ hg : IsGeneric E.treePoset G,
    IsStationaryIn (M.extend _ hg).carrier (E.domain G) ∧
    IdealAt (M.extend _ hg).carrier ZFSet.omega (E.domain G) (E.ideal G) ∧
    ∀ S ∈ (M.extend _ hg).carrier, S ⊆ E.domain G →
      IsStationaryIn (M.extend _ hg).carrier S →
        ∃ A ∈ E.ideal G, A ⊆ S ∧ Set.Infinite {i | i ∈ A}

/-- Acceptance means membership on every generic branch through the node. -/
theorem accepts_iff (ht : t ∈ E.T) (ha : A ∈ pool M.carrier) :
    E.Accept t A ↔ ∀ G, IsGeneric E.treePoset G → t ∈ G → A ∈ E.ideal G := by
  have := M.model
  have hle := @souslinTreePoset_le_iff _ _ E.T E.tree E.souslin
  constructor
  · intro h G hg ht'
    have htV := E.tree
    have hy := E.sets
    have haV := trans pool_mem ha
    obtain ⟨w, hw, ⟨s, hs, hsw, hsa⟩, -⟩ := hg.meets_definable_denseBelow ht'
      (Q := fun w ↦ ∃ s ∈ E.T, s ⊆ w ∧ ZFSet.pair s A ∈ E.Y) (by zfdef) (by
        intro r hr hrt
        obtain ⟨w, hw, hrw, h⟩ := h r hr (hle.mp hrt).2.2
        exact ⟨_, hw, hle.mpr ⟨hw, hr, hrw⟩, h⟩)
    exact mem_trace.mpr ⟨ha, s, hg.upward hw hs (hle.mpr ⟨hg.subset hw, hs, hsw⟩), hsa⟩
  intro h r hr htr
  obtain ⟨G, hg, hrg⟩ := exists_generic M E.treePoset hr
  obtain ⟨-, s, hsg, hsa⟩ := mem_trace.mp (h G hg (hg.upward hrg ht (hle.mpr ⟨hr, ht, htr⟩)))
  obtain ⟨w, hw, hwr, hws⟩ := hg.directed hrg hsg
  exact ⟨w, hg.subset hw, (hle.mp hwr).2.2, s, hg.subset hsg, (hle.mp hws).2.2, hsa⟩

end Data

end IdealRead

end TopologyByExample.Forcing.TreePromises
