/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Foundations.Families
public import TopologyByExample.Forcing.Logic.Traces
public import TopologyByExample.Forcing.Logic.Menger
public import TopologyByExample.Forcing.Logic.Cartesian

/-!
# Internal topologies, subspaces and binary products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open TopologyByExample.Forcing
open MembershipModel

namespace TopologyByExample.Foundations

open MembershipModel.Topology

variable {M : MembershipModel.{u}} {X Y P τ σ T : M.Domain}

/-- A topological space whose carrier and collection of opens are sets in M. -/
structure Space (M : MembershipModel.{u}) where
  /-- The set of points in the model. -/
  carrier : M.Domain
  /-- The internal set of open subsets. -/
  opens : M.Domain
  /-- The topology laws for these sets. -/
  valid : IsTopology M carrier opens

namespace Space

/-- An open set is a member of the set of opens. -/
abbrev Open (S : Space M) := Elem S.opens

/-- View an open set as a subset of the carrier. -/
def part (S : Space M) (U : S.Open) : Part S.carrier :=
  ⟨U.val, S.valid.1 _ U.property⟩

/-- Openness of a given subset. -/
def IsOpen (S : Space M) (U : Part S.carrier) : Prop := U.val ∈ S.opens

/-- A cover with all its members internal and open. -/
def Covers (S : Space M) (a : Part S.opens) : Prop :=
  ∀ x : Elem S.carrier, ∃ U : S.Open, U ∈ a ∧ x ∈ S.part U

/-- Continuity of a given internal graph. -/
def Continuous [M.Has .separation] (S D : Space M) (f : Map S.carrier D.carrier) : Prop :=
  ∀ U : D.Open, S.IsOpen (f.preimage (D.part U))

variable [M.Has .extensionality] [M.Has .powerset] [M.Has .separation]

/-- The topology of traces on an internal subset. -/
def subspace (S : Space M) (U : Part S.carrier) : Space M :=
  ⟨U.val, traces S.opens U.val, (traces_spec _ _).isTopology S.valid U.sub⟩

theorem subspace_spec (S : Space M) (U : Part S.carrier) :
    Subspace M S.opens U.val (S.subspace U).opens := traces_spec _ _

end Space

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union]
  [M.Has .powerset] [M.Has .separation]

private theorem product_eq {R : M.Domain} (h : M.Product X Y R) : R = product X Y :=
  MembershipModel.ext fun z => (h z).trans mem_product.symm

private theorem rectangle_inter {U V A B z : M.Domain}
    (h : z ∈ product U V) (k : z ∈ product A B) :
    z ∈ product (M.meet U A) (M.meet V B) := by
  obtain ⟨x, hx, y, hy, he⟩ := mem_product.mp h
  rw [ordered_iff.mp he] at k ⊢
  exact pair_mem_product.mpr ⟨mem_meet.mpr ⟨hx, (pair_mem_product.mp k).1⟩,
    mem_meet.mpr ⟨hy, (pair_mem_product.mp k).2⟩⟩

private theorem product_mono {U V A B : M.Domain} (h : U ⊆ A) (k : V ⊆ B) :
    product U V ⊆ product A B := by
  intro z hz
  obtain ⟨x, hx, y, hy, he⟩ := mem_product.mp hz
  exact mem_product.mpr ⟨x, h x hx, y, k y hy, he⟩

/-- The rectangle condition defining Mp gives a topology on the specified product. -/
theorem product_topology (hX : IsTopology M X τ) (hY : IsTopology M Y σ)
    (hp : M.Product X Y P) (ht : ProductOpens M P τ σ T) : IsTopology M P T := by
  refine ⟨fun U hu => ((ht U).mp hu).1,
    (ht P).mpr ⟨subset_refl P, fun _ hz =>
      ⟨X, hX.2.1, Y, hY.2.1, P, hp, hz, subset_refl P⟩⟩, ?_, ?_⟩
  · intro U hu V hv
    obtain ⟨sub, a⟩ := (ht U).mp hu
    have b := ((ht V).mp hv).2
    refine ⟨M.meet U V, (ht _).mpr ⟨fun z hz => sub z (mem_meet.mp hz).1, ?_⟩, fun _ =>
      mem_meet⟩
    intro z hz
    obtain ⟨A, ha, B, hb, R, hr, hzr, r⟩ := a z (mem_meet.mp hz).1
    obtain ⟨C, hc, D, hd, S, hs, hzs, s⟩ := b z (mem_meet.mp hz).2
    rw [product_eq hr] at hzr r
    rw [product_eq hs] at hzs s
    refine ⟨_, hX.inter ha hc, _, hY.inter hb hd, _, fun _ => mem_product,
      rectangle_inter hzr hzs, fun t h => mem_meet.mpr ⟨r t ?_, s t ?_⟩⟩
    · exact product_mono (fun _ e => (mem_meet.mp e).1) (fun _ e => (mem_meet.mp e).1) t h
    · exact product_mono (fun _ e => (mem_meet.mp e).2) (fun _ e => (mem_meet.mp e).2) t h
  · intro D hd
    refine ⟨M.sUnion D, (ht _).mpr ⟨?_, ?_⟩, fun _ => mem_sUnion⟩
    · intro z hz
      obtain ⟨U, hu, e⟩ := mem_sUnion.mp hz
      exact ((ht U).mp (hd U hu)).1 z e
    · intro z hz
      obtain ⟨U, hu, e⟩ := mem_sUnion.mp hz
      obtain ⟨A, ha, B, hb, R, hr, hzr, r⟩ := ((ht U).mp (hd U hu)).2 z e
      exact ⟨A, ha, B, hb, R, hr, hzr, fun t k => mem_sUnion.mpr ⟨U, hu, r t k⟩⟩

omit [M.Has .extensionality] [M.Has .pairing] [M.Has .union] in
theorem product_opens (P τ σ : M.Domain) :
    ProductOpens M P τ σ (M.cut (M.power P) fun U => Rectangular M τ σ U) :=
  fun _ => mem_cut.trans (and_congr mem_power Iff.rfl)

/-- The product with the same underlying sets and topology as in Mp. -/
def Space.prod (S D : Space M) : Space M :=
  ⟨product S.carrier D.carrier, _, product_topology S.valid D.valid
    (fun _ => mem_product) (product_opens _ _ _)⟩

theorem Space.prod_spec (S D : Space M) :
    M.Product S.carrier D.carrier (S.prod D).carrier ∧
      ProductOpens M (S.prod D).carrier S.opens D.opens (S.prod D).opens :=
  ⟨fun _ => mem_product, product_opens _ _ _⟩

end TopologyByExample.Foundations
