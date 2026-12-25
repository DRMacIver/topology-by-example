/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeStep
public import TopologyByExample.Forcing.CaptureWideModels.IndExtBase

/-!
# Statements 2 & 3 (`IndGenAt`, `ElemExtAt`) for Case 1 `S` steps

Completes the Case 1 Souslin-tree (`S`) successor step `δ → insert δ δ` on
`IndGenAt` and `ElemExtAt` with the **same** forbidden vertex set `V₀' = V₀`:

1. `forcingPoset_ofSub`, `forcesEq_ofSub`, `forcesMem_ofSub`,
   `definable3_forcesMem_ofSub`: lifting `ForcesMem` definability from
   `s.middle.carrier` to any transitive extension `W ⊇ s.middle.carrier`.
2. `mem_region_up`: upward closure of tree regions under `down`.
3. `treeBranchNodes`, `treeBranchNodes_exists_level`, `treeBranchNodes_common`:
   the node set `b_K` of the generic branch determined by `K`.
4. `coupleTreeFilter`, `coupleTreeFilter_mem_ext`,
   `coupleTreeFilter_matchesBase`, `coupleTreeFilter_isElemGeneric`,
   `coupleTreeFilter_extendsElem`: coupling any `N`-generic prefix filter `G_x`
   with `b_K ∩ N`.
5. `indGenAt_tree_step` and `elemExtAt_tree_step`: preserving `IndGenAt` and
   `ElemExtAt` with `V₀' = V₀`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBranch
open CreatureQSet TagPartition ZFFormula CaptureGuides

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Lifting `ForcesMem` definability to a transitive extension -/

/-- Lift a forcing poset `P` on `M` to any transitive extension `W` containing
`P.P`, `P.le`, and `P.one`. -/
@[nolint defsWithUnderscore]
def forcingPoset_ofSub {M W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel W]
    (P : ForcingPoset M) (hPm : P.P ∈ W) (hLm : P.le ∈ W) (h1m : P.one ∈ W) :
    ForcingPoset W :=
  { P := P.P
    le := P.le
    one := P.one
    P_mem := hPm
    le_mem := hLm
    one_mem := h1m
    one_mem_P := P.one_mem_P
    le_subset := P.le_subset
    le_refl := P.le_refl
    le_trans := P.le_trans
    le_one := P.le_one }

/-- `ForcesEq` is invariant under lifting a forcing poset to a transitive extension. -/
theorem forcesEq_ofSub {M W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel W]
    (P : ForcingPoset M) (hPm : P.P ∈ W) (hLm : P.le ∈ W) (h1m : P.one ∈ W)
    {p a b : ZFSet.{u}} :
    ForcesEq (forcingPoset_ofSub P hPm hLm h1m) p a b ↔ ForcesEq P p a b := by
  let PW := forcingPoset_ofSub P hPm hLm h1m
  induction hr : a.rank using WellFoundedLT.induction generalizing p a b with
  | ind α ih =>
    rw [forcesEq_iff PW, forcesEq_iff P]
    refine and_congr_right fun _ ↦ and_congr ?_ ?_
    · refine forall₂_congr fun π s ↦ imp_congr_right fun hπs ↦
        imp_congr_right fun _ ↦ forall₂_congr fun q _ ↦ imp_congr_right fun _ ↦
        imp_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ exists_congr fun ρ ↦ exists_congr fun t ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
      exact ih π.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨s, hπs⟩)) rfl
    · refine forall₂_congr fun ρ t ↦ imp_congr_right fun _ ↦
        imp_congr_right fun _ ↦ forall₂_congr fun q _ ↦ imp_congr_right fun _ ↦
        imp_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ exists_congr fun π ↦ exists_congr fun s ↦
        and_congr_right fun hπs ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
      exact ih π.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨s, hπs⟩)) rfl

/-- `ForcesMem` is invariant under lifting a forcing poset to a transitive extension. -/
theorem forcesMem_ofSub {M W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel W]
    (P : ForcingPoset M) (hPm : P.P ∈ W) (hLm : P.le ∈ W) (h1m : P.one ∈ W)
    {p σ τ : ZFSet.{u}} :
    ForcesMem (forcingPoset_ofSub P hPm hLm h1m) p σ τ ↔ ForcesMem P p σ τ := by
  unfold ForcesMem
  refine and_congr_right fun _ ↦ forall₂_congr fun q _ ↦ imp_congr_right fun _ ↦
    exists_congr fun r ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun ρ ↦ exists_congr fun t ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦
    forcesEq_ofSub P hPm hLm h1m

