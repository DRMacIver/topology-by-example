/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiFull.Late
public import TopologyByExample.Forcing.OstaszewskiTrees.TreeExtend
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks

/-!
# A level at which every finite set of nodes admits an unbounded family

A compact obstruction at the height of a countable elementary submodel
also obstructs every earlier cut of the same branches. If finite sets
capturing all such obstructions have late limits, one of them in the
submodel is disjoint from the compact set. This gives a good level.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit TreePoset ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T A D B F K a d p s t v x n α η θ : ZFSet.{u}}

namespace TreeStep

/-- The possible values at a specified level with fixed nodes kept free form a set
in the ground model. -/
theorem puts_mem (hA : A ∈ V) (hD : D ∈ V) (hp : p ∈ conds V) (hd : d ∈ aleph1In V)
    (ht : t ∈ fins V) : ZFSet.sep (Puts (conds V) D p d t) A ∈ V := by
  refine sep_mem_of_definable (((pureDelta0_puts 1 2 3 4 5 0).toDefinable1 (M := V)
    [conds V, D, p, d, t] (by simp [conds_mem, hD, trans conds_mem hp,
      trans aleph1In_mem hd, trans fins_mem ht])).of_iff fun _ _ ↦ Iff.rfl) hA

/-- The set `G` meets the compact sets which meet all members put into the family by extensions
below the level `d` which leave a given finite set of nodes at `d` free. -/
@[expose] def Captures (V : Set ZFSet.{u}) [TransitiveModel V] (T A D p s d G : ZFSet.{u}) : Prop :=
  ∀ t ∈ fins V, (∀ c ∈ t, Lev c d) → Above t s → ∀ c ∈ codes V,
    (∀ v ∈ A, Puts (conds V) D p d t v → ¬ Miss V T c v) → ¬ Miss V T c G

/-- All finite sets capturing some level above `α`. -/
@[expose] noncomputable def captured (V : Set ZFSet.{u}) [TransitiveModel V]
    (T A D p s α : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun G ↦ ∃ d ∈ aleph1In V, α ⊆ d ∧ Captures V T A D p s d G) (finSets V)

