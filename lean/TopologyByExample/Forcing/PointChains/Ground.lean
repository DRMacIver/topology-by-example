/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Widen
public import TopologyByExample.Forcing.PointChains.Trace
import TopologyByExample.Forcing.Proper.ClubWitness

/-!
# Returning countable data to a ground submodel

If forcing adds no countable subsets of old sets, a subset of a countable
ground set in the extended submodel is in the ground submodel. The power
set of the countable set is available because the model contains the
ambient set of binary relations used in the tree iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PPointLimit NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
variable {C A x θ K N : ZFSet.{u}}

/-- The power set of any countable member belongs to the model. -/
theorem countable_power (hK : Base P C θ K) (hA : A ∈ K) (hc : IsCountableIn M.carrier A) :
    powersetIn M.carrier A ∈ K := by
  have h := hK.model
  have hd : ZFSet.prod (aleph1In M.carrier) (zfNat 2) ∈ M.carrier :=
    prod_mem aleph1In_mem (zfNat_mem 2)
  refine elemSubmodel_powersetIn_mem h.mem h.regular h.elem.2.2 (h.trans hA) hA
    (powersetIn_mem_heredCardLtIn_of_injection h.mem h.regular h.omega (h.hered hA) hd
      (hasInjectionIn_trans (h.trans hA) omega_mem hd hc ?_) (h.hered hK.pairs))
  refine hasInjectionIn_trans omega_mem (dom_mem hd) hd
    (hasInjectionIn_of_subset omega_mem fun n hn ↦ ?_) (hasInjectionIn_domain hd)
  exact mem_dom.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨omega_subset_aleph1In hn,
    zfNat_mem_iff.mpr (show 0 < 2 by decide)⟩⟩

theorem old_subset (hn : NoNew P) (hG : IsGeneric P G) (hA : A ∈ M.carrier)
    (hc : IsCountableIn M.carrier A) (hx : x ∈ (M.extend P hG).carrier) (hs : x ⊆ A) :
    x ∈ M.carrier := by
  have hsub := subset_genericExtension P hG.one_mem
  exact hn G hG _ hA _ hx hs (isCountableIn_of_subset hx (hsub hA) hs
    (HasInjectionIn.in_larger_model hc hsub))

theorem pull_back (hn : NoNew P) (hK : Base P C θ K) (hG : IsGeneric P G)
    (hk : GenFor P K G) (hA : A ∈ K) (hc : IsCountableIn M.carrier A)
    (hx : x ∈ genericSubmodel P K G) (hs : x ⊆ A) : x ∈ K := by
  have hAV := hK.model.trans hA
  exact hK.ground hG hk hx (countable_power hK hA hc) ((mem_powersetIn hAV).mpr
    ⟨old_subset hn hG hAV hc (trans (genericSubmodel_mem P hK.model.elem.1 hG) hx) hs, hs⟩)

theorem pull_back_square (hn : NoNew P) (hK : Base P C θ K) (hG : IsGeneric P G)
    (hk : GenFor P K G) (hx : x ∈ genericSubmodel P K G) (hs : x ⊆ natPairs) : x ∈ K := by
  have hw := hK.model.omega_mem hK.P_mem
  exact pull_back hn hK hG hk (hK.model.prod_mem hw hw)
    (isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega) hx hs

theorem pull_back_real (hn : NoNew P) (hK : Base P C θ K) (hG : IsGeneric P G)
    (hk : GenFor P K G) (hx : x ∈ genericSubmodel P K G) (hs : x ⊆ ZFSet.omega) : x ∈ K :=
  pull_back hn hK hG hk (hK.model.omega_mem hK.P_mem) isCountableIn_omega hx hs

