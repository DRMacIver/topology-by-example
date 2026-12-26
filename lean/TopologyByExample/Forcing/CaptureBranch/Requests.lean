/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBranch.Destruction
public import TopologyByExample.Forcing.CaptureBranch.Decode

/-!
# Coding requests that destroy a Souslin tree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides
open CaptureVertices (def_app app_mem graph)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {Ω π α β γ η ξ k l a b n B D E X Y R S T p q x y z f m t L A g d u v e : ZFSet.{u}}

/-- Encode a projection system by a subset of a fixed space of slots. -/
def encode (Ω π : ZFSet.{u}) :=
  ZFSet.pairSep (fun i z ↦ z ∈ apply π i) (ZFSet.prod Ω Ω) square

/-- The request is internal. -/
theorem encode_mem (ho : Ω ∈ V) (hp : π ∈ V) : encode Ω π ∈ V :=
  pairSep_mem (by zfdef [def_app, app_mem]) (prod_mem ho ho) square_mem

/-- Every request uses only the specified slots. -/
theorem encode_sub : encode Ω π ⊆ slots Ω := by
  intro z hz
  obtain ⟨i, hi, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hi, ht⟩

/-- Decoding gives the same ancestor maps. -/
theorem Numbered.decoded (H : Numbered V S L π) :
    Numbered V S L (decode V (aleph1In V) (encode (aleph1In V) π)) := by
  have hx := encode_mem aleph1In_mem H.table
  refine ⟨H.toLabels, decode_mem aleph1In_mem hx, ?_⟩
  intro β hb α ha hs
  rw [apply_decode aleph1In_mem hx hb ha]
  have h := H.connects _ hb _ ha hs
  have he : projection (encode (aleph1In V) π) (ZFSet.pair β α) =
      apply π (ZFSet.pair β α) := by
    ext z
    rw [projection, ZFSet.mem_sep, encode, Filling.pair_mem_pairSep]
    exact ⟨fun h ↦ h.2.2.2, fun hz ↦
      ⟨h.1.1 hz, ZFSet.pair_mem_prod.mpr ⟨hb, ha⟩, h.1.1 hz, hz⟩⟩
  rw [he]
  exact h

/-- Tallness descends to any earlier model with the same first uncountable
ordinal. Compatibility is absolute, even though new regions can appear. -/
theorem Tall.descend (H : Tall W Ω π) (hs : V ⊆ W) (ho : aleph1In W = aleph1In V)
    (hp : π ∈ V) : Tall V Ω π := by
  have he := H.height.trans ho
  have J : Levels V Ω π := ⟨.inl he, hp, H.levels.func, H.levels.onto, H.levels.refl,
    H.levels.comp⟩
  refine ⟨J, he, ?_⟩
  intro A ha hA
  have hu : (order J).P ⊆ H.poset.P := by
    intro p h
    obtain ⟨hm, hh⟩ := (mem_order J).mp h
    exact (mem_order H.levels).mpr ⟨hs hm, hh⟩
  have hc : IsCountableIn W A := by
    refine H.ccc _ (hs ha) ⟨fun _ h ↦ hu (hA.1 h), ?_⟩
    intro p hp q hq hne h
    exact hA.2 p hp q hq hne ((compatible J (hA.1 hp) (hA.1 hq)).mpr
      ((compatible H.levels (hu (hA.1 hp)) (hu (hA.1 hq))).mp h))
  by_contra hn
  obtain ⟨i, hi, hii⟩ := hasInjectionIn_aleph1_of_not_isCountableIn ha hn
  refine not_isCountableIn_aleph1In (M := W) ?_
  rw [ho]
  exact hasInjectionIn_trans (hs aleph1In_mem) (hs ha) omega_mem ⟨i, hs hi, hii⟩ hc

/-- A slot has been served in an earlier model when the later model
contains a filter generic for its effective tree. -/
def Used (V W : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : Prop :=
  let P := (effective_tall (V := V) (X := X) rfl).poset
  ∃ G, IsGeneric P G ∧ genericSet P G ∈ W

/-- Serving every slot in some earlier model prevents all Souslin trees. -/
theorem no_tree (hit : ∀ X ∈ W, X ⊆ slots (aleph1In W) →
    ∃ V : Set ZFSet.{u}, ∃ _ : TransitiveModel V, V ⊆ W ∧ aleph1In W = aleph1In V ∧
      X ∈ V ∧ Used V W X) : ¬ ExistsBinarySouslinTreeIn W := by
  rintro ⟨S, hs, ht⟩
  obtain ⟨L, hL⟩ := exists_level_labels hs ht
  obtain ⟨π, H⟩ := hL.numbered
  let X := encode (aleph1In W) π
  obtain ⟨V, _, h, ho, hx, used⟩ := hit X (encode_mem aleph1In_mem H.table) encode_sub
  have hΩ : aleph1In W ∈ V := ho.symm ▸ aleph1In_mem
  have hd : Numbered W S L (decode V (aleph1In W) X) := by
    rw [← decode_eq hΩ hx h]
    exact H.decoded
  have hh := hd.tall.descend h ho (decode_mem hΩ hx)
  have he : effective V (aleph1In V) X = decode V (aleph1In W) X := by
    rw [← ho, effective, ite_eq_left hh]
  have hfail {Ω τ : ZFSet.{u}} (P : Levels V Ω τ) (h₁ : Ω = aleph1In W)
      (h₂ : τ = decode V (aleph1In W) X) (G) (hg : IsGeneric (order P) G)
      (hg' : genericSet (order P) G ∈ W) : False := by
    subst Ω τ
    exact hd.destroys hg hg'
  obtain ⟨G, hg, hg'⟩ := used
  exact hfail _ ho.symm he _ hg hg'


end TopologyByExample.Forcing.CaptureBranch
