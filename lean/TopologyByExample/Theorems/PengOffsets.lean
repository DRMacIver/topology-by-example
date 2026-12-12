/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PengJoin
public import TopologyByExample.Theorems.PengChain
public import TopologyByExample.Theorems.PengTrace
public import TopologyByExample.Theorems.PengWeight
public import TopologyByExample.Theorems.PengAnalysis
public import TopologyByExample.Theorems.PengAnalysisGroup
public import TopologyByExample.Theorems.PengSquare

/-!
# Constant offsets for Peng–Wu oscillations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

variable {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω}

/-- Thin two cofinal tuple families so that column differences are constant. -/
theorem offsets (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    OffsetHypothesis (osc e L) := by
  intro k l A B hA hB _ hmono
  obtain ⟨F, hf, h⟩ := reflection he L A B
  obtain ⟨δ, -, hd, hc, -⟩ := exists_closedUnder F hf ⊥
  obtain ⟨a, ha, hu⟩ := hA δ
  obtain ⟨b, hb, hv⟩ := hB δ
  obtain ⟨b', hb', hv', hal⟩ := align he hL hd (h δ hc) a hb (fun j ↦ (hv j).le)
  obtain ⟨A', ha', B', hb'', hA', hB', hr⟩ :=
    replicate he hL hd (h δ hc) ha (fun i ↦ (hu i).le) hb' hv' hal (Nat.succ_pos _)
  refine ⟨A', ha', B', hb'', hA', hB', fun i j ↦
    (initial e L δ (a i) (b' j) : ℤ) - initial e L δ (a i) (b' 0), ?_⟩
  intro r hm s hn hs i j
  obtain ⟨n, hk⟩ := hr r hm s hn
    (fun i j ↦ (hs i).trans_le ((hmono s (hb'' hn)).monotone (Fin.zero_le j))) i
  rw [hk j, hk 0]
  dsimp only
  omega

/-- On any cofinal subset of the ordinals, two columns can be required
to differ by a prescribed positive integer throughout a cofinal row family. -/
theorem prescribed (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    PairOffset (osc e L) := by
  intro X hX p _
  let A := {a : Fin 1 → Ω | a 0 ∈ X}
  let B := {b : Fin 2 → Ω | ∀ j, b j ∈ X}
  obtain ⟨F, hf, h⟩ := reflection he L A B
  obtain ⟨δ, hd, hc, a, ha, hu, b, hb, hv, c, hc', hw, hm, hn⟩ :=
    pair_prototype e L he hL X hX p F hf
  let t (j : Fin 2) := if j = 0 then b else c
  have ht : t ∈ B := by
    intro j
    unfold t
    split <;> assumption
  have hv' (j : Fin 2) : δ ≤ t j := by unfold t; split <;> assumption
  have hal : Aligned e L δ (fun _ : Fin 1 ↦ a) t := by
    intro i
    refine ⟨False, fun j ↦ ?_⟩
    obtain ⟨x, hx, hx', hgt⟩ := hm (t j) (by unfold t; split <;> simp)
    exact ⟨x, hx, hx', iff_false_intro hgt.not_ge⟩
  obtain ⟨A', ha', B', hb', hA', hB', hr⟩ :=
    replicate he hL hd (h δ hc) (a := fun _ ↦ a) ha (fun _ ↦ hu) ht hv' hal (by decide)
  refine ⟨(fun r ↦ r 0) '' A', ?_, ?_, ?_⟩
  · rintro _ ⟨r, h, rfl⟩
    exact ha' h
  · intro γ
    obtain ⟨r, hu, hx⟩ := hA' γ
    exact ⟨_, mem_image_of_mem _ hu, hx 0⟩
  intro γ
  obtain ⟨s, hs, hy⟩ := hB' γ
  refine ⟨s 0, hb' hs 0, s 1, hb' hs 1, hy 0, hy 1, ?_⟩
  rintro _ ⟨r, hr', rfl⟩ h₀ h₁
  have hlt (i : Fin 1) (j : Fin 2) : r i < s j := by
    fin_cases i
    fin_cases j
    · exact h₀
    exact h₁
  obtain ⟨n, hk⟩ := hr r hr' s hs hlt 0
  rw [hk 1, hk 0]
  change initial e L δ a c + n = initial e L δ a b + n + p
  change initial e L δ a c = initial e L δ a b + p at hn
  omega


/-- The Peng–Wu group is hereditarily Lindelöf. -/
theorem hereditary : HereditarilyLindelofSpace Space :=
  hereditary_of_osc (oscHypothesis_of _ _ weight_coherent traceBelowAxioms)
    (offsets weight_coherent traceBelowAxioms)

/-- An open ω-cover without a countable ω-subcover. -/
theorem not_omega : ¬CoverGames.CountableSubcover .omega Space :=
  not_omega_of_pairOffset (prescribed weight_coherent traceBelowAxioms)


end TopologyByExample.PengWu
