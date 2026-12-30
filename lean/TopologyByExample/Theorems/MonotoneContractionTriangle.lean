/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionPairs
public import TopologyByExample.Theorems.MonotoneContractionPaths

/-!
# Three simultaneous moves on a pair of paths

If two paths have the same equalities on a dense sequence of times, one
can choose three times so that both paths move on every edge of the
triangle, inside prescribed operator neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

variable {X I : Type*} [TopologicalSpace X] [TopologicalSpace I]

/-- A nontrivial move inside an operator neighbourhood. -/
structure Edge (m : Operator X) (U : Set X) (a b : X) : Prop where
  /-- The positions differ. -/
  ne : a ≠ b
  /-- The neighbourhood is open. -/
  isOpen : IsOpen U
  /-- The starting position is in the neighbourhood. -/
  start : a ∈ U
  /-- The final position is in the neighbourhood. -/
  finish : b ∈ U
  /-- It is also in the operator neighbourhood of the starting position. -/
  hit : b ∈ m.act a U

/-- Three positions such that all forward moves have the edge property. -/
def Triangle (m : Operator X) (U : Set X) (a b c : X) : Prop :=
  Edge m U a b ∧ Edge m U a c ∧ Edge m U b c

variable [T2Space X] [ConnectedSpace I] [SeparableSpace I]

private theorem simultaneous {X I : Type*} {u v : I → X} {s t : I}
    (hne : (u s, v s) ≠ (u t, v t)) (he : u s = u t ↔ v s = v t) :
    u s ≠ u t ∧ v s ≠ v t :=
  ⟨fun h ↦ hne (Prod.ext h (he.mp h)), fun h ↦ hne (Prod.ext (he.mpr h) h)⟩

/-- Starting at distinct points and ending together, paths with matching
equality patterns make a triangle in each of the two open sets. -/
theorem simultaneous_triangles (m : Operator X) {u v : I → X}
    (hu : Continuous u) (hv : Continuous v) {a b : I} (ha : u a ≠ v a) (hb : u b = v b)
    {U V : Set X} (ho : IsOpen U) (hp : u a ∈ U) (ho' : IsOpen V) (hp' : v a ∈ V)
    {T : Set I} (hat : a ∈ T) (ht : ∀ n, denseSeq I n ∈ T)
    (he : ∀ s ∈ T, ∀ t ∈ T, u s = u t ↔ v s = v t) :
    ∃ s ∈ T, ∃ t ∈ T, Triangle m U (u a) (u s) (u t) ∧
      Triangle m V (v a) (v s) (v t) := by
  let γ (t) := (u t, v t)
  have hc : Continuous γ := hu.prodMk hv
  have hne : γ a ≠ γ b := fun h ↦
    ha ((congrArg Prod.fst h).trans (hb.trans (congrArg Prod.snd h).symm))
  let W (r) := (U ∩ m.act (u r) U) ×ˢ (V ∩ m.act (v r) V)
  have hw (r) (hru : u r ∈ U) (hrv : v r ∈ V) : IsOpen (W r) ∧ γ r ∈ W r := by
    obtain ⟨ho₁, h₁⟩ := m.tend _ _ ho hru
    obtain ⟨ho₂, h₂⟩ := m.tend _ _ ho' hrv
    exact ⟨(ho.inter ho₁).prod (ho'.inter ho₂), ⟨hru, h₁⟩, hrv, h₂⟩
  obtain ⟨hoa, hma⟩ := hw a hp hp'
  obtain ⟨n, hn, hna⟩ := moves_near hc hne hoa hma
  let s := denseSeq I n
  obtain ⟨hos, hms⟩ := hw s hn.1.1 hn.2.1
  obtain ⟨k, ⟨⟨hka, hks⟩, hka'⟩, hks'⟩ := moves_near hc hna
    ((hoa.inter hos).sdiff isClosed_singleton) ⟨⟨hn, hms⟩, hna⟩
  obtain ⟨h₁, h₁'⟩ := simultaneous hna.symm (he a hat s (ht n))
  obtain ⟨h₂, h₂'⟩ := simultaneous
    (show γ a ≠ γ (denseSeq I k) from Ne.symm hka') (he a hat _ (ht k))
  obtain ⟨h₃, h₃'⟩ := simultaneous hks'.symm (he s (ht n) _ (ht k))
  exact ⟨s, ht n, _, ht k,
    ⟨⟨h₁, ho, hp, hn.1.1, hn.1.2⟩, ⟨h₂, ho, hp, hka.1.1, hka.1.2⟩,
      h₃, ho, hn.1.1, hks.1.1, hks.1.2⟩,
    ⟨h₁', ho', hp', hn.2.1, hn.2.2⟩, ⟨h₂', ho', hp', hka.2.1, hka.2.2⟩,
    h₃', ho', hn.2.1, hks.2.1, hks.2.2⟩

end TopologyByExample.MonotoneContraction
