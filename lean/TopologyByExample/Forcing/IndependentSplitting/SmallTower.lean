/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.IndependentSplitting.Generated
public import TopologyByExample.Forcing.IndependentSplitting.Internal
import TopologyByExample.Forcing.IndependentSplitting.Ideals
import TopologyByExample.Forcing.IndependentSplitting.Uniform
import TopologyByExample.Forcing.Universe.QSet

/-!
# The tower number under the independent splitting principle

The independent splitting principle implies `𝔱 = ℵ₁`. Fix a nonprincipal ultrafilter on `ω`. By
recursion on the countable ordinals `γ` we choose which side of the node of length `γ` belongs to
a branch, and for each `j < ω` a trace along this branch which contains `j`, so that for almost all
`j` the ordinal `γ` does not belong to the `j`-th trace. If `𝔱 > ℵ₁`, then for some infinite set `S`
of numbers each `γ` belongs to only finitely many of the traces with `j ∈ S`. This contradicts the
covering property.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Hechler CccPrecaliber

variable {N : Set ZFSet.{u}} [TransitiveModel N] {U e g α r y s E T : ZFSet.{u}}

/-! ### The step of the recursion -/

/-- The number `z` belongs to the value of `r` at `η`. -/
private def In (Y r η z : ZFSet.{u}) : Prop := ∃ y ∈ Y, ZFSet.pair η y ∈ r ∧ z ∈ y

/-- The least number of a predecessor of `α` whose value contains `j` belongs to the set given by
`g` at the node of length `α` on the branch `(s, ∅)`. -/
private def Side (Y e g α r s j : ZFSet.{u}) : Prop :=
  ∃ η ∈ α, In Y r η j ∧ ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair α η) n ∈ e ∧
    (∀ ζ ∈ α, In Y r ζ j → ∀ m ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair α ζ) m ∈ e → n ⊆ m) ∧
      ZFSet.pair (ZFSet.pair α (ZFSet.pair s ∅)) n ∈ g

private def Step (O P W Y U e g α r y : ZFSet.{u}) : Prop :=
  ∃ s ∈ P, (∀ β ∈ O, β ∈ s ↔ β ∈ α ∧ In Y r β ZFSet.omega) ∧
    ∃ E ∈ W, (∀ j ∈ ZFSet.omega.{u}, j ∈ E ↔ Side Y e g α r s j) ∧ (ZFSet.omega ∈ y ↔ E ∈ U) ∧
      ∀ j ∈ ZFSet.omega.{u}, j ∈ y ↔ j = α ∨ (∃ η ∈ α, In Y r η j) ∧ ¬(j ∈ E ↔ E ∈ U)

private theorem definable_side {Y : ZFSet.{u}} (hY : Y ∈ N) (he : e ∈ N) (hg : g ∈ N)
    (hα : α ∈ N) (hr : r ∈ N) (hs : s ∈ N) : Definable1 N (Side Y e g α r s) := by
  have hw := omega_mem (M := N)
  have h0 := empty_mem N
  unfold Side In
  tvdef

private theorem definable_step {O P W Y : ZFSet.{u}} (hO : O ∈ N) (hP : P ∈ N) (hW : W ∈ N)
    (hY : Y ∈ N) (hU : U ∈ N) (he : e ∈ N) (hg : g ∈ N) :
    Definable3 N (Step O P W Y U e g) := by
  have hw := omega_mem (M := N)
  have h0 := empty_mem N
  unfold Step Side In
  tvdef

