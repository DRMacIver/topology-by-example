/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Bounding.Destroy
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Iteration
public import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.HechlerIteration.Book

/-!
# Martin's axiom for the posets which keep an unbounded family

Let `B` be an increasing unbounded family of length `ω₁` in a model of `2^ℵ₁ ≤ ℵ₂`. A finite support
iteration of length `ω₂` whose iterands keep `B` keeps `B` unbounded. With bookkeeping, it gives
a model of Martin's axiom for `ℵ₁` restricted to the ccc posets which keep `B`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver. The uniform forcing formulation was added by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CanjarIteration

section Orders

variable {N : Set ZFSet.{u}} [TransitiveModel N] {O B : ZFSet.{u}}

/-- The full relation keeps every unbounded family. -/
theorem keepingOrder_full (hO : O ∈ N) (h0 : ∅ ∈ O) (hu : Unbounded N O B) :
    KeepingOrder N O ZFSet.omega B (ZFSet.prod O O) := by
  refine ⟨fun ξ hξ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, hξ⟩, fun ξ hξ z hz _ ↦
    ZFSet.pair_mem_prod.mpr ⟨hξ, hz⟩, fun ξ hξ _ _ ζ hζ _ _ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, hζ⟩,
    fun A _ hA ↦ ?_, fun D hD htot ↦ ?_⟩
  · obtain ⟨ξ, hξ, hξA, -⟩ := hA ∅ h0
    obtain ⟨η, hη, hηA, h⟩ := hA ξ hξ
    exact ⟨ξ, hξ, η, hη, hξA, hηA, h, ∅, h0, ZFSet.pair_mem_prod.mpr ⟨h0, hξ⟩,
      ZFSet.pair_mem_prod.mpr ⟨h0, hη⟩⟩
  · have hω : ZFSet.omega.{u} ∈ N := omega_mem
    let X := ZFSet.sep (fun x ↦ ∃ η ∈ O, ZFSet.pair η x ∈ D) (ZFSet.prod ZFSet.omega ZFSet.omega)
    have hX : X ∈ N := by
      refine sep_mem' (prod_mem hω hω) ?_
      zfdef
    obtain ⟨ρ, hρ, h⟩ := hu X hX fun n hn ↦ by
      obtain ⟨η, hη, -, v, hv, h⟩ := htot ∅ h0 n hn
      exact ⟨v, hv, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩, η, hη, h⟩⟩
    refine ⟨ρ, hρ, fun ξ hξ m hm ↦ ?_⟩
    obtain ⟨n, hn, hmn, v, hv, h, hB⟩ := h m hm
    obtain ⟨-, η, hη, h⟩ := ZFSet.mem_sep.mp h
    exact ⟨n, hn, hmn, η, hη, v, hv, h, hB, ∅, h0, ZFSet.pair_mem_prod.mpr ⟨h0, hη⟩,
      ZFSet.pair_mem_prod.mpr ⟨h0, hξ⟩⟩

