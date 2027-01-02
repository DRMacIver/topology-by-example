/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Principle
public import TopologyByExample.Forcing.Definability.CountableChoice
public import TopologyByExample.Forcing.FormulaMeta.Derive
public import TopologyByExample.Forcing.Internal.Language.ModFinite
import TopologyByExample.Forcing.Combinatorics.InfiniteSets

/-!
# Automorphisms modulo finite sets without a choice of representatives

A total relation on the reals preserving and reflecting the almost-inclusion
order has just one output *class* at each input. A function selecting one
representative at every input need not have been supplied. These two
presentations agree when the output sets admit simultaneous choices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

namespace ModFinite

/-- All sufficiently large natural numbers of the model satisfy the test. -/
def Eventually (P : ZFSet.{u} → Prop) : Prop :=
  ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → P n

theorem Eventually.combine {P Q R : ZFSet.{u} → Prop} (h : Eventually P) (k : Eventually Q)
    (f : ∀ n, P n → Q n → R n) : Eventually R := by
  obtain ⟨a, ha, h⟩ := h
  obtain ⟨b, hb, k⟩ := k
  obtain ⟨c, hc, ht⟩ := omega_max ha hb
  exact ⟨c, hc, fun n hn hcn ↦ f n (h _ hn (ht _ hn hcn).1) (k _ hn (ht _ hn hcn).2)⟩

/-- Almost inclusion of subsets of the natural numbers. -/
def Below (x y : ZFSet.{u}) : Prop := Eventually fun n ↦ n ∈ x → n ∈ y

/-- Equality modulo finite differences. -/
def Agree (x y : ZFSet.{u}) : Prop := Eventually fun n ↦ n ∈ x ↔ n ∈ y

variable {x y z s t : ZFSet.{u}}

theorem Below.refl (x : ZFSet.{u}) : Below x x :=
  ⟨_, ZFSet.omega_zero, fun _ _ _ ↦ id⟩

theorem Below.trans (h : Below x y) (k : Below y z) : Below x z :=
  Eventually.combine h k fun _ a b ↦ b ∘ a

theorem Below.antisymm (h : Below x y) (k : Below y x) : Agree x y :=
  Eventually.combine h k fun _ a b ↦ ⟨a, b⟩

theorem Agree.refl (x : ZFSet.{u}) : Agree x x :=
  ⟨_, ZFSet.omega_zero, fun _ _ _ ↦ Iff.rfl⟩

theorem Agree.symm (h : Agree x y) : Agree y x :=
  Eventually.combine h h fun _ a _ ↦ a.symm

theorem Agree.trans (h : Agree x y) (k : Agree y z) : Agree x z :=
  Eventually.combine h k fun _ a b ↦ a.trans b

theorem Agree.below (h : Agree x y) : Below x y :=
  Eventually.combine h h fun _ a _ ↦ a.mp

theorem Agree.congr (h : Agree x s) (k : Agree y t) : Below x y ↔ Below s t :=
  ⟨fun p ↦ h.symm.below.trans (p.trans k.below),
    fun p ↦ h.below.trans (p.trans k.symm.below)⟩

/-- All inputs have some output. Multiple representatives are allowed. -/
def Total (p F : ZFSet.{u}) : Prop :=
  F ⊆ ZFSet.prod p p ∧ ∀ x ∈ p, ∃ y ∈ p, ZFSet.pair x y ∈ F

variable {p F f : ZFSet.{u}}

theorem total_of_isFunc (h : ZFSet.IsFunc p p f) : Total p f := by
  refine ⟨h.1, fun x hx ↦ ?_⟩
  obtain ⟨y, hy, _⟩ := h.2 x hx
  exact ⟨y, (ZFSet.pair_mem_prod.mp (h.1 hy)).2, hy⟩

/-- Order preservation forces all possible outputs to be equivalent. -/
theorem unique (h : LiftsOrderAut ZFSet.omega p F) (hx : x ∈ p)
    (hy : y ∈ p) (hz : z ∈ p) (hxy : ZFSet.pair x y ∈ F) (hxz : ZFSet.pair x z ∈ F) :
    Agree y z :=
  Below.antisymm ((h.1 _ hx _ hx _ hy _ hz hxy hxz).mp (Below.refl x))
    ((h.1 _ hx _ hx _ hz _ hy hxz hxy).mp (Below.refl x))

