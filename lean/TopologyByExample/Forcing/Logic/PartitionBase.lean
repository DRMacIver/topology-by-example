/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Neighborhoods
public import TopologyByExample.Forcing.Logic.Cartesian
public import TopologyByExample.Forcing.Logic.Images

/-!
# A countable sequence of refining partitions

The sequence is one ternary relation inside the model. Its sections
are equivalence relations on X, with open classes forming a local
base. No selection of neighbourhoods by points is assumed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

variable (M : MembershipModel.{u})

/-- The class of x in partition i. -/
def Cell (X R i x U : M.Domain) : Prop :=
  ∀ y, y ∈ U ↔ y ∈ X ∧ M.Triple R i x y

derive_membership Cell

/-- A relation coding a nested sequence of partitions into open sets. -/
def PartitionBase (w X τ R : M.Domain) : Prop :=
  (∀ i ∈ w, ∀ x ∈ X, M.Triple R i x x) ∧
  (∀ i ∈ w, ∀ x ∈ X, ∀ y ∈ X, ∀ z ∈ X,
    M.Triple R i x y → M.Triple R i x z → M.Triple R i y z) ∧
  (∀ i ∈ w, ∀ j ∈ w, i ∈ j → ∀ x ∈ X, ∀ y ∈ X, M.Triple R j x y → M.Triple R i x y) ∧
  (∀ i ∈ w, ∀ x ∈ X, ∃ U ∈ τ, Cell M X R i x U) ∧
  ∀ U ∈ τ, ∀ x ∈ U, ∃ i ∈ w, ∀ y ∈ X, M.Triple R i x y → y ∈ U

derive_membership PartitionBase

variable {M} {w X τ R i j x y z : M.Domain}

namespace PartitionBase

theorem refl (h : PartitionBase M w X τ R) (hi : i ∈ w) (hx : x ∈ X) :
    M.Triple R i x x := h.1 i hi x hx

theorem symm (h : PartitionBase M w X τ R) (hi : i ∈ w) (hx : x ∈ X) (hy : y ∈ X)
    (e : M.Triple R i x y) : M.Triple R i y x :=
  h.2.1 i hi x hx y hy x hx e (h.refl hi hx)

theorem trans (h : PartitionBase M w X τ R) (hi : i ∈ w)
    (hx : x ∈ X) (hy : y ∈ X) (hz : z ∈ X) (e : M.Triple R i x y)
    (f : M.Triple R i y z) : M.Triple R i x z :=
  h.2.1 i hi y hy x hx z hz (h.symm hi hx hy e) f

theorem restrict (h : PartitionBase M w X τ R) (hi : i ∈ w) (hj : j ∈ w) (hij : i ∈ j)
    (hx : x ∈ X) (hy : y ∈ X) : M.Triple R j x y → M.Triple R i x y :=
  h.2.2.1 i hi j hj hij x hx y hy

theorem cell (h : PartitionBase M w X τ R) (hi : i ∈ w) (hx : x ∈ X) :
    ∃ U ∈ τ, Cell M X R i x U := h.2.2.2.1 i hi x hx

theorem localize (h : PartitionBase M w X τ R) {U : M.Domain} (hu : U ∈ τ) (hx : x ∈ U) :
    ∃ i ∈ w, ∀ y ∈ X, M.Triple R i x y → y ∈ U := h.2.2.2.2 U hu x hx

theorem adherent (h : PartitionBase M w X τ R) {S : M.Domain} (hs : S ⊆ X) (hx : x ∈ X) :
    Adherent M τ S x ↔ ∀ i ∈ w, ∃ y ∈ S, M.Triple R i x y := by
  constructor
  · intro ha i hi
    obtain ⟨U, hu, e⟩ := h.cell hi hx
    obtain ⟨y, hy, hyu⟩ := ha U hu ((e x).mpr ⟨hx, h.refl hi hx⟩)
    exact ⟨y, hy, ((e y).mp hyu).2⟩
  · intro a U hu hxu
    obtain ⟨i, hi, e⟩ := h.localize hu hxu
    obtain ⟨y, hy, t⟩ := a _ hi
    exact ⟨y, hy, e _ (hs _ hy) t⟩

theorem open_of_local [M.Has .separation] [M.Has .extensionality]
    (h : PartitionBase M w X τ R) (ht : IsTopology M X τ) {U : M.Domain}
    (hs : U ⊆ X) (k : ∀ x ∈ U, ∃ i ∈ w, ∀ y ∈ X, M.Triple R i x y → y ∈ U) :
    U ∈ τ := by
  apply ht.open_of_local
  intro x hx
  obtain ⟨i, hi, he⟩ := k _ hx
  obtain ⟨V, hv, e⟩ := h.cell hi (hs _ hx)
  refine ⟨V, hv, (e x).mpr ⟨hs _ hx, h.refl hi (hs _ hx)⟩, fun y hy => ?_⟩
  exact he _ ((e y).mp hy).1 ((e y).mp hy).2

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem firstCountable (h : PartitionBase M w X τ R) (hw : M.Naturals w) :
    FirstCountable M w X τ := by
  intro x hx
  obtain ⟨D, hd, hb, e⟩ := hw.indexed τ (fun i => Cell M X R i x)
    (fun _ hi => h.cell hi hx) (fun _ _ _ _ hu hv => ext fun y => (hu y).trans (hv y).symm)
  refine ⟨D, hd, hb, ?_, ?_⟩
  · intro U hu
    obtain ⟨i, hi, hU⟩ := (e U).mp hu
    exact (hU x).mpr ⟨hx, h.refl hi hx⟩
  · intro U hu hxu
    obtain ⟨i, hi, k⟩ := h.localize hu hxu
    obtain ⟨V, _, hv⟩ := h.cell hi hx
    exact ⟨V, (e V).mpr ⟨i, hi, hv⟩, fun y hy => k _ ((hv y).mp hy).1 ((hv y).mp hy).2⟩

end PartitionBase

end Topology

end TopologyByExample.Forcing.MembershipModel
