/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedIteration.NamedBook
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Destroy
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Iteration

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
  refine ⟨boundedPreorder_prod h0, fun D hD htot ↦ ?_⟩
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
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
  refine ⟨boundedPreorder_of_map hccc hπ hπf hπ0 hπs hl, fun D hD htot ↦ ?_⟩
  let D' := ZFSet.sep (fun x ↦ ∃ p ∈ Q.P, ∃ y ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega,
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
  ∃ W B, ρ 2 = ZFSet.pair W B ∧ KeepingOrder T (ρ 1) W B (ρ 0)

/-- Keeping an increasing unbounded family is a uniform requirement on a relation.
The variables encode the relation, its domain, the natural numbers and the family. -/
theorem pure_keepingOrder (r o w b : ℕ) : PureFormula.{u} fun T ρ ↦
    KeepingOrder T (ρ o) (ρ w) (ρ b) (ρ r) := by
  have h : PureFormula.{u} (fun T ρ ↦
      ∀ D ∈ T, (∀ ξ ∈ ρ 1, ∀ n ∈ ρ 2, ∃ η ∈ ρ 1, ZFSet.pair η ξ ∈ ρ 0 ∧ ∃ v ∈ ρ 2,
        ZFSet.pair η (ZFSet.pair n v) ∈ D) →
      ∃ r ∈ ρ 1, ∀ ξ ∈ ρ 1, ∀ m ∈ ρ 2, ∃ n ∈ ρ 2, m ⊆ n ∧ ∃ η ∈ ρ 1, ∃ v ∈ ρ 2,
        ZFSet.pair η (ZFSet.pair n v) ∈ D ∧ ZFSet.pair r (ZFSet.pair n v) ∈ ρ 3 ∧
          ∃ ζ ∈ ρ 1, ZFSet.pair ζ η ∈ ρ 0 ∧ ZFSet.pair ζ ξ ∈ ρ 0) := by
    pure_terms
  exact ((pureFormula_boundedPreorder' r o).and
    (h.reindex (fun | 0 => r | 1 => o | 2 => w | _ => b))).of_iff fun _ _ _ _ ↦
      ⟨fun h ↦ ⟨h.1, h.2⟩, fun h ↦ ⟨h.toBoundedPreorder, h.keep⟩⟩

private theorem pure_property : PureFormula (Property.{u}) :=
  PureFormula.bex_pair 2 (pure_keepingOrder 2 3 1 0)

private theorem property_iff {T : Set ZFSet.{u}} {R O B : ZFSet.{u}} :
    Property T (FSBook.env R O (ZFSet.pair ZFSet.omega B)) ↔ KeepingOrder T O ZFSet.omega B R := by
  refine ⟨fun ⟨W, B', he, h⟩ ↦ ?_, fun h ↦ ⟨_, B, rfl, h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair ZFSet.omega B = _ from he)
  exact h

end Formula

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
  have hp : ZFSet.pair ZFSet.omega B ∈ M.carrier := pair_mem omega_mem hB
  obtain ⟨book, hb, hbf, hbk, hhit⟩ := FSBook.exists_book_always M hpow pure_property hp
  have hU := unbounded_of_keepingOrder M hb hbf hB hinc h0 fun β hβ hg K hK _ ↦
    property_iff.mp (hbk β hβ hg K hK)
  let P := FilteredBook.final M hb hbf
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ _
  refine ⟨P, hccc, hasInjectionIn_fsDomain_aleph2, fun G hG ↦ ⟨hU _ _ G hG, ?_⟩⟩
  intro Q hQc hQk hQ 𝒟 h𝒟 h𝒟i h𝒟d
  exact FSBook.exists_filter_always hb hbf pure_property hp
    (fun _ _ h ↦ (property_iff.mp h).toBoundedPreorder)
    (fun _ _ hN _ h ↦ property_iff.mpr ((property_iff.mp h).anti hN))
    (fun α hα K hK _ ↦ property_iff.mpr (keepingOrder_full
      (subset_genericExtension _ hK.one_mem aleph1In_mem) (omega_subset_aleph1In ZFSet.omega_zero)
      (hU α (ZFSet.mem_insert_of_mem _ hα) K hK))) hhit hG hQ
    (fun _ π hπ l _ hπf hπ0 hπs hlπ ↦
      property_iff.mpr (keepingOrder_pullback hQc hQk hπ hπf hπ0 hπs hlπ)) h𝒟 h𝒟i h𝒟d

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