/-- Any total subrelation gives the same automorphism, including surjectivity. -/
theorem restrict (h : LiftsOrderAut ZFSet.omega p F) (ht : Total p f) (hs : f ⊆ F) :
    LiftsOrderAut ZFSet.omega p f := by
  refine ⟨fun x hx y hy a ha b hb hxa hyb ↦ h.1 x hx y hy a ha b hb (hs hxa) (hs hyb), ?_⟩
  intro y hy
  obtain ⟨x, hx, a, ha, hxa, he⟩ := h.2 y hy
  obtain ⟨z, hz, hxz⟩ := ht.2 x hx
  exact ⟨x, hx, z, hz, hxz, (unique h hx hz ha (hs hxz) hxa).trans he⟩

/-- A map representing a total subrelation represents the entire relation. -/
theorem extend {g : ZFSet.{u}} (h : LiftsOrderAut ZFSet.omega p F)
    (ht : Total p f) (hs : f ⊆ F) (hg : GivenByMap ZFSet.omega p f g) :
    GivenByMap ZFSet.omega p F g := by
  intro x hx y hy hxy
  obtain ⟨z, hz, hxz⟩ := ht.2 x hx
  exact Eventually.combine (unique h hx hy hz hxy (hs hxz))
    (hg x hx z hz hxz) fun _ a b ↦ a.trans b

end ModFinite

/-- Every order automorphism of the quotient of the power set of ω by
finite sets is induced by preimages under some map in the model. -/
def Tr (M : Set ZFSet.{u}) [TransitiveZF M] : Prop :=
  ∀ F ∈ M, ModFinite.Total (powersetIn M ZFSet.omega) F →
    LiftsOrderAut ZFSet.omega (powersetIn M ZFSet.omega) F →
      ∃ g ∈ M, ZFSet.IsFunc ZFSet.omega ZFSet.omega g ∧
        GivenByMap ZFSet.omega (powersetIn M ZFSet.omega) F g

open Language in
theorem Tr.language {M : Set ZFSet.{u}} [TransitiveZF M] :
    MembershipModel.Topology.Tr (view M) ↔ Tr M := by
  refine exists_naturals.trans ?_
  simp only [power_iff, exists_eq_left]
  exact all fun _ ↦ imp_congr total (imp_congr liftsOrderAut
    (ex fun _ ↦ and_congr maps givenByMap))

interpret_membership Tr from MembershipModel.Topology.Tr using Tr.language

namespace Tr

open ModFinite

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- To disprove triviality, a single-valued lifting always suffices. -/
theorem of_lift (h : Tr M) : ¬ NontrivialAutomorphismIn M := by
  rintro ⟨f, hf, hu, hl, hn⟩
  obtain ⟨g, hg, hgf, he⟩ := h _ hf (total_of_isFunc hu) hl
  exact hn g hg hgf he

/-- The function presentation suffices when relations on the reals have selectors. -/
theorem iff_of_choiceOn
    (hc : ChoiceOn M (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega)) :
    Tr M ↔ ¬ NontrivialAutomorphismIn M := by
  refine ⟨of_lift, fun hn F hF ht hl ↦ ?_⟩
  obtain ⟨f, hf, hu, hs⟩ := hc _ hF ht.2
  have sub : f ⊆ F := by
    intro z hz
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hu.1 hz)
    rw [← apply_eq_of_mem (isFunction_of_isFunc hu) hz]
    exact hs _ hx
  by_contra h
  exact hn ⟨f, hf, hu, ModFinite.restrict hl (total_of_isFunc hu) sub,
    fun g hg hgf he ↦ h ⟨g, hg, hgf, ModFinite.extend hl (total_of_isFunc hu) sub he⟩⟩

theorem iff_of_wellOrderable (hr : WellOrderableIn M (powersetIn M ZFSet.omega)) :
    Tr M ↔ ¬ NontrivialAutomorphismIn M :=
  iff_of_choiceOn (hr.choiceOn (powersetIn_mem omega_mem) (powersetIn_mem omega_mem))

/-- A witness from a tower construction refutes `Tr`, and conversely under Choice. -/
theorem not_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    ¬ Tr M ↔ NontrivialAutomorphismIn M :=
  (not_congr (iff_of_wellOrderable (wellOrderableIn (powersetIn_mem omega_mem)))).trans not_not

end Tr

end TopologyByExample.Forcing.Internal
