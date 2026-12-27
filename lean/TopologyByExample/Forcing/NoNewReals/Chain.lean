/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Submodels.CountableModel

/-!
# Internal chains of countable elementary submodels

A chain is a countable set of countable elementary submodels, linearly ordered by membership, such
that each member contains the set of its predecessors. No continuity is assumed, so that parts of
a chain are again chains.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ T N N' K x y A : ZFSet.{u}}

/-- An internal chain of countable elementary submodels of `H(θ)`. -/
structure IsChain (V : Set ZFSet.{u}) [TransitiveModel V] (θ T : ZFSet.{u}) : Prop where
  mem : T ∈ V
  countable : IsCountableIn V T
  model : ∀ N ∈ T, Model V θ N
  total : ∀ N ∈ T, ∀ K ∈ T, N ∈ K ∨ N = K ∨ K ∈ N
  coherent : ∀ N ∈ T, T ∩ N ∈ N

namespace IsChain

/-- A member of a chain is contained in the members containing it as an element. -/
theorem subset (h : IsChain V θ T) (hN : N ∈ T) (hK : K ∈ T) (hNK : N ∈ K) : N ⊆ K :=
  (h.model K hK).countable_subset hNK (h.model N hN).elem.2.1

/-- A part of the chain given by a bounded property with parameters in its members is a chain. -/
theorem part (h : IsChain V θ T) {P : ZFSet.{u} → Prop} {R : (ℕ → ZFSet.{u}) → Prop}
    (hR : PureDelta0 R) (l : List ZFSet.{u}) (hlV : ∀ x ∈ l, x ∈ V)
    (he : ∀ x, R (envCons x (envOfList l)) ↔ P x)
    (hl : ∀ N ∈ T, P N → (∀ x ∈ l, x ∈ N) ∨ ∀ K ∈ T, K ∈ N → ¬ P K) :
    IsChain V θ (ZFSet.sep P T) := by
  have hm {N} (hN : N ∈ ZFSet.sep P T) := ZFSet.mem_sep.mp hN
  have hT : ZFSet.sep P T ∈ V := sep_mem_of_definable ((hR.toDefinable1 (M := V) l hlV).of_iff
    fun ρ _ ↦ he (ρ 0)) h.mem
  refine ⟨hT, isCountableIn_of_subset hT h.mem ZFSet.sep_subset h.countable,
    fun N hN ↦ h.model N (hm hN).1, fun N hN K hK ↦ h.total N (hm hN).1 K (hm hK).1,
    fun N hN ↦ ?_⟩
  obtain ⟨hNT, hPN⟩ := hm hN
  have hc := h.coherent N hNT
  rcases hl N hNT hPN with hl | hno
  · have := (h.model N hNT).sep hc hR l hl fun x _ ↦ he x
    convert this using 1
    ext K
    simp only [ZFSet.mem_inter, ZFSet.mem_sep]
    tauto
  · refine (h.model N hNT).finite_mem hc ?_ ?_
    · refine Set.finite_empty.subset fun K hK ↦ ?_
      obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp hK
      exact hno K (hm h₁).1 h₂ (hm h₁).2
    · intro K hK
      obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp hK
      exact (hno K (hm h₁).1 h₂ (hm h₁).2).elim

/-- The predecessors of a member form a chain. -/
theorem below (h : IsChain V θ T) (hN : N ∈ T) : IsChain V θ (T ∩ N) := by
  have hNV := (h.model N hN).elem.1
  have hT := inter_mem h.mem hNV
  refine ⟨hT, isCountableIn_of_subset hT h.mem (fun _ h ↦ (ZFSet.mem_inter.mp h).1) h.countable,
    fun K hK ↦ h.model K (ZFSet.mem_inter.mp hK).1, fun K hK L hL ↦
      h.total K (ZFSet.mem_inter.mp hK).1 L (ZFSet.mem_inter.mp hL).1, fun K hK ↦ ?_⟩
  obtain ⟨hKT, hKN⟩ := ZFSet.mem_inter.mp hK
  have hs := h.subset hKT hN hKN
  convert h.coherent K hKT using 1
  ext x
  simp only [ZFSet.mem_inter]
  exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, hs h.2⟩, h.2⟩⟩

