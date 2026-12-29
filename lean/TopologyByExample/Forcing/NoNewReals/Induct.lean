/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Limit

/-!
# Iterations with uniform extensions of filters add no reals

By induction on the length, filters have uniform extensions between any two stages of an iteration
satisfying the fusion hypotheses. The stages add no countable subsets of sets of the ground
model. In particular this applies to the iteration of the tree poset.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter PPointLimit TreePoset

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {θ θ₀ K X Z n a b c f o p q r : ZFSet.{u}}

/-- Construct a tower above a specified first model. Include an additional set of
allowed filters in the common parameters of the tower. -/
theorem tower_with {T : ZFSet.{u}} (hS : ChainIter S o) (hbase : Params S o θ₀ K)
    (hf : ∀ c (hc : c ∈ κ), ExtendsAt S o θ₀ K hc) (ht : T ∈ M.carrier) :
    ∃ θ X n, CtxWith S o θ₀ θ K X n T := by
  have hK := hbase.model
  have hPw := powersetIn_mem (M := M.carrier) (full S).P_mem
  have hKM := hK.elem.1
  have hc : powersetIn M.carrier (ZFSet.prod K (finSubsetsIn M.carrier (ZFSet.prod K
      (binPairs M.carrier)))) ∈ M.carrier :=
    powersetIn_mem (prod_mem hKM (finSubsetsIn_mem (prod_mem hKM binPairs_mem)))
  obtain ⟨θ, X, hX, hXl⟩ := exists_model_list (V := M.carrier) [(full S).P, (full S).le,
    powersetIn M.carrier (full S).P, o, K, binPairs M.carrier, powersetIn M.carrier K,
      powersetIn M.carrier (ZFSet.prod K (finSubsetsIn M.carrier (ZFSet.prod K
        (binPairs M.carrier)))), T] (by
          simp [(full S).P_mem, (full S).le_mem, hPw, hS.top.mem, hKM, binPairs_mem,
            powersetIn_mem hKM, hc, ht])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hXl
  obtain ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈, h₉⟩ := hXl
  obtain ⟨m, hm⟩ := exists_tower hX.mem hX.regular hX.large
    (succ_ordinal_mem (succ_ordinal_mem S.κ_mem))
    (ZFSet.isOrdinal_succ (ZFSet.isOrdinal_succ S.κ_ord)) hKM hK.elem.2.1
    (hX.hered h₅) hX.elem.1 hX.elem.2.1 hX.elem.2.2.1
  obtain ⟨n, hn⟩ := PairTower.of_tower S.κ_mem S.κ_ord hK h₅ hm
  exact ⟨θ, X, n, ⟨hS, hf, hbase, hn, h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈⟩, h₉⟩

/-- Towers exist, with given parameters in the first submodel. -/
theorem exists_ctx (hS : FusionIter S o) (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ M.carrier) :
    ∃ θ₀ θ K X n, Ctx S o θ₀ θ K X n ∧ ∀ x ∈ l, x ∈ K := by
  have hPw := powersetIn_mem (M := M.carrier) (full S).P_mem
  obtain ⟨θ₀, K, hK, hKl, hf⟩ := hS.setup ([(full S).P, (full S).le,
    powersetIn M.carrier (full S).P, o, binPairs M.carrier] ++ l) (by
      intro x hx
      rcases List.mem_append.mp hx with hx | hx
      · simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl | rfl | rfl
        exacts [(full S).P_mem, (full S).le_mem, hPw, hS.top.mem, binPairs_mem]
      · exact hl x hx)
  have hbase : Params S o θ₀ K :=
    ⟨hK, hKl _ (by simp), hKl _ (by simp), hK.hered (hKl _ (by simp)),
      hKl _ (by simp), hKl _ (by simp)⟩
  obtain ⟨θ, X, n, hctx⟩ := tower_with hS.toChainIter hbase hf (powersetIn_mem hK.elem.1)
  exact ⟨θ₀, θ, K, X, n, hctx.toCtx, fun x hx ↦ hKl x (List.mem_append.mpr (.inr hx))⟩

