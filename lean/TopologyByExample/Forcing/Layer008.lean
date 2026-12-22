/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer006
import Aesop.Frontend.Tactic
import Aesop.Main

/-!
# `TopologyByExample.Forcing.Layer008`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Generic
section _Consolidated_001

/-!
# Generic Filters and the Rasiowa–Sikorski Lemma

This file defines filters (`IsFilter`), `M`-generic filters (`IsGeneric`), and the ZFC set
representation `genericSet poset G : ZFSet.{u}` of a filter `G ⊆ poset.P`, and proves:

* `IsGeneric.meets_denseBelow`: an `M`-generic filter containing `p` meets every `D ∈ M` dense
  below `p` at a condition stronger than `p`.
* `exists_generic` (**Rasiowa–Sikorski Lemma**): for any countable transitive model `M : CTM`,
  forcing poset `poset : ForcingPoset M.carrier`, and `p ∈ poset.P`, there exists an `M`-generic
  filter `G` containing `p`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A filter on a forcing poset `poset` (with `p ≤ q` meaning `p` is stronger than `q`). -/
structure IsFilter (poset : ForcingPoset M) (G : Set ZFSet.{u}) : Prop where
  /-- Every element of `G` is a condition in `P`. -/
  subset : G ⊆ (poset.P : Set ZFSet.{u})
  /-- The weakest condition `1` belongs to `G`. -/
  one_mem : poset.one ∈ G
  /-- Upward closure: weaker conditions than an element of `G` lie in `G`. -/
  upward : ∀ ⦃p q⦄, p ∈ G → q ∈ poset.P → poset.Le p q → q ∈ G
  /-- Downward directedness: any two elements of `G` have a common extension in `G`. -/
  directed : ∀ ⦃p q⦄, p ∈ G → q ∈ G → ∃ r ∈ G, poset.Le r p ∧ poset.Le r q

/-- An `M`-generic filter on `poset` is a filter meeting every dense set `D ∈ M`. -/
structure IsGeneric (poset : ForcingPoset M) (G : Set ZFSet.{u}) : Prop
    extends IsFilter poset G where
  /-- `G` intersects every dense set belonging to `M`. -/
  meets_dense : ∀ D ∈ M, poset.IsDense D → ∃ p ∈ G, p ∈ D

namespace IsFilter

variable {poset : ForcingPoset M} {G : Set ZFSet.{u}}

/-- Elements of a filter are pairwise compatible. -/
theorem compat (hG : IsFilter poset G) {p q : ZFSet.{u}} (hp : p ∈ G) (hq : q ∈ G) :
    poset.Compat p q :=
  let ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
  ⟨r, hG.subset hr, hrp, hrq⟩

end IsFilter

namespace IsGeneric

variable {poset : ForcingPoset M} {G : Set ZFSet.{u}}

/-- If `G` is `M`-generic, `p ∈ G`, and `D ∈ M` is dense below `p`, then `G` contains an element
of `D` stronger than `p`. -/
theorem meets_denseBelow (hG : IsGeneric poset G) {p D : ZFSet.{u}} (hp : p ∈ G) (hDM : D ∈ M)
    (hD : poset.IsDenseBelow p D) : ∃ q ∈ G, q ∈ D ∧ poset.Le q p := by
  have hpM : p ∈ M := TransitiveModel.trans poset.P_mem (hG.subset hp)
  -- Consider `D' = { r ∈ P | (r ∈ D ∧ r ≤ p) ∨ r ⊥ p } ∈ M`.
  let Ppred : ZFSet.{u} → Prop := fun r => (r ∈ D ∧ poset.Le r p) ∨ poset.Incompat r p
  have hPdef : Definable1 M Ppred := by
    have h1 : Delta0Pred M (fun ρ => ρ 0 ∈ D ∧ poset.Le (ρ 0) p) :=
      (Delta0Pred.mem_const hDM 0).and ((poset.delta0_le 1 0).spec hpM)
    have h2 : Delta0Pred M (fun ρ => poset.Incompat (ρ 0) p) :=
      (poset.delta0_incompat 1 0).spec hpM
    exact (h1.or h2).toDefinable
  let D' := ZFSet.sep Ppred poset.P
  have hD'M : D' ∈ M := TransitiveModel.sep_mem_of_definable hPdef poset.P_mem
  have hD'_dense : poset.IsDense D' := by
    intro q hq
    by_cases hcomp : poset.Compat q p
    · obtain ⟨s, hs, hsq, hsp⟩ := hcomp
      obtain ⟨r, hrD, hrs⟩ := hD s hs hsp
      have hrP : r ∈ poset.P := hrs.mem_left
      refine ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨hrD, hrs.trans hsp⟩⟩, hrs.trans hsq⟩
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inr hcomp⟩, poset.le_refl q hq⟩
  obtain ⟨r, hrG, hrD'⟩ := hG.meets_dense D' hD'M hD'_dense
  obtain ⟨_, ⟨hrD, hrp⟩ | hincomp⟩ := ZFSet.mem_sep.mp hrD'
  · exact ⟨r, hrG, hrD, hrp⟩
  · exact (hincomp (hG.toIsFilter.compat hrG hp)).elim

/-- A definable-subset variant of `meets_denseBelow`: if `Q` is definable in `M`, `p ∈ G`,
and `{q ∈ P | Q q}` is dense below `p`, then some `q ∈ G` satisfies `Q q ∧ q ≤ p`. -/
theorem meets_definable_denseBelow (hG : IsGeneric poset G) {p : ZFSet.{u}} (hp : p ∈ G)
    {Q : ZFSet.{u} → Prop} (hQ : Definable1 M Q)
    (hdense : ∀ q ∈ poset.P, poset.Le q p → ∃ r ∈ poset.P, poset.Le r q ∧ Q r) :
    ∃ q ∈ G, Q q ∧ poset.Le q p := by
  let D := ZFSet.sep Q poset.P
  have hDM : D ∈ M := TransitiveModel.sep_mem_of_definable hQ poset.P_mem
  have hD : poset.IsDenseBelow p D := by
    intro q hq hqp
    obtain ⟨r, hrP, hrq, hQr⟩ := hdense q hq hqp
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, hQr⟩, hrq⟩
  obtain ⟨q, hqG, hqD, hqp⟩ := hG.meets_denseBelow hp hDM hD
  exact ⟨q, hqG, (ZFSet.mem_sep.mp hqD).2, hqp⟩

end IsGeneric

