/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Poset
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.SouslinPair.Coherent

/-!
# Coherence of partial assignments

We use either natural or countable ordinal indices for guides. Two assignments are
coherent if their values differ at only finitely many coordinates of the common domain.
We collect the operations that preserve coherence and the internal definition needed to
form posets of coherent assignments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {D E F s t v w p q i j k : ZFSet.{u}}

/-- The available indices. The larger alphabet accommodates one guide per tree node. -/
abbrev letters (V : Set ZFSet.{u}) [TransitiveModel V] (wide : Bool) :=
  match wide with
  | true => aleph1In V
  | false => ZFSet.omega

variable {wide : Bool}

/-- Both alphabets belong to the model. -/
theorem letters_mem : letters V wide ∈ V := by
  cases wide
  · exact omega_mem
  exact aleph1In_mem

/-- Both alphabets contain the natural numbers. -/
theorem omega_subset_letters : ZFSet.omega ⊆ letters V wide := by
  cases wide
  · exact fun _ h ↦ h
  exact omega_subset_aleph1In

/-- The size of an alphabet is at most the first uncountable cardinal. -/
theorem letters_subset : letters V wide ⊆ aleph1In V := by
  cases wide
  · exact omega_subset_aleph1In
  exact fun _ h ↦ h

/-- A countable partial assignment of guide indices to coordinates in `D`. -/
abbrev assignments (V : Set ZFSet.{u}) [TransitiveModel V] (D : ZFSet.{u}) (wide : Bool := false) :=
  cntPartialFunsIn V D (letters V wide)

/-- The assignments form a set in the model. -/
theorem assignments_mem (hD : D ∈ V) : assignments V D wide ∈ V :=
  cntPartialFunsIn_mem hD letters_mem

/-- Membership in the set of assignments. -/
theorem mem_assignments (hD : D ∈ V) :
    s ∈ assignments V D wide ↔ s ∈ V ∧ s ⊆ ZFSet.prod D (letters V wide) ∧
      IsFunction s ∧ IsCountableIn V (dom s) :=
  mem_cntPartialFunsIn hD letters_mem

/-- The empty assignment. -/
theorem empty_mem_assignments (hD : D ∈ V) : ∅ ∈ assignments V D wide := by
  refine (mem_assignments hD).mpr ⟨empty_mem V, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
  have he : dom (∅ : ZFSet.{u}) = ∅ :=
    ZFSet.ext fun _ ↦ ⟨fun h ↦ (ZFSet.notMem_empty _ (mem_dom.mp h).choose_spec).elim,
      fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
  rw [he]
  exact isCountableIn_empty

/-- Assignment domains are contained in the set of coordinates. -/
theorem dom_sub (hD : D ∈ V) (hs : s ∈ assignments V D wide) : dom s ⊆ D := by
  intro x hx
  obtain ⟨y, hy⟩ := mem_dom.mp hx
  exact (ZFSet.pair_mem_prod.mp (((mem_assignments hD).mp hs).2.1 hy)).1

/-- Countability of the domain suffices for countability of the whole assignment. -/
theorem assignment_countable (hD : D ∈ V) (hs : s ∈ assignments V D wide) :
    IsCountableIn V s := by
  have he := letters_mem (V := V) (wide := wide)
  obtain ⟨hm, hp, hf, hc⟩ := (mem_assignments hD).mp hs
  refine SouslinPair.countable_of_relation hm (dom_mem hm) hc
    (R := fun z j ↦ ∃ a ∈ letters V wide, z = ZFSet.pair j a) (by zfdef) ?_ ?_
  · intro z hz
    obtain ⟨j, -, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hp hz)
    exact ⟨_, mem_dom.mpr ⟨a, hz⟩, a, ha, rfl⟩
  rintro _ hz _ hz' j _ ⟨a, -, rfl⟩ ⟨b, -, rfl⟩
  rw [hf.2 j a b hz hz']

/-- An assignment may be viewed on any larger set of coordinates. -/
theorem assignments_mono (hD : D ∈ V) (hE : E ∈ V) (h : D ⊆ E) :
    assignments V D wide ⊆ assignments V E wide := by
  intro s hs
  obtain ⟨hm, hp, hf, hc⟩ := (mem_assignments hD).mp hs
  refine (mem_assignments hE).mpr ⟨hm, fun x hx ↦ ?_, hf, hc⟩
  obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp (hp hx)
  exact ZFSet.pair_mem_prod.mpr ⟨h hi, hj⟩

/-- Restrict an assignment to another set of coordinates. -/
theorem restrict_assignment (hD : D ∈ V) (hE : E ∈ V) (hs : s ∈ assignments V D wide) :
    restrict s E ∈ assignments V E wide := by
  obtain ⟨hm, hp, hf, hc⟩ := (mem_assignments hD).mp hs
  refine (mem_assignments hE).mpr ⟨restrict_mem hm hE, fun x hx ↦ ?_,
    isFunction_restrict hf, isCountableIn_of_subset (dom_mem (restrict_mem hm hE))
      (dom_mem hm) ?_ hc⟩
  · obtain ⟨hx, i, hi, j, rfl⟩ := mem_restrict.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (hp hx)).2⟩
  · rw [dom_restrict]
    exact fun _ h ↦ (ZFSet.mem_inter.mp h).1

