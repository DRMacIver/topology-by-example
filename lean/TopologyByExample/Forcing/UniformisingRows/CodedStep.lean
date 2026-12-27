/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Preserve
public import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
public import TopologyByExample.Forcing.UniformisingRows.CodedClass
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Layer024
import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.Souslin.Levels

/-!
# Coded iterands keep a sequence of Cohen reals escaping

Let `V` be an inner model of `M` with the same `ω₁`, and suppose that a sequence of `ℵ₁` reals of
`M` escapes all codes in `M`, where the parameters are the sets of natural numbers of `V`. An
iterand whose compatibility relation is coded by a relation on `ω₁` in `V` keeps the sequence
escaping. No bound on the continuum of `V` is needed.

Let `τ` be a name of a code. By the countable chain condition there is a countable set `S` of last
coordinates such that each condition which puts a member into the code is compatible with
one whose last coordinate is in `S`. The codes of the members of `S` are bounded by a countable
ordinal `γ`. The set of codes below `γ` which are not compatible with a given condition is
essentially a set of natural numbers of `V`, and it serves as the label of the condition.

* `Book.escapes_succ_coded`: one step.
* `Book.escapes_extend_coded`: the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Let `S` be a relation between a countable set `I` and conditions of a ccc poset on `ω₁`. There
is a countable ordinal `α` such that each condition related to `i` is compatible with a condition
in `α` which is related to `i`. -/
theorem exists_small_predense {N : Set ZFSet.{u}} [TransitiveModel N] (Q : ForcingPoset N)
    (hQ : HasCCC N Q) (hP : Q.P = aleph1In N) {I S : ZFSet.{u}} (hI : I ∈ N)
    (hIc : IsCountableIn N I) (hS : S ∈ N) :
    ∃ α ∈ aleph1In N, ∀ i ∈ I, ∀ ζ ∈ Q.P, ZFSet.pair i ζ ∈ S →
      ∃ σ ∈ α, ZFSet.pair i σ ∈ S ∧ Q.Compat ζ σ := by
  let T (i β : ZFSet.{u}) := ∀ ζ ∈ Q.P, ZFSet.pair i ζ ∈ S → ∃ σ ∈ β, ZFSet.pair i σ ∈ S ∧
    ∃ ρ ∈ Q.P, ZFSet.pair ρ ζ ∈ Q.le ∧ ZFSet.pair ρ σ ∈ Q.le
  have hT : Definable2 N T :=
    ((PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.bex 2
      ((PureDelta0.pair_mem 2 0 5).and (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 2 7).and
        (PureDelta0.pair_mem 0 1 7))))))).toDefinable2 (M := N) [Q.P, S, Q.le]
          (by simp [Q.P_mem, hS, Q.le_mem])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨α, hα, h⟩ := exists_countable_bound hI hIc hT fun i hi ↦ by
    have hD : ZFSet.sep (fun ζ ↦ ZFSet.pair i ζ ∈ S) Q.P ∈ N :=
      sep_mem_of_definable (((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := N) [i, S]
        (by simp [trans hI hi, hS])).of_iff fun _ _ ↦ Iff.rfl) Q.P_mem
    obtain ⟨A, hA, hAD, hm⟩ := exists_max_antichain_in_subset Q hD ZFSet.sep_subset
    obtain ⟨hAN, hAa⟩ := (mem_antichainsIn Q).mp hA
    obtain ⟨β, hβ, hAβ⟩ := exists_bound_of_isCountableIn_aleph1 hAN (hP ▸ hAa.1) (hQ A hAN hAa)
    refine ⟨β, hβ, fun ζ hζ hiζ ↦ ?_⟩
    obtain ⟨σ, hσ, ρ, hρ, h1, h2⟩ := hm ζ (ZFSet.mem_sep.mpr ⟨hζ, hiζ⟩)
    exact ⟨σ, hAβ σ hσ, (ZFSet.mem_sep.mp (hAD hσ)).2, ρ, hρ, h1, h2⟩
  refine ⟨α, hα, fun i hi ζ hζ hiζ ↦ ?_⟩
  obtain ⟨β, hβ, hT⟩ := h i hi
  obtain ⟨σ, hσ, h1, h2⟩ := hT ζ hζ hiζ
  exact ⟨σ, (isOrdinal_aleph1In.mem hα).isTransitive _ hβ hσ, h1, h2⟩

