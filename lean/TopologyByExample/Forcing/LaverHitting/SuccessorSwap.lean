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
public import TopologyByExample.Forcing.PPoint.LimitReflect
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily

/-!
# Turning a two-step table into a name for a table on the iterand

An entry ((p, σ), i) becomes the name for (σ, i) tagged by p.
The operation is absolute to the relevant H(θ), so the name remains
in the prescribed elementary submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverHitting.Successor

open TransitiveModel PPointLimit ZFFormula

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N A B : ZFSet.{u}}

private theorem image_mem (h : Model V θ N) (ha : A ∈ N) (hb : B ∈ N)
    {F : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V F)
    (hf : ∀ x ∈ A, ∃! y, F x y)
    (hs : ∀ x ∈ A, ∀ y, F x y → y ∈ heredCardLtIn V θ)
    {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hr : PureFormula R)
    (he : ∀ x ∈ A, ∀ y ∈ heredCardLtIn V θ,
      R {z | z ∈ heredCardLtIn V θ} (envCons x (envCons y (fun _ ↦ B))) ↔ F x y) :
    ∃ Y ∈ N, ∀ y, y ∈ Y ↔ ∃ x ∈ A, F x y := by
  have hm (x) (hx : x ∈ A) (y) (hy : F x y) :=
    ((mem_heredCardLtIn h.mem h.regular.1).mp (hs x hx y hy)).1
  obtain ⟨Y, hy, heq⟩ := replacement_of_definable hd (h.trans ha) fun x hx ↦ by
    obtain ⟨y, hxy, hu⟩ := hf x hx
    exact ⟨y, ⟨hm x hx y hxy, hxy⟩, fun z hz ↦ hu z hz.2⟩
  have hi (y) : y ∈ Y ↔ ∃ x ∈ A, F x y := (heq y).trans
    ⟨fun h ↦ h.2, fun ⟨x, hx, hf⟩ ↦ ⟨hm x hx y hf, x, hx, hf⟩⟩
  have hsurj : HasSurjectionIn V A Y := by
    refine ⟨_, pairSep_mem hd (h.trans ha) hy, ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩, fun y hy ↦ ?_⟩
    · obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
    · obtain ⟨y, hxy, hu⟩ := hf x hx
      refine ⟨y, ZFSet.mem_pairSep.mpr ⟨x, hx, y, (hi y).mpr ⟨x, hx, hxy⟩, rfl, hxy⟩, ?_⟩
      intro z hz
      obtain ⟨_, -, _, -, e, h'⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
      exact hu _ h'
    obtain ⟨x, hx, hxy⟩ := (hi y).mp hy
    exact ⟨x, hx, ZFSet.mem_pairSep.mpr ⟨x, hx, y, hy, rfl, hxy⟩⟩
  obtain ⟨κ, hk, hsmall⟩ :=
    exists_mem_hasInjectionIn_of_mem_heredCardLtIn h.mem h.regular.1 (h.elem.2.2.1 ha)
  have hyH := mem_heredCardLtIn_of_subset h.mem h.regular h.omega hy
    (fun y hy ↦ by
      obtain ⟨x, hx, hxy⟩ := (hi y).mp hy
      exact hs x hx y hxy)
    ⟨κ, hk, hasInjectionIn_trans hy (h.trans ha) (trans h.mem hk)
      (hasInjectionIn_of_hasSurjectionIn hy (h.trans ha) hsurj) hsmall⟩
  refine ⟨Y, ?_, hi⟩
  let ρ : ℕ → ZFSet.{u} := fun | 0 => A | _ => B
  have hρ (i) : ρ i ∈ N := by cases i <;> assumption
  have ht := heredCardLtIn_isTransitive h.mem h.regular.1
  let g : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | _ => 4
  obtain ⟨φ, hφ⟩ := PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff
    (PureFormula.bex 2 (hr.reindex g)))
  refine elemSubmodel_mem_of_unique_def h.elem.2.2 (φ := φ) hρ hyH fun X hx ↦ ?_
  rw [hφ {z | z ∈ heredCardLtIn V θ} (fun _ _ hu hv ↦ ht _ hu hv) _ (fun i ↦ by
    cases i with
    | zero => exact hx
    | succ i => exact h.elem.2.2.1 (hρ i))]
  have haux (x y) : envCons x (envCons y (envCons X ρ)) ∘ g =
      envCons x (envCons y (fun _ ↦ B)) := by funext i; rcases i with _ | _ | _ <;> rfl
  have hiff (y) (hy : y ∈ heredCardLtIn V θ) :
      (∃ x ∈ A, R {z | z ∈ heredCardLtIn V θ} (envCons x (envCons y (envCons X ρ)) ∘ g)) ↔
        y ∈ Y := by
    rw [hi]
    exact exists_congr fun x ↦ and_congr_right fun hxa ↦ by rw [haux]; exact he x hxa y hy
  constructor
  · intro hw
    ext y
    exact ⟨fun hy ↦ ((hw y (ht _ hx hy)).trans (hiff y (ht _ hx hy))).mp hy,
      fun hy ↦ ((hw y (ht _ hyH hy)).trans (hiff y (ht _ hyH hy))).mpr hy⟩
  rintro rfl y hy
  exact (hiff y hy).symm

