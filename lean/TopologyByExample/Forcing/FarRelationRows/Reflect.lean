/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.FarReflect
import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# Relations between sets of natural numbers at intermediate stages

Consider a countable support iteration of length `ω₂` over a model with `CH`, whose iterands satisfy
the isomorphism condition. Let `R` be a relation between sets of natural numbers in the last model.
We show that there is a stage `α` whose countable subsets are bounded such that the restriction of
`R` to the model of the stage `α` belongs to this model. The stage may be chosen closed under any
given definable increasing test. No guessing principle is needed, so the ground model may satisfy
`2^ℵ₁ > ℵ₂`.

* `exists_closed_stage`: stages closed under a test.
* `exists_stage_relation`: the restriction of a relation.
* `exists_stage_splittingFar`: if `R` is a splitting relation of being far, then so is the
  restriction, for a suitable stage.
* `splittingFarHasFreeSequenceIn_of_stages`: if each splitting relation of being far in the model
  of a stage as above has a free sequence in the last model, then every splitting relation of being
  far in the last model has a free sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.StageReflect

open TransitiveModel MillerReflect ProperIteration

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  (hG : IsGeneric (full S) G)

/-! ### Closed stages -/

/-- **Closed stages.** For each definable increasing test there is a stage of uncountable cofinality
which is closed under it. -/
theorem exists_closed_stage (hAll : AllPic S) (hCH : CHIn M.carrier)
    {Q : ZFSet.{u} → ZFSet.{u} → Prop} (hQ : Definable2 (finalModel hG).carrier Q)
    (hQe : ∀ x ∈ aleph2In M.carrier, ∃ y ∈ aleph2In M.carrier, Q x y)
    (hQm : ∀ x ∈ aleph2In M.carrier, ∀ y ∈ aleph2In M.carrier, ∀ z ∈ aleph2In M.carrier,
      y ⊆ z → Q x y → Q x z) :
    ∃ α ∈ aleph2In M.carrier, CountablyBounded (finalModel hG).carrier α ∧
      ∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ Q γ α := by
  have hκo : ZFSet.IsOrdinal (aleph2In M.carrier) := isOrdinal_aleph2In
  -- The test for the successor of `x` gives the values at an ordinal above `x`.
  let P (x y : ZFSet.{u}) := ∃ γ ∈ y, x ∈ γ ∧ Q γ y
  have hP : Definable2 (finalModel hG).carrier P := by zfdef [hQ]
  have hPm (x) (y) (hy : y ∈ aleph2In M.carrier) (z) (hz : z ∈ aleph2In M.carrier) (h : y ⊆ z)
      (h' : P x y) : P x z :=
    let ⟨γ, hγ, hx, h'⟩ := h'
    ⟨γ, h hγ, hx, hQm γ (hκo.isTransitive _ hy hγ) y hy z hz h h'⟩
  obtain ⟨α, hα, hαb, h⟩ := exists_closure (ground_subset hG aleph2In_mem)
    (regular hG hAll hCH) (first_lt hG hAll hCH) hP (fun β hβ ↦ by
      have hs := isLimitOrdinal_aleph2In.2.2 β hβ
      obtain ⟨y, hy, h1, h2⟩ := exists_and_of_mono hκo (T := (insert β β ∈ ·))
        (U := Q (insert β β)) (fun _ _ _ _ h h' ↦ h h') (hQm _ hs)
        ⟨_, isLimitOrdinal_aleph2In.2.2 _ hs, ZFSet.mem_insert _ _⟩ (hQe _ hs)
      exact ⟨y, hy, (hκo.mem hy).isTransitive _ h1 (ZFSet.mem_insert _ _), _, h1,
        ZFSet.mem_insert _ _, h2⟩)
    (fun β _ γ hγ δ hδ h ↦ hPm β γ hγ δ hδ ((hκo.mem hδ).isTransitive _ h))
  refine ⟨α, hα, hαb, fun β hβ ↦ ?_⟩
  obtain ⟨δ, hδ, hβδ, γ, hγ, hδγ, h⟩ := h β hβ
  exact ⟨γ, hγ, ((hκo.mem hα).mem hγ).isTransitive _ hδγ hβδ, h⟩

/-! ### Pairs of sets of natural numbers -/

/-- The set of natural numbers which codes the pair `(a, b)`, for an injection `e` from pairs of
natural numbers to natural numbers. -/
def pairCode (e a b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun m ↦ (∃ n ∈ a, ZFSet.pair (ZFSet.pair n ∅) m ∈ e) ∨
    ∃ n ∈ b, ZFSet.pair (ZFSet.pair n {∅}) m ∈ e) ZFSet.omega

section Code

variable {V : Set ZFSet.{u}} [TransitiveModel V] {e a a' b b' : ZFSet.{u}}

private theorem one_mem_omega : ({∅} : ZFSet.{u}) ∈ ZFSet.omega := by
  have h := ZFSet.omega_succ ZFSet.omega_zero.{u}
  rwa [show insert (∅ : ZFSet.{u}) ∅ = {∅} by ext; simp] at h

theorem pairCode_mem (he : e ∈ V) (ha : a ∈ V) (hb : b ∈ V) :
    pairCode e a b ∈ powersetIn V ZFSet.omega := by
  have h0 := empty_mem V
  have h1 := singleton_mem h0
  exact (mem_powersetIn omega_mem).mpr ⟨sep_mem_of_definable (by zfdef) omega_mem,
    ZFSet.sep_subset⟩

/-- The code determines both sets. -/
theorem pairCode_inj (he : ZFSet.IsFunc (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega e)
    (hei : ∀ q ∈ ZFSet.prod ZFSet.omega ZFSet.omega, ∀ q' ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
      ∀ n ∈ ZFSet.omega, ZFSet.pair q n ∈ e → ZFSet.pair q' n ∈ e → q = q')
    (ha : a ⊆ ZFSet.omega) (hb : b ⊆ ZFSet.omega) (ha' : a' ⊆ ZFSet.omega) (hb' : b' ⊆ ZFSet.omega)
    (h : pairCode e a b = pairCode e a' b') : a = a' ∧ b = b' := by
  have h01 : (∅ : ZFSet.{u}) ≠ {∅} := fun h ↦
    ZFSet.notMem_empty _ (h.symm.subset (ZFSet.mem_singleton.mpr rfl))
  have hq {n i : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hi : i ∈ ZFSet.omega) :
      ZFSet.pair n i ∈ ZFSet.prod ZFSet.omega ZFSet.omega := ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩
  have key {a b a' b' : ZFSet.{u}} (ha : a ⊆ ZFSet.omega) (hb : b ⊆ ZFSet.omega)
      (ha' : a' ⊆ ZFSet.omega) (hb' : b' ⊆ ZFSet.omega)
      (h : pairCode e a b ⊆ pairCode e a' b') : a ⊆ a' ∧ b ⊆ b' := by
    constructor
    · intro n hn
      obtain ⟨m, hm, -⟩ := he.2 _ (hq (ha hn) ZFSet.omega_zero)
      have hmω := (ZFSet.pair_mem_prod.mp (he.1 hm)).2
      rcases (ZFSet.mem_sep.mp (h (ZFSet.mem_sep.mpr ⟨hmω, .inl ⟨n, hn, hm⟩⟩))).2 with
        ⟨n', hn', hm'⟩ | ⟨n', hn', hm'⟩
      · exact (ZFSet.pair_inj.mp (hei _ (hq (ha hn) ZFSet.omega_zero) _
          (hq (ha' hn') ZFSet.omega_zero) m hmω hm hm')).1 ▸ hn'
      · exact (h01 (ZFSet.pair_inj.mp (hei _ (hq (ha hn) ZFSet.omega_zero) _
          (hq (hb' hn') one_mem_omega) m hmω hm hm')).2).elim
    · intro n hn
      obtain ⟨m, hm, -⟩ := he.2 _ (hq (hb hn) one_mem_omega)
      have hmω := (ZFSet.pair_mem_prod.mp (he.1 hm)).2
      rcases (ZFSet.mem_sep.mp (h (ZFSet.mem_sep.mpr ⟨hmω, .inr ⟨n, hn, hm⟩⟩))).2 with
        ⟨n', hn', hm'⟩ | ⟨n', hn', hm'⟩
      · exact (h01 (ZFSet.pair_inj.mp (hei _ (hq (ha' hn') ZFSet.omega_zero) _
          (hq (hb hn) one_mem_omega) m hmω hm' hm)).2).elim
      · exact (ZFSet.pair_inj.mp (hei _ (hq (hb hn) one_mem_omega) _
          (hq (hb' hn') one_mem_omega) m hmω hm hm')).1 ▸ hn'
  obtain ⟨h1, h2⟩ := key ha hb ha' hb' h.subset
  obtain ⟨h3, h4⟩ := key ha' hb' ha hb h.symm.subset
  exact ⟨subset_antisymm h1 h3, subset_antisymm h2 h4⟩

end Code

/-! ### Restrictions of relations -/

/-- **The restriction of a relation belongs to the model of a stage.** -/
theorem exists_stage_relation (hAll : AllPic S) (hCH : CHIn M.carrier) {R : ZFSet.{u}}
    (hR : R ∈ (finalModel hG).carrier)
    (hRs : R ⊆ ZFSet.prod (powersetIn (finalModel hG).carrier ZFSet.omega)
      (powersetIn (finalModel hG).carrier ZFSet.omega))
    (Q : ZFSet.{u} → ZFSet.{u} → Prop) (hQ : Definable2 (finalModel hG).carrier Q)
    (hQe : ∀ x ∈ aleph2In M.carrier, ∃ y ∈ aleph2In M.carrier, Q x y)
    (hQm : ∀ x ∈ aleph2In M.carrier, ∀ y ∈ aleph2In M.carrier, ∀ z ∈ aleph2In M.carrier,
      y ⊆ z → Q x y → Q x z) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded (finalModel hG).carrier α ∧
      (∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ Q γ α) ∧
        ∃ R' ∈ (stage hG hα).carrier, ∀ z, z ∈ R' ↔ z ∈ R ∧ z ∈ (stage hG hα).carrier := by
  let N := (finalModel hG).carrier
  let κ := aleph2In M.carrier
  have hκo : ZFSet.IsOrdinal κ := isOrdinal_aleph2In
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  let P := powersetIn N ZFSet.omega
  have hP : P ∈ N := powersetIn_mem hωN
  have h0 := empty_mem M.carrier
  have h1 := singleton_mem h0
  obtain ⟨e, he, hef, hei⟩ : HasInjectionIn M.carrier (ZFSet.prod ZFSet.omega ZFSet.omega)
      ZFSet.omega := isCountableIn_prod hω hω isCountableIn_omega isCountableIn_omega
  have heN := ground_subset hG he
  -- The set of the codes of the pairs in the relation, and a name for it.
  let A := ZFSet.sep (fun c ↦ ∃ a ∈ P, ∃ b ∈ P, ZFSet.pair a b ∈ R ∧ ∀ m ∈ ZFSet.omega, m ∈ c ↔
    ((∃ n ∈ a, ZFSet.pair (ZFSet.pair n ∅) m ∈ e) ∨
      ∃ n ∈ b, ZFSet.pair (ZFSet.pair n {∅}) m ∈ e)) P
  have hA : A ∈ N := by
    have h0 := ground_subset hG h0
    have h1 := ground_subset hG h1
    exact sep_mem_of_definable (by zfdef) hP
  have hcode {a b c : ZFSet.{u}} (hc : c ∈ P) : (∀ m ∈ ZFSet.omega, m ∈ c ↔
      ((∃ n ∈ a, ZFSet.pair (ZFSet.pair n ∅) m ∈ e) ∨
        ∃ n ∈ b, ZFSet.pair (ZFSet.pair n {∅}) m ∈ e)) ↔ c = pairCode e a b := by
    have hs := ((mem_powersetIn hωN).mp hc).2
    constructor
    · intro h
      ext m
      exact ⟨fun hm ↦ ZFSet.mem_sep.mpr ⟨hs hm, (h m (hs hm)).mp hm⟩,
        fun hm ↦ (h m (ZFSet.mem_sep.mp hm).1).mpr (ZFSet.mem_sep.mp hm).2⟩
    · rintro rfl m hm
      exact ZFSet.mem_sep.trans (and_iff_right hm)
  have hreal {a : ZFSet.{u}} (ha : a ∈ P) := (mem_powersetIn hωN).mp ha
  have hAm {a b : ZFSet.{u}} (ha : a ∈ P) (hb : b ∈ P) :
      pairCode e a b ∈ A ↔ ZFSet.pair a b ∈ R := by
    have hc : pairCode e a b ∈ P := pairCode_mem heN (hreal ha).1 (hreal hb).1
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨hc, a, ha, b, hb, h, (hcode hc).mpr rfl⟩⟩
    rintro ⟨-, a', ha', b', hb', h, h'⟩
    obtain ⟨rfl, rfl⟩ := pairCode_inj hef hei (hreal ha).2 (hreal hb).2 (hreal ha').2 (hreal hb').2
      ((hcode hc).mp h')
    exact h
  obtain ⟨σ, hσ, hσn, hσA⟩ := hA
  -- The tests.
  let U (ρ y : ZFSet.{u}) := ∀ c ∈ P, Appears S G ZFSet.omega c ρ → c ∈ A → Trace S G σ c y
  have hU : Definable2 N U := by
    have hA' : A ∈ N := ⟨σ, hσ, hσn, hσA⟩
    zfdef [appears_def hG hω, trace_def hG hσ]
  have hUm (ρ y y' : ZFSet.{u}) (hy : y ⊆ y') (h : U ρ y) : U ρ y' :=
    fun c hc h1 h2 ↦ (h c hc h1 h2).mono hy
  have hUe (ρ) (hρ : ρ ∈ κ) : ∃ y ∈ κ, U ρ y := by
    have hA' : A ∈ N := ⟨σ, hσ, hσn, hσA⟩
    refine exists_bound_reals hG hAll hCH (T := fun c y ↦ c ∈ A → Trace S G σ c y)
      (by zfdef [trace_def hG hσ]) (fun c y y' hy h hc ↦ (h hc).mono hy) (fun c hc ↦ ?_) hρ
    by_cases h : c ∈ A
    · obtain ⟨y, hy, h'⟩ := trace_eventually hG hAll hCH hσ hσn (hσA ▸ h) hc
      exact ⟨y, hy, fun _ ↦ h'⟩
    · exact ⟨_, hκo.isTransitive _ PartitionForcing.omega_mem_aleph2 ZFSet.omega_zero,
        fun h' ↦ (h h').elim⟩
  obtain ⟨α, hα, hαb, hαc⟩ := exists_closed_stage hG hAll hCH (Q := fun ρ y ↦ U ρ y ∧ Q ρ y)
    (by zfdef [hU, hQ]) (fun ρ hρ ↦ exists_and_of_mono hκo (fun y _ y' _ ↦ hUm ρ y y')
      (hQm ρ hρ) (hUe ρ hρ) (hQe ρ hρ))
    fun ρ hρ y hy y' hy' h h' ↦ ⟨hUm ρ y y' h h'.1, hQm ρ hρ y hy y' hy' h h'.2⟩
  refine ⟨α, hα, hαb, fun β hβ ↦
    let ⟨γ, hγ, h, h'⟩ := hαc β hβ; ⟨γ, hγ, h, h'.2⟩, ?_⟩
  have hαo := hκo.mem hα
  let V := (stage hG hα).carrier
  have hωV : ZFSet.omega.{u} ∈ V := omega_mem
  have hVN : V ⊆ N := stage_subset hG hα
  have heV := ground_stage hG hα he
  have hPV := powersetIn_mem hωV
  have hup {a : ZFSet.{u}} (ha : a ∈ powersetIn V ZFSet.omega) : a ∈ P :=
    let ⟨h, h'⟩ := (mem_powersetIn hωV).mp ha; (mem_powersetIn hωN).mpr ⟨hVN h, h'⟩
  -- The restriction is read off from the trace.
  have hT := trace_early_def hG hα hσ
  let T := ZFSet.sep (fun c ↦ Trace S G σ c α) (powersetIn V ZFSet.omega)
  have hTV : T ∈ V := sep_mem_of_definable (by zfdef [hT]) hPV
  let R' := ZFSet.pairSep (fun a b ↦ ∃ c ∈ T, ∀ m ∈ ZFSet.omega, m ∈ c ↔
    ((∃ n ∈ a, ZFSet.pair (ZFSet.pair n ∅) m ∈ e) ∨
      ∃ n ∈ b, ZFSet.pair (ZFSet.pair n {∅}) m ∈ e))
    (powersetIn V ZFSet.omega) (powersetIn V ZFSet.omega)
  have hR' : R' ∈ V := by
    have h0 := ground_stage hG hα h0
    have h1 := ground_stage hG hα h1
    exact pairSep_mem (by zfdef) hPV hPV
  refine ⟨R', hR', fun z ↦ ⟨fun hz ↦ ?_, fun ⟨hzR, hzV⟩ ↦ ?_⟩⟩
  · obtain ⟨a, ha, b, hb, rfl, c, hc, h⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨hc, ht⟩ := ZFSet.mem_sep.mp hc
    obtain rfl := (hcode (hup hc)).mp h
    refine ⟨(hAm (hup ha) (hup hb)).mp ?_, TransitiveModel.pair_mem
      ((mem_powersetIn hωV).mp ha).1 ((mem_powersetIn hωV).mp hb).1⟩
    exact hσA ▸ (trace_sound hG hα hσ hσn ht ((mem_powersetIn hωV).mp hc).2).1
  · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hRs hzR)
    have haV : a ∈ V := trans (trans hzV (by simp [ZFSet.pair] :
      ({a} : ZFSet.{u}) ∈ ZFSet.pair a b)) (ZFSet.mem_singleton.mpr rfl)
    have hbV : b ∈ V := trans (trans hzV (by simp [ZFSet.pair] :
      ({a, b} : ZFSet.{u}) ∈ ZFSet.pair a b)) (by simp)
    have hc : pairCode e a b ∈ powersetIn V ZFSet.omega := pairCode_mem heV haV hbV
    obtain ⟨hcV, hcs⟩ := (mem_powersetIn hωV).mp hc
    obtain ⟨β, hβ, h⟩ := earlier hG (hκo.isTransitive _ hα) hαo (trans aleph2In_mem hα) hαb hω
      (hasInjectionIn_refl hω) (hVN hcV) hcs ((appears_iff hG hα hω hcs).mpr hcV)
    obtain ⟨γ, hγ, hβγ, hH, -⟩ := hαc β hβ
    have ht := hH _ (hup hc) (h.mono ((hαo.mem hγ).isTransitive _ hβγ)) ((hAm ha hb).mpr hzR)
    exact ZFSet.mem_pairSep.mpr ⟨a, (mem_powersetIn hωV).mpr ⟨haV, (hreal ha).2⟩, b,
      (mem_powersetIn hωV).mpr ⟨hbV, (hreal hb).2⟩, rfl, _, ZFSet.mem_sep.mpr ⟨hc, ht⟩,
      (hcode (hup hc)).mpr rfl⟩

/-- **A splitting relation of the last model is a splitting relation of some intermediate
model.** -/
theorem exists_stage_splittingFar (hAll : AllPic S) (hCH : CHIn M.carrier) {R : ZFSet.{u}}
    (hR : R ∈ (finalModel hG).carrier)
    (hRs : R ⊆ ZFSet.prod (powersetIn (finalModel hG).carrier ZFSet.omega)
      (powersetIn (finalModel hG).carrier ZFSet.omega))
    (hF : IsFarOn ZFSet.omega (powersetIn (finalModel hG).carrier ZFSet.omega) R)
    (hsp : IsSplittingFarOn ZFSet.omega (powersetIn (finalModel hG).carrier ZFSet.omega) R) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded (finalModel hG).carrier α ∧
      ∃ R' ∈ (stage hG hα).carrier, R' ⊆ R ∧ R' ⊆ ZFSet.prod
          (powersetIn (stage hG hα).carrier ZFSet.omega)
            (powersetIn (stage hG hα).carrier ZFSet.omega) ∧
        IsFarOn ZFSet.omega (powersetIn (stage hG hα).carrier ZFSet.omega) R' ∧
        IsSplittingFarOn ZFSet.omega (powersetIn (stage hG hα).carrier ZFSet.omega) R' := by
  let N := (finalModel hG).carrier
  let κ := aleph2In M.carrier
  have hκo : ZFSet.IsOrdinal κ := isOrdinal_aleph2In
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  let P := powersetIn N ZFSet.omega
  have hP : P ∈ N := powersetIn_mem hωN
  let A (x β : ZFSet.{u}) := Appears S G ZFSet.omega x β
  have hA : Definable2 N A := appears_def hG hω
  have hAm {x β β' : ZFSet.{u}} (h : β ⊆ β') (h' : A x β) : A x β' := Appears.mono h' h
  have hAe {x : ZFSet.{u}} (hx : x ∈ P) : ∃ β ∈ κ, A x β :=
    let ⟨h, h'⟩ := (mem_powersetIn hωN).mp hx
    appears hG hAll hCH hω (hasInjectionIn_refl hω) h h'
  -- The witnesses for the two properties.
  let T₁ (a b y : ZFSet.{u}) := ZFSet.pair a b ∈ R → ∃ C ∈ P, A C y ∧ ZFSet.pair a C ∈ R ∧
    ∃ D ∈ P, (∀ n ∈ ZFSet.omega, n ∈ D ↔ n ∉ C) ∧ ZFSet.pair D b ∈ R
  let T₂ (c y : ZFSet.{u}) := (∀ k ∈ ZFSet.omega, ∃ n ∈ c, k ∈ n) → ∃ a ∈ P, ∃ b ∈ P,
    (A a y ∧ A b y) ∧ ZFSet.pair a b ∈ R ∧ (∀ k ∈ ZFSet.omega, ∃ n ∈ c, k ∈ n ∧ n ∈ a) ∧
      ∀ k ∈ ZFSet.omega, ∃ n ∈ c, k ∈ n ∧ n ∈ b
  have hT₁ : Definable3 N T₁ := by zfdef [hA]
  have hT₂ : Definable2 N T₂ := by zfdef [hA]
  have hm₁ (a b y y' : ZFSet.{u}) (h : y ⊆ y') (h' : T₁ a b y) : T₁ a b y' := fun hab ↦
    let ⟨C, hC, hCy, h'⟩ := h' hab; ⟨C, hC, hAm h hCy, h'⟩
  have hm₂ (c y y' : ZFSet.{u}) (h : y ⊆ y') (h' : T₂ c y) : T₂ c y' := fun hc ↦
    let ⟨a, ha, b, hb, ⟨hay, hby⟩, h'⟩ := h' hc; ⟨a, ha, b, hb, ⟨hAm h hay, hAm h hby⟩, h'⟩
  have he₁ (a) (ha : a ∈ P) (b) (hb : b ∈ P) : ∃ y ∈ κ, T₁ a b y := by
    by_cases hab : ZFSet.pair a b ∈ R
    · obtain ⟨C, hC, h⟩ := hF.2.2.2.2 a ha b hb hab
      obtain ⟨y, hy, hCy⟩ := hAe hC
      exact ⟨y, hy, fun _ ↦ ⟨C, hC, hCy, h⟩⟩
    · obtain ⟨y, hy, -⟩ := hAe ha
      exact ⟨y, hy, fun h ↦ (hab h).elim⟩
  have he₂ (c) (hc : c ∈ P) : ∃ y ∈ κ, T₂ c y := by
    by_cases hcu : ∀ k ∈ ZFSet.omega, ∃ n ∈ c, k ∈ n
    · obtain ⟨a, ha, b, hb, h⟩ := hsp c hc hcu
      obtain ⟨y, hy, hay, hby⟩ := exists_and_of_mono hκo (fun y _ y' _ h h' ↦ hAm h h')
        (fun y _ y' _ h h' ↦ hAm h h') (hAe ha) (hAe hb)
      exact ⟨y, hy, fun _ ↦ ⟨a, ha, b, hb, ⟨hay, hby⟩, h⟩⟩
    · obtain ⟨y, hy, -⟩ := hAe hc
      exact ⟨y, hy, fun h ↦ (hcu h).elim⟩
  let Q₁ (ρ y : ZFSet.{u}) := ∀ a ∈ P, A a ρ → ∀ b ∈ P, A b ρ → T₁ a b y
  let Q₂ (ρ y : ZFSet.{u}) := ∀ c ∈ P, A c ρ → T₂ c y
  have hQ₁ (ρ) (hρ : ρ ∈ κ) : ∃ y ∈ κ, Q₁ ρ y := by
    have hρN : ρ ∈ N := ground_subset hG (trans aleph2In_mem hρ)
    refine exists_bound_reals hG hAll hCH (T := fun a y ↦ a ∈ P → ∀ b ∈ P, A b ρ → T₁ a b y)
      (by zfdef [hA, hT₁]) (fun a y y' h h' ha b hb hbρ ↦ hm₁ a b y y' h (h' ha b hb hbρ))
      (fun a ha ↦ ?_) hρ |>.imp fun y h ↦ ⟨h.1, fun a ha haρ ↦ h.2 a ha haρ ha⟩
    have haN := trans hP ha
    obtain ⟨y, hy, h⟩ := exists_bound_reals hG hAll hCH (T := T₁ a) (by zfdef [hT₁]) (hm₁ a)
      (he₁ a ha) hρ
    exact ⟨y, hy, fun _ ↦ h⟩
  have hQ₂ (ρ) (hρ : ρ ∈ κ) : ∃ y ∈ κ, Q₂ ρ y := exists_bound_reals hG hAll hCH hT₂ hm₂ he₂ hρ
  obtain ⟨α, hα, hαb, hαc, R', hR'V, hαR⟩ := exists_stage_relation hG hAll hCH hR hRs
    (fun ρ y ↦ Q₁ ρ y ∧ Q₂ ρ y)
    (by unfold Q₁ Q₂; zfdef [hA, hT₁, hT₂])
    (fun ρ hρ ↦ exists_and_of_mono hκo
      (fun y _ y' _ h h' a ha haρ b hb hbρ ↦ hm₁ a b y y' h (h' a ha haρ b hb hbρ))
      (fun y _ y' _ h h' c hc hcρ ↦ hm₂ c y y' h (h' c hc hcρ)) (hQ₁ ρ hρ) (hQ₂ ρ hρ))
    fun ρ _ y _ y' _ h h' ↦ ⟨fun a ha haρ b hb hbρ ↦ hm₁ a b y y' h (h'.1 a ha haρ b hb hbρ),
      fun c hc hcρ ↦ hm₂ c y y' h (h'.2 c hc hcρ)⟩
  refine ⟨α, hα, hαb, R', hR'V, fun z hz ↦ ((hαR z).mp hz).1, fun z hz ↦ ?_, ?_⟩
  · obtain ⟨hzR, hzV⟩ := (hαR z).mp hz
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hRs hzR)
    have haV : a ∈ (stage hG hα).carrier := trans (trans hzV (by simp [ZFSet.pair] :
      ({a} : ZFSet.{u}) ∈ ZFSet.pair a b)) (ZFSet.mem_singleton.mpr rfl)
    have hbV : b ∈ (stage hG hα).carrier := trans (trans hzV (by simp [ZFSet.pair] :
      ({a, b} : ZFSet.{u}) ∈ ZFSet.pair a b)) (by simp)
    exact ZFSet.pair_mem_prod.mpr
      ⟨(mem_powersetIn omega_mem).mpr ⟨haV, ((mem_powersetIn omega_mem).mp ha).2⟩,
        (mem_powersetIn omega_mem).mpr ⟨hbV, ((mem_powersetIn omega_mem).mp hb).2⟩⟩
  let V := (stage hG hα).carrier
  have hαo := hκo.mem hα
  have hωV : ZFSet.omega.{u} ∈ V := omega_mem
  have hup {a : ZFSet.{u}} (ha : a ∈ powersetIn V ZFSet.omega) : a ∈ P :=
    let ⟨h, h'⟩ := (mem_powersetIn hωV).mp ha
    (mem_powersetIn hωN).mpr ⟨stage_subset hG hα h, h'⟩
  have hdown {a : ZFSet.{u}} (ha : a ∈ P) (h : A a α) : a ∈ powersetIn V ZFSet.omega :=
    have hs := ((mem_powersetIn hωN).mp ha).2
    (mem_powersetIn hωV).mpr ⟨(appears_iff hG hα hω hs).mp h, hs⟩
  have hR' {a b : ZFSet.{u}} (ha : a ∈ powersetIn V ZFSet.omega)
      (hb : b ∈ powersetIn V ZFSet.omega) : ZFSet.pair a b ∈ R' ↔ ZFSet.pair a b ∈ R :=
    (hαR _).trans (and_iff_left (TransitiveModel.pair_mem ((mem_powersetIn hωV).mp ha).1
      ((mem_powersetIn hωV).mp hb).1))
  have hearly {a : ZFSet.{u}} (ha : a ∈ powersetIn V ZFSet.omega) : ∃ β ∈ α, A a β := by
    obtain ⟨haV, has⟩ := (mem_powersetIn hωV).mp ha
    exact earlier hG (hκo.isTransitive _ hα) hαo (trans aleph2In_mem hα) hαb hω
      (hasInjectionIn_refl hω) (stage_subset hG hα haV) has ((appears_iff hG hα hω has).mpr haV)
  obtain ⟨h1, h2, h3, h4, h5⟩ := hF
  refine ⟨⟨fun a ha b hb h ↦ (hR' hb ha).mpr (h1 a (hup ha) b (hup hb) ((hR' ha hb).mp h)),
    fun a ha b hb h ↦ h2 a (hup ha) b (hup hb) ((hR' ha hb).mp h),
    fun a ha a' ha' b hb haa h ↦ (hR' ha hb).mpr
      (h3 a (hup ha) a' (hup ha') b (hup hb) haa ((hR' ha' hb).mp h)),
    fun a ha a' ha' b hb c hc he h h' ↦ (hR' hc hb).mpr (h4 a (hup ha) a' (hup ha') b (hup hb) c
      (hup hc) he ((hR' ha hb).mp h) ((hR' ha' hb).mp h')), fun a ha b hb h ↦ ?_⟩,
    fun c hc hcu ↦ ?_⟩
  · obtain ⟨β, hβ, haβ⟩ := hearly ha
    obtain ⟨β', hβ', hbβ⟩ := hearly hb
    obtain ⟨δ, hδ, hβδ, hβδ'⟩ := exists_larger hαo hβ hβ'
    obtain ⟨γ, hγ, hδγ, hQ, -⟩ := hαc δ hδ
    have hin {x} (h : x ∈ insert δ δ) : x ⊆ γ := by
      rcases ZFSet.mem_insert_iff.mp h with rfl | h
      · exact (hαo.mem hγ).isTransitive _ hδγ
      · exact (hαo.mem hγ).isTransitive _ ((hαo.mem hγ).isTransitive _ hδγ h)
    obtain ⟨C, hC, hCα, haC, D, hD, hCD, hDb⟩ := hQ a (hup ha) (hAm (hin hβδ) haβ) b (hup hb)
      (hAm (hin hβδ') hbβ) ((hR' ha hb).mp h)
    have hCV := hdown hC hCα
    have hDV : D ∈ powersetIn V ZFSet.omega := by
      have he : D = ZFSet.omega \ C := by
        ext n
        rw [ZFSet.mem_sdiff]
        exact ⟨fun hn ↦ have h := ((mem_powersetIn hωN).mp hD).2 hn; ⟨h, (hCD n h).mp hn⟩,
          fun ⟨hn, h⟩ ↦ (hCD n hn).mpr h⟩
      exact (mem_powersetIn hωV).mpr ⟨he ▸ sdiff_mem hωV ((mem_powersetIn hωV).mp hCV).1,
        ((mem_powersetIn hωN).mp hD).2⟩
    exact ⟨C, hCV, (hR' ha hCV).mpr haC, D, hDV, hCD, (hR' hDV hb).mpr hDb⟩
  · obtain ⟨β, hβ, hcβ⟩ := hearly hc
    obtain ⟨γ, hγ, hβγ, -, hQ⟩ := hαc β hβ
    obtain ⟨a, ha, b, hb, ⟨haα, hbα⟩, hab, h⟩ := hQ c (hup hc)
      (hAm ((hαo.mem hγ).isTransitive _ hβγ) hcβ) hcu
    exact ⟨a, hdown ha haα, b, hdown hb hbα, (hR' (hdown ha haα) (hdown hb hbα)).mpr hab, h⟩

/-! ### Free sequences in the last model -/

/-- **Free sequences by stages.** Suppose that at each stage of uncountable cofinality the splitting
relations of being far in the model of the stage have free sequences in the last model. Then every
splitting relation of being far in the last model has a free sequence of length `ω₁`. -/
theorem splittingFarHasFreeSequenceIn_of_stages (hAll : AllPic S) (hCH : CHIn M.carrier)
    (h : ∀ α (hα : α ∈ aleph2In M.carrier), CountablyBounded (finalModel hG).carrier α →
      ∀ R ∈ (stage hG hα).carrier,
        R ⊆ ZFSet.prod (powersetIn (stage hG hα).carrier ZFSet.omega)
          (powersetIn (stage hG hα).carrier ZFSet.omega) →
        IsFarOn ZFSet.omega (powersetIn (stage hG hα).carrier ZFSet.omega) R →
        IsSplittingFarOn ZFSet.omega (powersetIn (stage hG hα).carrier ZFSet.omega) R →
          HasFreeSequenceOver (stage hG hα).carrier (finalModel hG).carrier R) :
    SplittingFarHasFreeSequenceIn (finalModel hG).carrier := by
  intro R₀ hR₀ hF₀ hsp₀
  -- We may assume that the relation only contains pairs of sets of natural numbers.
  let P := powersetIn (finalModel hG).carrier ZFSet.omega
  have hP : P ∈ (finalModel hG).carrier := powersetIn_mem omega_mem
  let R := R₀ ∩ ZFSet.prod P P
  have hR : R ∈ (finalModel hG).carrier := inter_mem hR₀ (prod_mem hP hP)
  have hRi {a b : ZFSet.{u}} (ha : a ∈ P) (hb : b ∈ P) :
      ZFSet.pair a b ∈ R ↔ ZFSet.pair a b ∈ R₀ :=
    ZFSet.mem_inter.trans (and_iff_left (ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩))
  have hF : IsFarOn ZFSet.omega P R := by
    obtain ⟨h1, h2, h3, h4, h5⟩ := hF₀
    refine ⟨fun a ha b hb h ↦ (hRi hb ha).mpr (h1 a ha b hb ((hRi ha hb).mp h)),
      fun a ha b hb h ↦ h2 a ha b hb ((hRi ha hb).mp h),
      fun a ha a' ha' b hb hs h ↦ (hRi ha hb).mpr (h3 a ha a' ha' b hb hs ((hRi ha' hb).mp h)),
      fun a ha a' ha' b hb c hc he h h' ↦ (hRi hc hb).mpr
        (h4 a ha a' ha' b hb c hc he ((hRi ha hb).mp h) ((hRi ha' hb).mp h')), fun a ha b hb h ↦ ?_⟩
    obtain ⟨c, hc, h, d, hd, hcd, h'⟩ := h5 a ha b hb ((hRi ha hb).mp h)
    exact ⟨c, hc, (hRi ha hc).mpr h, d, hd, hcd, (hRi hd hb).mpr h'⟩
  have hsp : IsSplittingFarOn ZFSet.omega P R := fun b hb hi ↦
    let ⟨a, ha, a', ha', h, h'⟩ := hsp₀ b hb hi
    ⟨a, ha, a', ha', (hRi ha ha').mpr h, h'⟩
  obtain ⟨α, hα, hb, R', hR', hRR, hsub, hF', hsp'⟩ := exists_stage_splittingFar hG hAll hCH hR
    (fun z hz ↦ (ZFSet.mem_inter.mp hz).2) hF hsp
  have hVN := stage_subset hG hα
  exact (h α hα hb R' hR' hsub hF' hsp').lift hVN hVN (fun _ h ↦ h)
    (stage_aleph1In_eq hG hAll hα) (hRR.trans fun z hz ↦ (ZFSet.mem_inter.mp hz).1)

end TopologyByExample.Forcing.StageReflect
