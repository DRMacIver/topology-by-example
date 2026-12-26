/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnstablePoint
public import TopologyByExample.Theorems.SparseTwin012
public import Mathlib.Topology.Homotopy.Equiv

/-!
# Removing a homotopically unstable point

An instantaneous push gives a homotopy inverse to the inclusion of the
punctured space. Arbitrarily small pushes suffice to invert the inclusion
on compact subsets and hence on generalized homotopy groups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function ContinuousMap
open scoped unitInterval

namespace TopologyByExample.UnstablePoint

/-- The inclusion of the punctured space is a homotopy equivalence
if the point can be avoided at every positive time. -/
theorem InstantPush.homotopyEquiv {X : Type*} [TopologicalSpace X] {a : X} (h : InstantPush a) :
    ∃ e : ({a}ᶜ : Set X) ≃ₕ X, e.toFun = subtypeVal _ := by
  obtain ⟨H, hH, h₀, hm⟩ := h
  let i := subtypeVal ({a}ᶜ : Set X)
  let g : C(X, ({a}ᶜ : Set X)) := ⟨fun x ↦ ⟨H (x, 1), hm x 1 zero_lt_one⟩,
    (hH.comp (continuous_id.prodMk continuous_const)).subtype_mk _⟩
  refine ⟨⟨i, g, Homotopic.symm ?_, Homotopic.symm ?_⟩, rfl⟩
  · have hn (p : I × ↥({a}ᶜ : Set X)) : H (i p.2, p.1) ≠ a := by
      by_cases hz : p.1 = 0
      · rw [hz, h₀]
        exact p.2.property
      exact hm _ _ (unitInterval.pos_iff_ne_zero.mpr hz)
    exact ⟨{
      toFun := fun p ↦ ⟨H (i p.2, p.1), hn p⟩
      continuous_toFun := (hH.comp ((i.continuous.comp continuous_snd).prodMk
        continuous_fst)).subtype_mk _
      map_zero_left := fun x ↦ Subtype.ext (h₀ (i x))
      map_one_left := fun _ ↦ rfl }⟩
  · exact ⟨{
      toFun := fun p ↦ H (p.2, p.1)
      continuous_toFun := hH.comp continuous_swap
      map_zero_left := h₀
      map_one_left := fun _ ↦ rfl }⟩

variable {X : Type*} [MetricSpace X] {a : X}

/-- A push into the punctured space can be chosen to fix any compact part of it.
The composite with the inclusion is homotopic to the identity relative to that part. -/
theorem SmallPushes.returns (h : SmallPushes a) {K : Set ↥({a}ᶜ : Set X)} (hk : IsCompact K) :
    ∃ g : C(X, ({a}ᶜ : Set X)), (ContinuousMap.id X).HomotopicRel
      ((subtypeVal _).comp g) (subtypeVal _ '' K) ∧ ∀ x ∈ K, g x.val = x := by
  let i := subtypeVal ({a}ᶜ : Set X)
  have ho := (hk.image i.continuous).isClosed.isOpen_compl
  have ha : a ∈ (i '' K)ᶜ := by
    rintro ⟨x, -, he⟩
    exact x.property he
  obtain ⟨H, hH, h₀, -, hm, hs⟩ := h.localize ho ha zero_lt_one
  let g : C(X, ({a}ᶜ : Set X)) := ⟨fun x ↦ ⟨H (x, 1), hm x⟩,
    (hH.comp (continuous_id.prodMk continuous_const)).subtype_mk _⟩
  refine ⟨g, ⟨{
    toFun := fun p ↦ H (p.2, p.1)
    continuous_toFun := hH.comp continuous_swap
    map_zero_left := h₀
    map_one_left := fun _ ↦ rfl
    prop' := fun t x hx ↦ hs x (not_not.mpr hx) t }⟩, fun x hx ↦ ?_⟩
  exact Subtype.ext (hs _ (not_not.mpr (mem_image_of_mem i hx)) 1)

/-- Removing the point preserves generalized homotopy groups, including path
components when the indexing type is empty. -/
theorem SmallPushes.bijective_homotopyGroupMap (h : SmallPushes a) (N : Type*)
    (x : ↥({a}ᶜ : Set X)) : Bijective (homotopyGroupMap (N := N) (subtypeVal _) x) := by
  let i := subtypeVal ({a}ᶜ : Set X)
  constructor
  · intro A B
    refine Quotient.inductionOn₂ A B fun p q hpq ↦ ?_
    have hh : GenLoop.Homotopic (genLoopMap i x p) (genLoopMap i x q) := Quotient.exact hpq
    obtain ⟨g, -, hg⟩ := h.returns ((isCompact_range p.val.continuous).union
      (isCompact_range q.val.continuous))
    have he := HomotopicRel.comp_continuousMap hh g
    have hp : g.comp (genLoopMap i x p).val = p.val :=
      ContinuousMap.ext fun t ↦ hg _ (Or.inl (mem_range_self t))
    have hq : g.comp (genLoopMap i x q).val = q.val :=
      ContinuousMap.ext fun t ↦ hg _ (Or.inr (mem_range_self t))
    rw [hp, hq] at he
    exact Quotient.sound he
  · intro A
    refine Quotient.inductionOn A fun p ↦ ?_
    obtain ⟨g, ⟨H⟩, hg⟩ := h.returns (isCompact_singleton (x := x))
    let q : GenLoop N _ x := ⟨g.comp p.val, by
      intro t ht
      rw [ContinuousMap.comp_apply, p.property t ht]
      exact hg x rfl⟩
    have hh : GenLoop.Homotopic p (genLoopMap i x q) := by
      refine ⟨{
        toFun := fun s ↦ H (s.1, p.val s.2)
        continuous_toFun := H.continuous.comp (continuous_fst.prodMk
          (p.val.continuous.comp continuous_snd))
        map_zero_left := fun t ↦ H.apply_zero (p.val t)
        map_one_left := fun t ↦ H.apply_one (p.val t)
        prop' := fun s t ht ↦ ?_ }⟩
      exact H.eq_fst s (show p.val t ∈ i '' {x} from ⟨x, rfl, (p.property t ht).symm⟩)
    exact ⟨⟦q⟧, (Quotient.sound hh).symm⟩

/-- The inclusion of the punctured space induces a group isomorphism in every
positive degree. -/
def SmallPushes.homotopyGroupEquiv (h : SmallPushes a) (N : Type*) [DecidableEq N]
    [Nonempty N] (x : ↥({a}ᶜ : Set X)) : HomotopyGroup N ↥({a}ᶜ : Set X) x ≃*
      HomotopyGroup N X x.val :=
  MulEquiv.ofBijective (homotopyGroupMapHom (subtypeVal _) x)
    (h.bijective_homotopyGroupMap N x)

end TopologyByExample.UnstablePoint
