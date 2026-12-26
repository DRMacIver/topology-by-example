/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Evaluation
public import TopologyByExample.Forcing.Boolean.Elementary.BridgeForces
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reading members of a named set inside the generic submodel

An element of a named set that belongs to the generic submodel can be
read from a constituent name in the original elementary submodel.
It suffices to have an elementary generic contained in the full generic.
The argument applies equally to countable models and to models of size
`ℵ₁`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel


variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K A : ZFSet.{u}}
  {P : ForcingPoset V} {H G : Set ZFSet.{u}}

/-- The domain of a relation in an elementary submodel belongs to it. -/
theorem ElemModel.dom_mem (hK : ElemModel V θ K) (ha : A ∈ K) : dom A ∈ K := by
  have hm : dom A ∈ HThetaSpace V θ := by
    apply hK.subset (Forcing.dom_mem (hK.inside ha)) (hK.sUnion (hK.sUnion (hK.member ha)))
    intro x hx
    obtain ⟨p, hp⟩ := mem_dom.mp hx
    exact ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨_, hp,
      ZFSet.mem_pair.mpr (.inl rfl)⟩, ZFSet.mem_singleton.mpr rfl⟩
  apply hK.unique ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
    (PureDelta0.ball_dom 1 (PureDelta0.mem 0 1))) [A] (by simp [ha]) hm
  intro d _
  change (d ⊆ dom A ∧ dom A ⊆ d) ↔ _
  exact ⟨fun h ↦ ZFSet.ext fun _ ↦ ⟨fun hx ↦ h.1 hx, fun hx ↦ h.2 hx⟩,
    by rintro rfl; exact ⟨fun _ h ↦ h, fun _ h ↦ h⟩⟩

/-- Reflect a condition and a witness together. The defining formula has
the witness and the condition in its first two positions. -/
theorem IsElemGeneric.reflect_witness (h : IsElemGeneric P K H)
    (hK : ElemModel V θ K) (hp : P.P ∈ K) (hl : P.le ∈ K)
    (hg : IsGeneric P G) (hsub : H ⊆ G)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ K)
    (hd : Definable1 V fun p ↦ ∃ x ∈ HThetaSpace V θ, R p x)
    (he : ∀ p ∈ P.P, ∀ x ∈ HThetaSpace V θ,
      Realize (HThetaSpace V θ) φ (envCons x (envCons p ρ)) ↔ R p x)
    (hw : ∃ p ∈ G, ∃ x ∈ HThetaSpace V θ, R p x) :
    ∃ p ∈ H, ∃ x ∈ K, R p x := by
  let D := ZFSet.sep (fun p ↦ ∃ x ∈ HThetaSpace V θ, R p x) P.P
  have hdV : D ∈ V := sep_mem_of_definable hd P.P_mem
  have hdK : D ∈ K := by
    apply elemSubmodel_sep_mem hK.elem (heredCardLtIn_isTransitive hK.mem hK.regular.1)
      hρ hp (hK.subset hdV (hK.member hp) ZFSet.sep_subset) ZFSet.sep_subset (φ := .ex φ)
    intro p hpp
    rw [ZFSet.mem_sep, and_iff_right hpp, realize_ex]
    exact exists_congr fun x ↦ and_congr_right fun hx ↦ (he p hpp x hx).symm
  obtain ⟨p, hpg, hx⟩ := hw
  obtain ⟨q, hqh, hqd⟩ := h.meets_in_model hK hp hl hg hsub hdK
    ⟨p, hpg, ZFSet.mem_sep.mpr ⟨hg.subset hpg, hx⟩⟩
  obtain ⟨hqp, x, hxh, hr⟩ := ZFSet.mem_sep.mp hqd
  have hqρ : ∀ i, envCons q ρ i ∈ K := by
    rintro (_ | i)
    · exact h.subset_K hqh
    exact hρ i
  obtain ⟨y, hy, hyφ⟩ := elemSubmodel_witness hK.elem hqρ (φ := φ)
    ⟨x, hxh, (he q hqp x hxh).mpr hr⟩
  exact ⟨q, hqh, y, hy, (he q hqp y (hK.member hy)).mp hyφ⟩

