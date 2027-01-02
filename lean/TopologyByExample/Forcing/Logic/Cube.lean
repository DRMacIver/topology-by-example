/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Tails

/-!
# Cantor cubes in arbitrary membership models

The points are subsets of I. The neighbourhoods specify finitely
many coordinates, where both the finite sets and the natural numbers
are computed by the structure. The same definition supplies a sentence
in the membership language and a space for direct use in proofs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology.Cube

variable (M : MembershipModel.{u})

/-- Agreement of two sets of coordinates on F. -/
def Agrees (F x y : M.Domain) : Prop := ∀ i ∈ F, i ∈ x ↔ i ∈ y

derive_membership Agrees

/-- The neighbourhood condition for the product topology on X = P(I). -/
def Local (w I X U : M.Domain) : Prop :=
  ∀ x ∈ U, ∃ F, FinitePart M w I F ∧ ∀ y ∈ X, Agrees M F y x → y ∈ U

derive_membership Local

/-- Both carrier and topology are specified by this formula. -/
def Presents (w I X τ : M.Domain) : Prop :=
  Power M I X ∧ ∀ U, U ∈ τ ↔ U ⊆ X ∧ Local M w I X U

derive_membership Presents

variable {M} {w I X τ U F G x y z : M.Domain}

theorem Agrees.refl (F x : M.Domain) : Agrees M F x x := fun _ _ => Iff.rfl

theorem Agrees.symm (h : Agrees M F x y) : Agrees M F y x :=
  fun i hi => (h i hi).symm

theorem Agrees.trans (h : Agrees M F x y) (k : Agrees M F y z) : Agrees M F x z :=
  fun i hi => (h i hi).trans (k i hi)

theorem Agrees.restrict (h : Agrees M F x y) (k : G ⊆ F) : Agrees M G x y :=
  fun i hi => h i (k _ hi)

variable [M.Has .powerset] [M.Has .separation]

/-- The cylinder specified by x on F. -/
def cylinder (I F x : M.Domain) : M.Domain :=
  M.cut (M.power I) fun y => Agrees M F y x

theorem mem_cylinder : y ∈ cylinder I F x ↔ y ∈ M.power I ∧ Agrees M F y x := mem_cut

theorem self_mem_cylinder (F : M.Domain) (hx : x ∈ M.power I) : x ∈ cylinder I F x :=
  mem_cylinder.mpr ⟨hx, Agrees.refl _ _⟩

/-- The family of open subsets of the binary cube on I. -/
def opens (w I : M.Domain) : M.Domain :=
  M.cut (M.power (M.power I)) (Local M w I (M.power I))

theorem mem_opens : U ∈ opens w I ↔ U ⊆ M.power I ∧ Local M w I (M.power I) U :=
  mem_cut.trans (and_congr mem_power Iff.rfl)

theorem presents (w I : M.Domain) : Presents M w I (M.power I) (opens w I) :=
  ⟨power_spec _, fun _ => mem_opens⟩

theorem cylinder_open (hF : FinitePart M w I F) (x : M.Domain) :
    cylinder I F x ∈ opens w I :=
  mem_opens.mpr ⟨fun _ hy => (mem_cylinder.mp hy).1, fun _ hy =>
    ⟨F, hF, fun _ hz he => mem_cylinder.mpr ⟨hz, he.trans (mem_cylinder.mp hy).2⟩⟩⟩

variable [M.Has .extensionality]

theorem Presents.unique (h : Presents M w I X τ) : X = M.power I ∧ τ = opens w I := by
  obtain ⟨hx, ht⟩ := h
  have e := hx.eq_power
  subst X
  exact ⟨rfl, ext fun U => (ht U).trans mem_opens.symm⟩

variable [M.Has .pairing] [M.Has .union]

theorem isTopology (hw : M.Naturals w) (I : M.Domain) :
    IsTopology M (M.power I) (opens w I) := by
  refine ⟨fun _ h => (mem_opens.mp h).1, ?_, ?_, ?_⟩
  · obtain ⟨e, _, he⟩ := hw.zero
    exact mem_opens.mpr ⟨subset_refl _, fun _ _ =>
      ⟨e, ⟨he.subset _, Finite.zero hw he⟩, fun _ hy _ => hy⟩⟩
  · intro U hu V hv
    obtain ⟨su, lu⟩ := mem_opens.mp hu
    obtain ⟨_, lv⟩ := mem_opens.mp hv
    refine ⟨M.cut U (fun x => x ∈ V), mem_opens.mpr ⟨fun x hx => su _ (mem_cut.mp hx).1,
      ?_⟩, fun _ => mem_cut⟩
    intro x hx
    obtain ⟨F, ⟨sF, fF⟩, eF⟩ := lu _ (mem_cut.mp hx).1
    obtain ⟨G, ⟨sG, fG⟩, eG⟩ := lv _ (mem_cut.mp hx).2
    refine ⟨M.join F G, ⟨fun i hi => (mem_join.mp hi).elim (sF i) (sG i), fF.join fG hw⟩, ?_⟩
    intro y hy e
    exact mem_cut.mpr ⟨eF _ hy (e.restrict fun _ hi => mem_join.mpr (.inl hi)),
      eG _ hy (e.restrict fun _ hi => mem_join.mpr (.inr hi))⟩
  · intro 𝒰 hu
    refine ⟨M.sUnion 𝒰, mem_opens.mpr ⟨?_, ?_⟩, fun _ => mem_sUnion⟩
    · intro x hx
      obtain ⟨U, hU, hx⟩ := mem_sUnion.mp hx
      exact (mem_opens.mp (hu _ hU)).1 _ hx
    · intro x hx
      obtain ⟨U, hU, hx⟩ := mem_sUnion.mp hx
      obtain ⟨F, hF, eF⟩ := (mem_opens.mp (hu _ hU)).2 _ hx
      exact ⟨F, hF, fun y hy e => mem_sUnion.mpr ⟨U, hU, eF y hy e⟩⟩

theorem hausdorff (hw : M.Naturals w) (I : M.Domain) :
    Hausdorff M (M.power I) (opens w I) := by
  intro x hx y hy hne
  have hd : ∃ i ∈ I, ¬ (i ∈ x ↔ i ∈ y) := by
    apply Classical.byContradiction
    intro hf
    refine hne (ext fun i => ?_)
    by_cases hi : i ∈ I
    · exact Classical.byContradiction (fun h => hf ⟨i, hi, h⟩)
    · exact ⟨fun h => (hi (mem_power.mp hx _ h)).elim,
        fun h => (hi (mem_power.mp hy _ h)).elim⟩
  obtain ⟨i, hi, d⟩ := hd
  have hs : FinitePart M w I (M.single i) :=
    ⟨fun t ht => ((mem_single i t).mp ht).symm ▸ hi, Finite.single hw _⟩
  refine ⟨_, cylinder_open hs x, self_mem_cylinder _ hx, _, cylinder_open hs y,
    self_mem_cylinder _ hy, ?_⟩
  intro z hz hz'
  exact d (((mem_cylinder.mp hz).2.symm.trans (mem_cylinder.mp hz').2)
    i ((mem_single _ _).mpr rfl))

end Topology.Cube

end TopologyByExample.Forcing.MembershipModel