/-- A ccc poset which keeps a family induces a keeping order on `ω₁` for each map of `ω₁` onto the
poset. -/
theorem keepingOrder_pullback {Q : ForcingPoset N} (hccc : HasCCC N Q) (hk : KeepsFamily N Q B)
    {π l : ZFSet.{u}} (hπ : π ∈ N) (hπf : ZFSet.IsFunc (aleph1In N) Q.P π)
    (hπ0 : apply π ∅ = Q.one) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    KeepingOrder N (aleph1In N) ZFSet.omega B l := by
  have hO : aleph1In N ∈ N := aleph1In_mem
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hP := Q.P_mem
  have hπP {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) : apply π ξ ∈ Q.P := apply_mem_codomain hπf hξ
  refine ⟨fun ξ hξ ↦ (hl ξ hξ ξ hξ).mpr (Q.le_refl _ (hπP hξ)), ?_, fun ξ hξ η hη ζ hζ h1 h2 ↦
    (hl ξ hξ ζ hζ).mpr (((hl ξ hξ η hη).mp h1).trans ((hl η hη ζ hζ).mp h2)),
      fun A hA hAu ↦ ?_, fun D hD htot ↦ ?_⟩
  · rintro ξ hξ _ hz rfl
    exact (hl ξ hξ ∅ hz).mpr (hπ0 ▸ Q.le_one _ (hπP hξ))
  · by_contra hno
    push Not at hno
    let A' := A ∩ aleph1In N
    have hA' : A' ∈ N := inter_mem hA hO
    have hmA {ξ : ZFSet.{u}} (h : ξ ∈ A') : ξ ∈ A ∧ ξ ∈ aleph1In N := ZFSet.mem_inter.mp h
    -- different members of the set have incompatible values
    have hinc {ξ η : ZFSet.{u}} (hξ : ξ ∈ A') (hη : η ∈ A')
        (hc : Q.Compat (apply π ξ) (apply π η)) : ξ = η := by
      obtain ⟨s, hs, h1, h2⟩ := hc
      obtain ⟨ζ, hζ, rfl⟩ := hπs s hs
      have h1 := (hl ζ hζ ξ (hmA hξ).2).mpr h1
      have h2 := (hl ζ hζ η (hmA hη).2).mpr h2
      rcases (isOrdinal_aleph1In.mem (hmA hξ).2).mem_trichotomous
        (isOrdinal_aleph1In.mem (hmA hη).2) with h | h | h
      · exact (hno ξ (hmA hξ).2 η (hmA hη).2 (hmA hξ).1 (hmA hη).1 h ζ hζ h1 h2).elim
      · exact h
      · exact (hno η (hmA hη).2 ξ (hmA hξ).2 (hmA hη).1 (hmA hξ).1 h ζ hζ h2 h1).elim
    let S := ZFSet.sep (fun p ↦ ∃ ξ ∈ A', apply π ξ = p) Q.P
    have hS : S ∈ N := sep_mem' hP (DefinablePred.bex' (P := fun ξ ρ ↦ apply π ξ = ρ 0) (.const hA')
      (DefinablePred.eq' (DefTerm.apply (.const hπ) (.var 0)) (.var 1)))
    have hSc : IsCountableIn N S := hccc S hS ⟨ZFSet.sep_subset, fun p hp q hq hne hc ↦ by
      obtain ⟨-, ξ, hξ, rfl⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨-, η, hη, rfl⟩ := ZFSet.mem_sep.mp hq
      exact hne (congrArg _ (hinc hξ hη hc))⟩
    obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (M := N) hA' hS
      (P := fun ξ p ↦ apply π ξ = p) (.eq' (DefTerm.apply (.const hπ) (.var 0)) (.var 1))
      fun ξ hξ ↦ ⟨_, ZFSet.mem_sep.mpr ⟨hπP (hmA hξ).2, ξ, hξ, rfl⟩, rfl⟩
    have hAc : IsCountableIn N A' := by
      refine hasInjectionIn_trans hA' hS hω ⟨F, hF, hFf, fun ξ hξ η hη p _ h1 h2 ↦ ?_⟩ hSc
      have hf := isFunction_of_isFunc hFf
      refine hinc hξ hη ?_
      rw [hFs ξ hξ, hFs η hη, apply_eq_of_mem hf h1, apply_eq_of_mem hf h2]
      have := (ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hFf.1 h1)).2).1
      exact ⟨p, this, Q.le_refl p this, Q.le_refl p this⟩
    obtain ⟨β, hβ, h⟩ := exists_bound_of_isCountableIn_aleph1 hA' (fun _ h ↦ (hmA h).2) hAc
    obtain ⟨ξ, hξ, hξA, hβξ⟩ := hAu β hβ
    exact ZFSet.mem_asymm hβξ (h ξ (ZFSet.mem_inter.mpr ⟨hξA, hξ⟩))
  · let D' := ZFSet.sep (fun x ↦ ∃ p ∈ Q.P, ∃ y ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega,
      x = ZFSet.pair p y ∧ ∃ η ∈ aleph1In N, apply π η = p ∧ ZFSet.pair η y ∈ D)
        (ZFSet.prod Q.P (ZFSet.prod ZFSet.omega ZFSet.omega))
    have hωω := prod_mem hω hω
    have hD' : D' ∈ N := by
      refine sep_mem' (prod_mem hP hωω) ?_
      refine DefinablePred.bex' (P := fun p ρ ↦ ∃ y ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega,
        ρ 0 = ZFSet.pair p y ∧ ∃ η ∈ aleph1In N, apply π η = p ∧ ZFSet.pair η y ∈ D)
          (.const hP) ?_
      refine DefinablePred.bex' (P := fun y ρ ↦ ρ 1 = ZFSet.pair (ρ 0) y ∧
        ∃ η ∈ aleph1In N, apply π η = ρ 0 ∧ ZFSet.pair η y ∈ D) (.const hωω) ?_
      refine DefinablePred.and (DefinablePred.eq' (.var 2) (.pair (.var 1) (.var 0))) ?_
      exact DefinablePred.bex' (P := fun η ρ ↦ apply π η = ρ 1 ∧ ZFSet.pair η (ρ 0) ∈ D) (.const hO)
        (DefinablePred.and (DefinablePred.eq' (DefTerm.apply (.const hπ) (.var 0)) (.var 2))
          (DefinablePred.mem' (.pair (.var 0) (.var 1)) (.const hD)))
    have hDm {p y : ZFSet.{u}} (h : ZFSet.pair p y ∈ D') :
        ∃ η ∈ aleph1In N, apply π η = p ∧ ZFSet.pair η y ∈ D := by
      obtain ⟨-, p', -, y', -, he, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    obtain ⟨ρ, hρ, h⟩ := hk D' hD' fun p hp n hn ↦ by
      obtain ⟨ξ, hξ, rfl⟩ := hπs p hp
      obtain ⟨η, hη, hηξ, v, hv, h⟩ := htot ξ hξ n hn
      have hnv := ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩
      exact ⟨_, (hl η hη ξ hξ).mp hηξ, v, hv, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hπP hη, hnv⟩, _, hπP hη, _, hnv, rfl, η, hη, rfl, h⟩⟩
    refine ⟨ρ, hρ, fun ξ hξ m hm ↦ ?_⟩
    obtain ⟨n, hn, hmn, r, hr, v, hv, hrD, hρB, s, hs, hsr, hsξ⟩ := h _ (hπP hξ) m hm
    obtain ⟨η, hη, rfl, hηD⟩ := hDm hrD
    obtain ⟨ζ, hζ, rfl⟩ := hπs s hs
    exact ⟨n, hn, hmn, η, hη, v, hv, hηD, hρB, ζ, hζ, (hl ζ hζ η hη).mpr hsr,
      (hl ζ hζ ξ hξ).mpr hsξ⟩

end Orders

section Formula

/-- The property of keeping a family, with the family and `ω` coded in the last variable. -/
private def Property (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∀ W ∈ T, ∀ B ∈ T, ρ 2 = ZFSet.pair W B → KeepingOrder T (ρ 1) W B (ρ 0)

private theorem pure_property : PureFormula (Property.{u}) := by
  have h₁ : PureFormula.{u} (fun T ρ ↦
      (∀ ξ ∈ ρ 1, ZFSet.pair ξ ξ ∈ ρ 0) ∧
      (∀ ξ ∈ ρ 1, ∀ z ∈ ρ 1, z = ∅ → ZFSet.pair ξ z ∈ ρ 0) ∧
      (∀ ξ ∈ ρ 1, ∀ η ∈ ρ 1, ∀ ζ ∈ ρ 1, ZFSet.pair ξ η ∈ ρ 0 → ZFSet.pair η ζ ∈ ρ 0 →
        ZFSet.pair ξ ζ ∈ ρ 0) ∧
      ∀ A ∈ T, (∀ γ ∈ ρ 1, ∃ ξ ∈ ρ 1, ξ ∈ A ∧ γ ∈ ξ) → ∃ ξ ∈ ρ 1, ∃ η ∈ ρ 1, ξ ∈ A ∧ η ∈ A ∧
        ξ ∈ η ∧ ∃ ζ ∈ ρ 1, ZFSet.pair ζ ξ ∈ ρ 0 ∧ ZFSet.pair ζ η ∈ ρ 0) := by
    pure_terms
  have h₂ : PureFormula.{u} (fun T ρ ↦
      ∀ D ∈ T, (∀ ξ ∈ ρ 1, ∀ n ∈ ρ 2, ∃ η ∈ ρ 1, ZFSet.pair η ξ ∈ ρ 0 ∧ ∃ v ∈ ρ 2,
        ZFSet.pair η (ZFSet.pair n v) ∈ D) →
      ∃ r ∈ ρ 1, ∀ ξ ∈ ρ 1, ∀ m ∈ ρ 2, ∃ n ∈ ρ 2, m ⊆ n ∧ ∃ η ∈ ρ 1, ∃ v ∈ ρ 2,
        ZFSet.pair η (ZFSet.pair n v) ∈ D ∧ ZFSet.pair r (ZFSet.pair n v) ∈ ρ 3 ∧
          ∃ ζ ∈ ρ 1, ZFSet.pair ζ η ∈ ρ 0 ∧ ZFSet.pair ζ ξ ∈ ρ 0) := by
    pure_terms
  have h : PureFormula.{u} (fun T ρ ↦ KeepingOrder T (ρ 1) (ρ 2) (ρ 3) (ρ 0)) :=
    (h₁.and h₂).of_iff fun T _ ρ _ ↦ ⟨fun ⟨⟨a, b, c, d⟩, e⟩ ↦ ⟨a, b, c, d, e⟩,
      fun ⟨a, b, c, d, e⟩ ↦ ⟨⟨a, b, c, d⟩, e⟩⟩
  unfold Property
  refine pure_all (pure_all (PureFormula.imp ?_ ?_))
  · exact (PureDelta0.isPair 1 0 4).toPureFormula
  · exact (h.reindex (fun | 0 => 2 | 1 => 3 | 2 => 1 | _ => 0)).of_iff fun _ _ _ _ ↦ Iff.rfl

private theorem property_iff {T : Set ZFSet.{u}} [TransitiveModel T] {R O B : ZFSet.{u}}
    (hB : B ∈ T) : Property T (FSBook.env R O (ZFSet.pair ZFSet.omega B)) ↔
      KeepingOrder T O ZFSet.omega B R := by
  refine ⟨fun h ↦ h _ omega_mem B hB rfl, fun h W _ B' _ hp ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair ZFSet.omega B = _ from hp)
  exact h

end Formula

section Book

/-- The name which gives the full relation at each stage. -/
private noncomputable def fullName (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) {{∅}}

private theorem fullName_mem {M : Set ZFSet.{u}} [TransitiveModel M] :
    fullName M ∈ fsNicePreorders M := by
  have h1 := prod_mem (aleph1In_mem (M := M)) aleph1In_mem
  have hP2 : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have h0 := empty_mem M
  refine (mem_funsIn h1 (cntSubsetsIn_mem hP2)).mpr
    ⟨prod_mem h1 (singleton_mem (singleton_mem h0)), fun z hz ↦ ?_, fun z hz ↦ ?_⟩
  · obtain ⟨x, hx, A, hA, rfl⟩ := ZFSet.mem_prod.mp hz
    rw [ZFSet.mem_singleton.mp hA]
    refine ZFSet.pair_mem_prod.mpr ⟨hx, (mem_cntSubsetsIn hP2).mpr ⟨singleton_mem h0,
      fun x h ↦ ?_, isCountableIn_singleton h0⟩⟩
    rw [ZFSet.mem_singleton.mp h]
    exact empty_mem_fsDomain aleph2In_mem
  · exact ⟨{∅}, ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩,
      fun A hA ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hA).2⟩

private theorem evalRel_fullName {M : Set ZFSet.{u}} [TransitiveModel M] {G : ZFSet.{u}}
    (hG : ∅ ∈ G) : fsEvalRel M (fullName M) G = ZFSet.prod (aleph1In M) (aleph1In M) := by
  ext z
  refine ⟨fun h ↦ (ZFSet.mem_sep.mp h).1, fun hz ↦ ZFSet.mem_sep.mpr ⟨hz, ∅, ?_, hG⟩⟩
  have hf := ((mem_funsIn (prod_mem aleph1In_mem aleph1In_mem)
    (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp (fullName_mem (M := M))).2
  rw [apply_eq_of_mem (isFunction_of_isFunc hf)
    (ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩ : ZFSet.pair z {∅} ∈ fullName M)]
  exact ZFSet.mem_singleton.mpr rfl

/-- If `2^ℵ₁ ≤ ℵ₂`, then there is a bookkeeping function each value of which satisfies a definable
condition `A` or is a given name `F₀`, and which uses every name satisfying `A` at all late
stages. -/
private theorem exists_book_default {M : Set ZFSet.{u}} [TransitiveModel M]
    (hp : HasInjectionIn M (powersetIn M (aleph1In M)) (aleph2In M))
    {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hA : Definable3 M A) {F₀ : ZFSet.{u}}
    (hF₀ : F₀ ∈ fsNicePreorders M) :
    ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book ∧
      (∀ β ∈ aleph2In M, A β (fsIterLe M book β) (apply book β) ∨ apply book β = F₀) ∧
      ∀ F ∈ fsNicePreorders M, ∀ α₀ ∈ aleph2In M,
        (∀ α ∈ aleph2In M, α₀ ∈ α → A α (fsIterLe M book α) F) →
        ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply book α = F := by
  obtain ⟨raw, hr, hrf, hrh⟩ := exists_fsBookkeeping_of_pow1To2 (M := M) hp
  have hN : fsNicePreorders M ∈ M := fsNicePreorders_mem
  have hri := isFunction_of_isFunc hrf
  let Good (α l F : ZFSet.{u}) : Prop := ZFSet.pair α F ∈ raw ∧ F ∈ fsNicePreorders M ∧ A α l F
  have hG : Definable3 M Good :=
    DefinablePred.and (DefinablePred.mem' (.pair (.var 0) (.var 2)) (.const hr))
      (DefinablePred.and (DefinablePred.mem' (.var 2) (.const hN)) hA)
  have hE : DefinablePred M (fun ρ ↦ ∃ F ∈ M, Good (ρ 0) (ρ 1) F) :=
    (DefinablePred.reindex hG (fun | 0 => 1 | 1 => 2 | _ => 0)).ex
  let Choose (α l F : ZFSet.{u}) : Prop := Good α l F ∨ (¬ ∃ F' ∈ M, Good α l F') ∧ F = F₀
  have hC : Definable3 M Choose :=
    DefinablePred.or hG (hE.not.and (DefinablePred.eq_const (trans hN hF₀) 2))
  obtain ⟨book, hb, hbf, hbs⟩ := b3_exists_dynamic_fsBook hC fun α _ l _ ↦ by
    by_cases h : ∃ F' ∈ M, Good α l F'
    · obtain ⟨F, hF, hFG⟩ := h
      refine ⟨F, ⟨hFG.2.1, .inl hFG⟩, fun F' ⟨_, h'⟩ ↦ ?_⟩
      rcases h' with h' | ⟨h', -⟩
      · exact hri.2 _ _ _ h'.1 hFG.1
      · exact (h' ⟨F, hF, hFG⟩).elim
    · refine ⟨F₀, ⟨hF₀, .inr ⟨h, rfl⟩⟩, fun F' ⟨hF', h'⟩ ↦ ?_⟩
      rcases h' with h' | ⟨-, h'⟩
      · exact (h ⟨F', trans hN hF', h'⟩).elim
      · exact h'
  refine ⟨book, hb, hbf, fun β hβ ↦ (hbs β hβ).imp (fun h ↦ h.2.2) fun h ↦ h.2,
    fun F hF α₀ hα₀ h ↦ ?_⟩
  obtain ⟨α, hα, hα₀α, hrα⟩ := hrh F hF α₀ hα₀
  have hp : ZFSet.pair α F ∈ raw :=
    hrα ▸ pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hα)
  have hFG : Good α (fsIterLe M book α) F := ⟨hp, hF, h α hα hα₀α⟩
  refine ⟨α, hα, hα₀α, ?_⟩
  rcases hbs α hα with h' | ⟨h', -⟩
  · exact hri.2 _ _ _ h'.1 hp
  · exact (h' ⟨F, trans hN hF, hFG⟩).elim

/-- If `2^ℵ₁ ≤ ℵ₂`, then there is a bookkeeping function whose iterands keep a family `B` as long as
it is unbounded, and which uses every name which gives keeping orders at all late stages. -/
private theorem exists_keeping_book (M : CTM.{u}) (hpow : HasInjectionIn M.carrier
    (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) {B : ZFSet.{u}}
    (hB : B ∈ M.carrier) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
      (A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop),
      (∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier), ∀ F ∈ fsNicePreorders M.carrier,
        (∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
          KeepingOrder (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega B
            (fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hβ) K))) →
          A β (fsIterLe M.carrier book β) F) ∧
      (∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
        (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
        Unbounded (M.extend _ hK).carrier (aleph1In M.carrier) B →
          KeepingOrder (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega B
            (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K))) ∧
      ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
        (∀ α ∈ aleph2In M.carrier, α₀ ∈ α → A α (fsIterLe M.carrier book α) F) →
        ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F := by
  have hN : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  have hp : ZFSet.pair ZFSet.omega B ∈ M.carrier := pair_mem omega_mem hB
  obtain ⟨φ, hφ⟩ := FSBook.exists_formula pure_property.{u}
  let A (α le F : ZFSet.{u}) : Prop := FSBook.Loc M.carrier φ (ZFSet.pair ZFSet.omega B) α le ∅ F
  have hA : Definable3 M.carrier A :=
    ((FSBook.definable_loc φ hp 1 2 0 3).spec (empty_mem M.carrier)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨book, hb, hbf, hbA, hhit⟩ := exists_book_default hpow hA fullName_mem
  refine ⟨book, hb, hbf, A, fun β hβ F hF h ↦ ⟨hβ, ?_⟩, fun β hβ K hK hu ↦ ?_, hhit⟩
  · refine FSBook.of_all_generic M hb hbf hβ (trans hN hF) hp fun K hK ↦ ?_
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    exact (FSBook.truth M hb hbf hβ hφ hp hF hK).mp
      ((property_iff (T := (M.extend _ hK).carrier) (hs hB)).mpr (h K hK))
  · have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    rcases hbA β hβ with h | h
    · exact (property_iff (T := (M.extend _ hK).carrier) (hs hB)).mp
        ((FSBook.truth M hb hbf hβ hφ hp (apply_mem_codomain hbf hβ) hK).mpr
          ⟨∅, hK.one_mem, h.2⟩)
    · rw [h, evalRel_fullName ((mem_genericSet hK.subset).mpr hK.one_mem)]
      exact keepingOrder_full (hs aleph1In_mem) (omega_subset_aleph1In ZFSet.omega_zero) hu

end Book

/-- One finite-support iteration works for all generics, keeping the specified
increasing unbounded family and forcing the corresponding restricted axiom. -/
theorem forcing_keepingMartinAxiom (M : CTM.{u}) (hpow : HasInjectionIn M.carrier
    (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) {B : ZFSet.{u}}
    (hB : B ∈ M.carrier) (hinc : Increasing (aleph1In M.carrier) B)
    (h0 : Unbounded M.carrier (aleph1In M.carrier) B) :
    ∃ P : ForcingPoset M.carrier,
      HasCCC M.carrier P ∧ HasInjectionIn M.carrier P.P (aleph2In M.carrier) ∧
      ∀ G (hG : IsGeneric P G),
        Unbounded (M.extend P hG).carrier (aleph1In M.carrier) B ∧
        KeepingMartinAxiomIn (M.extend P hG).carrier B := by
  obtain ⟨book, hb, hbf, A, hA, hbk, hhit⟩ := exists_keeping_book M hpow hB
  have hU := unbounded_of_keepingOrder M hb hbf hB hinc h0 hbk
  let P := FilteredBook.final M hb hbf
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ _
  refine ⟨P, hccc, hasInjectionIn_fsDomain_aleph2, fun G hG ↦ ⟨hU _ _ G hG, ?_⟩⟩
  let N := (M.extend P hG).carrier
  have h1 : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have hs : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hp : ZFSet.pair ZFSet.omega B ∈ M.carrier := pair_mem omega_mem hB
  intro Q hQc hQk hQ 𝒟 h𝒟 h𝒟i h𝒟d
  refine FilteredBook.exists_filter hb hbf hhit hG Q (h1 ▸ hQ)
    (fun π hπ l hl hπf hπ0 hπs hls hlπ ↦ ?_) h𝒟 (h1 ▸ h𝒟i) h𝒟d
  let σ : ℕ → ZFSet.{u} := envCons (aleph1In M.carrier) fun _ ↦ ZFSet.pair ZFSet.omega B
  have hσ : ∀ i, σ i ∈ M.carrier
    | 0 => aleph1In_mem
    | _ + 1 => hp
  obtain ⟨F, hF, α₀, hα₀, h⟩ := FilteredBook.exists_name hb hbf pure_property hσ
    (fun N N' hN X _ h W hW B' hB' he ↦ (h W (hN hW) B' (hN hB') he).anti hN)
    (fun α hα K hK ↦ (property_iff (T := (M.extend _ hK).carrier)
      (subset_genericExtension _ hK.one_mem hB)).mpr (keepingOrder_full
        (subset_genericExtension _ hK.one_mem aleph1In_mem)
        (omega_subset_aleph1In ZFSet.omega_zero)
        (hU α (ZFSet.mem_insert_of_mem _ hα) K hK)))
    hG hl hls ((property_iff (T := N) (hs hB)).mpr
      (h1 ▸ keepingOrder_pullback (N := N) hQc hQk hπ (h1.symm ▸ hπf) hπ0 (h1.symm ▸ hπs)
        (h1.symm ▸ hlπ)))
  refine ⟨F, hF, α₀, hα₀, fun α hα h0α ↦ ?_⟩
  obtain ⟨hK, hv⟩ := h α hα h0α
  have hK (K : Set ZFSet.{u}) (hKg : IsGeneric (FSBook.before M hb hbf hα) K) :=
    (property_iff (T := (M.extend _ hKg).carrier)
      (subset_genericExtension _ hKg.one_mem hB)).mp (hK K hKg)
  exact ⟨hA α hα F hF hK, stageGood_of_keepingOrder M hb hbf hα hF hK, hv⟩

/-- Let `B` be an increasing unbounded family of length `ω₁` in a model `M` of
`2^ℵ₁ ≤ ℵ₂`. Some generic
extension of `M` by a finite support iteration of length `ω₂` satisfies Martin's axiom for the ccc
posets of size `ℵ₁` which keep `B`, and `B` is unbounded in it. -/
theorem exists_keepingMartinAxiom_of_pow (M : CTM.{u}) (hpow : HasInjectionIn M.carrier
    (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) {B : ZFSet.{u}}
    (hB : B ∈ M.carrier) (hinc : Increasing (aleph1In M.carrier) B)
    (h0 : Unbounded M.carrier (aleph1In M.carrier) B) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      HasCCC M.carrier P ∧ HasInjectionIn M.carrier P.P (aleph2In M.carrier) ∧
      Unbounded (M.extend P hG).carrier (aleph1In M.carrier) B ∧
      KeepingMartinAxiomIn (M.extend P hG).carrier B := by
  obtain ⟨P, hccc, hP, h⟩ := forcing_keepingMartinAxiom M hpow hB hinc h0
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  exact ⟨P, G, hG, hccc, hP, h G hG⟩

/-- Let `B` be an increasing unbounded family of length `ω₁` in a model `M` of GCH. Some generic
extension of `M` by a finite support iteration of length `ω₂` satisfies Martin's axiom for the ccc
posets of size `ℵ₁` which keep `B`, and `B` is unbounded in it. -/
theorem exists_keepingMartinAxiom (M : CTM.{u}) (hGCH : GCHIn M.carrier) {B : ZFSet.{u}}
    (hB : B ∈ M.carrier) (hinc : Increasing (aleph1In M.carrier) B)
    (h0 : Unbounded M.carrier (aleph1In M.carrier) B) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      HasCCC M.carrier P ∧ HasInjectionIn M.carrier P.P (aleph2In M.carrier) ∧
      Unbounded (M.extend P hG).carrier (aleph1In M.carrier) B ∧
      KeepingMartinAxiomIn (M.extend P hG).carrier B :=
  exists_keepingMartinAxiom_of_pow M
    (hGCH _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) hB hinc h0

end TopologyByExample.Forcing
