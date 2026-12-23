/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.TreeChain
public import TopologyByExample.Forcing.TreePoset.Main
import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# Generic sequences for a family of valid sets of branches

Let `K` be a countable elementary submodel of height `δ`, and let `Z ∈ K` be a promise. A set `Y`
of finite sets of branches of length `δ` is valid for `Z` if every member of `Z` in `K` is refined
by a member of `Y`. Let `N` be a countable elementary submodel containing `K`. We construct a
descending sequence of conditions in `K` which meets all dense sets in `K`, such that for all its
promises `Z`, and all valid `Y ∈ N`, there are members of `Y` which are free for the whole
sequence and miss any given finite set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel PPointLimit TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {B E F K N Y Z a c d p s t δ θ θ' : ZFSet.{u}}

/-- Every member of `Z` in `K` is refined by a set of branches in `Y`. -/
@[expose] def Valid (V : Set ZFSet.{u}) [TransitiveModel V] (K δ Z Y : ZFSet.{u}) : Prop :=
  ∀ s ∈ K, ∀ α ∈ δ, ZFSet.pair α s ∈ Z → ∃ t ∈ Y, (∀ c ∈ t, IsBranch V δ c) ∧
    ∀ c ∈ t, ∃ d ∈ s, NodeLe d c

/-- A valid set has members which are free and miss a given finite set. -/
theorem Valid.exists_free (h : Valid V K (Model.height V K) Z Y) (hK : Model V θ K)
    (hP : conds V ∈ K) (hp : ZFSet.pair a F ∈ conds V) (hpK : ZFSet.pair a F ∈ K) (hZ : Z ∈ F)
    (hB : B ∈ fbr V) (hBr : ∀ d ∈ B, IsBranch V (Model.height V K) d) :
    ∃ t ∈ Y, (∀ c ∈ t, IsBranch V (Model.height V K) c) ∧ Free t a ∧ ∀ c ∈ t, c ∉ B := by
  obtain ⟨haK, hFK⟩ := hK.unpair hpK
  obtain ⟨-, ⟨-, hFp, hFc⟩, -, -, hsp⟩ := pair_mem_conds.mp hp
  have hfK := model_fins_mem hK hP
  have hZK := hK.countable_subset hFK hFc hZ
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ c ∈ ρ 1, LevLe c (ρ 0)) ∧
      ∀ Z ∈ ρ 2, ∀ E ∈ ρ 3, ∃ s ∈ ρ 3, ZFSet.pair (ρ 0) s ∈ Z ∧ (∀ c ∈ s, c ∉ E) ∧
        Free s (ρ 1)) :=
    (PureDelta0.ball 1 (pureDelta0_levLe 0 1)).and (pureDelta0_spread 3 1 2 0)
  obtain ⟨α, hαK, hα, hl, hs⟩ := hK.witness (hK.aleph1 hP) hR [a, F, fins V]
    (by simp [haK, hFK, hfK]) (fun _ _ ↦ Iff.rfl) hsp
  let X := ZFSet.sep (fun d ↦ ∃ T x, d = ZFSet.pair T x ∧ T ∈ K) B
  have hXF : Funs X := fun d hd ↦ funs_of_branch hBr d (ZFSet.sep_subset hd)
  have hXf : Set.Finite {x | x ∈ X} := (mem_fbr.mp hB).2.subset fun _ h ↦ ZFSet.sep_subset h
  have hE : cut V X α ∈ K := model_cut_mem hK hXF hXf (fun T x h ↦ by
    obtain ⟨-, _, _, he, hT⟩ := ZFSet.mem_sep.mp h
    rwa [(ZFSet.pair_inj.mp he).1]) hαK
  have hR' : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2 ∧
      (∀ c ∈ ρ 0, c ∉ ρ 3) ∧ Free (ρ 0) (ρ 4)) :=
    (PureDelta0.pair_mem 1 0 2).and ((PureDelta0.ball 0 (PureDelta0.mem 0 4).not).and
      (pureDelta0_free 0 4))
  obtain ⟨s, hsK, hsf, hsZ, hsE, hsa⟩ := hK.witness hfK hR' [α, Z, cut V X α, a]
    (by simp [hαK, hZK, hE, haK]) (fun _ _ ↦ Iff.rfl) (hs Z hZ _ (cut_mem_fins hXF hXf))
  obtain ⟨t, ht, htb, hts⟩ := h s hsK α (mem_height hαK hα) hsZ
  have hsl (d) (hd : d ∈ s) := isPromise_level (hFp hZ) hsZ hd
  have hsn := (mem_fins.mp hsf).1
  refine ⟨t, ht, htb, fun c hc e he hec ↦ ?_, fun c hc hcB ↦ ?_⟩
  · obtain ⟨d, hd, hdc⟩ := hts c hc
    exact hsa d hd e he (nodeLe_of_level (funs_of_branch htb) hc hec hdc (hl e he) (hsl d hd))
  · obtain ⟨d, hd, hdc⟩ := hts c hc
    refine hsE d hd (mem_cut.mpr ⟨hsn hd, hsl d hd, c, ZFSet.mem_sep.mpr ⟨hcB, ?_⟩, hdc⟩)
    have hdK := hK.countable_subset hsK (isCountableIn_of_isFiniteIn (hK.trans hsK)
      (CohenSymmetry.finite_in (hK.trans hsK) (mem_fins.mp hsf).2)) hd
    obtain ⟨T, x, rfl, S, y, rfl, rfl, -⟩ := hdc
    exact ⟨_, _, rfl, (hK.unpair hdK).1⟩

