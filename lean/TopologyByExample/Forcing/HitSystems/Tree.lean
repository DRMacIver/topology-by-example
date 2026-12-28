/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.HitSystems.TreeSequence
public import TopologyByExample.Forcing.HitSystems.TreeSettlement
import TopologyByExample.Forcing.OstaszewskiPreservation.FiniteSets
import TopologyByExample.Forcing.ProperModels.TreeIterand
import TopologyByExample.Forcing.TestSystems.TotallyProper
import TopologyByExample.Forcing.TreePoset.Properness

/-!
# The poset which destroys all Souslin trees keeps systems with hits

Let a condition force a family of finite sets of bounded size to be unbounded. We show that at some
level, for all finite sets of nodes of this level above given nodes, the members which extensions
leaving the nodes free put into the family are unbounded. Otherwise take limits of these members,
at each level, along an ultrafilter. The finite sets of limits are an unbounded family, and a
bounded set of members at one level bounds all sets of limits from the levels below.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit TreePoset ProperIteration TreeStep

variable {w : ℕ∞} {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T A D B F K a d p s t v x n α η θ : ZFSet.{u}}

/-- There are finite sets of limits which are disjoint from a given countable ordinal. -/
private theorem exists_capturing (h : IsDenseSystemIn V T) (hT : T ∈ V) (hA : A ∈ V) {k : ℕ}
    (hAk : ∀ F ∈ A, {x | x ∈ F}.encard ≤ k)
    (hD : IsFamily (treePoset V) A D) (hp : ZFSet.pair a F ∈ conds V)
    (hl : LateFam T (treePoset V) A D (ZFSet.pair a F)) (hα : α ∈ aleph1In V)
    (ha : ∀ e ∈ a, LevLe e α) (hs : s ∈ fins V) (hsl : ∀ c ∈ s, Lev c α) (hsa : Free s a)
    (hη : η ∈ aleph1In V) :
    ∃ d ∈ aleph1In V, α ⊆ d ∧ ∃ G ∈ finSets V, {x | x ∈ G}.encard ≤ k ∧ (∀ x ∈ G, x ∉ η) ∧
      Captures V T A D (ZFSet.pair a F) s d G := by
  obtain ⟨d, hd, hαd, f, hfA, hfC, hfP⟩ :=
    exists_puts_sequence id (definable_miss hT) hA hD hp hl hα ha hs hsl hsa hη
  let u : Ultrafilter ZFSet.{u} := (Filter.hyperfilter ℕ).map zfNat
  let Fs (z : ZFSet.{u}) : Set ZFSet.{u} := {x | ∃ i : ℕ, z = zfNat i ∧ x ∈ f i}
  have hFs (i : ℕ) : Fs (zfNat i) = {x | x ∈ f i} := by
    ext x
    refine ⟨?_, fun hx ↦ ⟨i, rfl, hx⟩⟩
    rintro ⟨j, hj, hx⟩
    exact zfNat_injective hj ▸ hx
  have hev {Φ : ZFSet.{u} → Prop} : (∀ᶠ z in u, Φ z) ↔ ∀ᶠ i in Filter.hyperfilter ℕ,
      Φ (zfNat i) := Iff.rfl
  let L : Set ZFSet.{u} :=
    {z | z ∈ aleph1In V ∧ ∀ n : ℕ, ∀ᶠ z' in u, ∃ y ∈ Fs z', Nb T z (zfNat n) y}
  have hL : L.encard ≤ k := encard_limits_le h u (hev.mpr (Filter.Eventually.of_forall fun i ↦ by
    rw [hFs]
    exact hAk _ (hfA i)))
  obtain ⟨G, hG, hGm⟩ := Runs.IsFins.exists_eq (fun _ ↦ mem_finSets)
    (Set.finite_of_encard_le_coe hL) fun z hz ↦ hz.1
  refine ⟨d, hd, hαd, G, hG, (Set.ext hGm : {x | x ∈ G} = L) ▸ hL, fun x hx hxη ↦ ?_,
    fun t ht htl hts c hc hcA hcG ↦ ?_⟩
  · -- a point below `η` is not a limit
    obtain ⟨-, hxL⟩ := (hGm x).mp hx
    obtain ⟨i, ⟨y, hy, hxy⟩, hmiss⟩ := ((hev.mp (hxL 0)).and
      (Nat.hyperfilter_le_atTop (hfC x hxη))).exists
    rw [hFs] at hy
    exact hmiss y hy hxy
  · -- The limits meet the compact set.
    have hCp := h.cpt_cov (mem_codes.mp hc).2
    have hφ (z : ZFSet.{u}) : ∃ n : ℕ, Cov V T c z → ∀ᶠ z' in u,
        ¬ ∃ y ∈ Fs z', Nb T z (zfNat n) y := by
      by_cases hz : Cov V T c z
      · by_contra hno'
        rw [not_exists] at hno'
        refine hcG z ((hGm z).mpr ⟨hCp.1 z hz, fun n ↦ ?_⟩) hz
        by_contra hno
        exact hno' n fun _ ↦ Ultrafilter.eventually_not.mpr hno
      · exact ⟨0, fun h ↦ (hz h).elim⟩
    choose φ hφ using hφ
    obtain ⟨Z, hZ, hZf, hZc⟩ := hCp.2 φ
    obtain ⟨i, hi, hput⟩ := ((hev.mp ((Filter.eventually_all_finite hZf).mpr
      fun z hz ↦ hφ z (hZ hz))).and (Nat.hyperfilter_le_atTop (hfP t ht htl hts))).exists
    have := hcA _ (hfA i) hput
    unfold Miss at this
    push Not at this
    obtain ⟨y, hy, hyc⟩ := this
    obtain ⟨z, hz, hzy⟩ := hZc y hyc
    exact hi z hz ⟨y, by rw [hFs]; exact hy, hzy⟩

