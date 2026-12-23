/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWords.Bounds

/-!
# A common bound for lists chosen on a ccc order

A list meeting a first-order requirement throughout a generic
filter meets that requirement throughout a cone. Use a countable
antichain of such cones to merge the corresponding lists.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces CaptureStart CaptureBorel CaptureLists
open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns
open PartitionForcing
open Filter (atTop)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph)

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {X Y H S A B U Z L E D F T m n p q r z t x y a b i j k l s u v w d f : ZFSet.{u}}
  {G K W : Set ZFSet.{u}} {I : C.Iter f i} {I₀ : C.Iter f ∅} {J : C.Iter f j} {c : ℕ → ℕ}

/-- Given a list along every generic, choose one slalom eventually
covering a suitable list along every generic. -/
theorem uniform_lists {Q : ForcingPoset M.carrier} {R : ZFSet.{u} → ZFSet.{u} → Prop}
    {w : ℕ → ℕ} (hc : HasCCC M.carrier Q) (hy : Y ∈ M.carrier)
    (hw : Budget M.carrier w) (hl : ∀ n, w n ^ 4 ≤ c n)
    (hd : Definable2 M.carrier R)
    (h : ∀ G, IsGeneric Q G → ∃ L, Slim M.carrier Y w L ∧ ∀ p ∈ G, R L p) :
    ∃ D, Slim M.carrier Y c D ∧ ∀ G, IsGeneric Q G → ∃ L, Slim M.carrier Y w L ∧
      (∀ᶠ n in atTop, slice L n ⊆ slice D n) ∧
      ∃ p ∈ G, ∀ q ∈ Q.P, Q.Le q p → R L q := by
  obtain ⟨γ, hγ⟩ := hw.code
  have hs := slaloms_mem hy hγ
  have hp := Q.P_mem
  let W p L := ∀ q ∈ Q.P, Q.Le q p → R L q
  have hW : Definable2 M.carrier W := by unfold W; zfdef [definable_le Q, hd]
  have he : Definable1 M.carrier fun p ↦ ∃ L ∈ slaloms M.carrier Y w, W p L := by
    zfdef [hW]
  obtain ⟨A, ha, -, ha', hh, hA⟩ := pieces hc he (fun p q hqp ⟨L, hL, hp⟩ ↦
    ⟨L, hL, fun r hr hrq ↦ hp r hr (hrq.trans hqp)⟩) fun G hG ↦ by
      obtain ⟨L, hl, h⟩ := h _ hG
      have hL := hl.mem
      have hr : Definable1 M.carrier (R L) := by zfdef [hd]
      obtain ⟨p, hp, hp'⟩ := eventually_below hG hr h
      exact ⟨p, hp, L, (mem_slaloms hy).mpr hl, hp'⟩
  obtain ⟨F, hf, hff, hf'⟩ := exists_selector_of_definable ha hs hW hh
  have hsub : ran F ⊆ slaloms M.carrier Y w := by
    intro L hL
    obtain ⟨p, hp⟩ := mem_ran.mp hL
    exact (ZFSet.pair_mem_prod.mp (hff.1 hp)).2
  obtain ⟨D, hd, hD⟩ := merge hy (ran_mem hf) (CaptureVertices.countable_range ha ha' hf hff)
    hsub hγ hw.grows hw.one hl
  refine ⟨_, hd, fun G hG ↦ ?_⟩
  obtain ⟨p, hp, hpg⟩ := hA _ hG
  have hL := mem_ran.mpr ⟨_, graph hff hp⟩
  exact ⟨_, (mem_slaloms hy).mp (hsub hL), hD _ hL, p, hpg, hf' _ hp⟩

end TopologyByExample.Forcing.CaptureWords
