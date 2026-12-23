/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SymmetricSystems.Operations
public import TopologyByExample.Forcing.SymmetricSystems.Decide
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.ConvergenceModels.LastStep
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# The data of a relation of being far

Let `R` be a splitting relation of being far in a model `M` of the continuum hypothesis, and let
`T` be a Souslin tree of `M` none of whose branches adds a free sequence for `R`. Let `U` be a
generic filter for the poset of infinite sets modulo finite sets. In the extension by `U` we choose
for each point a neighbourhood which is far from a member of `U`, and obtain the data for the
forcing with symmetric systems.

* `Points.exists_generic_decision`: the dichotomy for one member of the generic filter.
* `Points.key`: a set of names for points which contains a point with sufficiently many members of
  `U` is positive.
* `Points.exists_data`: the data.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.SymmetricSystems

open Forcing TransitiveModel

namespace Points

variable {M : CTM.{u}} (Q : Points M.carrier) {T Y : ZFSet.{u}} (hTM : T ∈ M.carrier)
  (hT : IsBinarySouslinTreeIn M.carrier T)

/-- No node which is comparable with `t` puts a point which contains `b` into `Y`. -/
@[expose] def NoAt (T Y b t : ZFSet.{u}) : Prop :=
  ∀ x ∈ aleph1In M.carrier, ∀ s ∈ T, (s ⊆ t ∨ t ⊆ s) → ZFSet.pair x s ∈ Y → b ∉ apply Q.k x

/-- The set `b` is in the closure of a countable set of points which are put into `Y` by nodes
below `t`. -/
@[expose] def YesAt (N : Set ZFSet.{u}) (T Y b t : ZFSet.{u}) : Prop :=
  ∃ c ∈ N, IsCountableIn N c ∧ c ⊆ aleph1In M.carrier ∧
    (∀ y ∈ c, ∃ s ∈ T, s ⊆ t ∧ ZFSet.pair y s ∈ Y) ∧ Q.InCl c b

variable {U : Set ZFSet.{u}} (hU : IsGeneric (infPoset M.carrier) U)