/-- The unique filter on the empty stage and its suitable lower bound. -/
theorem Ctx.initial (hC : Ctx S o θ₀ θ K X n) (h0K : ∅ ∈ K) (a : ZFSet.{u}) :
    Filt S K ∅ {∅} ∧ InTower n ∅ {∅} ∧ (∀ p, restrict p ∅ ∈ ({∅} : ZFSet.{u})) ∧
      Suit S n ∅ a {∅} ∅ := by
  have hone : (∅ : ZFSet.{u}) ∈ (full S).P := (full S).one_mem_P
  have hd0 (y : ZFSet.{u}) : dom ∅ ⊆ y := fun x hx ↦ by
    obtain ⟨_, h⟩ := mem_dom.mp hx
    exact (ZFSet.notMem_empty _ h).elim
  have hr0 (p : ZFSet.{u}) : restrict p ∅ = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦ by
    obtain ⟨-, y, hy, -⟩ := mem_restrict.mp hx
    exact ZFSet.notMem_empty _ hy
  have he {x} (hx : x ∈ (full S).P) (hd : dom x ⊆ ∅) : x = ∅ := by
    rw [← restrict_self (spec_of hx).2.1 hd, hr0]
  have hs0 {x : ZFSet.{u}} : x ∈ ({∅} : ZFSet.{u}) ↔ x = ∅ := ZFSet.mem_singleton
  have hg : Filt S K ∅ {∅} := by
    refine ⟨fun t ht ↦ ?_, fun t _ t' _ hd hle ↦ hs0.mpr (he hle.mem_right hd),
      fun D _ hDs hDd ↦ ?_⟩
    · rw [hs0.mp ht]
      exact ⟨h0K, hone, hd0 _⟩
    · obtain ⟨d, hd, -⟩ := hDd ∅ hone (hd0 _)
      exact ⟨d, hd, hs0.mpr (he (hDs d hd).1 (hDs d hd).2)⟩
  have hgt : InTower n ∅ {∅} := fun N hN ↦ (hC.params hN).model.finite_mem (hC.K_sub hN h0K)
    ((Set.finite_singleton ∅).subset fun x hx ↦ hs0.mp hx) fun x hx ↦ by
      rw [hs0.mp hx]
      exact hC.K_sub hN h0K
  have hsuit : Suit S n ∅ a {∅} ∅ := by
    refine ⟨hone, hd0 _, fun t ht ↦ by
      rw [hs0.mp ht]
      exact .refl hone, fun ξ N hξ _ _ ↦ ⟨hone, hd0 _,
      fun D _ hDs hDd v hv hvd _ ↦ ?_⟩⟩
    obtain ⟨d, hd, -⟩ := hDd ∅ hone (hd0 _)
    have hd' := he (hDs d hd).1 (hDs d hd).2
    subst hd'
    rw [he hv hvd]
    exact ⟨∅, hd, hC.K_sub hξ h0K, ∅, hone, hd0 _, .refl hone, .refl hone⟩
  exact ⟨hg, hgt, fun _ ↦ hs0.mpr (hr0 _), hsuit⟩

/-- The stage `a` has master conditions if filters have uniform extensions from the first stage to
the stage `a`. -/
theorem hasMasters_of_step (hS : FusionIter S o) (ha : a ∈ insert κ κ)
    (h : ∀ θ₀ θ K X n, Ctx S o θ₀ θ K X n → a ∈ K → ∅ ∈ K → Step S K n ∅ a) :
    HasMasters (csIterPoset M S ha) := by
  intro q hq l hl
  have haM := csIter_mem_M S ha
  have hqM := TransitiveModel.trans (csIterPoset M S ha).P_mem hq
  obtain ⟨hqP, hqa⟩ := (mem_stage ha).mp hq
  obtain ⟨θ₀, θ, K, X, n, hC, hKl⟩ := exists_ctx hS (a :: q :: ∅ :: l) (by
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | rfl | rfl | hx
    exacts [haM, hqM, empty_mem _, hl x hx])
  have haK := hKl a (by simp)
  have hqK := hKl q (by simp)
  have h0K : ∅ ∈ K := hKl ∅ (by simp)
  obtain ⟨hg, hgt, hr0, hsuit⟩ := hC.initial h0K a
  obtain ⟨g, -, hgF, hqg, hu⟩ := h θ₀ θ K X n hC haK h0K {∅} hg hgt q hqK hqP hqa
    (hr0 q) ⟨∅, hsuit⟩
  obtain ⟨r, -, hra, -, hrl⟩ := hu ∅ hsuit.1 hsuit
  refine ⟨θ₀, K, hC.base.model, fun x hx ↦ hKl x (by simp [hx]), r,
    (le_stage ha hra hqa).mpr (hrl q hqg), fun D hD hDs hDd ↦ ?_⟩
  have hm {x} (hx : x ∈ D) := (mem_stage ha).mp (hDs hx)
  obtain ⟨u, hu, hug⟩ := hgF.meets D hD (fun x hx ↦ hm hx) fun x hx hxa ↦ by
    obtain ⟨d, hd, hdx⟩ := hDd x ((mem_stage ha).mpr ⟨hx, hxa⟩)
    exact ⟨d, hd, (le_stage ha (hm hd).2 hxa).mp hdx⟩
  exact ⟨u, hu, (le_stage ha hra (hm hu).2).mpr (hrl u hug)⟩

/-- The first stage is a stage. -/
theorem empty_stage (S : CSIterSpec M κ) : ∅ ∈ insert κ κ :=
  ZFSet.mem_insert_iff.mpr (((ZFSet.isOrdinal_empty.subset_iff_eq_or_mem S.κ_ord).mp
    (ZFSet.empty_subset κ)))

