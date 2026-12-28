/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.StageReflect
public import TopologyByExample.Forcing.OCAZFC.Stages
public import TopologyByExample.Forcing.SequentialModels.GroundBound
import TopologyByExample.Forcing.Preservation.Aleph2CC

/-!
# Guessing subsets of the last model at intermediate stages

Consider a countable support iteration of length `ω₂` over a model with diamond
for stationary systems. Assume the full iteration preserves `ω₁`, satisfies the
`ℵ₂`-chain condition and has at most `ℵ₂` conditions. Let `Z` be a set in the ground model with
an injection `i` into `ω₂`. We construct in the ground model a sequence of names `ν(α)` such that
`ν(α)` is a name for the forcing of the first `α` stages and the following holds. For each subset
`X` of `Z` in the last model and each increasing definable test on `ω₂` there is a stage `α`
closed under the test at which the value of `ν(α)` is the set of all `z ∈ X` with `i(z) < α`.
Moreover all countable subsets of `α` are bounded in `α`.

This is the usual way to anticipate a set of reals of the last model by its intersection with an
intermediate model.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageReflect

open TransitiveModel MillerReflect ProperIteration

section Tests

variable {N : Set ZFSet.{u}} [TransitiveModel N] {κ : ZFSet.{u}}

omit [TransitiveModel N] in
/-- Two members of an ordinal lie in the successor of one of them. -/
theorem exists_larger {α a b : ZFSet.{u}} (ho : ZFSet.IsOrdinal α) (ha : a ∈ α) (hb : b ∈ α) :
    ∃ d ∈ α, a ∈ insert d d ∧ b ∈ insert d d := by
  rcases (ho.mem ha).mem_trichotomous (ho.mem hb) with hl | rfl | hl
  · exact ⟨b, hb, ZFSet.mem_insert_of_mem _ hl, ZFSet.mem_insert _ _⟩
  · exact ⟨a, ha, ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
  · exact ⟨a, ha, ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ hl⟩

