/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Keep
public import TopologyByExample.Forcing.FanGuessing.CorrectGuess
public import TopologyByExample.Forcing.FanGuessing.Internal
public import TopologyByExample.Forcing.FanGuessing.Late
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Examples.OCADefs
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Width
import all TopologyByExample.Forcing.FanGuessing.Iteration

/-!
# Extensions which predict first-order relations

Let `V` be a model of CH and `N` an extension with the same `ω₁`. We say that `N` is a predictive
extension of `V` if it has the Laver property over `V`, if the functions of `V` meet countably many
dense sets of `N`, and if for each first-order relation between histories, tasks, sets and countable
ordinals there is a function of `N` which gives a correct ordinal at stationarily many places.

A predictive extension satisfies the fan guessing principle. We also show that an extension without
new sets of naturals keeps the correctness of a guess.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Capturing

open TransitiveModel PPointLimit Runs PartitionForcing

/-- The model `N` is an extension of the model `V` of CH in which first-order relations can be
predicted by means of the countable ordinals. -/
structure PredictiveExtension (V N : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel N] :
    Prop where
  /-- The first model is contained in the second. -/
  subset : V ⊆ N
  /-- The two models have the same first uncountable ordinal. -/
  aleph1 : aleph1In N = aleph1In V
  /-- The smaller model satisfies CH. -/
  ch : CHIn V
  /-- The Laver property. -/
  localizes : ProperPreservation.Localizes V V N
  /-- Some function of the smaller model meets countably many dense sets. -/
  ground : ∀ D ∈ N, (∀ a ∈ ZFSet.omega, ∀ s ∈ finSeqs ZFSet.omega,
    ∃ t ∈ finSeqs ZFSet.omega, ZFSet.pair a t ∈ D ∧ s ⊆ t) →
      ∃ c ∈ V, ZFSet.IsFunc ZFSet.omega ZFSet.omega c ∧
        ∀ a ∈ ZFSet.omega, ∃ s ∈ finSeqs ZFSet.omega, ZFSet.pair a s ∈ D ∧ s ⊆ c
  /-- First-order relations can be predicted. -/
  predicts : ∀ Y ∈ V, HasInjectionIn V Y (aleph1In V) → ∀ F ∈ N, ∀ K : Relation.{u},
    IsFirstOrder K → ∀ ps : List ZFSet.{u}, (∀ p ∈ ps, p ∈ V) →
    (∀ δ ∈ aleph1In V, δ ≠ ∅ → ∀ t ∈ N, ZFSet.IsFunc δ (aleph1In V) t → ∀ a ∈ N, a ⊆ δ →
      ∀ b ∈ N, b ⊆ δ → ∃ ζ ∈ aleph1In V, K N δ t (section_ F Y t) a b ζ (envOfList ps)) →
    ∃ T ∈ N, ZFSet.IsFunc (aleph1In V) (aleph1In V) T ∧ ∀ f ∈ N, ∀ x ∈ N, ∀ E ∈ N,
      PureDelta0.ClubAt (aleph1In V) E → ∃ δ ∈ E, δ ≠ ∅ ∧ ∃ ζ, ZFSet.pair δ ζ ∈ T ∧
        K N δ (restrict T δ) (section_ F Y (restrict T δ)) (f ∩ δ) (x ∩ δ) ζ (envOfList ps)

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]

