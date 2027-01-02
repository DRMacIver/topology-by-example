/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.PartitionBase

/-!
# Separation by refining partitions

Two sets separated from each other's closures have disjoint open
neighbourhoods. A closed set is the intersection of the successive
unions of classes which meet it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

namespace PartitionBase

variable (M : MembershipModel.{u})

/-- The i-th cell of x meets S. -/
def Meets (R i x S : M.Domain) : Prop := ∃ y ∈ S, M.Triple R i x y

derive_membership Meets

variable {M} {w X τ R i j x y S T : M.Domain}

theorem meets_iff (h : PartitionBase M w X τ R) (hi : i ∈ w) (hx : x ∈ X) (hy : y ∈ X)
    (hs : S ⊆ X) (e : M.Triple R i x y) : Meets M R i x S ↔ Meets M R i y S := by
  constructor
  · rintro ⟨z, hz, f⟩
    exact ⟨z, hz, h.2.1 i hi x hx y hy z (hs z hz) e f⟩
  · rintro ⟨z, hz, f⟩
    exact ⟨z, hz, h.trans hi hx hy (hs z hz) e f⟩

theorem meets_restrict (h : PartitionBase M w X τ R) (hi : i ∈ w) (hj : j ∈ w)
    (hij : i ∈ j) (hx : x ∈ X) (hs : S ⊆ X) (m : Meets M R j x S) :
    Meets M R i x S := by
  obtain ⟨y, hy, e⟩ := m
  exact ⟨y, hy, h.restrict hi hj hij hx (hs y hy) e⟩

variable [M.Has .separation]

/-- Points which reach S before T as the cells around them grow. -/
def near (w X R S T : M.Domain) : M.Domain :=
  M.cut X fun x => ∃ i ∈ w, Meets M R i x S ∧ ¬Meets M R i x T

theorem mem_near : x ∈ near w X R S T ↔ x ∈ X ∧ ∃ i ∈ w, Meets M R i x S ∧ ¬Meets M R i x T :=
  mem_cut

theorem subset_near (h : PartitionBase M w X τ R) (hs : S ⊆ X) (ht : T ⊆ X)
    (ha : ∀ x ∈ S, ¬Adherent M τ T x) : S ⊆ near w X R S T := by
  intro x hx
  have hx' := hs _ hx
  refine mem_near.mpr ⟨hx', ?_⟩
  apply Classical.byContradiction
  intro hn
  apply ha x hx
  apply (h.adherent ht hx').mpr
  exact fun i hi => Classical.byContradiction fun he =>
    hn ⟨i, hi, ⟨x, hx, h.refl hi hx'⟩, he⟩

variable [M.Has .extensionality]

theorem disjoint_near (h : PartitionBase M w X τ R) (hw : M.Naturals w)
    (hs : S ⊆ X) (ht : T ⊆ X) (a : x ∈ near w X R S T) (b : x ∈ near w X R T S) :
    False := by
  obtain ⟨hx, i, hi, si, ti⟩ := mem_near.mp a
  obtain ⟨_, j, hj, tj, sj⟩ := mem_near.mp b
  rcases hw.compare hi hj with e | rfl | e
  · exact ti (h.meets_restrict hi hj e hx ht tj)
  · exact ti tj
  · exact sj (h.meets_restrict hj hi e hx hs si)

theorem near_open (h : PartitionBase M w X τ R) (hτ : IsTopology M X τ) (hs : S ⊆ X)
    (ht : T ⊆ X) : near w X R S T ∈ τ := by
  apply h.open_of_local hτ fun _ hx => (mem_near.mp hx).1
  intro x hx
  obtain ⟨hx', i, hi, si, ti⟩ := mem_near.mp hx
  exact ⟨i, hi, fun _ hy e => mem_near.mpr ⟨hy, i, hi, (h.meets_iff hi hx' hy hs e).mp si,
    fun k => ti ((h.meets_iff hi hx' hy ht e).mpr k)⟩⟩

theorem completelyNormal (h : PartitionBase M w X τ R) (hw : M.Naturals w)
    (hτ : IsTopology M X τ) : CompletelyNormal M X τ :=
  fun _ hs _ ht a b =>
    ⟨_, h.near_open hτ hs ht, _, h.near_open hτ ht hs, h.subset_near hs ht b,
      h.subset_near ht hs a, fun _ => h.disjoint_near hw hs ht⟩

variable [M.Has .pairing] [M.Has .union] [M.Has .powerset]

theorem perfectlyNormal (h : PartitionBase M w X τ R) (hw : M.Naturals w)
    (hτ : IsTopology M X τ) : PerfectlyNormal M w X τ := by
  refine ⟨(h.completelyNormal hw hτ).normal, ?_⟩
  intro A ha hc
  let F := fun i (U : M.Domain) => ∀ x, x ∈ U ↔ x ∈ X ∧ Meets M R i x A
  have total : ∀ i ∈ w, ∃ U ∈ τ, F i U := by
    intro i hi
    let U := M.cut X fun x => Meets M R i x A
    have e : F i U := fun _ => mem_cut
    refine ⟨U, ?_, e⟩
    apply h.open_of_local hτ fun _ hx => ((e _).mp hx).1
    intro x hx
    obtain ⟨hx', a⟩ := (e x).mp hx
    exact ⟨i, hi, fun y hy ey => (e y).mpr ⟨hy, (h.meets_iff hi hx' hy ha ey).mp a⟩⟩
  obtain ⟨D, hd, hb, e⟩ := hw.indexed τ F total
    (fun _ _ _ _ hu hv => ext fun x => (hu x).trans (hv x).symm)
  refine ⟨D, hd, hb, fun x hx => ⟨?_, ?_⟩⟩
  · intro a U hu
    obtain ⟨i, hi, hU⟩ := (e U).mp hu
    exact (hU x).mpr ⟨hx, x, a, h.refl hi hx⟩
  · intro b
    apply hc.mem hx
    apply (h.adherent ha hx).mpr
    intro i hi
    obtain ⟨U, _, hU⟩ := total _ hi
    exact ((hU x).mp (b _ ((e U).mpr ⟨i, hi, hU⟩))).2

end PartitionBase

end Topology

end TopologyByExample.Forcing.MembershipModel
