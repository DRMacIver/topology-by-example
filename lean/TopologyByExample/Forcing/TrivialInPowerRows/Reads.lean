/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Unpredictable.Extend
public import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Slalom

/-!
# Codes for sets of natural numbers in an iteration

Let `P` be the poset of a stage of a countable support iteration. A set `σ` of pairs `(n, p)`, for
natural numbers `n` and conditions `p`, codes the set of the `n` for which some `p` in the generic
filter has `(n, p) ∈ σ`. Each set of natural numbers in the model of the stage has such a code.
Codes of an earlier stage are codes of all later stages, with the same values: they are the codes
in which all conditions have their domains contained in the earlier stage.

A first-order relation between two sets of natural numbers, the value of a fixed name, and a
parameter is forced by the conditions in a set of the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel Unpredictable PPointLimit

/-- The set coded by `σ` with respect to the set `g` of conditions. -/
@[expose] noncomputable def read (g σ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun n ↦ ∃ p ∈ g, ZFSet.pair n p ∈ σ) ZFSet.omega

theorem read_subset {g σ : ZFSet.{u}} : read g σ ⊆ ZFSet.omega := ZFSet.sep_subset

theorem mem_read {g σ n : ZFSet.{u}} :
    n ∈ read g σ ↔ n ∈ ZFSet.omega ∧ ∃ p ∈ g, ZFSet.pair n p ∈ σ := ZFSet.mem_sep

/-- The sets which code sets of natural numbers. -/
@[expose] noncomputable def readCodes (V : Set ZFSet.{u}) [TransitiveModel V]
    (Q : ZFSet.{u}) : ZFSet.{u} :=
  powersetIn V (ZFSet.prod ZFSet.omega Q)

/-- All conditions of `Q` which occur in the code have their domains contained in `x`. -/
@[expose] def Below (Q σ x : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ p ∈ Q, ZFSet.pair n p ∈ σ → dom p ⊆ x

theorem Below.mono {Q σ x y : ZFSet.{u}} (h : Below Q σ x) (hxy : x ⊆ y) : Below Q σ y :=
  fun n hn p hp hm ↦ (h n hn p hp hm).trans hxy

section Codes

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q σ : ZFSet.{u}}

theorem readCodes_mem (hQ : Q ∈ V) : readCodes V Q ∈ V :=
  powersetIn_mem (prod_mem omega_mem hQ)

theorem mem_readCodes (hQ : Q ∈ V) :
    σ ∈ readCodes V Q ↔ σ ∈ V ∧ σ ⊆ ZFSet.prod ZFSet.omega Q :=
  mem_powersetIn (prod_mem omega_mem hQ)

theorem read_mem {g : ZFSet.{u}} (hg : g ∈ V) (hσ : σ ∈ V) : read g σ ∈ V :=
  sep_mem_of_definable (by zfdef) omega_mem

end Codes

section Stages

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {b c : ZFSet.{u}}
  {hb : b ∈ insert κ κ} {hc : c ∈ insert κ κ} {G : Set ZFSet.{u}} {σ a p : ZFSet.{u}}

