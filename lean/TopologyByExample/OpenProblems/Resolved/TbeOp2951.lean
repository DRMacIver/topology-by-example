/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.Axioms.Independence.PFA
import TopologyByExample.Forcing.ProperTreeAxiom.Ground
import TopologyByExample.Forcing.ProperTreeAxiom.Transfer
import TopologyByExample.Forcing.Boolean.Elementary.Skolem
import TopologyByExample.Forcing.Boolean.Product.Extension
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.CohenSymmetry.Coding
import TopologyByExample.Forcing.Collapse.ToAlephOne
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.Definability.PureNotions
import TopologyByExample.Forcing.Iteration.FiniteSupport.Generic
import TopologyByExample.Forcing.Ambient.Ordinals
import TopologyByExample.Forcing.Ambient.Tree

/-!
# Character of the first uncountable ordinal in the collapse extension

This formalizes the positive side of Fleissner's argument for TBE-OP-2951,
using a supercompact cardinal for the chain condition.

A countably closed collapse gives a small intermediate extension containing
the relation of refinement among the basic neighborhoods. In that model we
show that any covering code added by the remaining forcing has a ground
model subcover. The whole power set of the index set in the intermediate
model has cardinality at most ℵ₁ in the full extension.

The decision and collapse arguments adapt Forcing.Extension.Decisions and
Forcing.Collapse.ToAlephOne by Claude, Gemini and Antigravity under
the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section
namespace TopologyByExample.OpenProblems.Resolved.TbeOp2951
open Forcing Forcing.TransitiveModel Forcing.Elementary

private abbrev Z := ZFSet.{0}
private abbrev W := ZFSet.omega.{0}

private def idx (K : Z) := ZFSet.prod K W

private def Tail (K R : Z) : Prop :=
  ∀ δ ∈ K, ∀ n ∈ W, ∀ γ ∈ δ, ∃ β ∈ δ, ∀ α ∈ δ, β ∈ α →
    ∃ k ∈ W, ZFSet.pair (ZFSet.pair α k) (ZFSet.pair δ n) ∈ R

private def Cover (K A : Z) : Prop :=
  ∀ α ∈ K, ∃ n ∈ W, ZFSet.pair α n ∈ A

private def Down (I R A : Z) : Prop :=
  ∀ i ∈ I, ∀ j ∈ I, ZFSet.pair i j ∈ R → j ∈ A → i ∈ A

private def Small (V : Set Z) (K I R : Z) : Prop :=
  ∃ B ∈ V, HasInjectionIn V B K ∧
    ∀ A ∈ V, Down I R A → Cover K A → ∃ E ∈ B, E ⊆ A ∧ Cover K E

section
variable {V : Set Z} [TransitiveModel V] {P : ForcingPoset V} {p q D R : Z}

private def Accept (D q α n : Z) : Prop := ZFSet.pair q (ZFSet.pair α n) ∈ D

private def Hit (D q α : Z) : Prop := ∃ n ∈ W, Accept D q α n

private structure Ready (P : ForcingPoset V) (p D R : Z) : Prop where
  start : p ∈ P.P
  internal : D ∈ V
  mono : ∀ q r i, P.Le r q → ZFSet.pair q i ∈ D → ZFSet.pair r i ∈ D
  meet : ∀ q ∈ P.P, P.Le q p → ∀ α ∈ aleph1In V, ∃ r ∈ P.P, P.Le r q ∧ Hit D r α
  pass : ∀ q ∈ P.P, P.Le q p → ∀ i ∈ idx (aleph1In V), ∀ j ∈ idx (aleph1In V),
    ZFSet.pair i j ∈ R → ZFSet.pair q j ∈ D → ZFSet.pair q i ∈ D
  avoid : ∀ q ∈ P.P, ∀ i ∈ idx (aleph1In V), ZFSet.pair q i ∉ D →
    ∃ r ∈ P.P, P.Le r q ∧ ∀ s ∈ P.P, P.Le s r → ZFSet.pair s i ∉ D

private theorem bounded (h : Ready P p D R) (hc : IsSigmaClosed V P)
    (hq : P.Le q p) {α : Z} (ha : α ∈ aleph1In V) :
    ∃ r ∈ P.P, P.Le r q ∧ ∀ β ∈ α, Hit D r β := by
  have hw : W ∈ V := omega_mem
  have hd := h.internal
  have hf : Definable2 V (fun β r ↦ Hit D r β) := by unfold Hit Accept; zfdef
  have he := hc.closedBelow.distributive aleph1In_mem isOrdinal_aleph1In ha
  obtain ⟨r, hr, hrq, hm⟩ := he _ hf (by
    rintro i _ a _ b _ hl ⟨n, hn, hh⟩
    exact ⟨n, hn, h.mono _ _ _ hl hh⟩) q hq.mem_left
  refine ⟨r, hr, hrq, fun β hb ↦ (hm β hb).resolve_right fun hno ↦ ?_⟩
  obtain ⟨s, hs, hsr, hh⟩ := h.meet r hr (hrq.trans hq) β
    (isOrdinal_aleph1In.isTransitive.mem_trans hb ha)
  exact hno _ hs hsr hh

end

section
variable {V : Set Z} [TransitiveModel V] {P : ForcingPoset V} {p q D R : Z}

private theorem misses (h : Ready P p D R) (hc : IsSigmaClosed V P)
    (hn : ¬ ∃ r ∈ P.P, P.Le r q ∧ ∀ β ∈ aleph1In V, Hit D r β) (hq : P.Le q p)
    {r : Z} (hr : P.Le r q) {γ : Z} (hg : γ ∈ aleph1In V) :
    ∃ β ∈ aleph1In V, γ ∈ β ∧ ¬ Hit D r β := by
  by_contra! he
  have hg' := (isLimitOrdinal_of_isCardinalIn aleph1In_mem isCardinalIn_aleph1In
    omega_subset_aleph1In).2.2 _ hg
  obtain ⟨s, hs, hsr, hh⟩ := bounded h hc (hr.trans hq) hg'
  refine hn ⟨_, hs, hsr.trans hr, fun β hb ↦ ?_⟩
  rcases (isOrdinal_aleph1In.mem hg).mem_trichotomous (isOrdinal_aleph1In.mem hb)
    with hβ | rfl | hβ
  · obtain ⟨n, hn', hn''⟩ := he _ hb hβ
    exact ⟨n, hn', h.mono _ _ _ hsr hn''⟩
  · exact hh _ (ZFSet.mem_insert _ _)
  exact hh _ (ZFSet.mem_insert_of_mem _ hβ)