/-- Let `R` be coded by `e` and a relation `r` in the inner model `V`. For each countable ordinal
`α` there is a labelling by sets of natural numbers of `V` such that compatibility with a member of
`α` means that a certain number does not belong to the label. -/
theorem exists_label {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
    (hVN : V ⊆ N) {R e r α : ZFSet.{u}} (h1 : aleph1In N = aleph1In V) (he : e ∈ N)
    (hef : ZFSet.IsFunc (aleph1In V) (aleph1In V) e) (hr : r ∈ V)
    (hc : ∀ ξ ∈ aleph1In V, ∀ η ∈ aleph1In V, Joined (aleph1In V) R ξ η ↔
      ∃ a ∈ aleph1In V, ∃ b ∈ aleph1In V, ZFSet.pair ξ a ∈ e ∧ ZFSet.pair η b ∈ e ∧
        ZFSet.pair a b ∈ r) (hα : α ∈ aleph1In V) :
    ∃ l ∈ N, ZFSet.IsFunc (aleph1In V) (powersetIn V ZFSet.omega) l ∧
      ∀ σ ∈ α, ∃ m ∈ ZFSet.omega, ∀ ξ ∈ aleph1In V, ∀ z, ZFSet.pair ξ z ∈ l →
        (m ∉ z ↔ Joined (aleph1In V) R ξ σ) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hW := aleph1In_mem (M := V)
  have hei := isFunction_of_isFunc hef
  have hαs : α ⊆ aleph1In V := isOrdinal_aleph1In.isTransitive _ hα
  have hα1 : α ∈ aleph1In N := h1 ▸ hα
  obtain ⟨γ, hγ, hγe⟩ := exists_countable_bound (trans aleph1In_mem hα1)
    (isCountableIn_of_mem_aleph1In hα1) (R := fun σ b ↦ ZFSet.pair σ b ∈ e)
      (((PureDelta0.pair_mem 0 1 2).toDefinable2 (M := N) [e] (by simp [he])).of_iff
        fun _ _ ↦ Iff.rfl) fun σ hσ ↦ by
      obtain ⟨b, hb, -⟩ := hef.2 σ (hαs hσ)
      exact ⟨b, h1 ▸ (ZFSet.pair_mem_prod.mp (hef.1 hb)).2, hb⟩
  rw [h1] at hγ
  have hγV := trans hW hγ
  obtain ⟨k, hk, hkf, hki⟩ := isCountableIn_of_mem_aleph1In hγ
  let L (ξ z : ZFSet.{u}) := ∃ a ∈ aleph1In V, ZFSet.pair ξ a ∈ e ∧ ∀ n ∈ ZFSet.omega,
    n ∈ z ↔ ∃ b ∈ γ, ZFSet.pair b n ∈ k ∧ ZFSet.pair a b ∉ r
  have hL : Definable2 N L :=
    ((PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.ball 5 ((PureDelta0.mem 0 3).iff
      (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 1 9).and
        (PureDelta0.pair_mem 2 0 10).not)))))).toDefinable2 (M := N)
          [aleph1In V, e, ZFSet.omega, γ, k, r]
            (by simp [hVN hW, he, hVN hω, hVN hγV, hVN hk, hVN hr])).of_iff fun _ _ ↦ Iff.rfl
  have hPV := powersetIn_mem hω
  have hLm {ξ z : ZFSet.{u}} : ZFSet.pair ξ z ∈ ZFSet.pairSep L (aleph1In V)
      (powersetIn V ZFSet.omega) ↔ ξ ∈ aleph1In V ∧ z ∈ powersetIn V ZFSet.omega ∧ L ξ z := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, h, hab⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact ⟨ha, hb, hab⟩, fun ⟨h1, h2, h⟩ ↦ ⟨ξ, h1, z, h2, rfl, h⟩⟩
  refine ⟨_, pairSep_mem hL (hVN hW) (hVN hPV), ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ?_⟩, fun σ hσ ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨a, ha, -⟩ := hef.2 ξ hξ
    have haW := (ZFSet.pair_mem_prod.mp (hef.1 ha)).2
    have hz : ZFSet.sep (fun n ↦ ∃ b ∈ γ, ZFSet.pair b n ∈ k ∧ ZFSet.pair a b ∉ r) ZFSet.omega ∈
        V := sep_mem_of_definable (((PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 3).and
          (PureDelta0.pair_mem 4 0 5).not)).toDefinable1 (M := V) [γ, k, a, r]
            (by simp [hγV, hk, trans hW haW, hr])).of_iff fun _ _ ↦ Iff.rfl) hω
    refine ⟨_, hLm.mpr ⟨hξ, (mem_powersetIn hω).mpr ⟨hz, ZFSet.sep_subset⟩, a, haW, ha,
      fun n hn ↦ by rw [ZFSet.mem_sep, and_iff_right hn]⟩, fun z hz' ↦ ?_⟩
    obtain ⟨-, hzP, a', -, ha', h⟩ := hLm.mp hz'
    obtain rfl := hei.2 _ _ _ ha ha'
    ext n
    rw [ZFSet.mem_sep]
    exact ⟨fun hn ↦ have hnω := ((mem_powersetIn hω).mp hzP).2 hn; ⟨hnω, (h n hnω).mp hn⟩,
      fun ⟨hn, h'⟩ ↦ (h n hn).mpr h'⟩
  · obtain ⟨b, hbγ, hb⟩ := hγe σ hσ
    obtain ⟨m, hm, -⟩ := hkf.2 b hbγ
    have hmω := (ZFSet.pair_mem_prod.mp (hkf.1 hm)).2
    refine ⟨m, hmω, fun ξ hξ z hz ↦ ?_⟩
    obtain ⟨-, -, a, haW, ha, h⟩ := hLm.mp hz
    rw [h m hmω, hc ξ hξ σ (hαs hσ)]
    constructor
    · intro hn
      refine ⟨a, haW, b, (ZFSet.pair_mem_prod.mp (hef.1 hb)).2, ha, hb, ?_⟩
      by_contra hab
      exact hn ⟨b, hbγ, hm, hab⟩
    · rintro ⟨a', -, b', -, ha', hb', hab⟩ ⟨c, hc, hcm, hac⟩
      obtain rfl := hei.2 _ _ _ ha ha'
      obtain rfl := hei.2 _ _ _ hb hb'
      obtain rfl := hki _ hbγ _ hc m hmω hm hcm
      exact hac hab