/-- The conditions of an earlier stage are the conditions with domain contained in this stage. -/
theorem mem_stage_iff (hcb : c ⊆ b) : p ∈ (P S hc).P ↔ p ∈ (P S hb).P ∧ dom p ⊆ c := by
  constructor
  · exact fun hp ↦ ⟨mem_mono hb hcb hp, ((mem_csIterP S hc).mp hp).2.2.1⟩
  · rintro ⟨hp, hsub⟩
    have hh := (mem_csIterP S hb).mp hp
    have hr : restrict p c = p := by
      ext z
      rw [mem_restrict]
      refine ⟨fun h ↦ h.1, fun hz ↦ ?_⟩
      obtain ⟨γ, v, rfl⟩ := hh.2.1.1 z hz
      exact ⟨hz, γ, hsub (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩
    exact hr ▸ csIterP_restrict_mem S (csIter_isOrdinal S hc) (csIter_mem_M S hc)
      (csIter_mem_M S hb) hp

/-- Codes below an earlier stage have the same value at this stage. -/
theorem read_upTo (hcb : c ⊆ b) (hG : IsGeneric (P S hb) G)
    (hσ : σ ∈ readCodes M.carrier (P S hb).P) (hσc : Below (P S hb).P σ c) :
    read (genericSet (P S hc) (upTo S hc G)) σ = read (genericSet (P S hb) G) σ := by
  have := M.model
  have hs := ((mem_readCodes (P S hb).P_mem).mp hσ).2
  ext n
  rw [mem_read, mem_read]
  refine and_congr_right fun hn ↦ exists_congr fun p ↦ and_congr_left fun h ↦ ?_
  rw [mem_genericSet (upTo_generic hc hcb hG).subset, mem_genericSet hG.subset]
  have hp := (ZFSet.pair_mem_prod.mp (hs h)).2
  exact ⟨fun h ↦ h.2, fun h' ↦ ⟨(mem_stage_iff hcb).mpr ⟨hp, hσc n hn p hp h⟩, h'⟩⟩

/-- Each set of natural numbers in the model of an earlier stage has a code below this stage. -/
theorem exists_read (hcb : c ⊆ b) (hG : IsGeneric (P S hb) G)
    (ha : a ∈ (M.extend _ (upTo_generic hc hcb hG)).carrier) (haω : a ⊆ ZFSet.omega) :
    ∃ σ ∈ readCodes M.carrier (P S hb).P, Below (P S hb).P σ c ∧
      read (genericSet (P S hb) G) σ = a := by
  have := M.model
  have hK := upTo_generic hc hcb hG
  obtain ⟨τ, hτ, hτn, rfl⟩ := ha
  have h1 := (P S hc).one_mem
  have hck := definable2_check h1
  have hF := definable3_forcesMem (P S hc)
  have hd : Definable2 M.carrier fun n p ↦ ∃ m ∈ M.carrier, m = check (P S hc).one n ∧
      ForcesMem (P S hc) p m τ := by zfdef [hck, hF]
  let σ := ZFSet.pairSep (fun n p ↦ ∃ m ∈ M.carrier, m = check (P S hc).one n ∧
    ForcesMem (P S hc) p m τ) ZFSet.omega (P S hc).P
  have hm {n p : ZFSet.{u}} : ZFSet.pair n p ∈ σ ↔ n ∈ ZFSet.omega ∧ p ∈ (P S hc).P ∧
      ForcesMem (P S hc) p (check (P S hc).one n) τ := by
    constructor
    · intro h
      obtain ⟨n', hn, p', hp, he, m, -, rfl, hf⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hn, hp, hf⟩
    · rintro ⟨hn, hp, hf⟩
      exact ZFSet.mem_pairSep.mpr ⟨n, hn, p, hp, rfl, _, check_mem h1 (trans omega_mem hn), rfl, hf⟩
  have hσ : σ ∈ readCodes M.carrier (P S hb).P := by
    refine (mem_readCodes (P S hb).P_mem).mpr
      ⟨pairSep_mem hd omega_mem (P S hc).P_mem, fun z hz ↦ ?_⟩
    obtain ⟨n, hn, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_mono hb hcb hp⟩
  have hσc : Below (P S hb).P σ c := fun n _ p _ h ↦
    ((mem_stage_iff (hb := hb) hcb).mp (hm.mp h).2.1).2
  refine ⟨σ, hσ, hσc, ?_⟩
  rw [← read_upTo (hc := hc) hcb hG hσ hσc]
  ext n
  rw [mem_read]
  constructor
  · rintro ⟨hn, p, hp, h⟩
    have h' := (truth_mem hK (check_mem h1 (trans omega_mem hn)) hτ
      (isName_check (P S hc).one_mem_P n) hτn).mpr
        ⟨p, (mem_genericSet hK.subset).mp hp, (hm.mp h).2.2⟩
    rwa [val_check hK.one_mem] at h'
  · intro hn
    have hnω := haω hn
    obtain ⟨p, hp, hf⟩ := (truth_mem hK (check_mem h1 (trans omega_mem hnω)) hτ
      (isName_check (P S hc).one_mem_P n) hτn).mp (by rwa [val_check hK.one_mem])
    exact ⟨hnω, p, (mem_genericSet hK.subset).mpr hp, hm.mpr ⟨hnω, hK.subset hp, hf⟩⟩

