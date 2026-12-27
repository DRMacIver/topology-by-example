/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Context.Lifts
public import TopologyByExample.Forcing.Capture.Mixed.Pairing.Graph
public import TopologyByExample.Forcing.Capture.Mixed.Pairing.Models
public import TopologyByExample.Forcing.Capture.Mixed.Pairing.Small

/-!
# The common ground parameters and horizontal lifts

The same pair of models is used at all common cuts. We choose them
with an extra parameter, for example a name for an antichain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePairing

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration

variable {Λ : Layout M} {κ : ZFSet.{u}}

/-- A pair of models containing the data of the two axes. -/
structure Setup (Λ : Layout M) (X : ZFSet.{u}) where
  base : Λ.Context X
  end_mem : aleph2In M.carrier ∈ Λ.δ
  /-- Ambient regular cardinal height parameter for the submodel pair. -/
  θ : ZFSet.{u}
  /-- First elementary submodel. -/
  K : ZFSet.{u}
  /-- Second elementary submodel. -/
  N : ZFSet.{u}
  /-- Ground-model isomorphism from `K` onto `N`. -/
  h : ZFSet.{u}
  /-- Distinguished ordinal below `ω₂` in `K`. -/
  i : ZFSet.{u}
  /-- Distinguished ordinal below `ω₂` in `N`, the image of `i` under `h`. -/
  j : ZFSet.{u}
  pair : Pair M.carrier θ K N h i j
  sub : X ⊆ K
  sub' : X ⊆ N
  ord : aleph2In M.carrier ∈ K
  ord' : aleph2In M.carrier ∈ N
  numbers : ∃ F ∈ K, F ∈ N ∧ Numbered Λ F

/-- Choose isomorphic models with one additional common parameter. -/
theorem setup (hx : Λ.Context X) (hc : CHIn M.carrier) (hκ : aleph2In M.carrier ∈ Λ.δ)
    (hd : Small Λ) (ha : A ∈ M.carrier) :
    ∃ S : Setup Λ X, A ∈ S.K ∧ A ∈ S.N := by
  obtain ⟨F, hf, hv⟩ := hd.numbered hκ
  obtain ⟨θ, K, N, h, i, j, hpr, hs, ht, hk, hn⟩ :=
    exists_pair hc (insert_mem hf (insert_mem ha hx.mem))
      (isCountableIn_insert hf (insert_mem ha hx.mem)
        (isCountableIn_insert ha hx.mem hx.countable))
  refine ⟨⟨hx, hκ, _, _, _, _, _, _, hpr, fun _ hz ↦ hs (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert_of_mem _ hz)), fun _ hz ↦ ht (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert_of_mem _ hz)), hk, hn, _, hs (ZFSet.mem_insert _ _),
    ht (ZFSet.mem_insert _ _), hv⟩, hs (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)),
    ht (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))⟩

namespace Setup

variable (s₀ : Setup Λ X)

/-- A proper cut in both models. -/
structure Common (s₀ : Setup Λ X) (a : ZFSet.{u}) : Prop where
  lt : a ∈ aleph2In M.carrier
  left : a ∈ s₀.K
  right : a ∈ s₀.N

/-- Each common cut belongs to the system. -/
theorem Common.mem {s₀ : Setup Λ X} (h : s₀.Common a) : a ∈ Λ.δ :=
  Λ.ord.mem_trans h.lt s₀.end_mem

/-- Earlier model indices at a common cut are again common. -/
theorem Common.before {s₀ : Setup Λ X} (h : s₀.Common a) (hb : b ∈ a) (hk : b ∈ s₀.K) :
    s₀.Common b :=
  ⟨isOrdinal_aleph2In.mem_trans hb h.lt, hk, s₀.pair.same hk
    ((isOrdinal_aleph2In.mem s₀.pair.first).mem_trans hb
      (s₀.pair.common h.left h.right h.lt))⟩

