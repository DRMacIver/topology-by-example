/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Submodels.HTheta

/-!
# Ambient `H(θ)^V` space and cardinal-size bounds

Bundles the standard regularity and uncountability assumptions on a cardinal `θ`
inside a transitive model `V`, together with closure lemmas for `H(θ)^V`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel

/-- The ambient structure `H(θ)^V` as a `Set ZFSet`. -/
abbrev HThetaSpace (V : Set ZFSet.{u}) [TransitiveModel V] (θ : ZFSet.{u}) : Set ZFSet.{u} :=
  { z | z ∈ heredCardLtIn V θ }

/-- Regularity and size assumptions ensuring `H(θ)^V` models `ZFC⁻` and contains `ω₁^V`. -/
structure HThetaSize (V : Set ZFSet.{u}) [TransitiveModel V] (θ : ZFSet.{u}) : Prop where
  /-- `θ` belongs to `V`. -/
  mem : θ ∈ V
  /-- `θ` is a regular cardinal in `V`. -/
  regular : IsRegularCardinalIn V θ
  /-- `ω₁^V < θ`. -/
  large : aleph1In V ∈ θ

namespace HThetaSize

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ x y a b : ZFSet.{u}} (s : HThetaSize V θ)
include s

/-- The ambient cardinal is uncountable (`ω ∈ θ`). -/
theorem omega : ZFSet.omega.{u} ∈ θ :=
  s.regular.1.1.isTransitive.mem_trans omega_mem_aleph1In s.large

/-- `H(θ)^V` is transitive. -/
theorem down (hy : y ∈ HThetaSpace V θ) (hx : x ∈ y) : x ∈ HThetaSpace V θ :=
  heredCardLtIn_isTransitive s.mem s.regular.1 y hy hx

/-- `H(θ)^V` is a subset of `V`. -/
theorem sub : HThetaSpace V θ ⊆ V :=
  fun _ h ↦ ((mem_heredCardLtIn s.mem s.regular.1).mp h).1

/-- Any `V`-element of `H(θ)^V` is a member of `V`. -/
theorem mem_V (hx : x ∈ HThetaSpace V θ) : x ∈ V := s.sub hx

/-- `H(θ)^V` belongs to `V`. -/
theorem space_mem : heredCardLtIn V θ ∈ V := heredCardLtIn_mem s.mem

/-- `∅ ∈ H(θ)^V`. -/
theorem empty : (∅ : ZFSet.{u}) ∈ HThetaSpace V θ :=
  empty_mem_heredCardLtIn s.mem s.regular.1 s.omega

/-- `ω ∈ H(θ)^V`. -/
theorem omega_mem : ZFSet.omega.{u} ∈ HThetaSpace V θ :=
  omega_mem_heredCardLtIn s.mem s.regular.1 s.omega

/-- `ω₁^V ∈ H(θ)^V`. -/
theorem aleph1_mem : aleph1In V ∈ HThetaSpace V θ :=
  aleph1In_mem_heredCardLtIn s.mem s.regular.1 s.large

/-- Any ordinal `α ∈ θ` lies in `H(θ)^V`. -/
theorem ordinal {α : ZFSet.{u}} (hα : α ∈ θ) : α ∈ HThetaSpace V θ :=
  ordinal_mem_heredCardLtIn s.mem s.regular.1 hα

/-- Internal subsets of members of `H(θ)^V` remain in `H(θ)^V`. -/
theorem subset (hx : x ∈ V) (hy : y ∈ HThetaSpace V θ) (hxy : x ⊆ y) :
    x ∈ HThetaSpace V θ :=
  subset_mem_heredCardLtIn_of_mem s.mem s.regular.1 hx hy hxy

/-- Unordered pairs stay in `H(θ)^V`. -/
theorem upair (hx : x ∈ HThetaSpace V θ) (hy : y ∈ HThetaSpace V θ) :
    ({x, y} : ZFSet.{u}) ∈ HThetaSpace V θ :=
  upair_mem_heredCardLtIn s.mem s.regular s.omega hx hy