/-- `ForcesMem P` is `Definable3 W` in any transitive extension `W` containing
`P.P`, `P.le`, and `P.one`. -/
theorem definable3_forcesMem_ofSub {M W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel W]
    (P : ForcingPoset M) (hPm : P.P ∈ W) (hLm : P.le ∈ W) (h1m : P.one ∈ W) :
    Definable3 W (fun p σ τ ↦ ForcesMem P p σ τ) :=
  (definable3_forcesMem (forcingPoset_ofSub P hPm hLm h1m)).of_iff fun _ _ ↦
    forcesMem_ofSub P hPm hLm h1m

/-! ### 2. Upward closure of tree regions and elementary formula helpers -/

/-- Every tree region `R` is upward closed under `down π`. -/
theorem mem_region_up {W : Set ZFSet.{u}} [TransitiveModel W]
    {Ω π R α₁ k₁ γ m : ZFSet.{u}}
    (hL : Levels W Ω π) (hR : CaptureBranch.Region Ω π R)
    (hα₁ : α₁ ∈ Ω) (hk₁ : k₁ ∈ ZFSet.omega.{u})
    (hγ : γ ∈ Ω) (hm : m ∈ ZFSet.omega.{u})
    (hle : α₁ ⊆ γ) (hd : down π γ α₁ m = k₁)
    (hmem : ZFSet.pair α₁ k₁ ∈ R) :
    ZFSet.pair γ m ∈ R := by
  obtain ⟨β, hβ, -, hfrom⟩ := hR
  obtain ⟨hβα, hβm⟩ := (hfrom α₁ hα₁ k₁ hk₁).mp hmem
  exact (hfrom γ hγ m hm).mpr
    ⟨hβα.trans hle, by rw [← hL.comp γ hγ α₁ hα₁ β hβ hβα hle m hm, hd]; exact hβm⟩

/-! ### 3. Node set `b_K` of the generic branch and `coupleTreeFilter` -/

