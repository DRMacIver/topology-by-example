/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitMovingMinima
import all TopologyByExample.Theorems.ArtinianFiniteUnitMovingMinima
import TopologyByExample.Theorems.StabilizerEvaluation
import Mathlib.Tactic.TypeStar

/-!
# Closed points of spaces with an extreme specialization

At a generic point the dimension bound restricts all closed points at
once. In an Alexandrov R₀ space, closed points can be transposed as they
are also open. A trivial stabilizer then bounds the size of the space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The closed point is unique and must be fixed by every homeomorphism. -/
theorem HasGenericPoint.hfpp [HasGenericPoint X] [HasClosedPoint X]
    [CollectionwiseHausdorffSpace X] : HomeomorphismFixedPointProperty X := by
  obtain ⟨x, hx⟩ := HasGenericPoint.out (X := X)
  obtain ⟨p, hp⟩ := HasClosedPoint.exists_isClosed (X := X)
  constructor
  intro e
  have he : IsClosed ({e p} : Set X) := by simpa using e.isClosedMap _ hp
  exact ⟨p, PointStabilizers.unique_closed he hp (hx _) (hx _)⟩

/-- Two different closed points suffice for every neighbourhood assignment. -/
theorem HasGenericPoint.kernel [ArtinianSpace X] [HasGenericPoint X] [DimAtMostOneSpace X]
    (hh : ¬ CollectionwiseHausdorffSpace X) : VanDouwenDSpace X := by
  obtain ⟨x, hx⟩ := HasGenericPoint.out (X := X)
  obtain ⟨p, q, hp, hq, ne⟩ : ∃ p q : X, IsClosed ({p} : Set X) ∧
      IsClosed ({q} : Set X) ∧ p ≠ q := by
    by_contra! h
    apply hh
    constructor
    intro D hc hd
    have closed (i : D) : IsClosed ({i.val} : Set X) :=
      isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr i.property) hd hc
    exact ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, fun _ ↦ mem_univ _,
      fun i j n ↦ (n (Subtype.ext (h _ _ (closed i) (closed j)))).elim⟩
  intro N hN
  have hd : ({p, q} : Set X) ⊆ closedPoints X :=
    insert_subset hp (singleton_subset_iff.mpr hq)
  refine ⟨{p, q}, hp.union hq, ((finite_singleton _).insert _).isDiscrete_of_subset_closedPoints hd,
    eq_univ_of_forall fun y ↦ ?_⟩
  rcases AbelianHomeomorphismGroup.two_closed hp hq ne (hx p) (hx q) (hx y) with h | h
  · exact mem_iUnion₂.mpr ⟨p, Or.inl rfl, h.mem_open (hN _).2 (hN _).1⟩
  exact mem_iUnion₂.mpr ⟨q, Or.inr rfl, h.mem_open (hN _).2 (hN _).1⟩

namespace PointStabilizers

variable [R0Space X] [AlexandrovDiscrete X]

private theorem open_closed {x : X} (h : IsClosed ({x} : Set X)) :
    IsOpen ({x} : Set X) := by
  have e : nhdsKer ({x} : Set X) = {x} := Subset.antisymm
    (fun y k ↦ (mem_nhdsKer_singleton.mp k).symm.mem_closed h (mem_singleton x)) subset_nhdsKer
  exact e ▸ isOpen_nhdsKer

/-- Any closed point in an Alexandrov R₀ space is isolated. -/
theorem isolated_of_closed [HasClosedPoint X] : HasIsolatedPoint X := by
  obtain ⟨x, hx⟩ := HasClosedPoint.exists_isClosed (X := X)
  exact ⟨x, open_closed hx⟩

omit [TopologicalSpace X] [R0Space X] [AlexandrovDiscrete X] in
private theorem outside (h : 4 ≤ Cardinal.mk X) (a b c : X) :
    ∃ z, z ≠ a ∧ z ≠ b ∧ z ≠ c := by
  by_contra! hn
  have sub : (univ : Set X) ⊆ {a, b, c} := by
    intro x _
    simp only [mem_insert_iff, mem_singleton_iff]
    exact or_iff_not_imp_left.mpr fun k ↦ or_iff_not_imp_left.mpr (hn x k)
  have : Finite X := finite_univ_iff.mp ((toFinite _).subset sub)
  have small := (ncard_le_ncard sub).trans ((ncard_insert_le _ _).trans
    (Nat.add_le_add_right (ncard_insert_le b {c}) 1))
  rw [ncard_univ, ncard_singleton] at small
  rw [← Nat.cast_card] at h
  have : 4 ≤ Nat.card X := by exact_mod_cast h
  omega

private theorem interchange [DecidableEq X] {a b : X} (ha : IsClosed ({a} : Set X))
    (hb : IsClosed ({b} : Set X)) : Continuous (Equiv.swap a b) := by
  refine continuous_iff_continuousAt.mpr fun z ↦ ?_
  by_cases hz : z = a ∨ z = b
  · have ho : IsOpen ({z} : Set X) := by
      rcases hz with rfl | rfl
      · exact open_closed ha
      exact open_closed hb
    rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure z).mp ho]
    exact tendsto_pure_nhds _ _
  simp only [not_or] at hz
  have h : ({a, b} : Set X)ᶜ ∈ 𝓝 z :=
    (ha.union hb).isOpen_compl.mem_nhds (by simp [hz.1, hz.2])
  refine continuousAt_id.congr (Filter.mem_of_superset h fun w hw ↦ ?_)
  simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hw
  exact (Equiv.swap_apply_of_ne_of_ne hw.1 hw.2).symm

/-- A trivial point stabilizer in an Alexandrov R₀ space leaves room
for at most three points. -/
theorem stabilizers_r0 (h : 4 ≤ Cardinal.mk X) :
    ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  classical
  by_contra hn
  obtain ⟨p, hp⟩ := exists_injective_eval hn
  obtain ⟨q, ht⟩ : ∃ q : X, ∀ z, z ≠ p → z ≠ q → ¬ z ⤳ p := by
    by_cases he : ∃ q, q ≠ p ∧ q ⤳ p
    · obtain ⟨q, hq, k⟩ := he
      exact ⟨q, fun z hz hzp u ↦ hzp (eq_of_away hp _ _ hz hq
        (u.inseparable.trans k.inseparable.symm))⟩
    exact ⟨p, fun _ hz _ k ↦ he ⟨_, hz, k⟩⟩
  have closed (x : X) (hx : x ≠ p) (hy : x ≠ q) : IsClosed ({x} : Set X) := by
    refine isClosed_of_closure_subset fun z hz ↦ ?_
    have hs := specializes_iff_mem_closure.mpr hz
    exact eq_of_away hp z x (fun e ↦ ht x hx hy ((show z = p from e) ▸ hs))
      hx hs.inseparable.symm
  obtain ⟨a, ha, ha', _⟩ := outside h p q q
  obtain ⟨b, hb, hb', ne⟩ := outside h p q a
  have hs := interchange (closed a ha ha') (closed b hb hb')
  let e : X ≃ₜ X :=
    { toEquiv := Equiv.swap a b
      continuous_toFun := hs
      continuous_invFun := by
        change Continuous (Equiv.swap a b).symm
        rwa [Equiv.symm_swap] }
  have he : e = Homeomorph.refl X := hp (Equiv.swap_apply_of_ne_of_ne ha.symm hb.symm)
  exact ne ((Equiv.swap_apply_left a b).symm.trans (DFunLike.congr_fun he a))

end PointStabilizers

end TopologyByExample