/-- The ZFC set corresponding to a subset `G ⊆ poset.P`. -/
def genericSet (poset : ForcingPoset M) (G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (· ∈ G) poset.P

theorem mem_genericSet {poset : ForcingPoset M} {G : Set ZFSet.{u}} (hG : G ⊆ poset.P)
    {p : ZFSet.{u}} : p ∈ genericSet poset G ↔ p ∈ G := by
  unfold genericSet
  rw [ZFSet.mem_sep]
  exact ⟨And.right, fun hp => ⟨hG hp, hp⟩⟩

/-- **Rasiowa–Sikorski Lemma:** for any countable transitive model `M : CTM`, forcing poset
`poset` in `M`, and condition `p ∈ poset.P`, there exists an `M`-generic filter `G` with `p ∈ G`. -/
theorem exists_generic (M : CTM.{u}) (poset : ForcingPoset M.carrier) {p : ZFSet.{u}}
    (hp : p ∈ poset.P) :
    ∃ G : Set ZFSet.{u}, IsGeneric poset G ∧ p ∈ G := by
  have : Nonempty M.carrier := ⟨⟨∅, TransitiveModel.empty_mem M.carrier⟩⟩
  have : Countable M.carrier := M.countable.to_subtype
  obtain ⟨enum, henum⟩ := exists_surjective_nat M.carrier
  -- Build a descending chain meeting every dense set `enum n` in `M`.
  let step : ℕ → ZFSet.{u} → ZFSet.{u} := fun n q =>
    open Classical in
    if h : poset.IsDense (enum n).val ∧ q ∈ poset.P then
      Classical.choose (h.1 q h.2)
    else q
  let seq : ℕ → ZFSet.{u} := Nat.rec p step
  have hseqP : ∀ n, seq n ∈ poset.P := by
    intro n
    induction n with
    | zero => exact hp
    | succ n ih =>
      change step n (seq n) ∈ poset.P
      dsimp only [step]
      split_ifs with h
      · exact (Classical.choose_spec (h.1 (seq n) h.2)).2.mem_left
      · exact ih
  have hseq_le : ∀ n, poset.Le (seq (n + 1)) (seq n) := by
    intro n
    change poset.Le (step n (seq n)) (seq n)
    dsimp only [step]
    split_ifs with h
    · exact (Classical.choose_spec (h.1 (seq n) h.2)).2
    · exact poset.le_refl (seq n) (hseqP n)
  have hseq_mono : ∀ {m n}, m ≤ n → poset.Le (seq n) (seq m) := by
    intro m n hmn
    induction hmn with
    | refl => exact poset.le_refl (seq m) (hseqP m)
    | @step k _ ih => exact (hseq_le k).trans ih
  let G : Set ZFSet.{u} := { q | q ∈ poset.P ∧ ∃ n, poset.Le (seq n) q }
  refine ⟨G, ⟨⟨fun q hq => hq.1, ⟨poset.one_mem_P, 0, poset.le_one p hp⟩,
    fun q r ⟨_, n, hnq⟩ hrP hqr => ⟨hrP, n, hnq.trans hqr⟩,
    fun q₁ q₂ ⟨_, n₁, h₁⟩ ⟨_, n₂, h₂⟩ => ?_⟩, ?_⟩,
    ⟨hp, 0, poset.le_refl p hp⟩⟩
  · let n := max n₁ n₂
    refine ⟨seq n, ⟨hseqP n, n, poset.le_refl _ (hseqP n)⟩,
      (hseq_mono (le_max_left n₁ n₂)).trans h₁,
      (hseq_mono (le_max_right n₁ n₂)).trans h₂⟩
  · intro D hDM hDense
    obtain ⟨n, hn⟩ := henum ⟨D, hDM⟩
    have hval : (enum n).val = D := congrArg Subtype.val hn
    have hspec : poset.IsDense (enum n).val ∧ seq n ∈ poset.P := ⟨hval.symm ▸ hDense, hseqP n⟩
    have hmem : seq (n + 1) ∈ D := by
      have h1 : seq (n + 1) = Classical.choose (hspec.1 (seq n) hspec.2) := by
        change step n (seq n) = _
        dsimp only [step]
        split_ifs
        rfl
      rw [h1]
      exact hval ▸ (Classical.choose_spec (hspec.1 (seq n) hspec.2)).1
    exact ⟨seq (n + 1), ⟨hseqP (n + 1), n + 1, poset.le_refl _ (hseqP (n + 1))⟩, hmem⟩

end TopologyByExample.Forcing

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Internal.DeltaSystem
section _Consolidated_002

/-!
# Indexed Unions of Countable Sets, Partial Function Spaces, and the `Δ`-System Lemma

This file builds on `Internal.Cardinals` inside any `[TransitiveModel M]`:

* `hasInjectionIn_sUnion_of_indexed_countable`: if `a × ω ↪ a` in `M` and `F ∈ M` indexes
  countable sets over `a`, then `⋃₀ (ran F)` injects into `a` inside `M`.
* `isCountableIn_sUnion_of_isCountableIn`: a countable union of countable sets in `M` is
  countable in `M`.
* Finite-set closure properties (`isFiniteIn_empty`, `isFiniteIn_insert`,
  `isFiniteIn_sdiff_singleton`, `isFiniteIn_of_subset`, `isFiniteIn_union`) and definable
  spaces of finite/countable partial functions (`finSubsetsIn`, `finPartialFunsIn`,
  `cntPartialFunsIn`).
* `delta_system_lemma`: every uncountable family `A ∈ M` of finite sets contains an uncountable
  `Δ`-system `B ⊆ A` (`B ∈ M`) with root `r ∈ M`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Indexed Unions of Countable Sets in `M` -/

/-- If `a × ω` injects into `a` inside `M`, and `F ∈ M` is a function with `dom F = a` whose
values `apply F x` are all countable in `M`, then `⋃₀ (ran F)` injects into `a` inside `M`. -/
theorem hasInjectionIn_sUnion_of_indexed_countable {a F : ZFSet.{u}}
    (ha : a ∈ M) (hProd : HasInjectionIn M (ZFSet.prod a ZFSet.omega) a)
    (hFM : F ∈ M) (hFunc : IsFunction F) (hdom : dom F = a)
    (hcnt : ∀ x ∈ a, IsCountableIn M (apply F x)) :
    HasInjectionIn M (ZFSet.sUnion (ran F)) a := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let U := ZFSet.sUnion (ran F)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hFM)
  let W := TransitiveModel.powersetIn M (ZFSet.prod U ZFSet.omega)
  have hWM : W ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hUM hW)
  obtain ⟨δ, hδM, hδOrd, d, hdM, hdFunc, hdSurj⟩ := TransitiveModel.choice ha
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hWM
  -- Separate `h ⊆ U × (a × ω)` mapping `y ∈ U` to `(x(y), n(y))` where `x(y)` is the `d`-least
  -- index with `y ∈ F(x(y))` and `n(y)` is the value of the `e`-least injection `F(x(y)) ↪ ω`.
  have hCond1 : Delta0Pred M (fun ρ =>
      ∃ η ∈ δ, ZFSet.pair η (ρ 1) ∈ d ∧
        (∃ s ∈ ran F, ZFSet.pair (ρ 1) s ∈ F ∧ ρ 2 ∈ s) ∧
        ∀ η' ∈ η, ∀ x' ∈ a, ZFSet.pair η' x' ∈ d →
          ∀ s' ∈ ran F, ZFSet.pair x' s' ∈ F → ρ 2 ∉ s') :=
    Delta0Pred.bex_const hTrans hδM
      ((Delta0Pred.pair_mem_const hTrans hNe hdM 0 2).and
        ((Delta0Pred.bex_const hTrans (ran_mem hFM)
          ((Delta0Pred.pair_mem_const hTrans hNe hFM 3 0).and (Delta0Pred.mem hNe 4 0))).and
          (Delta0Pred.ball hTrans 0
            (Delta0Pred.ball_const hTrans ha
              ((Delta0Pred.pair_mem_const hTrans hNe hdM 1 0).imp
                (Delta0Pred.ball_const hTrans (ran_mem hFM)
                  ((Delta0Pred.pair_mem_const hTrans hNe hFM 1 0).imp
                    (Delta0Pred.mem hNe 6 0).not)))))))
  have hCond2 : Delta0Pred M (fun ρ =>
      ∃ s ∈ ran F, ZFSet.pair (ρ 1) s ∈ F ∧
        ∃ ξ ∈ γ, ∃ g ∈ W, ZFSet.pair ξ g ∈ e ∧ IsInjection s ZFSet.omega g ∧
          ZFSet.pair (ρ 2) (ρ 0) ∈ g ∧
          ∀ ξ' ∈ ξ, ∀ g' ∈ W, ZFSet.pair ξ' g' ∈ e → ¬ IsInjection s ZFSet.omega g') :=
    Delta0Pred.bex_const hTrans (ran_mem hFM)
      ((Delta0Pred.pair_mem_const hTrans hNe hFM 2 0).and
        (Delta0Pred.bex_const hTrans hγM
          (Delta0Pred.bex_const hTrans hWM
            ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).and
              (((Delta0Pred.isInjection hTrans hNe 3 0 1).spec hW).and
                ((Delta0Pred.pair_mem hTrans hNe 5 3 0).and
                  (Delta0Pred.ball hTrans 1
                    (Delta0Pred.ball_const hTrans hWM
                      ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).imp
                        ((Delta0Pred.isInjection hTrans hNe 5 0 1).spec hW).not)))))))))
  let h := ZFSet.sep (fun p => ∃ y ∈ U, ∃ x ∈ a, ∃ n ∈ ZFSet.omega,
      p = ZFSet.pair y (ZFSet.pair x n) ∧
      (∃ η ∈ δ, ZFSet.pair η x ∈ d ∧
        (∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧ y ∈ s) ∧
        ∀ η' ∈ η, ∀ x' ∈ a, ZFSet.pair η' x' ∈ d →
          ∀ s' ∈ ran F, ZFSet.pair x' s' ∈ F → y ∉ s') ∧
      (∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧
        ∃ ξ ∈ γ, ∃ g ∈ W, ZFSet.pair ξ g ∈ e ∧ IsInjection s ZFSet.omega g ∧
          ZFSet.pair y n ∈ g ∧
          ∀ ξ' ∈ ξ, ∀ g' ∈ W, ZFSet.pair ξ' g' ∈ e → ¬ IsInjection s ZFSet.omega g'))
    (ZFSet.prod U (ZFSet.prod a ZFSet.omega))
  have hhM : h ∈ M := by
    have hP : Definable1 M (fun p => ∃ y ∈ U, ∃ x ∈ a, ∃ n ∈ ZFSet.omega,
        (∃ u ∈ M, u = ZFSet.pair x n ∧ p = ZFSet.pair y u) ∧
        (∃ η ∈ δ, ZFSet.pair η x ∈ d ∧
          (∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧ y ∈ s) ∧
          ∀ η' ∈ η, ∀ x' ∈ a, ZFSet.pair η' x' ∈ d →
            ∀ s' ∈ ran F, ZFSet.pair x' s' ∈ F → y ∉ s') ∧
        (∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧
          ∃ ξ ∈ γ, ∃ g ∈ W, ZFSet.pair ξ g ∈ e ∧ IsInjection s ZFSet.omega g ∧
            ZFSet.pair y n ∈ g ∧
            ∀ ξ' ∈ ξ, ∀ g' ∈ W, ZFSet.pair ξ' g' ∈ e → ¬ IsInjection s ZFSet.omega g')) :=
      DefinablePred.bex_const hTrans hUM (DefinablePred.bex_const hTrans ha
        (DefinablePred.bex_const hTrans hW ((DefinablePred.ex
          ((Delta0Pred.isPair hTrans hNe 2 1 0).toDefinable.and
            (Delta0Pred.isPair hTrans hNe 3 0 4).toDefinable)).and
          (hCond1.toDefinable.and hCond2.toDefinable))))
    have hP' : Definable1 M (fun p => ∃ y ∈ U, ∃ x ∈ a, ∃ n ∈ ZFSet.omega,
        p = ZFSet.pair y (ZFSet.pair x n) ∧
        (∃ η ∈ δ, ZFSet.pair η x ∈ d ∧
          (∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧ y ∈ s) ∧
          ∀ η' ∈ η, ∀ x' ∈ a, ZFSet.pair η' x' ∈ d →
            ∀ s' ∈ ran F, ZFSet.pair x' s' ∈ F → y ∉ s') ∧
        (∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧
          ∃ ξ ∈ γ, ∃ g ∈ W, ZFSet.pair ξ g ∈ e ∧ IsInjection s ZFSet.omega g ∧
            ZFSet.pair y n ∈ g ∧
            ∀ ξ' ∈ ξ, ∀ g' ∈ W, ZFSet.pair ξ' g' ∈ e → ¬ IsInjection s ZFSet.omega g')) := by
      refine hP.of_iff fun ρ _ => exists_congr fun y => and_congr_right fun hy =>
        exists_congr fun x => and_congr_right fun hx =>
        exists_congr fun n => and_congr_right fun hn => and_congr_left fun _ => ?_
      exact ⟨fun ⟨u, _, h1, hp⟩ => h1 ▸ hp, fun hp =>
        ⟨_, TransitiveModel.pair_mem (hTrans ha hx) (hTrans hW hn), rfl, hp⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem hUM (TransitiveModel.prod_mem ha hW))
  have hhmem : ∀ y x n, ZFSet.pair y (ZFSet.pair x n) ∈ h ↔
      y ∈ U ∧ x ∈ a ∧ n ∈ ZFSet.omega ∧
      (∃ η ∈ δ, ZFSet.pair η x ∈ d ∧
        (∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧ y ∈ s) ∧
        ∀ η' ∈ η, ∀ x' ∈ a, ZFSet.pair η' x' ∈ d →
          ∀ s' ∈ ran F, ZFSet.pair x' s' ∈ F → y ∉ s') ∧
      (∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧
        ∃ ξ ∈ γ, ∃ g ∈ W, ZFSet.pair ξ g ∈ e ∧ IsInjection s ZFSet.omega g ∧
          ZFSet.pair y n ∈ g ∧
          ∀ ξ' ∈ ξ, ∀ g' ∈ W, ZFSet.pair ξ' g' ∈ e → ¬ IsInjection s ZFSet.omega g') := by
    intro y x n
    simp only [h, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hy, hx, hn⟩, y', _, x', _, n', _, hp, hc1, hc2⟩
      obtain ⟨rfl, hxn⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxn
      exact ⟨hy, hx, hn, hc1, hc2⟩
    · rintro ⟨hy, hx, hn, hc1, hc2⟩
      exact ⟨⟨hy, hx, hn⟩, y, hy, x, hx, n, hn, rfl, hc1, hc2⟩
  have hInj : IsInjection U (ZFSet.prod a ZFSet.omega) h := by
    have hfunc : ZFSet.IsFunc U (ZFSet.prod a ZFSet.omega) h := by
      refine ⟨ZFSet.sep_subset, fun y hy => ?_⟩
      -- Pick least `η₀ ∈ δ` with `y ∈ F(d η₀)`
      let S₁ : Set Ordinal.{u} :=
        { α | ∃ η ∈ δ, α = η.rank ∧ ∃ x ∈ a, ZFSet.pair η x ∈ d ∧
          ∃ s ∈ ran F, ZFSet.pair x s ∈ F ∧ y ∈ s }
      have hS₁ne : S₁.Nonempty := by
        obtain ⟨s, hsran, hys⟩ := ZFSet.mem_sUnion.mp hy
        obtain ⟨x, hxs⟩ := mem_ran.mp hsran
        have hxa : x ∈ a := hdom ▸ mem_dom.mpr ⟨s, hxs⟩
        obtain ⟨η, hηδ, hηx⟩ := hdSurj x hxa
        exact ⟨η.rank, η, hηδ, rfl, x, hxa, hηx, s, hsran, hxs, hys⟩
      let α₁ := WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S₁ hS₁ne
      obtain ⟨η₀, hη₀δ, hη₀r, x₀, hx₀a, hη₀x₀, s₀, hs₀ran, hx₀s₀, hys₀⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S₁ hS₁ne
      have hmin₁ : ∀ η' ∈ η₀, ∀ x' ∈ a, ZFSet.pair η' x' ∈ d →
          ∀ s' ∈ ran F, ZFSet.pair x' s' ∈ F → y ∉ s' := by
        intro η' hη' x' hx' hη'x' s' hs' hx's' hys'
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S₁
          ⟨η', hδOrd.isTransitive.mem_trans hη' hη₀δ, rfl, x', hx', hη'x', s', hs', hx's', hys'⟩
          (hη₀r ▸ ZFSet.rank_lt_of_mem hη')
      -- Pick least `ξ₀ ∈ γ` with `e(ξ₀) : s₀ ↪ ω`
      let S₂ : Set Ordinal.{u} :=
        { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ g ∈ W, ZFSet.pair ξ g ∈ e ∧ IsInjection s₀ ZFSet.omega g }
      have hS₂ne : S₂.Nonempty := by
        have hs₀eq : s₀ = apply F x₀ := (apply_eq_of_mem hFunc hx₀s₀).symm
        obtain ⟨g, hgM, hginj⟩ := hcnt x₀ hx₀a
        rw [← hs₀eq] at hginj
        have hgW : g ∈ W := (TransitiveModel.mem_powersetIn
          (TransitiveModel.prod_mem hUM hW)).mpr ⟨hgM, fun p hp => by
            obtain ⟨z, hz, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hginj.1.1 hp)
            exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sUnion.mpr ⟨s₀, hs₀ran, hz⟩, hm⟩⟩
        obtain ⟨ξ, hξγ, hξg⟩ := heSurj g hgW
        exact ⟨ξ.rank, ξ, hξγ, rfl, g, hgW, hξg, hginj⟩
      let α₂ := WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S₂ hS₂ne
      obtain ⟨ξ₀, hξ₀γ, hξ₀r, g₀, hg₀W, hξ₀g₀, hg₀inj⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S₂ hS₂ne
      have hmin₂ : ∀ ξ' ∈ ξ₀, ∀ g' ∈ W, ZFSet.pair ξ' g' ∈ e → ¬ IsInjection s₀ ZFSet.omega g' := by
        intro ξ' hξ' g' hg' hξ'g' hinj'
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S₂
          ⟨ξ', hγOrd.isTransitive.mem_trans hξ' hξ₀γ, rfl, g', hg', hξ'g', hinj'⟩
          (hξ₀r ▸ ZFSet.rank_lt_of_mem hξ')
      obtain ⟨n₀, hyn₀, hn₀uniq⟩ := hg₀inj.1.2 y hys₀
      have hn₀w : n₀ ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hg₀inj.1.1 hyn₀)).2
      refine ⟨ZFSet.pair x₀ n₀, (hhmem y x₀ n₀).mpr ⟨hy, hx₀a, hn₀w,
        ⟨η₀, hη₀δ, hη₀x₀, ⟨s₀, hs₀ran, hx₀s₀, hys₀⟩, hmin₁⟩,
        ⟨s₀, hs₀ran, hx₀s₀, ξ₀, hξ₀γ, g₀, hg₀W, hξ₀g₀, hg₀inj, hyn₀, hmin₂⟩⟩, fun z hz => ?_⟩
      obtain ⟨x₁, hx₁a, n₁, hn₁w, rfl⟩ :=
        ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hz)).2
      obtain ⟨_, _, _, ⟨η₁, hη₁δ, hη₁x₁, ⟨s₁, hs₁ran, hx₁s₁, hys₁⟩, hmin₁'⟩,
        ⟨s₁', _, hx₁s₁', ξ₁, hξ₁γ, g₁, hg₁W, hξ₁g₁, hg₁inj, hyn₁, hmin₂'⟩⟩ := (hhmem y x₁ n₁).mp hz
      have hηeq : η₁ = η₀ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hδOrd.mem hη₁δ) (hδOrd.mem hη₀δ) with
          hlt | heq | hgt
        · exact (hmin₁ η₁ hlt x₁ hx₁a hη₁x₁ s₁ hs₁ran hx₁s₁ hys₁).elim
        · exact heq
        · exact (hmin₁' η₀ hgt x₀ hx₀a hη₀x₀ s₀ hs₀ran hx₀s₀ hys₀).elim
      have hxeq : x₁ = x₀ := (isFunction_of_isFunc hdFunc).2 η₀ x₁ x₀ (hηeq ▸ hη₁x₁) hη₀x₀
      subst hxeq
      have hs'eq : s₁' = s₀ := hFunc.2 x₁ s₁' s₀ hx₁s₁' hx₀s₀
      subst hs'eq
      have hξeq : ξ₁ = ξ₀ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁γ) (hγOrd.mem hξ₀γ) with
          hlt | heq | hgt
        · exact (hmin₂ ξ₁ hlt g₁ hg₁W hξ₁g₁ hg₁inj).elim
        · exact heq
        · exact (hmin₂' ξ₀ hgt g₀ hg₀W hξ₀g₀ hg₀inj).elim
      have hgeq : g₁ = g₀ := (isFunction_of_isFunc heFunc).2 ξ₀ g₁ g₀ (hξeq ▸ hξ₁g₁) hξ₀g₀
      subst hgeq
      rw [hn₀uniq n₁ hyn₁]
    refine ⟨hfunc, fun y₁ _ y₂ _ z hz h₁ h₂ => ?_⟩
    obtain ⟨x, _, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨_, _, _, _, ⟨s₁, _, hxs₁, ξ₁, hξ₁γ, g₁, hg₁W, hξ₁g₁, hg₁inj, hy₁n, hmin₁⟩⟩ :=
      (hhmem y₁ x n).mp h₁
    obtain ⟨_, _, _, _, ⟨s₂, _, hxs₂, ξ₂, hξ₂γ, g₂, hg₂W, hξ₂g₂, hg₂inj, hy₂n, hmin₂⟩⟩ :=
      (hhmem y₂ x n).mp h₂
    have hseq : s₁ = s₂ := hFunc.2 x s₁ s₂ hxs₁ hxs₂
    subst hseq
    have hξeq : ξ₁ = ξ₂ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁γ) (hγOrd.mem hξ₂γ) with hlt | heq | hgt
      · exact (hmin₂ ξ₁ hlt g₁ hg₁W hξ₁g₁ hg₁inj).elim
      · exact heq
      · exact (hmin₁ ξ₂ hgt g₂ hg₂W hξ₂g₂ hg₂inj).elim
    have hgeq : g₁ = g₂ := (isFunction_of_isFunc heFunc).2 ξ₂ g₁ g₂ (hξeq ▸ hξ₁g₁) hξ₂g₂
    subst hgeq
    have hy₁s : y₁ ∈ s₁ := (ZFSet.pair_mem_prod.mp (hg₁inj.1.1 hy₁n)).1
    have hy₂s : y₂ ∈ s₁ := (ZFSet.pair_mem_prod.mp (hg₁inj.1.1 hy₂n)).1
    exact hg₁inj.2 y₁ hy₁s y₂ hy₂s n hn hy₁n hy₂n
  exact hasInjectionIn_trans hUM (TransitiveModel.prod_mem ha hW) ha ⟨h, hhM, hInj⟩ hProd

/-- **A countable union of countable sets in `M` is countable in `M`.** -/
theorem isCountableIn_sUnion_of_isCountableIn {F : ZFSet.{u}}
    (hFM : F ∈ M) (hFc : IsCountableIn M F) (hmem : ∀ s ∈ F, IsCountableIn M s) :
    IsCountableIn M (ZFSet.sUnion F) := by
  rcases ZFSet.eq_empty_or_nonempty F with rfl | ⟨s₀, hs₀⟩
  · rw [ZFSet.sUnion_empty]
    exact isCountableIn_empty
  · obtain ⟨f, hfM, hfFunc, hfSurj⟩ :=
      hasSurjectionIn_of_hasInjectionIn hFM TransitiveModel.omega_mem hs₀ hFc
    have hran : ran f = F := by
      ext s
      rw [mem_ran]
      constructor
      · rintro ⟨n, hns⟩; exact (ZFSet.pair_mem_prod.mp (hfFunc.1 hns)).2
      · intro hs
        obtain ⟨n, _, hns⟩ := hfSurj s hs
        exact ⟨n, hns⟩
    rw [← hran]
    refine hasInjectionIn_sUnion_of_indexed_countable TransitiveModel.omega_mem
      hasInjectionIn_omega_prod_omega hfM (isFunction_of_isFunc hfFunc)
      (dom_eq_of_isFunc hfFunc) fun n hn => ?_
    exact hmem _ (apply_mem_codomain hfFunc hn)

theorem isCountableIn_singleton {x : ZFSet.{u}} (hx : x ∈ M) :
    IsCountableIn M ({x} : ZFSet.{u}) := by
  let f := ({ZFSet.pair x ∅} : ZFSet.{u})
  have hfM : f ∈ M := TransitiveModel.singleton_mem
    (TransitiveModel.pair_mem hx (TransitiveModel.empty_mem M))
  refine ⟨f, hfM, ⟨fun p hp => ?_, fun a ha => ?_⟩, fun a₁ _ a₂ _ _ _ h₁ h₂ => ?_⟩
  · rw [ZFSet.mem_singleton] at hp
    exact hp ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.omega_zero⟩
  · rw [ZFSet.mem_singleton] at ha
    subst ha
    refine ⟨∅, ZFSet.mem_singleton.mpr rfl, fun y hy => ?_⟩
    dsimp only [f] at hy
    rw [ZFSet.mem_singleton] at hy
    exact (ZFSet.pair_inj.mp hy).2
  · rw [ZFSet.mem_singleton] at h₁ h₂
    exact (ZFSet.pair_inj.mp h₁).1.trans (ZFSet.pair_inj.mp h₂).1.symm

theorem isCountableIn_upair {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) :
    IsCountableIn M ({x, y} : ZFSet.{u}) := by
  by_cases hxy : x = y
  · subst hxy
    simpa only [ZFSet.pair_eq_singleton] using isCountableIn_singleton hx
  · let f := ({ZFSet.pair x (zfNat 0), ZFSet.pair y (zfNat 1)} : ZFSet.{u})
    have hfM : f ∈ M := TransitiveModel.upair_mem
      (TransitiveModel.pair_mem hx
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 0)))
      (TransitiveModel.pair_mem hy
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)))
    have h01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h => by
      have := zfNat_injective h; omega
    refine ⟨f, hfM, ⟨fun p hp => ?_, fun a ha => ?_⟩, fun a₁ _ a₂ _ _ _ h₁ h₂ => ?_⟩
    · rcases ZFSet.mem_pair.mp hp with rfl | rfl
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (Or.inl rfl), zfNat_mem_omega 0⟩
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (Or.inr rfl), zfNat_mem_omega 1⟩
    · rcases ZFSet.mem_pair.mp ha with rfl | rfl
      · refine ⟨zfNat 0, ZFSet.mem_pair.mpr (Or.inl rfl), fun w hw => ?_⟩
        rcases ZFSet.mem_pair.mp hw with hp | hp
        · exact (ZFSet.pair_inj.mp hp).2
        · exact (hxy (ZFSet.pair_inj.mp hp).1).elim
      · refine ⟨zfNat 1, ZFSet.mem_pair.mpr (Or.inr rfl), fun w hw => ?_⟩
        rcases ZFSet.mem_pair.mp hw with hp | hp
        · exact (hxy (ZFSet.pair_inj.mp hp).1.symm).elim
        · exact (ZFSet.pair_inj.mp hp).2
    · rcases ZFSet.mem_pair.mp h₁ with hp₁ | hp₁ <;> rcases ZFSet.mem_pair.mp h₂ with hp₂ | hp₂
      · exact (ZFSet.pair_inj.mp hp₁).1.trans (ZFSet.pair_inj.mp hp₂).1.symm
      · exact (h01 ((ZFSet.pair_inj.mp hp₁).2.symm.trans (ZFSet.pair_inj.mp hp₂).2)).elim
      · exact (h01 ((ZFSet.pair_inj.mp hp₂).2.symm.trans (ZFSet.pair_inj.mp hp₁).2)).elim
      · exact (ZFSet.pair_inj.mp hp₁).1.trans (ZFSet.pair_inj.mp hp₂).1.symm

