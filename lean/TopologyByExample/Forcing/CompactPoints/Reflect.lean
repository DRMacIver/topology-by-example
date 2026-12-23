/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.FarReflect
public import TopologyByExample.Forcing.CompactPoints.Code
public import TopologyByExample.Forcing.CompactPoints.Internal
import TopologyByExample.Forcing.CoherentTree.Truth

/-!
# Sequentially compact families of points in intermediate models

We consider an iteration of length `ω₂` with countable supports, and in the last model a relation
`R` of being far, a sequentially compact family `F` of ultrafilters and an ultrafilter `z` which
does not give the same point as a member of the family. The three sets are described by one relation
between sets of natural numbers. We show that at some stage `α` whose countable subsets are bounded
the anticipated relation describes the restrictions of `R`, `F` and `z` to the model of the stage
`α`, and that these restrictions have the same properties there. For this the stage has to be
closed under the choice of four witnesses: a set between two far sets, an index for each natural
number, a subsequence and an index of its limit for each sequence of indices, and for each index
two far sets which separate its ultrafilter from `z`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel MillerReflect ProperIteration StageReflect CoherentTree

/-- In the model `V` the relation `R` is one of being far, `F` is a sequentially compact family of
ultrafilters, and the ultrafilter `z` does not give a point of the family. -/
structure IsCounterexample (V : Set ZFSet.{u}) [TransitiveModel V] (R F z : ZFSet.{u}) : Prop where
  /-- The relation is one of being far. -/
  far : IsFarOn ZFSet.omega (powersetIn V ZFSet.omega) R
  /-- The family consists of ultrafilters. -/
  ultra : ∀ x ∈ powersetIn V ZFSet.omega,
    IsUltraOn ZFSet.omega (powersetIn V ZFSet.omega) fun A ↦ ZFSet.pair x A ∈ F
  /-- The family is sequentially compact. -/
  family : IsSeqCompactFamilyOn V ZFSet.omega (powersetIn V ZFSet.omega) R F
  /-- The set `z` is an ultrafilter. -/
  ultra_point : IsUltraOn ZFSet.omega (powersetIn V ZFSet.omega) (· ∈ z)
  /-- It does not give a point of the family. -/
  not_point : ¬ IsPointOn (powersetIn V ZFSet.omega) R F z

/-- The model satisfies the principle on sequentially compact families if each counterexample
has a free sequence. -/
theorem seqCompactPointsFullIn_of_counterexample {V : Set ZFSet.{u}} [TransitiveModel V]
    (h : ∀ R ∈ V, ∀ F ∈ V, ∀ z ∈ V, IsCounterexample V R F z → HasFreeSequenceOver V V R) :
    SeqCompactPointsFullIn V := fun R hR hf F hF hu hs z hz hzu ↦
  or_iff_not_imp_left.mpr fun hp ↦ h R hR F hF z hz ⟨hf, hu, hs, hzu, hp⟩

