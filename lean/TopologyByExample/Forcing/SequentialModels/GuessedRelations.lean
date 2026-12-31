/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.GuessedSets
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.Preservation.Aleph2CC

/-!
# Guessing relations between sets of natural numbers

We continue with a countable support iteration of proper posets of length `ω₂` over a model with
diamond for stationary systems. Assume CH at every proper initial stage and the `ℵ₂`-chain
condition for the full iteration, which has at most `ℵ₂` conditions. The ground model contains a
sequence of names which anticipates the relations between sets of natural numbers in the last
model. For each such relation `R` there are stages `α`, closed under a given increasing test, at
which the name with index `α` describes the intersection of `R` with the model of the stage `α`.

For the proof we list the sets of natural numbers in the last model in order type `ω₂`, and code
the list and the relation by a subset of `ω₂ × ω₂ × ω₂`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageReflect

open TransitiveModel MillerReflect ProperIteration

/-- The relation between sets of natural numbers of the model `V` which is described by `Y`. An
ordinal `x < α` stands for the set of all `k` with `(x, k, 0)` in `Y`, and two of these sets are
related if `(x, y, ω)` is in `Y` for their indices `x` and `y`. -/
@[expose] noncomputable def decodeRel (V : Set ZFSet.{u}) [TransitiveModel V] (α Y : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ a ∈ powersetIn V ZFSet.omega, ∃ b ∈ powersetIn V ZFSet.omega,
    z = ZFSet.pair a b ∧ ∃ x ∈ α, ∃ y ∈ α, ZFSet.pair x (ZFSet.pair y ZFSet.omega) ∈ Y ∧
      (∀ k ∈ ZFSet.omega, k ∈ a ↔ ZFSet.pair x (ZFSet.pair k ∅) ∈ Y) ∧
      ∀ k ∈ ZFSet.omega, k ∈ b ↔ ZFSet.pair y (ZFSet.pair k ∅) ∈ Y)
    (ZFSet.prod (powersetIn V ZFSet.omega) (powersetIn V ZFSet.omega))

/-- The described relation belongs to the model. -/
theorem decodeRel_mem {V : Set ZFSet.{u}} [TransitiveModel V] {α Y : ZFSet.{u}} (hα : α ∈ V)
    (hY : Y ∈ V) : decodeRel V α Y ∈ V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h0 := empty_mem V
  have hP := powersetIn_mem hω
  exact sep_mem_of_definable (by zfdef) (prod_mem hP hP)

/-- The set of all triples of ordinals below `ω₂`. -/
@[expose] noncomputable def triples (K : Set ZFSet.{u}) [TransitiveModel K] : ZFSet.{u} :=
  ZFSet.prod (aleph2In K) (ZFSet.prod (aleph2In K) (aleph2In K))