/-- The extension of a submodel contains the extensions of its countable members. -/
theorem lifted_mem (hK : Base P C θ K) (hG : IsGeneric P G) (hN : N ∈ K) :
    genericSubmodel P N G ∈ genericSubmodel P K G := by
  have hs : ({N} : ZFSet.{u}) ∈ K := hK.model.finite_mem hN
    ((Set.finite_singleton N).subset fun _ h ↦ ZFSet.mem_singleton.mp h)
      fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hN
  exact (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨_, genericSubmodelName_mem_model P hK.model
    hK.P_mem hK.one_mem hs (isCountableIn_singleton (hK.model.trans hN))
      (ZFSet.mem_singleton.mpr rfl),
      isName_genericSubmodelName P N, rfl⟩

theorem lift_model (hK : Base P C θ K) (hG : IsGeneric P G) (hk : GenFor P K G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    Model (M.extend P hG).carrier θ (genericSubmodel P K G) := by
  obtain ⟨q, hq, h⟩ := hk
  exact model_extend hG h1 hK.model hK.P_mem hK.le_mem hK.pow h hq

/-- The names `C` evaluated by `E` give just the members of `K`. -/
structure Represents (V : Set ZFSet.{u}) [TransitiveModel V] (K C E : ZFSet.{u}) : Prop where
  names : C ∈ V
  eval : E ∈ V
  sub : ∀ c ∈ C, apply E c ∈ K
  onto : ∀ x ∈ K, ∃ c ∈ C, apply E c = x

/-- Valuation represents the generic submodel. -/
theorem represents {β : ZFSet.{u}} (hN : Base P C β N) (hKN : K ∈ N) (hG : IsGeneric P G) :
    ∃ E, Represents (M.extend P hG).carrier (genericSubmodel P K G) (names P K) E ∧
      ∀ c ∈ names P K, apply E c = val G c := by
  obtain ⟨E, hE, hf, he⟩ := eval_table hN hKN hG
  have h (c) (hc : c ∈ names P K) := apply_eq_of_mem hf ((he c hc _).mpr rfl)
  refine ⟨E, ⟨subset_genericExtension P hG.one_mem (hN.model.trans (names_mem hN hKN)),
    trans (genericSubmodel_mem P hN.model.elem.1 hG) hE, fun c hc ↦ ?_, fun x hx ↦ ?_⟩, h⟩
  · obtain ⟨hc', hn⟩ := mem_names.mp hc
    exact (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨c, hc', hn, (h c hc).symm⟩
  · obtain ⟨c, hc, hn, rfl⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp hx
    exact ⟨c, mem_names.mpr ⟨hc, hn⟩, h c (mem_names.mpr ⟨hc, hn⟩)⟩

/-- The support of the sequence of names being a ground set suffices
to form the range of its decoded values in every extension. -/
theorem decoded_range {β W : ZFSet.{u}} {r : ℕ → ZFSet.{u}}
    (hN : Base P C β N) (hKN : K ∈ N) (hG : IsGeneric P G)
    {Q R₀ : ForcingPoset (M.extend P hG).carrier} (A : Coding Q R₀)
    (hW : W ∈ M.carrier) (hs : W ⊆ names P K) (hr : ∀ x, x ∈ W ↔ ∃ n, x = r n)
    (hv : ∀ n, val G (r n) ∈ Q.P) :
    ∃ R ∈ (M.extend P hG).carrier, ∀ x, x ∈ R ↔ ∃ n, x = apply A.π (val G (r n)) := by
  obtain ⟨E, hE, he⟩ := represents hN hKN hG
  have hW' : W ∈ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem hW
  have hπ := A.copy.mem
  have hE' := hE.eval
  let R := ZFSet.sep (fun x ↦ ∃ c ∈ W, ZFSet.pair (apply E c) x ∈ A.π) R₀.P
  refine ⟨R, sep_mem_of_definable (by zfdef) R₀.P_mem, fun x ↦ ?_⟩
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨_, c, hc, hx⟩
    rw [he _ (hs hc)] at hx
    obtain ⟨n, rfl⟩ := (hr _).mp hc
    exact ⟨n, ((A.copy.pair_iff (hv n)).mp hx).symm⟩
  · rintro ⟨n, rfl⟩
    have h := (hr _).mpr ⟨n, rfl⟩
    refine ⟨A.copy.map_mem (hv n), _, h, ?_⟩
    rw [he _ (hs h)]
    exact (A.copy.pair_iff (hv n)).mpr rfl

end TopologyByExample.Forcing.PointProduct.Single