/-- The value of a code below an earlier stage belongs to the model of this stage. -/
theorem read_mem_stage (hcb : c ⊆ b) (hG : IsGeneric (P S hb) G)
    (hσ : σ ∈ readCodes M.carrier (P S hb).P) (hσc : Below (P S hb).P σ c) :
    read (genericSet (P S hb) G) σ ∈ (M.extend _ (upTo_generic hc hcb hG)).carrier := by
  have := M.model
  have hK := upTo_generic hc hcb hG
  have : TransitiveModel (M.extend _ hK).carrier := (M.extend _ hK).model
  rw [← read_upTo (hc := hc) hcb hG hσ hσc]
  exact read_mem (genericSet_mem_genericExtension _ hK.toIsFilter)
    (subset_genericExtension _ hK.one_mem ((mem_readCodes (P S hb).P_mem).mp hσ).1)

end Stages

section Relation

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {F d : ZFSet.{u}}
  {T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

private theorem isRead_def (a g s w : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    (∀ n ∈ ρ a, n ∈ ρ w ∧ ∃ p ∈ ρ g, ZFSet.pair n p ∈ ρ s) ∧
      ∀ n ∈ ρ w, (∃ p ∈ ρ g, ZFSet.pair n p ∈ ρ s) → n ∈ ρ a :=
  (PureDelta0.ball a ((PureDelta0.mem 0 (w + 1)).and
    (PureDelta0.bex (g + 1) (PureDelta0.pair_mem 1 0 (s + 2))))).and
  (PureDelta0.ball w ((PureDelta0.bex (g + 1) (PureDelta0.pair_mem 1 0 (s + 2))).imp
    (PureDelta0.mem 0 (a + 1))))

private theorem isRead_iff {a g s : ZFSet.{u}} :
    ((∀ n ∈ a, n ∈ ZFSet.omega ∧ ∃ p ∈ g, ZFSet.pair n p ∈ s) ∧
      ∀ n ∈ ZFSet.omega, (∃ p ∈ g, ZFSet.pair n p ∈ s) → n ∈ a) ↔ a = read g s := by
  constructor
  · exact fun ⟨h1, h2⟩ ↦ ZFSet.ext fun n ↦
      (Iff.intro (h1 n) fun h ↦ h2 n h.1 h.2).trans mem_read.symm
  · rintro rfl
    exact ⟨fun n h ↦ mem_read.mp h, fun n h h' ↦ mem_read.mpr ⟨h, h'⟩⟩

/-- **Forcing a relation between coded sets.** The conditions which force a first-order relation `T`
between the sets with codes `σ` and `τ`, the value of the name `F` and the parameter `d` are given
by a set of the ground model, and each true instance is forced. -/
theorem exists_read_relation
    (hT : PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2) (ρ 3)) (hF : F ∈ M.carrier)
    (hFn : IsName P.P F) (hd : d ∈ M.carrier) :
    ∃ E ∈ M.carrier,
      (∀ q σ τ, ZFSet.pair q (ZFSet.pair σ τ) ∈ E → q ∈ P.P ∧
        σ ∈ readCodes M.carrier P.P ∧ τ ∈ readCodes M.carrier P.P ∧
          ∀ H (hH : IsGeneric P H), q ∈ H → T (M.extend P hH).carrier
            (read (genericSet P H) σ) (read (genericSet P H) τ) (val H F) d) ∧
      ∀ H (hH : IsGeneric P H), ∀ σ ∈ readCodes M.carrier P.P, ∀ τ ∈ readCodes M.carrier P.P,
        T (M.extend P hH).carrier (read (genericSet P H) σ) (read (genericSet P H) τ) (val H F) d →
          ∃ q ∈ H, ZFSet.pair q (ZFSet.pair σ τ) ∈ E := by
  have := M.model
  have hC := readCodes_mem (V := M.carrier) P.P_mem
  have hT' : PureFormula fun V (ρ : ℕ → ZFSet.{u}) ↦ ∃ σ ∈ V, ∃ τ ∈ V, ∃ a ∈ V, ∃ b ∈ V,
      ρ 0 = ZFSet.pair σ τ ∧
      ((∀ n ∈ a, n ∈ ρ 3 ∧ ∃ p ∈ ρ 1, ZFSet.pair n p ∈ σ) ∧
        ∀ n ∈ ρ 3, (∃ p ∈ ρ 1, ZFSet.pair n p ∈ σ) → n ∈ a) ∧
      ((∀ n ∈ b, n ∈ ρ 3 ∧ ∃ p ∈ ρ 1, ZFSet.pair n p ∈ τ) ∧
        ∀ n ∈ ρ 3, (∃ p ∈ ρ 1, ZFSet.pair n p ∈ τ) → n ∈ b) ∧ T V a b (ρ 2) (ρ 4) :=
    ((((PureDelta0.isPair 3 2 4).toPureFormula.and ((isRead_def 1 5 3 7).toPureFormula.and
      ((isRead_def 0 5 2 7).toPureFormula.and
        (hT.reindex fun | 0 => 1 | 1 => 0 | 2 => 6 | _ => 8)))).ex.ex.ex.ex)).of_iff
      fun _ _ _ _ ↦ Iff.rfl
  obtain ⟨E, hE, h1, h2⟩ := exists_forcing_relation M P hT' (Z := ZFSet.prod _ _) (prod_mem hC hC)
    (names := [F]) (consts := [ZFSet.omega, d]) (by simp [hF, hFn]) (by simp [hd, omega_mem])
  have key {H} (hH : IsGeneric P H) {σ τ : ZFSet.{u}} (hσ : σ ∈ readCodes M.carrier P.P)
      (hτ : τ ∈ readCodes M.carrier P.P) := by
    have : TransitiveModel (M.extend P hH).carrier := (M.extend P hH).model
    have hg := genericSet_mem_genericExtension P hH.toIsFilter
    have hs := subset_genericExtension P hH.one_mem
    have hσ' := hs ((mem_readCodes P.P_mem).mp hσ).1
    have hτ' := hs ((mem_readCodes P.P_mem).mp hτ).1
    exact (show (∃ σ' ∈ (M.extend P hH).carrier, ∃ τ' ∈ (M.extend P hH).carrier,
        ∃ a ∈ (M.extend P hH).carrier, ∃ b ∈ (M.extend P hH).carrier,
        ZFSet.pair σ τ = ZFSet.pair σ' τ' ∧
        ((∀ n ∈ a, n ∈ ZFSet.omega ∧ ∃ p ∈ genericSet P H, ZFSet.pair n p ∈ σ') ∧
          ∀ n ∈ ZFSet.omega, (∃ p ∈ genericSet P H, ZFSet.pair n p ∈ σ') → n ∈ a) ∧
        ((∀ n ∈ b, n ∈ ZFSet.omega ∧ ∃ p ∈ genericSet P H, ZFSet.pair n p ∈ τ') ∧
          ∀ n ∈ ZFSet.omega, (∃ p ∈ genericSet P H, ZFSet.pair n p ∈ τ') → n ∈ b) ∧
        T (M.extend P hH).carrier a b (val H F) d) ↔
        T (M.extend P hH).carrier (read (genericSet P H) σ) (read (genericSet P H) τ)
          (val H F) d from by
      simp only [isRead_iff]
      constructor
      · rintro ⟨σ', -, τ', -, a, -, b, -, he, rfl, rfl, h⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact h
      · exact fun h ↦ ⟨σ, hσ', τ, hτ', _, read_mem hg hσ', _, read_mem hg hτ', rfl, rfl, rfl, h⟩)
  refine ⟨E, hE, fun q σ τ h ↦ ?_, fun H hH σ hσ τ hτ h ↦ ?_⟩
  · obtain ⟨hq, hz, h⟩ := (h1 _ _).mp h
    obtain ⟨hσ, hτ⟩ := ZFSet.pair_mem_prod.mp hz
    exact ⟨hq, hσ, hτ, fun H hH hqH ↦ (key hH hσ hτ).mp (h H hH hqH)⟩
  · exact (h2 H hH _ (ZFSet.pair_mem_prod.mpr ⟨hσ, hτ⟩)).mp ((key hH hσ hτ).mpr h)

end Relation

end TopologyByExample.Forcing.TrivialInPowerRows
