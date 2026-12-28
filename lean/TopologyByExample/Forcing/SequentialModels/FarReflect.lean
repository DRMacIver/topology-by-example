/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Minimality
public import TopologyByExample.Forcing.SequentialModels.GuessedRelations
public import TopologyByExample.Forcing.SequentialModels.Restrict

/-!
# Free sequences in the last model of an iteration

Consider a countable support iteration of length `ω₂` over a model with `CH`, whose iterands satisfy
the isomorphism condition, and a sequence of names which anticipates the relations between sets of
natural numbers in the last model. Let `T` be a tree in the ground model which is closed under
merging and remains a Souslin tree in the last model and in the models of all stages.

Suppose that the iteration has the following property at each stage `α` whose countable subsets are
bounded. If the anticipated relation is a splitting relation of being far in the model of the stage
`α`, and has no free sequence in the extensions of this model by a branch of `T`, then it has a free
sequence in the last model. We show that in the last model every relation of being far
which splits all infinite subsets of some infinite set has free sequences in all extensions by a
branch of `T`. For, at a suitable stage the anticipated relation is the intersection of the
given relation with an intermediate model, and it is far and splitting there.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel MillerReflect ProperIteration StageReflect CoherentTree

/-- A free sequence of members of `p` is one of members of each larger set. -/
theorem IsFreeSequenceOn.mono_sets {T : Set ZFSet.{u}} {o p p' w R A B : ZFSet.{u}}
    (h : IsFreeSequenceOn T o p w R A B) (hp : p ⊆ p') : IsFreeSequenceOn T o p' w R A B := by
  have hf {A : ZFSet.{u}} (h : ZFSet.IsFunc o p A) : ZFSet.IsFunc o p' A := by
    refine ⟨fun z hz ↦ ?_, h.2⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (h.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hp hy⟩
  refine ⟨hf h.1, hf h.2.1, fun ξ hξ a _ b _ ha hb ↦ h.2.2.1 ξ hξ a
    (ZFSet.pair_mem_prod.mp (h.1.1 ha)).2 b (ZFSet.pair_mem_prod.mp (h.2.1.1 hb)).2 ha hb,
    fun η hη s hs t ht hs' ht' h1 h2 ↦ ?_⟩
  obtain ⟨n, hn, h3, h4⟩ := h.2.2.2 η hη s hs t ht hs' ht' h1 h2
  exact ⟨n, hn, fun ξ hξ ↦ let ⟨b, hb, h⟩ := h3 ξ hξ; ⟨b, hp hb, h⟩,
    fun ξ hξ ↦ let ⟨a, ha, h⟩ := h4 ξ hξ; ⟨a, hp ha, h⟩⟩

/-- A free sequence for a relation of a model is one for each larger relation of a larger model with
the same `ω₁`. -/
theorem HasFreeSequenceOver.lift {K K' L L' : Set ZFSet.{u}} [TransitiveModel K]
    [TransitiveModel K'] [TransitiveModel L] {R R' : ZFSet.{u}}
    (h : HasFreeSequenceOver K L R) (hK : K ⊆ K')
    (hKL : K ⊆ L) (hL : L ⊆ L') (h1 : aleph1In K' = aleph1In K) (hR : R ⊆ R') :
    HasFreeSequenceOver K' L' R' := by
  obtain ⟨A, hA, B, hB, h⟩ := h.mono hKL hL hR
  refine ⟨A, hA, B, hB, h1.symm ▸ h.mono_sets fun a ha ↦ ?_⟩
  obtain ⟨ha, hs⟩ := (mem_powersetIn omega_mem).mp ha
  exact (mem_powersetIn omega_mem).mpr ⟨hK ha, hs⟩

/-- To find free sequences for all splitting relations of being far it is enough to consider
relations which only contain pairs of sets of natural numbers. -/
theorem splittingFarHasFreeSequenceIn_of_subset {N : Set ZFSet.{u}} [TransitiveModel N]
    (h : ∀ R ∈ N, R ⊆ ZFSet.prod (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) →
      IsFarOn ZFSet.omega (powersetIn N ZFSet.omega) R →
        IsSplittingFarOn ZFSet.omega (powersetIn N ZFSet.omega) R → HasFreeSequenceOver N N R) :
    SplittingFarHasFreeSequenceIn N := by
  intro R₀ hR₀ hF₀ hsp₀
  let P := powersetIn N ZFSet.omega
  have hP : P ∈ N := powersetIn_mem omega_mem
  let R := R₀ ∩ ZFSet.prod P P
  have hR : R ∈ N := inter_mem hR₀ (prod_mem hP hP)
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
  exact (h R hR (fun z hz ↦ (ZFSet.mem_inter.mp hz).2) hF hsp).mono (fun _ h ↦ h) (fun _ h ↦ h)
    fun z hz ↦ (ZFSet.mem_inter.mp hz).1

namespace StageReflect

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  (hG : IsGeneric (full S) G)

/-- The model of a stage has the same `ω₁` as the last model. -/
theorem stage_aleph1In_eq_of_proper (hp : CSIterAllProper M S) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) :
    aleph1In (finalModel hG).carrier = aleph1In (stage hG hα).carrier :=
  (iter_aleph1 hp _ hG).trans (iter_aleph1 hp _ (generic_upTo hG hα)).symm

@[inherit_doc stage_aleph1In_eq_of_proper]
theorem stage_aleph1In_eq (hAll : AllPic S) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    aleph1In (finalModel hG).carrier = aleph1In (stage hG hα).carrier :=
  stage_aleph1In_eq_of_proper hG hAll.proper hα

/-- **Reflection of an increasing test.** An increasing definable test which is satisfied for each
set of natural numbers of the last model at some stage is satisfied by one stage for all sets of
natural numbers of an intermediate model. -/
theorem exists_bound_reals (hAll : CHStages S)
    {T : ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable2 (finalModel hG).carrier T)
    (hm : ∀ a, ∀ y y' : ZFSet.{u}, y ⊆ y' → T a y → T a y')
    (h : ∀ a ∈ powersetIn (finalModel hG).carrier ZFSet.omega, ∃ y ∈ aleph2In M.carrier, T a y)
    {ρ : ZFSet.{u}} (hρ : ρ ∈ aleph2In M.carrier) :
    ∃ y ∈ aleph2In M.carrier, ∀ a ∈ powersetIn (finalModel hG).carrier ZFSet.omega,
      Appears S G ZFSet.omega a ρ → T a y := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hA : powersetIn (stage hG hρ).carrier ZFSet.omega ∈ (finalModel hG).carrier :=
    stage_subset hG hρ (powersetIn_mem omega_mem)
  obtain ⟨y, hy, h'⟩ := exists_common_of_mono (ground_subset hG aleph2In_mem)
    (regular_of_chStages hG hAll) (first_lt_of_chStages hG hAll) hA
    (small_of_chStages hG hAll hρ hω (hasInjectionIn_refl hω)) hd
    (fun a _ y _ y' _ hyy ↦ hm a y y' hyy) fun a ha ↦ by
      obtain ⟨ha, hs⟩ := (mem_powersetIn omega_mem).mp ha
      exact h a ((mem_powersetIn omega_mem).mpr ⟨stage_subset hG hρ ha, hs⟩)
  refine ⟨y, hy, fun a ha h'' ↦ h' a ?_⟩
  have hs := ((mem_powersetIn omega_mem).mp ha).2
  exact (mem_powersetIn omega_mem).mpr ⟨(appears_iff hG hρ hω hs).mp h'', hs⟩

/-- **Reflection of splitting relations.** Let `R` be a splitting relation of being far in the last
model. Suppose that for each increasing definable test there is a stage with the property `C` which
is closed under the test. Then there is a stage with the property `C` such that the restriction of
`R` to the model of the stage is a splitting relation of being far there. -/
theorem exists_stage_far_of_closed (hAll : CHStages S) {R : ZFSet.{u}}
    (hR : R ∈ (finalModel hG).carrier)
    (hF : IsFarOn ZFSet.omega (powersetIn (finalModel hG).carrier ZFSet.omega) R)
    (hsp : IsSplittingFarOn ZFSet.omega (powersetIn (finalModel hG).carrier ZFSet.omega) R)
    {C : ∀ α, α ∈ aleph2In M.carrier → Prop}
    (hC : ∀ Q : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 (finalModel hG).carrier Q →
      (∀ x ∈ aleph2In M.carrier, ∃ y ∈ aleph2In M.carrier, Q x y) →
      (∀ x ∈ aleph2In M.carrier, ∀ y ∈ aleph2In M.carrier, ∀ z ∈ aleph2In M.carrier,
        y ⊆ z → Q x y → Q x z) →
      ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded (finalModel hG).carrier α ∧
        (∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ Q γ α) ∧ C α hα) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded (finalModel hG).carrier α ∧ C α hα ∧
      ∀ R', (∀ z, z ∈ R' ↔ z ∈ R ∧ z ∈ (stage hG hα).carrier) →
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
    appears_of_chStages hG hAll hω (hasInjectionIn_refl hω) h h'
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
    refine exists_bound_reals hG hAll (T := fun a y ↦ a ∈ P → ∀ b ∈ P, A b ρ → T₁ a b y)
      (by zfdef [hA, hT₁]) (fun a y y' h h' ha b hb hbρ ↦ hm₁ a b y y' h (h' ha b hb hbρ))
      (fun a ha ↦ ?_) hρ |>.imp fun y h ↦ ⟨h.1, fun a ha haρ ↦ h.2 a ha haρ ha⟩
    have haN := trans hP ha
    obtain ⟨y, hy, h⟩ := exists_bound_reals hG hAll (T := T₁ a) (by zfdef [hT₁]) (hm₁ a)
      (he₁ a ha) hρ
    exact ⟨y, hy, fun _ ↦ h⟩
  have hQ₂ (ρ) (hρ : ρ ∈ κ) : ∃ y ∈ κ, Q₂ ρ y := exists_bound_reals hG hAll hT₂ hm₂ he₂ hρ
  obtain ⟨α, hα, hαb, hαc, hαC⟩ := hC (fun ρ y ↦ Q₁ ρ y ∧ Q₂ ρ y)
    (by unfold Q₁ Q₂; zfdef [hA, hT₁, hT₂])
    (fun ρ hρ ↦ exists_and_of_mono hκo
      (fun y _ y' _ h h' a ha haρ b hb hbρ ↦ hm₁ a b y y' h (h' a ha haρ b hb hbρ))
      (fun y _ y' _ h h' c hc hcρ ↦ hm₂ c y y' h (h' c hc hcρ)) (hQ₁ ρ hρ) (hQ₂ ρ hρ))
    fun ρ _ y _ y' _ h h' ↦ ⟨fun a ha haρ b hb hbρ ↦ hm₁ a b y y' h (h'.1 a ha haρ b hb hbρ),
      fun c hc hcρ ↦ hm₂ c y y' h (h'.2 c hc hcρ)⟩
  refine ⟨α, hα, hαb, hαC, fun R' hαR ↦ ?_⟩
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