theorem captured_mem (hT : T ∈ V) (hA : A ∈ V) (hDV : D ∈ V)
    (hpV : p ∈ V) (hsV : s ∈ V) (hαV : α ∈ V) :
    captured V T A D p s α ∈ V := by
  have h1 := aleph1In_mem (M := V)
  have hms := definable_miss hT
  have hpu : Definable3 V (Puts (conds V) D p) :=
    ((pureDelta0_puts 3 4 5 0 1 2).toDefinable3 (M := V) [conds V, D, p]
      (by simp [conds_mem, hDV, hpV])).of_iff fun _ _ ↦ Iff.rfl
  have hlev : Definable2 V Lev := ((pureDelta0_lev 0 1).toDefinable2 (M := V) [] (by simp)).of_iff
    fun _ _ ↦ Iff.rfl
  have hab : Definable2 V Above :=
    ((pureDelta0_above 0 1).toDefinable2 (M := V) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl
  have hfV := fins_mem (V := V)
  have hcV := codes_mem (N := V)
  exact sep_mem_of_definable (by unfold Captures; zfdef [hms, hpu, hlev, hab]) finSets_mem

/-- At the level `d` the members put into the family by extensions which leave a finite set of
nodes above `s` free are always unbounded. -/
@[expose] def GoodLevel (V : Set ZFSet.{u}) [TransitiveModel V] (T A D p s d : ZFSet.{u}) : Prop :=
  ∀ t ∈ fins V, (∀ c ∈ t, Lev c d) → Above t s → ∀ c ∈ codes V, ∃ v ∈ A, Miss V T c v ∧
    Puts (conds V) D p d t v

/-- If the capturing sets have late limits then some level is good. -/
theorem exists_good (h : IsDenseSystemIn V T) (hT : T ∈ V)
    (hA : A ∈ V) (hDV : D ∈ V) (hp : ZFSet.pair a F ∈ conds V)
    (hα : α ∈ aleph1In V) (hs : s ∈ fins V) (hsl : ∀ c ∈ s, Lev c α)
    (hYl : HasLimits V T (captured V T A D (ZFSet.pair a F) s α)) :
    ∃ d ∈ aleph1In V, α ⊆ d ∧ GoodLevel V T A D (ZFSet.pair a F) s d := by
  by_contra! hno
  have h1 := aleph1In_mem (M := V)
  have hWo := isOrdinal_aleph1In (M := V)
  have hpV := trans conds_mem hp
  have hsV := trans fins_mem hs
  have hαV := trans h1 hα
  let Y := captured V T A D (ZFSet.pair a F) s α
  have hY : Y ∈ V := captured_mem hT hA hDV hpV hsV hαV
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := V)
    [conds V, D, ZFSet.pair a F, s, α, A, T, codes V, Y]
      (by simp [conds_mem, hpV, hsV, hαV, hDV, hA, hT, codes_mem, hY])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hPK, hDK, hpK, hsK, hαK, hAK, hTK, hCK, hYK⟩ := hk
  have hδ := hK.height_mem
  have h1K := hK.aleph1 hPK
  have hαδ : α ⊆ Model.height V K := (hWo.mem hδ).isTransitive _ (mem_height hαK hα)
  -- a bounded set of members at the height of the submodel
  have hbad := hno _ hδ hαδ
  unfold GoodLevel at hbad
  push Not at hbad
  obtain ⟨t, ht, htl, hts, c, hc, hct⟩ := hbad
  obtain ⟨η, hη, hcη⟩ := exists_bound_cov (fun _ _ _ hn _ hb ↦ h.nb_le hn hb) hc
  obtain ⟨x, hx, hlt⟩ := exists_aleph1In_above_finite (M := V) (S :=
    {η, Model.height V K}) (by simp)
    (by simp [hη, hδ])
  obtain ⟨n, hn⟩ := h.exists_nb_disjoint (h.cpt_cov (mem_codes.mp hc).2) hx
    fun hcx ↦ ZFSet.mem_asymm (hlt η (by simp)) (hcη x hcx)
  obtain ⟨G, hG, hGK, hxG⟩ := h.reflect_family hK hTK hYK hYl hx
    (fun h ↦ ZFSet.mem_asymm h (hlt _ (by simp))) (zfNat_mem_omega n)
  obtain ⟨d, hdK, hd, hαd, hlim⟩ := hK.witness h1K (P := fun d ↦ α ⊆ d ∧
      Captures V T A D (ZFSet.pair a F) s d G)
    ((PureDelta0.subset 1 0).and (.ball 3 ((PureDelta0.ball 0 (pureDelta0_lev 0 2)).imp
      ((pureDelta0_above 0 5).imp (.ball 6 ((PureDelta0.ball 8 ((pureDelta0_puts 10 11 12 3 2 0).imp
        (PureDelta0.ball 0 (delta0_cov 6 14 2 0 15).not).not)).imp
          (PureDelta0.ball 14 (delta0_cov 5 13 1 0 14).not).not))))))
    [α, aleph1In V, fins V, s, codes V, A, conds V, D, ZFSet.pair a F, T, ZFSet.omega, G]
    (by simp [hαK, h1K, model_fins_mem hK hPK, hsK, hCK, hAK, hPK, hDK, hpK, hTK,
      hK.omega_mem hPK, hGK])
    (fun _ _ ↦ Iff.rfl) (ZFSet.mem_sep.mp hG).2
  have hdδ := mem_height hdK hd
  obtain ⟨htn, htf⟩ := mem_fins.mp ht
  have hB (c) (hc : c ∈ t) : IsBranch V (Model.height V K) c :=
    isBranch_of_node hδ (htn hc) (htl c hc)
  have hFn := funs_of_branch hB
  refine hlim _ (cut_mem_fins hFn htf) (fun c hc ↦ (mem_cut.mp hc).2.1) (fun e he ↦ ?_) c hc
    (fun v hv ⟨q, hq, hqp, hqv, b, G', he, hbl, hbf⟩ hcv ↦ hct v hv hcv ⟨q, hq, hqp, hqv, b, G', he,
      fun e he ↦ (hbl e he).mono ((hWo.mem hδ).isTransitive _ hdδ), fun c hc e he hec ↦ ?_⟩)
      fun y hy hcy ↦ hn y hcy (hxG y hy)
  · obtain ⟨-, hel, c', hc', hec⟩ := mem_cut.mp he
    obtain ⟨b, hb, hbc⟩ := hts c' hc'
    exact ⟨b, hb, nodeLe_of_level hFn hc' hbc hec ((hsl b hb).le.mono hαd) hel⟩
  · obtain ⟨c', hc', hcc⟩ := (hB c hc).exists_cut hc hdδ
    exact hbf c' hc' e he (nodeLe_of_level hFn hc hec hcc (hbl e he) (mem_cut.mp hc').2.1)

end TreeStep

end TopologyByExample.Forcing.SubOstaszewski