/-- Below a condition which forces the family given by a table to be unbounded the family can be
settled. -/
private theorem exists_settledFam (hT : T ∈ V) (h : IsDenseSystemIn V T) (hf : IsHitIn w V T)
    (hA : A ∈ V) (hAs : A ⊆ finSets V) {k : ℕ} (hkw : (k : ℕ∞) ≤ w)
    (hAk : ∀ F ∈ A, {x | x ∈ F}.encard ≤ k)
    (hD : IsFamily (treePoset V) A D) (hp : p ∈ conds V) (hl : LateFam T (treePoset V) A D p) :
    ∃ q, (treePoset V).Le q p ∧ ∃ β ∈ aleph1In V, SettledFam T (treePoset V) A D q β := by
  refine Criteria.settle (D₀ := D) ?_ hT h hA hD.mem hD hp
  constructor
  · intro a F α s hq hle hα ha hs hsl hsa
    let Y := captured V T A D (ZFSet.pair a F) s α
    have hY : Y ∈ V := captured_mem hT hA hD.mem (trans conds_mem hq)
      (trans fins_mem hs) (trans aleph1In_mem hα)
    have hkV : zfNat.{u} k ∈ V := trans omega_mem (zfNat_mem_omega k)
    let Z := ZFSet.sep (fun G ↦ HasInjectionIn V G (zfNat k)) Y
    have hZ : Z ∈ V := sep_mem_of_definable
      (by unfold HasInjectionIn IsInjection; zfdef) hY
    have hi {G : ZFSet.{u}} (hG : G ∈ V) :
        HasInjectionIn V G (zfNat k) ↔ {x | x ∈ G}.encard ≤ k := by
      rw [PartitionForcing.hasInjectionIn_iff_size hG hkV
        (PartitionForcing.size_zfNat k ▸ ENat.natCast_ne_top k), PartitionForcing.size_zfNat,
        PartitionForcing.size]
    have hZY : Z ⊆ Y := ZFSet.sep_subset
    refine (hf Z hZ (hZY.trans ZFSet.sep_subset) (.inr ⟨k, hkw, fun G hG ↦
      (hi (trans hZ hG)).mp (ZFSet.mem_sep.mp hG).2⟩) ?_).mono hZY
    intro c hc
    obtain ⟨η, hη, hcη⟩ := exists_bound_cov (fun _ _ _ hn _ hb ↦ h.nb_le hn hb) hc
    obtain ⟨d, hd, hαd, G, hG, hGk, hGη, hlim⟩ := exists_capturing h hT hA hAk hD hq
      (hl.mono (le_iff.mpr ⟨hq, hp, hle⟩)) hα ha hs hsl hsa hη
    exact ⟨G, ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨hG, d, hd, hαd, hlim⟩,
      (hi (trans finSets_mem hG)).mpr hGk⟩, fun x hx hcx ↦ hGη x hx (hcη x hcx)⟩
  · intro q d t hq _ hd ht hu
    exact hf _ (puts_mem hA hD.mem hq hd ht) (fun _ hv ↦ hAs (ZFSet.sep_subset hv))
      (.inr ⟨k, hkw, fun v hv ↦ hAk v (ZFSet.sep_subset hv)⟩) hu

