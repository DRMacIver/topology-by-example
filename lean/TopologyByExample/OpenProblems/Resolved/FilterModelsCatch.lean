/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsIterand
public import TopologyByExample.OpenProblems.Resolved.FilterModelsReal
public import TopologyByExample.Forcing.ProperIteration.Stages
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.Succ
import TopologyByExample.Forcing.TowerAutomorphisms.Names
import TopologyByExample.Forcing.TreePoset.Stage
import all TopologyByExample.Forcing.TreePoset.Stage
import TopologyByExample.Forcing.Cardinals.FiniteSequences

/-!
# Meeting all almost disjoint families in the iteration

Consider the countable support iteration of length `ω₂` of the forcing with big families and
promises. Let `x` be a condition of this forcing in the last model whose promise is an almost
disjoint family, and suppose that `x` belongs to an intermediate model. Conditions of the
iteration have countable support, so by genericity `x` is in the generic filter of some later
stage. The generic set of that stage is almost disjoint from each member of the promise. No
bookkeeping is needed. The argument follows the library's iteration for partitions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing Forcing.FilterMiller Forcing.TransitiveModel Forcing.TreePoset Forcing.Iterand
  Forcing.ProperIteration

/-! ### Conditions with an almost disjoint promise -/

/-- The promise of the condition coded by `x` is almost disjoint. -/
def Pure' (x : ZFSet.{u}) : Prop :=
  ∃ w v, x = ZFSet.pair w v ∧ ∃ c 𝒜, v = ZFSet.pair c 𝒜 ∧ ∀ a ∈ 𝒜, ∀ b ∈ 𝒜, a = b ∨ Thin a b

/-- The meaning of `Pure'` for codes. -/
theorem pure'_code' {p : Pre} {𝒜 : ZFSet.{u}} :
    Pure' (code' p 𝒜) ↔ ∀ a ∈ 𝒜, ∀ b ∈ 𝒜, a = b ∨ Thin a b := by
  constructor
  · rintro ⟨w, v, h1, c, ℬ, rfl, h⟩
    obtain ⟨-, h2⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h2
    exact h
  · exact fun h ↦ ⟨_, _, rfl, _, _, rfl, h⟩