/-- Two increasing properties of ordinals below `κ` hold at a common ordinal if each of them holds
somewhere. -/
theorem exists_and_of_mono (ho : ZFSet.IsOrdinal κ) {T U : ZFSet.{u} → Prop}
    (hT : ∀ y ∈ κ, ∀ z ∈ κ, y ⊆ z → T y → T z) (hU : ∀ y ∈ κ, ∀ z ∈ κ, y ⊆ z → U y → U z)
    (h : ∃ y ∈ κ, T y) (h' : ∃ y ∈ κ, U y) : ∃ y ∈ κ, T y ∧ U y := by
  obtain ⟨y, hy, h⟩ := h
  obtain ⟨z, hz, h'⟩ := h'
  rcases (ho.mem hy).mem_trichotomous (ho.mem hz) with hl | rfl | hl
  · exact ⟨z, hz, hT y hy z hz ((ho.mem hz).isTransitive _ hl) h, h'⟩
  · exact ⟨y, hy, h, h'⟩
  · exact ⟨y, hy, h, hU z hz y hy ((ho.mem hy).isTransitive _ hl) h'⟩

/-- Boundedly many instances of an increasing test are satisfied by one ordinal. -/
theorem exists_common_of_mono (hκ : κ ∈ N) (hr : IsRegularCardinalIn N κ) {A μ : ZFSet.{u}}
    (hμ : μ ∈ κ) (hA : A ∈ N) (hs : HasInjectionIn N A μ) {T : ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable2 N T) (hm : ∀ x ∈ A, ∀ y ∈ κ, ∀ z ∈ κ, y ⊆ z → T x y → T x z)
    (h : ∀ x ∈ A, ∃ y ∈ κ, T x y) : ∃ y ∈ κ, ∀ x ∈ A, T x y := by
  obtain ⟨β, hβ, hb⟩ := regular_bound hκ hr hμ hA hs hd h
  refine ⟨β, hβ, fun x hx ↦ ?_⟩
  obtain ⟨y, hy, h⟩ := hb x hx
  exact hm x hx y (hr.1.1.isTransitive _ hβ hy) β hβ ((hr.1.1.mem hβ).isTransitive _ hy) h

/-- An ordinal below `ω₂` has size at most `ℵ₁`. -/
theorem hasInjectionIn_of_mem_aleph2 {ρ : ZFSet.{u}} (hρ : ρ ∈ aleph2In N) :
    HasInjectionIn N ρ (aleph1In N) :=
  hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hρ

/-- For a function from `ω₂` to `ω₂` there is an ordinal above a given ordinal and its value. -/
theorem exists_above {m : ZFSet.{u}} (hm : ZFSet.IsFunc (aleph2In N) (aleph2In N) m)
    (x : ZFSet.{u}) (hx : x ∈ aleph2In N) : ∃ y ∈ aleph2In N, x ∈ y ∧ ∀ v ∈ aleph2In N,
      ZFSet.pair x v ∈ m → v ⊆ y := by
  obtain ⟨y, hy, h, h'⟩ := exists_and_of_mono isOrdinal_aleph2In (T := (x ∈ ·))
    (U := (apply m x ⊆ ·)) (fun _ _ _ _ h h' ↦ h h') (fun _ _ _ _ h h' ↦ h'.trans h)
    ⟨_, isLimitOrdinal_aleph2In.2.2 x hx, ZFSet.mem_insert _ _⟩
    ⟨_, apply_mem_codomain hm hx, fun _ h ↦ h⟩
  exact ⟨y, hy, h, fun v _ h ↦ apply_eq_of_mem (isFunction_of_isFunc hm) h ▸ h'⟩

/-- The values of a binary operation on `ω₂` are bounded on each square of an ordinal below
`ω₂`. -/
theorem exists_pair_bound {e ρ : ZFSet.{u}} (he : e ∈ N)
    (hef : ZFSet.IsFunc (ZFSet.prod (aleph2In N) (aleph2In N)) (aleph2In N) e)
    (hρ : ρ ∈ aleph2In N) : ∃ y ∈ aleph2In N, ∀ a ∈ ρ, ∀ b ∈ ρ, ∀ n ∈ aleph2In N,
      ZFSet.pair (ZFSet.pair a b) n ∈ e → n ∈ y := by
  have hκ : aleph2In N ∈ N := aleph2In_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hκo : ZFSet.IsOrdinal (aleph2In N) := isOrdinal_aleph2In
  have hρM := trans hκ hρ
  have hs := hasInjectionIn_of_mem_aleph2 hρ
  obtain ⟨y, hy, h⟩ := exists_common_of_mono hκ PartitionForcing.aleph2_regular
    aleph1In_mem_aleph2In (prod_mem hρM hρM)
    (hasInjectionIn_trans (prod_mem hρM hρM) (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map hρM hρM h1 h1 hs hs)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))
    (T := fun q y ↦ ∀ n ∈ aleph2In N, ZFSet.pair q n ∈ e → n ∈ y) (by zfdef)
    (fun q _ y _ y' _ hyy h n hn hq ↦ hyy (h n hn hq)) fun q hq ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hq
      have hm := apply_mem_codomain hef (ZFSet.pair_mem_prod.mpr
        ⟨hκo.isTransitive _ hρ ha, hκo.isTransitive _ hρ hb⟩)
      exact ⟨_, isLimitOrdinal_aleph2In.2.2 _ hm, fun n _ h ↦
        apply_eq_of_mem (isFunction_of_isFunc hef) h ▸ ZFSet.mem_insert _ _⟩
  exact ⟨y, hy, fun a ha b hb n hn h' ↦ h _ (ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩) n hn h'⟩

end Tests

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}