/-- **Generic sequences.** A descending sequence of conditions in `K` which meets the dense sets
in `K`, with free members of all valid sets in `N`. -/
theorem exists_valid_run (hK : Model V θ K) (hP : conds V ∈ K) (hN : Model V θ' N) (hKN : K ∈ N)
    (hp : p ∈ conds V) (hpK : p ∈ K) :
    ∃ R ∈ V, ∃ a F : ℕ → ZFSet.{u}, (∀ x, x ∈ R ↔ ∃ n, x = ZFSet.pair (a n) (F n)) ∧
      (∀ n, ZFSet.pair (a n) (F n) ∈ conds V ∧ ZFSet.pair (a n) (F n) ∈ K) ∧
      p = ZFSet.pair (a 0) (F 0) ∧ (∀ n, a n ⊆ a (n + 1)) ∧ (∀ n, F n ⊆ F (n + 1)) ∧
      (∀ D ∈ K, D ⊆ conds V → (treePoset V).IsDense D → ∃ n, ZFSet.pair (a n) (F n) ∈ D) ∧
      ∀ n, ∀ Z ∈ F n, ∀ Y ∈ N, Y ⊆ fbr V → Valid V K (Model.height V K) Z Y →
        ∀ E : ZFSet.{u}, Set.Finite {x | x ∈ E} →
          ∃ s ∈ Y, (∀ c ∈ s, c ∉ E) ∧ ∀ m, Free s (a m) := by
  set δ := Model.height V K with hδ
  have hKV := hN.trans hKN
  have hPN : conds V ∈ N := hN.countable_subset hKN hK.elem.2.1 hP
  have hδ1 : δ ∈ aleph1In V := hK.height_mem
  have hδV : δ ∈ V := TransitiveModel.trans aleph1In_mem hδ1
  let W := ZFSet.sep (fun D ↦ D ⊆ conds V ∧ ∀ q ∈ conds V, ∃ r ∈ D, CondLe r q) K
  have hWd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ⊆ ρ 1 ∧ ∀ q ∈ ρ 1, ∃ r ∈ ρ 0, CondLe r q :=
    (PureDelta0.subset 0 1).and (.ball 1 (.bex 1 (pureDelta0_condLe 0 1)))
  have hW : W ∈ V := sep_mem_of_definable ((hWd.toDefinable1 (M := V) [conds V]
    (by simp [conds_mem])).of_iff fun _ _ ↦ Iff.rfl) hKV
  let 𝒴 := ZFSet.sep (fun w ↦ ∃ Z Y, w = ZFSet.pair Z Y ∧ Y ⊆ fbr V ∧ Valid V K δ Z Y) N
  have h𝒴 : 𝒴 ∈ V := by
    -- `Y = 0`, `Z = 1`, `w = 2`, `f = 3`, `K = 4`, `δ = 5`, `trees = 6`
    have hR := PureDelta0.bex_pair 0 ((PureDelta0.subset 0 3).and (.ball 4 (.ball 6
      ((PureDelta0.pair_mem 0 1 3).imp (.bex 2 ((PureDelta0.ball 0
        (pureDelta0_isBranch 10 9 0)).and (.ball 0 (.bex 3 (pureDelta0_nodeLe 0 1)))))))))
    exact sep_mem_of_definable ((hR.toDefinable1 (M := V) [fbr V, K, δ, trees V]
      (by simp [fbr_mem, hKV, hδV, trees_mem])).of_iff fun _ _ ↦ Iff.rfl) hN.elem.1
  have hWc := isCountableIn_of_subset hW hKV ZFSet.sep_subset hK.elem.2.1
  have h𝒴c := isCountableIn_of_subset h𝒴 hN.elem.1 ZFSet.sep_subset hN.elem.2.1
  have hA := inter_mem (conds_mem (V := V)) hKV
  have hH : Definable2 V fun D q ↦ q ∈ D :=
    ((PureDelta0.mem 1 0).toDefinablePred (M := V)).of_iff fun _ _ ↦ Iff.rfl
  have hf0 : ∅ ∈ fbr V := mem_fbr.mpr ⟨by simp, by simp⟩
  have hk0 : Keeps V δ p ∅ := by
    obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hp
    exact ⟨by simp, a, F, rfl, by simp [Free]⟩
  obtain ⟨R, hR, a, F, h₁, h₂, h₃, h₄, h₅, -, h₆, h₇⟩ := exists_good_run hA
    (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hδV hW hWc h𝒴 h𝒴c hH (fun D hD q hq B hB hqB ↦ by
      obtain ⟨hDK, hDs, hDd⟩ := ZFSet.mem_sep.mp hD
      obtain ⟨hq, hqK⟩ := ZFSet.mem_inter.mp hq
      obtain ⟨b, G, rfl⟩ := exists_of_mem_conds hq
      obtain ⟨r, hr, hrK, hrq, hrB⟩ := exists_dense_keep hK hP hq hqK hDK hDs (fun q hq ↦ by
        obtain ⟨r, hr, hrq⟩ := hDd q hq
        exact ⟨r, hr, le_iff.mpr ⟨hDs hr, hq, hrq⟩⟩) hB hqB
      exact ⟨r, ZFSet.mem_inter.mpr ⟨hDs hr, hrK⟩, hrq, hrB, hr⟩) (fun w hw ↦ by
      obtain ⟨-, Z, Y, rfl, hYf, hv⟩ := ZFSet.mem_sep.mp hw
      refine ⟨Z, Y, rfl, fun b G hbG hZ B hB hbB ↦ ?_⟩
      obtain ⟨hq, hqK⟩ := ZFSet.mem_inter.mp hbG
      obtain ⟨t, ht, h₁, h₂, h₃⟩ := hv.exists_free hK hP hq hqK hZ hB hbB.1
      exact ⟨t, ht, hYf ht, ⟨h₁, _, _, rfl, h₂⟩, h₃⟩) (ZFSet.mem_inter.mpr ⟨hp, hpK⟩) hf0 hk0
  refine ⟨R, hR, a, F, h₁, fun n ↦ ZFSet.mem_inter.mp (h₂ n), h₃, h₄, h₅, fun D hD hDs hDd ↦ ?_,
    fun n Z hZ Y hY hYf hv E hE ↦ ?_⟩
  · refine h₆ D (ZFSet.mem_sep.mpr ⟨hD, hDs, fun q hq ↦ ?_⟩)
    obtain ⟨r, hr, hrq⟩ := hDd q hq
    exact ⟨r, hr, (le_iff.mp hrq).2.2⟩
  · have hZK : Z ∈ K := by
      obtain ⟨hq, hqK⟩ := ZFSet.mem_inter.mp (h₂ n)
      exact hK.countable_subset (hK.unpair hqK).2 (pair_mem_conds.mp hq).2.1.2.2 hZ
    exact h₇ Z Y (ZFSet.mem_sep.mpr ⟨hN.pair (hN.countable_subset hKN hK.elem.2.1 hZK) hY, Z, Y,
      rfl, hYf, hv⟩) n hZ E hE

end TopologyByExample.Forcing.NoNewReals
