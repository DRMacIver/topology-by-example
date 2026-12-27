/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.PowerCollapse.Collapse
public import TopologyByExample.Forcing.Principles.TrivialAutomorphisms
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.Universe.Realised

/-!
# The collapse of `2^ℵ₁` preserves the triviality of automorphisms

Let `𝔠 = ℵ₂`, and suppose that each automorphism of the subsets of `ω` modulo finite sets is
induced by a relation with finite rows. This remains true after forcing with the partial functions
of size at most `ℵ₁` from `ω₂` to a set `A`. The forcing adds no reals. If a condition `p` forces
that `Φ` lifts an automorphism which no relation induces, then there is in the ground model an
increasing sequence of `ω₂` conditions above `p` which decides the value of `Φ` at each real, and
which decides for each relation a real at which it fails. Each proper initial segment of the
sequence has an upper bound, so the decided values form a lifted automorphism of the ground model.
No relation induces it, a contradiction.

* `exists_chain`: a chain of conditions which has any `ℵ₂` given dense properties.
* `automorphismsInducedIn_collapse`: the preservation theorem.
* `exists_collapse_automorphismsInduced`: from a model of `𝔠 = ℵ₂ < 2^ℵ₁` with a given profile to
  a model of `2^ℵ₁ = 𝔠` with the same other values.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel

section Ground

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A q δ c : ZFSet.{u}}

/-- Increasing sequences of conditions of length less than `ω₂` have upper bounds. -/
private theorem exists_bound_of_mem (hA : A ∈ M) (hδ : δ ∈ aleph2In M) (hc : c ∈ M)
    (hcf : ZFSet.IsFunc δ (collapseConds M A) c) (hq : q ∈ collapseConds M A)
    (hqc : ∀ η ∈ δ, q ⊆ apply c η) (hm : ∀ η ∈ δ, ∀ ζ ∈ η, apply c ζ ⊆ apply c η) :
    ∃ p ∈ collapseConds M A, q ⊆ p ∧ ∀ η ∈ δ, apply c η ⊆ p := by
  have ho : ZFSet.IsOrdinal δ := isOrdinal_aleph2In.mem hδ
  have hδM : δ ∈ M := trans aleph2In_mem hδ
  by_cases h0 : ∃ η, η ∈ δ
  swap
  · exact ⟨q, hq, fun _ h ↦ h, fun η hη ↦ (h0 ⟨η, hη⟩).elim⟩
  obtain ⟨η₀, hη₀⟩ := h0
  have hsub {η : ZFSet.{u}} (hη : η ∈ δ) : apply c η ⊆ ZFSet.sUnion (ran c) := fun x hx ↦
    ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨η, pair_apply_mem_of_isFunc hcf hη⟩, hx⟩
  have hinv {x : ZFSet.{u}} (hx : x ∈ ZFSet.sUnion (ran c)) : ∃ η ∈ δ, x ∈ apply c η := by
    obtain ⟨u, hu, hx⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨η, hη⟩ := mem_ran.mp hu
    exact ⟨η, (ZFSet.pair_mem_prod.mp (hcf.1 hη)).1,
      (apply_eq_of_mem (isFunction_of_isFunc hcf) hη).symm ▸ hx⟩
  have hC {η : ZFSet.{u}} (hη : η ∈ δ) := (mem_collapseConds hA).mp (apply_mem_codomain hcf hη)
  refine ⟨ZFSet.sUnion (ran c), (mem_collapseConds hA).mpr ⟨sUnion_mem (ran_mem hc), fun x hx ↦ ?_,
    ⟨fun x hx ↦ ?_, fun a b₁ b₂ hb₁ hb₂ ↦ ?_⟩, ?_⟩, fun x hx ↦ hsub hη₀ (hqc _ hη₀ hx),
    fun η hη ↦ hsub hη⟩
  · obtain ⟨η, hη, hx⟩ := hinv hx
    exact (hC hη).2.1 hx
  · obtain ⟨η, hη, hx⟩ := hinv hx
    exact (hC hη).2.2.1.1 x hx
  · obtain ⟨η, hη, h1⟩ := hinv hb₁
    obtain ⟨ζ, hζ, h2⟩ := hinv hb₂
    rcases (ho.mem hη).mem_trichotomous (ho.mem hζ) with h | rfl | h
    · exact (hC hζ).2.2.1.2 a b₁ b₂ (hm ζ hζ η h h1) h2
    · exact (hC hη).2.2.1.2 a b₁ b₂ h1 h2
    · exact (hC hη).2.2.1.2 a b₁ b₂ h1 (hm η hη ζ h h2)
  · exact hasInjectionIn_sUnion_of_indexed_card aleph1In_mem isCardinalIn_aleph1In
      omega_subset_aleph1In hδM (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hδ) hc
      (isFunction_of_isFunc hcf) (dom_eq_of_isFunc hcf) fun η hη ↦ (hC hη).2.2.2

