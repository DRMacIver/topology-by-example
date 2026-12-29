/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeTower.Profile
public import TopologyByExample.Forcing.FreeTower.Proposals
public import TopologyByExample.Forcing.FreeTower.Prune
import TopologyByExample.Forcing.FilledTowers.Orbit.Schedule
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FreeTower.Inputs
import TopologyByExample.Forcing.Iteration.Listing

/-!
# Scheduling the common forests

The name for each common forest depends on the iteration up to that
stage. Choose it simultaneously with the iterand and then extract a list
of witnesses in the ground model. The switches and the layout were fixed
in advance, so this list describes exactly the comparisons already made.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeTower

open TransitiveModel FreePoset TreePoset CaptureFormula MixedTower MixedTower.Orbit

/-- The relation is a common forest for the tables at this stage. -/
def Common (V : Set ZFSet.{u}) [TransitiveModel V] (R G α A : ZFSet.{u}) :=
  ∃ U ∈ V, Thin V U ∧ FreeBook.Covers V (apply A α) G U ∧ R = prune (aleph1In V) U

private theorem term_prune : Term.{u} fun _ _ ρ ↦ prune (ρ 0) (ρ 1) := by
  refine Term.of_mem (fun _ _ _ h ↦ prune_mem (h 0) (h 1)) ?_
  simp only [prune, ZFSet.mem_pairSep, OrderedBelow]
  uform_auto

private theorem uniform_common : Uniform.{u} fun V _ ρ ↦
    Common V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Common
  uform_auto [uniform_thin, FreeBook.uniform_covers, term_prune]

variable {M : CTM.{u}} {A : ZFSet.{u}} {D : Code.{u}}

private theorem common_followable (h : Ground M A D) :
    (filterRule (M := M) (fun V _ ↦ Common V) A).Followable := by
  refine followable_filter h.mem uniform_common fun B α hα G hg ↦ ?_
  obtain ⟨U, hu, hc⟩ := h.available B α hα G hg
  exact ⟨_, prune_mem aleph1In_mem hu.mem, prune_sub, U, hu.mem, hu, hc, rfl⟩

/-- An orbit iteration with cofinal tags and common forests on the list. -/
structure Scheduled (c : Config.{u}) (B : Book M) (A : ZFSet.{u}) : Prop extends Follows c B where
  special : ∀ β, c.Special β
  late : ∀ t ∈ ZFSet.omega, ∀ α ∈ aleph2In M.carrier,
    ∃ β ∈ aleph2In M.carrier, α ∈ β ∧ β ∉ c.D.T ∧ β ∉ aleph1In M.carrier ∧
      apply c.tag (ZFSet.sUnion β) = t
  proposed : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ c.D.T →
    c.proposal β ∈ fsNicePreorders M.carrier ∧
      ∀ G (hg : IsGeneric (B.poset (B.index_lt hβ)) G),
        Common (M.extend _ hg).carrier (B.listed (B.index_lt hβ) (c.proposal β) G)
          (B.gset β G) β A

theorem Ground.exists_scheduled (h : Ground M A D) :
    ∃ c : Config.{u}, ∃ B : Book M, c.D = D ∧ Scheduled c B A := by
  obtain ⟨tag, ht, -, hl⟩ := exists_cofinal_listing (omega_mem (M := M.carrier)) ZFSet.omega_zero
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2))
  obtain ⟨c, hc, hd, -, he, hs⟩ := exists_config_for h.ch h.stages h.ok h.full
    (empty_mem _) ht (trans omega_mem (zfNat_mem_omega 2))
  have hL := common_followable h
  have hR := followable_order hc
  have hx := hL.isRule.self.and hR.isRule
  obtain ⟨B, hb, raw, hr, hf⟩ := exists_book_with_inputs h.ok h.stages hx fun B α hα ↦ by
    obtain ⟨F₀, hF₀, h₀⟩ := hL.exists_name B _ FSBook.empty_nice α hα
    obtain ⟨F, hF, h'⟩ := hR.exists_name B F₀ hF₀ α hα
    exact ⟨F₀, hF₀, F, hF, h₀, h'⟩
  let c' := { c with raw }
  have hc' : c'.Valid M := { hc with names := hr }
  have hD : c'.D = D := hd
  refine ⟨c', B, hD, follows_of_orders hc' (hD.symm ▸ hb) ?_, fun β ↦ ?_, ?_, ?_⟩
  · intro β hβ hn G hg i hi j hj
    have hf' := (hf β hβ (hD ▸ hn)).2.2 G hg i hi j hj
    exact hf'.trans (free_propose c raw _ _ _ _ _)
  · have h0 : c.switch ≠ ∅ := fun h ↦ (by decide : 2 ≠ 0)
      (zfNat_injective (show zfNat 2 = zfNat 0 from hs.symm.trans h))
    have h1 : c.switch ≠ insert ∅ ∅ := fun h ↦ (by decide : 2 ≠ 1)
      (zfNat_injective (show zfNat 2 = zfNat 1 from hs.symm.trans h))
    exact ⟨h0, .inr h1⟩
  · intro t hτ α hα
    have he' : c'.tag = tag := he
    rw [hD, h.stages, he']
    exact late_of_cofinal hα (P := fun γ ↦ apply tag γ = t) (hl _ hτ)
  intro β hβ hn
  exact ⟨(hf _ hβ (hD ▸ hn)).1, (hf _ hβ (hD ▸ hn)).2.1⟩

end TopologyByExample.Forcing.FreeTower