/-- Node set of the generic branch determined by a `CaptureBranch.order`-generic
filter `K` on `Ω = aleph1In s.middle.carrier`. -/
def treeBranchNodes (Ω π : ZFSet.{u}) (K : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { node | node ∈ nodes Ω ∧ ∃ α ∈ Ω, ∃ k ∈ ZFSet.omega.{u},
      node = ZFSet.pair α k ∧ cone Ω π α k ∈ K }

/-- Every level `α ∈ Ω` contains a node in `treeBranchNodes Ω π K`. -/
theorem treeBranchNodes_exists_level {W : Set ZFSet.{u}} [TransitiveModel W]
    {Ω π : ZFSet.{u}} (L : Levels W Ω π) {K : Set ZFSet.{u}}
    (hK : IsGeneric (CaptureBranch.order L) K) {α : ZFSet.{u}} (hα : α ∈ Ω) :
    ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair α k ∈ treeBranchNodes Ω π K := by
  obtain ⟨k, hk, hck⟩ := generic_cone L hK hα
  exact ⟨k, hk, node_iff.mpr ⟨hα, hk⟩, α, hα, k, hk, rfl, hck⟩

/-- Any two nodes in `treeBranchNodes Ω π K` share a common cone in `K` above both. -/
theorem treeBranchNodes_common {W : Set ZFSet.{u}} [TransitiveModel W]
    {Ω π : ZFSet.{u}} (L : Levels W Ω π) {K : Set ZFSet.{u}}
    (hK : IsGeneric (CaptureBranch.order L) K)
    {s₁ s₂ : ZFSet.{u}} (h1 : s₁ ∈ treeBranchNodes Ω π K) (h2 : s₂ ∈ treeBranchNodes Ω π K) :
    ∃ α ∈ Ω, ∃ k ∈ ZFSet.omega.{u}, cone Ω π α k ∈ K ∧
      ∀ β₁ l₁ β₂ l₂, s₁ = ZFSet.pair β₁ l₁ → s₂ = ZFSet.pair β₂ l₂ →
        β₁ ⊆ α ∧ β₂ ⊆ α ∧ down π α β₁ k = l₁ ∧ down π α β₂ k = l₂ := by
  obtain ⟨_, α₁, hα₁, k₁, hk₁, rfl, hc₁⟩ := h1
  obtain ⟨_, α₂, hα₂, k₂, hk₂, rfl, hc₂⟩ := h2
  obtain ⟨γ, hγ, hγ1, hγ2⟩ := L.two hα₁ hα₂
  obtain ⟨m, hm, hcm⟩ := generic_cone L hK hγ
  have hcompat : ∀ {β l}, β ∈ Ω → l ∈ ZFSet.omega.{u} → cone Ω π β l ∈ K → β ⊆ γ →
      down π γ β m = l := by
    intro β l hβ hl hcb hβγ
    obtain ⟨W', hW', hW'm, hW'b⟩ := hK.directed hcm hcb
    obtain ⟨ρ, hρ, t, ht, hρm⟩ := exists_cone L (hK.subset hW')
    have hρ1 := ((le_order L).mp (hρm.trans hW'm)).2.2
    have hρ2 := ((le_order L).mp (hρm.trans hW'b)).2.2
    have hd1 : down π ρ γ t = m := (mem_cone.mp (hρ1 (mem_cone.mpr
      ⟨hρ, ht, fun _ h ↦ h, L.refl ρ hρ t ht⟩))).2.2.2
    have hγρ : γ ⊆ ρ := (mem_cone.mp (hρ1 (mem_cone.mpr
      ⟨hρ, ht, fun _ h ↦ h, L.refl ρ hρ t ht⟩))).2.2.1
    have hd2 : down π ρ β t = l := (mem_cone.mp (hρ2 (mem_cone.mpr
      ⟨hρ, ht, fun _ h ↦ h, L.refl ρ hρ t ht⟩))).2.2.2
    rw [← hd1, ← hd2]
    exact L.comp ρ hρ γ hγ β hβ hβγ hγρ t ht
  refine ⟨γ, hγ, m, hm, hcm, fun β₁ l₁ β₂ l₂ e₁ e₂ ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e₁
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e₂
  exact ⟨hγ1, hγ2, hcompat hα₁ hk₁ hc₁ hγ1, hcompat hα₂ hk₂ hc₂ hγ2⟩

/-- The coupled filter on `(S'.iters n).poset` over `N` combining an `N`-generic
prefix filter `G_x` on `(S.iters n).poset` with `b_K ∩ N`. -/
def coupleTreeFilter (S : RemapStageData s c P_tag δ)
    (S' : RemapStageData s c P_tag (insert δ δ))
    (X : ℕ → ZFSet.{u}) (n : ℕ) (N : ZFSet.{u})
    (G_x : Set ZFSet.{u}) (b_K : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { p | p ∈ (S'.iters n).poset.P ∧ p ∈ N ∧
    ∃ a u, p = ZFSet.pair a u ∧
      ZFSet.pair a (restrict u δ) ∈ G_x ∧
      (δ ∈ dom u → ∃ node ∈ b_K, node ∈ N ∧ ∃ r ∈ G_x,
        ForcesMem (normPoset (S.iters n).poset)
          (normElem (S.iters n).poset.one r)
          (check (normPoset (S.iters n).poset).one node)
          (apply (X n) (apply u δ))) }

/-- Membership of `coupleTreeFilter` in any transitive extension containing
`G_x`, `b_K`, `N`, `X n`, and `(S'.iters n).poset`. -/
theorem coupleTreeFilter_mem_ext (S : RemapStageData s c P_tag δ)
    (S' : RemapStageData s c P_tag (insert δ δ))
    (X : ℕ → ZFSet.{u}) (n : ℕ) {N : ZFSet.{u}}
    {G_x b_K : Set ZFSet.{u}} {W : Set ZFSet.{u}} [TransitiveModel W]
    (hPm : (S'.iters n).poset.P ∈ W) (hNm : N ∈ W)
    (hBPm : (extraZeroLift s c n).P ∈ W) (hpoolm : s.base.pool (insert δ δ) ∈ W)
    (hδW : δ ∈ W) (hXm : X n ∈ W)
    (hS_Pm : (S.iters n).poset.P ∈ W) (hS_lm : (S.iters n).poset.le ∈ W)
    (hS_1m : (S.iters n).poset.one ∈ W)
    (hPNm : (normPoset (S.iters n).poset).P ∈ W)
    (hPNlm : (normPoset (S.iters n).poset).le ∈ W)
    (hGx_m : ∃ g ∈ W, ∀ p, p ∈ G_x ↔ p ∈ g)
    (hbK_m : ∃ b ∈ W, ∀ node, node ∈ b_K ↔ node ∈ b) :
    ∃ g' ∈ W, ∀ p, p ∈ coupleTreeFilter S S' X n N G_x b_K ↔ p ∈ g' := by
  obtain ⟨g, hgW, hg⟩ := hGx_m
  obtain ⟨b, hbW, hb⟩ := hbK_m
  have _ := hS_Pm; have _ := hS_lm; have _ := hS_1m
  have h1PN : (normPoset (S.iters n).poset).one = ∅ := normPoset_one _
  have hres_d : Definable2 W fun ur u ↦ ur = restrict u δ := by
    have hd : Definable2 W fun ur u ↦ ∀ z ∈ W,
        z ∈ ur ↔ z ∈ u ∧ ∃ l ∈ δ, ∃ y ∈ W, z = ZFSet.pair l y := by zfdef
    exact hd.of_iff fun ρ hρ ↦ by
      have hrm := restrict_mem (hρ 1) hδW
      dsimp only; rw [internal_ext (hρ 0) hrm]
      exact forall₂_congr fun z _ ↦ iff_congr Iff.rfl (by
        rw [mem_restrict]
        exact and_congr_right fun hzu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
          exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he, fun he ↦
            ⟨TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨l, he ▸ hzu⟩), he⟩⟩)
  have hdom_d : Definable1 W fun u ↦ δ ∈ dom u := by
    have hd : Definable1 W fun u ↦ ∃ y ∈ W, ZFSet.pair δ y ∈ u := by zfdef
    exact hd.of_iff fun ρ hρ ↦
      ⟨fun ⟨y, _, hy⟩ ↦ mem_dom.mpr ⟨y, hy⟩,
       fun h ↦ by
         obtain ⟨y, hy⟩ := mem_dom.mp h
         exact ⟨y, TransitiveModel.trans (ran_mem (hρ 0)) (mem_ran.mpr ⟨δ, hy⟩), hy⟩⟩
  have hne_d : Definable2 W fun x p ↦ x = normElem (S.iters n).poset.one p := by
    have _ : (∅ : ZFSet.{u}) ∈ W := empty_mem W
    have hsing : Definable2 W fun x p ↦ ∀ z ∈ W, z ∈ x ↔ z = p := by zfdef
    have hd : Definable2 W fun x p ↦
        (p = (S.iters n).poset.one ∧ x = ∅) ∨
        (p ≠ (S.iters n).poset.one ∧ ∀ z ∈ W, z ∈ x ↔ z = p) := by zfdef [hsing]
    exact hd.of_iff fun ρ hρ ↦ by
      have hs_iff : (∀ z ∈ W, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} := by
        constructor
        · intro h; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ W
          · rw [ZFSet.mem_singleton]; exact h z hz
          · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
              fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩
        · intro he z _; rw [he, ZFSet.mem_singleton]
      change (_ ∨ _) ↔ ρ 0 = normElem (S.iters n).poset.one (ρ 1)
      unfold normElem
      by_cases h1 : ρ 1 = (S.iters n).poset.one
      · simp [h1]
      · simp [h1, hs_iff]
  have hchk_d : Definable2 W fun y x ↦ y = check (normPoset (S.iters n).poset).one x := by
    rw [h1PN]
    exact (definable2_check (empty_mem W)).reindex (fun | 0 => 1 | 1 => 0 | k => k)
  have hfm_d : Definable3 W fun q σ t ↦ ForcesMem (normPoset (S.iters n).poset) q σ t :=
    definable3_forcesMem_ofSub (normPoset (S.iters n).poset) hPNm hPNlm (h1PN ▸ empty_mem W)
  let g' := ZFSet.sep (fun p ↦ p ∈ N ∧ ∃ a ∈ (extraZeroLift s c n).P,
    ∃ u ∈ s.base.pool (insert δ δ), p = ZFSet.pair a u ∧
      (∃ ur ∈ W, ur = restrict u δ ∧ ZFSet.pair a ur ∈ g) ∧
      (δ ∈ dom u → ∃ node ∈ b, node ∈ N ∧ ∃ r ∈ g,
        ∃ q ∈ (normPoset (S.iters n).poset).P,
          q = normElem (S.iters n).poset.one r ∧
        ∃ ck ∈ W, ck = check (normPoset (S.iters n).poset).one node ∧
        ∃ t ∈ W, t = apply (X n) (apply u δ) ∧
          ForcesMem (normPoset (S.iters n).poset) q ck t)) (S'.iters n).poset.P
  have hg'_m : g' ∈ W := sep_mem_of_definable
    (by zfdef [hres_d, hdom_d, hne_d, hchk_d, hfm_d, def_app, app_mem]) hPm
  refine ⟨g', hg'_m, fun p ↦ ?_⟩
  simp only [coupleTreeFilter, g', Set.mem_ofPred_eq, ZFSet.mem_sep]
  refine and_congr_right fun hpP ↦ and_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨a, u, rfl, hgx, hhit⟩
    obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp hpP
    refine ⟨a, ha, u, hu, rfl,
      ⟨restrict u δ, restrict_mem (TransitiveModel.trans hpoolm hu) hδW, rfl, (hg _).mp hgx⟩,
      fun hδu ↦ ?_⟩
    obtain ⟨node, hnb, hnN, r, hrg, hfm⟩ := hhit hδu
    have hrP : r ∈ (S.iters n).poset.P := hfm.1 |> fun h ↦ by
      obtain ⟨r', hr', he⟩ := mem_normDom.mp h
      exact (normElem_inj he).symm ▸ hr'
    exact ⟨node, (hb _).mp hnb, hnN, r, (hg _).mp hrg,
      _, mem_normDom.mpr ⟨r, hrP, rfl⟩, rfl,
      _, check_mem (h1PN ▸ empty_mem W) (TransitiveModel.trans hbW ((hb _).mp hnb)), rfl,
      _, apply_mem hXm (apply_mem (TransitiveModel.trans hpoolm hu) hδW), rfl, hfm⟩
  · rintro ⟨a, _, u, _, rfl, ⟨ur, _, hreq, hgx⟩, hhit⟩
    refine ⟨a, u, rfl, (hg _).mpr (hreq ▸ hgx), fun hδu ↦ ?_⟩
    obtain ⟨node, hnb, hnN, r, hrg, _, _, hq, _, _, hck, _, _, ht, hfm⟩ := hhit hδu
    exact ⟨node, (hb _).mpr hnb, hnN, r, (hg _).mpr hrg, by rwa [← hq, ← hck, ← ht]⟩

/-- `coupleTreeFilter` matches `On (zfNat n) x` on base conditions whenever `G_x` does. -/
theorem coupleTreeFilter_matchesBase (S : RemapStageData s c P_tag δ)
    (S' : RemapStageData s c P_tag (insert δ δ))
    (X : ℕ → ZFSet.{u}) (n : ℕ) {N x : ZFSet.{u}}
    {G_x b_K : Set ZFSet.{u}}
    (hmb : MatchesBase S n N x G_x)
    (h0_pool_d : (∅ : ZFSet.{u}) ∈ s.base.pool (insert δ δ))
    (hpairN : ∀ a ∈ N, ZFSet.pair a ∅ ∈ N) :
    MatchesBase S' n N x (coupleTreeFilter S S' X n N G_x b_K) := by
  intro a ha haN
  have hre : restrict (∅ : ZFSet.{u}) δ = ∅ := by ext z; simp [mem_restrict]
  have hnd : δ ∉ dom (∅ : ZFSet.{u}) := fun h ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp h; exact ZFSet.notMem_empty _ hy
  rw [← hmb a ha haN]
  constructor
  · rintro ⟨_, _, a', u', he, hgx, -⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rwa [hre] at hgx
  · intro hgx
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool_d⟩, hpairN a haN, a, ∅, rfl, by rwa [hre],
      fun h ↦ (hnd h).elim⟩

end TopologyByExample.Forcing.CaptureWideModels