/-- **Preservation.** The poset which destroys all Souslin trees keeps systems with hits. -/
theorem isHitIn_treePoset {M : CTM.{u}} (hT : T ∈ M.carrier) (h : IsDenseSystemIn M.carrier T)
    (hf : IsHitIn w M.carrier T) {G : Set ZFSet.{u}} (hG : IsGeneric (treePoset M.carrier) G) :
    IsHitIn w (M.extend _ hG).carrier T := by
  have h1 := proper_preserves_aleph1 M _ isProperIn_treePoset hG
  have hMM := subset_genericExtension (treePoset M.carrier) hG.one_mem
  intro Y hY hYs hYm hYu
  obtain ⟨A, hA, hAs, hAm, hYA⟩ := exists_narrow_ground h1 hYs hYm
  rcases hAm with ⟨hw, β, hβ, hAβ⟩ | ⟨k, hkw, hAk⟩
  · -- no countable families are added
    have hβM := trans aleph1In_mem hβ
    have hAc : IsCountableIn M.carrier A := isCountableIn_of_subset hA (finSubsetsIn_mem hβM)
      (fun F hF ↦ (mem_finSubsetsIn_iff hβM).mpr
        ⟨hAβ F hF, (mem_finSets.mp (hAs hF)).2⟩)
      (hasInjectionIn_finSubsetsIn hβM omega_mem (isCardinalIn_alephNatIn 0)
        (fun _ h ↦ h) (isCountableIn_of_mem_aleph1In hβ))
    have hYM := (RandomGuess.hasMasters_of_totallyProper totallyProper_treePoset).noNew
      _ hG A hA Y hY hYA (isCountableIn_of_subset hY (hMM hA) hYA (hAc.in_larger_model hMM))
    exact (hasLimits_congr h1).mpr (hf Y hYM (hYA.trans hAs)
      (.inl ⟨hw, β, hβ, fun F hF ↦ hAβ F (hYA hF)⟩) ((unbdd_congr h1).mp hYu))
  · exact hasLimits_extend hG h1 hT hA (fun D hD p hp hl ↦
      exists_settledFam hT h hf hA hAs hkw hAk hD hp hl) hY hYA hYu

/-- The poset which destroys all Souslin trees keeps full systems of neighbourhoods. -/
theorem isFullIn_treePoset {M : CTM.{u}} (hT : T ∈ M.carrier) (h : IsDenseSystemIn M.carrier T)
    (hf : IsFullIn M.carrier T) {G : Set ZFSet.{u}} (hG : IsGeneric (treePoset M.carrier) G) :
    IsFullIn (M.extend _ hG).carrier T :=
  isHitIn_top.mp (isHitIn_treePoset hT h (isHitIn_top.mpr hf) hG)

end TopologyByExample.Forcing.SubOstaszewski