/-- The empty cut is common. -/
theorem zero : s₀.Common ∅ := by
  have H₀ := s₀.pair.iso
  exact ⟨isOrdinal_aleph2In.mem_trans (isOrdinal_aleph1In.mem_trans (by simp) omega_mem_aleph1In)
    aleph1In_mem_aleph2In,
    elemSubmodel_empty_mem H₀.mem H₀.regular H₀.omega H₀.left.2.2 ⟨_, s₀.ord⟩,
    elemSubmodel_empty_mem H₀.mem H₀.regular H₀.omega H₀.right.2.2 ⟨_, s₀.ord'⟩⟩

/-- The lifted graph at any cut. -/
abbrev image {ha : a ∈ Λ.δ} (_ : IsGeneric (Λ.hor ha) G) :=
  graph (Λ.hor ha) s₀.K s₀.N s₀.h G

variable {ha : a ∈ Λ.δ} (hg : IsGeneric (Λ.hor ha) G) (hu : s₀.Common a)

include hu hg in
/-- Agreement on all first-model conditions at a common cut. -/
theorem agree (hp : p ∈ (Λ.hor ha).P) (hk : p ∈ s₀.K) : p ∈ G ↔ apply s₀.h p ∈ G := by
  obtain ⟨F, hf, hf', hv⟩ := s₀.numbers
  obtain ⟨D, f, he, hs, hd, hi⟩ := hv _ hu.lt ha
  have H₀ := s₀.pair.iso
  obtain ⟨hD, hm⟩ := H₀.model₁.unpair (he ▸ model_apply H₀.model₁ hf hu.left)
  obtain ⟨hD', hm'⟩ := H₀.model₂.unpair (he ▸ model_apply H₀.model₂ hf' hu.right)
  have hk' := s₀.base.knows H₀.model₁ s₀.sub ha hu.left
  have hn' := s₀.base.knows H₀.model₂ s₀.sub' ha hu.right
  have hfix := s₀.pair.fixed
  exact agrees hg (s₀.base.ccc ha) H₀ hk'.points hk'.order (hfix _ hk'.points hn'.points)
    (hfix _ hk'.order hn'.order) hD hs hd
    (fun _ hu' hx ↦ fixed_of_small H₀ hD hm (hfix _ hD hD') (hfix _ hm hm') hi hx hu') hp hk

include hu in
/-- The graph is an isomorphism at each common cut. -/
theorem iso :
    IsoPair (Λ.world hg).carrier s₀.θ (Λ.view hg s₀.K) (Λ.view hg s₀.N) (s₀.image hg) := by
  have H₀ := s₀.pair.iso
  have hk := s₀.base.knows H₀.model₁ s₀.sub ha hu.left
  have hn := s₀.base.knows H₀.model₂ s₀.sub' ha hu.right
  exact iso_graph hg (s₀.base.ccc ha) H₀ hk hn (s₀.pair.fixed _ hk.points hn.points)
    (s₀.pair.fixed _ hk.order hn.order) (fun _ hp hx ↦ s₀.agree hg hu hp hx)

include hu in
/-- The action on a value is obtained by acting on the name. -/
theorem eval (hk : τ ∈ s₀.K) (ht : IsName (Λ.hor ha).P τ) :
    apply (s₀.image hg) (val G τ) = val G (apply s₀.h τ) := by
  have H₀ := s₀.pair.iso
  have h₁ := (s₀.base.knows H₀.model₁ s₀.sub ha hu.left).points
  have h₂ := (s₀.base.knows H₀.model₂ s₀.sub' ha hu.right).points
  exact ((s₀.iso hg hu).pair_mem_iff.mp ((mem_graph hg).mpr
    ⟨_, NoNewReals.mem_names.mpr ⟨hk, ht⟩, _, NoNewReals.mem_names.mpr
      ⟨H₀.image hk, (H₀.isName_iff h₁ (s₀.pair.fixed _ h₁ h₂) hk).mp ht⟩,
      H₀.pair_mem hk, rfl, rfl⟩)).2

end Setup

end TopologyByExample.Forcing.CapturePairing