/-- **A splitting relation of the last model is a splitting relation of some intermediate model**,
and it is anticipated there. -/
theorem exists_stage_far (hAll : CHStages S) {ν : ZFSet.{u}}
    (hν : Anticipates hG ν) {R : ZFSet.{u}} (hR : R ∈ (finalModel hG).carrier)
    (hRs : R ⊆ ZFSet.prod (powersetIn (finalModel hG).carrier ZFSet.omega)
      (powersetIn (finalModel hG).carrier ZFSet.omega))
    (hF : IsFarOn ZFSet.omega (powersetIn (finalModel hG).carrier ZFSet.omega) R)
    (hsp : IsSplittingFarOn ZFSet.omega (powersetIn (finalModel hG).carrier ZFSet.omega) R) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded (finalModel hG).carrier α ∧
      let R' := decodeRel (stage hG hα).carrier α (val (upTo (S := S) α G) (apply ν α))
      R' ⊆ R ∧ IsFarOn ZFSet.omega (powersetIn (stage hG hα).carrier ZFSet.omega) R' ∧
        IsSplittingFarOn ZFSet.omega (powersetIn (stage hG hα).carrier ZFSet.omega) R' := by
  obtain ⟨α, hα, hαb, hαR, h⟩ := exists_stage_far_of_closed hG hAll hR hF hsp (hν R hR hRs)
  exact ⟨α, hα, hαb, fun z hz ↦ ((hαR z).mp hz).1, h _ hαR⟩