/-- **The dichotomy for a member of the generic filter.** -/
theorem exists_generic_decision
    (hno : ∀ h (hh : IsGeneric (b3SouslinTreePoset T hTM hT) h),
      ¬ HasFreeSequenceOver M.carrier (M.extend _ hh).carrier Q.R)
    (hY : Y ∈ (M.extend _ hU).carrier) {t : ZFSet.{u}} (ht : t ∈ T) :
    ∃ b ∈ U, ∃ t' ∈ T, t ⊆ t' ∧
      (Q.NoAt T Y b t' ∨ Q.YesAt (M.extend _ hU).carrier T Y b t') := by
  have hsub : M.carrier ⊆ (M.extend _ hU).carrier := subset_genericExtension _ hU.one_mem
  have h1 := aleph1In_mem (M := M.carrier)
  have hi := infs_mem (V := M.carrier)
  have hP := powersetIn_mem (omega_mem (M := M.carrier))
  have hp1 := powersetIn_mem h1
  have hR := Q.R_mem
  have hW := Q.tab_mem
  have halm := definable2_almostSubset (M := M.carrier)
  have hcnt := definable1_isCountableIn (M := M.carrier)
  obtain ⟨F, hF, hFm, hFY⟩ := exists_decisions M _ hU hY (prod_mem h1 hTM)
  replace hFY {x s : ZFSet.{u}} (hx : x ∈ aleph1In M.carrier) (hs : s ∈ T) :
      ZFSet.pair x s ∈ Y ↔ ∃ p ∈ U, ZFSet.pair p (ZFSet.pair x s) ∈ F :=
    hFY _ (ZFSet.pair_mem_prod.mpr ⟨hx, hs⟩)
  let No' (b t : ZFSet.{u}) := ∀ b' ∈ infs M.carrier, Forcing.AlmostSubset b' b →
    ∀ x ∈ aleph1In M.carrier, ∀ s ∈ T, (s ⊆ t ∨ t ⊆ s) → ZFSet.pair b' (ZFSet.pair x s) ∈ F →
      ZFSet.pair x b ∉ Q.tab
  let Yes' (b t : ZFSet.{u}) := ∃ c ∈ powersetIn M.carrier (aleph1In M.carrier),
    IsCountableIn M.carrier c ∧
      (∀ y ∈ c, ∃ s ∈ T, s ⊆ t ∧ ZFSet.pair b (ZFSet.pair y s) ∈ F) ∧
        ¬ ∃ a ∈ infs M.carrier, a ⊆ b ∧ ∃ A ∈ powersetIn M.carrier ZFSet.omega,
          ZFSet.pair A a ∈ Q.R ∧ ∀ y ∈ c, ZFSet.pair y A ∈ Q.tab
  let D := ZFSet.sep (fun b ↦ ∃ t' ∈ T, t ⊆ t' ∧ (No' b t' ∨ Yes' b t')) (infs M.carrier)
  have hD : D ∈ M.carrier := by
    have htM := trans hTM ht
    have h₁ : Definable2 M.carrier No' := by zfdef [halm]
    have h₂ : Definable2 M.carrier Yes' := by zfdef [hcnt]
    exact sep_mem_of_definable (by zfdef [h₁, h₂]) hi
  obtain ⟨b, hb, hbD⟩ := hU.meets_dense D hD fun b₀ hb₀ ↦ by
    obtain ⟨b, hb, hbb, t', ht', htt, h⟩ := Q.exists_decision hTM hT hno hF
      (fun b hb b' hb' z hbb h ↦ hFm b b' z (infPoset_le.mpr ⟨hb', hb, hbb⟩) h) hb₀ ht
    refine ⟨b, ZFSet.mem_sep.mpr ⟨hb, t', ht', htt, h.imp (fun h b' hb' hbb x hx s hs hst hF h' ↦
      h b' hb' hbb x hx s hs hst hF (Q.mem_tab.mp h').2) ?_⟩, infPoset_le.mpr ⟨hb, hb₀, hbb⟩⟩
    rintro ⟨c, hc, hcc, hc1, h, hcl⟩
    exact ⟨c, (mem_powersetIn h1).mpr ⟨hc, hc1⟩, hcc, h, (Q.inCl_iff hc1).mp hcl⟩
  obtain ⟨hbi, t', ht', htt, h⟩ := ZFSet.mem_sep.mp hbD
  refine ⟨b, hb, t', ht', htt, h.imp (fun h x hx s hs hst hxs hbx ↦ ?_) ?_⟩
  · obtain ⟨p, hp, hpF⟩ := (hFY hx hs).mp hxs
    obtain ⟨q, hq, hqb, hqp⟩ := hU.directed hb hp
    exact h q (infPoset_le.mp hqb).1 (infPoset_le.mp hqb).2.2 x hx s hs hst
      (hFm p q _ hqp hpF) (Q.mem_tab.mpr ⟨hx, hbx⟩)
  · rintro ⟨c, hc, ⟨e, he, hei⟩, h, hcl⟩
    obtain ⟨hc, hc1⟩ := (mem_powersetIn h1).mp hc
    exact ⟨c, hsub hc, ⟨e, hsub he, hei⟩, hc1, fun y hy ↦
      let ⟨s, hs, hst, hsF⟩ := h y hy; ⟨s, hs, hst, (hFY (hc1 hy) hs).mpr ⟨b, hb, hsF⟩⟩,
      (Q.inCl_iff hc1).mpr hcl⟩

/-- **Positive sets.** For each set `Y` of pairs of a point and a node there is a countable ordinal
`γ` as follows. If a node `t` puts a point which contains all members of the generic filter in the
list below `γ` into `Y`, then `t` has an extension `t'` and there are a countable set `c` of points,
put into `Y` by nodes below `t'`, and a member of the generic filter in the closure of `c`. -/
theorem key
    (hno : ∀ h (hh : IsGeneric (b3SouslinTreePoset T hTM hT) h),
      ¬ HasFreeSequenceOver M.carrier (M.extend _ hh).carrier Q.R)
    (hY : Y ∈ (M.extend _ hU).carrier) :
    ∃ γ ∈ aleph1In M.carrier, ∀ t ∈ T, ∀ x ∈ aleph1In M.carrier,
      (∀ i ∈ γ, apply Q.r i ∈ U → apply Q.r i ∈ apply Q.k x) → ZFSet.pair x t ∈ Y →
        ∃ t' ∈ T, t ⊆ t' ∧ ∃ c ∈ (M.extend _ hU).carrier,
          IsCountableIn (M.extend _ hU).carrier c ∧ c ⊆ aleph1In M.carrier ∧
            (∀ y ∈ c, ∃ s ∈ T, s ⊆ t' ∧ ZFSet.pair y s ∈ Y) ∧
              ∃ i ∈ aleph1In M.carrier, apply Q.r i ∈ U ∧ Q.InCl c (apply Q.r i) := by
  let N := (M.extend _ hU).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hU.one_mem
  have hcl := infPoset_isCountablyClosed (V := M.carrier)
  have he1 : aleph1In N = aleph1In M.carrier := countablyClosed_aleph1In_eq M _ hcl hU
  have hT' : IsBinarySouslinTreeIn N T := countablyClosed_preserves_souslin_tree M _ hcl hU hTM hT
  have hTN := hsub hTM
  have h1 := hsub (aleph1In_mem (M := M.carrier))
  have hi := hsub (infs_mem (V := M.carrier))
  have hP := hsub (powersetIn_mem (omega_mem (M := M.carrier)))
  have hp1 := powersetIn_mem h1
  have hR := hsub Q.R_mem
  have hW := hsub Q.tab_mem
  have hr := hsub Q.r_mem
  have hcnt := definable1_isCountableIn (M := N)
  have hle := @souslinTreePoset_le_iff (M.extend _ hU) T hTN hT'
  obtain ⟨H, hHN, hH⟩ : ∃ H ∈ N, ∀ t, t ∈ H ↔ t ∈ U :=
    ⟨_, genericSet_mem_genericExtension _ hU.toIsFilter, fun t ↦ mem_genericSet hU.subset⟩
  have hrp {i b : ZFSet.{u}} (hi : i ∈ aleph1In M.carrier) :
      ZFSet.pair i b ∈ Q.r ↔ b = apply Q.r i :=
    ⟨fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc Q.r_func) h).symm, fun h ↦ h ▸
      pair_apply_mem (isFunction_of_isFunc Q.r_func) ((dom_eq_of_isFunc Q.r_func).symm ▸ hi)⟩
  -- the nodes decided by the member of the filter with a given index
  let P (t i : ZFSet.{u}) := ∃ b ∈ H, ZFSet.pair i b ∈ Q.r ∧
    ((∀ x ∈ aleph1In M.carrier, ∀ s ∈ T, (s ⊆ t ∨ t ⊆ s) → ZFSet.pair x s ∈ Y →
      ZFSet.pair x b ∉ Q.tab) ∨ ∃ c ∈ powersetIn N (aleph1In M.carrier), IsCountableIn N c ∧
      (∀ y ∈ c, ∃ s ∈ T, s ⊆ t ∧ ZFSet.pair y s ∈ Y) ∧
        ¬ ∃ a ∈ infs M.carrier, a ⊆ b ∧ ∃ A ∈ powersetIn M.carrier ZFSet.omega,
          ZFSet.pair A a ∈ Q.R ∧ ∀ y ∈ c, ZFSet.pair y A ∈ Q.tab)
  have hP : Definable2 N P := by zfdef [hcnt]
  let S := ZFSet.sep (fun t ↦ ∃ i ∈ aleph1In M.carrier, P t i) T
  have hS : S ∈ N := sep_mem_of_definable (by zfdef [hP]) hTN
  obtain ⟨A, hA, hAS, hAm⟩ := exists_max_antichain_in_subset (b3SouslinTreePoset T hTN hT') hS
    ZFSet.sep_subset
  obtain ⟨hAN, hAa⟩ := (mem_antichainsIn _).mp hA
  obtain ⟨γ, hγ, hγA⟩ := exists_countable_bound hAN
    (b3SouslinTreePoset_hasCCC T hTN hT' A hAN hAa) hP fun t ht ↦ by
      rw [he1]
      exact (ZFSet.mem_sep.mp (hAS ht)).2
  rw [he1] at hγ
  refine ⟨γ, hγ, fun t ht x hx hxγ hxt ↦ ?_⟩
  obtain ⟨b, hb, t₁, ht₁, htt₁, h⟩ := Q.exists_generic_decision hTM hT hU hno hY ht
  obtain ⟨j, hj, rfl⟩ := Q.r_surj b (hU.subset hb)
  have ht₁S : t₁ ∈ S := ZFSet.mem_sep.mpr ⟨ht₁, j, hj, _, (hH _).mpr hb, (hrp hj).mpr rfl,
    h.imp (fun h x hx s hs hst hxs hb ↦ h x hx s hs hst hxs (Q.mem_tab.mp hb).2)
      fun ⟨c, hc, hcc, hc1, h, hcl⟩ ↦ ⟨c, (mem_powersetIn h1).mpr ⟨hc, hc1⟩, hcc, h,
        (Q.inCl_iff hc1).mp hcl⟩⟩
  obtain ⟨a, ha, t', ht', ht₁', hat'⟩ := hAm t₁ ht₁S
  obtain ⟨-, -, ht₁'⟩ := hle.mp ht₁'
  obtain ⟨-, haT, hat'⟩ := hle.mp hat'
  have htt' := htt₁.trans ht₁'
  obtain ⟨i, hi, b, hb, hib, h⟩ := hγA a ha
  have hi1 := isOrdinal_aleph1In.isTransitive _ hγ hi
  obtain rfl := (hrp hi1).mp hib
  have hbU := (hH _).mp hb
  rcases h with h | ⟨c, hc, hcc, h, hcl⟩
  · refine (h x hx t ht ?_ hxt (Q.mem_tab.mpr ⟨hx, hxγ i hi hbU⟩)).elim
    exact b3_souslin_compat_comparable hTN hT'
      ⟨t', ht', hle.mpr ⟨ht', ht, htt'⟩, hle.mpr ⟨ht', haT, hat'⟩⟩
  · obtain ⟨hc, hc1⟩ := (mem_powersetIn h1).mp hc
    exact ⟨t', ht', htt', c, hc, hcc, hc1, fun y hy ↦
      let ⟨s, hs, hsa, hsY⟩ := h y hy; ⟨s, hs, hsa.trans hat', hsY⟩, _, hi1, hbU,
      (Q.inCl_iff hc1).mpr hcl⟩

/-- **Neighbourhoods.** In the extension there are functions `X` and `B` such that the point `j` is
off the set `X j`, whose complement is far from the member `B j` of the generic filter. -/
theorem exists_nbhds : ∃ X ∈ (M.extend _ hU).carrier, ∃ B ∈ (M.extend _ hU).carrier,
    ZFSet.IsFunc (aleph1In M.carrier) (powersetIn M.carrier ZFSet.omega) X ∧
      ZFSet.IsFunc (aleph1In M.carrier) (infs M.carrier) B ∧
        ∀ j ∈ aleph1In M.carrier, Q.Off (apply X j) j ∧ apply B j ∈ U ∧
          ZFSet.pair (ZFSet.omega \ apply X j) (apply B j) ∈ Q.R := by
  let N := (M.extend _ hU).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hU.one_mem
  have h1 := aleph1In_mem (M := M.carrier)
  have hω := omega_mem (M := M.carrier)
  have hi := infs_mem (V := M.carrier)
  have hP := powersetIn_mem hω
  have hR := Q.R_mem
  have hW := Q.offTab_mem
  obtain ⟨H, hHN, hH⟩ : ∃ H ∈ N, ∀ t, t ∈ H ↔ t ∈ U :=
    ⟨_, genericSet_mem_genericExtension _ hU.toIsFilter, fun t ↦ mem_genericSet hU.subset⟩
  let P (j b X : ZFSet.{u}) := ZFSet.pair X j ∈ Q.offTab ∧ ∃ W ∈ powersetIn M.carrier ZFSet.omega,
    (∀ n ∈ ZFSet.omega, n ∈ W ↔ n ∉ X) ∧ ZFSet.pair W b ∈ Q.R
  have hgen (j) (hj : j ∈ aleph1In M.carrier) : ∃ b ∈ infs M.carrier, b ∈ H ∧
      ∃ X ∈ powersetIn M.carrier ZFSet.omega, P j b X := by
    have hjM := trans h1 hj
    obtain ⟨b, hb, hbD⟩ := hU.meets_dense
      (ZFSet.sep (fun b ↦ ∃ X ∈ powersetIn M.carrier ZFSet.omega, P j b X) (infs M.carrier))
      (sep_mem_of_definable (by dsimp only [P]; zfdef) hi) fun b₀ hb₀ ↦ by
        obtain ⟨W, hW, a, ha, hab, h, ho⟩ := Q.exists_nbhd hj hb₀
        refine ⟨a, ZFSet.mem_sep.mpr ⟨ha, _, compl_pow hW, Q.mem_offTab.mpr
          ⟨compl_pow hW, hj, ho⟩, W, hW, fun n hn ↦ ?_, h⟩, infPoset_le.mpr
            ⟨ha, hb₀, .of_subset hab⟩⟩
        rw [ZFSet.mem_sdiff, not_and_not_right]
        exact ⟨fun h _ ↦ h, fun h ↦ h hn⟩
    obtain ⟨hbi, h⟩ := ZFSet.mem_sep.mp hbD
    exact ⟨b, hbi, (hH b).mpr hb, h⟩
  replace h1 := hsub h1
  replace hω := hsub hω
  replace hi := hsub hi
  replace hP := hsub hP
  replace hR := hsub hR
  replace hW := hsub hW
  have hPd : Definable3 N P := by zfdef
  obtain ⟨B, hB, hBf, hBs⟩ := exists_selector_of_definable (M := N) h1 hi
    (P := fun j b ↦ b ∈ H ∧ ∃ X ∈ powersetIn M.carrier ZFSet.omega, P j b X) (by zfdef [hPd]) hgen
  have hBp {j : ZFSet.{u}} (hj : j ∈ aleph1In M.carrier) : ZFSet.pair j (apply B j) ∈ B :=
    pair_apply_mem (isFunction_of_isFunc hBf) ((dom_eq_of_isFunc hBf).symm ▸ hj)
  obtain ⟨X, hX, hXf, hXs⟩ := exists_selector_of_definable (M := N) h1 hP
    (P := fun j X ↦ ∃ b ∈ infs M.carrier, ZFSet.pair j b ∈ B ∧ P j b X) (by zfdef [hPd])
    fun j hj ↦ by
      obtain ⟨X, hX, h⟩ := (hBs j hj).2
      exact ⟨X, hX, _, apply_mem_codomain hBf hj, hBp hj, h⟩
  refine ⟨X, hX, B, hB, hXf, hBf, fun j hj ↦ ?_⟩
  obtain ⟨b, -, hjb, h, W, hW, hWX, hWR⟩ := hXs j hj
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hBf) hjb
  refine ⟨(Q.mem_offTab.mp h).2.2, (hH _).mp (hBs j hj).1, ?_⟩
  convert hWR
  ext n
  rw [ZFSet.mem_sdiff]
  exact ⟨fun h ↦ (hWX n h.1).mpr h.2, fun h ↦
    have hn := ((mem_powersetIn omega_mem).mp hW).2 h
    ⟨hn, (hWX n hn).mp h⟩⟩

/-- Each countable part of the generic filter in a sequence of members of the filter or in the list
of infinite sets is contained in a point. -/
theorem exists_admissible {B α : ZFSet.{u}} (hB : B ∈ (M.extend _ hU).carrier)
    (hBf : ZFSet.IsFunc (aleph1In M.carrier) (infs M.carrier) B)
    (hBU : ∀ j ∈ aleph1In M.carrier, apply B j ∈ U) (hα : α ∈ aleph1In M.carrier) :
    ∃ x ∈ aleph1In M.carrier, (∀ i ∈ α, apply Q.r i ∈ U → apply Q.r i ∈ apply Q.k x) ∧
      ∀ i ∈ α, apply B i ∈ apply Q.k x := by
  let N := (M.extend _ hU).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hU.one_mem
  have hα1 : α ⊆ aleph1In M.carrier := isOrdinal_aleph1In.isTransitive _ hα
  have hαN := hsub (trans aleph1In_mem hα)
  have hi := hsub (infs_mem (V := M.carrier))
  have hω := hsub (omega_mem (M := M.carrier))
  have hr := hsub Q.r_mem
  obtain ⟨H, hHN, hH⟩ : ∃ H ∈ N, ∀ t, t ∈ H ↔ t ∈ U :=
    ⟨_, genericSet_mem_genericExtension _ hU.toIsFilter, fun t ↦ mem_genericSet hU.subset⟩
  have hpair {β B f ξ : ZFSet.{u}} (hf : ZFSet.IsFunc β B f) (hξ : ξ ∈ β) :
      ZFSet.pair ξ (apply f ξ) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hξ)
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := N) hαN hi
    (P := fun j b ↦ b ∈ H ∧ ((∃ c ∈ H, ZFSet.pair j c ∈ Q.r) → ZFSet.pair j b ∈ Q.r)) (by zfdef)
    fun j hj ↦ by
      by_cases h : ∃ c ∈ H, ZFSet.pair j c ∈ Q.r
      · obtain ⟨c, hc, h⟩ := h
        exact ⟨c, hU.subset ((hH c).mp hc), hc, fun _ ↦ h⟩
      · exact ⟨_, omega_mem_infs, (hH _).mpr hU.one_mem, fun h' ↦ (h h').elim⟩
  obtain ⟨q, hq, hqf⟩ := exists_lower_generic M hU hα hf hff fun ξ hξ ↦ (hH _).mp (hfs ξ hξ).1
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (M := N) hαN hi
    (P := fun j b ↦ ZFSet.pair j b ∈ B) (by zfdef) fun j hj ↦
      ⟨_, apply_mem_codomain hBf (hα1 hj), hpair hBf (hα1 hj)⟩
  have hgB (j) (hj : j ∈ α) : apply g j = apply B j :=
    (apply_eq_of_mem (isFunction_of_isFunc hBf) (hgs j hj)).symm
  obtain ⟨q', hq', hqg⟩ := exists_lower_generic M hU hα hg hgf fun ξ hξ ↦
    hgB ξ hξ ▸ hBU ξ (hα1 hξ)
  obtain ⟨p, hp, hpq, hpq'⟩ := hU.directed hq hq'
  obtain ⟨hpi, -, hpq⟩ := infPoset_le.mp hpq
  obtain ⟨-, -, hpq'⟩ := infPoset_le.mp hpq'
  obtain ⟨x, hx, hpx⟩ := Q.k_cover p hpi
  refine ⟨x, hx, fun i hi hiU ↦ ?_, fun i hi ↦ ?_⟩
  · have h := (hfs i hi).2 ⟨_, (hH _).mpr hiU, hpair Q.r_func (hα1 hi)⟩
    rw [apply_eq_of_mem (isFunction_of_isFunc Q.r_func) h]
    exact Q.mem_of_almost hx hpx (infs_sub (apply_mem_codomain hff hi))
      (hpq.trans (hqf i hi) (infs_omega hpi))
  · rw [← hgB i hi]
    exact Q.mem_of_almost hx hpx (infs_sub (apply_mem_codomain hgf hi))
      (hpq'.trans (hqg i hi) (infs_omega hpi))

/-- **The data of a relation of being far.** In the extension by the generic filter `U` there are
data for the forcing with symmetric systems, whose poset is the Souslin tree. The point `i` is in
the interior of the neighbourhood of `j` only if it is off the set `X j`, whose complement is far
from the member `B j` of the filter. A point which is admissible at `α` contains `B j` for
`j < α`. -/
theorem exists_data
    (hno : ∀ h (hh : IsGeneric (b3SouslinTreePoset T hTM hT) h),
      ¬ HasFreeSequenceOver M.carrier (M.extend _ hh).carrier Q.R)
    (hTN : T ∈ (M.extend _ hU).carrier)
    (hT' : IsBinarySouslinTreeIn (M.extend _ hU).carrier T) :
    ∃ D : Data (M.extend _ hU).carrier, D.S = b3SouslinTreePoset T hTN hT' ∧
      ∃ X ∈ (M.extend _ hU).carrier, ∃ B ∈ (M.extend _ hU).carrier,
        ZFSet.IsFunc (aleph1In M.carrier) (powersetIn M.carrier ZFSet.omega) X ∧
          ZFSet.IsFunc (aleph1In M.carrier) (infs M.carrier) B ∧
            (∀ j ∈ aleph1In M.carrier, ZFSet.pair (ZFSet.omega \ apply X j) (apply B j) ∈ Q.R) ∧
              (∀ i j, ZFSet.pair i j ∈ D.inn → Q.Off (apply X j) i) ∧
                ∀ α i, ZFSet.pair α i ∈ D.ok → ∀ j ∈ α, apply B j ∈ apply Q.k i := by
  let N := (M.extend _ hU).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hU.one_mem
  have he1 : aleph1In N = aleph1In M.carrier :=
    countablyClosed_aleph1In_eq M _ infPoset_isCountablyClosed hU
  have h1 := hsub (aleph1In_mem (M := M.carrier))
  have hi := hsub (infs_mem (V := M.carrier))
  have hP := hsub (powersetIn_mem (omega_mem (M := M.carrier)))
  have hW := hsub Q.tab_mem
  have hO := hsub Q.offTab_mem
  have hr := hsub Q.r_mem
  have hle := @souslinTreePoset_le_iff (M.extend _ hU) T hTN hT'
  obtain ⟨H, hHN, hH⟩ : ∃ H ∈ N, ∀ t, t ∈ H ↔ t ∈ U :=
    ⟨_, genericSet_mem_genericExtension _ hU.toIsFilter, fun t ↦ mem_genericSet hU.subset⟩
  obtain ⟨X, hX, B, hB, hXf, hBf, hXB⟩ := Q.exists_nbhds hU
  have hiff {β B f ξ y : ZFSet.{u}} (hf : ZFSet.IsFunc β B f) (hξ : ξ ∈ β) :
      ZFSet.pair ξ y ∈ f ↔ y = apply f ξ :=
    ⟨fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc hf) h).symm, fun h ↦ h ▸
      pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hξ)⟩
  let inn := ZFSet.sep (fun z ↦ ∃ i ∈ aleph1In M.carrier, ∃ j ∈ aleph1In M.carrier,
    z = ZFSet.pair i j ∧ ∃ Y ∈ powersetIn M.carrier ZFSet.omega, ZFSet.pair j Y ∈ X ∧
      ZFSet.pair Y i ∈ Q.offTab) (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
  let ok := ZFSet.sep (fun z ↦ ∃ α ∈ aleph1In M.carrier, ∃ i ∈ aleph1In M.carrier,
    z = ZFSet.pair α i ∧ (∀ j ∈ α, ∀ b ∈ H, ZFSet.pair j b ∈ Q.r → ZFSet.pair i b ∈ Q.tab) ∧
      ∀ j ∈ α, ∀ b ∈ infs M.carrier, ZFSet.pair j b ∈ B → ZFSet.pair i b ∈ Q.tab)
    (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
  have hinn : inn ∈ N := sep_mem_of_definable (by zfdef) (prod_mem h1 h1)
  have hok : ok ∈ N := sep_mem_of_definable (by zfdef) (prod_mem h1 h1)
  have hmi {i j : ZFSet.{u}} : ZFSet.pair i j ∈ inn ↔
      i ∈ aleph1In M.carrier ∧ j ∈ aleph1In M.carrier ∧ Q.Off (apply X j) i := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hi, hj, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩, i, hi,
      j, hj, rfl, _, apply_mem_codomain hXf hj, (hiff hXf hj).mpr rfl,
      Q.mem_offTab.mpr ⟨apply_mem_codomain hXf hj, hi, h⟩⟩⟩
    rintro ⟨-, i, hi, j, hj, h, Y, -, hY, ho⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    obtain rfl := (hiff hXf hj).mp hY
    exact ⟨hi, hj, (Q.mem_offTab.mp ho).2.2⟩
  have hmo {α i : ZFSet.{u}} : ZFSet.pair α i ∈ ok ↔
      α ∈ aleph1In M.carrier ∧ i ∈ aleph1In M.carrier ∧
        (∀ j ∈ α, apply Q.r j ∈ U → apply Q.r j ∈ apply Q.k i) ∧
          ∀ j ∈ α, apply B j ∈ apply Q.k i := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hα, hi, h, h'⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hi⟩, α,
      hα, i, hi, rfl, fun j hj b hb hjb ↦ ?_, fun j hj b hb hjb ↦ ?_⟩⟩
    · rintro ⟨-, α, hα, i, hi, h, hr, hB'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      have hα1 := isOrdinal_aleph1In.isTransitive _ hα
      exact ⟨hα, hi, fun j hj hjU ↦ (Q.mem_tab.mp (hr j hj _ ((hH _).mpr hjU)
        ((hiff Q.r_func (hα1 hj)).mpr rfl))).2, fun j hj ↦ (Q.mem_tab.mp (hB' j hj _
          (apply_mem_codomain hBf (hα1 hj)) ((hiff hBf (hα1 hj)).mpr rfl))).2⟩
    · have hj1 := isOrdinal_aleph1In.isTransitive _ hα hj
      obtain rfl := (hiff Q.r_func hj1).mp hjb
      exact Q.mem_tab.mpr ⟨hi, h j hj ((hH _).mp hb)⟩
    · have hj1 := isOrdinal_aleph1In.isTransitive _ hα hj
      obtain rfl := (hiff hBf hj1).mp hjb
      exact Q.mem_tab.mpr ⟨hi, h' j hj⟩
  refine ⟨{
    S := b3SouslinTreePoset T hTN hT'
    small := ?_
    ccc := b3SouslinTreePoset_hasCCC T hTN hT'
    inn := inn
    inn_mem := hinn
    inn_refl := fun x hx ↦ ?_
    ok := ok
    ok_mem := hok
    ok_anti := fun α β x hαβ hα _ h ↦ ?_
    ok_ex := fun α hα ↦ ?_
    key := fun Y hY ↦ ?_ }, rfl, X, hX, B, hB, hXf, hBf, fun j hj ↦ (hXB j hj).2.2,
    fun i j h ↦ (hmi.mp h).2.2, fun α i h ↦ (hmo.mp h).2.2.2⟩
  · refine hered_of_subset hTN (fun t ht ↦ ?_) (SplittingColumns.souslinTree_small hTN hT')
    obtain ⟨α, hα, htf⟩ := hT'.1 t ht
    exact hered_subset (hered_prod (hered_trans aleph1_mem_hered hα) (omega_sub_hered 2))
      (trans hTN ht) htf.1
  · rw [he1] at hx
    exact hmi.mpr ⟨hx, hx, (hXB x hx).1⟩
  · rw [he1] at hα
    obtain ⟨-, hx, h, h'⟩ := hmo.mp h
    exact hmo.mpr ⟨hα, hx, fun j hj ↦ h j (hαβ hj), fun j hj ↦ h' j (hαβ hj)⟩
  · rw [he1] at hα ⊢
    obtain ⟨x, hx, h⟩ := Q.exists_admissible hU hB hBf (fun j hj ↦ (hXB j hj).2.1) hα
    exact ⟨x, hx, hmo.mpr ⟨hα, hx, h⟩⟩
  -- positive sets
  obtain ⟨γ, hγ, h⟩ := Q.key hTM hT hU hno hY
  refine ⟨γ, he1 ▸ hγ, fun t ht x hx hxγ hxt ↦ ?_⟩
  obtain ⟨-, hx, hxγ, -⟩ := hmo.mp hxγ
  obtain ⟨t', ht', htt, c, hc, hcc, hc1, hcY, i, hi1, hiU, hcl⟩ := h t ht x hx hxγ hxt
  have hso := isOrdinal_aleph1In (M := M.carrier)
  refine ⟨t', ht', hle.mpr ⟨ht', ht, htt⟩, c, hc, insert i i,
    he1 ▸ isLimitOrdinal_aleph1In.2.2 i hi1, hcc, he1.symm ▸ hc1,
      fun y hy ↦ ?_, fun x hx hxi J hJ hJx ↦ ?_⟩
  · obtain ⟨s, hs, hst, h⟩ := hcY y hy
    exact ⟨s, hs, hle.mpr ⟨ht', hs, hst⟩, h⟩
  obtain ⟨-, hx, hxi, -⟩ := hmo.mp hxi
  obtain ⟨W, hW, hWx, hWJ⟩ := Q.exists_off_finite hx ((mem_fins.mp hJ).2.insert x) ⟨x, .inl rfl⟩
    (F := apply X) (fun j hj ↦ by
      rcases hj with rfl | hj
      exacts [apply_mem_codomain hXf hx, apply_mem_codomain hXf (hmi.mp (hJx j hj)).2.1])
    fun j hj ↦ by
      rcases hj with rfl | hj
      exacts [(hXB _ hx).1, (hmi.mp (hJx j hj)).2.2]
  obtain ⟨y, hy, hWy⟩ := Q.exists_mem_of_inCl hc1 hcl hx (hxi i (ZFSet.mem_insert _ _) hiU) hW hWx
  refine ⟨y, hy, fun j hj ↦ ?_⟩
  have hj1 := (hmi.mp (hJx j hj)).2.1
  exact hmi.mpr ⟨hc1 hy, hj1, hWy.mono Q (hc1 hy) hW (apply_mem_codomain hXf hj1)
    (hWJ j (.inr hj))⟩

end Points

end TopologyByExample.SymmetricSystems
