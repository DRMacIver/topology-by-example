/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Solutions.TbeOp1443.Rank
public import Mathlib.Topology.CompactOpen
public import Mathlib.Topology.UrysohnsLemma

/-!
# From a stratification of `C_k(ℚ)` to compact assignments

`exists_assignment_of_isStratifiable`: if `C(ℚ, ℝ)` with the compact-open topology is
stratifiable, there are compact sets `F n W ⊆ W` (for `n : ℕ` and `W ⊆ ℚ`) and, for every compact
`K ⊆ ℚ`, an index `n` and a compact set `L` such that `F n W` meets `L` whenever `W` is clopen and
meets `K`.

This is a countable-index form of one direction of a characterization due to Gartside and
Reznichenko (*Near metric properties of function spaces*, Fund. Math. 164 (2000), Lemma 29). The
proof here works directly from the stratification `G`: for compact `K`, the open set
`U_K = {g | g < 1 on K}` contains `0`, so some `G n U_K` is a neighbourhood of `0`, which gives `n`
and `L`; for clopen `W`, the indicator function `χ_W` lies outside the closure of
`G n {χ_W}ᶜ`, which gives `F n W`. Monotonicity of `G` and a Urysohn function vanishing on `L` and
off `W`, and equal to `1` on `F n W`, give the hitting property.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1443