private theorem exists_step (hU : IsUltrafilterIn N U) (he : e ∈ N) (hg : g ∈ N)
    (hα : α ∈ aleph1In N) (hr : r ∈ N) :
    ∃ y ∈ powersetIn N (insert ZFSet.omega ZFSet.omega), Step (aleph1In N)
      (powersetIn N (aleph1In N)) (powersetIn N ZFSet.omega)
      (powersetIn N (insert ZFSet.omega ZFSet.omega)) U e g α r y := by
  have hw := omega_mem (M := N)
  have hw1 : insert ZFSet.omega ZFSet.omega ∈ N := insert_mem hw hw
  have hO := aleph1In_mem (M := N)
  have hαN := trans hO hα
  have hY := powersetIn_mem hw1
  have hUN := hU.mem
  have hYm {y : ZFSet.{u}} : y ∈ powersetIn N (insert ZFSet.omega ZFSet.omega) ↔
      y ∈ N ∧ y ⊆ insert ZFSet.omega ZFSet.omega := mem_powersetIn hw1
  unfold Step
  generalize powersetIn N (insert ZFSet.omega ZFSet.omega) = Y at *
  let s : ZFSet.{u} := ZFSet.sep (fun β ↦ β ∈ α ∧ In Y r β ZFSet.omega) (aleph1In N)
  have hs : s ∈ N := sep_mem_of_definable (by unfold In; tvdef) hO
  let E : ZFSet.{u} := ZFSet.sep (Side Y e g α r s) ZFSet.omega
  have hE : E ∈ N := sep_mem_of_definable (definable_side hY he hg hαN hr hs) hw
  let y : ZFSet.{u} := ZFSet.sep (fun j ↦ (j = ZFSet.omega ∧ E ∈ U) ∨ (j ≠ ZFSet.omega ∧
    (j = α ∨ (∃ η ∈ α, In Y r η j) ∧ ¬(j ∈ E ↔ E ∈ U)))) (insert ZFSet.omega ZFSet.omega)
  have hy : y ∈ N := by
    refine sep_mem_of_definable ?_ hw1
    unfold In
    generalize E = E at *
    tvdef
  have hne {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) : j ≠ ZFSet.omega := fun h ↦
    ZFSet.mem_irrefl _ (h ▸ hj)
  refine ⟨y, ?_, s, (mem_powersetIn hO).mpr ⟨hs, ZFSet.sep_subset⟩, fun β hβ ↦
    ZFSet.mem_sep.trans (and_iff_right hβ), E, (mem_powersetIn hw).mpr ⟨hE, ZFSet.sep_subset⟩,
      fun j hj ↦ ZFSet.mem_sep.trans (and_iff_right hj), ?_, fun j hj ↦ ?_⟩
  · exact hYm.mpr ⟨hy, ZFSet.sep_subset⟩
  · refine ZFSet.mem_sep.trans ⟨fun ⟨_, h⟩ ↦ h.elim (·.2) fun h ↦ (h.1 rfl).elim, fun h ↦
      ⟨ZFSet.mem_insert _ _, .inl ⟨rfl, h⟩⟩⟩
  · exact ZFSet.mem_sep.trans ⟨fun ⟨_, h⟩ ↦ h.elim (fun h ↦ (hne hj h.1).elim) (·.2), fun h ↦
      ⟨ZFSet.mem_insert_of_mem _ hj, .inr ⟨hne hj, h⟩⟩⟩

/-! ### The branch and the traces -/

/-- The result of the recursion: a branch `s` and a set `V j` for each number `j`, such that almost
no `V j` contains a given `γ`. -/
private structure Limiting (N : Set ZFSet.{u}) [TransitiveModel N] (e g s h V : ZFSet.{u}) :
    Prop where
  s_mem : s ∈ N
  s_sub : s ⊆ aleph1In N
  h_mem : h ∈ N
  branch : IsBranchSet (aleph1In N) g s ∅ h
  V_mem : V ∈ N
  generated : ∀ j ∈ ZFSet.omega.{u}, GeneratedTrace (aleph1In N) e h j {x | ZFSet.pair j x ∈ V}