/-- The members from `N` on form a chain. -/
theorem above (h : IsChain V θ T) (hN : N ∈ T) :
    IsChain V θ (ZFSet.sep (fun K ↦ K = N ∨ N ∈ K) T) := by
  refine h.part (R := fun ρ ↦ ρ 0 = ρ 1 ∨ ρ 1 ∈ ρ 0) ((PureDelta0.eq 0 1).or (PureDelta0.mem 1 0))
    [N] (by simpa using (h.model N hN).elem.1) (fun _ ↦ Iff.rfl) fun K hK hP ↦ ?_
  rcases hP with rfl | hP
  · refine .inr fun L hL hLN hP ↦ ?_
    rcases hP with rfl | hP
    exacts [ZFSet.mem_irrefl _ hLN, ZFSet.mem_asymm hLN hP]
  · exact .inl (by simpa using hP)

/-- The members containing a given element form a chain. -/
theorem containing (h : IsChain V θ T) (hx : x ∈ V) :
    IsChain V θ (ZFSet.sep (fun K ↦ x ∈ K) T) :=
  h.part (R := fun ρ ↦ ρ 1 ∈ ρ 0) (PureDelta0.mem 1 0) [x] (by simpa using hx) (fun _ ↦ Iff.rfl)
    fun K _ hP ↦ .inl (by simpa using hP)

/-- A nonempty chain has a least member. -/
theorem exists_least (h : IsChain V θ T) (hne : ∃ N, N ∈ T) :
    ∃ N ∈ T, ∀ K ∈ T, K = N ∨ N ∈ K := by
  obtain ⟨N, hN, hm⟩ := ZFSet.mem_wf.has_min {N | N ∈ T} hne
  refine ⟨N, hN, fun K hK ↦ ?_⟩
  rcases h.total N hN K hK with h' | h' | h'
  exacts [.inr h', .inl h'.symm, (hm K hK h').elim]

/-- Two members of a chain without a last member are elements of a common member. -/
theorem exists_common (h : IsChain V θ T) (hno : ∀ N ∈ T, ∃ K ∈ T, N ∈ K) (hN : N ∈ T)
    (hK : K ∈ T) : ∃ L ∈ T, N ∈ L ∧ K ∈ L := by
  rcases h.total N hN K hK with h' | rfl | h'
  · obtain ⟨L, hL, hKL⟩ := hno K hK
    exact ⟨L, hL, h.subset hK hL hKL h', hKL⟩
  · obtain ⟨L, hL, hNL⟩ := hno N hN
    exact ⟨L, hL, hNL, hNL⟩
  · obtain ⟨L, hL, hNL⟩ := hno N hN
    exact ⟨L, hL, hNL, h.subset hN hL hNL h'⟩

end IsChain

/-- The image of a countable set under a definable function is countable. -/
theorem exists_countable_image {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 V P)
    (hA : A ∈ V) (hc : IsCountableIn V A) (hf : ∀ x ∈ A, ∃! y, y ∈ V ∧ P x y) :
    ∃ B ∈ V, IsCountableIn V B ∧ ∀ y, y ∈ B ↔ y ∈ V ∧ ∃ x ∈ A, P x y := by
  obtain ⟨B, hB, hBm⟩ := replacement_of_definable hP hA hf
  refine ⟨B, hB, isCountableIn_of_hasSurjectionIn hB hA ⟨_, pairSep_mem hP hA hB,
    ⟨fun z hz ↦ by
      obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, fun x hx ↦ ?_⟩, fun y hy ↦ ?_⟩ hc, hBm⟩
  · obtain ⟨y, ⟨hy, hxy⟩, hu⟩ := hf x hx
    refine ⟨y, ZFSet.mem_pairSep.mpr ⟨x, hx, y, (hBm y).mpr ⟨hy, x, hx, hxy⟩, rfl, hxy⟩,
      fun y' hy' ↦ ?_⟩
    obtain ⟨x', -, y'', hy'', he, h⟩ := ZFSet.mem_pairSep.mp hy'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hu _ ⟨((hBm _).mp hy'').1, h⟩
  · obtain ⟨-, x, hx, h⟩ := (hBm y).mp hy
    exact ⟨x, hx, ZFSet.mem_pairSep.mpr ⟨x, hx, y, hy, rfl, h⟩⟩

end TopologyByExample.Forcing.NoNewReals