theorem isCountableIn_union {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hca : IsCountableIn M a) (hcb : IsCountableIn M b) :
    IsCountableIn M (a ∪ b) := by
  have heq : a ∪ b = ZFSet.sUnion ({a, b} : ZFSet.{u}) := by
    ext z; simp only [ZFSet.mem_union, ZFSet.sUnion_pair]
  rw [heq]
  refine isCountableIn_sUnion_of_isCountableIn (TransitiveModel.upair_mem ha hb)
    (isCountableIn_upair ha hb) fun s hs => ?_
  rcases ZFSet.mem_pair.mp hs with rfl | rfl <;> assumption

theorem isCountableIn_insert {x a : ZFSet.{u}} (hx : x ∈ M) (ha : a ∈ M)
    (hca : IsCountableIn M a) : IsCountableIn M (insert x a) := by
  rw [ZFSet.insert_eq]
  exact isCountableIn_union (TransitiveModel.singleton_mem hx) ha (isCountableIn_singleton hx) hca

/-! ### Finite Sets and Definable Partial Function Spaces in `M` -/

theorem isFiniteIn_empty : IsFiniteIn M ∅ :=
  ⟨0, hasBijectionIn_refl (TransitiveModel.empty_mem M)⟩

theorem hasBijectionIn_insert_of_notMem {k : ℕ} {s x : ZFSet.{u}}
    (_hs : s ∈ M) (hx : x ∈ M) (hxns : x ∉ s) (hbij : HasBijectionIn M (zfNat.{u} k) s) :
    HasBijectionIn M (zfNat.{u} (k + 1)) (insert x s) := by
  obtain ⟨f, hfM, hfI, hfS⟩ := hbij
  have hkM : zfNat.{u} k ∈ M :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k)
  let g := insert (ZFSet.pair (zfNat.{u} k) x) f
  have hgM : g ∈ M := TransitiveModel.insert_mem (TransitiveModel.pair_mem hkM hx) hfM
  have hfunc : ZFSet.IsFunc (zfNat.{u} (k + 1)) (insert x s) g := by
    refine ⟨fun p hp => ?_, fun a ha => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hp with rfl | hpf
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
      · obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfI.1.1 hpf)
        exact ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_insert_iff.mpr (Or.inr hi), ZFSet.mem_insert_iff.mpr (Or.inr hy)⟩
    · rcases ZFSet.mem_insert_iff.mp ha with rfl | hak
      · refine ⟨x, ZFSet.mem_insert _ _, fun y hy => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy with hp | hpf
        · exact (ZFSet.pair_inj.mp hp).2
        · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hfI.1.1 hpf)).1).elim
      · obtain ⟨y, hay, hyuniq⟩ := hfI.1.2 a hak
        refine ⟨y, ZFSet.mem_insert_iff.mpr (Or.inr hay), fun y' hy' => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with hp | hpf
        · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hp).1 ▸ hak)).elim
        · exact hyuniq y' hpf
  refine ⟨g, hgM, ⟨hfunc, fun a₁ _ a₂ _ y _ h₁ h₂ => ?_⟩, hfunc, fun y hy => ?_⟩
  · rcases ZFSet.mem_insert_iff.mp h₁ with hp₁ | hf₁ <;>
      rcases ZFSet.mem_insert_iff.mp h₂ with hp₂ | hf₂
    · exact (ZFSet.pair_inj.mp hp₁).1.trans (ZFSet.pair_inj.mp hp₂).1.symm
    · have hys : y ∈ s := (ZFSet.pair_mem_prod.mp (hfI.1.1 hf₂)).2
      exact (hxns ((ZFSet.pair_inj.mp hp₁).2 ▸ hys)).elim
    · have hys : y ∈ s := (ZFSet.pair_mem_prod.mp (hfI.1.1 hf₁)).2
      exact (hxns ((ZFSet.pair_inj.mp hp₂).2 ▸ hys)).elim
    · have ha₁ := (ZFSet.pair_mem_prod.mp (hfI.1.1 hf₁)).1
      have ha₂ := (ZFSet.pair_mem_prod.mp (hfI.1.1 hf₂)).1
      have hys := (ZFSet.pair_mem_prod.mp (hfI.1.1 hf₁)).2
      exact hfI.2 a₁ ha₁ a₂ ha₂ y hys hf₁ hf₂
  · rcases ZFSet.mem_insert_iff.mp hy with rfl | hys
    · exact ⟨zfNat.{u} k, ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
    · obtain ⟨a, hak, hay⟩ := hfS.2 y hys
      exact ⟨a, ZFSet.mem_insert_iff.mpr (Or.inr hak), ZFSet.mem_insert_iff.mpr (Or.inr hay)⟩