private def Swap (o x y : ZFSet.{u}) : Prop :=
  ∃ a b i, x = ZFSet.pair (ZFSet.pair a b) i ∧
    y = ZFSet.pair (opairName o b (check o i)) a

private theorem parts {x y : ZFSet.{u}} {U : Set ZFSet.{u}} (ht : IsTransitiveClass U)
    (hh : ZFSet.pair x y ∈ U) : x ∈ U ∧ y ∈ U :=
  ⟨ht (ht hh (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl),
    ht (ht hh (ZFSet.mem_pair.mpr (Or.inr rfl))) (ZFSet.mem_pair.mpr (Or.inr rfl))⟩

private theorem swap_def (ho : B ∈ V) : Definable2 V (Swap B) := by
  have h := ((PureDelta0.isPair 5 4 2).and (PureDelta0.isPair 2 3 6)).toDefinablePred
    (M := V)
  have hc := (definable2_check ho).reindex (fun | 0 => 3 | _ => 1)
  have hop := (definable3_opairName ho).reindex (fun | 0 => 4 | 1 => 1 | _ => 0)
  have hd := h.and (hc.and (hop.and (PureDelta0.isPair 0 5 7).toDefinablePred))
  refine hd.ex.ex.ex.ex.ex.ex.of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨a, -, b, -, i, -, t, -, c, -, v, -, ⟨ht, hx⟩, hc, hv, hy⟩
    exact ⟨a, b, i, hx.trans (congrArg (fun z ↦ ZFSet.pair z i) ht),
      hy.trans (congrArg (fun z ↦ ZFSet.pair z a)
        (hv.trans (congrArg (opairName B b) hc)))⟩
  rintro ⟨a, b, i, hx, hy⟩
  have hp := parts trans (hx ▸ hρ 0 : ZFSet.pair (ZFSet.pair a b) i ∈ V)
  have hab := parts (U := V) trans hp.1
  have hc := check_mem ho hp.2
  exact ⟨a, hab.1, b, hab.2, i, hp.2, _, hp.1, _, hc,
    _, opairName_mem ho hab.2 hc, ⟨rfl, hx⟩, rfl, rfl, hy⟩

private theorem opair_hered (h : Model V θ N) {o x y : ZFSet.{u}}
    (ho : o ∈ heredCardLtIn V θ) (hx : x ∈ heredCardLtIn V θ) (hy : y ∈ heredCardLtIn V θ) :
    opairName o x y ∈ heredCardLtIn V θ := by
  have hf {a b} (ha : a ∈ heredCardLtIn V θ) (hb : b ∈ heredCardLtIn V θ) :
      upairName o a b ∈ heredCardLtIn V θ :=
    upair_mem_heredCardLtIn h.mem h.regular h.omega
      (pair_mem_heredCardLtIn h.mem h.regular h.omega ha ho)
      (pair_mem_heredCardLtIn h.mem h.regular h.omega hb ho)
  exact hf (hf hx hx) (hf hx hy)

/-- Replace the entries of a two-step table by pairs in a name for the quotient. -/
theorem swap_mem (h : Model V θ N) (ha : A ∈ N) (ho : B ∈ N)
    (hp : ∀ x ∈ A, ∃ a b i, x = ZFSet.pair (ZFSet.pair a b) i) :
    ∃ Y ∈ N, ∀ y, y ∈ Y ↔ ∃ a b i, ZFSet.pair (ZFSet.pair a b) i ∈ A ∧
      y = ZFSet.pair (opairName B b (check B i)) a := by
  have hh := heredCardLtIn_isTransitive h.mem h.regular.1
  have hH : IsTransitiveClass {z | z ∈ heredCardLtIn V θ} := fun _ _ hx hy ↦ hh _ hx hy
  have hoH := h.elem.2.2.1 ho
  have hh' (x) (hx : x ∈ A) := hh _ (h.elem.2.2.1 ha) hx
  have hp' (x) (hx : x ∈ A) : ∃! y, Swap B x y := by
    obtain ⟨a, b, i, rfl⟩ := hp x hx
    refine ⟨_, ⟨a, b, i, rfl, rfl⟩, ?_⟩
    rintro y ⟨a', b', i', heq, hy⟩
    obtain ⟨e, rfl⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact hy
  have hs (x) (hx : x ∈ A) (y) (hy : Swap B x y) : y ∈ heredCardLtIn V θ := by
    obtain ⟨a, b, i, rfl, rfl⟩ := hy
    obtain ⟨ht, hi⟩ := parts hH (hh' _ hx)
    obtain ⟨ha', hb⟩ := parts hH ht
    exact pair_mem_heredCardLtIn h.mem h.regular h.omega
      (opair_hered h hoH hb (check_mem_heredCardLtIn h.mem h.regular h.omega hoH hi)) ha'
  have h1 := ((PureDelta0.isPair 5 4 2).and (PureDelta0.isPair 2 3 6)).toPureFormula
  have h2 := pureFormula_isCheck.reindex (fun | 0 => 8 | 1 => 3 | _ => 1)
  have h3 := ((pureDelta0_isOpairName 8 4 1 0).and (PureDelta0.isPair 0 5 7)).toPureFormula
  have h4 := (h1.and (h2.and h3)).ex.ex.ex.ex.ex.ex
  obtain ⟨Y, hy, hyi⟩ := image_mem h ha ho (swap_def (h.trans ho)) hp' hs h4 (by
    intro x hx y _
    constructor
    · rintro ⟨a, -, b, -, i, -, t, -, c, -, v, -, ⟨ht, he⟩, ⟨f, -, hf, hi, hic⟩, hv, hy⟩
      have hc : c = check B i :=
        (apply_eq_of_mem hf.1 hic).symm.trans (hf.apply_eq hi)
      exact ⟨a, b, i, he.trans (congrArg (fun z ↦ ZFSet.pair z i) ht),
        hy.trans (congrArg (fun z ↦ ZFSet.pair z a)
          (hv.trans (congrArg (opairName B b) hc)))⟩
    rintro ⟨a, b, i, rfl, rfl⟩
    obtain ⟨ht, hi⟩ := parts hH (hh' _ hx)
    obtain ⟨ha', hb⟩ := parts hH ht
    have hc := check_mem_heredCardLtIn h.mem h.regular h.omega hoH hi
    exact ⟨a, ha', b, hb, i, hi, _, ht, _, hc, _, opair_hered h hoH hb hc, ⟨rfl, rfl⟩,
      exists_checkApprox_mem_heredCardLtIn h.mem h.regular h.omega hoH hi, rfl, rfl⟩)
  refine ⟨Y, hy, fun y ↦ (hyi y).trans ?_⟩
  exact ⟨fun ⟨_, hx, a, b, i, he, hz⟩ ↦ ⟨a, b, i, he ▸ hx, hz⟩,
    fun ⟨a, b, i, hx, hz⟩ ↦ ⟨_, hx, a, b, i, rfl, hz⟩⟩

end TopologyByExample.Forcing.LaverHitting.Successor