variable (S) in
/-- In an enumeration of the conditions the supports are bounded on each ordinal below `ω₂`. -/
theorem exists_support_bound {c ρ : ZFSet.{u}} (hc : c ∈ M.carrier)
    (hcf : ZFSet.IsFunc (aleph2In M.carrier) (full S).P c) (hρ : ρ ∈ aleph2In M.carrier) :
    ∃ y ∈ aleph2In M.carrier, ∀ w ∈ ρ, ∀ p ∈ (full S).P, ZFSet.pair w p ∈ c →
      ∀ x ∈ dom p, x ∈ y := by
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hPM := (full S).P_mem
  have hr := PartitionForcing.aleph2_regular (V := M.carrier)
  refine exists_common_of_mono hκ hr aleph1In_mem_aleph2In (trans hκ hρ)
    (hasInjectionIn_of_mem_aleph2 hρ)
    (T := fun w y ↦ ∀ p ∈ (full S).P, ZFSet.pair w p ∈ c → ∀ x ∈ dom p, x ∈ y) (by zfdef)
    (fun w _ y _ y' _ hyy h p hp hw x hx ↦ hyy (h p hp hw x hx)) fun w hw ↦ ?_
  have hp := apply_mem_codomain hcf (isOrdinal_aleph2In.isTransitive _ hρ hw)
  have hp' := (mem_csIterP S (ZFSet.mem_insert _ _)).mp hp
  obtain ⟨y, hy, h⟩ := countablyBounded_of_regular hκ hr PartitionForcing.omega_mem_aleph2 _
    (dom_mem hp'.1) hp'.2.2.1 hp'.2.2.2.1
  exact ⟨y, hy, fun p _ h' x hx ↦ h (apply_eq_of_mem (isFunction_of_isFunc hcf) h' ▸ hx)⟩

/-- The sequence `g` guesses each function from `ω₂` to `ω₂` in the model at a countably bounded
stage closed under any given definable increasing test. -/
@[expose] def IsGuessingSequence (K : Set ZFSet.{u}) [TransitiveModel K] (g : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (aleph2In K) (powersetIn K (ZFSet.prod (aleph2In K) (aleph2In K))) g ∧
    ∀ f ∈ K, ZFSet.IsFunc (aleph2In K) (aleph2In K) f →
      ∀ P : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 K P →
        (∀ x ∈ aleph2In K, ∃ y ∈ aleph2In K, x ∈ y ∧ P x y) →
        (∀ x ∈ aleph2In K, ∀ y ∈ aleph2In K, ∀ z ∈ aleph2In K, y ∈ z → P x y → P x z) →
        ∃ α ∈ aleph2In K, CountablyBounded K α ∧ (∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ P γ α) ∧
          apply g α = restrict f α

/-- The diamond principle for stationary systems gives a guessing sequence. -/
theorem exists_isGuessingSequence {K : Set ZFSet.{u}} [TransitiveModel K] (hD : DiamondStatIn K) :
    ∃ g ∈ K, IsGuessingSequence K g :=
  OCAZFC.exists_guessing_sequence hD

/-- The set `e` is an injective function from pairs of ordinals below `ω₂` to ordinals below
`ω₂`. -/
@[expose] def IsPairing (K : Set ZFSet.{u}) [TransitiveModel K] (e : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (ZFSet.prod (aleph2In K) (aleph2In K)) (aleph2In K) e ∧
    ∀ q ∈ ZFSet.prod (aleph2In K) (aleph2In K), ∀ q' ∈ ZFSet.prod (aleph2In K) (aleph2In K),
      ∀ n ∈ aleph2In K, ZFSet.pair q n ∈ e → ZFSet.pair q' n ∈ e → q = q'

/-- Pairing functions exist. -/
theorem exists_isPairing (K : Set ZFSet.{u}) [TransitiveModel K] : ∃ e ∈ K, IsPairing K e :=
  hasInjectionIn_card_prod_self aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)

/-- The pair `(t, p)` belongs to the name for the stage `α` which is read off from the guess
`g(α)`: the condition `p` has its support in `α` and an index below `α` in the list `c`, the set `t`
is the name for some `z ∈ Z` with an index below `α` in the list `i`, and the pair of these indices
is in the guessed set. Only the part of `c` below `α` is used. -/
@[expose] def InGuess (M : CTM.{u}) (one Z i e g c α t p : ZFSet.{u}) : Prop :=
  (∀ x ∈ dom p, x ∈ α) ∧ ∃ z ∈ Z, t = check one z ∧ ∃ ξ ∈ α, ZFSet.pair z ξ ∈ i ∧
    ∃ w ∈ α, ZFSet.pair w p ∈ c ∧ ∃ n ∈ aleph2In M.carrier, ZFSet.pair (ZFSet.pair ξ w) n ∈ e ∧
      ∃ h ∈ ran g, ZFSet.pair α h ∈ g ∧ ZFSet.pair n ZFSet.omega ∈ h

/-- A sequence of names anticipating every subset of the indexed ground set
at stages closed under any given increasing test. -/
@[expose] def HasGuessingNames (S : CSIterSpec M (aleph2In M.carrier))
    (Z i e g c : ZFSet.{u}) : Prop :=
    ∃ ν ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) (codes (full S) Z) ν ∧
      (∀ α (hα : α ∈ aleph2In M.carrier), apply ν α ∈ codes (poset (S := S) hα) Z ∧
        ∀ t ∈ dom (check (full S).one Z), ∀ p ∈ (full S).P,
          ZFSet.pair t p ∈ apply ν α ↔ InGuess M (full S).one Z i e g c α t p) ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (full S) G), ∀ X ∈ (finalModel hG).carrier, X ⊆ Z →
        ∀ Q : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 (finalModel hG).carrier Q →
          (∀ x ∈ aleph2In M.carrier, ∃ y ∈ aleph2In M.carrier, Q x y) →
          (∀ x ∈ aleph2In M.carrier, ∀ y ∈ aleph2In M.carrier, ∀ z ∈ aleph2In M.carrier,
            y ⊆ z → Q x y → Q x z) →
          ∃ α ∈ aleph2In M.carrier, CountablyBounded (finalModel hG).carrier α ∧
            (∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ Q γ α) ∧
            ∀ z, z ∈ val (upTo (S := S) α G) (apply ν α) ↔ z ∈ X ∧ ∃ ξ ∈ α, ZFSet.pair z ξ ∈ i