/-- Every neighbourhood of `f` in the compact-open topology contains all maps agreeing with `f`
on some compact set. -/
theorem exists_compact_eqOn_subset {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : C(X, Y)} {N : Set C(X, Y)} (hN : N ∈ 𝓝 f) :
    ∃ L : Set X, IsCompact L ∧ ∀ g : C(X, Y), EqOn g f L → g ∈ N := by
  have hle : (⨅ L ∈ {L : Set X | IsCompact L}, 𝓟 {g : C(X, Y) | EqOn g f L}) ≤ 𝓝 f := by
    rw [ContinuousMap.nhds_compactOpen]
    refine le_iInf₂ fun K hK ↦ le_iInf₂ fun U _ ↦ le_iInf fun hfKU ↦ ?_
    refine iInf₂_le_of_le K hK (principal_mono.2 fun g hg x hx ↦ ?_)
    rw [hg hx]
    exact hfKU hx
  have hdir : DirectedOn ((fun L ↦ 𝓟 {g : C(X, Y) | EqOn g f L}) ⁻¹'o (· ≥ ·))
      {L : Set X | IsCompact L} := fun L₁ h₁ L₂ h₂ ↦
    ⟨L₁ ∪ L₂, h₁.union h₂, principal_mono.2 fun _ hg ↦ hg.mono subset_union_left,
      principal_mono.2 fun _ hg ↦ hg.mono subset_union_right⟩
  obtain ⟨L, hL, hLN⟩ := (mem_biInf_of_directed hdir ⟨∅, isCompact_empty⟩).1 (hle hN)
  exact ⟨L, hL, fun g hg ↦ hLN hg⟩

/-- The indicator function of a clopen subset of `ℚ`, as a continuous map. -/
noncomputable def chi (W : Set ℚ) (hW : IsClopen W) : C(ℚ, ℝ) :=
  ⟨W.indicator 1, hW.continuous_indicator continuous_const⟩

/-- The indicator function is `1` on the set. -/
theorem chi_apply_of_mem {W : Set ℚ} (hW : IsClopen W) {x : ℚ} (hx : x ∈ W) : chi W hW x = 1 :=
  by simp [chi, hx]

/-- The indicator function is `0` off the set. -/
theorem chi_apply_of_notMem {W : Set ℚ} (hW : IsClopen W) {x : ℚ} (hx : x ∉ W) :
    chi W hW x = 0 := by
  simp [chi, hx]

/-- A stratification of `C(ℚ, ℝ)` yields compact assignments with the hitting property. -/
theorem exists_assignment_of_isStratifiable (h : IsStratifiableSpace C(ℚ, ℝ)) :
    ∃ F : ℕ → Set ℚ → Set ℚ, (∀ n W, IsCompact (F n W) ∧ F n W ⊆ W) ∧
      ∀ K : Set ℚ, IsCompact K → ∃ n, ∃ L : Set ℚ, IsCompact L ∧
        ∀ W, IsClopen W → (W ∩ K).Nonempty → ¬ Disjoint (F n W) L := by
  classical
  obtain ⟨_, G, hG, hGU, hGmono⟩ := h
  have hW : ∀ n (W : Set ℚ) (hW : IsClopen W), ∃ L, IsCompact L ∧
      ∀ g : C(ℚ, ℝ), EqOn g (chi W hW) L → g ∉ G n {chi W hW}ᶜ := by
    intro n W hW
    have hopen : IsOpen ({chi W hW}ᶜ : Set C(ℚ, ℝ)) := isOpen_compl_singleton
    have hnot : chi W hW ∉ closure (G n {chi W hW}ᶜ) := fun hmem ↦ (hG n _ hopen).2 hmem rfl
    obtain ⟨L, hL, hLN⟩ :=
      exists_compact_eqOn_subset (isClosed_closure.isOpen_compl.mem_nhds hnot)
    exact ⟨L, hL, fun g hg hgG ↦ hLN g hg (subset_closure hgG)⟩
  choose L hLc hL using hW
  refine ⟨fun n W ↦ if hW : IsClopen W then L n W hW ∩ W else ∅, fun n W ↦ ?_, fun K hK ↦ ?_⟩
  · dsimp only
    split_ifs with hW
    · exact ⟨(hLc n W hW).inter_right hW.isClosed, inter_subset_right⟩
    · exact ⟨isCompact_empty, empty_subset _⟩
  set UK : Set C(ℚ, ℝ) := {g | MapsTo g K (Iio 1)} with hUKdef
  have hUK : IsOpen UK := ContinuousMap.isOpen_setOfPred_mapsTo hK isOpen_Iio
  have h0 : (0 : C(ℚ, ℝ)) ∈ UK := fun x _ ↦ by simp
  rw [← hGU UK hUK] at h0
  obtain ⟨n, hn⟩ := mem_iUnion.1 h0
  obtain ⟨M, hM, hMG⟩ := exists_compact_eqOn_subset ((hG n UK hUK).1.mem_nhds hn)
  refine ⟨n, M, hM, fun W hW hWK hdisj ↦ ?_⟩
  simp only [hW, ↓reduceDIte] at hdisj
  have hsep : Disjoint (M ∪ Wᶜ) (L n W hW ∩ W) :=
    disjoint_union_left.2 ⟨hdisj.symm, disjoint_compl_left.mono_right inter_subset_right⟩
  obtain ⟨g, hg0, hg1, -⟩ := exists_continuous_zero_one_of_isClosed
    (hM.isClosed.union hW.isOpen.isClosed_compl) ((hLc n W hW).isClosed.inter hW.isClosed) hsep
  have hgUK : g ∈ G n UK := hMG g fun x hx ↦ by simpa using hg0 (Or.inl hx)
  have hsub : UK ⊆ {chi W hW}ᶜ := by
    rintro f hf rfl
    obtain ⟨x, hxW, hxK⟩ := hWK
    have h1 : chi W hW x < 1 := hf hxK
    rw [chi_apply_of_mem hW hxW] at h1
    exact lt_irrefl _ h1
  refine hL n W hW g (fun x hx ↦ ?_) (hGmono n UK _ hUK isOpen_compl_singleton hsub hgUK)
  by_cases hxW : x ∈ W
  · rw [hg1 ⟨hx, hxW⟩, chi_apply_of_mem hW hxW]
    rfl
  · rw [hg0 (Or.inr hxW), chi_apply_of_notMem hW hxW]
    rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp1443