-- A countable elementary submodel supplies δ and all the required strengthenings.
-- If a condition forces the failure of a ground cover, miss an ordinal below δ
-- arbitrarily high in δ and then exclude a refinement of each (δ, n) in turn.
private theorem dense (h : Ready P p D R) (hc : IsSigmaClosed V P)
    (hl : Tail (aleph1In V) R) (hq : P.Le q p) :
    ∃ r ∈ P.P, P.Le r q ∧ ∀ β ∈ aleph1In V, Hit D r β := by
  by_contra hn
  have hP := P.P_mem
  have hL := P.le_mem
  have hD := h.internal
  have hqv := trans hP hq.mem_left
  have ha := pair_mem (pair_mem hP hL) (pair_mem hD hqv)
  obtain ⟨θ, hθ, hr, h1, hm⟩ := exists_regular_uncountable_cardinal_with ha
  have ht : HThetaSize V θ := ⟨hθ, hr, h1⟩
  obtain ⟨K, hk, hK⟩ := exists_countableElemModel ht (singleton_mem ha)
    (fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hm) (isCountableIn_singleton ha)
  obtain ⟨h₁, h₂⟩ := hK.unpair (hk (ZFSet.mem_singleton.mpr rfl))
  obtain ⟨hpK, hlK⟩ := hK.unpair h₁
  obtain ⟨hdK, hqK⟩ := hK.unpair h₂
  let δ := K ∩ aleph1In V
  have hδ : δ ∈ aleph1In V := hK.inter_aleph1_isOrdinal.2
  have hδv := trans aleph1In_mem hδ
  have h0 : (∅ : Z) ∈ δ :=
    ZFSet.mem_inter.mpr ⟨hK.empty, omega_subset_aleph1In ZFSet.omega_zero⟩
  let A := ZFSet.sep (fun r ↦ r ∈ P.P ∧ P.Le r q) K
  have hA : A ∈ V := sep_mem_of_definable (by unfold ForcingPoset.Le; zfdef) hK.internal
  have hqa : q ∈ A := ZFSet.mem_sep.mpr ⟨hqK, hq.mem_left, .refl hq.mem_left⟩
  let Step (n r s : Z) := P.Le s r ∧ ∀ t ∈ P.P, P.Le t s → ¬ Accept D t δ n
  have hstep : Definable3 V Step := by unfold Step Accept ForcingPoset.Le; zfdef
  have hex : ∀ n ∈ W, ∀ r ∈ A, ∃ s ∈ A, Step n r s := by
    intro n hn' r hrr
    obtain ⟨hrK, hrp, hrq⟩ := ZFSet.mem_sep.mp hrr
    obtain ⟨γ, hg, href⟩ := hl δ hδ n hn' ∅ h0
    obtain ⟨hgK, hg'⟩ := ZFSet.mem_inter.mp hg
    have φ : PureDelta0 (fun ρ : ℕ → Z ↦ ρ 0 ∈ ρ 1 ∧ ρ 2 ∈ ρ 0 ∧
        ¬ ∃ m ∈ ρ 3, ZFSet.pair (ρ 4) (ZFSet.pair (ρ 0) m) ∈ ρ 5) :=
      (PureDelta0.mem 0 1).and
        ((PureDelta0.mem 2 0).and (PureDelta0.bex 3 (pair_pair_mem 5 1 0 6)).not)
    obtain ⟨α, haK, ha', hγα, hmiss⟩ := hK.find φ [aleph1In V, γ, W, r, D]
      (by simp [hK.first, hgK, show W ∈ K from hK.omega_in, hrK, hdK])
      (P := fun α ↦ α ∈ aleph1In V ∧ γ ∈ α ∧ ¬ Hit D r α)
      (fun _ _ ↦ Iff.rfl) (by
        obtain ⟨α, hα, hh⟩ := misses h hc hn hq hrq hg'
        exact ⟨α, hK.down hK.aleph1_mem hα, hα, hh⟩)
    obtain ⟨k, hkw, hki⟩ := href _ (ZFSet.mem_inter.mpr ⟨haK, ha'⟩) hγα
    have hi := ZFSet.pair_mem_prod.mpr ⟨ha', hkw⟩
    have hj := ZFSet.pair_mem_prod.mpr ⟨hδ, hn'⟩
    have hiK := hK.pair haK (hK.omega_sub hkw)
    have ψ : PureDelta0 (fun ρ : ℕ → Z ↦ ρ 0 ∈ ρ 1 ∧ ZFSet.pair (ρ 0) (ρ 2) ∈ ρ 3 ∧
        ∀ s ∈ ρ 1, ZFSet.pair s (ρ 0) ∈ ρ 3 → ZFSet.pair s (ρ 4) ∉ ρ 5) := by pure_delta0
    obtain ⟨s, hsK, hs, hsr, hno⟩ := hK.find ψ [P.P, r, P.le, ZFSet.pair α k, D]
      (by simp [hpK, hrK, hlK, hiK, hdK])
      (P := fun s ↦ s ∈ P.P ∧ P.Le s r ∧ ∀ t ∈ P.P, P.Le t s → ¬ Accept D t α k)
      (fun _ _ ↦ Iff.rfl) (by
        obtain ⟨s, hs, hh⟩ := h.avoid _ hrp _ hi (fun he ↦ hmiss ⟨k, hkw, he⟩)
        exact ⟨s, hK.down (hK.member hpK) hs, hs, hh⟩)
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hsK, hs, hsr.trans hrq⟩, hsr, fun t ht hts hh ↦
      hno t ht hts (h.pass t ht (((hts.trans hsr).trans hrq).trans hq) _ hi _ hj hki hh)⟩
  obtain ⟨f, hf, he, hseq⟩ := exists_omega_chain_of_step hA hqa hstep hex
  obtain ⟨hf, hu⟩ := (mem_funsIn omega_mem hA).mp hf
  have hu' : ZFSet.IsFunc W P.P f := by
    refine ⟨fun z hz ↦ ?_, hu.2⟩
    obtain ⟨n, hn', s, hs, rfl⟩ := ZFSet.mem_prod.mp (hu.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hn', (ZFSet.mem_sep.mp hs).2.1⟩
  obtain ⟨s, hs, hs'⟩ := hc f hf hu' (fun n ↦ (hseq n).1)
  have hsq : P.Le s q := he ▸ hs' 0
  obtain ⟨t, htt, hts, n, hn', hhit⟩ := h.meet _ hs (hsq.trans hq) _ hδ
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn'
  exact (hseq n).2 _ htt (hts.trans (hs' (n+1))) hhit

end

private theorem ground (M : CTM.{0}) {P : ForcingPoset M.carrier} {G : Set Z}
    (hG : IsGeneric P G) (hc : IsSigmaClosed M.carrier P) {R A : Z}
    (hr : R ∈ M.carrier) (hl : Tail (aleph1In M.carrier) R)
    (ha : A ∈ (M.extend P hG).carrier) (hd : Down (idx (aleph1In M.carrier)) R A)
    (hcov : Cover (aleph1In M.carrier) A) :
    ∃ E ∈ M.carrier, E ⊆ idx (aleph1In M.carrier) ∧ E ⊆ A ∧ Cover (aleph1In M.carrier) E := by
  let K := aleph1In M.carrier
  let I := idx K
  have hw : W ∈ M.carrier := omega_mem
  have hK : K ∈ M.carrier := aleph1In_mem
  have hI : I ∈ M.carrier := prod_mem hK hw
  obtain ⟨σ, hσ, hσn, rfl⟩ := ha
  let D := ZFSet.pairSep (fun q i ↦ ForcesMem P q (check P.one i) σ) P.P I
  have hD : D ∈ M.carrier := pairSep_mem (definable2_forcesCheckMem P hσ) P.P_mem hI
  have mem (q i : Z) :
      ZFSet.pair q i ∈ D ↔ q ∈ P.P ∧ i ∈ I ∧ ForcesMem P q (check P.one i) σ := by
    unfold D
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨q, ha, i, hb, rfl, h⟩⟩
  have mono : ∀ q r i, P.Le r q → ZFSet.pair q i ∈ D → ZFSet.pair r i ∈ D := by
    intro q r i hl hi
    obtain ⟨-, hi, hf⟩ := (mem q i).mp hi
    exact (mem r i).mpr ⟨hl.mem_left, hi, hf.mono hl⟩
  have truth (i) (hi : i ∈ I) : i ∈ val G σ ↔ ∃ q ∈ G, ZFSet.pair q i ∈ D := by
    have ht := truth_mem hG (check_mem P.one_mem (trans hI hi)) hσ (isName_check P.one_mem_P i) hσn
    rw [val_check hG.one_mem] at ht
    exact ht.trans ⟨fun ⟨q, hq, h⟩ ↦ ⟨q, hq, (mem q i).mpr ⟨hG.subset hq, hi, h⟩⟩,
      fun ⟨q, hq, h⟩ ↦ ⟨q, hq, ((mem q i).mp h).2.2⟩⟩
  have avoid : ∀ q ∈ P.P, ∀ i ∈ I, ZFSet.pair q i ∉ D →
      ∃ r ∈ P.P, P.Le r q ∧ ∀ s ∈ P.P, P.Le s r → ZFSet.pair s i ∉ D := by
    intro q hq i hi hn
    by_contra! h
    refine hn ((mem q i).mpr ⟨hq, hi, ForcesMem.of_dense hq fun r hr hrq ↦ ?_⟩)
    obtain ⟨s, hs, hsr, hh⟩ := h r hr hrq
    exact ⟨s, hs, hsr, ((mem s i).mp hh).2.2⟩
  have hP := P.P_mem
  have hL := P.le_mem
  let Bad (q : Z) := (¬ ∀ α ∈ K, ∃ r ∈ P.P, P.Le r q ∧ Hit D r α) ∨
    ∃ i ∈ I, ∃ j ∈ I, ZFSet.pair i j ∈ R ∧ ZFSet.pair q j ∈ D ∧
      ∀ r ∈ P.P, P.Le r q → ZFSet.pair r i ∉ D
  have hb : ZFSet.sep Bad P.P ∈ M.carrier :=
    sep_mem_of_definable (by unfold Bad Hit Accept ForcingPoset.Le; zfdef) hP
  obtain ⟨p, hp, -, hgood⟩ := exists_cond_avoiding_of_generic P hG hG.one_mem hb (by
    intro q hq hg
    rcases (ZFSet.mem_sep.mp hq).2 with hn | ⟨i, hi, j, hj, hij, hh, hn⟩
    · refine hn fun α hα ↦ ?_
      obtain ⟨n, hw', hn'⟩ := hcov _ hα
      obtain ⟨r, hr, hr'⟩ := (truth _ (ZFSet.pair_mem_prod.mpr ⟨hα, hw'⟩)).mp hn'
      obtain ⟨s, hs, hsq, hsr⟩ := hG.directed hg hr
      exact ⟨s, hG.subset hs, hsq, n, hw', mono _ _ _ hsr hr'⟩
    obtain ⟨r, hr, hr'⟩ := (truth i hi).mp (hd i hi j hj hij ((truth _ hj).mpr ⟨q, hg, hh⟩))
    obtain ⟨s, hs, hsq, hsr⟩ := hG.directed hg hr
    exact hn _ (hG.subset hs) hsq (mono _ _ _ hsr hr'))
  have hready : Ready P p D R := by
    refine ⟨hG.subset hp, hD, mono, fun q hq hqp ↦ ?_, ?_, avoid⟩
    · exact Classical.byContradiction fun hn ↦ hgood _ hq hqp (ZFSet.mem_sep.mpr ⟨hq, .inl hn⟩)
    intro q hq hqp i hi j hj hij hh
    by_contra hn
    obtain ⟨r, hr, hrq, hn⟩ := avoid _ hq _ hi hn
    exact hgood _ hr (hrq.trans hqp) (ZFSet.mem_sep.mpr
      ⟨hr, .inr ⟨i, hi, j, hj, hij, mono _ _ _ hrq hh, hn⟩⟩)
  obtain ⟨q, hq, hall, -⟩ := hG.meets_definable_denseBelow hp (Q := fun r ↦ ∀ α ∈ K, Hit D r α)
    (by unfold Hit Accept; zfdef) (fun _ _ h ↦ dense hready hc hl h)
  have hqM := trans hP (hG.subset hq)
  refine ⟨ZFSet.sep (fun i ↦ ZFSet.pair q i ∈ D) I, sep_mem_of_definable (by zfdef) hI,
    fun _ hi ↦ (ZFSet.mem_sep.mp hi).1, fun i hi ↦ ?_, fun α hα ↦ ?_⟩
  · exact (truth _ (ZFSet.mem_sep.mp hi).1).mpr ⟨q, hq, (ZFSet.mem_sep.mp hi).2⟩
  obtain ⟨n, hn, hh⟩ := hall _ hα
  exact ⟨n, hn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩, hh⟩⟩

section Levy
variable {V : Set Z} [TransitiveModel V] {A B p q : Z}

private def Typed (A K p : Z) :=
  ∀ z ∈ p, ∃ X ∈ A, ∃ i ∈ K, ∃ y ∈ X, z = ZFSet.pair (ZFSet.pair X i) y

private def levySet (V : Set Z) [TransitiveModel V] (A : Z) :=
  ZFSet.sep (fun p ↦ IsFunction p ∧ Typed A (aleph1In V) p)
    (cntSubsetsIn V (ZFSet.prod (ZFSet.prod A (aleph1In V)) (ZFSet.sUnion A)))

private theorem levySet_mem (ha : A ∈ V) : levySet V A ∈ V := by
  have hk : aleph1In V ∈ V := aleph1In_mem
  apply sep_mem_of_definable _ (cntSubsetsIn_mem (prod_mem (prod_mem ha hk) (sUnion_mem ha)))
  unfold Typed
  zfdef
  exact (pureDelta0_isFunction 0).toPureFormula.toDefinablePred

private theorem mem_set (ha : A ∈ V) : p ∈ levySet V A ↔
    p ∈ V ∧ IsCountableIn V p ∧ IsFunction p ∧ Typed A (aleph1In V) p := by
  unfold levySet
  rw [ZFSet.mem_sep, mem_cntSubsetsIn (prod_mem (prod_mem ha aleph1In_mem) (sUnion_mem ha))]
  refine ⟨fun ⟨⟨hv, _, hc⟩, h⟩ ↦ ⟨hv, hc, h⟩, fun ⟨hv, hc, hf, ht⟩ ↦
    ⟨⟨hv, fun z hz ↦ ?_, hc⟩, hf, ht⟩⟩
  obtain ⟨X, hx, i, hi, y, hy, rfl⟩ := ht z hz
  exact ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hi⟩, ZFSet.mem_sUnion.mpr ⟨X, hx, hy⟩⟩

private def levy (ha : A ∈ V) : ForcingPoset V :=
  supersetPoset (levySet_mem ha) ((mem_set ha).mpr
    ⟨empty_mem V, isCountableIn_empty, isFunction_empty, fun z hz ↦ (ZFSet.notMem_empty z hz).elim⟩)
    fun _ _ ↦ ZFSet.empty_subset _

private theorem mem_levy (ha : A ∈ V) : p ∈ (levy ha).P ↔
    p ∈ V ∧ IsCountableIn V p ∧ IsFunction p ∧ Typed A (aleph1In V) p := mem_set ha

private theorem le_levy (ha : A ∈ V) : (levy ha).Le p q ↔
    p ∈ (levy ha).P ∧ q ∈ (levy ha).P ∧ q ⊆ p := supersetPoset_le

private theorem closed (ha : A ∈ V) : IsSigmaClosed V (levy ha) := by
  intro f hv hf hs
  have hm (n : ℕ) : apply f (zfNat n) ∈ (levy ha).P := (hs n).mem_right
  have chain (n m : ℕ) (h : n ≤ m) : apply f (zfNat n) ⊆ apply f (zfNat m) := by
    induction m, h using Nat.le_induction with
    | base => exact fun _ hx ↦ hx
    | succ m _ ih => exact fun _ hx ↦ ((le_levy ha).mp (hs m)).2.2 (ih hx)
  have ranP := ran_subset_of_isFunc hf
  have hrc : IsCountableIn V (ran f) := hasInjectionIn_ran_of_func omega_mem hv hf
  have hu : ZFSet.sUnion (ran f) ∈ (levy ha).P := by
    refine (mem_levy ha).mpr ⟨sUnion_mem (ran_mem hv),
      isCountableIn_sUnion_of_isCountableIn (ran_mem hv) hrc
        (fun _ hx ↦ ((mem_levy ha).mp (ranP hx)).2.1),
      isFunction_sUnion (fun _ hx ↦ ((mem_levy ha).mp (ranP hx)).2.2.1) ?_, ?_⟩
    · intro p hp q hq
      obtain ⟨a, ha', rfl⟩ := (mem_ran_iff (isFunction_of_isFunc hf)).mp hp
      obtain ⟨b, hb', rfl⟩ := (mem_ran_iff (isFunction_of_isFunc hf)).mp hq
      rw [dom_eq_of_isFunc hf] at ha' hb'
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp ha'
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hb'
      exact (le_total n m).imp (chain _ _) (chain _ _)
    intro z hz
    obtain ⟨p, hp, hz⟩ := ZFSet.mem_sUnion.mp hz
    exact ((mem_levy ha).mp (ranP hp)).2.2.2 _ hz
  exact ⟨_, hu, fun n ↦ (le_levy ha).mpr ⟨hu, hm n, fun _ hz ↦ ZFSet.mem_sUnion.mpr
    ⟨_, apply_mem_ran_of_isFunc hf (mem_omega_iff.mpr ⟨n, rfl⟩), hz⟩⟩⟩

private theorem collapse (M : CTM.{0}) (ha : A ∈ M.carrier) {G : Set Z}
    (hg : IsGeneric (levy ha) G) {X : Z} (hx : X ∈ A) :
    HasInjectionIn (M.extend _ hg).carrier X (aleph1In M.carrier) := by
  have hxM := trans ha hx
  have hk : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hi : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hge : genericSet (levy ha) G ∈ (M.extend _ hg).carrier :=
    genericSet_mem_genericExtension _ hg.toIsFilter
  have hxe := hi hxM
  refine hasInjectionIn_of_selector (P := fun y i ↦
    ∃ q ∈ genericSet (levy ha) G, ZFSet.pair (ZFSet.pair X i) y ∈ q)
    hxe (hi hk) (by zfdef) ?_ ?_
  · intro y hy
    have hyM := trans hxM hy
    obtain ⟨q, hq, ⟨i, hI, h⟩, -⟩ := hg.meets_definable_denseBelow hg.one_mem
      (Q := fun q ↦ ∃ i ∈ aleph1In M.carrier, ZFSet.pair (ZFSet.pair X i) y ∈ q)
      (by zfdef) (by
        intro p hp _
        obtain ⟨hv, hc, hf, ht⟩ := (mem_levy ha).mp hp
        obtain ⟨i, hin, hn⟩ : ∃ i ∈ aleph1In M.carrier, ZFSet.pair X i ∉ dom p := by
          by_contra! hall
          refine not_isCountableIn_aleph1In (isCountableIn_of_hasInjectionIn hk hv
            (hasInjectionIn_of_selector (P := fun i z ↦
              ∃ b ∈ X, z = ZFSet.pair (ZFSet.pair X i) b) hk hv (by zfdef) ?_ ?_) hc)
          · intro i hin
            obtain ⟨b, hb⟩ := mem_dom.mp (hall i hin)
            obtain ⟨Y, -, j, -, c, hc', he⟩ := ht _ hb
            obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
            exact ⟨_, hb, _, hc', rfl⟩
          rintro i _ j _ z _ ⟨_, _, rfl⟩ ⟨_, _, he⟩
          exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).1).2
        have hv' := pair_mem (pair_mem hxM (trans hk hin)) hyM
        have hq : insert (ZFSet.pair (ZFSet.pair X i) y) p ∈ (levy ha).P := by
          refine (mem_levy ha).mpr ⟨insert_mem hv' hv, isCountableIn_insert hv' hv hc,
            isFunction_insert_pair hf hn, fun z hz ↦ ?_⟩
          rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
          · exact ⟨_, hx, _, hin, _, hy, rfl⟩
          exact ht z hz
        exact ⟨_, hq, (le_levy ha).mpr ⟨hq, hp, fun _ ↦ ZFSet.mem_insert_of_mem _⟩,
          i, hin, ZFSet.mem_insert _ _⟩)
    exact ⟨_, hI, _, (mem_genericSet hg.subset).mpr hq, h⟩
  rintro y _ y' _ i _ ⟨p, hp, hy⟩ ⟨q, hq, hy'⟩
  obtain ⟨r, hr, hrp, hrq⟩ := hg.directed ((mem_genericSet hg.subset).mp hp)
    ((mem_genericSet hg.subset).mp hq)
  exact ((mem_levy ha).mp (hg.subset hr)).2.2.1.2 _ _ _
    (((le_levy ha).mp hrp).2.2 hy) (((le_levy ha).mp hrq).2.2 hy')

end Levy

private theorem glue {V : Set Z} [TransitiveModel V] {A p q : Z} (ha : A ∈ V)
    (hp : p ∈ (levy ha).P) (hq : q ∈ (levy ha).P)
    (h : ∀ x y z, ZFSet.pair x y ∈ p → ZFSet.pair x z ∈ q → y = z) :
    p ∪ q ∈ (levy ha).P := by
  obtain ⟨hv, hc, hf, ht⟩ := (mem_levy ha).mp hp
  obtain ⟨hv', hc', hf', ht'⟩ := (mem_levy ha).mp hq
  refine (mem_levy ha).mpr ⟨union_mem hv hv', isCountableIn_union hv hv' hc hc',
    ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hf.1 x) (hf'.1 x), ?_⟩,
    fun x hx ↦ (ZFSet.mem_union.mp hx).elim (ht x) (ht' x)⟩
  intro x y z hy hz
  rcases ZFSet.mem_union.mp hy with hy | hy <;> rcases ZFSet.mem_union.mp hz with hz | hz
  exacts [hf.2 _ _ _ hy hz, h _ _ _ hy hz, (h _ _ _ hz hy).symm, hf'.2 _ _ _ hy hz]

section Large
variable {M : CTM.{0}} {κ : Z}

private def Agrees (p q : Z) :=
  ∀ x y, ZFSet.pair x y ∈ p → ∀ a b, ZFSet.pair a b ∈ q → x = a → y = b

private def Correct (p : Z) :=
  ∀ x y, ZFSet.pair x y ∈ p → ∀ X i, x = ZFSet.pair X i → y ∈ X

open PureDelta0 in
private theorem typed_formula : PureFormula fun V ρ ↦
    ∀ α ∈ ρ 0, ∃ p ∈ ρ 1, ZFSet.pair α p ∈ ρ 2 ∧ HasInjectionIn V p (ρ 3) ∧
      Correct p ∧ ∀ β ∈ α, ∀ q ∈ ρ 1, ZFSet.pair β q ∈ ρ 2 → ¬ Agrees p q := by
  have h : PureDelta0 fun ρ : ℕ → Z ↦
      Correct (ρ 0) ∧ ∀ β ∈ ρ 1, ∀ q ∈ ρ 3, ZFSet.pair β q ∈ ρ 4 → ¬ Agrees (ρ 0) q :=
    (ball_pair_mem 0 (ball_pair 1 (mem 2 1))).and
      (ball 1 (ball 4 ((pair_mem 1 0 6).imp
        (ball_pair_mem 2 (ball_pair_mem 2 ((eq 3 1).imp (eq 2 0)))).not)))
  exact PureFormula.ball 0 (PureFormula.bex 2 ((pair_mem 1 0 4).toPureFormula.and
    ((PureFormula.hasInjectionIn 0 5).and h.toPureFormula)))

private theorem lift_pred {U : Z} (h : IsSupercompactIn M.carrier κ)
    (u : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ κ U)
    {F : Set Z → (ℕ → Z) → Prop} (hf : PureFormula F) {ρ : ℕ → Z}
    (hρ : ∀ i, ρ i ∈ M.carrier) :
    F M.carrier ρ ↔ F (ultrapowerCTM M h.1 h.2.1 h.1 u).carrier
      (ultrapowerEmb M.carrier h.1 h.2.1 h.1 u ∘ ρ) := by
  obtain ⟨φ, hφ⟩ := hf
  let N := ultrapowerCTM M h.1 h.2.1 h.1 u
  exact (hφ _ trans _ hρ).symm.trans ((ultrapowerEmb_elementary h.1 h.2.1 h.1 u φ ρ hρ).trans
    (hφ N.carrier trans _ (fun n ↦ ultrapowerEmb_mem_carrier h.1 h.2.1 h.1 u (hρ n))))

private theorem levy_sub (h : IsSupercompactIn M.carrier κ) :
    (levy (vStageIn_mem h.1)).P ⊆ vStageIn M.carrier κ := by
  intro p hp
  obtain ⟨hv, hc, -, ht⟩ := (mem_levy (vStageIn_mem h.1)).mp hp
  refine mem_vStageIn_of_subset_and_small h.1 h.2.1 h.2.2.1 hv ?_ ⟨_, h.2.1, hc⟩
  intro z hz
  obtain ⟨X, hx, i, hi, y, hy, rfl⟩ := ht z hz
  have hcard := h.2.2.1.1
  have hi' := hcard.1.isTransitive.mem_trans hi (aleph1In_mem_of_isSupercompactIn h)
  exact pair_mem_vStageIn h.1 h.2.1 hcard
    (pair_mem_vStageIn h.1 h.2.1 hcard hx (mem_vStageIn_of_mem h hi'))
    (vStageIn_trans h.1 hcard.1 hx hy)

-- The condition at index κ in the ultrapower has a countable restriction to Vκ.
-- Reflect a condition extending this restriction back to the original antichain.
private theorem kcc (h : IsSupercompactIn M.carrier κ) :
    HasKappaCC M.carrier (levy (vStageIn_mem h.1)) κ := by
  intro C hv hc
  by_contra hn
  have ha := vStageIn_mem h.1
  have hcard := h.2.2.1.1
  obtain ⟨f, hf, hi⟩ := hasInjectionIn_of_not_exists_lt_card h.1 hcard hv hn
  obtain ⟨U, _, u⟩ := h.2.2.2 κ h.1 hcard.1 (fun _ h ↦ h)
  let N := ultrapowerCTM M h.1 h.2.1 h.1 u
  let j := ultrapowerEmb M.carrier h.1 h.2.1 h.1 u
  have fix {x} (hx : x ∈ vStageIn M.carrier κ) : j x = x := ultrapowerEmb_eq_self h h.1 u hx
  have hw := fix (mem_vStageIn_of_mem h h.2.1)
  have hkj : κ ∈ j κ := j_U_kappa_gt_lambda h.1 h.2.1 hcard h.1 hcard.1 u
  have hsub : N.carrier ⊆ M.carrier := ultrapowerCarrier_subset h.1 h.2.1 h.1 u
  have hρ : ∀ i, envCons κ (envCons C (envCons f (fun _ ↦ W))) i ∈ M.carrier :=
    envCons_mem h.1 (envCons_mem hv (envCons_mem hf (fun _ ↦ omega_mem)))
  have ht : ∀ α ∈ j κ, ∃ p ∈ j C, ZFSet.pair α p ∈ j f ∧ HasInjectionIn N.carrier p (j W) ∧
      Correct p ∧ ∀ β ∈ α, ∀ q ∈ j C, ZFSet.pair β q ∈ j f → ¬ Agrees p q := by
    apply (lift_pred h u typed_formula hρ).mp
    intro α hα
    have hp := apply_mem_codomain hi.1 hα
    have hfp := pair_apply_mem_of_isFunc hi.1 hα
    obtain ⟨-, hcount, -, hp'⟩ := (mem_levy ha).mp (hc.1 hp)
    refine ⟨_, hp, hfp, hcount, ?_, ?_⟩
    · rintro x y hy X i rfl
      obtain ⟨Y, -, l, -, b, hb, e⟩ := hp' _ hy
      obtain ⟨e', rfl⟩ := ZFSet.pair_inj.mp e
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
      exact hb
    intro β hβ q hq hqf hag
    have hβ' := hcard.1.isTransitive.mem_trans hβ hα
    have hne : apply f α ≠ q := by
      rintro rfl
      exact ZFSet.mem_irrefl _ (hi.2 _ hα _ hβ' _ hp hfp hqf ▸ hβ)
    have hu := glue ha (hc.1 hp) (hc.1 hq) (fun x y z hy hz ↦ hag x y hy x z hz rfl)
    exact hc.2 _ hp _ hq hne ⟨_, hu,
      (le_levy ha).mpr ⟨hu, hc.1 hp, fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)⟩,
      (le_levy ha).mpr ⟨hu, hc.1 hq, fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩⟩
  rw [hw] at ht
  obtain ⟨p, hp, hfp, hpc, htype, hn⟩ := ht _ hkj
  have hcN : j C ∈ N.carrier := ultrapowerEmb_mem_carrier h.1 h.2.1 h.1 u hv
  have hpM := hsub (trans hcN hp)
  let r := p ∩ vStageIn M.carrier κ
  have hrM : r ∈ M.carrier := inter_mem hpM ha
  have hr : j r = r := fix (mem_vStageIn_of_subset_and_small h.1 h.2.1 h.2.2.1 hrM
    (fun _ hz ↦ (ZFSet.mem_inter.mp hz).2) ⟨_, h.2.1, isCountableIn_of_subset hrM hpM
      (fun _ hz ↦ (ZFSet.mem_inter.mp hz).1) (hpc.in_larger_model hsub)⟩)
  have ψ : PureDelta0 fun ρ : ℕ → Z ↦
      ∃ α ∈ ρ 0, ∃ q ∈ ρ 1, ZFSet.pair α q ∈ ρ 2 ∧ ρ 3 ⊆ q := by pure_delta0
  have ht' := lift_pred h u ψ.toPureFormula
    (envCons_mem h.1 (envCons_mem hv (envCons_mem hf (fun _ ↦ hrM))))
  change (∃ α ∈ κ, ∃ q ∈ C, ZFSet.pair α q ∈ f ∧ r ⊆ q) ↔
    (∃ α ∈ j κ, ∃ q ∈ j C, ZFSet.pair α q ∈ j f ∧ j r ⊆ q) at ht'
  rw [hr] at ht'
  obtain ⟨β, hβ, q, hq, hqf, hrq⟩ :=
    ht'.mpr ⟨_, hkj, _, hp, hfp, fun _ hz ↦ (ZFSet.mem_inter.mp hz).1⟩
  have hfq : j q = q := fix (levy_sub h (hc.1 hq))
  have hfb : j β = β := fix (mem_vStageIn_of_mem h hβ)
  have χ : PureDelta0 fun ρ : ℕ → Z ↦ ρ 0 ∈ ρ 1 ∧ ZFSet.pair (ρ 2) (ρ 0) ∈ ρ 3 :=
    by pure_delta0
  have hj : j q ∈ j C ∧ ZFSet.pair (j β) (j q) ∈ j f :=
    (lift_pred h u χ.toPureFormula (envCons_mem (trans hv hq)
      (envCons_mem hv (envCons_mem (trans h.1 hβ) (fun _ ↦ hf))))).mp ⟨hq, hqf⟩
  rw [hfq, hfb] at hj
  refine hn _ hβ _ hj.1 hj.2 ?_
  rintro x y hy a b hb rfl
  obtain ⟨-, -, hfun, htq⟩ := (mem_levy ha).mp (hc.1 hq)
  obtain ⟨X, hx, i, hi, z, -, he⟩ := htq _ hb
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  have hi' := hcard.1.isTransitive.mem_trans hi (aleph1In_mem_of_isSupercompactIn h)
  exact hfun.2 _ _ _ (hrq (ZFSet.mem_inter.mpr ⟨hy, pair_mem_vStageIn h.1 h.2.1 hcard
    (pair_mem_vStageIn h.1 h.2.1 hcard hx (mem_vStageIn_of_mem h hi'))
    (vStageIn_trans h.1 hcard.1 hx (htype _ _ hy X i rfl))⟩)) hb

end Large

private def part {V : Set Z} [TransitiveModel V] {S : Z} (hs : S ∈ V) (G : Set Z) : Set Z :=
  {p | p ∈ (levy hs).P ∧ p ∈ G}

section Support
variable {M : CTM.{0}} {κ I S : Z}

private theorem stage_union (h : IsSupercompactIn M.carrier κ) {X : Z}
    (hx : X ∈ vStageIn M.carrier κ) : ZFSet.sUnion X ∈ vStageIn M.carrier κ := by
  have he := @mem_vStageIn_iff _ _ _ h.1 h.2.2.1.1.1
  obtain ⟨hv, hr⟩ := he.mp hx
  exact he.mpr ⟨sUnion_mem hv, (ZFSet.rank_sUnion_le _).trans_lt hr⟩

private theorem stage_down (h : IsSupercompactIn M.carrier κ) {X : Z}
    (hx : X ∈ vStageIn M.carrier κ) : X ⊆ vStageIn M.carrier κ :=
  fun _ hy ↦ vStageIn_trans h.1 h.2.2.1.1.1 hx hy

private theorem stage_levy (h : IsSupercompactIn M.carrier κ)
    (hs : S ∈ vStageIn M.carrier κ) :
    (levy (trans (vStageIn_mem h.1) hs)).P ∈ vStageIn M.carrier κ := by
  have hc := h.2.2.1.1
  have hsm := trans (vStageIn_mem h.1) hs
  have hk := mem_vStageIn_of_mem h (aleph1In_mem_of_isSupercompactIn h)
  have hu := prod_mem_vStageIn h.1 h.2.1 hc
    (prod_mem_vStageIn h.1 h.2.1 hc hs hk) (stage_union h hs)
  refine subset_mem_vStageIn h.1 hc (levy hsm).P_mem ?_
    (powersetIn_mem_vStageIn h.1 h.2.1 hc hu)
  intro p hp
  obtain ⟨hv, -, -, ht⟩ := (mem_levy hsm).mp hp
  refine (mem_powersetIn (trans (vStageIn_mem h.1) hu)).mpr ⟨hv, fun z hz ↦ ?_⟩
  obtain ⟨X, hx, i, hi, y, hy, rfl⟩ := ht z hz
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hi⟩, ZFSet.mem_sUnion_of_mem hy hx⟩

private theorem stage_names (h : IsSupercompactIn M.carrier κ)
    (hs : S ∈ vStageIn M.carrier κ) (hi : I ∈ vStageIn M.carrier κ) :
    funsIn M.carrier I (antichainsIn M.carrier (levy (trans (vStageIn_mem h.1) hs))) ∈
      vStageIn M.carrier κ := by
  let P := levy (trans (vStageIn_mem h.1) hs)
  have hc := h.2.2.1.1
  have hm := trans (vStageIn_mem h.1) hi
  have ha : antichainsIn M.carrier P ∈ vStageIn M.carrier κ := by
    refine subset_mem_vStageIn h.1 hc (antichainsIn_mem P) ?_
      (powersetIn_mem_vStageIn h.1 h.2.1 hc (stage_levy h hs))
    intro a ha
    obtain ⟨hv, hanti⟩ := (mem_antichainsIn P).mp ha
    exact (mem_powersetIn P.P_mem).mpr ⟨hv, hanti.1⟩
  refine subset_mem_vStageIn h.1 hc (funsIn_mem hm (antichainsIn_mem P)) ?_
    (powersetIn_mem_vStageIn h.1 h.2.1 hc (prod_mem_vStageIn h.1 h.2.1 hc hi ha))
  intro f hf
  obtain ⟨hv, hfunc⟩ := (mem_funsIn hm (antichainsIn_mem P)).mp hf
  exact (mem_powersetIn (prod_mem hm (antichainsIn_mem P))).mpr ⟨hv, hfunc.1⟩

-- Each antichain in the nice name is small. Five unions reach the coordinates X
-- in the Kuratowski pairs ((X, i), y) of the conditions.
private theorem stage_support (h : IsSupercompactIn M.carrier κ)
    (hi : I ∈ vStageIn M.carrier κ) {G : Set Z}
    (hg : IsGeneric (levy (vStageIn_mem h.1)) G) {R : Z} (hr : R ∈ (M.extend _ hg).carrier) :
    ∃ S, ∃ hs : S ∈ vStageIn M.carrier κ, ∀ g :
      IsGeneric (levy (trans (vStageIn_mem h.1) hs)) (part (trans (vStageIn_mem h.1) hs) G),
      I ∩ R ∈ (M.extend (levy (trans (vStageIn_mem h.1) hs)) g).carrier := by
  obtain ⟨τ, hτ, hn, rfl⟩ := hr
  let P := levy (vStageIn_mem h.1)
  have hm := trans (vStageIn_mem h.1) hi
  obtain ⟨F, hf, -, ht⟩ := ccc_nice_antichain_map M P hm hτ hn
  obtain ⟨hf, hu⟩ := (mem_funsIn hm (antichainsIn_mem P)).mp hf
  let U := ZFSet.sUnion (ran F)
  have hU : U ∈ vStageIn M.carrier κ := by
    obtain ⟨γ, hγ, hin⟩ := exists_hasInjectionIn_of_mem_vStageIn h hi
    have hsm := hasInjectionIn_trans (ran_mem hf) hm (trans h.1 hγ)
      (hasInjectionIn_ran_of_func hm hf hu) hin
    have ac (x) (hx : x ∈ ran F) := (mem_antichainsIn P).mp (ran_subset_of_isFunc hu hx)
    refine mem_vStageIn_of_subset_and_small h.1 h.2.1 h.2.2.1 (sUnion_mem (ran_mem hf)) ?_
      (hasInjectionIn_sUnion_lt_of_regular h.1 h.2.2.1 h.2.1 (ran_mem hf) ⟨_, hγ, hsm⟩
        (fun x hx ↦ kcc h _ (ac _ hx).1 (ac _ hx).2))
    intro p hp
    obtain ⟨x, hx, hp⟩ := ZFSet.mem_sUnion.mp hp
    exact levy_sub h ((ac _ hx).2.1 hp)
  let S := U.sUnion.sUnion.sUnion.sUnion.sUnion
  have hs : S ∈ vStageIn M.carrier κ := stage_union h (stage_union h (stage_union h
    (stage_union h (stage_union h hU))))
  have hv := trans (vStageIn_mem h.1) hs
  refine ⟨_, hs, fun g ↦ ?_⟩
  let N := M.extend (levy hv) g
  have he : M.carrier ⊆ N.carrier := subset_genericExtension _ g.one_mem
  have hgn : genericSet (levy hv) (part hv G) ∈ N.carrier :=
    genericSet_mem_genericExtension _ g.toIsFilter
  have hfn := he hf
  let R' := ZFSet.sep (fun x ↦ ∃ p ∈ genericSet (levy hv) (part hv G),
    ∃ a ∈ ran F, ZFSet.pair x a ∈ F ∧ p ∈ a) I
  have hrn := he (ran_mem hf)
  have hr' : R' ∈ N.carrier := sep_mem_of_definable (by zfdef) (he hm)
  suffices I ∩ val G τ = R' by rw [this]; exact hr'
  refine ZFSet.ext fun x ↦ ?_
  unfold R'
  rw [ZFSet.mem_inter, ZFSet.mem_sep]
  refine and_congr_right fun hx ↦ ?_
  rw [ht x hx G hg]
  constructor
  · rintro ⟨p, hp, hpG⟩
    have hx' := apply_mem_ran_of_isFunc hu hx
    have hpu : p ∈ U := ZFSet.mem_sUnion_of_mem hp hx'
    refine ⟨p, (mem_genericSet g.subset).mpr ⟨?_, hpG⟩, _, hx', pair_apply_mem_of_isFunc hu hx, hp⟩
    obtain ⟨hpM, hc, hf, htp⟩ := (mem_levy (vStageIn_mem h.1)).mp (hg.subset hpG)
    refine (mem_levy hv).mpr ⟨hpM, hc, hf, fun z hz ↦ ?_⟩
    obtain ⟨X, -, i, hi', y, hy, rfl⟩ := htp z hz
    refine ⟨X, ?_, i, hi', y, hy, rfl⟩
    have hp' := ZFSet.mem_sUnion_of_mem hz hpu
    have descend {a b t : Z} (h : ZFSet.pair a b ∈ t) : a ∈ t.sUnion.sUnion :=
      ZFSet.mem_sUnion_of_mem (ZFSet.mem_singleton.mpr rfl)
        (ZFSet.mem_sUnion_of_mem (ZFSet.mem_pair.mpr (.inl rfl)) h)
    exact descend (descend hp')
  rintro ⟨p, hp, a, -, hxa, hpa⟩
  obtain rfl := (pair_mem_iff_apply_eq hu hx).mp hxa
  exact ⟨p, hpa, ((mem_genericSet g.subset).mp hp).2⟩

end Support

section Split
variable {V : Set Z} [TransitiveModel V] {G : Set Z} {A S p q : Z}

private theorem mono_levy {ha : A ∈ V} {hs : S ∈ V} (h : S ⊆ A)
    (hp : p ∈ (levy hs).P) : p ∈ (levy ha).P := by
  obtain ⟨hv, hc, hf, ht⟩ := (mem_levy hs).mp hp
  refine (mem_levy ha).mpr ⟨hv, hc, hf, fun z hz ↦ ?_⟩
  obtain ⟨X, hx, he⟩ := ht z hz
  exact ⟨X, h hx, he⟩

private theorem part_filter {ha : A ∈ V} (hs : S ∈ V) (h : S ⊆ A)
    (hg : IsGeneric (levy ha) G) : IsFilter (levy hs) (part hs G) := by
  refine ⟨fun _ hp ↦ hp.1, ⟨(levy hs).one_mem_P, hg.one_mem⟩, ?_, ?_⟩
  · rintro p q ⟨hp, hpg⟩ hq hle
    have hq' : q ∈ (levy ha).P := mono_levy h hq
    exact ⟨hq, hg.upward hpg hq' ((le_levy ha).mpr
      ⟨hg.subset hpg, hq', ((le_levy hs).mp hle).2.2⟩)⟩
  rintro p q ⟨hp, hpg⟩ ⟨hq, hqg⟩
  obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hpg hqg
  have hp' := ((le_levy ha).mp hrp).2.2
  have hq' := ((le_levy ha).mp hrq).2.2
  have hf := ((mem_levy ha).mp (hg.subset hr)).2.2.1
  have hu := glue hs hp hq (fun _ _ _ hx hy ↦ hf.2 _ _ _ (hp' hx) (hq' hy))
  have hu' : p ∪ q ∈ (levy ha).P := mono_levy h hu
  have hug := hg.upward hr hu' ((le_levy ha).mpr ⟨hg.subset hr, hu',
    fun _ hz ↦ (ZFSet.mem_union.mp hz).elim (fun hz ↦ hp' hz) (fun hz ↦ hq' hz)⟩)
  exact ⟨_, ⟨hu, hug⟩, (le_levy hs).mpr ⟨hu, hp, fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz)⟩,
    (le_levy hs).mpr ⟨hu, hq, fun _ hz ↦ ZFSet.mem_union.mpr (.inr hz)⟩⟩

private theorem half {ha : A ∈ V} (hs : S ∈ V) (hp : p ∈ (levy ha).P) :
    ∃ s ∈ (levy hs).P, s ⊆ p ∧ ∀ X ∈ S, ∀ i ∈ aleph1In V, ∀ y ∈ X,
      ZFSet.pair (ZFSet.pair X i) y ∈ p → ZFSet.pair (ZFSet.pair X i) y ∈ s := by
  let s := ZFSet.sep (fun z ↦ ∃ X ∈ S, ∃ i ∈ aleph1In V, ∃ y ∈ X,
    z = ZFSet.pair (ZFSet.pair X i) y) p
  obtain ⟨hv, hc, hf, -⟩ := (mem_levy ha).mp hp
  have hk : aleph1In V ∈ V := aleph1In_mem
  have hsm : s ∈ V := sep_mem_of_definable (by zfdef) hv
  have hsub : s ⊆ p := fun _ hz ↦ (ZFSet.mem_sep.mp hz).1
  exact ⟨s, (mem_levy hs).mpr ⟨hsm, isCountableIn_of_subset hsm hv hsub hc,
    ⟨fun z hz ↦ hf.1 z (hsub hz), fun _ _ _ hx hy ↦ hf.2 _ _ _ (hsub hx) (hsub hy)⟩,
    fun _ hz ↦ (ZFSet.mem_sep.mp hz).2⟩, hsub, fun X hx i hi y hy hz ↦
      ZFSet.mem_sep.mpr ⟨hz, X, hx, i, hi, y, hy, rfl⟩⟩

private theorem split_condition {ha : A ∈ V} (hs : S ∈ V) (hp : p ∈ (levy ha).P) :
    ∃ s ∈ (levy hs).P, ∃ t ∈ (levy (sdiff_mem ha hs)).P, p = s ∪ t := by
  obtain ⟨s, hs', hsp, hsub⟩ := half hs hp
  obtain ⟨t, ht', htp, hsub'⟩ := half (sdiff_mem ha hs) hp
  refine ⟨_, hs', _, ht', ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦
    (ZFSet.mem_union.mp hz).elim (fun h ↦ hsp h) (fun h ↦ htp h)⟩⟩
  obtain ⟨X, hx, i, hi, y, hy, rfl⟩ := ((mem_levy ha).mp hp).2.2.2 z hz
  by_cases h : X ∈ S
  · exact ZFSet.mem_union.mpr (.inl (hsub X h i hi y hy hz))
  exact ZFSet.mem_union.mpr (.inr (hsub' X (ZFSet.mem_sdiff.mpr ⟨hx, h⟩) i hi y hy hz))

private theorem joint {ha : A ∈ V} (hs : S ∈ V) (h : S ⊆ A)
    (hg : IsGeneric (levy ha) G) :
    IsGeneric (prodPoset (levy hs) (levy (sdiff_mem ha hs)))
      (Product.joint (part hs G) (part (sdiff_mem ha hs) G)) := by
  have ht := sdiff_mem ha hs
  have h' : A \ S ⊆ A := fun _ h ↦ (ZFSet.mem_sdiff.mp h).1
  refine ⟨Product.joint_filter (part_filter hs h hg) (part_filter ht h' hg), ?_⟩
  intro D hv hd
  have hP := (levy hs).P_mem
  have hQ := (levy ht).P_mem
  obtain ⟨r, hr, ⟨s, hs', t, ht', hD, hsr, htr⟩, -⟩ :=
    hg.meets_definable_denseBelow hg.one_mem (Q := fun r ↦
      ∃ s ∈ (levy hs).P, ∃ t ∈ (levy ht).P, ZFSet.pair s t ∈ D ∧ s ⊆ r ∧ t ⊆ r)
      (by zfdef) (by
        intro p hp _
        obtain ⟨s, hsp, t, htp, rfl⟩ := split_condition hs hp
        obtain ⟨z, hz, hl⟩ := hd _ (ZFSet.pair_mem_prod.mpr ⟨hsp, htp⟩)
        obtain ⟨s', hsp', t', htp', rfl⟩ := ZFSet.mem_prod.mp hl.mem_left
        obtain ⟨hls, hlt⟩ := prodPoset_le_iff.mp hl
        have hsA : s' ∈ (levy ha).P := mono_levy h hsp'
        have htA : t' ∈ (levy ha).P := mono_levy h' htp'
        have hu : s' ∪ t' ∈ (levy ha).P := by
          refine glue ha hsA htA fun x y z hy hz ↦ ?_
          obtain ⟨X, hx, i, -, v, -, he⟩ := ((mem_levy hs).mp hsp').2.2.2 _ hy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          obtain ⟨Y, hy, j, -, w, -, e⟩ := ((mem_levy ht).mp htp').2.2.2 _ hz
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp e).1
          exact ((ZFSet.mem_sdiff.mp hy).2 hx).elim
        refine ⟨_, hu, (le_levy ha).mpr ⟨hu, hp, fun _ hz ↦ ?_⟩, _, hsp', _, htp', hz,
          fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩
        exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hz).imp
          (fun hx ↦ ((le_levy hs).mp hls).2.2 hx) (fun hx ↦ ((le_levy ht).mp hlt).2.2 hx)))
  have hsA : s ∈ (levy ha).P := mono_levy h hs'
  have htA : t ∈ (levy ha).P := mono_levy h' ht'
  exact ⟨_, Product.mem_joint.mpr
    ⟨⟨hs', hg.upward hr hsA ((le_levy ha).mpr ⟨hg.subset hr, hsA, hsr⟩)⟩,
      ⟨ht', hg.upward hr htA ((le_levy ha).mpr ⟨hg.subset hr, htA, htr⟩)⟩⟩, hD⟩

end Split

section Factor
variable {M : CTM.{0}} {G : Set Z} {A S : Z}

private theorem generic_left {ha : A ∈ M.carrier} (hs : S ∈ M.carrier) (h : S ⊆ A)
    (hg : IsGeneric (levy ha) G) : IsGeneric (levy hs) (part hs G) := by
  have hj := joint hs h hg
  obtain ⟨h₁, h₂, hprod⟩ := prod_generic_split hj
  suffices (prodInl (levy hs) (levy (sdiff_mem ha hs))).preimage
      (Product.joint (part hs G) (part (sdiff_mem ha hs) G)) = part hs G by
    rw [this] at h₁
    exact h₁
  ext p
  have hmem := (hprod p (levy (sdiff_mem ha hs)).one).symm.trans Product.mem_joint
  have h' := part_filter (sdiff_mem ha hs) (fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1) hg
  exact ⟨fun hp ↦ (hmem.mp ⟨hp, h₂.one_mem⟩).1, fun hp ↦ (hmem.mpr ⟨hp, h'.one_mem⟩).1⟩

private theorem intermediate {ha : A ∈ M.carrier} {hs : S ∈ M.carrier}
    (hg : IsGeneric (levy ha) G) (g : IsGeneric (levy hs) (part hs G)) :
    (M.extend _ g).carrier ⊆ (M.extend _ hg).carrier := by
  have he : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hgf : genericSet (levy ha) G ∈ (M.extend _ hg).carrier :=
    genericSet_mem_genericExtension _ hg.toIsFilter
  refine genericExtension_subset_of_mem _ g.subset he ?_
  suffices genericSet (levy hs) (part hs G) = (levy hs).P ∩ genericSet (levy ha) G by
    rw [this]
    exact inter_mem (he (levy hs).P_mem) hgf
  exact ZFSet.ext fun p ↦ by
    rw [mem_genericSet g.subset, ZFSet.mem_inter, mem_genericSet hg.subset]
    exact Iff.rfl

private theorem full_in_iterated {ha : A ∈ M.carrier} {hs : S ∈ M.carrier}
    (hg : IsGeneric (levy ha) G) (g : IsGeneric (levy hs) (part hs G))
    (t : IsGeneric ((levy (sdiff_mem ha hs)).after g) (part (sdiff_mem ha hs) G)) :
    (M.extend _ hg).carrier ⊆ ((M.extend _ g).extend _ t).carrier := by
  let N := M.extend _ g
  let E := N.extend _ t
  let ht := sdiff_mem ha hs
  have h₁ : M.carrier ⊆ N.carrier := subset_genericExtension _ g.one_mem
  have h₂ : N.carrier ⊆ E.carrier := subset_genericExtension _ t.one_mem
  have he : M.carrier ⊆ E.carrier := h₁.trans h₂
  have hgs : genericSet (levy hs) (part hs G) ∈ E.carrier :=
    h₂ (genericSet_mem_genericExtension _ g.toIsFilter)
  have hgt : genericSet (levy ht) (part ht G) ∈ E.carrier :=
    genericSet_mem_genericExtension _ t.toIsFilter
  refine genericExtension_subset_of_mem _ hg.subset he ?_
  let D := ZFSet.sep (fun p ↦ ∃ s ∈ genericSet (levy hs) (part hs G),
    ∃ t ∈ genericSet (levy ht) (part ht G), p = s ∪ t) (levy ha).P
  have hd : D ∈ E.carrier := sep_mem_of_definable (by zfdef) (he (levy ha).P_mem)
  suffices genericSet (levy ha) G = D by rw [this]; exact hd
  refine ZFSet.ext fun p ↦ ?_
  unfold D
  rw [mem_genericSet hg.subset, ZFSet.mem_sep]
  constructor
  · intro hp
    obtain ⟨s, hs', u, ht', rfl⟩ := split_condition hs (hg.subset hp)
    have huA : u ∈ (levy ha).P := mono_levy (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1) ht'
    have hsA : s ∈ (levy ha).P := by
      obtain ⟨hv, hc, hf, -⟩ := (mem_levy hs).mp hs'
      exact (mem_levy ha).mpr ⟨hv, hc, hf, fun z hz ↦ ((mem_levy ha).mp
        (hg.subset hp)).2.2.2 _ (ZFSet.mem_union.mpr (.inl hz))⟩
    exact ⟨hg.subset hp, _, (mem_genericSet g.subset).mpr ⟨hs',
      hg.upward hp hsA ((le_levy ha).mpr ⟨hg.subset hp, hsA,
        fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩)⟩,
      _, (mem_genericSet t.subset).mpr ⟨ht', hg.upward hp huA ((le_levy ha).mpr
        ⟨hg.subset hp, huA, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩)⟩, rfl⟩
  rintro ⟨hp, s, hsg, u, hug, rfl⟩
  obtain ⟨r, hr, hrs, hru⟩ := hg.directed ((mem_genericSet g.subset).mp hsg).2
    ((mem_genericSet t.subset).mp hug).2
  exact hg.upward hr hp ((le_levy ha).mpr ⟨hg.subset hr, hp, fun _ hz ↦
    (ZFSet.mem_union.mp hz).elim (fun hx ↦ ((le_levy ha).mp hrs).2.2 hx)
      (fun hx ↦ ((le_levy ha).mp hru).2.2 hx)⟩)

private theorem tail_closed {ha : A ∈ M.carrier} {hs : S ∈ M.carrier}
    (g : IsGeneric (levy hs) G) :
    IsSigmaClosed (M.extend _ g).carrier ((levy ha).after g) := by
  intro f hv hf hl
  exact closed ha _ (sigmaClosed_no_new_omega_seq _ _ (closed hs) g (levy ha).P_mem hv hf) hf hl

end Factor

-- Factor at a small set of coordinates supporting the refinement relation.
private theorem forced {M : CTM.{0}} {κ : Z} (h : IsSupercompactIn M.carrier κ) {G : Set Z}
    (hg : IsGeneric (levy (vStageIn_mem h.1)) G) {R : Z} (hr : R ∈ (M.extend _ hg).carrier)
    (hl : Tail (aleph1In M.carrier) R) :
    Small (M.extend _ hg).carrier (aleph1In M.carrier) (idx (aleph1In M.carrier)) R := by
  let K := aleph1In M.carrier
  let I := idx K
  let J := ZFSet.prod I I
  let E := M.extend _ hg
  have ha := vStageIn_mem h.1
  have hk := mem_vStageIn_of_mem h (aleph1In_mem_of_isSupercompactIn h)
  have hc := h.2.2.1.1
  have hi : I ∈ vStageIn M.carrier κ :=
    prod_mem_vStageIn h.1 h.2.1 hc hk (mem_vStageIn_of_mem h h.2.1)
  have hj : J ∈ vStageIn M.carrier κ := prod_mem_vStageIn h.1 h.2.1 hc hi hi
  obtain ⟨S, hs, hr'⟩ := stage_support h hj hg hr
  have hsm := trans ha hs
  have hsub := stage_down h hs
  have g := generic_left hsm hsub hg
  have t := (Product.joint_iff g).mp (joint hsm hsub hg)
  let N := M.extend _ g
  let D := N.extend _ t
  have h₁ : M.carrier ⊆ N.carrier := subset_genericExtension _ g.one_mem
  have h₂ : N.carrier ⊆ E.carrier := intermediate hg g
  have h₃ : E.carrier ⊆ D.carrier := full_in_iterated hg g t
  have hm := trans ha hi
  have hkN : aleph1In N.carrier = K := sigmaClosed_aleph1In_eq _ _ (closed hsm) g
  refine ⟨powersetIn N.carrier I, h₂ (powersetIn_mem (h₁ hm)), ?_, ?_⟩
  · have hnames := stage_names h hs hi
    exact hasInjectionIn_trans (h₂ (powersetIn_mem (h₁ hm))) (h₂ (h₁ (trans ha hnames)))
      (h₂ (h₁ (trans ha hk)))
      ((ccc_powersetIn_injects_funsIn_antichains M _ g hm).in_larger_model h₂)
      (collapse M ha hg hnames)
  intro A hv hd hcov
  have htail : Tail K (J ∩ R) := by
    intro δ hδ n hn γ hγ
    obtain ⟨β, hβ, hb⟩ := hl δ hδ n hn γ hγ
    refine ⟨_, hβ, fun α hα hlt ↦ ?_⟩
    obtain ⟨k, hk', hh⟩ := hb α hα hlt
    exact ⟨_, hk', ZFSet.mem_inter.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive.mem_trans hα hδ, hk'⟩,
        ZFSet.pair_mem_prod.mpr ⟨hδ, hn⟩⟩, hh⟩⟩
  have hdown : Down I (J ∩ R) A :=
    fun i hi j hj hij ↦ hd i hi j hj (ZFSet.mem_inter.mp hij).2
  have he := ground (A := A) N t (tail_closed g) (hr' g)
  rw [hkN] at he
  obtain ⟨B, hb, hbi, hba, hcb⟩ := he htail (h₃ hv) hdown hcov
  exact ⟨_, (mem_powersetIn (h₁ hm)).mpr ⟨hb, hbi⟩, hba, hcb⟩
private def Principle (V : Set Z) [TransitiveModel V] : Prop :=
  ∀ R ∈ V, Tail (aleph1In V) R → Small V (aleph1In V) (idx (aleph1In V)) R

open PureDelta0 in
private theorem tail_formula : PureDelta0 fun ρ : ℕ → Z ↦
    ∀ δ ∈ ρ 3, ∀ n ∈ ρ 2, ∀ γ ∈ δ, ∃ β ∈ δ, ∀ α ∈ δ, β ∈ α →
      ∃ k ∈ ρ 2, ZFSet.pair (ZFSet.pair α k) (ZFSet.pair δ n) ∈ ρ 0 := by
  have h : PureDelta0 fun ρ : ℕ → Z ↦
      ZFSet.pair (ZFSet.pair (ρ 1) (ρ 0)) (ZFSet.pair (ρ 5) (ρ 4)) ∈ ρ 6 :=
    (bex_pair_mem 6 ((isPair 3 2 1).and (isPair 7 6 0))).of_iff fun ρ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨_, _, h, e, f⟩ ↦ e ▸ f ▸ h, fun h ↦ ⟨_, _, h, rfl, rfl⟩⟩
  exact ball 3 (ball 3 (ball 1 (bex 2 (ball 3 ((mem 1 0).imp (bex 7 h))))))


private def FormulaBody (V : Set Z) (I w K : Z) : Prop :=
  ∀ R ∈ V, (∀ δ ∈ K, ∀ n ∈ w, ∀ γ ∈ δ, ∃ β ∈ δ, ∀ α ∈ δ, β ∈ α →
    ∃ k ∈ w, ZFSet.pair (ZFSet.pair α k) (ZFSet.pair δ n) ∈ R) →
    ∃ B ∈ V, HasInjectionIn V B K ∧ ∀ A ∈ V, Down I R A →
      (∀ α ∈ K, ∃ n ∈ w, ZFSet.pair α n ∈ A) →
      ∃ E ∈ B, E ⊆ A ∧ ∀ α ∈ K, ∃ n ∈ w, ZFSet.pair α n ∈ E

private theorem syntax_principle : TreePoset.Uniform fun V _ _ ↦ Principle V := by
  have h : PureDelta0 fun ρ : ℕ → Z ↦ Down (ρ 3) (ρ 2) (ρ 0) →
      (∀ α ∈ ρ 5, ∃ n ∈ ρ 4, ZFSet.pair α n ∈ ρ 0) →
      ∃ E ∈ ρ 1, E ⊆ ρ 0 ∧ ∀ α ∈ ρ 5, ∃ n ∈ ρ 4, ZFSet.pair α n ∈ E := by
    unfold Down
    pure_delta0
  have hu : PureFormula fun V ρ ↦ FormulaBody V (ρ 0) (ρ 1) (ρ 2) :=
    PureFormula.all (tail_formula.toPureFormula.imp (PureFormula.ex
      ((PureFormula.hasInjectionIn 0 4).and (PureFormula.all h.toPureFormula))))
  exact CaptureFormula.app₃ (R := fun V _ ↦ FormulaBody V)
    (FormulaMeta.pureFormula_toUniform hu) (FormulaMeta.term_prod .aleph1 .omega) .omega .aleph1

/-- A covering principle for relations coding refinement of neighborhoods along ω₁. -/
public def Hypothesis : Prop := Principle Set.univ

private theorem relative : Nonempty (ConsistentRelativeToSupercompact Hypothesis) := by
  obtain ⟨φ, hs, hφ⟩ := FormulaMeta.uniform_toSentence (P := fun V _ ↦ Principle V) syntax_principle
  have hiff (V : Set Z) [TransitiveModel V] : Satisfies V φ ↔ Principle V :=
    hφ V _ (fun _ ↦ empty_mem V)
  refine ⟨φ, hs, hiff Set.univ, fun M κ h ↦ ?_⟩
  obtain ⟨G, hg, -⟩ := exists_generic M (levy (vStageIn_mem h.1)) (levy _).one_mem_P
  refine ⟨M.extend _ hg, (hiff _).mpr ?_⟩
  unfold Principle
  rw [sigmaClosed_aleph1In_eq M _ (closed _) hg]
  exact fun R hr hl ↦ forced h hg hr hl

/-- Lévy collapse certificate for the covering principle. -/
public def consistent : ConsistentRelativeToSupercompact Hypothesis := Classical.choice relative

open Set Cardinal EncyclopediaAndHandbook CohenSymmetry
open scoped Topology

private abbrev K := aleph1In (Set.univ : Set Z)

private def ordinal : Coding OmegaOne K where
  enc x := aleph1InUnivOrderIso x
  inj := Subtype.val_injective.comp aleph1InUnivOrderIso.injective
  mem x := (aleph1InUnivOrderIso x).property
  onto z hz := ⟨aleph1InUnivOrderIso.symm ⟨z, hz⟩, by simp⟩

private def pairs {α β : Type} {a b : Z} (e : Coding α a) (f : Coding β b) :
    Coding (α × β) (ZFSet.prod a b) where
  enc x := ZFSet.pair (e.enc x.1) (f.enc x.2)
  inj _ _ h := Prod.ext (e.inj (ZFSet.pair_inj.mp h).1) (f.inj (ZFSet.pair_inj.mp h).2)
  mem _ := ZFSet.pair_mem_prod.mpr ⟨e.mem _, f.mem _⟩
  onto _ h := by
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp h
    obtain ⟨i, rfl⟩ := e.onto _ hx
    obtain ⟨j, rfl⟩ := f.onto _ hy
    exact ⟨(i, j), rfl⟩

private abbrev Index := OmegaOne × ℕ

private def code : Coding Index (idx K) := pairs ordinal Coding.naturals

private theorem lt_iff {α β : OmegaOne} : ordinal.enc α ∈ ordinal.enc β ↔ α < β :=
  aleph1InUnivOrderIso_mem_iff

private theorem smaller {δ : OmegaOne} {z : Z} (hz : z ∈ ordinal.enc δ) :
    ∃ γ : OmegaOne, ordinal.enc γ = z ∧ γ < δ := by
  obtain ⟨γ, rfl⟩ := ordinal.onto _
    (isOrdinal_aleph1In.isTransitive.mem_trans hz (ordinal.mem δ))
  exact ⟨_, rfl, lt_iff.mp hz⟩

private def Hits (A : Set Index) (α : OmegaOne) := ∃ n, (α, n) ∈ A

private def Local (R : Index → Index → Prop) : Prop :=
  ∀ δ n, {α | ∃ k, R (α, k) (δ, n)} ∈ 𝓝 δ

private def ClosedUnder (R : Index → Index → Prop) (A : Set Index) : Prop :=
  ∀ i j, R i j → j ∈ A → i ∈ A

private theorem small_covers (h : Hypothesis) (R : Index → Index → Prop) (hl : Local R) :
    ∃ M : Set (Set Index), #M ≤ ℵ₁ ∧ (∀ E ∈ M, ∀ α, Hits E α) ∧
      ∀ A : Set Index, ClosedUnder R A → (∀ α, Hits A α) → ∃ E ∈ M, E ⊆ A := by
  let r := (pairs code code).image {x | R x.1 x.2}
  have hr (i j : Index) : ZFSet.pair (code.enc i) (code.enc j) ∈ r ↔ R i j :=
    (pairs code code).mem_image (x := (i, j))
  have ht : Tail K r := by
    intro δ hδ n hn γ hγ
    obtain ⟨δ, rfl⟩ := ordinal.onto _ hδ
    obtain ⟨n, rfl⟩ := Coding.naturals.onto _ hn
    obtain ⟨γ, rfl, hγ'⟩ := smaller hγ
    obtain ⟨β, hβ, hh⟩ := exists_Ioc_subset_of_mem_nhds' (hl δ n) hγ'
    refine ⟨_, lt_iff.mpr hβ.2, fun α hα hl ↦ ?_⟩
    obtain ⟨α, rfl, hα'⟩ := smaller hα
    obtain ⟨k, hk⟩ := hh (show α ∈ Ioc β δ from ⟨lt_iff.mp hl, hα'.le⟩)
    exact ⟨_, Coding.naturals.mem k, (hr (α, k) (δ, n)).mpr hk⟩
  obtain ⟨B, -, hin, hsmall⟩ := h r (Set.mem_univ _) ht
  let b := Coding.small B
  let S := {x : Shrink.{0} B | Cover K (b.enc x)}
  let F (x : Shrink.{0} B) := code.pre (b.enc x)
  have hb : #(Shrink.{0} B) ≤ ℵ₁ := (hasInjectionIn_univ_iff.mp hin).trans_eq card_aleph1In_univ
  refine ⟨F '' S, mk_image_le.trans ((mk_subtype_le _).trans hb), ?_, ?_⟩
  · rintro E ⟨x, hx, rfl⟩ α
    obtain ⟨n, hn, hn'⟩ := hx _ (ordinal.mem α)
    obtain ⟨n, rfl⟩ := Coding.naturals.onto _ hn
    exact ⟨n, hn'⟩
  intro A hd hcov
  have hd' : Down (idx K) r (code.image A) := by
    intro i hi j hj hij hj'
    obtain ⟨i, rfl⟩ := code.onto _ hi
    obtain ⟨j, rfl⟩ := code.onto _ hj
    exact code.mem_image.mpr (hd i j ((hr i j).mp hij) (code.mem_image.mp hj'))
  have hc' : Cover K (code.image A) := by
    intro α hα
    obtain ⟨α, rfl⟩ := ordinal.onto _ hα
    obtain ⟨n, hn⟩ := hcov α
    exact ⟨_, Coding.naturals.mem n, code.mem_image.mpr hn⟩
  obtain ⟨E, he, hsub, hcov'⟩ := hsmall _ (Set.mem_univ _) hd' hc'
  obtain ⟨x, rfl⟩ := b.onto _ he
  exact ⟨_, mem_image_of_mem F (show x ∈ S from hcov'), fun _ hx ↦ code.mem_image.mp (hsub hx)⟩

/-- A small family of covering codes gives a neighborhood base at the copy of ω₁. -/
public theorem proved (h : Hypothesis) : NotKhImpliesCharacterOmegaOneFirstCountable := by
  intro X _ e _ _ _ hEmb
  have he := hEmb.continuous
  choose V hV using fun α ↦ (𝓝 (e α)).exists_antitone_basis
  let B (i : Index) := interior (V i.1 i.2)
  have hb (i : Index) : e i.1 ∈ B i :=
    mem_interior_iff_mem_nhds.mpr ((hV i.1).mem i.2)
  have href (U : Set X) (ho : IsOpen U) (α : OmegaOne) (hα : e α ∈ U) :
      ∃ k, B (α, k) ⊆ U := by
    obtain ⟨k, hk⟩ := ((hV α).eventually_subset (ho.mem_nhds hα)).exists
    exact ⟨k, interior_subset.trans hk⟩
  let R (i j : Index) := B i ⊆ B j
  have hl : Local R := by
    intro δ n
    have ho : IsOpen (B (δ, n)) := isOpen_interior
    exact Filter.mem_of_superset ((ho.preimage he).mem_nhds (hb (δ, n)))
      fun α hα ↦ href _ ho α hα
  obtain ⟨M, hM, hhit, hsmall⟩ := small_covers h R hl
  let U (E : Set Index) := ⋃ i ∈ E, B i
  refine ⟨U '' M, (mk_image_le).trans hM, ?_, ?_⟩
  · rintro _ ⟨E, hE, rfl⟩
    refine ⟨isOpen_biUnion fun _ _ ↦ isOpen_interior, ?_⟩
    rintro _ ⟨α, rfl⟩
    obtain ⟨k, hk⟩ := hhit E hE α
    exact mem_biUnion hk (hb (α, k))
  intro W ho hw
  let A := {i | B i ⊆ W}
  have hc : ClosedUnder R A := fun _ _ hij hj ↦ Subset.trans hij hj
  have ha (α : OmegaOne) : Hits A α := href W ho α (hw (mem_range_self _))
  obtain ⟨E, hE, hs⟩ := hsmall A hc ha
  exact ⟨U E, mem_image_of_mem _ hE, iUnion₂_subset fun i hi ↦ hs hi⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp2951