theorem hasBijectionIn_sdiff_singleton {k : ℕ} {s x : ZFSet.{u}}
    (hs : s ∈ M) (hx : x ∈ s) (hbij : HasBijectionIn M (zfNat.{u} (k + 1)) s) :
    HasBijectionIn M (zfNat.{u} k) (s \ {x}) := by
  obtain ⟨f, hfM, hfI, hfS⟩ := hbij
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hxM : x ∈ M := hTrans hs hx
  have hkM : zfNat.{u} k ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega k)
  have hs'M : s \ {x} ∈ M := TransitiveModel.sdiff_mem hs (TransitiveModel.singleton_mem hxM)
  obtain ⟨j, hjk1, hjx⟩ := hfS.2 x hx
  have hjM : j ∈ M := hTrans (hTrans TransitiveModel.omega_mem (zfNat_mem_omega (k + 1))) hjk1
  obtain ⟨y, hky, _⟩ := hfI.1.2 (zfNat.{u} k) (ZFSet.mem_insert _ _)
  have hyM : y ∈ M := hTrans hs (ZFSet.pair_mem_prod.mp (hfI.1.1 hky)).2
  have hfn := isFunction_of_isFunc hfI.1
  -- Map `i ∈ zfNat k`: if `i = j` send to `y = f(k)`, else send to `f(i)`.
  let g := ZFSet.sep (fun p => ∃ i ∈ zfNat.{u} k, ∃ w ∈ s \ {x}, p = ZFSet.pair i w ∧
      ((i = j ∧ w = y) ∨ (i ≠ j ∧ ZFSet.pair i w ∈ f))) (ZFSet.prod (zfNat.{u} k) (s \ {x}))
  have hgM : g ∈ M := by
    have hP : Definable1 M (fun p => ∃ i ∈ zfNat.{u} k, ∃ w ∈ s \ {x}, p = ZFSet.pair i w ∧
        ((i = j ∧ w = y) ∨ (i ≠ j ∧ ZFSet.pair i w ∈ f))) :=
      ((Delta0Pred.bex_const hTrans hkM
        (Delta0Pred.bex_const hTrans hs'M
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            ((((Delta0Pred.eq hNe 2 0).spec hjM).and ((Delta0Pred.eq hNe 1 0).spec hyM)).or
              (((Delta0Pred.eq hNe 2 0).spec hjM).not.and
                (Delta0Pred.pair_mem_const hTrans hNe hfM 1 0)))))).toDefinable).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hkM hs'M)
  have hgmem : ∀ i w, ZFSet.pair i w ∈ g ↔ i ∈ zfNat.{u} k ∧ w ∈ s \ {x} ∧
      ((i = j ∧ w = y) ∨ (i ≠ j ∧ ZFSet.pair i w ∈ f)) := by
    intro i w
    simp only [g, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hi, hw⟩, i', _, w', _, hp, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hi, hw, h⟩
    · rintro ⟨hi, hw, h⟩; exact ⟨⟨hi, hw⟩, i, hi, w, hw, rfl, h⟩
  have hys' : j ≠ zfNat.{u} k → y ∈ s \ {x} := by
    intro hjne
    refine ZFSet.mem_sdiff.mpr ⟨(ZFSet.pair_mem_prod.mp (hfI.1.1 hky)).2, fun hyx => ?_⟩
    rw [ZFSet.mem_singleton] at hyx
    exact hjne (hfI.2 j hjk1 (zfNat.{u} k) (ZFSet.mem_insert _ _) x hx hjx (hyx ▸ hky))
  have hfunc : ZFSet.IsFunc (zfNat.{u} k) (s \ {x}) g := by
    refine ⟨ZFSet.sep_subset, fun i hi => ?_⟩
    by_cases hij : i = j
    · subst hij
      have hjne : i ≠ zfNat.{u} k := fun heq => ZFSet.mem_irrefl _ (heq ▸ hi)
      refine ⟨y, (hgmem _ _).mpr ⟨hi, hys' hjne, Or.inl ⟨rfl, rfl⟩⟩, fun w hw => ?_⟩
      obtain ⟨_, _, ⟨_, rfl⟩ | ⟨hne, _⟩⟩ := (hgmem _ _).mp hw
      · rfl
      · exact (hne rfl).elim
    · obtain ⟨w, hiw, hwuniq⟩ := hfI.1.2 i (ZFSet.mem_insert_iff.mpr (Or.inr hi))
      have hws' : w ∈ s \ {x} := by
        refine ZFSet.mem_sdiff.mpr ⟨(ZFSet.pair_mem_prod.mp (hfI.1.1 hiw)).2, fun hwx => ?_⟩
        rw [ZFSet.mem_singleton] at hwx
        exact hij (hfI.2 i (ZFSet.mem_insert_iff.mpr (Or.inr hi)) j hjk1 x hx (hwx ▸ hiw) hjx)
      refine ⟨w, (hgmem _ _).mpr ⟨hi, hws', Or.inr ⟨hij, hiw⟩⟩, fun w' hw' => ?_⟩
      obtain ⟨_, _, ⟨heq, _⟩ | ⟨_, hiw'⟩⟩ := (hgmem _ _).mp hw'
      · exact (hij heq).elim
      · exact hwuniq w' hiw'
  refine ⟨g, hgM, ⟨hfunc, fun i₁ hi₁ i₂ hi₂ w hw h₁ h₂ => ?_⟩, hfunc, fun w hw => ?_⟩
  · have hws : w ∈ s := (ZFSet.mem_sdiff.mp hw).1
    obtain ⟨_, _, ⟨rfl, hyw₁⟩ | ⟨hne₁, hf₁⟩⟩ := (hgmem _ _).mp h₁ <;>
      obtain ⟨_, _, ⟨rfl, hyw₂⟩ | ⟨hne₂, hf₂⟩⟩ := (hgmem _ _).mp h₂
    · rfl
    · have := hfI.2 (zfNat.{u} k) (ZFSet.mem_insert _ _) i₂
        (ZFSet.mem_insert_iff.mpr (Or.inr hi₂)) w hws (hyw₁ ▸ hky) hf₂
      exact (ZFSet.mem_irrefl _ (this ▸ hi₂)).elim
    · have := hfI.2 i₁ (ZFSet.mem_insert_iff.mpr (Or.inr hi₁)) (zfNat.{u} k)
        (ZFSet.mem_insert _ _) w hws hf₁ (hyw₂ ▸ hky)
      exact (ZFSet.mem_irrefl _ (this.symm ▸ hi₁)).elim
    · exact hfI.2 i₁ (ZFSet.mem_insert_iff.mpr (Or.inr hi₁)) i₂
        (ZFSet.mem_insert_iff.mpr (Or.inr hi₂)) w hws hf₁ hf₂
  · obtain ⟨hws, hwx⟩ := ZFSet.mem_sdiff.mp hw
    rw [ZFSet.mem_singleton] at hwx
    obtain ⟨i, hik1, hiw⟩ := hfS.2 w hws
    have hij : i ≠ j := fun heq => hwx (hfn.2 i w x hiw (heq ▸ hjx))
    rcases ZFSet.mem_insert_iff.mp hik1 with rfl | hik
    · have hwy : w = y := hfn.2 (zfNat.{u} k) w y hiw hky
      subst hwy
      have hjk : j ∈ zfNat.{u} k := by
        rcases ZFSet.mem_insert_iff.mp hjk1 with heq | h
        · exact (hij heq.symm).elim
        · exact h
      exact ⟨j, hjk, (hgmem _ _).mpr ⟨hjk, hw, Or.inl ⟨rfl, rfl⟩⟩⟩
    · exact ⟨i, hik, (hgmem _ _).mpr ⟨hik, hw, Or.inr ⟨hij, hiw⟩⟩⟩

theorem isFiniteIn_insert {x a : ZFSet.{u}} (hx : x ∈ M) (ha : a ∈ M)
    (hfin : IsFiniteIn M a) : IsFiniteIn M (insert x a) := by
  by_cases hxa : x ∈ a
  · have : insert x a = a := by ext z; simp [ZFSet.mem_insert_iff]; aesop
    rwa [this]
  · obtain ⟨k, hbij⟩ := hfin
    exact ⟨k + 1, hasBijectionIn_insert_of_notMem ha hx hxa hbij⟩

theorem isFiniteIn_of_subset {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hsub : a ⊆ b) (hfin : IsFiniteIn M b) : IsFiniteIn M a := by
  obtain ⟨n, hbij⟩ := hfin
  induction n generalizing a b with
  | zero =>
    have hb0 : b = ∅ := by
      ext y; simp only [ZFSet.notMem_empty, iff_false]
      intro hy
      obtain ⟨_, _, _, hfS⟩ := hbij
      obtain ⟨x, hx, _⟩ := hfS.2 y hy
      exact ZFSet.notMem_empty _ hx
    have ha0 : a = ∅ := by
      ext y; simp only [ZFSet.notMem_empty, iff_false]
      exact fun hy => ZFSet.notMem_empty _ (hb0 ▸ hsub hy)
    rw [ha0]; exact isFiniteIn_empty
  | succ k ih =>
    rcases ZFSet.eq_empty_or_nonempty a with rfl | ⟨x, hxa⟩
    · exact isFiniteIn_empty
    · have hxb : x ∈ b := hsub hxa
      have hxM : x ∈ M := TransitiveModel.trans ha hxa
      have ha'M : a \ {x} ∈ M := TransitiveModel.sdiff_mem ha (TransitiveModel.singleton_mem hxM)
      have hb'M : b \ {x} ∈ M := TransitiveModel.sdiff_mem hb (TransitiveModel.singleton_mem hxM)
      have hsub' : a \ {x} ⊆ b \ {x} := fun z hz => by
        obtain ⟨hza, hzx⟩ := ZFSet.mem_sdiff.mp hz
        exact ZFSet.mem_sdiff.mpr ⟨hsub hza, hzx⟩
      have hfin' := ih ha'M hb'M hsub' (hasBijectionIn_sdiff_singleton hb hxb hbij)
      have heq : a = insert x (a \ {x}) := by
        ext z
        rw [ZFSet.mem_insert_iff, ZFSet.mem_sdiff, ZFSet.mem_singleton]
        exact ⟨fun hz => by
            by_cases h : z = x
            · exact Or.inl h
            · exact Or.inr ⟨hz, h⟩,
          fun h => h.elim (· ▸ hxa) And.left⟩
      rw [heq]
      exact isFiniteIn_insert hxM ha'M hfin'

theorem isFiniteIn_union {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hfa : IsFiniteIn M a) (hfb : IsFiniteIn M b) : IsFiniteIn M (a ∪ b) := by
  obtain ⟨n, hbij⟩ := hfb
  induction n generalizing b with
  | zero =>
    have hb0 : b = ∅ := by
      ext y; simp only [ZFSet.notMem_empty, iff_false]
      intro hy; obtain ⟨_, _, _, hfS⟩ := hbij
      obtain ⟨x, hx, _⟩ := hfS.2 y hy; exact ZFSet.notMem_empty _ hx
    have : a ∪ ∅ = a := by ext z; simp only [ZFSet.mem_union, ZFSet.notMem_empty, or_false]
    rw [hb0, this]; exact hfa
  | succ k ih =>
    obtain ⟨f, hfM, hfI, hfS⟩ := hbij
    obtain ⟨x, hkx, _⟩ := hfS.1.2 (zfNat.{u} k) (ZFSet.mem_insert _ _)
    have hxb : x ∈ b := (ZFSet.pair_mem_prod.mp (hfS.1.1 hkx)).2
    have hxM : x ∈ M := TransitiveModel.trans hb hxb
    have hb'M : b \ {x} ∈ M := TransitiveModel.sdiff_mem hb (TransitiveModel.singleton_mem hxM)
    have hfin' := ih hb'M (hasBijectionIn_sdiff_singleton hb hxb ⟨f, hfM, hfI, hfS⟩)
    have heq : a ∪ b = insert x (a ∪ (b \ {x})) := by
      ext z
      rw [ZFSet.mem_union, ZFSet.mem_insert_iff, ZFSet.mem_union, ZFSet.mem_sdiff,
        ZFSet.mem_singleton]
      by_cases hzx : z = x
      · subst hzx; exact ⟨fun _ => Or.inl rfl, fun _ => Or.inr hxb⟩
      · simp only [hzx, not_false_eq_true, and_true, false_or]
    rw [heq]
    exact isFiniteIn_insert hxM (TransitiveModel.union_mem ha hb'M) hfin'

theorem definable1_isCountableIn : Definable1 M (IsCountableIn M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hD : DefinablePred M (fun ρ => ∃ f ∈ M, IsInjection (ρ 0) ZFSet.omega f) :=
    DefinablePred.ex ((Delta0Pred.isInjection hTrans hNe 2 0 1).spec hW).toDefinable
  exact hD.of_iff fun _ _ => Iff.rfl

theorem definable1_isFiniteIn : Definable1 M (IsFiniteIn M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hD : DefinablePred M (fun ρ =>
      ∃ n ∈ ZFSet.omega, ∃ f ∈ M, IsBijection n (ρ 0) f) :=
    DefinablePred.bex_const hTrans hW
      (DefinablePred.ex (Delta0Pred.isBijection hTrans hNe 1 2 0).toDefinable)
  refine hD.of_iff fun ρ _ => ?_
  unfold IsFiniteIn HasBijectionIn
  constructor
  · rintro ⟨n, hn, f, hfM, hbij⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨k, f, hfM, hbij⟩
  · rintro ⟨k, f, hfM, hbij⟩
    exact ⟨zfNat.{u} k, zfNat_mem_omega k, f, hfM, hbij⟩

/-- The set of finite partial functions from `a` to `b` inside `M`. -/
def finPartialFunsIn (M : Set ZFSet.{u}) [TransitiveModel M] (a b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun f => IsFunction f ∧ IsFiniteIn M (dom f))
    (TransitiveModel.powersetIn M (ZFSet.prod a b))

theorem mem_finPartialFunsIn {a b f : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    f ∈ finPartialFunsIn M a b ↔
      f ∈ M ∧ f ⊆ ZFSet.prod a b ∧ IsFunction f ∧ IsFiniteIn M (dom f) := by
  unfold finPartialFunsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem ha hb)]
  tauto

theorem finPartialFunsIn_mem {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    finPartialFunsIn M a b ∈ M := by
  unfold finPartialFunsIn
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hP : Definable1 M (fun f => IsFunction f ∧ ∃ d ∈ M, d = dom f ∧ IsFiniteIn M d) :=
    (Delta0Pred.isFunction hTrans hNe 0).toDefinable.and
      (DefinablePred.ex ((Delta0Pred.isDom hTrans hNe 1 0).toDefinable.and
        (definable1_isFiniteIn (M := M))))
  have hP' : Definable1 M (fun f => IsFunction f ∧ IsFiniteIn M (dom f)) := by
    refine hP.of_iff fun ρ hρ => and_congr_right fun _ => ?_
    exact ⟨fun ⟨_, _, rfl, h⟩ => h, fun h => ⟨dom (ρ 0), dom_mem (hρ 0), rfl, h⟩⟩
  exact TransitiveModel.sep_mem_of_definable hP'
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem ha hb))

/-- The set of countable partial functions from `a` to `b` inside `M`. -/
def cntPartialFunsIn (M : Set ZFSet.{u}) [TransitiveModel M] (a b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun f => IsFunction f ∧ IsCountableIn M (dom f))
    (TransitiveModel.powersetIn M (ZFSet.prod a b))

theorem mem_cntPartialFunsIn {a b f : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    f ∈ cntPartialFunsIn M a b ↔
      f ∈ M ∧ f ⊆ ZFSet.prod a b ∧ IsFunction f ∧ IsCountableIn M (dom f) := by
  unfold cntPartialFunsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem ha hb)]
  tauto

theorem cntPartialFunsIn_mem {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    cntPartialFunsIn M a b ∈ M := by
  unfold cntPartialFunsIn
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hP : Definable1 M (fun f => IsFunction f ∧ ∃ d ∈ M, d = dom f ∧ IsCountableIn M d) :=
    (Delta0Pred.isFunction hTrans hNe 0).toDefinable.and
      (DefinablePred.ex ((Delta0Pred.isDom hTrans hNe 1 0).toDefinable.and
        (definable1_isCountableIn (M := M))))
  have hP' : Definable1 M (fun f => IsFunction f ∧ IsCountableIn M (dom f)) := by
    refine hP.of_iff fun ρ hρ => and_congr_right fun _ => ?_
    exact ⟨fun ⟨_, _, rfl, h⟩ => h, fun h => ⟨dom (ρ 0), dom_mem (hρ 0), rfl, h⟩⟩
  exact TransitiveModel.sep_mem_of_definable hP'
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem ha hb))

