/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.TreeLevel
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks
import TopologyByExample.Forcing.TreePoset.Properness

/-!
# Settling families by leaving branches free

Use two tables of finite sets. For the first, limits of the capturing sets
give a good level. Unboundedness at that level must give late limits for
the second table. The master condition then settles the second table.
The tables can agree or record two different tolerances for finite measures.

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

variable {D₀ p₀ : ZFSet.{u}}

/-- Conditions on the two tables used for the tree argument. -/
structure Criteria (V : Set ZFSet.{u}) [TransitiveModel V] (T A D₀ D p : ZFSet.{u}) : Prop where
  /-- The capturing sets for the first table have late limits. -/
  captures : ∀ {a F α s : ZFSet.{u}}, ZFSet.pair a F ∈ conds V → CondLe (ZFSet.pair a F) p →
    α ∈ aleph1In V → (∀ e ∈ a, LevLe e α) → s ∈ fins V → (∀ c ∈ s, Lev c α) →
    Free s a → HasLimits V T (captured V T A D₀ (ZFSet.pair a F) s α)
  /-- Unboundedness for the first table gives late limits for the second. -/
  limits : ∀ {q d t : ZFSet.{u}}, q ∈ conds V → CondLe q p → d ∈ aleph1In V → t ∈ fins V →
    Unbdd V T (ZFSet.sep (Puts (conds V) D₀ q d t) A) →
    HasLimits V T (ZFSet.sep (Puts (conds V) D q d t) A)

