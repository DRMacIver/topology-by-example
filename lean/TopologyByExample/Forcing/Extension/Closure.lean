/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Extension.Domain
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The ZF axioms in a name extension

Collection in the ground supplies a set of possible witnesses, one or more
for every pair of a name and a condition that admits a witness. No well-order
of the ground or of the extension is used. Powerset uses the same covering
operation on the admissible names contained in `dom τ × P`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M}
  {H : ZFSet.{u} → Prop} {G : Set ZFSet.{u}} {τ a : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}

/-- Only indices with at least one witness need to be covered. -/
theorem TransitiveModel.collect_partial {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable2 M R) (ha : a ∈ M) :
    ∃ B ∈ M, ∀ x ∈ a, (∃ y ∈ M, R x y) → ∃ y ∈ B, R x y := by
  have he : Definable1 M fun x ↦ ∃ y ∈ M, R x y := by zfdef [hd]
  obtain ⟨B, hB, h⟩ := collection_of_definable hd (sep_mem_of_definable he ha)
    fun _ hx ↦ (ZFSet.mem_sep.mp hx).2
  exact ⟨B, hB, fun x hx hy ↦ h x (ZFSet.mem_sep.mpr ⟨hx, hy⟩)⟩

omit [TransitiveZF M] in
/-- Lift an external assignment of parameters. The resulting assignment is
external too. There is no assertion that the ground can choose names. -/
theorem nameExtension.lift (hρ : ∀ i, ρ i ∈ nameExtension M H G) :
    ∃ ν, (∀ i, ν i ∈ M) ∧ (∀ i, H (ν i)) ∧ val G ∘ ν = ρ :=
  ⟨fun i ↦ Classical.choose (hρ i), fun i ↦ (Classical.choose_spec (hρ i)).1,
    fun i ↦ (Classical.choose_spec (hρ i)).2.1, funext fun i ↦ (Classical.choose_spec (hρ i)).2.2⟩

namespace IsNameDomain

variable (D : IsNameDomain P H)
include D

theorem cover_values (hone : P.one ∈ G) {B : ZFSet.{u}} (hb : B ∈ M) :
    ∃ b ∈ nameExtension M H G, ∀ σ ∈ B, H σ → val G σ ∈ b := by
  obtain ⟨τ, hm, ht, he⟩ := D.cover (sep_mem_of_definable D.definable hb)
    fun _ hx ↦ (ZFSet.mem_sep.mp hx).2
  exact ⟨_, ⟨τ, hm, ht, rfl⟩, fun σ hσ hh ↦
    mem_val.mpr ⟨σ, _, he σ (ZFSet.mem_sep.mpr ⟨hσ, hh⟩), hone, rfl⟩⟩

theorem separation (hG : IsGeneric P G) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ nameExtension M H G) (a : ZFSet.{u}) (ha : a ∈ nameExtension M H G) :
    ∃ b ∈ nameExtension M H G, ∀ x : ZFSet.{u}, x ∈ b ↔
      x ∈ a ∧ Realize (nameExtension M H G) φ (envCons x ρ) := by
  obtain ⟨τ, hm, ht, rfl⟩ := ha
  obtain ⟨ν, hn, hv, rfl⟩ := nameExtension.lift hρ
  exact ⟨_, ⟨_, sepName_mem P D.definable hm φ hn, D.cut hm ht φ ν hn hv, rfl⟩,
    fun _ ↦ D.mem_sep hG hm ht φ hn hv⟩

/-- Any subset of the value of `τ` in the extension has an admissible
name in a fixed ground set, independently of its original name. -/
theorem nice_name (hG : IsGeneric P G) (hm : τ ∈ M) (ht : H τ)
    (ha : a ∈ nameExtension M H G) (hs : a ⊆ val G τ) :
    ∃ σ ∈ powersetIn M (ZFSet.prod (dom τ) P.P), H σ ∧ val G σ = a := by
  obtain ⟨η, hn, hv, rfl⟩ := ha
  let ν : ℕ → ZFSet.{u} := fun _ ↦ η
  let φ := ZFFormula.mem 0 1
  have hm' : ∀ i, ν i ∈ M := fun _ ↦ hn
  have ht' : ∀ i, H (ν i) := fun _ ↦ hv
  refine ⟨sepName P H τ φ ν, (mem_powersetIn (prod_mem (dom_mem hm) P.P_mem)).mpr
    ⟨sepName_mem P D.definable hm φ hm', ?_⟩, D.cut hm ht φ ν hm' ht', ?_⟩
  · intro z hz
    obtain ⟨_, hσ, _, hp, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hσ, hp⟩
  · ext x
    rw [D.mem_sep hG hm ht φ hm' ht']
    exact ⟨fun h ↦ h.2, fun h ↦ ⟨hs h, h⟩⟩

