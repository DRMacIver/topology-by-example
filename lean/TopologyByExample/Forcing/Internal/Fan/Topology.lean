/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Internal.Fan.Points
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# A fan of one-point compactifications

A neighbourhood of a centre contains all but finitely many tips of its
branch. A neighbourhood of infinity includes all but finitely many
entire branches. Neither requirement uses enumerations of the branches.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {A E D x y p q U V : ZFSet.{u}}

/-- A property holds away from an internal finite exceptional set. -/
def CofiniteOn (M : Set ZFSet.{u}) [TransitiveZF M] (A : ZFSet.{u}) (P : ZFSet.{u} → Prop) :=
  ∃ F ∈ finSubsetsIn M A, ∀ x ∈ A, x ∉ F → P x

namespace CofiniteOn

variable {P Q : ZFSet.{u} → Prop}

theorem of_all (ha : A ∈ M) (h : ∀ x ∈ A, P x) : CofiniteOn M A P :=
  ⟨_, empty_mem_finSubsetsIn ha, fun x hx _ ↦ h x hx⟩

theorem mono (h : CofiniteOn M A P) (f : ∀ x ∈ A, P x → Q x) : CofiniteOn M A Q := by
  obtain ⟨F, hf, hs⟩ := h
  exact ⟨F, hf, fun x hx hn ↦ f x hx (hs x hx hn)⟩

theorem and (ha : A ∈ M) (h : CofiniteOn M A P) (k : CofiniteOn M A Q) :
    CofiniteOn M A fun x ↦ P x ∧ Q x := by
  obtain ⟨F, hf, hs⟩ := h
  obtain ⟨G, hg, ht⟩ := k
  exact ⟨_, union_mem_finSubsetsIn ha hf hg, fun x hx hn ↦
    ⟨hs _ hx (fun h ↦ hn (ZFSet.mem_union.mpr (.inl h))),
      ht _ hx (fun h ↦ hn (ZFSet.mem_union.mpr (.inr h)))⟩⟩

theorem except (ha : A ∈ M) (hx : x ∈ A) (h : ∀ y ∈ A, y ≠ x → P y) : CofiniteOn M A P :=
  ⟨_, insert_mem_finSubsetsIn ha hx (empty_mem_finSubsetsIn ha), fun _ hy hn ↦
    h _ hy (fun e ↦ hn (ZFSet.mem_insert_iff.mpr (.inl e)))⟩

end CofiniteOn

namespace Fan

/-- The two cofinite neighbourhood conditions. -/
def Near (M : Set ZFSet.{u}) [TransitiveZF M] (A U : ZFSet.{u}) : Prop :=
  (∅ ∈ U → CofiniteOn M A (fun E ↦ branch E ⊆ U)) ∧
    ∀ E ∈ A, centre E ∈ U → CofiniteOn M E (fun x ↦ tip E x ∈ U)

/-- All internal opens. -/
def opens (M : Set ZFSet.{u}) [TransitiveZF M] (A : ZFSet.{u}) :=
  ZFSet.sep (Near M A) (powersetIn M (carrier A))

theorem opens_mem (ha : A ∈ M) : opens M A ∈ M := by
  unfold opens Near CofiniteOn branch centre tip
  in_model [carrier_mem ha]

theorem mem_opens (ha : A ∈ M) :
    U ∈ opens M A ↔ U ∈ M ∧ U ⊆ carrier A ∧ Near M A U := by
  rw [opens, ZFSet.mem_sep, mem_powersetIn (carrier_mem ha), and_assoc]

theorem topology (ha : A ∈ M) : IsTopology M (carrier A) (opens M A) := by
  have proj : ∀ U ∈ opens M A, U ⊆ carrier A := fun _ hu ↦ ((mem_opens ha).mp hu).2.1
  refine ⟨proj, (mem_opens ha).mpr ⟨carrier_mem ha, fun _ h ↦ h,
    fun _ ↦ .of_all ha (fun _ he _ hx ↦ total_sub A (branch_sub he hx)),
    fun E he _ ↦ .of_all (trans ha he)
      (fun _ hx ↦ total_sub A (branch_sub he (tip_mem hx)))⟩, ?_, ?_⟩
  · intro U hu V hv
    obtain ⟨hm, hs, hi, hc⟩ := (mem_opens ha).mp hu
    obtain ⟨hn, _, hj, hd⟩ := (mem_opens ha).mp hv
    refine (mem_opens ha).mpr ⟨inter_mem hm hn, fun _ h ↦ hs (ZFSet.mem_inter.mp h).1, ?_, ?_⟩
    · intro h
      obtain ⟨hu, hv⟩ := ZFSet.mem_inter.mp h
      exact ((hi hu).and ha (hj hv)).mono fun _ _ h _ hp ↦
        ZFSet.mem_inter.mpr ⟨h.1 hp, h.2 hp⟩
    intro E he h
    obtain ⟨hu, hv⟩ := ZFSet.mem_inter.mp h
    exact ((hc E he hu).and (trans ha he) (hd E he hv)).mono fun _ _ h ↦ ZFSet.mem_inter.mpr h
  intro B hb
  obtain ⟨hm, hs⟩ := (mem_powersetIn (opens_mem ha)).mp hb
  refine (mem_opens ha).mpr ⟨sUnion_mem hm, ?_, ?_, ?_⟩
  · intro p hp
    obtain ⟨U, hu, h⟩ := ZFSet.mem_sUnion.mp hp
    exact proj _ (hs hu) h
  · intro h
    obtain ⟨U, hu, h⟩ := ZFSet.mem_sUnion.mp h
    exact (((mem_opens ha).mp (hs hu)).2.2.1 h).mono fun _ _ hh _ hp ↦
      ZFSet.mem_sUnion.mpr ⟨U, hu, hh hp⟩
  intro E he h
  obtain ⟨U, hu, h⟩ := ZFSet.mem_sUnion.mp h
  exact (((mem_opens ha).mp (hs hu)).2.2.2 E he h).mono fun _ _ hp ↦
    ZFSet.mem_sUnion.mpr ⟨U, hu, hp⟩

/-- The bundled space, with the same points and topology. -/
def space (ha : A ∈ M) : Space M :=
  ⟨carrier A, opens M A, carrier_mem ha, opens_mem ha, topology ha⟩

end Fan

end TopologyByExample.Forcing.Internal