namespace IsElemGeneric

variable (h : IsElemGeneric P K H) (hK : ElemModel V θ K) (hp : P.P ∈ K) (hl : P.le ∈ K)
  (hpow : powersetIn V P.P ∈ HThetaSpace V θ) (hg : IsGeneric P G) (hsub : H ⊆ G)
  {x a : ZFSet.{u}}

include h hK hp hl hpow hg hsub

/-- A generic-submodel value from a family of names can be read from a
member of that family which already lies in the elementary submodel. -/
theorem origin (ha : A ∈ K) (hn : ∀ σ ∈ A, IsName P.P σ)
    (hx : x ∈ genericSubmodel P K G) (hv : ∃ σ ∈ A, val G σ = x) :
    ∃ σ ∈ K, σ ∈ A ∧ val G σ = x := by
  obtain ⟨τ, hτ, ht, rfl⟩ := (mem_genericSubmodel_iff P hg.one_mem).mp hx
  obtain ⟨σ, hσ, he⟩ := hv
  have htV := hK.inside hτ
  have haV := hK.inside ha
  obtain ⟨p, hpg, heq⟩ := (truth_eq hg htV (trans haV hσ) ht (hn σ hσ)).mp he.symm
  obtain ⟨φ, hφ⟩ := pureFormula_forcesEq_on_names.{u}
  let sh : ℕ → ℕ := fun | 0 => 2 | 1 => 3 | 2 => 1 | 3 => 4 | _ => 0
  let R := fun q y ↦ y ∈ A ∧ ForcesEq P q τ y
  have hd : Definable1 V fun q ↦ ∃ y ∈ HThetaSpace V θ, R q y := by
    have hm := hK.space_mem
    change Definable1 V fun q ↦ ∃ y ∈ heredCardLtIn V θ, y ∈ A ∧ ForcesEq P q τ y
    zfdef [definable3_forcesEq P]
  have hρ := hK.listed (l := [P.P, P.le, τ, A]) (by simp [hp, hl, hτ, ha])
  have hf (q) (hq : q ∈ P.P) (y) (hy : y ∈ HThetaSpace V θ) :
      Realize (HThetaSpace V θ) ((ZFFormula.mem 0 5).and (φ.reindex sh))
        (envCons y (envCons q (envOfList [P.P, P.le, τ, A]))) ↔ R q y := by
    rw [realize_and, realize_mem, realize_reindex]
    refine and_congr_right fun hya ↦ ?_
    have hqH := hK.down (hK.member hp) hq
    apply hφ hK.toHThetaSize P hpow (hK.member hl) hqH (hK.member hτ) hy ht (hn y hya)
      _ rfl rfl rfl rfl rfl
    intro i
    change envCons y (envCons q _) (sh i) ∈ _
    rcases sh i with _ | _ | j
    · exact hy
    · exact hqH
    exact hK.member (hρ j)
  obtain ⟨q, hq, y, hy, hya, hfy⟩ := h.reflect_witness hK hp hl hg hsub hρ hd hf
    ⟨p, hpg, σ, hK.down (hK.member ha) hσ, hσ, heq⟩
  exact ⟨y, hy, hya, ((truth_eq hg htV (hK.inside hy) ht (hn y hya)).mpr
    ⟨q, hsub hq, hfy⟩).symm⟩

/-- A member of a named set in the generic submodel is the evaluation
of a constituent from the original submodel. -/
theorem constituent (ha : a ∈ K) (hn : IsName P.P a)
    (hx : x ∈ genericSubmodel P K G) (hv : x ∈ val G a) :
    ∃ σ ∈ K, σ ∈ dom a ∧ val G σ = x := by
  obtain ⟨σ, p, hσ, -, he⟩ := mem_val.mp hv
  refine h.origin hK hp hl hpow hg hsub (hK.dom_mem ha) ?_ hx
    ⟨σ, mem_dom.mpr ⟨p, hσ⟩, he⟩
  intro τ hτ
  obtain ⟨_, hτ'⟩ := mem_dom.mp hτ
  exact (hn.of_pair_mem hτ').1

end IsElemGeneric

end TopologyByExample.Forcing.Elementary
