/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Interpret
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Antichains
import all TopologyByExample.Forcing.TreePoset.Main

/-!
# Pruning a conditional collection of tuples

A finite set survives pruning when each higher level has a refinement.
This is a bounded assertion in the extension. Its open code asks for
density of the refinements at each higher level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- A height has extensions densely below a condition. -/
def Reaches (P : ForcingPoset V) (Z p t γ : ZFSet.{u}) :=
  ∀ q ∈ P.P, P.Le q p → ∃ r ∈ P.P, P.Le r q ∧
    ∃ s ∈ fins V, Gives Z r γ s ∧ Above s t

/-- The extension test is first-order. -/
theorem def_reaches (P : ForcingPoset V) (hz : Z ∈ V) :
    Definable3 V (Reaches P Z) := by
  have hp := P.P_mem
  have hf := fins_mem (V := V)
  unfold Reaches
  zfdef [definable_le P, def_gives hz, def_above]

/-- A member survives pruning if all higher levels are reached. -/
def Stable (P : ForcingPoset V) (Z p z : ZFSet.{u}) :=
  At Z p z ∧ ∃ β ∈ aleph1In V, ∃ t ∈ fins V, z = ZFSet.pair β t ∧
    ∀ γ ∈ aleph1In V, β ⊆ γ → Reaches P Z p t γ

/-- The name for the pruned collection. -/
def prune (P : ForcingPoset V) (Z : ZFSet.{u}) :=
  ZFSet.pairSep (Stable P Z) P.P (space V)

/-- Pruning preserves openness. -/
theorem prune_code (h : Code P (space V) Z) : Code P (space V) (prune P Z) := by
  have hw := aleph1In_mem (M := V)
  have hf := fins_mem (V := V)
  have hz := h.mem
  have hd : Definable2 V (Stable P Z) := by unfold Stable; zfdef [def_at, def_reaches P hz]
  refine Code.of_pred space_mem hd ?_
  rintro p _ q _ hqp z _ ⟨he, β, hβ, t, ht, rfl, hh⟩
  exact ⟨h.down hqp he, _, hβ, _, ht, rfl, fun γ hγ hle r hr hrq ↦
    hh _ hγ hle _ hr (hrq.trans hqp)⟩

/-- The retained pairs at an individual condition. -/
theorem gives_prune (h : Code P (space V) Z) :
    Gives (prune P Z) p β t ↔ Gives Z p β t ∧
      ∀ γ ∈ aleph1In V, β ⊆ γ → Reaches P Z p t γ := by
  refine ⟨fun he ↦ ?_, fun ⟨he, hr⟩ ↦ ?_⟩
  · obtain ⟨-, -, ha, _, _, _, _, eq, hr⟩ := pair_mem_sep.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
    exact ⟨ha, hr⟩
  obtain ⟨hp, ha⟩ := h.parts he
  obtain ⟨hβ, ht⟩ := ZFSet.pair_mem_prod.mp ha
  exact pair_mem_sep.mpr ⟨hp, ha, he, β, hβ, t, ht, rfl, hr⟩

/-- Characterization of the pruned collection at the generic. -/
theorem prune_iff (h : Code P (space V) Z) (hg : IsGeneric P G) :
    ZFSet.pair β t ∈ eval (space V) (prune P Z) G ↔
    ZFSet.pair β t ∈ eval (space V) Z G ∧ ∀ γ ∈ aleph1In V, β ⊆ γ →
      ∃ s ∈ fins V, ZFSet.pair γ s ∈ eval (space V) Z G ∧ Above s t := by
  have hw := aleph1In_mem (M := V)
  have hf := fins_mem (V := V)
  have hz := h.mem
  rw [(prune_code h).eval_iff, h.eval_iff]
  constructor
  · rintro ⟨p, hp, he⟩
    obtain ⟨he, hr⟩ := (gives_prune h).mp he
    have ht := trans hf (ZFSet.pair_mem_prod.mp (h.parts he).2).2
    refine ⟨⟨_, hp, he⟩, fun γ hγ hle ↦ ?_⟩
    have hv := trans hw hγ
    have hd : Definable1 V fun q ↦ ∃ s ∈ fins V, Gives Z q γ s ∧ Above s t := by
      zfdef [def_gives hz, def_above]
    obtain ⟨q, hq, ⟨s, hs, hs', hst⟩, -⟩ := hg.meets_definable_denseBelow hp hd (hr _ hγ hle)
    exact ⟨_, hs, h.eval_iff.mpr ⟨_, hq, hs'⟩, hst⟩
  rintro ⟨⟨p, hp, he⟩, hr⟩
  obtain ⟨hβ, ht⟩ := ZFSet.pair_mem_prod.mp (h.parts he).2
  have hβv := trans hw hβ
  have htv := trans hf ht
  have hv := P.P_mem
  have hd : Definable1 V fun q ↦ ∀ γ ∈ aleph1In V, β ⊆ γ →
      ∃ r ∈ P.P, P.Le r q ∧ ∃ s ∈ fins V, Gives Z r γ s ∧ Above s t := by
    zfdef [definable_le P, def_gives hz, def_above]
  obtain ⟨q, hq, hh⟩ := CapturePatterns.eventually_below hg hd fun u hu γ hγ hle ↦ by
    obtain ⟨s, hs, hs', hst⟩ := hr γ hγ hle
    obtain ⟨r, hr, hru, hr'⟩ := h.meet hg.toIsFilter hu (h.eval_iff.mp hs')
    exact ⟨r, hg.subset hr, hru, _, hs, hr', hst⟩
  obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hp hq
  exact ⟨r, hr, (gives_prune h).mpr ⟨h.down hrp he, fun γ hγ hle u hu hur ↦
    hh _ hu (hur.trans hrq) _ hγ hle⟩⟩

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- Pruning commutes with reading at a pattern generic. -/
theorem prune_eval (h : Code P (space M.carrier) Z) (hc : HasCCC M.carrier P)
    (hg : IsGeneric P G) (hh : eval (space M.carrier) Z G ⊆ space (M.extend _ hg).carrier) :
    eval (space M.carrier) (prune P Z) G =
      hull (M.extend _ hg).carrier (eval (space M.carrier) Z G) := by
  ext z
  by_cases he : z ∈ space M.carrier
  · obtain ⟨β, -, t, -, rfl⟩ := ZFSet.mem_prod.mp he
    rw [prune_iff h hg, mem_hull, ccc_aleph1In_eq _ _ hc hg]
    refine and_congr_right fun _ ↦ forall_congr' fun _ ↦ imp_congr_right fun _ ↦
      imp_congr_right fun _ ↦ exists_congr fun _ ↦ ?_
    exact ⟨fun ⟨_, h, hh'⟩ ↦ ⟨(ZFSet.pair_mem_prod.mp (hh h)).2, h, hh'⟩,
      fun ⟨_, h, hh'⟩ ↦ ⟨(ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h)).2, h, hh'⟩⟩
  exact iff_of_false (fun h ↦ he (ZFSet.sep_subset h))
    (fun h ↦ he (ZFSet.sep_subset (ZFSet.sep_subset h)))

end TopologyByExample.Forcing.CaptureMarks