/-- **Free sequences in the last model.** Suppose that each anticipated splitting relation without
free sequences in the extensions by a branch of the tree receives a free sequence later in the
iteration. Then in the last model every relation of being far which splits all infinite
subsets of some infinite set has free sequences in all extensions by a branch of the tree. -/
theorem farSequencesOverTree_finalModel (hAll : AllPic S) (hCH : CHIn M.carrier) {T ν : ZFSet.{u}}
    (hTM : T ∈ M.carrier) (hTs : IsBinarySouslinTreeIn M.carrier T)
    (hm : ClosedUnderMerging M.carrier T)
    (hTst : ∀ α (hα : α ∈ aleph2In M.carrier), IsBinarySouslinTreeIn (stage hG hα).carrier T)
    (hTN : IsBinarySouslinTreeIn (finalModel hG).carrier T) (hν : Anticipates hG ν)
    (hνc : ∀ α (hα : α ∈ aleph2In M.carrier),
      apply ν α ∈ codes (poset (S := S) hα) (triples M.carrier))
    (hstep : ∀ α (hα : α ∈ aleph2In M.carrier), CountablyBounded (finalModel hG).carrier α →
      let R := decodeRel (stage hG hα).carrier α (val (upTo (S := S) α G) (apply ν α))
      IsFarOn ZFSet.omega (powersetIn (stage hG hα).carrier ZFSet.omega) R →
      IsSplittingFarOn ZFSet.omega (powersetIn (stage hG hα).carrier ZFSet.omega) R →
      (∀ b (hb : IsGeneric (souslinTreePoset T (ground_stage hG hα hTM) (hTst α hα)) b),
        ¬ HasFreeSequenceOver (stage hG hα).carrier ((stage hG hα).extend _ hb).carrier R) →
      HasFreeSequenceOver (stage hG hα).carrier (finalModel hG).carrier R) :
    FarSequencesOverTree (finalModel hG) (ground_subset hG hTM) hTN := by
  refine farSequencesOverTree_of_splitting _ _ _ fun R hR hRs hF hsp b hb ↦ ?_
  obtain ⟨α, hα, hαb, hsub, hF', hsp'⟩ := exists_stage_far hG (hAll.chStages hCH) hν hR hRs hF hsp
  let V := stage hG hα
  let N := finalModel hG
  let R' := decodeRel V.carrier α (val (upTo (S := S) α G) (apply ν α))
  have hVN : V.carrier ⊆ N.carrier := stage_subset hG hα
  have hNb : N.carrier ⊆ (N.extend _ hb).carrier := subset_genericExtension _ hb.one_mem
  have h1 : aleph1In N.carrier = aleph1In V.carrier := stage_aleph1In_eq hG hAll hα
  have hTV : T ∈ V.carrier := ground_stage hG hα hTM
  let PV := souslinTreePoset T hTV (hTst α hα)
  have hZ : triples M.carrier ∈ M.carrier :=
    prod_mem aleph2In_mem (prod_mem aleph2In_mem aleph2In_mem)
  have hR' : R' ∈ V.carrier := decodeRel_mem (ground_stage hG hα (trans aleph2In_mem hα))
    ⟨_, trans (codes_mem _ hZ) (hνc α hα), code_name _ hZ (hνc α hα), rfl⟩
  by_cases hfree : ∃ d, ∃ hd : IsGeneric PV d,
      HasFreeSequenceOver V.carrier (V.extend _ hd).carrier R'
  · obtain ⟨d, hd, h⟩ := hfree
    -- The given branch is also generic over the model of the stage.
    have hbr := isBranch_of_isGeneric (ground_subset hG hTM) hTN hb
    have hbV : IsGeneric PV b :=
      IsBranch.isGeneric hTV (hTst α hα) ⟨hbr.subset, hbr.chain, hbr.down, h1 ▸ hbr.cofinal⟩
    have hm' : ClosedUnderMerging V.carrier T := hm.mono hTM hTs
      (proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert_of_mem _ hα))
        (generic_upTo hG hα))
    have h' := h.all_branches V hTV (hTst α hα) hm' hR' hd hbV
    refine h'.lift hVN (subset_genericExtension _ hbV.one_mem) ?_ h1 hsub
    exact genericExtension_subset_of_mem PV hbV.subset (N := (N.extend _ hb).carrier)
      (hVN.trans hNb) (genericSet_mem_genericExtension _ hb.toIsFilter)
  · push Not at hfree
    exact (hstep α hα hαb hF' hsp' hfree).lift hVN hVN hNb h1 hsub