/-- **A predictive extension satisfies the fan guessing principle.** -/
theorem PredictiveExtension.fanGuessingIn (h : PredictiveExtension V N) : FanGuessingIn N := by
  have hoV : aleph1In V ∈ V := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨A, C, hAC⟩ := exists_guessTable h.ch
  have hAN := h.subset hAC.left_mem
  have hCN := h.subset hAC.right_mem
  intro Q hQ hQf
  rw [h.aleph1] at hQf ⊢
  obtain ⟨F, hF, hFi⟩ := exists_answers (h.subset hoV) hAN hCN hQ
    (h.subset (codeSet_mem (V := V)))
  obtain ⟨T, hTN, hTf, hpred⟩ := h.predicts _ codeSet_mem codeSet_small F hF _ guessRel_isFirstOrder
    [ZFSet.omega, aleph1In V, A, C] (by
      intro p hp
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
      rcases hp with rfl | rfl | rfl | rfl
      exacts [hw, hoV, hAC.left_mem, hAC.right_mem])
    fun δ hδ _ t ht htf a ha _ b hb _ ↦ by
      have hq : section_ F (codeSet V) t ∈ N :=
        sep_mem_of_definable (by zfdef) (h.subset codeSet_mem)
      exact exists_correct h.subset h.aleph1 h.localizes h.ground hAC hδ ht htf hq ha hb
  refine ⟨comp A T, comp_mem hAN hTN, comp C T, comp_mem hCN hTN, isGuess_comp h.subset hAC hTf,
    fun f hf hfs x hx hxs g hg hgf ↦ ?_⟩
  -- We take a member of a closed unbounded set of ordinals which are closed under `g`.
  obtain ⟨E, hE, hEc, hEg⟩ := IndependentSplitting.exists_club_closed (M := N)
    (R := fun ξ η ↦ ZFSet.pair ξ η ∈ g) (by zfdef) fun ξ hξ ↦ by
      rw [h.aleph1] at hξ ⊢
      obtain ⟨η, hη, -⟩ := hgf.2 ξ hξ
      exact ⟨η, (ZFSet.pair_mem_prod.mp (hgf.1 hη)).2, hη⟩
  unfold IsClubIn at hEc
  rw [h.aleph1] at hEc
  obtain ⟨δ, hδE, -, ζ, hζ, hK⟩ := hpred f hf x hx E hE hEc
  have hδ := hEc.1 hδE
  have hδT := (isOrdinal_aleph1In.mem hδ).isTransitive
  obtain ⟨h0, hcl⟩ := hEg δ hδE
  refine ⟨δ, hδ, ⟨∅, h0, rfl⟩, fun ξ hξ η _ hη ↦ ?_,
    fun s hs v hv e he B' hB' u hu c hc hrs hrv hhe hce hTr ↦ ?_⟩
  · obtain ⟨β, hβ, -, η', hη', h'⟩ := hcl ξ hξ
    have hξo := isOrdinal_aleph1In.isTransitive _ hδ hξ
    rw [(hgf.2 ξ hξo).unique hη h']
    exact hδT _ hβ hη'
  · subst hhe hce
    obtain rfl := eq_comp_restrict hrs
    obtain rfl := eq_comp_restrict hrv
    have hδN := h.subset (trans hoV hδ)
    have htN : restrict T δ ∈ N := restrict_mem hTN hδN
    exact isCorrect_of_guessRel h.subset hAC hTN hTf hδ hζ he hB'
      (fun c hc c' hc' ↦ hQf δ hδ _ hu c hc c' hc') hTr
      (hFi _ htN fun u hu ↦ hTf.1 (mem_restrict.mp hu).1) hK

/-! ### Changing the data and the model -/

/-- Whether an index gives a correct guess depends only on a part of the data. -/
theorem GuessRel.congr {A B δ t q q' a a' b b' ζ : ZFSet.{u}} (hVN : V ⊆ N)
    (hT : IsGuessTable V A B) (hδ : δ ∈ N) (ht : t ∈ N) (hζ : ζ ∈ N)
    (h : GuessRel N δ t q a b ζ (envOfList [ZFSet.omega, aleph1In V, A, B]))
    (ha : ∀ y, Reads ZFSet.omega q' δ a' y → Reads ZFSet.omega q δ a y)
    (hb : ∀ y, Reads ZFSet.omega q' δ b' y → Reads ZFSet.omega q δ b y)
    (hq : ∀ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, ∀ r ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega,
      ∀ z, z ⊆ i → (Tr q k (ZFSet.pair n r) (ZFSet.pair i z) ↔
        Tr q' k (ZFSet.pair n r) (ZFSet.pair i z))) :
    GuessRel N δ t q' a' b' ζ (envOfList [ZFSet.omega, aleph1In V, A, B]) := by
  obtain ⟨s, hs, v, hv, h1, h2, h3⟩ := h
  refine ⟨s, hs, v, hv, h1, h2, h3.congr (fun _ _ _ _ ↦ Iff.rfl) (fun k p hp ↦ ?_)
    (fun _ _ ↦ Iff.rfl) ha hb hq⟩
  obtain rfl := (isComp_iff (hVN hT.left_mem) ht hδ hζ hs).mp h1
  obtain ⟨ξ, -, hp⟩ := pair_mem_comp.mp hp
  obtain ⟨_, _, k', _, n, hn, r, hr, hu⟩ := hT.left _ hp
  exact ⟨n, hn, r, hr, (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hu).2).2⟩

/-- A set is finite if its power set in the model is finite. -/
private theorem finite_of_power {A P : ZFSet.{u}} (hA : A ∈ V)
    (hP : ∀ u ∈ V, u ∈ P ↔ u ⊆ A) (h : {u | u ∈ P}.Finite) : {z | z ∈ A}.Finite := by
  refine Set.Finite.of_finite_image (f := fun z ↦ ({z} : ZFSet.{u})) (h.subset ?_)
    fun _ _ _ _ h ↦ ZFSet.singleton_injective h
  rintro _ ⟨z, hz, rfl⟩
  exact (hP _ (singleton_mem (trans hA hz))).mpr fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hz

omit [TransitiveModel N] in
private theorem power_up {A P : ZFSet.{u}} (hA : A ∈ V) (hPV : P ∈ V)
    (hP : ∀ u ∈ V, u ∈ P ↔ u ⊆ A) (hf : {z | z ∈ A}.Finite) : ∀ u ∈ N, u ∈ P ↔ u ⊆ A := by
  refine fun u _ ↦ ⟨fun hu ↦ (hP u (trans hPV hu)).mp hu, fun hu ↦ (hP u ?_).mpr hu⟩
  obtain ⟨B, hB, h⟩ := finite_mem (V := V) (hf.subset fun _ h ↦ hu h) fun x hx ↦ trans hA (hu hx)
  rwa [show u = B from ZFSet.ext fun x ↦ (h x).symm]

omit [TransitiveModel N] in
/-- An extension keeps the sets with few members small. -/
theorem SmallAt.mono {T δ n k : ZFSet.{u}} (hVN : V ⊆ N) (hT : T ∈ V) (hk : k ∈ ZFSet.omega)
    (h : SmallAt V T δ n k) : SmallAt N T δ n k := by
  obtain ⟨W, hW, X, hX, Y, hY, h1, h2, h3, i, hi, hii⟩ := h
  have hYf : {u | u ∈ Y}.Finite := by
    have hs := size_le_of_injection ⟨i, hi, hii⟩
    exact Set.finite_of_encard_le_coe (hs.trans (finite_of_mem_omega hk).encard_eq_coe.le)
  have hXf := finite_of_power hX h3 hYf
  have hWf := finite_of_power hW h2 hXf
  refine ⟨W, hVN hW, X, hVN hX, Y, hVN hY, fun z _ ↦ ⟨fun hz ↦ (h1 z (trans hW hz)).mp hz,
    fun hz ↦ (h1 z ?_).mpr hz⟩, power_up hW hX h2 hWf, power_up hX hY h3 hXf, i, hVN hi, hii⟩
  exact oca_snd_mem_of_pair_mem (oca_snd_mem_of_pair_mem (trans hT hz))

/-- An extension without new sets of naturals keeps the correctness of a guess. -/
theorem IsCorrect.mono {o S T e B δ f x : ZFSet.{u}} (hVN : V ⊆ N)
    (hr : powersetIn N ZFSet.omega = powersetIn V ZFSet.omega) (hT : T ∈ V)
    (h : IsCorrect V ZFSet.omega o S T e B δ f x) :
    IsCorrect N ZFSet.omega o S T e B δ f x := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hy {y : ZFSet.{u}} (h : y ∈ N) (hs : y ⊆ ZFSet.omega) : y ∈ V :=
    ((mem_powersetIn hw).mp (hr ▸ (mem_powersetIn (hVN hw)).mpr ⟨h, hs⟩)).1
  have hz {y i z : ZFSet.{u}} (hi : i ∈ ZFSet.omega) (h : PartAt y i z) : z ∈ V :=
    trans (fins_mem (V := V)) (mem_fins hi h.1)
  have hA {k p y : ZFSet.{u}} :
      AdmitsAt V ZFSet.omega B k p y ↔ AdmitsAt N ZFSet.omega B k p y := by
    constructor
    · rintro h i hi z - c - hzi rfl
      exact h i hi z (hz hi hzi) _ (pair_mem (trans hw hi) (hz hi hzi)) hzi rfl
    · exact fun h i hi z hz c hc ↦ h i hi z (hVN hz) c (hVN hc)
  refine ⟨fun y hyN hr hex m hm ↦ ?_, fun y hyN hr n hn ↦ ?_, fun d hd hdδ ↦ ?_⟩
  · obtain ⟨k, hk, hmk, p, hp, h1, h2⟩ := h.event y (hy hyN hr.1) hr (fun k hk ↦ by
      obtain ⟨n, hn, r, hr, p, -, rfl, h⟩ := hex k hk
      exact ⟨n, hn, r, hr, _, pair_mem (trans hw hn) (trans hw hr), rfl, hA.mpr h⟩) m hm
    exact ⟨k, hk, hmk, p, hVN hp, h1, hA.mp h2⟩
  · obtain ⟨z, hz, h⟩ := h.part_mem y (hy hyN hr.1) hr n hn
    exact ⟨z, hVN hz, h⟩
  · obtain ⟨m, hm, h⟩ := h.narrow d hd hdδ
    refine ⟨m, hm, fun k hk hmk n hn r hr p _ he ht hkn ↦ ?_⟩
    exact (h k hk hmk n hn r hr p (he ▸ pair_mem (trans hw hn) (trans hw hr)) he ht hkn).mono
      hVN hT hk

/-- An extension without new sets of naturals keeps the relation between histories and guesses. -/
theorem GuessRel.mono {W : Set ZFSet.{u}} [TransitiveModel W] {A B δ t q a b ζ : ZFSet.{u}}
    (hVW : V ⊆ W) (hWN : W ⊆ N) (hr : powersetIn N ZFSet.omega = powersetIn W ZFSet.omega)
    (hT : IsGuessTable V A B) (hδ : δ ∈ W) (ht : t ∈ W) (hζ : ζ ∈ W)
    (h : GuessRel W δ t q a b ζ (envOfList [ZFSet.omega, aleph1In V, A, B])) :
    GuessRel N δ t q a b ζ (envOfList [ZFSet.omega, aleph1In V, A, B]) := by
  obtain ⟨s, hs, v, hv, h1, h2, h3⟩ := h
  have hA := hVW hT.left_mem
  have hB := hVW hT.right_mem
  exact ⟨s, hWN hs, v, hWN hv,
    (isComp_iff (hWN hA) (hWN ht) (hWN hδ) (hWN hζ) (hWN hs)).mpr
      ((isComp_iff hA ht hδ hζ hs).mp h1),
    (isComp_iff (hWN hB) (hWN ht) (hWN hδ) (hWN hζ) (hWN hv)).mpr
      ((isComp_iff hB ht hδ hζ hv).mp h2), h3.mono hWN hr hv⟩

/-- A first-order relation is definable with parameters. -/
theorem IsFirstOrder.definable {K : Relation.{u}} (hK : IsFirstOrder K) {ps : List ZFSet.{u}}
    (hps : ∀ p ∈ ps, p ∈ N) : Definable1 N fun z ↦ ∃ δ ∈ N, ∃ t ∈ N, ∃ q ∈ N, ∃ a ∈ N, ∃ b ∈ N,
      ∃ ζ ∈ N, z = ZFSet.pair δ (ZFSet.pair t (ZFSet.pair q (ZFSet.pair a (ZFSet.pair b ζ)))) ∧
        K N δ t q a b ζ (envOfList ps) := by
  -- The variables are four pairs, the six entries and the tuple.
  have hz := (((((PureDelta0.isPair.{u} 9 3 10).and (PureDelta0.isPair 8 2 3)).and
    (PureDelta0.isPair 7 1 2)).and (PureDelta0.isPair 6 0 1)).and (PureDelta0.isPair 5 4 0))
  have h := PureFormula.ex (.ex (.ex (.ex (.ex (.ex ((PureFormula.ex (.ex (.ex (.ex
    hz.toPureFormula)))).and (hK 5 4 3 2 1 0 7)))))))
  refine (h.toDefinable1 ps hps).of_iff fun ρ hρ ↦ exists_congr fun δ ↦ and_congr_right fun hδ ↦
    exists_congr fun t ↦ and_congr_right fun ht ↦ exists_congr fun q ↦ and_congr_right fun hq ↦
    exists_congr fun a ↦ and_congr_right fun ha ↦ exists_congr fun b ↦ and_congr_right fun hb ↦
    exists_congr fun ζ ↦ and_congr_right fun hζ ↦ and_congr_left fun _ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨u₃, -, u₂, -, u₁, -, u₀, -, ⟨⟨⟨h₁, h₂⟩, h₃⟩, h₄⟩, h₅⟩
    exact h₁.trans (congrArg _ (h₂.trans (congrArg _ (h₃.trans (congrArg _
      (h₄.trans (congrArg _ h₅)))))))
  · have h₀ := pair_mem hb hζ
    have h₁ := pair_mem ha h₀
    have h₂ := pair_mem hq h₁
    exact ⟨_, pair_mem ht h₂, _, h₂, _, h₁, _, h₀, ⟨⟨⟨h, rfl⟩, rfl⟩, rfl⟩, rfl⟩

/-- The tuple `z` satisfies the relation between histories, tasks and guesses. -/
@[expose] def TupleRel (W : Set ZFSet.{u}) (ps : List ZFSet.{u}) (z : ZFSet.{u}) : Prop :=
  ∃ δ ∈ W, ∃ t ∈ W, ∃ q ∈ W, ∃ a ∈ W, ∃ b ∈ W, ∃ ζ ∈ W,
    z = ZFSet.pair δ (ZFSet.pair t (ZFSet.pair q (ZFSet.pair a (ZFSet.pair b ζ)))) ∧
      GuessRel W δ t q a b ζ (envOfList ps)

theorem definable_tupleRel {A B : ZFSet.{u}} (hVN : V ⊆ N) (hT : IsGuessTable V A B) :
    Definable1 N (TupleRel N [ZFSet.omega, aleph1In V, A, B]) :=
  guessRel_isFirstOrder.definable (by
    intro p hp
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl
    exacts [omega_mem, hVN aleph1In_mem, hVN hT.left_mem, hVN hT.right_mem])

omit [TransitiveModel N] in
theorem tupleRel_iff {ps : List ZFSet.{u}} {δ t q a b ζ : ZFSet.{u}} (hδ : δ ∈ N) (ht : t ∈ N)
    (hq : q ∈ N) (ha : a ∈ N) (hb : b ∈ N) (hζ : ζ ∈ N) :
    TupleRel N ps (ZFSet.pair δ (ZFSet.pair t (ZFSet.pair q (ZFSet.pair a (ZFSet.pair b ζ))))) ↔
      GuessRel N δ t q a b ζ (envOfList ps) := by
  constructor
  · rintro ⟨_, -, _, -, _, -, _, -, _, -, _, -, h, hg⟩
    simp only [ZFSet.pair_inj] at h
    obtain ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩ := h
    exact hg
  · exact fun h ↦ ⟨δ, hδ, t, ht, q, hq, a, ha, b, hb, ζ, hζ, rfl, h⟩

end TopologyByExample.Forcing.Capturing