/-- The coordinates at which both graphs give values, and the values differ. -/
def clashes (s t : ZFSet.{u}) : Set ZFSet.{u} :=
  {i | ∃ j k, ZFSet.pair i j ∈ s ∧ ZFSet.pair i k ∈ t ∧ j ≠ k}

/-- Agreement up to finitely many changes on the common domain. -/
def Coherent (s t : ZFSet.{u}) : Prop := (clashes s t).Finite

/-- Agreement on every coordinate of the common domain. -/
def Agree (s t : ZFSet.{u}) : Prop :=
  ∀ i j k, ZFSet.pair i j ∈ s → ZFSet.pair i k ∈ t → j = k

/-- Agreement is symmetric. -/
theorem Agree.symm (h : Agree s t) : Agree t s :=
  fun i j k h₁ h₂ ↦ (h i k j h₂ h₁).symm

/-- Agreement implies coherence. -/
theorem Agree.coherent (h : Agree s t) : Coherent s t := by
  refine Set.finite_empty.subset ?_
  rintro i ⟨j, k, h₁, h₂, h₃⟩
  exact (h₃ (h i j k h₁ h₂)).elim

/-- An assignment is coherent with itself. -/
theorem coherent_self (h : IsFunction s) : Coherent s s :=
  Agree.coherent h.2

/-- An empty graph agrees with every graph. -/
theorem agree_empty : Agree (∅ : ZFSet.{u}) t :=
  fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim

/-- Coherence is symmetric. -/
theorem Coherent.symm (h : Coherent s t) : Coherent t s := by
  refine h.subset ?_
  rintro i ⟨j, k, h₁, h₂, h₃⟩
  exact ⟨k, j, h₂, h₁, h₃.symm⟩

/-- Deleting pairs from either graph preserves coherence. -/
theorem Coherent.mono (h : Coherent s t) (hs : v ⊆ s) (ht : w ⊆ t) :
    Coherent v w := by
  refine h.subset ?_
  rintro i ⟨j, k, h₁, h₂, h₃⟩
  exact ⟨j, k, hs h₁, ht h₂, h₃⟩