/-- **Uniform extensions** exist between any two stages. -/
theorem FusionIter.step (hS : FusionIter S o) (a : ZFSet.{u}) (ha : a ∈ insert κ κ) :
    ∀ θ₀ θ K X n, Ctx S o θ₀ θ K X n → a ∈ K → ∀ b ∈ K, b ∈ insert κ κ → b ⊆ a →
      Step S K n b a := by
  induction a using ZFSet.inductionOn with
  | h a ih =>
  intro θ₀ θ K X n hC haK b hbK hbκ hba
  have hao := csIter_isOrdinal S ha
  have haκ := stage_subset S ha
  have haI {c} (hc : c ∈ a) : c ∈ insert κ κ := ZFSet.mem_insert_of_mem _ (haκ hc)
  have hbo := csIter_isOrdinal S hbκ
  rcases (hbo.subset_iff_eq_or_mem hao).mp hba with rfl | hba
  · exact hC.step_self haK ha
  by_cases hsucc : ∃ c ∈ a, a = insert c c
  · obtain ⟨c, hcK, hca, hac⟩ := hC.base.model.witness haK (PureDelta0.isSucc 0 1) [a]
      (by simpa using haK) (fun _ _ ↦ Iff.rfl) hsucc
    change a = insert c c at hac
    have hbc : b ⊆ c := by
      rw [hac] at hba
      rcases ZFSet.mem_insert_iff.mp hba with rfl | h
      exacts [fun _ h ↦ h, (hao.mem hca).isTransitive _ h]
    have hstep := ih c hca (haI hca)
    have hnn : NoNew (before S (haκ hca)) := (hasMasters_of_step hS (haI hca)
      fun θ₀ θ K X n hC hcK h0 ↦ hstep θ₀ θ K X n hC hcK ∅ h0 (empty_stage S)
        (ZFSet.empty_subset _)).noNew
    have h₂ := hC.step_succ (haκ hca) hcK hnn
    rw [← hac] at h₂
    exact hC.comp hbK (haI hba) hcK (haI hca) hbc ha (hao.isTransitive _ hca)
      (hstep θ₀ θ K X n hC hcK b hbK hbκ hbc) h₂
  · refine hC.step_limit ha (fun c hc ↦ ?_) (fun c hcK c' hcK' hca hcc hca' ↦
      ih c' hca' (haI hca') θ₀ θ K X n hC hcK' c hcK (haI hca) hcc) hbK hba
    have hs : insert c c ⊆ a := fun x hx ↦ by
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      exacts [hc, hao.isTransitive _ hc hx]
    exact (((ZFSet.isOrdinal_succ (hao.mem hc)).subset_iff_eq_or_mem hao).mp hs).resolve_left
      fun h ↦ hsucc ⟨c, hc, h.symm⟩

/-- Uniform extensions of filters imply that no countable subsets of ground sets are added. -/
theorem FusionIter.noNew (hS : FusionIter S o) (ha : a ∈ insert κ κ) : NoNew (csIterPoset M S ha) :=
  (hasMasters_of_step hS ha fun θ₀ θ K X n hC haK h0 ↦
    hS.step a ha θ₀ θ K X n hC haK ∅ h0 (empty_stage S) (ZFSet.empty_subset _)).noNew

/-- If all first models work, no stationary choice of the first model is needed. -/
theorem ChainIter.fusion_of_steps (hS : ChainIter S o)
    (h : ∀ c (hc : c ∈ κ), ∀ θ K, ExtendsAt S o θ K hc) : FusionIter S o := by
  refine ⟨hS, fun l hl ↦ ?_⟩
  obtain ⟨θ, K, hm, hk⟩ := exists_model_list l hl
  exact ⟨θ, K, hm, hk, fun c hc ↦ h c hc θ K⟩

/-- It also suffices to have the one-model criterion at every step. -/
theorem ChainIter.fusion_of_uniform (hS : ChainIter S o)
    (h : ∀ c (hc : c ∈ κ), ∀ θ K, ExtendsFilters S o θ K hc) : FusionIter S o :=
  hS.fusion_of_steps fun c hc θ K ↦ .inl (h c hc θ K)

/-- In the homogeneous tree iteration, every first model suffices. -/
theorem TreeIter.fusion (hS : TreeIter S o) : FusionIter S o :=
  hS.chainIter.fusion_of_uniform fun c hc _ _ ↦ (hS.stage c).extendsFilters hc

/-- Iterations of the tree poset add no countable subsets of ground sets. -/
theorem TreeIter.noNew (hS : TreeIter S o) (ha : a ∈ insert κ κ) : NoNew (csIterPoset M S ha) :=
  hS.fusion.noNew ha

end TopologyByExample.Forcing.NoNewReals