/-- **Guessing subsets of the last model.** The sequence `g` and the pairing function `e` do not
depend on the iteration. -/
theorem exists_guessing_names_of_preserves (hcc : HasAleph2CC M.carrier (full S))
    (hp₁ : ∀ G (hG : IsGeneric (full S) G),
      aleph1In (finalModel hG).carrier = aleph1In M.carrier) {Z i e g c : ZFSet.{u}}
    (hg : g ∈ M.carrier) (hgg : IsGuessingSequence M.carrier g)
    (he : e ∈ M.carrier) (hee : IsPairing M.carrier e) (hc : c ∈ M.carrier)
    (hcf : ZFSet.IsFunc (aleph2In M.carrier) (full S).P c)
    (hcs : ∀ p ∈ (full S).P, ∃ w ∈ aleph2In M.carrier, ZFSet.pair w p ∈ c)
    (hZ : Z ∈ M.carrier) (hi : i ∈ M.carrier)
    (hii : ∀ z ∈ Z, ∀ z' ∈ Z, ∀ ξ, ZFSet.pair z ξ ∈ i → ZFSet.pair z' ξ ∈ i → z = z') :
    HasGuessingNames S Z i e g c := by
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  have hκo : ZFSet.IsOrdinal κ := isOrdinal_aleph2In
  have hκκ := prod_mem hκ hκ
  have hPM := (full S).P_mem
  have h1P := (full S).one_mem
  have hωκ : ZFSet.omega.{u} ∈ κ := hκo.isTransitive _ aleph1In_mem_aleph2In
    omega_mem_aleph1In
  have hωM : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hω0 : ZFSet.omega.{u} ≠ ∅ := fun h ↦ ZFSet.notMem_empty _ (h ▸ ZFSet.omega_zero)
  have h0κ : (∅ : ZFSet.{u}) ∈ κ := hκo.isTransitive _ hωκ ZFSet.omega_zero
  obtain ⟨hgf, hguess⟩ := hgg
  obtain ⟨hef, hei⟩ := hee
  have hgr := ran_mem hg
  -- The names.
  let T (α t p : ZFSet.{u}) : Prop := InGuess M (full S).one Z i e g c α t p
  have hT : Definable3 M.carrier T := by
    unfold T InGuess
    zfdef [definable2_check h1P]
  have hN := dom_mem (check_mem h1P hZ)
  obtain ⟨ν, hν, hνf, hνT⟩ := exists_selector_of_definable
    (P := fun α σ ↦ ∀ t ∈ dom (check (full S).one Z), ∀ p ∈ (full S).P,
      ZFSet.pair t p ∈ σ ↔ T α t p) hκ (codes_mem (full S) hZ) (by zfdef [hT]) fun α hα ↦ by
    have hαM := trans hκ hα
    refine ⟨ZFSet.pairSep (T α) (dom (check (full S).one Z)) (full S).P,
      (mem_codes _ hZ).mpr ⟨pairSep_mem (by zfdef [hT]) hN hPM, fun y hy ↦ ?_⟩, fun t ht p hp ↦ ?_⟩
    · obtain ⟨t, ht, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hy
      exact ZFSet.pair_mem_prod.mpr ⟨ht, hp⟩
    · rw [ZFSet.mem_pairSep]
      constructor
      · rintro ⟨t', -, p', -, h, hT⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
        exact hT
      · exact fun h ↦ ⟨t, ht, p, hp, rfl, h⟩
  have hνc (α) (hα : α ∈ κ) : apply ν α ∈ codes (full S) Z := apply_mem_codomain hνf hα
  have hνE (α) (hα : α ∈ κ) : apply ν α ∈ codes (poset (S := S) hα) Z := by
    refine (code_iff (S := S) hα hZ).mpr ⟨hνc α hα, fun t ht p hp h ↦ ?_⟩
    exact ((hνT α hα t ht p hp).mp h).1
  refine ⟨ν, hν, hνf, fun α hα ↦ ⟨hνE α hα, hνT α hα⟩, fun G hG X hX hXZ Q hQ hQe hQm ↦ ?_⟩
  -- A code for the set.
  obtain ⟨σ, hσ, hσX⟩ := exists_code _ hG hZ hX hXZ
  have hσM := trans (codes_mem _ hZ) hσ
  have hbit {z : ZFSet.{u}} : z ∈ X ↔ ∃ p ∈ G, ZFSet.pair (check (full S).one z) p ∈ σ := by
    rw [← hσX]
    exact bit _ hG.one_mem hZ hσ
  let E (n : ZFSet.{u}) : Prop := ∃ ξ ∈ κ, ∃ w ∈ κ, ZFSet.pair (ZFSet.pair ξ w) n ∈ e ∧
    ∃ z ∈ Z, ZFSet.pair z ξ ∈ i ∧ ∃ p ∈ (full S).P, ZFSet.pair w p ∈ c ∧
      ∃ t ∈ dom (check (full S).one Z), t = check (full S).one z ∧ ZFSet.pair t p ∈ σ
  have hE : Definable1 M.carrier E := by zfdef [definable2_check h1P]
  obtain ⟨f, hf, hff, hfE⟩ := exists_selector_of_definable
    (P := fun n v ↦ v = ZFSet.omega ↔ E n) hκ hκ (by zfdef [hE]) fun n _ ↦ by
    by_cases h : E n
    · exact ⟨_, hωκ, by simp [h]⟩
    · exact ⟨_, h0κ, by simp [h, hω0.symm]⟩
  -- The tests in the last model.
  let N := (finalModel hG).carrier
  have hsub : M.carrier ⊆ N := ground_subset hG
  have hκN := hsub hκ
  have h1 := hp₁ G hG
  have h2 : aleph2In N = κ := aleph2CC_preserves_alephNat M _ hcc hG h1 2
  have hreg : IsRegularCardinalIn N κ := by
    rw [← h2]
    exact (isRegularCardinalIn_cardSuccIn aleph1In_mem isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)).1
  have h1N : aleph1In M.carrier ∈ κ := aleph1In_mem_aleph2In
  have hGN : genericSet (full S) G ∈ N := genericSet_mem_genericExtension _ hG.toIsFilter
  have hlift {A B : ZFSet.{u}} (h : HasInjectionIn M.carrier A B) : HasInjectionIn N A B :=
    let ⟨f, hf, h⟩ := h; ⟨f, hsub hf, h⟩
  have hsmall (ρ) (hρ : ρ ∈ κ) : HasInjectionIn M.carrier ρ (aleph1In M.carrier) :=
    hasInjectionIn_of_mem_aleph2 hρ
  have hck : Definable2 N (fun x y ↦ y = check (full S).one x) := definable2_check (hsub h1P)
  let T₁ (ρ y : ZFSet.{u}) := ∀ a ∈ ρ, ∀ b ∈ ρ, ∀ n ∈ κ, ZFSet.pair (ZFSet.pair a b) n ∈ e → n ∈ y
  let T₂ (ρ y : ZFSet.{u}) := ∀ w ∈ ρ, ∀ p ∈ (full S).P, ZFSet.pair w p ∈ c → ∀ x ∈ dom p, x ∈ y
  let T₃ (ρ y : ZFSet.{u}) := ∀ ξ ∈ ρ, ∀ z ∈ X, ZFSet.pair z ξ ∈ i → ∃ w ∈ y,
    ∃ p ∈ genericSet (full S) G, ZFSet.pair w p ∈ c ∧
      ∃ t ∈ dom (check (full S).one Z), t = check (full S).one z ∧ ZFSet.pair t p ∈ σ
  have hT₁ : Definable2 N T₁ := by have := hsub he; zfdef
  have hT₂ : Definable2 N T₂ := by have := hsub hc; have := hsub hPM; zfdef
  have hT₃ : Definable2 N T₃ := by
    have := hsub hc; have := hsub hi; have := hsub hN; have := hsub hσM
    zfdef [hck]
  have h₁ (ρ) (hρ : ρ ∈ κ) : ∃ y ∈ κ, T₁ ρ y := exists_pair_bound he hef hρ
  have h₂ (ρ) (hρ : ρ ∈ κ) : ∃ y ∈ κ, T₂ ρ y := exists_support_bound S hc hcf hρ
  have h₃ (ρ) (hρ : ρ ∈ κ) : ∃ y ∈ κ, T₃ ρ y := by
    refine exists_common_of_mono hκN hreg h1N (hsub (trans hκ hρ)) (hlift (hsmall ρ hρ))
      (T := fun ξ y ↦ ∀ z ∈ X, ZFSet.pair z ξ ∈ i → ∃ w ∈ y, ∃ p ∈ genericSet (full S) G,
        ZFSet.pair w p ∈ c ∧ ∃ t ∈ dom (check (full S).one Z), t = check (full S).one z ∧
          ZFSet.pair t p ∈ σ) (by
        have := hsub hc; have := hsub hi; have := hsub hN; have := hsub hσM
        zfdef [hck])
      (fun ξ _ y _ y' _ hyy h z hz hzξ ↦
        let ⟨w, hw, h⟩ := h z hz hzξ; ⟨w, hyy hw, h⟩) fun ξ hξ ↦ ?_
    by_cases hz : ∃ z ∈ X, ZFSet.pair z ξ ∈ i
    · obtain ⟨z, hz, hzξ⟩ := hz
      obtain ⟨p, hp, hpσ⟩ := hbit.mp hz
      obtain ⟨w, hw, hwp⟩ := hcs p (hG.subset hp)
      refine ⟨_, isLimitOrdinal_aleph2In.2.2 w hw, fun z' hz' hzξ' ↦ ?_⟩
      obtain rfl := hii z (hXZ hz) z' (hXZ hz') ξ hzξ hzξ'
      exact ⟨w, ZFSet.mem_insert _ _, p, (mem_genericSet hG.subset).mpr hp, hwp, _,
        (ZFSet.pair_mem_prod.mp (((mem_codes _ hZ).mp hσ).2 hpσ)).1, rfl, hpσ⟩
    · exact ⟨_, h0κ, fun z hz' h ↦ (hz ⟨z, hz', h⟩).elim⟩
  have hT₁m (ρ y y' : ZFSet.{u}) (hy : y ⊆ y') (h : T₁ ρ y) : T₁ ρ y' :=
    fun a ha b hb n hn h' ↦ hy (h a ha b hb n hn h')
  have hT₂m (ρ y y' : ZFSet.{u}) (hy : y ⊆ y') (h : T₂ ρ y) : T₂ ρ y' :=
    fun w hw p hp h' x hx ↦ hy (h w hw p hp h' x hx)
  have hT₃m (ρ y y' : ZFSet.{u}) (hy : y ⊆ y') (h : T₃ ρ y) : T₃ ρ y' :=
    fun ξ hξ z hz h' ↦ let ⟨w, hw, h⟩ := h ξ hξ z hz h'; ⟨w, hy hw, h⟩
  let H (ρ y : ZFSet.{u}) := (T₁ ρ y ∧ T₂ ρ y) ∧ T₃ ρ y ∧ Q ρ y
  have hH : Definable2 N H := by zfdef [hT₁, hT₂, hT₃, hQ]
  have hHm (ρ) (hρ : ρ ∈ κ) (y) (hy : y ∈ κ) (y') (hy' : y' ∈ κ) (h : y ⊆ y') (h' : H ρ y) :
      H ρ y' := ⟨⟨hT₁m ρ y y' h h'.1.1, hT₂m ρ y y' h h'.1.2⟩, hT₃m ρ y y' h h'.2.1,
    hQm ρ hρ y hy y' hy' h h'.2.2⟩
  have hHe (ρ) (hρ : ρ ∈ κ) : ∃ y ∈ κ, H ρ y :=
    exists_and_of_mono hκo (fun y _ y' _ h h' ↦ ⟨hT₁m ρ y y' h h'.1, hT₂m ρ y y' h h'.2⟩)
      (fun y hy y' hy' h h' ↦ ⟨hT₃m ρ y y' h h'.1, hQm ρ hρ y hy y' hy' h h'.2⟩)
      (exists_and_of_mono hκo (fun y _ y' _ ↦ hT₁m ρ y y') (fun y _ y' _ ↦ hT₂m ρ y y')
        (h₁ ρ hρ) (h₂ ρ hρ))
      (exists_and_of_mono hκo (fun y _ y' _ ↦ hT₃m ρ y y') (hQm ρ hρ) (h₃ ρ hρ) (hQe ρ hρ))
  -- The guess.
  obtain ⟨m, hm, hmf, hmH⟩ := exists_ground_bound (full S) hcc hG hH hHe
  obtain ⟨α, hα, hαb, hαc, hαg⟩ := hguess f hf hff
    (fun ρ y ↦ ∀ v ∈ κ, ZFSet.pair ρ v ∈ m → v ⊆ y) (by zfdef) (exists_above hmf)
    fun x _ y _ z hz hyz h v hv hxv ↦ (h v hv hxv).trans ((hκo.mem hz).isTransitive _ hyz)
  have hαo := hκo.mem hα
  have hακ : α ⊆ κ := hκo.isTransitive _ hα
  have hclosed (β) (hβ : β ∈ α) : ∃ γ ∈ α, β ∈ γ ∧ H γ α := by
    obtain ⟨γ, hγ, hβγ, h⟩ := hαc β hβ
    obtain ⟨y, hy, hyH⟩ := hmH γ (hακ hγ)
    have hv := apply_mem_codomain hmf (hακ hγ)
    have hya : y ∈ α := h _ hv (pair_apply_mem (isFunction_of_isFunc hmf)
      ((dom_eq_of_isFunc hmf).symm ▸ hακ hγ)) hy
    exact ⟨γ, hγ, hβγ, hHm γ (hακ hγ) y (hακ hya) α hα (hαo.isTransitive _ hya) hyH⟩
  refine ⟨α, hα, hαb.of_preserves hα hsub h1, fun β hβ ↦ ?_, fun z ↦ ?_⟩
  · obtain ⟨γ, hγ, hβγ, h⟩ := hclosed β hβ
    exact ⟨γ, hγ, hβγ, h.2.2⟩
  have hsame : apply g α = restrict f α := hαg
  have hgα : ZFSet.pair α (apply g α) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hα)
  have hpair (a) (ha : a ∈ α) (b) (hb : b ∈ α) (n) (hn : n ∈ κ)
      (h : ZFSet.pair (ZFSet.pair a b) n ∈ e) : n ∈ α := by
    obtain ⟨d, hd, had, hbd⟩ := exists_larger hαo ha hb
    obtain ⟨γ, hγ, hdγ, hH⟩ := hclosed d hd
    have hin {x} (h : x ∈ insert d d) : x ∈ γ := by
      rcases ZFSet.mem_insert_iff.mp h with rfl | h
      exacts [hdγ, (hαo.mem hγ).isTransitive _ hdγ h]
    exact hH.1.1 a (hin had) b (hin hbd) n hn h
  have hone : check (full S).one z = check (poset (S := S) hα).one z := rfl
  rw [bit (poset (S := S) hα) (stageGeneric hG hα).one_mem hZ (hνE α hα), ← hone]
  constructor
  · rintro ⟨p, hp, h⟩
    have ht := (ZFSet.pair_mem_prod.mp (((mem_codes _ hZ).mp (hνc α hα)).2 h)).1
    obtain ⟨-, z', hz', hzz, ξ, hξ, hzξ, w, hw, hwp, n, hn, hne, h', hh', hgh, hnh⟩ :=
      (hνT α hα _ ht p (hG.subset hp.2)).mp h
    obtain rfl : z = z' := by
      rw [← val_check hG.one_mem z, hzz, val_check hG.one_mem]
    refine ⟨?_, ξ, hξ, hzξ⟩
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hgf) hgh
    rw [hsame] at hnh
    have hfn : apply f n = ZFSet.omega :=
      apply_eq_of_mem (isFunction_of_isFunc hff) (pair_mem_restrict.mp hnh).1
    obtain ⟨ξ', hξ', w', hw', hne', z', hz2, hzξ', p', hp', hwp', t, -, rfl, htσ⟩ :=
      (hfE n hn).mp hfn
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hei _ (ZFSet.pair_mem_prod.mpr ⟨hξ', hw'⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨hακ hξ, hακ hw⟩) n hn hne' hne)
    obtain rfl := hii z hz' z' hz2 _ hzξ hzξ'
    obtain rfl := (apply_eq_of_mem (isFunction_of_isFunc hcf) hwp).symm.trans
      (apply_eq_of_mem (isFunction_of_isFunc hcf) hwp')
    exact hbit.mpr ⟨_, hp.2, htσ⟩
  · rintro ⟨hzX, ξ, hξ, hzξ⟩
    obtain ⟨γ, hγ, hξγ, hHγ⟩ := hclosed ξ hξ
    obtain ⟨w, hw, p, hp, hwp, t, ht, rfl, htσ⟩ := hHγ.2.1 ξ hξγ z hzX hzξ
    have hpG := (mem_genericSet hG.subset).mp hp
    have hpP := hG.subset hpG
    have hdom : ∀ x ∈ dom p, x ∈ α := by
      obtain ⟨δ, hδ, hwδ, hHδ⟩ := hclosed w hw
      exact hHδ.1.2 w hwδ p hpP hwp
    have hq : ZFSet.pair ξ w ∈ ZFSet.prod κ κ := ZFSet.pair_mem_prod.mpr ⟨hακ hξ, hακ hw⟩
    have hn := apply_mem_codomain hef hq
    have hne : ZFSet.pair (ZFSet.pair ξ w) (apply e (ZFSet.pair ξ w)) ∈ e :=
      pair_apply_mem (isFunction_of_isFunc hef) ((dom_eq_of_isFunc hef).symm ▸ hq)
    have hfn := (hfE _ hn).mpr ⟨ξ, hακ hξ, w, hακ hw, hne, z, hXZ hzX, hzξ, p, hpP, hwp, _, ht, rfl,
      htσ⟩
    have hnα := hpair ξ hξ w hw _ hn hne
    refine ⟨p, ⟨((poset_iff (S := S) hα).mpr ⟨hpP, fun x hx ↦ hdom x hx⟩), hpG⟩,
      (hνT α hα _ ht p hpP).mpr ⟨hdom, z, hXZ hzX, rfl, ξ, hξ, hzξ, w, hw, hwp, _, hn, hne, _,
        mem_ran.mpr ⟨α, hgα⟩, hgα, ?_⟩⟩
    rw [hsame, ← hfn]
    exact pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ hn), hnα⟩

@[inherit_doc exists_guessing_names_of_preserves]
theorem exists_guessing_names (hAll : CHStages S) {Z i e g c : ZFSet.{u}}
    (hg : g ∈ M.carrier) (hgg : IsGuessingSequence M.carrier g)
    (he : e ∈ M.carrier) (hee : IsPairing M.carrier e) (hc : c ∈ M.carrier)
    (hcf : ZFSet.IsFunc (aleph2In M.carrier) (full S).P c)
    (hcs : ∀ p ∈ (full S).P, ∃ w ∈ aleph2In M.carrier, ZFSet.pair w p ∈ c)
    (hZ : Z ∈ M.carrier) (hi : i ∈ M.carrier)
    (hii : ∀ z ∈ Z, ∀ z' ∈ Z, ∀ ξ, ZFSet.pair z ξ ∈ i → ZFSet.pair z' ξ ∈ i → z = z') :
    HasGuessingNames S Z i e g c :=
  exists_guessing_names_of_preserves hAll.aleph2CC (fun _ hG ↦
    proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG)
    hg hgg he hee hc hcf hcs hZ hi hii

end TopologyByExample.Forcing.StageReflect
