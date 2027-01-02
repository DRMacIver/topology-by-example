/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Operations
public import TopologyByExample.Forcing.Logic.FunctionSpaces

/-!
# Menger productivity in the membership language

Use literal open covers in all three spaces. Passing to covers by
basic open sets can change what has to be chosen simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Topology

open ZFFormula

variable (M : MembershipModel.{u})

def MengerOpen (w X τ : M.Domain) : Prop :=
  ∀ f, Subsets M w τ f → (∀ n ∈ w, At M f n (Covers M X)) →
    ∃ g, Subsets M w τ g ∧
      (∀ n ∈ w, At M f n fun A => At M g n fun B => FinitePart M w A B) ∧
      ∀ x ∈ X, ∃ n ∈ w, At M g n fun B => ∃ U ∈ B, x ∈ U

derive_membership MengerOpen unfolding At

def Rectangular (τ σ U : M.Domain) : Prop :=
  ∀ z ∈ U, ∃ V ∈ τ, ∃ W ∈ σ, ∃ R, M.Product V W R ∧ z ∈ R ∧ R ⊆ U

derive_membership Rectangular

def ProductOpens (P τ σ T : M.Domain) : Prop :=
  ∀ U, U ∈ T ↔ U ⊆ P ∧ Rectangular M τ σ U

derive_membership ProductOpens

def PrefixOpen (w b X U : M.Domain) : Prop :=
  ∀ x ∈ U, ∃ s, M.FiniteString w b s ∧ s ⊆ x ∧ ∀ y ∈ X, s ⊆ y → y ∈ U

derive_membership PrefixOpen

def CantorOpens (w b X τ : M.Domain) : Prop :=
  ∀ U, U ∈ τ ↔ U ⊆ X ∧ PrefixOpen M w b X U

derive_membership CantorOpens

def MengerProduct (w X τ Y σ : M.Domain) : Prop :=
  ∃ P, M.Product X Y P ∧ ∃ T, ProductOpens M P τ σ T ∧ MengerOpen M w P T

derive_membership MengerProduct

def Mp : Prop := ∃ w, M.Naturals w ∧ ∃ b, M.Two b ∧ ∃ R, M.FunctionSpace w b R ∧
  ∀ X, X ⊆ R → ∀ Y, Y ⊆ R →
    ∃ τ, CantorOpens M w b X τ ∧ ∃ σ, CantorOpens M w b Y σ ∧
      (MengerOpen M w X τ → MengerOpen M w Y σ → MengerProduct M w X τ Y σ)

derive_membership Mp

end TopologyByExample.Forcing.MembershipModel.Topology