private theorem exists_limiting (hU : IsUltrafilterIn N U) (hi : IsIndexing (aleph1In N) e)
    (he : e ∈ N) (hg : g ∈ N) : ∃ s h V, Limiting N e g s h V ∧ ∀ γ ∈ aleph1In N,
      ∃ A ∈ U, ∀ j ∈ A, j ∈ ZFSet.omega.{u} ∧ ZFSet.pair j γ ∉ V := by
  have hw := omega_mem (M := N)
  have h00 := empty_mem N
  have hw1 : insert ZFSet.omega ZFSet.omega ∈ N := insert_mem hw hw
  have hO := aleph1In_mem (M := N)
  have hOo := isOrdinal_aleph1In (M := N)
  have hY := powersetIn_mem hw1
  have hP := powersetIn_mem hO
  have hW := powersetIn_mem hw
  obtain ⟨T, hT, hstep⟩ := exists_ord_seq_of_step hO hOo hY (a₀ := ∅)
    ((mem_powersetIn hw1).mpr ⟨h00, ZFSet.empty_subset _⟩)
    (definable_step hO hP hW hY hU.mem he hg) fun α hα r hr _ _ ↦ exists_step hU he hg hα hr
  obtain ⟨hTN, hTf⟩ := (mem_funsIn hO hY).mp hT
  have hTn := isFunction_of_isFunc hTf
  let Y := powersetIn N (insert ZFSet.omega ZFSet.omega)
  have hIn {γ z : ZFSet.{u}} (hγ : γ ∈ aleph1In N) : In Y T γ z ↔ z ∈ apply T γ := by
    refine ⟨fun ⟨y, _, h1, h2⟩ ↦ ?_, fun h ↦ ⟨_, apply_mem_codomain hTf hγ,
      pair_apply_mem hTn ((dom_eq_of_isFunc hTf).symm ▸ hγ), h⟩⟩
    rwa [apply_eq_of_mem hTn h1]
  have hres {α γ z : ZFSet.{u}} (hγ : γ ∈ α) : In Y (restrict T α) γ z ↔ In Y T γ z :=
    exists_congr fun y ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦
      pair_mem_restrict.trans (and_iff_left hγ)
  let s : ZFSet.{u} := ZFSet.sep (fun β ↦ In Y T β ZFSet.omega) (aleph1In N)
  have hs : s ∈ N := sep_mem_of_definable (by unfold In; tvdef) hO
  have hsm {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In N) : γ ∈ s ↔ ZFSet.omega ∈ apply T γ :=
    ZFSet.mem_sep.trans ((and_iff_right hγ).trans (hIn hγ))
  let V : ZFSet.{u} := ZFSet.pairSep (fun j γ ↦ In Y T γ j) ZFSet.omega (aleph1In N)
  have hV : V ∈ N := pairSep_mem (by unfold In; tvdef) hw hO
  have hVm {j γ : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) (hγ : γ ∈ aleph1In N) :
      ZFSet.pair j γ ∈ V ↔ j ∈ apply T γ :=
    pair_mem_pairSep.trans ⟨fun h ↦ (hIn hγ).mp h.2.2, fun h ↦ ⟨hj, hγ, (hIn hγ).mpr h⟩⟩
  let h : ZFSet.{u} := ZFSet.pairSep (fun γ n ↦ ¬((∃ σ ∈ powersetIn N (aleph1In N),
    (∀ β ∈ aleph1In N, β ∈ σ ↔ β ∈ s ∧ β ∈ γ) ∧ ZFSet.pair (ZFSet.pair γ (ZFSet.pair σ ∅)) n ∈ g) ↔
      γ ∈ s)) (aleph1In N) ZFSet.omega
  have hh : h ∈ N := by
    refine pairSep_mem ?_ hO hw
    generalize powersetIn N (aleph1In N) = P at *
    generalize aleph1In N = O at *
    tvdef
  have hσ {σ γ : ZFSet.{u}} (h1 : σ ⊆ aleph1In N) (h2 : ∀ β ∈ aleph1In N, β ∈ σ ↔ β ∈ s ∧ β ∈ γ) :
      σ = s ∩ γ := ZFSet.ext fun β ↦ ⟨fun h ↦ ZFSet.mem_inter.mpr ((h2 β (h1 h)).mp h), fun h ↦
        (h2 β (ZFSet.sep_subset (ZFSet.mem_inter.mp h).1)).mpr (ZFSet.mem_inter.mp h)⟩
  have hbr : IsBranchSet (aleph1In N) g s ∅ h := by
    intro γ hγ n hn
    have hγ0 : (∅ : ZFSet.{u}) ∩ γ = ∅ := ZFSet.ext fun x ↦ ⟨fun h ↦ (ZFSet.mem_inter.mp h).1,
      fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
    rw [hγ0]
    refine pair_mem_pairSep.trans ((and_iff_right hγ).trans ((and_iff_right hn).trans
      (not_congr (iff_congr ⟨fun ⟨σ, h1, h2, h3⟩ ↦ ?_, fun h1 ↦ ?_⟩ Iff.rfl))))
    · exact hσ ((mem_powersetIn hO).mp h1).2 h2 ▸ h3
    · exact ⟨_, (mem_powersetIn hO).mpr ⟨inter_mem hs (trans hO hγ), fun x hx ↦
        ZFSet.sep_subset (ZFSet.mem_inter.mp hx).1⟩, fun β _ ↦ ZFSet.mem_inter, h1⟩
  -- the properties of the values
  have hval (γ : ZFSet.{u}) (hγ : γ ∈ aleph1In N) : ∃ E ∈ N, E ⊆ ZFSet.omega ∧
      (∀ j ∈ ZFSet.omega.{u}, j ∈ E ↔ Side Y e g γ T (s ∩ γ) j) ∧ (γ ∈ s ↔ E ∈ U) ∧
        ∀ j ∈ ZFSet.omega.{u}, j ∈ apply T γ ↔
          j = γ ∨ (∃ η ∈ γ, j ∈ apply T η) ∧ ¬(j ∈ E ↔ E ∈ U) := by
    have hsub := hOo.isTransitive _ hγ
    obtain ⟨σ, h1, h2, E, h3, h4, h5, h6⟩ := hstep γ hγ
    obtain rfl := hσ ((mem_powersetIn hO).mp h1).2 fun β hβ ↦ (h2 β hβ).trans
      ⟨fun ⟨h, h'⟩ ↦ ⟨(hsm hβ).mpr ((hIn hβ).mp ((hres h).mp h')), h⟩, fun ⟨h', h⟩ ↦
        ⟨h, (hres h).mpr ((hIn hβ).mpr ((hsm hβ).mp h'))⟩⟩
    obtain ⟨h7, h8⟩ := (mem_powersetIn hw).mp h3
    refine ⟨E, h7, h8, fun j hj ↦ (h4 j hj).trans ?_, (hsm hγ).trans h5, fun j hj ↦
      (h6 j hj).trans (or_congr Iff.rfl (and_congr (exists_congr fun η ↦ and_congr_right fun hη ↦
        (hres hη).trans (hIn (hsub hη))) Iff.rfl))⟩
    refine exists_congr fun η ↦ and_congr_right fun hη ↦ and_congr (hres hη) (exists_congr
      fun n ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦
        forall₂_congr fun ζ hζ ↦ imp_congr_left (hres hζ))
  refine ⟨s, h, V, ⟨hs, ZFSet.sep_subset, hh, hbr, hV, fun j hj ↦
    generatedTrace_of_first ?_ (fun _ hγ ↦ (pair_mem_pairSep.mp hγ).2.1)
      (fun γ hv hn ↦ ?_) (fun γ hγ hn η hηγ hη h5 ↦ ?_)⟩, fun γ hγ ↦ ?_⟩
  · have hj1 := omega_subset_aleph1In (M := N) hj
    obtain ⟨E, -, -, -, -, h1⟩ := hval j hj1
    exact (hVm hj hj1).mpr ((h1 j hj).mpr (.inl rfl))
  · have hγ := (pair_mem_pairSep.mp hv).2.1
    obtain ⟨E, -, -, -, -, h3⟩ := hval γ hγ
    obtain ⟨η, hη, hηT⟩ := (((h3 j hj).mp ((hVm hj hγ).mp hv)).resolve_left hn).1
    exact ⟨η, hη, (hVm hj (hOo.isTransitive _ hγ hη)).mpr hηT⟩
  · obtain ⟨E, -, -, h1, h2, h3⟩ := hval γ hγ
    have hsub := hOo.isTransitive _ hγ
    have hηT := (hVm hj (hsub hηγ)).mp hη
    have hγ0 : (∅ : ZFSet.{u}) ∩ γ = ∅ := ZFSet.ext fun x ↦ ⟨fun h ↦ (ZFSet.mem_inter.mp h).1,
      fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
    change ZFSet.pair j γ ∈ V ↔ _
    rw [hVm hj hγ, h3 j hj, or_iff_right hn, and_iff_right (show ∃ ξ ∈ γ,
      j ∈ apply T ξ from ⟨η, hηγ, hηT⟩), hbr γ hγ _ (zfNat_mem_omega _), hγ0, h2, h1 j hj]
    refine not_congr (iff_congr (Iff.symm ?_) Iff.rfl)
    have hidx {ζ : ZFSet.{u}} (hζ : ζ ∈ γ) :
        ZFSet.pair (ZFSet.pair γ ζ) (zfNat (idx e γ ζ)) ∈ e := (hi.pair_mem_iff hγ hζ).mpr rfl
    have hW {ζ : ZFSet.{u}} (hζ : ζ ∈ γ) : In Y T ζ j ↔ ZFSet.pair j ζ ∈ V :=
      (hIn (hsub hζ)).trans (hVm hj (hsub hζ)).symm
    constructor
    · refine fun h8 ↦ ⟨η, hηγ, (hW hηγ).mpr hη, _, zfNat_mem_omega _, hidx hηγ, fun ζ hζ hjζ m hm
        hme ↦ ?_, h8⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      rw [← (hi.pair_mem_iff hγ hζ).mp hme]
      exact zfNat_subset_iff.mpr (h5 ζ ((hW hζ).mp hjζ) hζ)
    · rintro ⟨ζ, hζ, hjζ, n, hn, hne, hmin, h8⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have h9 := zfNat_subset_iff.mp (hmin η hηγ ((hW hηγ).mpr hη) _ (zfNat_mem_omega _)
        (hidx hηγ))
      have h10 := h5 ζ ((hW hζ).mp hjζ) hζ
      have h11 := (hi.pair_mem_iff hγ hζ).mp hne
      rwa [show idx e γ η = n by omega]
  · obtain ⟨E, hE, hEw, -, -, h3⟩ := hval γ hγ
    have hAN : ZFSet.sep (fun j ↦ j ∉ apply T γ) ZFSet.omega ∈ N := by
      have h4 := apply_mem_codomain hTf hγ
      have h5 := trans hY h4
      refine sep_mem_of_definable ?_ hw
      generalize apply T γ = t at *
      tvdef
    refine ⟨_, (hU.ultra _ hAN ZFSet.sep_subset).resolve_right fun hA ↦ ?_, fun j hj ↦
      ⟨(ZFSet.mem_sep.mp hj).1, fun h ↦ (ZFSet.mem_sep.mp hj).2
        ((hVm (ZFSet.mem_sep.mp hj).1 hγ).mp h)⟩⟩
    have hkey {C : ZFSet.{u}} (hC : C ∈ U) :
        ∃ j ∈ ZFSet.omega.{u}, j ∈ C ∧ ¬(j ∈ E ↔ E ∈ U) := by
      have h4 := hU.often _ (hU.inter _ hA _ hC)
      obtain ⟨j, hj, h5, hne⟩ : ∃ j ∈ ZFSet.omega.{u}, j ∈ (ZFSet.omega \
          ZFSet.sep (fun j ↦ j ∉ apply T γ) ZFSet.omega) ∩ C ∧ j ≠ γ := by
        by_cases hγw : γ ∈ ZFSet.omega.{u}
        · obtain ⟨j, hj, hγj, h5⟩ := h4 γ hγw
          exact ⟨j, hj, h5, fun h ↦ ZFSet.mem_irrefl _ (h ▸ hγj)⟩
        · obtain ⟨j, hj, -, h5⟩ := h4 ∅ ZFSet.omega_zero
          exact ⟨j, hj, h5, fun h ↦ hγw (h ▸ hj)⟩
      obtain ⟨h6, h7⟩ := ZFSet.mem_inter.mp h5
      have h8 : j ∈ apply T γ := by
        by_contra h8
        exact (ZFSet.mem_sdiff.mp h6).2 (ZFSet.mem_sep.mpr ⟨hj, h8⟩)
      exact ⟨j, hj, h7, (((h3 j hj).mp h8).resolve_left hne).2⟩
    rcases hU.ultra E hE hEw with h4 | h4
    · obtain ⟨j, -, h5, h6⟩ := hkey h4
      exact h6 (iff_of_true h5 h4)
    · obtain ⟨j, -, h5, h6⟩ := hkey h4
      refine h6 (iff_of_false (ZFSet.mem_sdiff.mp h5).2 fun h7 ↦ ?_)
      obtain ⟨k, -, -, hk⟩ := hU.often _ (hU.inter _ h4 _ h7) ∅ ZFSet.omega_zero
      obtain ⟨h8, h9⟩ := ZFSet.mem_inter.mp hk
      exact (ZFSet.mem_sdiff.mp h8).2 h9

/-- To obtain `𝔱 = ℵ₁` it suffices that along every branch the traces generated by
the natural numbers meet a common column on infinitely many terms of each subsequence. -/
theorem towerNumberEqAleph1In_of_generated (hi : IsIndexing (aleph1In N) e) (he : e ∈ N)
    (hg : g ∈ N)
    (h : ∀ s ∈ N, s ⊆ aleph1In N → ∀ k ∈ N, IsBranchSet (aleph1In N) g s ∅ k →
      ∀ V ∈ N, (∀ j ∈ ZFSet.omega.{u}, GeneratedTrace (aleph1In N) e k j
        {x | ZFSet.pair j x ∈ V}) → ∀ D ∈ N, D ⊆ ZFSet.omega → {j | j ∈ D}.Infinite →
        ∃ β ∈ aleph1In N, {j | j ∈ D ∧ ZFSet.pair j β ∈ V}.Infinite) :
    TowerNumberEqAleph1In N := by
  by_contra ht
  obtain ⟨U, hU⟩ := exists_isUltrafilterIn (N := N)
  obtain ⟨s, k, V, hL, hsmall⟩ := exists_limiting hU hi he hg
  have hw := omega_mem (M := N)
  have hO := aleph1In_mem (M := N)
  have hV := hL.V_mem
  have hc := h s hL.s_mem hL.s_sub k hL.h_mem hL.branch V hV hL.generated
  have hI := finSubsetsIn_mem hO
  let Z : ZFSet.{u} := ZFSet.pairSep (fun F j ↦ ∀ γ ∈ F, ZFSet.pair j γ ∉ V)
    (finSubsetsIn N (aleph1In N)) ZFSet.omega
  have hZ : Z ∈ N := pairSep_mem (by tvdef) hI hw
  have hZm {F j : ZFSet.{u}} (hF : F ∈ finSubsetsIn N (aleph1In N))
      (hj : j ∈ ZFSet.omega.{u}) : ZFSet.pair F j ∈ Z ↔ ∀ γ ∈ F, ZFSet.pair j γ ∉ V :=
    pair_mem_pairSep.trans ((and_iff_right hF).trans (and_iff_right hj))
  have hbase {F : Set ZFSet.{u}} (hF : F.Finite) (hFO : ∀ γ ∈ F, γ ∈ aleph1In N) :
      ∃ A ∈ U, ∀ γ ∈ F, ∀ j ∈ A, ZFSet.pair j γ ∉ V := by
    induction F, hF using Set.Finite.induction_on with
    | empty =>
      obtain ⟨A, hA, -⟩ := hsmall _ (omega_subset_aleph1In ZFSet.omega_zero)
      exact ⟨A, hA, by simp⟩
    | insert _ _ ih =>
      obtain ⟨A, hA, h1⟩ := ih fun γ hγ ↦ hFO γ (.inr hγ)
      obtain ⟨B, hB, h2⟩ := hsmall _ (hFO _ (.inl rfl))
      refine ⟨_, hU.inter _ hA _ hB, fun γ hγ j hj ↦ ?_⟩
      obtain ⟨h3, h4⟩ := ZFSet.mem_inter.mp hj
      rcases hγ with rfl | hγ
      exacts [(h2 j h4).2, h1 γ hγ j h3]
  obtain ⟨D, hD, hDi, hDZ⟩ := exists_pseudoIntersection_of_not_towerNumberEqAleph1In ht hI
    (hasInjectionIn_finSubsetsIn hO hO isCardinalIn_aleph1In omega_subset_aleph1In
      (hasInjectionIn_refl hO)) ⟨_, empty_mem_finSubsetsIn hO⟩ hZ (fun F hF m hm ↦ by
      obtain ⟨A, hA, h1⟩ :=
        hbase (finite_of_mem_finSubsetsIn hO hF) fun γ hγ ↦ subset_of_mem_finSubsetsIn hO hF hγ
      obtain ⟨j, hj, hmj, hjA⟩ := hU.often A hA m hm
      exact ⟨j, hj, hmj, (hZm hF hj).mpr fun γ hγ ↦ h1 γ hγ j hjA⟩) fun F hF F' hF' ↦ by
      refine ⟨_, union_mem_finSubsetsIn hO hF hF', fun j hj ↦ ?_⟩
      have hjw := (pair_mem_pairSep.mp hj).2.1
      have h1 := (hZm (union_mem_finSubsetsIn hO hF hF') hjw).mp hj
      exact ⟨(hZm hF hjw).mpr fun γ hγ ↦ h1 γ (ZFSet.mem_union.mpr (.inl hγ)),
        (hZm hF' hjw).mpr fun γ hγ ↦ h1 γ (ZFSet.mem_union.mpr (.inr hγ))⟩
  have hDw := ((mem_powersetIn hw).mp hD).2
  have hDinf : {j | j ∈ D}.Infinite := by
    simpa using infinite_of_often (D := D) (Q := fun _ ↦ True)
      fun m hm ↦ let ⟨j, hj, hmj⟩ := hDi.2 m hm; ⟨j, hDw hj, hmj, hj, trivial⟩
  obtain ⟨β, hβ, hinf⟩ := hc D (trans (powersetIn_mem hw) hD) hDw hDinf
  obtain ⟨m, hm, h1⟩ := hDZ _ (singleton_mem_finSubsetsIn hO hβ)
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  refine hinf (((Set.finite_le_nat m).image zfNat).subset ?_)
  rintro j ⟨hj, hjβ⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hDw hj)
  refine ⟨i, ?_, rfl⟩
  by_contra him
  exact (hZm (singleton_mem_finSubsetsIn hO hβ) (hDw hj)).mp
    (h1 _ hj (zfNat_mem_iff.mpr (not_le.mp him))) β
    (ZFSet.mem_singleton.mpr rfl) hjβ

/-- **The independent splitting principle implies `𝔱 = ℵ₁`.** -/
theorem IndependentSplittingIn.towerNumberEqAleph1In (h : IndependentSplittingIn N) :
    TowerNumberEqAleph1In N := by
  obtain ⟨e, he, hi, g, hg, h⟩ := h
  refine towerNumberEqAleph1In_of_generated hi he hg fun s hs hsO k hk hbr V hV ht D hD hw hd ↦ ?_
  have hc := h s hs hsO ∅ (empty_mem N) (ZFSet.empty_subset _) k hk hbr
  exact hc.exists_often hi hD hw hd hV (fun j hj ↦ (ht j (hw hj)).trace)
    fun j hj ↦ ⟨j, (ht j (hw hj)).self (omega_subset_aleph1In (hw hj))⟩

end TopologyByExample.IndependentSplitting