/-! ### The `Δ`-System Lemma inside `TransitiveModel M` -/

/-- Step function for constructing an uncountable pairwise-disjoint subfamily by `wfRec` on
`ω₁^M`: given a surjection `e : γ ↠ A`, at each step pick `e(ξ)` for the least `ξ ∈ γ` disjoint
from `⋃₀ (ran r)`. -/
private def disjStep (γ e : ZFSet.{u}) (_ r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  let U := ZFSet.sUnion (ran r)
  if h : ∃ ξ ∈ γ, (apply e ξ) ∩ U = ∅ then
    let S : Set Ordinal.{u} := { α | ∃ ξ ∈ γ, α = ξ.rank ∧ (apply e ξ) ∩ U = ∅ }
    have hSne : S.Nonempty := by
      obtain ⟨ξ, hξ, hdisj⟩ := h
      exact ⟨ξ.rank, ξ, hξ, rfl, hdisj⟩
    apply e (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne).toZFSet
  else ∅

private theorem disjStep_eq_iff {γ e x r y : ZFSet.{u}}
    (hγOrd : ZFSet.IsOrdinal γ) (heFunc : IsFunction e) (heDom : dom e = γ) :
    y = disjStep γ e x r ↔
      (∃ ξ ∈ γ, ZFSet.pair ξ y ∈ e ∧
        (∀ z ∈ y, ∀ t ∈ ran r, z ∉ t) ∧
        ∀ η ∈ ξ, ∀ w ∈ ran e, ZFSet.pair η w ∈ e → ∃ z ∈ w, ∃ t ∈ ran r, z ∈ t) ∨
      ((∀ ξ ∈ γ, ∀ w ∈ ran e, ZFSet.pair ξ w ∈ e → ∃ z ∈ w, ∃ t ∈ ran r, z ∈ t) ∧ y = ∅) := by
  have hdisj_iff : ∀ w, w ∩ ZFSet.sUnion (ran r) = ∅ ↔ ∀ z ∈ w, ∀ t ∈ ran r, z ∉ t := by
    intro w
    constructor
    · intro h z hzw t htr hzt
      have : z ∈ w ∩ ZFSet.sUnion (ran r) :=
        ZFSet.mem_inter.mpr ⟨hzw, ZFSet.mem_sUnion.mpr ⟨t, htr, hzt⟩⟩
      exact ZFSet.notMem_empty _ (h ▸ this)
    · intro h
      ext z
      simp only [ZFSet.mem_inter, ZFSet.mem_sUnion, ZFSet.notMem_empty, iff_false, not_and,
        not_exists]
      exact fun hzw t htr hzt => h z hzw t htr hzt
  unfold disjStep
  dsimp only
  split_ifs with h
  · let S : Set Ordinal.{u} :=
      { α | ∃ ξ ∈ γ, α = ξ.rank ∧ (apply e ξ) ∩ ZFSet.sUnion (ran r) = ∅ }
    have hSne : S.Nonempty := by
      obtain ⟨ξ, hξ, hd⟩ := h; exact ⟨ξ.rank, ξ, hξ, rfl, hd⟩
    let α₀ := WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S hSne
    obtain ⟨ξ₀, hξ₀γ, hξ₀r, hξ₀d⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hα₀eq : α₀.toZFSet = ξ₀ := by
      dsimp only [α₀]
      rw [hξ₀r, (hγOrd.mem hξ₀γ).toZFSet_rank_eq]
    have hξ₀pair : ZFSet.pair ξ₀ (apply e ξ₀) ∈ e := pair_apply_mem heFunc (heDom ▸ hξ₀γ)
    have hmin : ∀ η ∈ ξ₀, ∀ w ∈ ran e, ZFSet.pair η w ∈ e → ∃ z ∈ w, ∃ t ∈ ran r, z ∈ t := by
      intro η hη w _ hηw
      have hηγ : η ∈ γ := hγOrd.isTransitive.mem_trans hη hξ₀γ
      by_contra hno
      push Not at hno
      have hd : apply e η ∩ ZFSet.sUnion (ran r) = ∅ := by
        rw [apply_eq_of_mem heFunc hηw]
        exact (hdisj_iff w).mpr hno
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hηγ, rfl, hd⟩ (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
    constructor
    · intro hy
      left
      rw [hy, hα₀eq]
      exact ⟨ξ₀, hξ₀γ, hξ₀pair, (hdisj_iff _).mp hξ₀d, hmin⟩
    · rintro (⟨ξ, hξγ, hξy, hξd, hξmin⟩ | ⟨hnone, _⟩)
      · have hξeq : ξ = ξ₀ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξγ) (hγOrd.mem hξ₀γ) with
            hlt | heq | hgt
          · obtain ⟨z, hzy, t, htr, hzt⟩ := hmin ξ hlt y (mem_ran.mpr ⟨ξ, hξy⟩) hξy
            exact (hξd z hzy t htr hzt).elim
          · exact heq
          · obtain ⟨z, hzy, t, htr, hzt⟩ :=
              hξmin ξ₀ hgt (apply e ξ₀) (mem_ran.mpr ⟨ξ₀, hξ₀pair⟩) hξ₀pair
            exact ((hdisj_iff _).mp hξ₀d z hzy t htr hzt).elim
        rw [hα₀eq, ← hξeq]
        exact (apply_eq_of_mem heFunc hξy).symm
      · exfalso
        obtain ⟨z, hzy, t, htr, hzt⟩ :=
          hnone ξ₀ hξ₀γ (apply e ξ₀) (mem_ran.mpr ⟨ξ₀, hξ₀pair⟩) hξ₀pair
        exact ((hdisj_iff _).mp hξ₀d z hzy t htr hzt).elim
  · constructor
    · intro hy
      right
      refine ⟨fun ξ hξγ w _ hξw => ?_, hy⟩
      by_contra hno
      push Not at hno
      apply h
      refine ⟨ξ, hξγ, ?_⟩
      rw [apply_eq_of_mem heFunc hξw]
      exact (hdisj_iff w).mpr hno
    · rintro (⟨ξ, hξγ, hξy, hξd, _⟩ | ⟨_, hy⟩)
      · exfalso
        apply h
        refine ⟨ξ, hξγ, ?_⟩
        rw [apply_eq_of_mem heFunc hξy]
        exact (hdisj_iff y).mpr hξd
      · exact hy

private theorem definable3_disjStep {γ e : ZFSet.{u}}
    (hγM : γ ∈ M) (hγOrd : ZFSet.IsOrdinal γ)
    (heM : e ∈ M) (heFunc : IsFunction e) (heDom : dom e = γ) :
    Definable3 M (fun x r y => y = disjStep γ e x r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have heRanM : ran e ∈ M := ran_mem heM
  -- `∃ R ∈ M, R = ran r ∧ (...)` where `R = ran r` is definable!
  have hIsRan : Definable2 M (fun r R => R = ran r) := by
    have h1 : Delta0Pred M (fun ρ =>
        ∀ b ∈ ρ 1, ∃ p ∈ ρ 0, ∃ u ∈ p, ∃ a ∈ u, p = ZFSet.pair a b) :=
      Delta0Pred.ball hTrans 1
        (Delta0Pred.bex hTrans 1
          (Delta0Pred.bex hTrans 0
            (Delta0Pred.bex hTrans 0 (Delta0Pred.isPair hTrans hNe 0 3 2))))
    have h2 : Delta0Pred M (fun ρ =>
        ∀ p ∈ ρ 0, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ b ∈ v, p = ZFSet.pair a b → b ∈ ρ 1) :=
      Delta0Pred.ball hTrans 0
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.ball hTrans 0
            (Delta0Pred.ball hTrans 2
              (Delta0Pred.ball hTrans 0
                ((Delta0Pred.isPair hTrans hNe 2 0 4).imp (Delta0Pred.mem hNe 0 6))))))
    refine (h1.and h2).toDefinable.of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hfwd, hbwd⟩
      ext b
      rw [mem_ran]
      constructor
      · intro hb
        obtain ⟨p, hp, _, _, a, _, rfl⟩ := hfwd b hb
        exact ⟨a, hp⟩
      · rintro ⟨a, ha⟩
        exact hbwd (ZFSet.pair a b) ha {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
          (ZFSet.mem_singleton.mpr rfl) {a, b} (ZFSet.mem_pair.mpr (Or.inr rfl)) b
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl
    · intro heq
      refine ⟨fun b hb => ?_, fun p hp _ _ a _ _ _ b _ hpeq => ?_⟩
      · rw [heq, mem_ran] at hb
        obtain ⟨a, ha⟩ := hb
        exact ⟨ZFSet.pair a b, ha, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
          ZFSet.mem_singleton.mpr rfl, rfl⟩
      · rw [heq, mem_ran]; exact ⟨a, hpeq ▸ hp⟩
  -- Inside `∃ R ∈ M, R = ran (ρ 1) ∧ ...`: env has `0 = R, 1 = x, 2 = r, 3 = y`.
  have hBranch1 : Delta0Pred M (fun ρ =>
      ∃ ξ ∈ γ, ZFSet.pair ξ (ρ 3) ∈ e ∧
        (∀ z ∈ ρ 3, ∀ t ∈ ρ 0, z ∉ t) ∧
        ∀ η ∈ ξ, ∀ w ∈ ran e, ZFSet.pair η w ∈ e → ∃ z ∈ w, ∃ t ∈ ρ 0, z ∈ t) :=
    Delta0Pred.bex_const hTrans hγM
      ((Delta0Pred.pair_mem_const hTrans hNe heM 0 4).and
        ((Delta0Pred.ball hTrans 4
          (Delta0Pred.ball hTrans 2 (Delta0Pred.mem hNe 1 0).not)).and
          (Delta0Pred.ball hTrans 0
            (Delta0Pred.ball_const hTrans heRanM
              ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).imp
                (Delta0Pred.bex hTrans 0
                  (Delta0Pred.bex hTrans 4 (Delta0Pred.mem hNe 1 0))))))))
  have hBranch2 : Delta0Pred M (fun ρ =>
      (∀ ξ ∈ γ, ∀ w ∈ ran e, ZFSet.pair ξ w ∈ e → ∃ z ∈ w, ∃ t ∈ ρ 0, z ∈ t) ∧ ρ 3 = ∅) :=
    (Delta0Pred.ball_const hTrans hγM
      (Delta0Pred.ball_const hTrans heRanM
        ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).imp
          (Delta0Pred.bex hTrans 0
            (Delta0Pred.bex hTrans 3 (Delta0Pred.mem hNe 1 0)))))).and
      (Delta0Pred.isEmpty hTrans hNe 3)
  have hFull : DefinablePred M (fun ρ =>
      ∃ R ∈ M, R = ran (ρ 1) ∧
        ((∃ ξ ∈ γ, ZFSet.pair ξ (ρ 2) ∈ e ∧
          (∀ z ∈ ρ 2, ∀ t ∈ R, z ∉ t) ∧
          ∀ η ∈ ξ, ∀ w ∈ ran e, ZFSet.pair η w ∈ e → ∃ z ∈ w, ∃ t ∈ R, z ∈ t) ∨
        ((∀ ξ ∈ γ, ∀ w ∈ ran e, ZFSet.pair ξ w ∈ e → ∃ z ∈ w, ∃ t ∈ R, z ∈ t) ∧ ρ 2 = ∅))) :=
    DefinablePred.ex
      ((hIsRan.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and (hBranch1.or hBranch2).toDefinable)
  refine hFull.of_iff fun ρ hρ => ?_
  dsimp only
  rw [disjStep_eq_iff hγOrd heFunc heDom]
  constructor
  · rintro ⟨R, _, rfl, h⟩; exact h
  · intro h; exact ⟨ran (ρ 1), ran_mem (hρ 1), rfl, h⟩

private theorem sep_mem_elem_mem {x A : ZFSet.{u}} (hx : x ∈ M) (hA : A ∈ M) :
    ZFSet.sep (fun s => x ∈ s) A ∈ M := by
  have hP : Definable1 M (fun s => x ∈ s) :=
    ((Delta0Pred.mem (TransitiveModel.nonempty (M := M)) 0 1).spec hx).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hP hA

private theorem sep_inter_nonempty_mem {U A : ZFSet.{u}} (hUM : U ∈ M) (hAM : A ∈ M) :
    ZFSet.sep (fun s => s ∩ U ≠ ∅) A ∈ M := by
  have hP : Definable1 M (fun s => ∃ z ∈ s, z ∈ U) :=
    (Delta0Pred.bex (TransitiveModel.trans (M := M)) 0 (Delta0Pred.mem_const hUM 0)).toDefinable
  have hP' : Definable1 M (fun s => s ∩ U ≠ ∅) := hP.of_iff fun ρ _ => by
    constructor
    · rintro ⟨z, hzs, hzU⟩ h0
      exact ZFSet.notMem_empty _ (h0 ▸ ZFSet.mem_inter.mpr ⟨hzs, hzU⟩)
    · intro hne
      rcases ZFSet.eq_empty_or_nonempty (ρ 0 ∩ U) with h0 | ⟨z, hz⟩
      · exact (hne h0).elim
      · exact ⟨z, (ZFSet.mem_inter.mp hz).1, (ZFSet.mem_inter.mp hz).2⟩
  exact TransitiveModel.sep_mem_of_definable hP' hAM

private theorem bad_countable_of_low {A U : ZFSet.{u}}
    (hAM : A ∈ M) (hUM : U ∈ M) (hUcnt : IsCountableIn M U)
    (hLowU : ∀ x ∈ U, IsCountableIn M (ZFSet.sep (fun s => x ∈ s) A)) :
    IsCountableIn M (ZFSet.sep (fun s => s ∩ U ≠ ∅) A) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let Q : ZFSet.{u} → ZFSet.{u} → Prop := fun x B => B = ZFSet.sep (fun s => x ∈ s) A
  have hQDef : Definable2 M Q := by
    have h1 : Delta0Pred M (fun ρ =>
        (∀ s ∈ ρ 1, s ∈ A ∧ ρ 0 ∈ s) ∧ (∀ s ∈ A, ρ 0 ∈ s → s ∈ ρ 1)) :=
      (Delta0Pred.ball hTrans 1 ((Delta0Pred.mem_const hAM 0).and (Delta0Pred.mem hNe 1 0))).and
        (Delta0Pred.ball_const hTrans hAM
          ((Delta0Pred.mem hNe 1 0).imp (Delta0Pred.mem hNe 0 2)))
    refine h1.toDefinable.of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hf, hb⟩; ext s; rw [ZFSet.mem_sep]; exact ⟨hf s, fun ⟨h1, h2⟩ => hb s h1 h2⟩
    · intro heq; rw [heq]
      exact ⟨fun s hs => ZFSet.mem_sep.mp hs, fun s h1 h2 => ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩
  have hfun : ∀ x ∈ U, ∃! B, B ∈ M ∧ Q x B := fun x hx =>
    ⟨ZFSet.sep (fun s => x ∈ s) A, ⟨sep_mem_elem_mem (hTrans hUM hx) hAM, rfl⟩, fun _ ⟨_, h⟩ => h⟩
  obtain ⟨Fam, hFamM, hFam⟩ := TransitiveModel.replacement_of_definable hQDef hUM hfun
  have hFamCnt : IsCountableIn M Fam := by
    obtain ⟨g, hgM, hgFn, hgdom, hgapp⟩ :=
      mkFuncIn_mem hUM (fun x hx => sep_mem_elem_mem (hTrans hUM hx) hAM) hQDef
    have hsurj : HasSurjectionIn M U Fam := by
      refine ⟨g, hgM, ⟨fun p hp => ?_, fun x hx => ?_⟩, fun B hB => ?_⟩
      · obtain ⟨x, w, rfl⟩ := hgFn.1 p hp
        have hxU : x ∈ U := hgdom ▸ mem_dom.mpr ⟨w, hp⟩
        have hw : w = ZFSet.sep (fun s => x ∈ s) A :=
          (apply_eq_of_mem hgFn hp).symm.trans (hgapp x hxU)
        exact ZFSet.pair_mem_prod.mpr
          ⟨hxU, (hFam w).mpr ⟨hw ▸ sep_mem_elem_mem (hTrans hUM hxU) hAM, x, hxU, hw⟩⟩
      · obtain ⟨w, hw⟩ := mem_dom.mp (hgdom.symm ▸ hx)
        exact ⟨w, hw, fun w' hw' => hgFn.2 x w' w hw' hw⟩
      · obtain ⟨_, x, hxU, rfl⟩ := (hFam B).mp hB
        exact ⟨x, hxU, hgapp x hxU ▸ pair_apply_mem hgFn (hgdom ▸ hxU)⟩
    exact isCountableIn_of_hasSurjectionIn hFamM hUM hsurj hUcnt
  have hUnionCnt : IsCountableIn M (ZFSet.sUnion Fam) := by
    refine isCountableIn_sUnion_of_isCountableIn hFamM hFamCnt fun B hB => ?_
    obtain ⟨_, x, hxU, rfl⟩ := (hFam B).mp hB
    exact hLowU x hxU
  refine isCountableIn_of_subset (sep_inter_nonempty_mem hUM hAM) (TransitiveModel.sUnion_mem hFamM)
    (fun s hs => ?_) hUnionCnt
  obtain ⟨hsA, hne⟩ := ZFSet.mem_sep.mp hs
  rcases ZFSet.eq_empty_or_nonempty (s ∩ U) with h0 | ⟨x, hx⟩
  · exact (hne h0).elim
  · obtain ⟨hxs, hxU⟩ := ZFSet.mem_inter.mp hx
    exact ZFSet.mem_sUnion.mpr ⟨ZFSet.sep (fun t => x ∈ t) A,
      (hFam _).mpr ⟨sep_mem_elem_mem (hTrans hUM hxU) hAM, x, hxU, rfl⟩,
      ZFSet.mem_sep.mpr ⟨hsA, hxs⟩⟩

private theorem delta_system_disjoint_case {A : ZFSet.{u}}
    (hAM : A ∈ M) (hUnc : ¬ IsCountableIn M A)
    (hFin : ∀ s ∈ A, IsFiniteIn M s) (hNeA : ∀ s ∈ A, s ≠ ∅)
    (hLow : ∀ x ∈ ZFSet.sUnion A, IsCountableIn M (ZFSet.sep (fun s => x ∈ s) A)) :
    ∃ B ∈ M, B ⊆ A ∧ ¬ IsCountableIn M B ∧ ∀ x ∈ B, ∀ y ∈ B, x ≠ y → x ∩ y = ∅ := by
  have hTrans := TransitiveModel.trans (M := M)
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hAM
  have heFn := isFunction_of_isFunc heFunc
  have heDom := dom_eq_of_isFunc heFunc
  have hStepDef := definable3_disjStep hγM hγOrd heM heFn heDom
  have hStepMem : ∀ x ∈ M, ∀ r ∈ M, disjStep γ e x r ∈ M := by
    intro x _ r _
    unfold disjStep
    dsimp only
    split_ifs with h
    · exact apply_mem heM (hTrans hγM (by
        let S : Set Ordinal.{u} :=
          { α | ∃ ξ ∈ γ, α = ξ.rank ∧ (apply e ξ) ∩ ZFSet.sUnion (ran r) = ∅ }
        have hSne : S.Nonempty := let ⟨ξ, hξ, hd⟩ := h; ⟨ξ.rank, ξ, hξ, rfl, hd⟩
        obtain ⟨ξ₀, hξ₀γ, hξ₀r, _⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
        rwa [hξ₀r, (hγOrd.mem hξ₀γ).toZFSet_rank_eq]))
    · exact TransitiveModel.empty_mem M
  -- Define `F : ω₁^M → A` via `wfRec (disjStep γ e)` and build its graph in `M`.
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ :=
    mkFuncIn_mem (aleph1In_mem (M := M))
      (fun α hα => wfRec_mem hStepMem hStepDef (hTrans aleph1In_mem hα))
      (wfRec_definable hStepMem hStepDef)
  -- Show by induction on `α ∈ ω₁^M` that `apply F α ∈ A` is disjoint from earlier values.
  have hFgood : ∀ α ∈ aleph1In M, apply F α ∈ A ∧ ∀ β ∈ α, apply F α ∩ apply F β = ∅ := by
    intro α hα
    induction α using ZFSet.inductionOn with
    | h α ih =>
      have hαM : α ∈ M := hTrans aleph1In_mem hα
      let r := restrict F α
      have hrM : r ∈ M := restrict_mem hFM hαM
      have hrFn : IsFunction r := isFunction_restrict hFFn
      have hrdom : dom r = α := by
        rw [dom_restrict, hFdom]
        ext z
        rw [ZFSet.mem_inter]
        exact ⟨And.right, fun hz => ⟨isOrdinal_aleph1In.isTransitive.mem_trans hz hα, hz⟩⟩
      have hreq : r = wfRecGraph (disjStep γ e) α := by
        ext p
        rw [mem_restrict, mem_wfRecGraph]
        constructor
        · rintro ⟨hpF, β, hβα, w, rfl⟩
          have hβ1 : β ∈ aleph1In M := isOrdinal_aleph1In.isTransitive.mem_trans hβα hα
          have hw : w = apply F β := (apply_eq_of_mem hFFn hpF).symm
          rw [hw, hFapp β hβ1]
          exact ⟨β, hβα, rfl⟩
        · rintro ⟨β, hβα, rfl⟩
          have hβ1 : β ∈ aleph1In M := isOrdinal_aleph1In.isTransitive.mem_trans hβα hα
          rw [← hFapp β hβ1]
          exact ⟨pair_apply_mem hFFn (hFdom ▸ hβ1), β, hβα, apply F β, rfl⟩
      let U := ZFSet.sUnion (ran r)
      have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hrM)
      have hUcnt : IsCountableIn M U := by
        refine isCountableIn_sUnion_of_isCountableIn (ran_mem hrM) ?_ ?_
        · have hαcnt : IsCountableIn M α := isCountableIn_of_mem_aleph1In hα
          have hsurj : HasSurjectionIn M α (ran r) := by
            refine ⟨r, hrM, ⟨fun p hp => ?_, fun β hβ => ?_⟩, fun s hs => ?_⟩
            · obtain ⟨β, w, rfl⟩ := hrFn.1 p hp
              exact ZFSet.pair_mem_prod.mpr ⟨hrdom ▸ mem_dom.mpr ⟨w, hp⟩, mem_ran.mpr ⟨β, hp⟩⟩
            · obtain ⟨w, hw⟩ := mem_dom.mp (hrdom.symm ▸ hβ)
              exact ⟨w, hw, fun w' hw' => hrFn.2 β w' w hw' hw⟩
            · obtain ⟨β, hβs⟩ := mem_ran.mp hs
              exact ⟨β, hrdom ▸ mem_dom.mpr ⟨s, hβs⟩, hβs⟩
          exact isCountableIn_of_hasSurjectionIn (ran_mem hrM) hαM hsurj hαcnt
        · intro s hs
          obtain ⟨β, hβs⟩ := mem_ran.mp hs
          have hβα : β ∈ α := hrdom ▸ mem_dom.mpr ⟨s, hβs⟩
          have hβ1 : β ∈ aleph1In M := isOrdinal_aleph1In.isTransitive.mem_trans hβα hα
          have hseq : s = apply F β := (apply_eq_of_mem hFFn (mem_restrict.mp hβs).1).symm
          have hsA : s ∈ A := hseq ▸ (ih β hβα hβ1).1
          exact isCountableIn_of_isFiniteIn (hTrans hAM hsA) (hFin s hsA)
      have hBadCnt : IsCountableIn M (ZFSet.sep (fun s => s ∩ U ≠ ∅) A) := by
        refine bad_countable_of_low hAM hUM hUcnt fun x hxU => ?_
        obtain ⟨s, hsran, hxs⟩ := ZFSet.mem_sUnion.mp hxU
        obtain ⟨β, hβs⟩ := mem_ran.mp hsran
        have hβα : β ∈ α := hrdom ▸ mem_dom.mpr ⟨s, hβs⟩
        have hβ1 : β ∈ aleph1In M := isOrdinal_aleph1In.isTransitive.mem_trans hβα hα
        have hsA : s ∈ A :=
          ((apply_eq_of_mem hFFn (mem_restrict.mp hβs).1).symm) ▸ (ih β hβα hβ1).1
        exact hLow x (ZFSet.mem_sUnion.mpr ⟨s, hsA, hxs⟩)
      have hex : ∃ ξ ∈ γ, (apply e ξ) ∩ U = ∅ := by
        by_contra hno
        push Not at hno
        have hsub : A ⊆ ZFSet.sep (fun s => s ∩ U ≠ ∅) A := by
          intro s hsA
          obtain ⟨ξ, hξγ, hξs⟩ := heSurj s hsA
          exact ZFSet.mem_sep.mpr ⟨hsA, (apply_eq_of_mem heFn hξs) ▸ hno ξ hξγ⟩
        exact hUnc (isCountableIn_of_subset hAM (sep_inter_nonempty_mem hUM hAM) hsub hBadCnt)
      have hval : apply F α = disjStep γ e α r := by
        rw [hFapp α hα, wfRec_eq, ← hreq]
      have hdisj_all := (disjStep_eq_iff hγOrd heFn heDom).mp hval
      rcases hdisj_all with ⟨ξ, hξγ, hξy, hdisj, _⟩ | ⟨hnone, _⟩
      · refine ⟨(ZFSet.pair_mem_prod.mp (heFunc.1 hξy)).2, fun β hβα => ?_⟩
        ext z
        simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
        intro hzα hzβ
        have hβ1 : β ∈ aleph1In M := isOrdinal_aleph1In.isTransitive.mem_trans hβα hα
        have htran : apply F β ∈ ran r :=
          mem_ran.mpr ⟨β, pair_mem_restrict.mpr ⟨pair_apply_mem hFFn (hFdom ▸ hβ1), hβα⟩⟩
        exact hdisj z hzα (apply F β) htran hzβ
      · exfalso
        obtain ⟨ξ, hξγ, hd⟩ := hex
        have hξp := pair_apply_mem heFn (heDom ▸ hξγ)
        obtain ⟨z, hzw, t, htr, hzt⟩ := hnone ξ hξγ (apply e ξ) (mem_ran.mpr ⟨ξ, hξp⟩) hξp
        have : z ∈ apply e ξ ∩ U := ZFSet.mem_inter.mpr ⟨hzw, ZFSet.mem_sUnion.mpr ⟨t, htr, hzt⟩⟩
        exact ZFSet.notMem_empty _ (hd ▸ this)
  let B := ran F
  have hBM : B ∈ M := ran_mem hFM
  have hBsub : B ⊆ A := by
    intro s hs
    obtain ⟨α, hαs⟩ := mem_ran.mp hs
    have hα1 : α ∈ aleph1In M := hFdom ▸ mem_dom.mpr ⟨s, hαs⟩
    rw [← apply_eq_of_mem hFFn hαs]
    exact (hFgood α hα1).1
  have hFinj : IsInjection (aleph1In M) B F := by
    refine ⟨⟨fun p hp => ?_, fun α hα => ?_⟩, fun α₁ hα₁ α₂ hα₂ s _ h₁ h₂ => ?_⟩
    · obtain ⟨α, s, rfl⟩ := hFFn.1 p hp
      exact ZFSet.pair_mem_prod.mpr ⟨hFdom ▸ mem_dom.mpr ⟨s, hp⟩, mem_ran.mpr ⟨α, hp⟩⟩
    · obtain ⟨s, hs⟩ := mem_dom.mp (hFdom.symm ▸ hα)
      exact ⟨s, hs, fun s' hs' => hFFn.2 α s' s hs' hs⟩
    · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα₁)
        (isOrdinal_aleph1In.mem hα₂) with hlt | heq | hgt
      · exfalso
        have hdisj := (hFgood α₂ hα₂).2 α₁ hlt
        rw [apply_eq_of_mem hFFn h₁, apply_eq_of_mem hFFn h₂] at hdisj
        have : s ∩ s = s := by ext z; simp only [Std.le_refl, ZFSet.inter_eq_left_of_subset]
        exact hNeA s (hBsub (mem_ran.mpr ⟨α₁, h₁⟩)) (this ▸ hdisj)
      · exact heq
      · exfalso
        have hdisj := (hFgood α₁ hα₁).2 α₂ hgt
        rw [apply_eq_of_mem hFFn h₁, apply_eq_of_mem hFFn h₂] at hdisj
        have : s ∩ s = s := by ext z; simp only [Std.le_refl, ZFSet.inter_eq_left_of_subset]
        exact hNeA s (hBsub (mem_ran.mpr ⟨α₁, h₁⟩)) (this ▸ hdisj)
  have hBunc : ¬ IsCountableIn M B := fun hc =>
    not_isCountableIn_aleph1In (isCountableIn_of_hasInjectionIn aleph1In_mem hBM ⟨F, hFM, hFinj⟩ hc)
  refine ⟨B, hBM, hBsub, hBunc, fun s₁ hs₁ s₂ hs₂ hne => ?_⟩
  obtain ⟨α₁, hα₁⟩ := mem_ran.mp hs₁
  obtain ⟨α₂, hα₂⟩ := mem_ran.mp hs₂
  have h1 : α₁ ∈ aleph1In M := hFdom ▸ mem_dom.mpr ⟨s₁, hα₁⟩
  have h2 : α₂ ∈ aleph1In M := hFdom ▸ mem_dom.mpr ⟨s₂, hα₂⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem h1)
      (isOrdinal_aleph1In.mem h2) with hlt | rfl | hgt
  · have := (hFgood α₂ h2).2 α₁ hlt
    rw [apply_eq_of_mem hFFn hα₁, apply_eq_of_mem hFFn hα₂] at this
    have hcomm : s₁ ∩ s₂ = s₂ ∩ s₁ := by ext z; simp only [ZFSet.mem_inter, and_comm]
    rwa [hcomm]
  · exact (hne (hFFn.2 α₁ s₁ s₂ hα₁ hα₂)).elim
  · have := (hFgood α₁ h1).2 α₂ hgt
    rwa [apply_eq_of_mem hFFn hα₁, apply_eq_of_mem hFFn hα₂] at this