theorem powerset (hG : IsGeneric P G) (ha : a ∈ nameExtension M H G) :
    ∃ b ∈ nameExtension M H G, ∀ y : ZFSet.{u}, y ∈ b ↔ y ∈ nameExtension M H G ∧ y ⊆ a := by
  obtain ⟨τ, hm, ht, rfl⟩ := ha
  obtain ⟨b, hb, hc⟩ := D.cover_values hG.one_mem
    (powersetIn_mem (prod_mem (dom_mem hm) P.P_mem))
  obtain ⟨c, hcm, h⟩ := D.separation hG (.subset 0 1) (fun _ ↦ val G τ)
    (fun _ ↦ ⟨_, hm, ht, rfl⟩) b hb
  refine ⟨c, hcm, fun y ↦ ?_⟩
  rw [h]
  constructor
  · rintro ⟨hy, hs⟩
    have hym := D.transitive G hb hy
    exact ⟨hym, (ZFFormula.realize_subset (D.transitive G) hym).mp hs⟩
  · rintro ⟨hy, hs⟩
    obtain ⟨σ, hσ, hn, rfl⟩ := D.nice_name hG hm ht hy hs
    exact ⟨hc σ hσ hn, (ZFFormula.realize_subset (D.transitive G) hy).mpr hs⟩

theorem collection (hG : IsGeneric P G) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ nameExtension M H G) (a : ZFSet.{u}) (ha : a ∈ nameExtension M H G)
    (hex : ∀ x ∈ a, ∃ y ∈ nameExtension M H G,
      Realize (nameExtension M H G) φ (envCons x (envCons y ρ))) :
    ∃ b ∈ nameExtension M H G, ∀ x ∈ a, ∃ y ∈ b,
      Realize (nameExtension M H G) φ (envCons x (envCons y ρ)) := by
  obtain ⟨τ, hm, ht, rfl⟩ := ha
  obtain ⟨ν, hn, hv, rfl⟩ := nameExtension.lift hρ
  let R := fun z η ↦ H η ∧ ∃ σ ∈ dom τ, ∃ p ∈ P.P, z = ZFSet.pair σ p ∧
    ForcesOver P H φ p (envCons σ (envCons η ν))
  have hd := D.definable
  have hf := definable3_forcesOver P hd φ hn
  have hp := P.P_mem
  have hdom := dom_mem hm
  have hr : Definable2 M R := by unfold R; zfdef [hd, hf]
  obtain ⟨B, hB, hc⟩ := collect_partial hr (prod_mem hdom hp)
  obtain ⟨b, hb, hcover⟩ := D.cover_values hG.one_mem hB
  refine ⟨b, hb, fun x hx ↦ ?_⟩
  obtain ⟨σ, q, he, _, rfl⟩ := mem_val.mp hx
  have hs := mem_dom.mpr ⟨q, he⟩
  have hiff : ∀ η ∈ M, H η →
      (Realize (nameExtension M H G) φ (envCons (val G σ) (envCons (val G η) (val G ∘ ν))) ↔
        ∃ p ∈ G, ForcesOver P H φ p (envCons σ (envCons η ν))) := by
    intro η hη hw
    rw [show envCons (val G σ) (envCons (val G η) (val G ∘ ν)) =
        val G ∘ envCons σ (envCons η ν) from funext fun i ↦ by rcases i with _|_|i <;> rfl]
    exact D.truth hG φ (fun | 0 => trans hdom hs | 1 => hη | i+2 => hn i)
      (fun | 0 => D.child hm ht hs | 1 => hw | i+2 => hv i)
  obtain ⟨_, ⟨η, hη, hw, rfl⟩, hy⟩ := hex _ hx
  obtain ⟨p, hpg, hf⟩ := (hiff _ hη hw).mp hy
  obtain ⟨ξ, hξ, hh, _, _, _, _, heq, hf'⟩ :=
    hc _ (ZFSet.pair_mem_prod.mpr ⟨hs, hG.subset hpg⟩)
      ⟨η, hη, hw, σ, hs, p, hG.subset hpg, rfl, hf⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  exact ⟨_, hcover ξ hξ hh, (hiff ξ (trans hB hξ) hh).mpr ⟨_, hpg, hf'⟩⟩

/-- A name extension satisfying the domain conditions is a model of ZF. -/
theorem model (hG : IsGeneric P G) : TransitiveZF (nameExtension M H G) where
  trans := D.transitive G
  nonempty := ⟨∅, D.subset hG.one_mem (empty_mem M)⟩
  upair_mem := by
    rintro _ _ ⟨σ, hm, hs, rfl⟩ ⟨τ, hn, ht, rfl⟩
    exact ⟨_, upair_mem (pair_mem hm P.one_mem) (pair_mem hn P.one_mem),
      D.pair hm hs hn ht, val_upairName hG.one_mem⟩
  sUnion_mem := by
    rintro _ ⟨τ, hm, ht, rfl⟩
    exact ⟨_, unionName_mem P hm, D.union hm ht, val_unionName hG.toIsFilter⟩
  omega_mem := D.subset hG.one_mem omega_mem
  powerset := fun _ ha ↦ D.powerset hG ha
  separation := D.separation hG
  collection := D.collection hG

end IsNameDomain

end TopologyByExample.Forcing
