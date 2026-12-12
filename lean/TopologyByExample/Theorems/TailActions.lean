/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtensionHSpace
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.OpenProblems.Solutions.TailSweep
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Spaces with an ordered tail

The base and the added chain meet at a point comparable in the specialization
preorder to every point of the space. This suffices for contractibility.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

open scoped unitInterval

private noncomputable def relativeStep (p : X) {f g : C(X, X)} (he : f p = g p)
    (h : ∀ x, f x ⤳ g x) : f.HomotopyRel g {p} := by
  classical
  let S : Set (I × X) := Prod.fst ⁻¹' ({1} : Set I)
  have hs : IsClosed S := isClosed_singleton.preimage continuous_fst
  exact {
    toFun := S.piecewise (g ∘ Prod.snd) (f ∘ Prod.snd)
    continuous_toFun := hs.continuous_piecewise_of_specializes
      (g.continuous.comp continuous_snd) (f.continuous.comp continuous_snd) (fun q ↦ h q.2)
    map_zero_left := fun x ↦ by simp [S, Set.piecewise]
    map_one_left := fun x ↦ by simp [S, Set.piecewise]
    prop' := by rintro t _ rfl; simp [Set.piecewise, he] }

/-- A point comparable with every other point gives a contraction in two stages. -/
noncomputable def pointedContractionOfComparable (p : X) (h : ∀ x, x ⤳ p ∨ p ⤳ x) :
    (ContinuousMap.const X p).HomotopyRel (ContinuousMap.id X) {p} := by
  classical
  let f : X → X := fun x ↦ if x ⤳ p then x else p
  have hf : Continuous f := by
    apply continuous_def.mpr
    intro U hu
    by_cases hp : p ∈ U
    · have e : f ⁻¹' U = univ := by
        apply eq_univ_of_forall
        intro x
        change (if x ⤳ p then x else p) ∈ U
        split
        · exact specializes_iff_forall_open.mp ‹x ⤳ p› U hu hp
        exact hp
      exact e.symm ▸ isOpen_univ
    have e : f ⁻¹' U = U := by
      ext x
      change (if x ⤳ p then x else p) ∈ U ↔ x ∈ U
      split
      · rfl
      exact iff_of_false hp fun hx ↦ hp (specializes_iff_forall_open.mp
        ((h x).resolve_left ‹¬ x ⤳ p›) U hu hx)
    exact e.symm ▸ hu
  let g : C(X, X) := ⟨f, hf⟩
  have he : g p = p := by simp [g, f]
  have hi : g.HomotopyRel (ContinuousMap.id X) {p} := by
    apply relativeStep p he
    intro x
    change (if x ⤳ p then x else p) ⤳ x
    split
    · exact specializes_rfl
    exact (h x).resolve_left ‹¬ x ⤳ p›
  refine (relativeStep p (f := g) (g := ContinuousMap.const X p) he ?_).symm.trans hi
  intro x
  change (if x ⤳ p then x else p) ⤳ p
  split
  · assumption
  exact specializes_rfl

namespace OpenNatExtension

/-- A natural-number tail gives a contractible extension. -/
private theorem comparable (x : OpenNatExtension X) : x ⤳ inr 0 ∨ inr 0 ⤳ x := by
  rcases x with x | n
  · exact Or.inl (specializes_iff_forall_open.mpr fun _ hu hx ↦ hu.2.2 ⟨0, hx⟩ x)
  exact Or.inr (specializes_iff_forall_open.mpr fun _ hu hx ↦ hu.2.1 n 0 (Nat.zero_le n) hx)

/-- Contract the extension onto the first point of the tail. -/
theorem contractible : ContractibleSpace (OpenNatExtension X) :=
  (contractible_iff_id_nullhomotopic _).mpr
    ⟨_, ⟨(pointedContractionOfComparable _ comparable).symm.toHomotopy⟩⟩

/-- The constant multiplication at the first point of the tail has a homotopy unit. -/
theorem admitsHSpace : AdmitsHSpaceStructure (OpenNatExtension X) :=
  admitsHSpace_of_pointed_contraction _ (pointedContractionOfComparable _ comparable)

/-- Every point lies inside a compact open initial segment. -/
theorem weaklyLocallyCompact : WeaklyLocallyCompactSpace (OpenNatExtension X) := by
  have hc (n : ℕ) : IsCompact (upTo (B := X) n) := by
    refine isCompact_iff_finite_subcover.mpr fun U hu hcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (show inr n ∈ upTo n from (le_rfl : n ≤ n)))
    refine ⟨{i}, fun x hx ↦ mem_biUnion (Finset.mem_singleton_self i) ?_⟩
    rcases x with x | m
    · exact (hu i).2.2 ⟨n, hi⟩ x
    exact (hu i).2.1 n m hx hi
  constructor
  rintro (x | n)
  · exact ⟨_, hc 0, (isOpen_upTo 0).mem_nhds trivial⟩
  exact ⟨_, hc n, (isOpen_upTo n).mem_nhds (le_rfl : n ≤ n)⟩

end OpenNatExtension

namespace RightOrderOmegaOneTail

/-- The first added ordinal is comparable with every point. -/
private theorem comparable (x : RightOrderOmegaOneTail X) : x ⤳ inr ⊥ ∨ inr ⊥ ⤳ x := by
  rcases x with x | α
  · exact Or.inl (specializes_inl_inr x ⊥)
  exact Or.inr (specializes_inr_inr bot_le)