private theorem delta_system_of_size (k : ℕ) :
    ∀ {A : ZFSet.{u}}, A ∈ M → ¬ IsCountableIn M A →
      (∀ s ∈ A, HasBijectionIn M (zfNat.{u} k) s) →
      ∃ B ∈ M, B ⊆ A ∧ ¬ IsCountableIn M B ∧
        ∃ r ∈ M, ∀ x ∈ B, ∀ y ∈ B, x ≠ y → x ∩ y = r := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  induction k with
  | zero =>
    intro A hAM hUnc hsz
    exfalso
    have hsub : A ⊆ ({∅} : ZFSet.{u}) := by
      intro s hs
      rw [ZFSet.mem_singleton]
      obtain ⟨f, _, _, hfS⟩ := hsz s hs
      ext z; simp only [ZFSet.notMem_empty, iff_false]
      intro hzs; obtain ⟨i, hi, _⟩ := hfS.2 z hzs; exact ZFSet.notMem_empty _ hi
    exact hUnc (isCountableIn_of_subset hAM
      (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)) hsub
      (isCountableIn_singleton (TransitiveModel.empty_mem M)))
  | succ k ih =>
    intro A hAM hUnc hsz
    by_cases hhigh : ∃ x ∈ ZFSet.sUnion A, ¬ IsCountableIn M (ZFSet.sep (fun s => x ∈ s) A)
    · obtain ⟨x, hxU, hAxUnc⟩ := hhigh
      have hxM : x ∈ M := hTrans (TransitiveModel.sUnion_mem hAM) hxU
      let Ax := ZFSet.sep (fun s => x ∈ s) A
      have hAxM : Ax ∈ M := sep_mem_elem_mem hxM hAM
      -- Form `A' = { s \ {x} | s ∈ Ax } ∈ M`.
      have hDiffDef : Definable2 M (fun s t => t = s \ {x}) := by
        have h1 : Delta0Pred M (fun ρ =>
            (∀ z ∈ ρ 1, z ∈ ρ 0 ∧ z ≠ x) ∧ (∀ z ∈ ρ 0, z ≠ x → z ∈ ρ 1)) :=
          (Delta0Pred.ball hTrans 1 ((Delta0Pred.mem hNe 0 1).and
            ((Delta0Pred.eq hNe 1 0).spec hxM).not)).and
            (Delta0Pred.ball hTrans 0 (((Delta0Pred.eq hNe 1 0).spec hxM).not.imp
              (Delta0Pred.mem hNe 0 2)))
        refine h1.toDefinable.of_iff fun ρ _ => ?_
        constructor
        · rintro ⟨hf, hb⟩; ext z; rw [ZFSet.mem_sdiff, ZFSet.mem_singleton]
          exact ⟨hf z, fun ⟨h1, h2⟩ => hb z h1 h2⟩
        · intro heq; rw [heq]
          exact ⟨fun z hz => by simpa [ZFSet.mem_sdiff, ZFSet.mem_singleton] using hz,
            fun z h1 h2 => ZFSet.mem_sdiff.mpr ⟨h1, by simpa [ZFSet.mem_singleton] using h2⟩⟩
      obtain ⟨A', hA'M, hA'⟩ := TransitiveModel.replacement_of_definable hDiffDef hAxM
        fun s hs => ⟨s \ {x}, ⟨TransitiveModel.sdiff_mem (hTrans hAxM hs)
          (TransitiveModel.singleton_mem hxM), rfl⟩, fun _ ⟨_, h⟩ => h⟩
      -- `s ↦ s \ {x}` is an injection `Ax ↪ A'` in `M`!
      obtain ⟨g, hgM, hgFn, hgdom, hgapp⟩ := mkFuncIn_mem hAxM
        (fun s hs => TransitiveModel.sdiff_mem (hTrans hAxM hs) (TransitiveModel.singleton_mem hxM))
        hDiffDef
      have hgInj : IsInjection Ax A' g := by
        refine ⟨⟨fun p hp => ?_, fun s hs => ?_⟩, fun s₁ hs₁ s₂ hs₂ t _ h₁ h₂ => ?_⟩
        · obtain ⟨s, t, rfl⟩ := hgFn.1 p hp
          have hsAx : s ∈ Ax := hgdom ▸ mem_dom.mpr ⟨t, hp⟩
          have ht : t = s \ {x} := (apply_eq_of_mem hgFn hp).symm.trans (hgapp s hsAx)
          exact ZFSet.pair_mem_prod.mpr ⟨hsAx, (hA' t).mpr
            ⟨ht ▸ TransitiveModel.sdiff_mem (hTrans hAxM hsAx) (TransitiveModel.singleton_mem hxM),
              s, hsAx, ht⟩⟩
        · obtain ⟨t, ht⟩ := mem_dom.mp (hgdom.symm ▸ hs)
          exact ⟨t, ht, fun t' ht' => hgFn.2 s t' t ht' ht⟩
        · have ht₁ : t = s₁ \ {x} := (apply_eq_of_mem hgFn h₁).symm.trans (hgapp s₁ hs₁)
          have ht₂ : t = s₂ \ {x} := (apply_eq_of_mem hgFn h₂).symm.trans (hgapp s₂ hs₂)
          have hx₁ : x ∈ s₁ := (ZFSet.mem_sep.mp hs₁).2
          have hx₂ : x ∈ s₂ := (ZFSet.mem_sep.mp hs₂).2
          ext z
          by_cases hzx : z = x
          · subst hzx; exact ⟨fun _ => hx₂, fun _ => hx₁⟩
          · have hmem₁ : z ∈ s₁ \ {x} ↔ z ∈ s₁ := by
              simp only [ZFSet.mem_sdiff, ZFSet.mem_singleton, hzx, not_false_eq_true, and_true]
            have hmem₂ : z ∈ s₂ \ {x} ↔ z ∈ s₂ := by
              simp only [ZFSet.mem_sdiff, ZFSet.mem_singleton, hzx, not_false_eq_true, and_true]
            rw [← hmem₁, ← hmem₂, ← ht₁, ← ht₂]
      have hA'Unc : ¬ IsCountableIn M A' := fun hc =>
        hAxUnc (isCountableIn_of_hasInjectionIn hAxM hA'M ⟨g, hgM, hgInj⟩ hc)
      have hA'sz : ∀ t ∈ A', HasBijectionIn M (zfNat.{u} k) t := by
        intro t ht
        obtain ⟨_, s, hsAx, rfl⟩ := (hA' t).mp ht
        obtain ⟨hsA, hxs⟩ := ZFSet.mem_sep.mp hsAx
        exact hasBijectionIn_sdiff_singleton (hTrans hAM hsA) hxs (hsz s hsA)
      obtain ⟨B', hB'M, hB'sub, hB'Unc, r', hr'M, hB'root⟩ := ih hA'M hA'Unc hA'sz
      -- Lift `B'` back to `B = { insert x t | t ∈ B' } ∈ M` with root `r = insert x r'`.
      have hInsDef : Definable2 M (fun t s => s = insert x t) := by
        have h1 : Delta0Pred M (fun ρ =>
            (∀ z ∈ ρ 1, z = x ∨ z ∈ ρ 0) ∧ x ∈ ρ 1 ∧ ρ 0 ⊆ ρ 1) :=
          (Delta0Pred.ball hTrans 1 (((Delta0Pred.eq hNe 1 0).spec hxM).or
            (Delta0Pred.mem hNe 0 1))).and
            (((Delta0Pred.mem hNe 0 2).spec hxM).and (Delta0Pred.subset hTrans hNe 0 1))
        refine h1.toDefinable.of_iff fun ρ _ => ?_
        constructor
        · rintro ⟨hf, hx1, hsub⟩; ext z; rw [ZFSet.mem_insert_iff]
          exact ⟨hf z, fun h => h.elim (· ▸ hx1) (fun hz => hsub hz)⟩
        · intro heq; rw [heq]
          exact ⟨fun z hz => ZFSet.mem_insert_iff.mp hz, ZFSet.mem_insert _ _,
            fun z hz => ZFSet.mem_insert_iff.mpr (Or.inr hz)⟩
      obtain ⟨B, hBM, hB⟩ := TransitiveModel.replacement_of_definable hInsDef hB'M
        fun t ht => ⟨insert x t, ⟨TransitiveModel.insert_mem hxM (hTrans hB'M ht), rfl⟩,
          fun _ ⟨_, h⟩ => h⟩
      have hBsub : B ⊆ A := by
        intro s hs
        obtain ⟨_, t, htB', rfl⟩ := (hB s).mp hs
        obtain ⟨_, s₀, hs₀Ax, rfl⟩ := (hA' t).mp (hB'sub htB')
        obtain ⟨hs₀A, hxs₀⟩ := ZFSet.mem_sep.mp hs₀Ax
        have : insert x (s₀ \ {x}) = s₀ := by
          ext z; rw [ZFSet.mem_insert_iff, ZFSet.mem_sdiff, ZFSet.mem_singleton]
          exact ⟨fun h => h.elim (· ▸ hxs₀) And.left, fun hz => by
              by_cases h : z = x
              · exact Or.inl h
              · exact Or.inr ⟨hz, h⟩⟩
        rwa [this]
      have hBUnc : ¬ IsCountableIn M B := by
        intro hc
        obtain ⟨h, hhM, hhFn, hhdom, hhapp⟩ := mkFuncIn_mem hB'M
          (fun t ht => TransitiveModel.insert_mem hxM (hTrans hB'M ht)) hInsDef
        have hhInj : IsInjection B' B h := by
          refine ⟨⟨fun p hp => ?_, fun t ht => ?_⟩, fun t₁ ht₁ t₂ ht₂ s _ h₁ h₂ => ?_⟩
          · obtain ⟨t, s, rfl⟩ := hhFn.1 p hp
            have htB' : t ∈ B' := hhdom ▸ mem_dom.mpr ⟨s, hp⟩
            have hs : s = insert x t := (apply_eq_of_mem hhFn hp).symm.trans (hhapp t htB')
            exact ZFSet.pair_mem_prod.mpr ⟨htB', (hB s).mpr
              ⟨hs ▸ TransitiveModel.insert_mem hxM (hTrans hB'M htB'), t, htB', hs⟩⟩
          · obtain ⟨s, hs⟩ := mem_dom.mp (hhdom.symm ▸ ht)
            exact ⟨s, hs, fun s' hs' => hhFn.2 t s' s hs' hs⟩
          · have hs₁ : s = insert x t₁ := (apply_eq_of_mem hhFn h₁).symm.trans (hhapp t₁ ht₁)
            have hs₂ : s = insert x t₂ := (apply_eq_of_mem hhFn h₂).symm.trans (hhapp t₂ ht₂)
            obtain ⟨_, w₁, _, rfl⟩ := (hA' t₁).mp (hB'sub ht₁)
            obtain ⟨_, w₂, _, rfl⟩ := (hA' t₂).mp (hB'sub ht₂)
            have hxnt₁ : x ∉ w₁ \ {x} :=
              fun h => (ZFSet.mem_sdiff.mp h).2 (ZFSet.mem_singleton.mpr rfl)
            have hxnt₂ : x ∉ w₂ \ {x} :=
              fun h => (ZFSet.mem_sdiff.mp h).2 (ZFSet.mem_singleton.mpr rfl)
            ext z
            by_cases hzx : z = x
            · subst hzx; exact ⟨fun h => (hxnt₁ h).elim, fun h => (hxnt₂ h).elim⟩
            · have hm₁ : z ∈ insert x (w₁ \ {x}) ↔ z ∈ w₁ \ {x} := by
                simp only [ZFSet.mem_insert_iff, hzx, ZFSet.mem_sdiff, ZFSet.mem_singleton,
                    not_false_eq_true, and_true, false_or]
              have hm₂ : z ∈ insert x (w₂ \ {x}) ↔ z ∈ w₂ \ {x} := by
                simp only [ZFSet.mem_insert_iff, hzx, ZFSet.mem_sdiff, ZFSet.mem_singleton,
                    not_false_eq_true, and_true, false_or]
              rw [← hm₁, ← hm₂, ← hs₁, ← hs₂]
        exact hB'Unc (isCountableIn_of_hasInjectionIn hB'M hBM ⟨h, hhM, hhInj⟩ hc)
      refine ⟨B, hBM, hBsub, hBUnc, insert x r', TransitiveModel.insert_mem hxM hr'M,
        fun s₁ hs₁ s₂ hs₂ hne => ?_⟩
      obtain ⟨_, t₁, ht₁B', rfl⟩ := (hB s₁).mp hs₁
      obtain ⟨_, t₂, ht₂B', rfl⟩ := (hB s₂).mp hs₂
      have htne : t₁ ≠ t₂ := fun h => hne (h ▸ rfl)
      have hroot := hB'root t₁ ht₁B' t₂ ht₂B' htne
      ext z
      rw [ZFSet.mem_inter, ZFSet.mem_insert_iff, ZFSet.mem_insert_iff, ZFSet.mem_insert_iff,
        ← hroot, ZFSet.mem_inter]
      tauto
    · push Not at hhigh
      have hNeA : ∀ s ∈ A, s ≠ ∅ := by
        intro s hs h0
        obtain ⟨_, _, hfI, _⟩ := hsz s hs
        obtain ⟨y, hy, _⟩ := hfI.1.2 (zfNat.{u} k) (ZFSet.mem_insert _ _)
        exact ZFSet.notMem_empty _ (h0 ▸ (ZFSet.pair_mem_prod.mp (hfI.1.1 hy)).2)
      obtain ⟨B, hBM, hBsub, hBUnc, hdisj⟩ :=
        delta_system_disjoint_case hAM hUnc (fun s hs => ⟨k + 1, hsz s hs⟩) hNeA hhigh
      exact ⟨B, hBM, hBsub, hBUnc, ∅, TransitiveModel.empty_mem M, hdisj⟩

/-- **The `Δ`-System Lemma inside `TransitiveModel M`**: every uncountable family `A ∈ M`
of finite sets contains an uncountable `Δ`-system `B ⊆ A` (`B ∈ M`) with root `r ∈ M`. -/
theorem delta_system_lemma {A : ZFSet.{u}}
    (hAM : A ∈ M) (hUnc : ¬ IsCountableIn M A) (hFin : ∀ s ∈ A, IsFiniteIn M s) :
    ∃ B ∈ M, B ⊆ A ∧ ¬ IsCountableIn M B ∧
      ∃ r ∈ M, ∀ x ∈ B, ∀ y ∈ B, x ≠ y → x ∩ y = r := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  -- Partition `A` by size: `A_n = { s ∈ A | HasBijectionIn M n s }` for `n ∈ ω`.
  have hAnMem : ∀ n ∈ ZFSet.omega, ZFSet.sep (fun s => HasBijectionIn M n s) A ∈ M := by
    intro n hn
    have hnM := hTrans hW hn
    have hP : Definable1 M (fun s => ∃ f ∈ M, IsBijection n s f) :=
      DefinablePred.ex ((Delta0Pred.isBijection hTrans hNe 0 2 1).spec hnM).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP hAM
  -- Some `n ∈ ω` has `A_n` uncountable (otherwise `A = ⋃_{n ∈ ω} A_n` would be countable!).
  have hex : ∃ n ∈ ZFSet.omega,
      ¬ IsCountableIn M (ZFSet.sep (fun s => HasBijectionIn M n s) A) := by
    by_contra hno
    push Not at hno
    have hBij2 : Definable2 M (fun n s => HasBijectionIn M n s) :=
      DefinablePred.ex (Delta0Pred.isBijection hTrans hNe 1 2 0).toDefinable
    have hQDef : Definable2 M (fun n B => B = ZFSet.sep (fun s => HasBijectionIn M n s) A) := by
      have h1 : DefinablePred M (fun ρ =>
          (∀ s ∈ ρ 1, s ∈ A ∧ HasBijectionIn M (ρ 0) s) ∧
          (∀ s ∈ A, HasBijectionIn M (ρ 0) s → s ∈ ρ 1)) :=
        (DefinablePred.ball hTrans 1
          ((Delta0Pred.mem_const hAM 0).toDefinable.and
            (hBij2.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).and
          (DefinablePred.ball_const hTrans hAM
            ((hBij2.reindex (fun | 0 => 1 | 1 => 0 | n => n)).imp
              (Delta0Pred.mem hNe 0 2).toDefinable))
      refine h1.of_iff fun ρ _ => ?_
      constructor
      · rintro ⟨hf, hb⟩; ext s; rw [ZFSet.mem_sep]; exact ⟨hf s, fun ⟨h1, h2⟩ => hb s h1 h2⟩
      · intro heq; rw [heq]
        exact ⟨fun s hs => ZFSet.mem_sep.mp hs, fun s h1 h2 => ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩
    obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem hW hAnMem hQDef
    have hAeq : A = ZFSet.sUnion (ran F) := by
      ext s
      rw [ZFSet.mem_sUnion]
      constructor
      · intro hsA
        obtain ⟨k, hbij⟩ := hFin s hsA
        have hk : zfNat.{u} k ∈ ZFSet.omega := zfNat_mem_omega k
        refine ⟨apply F (zfNat.{u} k),
          mem_ran.mpr ⟨zfNat.{u} k, pair_apply_mem hFFn (hFdom ▸ hk)⟩, ?_⟩
        rw [hFapp _ hk]
        exact ZFSet.mem_sep.mpr ⟨hsA, hbij⟩
      · rintro ⟨B, hBran, hsB⟩
        obtain ⟨n, hnB⟩ := mem_ran.mp hBran
        have hn : n ∈ ZFSet.omega := hFdom ▸ mem_dom.mpr ⟨B, hnB⟩
        have hBeq : B = ZFSet.sep (fun s => HasBijectionIn M n s) A :=
          (apply_eq_of_mem hFFn hnB).symm.trans (hFapp n hn)
        exact (ZFSet.mem_sep.mp (hBeq ▸ hsB)).1
    have hcnt : IsCountableIn M (ZFSet.sUnion (ran F)) :=
      hasInjectionIn_sUnion_of_indexed_countable hW hasInjectionIn_omega_prod_omega hFM hFFn hFdom
        fun n hn => hFapp n hn ▸ hno n hn
    exact hUnc (hAeq ▸ hcnt)
  obtain ⟨n, hn, hAnUnc⟩ := hex
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨B, hBM, hBsub, hBUnc, r, hrM, hBroot⟩ :=
    delta_system_of_size k (hAnMem (zfNat.{u} k) hn) hAnUnc fun s hs => (ZFSet.mem_sep.mp hs).2
  exact ⟨B, hBM, fun s hs => (ZFSet.mem_sep.mp (hBsub hs)).1, hBUnc, r, hrM, hBroot⟩

end TopologyByExample.Forcing

end
end _Consolidated_002