/-- The set `i` is an injective function from the triples of ordinals below `ω₂` to ordinals below
`ω₂`. -/
@[expose] def IsTripling (K : Set ZFSet.{u}) [TransitiveModel K] (i : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (triples K) (aleph2In K) i ∧ ∀ q ∈ triples K, ∀ q' ∈ triples K,
    ∀ n ∈ aleph2In K, ZFSet.pair q n ∈ i → ZFSet.pair q' n ∈ i → q = q'

/-- Such functions exist. -/
theorem exists_isTripling (K : Set ZFSet.{u}) [TransitiveModel K] : ∃ i ∈ K, IsTripling K i :=
  have hκ : aleph2In K ∈ K := aleph2In_mem
  have hsq := hasInjectionIn_card_prod_self hκ isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  hasInjectionIn_trans (prod_mem hκ (prod_mem hκ hκ)) (prod_mem hκ hκ) hκ
    (hasInjectionIn_prod_map hκ (prod_mem hκ hκ) hκ hκ (hasInjectionIn_refl hκ) hsq) hsq

/-- The values of a function on triples of ordinals below `ω₂` are bounded on each cube of an
ordinal below `ω₂`. -/
theorem exists_triple_bound {N : Set ZFSet.{u}} [TransitiveModel N] {i ρ : ZFSet.{u}} (hi : i ∈ N)
    (hif : ZFSet.IsFunc (triples N) (aleph2In N) i) (hρ : ρ ∈ aleph2In N) :
    ∃ y ∈ aleph2In N, ∀ a ∈ ρ, ∀ b ∈ ρ, ∀ c ∈ ρ,
      ∃ ξ ∈ y, ZFSet.pair (ZFSet.pair a (ZFSet.pair b c)) ξ ∈ i := by
  have hκ : aleph2In N ∈ N := aleph2In_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hκo : ZFSet.IsOrdinal (aleph2In N) := isOrdinal_aleph2In
  have hρM := trans hκ hρ
  have hs := hasInjectionIn_of_mem_aleph2 hρ
  have hsq := hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
  have hs2 := hasInjectionIn_trans (prod_mem hρM hρM) (prod_mem h1 h1) h1
    (hasInjectionIn_prod_map hρM hρM h1 h1 hs hs) hsq
  have hρ2 := prod_mem hρM hρM
  obtain ⟨y, hy, h⟩ := exists_common_of_mono hκ PartitionForcing.aleph2_regular
    aleph1In_mem_aleph2In (prod_mem hρM hρ2)
    (hasInjectionIn_trans (prod_mem hρM hρ2) (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map hρM hρ2 h1 h1 hs hs2) hsq)
    (T := fun q y ↦ ∃ ξ ∈ y, ZFSet.pair q ξ ∈ i) (by zfdef)
    (fun q _ y _ y' _ hyy ⟨ξ, hξ, h⟩ ↦ ⟨ξ, hyy hξ, h⟩) fun q hq ↦ by
      obtain ⟨a, ha, d, hd, rfl⟩ := ZFSet.mem_prod.mp hq
      obtain ⟨b, hb, c, hc, rfl⟩ := ZFSet.mem_prod.mp hd
      have hq' : ZFSet.pair a (ZFSet.pair b c) ∈
          ZFSet.prod (aleph2In N) (ZFSet.prod (aleph2In N) (aleph2In N)) :=
        ZFSet.pair_mem_prod.mpr ⟨hκo.isTransitive _ hρ ha, ZFSet.pair_mem_prod.mpr
          ⟨hκo.isTransitive _ hρ hb, hκo.isTransitive _ hρ hc⟩⟩
      exact ⟨_, isLimitOrdinal_aleph2In.2.2 _ (apply_mem_codomain hif hq'), _,
        ZFSet.mem_insert _ _, pair_apply_mem (isFunction_of_isFunc hif)
          ((dom_eq_of_isFunc hif).symm ▸ hq')⟩
  exact ⟨y, hy, fun a ha b hb c hc ↦
    h _ (ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨hb, hc⟩⟩)⟩

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}

/-- Cardinal bounds for anticipating relations on the reals. -/
structure GuessingBounds (S : CSIterSpec M (aleph2In M.carrier)) : Prop where
  /-- The full iteration has small antichains. -/
  cc : HasAleph2CC M.carrier (full S)
  /-- The full iteration preserves the first uncountable ordinal. -/
  preserves : ∀ G (hG : IsGeneric (full S) G),
    aleph1In (finalModel hG).carrier = aleph1In M.carrier
  /-- The reals in an intermediate model have size at most `ℵ₁`. -/
  small : ∀ {G} (hG : IsGeneric (full S) G) {α} (hα : α ∈ aleph2In M.carrier),
    HasInjectionIn (finalModel hG).carrier (powersetIn (stage hG hα).carrier ZFSet.omega)
      (aleph1In (finalModel hG).carrier)
  /-- The final reals have size at most `ℵ₂`. -/
  continuum : ∀ {G} (hG : IsGeneric (full S) G),
    HasInjectionIn (finalModel hG).carrier (powersetIn (finalModel hG).carrier ZFSet.omega)
      (aleph2In M.carrier)

theorem GuessingBounds.of_chStages (h : CHStages S) : GuessingBounds S where
  cc := h.aleph2CC
  preserves _ hG := proper_preserves_aleph1 M _ (h.isProper_stage (ZFSet.mem_insert _ _)) hG
  small := fun {_} hG {_} hα ↦ small_of_chStages hG h hα omega_mem (hasInjectionIn_refl omega_mem)
  continuum hG := by
    have hc := h.continuum_le hG
    rwa [length_eq_of_chStages hG h] at hc

/-- In a list of the sets of natural numbers in the last model, those of an intermediate model have
bounded indices. -/
theorem GuessingBounds.exists_list_bound (hAll : GuessingBounds S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (full S) G) {r ρ : ZFSet.{u}} (hr : r ∈ (finalModel hG).carrier)
    (hrs : ∀ a ∈ powersetIn (finalModel hG).carrier ZFSet.omega,
      ∃ x ∈ aleph2In M.carrier, ZFSet.pair x a ∈ r) (hρ : ρ ∈ aleph2In M.carrier) :
    ∃ y ∈ aleph2In M.carrier, ∀ a ∈ powersetIn (finalModel hG).carrier ZFSet.omega,
      Appears S G ZFSet.omega a ρ → ∃ x ∈ y, ZFSet.pair x a ∈ r := by
  let N := (finalModel hG).carrier
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hA : powersetIn (stage hG hρ).carrier ZFSet.omega ∈ N :=
    stage_subset hG hρ (powersetIn_mem omega_mem)
  have he : aleph2In N = aleph2In M.carrier :=
    aleph2CC_preserves_alephNat M _ hAll.cc hG (hAll.preserves _ hG) 2
  have hr' : IsRegularCardinalIn N (aleph2In M.carrier) := by
    rw [← he]
    exact (isRegularCardinalIn_cardSuccIn aleph1In_mem isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)).1
  obtain ⟨y, hy, h⟩ := exists_common_of_mono (ground_subset hG aleph2In_mem)
    hr' (by rw [← he]; exact aleph1In_mem_aleph2In) hA (hAll.small hG hρ)
    (T := fun a y ↦ ∃ x ∈ y, ZFSet.pair x a ∈ r) (by zfdef)
    (fun q _ y _ y' _ hyy ⟨ξ, hξ, h⟩ ↦ ⟨ξ, hyy hξ, h⟩) fun a ha ↦ by
      obtain ⟨ha, hs⟩ := (mem_powersetIn omega_mem).mp ha
      obtain ⟨x, hx, h⟩ := hrs a ((mem_powersetIn omega_mem).mpr ⟨stage_subset hG hρ ha, hs⟩)
      exact ⟨_, isLimitOrdinal_aleph2In.2.2 x hx, x, ZFSet.mem_insert _ _, h⟩
  refine ⟨y, hy, fun a ha h' ↦ h a ?_⟩
  have hs := ((mem_powersetIn omega_mem).mp ha).2
  exact (mem_powersetIn omega_mem).mpr ⟨(appears_iff hG hρ hω hs).mp h', hs⟩

@[inherit_doc GuessingBounds.exists_list_bound]
theorem exists_list_bound (hAll : CHStages S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (full S) G) {r ρ : ZFSet.{u}} (hr : r ∈ (finalModel hG).carrier)
    (hrs : ∀ a ∈ powersetIn (finalModel hG).carrier ZFSet.omega,
      ∃ x ∈ aleph2In M.carrier, ZFSet.pair x a ∈ r) (hρ : ρ ∈ aleph2In M.carrier) :
    ∃ y ∈ aleph2In M.carrier, ∀ a ∈ powersetIn (finalModel hG).carrier ZFSet.omega,
      Appears S G ZFSet.omega a ρ → ∃ x ∈ y, ZFSet.pair x a ∈ r :=
  (GuessingBounds.of_chStages hAll).exists_list_bound hG hr hrs hρ

/-- The names `ν(α)` anticipate all relations between sets of natural numbers in the last model at
stages closed under any given increasing test. -/
@[expose] def Anticipates {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G) (ν : ZFSet.{u}) : Prop :=
  ∀ R ∈ (finalModel hG).carrier,
    R ⊆ ZFSet.prod (powersetIn (finalModel hG).carrier ZFSet.omega)
      (powersetIn (finalModel hG).carrier ZFSet.omega) →
    ∀ Q : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 (finalModel hG).carrier Q →
      (∀ x ∈ aleph2In M.carrier, ∃ y ∈ aleph2In M.carrier, Q x y) →
      (∀ x ∈ aleph2In M.carrier, ∀ y ∈ aleph2In M.carrier, ∀ z ∈ aleph2In M.carrier,
        y ⊆ z → Q x y → Q x z) →
      ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded (finalModel hG).carrier α ∧
        (∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ Q γ α) ∧
        ∀ z, z ∈ decodeRel (stage hG hα).carrier α (val (upTo (S := S) α G) (apply ν α)) ↔
          z ∈ R ∧ z ∈ (stage hG hα).carrier

/-- **Guessing relations between sets of natural numbers.** -/
theorem GuessingBounds.exists_guessing_relations (hAll : GuessingBounds S) {i e g c : ZFSet.{u}}
    (hg : g ∈ M.carrier) (hgg : IsGuessingSequence M.carrier g)
    (he : e ∈ M.carrier) (hee : IsPairing M.carrier e) (hc : c ∈ M.carrier)
    (hcf : ZFSet.IsFunc (aleph2In M.carrier) (full S).P c)
    (hcs : ∀ p ∈ (full S).P, ∃ w ∈ aleph2In M.carrier, ZFSet.pair w p ∈ c)
    (hi : i ∈ M.carrier) (hii : IsTripling M.carrier i) :
    ∃ ν ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) (codes (full S) (triples M.carrier)) ν ∧
      (∀ α (hα : α ∈ aleph2In M.carrier), apply ν α ∈ codes (poset (S := S) hα)
          (triples M.carrier) ∧
        ∀ t ∈ dom (check (full S).one (triples M.carrier)), ∀ p ∈ (full S).P,
          ZFSet.pair t p ∈ apply ν α ↔
            InGuess M (full S).one (triples M.carrier) i e g c α t p) ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (full S) G), Anticipates hG ν := by
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  have hκo : ZFSet.IsOrdinal κ := isOrdinal_aleph2In
  have hκκ := prod_mem hκ hκ
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hωκ : ZFSet.omega.{u} ∈ κ := PartitionForcing.omega_mem_aleph2
  have hω0 : ZFSet.omega.{u} ≠ ∅ := fun h ↦ ZFSet.notMem_empty _ (h ▸ ZFSet.omega_zero)
  let Z := triples M.carrier
  have hZ : Z ∈ M.carrier := prod_mem hκ hκκ
  obtain ⟨hif, hii⟩ := hii
  obtain ⟨ν, hν, hνf, hνc, hguess⟩ := exists_guessing_names_of_preserves hAll.cc hAll.preserves
    hg hgg he hee hc hcf hcs hZ hi
    fun z hz z' hz' ξ h h' ↦ hii z hz z' hz' ξ (ZFSet.pair_mem_prod.mp (hif.1 h)).2 h h'
  refine ⟨ν, hν, hνf, hνc, fun G hG R hR hRs Q hQ hQe hQm ↦ ?_⟩
  let N := (finalModel hG).carrier
  have hsub : M.carrier ⊆ N := ground_subset hG
  have hκN := hsub hκ
  have hωN := hsub hω
  have hPN : powersetIn N ZFSet.omega ∈ N := powersetIn_mem hωN
  have h0N := empty_mem N
  have hcont := hAll.continuum hG
  obtain ⟨r, hr, hrf, hrs⟩ := hasSurjectionIn_of_hasInjectionIn hPN hκN
    ((mem_powersetIn hωN).mpr ⟨h0N, ZFSet.empty_subset _⟩) hcont
  have hrfn := isFunction_of_isFunc hrf
  -- The code.
  let X := ZFSet.sep (fun z ↦ ∃ x ∈ κ, ∃ y ∈ κ, ∃ a ∈ powersetIn N ZFSet.omega, ZFSet.pair x a ∈ r ∧
    (z = ZFSet.pair x (ZFSet.pair y ∅) ∧ y ∈ ZFSet.omega ∧ y ∈ a ∨
      z = ZFSet.pair x (ZFSet.pair y ZFSet.omega) ∧ ∃ b ∈ powersetIn N ZFSet.omega,
        ZFSet.pair y b ∈ r ∧ ZFSet.pair a b ∈ R)) Z
  have hX : X ∈ N := sep_mem_of_definable (by zfdef) (hsub hZ)
  have hX0 {x a k : ZFSet.{u}} (hxa : ZFSet.pair x a ∈ r) (hk : k ∈ ZFSet.omega) :
      ZFSet.pair x (ZFSet.pair k ∅) ∈ X ↔ k ∈ a := by
    obtain ⟨hx, ha⟩ := ZFSet.pair_mem_prod.mp (hrf.1 hxa)
    have hkκ := hκo.isTransitive _ hωκ hk
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, x', -, y, -, a', -, hxa', ⟨he, -, h⟩ | ⟨he, -⟩⟩
      · obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
        obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he'
        exact hrfn.2 _ _ _ hxa' hxa ▸ h
      · exact (hω0 (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2).2.symm).elim
    · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.pair_mem_prod.mpr
        ⟨hkκ, hκo.isTransitive _ hωκ ZFSet.omega_zero⟩⟩, x, hx, k, hkκ, a, ha, hxa,
        .inl ⟨rfl, hk, h⟩⟩
  have hX1 {x a y b : ZFSet.{u}} (hxa : ZFSet.pair x a ∈ r) (hyb : ZFSet.pair y b ∈ r) :
      ZFSet.pair x (ZFSet.pair y ZFSet.omega) ∈ X ↔ ZFSet.pair a b ∈ R := by
    obtain ⟨hx, ha⟩ := ZFSet.pair_mem_prod.mp (hrf.1 hxa)
    obtain ⟨hy, hb⟩ := ZFSet.pair_mem_prod.mp (hrf.1 hyb)
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, x', -, y', -, a', -, hxa', ⟨he, -⟩ | ⟨he, b', -, hyb', h⟩⟩
      · exact (hω0 (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2).2).elim
      · obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
        obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he'
        exact hrfn.2 _ _ _ hxa' hxa ▸ hrfn.2 _ _ _ hyb' hyb ▸ h
    · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.pair_mem_prod.mpr ⟨hy, hωκ⟩⟩, x, hx, y,
        hy, a, ha, hxa, .inr ⟨rfl, b, hb, hyb, h⟩⟩
  -- The tests.
  let U₁ (ρ y : ZFSet.{u}) := ∀ a ∈ ρ, ∀ b ∈ ρ, ∀ c ∈ ρ,
    ∃ ξ ∈ y, ZFSet.pair (ZFSet.pair a (ZFSet.pair b c)) ξ ∈ i
  let U₂ (ρ y : ZFSet.{u}) := ∀ a ∈ powersetIn N ZFSet.omega,
    Appears S G ZFSet.omega a ρ → ∃ x ∈ y, ZFSet.pair x a ∈ r
  have hU₁ : Definable2 N U₁ := by have := hsub hi; zfdef
  have hU₂ : Definable2 N U₂ := by zfdef [appears_def hG hω]
  have hm₁ (ρ y y' : ZFSet.{u}) (hy : y ⊆ y') (h : U₁ ρ y) : U₁ ρ y' :=
    fun a ha b hb c hc ↦ let ⟨ξ, hξ, h⟩ := h a ha b hb c hc; ⟨ξ, hy hξ, h⟩
  have hm₂ (ρ y y' : ZFSet.{u}) (hy : y ⊆ y') (h : U₂ ρ y) : U₂ ρ y' :=
    fun a ha h' ↦ let ⟨ξ, hξ, h⟩ := h a ha h'; ⟨ξ, hy hξ, h⟩
  let H (ρ y : ZFSet.{u}) := (U₁ ρ y ∧ U₂ ρ y) ∧ ZFSet.omega ∈ y ∧ Q ρ y
  obtain ⟨α, hα, hαb, hαc, hαv⟩ := hguess G hG X hX ZFSet.sep_subset H
    (by zfdef [hU₁, hU₂, hQ])
    (fun ρ hρ ↦ exists_and_of_mono hκo
      (fun y _ y' _ h h' ↦ ⟨hm₁ ρ y y' h h'.1, hm₂ ρ y y' h h'.2⟩)
      (fun y hy y' hy' h h' ↦ ⟨h h'.1, hQm ρ hρ y hy y' hy' h h'.2⟩)
      (exists_and_of_mono hκo (fun y _ y' _ ↦ hm₁ ρ y y') (fun y _ y' _ ↦ hm₂ ρ y y')
        (exists_triple_bound hi hif hρ) (hAll.exists_list_bound hG hr hrs hρ))
      (exists_and_of_mono hκo (fun y _ y' _ h h' ↦ h h') (hQm ρ hρ)
        ⟨_, isLimitOrdinal_aleph2In.2.2 _ hωκ, ZFSet.mem_insert _ _⟩ (hQe ρ hρ)))
    fun ρ hρ y hy y' hy' h h' ↦ ⟨⟨hm₁ ρ y y' h h'.1.1, hm₂ ρ y y' h h'.1.2⟩, h h'.2.1,
      hQm ρ hρ y hy y' hy' h h'.2.2⟩
  refine ⟨α, hα, hαb, fun β hβ ↦ ?_, fun z ↦ ?_⟩
  · obtain ⟨γ, hγ, h, h'⟩ := hαc β hβ
    exact ⟨γ, hγ, h, h'.2.2⟩
  have hαo := hκo.mem hα
  have hωα : ZFSet.omega ∈ α := by
    obtain ⟨β, hβ⟩ := OCAZFC.countablyBounded_nonempty hαb
    obtain ⟨γ, -, -, h⟩ := hαc β hβ
    exact h.2.1
  have h0α := hαo.isTransitive _ hωα ZFSet.omega_zero
  let Y := val (upTo (S := S) α G) (apply ν α)
  have hY {a b c : ZFSet.{u}} (ha : a ∈ α) (hb : b ∈ α) (hc : c ∈ α) :
      ZFSet.pair a (ZFSet.pair b c) ∈ Y ↔ ZFSet.pair a (ZFSet.pair b c) ∈ X := by
    refine (hαv _).trans ⟨fun h ↦ h.1, fun h ↦ ⟨h, ?_⟩⟩
    obtain ⟨d, hd, h1, h2⟩ := exists_larger hαo ha hb
    obtain ⟨e, he, h3, h4⟩ := exists_larger hαo hd hc
    obtain ⟨γ, hγ, heγ, hH⟩ := hαc e he
    have hγo := hαo.mem hγ
    have hin {x} (h : x ∈ insert e e) : x ∈ γ := by
      rcases ZFSet.mem_insert_iff.mp h with rfl | h
      exacts [heγ, hγo.isTransitive _ heγ h]
    have hin' {x} (h : x ∈ insert d d) : x ∈ γ := by
      rcases ZFSet.mem_insert_iff.mp h with rfl | h
      exacts [hin h3, hγo.isTransitive _ (hin h3) h]
    exact hH.1.1 a (hin' h1) b (hin' h2) c (hin h4)
  let V := (stage hG hα).carrier
  have hωV : ZFSet.omega.{u} ∈ V := omega_mem
  have hVN : V ⊆ N := stage_subset hG hα
  have hup {a : ZFSet.{u}} (ha : a ∈ powersetIn V ZFSet.omega) : a ∈ powersetIn N ZFSet.omega :=
    let ⟨h, h'⟩ := (mem_powersetIn hωV).mp ha; (mem_powersetIn hωN).mpr ⟨hVN h, h'⟩
  have hread {x a : ZFSet.{u}} (hx : x ∈ α) (hxa : ZFSet.pair x a ∈ r) (k) (hk : k ∈ ZFSet.omega) :
      ZFSet.pair x (ZFSet.pair k ∅) ∈ Y ↔ k ∈ a :=
    (hY hx (hαo.isTransitive _ hωα hk) h0α).trans (hX0 hxa hk)
  have hlist {x : ZFSet.{u}} (hx : x ∈ α) : ∃ a, a ⊆ ZFSet.omega ∧ ZFSet.pair x a ∈ r := by
    obtain ⟨a, ha, -⟩ := hrf.2 x (hκo.isTransitive _ hα hx)
    exact ⟨a, ((mem_powersetIn hωN).mp (ZFSet.pair_mem_prod.mp (hrf.1 ha)).2).2, ha⟩
  have hidx {a : ZFSet.{u}} (ha : a ∈ powersetIn V ZFSet.omega) : ∃ x ∈ α, ZFSet.pair x a ∈ r := by
    obtain ⟨haV, has⟩ := (mem_powersetIn hωV).mp ha
    obtain ⟨β, hβ, h⟩ := earlier hG (hκo.isTransitive _ hα) hαo (trans hκ hα) hαb hω
      (hasInjectionIn_refl hω) (hVN haV) has ((appears_iff hG hα hω has).mpr haV)
    obtain ⟨γ, hγ, hβγ, hH⟩ := hαc β hβ
    exact hH.1.2 a (hup ha) (h.mono ((hαo.mem hγ).isTransitive _ hβγ))
  have hsame {a a' x : ZFSet.{u}} (ha : a ⊆ ZFSet.omega) (ha' : a' ⊆ ZFSet.omega) (hx : x ∈ α)
      (hxa : ZFSet.pair x a ∈ r)
      (h : ∀ k ∈ ZFSet.omega, k ∈ a' ↔ ZFSet.pair x (ZFSet.pair k ∅) ∈ Y) : a = a' := by
    ext k
    exact ⟨fun hk ↦ (h k (ha hk)).mpr ((hread hx hxa k (ha hk)).mpr hk),
      fun hk ↦ (hread hx hxa k (ha' hk)).mp ((h k (ha' hk)).mp hk)⟩
  rw [decodeRel, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, a, ha, b, hb, rfl, x, hx, y, hy, hxy, h1, h2⟩
    have haV := (mem_powersetIn hωV).mp ha
    have hbV := (mem_powersetIn hωV).mp hb
    refine ⟨?_, TransitiveModel.pair_mem haV.1 hbV.1⟩
    obtain ⟨a', ha', hxa⟩ := hlist hx
    obtain ⟨b', hb', hyb⟩ := hlist hy
    obtain rfl := hsame ha' haV.2 hx hxa h1
    obtain rfl := hsame hb' hbV.2 hy hyb h2
    exact (hX1 hxa hyb).mp ((hY hx hy hωα).mp hxy)
  · rintro ⟨hzR, hzV⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hRs hzR)
    have haV : a ∈ (stage hG hα).carrier := trans (trans hzV (by simp [ZFSet.pair] :
      ({a} : ZFSet.{u}) ∈ ZFSet.pair a b)) (ZFSet.mem_singleton.mpr rfl)
    have hbV : b ∈ (stage hG hα).carrier := trans (trans hzV (by simp [ZFSet.pair] :
      ({a, b} : ZFSet.{u}) ∈ ZFSet.pair a b)) (by simp)
    have ha' := (mem_powersetIn hωV).mpr ⟨haV, ((mem_powersetIn hωN).mp ha).2⟩
    have hb' := (mem_powersetIn hωV).mpr ⟨hbV, ((mem_powersetIn hωN).mp hb).2⟩
    obtain ⟨x, hx, hxa⟩ := hidx ha'
    obtain ⟨y, hy, hyb⟩ := hidx hb'
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha', hb'⟩, a, ha', b, hb', rfl, x, hx, y, hy,
      (hY hx hy hωα).mpr ((hX1 hxa hyb).mpr hzR), fun k hk ↦ (hread hx hxa k hk).symm,
      fun k hk ↦ (hread hy hyb k hk).symm⟩

@[inherit_doc GuessingBounds.exists_guessing_relations]
theorem exists_guessing_relations_of_chStages (hAll : CHStages S) {i e g c : ZFSet.{u}}
    (hg : g ∈ M.carrier) (hgg : IsGuessingSequence M.carrier g)
    (he : e ∈ M.carrier) (hee : IsPairing M.carrier e) (hc : c ∈ M.carrier)
    (hcf : ZFSet.IsFunc (aleph2In M.carrier) (full S).P c)
    (hcs : ∀ p ∈ (full S).P, ∃ w ∈ aleph2In M.carrier, ZFSet.pair w p ∈ c)
    (hi : i ∈ M.carrier) (hii : IsTripling M.carrier i) :
    ∃ ν ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) (codes (full S) (triples M.carrier)) ν ∧
      (∀ α (hα : α ∈ aleph2In M.carrier), apply ν α ∈ codes (poset (S := S) hα)
          (triples M.carrier) ∧
        ∀ t ∈ dom (check (full S).one (triples M.carrier)), ∀ p ∈ (full S).P,
          ZFSet.pair t p ∈ apply ν α ↔
            InGuess M (full S).one (triples M.carrier) i e g c α t p) ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (full S) G), Anticipates hG ν :=
  (GuessingBounds.of_chStages hAll).exists_guessing_relations hg hgg he hee hc hcf hcs hi hii

@[inherit_doc exists_guessing_relations_of_chStages]
theorem exists_guessing_relations (hAll : AllPic S) (hCH : CHIn M.carrier) {i e g c : ZFSet.{u}}
    (hg : g ∈ M.carrier) (hgg : IsGuessingSequence M.carrier g)
    (he : e ∈ M.carrier) (hee : IsPairing M.carrier e) (hc : c ∈ M.carrier)
    (hcf : ZFSet.IsFunc (aleph2In M.carrier) (full S).P c)
    (hcs : ∀ p ∈ (full S).P, ∃ w ∈ aleph2In M.carrier, ZFSet.pair w p ∈ c)
    (hi : i ∈ M.carrier) (hii : IsTripling M.carrier i) :
    ∃ ν ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) (codes (full S) (triples M.carrier)) ν ∧
      (∀ α (hα : α ∈ aleph2In M.carrier), apply ν α ∈ codes (poset (S := S) hα)
          (triples M.carrier) ∧
        ∀ t ∈ dom (check (full S).one (triples M.carrier)), ∀ p ∈ (full S).P,
          ZFSet.pair t p ∈ apply ν α ↔
            InGuess M (full S).one (triples M.carrier) i e g c α t p) ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (full S) G), Anticipates hG ν :=
  exists_guessing_relations_of_chStages (hAll.chStages hCH) hg hgg he hee hc hcf hcs hi hii

end TopologyByExample.Forcing.StageReflect
