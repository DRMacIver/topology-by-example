/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureStep.Family

/-!
# Word names on the final tree forcing

Pull a family of Borel events to the tree forcing over the prefix.
Assembly of the two generic filters preserves the unique letter
read at each position.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStep

open TransitiveModel CaptureTraces CaptureFrame CaptureBorel CaptureLists
open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureSucc
open PartitionForcing
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph)

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {X Y H S A B U Z L E D F T m n p q r z t x y a b i j k l s u v w d f : ZFSet.{u}}
  {G K W : Set ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f (insert j j)} {c : ℕ → ℕ}

variable (L : Link J n U A) (hG : IsGeneric J.prev.poset G)

/-- Uniform definability of the pulled columns. -/
theorem def_pull (ht : T ∈ M.carrier) (he : E ∈ M.carrier) :
    Definable3 (M.extend _ hG).carrier fun a q t ↦ At (L.pull hG T (apply E a)) q t := by
  let V := (M.extend _ hG).carrier
  have hv : M.carrier ⊆ V := subset_genericExtension _ hG.one_mem
  have he' := hv he
  have ht' := hv ht
  have hp := (Link.remaining J hG).P_mem
  have hq := (L.system hG).poset.P_mem
  have hd : Definable3 V fun a q t ↦ q ∈ (L.system hG).poset.P ∧ t ∈ T ∧
      ∃ p ∈ (Link.remaining J hG).P, At (apply E a) p t ∧ ∃ b ∈ (L.system hG).poset.P,
        (p ∈ (Link.remaining J hG).P ∧ b = lastTree G A j p) ∧ (L.system hG).poset.Le q b := by
    zfdef [def_app, app_mem, L.graph hG, le_def (L.system hG).poset, def_at]
  refine hd.of_iff fun ρ _ ↦ ?_
  change _ ↔ At (L.pull hG T (apply E (ρ 0))) (ρ 1) (ρ 2)
  rw [L.at_pull hG]
  constructor
  · rintro ⟨hq, ht, p, hp, ha, _, -, ⟨-, rfl⟩, hl⟩
    exact ⟨hq, ht, p, hp, ha, hl⟩
  rintro ⟨hq, ht, p, hp, ha, hl⟩
  exact ⟨hq, ht, p, hp, ha, _, hl.mem_right, ⟨hp, rfl⟩, hl⟩

/-- The pulled family is a Borel name for words and has a single code in the prefix model. -/
theorem pull_names (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hh : H ∈ M.carrier) (he : Names J.poset X m H E) :
    ∃ D, Names (L.system hG).poset X m H D ∧ ∀ a ∈ H,
      apply D a = L.pull hG (tuples M.carrier X m) (apply E a) := by
  have hv : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  obtain ⟨D, hd, hh'⟩ := pack (hv hh) (hv ht)
    (fun _ ha ↦ L.pull_code hG ht (he.borel _ ha).mem) (def_pull L hG ht he.mem)
  refine ⟨D, ⟨hd, fun a ha ↦ ?_, fun K hK t ht' i hi ↦ ?_⟩, hh'⟩
  · rw [hh' a ha]
    exact pull_borel L hx hm hG (he.borel _ ha)
  rw [tuples_ext hv hx hm] at ht'
  have h (y) (hy : ZFSet.pair i y ∈ H) :
      Happens (apply D (ZFSet.pair i y)) K t ↔
        Happens (apply E (ZFSet.pair i y)) (L.assemble hG K) t := by
    rw [hh' _ hy]
    exact L.happens_pull hG hK ht'
  obtain ⟨y, ⟨hy, ha⟩, hu⟩ := he.reads _ (L.assemble_generic hG hK) _ ht' _ hi
  exact ⟨y, ⟨hy, (h y hy).mpr ha⟩, fun z hz ↦ hu z ⟨hz.1, (h z hz.1).mp hz.2⟩⟩

end TopologyByExample.Forcing.CaptureStep