namespace Book

variable {M : CTM.{u}} {B : Book M} {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The set `r` consists of the members of `p` which are not a pair `(β, ζ)`. -/
private def Rest (β W r p : ZFSet.{u}) : Prop :=
  r ⊆ p ∧ ∀ z ∈ p, z ∈ r ∨ ∃ ζ ∈ W, z = ZFSet.pair β ζ

private theorem pureDelta0_rest (β W r p : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Rest (ρ β) (ρ W) (ρ r) (ρ p)) :=
  (PureDelta0.subset r p).and (PureDelta0.ball p ((PureDelta0.mem 0 (r + 1)).or
    (PureDelta0.bex (W + 1) (PureDelta0.isPair (β + 2) 0 1))))

/-- Some condition with last coordinate `ζ` and restriction in `K` is related to `i` by `E`. -/
private def Puts (P β W K E i ζ : ZFSet.{u}) : Prop :=
  ∃ p ∈ P, ZFSet.pair β ζ ∈ p ∧ ZFSet.pair p i ∈ E ∧ ∃ r ∈ K, Rest β W r p

private theorem puts_iff (B : Book M) (hβ : β ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    {g E i ζ : ZFSet.{u}}
    (hK : K ⊆ fsDomain M.carrier β) (hg : ∀ r, r ∈ g ↔ r ∈ K) :
    Puts (fsDomain M.carrier (insert β β)) β (aleph1In M.carrier) g E i ζ ↔
      ∃ p ∈ fsDomain M.carrier (insert β β), β ∈ dom p ∧ apply p β = ζ ∧ ZFSet.pair p i ∈ E ∧
        restrict p β ∈ K := by
  have hi := B.index_succ hβ
  refine exists_congr fun p ↦ and_congr_right fun hp ↦ ?_
  constructor
  · rintro ⟨hζ, hE, r, hr, h⟩
    rw [hg] at hr
    exact ⟨mem_dom.mpr ⟨ζ, hζ⟩,
      apply_eq_of_mem ((mem_fsDomain (B.index_mem hi)).mp hp).2.2.1 hζ, hE,
      (restrict_eq_iff B hβ hp (hK hr)).mpr h ▸ hr⟩
  · rintro ⟨hd, rfl, hE, hr⟩
    exact ⟨(dom_apply hi hp hd).2, hE, _, (hg _).mpr hr, (restrict_eq_iff B hβ hp (hK hr)).mp rfl⟩

/-- The parameter `w` codes the label of the last coordinate and a parameter `y` for which some
condition with restriction in `K` is related to `(ξ, y)` by `E`. -/
private def Hit (P W Z β l ZZ j WZ E K ξ w : ZFSet.{u}) : Prop :=
  ∃ ζ ∈ W, ∃ y ∈ Z, ∃ v ∈ Z, ZFSet.pair ζ v ∈ l ∧ (∃ a ∈ ZZ, a = ZFSet.pair y v ∧
    ZFSet.pair a w ∈ j) ∧ ∃ a ∈ WZ, a = ZFSet.pair ξ y ∧ Puts P β W K E a ζ

private theorem pureDelta0_hit (ξ w k : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Hit (ρ k) (ρ (k + 1)) (ρ (k + 2)) (ρ (k + 3)) (ρ (k + 4)) (ρ (k + 5)) (ρ (k + 6)) (ρ (k + 7))
      (ρ (k + 8)) (ρ (k + 9)) (ρ ξ) (ρ w)) :=
  PureDelta0.bex (k + 1) (PureDelta0.bex (k + 3) (PureDelta0.bex (k + 4)
    ((PureDelta0.pair_mem 2 0 (k + 7)).and ((PureDelta0.bex (k + 8) ((PureDelta0.isPair 2 1 0).and
      (PureDelta0.pair_mem 0 (w + 4) (k + 10)))).and
        (PureDelta0.bex (k + 10) ((PureDelta0.isPair (ξ + 4) 2 0).and
          (PureDelta0.bex (k + 4) ((PureDelta0.pair_mem (k + 8) 4 0).and
            ((PureDelta0.pair_mem 0 1 (k + 13)).and
              (PureDelta0.bex (k + 14) (pureDelta0_rest (k + 9) (k + 7) 0 1)))))))))))

/-- A stage whose relation is coded in an inner model keeps every escaping sequence. -/
theorem escapes_succ_coded {V : Set ZFSet.{u}} [TransitiveModel V] (hV : V ⊆ M.carrier)
    (h1V : aleph1In M.carrier = aleph1In V) {d : EscapeData.{u}} (hd : d.In M.carrier)
    (hW : d.W = aleph1In M.carrier) (hZ : d.Z = powersetIn V ZFSet.omega)
    (hF : d.F = b3FinSubsetsIn V ZFSet.omega)
    (hFc : IsCountableIn M.carrier (ZFSet.prod rndBinSeqs d.F))
    {j : ZFSet.{u}} (hj : j ∈ M.carrier) (hJ : IsJoin d j) (hβ : β ∈ aleph2In M.carrier)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β)) (hgood : B.Good β)
    {H Fn e : ZFSet.{u}} (hH : H ∈ V) (he : e ∈ (M.extend _ hK).carrier)
    (hL : CodedBy H Fn (aleph1In M.carrier) (B.rel hβ (B.res G β)) e)
    (hE : d.Escapes (M.extend _ hK).carrier) : d.Escapes (M.extend _ hG).carrier := by
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hdN := hd.mono hMN
  have hccc := fsIter_hasCCC M B.mem B.func β hil
  have h1N : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hK
  have hW₁ := aleph1In_mem (M := M.carrier)
  rintro C ⟨τ, hτ, hn, rfl⟩
  obtain ⟨E, hE', hEf, hEt⟩ := exists_bad_relation hd (B.poset hi) hτ hn
  obtain ⟨F, hF', hFf, hFt⟩ := exists_forcing_relation M (B.poset hi) (names := [τ]) (consts := [])
    (PureDelta0.mem 0 2).toPureFormula (prod_mem (rndBinSeqs_mem (M := M.carrier)) hd.F)
    (by simpa using ⟨hτ, hn⟩) (by simp)
  obtain ⟨g, hg⟩ : ∃ g, g = genericSet (B.poset hil) (B.res G β) := ⟨_, rfl⟩
  have hgN : g ∈ (M.extend _ hK).carrier := hg ▸ genericSet_mem_genericExtension _ hK.toIsFilter
  have hgm (r : ZFSet.{u}) : r ∈ g ↔ r ∈ B.res G β := hg ▸ mem_genericSet hK.subset
  have hputs {E i ζ : ZFSet.{u}} := puts_iff B hβ (E := E) (i := i) (ζ := ζ) hK.subset hgm
  -- countably many last coordinates and the labels for them
  let Q := fsStagePoset M B.mem B.func hil (name_mem hβ) hgood.1 hK
  have hQ : HasCCC (M.extend _ hK).carrier Q :=
    (fsIter_isCCC_iff M B.mem B.func hil (name_mem hβ) hgood.1 hccc).mp hgood.2 _ hK
  have hI := prod_mem (rndBinSeqs_mem (M := M.carrier)) hd.F
  have hS : Definable2 (M.extend _ hK).carrier
      (Puts (fsDomain M.carrier (insert β β)) β (aleph1In M.carrier) g F) :=
    ((PureDelta0.bex 2 ((PureDelta0.pair_mem 4 2 0).and ((PureDelta0.pair_mem 0 1 7).and
      (PureDelta0.bex 6 (pureDelta0_rest 5 6 0 1))))).toDefinable2 (M := (M.extend _ hK).carrier)
        [fsDomain M.carrier (insert β β), β, aleph1In M.carrier, g, F] (by
          simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
          exact ⟨hMN (B.poset hi).P_mem, hMN (B.index_mem hil), hMN hW₁, hgN, hMN hF'⟩)).of_iff
            fun _ _ ↦ Iff.rfl
  obtain ⟨α, hα, hαS⟩ := exists_small_predense Q hQ h1N.symm (hMN hI) (hFc.in_larger_model hMN)
    (pairSep_mem hS (hMN hI) (hMN hW₁))
  rw [h1N] at hα
  obtain ⟨r, hrH, hrc⟩ := hL.compat
  obtain ⟨l, hl, hlf, hlσ⟩ := exists_label (hV.trans hMN) (h1N.trans h1V) he (h1V ▸ hL.func)
    (trans hH hrH) (R := B.rel hβ (B.res G β)) (by rw [← h1V]; exact hrc) (h1V ▸ hα)
  rw [← h1V] at hlf hlσ
  rw [← hZ] at hlf
  let L := [fsDomain M.carrier (insert β β), d.W, d.Z, β, l, ZFSet.prod d.Z d.Z, j,
    ZFSet.prod d.W d.Z, E, g]
  have hLm : ∀ x ∈ L, x ∈ (M.extend _ hK).carrier := by
    simp only [L, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨hMN (B.poset hi).P_mem, hdN.W, hdN.Z, hMN (B.index_mem hil), hl,
      prod_mem hdN.Z hdN.Z, hMN hj, prod_mem hdN.W hdN.Z, hMN hE', hgN⟩
  let H' (ξ w : ZFSet.{u}) := Hit (fsDomain M.carrier (insert β β)) d.W d.Z β l
    (ZFSet.prod d.Z d.Z) j (ZFSet.prod d.W d.Z) E g ξ w
  have hH' (ξ w : ZFSet.{u}) : H' ξ w ↔ ∃ p, β ∈ dom p ∧ restrict p β ∈ B.res G β ∧
      ∃ y v, ZFSet.pair p (ZFSet.pair ξ y) ∈ E ∧
        ZFSet.pair (apply p β) v ∈ l ∧ ZFSet.pair (ZFSet.pair y v) w ∈ j := by
    constructor
    · rintro ⟨ζ, -, y, -, v, -, hv, ⟨_, -, rfl, hw⟩, _, -, rfl, hP⟩
      rw [hW] at hP
      obtain ⟨p, -, hpd, rfl, hpE, hpK⟩ := hputs.mp hP
      exact ⟨p, hpd, hpK, y, v, hpE, hv, hw⟩
    · rintro ⟨p, hpd, hpK, y, v, hpE, hv, hw⟩
      have hp := ((hEf p ξ y).mp hpE).1
      have hyv := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hJ.func.1 hw)).1
      obtain ⟨K', hK', hpK', -⟩ := exists_extend hi hil hs hK hp hpK
      have hb := ((hEf p ξ y).mp hpE).2 K' hK' hpK'
      refine ⟨apply p β, hW ▸ (dom_apply hi hp hpd).1, y, hyv.1, v, hyv.2, hv,
        ⟨_, ZFSet.pair_mem_prod.mpr hyv, rfl, hw⟩,
        ⟨_, ZFSet.pair_mem_prod.mpr ⟨hb.1, hb.2.1⟩, rfl, ?_⟩⟩
      rw [hW]
      exact hputs.mpr ⟨p, hp, hpd, rfl, hpE, hpK⟩
  by_cases hub : ∃ b ∈ d.W, ∀ ξ ∈ d.W, ∀ w ∈ d.Z, H' ξ w → b ∉ ξ
  · obtain ⟨b, hb, hbH⟩ := hub
    refine ⟨b, hb, fun ξ y hbad ↦ ?_⟩
    obtain ⟨p, hpG, hpE⟩ := hEt G hG ξ y hbad
    obtain ⟨q, hqG, hqd, hqp⟩ := exists_top hβ hG hpG
    have hqE : ZFSet.pair q (ZFSet.pair ξ y) ∈ E := (hEf q ξ y).mpr ⟨hG.subset hqG, fun G' hG' hq ↦
      ((hEf p ξ y).mp hpE).2 G' hG' (hG'.upward hq (hG.subset hpG) hqp)⟩
    obtain ⟨v, hv, -⟩ := hlf.2 _ (dom_apply hi (hG.subset hqG) hqd).1
    obtain ⟨w, hw, -⟩ := hJ.func.2 _ (ZFSet.pair_mem_prod.mpr
      ⟨hbad.2.1, (ZFSet.pair_mem_prod.mp (hlf.1 hv)).2⟩)
    exact hbH ξ hbad.1 w (ZFSet.pair_mem_prod.mp (hJ.func.1 hw)).2 ((hH' ξ w).mpr
      ⟨q, hqd, restrict_mem_res hi hil hs hG hqG, y, v, hqE, hv, hw⟩)
  · push Not at hub
    have hR : Definable2 (M.extend _ hK).carrier H' :=
      ((pureDelta0_hit 0 1 2).toDefinable2 L hLm).of_iff fun _ _ ↦ Iff.rfl
    have hYm (ξ w : ZFSet.{u}) : ZFSet.pair ξ w ∈ ZFSet.pairSep H' d.W d.Z ↔
        ξ ∈ d.W ∧ w ∈ d.Z ∧ H' ξ w := by
      rw [ZFSet.mem_pairSep]
      exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨ξ, ha, w, hb, rfl, h⟩⟩
    obtain ⟨η, w, hηw, s, hsS, hdense⟩ := hE.exists_dense hdN (pairSep_mem hR hdN.W hdN.Z)
      (fun z hz ↦ by
        obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩)
      fun b hb ↦ by
        obtain ⟨ξ, hξ, w, hw, h, hbξ⟩ := hub b hb
        exact ⟨ξ, w, (hYm ξ w).mpr ⟨hξ, hw, h⟩, hbξ⟩
    -- Extend the filter by a condition giving `(η, w)` and look for a neighbourhood there.
    obtain ⟨p, hpd, hpK, y, v, hpE, hpv, hw⟩ := (hH' η w).mp ((hYm η w).mp hηw).2.2
    have hp := ((hEf p η y).mp hpE).1
    obtain ⟨G₁, hG₁, hpG₁, hG₁K⟩ := exists_extend hi hil hs hK hp hpK
    obtain ⟨t, ht, hst, O, hO, hOy, htO⟩ := (((hEf p η y).mp hpE).2 G₁ hG₁ hpG₁).2.2.1 s hsS
    have htOp := ZFSet.pair_mem_prod.mpr ⟨ht, hO⟩
    obtain ⟨q₀, hq₀G, hq₀⟩ := (hFt G₁ hG₁ _ htOp).mp htO
    obtain ⟨q, hqG, hqq₀, hqp⟩ := hG₁.directed hq₀G hpG₁
    have hqd : β ∈ dom q := ((mem_fsIterLe_iff (B.index_subset hi) (B.index_mem hi)).mp
      hqp).2.2.1 hpd
    have hqD := hG₁.subset hqG
    have hqK : restrict q β ∈ B.res G β := hG₁K ▸ restrict_mem_res hi hil hs hG₁ hqG
    have hrel := rel_of_le hβ hgood hK hqp hpd hqK
    have hqF : ZFSet.pair q (ZFSet.pair t O) ∈ F := (hFf q _).mpr ⟨hqD, htOp, fun G' hG' hq ↦
      ((hFf q₀ _).mp hq₀).2.2 G' hG' (hG'.upward hq (hG₁.subset hq₀G) hqq₀)⟩
    -- Replace the last coordinate by one of countably many.
    have hqβ := (dom_apply hi hqD hqd).1
    obtain ⟨σ, hσ, hσS, ρ₀, hρ₀, h1, h2⟩ := hαS _ htOp _ hqβ (ZFSet.mem_pairSep.mpr
      ⟨_, htOp, _, hqβ, rfl, hputs.mpr ⟨q, hqD, hqd, rfl, hqF, hqK⟩⟩)
    obtain ⟨_, -, _, -, hpe, hσP⟩ := ZFSet.mem_pairSep.mp hσS
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
    obtain ⟨q₁, hq₁, hq₁d, rfl, hq₁F, hq₁K⟩ := hputs.mp hσP
    obtain ⟨m, hm, hmσ⟩ := hlσ _ hσ
    have hpσ : Joined (aleph1In M.carrier) (B.rel hβ (B.res G β)) (apply p β) (apply q₁ β) :=
      ⟨ρ₀, hρ₀, Q.le_trans h1 hrel, h2⟩
    have hU : ({m} : ZFSet.{u}) ∈ d.F := by
      rw [hF, mem_finSubsetsIn_iff omega_mem]
      exact ⟨fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hm, by simp⟩
    have hUv : Avoids {m} v := fun x hx ↦ ZFSet.mem_singleton.mp hx ▸
      (hmσ _ (dom_apply hi hp hpd).1 v hpv).mpr hpσ
    obtain ⟨V', hV', hVw, hVr⟩ := hJ.refine y v w hw O hO _ hU hOy hUv
    obtain ⟨ξ, x, w', hξw, hξx, htx, hVw'⟩ := hdense V' hV' hVw t ht hst
    obtain ⟨p', hp'd, hp'K, y', v', hp'E, hp'v, hw'⟩ := (hH' ξ w').mp ((hYm ξ w').mp hξw).2.2
    obtain ⟨hOy', hUv'⟩ := hVr y' v' w' hw' hVw'
    have hp' := ((hEf p' ξ y').mp hp'E).1
    obtain ⟨ρ, hρ, hρp', hρq⟩ := (hmσ _ (dom_apply hi hp' hp'd).1 v' hp'v).mp
      (hUv' m (ZFSet.mem_singleton.mpr rfl))
    -- Amalgamate the two conditions.
    obtain ⟨u₁, hu₁, hf₁⟩ := exists_forces_rel hβ hK hρq
    obtain ⟨u₂, hu₂, hf₂⟩ := exists_forces_rel hβ hK hρp'
    obtain ⟨u₃, hu₃, h31, h32⟩ := hK.directed hu₁ hu₂
    obtain ⟨u₄, hu₄, h4q, h4p⟩ := hK.directed hq₁K hp'K
    obtain ⟨u, hu, hu3, hu4⟩ := hK.directed hu₃ hu₄
    have hT : ∀ a b c, (B.poset hil).Le a b → (B.poset hil).Le b c → (B.poset hil).Le a c :=
      fun _ _ _ h h' ↦ (B.poset hil).le_trans h h'
    have hr₁ := insert_le hβ (hK.subset hu) hρ hq₁ (hT _ _ _ hu4 h4q) fun _ _ ↦
      fsNameMem_of_le hT (hT _ _ _ hu3 h31) hf₁
    have hr₂ := insert_le hβ (hK.subset hu) hρ hp' (hT _ _ _ hu4 h4p) fun _ _ ↦
      fsNameMem_of_le hT (hT _ _ _ hu3 h32) hf₂
    obtain ⟨G₂, hG₂, hrG₂⟩ := exists_generic M _ hr₁.mem_left
    obtain ⟨-, -, -, x', -, hx', hmiss⟩ := ((hEf p' ξ y').mp hp'E).2 G₂ hG₂
      (hG₂.upward hrG₂ hp' hr₂)
    obtain rfl := (isFunction_of_isFunc hd.func).2 _ _ _ hξx hx'
    exact (hmiss t ht O hO (((hFf q₁ _).mp hq₁F).2.2 G₂ hG₂
      (hG₂.upward hrG₂ hq₁ hr₁)) htx hOy').elim

/-- If every iterand is coded in an inner model or settles all relations with values in a countable
set, then an escaping sequence of the ground model escapes in the extension by each stage. -/
theorem escapes_extend_coded {V : Set ZFSet.{u}} [TransitiveModel V] (hV : V ⊆ M.carrier)
    (h1V : aleph1In M.carrier = aleph1In V) {d : EscapeData.{u}} (hd : d.In M.carrier)
    (hW : d.W = aleph1In M.carrier) (hZ : d.Z = powersetIn V ZFSet.omega)
    (hF : d.F = b3FinSubsetsIn V ZFSet.omega)
    (hFc : IsCountableIn M.carrier (ZFSet.prod rndBinSeqs d.F))
    {j : ZFSet.{u}} (hj : j ∈ M.carrier) (hJ : IsJoin d j) {H Fn : ZFSet.{u}} (hH : H ∈ V)
    (hB : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
        (∃ e ∈ (M.extend _ hK).carrier, CodedBy H Fn (aleph1In M.carrier) (B.rel hβ K) e) ∨
        Settles (M.extend _ hK).carrier (aleph1In M.carrier) (ZFSet.prod rndBinSeqs d.F)
          (B.rel hβ K)) (hE : d.Escapes M.carrier) (α : ZFSet.{u}) :
    ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G,
      d.Escapes (M.extend _ hG).carrier := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hα G hG
  have hI := prod_mem (rndBinSeqs_mem (M := M.carrier)) hd.F
  have hdN := hd.mono (subset_genericExtension (B.poset hα) hG.one_mem)
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · exact hE.of_no_new hdN fun C hC hCI ↦ no_new_zero hG hI hC hCI
  · have hK := res_generic hα (B.index_lt hβ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    have hEβ := ih β (ZFSet.mem_insert _ _) (B.index_lt hβ) _ hK
    by_cases hgood : B.Good β
    · rcases hB β hβ hgood _ hK with ⟨e, he, hL⟩ | hS
      · exact escapes_succ_coded hV h1V hd hW hZ hF hFc hj hJ hβ hG hK hgood hH he hL hEβ
      · exact hEβ.of_no_new hdN fun C hC hCI ↦ no_new_settles hβ hgood hG hK hI hS hC hCI
    · exact hEβ.of_no_new hdN fun C hC hCI ↦ no_new_bad hβ hgood hG hK hI hC hCI
  · by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · intro C hC
      have hCI : ZFSet.sep (· ∈ C) (ZFSet.prod rndBinSeqs d.F) ∈ (M.extend _ hG).carrier :=
        sep_mem_of_definable (DefinablePred.mem_const hC 0)
          (subset_genericExtension _ hG.one_mem hI)
      obtain ⟨β, hβ, hK, hCK⟩ := no_new_limit hα h0 hlim omega_mem (fun _ h ↦ h) hno hG hI hFc
        hCI ZFSet.sep_subset
      obtain ⟨b, hb, h⟩ := ih β hβ _ _ hK _ hCK
      refine ⟨b, hb, fun ξ y ⟨hξ, hy, hw, x, hxL, hx, hmi⟩ ↦ h ξ y ⟨hξ, hy, fun s hs ↦ ?_, x, hxL,
        hx, fun t ht O hO hto ↦ hmi t ht O hO (ZFSet.mem_sep.mp hto).2⟩⟩
      obtain ⟨t, ht, hst, O, hO, ha, hto⟩ := hw s hs
      exact ⟨t, ht, hst, O, hO, ha, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hO⟩, hto⟩⟩
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      exact escapes_limit hd hW hα h0 hlim hK hKc hKα hcof hG fun β hβ hK ↦ ih β hβ _ _ hK

end Book

end TopologyByExample.Forcing