/-- For `ℵ₂` given dense properties, inherited by stronger conditions, there is a chain of
conditions, with a member that has any given one of them. -/
private theorem exists_chain (hA : A ∈ M) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 M R)
    (hd : ∀ ξ ∈ aleph2In M, ∀ p ∈ collapseConds M A, q ⊆ p → ∃ r ∈ collapseConds M A, p ⊆ r ∧ R ξ r)
    (hq : q ∈ collapseConds M A) :
    ∃ D ∈ M, D ⊆ collapseConds M A ∧ (∀ p ∈ D, q ⊆ p) ∧ (∀ p ∈ D, ∀ r ∈ D, p ⊆ r ∨ r ⊆ p) ∧
      ∀ ξ ∈ aleph2In M, ∃ p ∈ D, R ξ p := by
  have hP := collapseConds_mem hA
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have ho := isOrdinal_aleph2In (M := M)
  let Step (ξ c p : ZFSet.{u}) := q ⊆ p ∧
    (∀ η ∈ ξ, ∀ r ∈ collapseConds M A, ZFSet.pair η r ∈ c → r ⊆ p) ∧ R ξ p
  have hStep : Definable3 M Step := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 3 ⊆ ρ 2 ∧
        ∀ η ∈ ρ 0, ∀ r ∈ ρ 4, ZFSet.pair η r ∈ ρ 1 → r ⊆ ρ 2) :=
      (PureDelta0.subset 3 2).and (PureDelta0.ball 0 (PureDelta0.ball 5
        ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.subset 0 4))))
    exact ((h.toDefinable3 (M := M) [q, collapseConds M A] (by simp [hP, trans hP hq])).and
      (hR.reindex (fun | 0 => 0 | _ => 2))).of_iff fun _ _ ↦ and_assoc
  have hprev {δ c : ZFSet.{u}} (hcf : ZFSet.IsFunc δ (collapseConds M A) c)
      (hs : ∀ η ∈ δ, Step η (restrict c η) (apply c η)) (hδ : ZFSet.IsOrdinal δ) :
      (∀ η ∈ δ, q ⊆ apply c η) ∧ ∀ η ∈ δ, ∀ ζ ∈ η, apply c ζ ⊆ apply c η := by
    refine ⟨fun η hη ↦ (hs η hη).1, fun η hη ζ hζ ↦ ?_⟩
    have hζδ := hδ.isTransitive _ hη hζ
    exact (hs η hη).2.1 ζ hζ _ (apply_mem_codomain hcf hζδ)
      (pair_mem_restrict.mpr ⟨pair_apply_mem_of_isFunc hcf hζδ, hζ⟩)
  obtain ⟨c, hc, hs⟩ := exists_ord_seq_of_step h2 ho hP hq hStep fun ξ hξ c hc hcf hs ↦ by
    obtain ⟨hqc, hcm⟩ := hprev hcf hs (ho.mem hξ)
    obtain ⟨p, hp, hqp, hcp⟩ := exists_bound_of_mem hA hξ hc hcf hq hqc hcm
    obtain ⟨r, hr, hpr, h⟩ := hd ξ hξ p hp hqp
    exact ⟨r, hr, fun x hx ↦ hpr (hqp hx), fun η hη s _ hηs x hx ↦
      hpr (hcp η hη ((apply_eq_of_mem (isFunction_of_isFunc hcf) hηs).symm ▸ hx)), h⟩
  obtain ⟨hc, hcf⟩ := (mem_funsIn h2 hP).mp hc
  obtain ⟨hqc, hcm⟩ := hprev hcf hs ho
  have hran {p : ZFSet.{u}} (hp : p ∈ ran c) : ∃ η ∈ aleph2In M, p = apply c η := by
    obtain ⟨η, hη⟩ := mem_ran.mp hp
    exact ⟨η, (ZFSet.pair_mem_prod.mp (hcf.1 hη)).1,
      (apply_eq_of_mem (isFunction_of_isFunc hcf) hη).symm⟩
  refine ⟨ran c, ran_mem hc, fun p hp ↦ ?_, fun p hp ↦ ?_, fun p hp r hr ↦ ?_, fun ξ hξ ↦
    ⟨_, mem_ran.mpr ⟨ξ, pair_apply_mem_of_isFunc hcf hξ⟩, (hs ξ hξ).2.2⟩⟩
  · obtain ⟨η, hη, rfl⟩ := hran hp
    exact apply_mem_codomain hcf hη
  · obtain ⟨η, hη, rfl⟩ := hran hp
    exact hqc η hη
  · obtain ⟨η, hη, rfl⟩ := hran hp
    obtain ⟨ζ, hζ, rfl⟩ := hran hr
    rcases (ho.mem hη).mem_trichotomous (ho.mem hζ) with h | rfl | h
    · exact .inl (hcm ζ hζ η h)
    · exact .inl fun _ h ↦ h
    · exact .inr (hcm η hη ζ h)