/-- Extend a condition in the model, leaving the specified branches free and putting
a member contained in the late neighbourhood into the second family. -/
private theorem exists_put_fam (hK : Model V θ K) (hP : conds V ∈ K) (hTK : T ∈ K)
    (hDK : D ∈ K) (hD₀K : D₀ ∈ K) (hAK : A ∈ K) (hCK : codes V ∈ K)
    (h : IsDenseSystemIn V T) (hC : Criteria V T A D₀ D p₀)
    (hp : p ∈ conds V) (hpK : p ∈ K) (hle : CondLe p p₀)
    (hBf : Set.Finite {x | x ∈ B}) (hB : ∀ d ∈ B, IsBranch V (Model.height V K) d)
    (hBT : ∀ T x, ZFSet.pair T x ∈ B → T ∈ K) (hfree : ∀ a F, p = ZFSet.pair a F → Free B a)
    (hx : x ∈ aleph1In V) (hxK : x ∉ Model.height V K) (hn : n ∈ ZFSet.omega.{u}) :
    ∃ q ∈ conds V, q ∈ K ∧ CondLe q p ∧ (∀ b G, q = ZFSet.pair b G → Free B b) ∧
      ∃ v ∈ A, Near T x n v ∧ ZFSet.pair q v ∈ D := by
  obtain ⟨a, F, rfl⟩ := exists_of_mem_conds hp
  have haK := (hK.unpair hpK).1
  have h1K := hK.aleph1 hP
  have hFK := model_fins_mem hK hP
  have hωK := hK.omega_mem hP
  have hFs := funs_of_branch hB
  have ha := hfree a F rfl
  have hWo := isOrdinal_aleph1In (M := V)
  have ho := hWo.mem hK.height_mem
  obtain ⟨-, -, -, -, α₀, hα₀, hl₀, -⟩ := pair_mem_conds.mp hp
  obtain ⟨α, hαK, hα, hla⟩ := hK.witness h1K (P := fun α ↦ ∀ c ∈ a, LevLe c α)
    (PureDelta0.ball 1 (pureDelta0_levLe 0 1)) [a] (by simpa using haK) (fun _ _ ↦ Iff.rfl)
    ⟨α₀, hα₀, hl₀⟩
  have hαδ := mem_height hαK hα
  let s := cut V B α
  have hsK : s ∈ K := model_cut_mem hK hFs hBf hBT hαK
  have hsa : Free s a := fun c hc e he hec ↦ by
    obtain ⟨-, -, d, hd, hcd⟩ := mem_cut.mp hc
    exact ha d hd e he (hec.trans hcd)
  obtain ⟨d, hdK, hd, hαd, hgood⟩ := hK.witness h1K (P := fun d ↦ α ⊆ d ∧
      GoodLevel V T A D₀ (ZFSet.pair a F) (cut V B α) d)
    ((PureDelta0.subset 1 0).and (.ball 3 ((PureDelta0.ball 0 (pureDelta0_lev 0 2)).imp
      ((pureDelta0_above 0 5).imp (.ball 6 (.bex 8 ((PureDelta0.ball 0
        (delta0_cov 6 14 2 0 15).not).and (pureDelta0_puts 10 11 12 3 2 0))))))))
    [α, aleph1In V, fins V, cut V B α, codes V, A, conds V, D₀, ZFSet.pair a F, T, ZFSet.omega]
    (by simp [hαK, h1K, hFK, model_cut_mem hK hFs hBf hBT hαK, hCK, hAK, hP, hD₀K, hpK, hTK,
      hK.omega_mem hP])
    (fun _ _ ↦ Iff.rfl) (exists_good h (hK.trans hTK) (hK.trans hAK) (hK.trans hD₀K) hp hα
      (cut_mem_fins hFs hBf) (fun c hc ↦ (mem_cut.mp hc).2.1)
      (hC.captures hp hle hα hla (cut_mem_fins hFs hBf)
        (fun c hc ↦ (mem_cut.mp hc).2.1) hsa))
  have hdδ := mem_height hdK hd
  have htK := model_cut_mem hK hFs hBf hBT hdK
  let Y := ZFSet.sep (Puts (conds V) D (ZFSet.pair a F) d (cut V B d)) A
  have hY : Y ∈ K := hK.sep hAK (pureDelta0_puts 1 2 3 4 5 0)
    [conds V, D, ZFSet.pair a F, d, cut V B d] (by simp [hP, hDK, hpK, hdK, htK]) fun _ _ ↦ Iff.rfl
  obtain ⟨v, hv, hvK, hxv⟩ := h.reflect_family hK hTK hY
    (hC.limits hp hle hd (cut_mem_fins hFs hBf) fun c hc ↦ by
      obtain ⟨v, hv, hcv, hput⟩ := hgood _ (cut_mem_fins hFs hBf)
        (fun c hc ↦ (mem_cut.mp hc).2.1) (above_cut hB hαδ hαd) c hc
      exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, hput⟩, hcv⟩) hx hxK hn
  obtain ⟨hv, hput⟩ := ZFSet.mem_sep.mp hv
  obtain ⟨q, hqK, hq, hqp, hqv, b, G, rfl, hbl, hbf⟩ := hK.witness hP
    ((pureDelta0_condLe 0 1).and ((PureDelta0.pair_mem 0 2 3).and (.bex_pair 0
      ((PureDelta0.ball 1 (pureDelta0_levLe 0 7)).and (pureDelta0_free 7 1)))))
    [ZFSet.pair a F, v, D, d, cut V B d] (by simp [hpK, hvK, hDK, hdK, htK])
    (fun _ _ ↦ Iff.rfl) hput
  refine ⟨_, hq, hqK, hqp, fun b' G' he ↦ ?_, v, hv, hxv, hqv⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  intro c hc e he hec
  obtain ⟨c', hc', hcc⟩ := (hB c hc).exists_cut hc hdδ
  exact hbf c' hc' e he (nodeLe_of_level hFs hc hec hcc (hbl e he) (mem_cut.mp hc').2.1)

/-- A master condition settling the second table. -/
theorem Criteria.settle (hC : Criteria V T A D₀ D p) (hT : T ∈ V) (h : IsDenseSystemIn V T)
    (hA : A ∈ V) (hD₀ : D₀ ∈ V) (hD : IsFamily (treePoset V) A D) (hp : p ∈ conds V) :
    ∃ q, (treePoset V).Le q p ∧ ∃ β ∈ aleph1In V, SettledFam T (treePoset V) A D q β := by
  have hDV := hD.mem
  have hpV := trans conds_mem hp
  have h1 := aleph1In_mem (M := V)
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := V) [conds V, T, D, D₀, p, A, codes V]
    (by simp [conds_mem, hT, hpV, hDV, hD₀, hA, codes_mem])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hPK, hTK, hDK, hD₀K, hpK, hAK, hCK⟩ := hk
  obtain ⟨e, he, x, m, hx, hxe, β, hβ, hcl⟩ := h.exists_list hT hK.height_mem
  -- a natural number stands for the neighbourhood with this index
  let R (z q : ZFSet.{u}) : Prop := z ∈ ZFSet.omega.{u} → CondLe q p →
    ∀ y ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair z (ZFSet.pair y n) ∈ e →
      ∃ v ∈ A, Near T y n v ∧ ZFSet.pair q v ∈ D
  have hcle : Definable2 V CondLe :=
    ((pureDelta0_condLe 0 1).toDefinable2 (M := V) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl
  have hnb := definable_near hT
  let E := ZFSet.pairSep R K (conds V)
  have hKV := hK.elem.1
  have hE : E ∈ V := pairSep_mem (by unfold R; zfdef [hcle, hnb]) hKV conds_mem
  have hEh : Handles (treePoset V) K E := fun z hz a F B hs ↦ by
    by_cases hno : ∃ b G, ZFSet.pair (ZFSet.pair b G) B ∈ stages (treePoset V) K
        (Model.height V K) ∧
        CondLe (ZFSet.pair b G) (ZFSet.pair a F) ∧ CondLe (ZFSet.pair b G) p ∧ z ∈ ZFSet.omega
    · obtain ⟨b, G, hs', hle, hbp, hzω⟩ := hno
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hzω
      obtain ⟨⟨hq, hqK⟩, ⟨hBs, hBf⟩, hB, hfr⟩ := (mem_stages hKV).mp hs'
      obtain ⟨r, hr, hrK, hrq, hrB, v, hv, hxv, hrv⟩ := exists_put_fam hK hPK hTK hDK hD₀K
        hAK hCK h hC hq hqK hbp hBf hB
        (fun T x hx ↦ (ZFSet.pair_mem_prod.mp (hBs hx)).1) (fun a' F' he ↦ by
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact hfr) (hx j).1 (hx j).2 (zfNat_mem_omega (m j))
      obtain ⟨c, H, rfl⟩ := exists_of_mem_conds hr
      refine ⟨c, H, (mem_stages hKV).mpr ⟨⟨hr, hrK⟩, ⟨hBs, hBf⟩, hB, hrB c H rfl⟩, hrq.trans hle,
        pair_mem_pairSep.mpr ⟨hz, hr, fun _ _ y _ n _ hj ↦ ?_⟩⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hxe j _).mp hj)
      exact ⟨v, hv, hxv, hrv⟩
    · have hr := ((mem_stages hKV).mp hs).1.1
      have hle := (le_iff.mp ((treePoset V).le_refl _ hr)).2.2
      refine ⟨a, F, hs, hle, pair_mem_pairSep.mpr ⟨hz, hr, fun hzω hp' ↦ ?_⟩⟩
      exact (hno ⟨a, F, hs, hle, hp', hzω⟩).elim
  obtain ⟨i, I, hI⟩ := IsoPair.refl hK.mem hK.regular hK.large hK.elem
  obtain ⟨r, rfl, hr, hrE, q, hq⟩ := exists_master_of_handles I hPK (hI _ hPK) hE hEh hp hpK
  refine ⟨q, (hq 0).1, β, hβ, fun a ha hβa n hn s hs hsq ↦ ?_⟩
  obtain ⟨j, hj⟩ := hcl a ha hβa n hn
  have hjK : zfNat j ∈ K :=
    hK.countable_subset (hK.omega_mem hPK) isCountableIn_omega (zfNat_mem_omega j)
  obtain ⟨k, hk⟩ := hrE _ hjK
  obtain ⟨-, -, hR⟩ := pair_mem_pairSep.mp hk
  have hkp : CondLe (r k) (r 0) := by
    clear hk hR
    induction k with
    | zero => exact (le_iff.mp ((treePoset V).le_refl _ hp)).2.2
    | succ k ih => exact (le_iff.mp (hr k).2).2.2.trans ih
  obtain ⟨v, hv, hxv, hrv⟩ := hR (zfNat_mem_omega j) hkp _ (hx j).1 _
    (zfNat_mem_omega (m j)) ((hxe j _).mpr rfl)
  exact ⟨s, hs, .refl hs, v, hv, fun b hb ↦ hj b (hxv b hb), hD.down hrv (hsq.trans (hq k).1)⟩

end TreeStep

end TopologyByExample.Forcing.SubOstaszewski
