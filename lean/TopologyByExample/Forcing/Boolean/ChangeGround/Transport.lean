/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChangeGround.Truth
public import TopologyByExample.Forcing.Boolean.ChangeGround.Values
public import TopologyByExample.Forcing.Boolean.Embedding.Naturality

/-!
# Boolean values and truth across two grounds

An arrow out of a lifted poset transports old Boolean values and
acts on names. The two evaluations on a target generic read the same
parameters. Their ambient models are the small extension by the pulled
back generic and the full extension by the given generic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open ZFSet ForcingPoset

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
  {P : ForcingPoset M} {Q : ForcingPoset N} {h : M ⊆ N}
  (i : CompleteEmbedding (P.over h) Q) {p : ZFSet.{u}} {H : Set ZFSet.{u}}

/-- Combine enlargement of the ground with a complete embedding into
an arbitrary forcing there. -/
def transport : BoundedLatticeHom P.completion Q.completion :=
  i.internalHom.comp (P.groundHom h)

theorem transport_le_iff {a b : P.completion} :
    i.transport a ≤ i.transport b ↔ a ≤ b :=
  i.values_le_iff

theorem transport_atCondition (hp : p ∈ P.P) :
    i.transport (P.atCondition hp) = Q.atCondition (i.apply_mem_P hp) :=
  Subtype.ext (i.values_cond hp)

theorem point_transport (a : P.completion) (hh : IsGeneric Q H) :
    hh.point (i.transport a) ↔ (i.preimage_isGeneric hh).ground.point a :=
  i.evaluates_values hh (P.groundHom h a)

theorem genericExtension_subset_transport (H : Set ZFSet.{u}) :
    genericExtension M P.P (i.preimage H) ⊆ genericExtension N Q.P H :=
  (genericExtension_subset_over h P _).trans (i.genericExtension_subset H)

variable (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}} (hm : ∀ n, ρ n ∈ M)
  (hn : ∀ n, IsName P.P (ρ n))

include hm in
theorem mapName_env_mem : ∀ n, (i.mapName ∘ ρ) n ∈ N :=
  fun n => i.mapName_mem (h (hm n))

include hn in
theorem val_mapName_env (H : Set ZFSet.{u}) :
    val H ∘ (i.mapName ∘ ρ) = val (i.preimage H) ∘ ρ :=
  funext fun n => i.val_mapName (hn n)

include hn in
theorem point_transport_truthValue (hh : IsGeneric Q H) :
    hh.point (i.transport (P.truthValue φ hm)) ↔
      Realize (genericExtension M P.P (i.preimage H)) φ (val (i.preimage H) ∘ ρ) := by
  rw [i.point_transport _ hh]
  exact P.point_truthValue φ hm hn (i.preimage_isGeneric hh).ground

include hn in
theorem point_truthValue_mapName (hh : IsGeneric Q H) :
    hh.point (Q.truthValue φ (i.mapName_env_mem hm)) ↔
      Realize (genericExtension N Q.P H) φ (val (i.preimage H) ∘ ρ) := by
  rw [Q.point_truthValue φ (ρ := i.mapName ∘ ρ) _ (fun n => i.isName_mapName (hn n)) hh,
    i.val_mapName_env hn]

/-- Equality of Boolean truth values gives equivalence of the forcing
predicates at every old condition and its image. -/
theorem forces_iff_of_truthValue (hp : p ∈ P.P)
    (he : i.transport (P.truthValue φ hm) = Q.truthValue φ (i.mapName_env_mem hm)) :
    Forces P φ p ρ ↔ Forces Q φ (apply i.fn p) (i.mapName ∘ ρ) := by
  rw [← P.atCondition_le_truthValue φ hm hp,
    ← Q.atCondition_le_truthValue φ (i.mapName_env_mem hm) (i.apply_mem_P hp),
    ← i.transport_le_iff, he, i.transport_atCondition hp]

end TopologyByExample.Forcing.CompleteEmbedding