private theorem isUltraOn_restrict {w p p' : ZFSet.{u}} {U U' : ZFSet.{u} → Prop}
    (h : IsUltraOn w p U) (hp : p' ⊆ p) (hU : ∀ A ∈ p', U' A ↔ U A) : IsUltraOn w p' U' := by
  refine ⟨fun A hA B hB hs hUA ↦ (hU B hB).mpr (h.1 A (hp hA) B (hp hB) hs ((hU A hA).mp hUA)),
    fun A hA B hB C hC he hUA hUB ↦ (hU C hC).mpr (h.2.1 A (hp hA) B (hp hB) C (hp hC) he
      ((hU A hA).mp hUA) ((hU B hB).mp hUB)), fun A hA B hB he ↦ ?_⟩
  rw [hU A hA, hU B hB]
  exact h.2.2 A (hp hA) B (hp hB) he

private theorem subset_of_mem_succ {γ δ x : ZFSet.{u}} (hγ : γ.IsOrdinal) (hδ : δ ∈ γ)
    (h : x ∈ insert δ δ) : x ⊆ γ := by
  rcases ZFSet.mem_insert_iff.mp h with rfl | h
  · exact hγ.isTransitive _ hδ
  · exact hγ.isTransitive _ (hγ.isTransitive _ hδ h)

private theorem isFarOn_restrict {w p p' R R' : ZFSet.{u}} (h : IsFarOn w p R) (hup : p' ⊆ p)
    (hR : ∀ a ∈ p', ∀ b ∈ p', ZFSet.pair a b ∈ R' ↔ ZFSet.pair a b ∈ R)
    (hb : ∀ a ∈ p', ∀ b ∈ p', ZFSet.pair a b ∈ R' → ∃ C ∈ p', ZFSet.pair a C ∈ R' ∧
      ∃ D ∈ p', (∀ n ∈ w, n ∈ D ↔ n ∉ C) ∧ ZFSet.pair D b ∈ R') : IsFarOn w p' R' := by
  obtain ⟨h1, h2, h3, h4, -⟩ := h
  exact ⟨fun a ha b hb h ↦ (hR b hb a ha).mpr (h1 a (hup ha) b (hup hb) ((hR a ha b hb).mp h)),
    fun a ha b hb h ↦ h2 a (hup ha) b (hup hb) ((hR a ha b hb).mp h),
    fun a ha a' ha' b hb haa h ↦ (hR a ha b hb).mpr
      (h3 a (hup ha) a' (hup ha') b (hup hb) haa ((hR a' ha' b hb).mp h)),
    fun a ha a' ha' b hb c hc he h h' ↦ (hR c hc b hb).mpr (h4 a (hup ha) a' (hup ha') b (hup hb) c
      (hup hc) he ((hR a ha b hb).mp h) ((hR a' ha' b hb).mp h')), hb⟩

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  (hG : IsGeneric (full S) G)

/-- **Reflection of an increasing test.** An increasing definable test which is satisfied for each
subset of a countable set of the ground model at some stage is satisfied by one stage for all those
subsets which belong to an intermediate model. -/
theorem exists_bound_sets (hAll : AllPic S) (hCH : CHIn M.carrier) {Z : ZFSet.{u}}
    (hZ : Z ∈ M.carrier) (hZc : IsCountableIn M.carrier Z) {T : ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable2 (finalModel hG).carrier T)
    (hm : ∀ a, ∀ y y' : ZFSet.{u}, y ⊆ y' → T a y → T a y')
    (h : ∀ a ∈ powersetIn (finalModel hG).carrier Z, ∃ y ∈ aleph2In M.carrier, T a y)
    {ρ : ZFSet.{u}} (hρ : ρ ∈ aleph2In M.carrier) :
    ∃ y ∈ aleph2In M.carrier, ∀ a ∈ powersetIn (finalModel hG).carrier Z,
      Appears S G Z a ρ → T a y := by
  have hZs : Z ∈ (stage hG hρ).carrier := ground_stage hG hρ hZ
  have hZN := ground_subset hG hZ
  have hA : powersetIn (stage hG hρ).carrier Z ∈ (finalModel hG).carrier :=
    stage_subset hG hρ (powersetIn_mem hZs)
  obtain ⟨y, hy, h'⟩ := exists_common_of_mono (ground_subset hG aleph2In_mem) (regular hG hAll hCH)
    (first_lt hG hAll hCH) hA (small hG hAll hCH hρ hZ hZc) hd
    (fun a _ y _ y' _ hyy ↦ hm a y y' hyy) fun a ha ↦ by
      obtain ⟨ha, hs⟩ := (mem_powersetIn hZs).mp ha
      exact h a ((mem_powersetIn hZN).mpr ⟨stage_subset hG hρ ha, hs⟩)
  refine ⟨y, hy, fun a ha h'' ↦ h' a ?_⟩
  have hs := ((mem_powersetIn hZN).mp ha).2
  exact (mem_powersetIn hZs).mpr ⟨(appears_iff hG hρ hZ hs).mp h'', hs⟩

/-- For each increasing definable test there is a stage which is closed under it, such that the
countable subsets of the stage are bounded and the part of `X` which belongs to the model of the
stage `α` is a set `C` with `D α C`. -/
@[expose] def Reflects (X : ZFSet.{u}) (D : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ Q : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 (finalModel hG).carrier Q →
    (∀ x ∈ aleph2In M.carrier, ∃ y ∈ aleph2In M.carrier, Q x y) →
    (∀ x ∈ aleph2In M.carrier, ∀ y ∈ aleph2In M.carrier, ∀ z ∈ aleph2In M.carrier,
      y ⊆ z → Q x y → Q x z) →
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded (finalModel hG).carrier α ∧
      (∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ Q γ α) ∧
        ∃ C, D α C ∧ ∀ w, w ∈ C ↔ w ∈ X ∧ w ∈ (stage hG hα).carrier

/-- **A counterexample of the last model is a counterexample in some intermediate model**, if the
relation which describes it is reflected. -/
theorem exists_stage_points_of (hAll : AllPic S) (hCH : CHIn M.carrier) {R F z : ZFSet.{u}}
    (h : IsCounterexample (finalModel hG).carrier R F z) {D : ZFSet.{u} → ZFSet.{u} → Prop}
    (hν : Reflects hG (codeRel (powersetIn (finalModel hG).carrier ZFSet.omega) R F z) D)
    (hR : R ∈ (finalModel hG).carrier) (hF : F ∈ (finalModel hG).carrier)
    (hz : z ∈ (finalModel hG).carrier) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded (finalModel hG).carrier α ∧
      ∃ C, D α C ∧ let p := powersetIn (stage hG hα).carrier ZFSet.omega
        relOf p C ⊆ R ∧
          IsCounterexample (stage hG hα).carrier (relOf p C) (famOf p C) (ultOf p C) := by
  let N := (finalModel hG).carrier
  let κ := aleph2In M.carrier
  have hκo : ZFSet.IsOrdinal κ := isOrdinal_aleph2In
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  have hωc : IsCountableIn M.carrier ZFSet.omega := hasInjectionIn_refl hω
  have hω2 : ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∈ M.carrier := prod_mem hω hω
  have hω2N : ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∈ N := prod_mem hωN hωN
  have hω2c : IsCountableIn M.carrier (ZFSet.prod ZFSet.omega ZFSet.omega) :=
    isCountableIn_prod hω hω hωc hωc
  let P := powersetIn N ZFSet.omega
  have hP : P ∈ N := powersetIn_mem hωN
  let P₂ := powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hP₂ : P₂ ∈ N := powersetIn_mem hω2N
  let A (x β : ZFSet.{u}) := Appears S G ZFSet.omega x β
  let A₂ (x β : ZFSet.{u}) := Appears S G (ZFSet.prod ZFSet.omega ZFSet.omega) x β
  have hA : Definable2 N A := appears_def hG hω
  have hA₂ : Definable2 N A₂ := appears_def hG hω2
  have hAm {x β β' : ZFSet.{u}} (h : β ⊆ β') (h' : A x β) : A x β' := Appears.mono h' h
  have hAe {x : ZFSet.{u}} (hx : x ∈ P) : ∃ β ∈ κ, A x β :=
    let ⟨h, h'⟩ := (mem_powersetIn hωN).mp hx
    appears hG hAll hCH hω hωc h h'
  -- Two sets appear at a common stage.
  have hAe₂ {x x' : ZFSet.{u}} (hx : x ∈ P) (hx' : x' ∈ P) : ∃ β ∈ κ, A x β ∧ A x' β :=
    exists_and_of_mono hκo (fun y _ y' _ h h' ↦ hAm h h') (fun y _ y' _ h h' ↦ hAm h h') (hAe hx)
      (hAe hx')
  -- The witnesses for the four properties.
  let T₁ (a b y : ZFSet.{u}) := ZFSet.pair a b ∈ R → ∃ C ∈ P, A C y ∧ ZFSet.pair a C ∈ R ∧
    ∃ D ∈ P, (∀ n ∈ ZFSet.omega, n ∈ D ↔ n ∉ C) ∧ ZFSet.pair D b ∈ R
  let T₂ (n y : ZFSet.{u}) := n ∈ ZFSet.omega → ∃ x ∈ P, A x y ∧ ∀ a ∈ P, ∀ b ∈ P,
    ZFSet.pair a b ∈ R → n ∈ a → ZFSet.pair x b ∉ F
  let T₃ (s y : ZFSet.{u}) := ∃ c ∈ P, ∃ x ∈ P, (A c y ∧ A x y) ∧ (∀ k ∈ ZFSet.omega, ∃ n ∈ c,
    k ∈ n) ∧ ∀ a ∈ P, ∀ b ∈ P, ZFSet.pair a b ∈ R → ZFSet.pair x a ∈ F → ∃ k ∈ ZFSet.omega,
      ∀ n ∈ c, k ∈ n → ∀ t ∈ P, (∀ m ∈ ZFSet.omega, m ∈ t ↔ ZFSet.pair n m ∈ s) →
        ZFSet.pair t b ∉ F
  let T₄ (x y : ZFSet.{u}) := ∃ a ∈ P, ∃ b ∈ P, (A a y ∧ A b y) ∧ ZFSet.pair a b ∈ R ∧ a ∈ z ∧
    ZFSet.pair x b ∈ F
  have hT₁ : Definable3 N T₁ := by zfdef [hA]
  have hT₂ : Definable2 N T₂ := by zfdef [hA]
  have hT₃ : Definable2 N T₃ := by zfdef [hA]
  have hT₄ : Definable2 N T₄ := by zfdef [hA]
  have hm₁ (a b y y' : ZFSet.{u}) (h : y ⊆ y') (h' : T₁ a b y) : T₁ a b y' := fun hab ↦
    let ⟨C, hC, hCy, h'⟩ := h' hab; ⟨C, hC, hAm h hCy, h'⟩
  have hm₂ (n y y' : ZFSet.{u}) (h : y ⊆ y') (h' : T₂ n y) : T₂ n y' := fun hn ↦
    let ⟨x, hx, hxy, h'⟩ := h' hn; ⟨x, hx, hAm h hxy, h'⟩
  have hm₃ (s y y' : ZFSet.{u}) (h : y ⊆ y') (h' : T₃ s y) : T₃ s y' :=
    let ⟨c, hc, x, hx, ⟨h1, h2⟩, h'⟩ := h'; ⟨c, hc, x, hx, ⟨hAm h h1, hAm h h2⟩, h'⟩
  have hm₄ (x y y' : ZFSet.{u}) (h : y ⊆ y') (h' : T₄ x y) : T₄ x y' :=
    let ⟨a, ha, b, hb, ⟨h1, h2⟩, h'⟩ := h'; ⟨a, ha, b, hb, ⟨hAm h h1, hAm h h2⟩, h'⟩
  have he₁ (a) (ha : a ∈ P) (b) (hb : b ∈ P) : ∃ y ∈ κ, T₁ a b y := by
    by_cases hab : ZFSet.pair a b ∈ R
    · obtain ⟨C, hC, h⟩ := h.far.2.2.2.2 a ha b hb hab
      obtain ⟨y, hy, hCy⟩ := hAe hC
      exact ⟨y, hy, fun _ ↦ ⟨C, hC, hCy, h⟩⟩
    · obtain ⟨y, hy, -⟩ := hAe ha
      exact ⟨y, hy, fun h ↦ (hab h).elim⟩
  have he₂ (n) (hn : n ∈ P) : ∃ y ∈ κ, T₂ n y := by
    by_cases hnω : n ∈ ZFSet.omega
    · obtain ⟨x, hx, h⟩ := h.family.1 n hnω
      obtain ⟨y, hy, hxy⟩ := hAe hx
      exact ⟨y, hy, fun _ ↦ ⟨x, hx, hxy, h⟩⟩
    · obtain ⟨y, hy, -⟩ := hAe hn
      exact ⟨y, hy, fun h ↦ (hnω h).elim⟩
  have he₃ (s) (hs : s ∈ P₂) : ∃ y ∈ κ, T₃ s y := by
    obtain ⟨c, hc, hcu, x, hx, h⟩ := h.family.2 s (trans hP₂ hs)
    obtain ⟨y, hy, h'⟩ := hAe₂ hc hx
    exact ⟨y, hy, c, hc, x, hx, h', hcu, h⟩
  have he₄ (x) (hx : x ∈ P) : ∃ y ∈ κ, T₄ x y := by
    have h := h.not_point
    unfold IsPointOn at h
    push Not at h
    obtain ⟨a, ha, b, hb, hab, haz, hxb⟩ := h x hx
    obtain ⟨y, hy, h'⟩ := hAe₂ ha hb
    exact ⟨y, hy, a, ha, b, hb, h', hab, haz, hxb⟩
  let Q₁ (ρ y : ZFSet.{u}) := ∀ a ∈ P, A a ρ → ∀ b ∈ P, A b ρ → T₁ a b y
  let Q₂ (ρ y : ZFSet.{u}) := ∀ n ∈ P, A n ρ → T₂ n y
  let Q₃ (ρ y : ZFSet.{u}) := ∀ s ∈ P₂, A₂ s ρ → T₃ s y
  let Q₄ (ρ y : ZFSet.{u}) := ∀ x ∈ P, A x ρ → T₄ x y
  have hn₁ (ρ y y') (h : y ⊆ y') (h' : Q₁ ρ y) : Q₁ ρ y' :=
    fun a ha haρ b hb hbρ ↦ hm₁ a b y y' h (h' a ha haρ b hb hbρ)
  have hn₂ (ρ y y') (h : y ⊆ y') (h' : Q₂ ρ y) : Q₂ ρ y' :=
    fun a ha haρ ↦ hm₂ a y y' h (h' a ha haρ)
  have hn₃ (ρ y y') (h : y ⊆ y') (h' : Q₃ ρ y) : Q₃ ρ y' :=
    fun a ha haρ ↦ hm₃ a y y' h (h' a ha haρ)
  have hn₄ (ρ y y') (h : y ⊆ y') (h' : Q₄ ρ y) : Q₄ ρ y' :=
    fun a ha haρ ↦ hm₄ a y y' h (h' a ha haρ)
  have hQ₁ (ρ) (hρ : ρ ∈ κ) : ∃ y ∈ κ, Q₁ ρ y := by
    have hρN : ρ ∈ N := ground_subset hG (trans aleph2In_mem hρ)
    refine exists_bound_sets hG hAll hCH hω hωc
      (T := fun a y ↦ a ∈ P → ∀ b ∈ P, A b ρ → T₁ a b y)
      (by zfdef [hA, hT₁]) (fun a y y' h h' ha b hb hbρ ↦ hm₁ a b y y' h (h' ha b hb hbρ))
      (fun a ha ↦ ?_) hρ |>.imp fun y h ↦ ⟨h.1, fun a ha haρ ↦ h.2 a ha haρ ha⟩
    have haN := trans hP ha
    obtain ⟨y, hy, h⟩ := exists_bound_sets hG hAll hCH hω hωc (T := T₁ a) (by zfdef [hT₁]) (hm₁ a)
      (he₁ a ha) hρ
    exact ⟨y, hy, fun _ ↦ h⟩
  have hQ (ρ) (hρ : ρ ∈ κ) : ∃ y ∈ κ, (Q₁ ρ y ∧ Q₂ ρ y) ∧ Q₃ ρ y ∧ Q₄ ρ y :=
    exists_and_of_mono hκo
      (fun y _ y' _ h h' ↦ ⟨hn₁ ρ y y' h h'.1, hn₂ ρ y y' h h'.2⟩)
      (fun y _ y' _ h h' ↦ ⟨hn₃ ρ y y' h h'.1, hn₄ ρ y y' h h'.2⟩)
      (exists_and_of_mono hκo (fun y _ y' _ h h' ↦ hn₁ ρ y y' h h')
        (fun y _ y' _ h h' ↦ hn₂ ρ y y' h h') (hQ₁ ρ hρ)
        (exists_bound_sets hG hAll hCH hω hωc hT₂ hm₂ he₂ hρ))
      (exists_and_of_mono hκo (fun y _ y' _ h h' ↦ hn₃ ρ y y' h h')
        (fun y _ y' _ h h' ↦ hn₄ ρ y y' h h')
        (exists_bound_sets hG hAll hCH hω2 hω2c hT₃ hm₃ he₃ hρ)
        (exists_bound_sets hG hAll hCH hω hωc hT₄ hm₄ he₄ hρ))
  obtain ⟨α, hα, hαb, hαc, C, hC, hαR⟩ := hν (fun ρ y ↦ (Q₁ ρ y ∧ Q₂ ρ y) ∧ Q₃ ρ y ∧ Q₄ ρ y)
    (by unfold Q₁ Q₂ Q₃ Q₄; zfdef [hA, hA₂, hT₁, hT₂, hT₃, hT₄]) hQ
    fun ρ _ y _ y' _ h h' ↦ ⟨⟨hn₁ ρ y y' h h'.1.1, hn₂ ρ y y' h h'.1.2⟩,
      hn₃ ρ y y' h h'.2.1, hn₄ ρ y y' h h'.2.2⟩
  let V := (stage hG hα).carrier
  let p := powersetIn V ZFSet.omega
  have hαo := hκo.mem hα
  have hωV : ZFSet.omega.{u} ∈ V := omega_mem
  have hVN : V ⊆ N := stage_subset hG hα
  have hup {a : ZFSet.{u}} (ha : a ∈ p) : a ∈ P :=
    let ⟨h, h'⟩ := (mem_powersetIn hωV).mp ha
    (mem_powersetIn hωN).mpr ⟨hVN h, h'⟩
  have hdown {a : ZFSet.{u}} (ha : a ∈ P) (h : A a α) : a ∈ p :=
    have hs := ((mem_powersetIn hωN).mp ha).2
    (mem_powersetIn hωV).mpr ⟨(appears_iff hG hα hω hs).mp h, hs⟩
  -- The parts of the anticipated relation.
  have hR' {a b : ZFSet.{u}} (ha : a ∈ p) (hb : b ∈ p) :
      ZFSet.pair a b ∈ relOf p C ↔ ZFSet.pair a b ∈ R := (mem_restrict_codeRel hVN hαR ha hb).1
  have hF' {a b : ZFSet.{u}} (ha : a ∈ p) (hb : b ∈ p) :
      ZFSet.pair a b ∈ famOf p C ↔ ZFSet.pair a b ∈ F := (mem_restrict_codeRel hVN hαR ha hb).2.1
  have hz' {a : ZFSet.{u}} (ha : a ∈ p) : a ∈ ultOf p C ↔ a ∈ z :=
    (mem_restrict_codeRel hVN hαR ha ha).2.2
  -- The sets of the stage appear earlier.
  have hearly {Z a : ZFSet.{u}} (hZ : Z ∈ M.carrier) (hZc : IsCountableIn M.carrier Z)
      (haV : a ∈ V) (has : a ⊆ Z) : ∃ β ∈ α, Appears S G Z a β :=
    earlier hG (hκo.isTransitive _ hα) hαo (trans aleph2In_mem hα) hαb hZ hZc (hVN haV) has
      ((appears_iff hG hα hZ has).mpr haV)
  have hclosed {Z a : ZFSet.{u}} (hZ : Z ∈ M.carrier) (hZc : IsCountableIn M.carrier Z)
      (haV : a ∈ V) (has : a ⊆ Z) : ∃ γ, Appears S G Z a γ ∧
        (Q₁ γ α ∧ Q₂ γ α) ∧ Q₃ γ α ∧ Q₄ γ α := by
    obtain ⟨β, hβ, haβ⟩ := hearly hZ hZc haV has
    obtain ⟨γ, hγ, hβγ, h⟩ := hαc β hβ
    exact ⟨γ, haβ.mono ((hαo.mem hγ).isTransitive _ hβγ), h⟩
  have hin {a : ZFSet.{u}} (ha : a ∈ p) := (mem_powersetIn hωV).mp ha
  refine ⟨α, hα, hαb, C, hC, fun w hw ↦ ?_, ⟨?_, fun x hx ↦ isUltraOn_restrict (h.ultra x (hup hx))
    (fun _ h ↦ hup h) fun a ha ↦ hF' hx ha, ⟨fun n hn ↦ ?_, fun s hs ↦ ?_⟩,
      isUltraOn_restrict h.ultra_point (fun _ h ↦ hup h) fun a ha ↦ hz' ha, ?_⟩⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hw
    exact (hR' ha hb).mp hw
  · refine isFarOn_restrict h.far (fun _ h ↦ hup h) (fun _ ha _ hb ↦ hR' ha hb)
      fun a ha b hb h ↦ ?_
    obtain ⟨β, hβ, haβ⟩ := hearly hω hωc (hin ha).1 (hin ha).2
    obtain ⟨β', hβ', hbβ⟩ := hearly hω hωc (hin hb).1 (hin hb).2
    obtain ⟨δ, hδ, hβδ, hβδ'⟩ := exists_larger hαo hβ hβ'
    obtain ⟨γ, hγ, hδγ, ⟨hQ, -⟩, -⟩ := hαc δ hδ
    have hsub {x} (h : x ∈ insert δ δ) : x ⊆ γ := subset_of_mem_succ (hαo.mem hγ) hδγ h
    obtain ⟨C, hC, hCα, haC, D, hD, hCD, hDb⟩ := hQ a (hup ha) (hAm (hsub hβδ) haβ) b (hup hb)
      (hAm (hsub hβδ') hbβ) ((hR' ha hb).mp h)
    have hCV := hdown hC hCα
    have hDV : D ∈ p := by
      have he : D = ZFSet.omega \ C := by
        ext n
        rw [ZFSet.mem_sdiff]
        exact ⟨fun hn ↦ have h := ((mem_powersetIn hωN).mp hD).2 hn; ⟨h, (hCD n h).mp hn⟩,
          fun ⟨hn, h⟩ ↦ (hCD n hn).mpr h⟩
      exact (mem_powersetIn hωV).mpr ⟨he ▸ sdiff_mem hωV (hin hCV).1,
        ((mem_powersetIn hωN).mp hD).2⟩
    exact ⟨C, hCV, (hR' ha hCV).mpr haC, D, hDV, hCD, (hR' hDV hb).mpr hDb⟩
  · have hns : n ⊆ ZFSet.omega := isOrdinal_omega.isTransitive _ hn
    have hnp : n ∈ p := (mem_powersetIn hωV).mpr ⟨trans hωV hn, hns⟩
    obtain ⟨γ, hnγ, ⟨-, hQ⟩, -⟩ := hclosed hω hωc (trans hωV hn) hns
    obtain ⟨x, hx, hxα, h⟩ := hQ n (hup hnp) hnγ hn
    have hx' := hdown hx hxα
    exact ⟨x, hx', fun a ha b hb hab hna hxb ↦ h a (hup ha) b (hup hb) ((hR' ha hb).mp hab) hna
      ((hF' hx' hb).mp hxb)⟩
  · let s' := s ∩ ZFSet.prod ZFSet.omega ZFSet.omega
    have hs' : s' ∈ V := inter_mem hs (prod_mem hωV hωV)
    have hss : s' ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := fun _ h ↦ (ZFSet.mem_inter.mp h).2
    obtain ⟨γ, hsγ, -, hQ, -⟩ := hclosed hω2 hω2c hs' hss
    obtain ⟨c, hc, x, hx, ⟨hcα, hxα⟩, hcu, h⟩ :=
      hQ s' ((mem_powersetIn hω2N).mpr ⟨hVN hs', hss⟩) hsγ
    have hc' := hdown hc hcα
    have hx' := hdown hx hxα
    refine ⟨c, hc', hcu, x, hx', fun a ha b hb hab hxa ↦ ?_⟩
    obtain ⟨k, hk, h⟩ := h a (hup ha) b (hup hb) ((hR' ha hb).mp hab) ((hF' hx' ha).mp hxa)
    refine ⟨k, hk, fun n hn hkn t ht hts htb ↦ h n hn hkn t (hup ht) (fun m hm ↦ ?_)
      ((hF' ht hb).mp htb)⟩
    rw [hts m hm, ZFSet.mem_inter, and_iff_left
      (ZFSet.pair_mem_prod.mpr ⟨(hin hc').2 hn, hm⟩)]
  · rintro ⟨x, hx, h⟩
    obtain ⟨γ, hxγ, -, -, hQ⟩ := hclosed hω hωc (hin hx).1 (hin hx).2
    obtain ⟨a, ha, b, hb, ⟨haα, hbα⟩, hab, haz, hxb⟩ := hQ x (hup hx) hxγ
    have ha' := hdown ha haα
    have hb' := hdown hb hbα
    exact h a ha' b hb' ((hR' ha' hb').mpr hab) ((hz' ha').mpr haz) ((hF' hx hb').mpr hxb)

/-- **A counterexample of the last model is a counterexample in some intermediate model**, and it is
anticipated there. -/
theorem exists_stage_points (hAll : AllPic S) (hCH : CHIn M.carrier) {ν : ZFSet.{u}}
    (hν : Anticipates hG ν) {R F z : ZFSet.{u}} (hR : R ∈ (finalModel hG).carrier)
    (hF : F ∈ (finalModel hG).carrier) (hz : z ∈ (finalModel hG).carrier)
    (h : IsCounterexample (finalModel hG).carrier R F z) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded (finalModel hG).carrier α ∧
      let C := decodeRel (stage hG hα).carrier α (val (upTo (S := S) α G) (apply ν α))
      let p := powersetIn (stage hG hα).carrier ZFSet.omega
      relOf p C ⊆ R ∧
        IsCounterexample (stage hG hα).carrier (relOf p C) (famOf p C) (ultOf p C) := by
  obtain ⟨α, hα, hb, _, ⟨_, rfl⟩, h⟩ := exists_stage_points_of hG hAll hCH h
    (D := fun α C ↦ ∃ hα : α ∈ aleph2In M.carrier,
      C = decodeRel (stage hG hα).carrier α (val (upTo (S := S) α G) (apply ν α)))
    (fun Q hQ h h' ↦
      let ⟨α, hα, h1, h2, h3⟩ := hν _ (codeRel_mem hR hF hz) codeRel_subset Q hQ h h'
      ⟨α, hα, h1, h2, _, ⟨hα, rfl⟩, h3⟩) hR hF hz
  exact ⟨α, hα, hb, h⟩

end TopologyByExample.Forcing.CompactPoints