/-- One formula expresses in all models that a set is a condition with an almost disjoint
promise. -/
theorem exists_formula : ∃ φ : ZFFormula, ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ∀ x ∈ V,
    (Realize V φ (env' x x) ↔ x ∈ conds V ∧ Pure' x) := by
  have h1 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ w v, ρ 0 = ZFSet.pair w v ∧
      ∃ c 𝒜, v = ZFSet.pair c 𝒜 ∧ ∀ a ∈ 𝒜, ∀ b ∈ 𝒜, a = b ∨ ∃ k ∈ ρ 4, ∀ i ∈ a, i ∈ b → i ∈ k :=
    .bex_pair 0 (.bex_pair 0 (.ball 0 (.ball 1 ((PureDelta0.eq 1 0).or (.bex 10 (.ball 2
      ((PureDelta0.mem 0 2).imp (PureDelta0.mem 0 1))))))))
  obtain ⟨φ, hφ⟩ := uniform_leU.{u}.and (Uniform.bounded h1)
  refine ⟨φ, fun V _ x hx ↦ (hφ V _ (env'_mem hx hx)).trans (and_congr ?_ Iff.rfl)⟩
  rw [leU_iff_le hx hx]
  exact ⟨fun h ↦ h.mem_left, fun h ↦ .refl h⟩

/-- A condition of a larger model with an almost disjoint promise is a condition of each smaller
model to which it belongs. -/
theorem mem_conds_of_subset {N W : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel W]
    {x : ZFSet.{u}} (hx : x ∈ N) (h : x ∈ conds W) (hp : Pure' x) : x ∈ conds N := by
  obtain ⟨p, 𝒜, rfl, hF⟩ := mem_conds.mp h
  have hpair {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ N) : a ∈ N ∧ b ∈ N := by
    rw [ZFSet.pair] at h
    have h' : ({a, b} : ZFSet.{u}) ∈ N := trans h (by simp)
    exact ⟨trans h' (by simp), trans h' (by simp)⟩
  obtain ⟨h1, h2⟩ := hpair hx
  exact code'_mem_conds.mpr ⟨⟨realP_iff.mpr h1, rows_of_thin (hpair h2).2 hF.good.rows.sub
    (pure'_code'.mp hp), hF.good.wide, hF.good.nonempty⟩, hF.cond⟩

/-- Names for conditions are still names for conditions with respect to a larger forcing. -/
theorem condN_mono {M : Set ZFSet.{u}} [TransitiveModel M] {P P' τ : ZFSet.{u}} (hP : P ∈ M)
    (hP' : P' ∈ M) (h : P ⊆ P') (hτ : τ ∈ condN M P) : τ ∈ condN M P' := by
  have key {C C' : ZFSet.{u}} (hC : C ∈ M) (hC' : C' ∈ M) (hs : C ⊆ C') :
      powN M P C ⊆ powN M P' C' := fun x hx ↦ by
    obtain ⟨hx, hx'⟩ := (mem_powN hP hC).mp hx
    refine (mem_powN hP' hC').mpr ⟨hx, fun z hz ↦ ?_⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hx' hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hs ha, h hb⟩
  have h1 := checkN_mem (M := M) (finSeqs_mem_of_mem omega_mem)
  have h2 := checkN_mem (M := M) omega_mem
  obtain ⟨σ, hσ, ρ, hρ, rfl⟩ := mem_pairN.mp hτ
  obtain ⟨σ', hσ', ρ', hρ', rfl⟩ := mem_pairN.mp hρ
  exact mem_pairN.mpr ⟨σ, key h1 h1 (fun _ h ↦ h) hσ, _, mem_pairN.mpr ⟨σ', hσ', ρ',
    key (powN_mem hP h2) (powN_mem hP' h2) (key h2 h2 fun _ h ↦ h) hρ', rfl⟩, rfl⟩

/-! ### The iteration -/

variable {M : CTM.{u}}

variable (M) in
/-- The countable support iteration of length `ω₂` of the forcing. -/
noncomputable def iter : CSIterSpec M (aleph2In M.carrier) := spec M aleph2In_mem isOrdinal_aleph2In

/-- The iterands are the forcings of the models reached. -/
theorem iter_eval {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (iter M) (ZFSet.mem_insert_of_mem _ hβ)) K) :
    (csIterStageQ M (iter M) hβ).eval hK = poset (M.extend _ hK).carrier :=
  supplies_poset M aleph2In_mem isOrdinal_aleph2In β hβ _ rfl _
    (csIterStageQ_QP _ hβ) (csIterStageQ_Qle _ hβ) (csIterStageQ_Qone _ hβ) K hK

variable {G : Set ZFSet.{u}}

/-- The value of a name for an earlier stage does not change. -/
theorem val_upTo {S : CSIterSpec M (aleph2In M.carrier)} {α τ : ZFSet.{u}}
    (hτ : IsName (csIterP M S α) τ) : val G τ = val (upTo (S := S) α G) τ :=
  val_eq_of_inter_eq (Set.ext fun _ ↦ and_comm) hτ

/-- The names in the environment belong to the model. -/
theorem testEnv_mem {τ : ZFSet.{u}} (hτ : τ ∈ M.carrier) : ∀ i, testEnv τ τ i ∈ M.carrier
  | 0 => hτ
  | 1 => hτ
  | i + 2 => check_mem (empty_mem _) (env'_mem (empty_mem _) (empty_mem _) (i + 2))

/-- The members of the environment are names. -/
theorem isName_testEnv {P τ : ZFSet.{u}} (h0 : ∅ ∈ P) (hτ : IsName P τ) :
    ∀ i, IsName P (testEnv τ τ i)
  | 0 => hτ
  | 1 => hτ
  | _ + 2 => isName_check h0 _

/-- The values of the names in the environment. -/
theorem val_testEnv {τ : ZFSet.{u}} (h0 : ∅ ∈ G) :
    val G ∘ testEnv τ τ = env' (val G τ) (val G τ) := by
  funext i
  rcases i with _ | _ | i
  exacts [rfl, rfl, val_check h0 _]

/-- If a condition of the last forcing forces that `τ` names a condition with an almost disjoint
promise, then it does so at every earlier stage to which it belongs. -/
theorem forces_condition {α β τ r : ZFSet.{u}} {φ : ZFFormula}
    (hφ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ∀ x ∈ V,
      (Realize V φ (env' x x) ↔ x ∈ conds V ∧ Pure' x))
    (hαβ : α ⊆ β) (hα : α ∈ aleph2In M.carrier) (hβ : β ∈ aleph2In M.carrier)
    (hτ : τ ∈ condN M.carrier (csIterP M (iter M) α)) (hr : r ∈ csIterP M (iter M) β)
    (h : Forces (csIterPoset M (iter M) (ZFSet.mem_insert _ _)) φ r (testEnv τ τ)) :
    ForcesMem (csIterPoset M (iter M) (ZFSet.mem_insert_of_mem _ hβ)) r τ
      (csIterStageQ M (iter M) hβ).qP := by
  let S := iter M
  let P := csIterPoset M S (ZFSet.mem_insert _ _)
  let Pβ := csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)
  have h2 := aleph2In_mem (M := M.carrier)
  have hαM := trans h2 hα
  have hβM := trans h2 hβ
  have hPα := csIterP_mem S hαM
  have hτM : τ ∈ M.carrier := trans (condN_mem hPα) hτ
  have hτβ := condN_mono hPα (csIterP_mem S hβM) (csIterP_mono S hαM hβM hαβ) hτ
  have hτn : IsName Pβ.P τ := isName_condN Pβ.P_mem Pβ.one_mem_P hτβ
  have hsub : csIterP M S β ⊆ P.P :=
    csIterP_mono S hβM h2 (isOrdinal_aleph2In.isTransitive _ hβ)
  have hτP : IsName P.P τ := isName_condN P.P_mem P.one_mem_P
    (condN_mono hPα P.P_mem (csIterP_mono S hαM h2 (isOrdinal_aleph2In.isTransitive _ hα)) hτ)
  have hρ := testEnv_mem hτM
  have hρn := isName_testEnv Pβ.one_mem_P hτn
  have hρP := isName_testEnv P.one_mem_P hτP
  -- The statement holds in every extension by a filter which comes from the whole iteration.
  have key {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hrG : r ∈ G) :
      val (upTo (S := S) β G) τ ∈ conds (M.extend _ (generic_upTo hG hβ)).carrier ∧
        Pure' (val (upTo (S := S) β G) τ) := by
    have hv := (truth_lemma hG φ hρ hρP).mpr ⟨r, hrG, h⟩
    rw [val_testEnv hG.one_mem] at hv
    obtain ⟨hv, hpu⟩ := (hφ (M.extend _ hG).carrier _ ⟨τ, hτM, hτP, rfl⟩).mp hv
    rw [val_upTo (S := S) hτn] at hv hpu
    exact ⟨mem_conds_of_subset ⟨τ, hτM, hτn, rfl⟩ hv hpu, hpu⟩
  refine (forcesMem_iff_forall_generic M Pβ hr hτM (csIterStageQ M S hβ).Q_P_mem hτn
    (csIterStageQ M S hβ).Q_P_name).mpr fun K hK hrK ↦ ?_
  rw [← (csIterStageQ M S hβ).eval_P hK, iter_eval hβ hK]
  by_contra hn
  have hf := (truth_lemma hK (.not φ) hρ hρn).mp fun h' ↦ hn (by
    have h' := h'
    rw [val_testEnv hK.one_mem] at h'
    exact ((hφ (M.extend _ hK).carrier _ ⟨τ, hτM, hτn, rfl⟩).mp h').1)
  obtain ⟨s, hs, hsf⟩ := hf
  obtain ⟨t, ht, hts, htr⟩ := hK.directed hs hrK
  obtain ⟨G, hG, htG⟩ := exists_generic M P (hsub (hK.subset ht))
  have hle : P.Le t r := (csIter_le_iff_of_mem S (ZFSet.mem_insert_of_mem _ hβ)
    (ZFSet.mem_insert _ _) (isOrdinal_aleph2In.isTransitive _ hβ) (hK.subset ht) hr).mpr htr
  have hv := key hG (hG.upward htG (hsub hr) hle)
  have hK' := generic_upTo hG hβ
  have hnv := (truth_lemma hK' (.not φ) hρ hρn).mpr ⟨t, ⟨hK.subset ht, htG⟩, hsf.mono hts⟩
  refine hnv ?_
  rw [val_testEnv hK'.one_mem]
  exact (hφ (M.extend _ hK').carrier _ ⟨τ, hτM, hτn, rfl⟩).mpr hv

/-- **All almost disjoint families are met.** If a condition of the last model with an almost
disjoint promise belongs to an intermediate model, then the last model has an infinite set of
numbers which has a finite intersection with each member of the promise. -/
theorem exists_real (hG : IsGeneric (csIterPoset M (iter M) (ZFSet.mem_insert _ _)) G)
    {α 𝒜 : ZFSet.{u}} {p : Pre} (hα : α ∈ aleph2In M.carrier)
    (hc : code' p 𝒜 ∈ conds (M.extend _ hG).carrier) (hpu : Pure' (code' p 𝒜))
    (hcα : code' p 𝒜 ∈ (M.extend _ (generic_upTo hG hα)).carrier) :
    ∃ X : Set ℕ, st X ∈ (M.extend _ hG).carrier ∧ (∀ m, ∃ n ∈ X, m ≤ n) ∧
      ∀ a ∈ 𝒜, ∃ m, ∀ n ∈ X, m ≤ n → en n ∉ a := by
  let S := iter M
  let P := csIterPoset M S (ZFSet.mem_insert _ _)
  have h2 := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hαM := trans h2 hα
  have hGα := generic_upTo hG hα
  have hc' := mem_conds_of_subset hcα hc hpu
  obtain ⟨τ, hτ, hτv⟩ := exists_name M (csIterPoset M S (ZFSet.mem_insert_of_mem _ hα)) rfl hGα hc'
  have hPα := csIterP_mem S hαM
  have hτM : τ ∈ M.carrier := trans (condN_mem hPα) hτ
  have hτα : IsName (csIterP M S α) τ :=
    isName_condN hPα (csIterPoset M S (ZFSet.mem_insert_of_mem _ hα)).one_mem_P hτ
  have hτP : IsName P.P τ := isName_condN P.P_mem P.one_mem_P
    (condN_mono hPα P.P_mem (csIterP_mono S hαM h2 (ho.isTransitive _ hα)) hτ)
  have hval : val G τ = code' p 𝒜 := (val_upTo hτα).trans hτv
  obtain ⟨φ, hφ⟩ := exists_formula.{u}
  obtain ⟨p₀, hp₀, hf⟩ := (truth_lemma hG φ (testEnv_mem hτM)
    (isName_testEnv P.one_mem_P hτP)).mp (by
      rw [val_testEnv hG.one_mem, hval]
      exact (hφ (M.extend _ hG).carrier _ (hval ▸ ⟨τ, hτM, hτP, rfl⟩)).mpr ⟨hc, hpu⟩)
  obtain ⟨p', hp, ⟨β, hβ, hαβ, hpτ⟩, -⟩ := hG.meets_definable_denseBelow hp₀
    (Q := fun p ↦ ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β τ ∈ p) (by zfdef)
    fun r hr hrp ↦ by
      obtain ⟨α₁, hα₁, hrα⟩ := csIter_exists_stage_containing S
        (singleton_mem (trans P.P_mem hr)) (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hr)
        (hasInjectionIn_trans (singleton_mem (trans P.P_mem hr)) omega_mem aleph1In_mem
          (isCountableIn_singleton (trans P.P_mem hr))
          (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1)))
      obtain ⟨β, hβ, hαβ, hαβ'⟩ : ∃ δ ∈ aleph2In M.carrier, α ⊆ δ ∧ α₁ ⊆ δ := by
        rcases (ho.mem hα).mem_trichotomous (ho.mem hα₁) with h | rfl | h
        · exact ⟨α₁, hα₁, (ho.mem hα₁).isTransitive _ h, fun _ h ↦ h⟩
        · exact ⟨α, hα, fun _ h ↦ h, fun _ h ↦ h⟩
        · exact ⟨α, hα, fun _ h ↦ h, (ho.mem hα).isTransitive _ h⟩
      have hβM := trans h2 hβ
      have hrβ : r ∈ csIterP M S β := csIterP_mono S (trans h2 hα₁) hβM hαβ'
        (hrα (ZFSet.mem_singleton.mpr rfl))
      have hF := forces_condition hφ hαβ hα hβ hτ hrβ (hf.mono hrp)
      have hs : insert β β ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 _ hβ
      obtain ⟨hq, hqr, -⟩ := csIter_succ_insert S hβ (ZFSet.mem_insert_of_mem _ hs)
        (mem_twoStepP.mpr ⟨hrβ, by
          rw [csIterStageQ_B]
          exact condN_mono hPα (csIterP_mem S hβM) (csIterP_mono S hαM hβM hαβ) hτ, hF⟩)
      have hqP := csIterP_mono S (trans h2 hs) h2 (ho.isTransitive _ hs) hq
      have hl := csIter_le_restrict_self S (ZFSet.mem_insert_of_mem _ hβ) (ZFSet.mem_insert _ _)
        (ho.isTransitive _ hβ) hqP
      rw [hqr] at hl
      exact ⟨_, hqP, hl, β, hβ, hαβ, ZFSet.mem_insert _ _⟩
  have hs : insert β β ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 _ hβ
  have hi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hs
  let s : CSIterSucc.Stage := ⟨M, _, S, β, hβ, hi, _, generic_upTo hG hs⟩
  have hk : s.K = upTo (S := S) β G := by
    refine Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, ?_, h.2⟩⟩
    exact csIterP_mono S s.index_mem (csIter_mem_M S hi) s.lo_subset h.1
  obtain ⟨H, hH, he, hmem⟩ := s.split (generic_upTo hG hβ) hk (iter_eval hβ _)
  have hl := csIter_le_restrict_self S hi (ZFSet.mem_insert _ _) (ho.isTransitive _ hs)
    (hG.subset hp)
  have hrJ : restrict p' (insert β β) ∈ s.J :=
    ⟨csIterP_restrict_mem S (ho.mem hs) (trans h2 hs) h2 (hG.subset hp),
      hG.upward hp hl.mem_right hl⟩
  have hpr : ZFSet.pair β τ ∈ restrict p' (insert β β) :=
    pair_mem_restrict.mpr ⟨hpτ, ZFSet.mem_insert _ _⟩
  have hfn := ((mem_csIterP S hi).mp hrJ.1).2.1
  have hm := hmem _ hrJ (mem_dom.mpr ⟨τ, hpr⟩)
  have hτβ := isName_condN (csIterP_mem S (trans h2 hβ))
    (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)).one_mem_P
      (condN_mono hPα (csIterP_mem S (trans h2 hβ)) (csIterP_mono S hαM (trans h2 hβ) hαβ) hτ)
  rw [show apply (restrict p' (insert β β)) s.α = τ from apply_eq_of_mem hfn hpr,
    ← val_upTo (S := S) hτβ, hval] at hm
  exact ⟨genericReal H, upTo_subset hG hs (he ▸ genericReal_mem hH), genericReal_infinite hH,
    fun a ha ↦ genericReal_almost_disjoint hH hm ha⟩

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