/-- **The step with the Souslin tree after the iteration.** If in addition the tower number is not
`ℵ₁` in the last model, then in each extension of the last model by a branch of the tree every
splitting relation of being far has a free sequence of length `ω₁`. -/
theorem splittingFarHasFreeSequenceIn_of_step (hAll : AllPic S) (hCH : CHIn M.carrier)
    {T ν : ZFSet.{u}} (hTM : T ∈ M.carrier) (hTs : IsBinarySouslinTreeIn M.carrier T)
    (hm : ClosedUnderMerging M.carrier T)
    (hTst : ∀ α (hα : α ∈ aleph2In M.carrier), IsBinarySouslinTreeIn (stage hG hα).carrier T)
    (hTN : IsBinarySouslinTreeIn (finalModel hG).carrier T) (hν : Anticipates hG ν)
    (hνc : ∀ α (hα : α ∈ aleph2In M.carrier),
      apply ν α ∈ codes (poset (S := S) hα) (triples M.carrier))
    (hstep : ∀ α (hα : α ∈ aleph2In M.carrier), CountablyBounded (finalModel hG).carrier α →
      let R := decodeRel (stage hG hα).carrier α (val (upTo (S := S) α G) (apply ν α))
      IsFarOn ZFSet.omega (powersetIn (stage hG hα).carrier ZFSet.omega) R →
      IsSplittingFarOn ZFSet.omega (powersetIn (stage hG hα).carrier ZFSet.omega) R →
      (∀ b (hb : IsGeneric (souslinTreePoset T (ground_stage hG hα hTM) (hTst α hα)) b),
        ¬ HasFreeSequenceOver (stage hG hα).carrier ((stage hG hα).extend _ hb).carrier R) →
      HasFreeSequenceOver (stage hG hα).carrier (finalModel hG).carrier R)
    (ht : ¬ TowerNumberEqAleph1In (finalModel hG).carrier) {b : Set ZFSet.{u}}
    (hb : IsGeneric (souslinTreePoset T (ground_subset hG hTM) hTN) b) :
    SplittingFarHasFreeSequenceIn ((finalModel hG).extend _ hb).carrier :=
  splittingFarHasFreeSequenceIn_extend _ _ _ ht
    (farSequencesOverTree_finalModel hG hAll hCH hTM hTs hm hTst hTN hν hνc hstep) hb

end StageReflect

end TopologyByExample.Forcing