/-- If `𝔠 = ℵ₂`, then there are at most `ℵ₂` relations on `ω`. -/
private theorem pow_prod_le (h : ContinuumEqAleph2In M) :
    HasInjectionIn M (powersetIn M (ZFSet.prod ZFSet.omega ZFSet.omega)) (aleph2In M) :=
  have hO : ZFSet.omega.{u} ∈ M := omega_mem
  hasInjectionIn_trans (powersetIn_mem (prod_mem hO hO)) (powersetIn_mem hO) aleph2In_mem
    (hasInjectionIn_powersetIn_of_hasInjectionIn (prod_mem hO hO) hO
      hasInjectionIn_omega_prod_omega) h.2

end Ground

/-- Two subsets `x` and `y` of `ω` which agree from some point on. -/
private def Agree (x y : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → (n ∈ x ↔ n ∈ y)

/-- The relation `E` sends `x` to `x'` modulo finite sets. -/
private def Sends (E x x' : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → ((∃ m ∈ x, ZFSet.pair m n ∈ E) ↔ n ∈ x')

/-- The relation `E` has finite rows. -/
private def FiniteRows (E : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → ZFSet.pair m n ∉ E

/-- A lifted automorphism of the subsets `p` of `ω` which no member of `V` induces. -/
private def Bad (p V F : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc p p F ∧ LiftsAut p ZFSet.omega F ∧ ∀ E ∈ V, ¬ InducesMap p ZFSet.omega F E

private theorem bad_def : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.IsFunc (ρ 3) (ρ 3) (ρ 2) ∧
    LiftsAut (ρ 3) (ρ 4) (ρ 2) ∧ ∀ E ∈ ρ 5, ¬ InducesMap (ρ 3) (ρ 4) (ρ 2) E) :=
  (PureDelta0.isFunc 3 3 2).and
    (((liftsAut_def.reindex fun | 0 => 2 | 3 => 3 | _ => 4).of_iff fun _ ↦ Iff.rfl).and
    (PureDelta0.ball 5
      ((inducesMap_def.reindex fun | 0 => 0 | 1 => 3 | 4 => 4 | _ => 5).of_iff
        fun _ ↦ Iff.rfl).not))

variable (M : CTM.{u}) {A : ZFSet.{u}} (hA : A ∈ M.carrier) {G : Set ZFSet.{u}}
  (hG : IsGeneric (collapseAleph2Poset M.carrier A hA) G)

/-- **The collapse preserves the triviality of automorphisms.** Let `𝔠 = ℵ₂`, and let each
automorphism of the subsets of `ω` modulo finite sets be induced by a relation with finite rows.
This remains true after a set is collapsed to `ω₂`. -/
theorem automorphismsInducedIn_collapse (hc : ContinuumEqAleph2In M.carrier)
    (h : AutomorphismsInducedIn M.carrier) :
    AutomorphismsInducedIn (M.extend (collapseAleph2Poset M.carrier A hA) hG).carrier := by
  let P := collapseAleph2Poset M.carrier A hA
  have hO : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  let W := powersetIn M.carrier ZFSet.omega
  let V := powersetIn M.carrier (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hW : W ∈ M.carrier := powersetIn_mem hO
  have hV : V ∈ M.carrier := powersetIn_mem (prod_mem hO hO)
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hP := collapseConds_mem hA
  have hN := collapseAleph2_noNewAleph1Sequences M hA hG
  intro F hF hFf hFl
  rw [hN.powersetIn_omega_eq] at hFf hFl ⊢
  by_contra! hno
  have hbad : Bad W V F := ⟨hFf, hFl, fun E hE hi ↦
    have hE := (mem_powersetIn (prod_mem hO hO)).mp hE
    hno E (hN.subset hE.1) hE.2 hi⟩
  obtain ⟨σ, hσ, hσn, rfl⟩ := hF
  have hσn : IsName P.P σ := hσn
  -- The forced values, and the conditions which force that `σ` is a counterexample.
  obtain ⟨E, hE, hEf, hEt⟩ := exists_forcing_relation M P (names := [σ]) (consts := [])
    (PureDelta0.mem 0 2).toPureFormula (prod_mem hW hW) (by simp [hσ, hσn]) (by simp)
  obtain ⟨X, -, hXf, hXt⟩ := exists_forcing_relation M P (names := [σ])
    (consts := [W, ZFSet.omega, V]) bad_def.toPureFormula (Z := {∅})
    (singleton_mem (empty_mem _)) (by simp [hσ, hσn]) (by simp [hW, hO, hV])
  obtain ⟨p₀, hp₀, hp₀X⟩ := (hXt G hG ∅ (ZFSet.mem_singleton.mpr rfl)).mp hbad
  have hp₀P : p₀ ∈ collapseConds M.carrier A := hG.subset hp₀
  have hbadK {K : Set ZFSet.{u}} (hK : IsGeneric P K) (h0 : p₀ ∈ K) : Bad W V (val K σ) :=
    ((hXf _ _).mp hp₀X).2.2 K hK h0
  have hval {K : Set ZFSet.{u}} (hK : IsGeneric P K) {p z : ZFSet.{u}} (hp : p ∈ K)
      (hz : ZFSet.pair p z ∈ E) : z ∈ val K σ := ((hEf _ _).mp hz).2.2 K hK hp
  have hforce {K : Set ZFSet.{u}} (hK : IsGeneric P K) {z : ZFSet.{u}} (hz : z ∈ ZFSet.prod W W)
      (h : z ∈ val K σ) : ∃ p ∈ K, ZFSet.pair p z ∈ E := (hEt K hK z hz).mp h
  have hmono {p r z : ZFSet.{u}} (hr : r ∈ collapseConds M.carrier A) (hpr : p ⊆ r)
      (h : ZFSet.pair p z ∈ E) : ZFSet.pair r z ∈ E := by
    obtain ⟨hp, hz, h⟩ := (hEf _ _).mp h
    exact (hEf _ _).mpr ⟨hr, hz, fun K hK hrK ↦
      h K hK (hK.upward hrK hp ((poset_le_iff hA).mpr ⟨hr, hp, hpr⟩))⟩
  -- The three kinds of decisions.
  let R₁ (t p : ZFSet.{u}) := ∃ y ∈ W, ZFSet.pair p (ZFSet.pair t y) ∈ E
  let R₂ (t p : ZFSet.{u}) := ∃ x ∈ W, ∃ x' ∈ W, ZFSet.pair p (ZFSet.pair x x') ∈ E ∧ Agree x' t
  let R₃ (t p : ZFSet.{u}) := FiniteRows t →
    ∃ x ∈ W, ∃ x' ∈ W, ZFSet.pair p (ZFSet.pair x x') ∈ E ∧ ¬ Sends t x x'
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hW h2
    ((mem_powersetIn hO).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩) hc.2
  obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hV h2
    ((mem_powersetIn (prod_mem hO hO)).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩) (pow_prod_le hc)
  let R (ξ p : ZFSet.{u}) := (∀ t ∈ W, ZFSet.pair ξ t ∈ e → R₁ t p ∧ R₂ t p) ∧
    ∀ t ∈ V, ZFSet.pair ξ t ∈ f → R₃ t p
  have hR : Definable2 M.carrier R := by
    unfold R R₁ R₂ R₃ Agree FiniteRows Sends
    zfdef
  obtain ⟨D, hD, hDP, hDp, hDc, hDR⟩ := exists_chain hA (q := p₀) hR (fun ξ hξ p hp hpp ↦ by
    obtain ⟨K, hK, hpK⟩ := exists_generic M P hp
    have h0 : p₀ ∈ K := hK.upward hpK hp₀P ((poset_le_iff hA).mpr ⟨hp, hp₀P, hpp⟩)
    obtain ⟨hKf, hKl, hKi⟩ := hbadK hK h0
    have hpair {x x' : ZFSet.{u}} (h : ZFSet.pair x x' ∈ val K σ) :
        x ∈ W ∧ x' ∈ W ∧ ∃ p ∈ K, ZFSet.pair p (ZFSet.pair x x') ∈ E :=
      have h' := ZFSet.pair_mem_prod.mp (hKf.1 h)
      ⟨h'.1, h'.2, hforce hK (hKf.1 h) h⟩
    have hdir {p r : ZFSet.{u}} (hp : p ∈ K) (hr : r ∈ K) : ∃ s ∈ K, p ⊆ s ∧ r ⊆ s := by
      obtain ⟨s, hs, h1, h2⟩ := hK.directed hp hr
      exact ⟨s, hs, ((poset_le_iff hA).mp h1).2.2, ((poset_le_iff hA).mp h2).2.2⟩
    obtain ⟨t, htξ, ht⟩ := (show ∃ t, ZFSet.pair ξ t ∈ e ∧ t ∈ W from
      ⟨_, pair_apply_mem_of_isFunc hef hξ, apply_mem_codomain hef hξ⟩)
    obtain ⟨u, huξ, hu⟩ := (show ∃ t, ZFSet.pair ξ t ∈ f ∧ t ∈ V from
      ⟨_, pair_apply_mem_of_isFunc hff hξ, apply_mem_codomain hff hξ⟩)
    obtain ⟨y, hy, -⟩ := hKf.2 t ht
    obtain ⟨-, hyW, p₁, hp₁, h₁⟩ := hpair hy
    obtain ⟨x, hx, x', hx', hxx, hag⟩ := hKl.2.2.2 t ht
    obtain ⟨-, -, p₂, hp₂, h₂⟩ := hpair hxx
    have h₃ : ∃ p₃ ∈ K, R₃ u p₃ := by
      by_cases hfin : FiniteRows u
      swap
      · exact ⟨p, hpK, fun h ↦ (hfin h).elim⟩
      by_contra hn
      refine hKi u hu ⟨hfin, fun x hx x' hx' hxx ↦ by_contra fun hs ↦ hn ?_⟩
      obtain ⟨-, -, p₃, hp₃, h₃⟩ := hpair hxx
      exact ⟨p₃, hp₃, fun _ ↦ ⟨x, hx, x', hx', h₃, hs⟩⟩
    obtain ⟨p₃, hp₃, h₃⟩ := h₃
    obtain ⟨r₁, hr₁, hpr, h1r⟩ := hdir hpK hp₁
    obtain ⟨r₂, hr₂, h2r, h3r⟩ := hdir hp₂ hp₃
    obtain ⟨r, hr, h1, h2⟩ := hdir hr₁ hr₂
    have hrP : r ∈ collapseConds M.carrier A := hK.subset hr
    refine ⟨r, hrP, fun x hx ↦ h1 (hpr hx), fun t' _ ht' ↦ ?_, fun u' _ hu' hfin ↦ ?_⟩
    · obtain rfl := (isFunction_of_isFunc hef).2 _ _ _ htξ ht'
      exact ⟨⟨y, hyW, hmono hrP (fun x hx ↦ h1 (h1r hx)) h₁⟩, x, hx, x', hx',
        hmono hrP (fun x hx ↦ h2 (h2r hx)) h₂, hag⟩
    · obtain rfl := (isFunction_of_isFunc hff).2 _ _ _ huξ hu'
      obtain ⟨x, hx, x', hx', h, hs⟩ := h₃ hfin
      exact ⟨x, hx, x', hx', hmono hrP (fun x hx ↦ h2 (h3r hx)) h, hs⟩) hp₀P
  -- The function of the decided values.
  let F := ZFSet.sep (fun z ↦ ∃ p ∈ D, ZFSet.pair p z ∈ E) (ZFSet.prod W W)
  have hF : F ∈ M.carrier := sep_mem_of_definable (by zfdef) (prod_mem hW hW)
  have hFm {p z : ZFSet.{u}} (hp : p ∈ D) (h : ZFSet.pair p z ∈ E) : z ∈ F :=
    ZFSet.mem_sep.mpr ⟨((hEf _ _).mp h).2.1, p, hp, h⟩
  have hjoin {a b : ZFSet.{u}} (ha : ∃ p ∈ D, ZFSet.pair p a ∈ E)
      (hb : ∃ p ∈ D, ZFSet.pair p b ∈ E) :
      ∃ p ∈ D, ZFSet.pair p a ∈ E ∧ ZFSet.pair p b ∈ E := by
    obtain ⟨p, hp, ha⟩ := ha
    obtain ⟨r, hr, hb⟩ := hb
    rcases hDc p hp r hr with h | h
    · exact ⟨r, hr, hmono (hDP hr) h ha, hb⟩
    · exact ⟨p, hp, ha, hmono (hDP hp) h hb⟩
  have hthree {a b c : ZFSet.{u}} (ha : a ∈ F) (hb : b ∈ F) (hc : c ∈ F) :
      ∃ F', Bad W V F' ∧ a ∈ F' ∧ b ∈ F' ∧ c ∈ F' := by
    obtain ⟨p, hp, ha, hb⟩ := hjoin (ZFSet.mem_sep.mp ha).2 (ZFSet.mem_sep.mp hb).2
    obtain ⟨r, hr, hc⟩ := (ZFSet.mem_sep.mp hc).2
    obtain ⟨s, hs, hps, hrs⟩ : ∃ s ∈ D, p ⊆ s ∧ r ⊆ s := by
      rcases hDc p hp r hr with h | h
      · exact ⟨r, hr, h, fun _ h ↦ h⟩
      · exact ⟨p, hp, fun _ h ↦ h, h⟩
    have hsP := hDP hs
    obtain ⟨K, hK, hsK⟩ := exists_generic M P hsP
    exact ⟨val K σ, hbadK hK (hK.upward hsK hp₀P ((poset_le_iff hA).mpr
      ⟨hsP, hp₀P, hDp s hs⟩)), hval hK hsK (hmono hsP hps ha), hval hK hsK (hmono hsP hps hb),
      hval hK hsK (hmono hsP hrs hc)⟩
  have hdec {t : ZFSet.{u}} (ht : t ∈ W) : ∃ p ∈ D, R₁ t p ∧ R₂ t p := by
    obtain ⟨ξ, hξ, h⟩ := hes t ht
    obtain ⟨p, hp, hpR⟩ := hDR ξ hξ
    exact ⟨p, hp, hpR.1 t ht h⟩
  have hFf : ZFSet.IsFunc W W F := by
    refine ⟨fun z hz ↦ (ZFSet.mem_sep.mp hz).1, fun t ht ↦ ?_⟩
    obtain ⟨p, hp, ⟨y, -, hy⟩, -⟩ := hdec ht
    refine ⟨y, hFm hp hy, fun y' hy' ↦ ?_⟩
    obtain ⟨F', hF', h1, h2, -⟩ := hthree (hFm hp hy) hy' hy'
    exact (isFunction_of_isFunc hF'.1).2 _ _ _ h2 h1
  have hFl : LiftsAut W ZFSet.omega F := by
    refine ⟨fun x hx y hy z hz x' hx' y' hy' z' hz' h1 h2 h3 ↦ ?_,
      fun x hx x' hx' y hy y' hy' h1 h2 ↦ ?_, fun x hx x' hx' h1 ↦ ?_, fun y hy ↦ ?_⟩
    · obtain ⟨F', hF', h1, h2, h3⟩ := hthree h1 h2 h3
      exact hF'.2.1.1 x hx y hy z hz x' hx' y' hy' z' hz' h1 h2 h3
    · obtain ⟨F', hF', h1, h2, -⟩ := hthree h1 h2 h2
      exact hF'.2.1.2.1 x hx x' hx' y hy y' hy' h1 h2
    · obtain ⟨F', hF', h1, -, -⟩ := hthree h1 h1 h1
      exact hF'.2.1.2.2.1 x hx x' hx' h1
    · obtain ⟨p, hp, -, x, hx, x', hx', hxx, hag⟩ := hdec hy
      exact ⟨x, hx, x', hx', hFm hp hxx, hag⟩
  obtain ⟨t, htM, ht, hfin, hind⟩ := h F hF hFf hFl
  have htV : t ∈ V := (mem_powersetIn (prod_mem hO hO)).mpr ⟨htM, ht⟩
  obtain ⟨ξ, hξ, hft⟩ := hfs t htV
  obtain ⟨p, hp, hpR⟩ := hDR ξ hξ
  obtain ⟨x, hx, x', hx', hxx, hs⟩ := hpR.2 t htV hft hfin
  exact hs (hind x hx x' hx' (hFm hp hxx))

/-- If a model of `𝔠 = ℵ₂ < 2^ℵ₁` with trivial automorphisms has the profile `v`, then another
such model has the profile which differs from `v` only in that `2^ℵ₁ = 𝔠`. -/
theorem exists_collapse_automorphismsInduced {v : UniverseProfile} (W : CTM.{u})
    (hv : v.largePower = true) (h : v.Holds W.carrier) (hc : ContinuumEqAleph2In W.carrier)
    (ha : AutomorphismsInducedIn W.carrier) :
    ∃ N : CTM.{u}, ({v with largePower := false} : UniverseProfile).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ AutomorphismsInducedIn N.carrier := by
  have hA : powersetIn W.carrier (aleph1In W.carrier) ∈ W.carrier := powersetIn_mem aleph1In_mem
  obtain ⟨G, hG, -⟩ := exists_generic W (collapseAleph2Poset W.carrier _ hA)
    (ForcingPoset.one_mem_P _)
  have hN := collapseAleph2_noNewAleph1Sequences W hA hG
  have hp : PowerAleph1EqContinuumIn (W.extend _ hG).carrier := by
    unfold PowerAleph1EqContinuumIn
    rw [hN.powersetIn_aleph1In_eq]
    exact hasInjectionIn_trans (hN.subset hA) aleph2In_mem (powersetIn_mem omega_mem)
      (collapseAleph2_hasInjectionIn W hA hG) (hN.continuumEqAleph2In hc).1
  have hQW : ¬ ExistsQSetIn W.carrier := fun hQ ↦ h.largePower.mp hv hQ.powerAleph1EqContinuumIn
  have hQ : ¬ ExistsQSetIn (W.extend _ hG).carrier := fun hQ ↦ hQW (hN.existsQSetIn hQ)
  have hM {M : CTM.{u}} (hQ : ¬ ExistsQSetIn M.carrier) : ¬ MartinAxiomAleph1In M.carrier :=
    fun h ↦ hQ (existsQSetIn_of_martinAxiomAleph1In h)
  exact ⟨W.extend _ hG, {
    ch := h.ch.trans hN.chIn_iff.symm
    largePower := by simp [hp]
    smallSplitting := h.smallSplitting.trans hN.splittingNumberEqAleph1In_iff.symm
    largeTower := h.largeTower.trans (not_congr
      (iff_of_true (UniverseProfile.tower hQW) (UniverseProfile.tower hQ)))
    largeBounding := h.largeBounding.trans (not_congr hN.boundingNumberEqAleph1In_iff.symm)
    largeDominating := h.largeDominating.trans (not_congr hN.dominatingNumberEqAleph1In_iff.symm)
    largeCovering := h.largeCovering.trans (not_congr hN.meagreCoveringEqAleph1In_iff.symm)
    largeUniformity := h.largeUniformity.trans (not_congr hN.meagreUniformityEqAleph1In_iff.symm)
    noQSet := h.noQSet.trans (iff_of_true hQW hQ)
    borel := h.borel.trans hN.borelIn_iff.symm
    martin := h.martin.trans (iff_of_false (hM hQW) (hM hQ))
    souslinHypothesis :=
      h.souslinHypothesis.trans (not_congr hN.existsBinarySouslinTreeIn_iff.symm)
    closedPartition := h.closedPartition.trans hN.closedPartitionIn_iff.symm },
    hN.continuumEqAleph2In hc, automorphismsInducedIn_collapse W hA hG hc ha⟩

assert_standard_axioms automorphismsInducedIn_collapse
assert_standard_axioms exists_collapse_automorphismsInduced

end TopologyByExample.Forcing.TrivialInPowerRows
