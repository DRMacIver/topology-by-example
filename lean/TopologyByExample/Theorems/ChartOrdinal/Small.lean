/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartOrdinal.Lindelof
public import TopologyByExample.Theorems.SmallDiagonalLimits

/-!
# Small diagonal obstructions from ordinal sequences

A small diagonal is incompatible with the presence of a transfinite
sequence converging from the left on a stationary set of cuts.
In a W-group subspace where uncountable closed sets meet, this
forces countability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartOrdinal

open GoodManifold OrdinalCombinatorics Order

variable {X : Type*} [TopologicalSpace X] {a : Index → X}

/-- A small diagonal allows a diagonal neighbourhood missing cofinally many
of the successive pairs of any injective ordinal sequence. -/
theorem diagonal_escape (ha : Injective a) (hd : SmallDiagonal X) :
    ∃ R : X → X → Prop, DiagonalNeighbourhood R ∧
      ∀ b : Index, ∃ z > b, ¬ R (a z) (a (next z)) := by
  let f (z : Index) := (a z,a (next z))
  have hi : Injective f := fun _ _ he ↦ ha (congrArg Prod.fst he)
  have hu : ¬ (range f).Countable := by
    intro h
    exact uncountable_of_isStationary IsStationary.univ
      ((h.preimage hi).mono fun z _ ↦ (show f z ∈ range f from mem_range_self z))
  obtain ⟨T,ht,hn,hT⟩ := hd (range f) hu (by
    rintro _ ⟨z,rfl⟩
    exact ha.ne (lt_next z).ne)
  refine ⟨fun x y ↦ (x,y) ∉ closure T, ?_, ?_⟩
  · intro x
    obtain ⟨U,V,ho,hv,hx,hx',hs⟩ := isOpen_prod_iff.mp isClosed_closure.isOpen_compl
      x x (fun h ↦ hT _ h rfl)
    exact ⟨U ∩ V, ho.inter hv,⟨hx,hx'⟩,fun y hy z hz ↦ hs
      (show (y,z) ∈ U ×ˢ V from ⟨hy.1,hz.2⟩)⟩
  intro b
  by_contra! h
  have hc : (Iio (next b)).Countable := countable_coe_iff.mp inferInstance
  refine hn ((hc.image f).mono fun p hp ↦ ?_)
  obtain ⟨z,rfl⟩ := ht hp
  exact ⟨z,(lt_next_iff z b).mpr (le_of_not_gt fun hz ↦
    (show f z ∉ closure T from h z hz) (subset_closure hp)),rfl⟩

/-- Stationary many left limits of an injective sequence prevent
a small diagonal. -/
theorem no_small_of_limits (ha : Injective a)
    (hs : IsStationary {c | ∃ p : X, ∀ U ∈ 𝓝 p, ∃ b < c, ∀ z ∈ Ioo b c, a z ∈ U}) :
    ¬ SmallDiagonal X := by
  intro hd
  obtain ⟨R,hr,he⟩ := diagonal_escape ha hd
  choose e he using he
  obtain ⟨C,hC,hc⟩ := closure_club (fun b ↦ next (e b))
  obtain ⟨c,⟨p,hp⟩,hcc⟩ := hs hC
  obtain ⟨U,ho,hu,hu'⟩ := hr p
  obtain ⟨b,hb,hz⟩ := hp U (ho.mem_nhds hu)
  have hlt := hc c hcc b hb
  exact (he b).2 (hu' _ (hz _ ⟨(he b).1,lt_trans (lt_next _) hlt⟩)
    _ (hz _ ⟨lt_trans (he b).1 (lt_next _),hlt⟩))

variable [T1Space X] (h : ClosedIntersection X)

include h

/-- A T₁ subspace of a W-group with a small diagonal in which any
two uncountable closed sets meet is countable. -/
theorem ClosedIntersection.countable [EmbedsInWGroup X] (hd : SmallDiagonal X) :
    Countable X := by
  by_contra hn
  have := EmbedsInWGroup.completelyRegular (X := X)
  have : Uncountable X := not_countable_iff.mp hn
  have : LocallyCountableSpace X := by
    refine ⟨fun x ↦ ?_⟩
    by_contra! he
    exact hn (hd.countable_of_cocountable (x := x)
      fun _ hx ho ↦ mem_cocountable.mp (h.point he (ho.mem_nhds hx)))
  obtain ⟨a,ha⟩ := enumeration (X := X)
  obtain ⟨C,hC,hc⟩ := h.club_limit ha
  refine no_small_of_limits ha ?_ hd
  refine (isStationary_inter_club (stationary_cluster h.extent ha) hC).mono ?_
  rintro c ⟨⟨p,hp⟩,hcc⟩
  exact ⟨p,hc c hcc p hp⟩

end TopologyByExample.ChartOrdinal
