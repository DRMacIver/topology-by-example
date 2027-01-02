/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Generated
import TopologyByExample.Forcing.Boolean.ChangeGround.Names
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A pool of names closed under all automorphisms

For any named iterand extend its name pool by all images under complete
self-embeddings. The resulting pool is still a ground set. The carrier,
order and top names are unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Successor

open Forcing Forcing.TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (Q : ForcedPosetData M P)
  {f : ZFSet.{u}}

/-- Underlying graphs of complete self-embeddings. -/
def maps (P : ForcingPoset M.carrier) :=
  ZFSet.sep (fun f ↦ apply f P.one = P.one ∧
    (∀ p ∈ P.P, ∀ q ∈ P.P, P.Le p q → P.Le (apply f p) (apply f q)) ∧
    (∀ p ∈ P.P, ∀ q ∈ P.P, P.Incompat p q → P.Incompat (apply f p) (apply f q)) ∧
    ∀ p ∈ P.P, ∃ q ∈ P.P, ∀ r ∈ P.P, P.Le r q → P.Compat (apply f r) p)
    (funsIn M.carrier P.P P.P)

theorem maps_mem (P : ForcingPoset M.carrier) : maps P ∈ M.carrier := by
  have hP := P.P_mem
  have ho := P.one_mem
  have hc : Definable2 M.carrier P.Compat := by unfold ForcingPoset.Compat; zfdef [definable_le P]
  unfold maps ForcingPoset.Incompat
  exact sep_mem_of_definable (by zfdef [hc, definable_le P]) (funsIn_mem hP hP)

theorem mem_maps : f ∈ maps P ↔ ∃ i : CompleteEmbedding P P, f = i.fn := by
  constructor
  · intro h
    obtain ⟨hf, ho, h1, h2, h3⟩ := ZFSet.mem_sep.1 h
    obtain ⟨hm, hn⟩ := (mem_funsIn P.P_mem P.P_mem).1 hf
    exact ⟨⟨f, hm, hn, ho, h1, h2, h3⟩, rfl⟩
  rintro ⟨i, rfl⟩
  exact ZFSet.mem_sep.2 ⟨(mem_funsIn P.P_mem P.P_mem).2 ⟨i.fn_mem, i.isFunc⟩,
    i.map_one, i.mono, i.incompat, i.reduction⟩

/-- The orbit of the entire name pool is a ground set. -/
theorem exists_pool :
    ∃ B ∈ M.carrier, ∀ τ, τ ∈ B ↔
      ∃ i : CompleteEmbedding P P, ∃ σ ∈ Q.B, τ = i.mapName σ := by
  have hb := Q.B_mem
  have he := maps_mem P
  let R (z τ : ZFSet.{u}) := ∃ f ∈ maps P, ∃ σ ∈ Q.B,
    z = ZFSet.pair f σ ∧ Translate.Rel P f σ τ
  have hd : Definable2 M.carrier R := by unfold R; zfdef [Translate.def_rel P]
  have hu (z) (hz : z ∈ ZFSet.prod (maps P) Q.B) : ∃! τ, τ ∈ M.carrier ∧ R z τ := by
    obtain ⟨f, hf, σ, hs, rfl⟩ := ZFSet.mem_prod.1 hz
    obtain ⟨i, rfl⟩ := mem_maps.1 hf
    have hm := trans hb hs
    refine ⟨_, ⟨i.mapName_mem hm, _, hf, _, hs, rfl, Translate.exists_rel i hm⟩, ?_⟩
    rintro τ ⟨ht, g, _, ρ, _, h, hr⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 h
    exact Translate.unique i hm ht hr
  obtain ⟨B, hB, h⟩ := replacement_of_definable hd (prod_mem he hb) hu
  refine ⟨B, hB, fun τ ↦ (h τ).trans ⟨?_, ?_⟩⟩
  · rintro ⟨ht, z, _, f, hf, σ, hs, _, hr⟩
    obtain ⟨i, rfl⟩ := mem_maps.1 hf
    exact ⟨i, σ, hs, Translate.unique i (trans hb hs) ht hr⟩
  rintro ⟨i, σ, hs, rfl⟩
  have hi : i.fn ∈ maps P := mem_maps.2 ⟨i, rfl⟩
  exact ⟨i.mapName_mem (trans hb hs), _, ZFSet.pair_mem_prod.2 ⟨hi, hs⟩,
    _, hi, _, hs, rfl, Translate.exists_rel i (trans hb hs)⟩

theorem wider : Q.B ⊆ (exists_pool Q).choose := by
  intro σ hs
  exact ((exists_pool Q).choose_spec.2 _).2
    ⟨CompleteEmbedding.id P, σ, hs, (CompleteEmbedding.mapName_id (Q.B_names σ hs)).symm⟩

/-- An equivalent named iterand, with the enlarged pool. -/
def widen : ForcedPosetData M P where
  B := (exists_pool Q).choose
  B_mem := (exists_pool Q).choose_spec.1
  qP := Q.qP
  qLe := Q.qLe
  qOne := Q.qOne
  Q_P_mem := Q.Q_P_mem
  Q_le_mem := Q.Q_le_mem
  Q_one_mem := Q.Q_one_mem
  B_names := by
    intro τ ht
    obtain ⟨i, σ, hs, rfl⟩ := ((exists_pool Q).choose_spec.2 τ).1 ht
    exact i.isName_mapName (Q.B_names σ hs)
  Q_P_name := Q.Q_P_name
  Q_le_name := Q.Q_le_name
  Q_one_name := Q.Q_one_name
  Q_one_mem_B := wider Q Q.Q_one_mem_B
  evalPoset := Q.evalPoset
  B_full := by
    intro r hr σ hm hn h
    obtain ⟨τ, ht, he⟩ := Q.B_full _ hr _ hm hn h
    exact ⟨τ, wider Q ht, he⟩

theorem pool_closed (π : PosetAutomorphism P) (τ) (ht : τ ∈ (widen Q).B) :
    π.autName τ ∈ (widen Q).B := by
  obtain ⟨i, σ, hs, rfl⟩ := ((exists_pool Q).choose_spec.2 τ).1 ht
  exact ((exists_pool Q).choose_spec.2 _).2
    ⟨π.toCompleteEmbedding.comp i, σ, hs,
      (i.mapName_comp π.toCompleteEmbedding σ).symm⟩

theorem stable (π : PosetAutomorphism P) (ht : π.autName Q.qOne = Q.qOne)
    (hc : ∀ G, IsGeneric P G → val G (π.autName Q.qP) = val G Q.qP)
    (ho : ∀ G, IsGeneric P G → val G (π.autName Q.qLe) = val G Q.qLe) :
    Stable (widen Q) π := ⟨pool_closed Q π, pool_closed Q π.symm, ht, hc, ho⟩

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Successor
