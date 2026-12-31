/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Extension.Decisions
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Preservation.ShortSequences
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Closed forcing

A forcing poset `P` in a model `M` is closed below `κ` if every descending sequence in `M` of length
less than `κ` has a lower bound. It is countably closed (`σ`-closed) if this holds for the sequences
of length `ω`; then it is closed below `ω₁`.

* `Distributive.mem`: a poset in which the conditions deciding `δ` monotone predicates at once are
  dense adds no functions from `δ` to a set of the ground model.
* `ClosedBelow.distributive`: a poset closed below `κ` is `δ`-distributive for `δ < κ`.
* `ClosedBelow.sequences`: the forcing adds no sequence of length less than `κ` of members of a set
  of the ground model. So it adds no small subsets, and the cardinals up to `κ` do not change.
* `countablyClosed_no_new_funs_omega`, `countablyClosed_powersetIn_omega_eq`,
  `countablyClosed_aleph1In_eq`, `countablyClosed_preserves_chIn`: a countably closed poset adds no
  sequences of length `ω` of members of a set of the ground model and no subsets of `ω`, and
  preserves `ω₁` and the continuum hypothesis.

This file was written by Codex (OpenAI's AI model), Gemini (Google's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
The consolidation of countable closure was written by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFSet TransitiveModel

/-- Every descending sequence in the model with length below κ has a lower bound. -/
def ClosedBelow {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M)
    (κ : ZFSet.{u}) : Prop :=
  ∀ δ ∈ κ, ∀ f ∈ M, IsFunc δ P.P f →
    (∀ i ∈ δ, ∀ j ∈ i, P.Le (apply f i) (apply f j)) →
    ∃ p ∈ P.P, ∀ i ∈ δ, P.Le p (apply f i)

/-- A forcing poset `poset` in `M` is **`σ`-closed** (countably closed) if every descending
`ω`-sequence in `M` has a lower bound in `poset.P`. -/
def IsCountablyClosedIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∀ s ∈ M, ZFSet.IsFunc ZFSet.omega poset.P s →
    (∀ n : ℕ, poset.Le (apply s (zfNat.{u} (n + 1))) (apply s (zfNat.{u} n))) →
    ∃ q ∈ poset.P, ∀ n : ℕ, poset.Le q (apply s (zfNat.{u} n))

/-- Another name for countable closure. -/
abbrev IsSigmaClosed (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  IsCountablyClosedIn M poset

/-- The two names for countable closure agree by definition. -/
theorem isCountablyClosedIn_iff_isSigmaClosed {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) : IsCountablyClosedIn M poset ↔ IsSigmaClosed M poset := Iff.rfl

/-- Countable closure can also be tested using internal functions with domain `ω`. -/
theorem isCountablyClosedIn_iff_funsIn {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) : IsCountablyClosedIn M poset ↔
      ∀ f ∈ funsIn M omega poset.P,
        (∀ n ∈ omega, poset.Le (apply f (insert n n)) (apply f n)) →
        ∃ q ∈ poset.P, ∀ n ∈ omega, poset.Le q (apply f n) := by
  simp only [IsCountablyClosedIn, forall_mem_omega, mem_funsIn omega_mem poset.P_mem, and_imp]
  rfl

/-- The predicate `R i` holds at the condition `p` or at no stronger condition. -/
def ForcingPoset.DecidesAt {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M)
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (i p : ZFSet.{u}) : Prop :=
  R i p ∨ ∀ r ∈ P.P, P.Le r p → ¬ R i r

theorem ForcingPoset.definable_decidesAt {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 M R) :
    Definable2 M (P.DecidesAt R) :=
  (hr.or (DefinablePred.ball_const trans P.P_mem
    ((Delta0Pred.pair_mem_const trans nonempty P.le_mem 0 2).toDefinable.imp
      (hr.reindex (fun | 0 => 1 | _ => 0)).not))).of_iff fun _ _ => Iff.rfl

/-- The poset is `δ`-distributive: let `R i`, for `i ∈ δ`, be predicates which are inherited by
stronger conditions. Then the conditions which settle all of them are dense. -/
def Distributive {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M) (δ : ZFSet.{u}) :
    Prop :=
  ∀ R, Definable2 M R → (∀ i ∈ δ, ∀ p ∈ P.P, ∀ r ∈ P.P, P.Le r p → R i p → R i r) →
    ∀ q ∈ P.P, ∃ p ∈ P.P, P.Le p q ∧ ∀ i ∈ δ, P.DecidesAt R i p

namespace ClosedBelow

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
variable {κ δ q : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A poset which is closed below an ordinal greater than `ω` is countably closed. -/
theorem sigma (hc : ClosedBelow P κ) (hw : omega ∈ κ) : IsCountablyClosedIn M P := by
  intro f hf hu hd
  have hle (i j : ℕ) (h : j ≤ i) : P.Le (apply f (zfNat i)) (apply f (zfNat j)) := by
    induction h with
    | refl => exact .refl (apply_mem_codomain hu (zfNat_mem_omega _))
    | step h ih => exact (hd _).trans ih
  have hs : ∀ i ∈ omega, ∀ j ∈ i, P.Le (apply f i) (apply f j) := by
    intro i hi j hj
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hj hi)
    exact hle a b (zfNat_mem_iff.mp hj).le
  obtain ⟨p, hp, he⟩ := hc _ hw _ hf hu hs
  exact ⟨p, hp, fun n => he _ (zfNat_mem_omega n)⟩

/-- A sequence below a fixed condition has a lower bound below it even if the sequence is
empty. -/
theorem bound (hc : ClosedBelow P κ) (hd : δ ∈ κ) (hq : q ∈ P.P)
    {f : ZFSet.{u}} (hf : f ∈ M) (hu : IsFunc δ P.P f)
    (h : (∀ i ∈ δ, P.Le (apply f i) q) ∧ ∀ i ∈ δ, ∀ j ∈ i, P.Le (apply f i) (apply f j)) :
    ∃ p ∈ P.P, P.Le p q ∧ ∀ i ∈ δ, P.Le p (apply f i) := by
  rcases eq_empty_or_nonempty δ with rfl | ⟨i, hi⟩
  · exact ⟨q, hq, .refl hq, fun _ hi => (notMem_empty _ hi).elim⟩
  obtain ⟨p, hp, he⟩ := hc _ hd _ hf hu h.2
  exact ⟨p, hp, (he _ hi).trans (h.1 _ hi), he⟩

/-- A poset closed below `κ` is `δ`-distributive for `δ < κ`. -/
theorem distributive (hc : ClosedBelow P κ) (hk : κ ∈ M) (ho : κ.IsOrdinal) (hd : δ ∈ κ) :
    Distributive P δ := by
  intro R hr hm q hq
  let Step (i f p : ZFSet.{u}) := P.Le p q ∧
    (∀ j ∈ i, ∀ r ∈ P.P, pair j r ∈ f → P.Le p r) ∧ P.DecidesAt R i p
  have hs : Definable3 M Step := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => pair (ρ 2) (ρ 3) ∈ ρ 5 ∧
        ∀ j ∈ ρ 0, ∀ r ∈ ρ 4, pair j r ∈ ρ 1 → pair (ρ 2) r ∈ ρ 5) :=
      (PureDelta0.pair_mem 2 3 5).and (PureDelta0.ball 0 (PureDelta0.ball 5
        ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.pair_mem 4 0 7))))
    exact ((h.toDefinable3 (M := M) [q, P.P, P.le]
      (by simp [P.P_mem, P.le_mem, trans P.P_mem hq])).and
        ((P.definable_decidesAt hr).reindex (fun | 0 => 0 | _ => 2))).of_iff fun _ _ => and_assoc
  have hprev {α f : ZFSet.{u}} (ha : α.IsOrdinal) (hu : IsFunc α P.P f)
      (he : ∀ i ∈ α, Step i (restrict f i) (apply f i)) :
      (∀ i ∈ α, P.Le (apply f i) q) ∧ ∀ i ∈ α, ∀ j ∈ i, P.Le (apply f i) (apply f j) := by
    refine ⟨fun i hi => (he i hi).1, fun i hi j hj => ?_⟩
    have hj' := ha.isTransitive.mem_trans hj hi
    have hz := pair_apply_mem (isFunction_of_isFunc hu) ((dom_eq_of_isFunc hu).symm ▸ hj')
    exact (he _ hi).2.1 _ hj _ (apply_mem_codomain hu hj') (pair_mem_restrict.mpr ⟨hz, hj⟩)
  have hδ := ho.mem hd
  have hdM := trans hk hd
  obtain ⟨f, hf, he⟩ := exists_ord_seq_of_step hdM hδ P.P_mem hq hs fun i hi f hf hu he => by
    obtain ⟨p, hp, hpq, hpf⟩ := hc.bound (ho.isTransitive.mem_trans hi hd) hq hf hu
      (hprev (hδ.mem hi) hu he)
    have hsub {r} (hrp : P.Le r p) : ∀ j ∈ i, ∀ s ∈ P.P, pair j s ∈ f → P.Le r s := by
      intro j hj s _ hj'
      rw [← apply_eq_of_mem (isFunction_of_isFunc hu) hj']
      exact hrp.trans (hpf j hj)
    by_cases h : ∃ r ∈ P.P, P.Le r p ∧ R i r
    · obtain ⟨r, hr, hrp, he⟩ := h
      exact ⟨r, hr, hrp.trans hpq, hsub hrp, Or.inl he⟩
    · exact ⟨p, hp, hpq, hsub (.refl hp), Or.inr
        (fun r hr hrp he => h ⟨r, hr, hrp, he⟩)⟩
  obtain ⟨hf, hu⟩ := (mem_funsIn hdM P.P_mem).mp hf
  obtain ⟨p, hp, hpq, hpf⟩ := hc.bound hd hq hf hu (hprev hδ hu he)
  refine ⟨p, hp, hpq, fun i hi => ?_⟩
  exact (he _ hi).2.2.imp (hm i hi _ (apply_mem_codomain hu hi) p hp (hpf i hi))
    fun h r hr hrp => h r hr (hrp.trans (hpf i hi))

end ClosedBelow

section Countable

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M} {p C : ZFSet.{u}}

/-- A countable chain below `p` has a common lower bound below `p`. -/
theorem IsCountablyClosedIn.chain_bound (hc : IsCountablyClosedIn M P) (hp : p ∈ P.P)
    (hC : C ∈ M) (hn : IsCountableIn M C) (hs : ∀ q ∈ C, P.Le q p)
    (ht : ∀ q ∈ C, ∀ r ∈ C, P.Le q r ∨ P.Le r q) :
    ∃ t ∈ P.P, P.Le t p ∧ ∀ q ∈ C, P.Le t q := by
  rcases eq_empty_or_nonempty C with rfl | ⟨q₀, hq₀⟩
  · exact ⟨p, hp, .refl hp, fun q hq ↦ (notMem_empty q hq).elim⟩
  obtain ⟨g, hg, hgf, hgs⟩ := hasSurjectionIn_of_hasInjectionIn hC omega_mem hq₀ hn
  let F (k q t : ZFSet.{u}) := P.Le t q ∧ ∃ r ∈ C, pair k r ∈ g ∧ P.Le t r
  have hd : Definable3 M F :=
    ((P.delta0_le 2 1).and (Delta0Pred.bex_const trans hC
      ((Delta0Pred.pair_mem_const trans nonempty hg 1 0).and (P.delta0_le 3 0)))).toDefinable
  have hex : ∀ k ∈ omega, ∀ q ∈ C, ∃ t ∈ C, F k q t := by
    intro k hk q hq
    obtain ⟨r, hkr, -⟩ := hgf.2 k hk
    have hr := (pair_mem_prod.mp (hgf.1 hkr)).2
    rcases ht q hq r hr with h | h
    · exact ⟨q, hq, .refl h.mem_left, r, hr, hkr, h⟩
    · exact ⟨r, hr, h, r, hr, hkr, .refl h.mem_left⟩
  obtain ⟨f, hf, -, hstep⟩ := exists_omega_chain_of_step hC hq₀ hd hex
  obtain ⟨hf, hu⟩ := (mem_funsIn omega_mem hC).mp hf
  have hu' : IsFunc omega P.P f := by
    refine ⟨fun z hz ↦ ?_, hu.2⟩
    obtain ⟨k, hk, q, hq, rfl⟩ := mem_prod.mp (hu.1 hz)
    exact pair_mem_prod.mpr ⟨hk, (hs q hq).mem_left⟩
  obtain ⟨t, ht, hl⟩ := hc f hf hu' fun n ↦ (hstep n).1
  have hb : ∀ q ∈ C, P.Le t q := by
    intro q hq
    obtain ⟨k, hk, hqk⟩ := hgs q hq
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨r, -, hrk, hr⟩ := (hstep n).2
    obtain rfl := (hgf.2 _ hk).unique hrk hqk
    exact (hl (n + 1)).trans hr
  exact ⟨t, ht, (hb q₀ hq₀).trans (hs q₀ hq₀), hb⟩

/-- Countable closure gives closure below the internal first uncountable ordinal. -/
theorem IsCountablyClosedIn.closedBelow (hc : IsCountablyClosedIn M P) :
    ClosedBelow P (aleph1In M) := by
  intro α hα f hf hu hd
  have ha := trans aleph1In_mem hα
  have hn := isCountableIn_of_hasInjectionIn (ran_mem hf) ha
    (hasInjectionIn_ran_of_func ha hf hu) (isCountableIn_of_mem_aleph1In hα)
  have he {q : ZFSet.{u}} (hq : q ∈ ran f) : ∃ i ∈ α, apply f i = q := by
    obtain ⟨i, hi⟩ := mem_ran.mp hq
    exact ⟨i, (pair_mem_prod.mp (hu.1 hi)).1, apply_eq_of_mem (isFunction_of_isFunc hu) hi⟩
  have hs : ∀ q ∈ ran f, P.Le q P.one := by
    intro q hq
    obtain ⟨i, hi, rfl⟩ := he hq
    exact P.le_one _ (apply_mem_codomain hu hi)
  have ht : ∀ q ∈ ran f, ∀ r ∈ ran f, P.Le q r ∨ P.Le r q := by
    intro q hq r hr
    obtain ⟨i, hi, rfl⟩ := he hq
    obtain ⟨j, hj, rfl⟩ := he hr
    have ho := isOrdinal_aleph1In.mem hα
    rcases (ho.mem hi).mem_trichotomous (ho.mem hj) with h | rfl | h
    · exact .inr (hd j hj i h)
    · exact .inl (.refl (apply_mem_codomain hu hi))
    · exact .inl (hd i hi j h)
  obtain ⟨q, hq, -, hl⟩ := hc.chain_bound P.one_mem_P (ran_mem hf) hn hs ht
  exact ⟨q, hq, fun i hi ↦ hl _ (mem_ran.mpr ⟨i, pair_apply_mem
    (isFunction_of_isFunc hu) ((dom_eq_of_isFunc hu).symm ▸ hi)⟩)⟩

/-- Let the conditions be the partial functions contained in `D` whose domain has size at most the
infinite cardinal `μ`, ordered by reverse inclusion. Then the poset is closed below `μ⁺`. -/
theorem ClosedBelow.of_partial_functions {D μ : ZFSet.{u}} (hμ : μ ∈ M) (hμc : IsCardinalIn M μ)
    (hωμ : omega ⊆ μ)
    (hP : ∀ {p}, p ∈ P.P ↔ p ∈ M ∧ p ⊆ D ∧ IsFunction p ∧ HasInjectionIn M (dom p) μ)
    (hle : ∀ {p q}, P.Le p q ↔ p ∈ P.P ∧ q ∈ P.P ∧ q ⊆ p) : ClosedBelow P (cardSuccIn M μ) := by
  intro δ hδ f hf hu hd
  have hδM := trans (cardSuccIn_mem hμ) hδ
  have hδo := (isOrdinal_cardSuccIn hμ).mem hδ
  have hfn := isFunction_of_isFunc hu
  have hr : ∀ p ∈ ran f, ∃ i ∈ δ, p = apply f i := fun p hp ↦
    (mem_ran_iff hfn).mp hp |>.imp fun i hi ↦ ⟨dom_eq_of_isFunc hu ▸ hi.1, hi.2⟩
  have hrP : ∀ p ∈ ran f, p ∈ P.P := fun p hp ↦ by
    obtain ⟨i, hi, rfl⟩ := hr p hp
    exact apply_mem_codomain hu hi
  have hq : sUnion (ran f) ∈ P.P := hP.mpr ⟨sUnion_mem (ran_mem hf), fun z hz ↦ by
      obtain ⟨p, hp, hz⟩ := mem_sUnion.mp hz
      exact (hP.mp (hrP p hp)).2.1 hz,
    isFunction_sUnion (fun p hp ↦ (hP.mp (hrP p hp)).2.2.1) fun p hp q hq ↦ by
      obtain ⟨i, hi, rfl⟩ := hr p hp
      obtain ⟨j, hj, rfl⟩ := hr q hq
      rcases (hδo.mem hi).mem_trichotomous (hδo.mem hj) with h | rfl | h
      exacts [.inl (hle.mp (hd j hj i h)).2.2, .inl subset_rfl, .inr (hle.mp (hd i hi j h)).2.2],
    hasInjectionIn_dom_sUnion hμ hμc hωμ (ran_mem hf) (hasInjectionIn_trans (ran_mem hf) hδM hμ
      (hasInjectionIn_ran_of_func hδM hf hu) (hasInjectionIn_of_mem_cardSuccIn hμ hδ))
      fun p hp ↦ (hP.mp (hrP p hp)).2.2.2⟩
  exact ⟨_, hq, fun i hi ↦ hle.mpr ⟨hq, apply_mem_codomain hu hi, fun z hz ↦ mem_sUnion.mpr
    ⟨_, (mem_ran_iff hfn).mpr ⟨i, (dom_eq_of_isFunc hu).symm ▸ hi, rfl⟩, hz⟩⟩⟩

end Countable

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {κ δ : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- In the extension by a `δ`-distributive poset, let `δ` monotone predicates each hold at a
condition of the generic filter. Then one condition of the filter satisfies them all. -/
theorem Distributive.settled_in_generic (hc : Distributive P δ) (hd : δ ∈ M.carrier)
    (hg : IsGeneric P G) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 M.carrier R)
    (hm : ∀ i ∈ δ, ∀ p ∈ P.P, ∀ r ∈ P.P, P.Le r p → R i p → R i r)
    (ht : ∀ i ∈ δ, ∃ p ∈ G, R i p) : ∃ p ∈ G, ∀ i ∈ δ, R i p := by
  have hq : Definable1 M.carrier (fun p => ∀ i ∈ δ, P.DecidesAt R i p) :=
    (DefinablePred.ball_const trans hd (P.definable_decidesAt hr)).of_iff fun _ _ => Iff.rfl
  obtain ⟨p, hp, hs, _⟩ := hg.meets_definable_denseBelow hg.one_mem hq fun _ hq _ => hc R hr hm _ hq
  refine ⟨p, hp, fun i hi => (hs i hi).resolve_right fun hn => ?_⟩
  obtain ⟨q, hq, he⟩ := ht i hi
  obtain ⟨r, hrg, hrp, hrq⟩ := hg.directed hp hq
  exact hn r (hg.subset hrg) hrp (hm i hi q (hg.subset hq) r (hg.subset hrg) hrq he)

/-- A `δ`-distributive poset adds no functions from `δ` to a set of the ground model. -/
theorem Distributive.mem (hc : Distributive P δ) (hd : δ ∈ M.carrier) (hg : IsGeneric P G)
    {Z f : ZFSet.{u}} (hz : Z ∈ M.carrier) (hf : f ∈ (M.extend P hg).carrier) (hu : IsFunc δ Z f) :
    f ∈ M.carrier := by
  let W := prod δ Z
  have hw : W ∈ M.carrier := prod_mem hd hz
  obtain ⟨E, he, hm, ht⟩ := exists_decisions M P hg hf hw
  have hval (i) (hi : i ∈ δ) : ∃ p ∈ G, ∃ x ∈ Z, pair p (pair i x) ∈ E := by
    obtain ⟨x, hx, _⟩ := hu.2 i hi
    obtain ⟨p, hp, hpx⟩ := (ht _ (hu.1 hx)).mp hx
    exact ⟨p, hp, x, (pair_mem_prod.mp (hu.1 hx)).2, hpx⟩
  obtain ⟨p, hp, hs⟩ := hc.settled_in_generic hd hg
    (R := fun i p => ∃ x ∈ Z, pair p (pair i x) ∈ E) (by zfdef)
    (fun _ _ p _ q _ h ⟨x, hx, hv⟩ => ⟨x, hx, hm p q _ h hv⟩) hval
  have hpM := trans P.P_mem (hg.subset hp)
  have hgraph : f = ZFSet.sep (fun z => pair p z ∈ E) W := by
    ext z
    rw [mem_sep]
    refine ⟨fun hv => ⟨hu.1 hv, ?_⟩, fun ⟨hw, hv⟩ => (ht _ hw).mpr ⟨p, hp, hv⟩⟩
    obtain ⟨i, hi, x, _, rfl⟩ := mem_prod.mp (hu.1 hv)
    obtain ⟨y, hy, hpy⟩ := hs i hi
    obtain rfl := (hu.2 _ hi).unique hv ((ht _ (pair_mem_prod.mpr ⟨hi, hy⟩)).mpr ⟨p, hp, hpy⟩)
    exact hpy
  exact hgraph ▸ sep_mem_of_definable (by zfdef) hw

/-- A poset closed below `κ` adds no sequences of length less than `κ` of members of a set of the
ground model. -/
theorem ClosedBelow.sequences (hc : ClosedBelow P κ) (hk : κ ∈ M.carrier) (ho : κ.IsOrdinal)
    (hg : IsGeneric P G) : ShortSequences M.carrier (M.extend P hg).carrier κ :=
  ⟨hk, subset_genericExtension _ hg.one_mem, fun hd hz hf hu =>
    (hc.distributive hk ho hd).mem (trans hk hd) hg hz hf hu⟩

/-- A countably closed poset adds no countable sequences of members of a set of the ground model. -/
theorem IsCountablyClosedIn.sequences (h : IsCountablyClosedIn M.carrier P) (hG : IsGeneric P G) :
    ShortSequences M.carrier (M.extend P hG).carrier (aleph1In M.carrier) :=
  h.closedBelow.sequences aleph1In_mem isOrdinal_aleph1In hG

/-- In the extension, every countable sequence of members of the generic filter has a common
lower bound in the filter.
The sequence already belongs to the ground model, so distributivity lets one condition
refine all its entries. -/
theorem IsCountablyClosedIn.exists_lower_generic (hP : IsCountablyClosedIn M.carrier P)
    (hG : IsGeneric P G) {α f : ZFSet.{u}} (hα : α ∈ aleph1In M.carrier)
    (hf : f ∈ (M.extend P hG).carrier) (hff : IsFunc α P.P f)
    (hfG : ∀ i ∈ α, apply f i ∈ G) : ∃ q ∈ G, ∀ i ∈ α, P.Le q (apply f i) := by
  have hd := hP.closedBelow.distributive aleph1In_mem isOrdinal_aleph1In hα
  replace hf := (hP.sequences hG).mem hα P.P_mem hf hff
  have hl := P.le_mem
  exact hd.settled_in_generic (trans aleph1In_mem hα) hG
    (R := fun i p ↦ P.Le p (apply f i)) (by unfold ForcingPoset.Le; zfdef)
    (fun _ _ _ _ _ _ h h' ↦ h.trans h')
    (fun i hi ↦ ⟨_, hfG i hi, .refl (hG.subset (hfG i hi))⟩)

/-- A countably closed poset adds no subsets of a countable set. -/
theorem IsCountablyClosedIn.mem_of_subset_countable (hP : IsCountablyClosedIn M.carrier P)
    (hG : IsGeneric P G) {A S : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hAc : IsCountableIn M.carrier A) (hS : S ∈ (M.extend P hG).carrier) (hSA : S ⊆ A) :
    S ∈ M.carrier := by
  have hs := hP.sequences hG
  have hm := (mem_powersetIn (hs.subset hA)).mpr ⟨hS, hSA⟩
  rw [hs.powersetIn_eq omega_mem_aleph1In hA hAc] at hm
  exact ((mem_powersetIn hA).mp hm).1

/-- **`σ`-Closed Forcing Adds No New `ω`-Sequences:** if `poset` is `σ`-closed in `M : CTM`,
`G` is `M`-generic, `x ∈ M`, and `f ∈ M[G]` is a function `ω → x`, then `f ∈ M`. -/
theorem sigmaClosed_no_new_omega_seq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hclosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {x f : ZFSet.{u}} (hxM : x ∈ M.carrier)
    (hfMG : f ∈ genericExtension M.carrier poset.P G) (hfFunc : ZFSet.IsFunc ZFSet.omega x f) :
    f ∈ M.carrier :=
  (hclosed.sequences hG).mem omega_mem_aleph1In hxM hfMG hfFunc

/-- Countably closed forcing adds no new functions `f : ω → a` for any ground-model set `a ∈ M`.
-/
theorem countablyClosed_no_new_funs_omega (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {a : ZFSet.{u}} (haM : a ∈ M.carrier) :
    ∀ f ∈ TransitiveModel.funsIn (M.extend poset hG).carrier ZFSet.omega a, f ∈ M.carrier := by
  intro f hf
  have hMN := subset_genericExtension poset hG.one_mem
  obtain ⟨hf, hfn⟩ := (mem_funsIn (M := (M.extend poset hG).carrier) omega_mem (hMN haM)).mp hf
  exact sigmaClosed_no_new_omega_seq M poset hClosed hG haM hf hfn

/-- Countably closed forcing adds no new subsets of `ω`: `𝒫^{M[G]}(ω) = 𝒫^M(ω)`. -/
theorem countablyClosed_powersetIn_omega_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    TransitiveModel.powersetIn (M.extend poset hG).carrier ZFSet.omega =
      TransitiveModel.powersetIn M.carrier ZFSet.omega :=
  (hClosed.sequences hG).powersetIn_eq omega_mem_aleph1In omega_mem (hasInjectionIn_refl omega_mem)

/-- Countably closed forcing preserves `ω₁`: `ω₁^{M[G]} = ω₁^M`. -/
theorem countablyClosed_aleph1In_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    aleph1In (M.extend poset hG).carrier = aleph1In M.carrier :=
  (hClosed.sequences hG).aleph1 omega_mem_aleph1In

alias sigmaClosed_powersetIn_omega_eq := countablyClosed_powersetIn_omega_eq
alias sigmaClosed_aleph1In_eq := countablyClosed_aleph1In_eq

/-- Countably closed forcing preserves `CH`. -/
theorem countablyClosed_preserves_chIn (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (hCH : CHIn M.carrier) :
    CHIn (M.extend poset hG).carrier := by
  obtain ⟨f, hfM, hfInj⟩ := hCH
  refine ⟨f, subset_genericExtension poset hG.one_mem hfM, ?_⟩
  rw [countablyClosed_powersetIn_omega_eq M poset hClosed hG,
    countablyClosed_aleph1In_eq M poset hClosed hG]
  exact hfInj

end TopologyByExample.Forcing