/-- The union of two graphs coherent with a third is coherent with it too. -/
theorem Coherent.union (h : Coherent s t) (h' : Coherent v t) : Coherent (s ∪ v) t := by
  refine (Set.Finite.union h h').subset ?_
  rintro i ⟨j, k, h₁, h₂, h₃⟩
  rcases ZFSet.mem_union.mp h₁ with h₁ | h₁
  · exact Or.inl ⟨j, k, h₁, h₂, h₃⟩
  · exact Or.inr ⟨j, k, h₁, h₂, h₃⟩

/-- An intermediate graph covering the overlap allows composition of two coherences. -/
theorem Coherent.trans (h : Coherent s t) (h' : Coherent t v)
    (hdom : dom s ∩ dom v ⊆ dom t) : Coherent s v := by
  refine (Set.Finite.union h h').subset ?_
  rintro i ⟨j, k, h₁, h₂, h₃⟩
  obtain ⟨l, hl⟩ := mem_dom.mp (hdom (ZFSet.mem_inter.mpr
    ⟨mem_dom.mpr ⟨j, h₁⟩, mem_dom.mpr ⟨k, h₂⟩⟩))
  by_cases h₀ : j = l
  · exact Or.inr ⟨l, k, hl, h₂, h₀ ▸ h₃⟩
  · exact Or.inl ⟨j, l, h₁, hl, h₀⟩

/-- The union of agreeing assignments is an assignment. -/
theorem union_assignment (hD : D ∈ V) (hs : s ∈ assignments V D wide)
    (ht : t ∈ assignments V D wide) (ha : Agree s t) : s ∪ t ∈ assignments V D wide := by
  obtain ⟨hm, hp, hf, hc⟩ := (mem_assignments hD).mp hs
  obtain ⟨hm', hp', hf', hc'⟩ := (mem_assignments hD).mp ht
  refine (mem_assignments hD).mpr ⟨union_mem hm hm', fun _ h ↦
    (ZFSet.mem_union.mp h).elim (fun h ↦ hp h) (fun h ↦ hp' h), ⟨fun x hx ↦
      (ZFSet.mem_union.mp hx).elim (hf.1 x) (hf'.1 x), ?_⟩, ?_⟩
  · intro a b c hb hc
    rcases ZFSet.mem_union.mp hb with hb | hb <;> rcases ZFSet.mem_union.mp hc with hc | hc
    exacts [hf.2 a b c hb hc, ha a b c hb hc, ha.symm a b c hb hc, hf'.2 a b c hb hc]
  · refine isCountableIn_of_subset (dom_mem (union_mem hm hm')) (union_mem (dom_mem hm)
      (dom_mem hm')) ?_ (isCountableIn_union (dom_mem hm) (dom_mem hm') hc hc')
    intro a h
    obtain ⟨b, hb⟩ := mem_dom.mp h
    exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hb).imp
      (fun h ↦ mem_dom.mpr ⟨b, h⟩) fun h ↦ mem_dom.mpr ⟨b, h⟩)

/-- A copy of coherence using only bounded quantifiers in the model. -/
def CoherentIn (V : Set ZFSet.{u}) [TransitiveModel V] (D s t : ZFSet.{u}) : Prop :=
  ∃ E ∈ b3FinSubsetsIn V D, ∀ i ∈ D, i ∉ E → ∀ j ∈ aleph1In V, ∀ k ∈ aleph1In V,
    ZFSet.pair i j ∈ s → ZFSet.pair i k ∈ t → j = k

/-- The internal and external definitions coincide on assignments. -/
theorem coherentIn_iff (hD : D ∈ V) (hs : s ∈ assignments V D wide)
    (ht : t ∈ assignments V D wide) : CoherentIn V D s t ↔ Coherent s t := by
  have hs' := ((mem_assignments hD).mp hs).2.1
  have ht' := ((mem_assignments hD).mp ht).2.1
  constructor
  · rintro ⟨E, he, h⟩
    refine ((mem_finSubsetsIn_iff hD).mp he).2.subset ?_
    rintro i ⟨j, k, h₁, h₂, h₃⟩
    obtain ⟨hi, hj⟩ := ZFSet.pair_mem_prod.mp (hs' h₁)
    have hk := (ZFSet.pair_mem_prod.mp (ht' h₂)).2
    exact of_not_not fun hn ↦ h₃ (h i hi hn j (letters_subset hj) k (letters_subset hk) h₁ h₂)
  · intro h
    have he : ∀ i ∈ clashes s t, i ∈ D := by
      rintro i ⟨j, k, h₁, -⟩
      exact (ZFSet.pair_mem_prod.mp (hs' h₁)).1
    obtain ⟨E, -, -, hE⟩ := CohenSymmetry.realise_finite h fun _ hi ↦ trans hD (he _ hi)
    refine ⟨E, (mem_finSubsetsIn_iff hD).mpr ⟨fun i hi ↦ he _ ((hE i).mp hi),
      h.subset fun i hi ↦ (hE i).mp hi⟩, ?_⟩
    intro i _ hi j _ k _ h₁ h₂
    exact of_not_not fun hn ↦ hi ((hE i).mpr ⟨j, k, h₁, h₂, hn⟩)

/-- Coherence is a definable relation on the set of assignments. -/
theorem definable_coherentIn (hD : D ∈ V) : Definable2 V (CoherentIn V D) := by
  have hF := b3FinSubsetsIn_mem hD
  have h1 := aleph1In_mem (M := V)
  unfold CoherentIn
  zfdef

end TopologyByExample.Forcing.CapturePatterns