/-- Contract the extension onto the first point of the tail. -/
theorem contractible : ContractibleSpace (RightOrderOmegaOneTail X) :=
  (contractible_iff_id_nullhomotopic _).mpr
    ⟨_, ⟨(pointedContractionOfComparable _ comparable).symm.toHomotopy⟩⟩

/-- The constant multiplication at the first point of the tail has a homotopy unit. -/
theorem admitsHSpace : AdmitsHSpaceStructure (RightOrderOmegaOneTail X) :=
  admitsHSpace_of_pointed_contraction _ (pointedContractionOfComparable _ comparable)

open Order

private def Previous (x y : RightOrderOmegaOneTail X) : Prop :=
  x ⤳ y ∧ x ≠ y ∧ ∀ z, z ⤳ y → z ≠ y → z ⤳ x

private theorem Previous.map {x y : RightOrderOmegaOneTail X} (h : Previous x y)
    (e : RightOrderOmegaOneTail X ≃ₜ RightOrderOmegaOneTail X) : Previous (e x) (e y) := by
  refine ⟨h.1.map e.continuous, e.injective.ne h.2.1, fun z hz hn ↦ ?_⟩
  have hs := hz.map e.symm.continuous
  rw [e.symm_apply_apply] at hs
  simpa using (h.2.2 _ hs (fun he ↦ hn (e.symm_apply_eq.mp he))).map e.continuous

private theorem tail_le {α β : OmegaOne} (h : (inr α : RightOrderOmegaOneTail X) ⤳ inr β) :
    α ≤ β :=
  specializes_iff_forall_open.mp h _ (isOpen_upTo β) (le_rfl : β ≤ β)

private theorem tail_of_above {x : RightOrderOmegaOneTail X} {α : OmegaOne}
    (h : inr α ⤳ x) : ∃ β, x = inr β := by
  rcases x with x | β
  · obtain ⟨y, hy⟩ := specializes_iff_forall_open.mp h _
      isOpenEmbedding_inl.isOpen_range ⟨x, rfl⟩
    exact (inl_ne_inr y α hy).elim
  exact ⟨β, rfl⟩

private theorem previous_succ (α : OmegaOne) :
    Previous (inr α : RightOrderOmegaOneTail X) (inr (succ α)) := by
  refine ⟨specializes_inr_inr (le_succ α), fun h ↦ (lt_succ α).ne (inr_injective h), ?_⟩
  rintro (x | β) h hn
  · exact specializes_inl_inr x α
  exact specializes_inr_inr (lt_succ_iff.mp ((tail_le h).lt_of_ne
    (fun he ↦ hn (congrArg inr he))))

private theorem previous_eq {x : RightOrderOmegaOneTail X} {α : OmegaOne}
    (h : Previous x (inr (succ α))) : x = inr α := by
  have hp := previous_succ (X := X) α
  have hs := h.2.2 _ hp.1 hp.2.1
  obtain ⟨β, rfl⟩ := tail_of_above hs
  exact congrArg inr ((tail_le (hp.2.2 _ h.1 h.2.1)).antisymm (tail_le hs))

private theorem no_previous {μ : OmegaOne} (hm : IsSuccLimit μ)
    {x : RightOrderOmegaOneTail X} (h : Previous x (inr μ)) : False := by
  have hs (β : OmegaOne) (hb : β < μ) : inr β ⤳ x :=
    h.2.2 _ (specializes_inr_inr hb.le) (fun he ↦ hb.ne (inr_injective he))
  obtain ⟨β, rfl⟩ := tail_of_above (hs ⊥ hm.bot_lt)
  have hb := (tail_le h.1).lt_of_ne (fun he ↦ h.2.1 (congrArg inr he))
  exact (lt_succ β).not_ge (tail_le (hs _ (hm.succ_lt hb)))

/-- Distinct finite distances above a limit ordinal distinguish infinitely many orbits. -/
theorem not_finitelyManyOrbits : ¬ FinitelyManyOrbitsSpace (RightOrderOmegaOneTail X) := by
  intro h
  obtain ⟨μ, hm, _⟩ := OmegaOne.exists_isSuccLimit_of_not_bddAbove
    not_bddAbove_univ not_bddAbove_univ
  let a : ℕ → OmegaOne := Nat.rec μ fun _ β ↦ succ β
  have := h.out
  refine @_root_.not_finite ℕ inferInstance ?_
  apply Finite.of_injective (fun n : ℕ ↦
    Quotient.mk (homeoOrbitSetoid (RightOrderOmegaOneTail X)) (inr (a n)))
  intro n m hq
  obtain ⟨e, he⟩ := Quotient.exact hq
  clear hq
  change e (inr (a n)) = inr (a m) at he
  induction n generalizing m with
  | zero =>
    cases m with
    | zero => rfl
    | succ m =>
      have hp := (previous_succ (a m)).map e.symm
      rw [show succ (a m) = a (m + 1) from rfl, ← he, e.symm_apply_apply] at hp
      exact (no_previous hm hp).elim
  | succ n ih =>
    have hp := (previous_succ (a n)).map e
    rw [show succ (a n) = a (n + 1) from rfl, he] at hp
    cases m with
    | zero => exact (no_previous hm hp).elim
    | succ m => exact congrArg Nat.succ (ih (m := m) (previous_eq (α := a m) hp))

end RightOrderOmegaOneTail

end TopologyByExample
