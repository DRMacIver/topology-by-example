/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily

/-!
# Agreement of real names under lifted isomorphisms

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CSIterCH

open TransitiveModel

private theorem map_pair {N : Set ZFSet.{u}} [TransitiveModel N] {θ A B h x y : ZFSet.{u}}
    (ht : θ ∈ N) (hr : IsRegularCardinalIn N θ) (hw : ZFSet.omega.{u} ∈ θ)
    (ha : IsCountableElemSubmodel N A (heredCardLtIn N θ))
    (hb : IsCountableElemSubmodel N B (heredCardLtIn N θ))
    (hi : IsMemIso A B h) (hx : x ∈ A) (hy : y ∈ A) :
    apply h (ZFSet.pair x y) = ZFSet.pair (apply h x) (apply h y) := by
  obtain ⟨φ, -, hφ⟩ := PureDelta0.isPair 0 1 2
  let ρ : ℕ → ZFSet.{u} := fun | 0 => x | 1 => y | _ => ZFSet.pair x y
  have hm : ∀ i, ρ i ∈ A
    | 0 => hx
    | 1 => hy
    | _ + 2 => elemSubmodel_pair_mem ht hr hw ha.2.2 hx hy
  have hm' (i) : apply h (ρ i) ∈ B := apply_mem_codomain hi.1.1.1 (hm i)
  have hH : IsTransitiveClass {z | z ∈ heredCardLtIn N θ} :=
    fun _ _ hu hv ↦ heredCardLtIn_isTransitive ht hr.1 _ hu hv
  have h₁ := hφ _ hH ρ (fun i ↦ ha.2.2.1 (hm i))
  have h₂ := hφ _ hH (fun i ↦ apply h (ρ i)) (fun i ↦ hb.2.2.1 (hm' i))
  exact h₂.mp ((hb.2.2.2 φ _ hm').mp ((hi.realize_iff φ ρ hm).mp
    ((ha.2.2.2 φ ρ hm).mpr (h₁.mpr rfl))))

/-- A lifted isomorphism taking i to j and fixing the relation name
identifies rows i and j. The common function C assigns check names to pairs. -/
theorem rows_agree (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {θ A B h i j q σ C : ZFSet.{u}}
    (ht : θ ∈ M.carrier) (hr : IsRegularCardinalIn M.carrier θ) (hw : ZFSet.omega.{u} ∈ θ)
    (hp : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    (ha : IsCountableElemSubmodel M.carrier A (heredCardLtIn M.carrier θ))
    (hb : IsCountableElemSubmodel M.carrier B (heredCardLtIn M.carrier θ))
    (hi : IsMemIso A B h) (hfix : ∀ x ∈ A, x ∈ B → apply h x = x)
    (hpa : P.P ∈ A) (hla : P.le ∈ A) (hpb : P.P ∈ B) (hlb : P.le ∈ B)
    (hga : IsNGenericIn M.carrier P A q) (hgb : IsNGenericIn M.carrier P B q)
    {K : Set ZFSet.{u}} (hk : IsGeneric P K) (hq : q ∈ K)
    (hag : ∀ a ∈ A, a ∈ P.P → (a ∈ K ↔ apply h a ∈ K))
    (hs : IsName P.P σ) (hsa : σ ∈ A) (hsb : σ ∈ B)
    (hC : IsFunction C) (hca : C ∈ A) (hcb : C ∈ B)
    (hd : dom C = ZFSet.prod (aleph2In M.carrier) ZFSet.omega)
    (hc : ∀ x ∈ ZFSet.prod (aleph2In M.carrier) ZFSet.omega, apply C x = check P.one x)
    (hia : i ∈ A) (hij : apply h i = j) (hiκ : i ∈ aleph2In M.carrier)
    (hjκ : j ∈ aleph2In M.carrier) :
    ∀ n ∈ ZFSet.omega, (ZFSet.pair i n ∈ val K σ ↔ ZFSet.pair j n ∈ val K σ) := by
  have := M.model
  obtain ⟨-, hval⟩ := genericSubmodel_iso_eq_and_mem M P ht hr hw hp ha hb hi hpa hla
    (hfix _ hpa hpb) (hfix _ hla hlb) hga hgb hk hq (fun a hp ha ↦ hag a ha hp)
  intro n hn
  have hna := elemSubmodel_omega_subset ht hr hw ha.2.2 ⟨_, hpa⟩ hn
  have hnb := elemSubmodel_omega_subset ht hr hw hb.2.2 ⟨_, hpb⟩ hn
  let u := ZFSet.pair i n
  let v := ZFSet.pair j n
  have hu : u ∈ A := elemSubmodel_pair_mem ht hr hw ha.2.2 hia hna
  have he : apply h u = v := by
    rw [show u = ZFSet.pair i n from rfl, map_pair ht hr hw ha hb hi hia hna,
      hij, hfix n hna hnb]
  have hui : u ∈ ZFSet.prod (aleph2In M.carrier) ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨hiκ, hn⟩
  have hvj : v ∈ ZFSet.prod (aleph2In M.carrier) ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨hjκ, hn⟩
  have hud : u ∈ dom C := hd.symm ▸ hui
  have hCu := elemSubmodel_apply_mem ht hr ha.2.2 hca hu hC hud
  have hf := ((isMemIso_apply_and_restrict ht hr ha hb hi).1 C hca u hu _ hCu).mp
    (pair_apply_mem hC hud)
  rw [he, hfix C hca hcb, hc u hui] at hf
  rw [hc u hui] at hCu
  have hmap := apply_eq_of_mem hC hf
  rw [hc v hvj] at hmap
  have hres := (hval _ hCu σ hsa (isName_check P.one_mem_P _) hs).2
  rw [hmap.symm, hfix _ hsa hsb, val_check hk.one_mem, val_check hk.one_mem] at hres
  exact hres

end TopologyByExample.Forcing.CSIterCH