/-- Singletons stay in `H(θ)^V`. -/
theorem singleton (hx : x ∈ HThetaSpace V θ) : ({x} : ZFSet.{u}) ∈ HThetaSpace V θ :=
  singleton_mem_heredCardLtIn s.mem s.regular s.omega hx

/-- Kuratowski ordered pairs stay in `H(θ)^V`. -/
theorem pair (hx : x ∈ HThetaSpace V θ) (hy : y ∈ HThetaSpace V θ) :
    ZFSet.pair x y ∈ HThetaSpace V θ :=
  pair_mem_heredCardLtIn s.mem s.regular s.omega hx hy

/-- Big unions stay in `H(θ)^V`. -/
theorem sUnion (ha : a ∈ HThetaSpace V θ) : ZFSet.sUnion a ∈ HThetaSpace V θ :=
  sUnion_mem_heredCardLtIn s.mem s.regular s.omega ha

/-- Binary unions stay in `H(θ)^V`. -/
theorem union (hx : x ∈ HThetaSpace V θ) (hy : y ∈ HThetaSpace V θ) :
    x ∪ y ∈ HThetaSpace V θ :=
  union_mem_heredCardLtIn s.mem s.regular s.omega hx hy

/-- `insert` stays in `H(θ)^V`. -/
theorem insert (hx : x ∈ HThetaSpace V θ) (hy : y ∈ HThetaSpace V θ) :
    insert x y ∈ HThetaSpace V θ :=
  insert_mem_heredCardLtIn s.mem s.regular s.omega hx hy

/-- Cartesian products stay in `H(θ)^V`. -/
theorem prod (ha : a ∈ HThetaSpace V θ) (hb : b ∈ HThetaSpace V θ) :
    ZFSet.prod a b ∈ HThetaSpace V θ :=
  prod_mem_heredCardLtIn s.mem s.regular s.omega ha hb

/-- Finite sequences over a member of `H(θ)^V` stay in `H(θ)^V`. -/
theorem finSeqs (ha : a ∈ HThetaSpace V θ) :
    Forcing.finSeqs a ∈ HThetaSpace V θ :=
  finSeqs_mem_heredCardLtIn s.mem s.regular s.omega ha

/-- Any `V`-set of size `< θ` consisting of members of `H(θ)^V` lies in `H(θ)^V`. -/
theorem of_subset (ha : a ∈ V) (hsub : a ⊆ heredCardLtIn V θ)
    (hlt : ∃ κ ∈ θ, HasInjectionIn V a κ) : a ∈ HThetaSpace V θ :=
  mem_heredCardLtIn_of_subset s.mem s.regular s.omega ha hsub hlt

/-- Internal powerset stays in `H(θ)^V` when its own cardinality is `< θ`. -/
theorem powerset_of_card (ha : a ∈ HThetaSpace V θ)
    (hcard : ∃ κ ∈ θ, HasInjectionIn V (TransitiveModel.powersetIn V a) κ) :
    TransitiveModel.powersetIn V a ∈ HThetaSpace V θ := by
  have haV := s.mem_V ha
  refine s.of_subset (TransitiveModel.powersetIn_mem haV) (fun y hy ↦ ?_) hcard
  obtain ⟨hyV, hya⟩ := (mem_powersetIn haV).mp hy
  exact s.subset hyV ha hya

/-- The set which is formed from a list of members of the space belongs to the space. -/
theorem foldr_insert_mem (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ HThetaSpace V θ) :
    l.foldr Insert.insert (∅ : ZFSet.{u}) ∈ HThetaSpace V θ := by
  induction l with
  | nil => exact s.empty
  | cons a l ih => exact s.insert (hl a (.head _)) (ih fun x hx ↦ hl x (.tail _ hx))

end HThetaSize

end TopologyByExample.Forcing.Elementary
