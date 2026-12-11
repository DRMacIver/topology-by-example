/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Maps
public import TopologyByExample.Theorems.FiniteT0

/-!
# Fixed-point-free homeomorphisms of completely normal semiregular finite spaces

Let `X` be a finite T₀ space that is completely normal and semiregular, ordered by
specialization. If `X` is not discrete, choose a point `p` that is maximal among the points that
are not maximal. Semiregularity gives two distinct points `c` and `d` above `p`, both maximal.
Complete normality makes the points below any point a chain, so every point strictly below `c`
or `d` lies below `p`, and the transposition of `c` and `d` is a homeomorphism.

A fixed-point-free homeomorphism `σ` commuting with this transposition sends `c` to `d`. Then
`σ p` lies strictly below `d`, hence below `p`. An order automorphism of a finite poset that moves
a point downwards fixes it, which contradicts the choice of `σ`.

## Main results

* `TopologyByExample.FinitePoset.PreservesOrder.eq_of_apply_le`: an order automorphism of a
  finite poset fixes every point that it does not move upwards.
* `TopologyByExample.FinitePoset.discreteTopology_of_not_homeomorphismFixedPointProperty`:
  a completely normal, semiregular finite T₀ space with an abelian homeomorphism group and a
  fixed-point-free homeomorphism is discrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Topology

section Order

variable {α : Type*} [PartialOrder α]

/-- An order automorphism of a finite poset fixes every point that it sends below itself. -/
theorem PreservesOrder.eq_of_apply_le [Finite α] {e : Equiv.Perm α} (he : PreservesOrder e)
    {p : α} (hp : e p ≤ p) : e p = p := by
  have hiter (q : α) (hq : e q ≤ q) (m : ℕ) : (e ^ m) q ≤ q := by
    induction m with
    | zero => simp
    | succ m ih =>
      rw [pow_succ', Equiv.Perm.mul_apply]
      exact ((he _ _).2 ih).trans hq
  obtain ⟨k, hk⟩ : ∃ k, orderOf e = k + 1 :=
    Nat.exists_eq_succ_of_ne_zero (orderOf_pos e).ne'
  have hcycle : (e ^ (k + 1)) p = p := by
    rw [← hk, pow_orderOf_eq_one, Equiv.Perm.one_apply]
  rw [pow_succ, Equiv.Perm.mul_apply] at hcycle
  have hle := hiter (e p) ((he _ _).2 hp) k
  rw [hcycle] at hle
  exact hp.antisymm hle

/-- In a finite poset where any two points below a common point are comparable and the
semiregularity test holds, commuting order automorphisms together with a fixed-point-free one
force the order to be trivial. -/
theorem eq_of_le_of_fixedPointFree [Finite α]
    (hcn : ∀ x a b : α, a ≤ x → b ≤ x → a ≤ b ∨ b ≤ a)
    (hsr : ∀ x y : α, (∀ z, y ≤ z → ∃ w, x ≤ w ∧ z ≤ w) → x ≤ y)
    (hcomm : OrderAutomorphismsCommute α) {σ : Equiv.Perm α} (hσ : PreservesOrder σ)
    (hfree : ∀ a, σ a ≠ a) (a b : α) (hab : a ≤ b) : a = b := by
  classical
  by_contra hne
  obtain ⟨p, -, hp⟩ := Finite.exists_le_maximal (p := fun x : α ↦ ¬ IsMax x) (a := a)
    (not_isMax_iff.2 ⟨b, hab.lt_of_ne hne⟩)
  have hmax (q : α) (hpq : p < q) : IsMax q := by
    by_contra hq
    exact hpq.not_ge (hp.2 hq hpq.le)
  have hbelow (c : α) (hpc : p < c) (z : α) (hzc : z < c) : z ≤ p := by
    rcases hcn c z p hzc.le hpc.le with h | h
    · exact h
    · rcases h.eq_or_lt with h | h
      · exact h.ge
      · exact absurd hzc ((hmax z h).not_lt)
  obtain ⟨c, hpc⟩ := not_isMax_iff.1 hp.1
  obtain ⟨d, hpd, hdc⟩ : ∃ d, p < d ∧ d ≠ c := by
    by_contra! h
    refine hpc.not_ge (hsr c p fun z hz ↦ ⟨c, le_rfl, ?_⟩)
    rcases hz.eq_or_lt with rfl | hz
    · exact hpc.le
    · exact (h z hz).le
  have hmono (x y : α) (hxy : x ≤ y) : Equiv.swap c d x ≤ Equiv.swap c d y := by
    by_cases hxc : x = c
    · rw [hxc] at hxy ⊢
      rw [← (hmax c hpc).eq_of_le hxy]
    by_cases hxd : x = d
    · rw [hxd] at hxy ⊢
      rw [← (hmax d hpd).eq_of_le hxy]
    rw [Equiv.swap_apply_of_ne_of_ne hxc hxd]
    by_cases hyc : y = c
    · rw [hyc] at hxy ⊢
      rw [Equiv.swap_apply_left]
      exact (hbelow c hpc x (hxy.lt_of_ne hxc)).trans hpd.le
    by_cases hyd : y = d
    · rw [hyd] at hxy ⊢
      rw [Equiv.swap_apply_right]
      exact (hbelow d hpd x (hxy.lt_of_ne hxd)).trans hpc.le
    rwa [Equiv.swap_apply_of_ne_of_ne hyc hyd]
  have hτ : PreservesOrder (Equiv.swap c d) := fun x y ↦
    ⟨fun h ↦ by simpa using hmono _ _ h, hmono x y⟩
  have hσc : σ c = d := by
    by_contra h
    have hc := hcomm σ (Equiv.swap c d) hσ hτ c
    rw [Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne (hfree c) h] at hc
    exact hdc (σ.injective hc)
  have hσp : σ p < d := by
    rw [← hσc]
    exact ((hσ p c).2 hpc.le).lt_of_ne fun h ↦ hpc.ne (σ.injective h)
  exact hfree p (hσ.eq_of_apply_le (hbelow d hpd _ hσp))

end Order

/-- A completely normal, semiregular finite T₀ space with an abelian homeomorphism group and a
homeomorphism without fixed points is discrete. -/
theorem discreteTopology_of_not_homeomorphismFixedPointProperty
    (X : Type*) [TopologicalSpace X] [Finite X] [T0Space X] [CompletelyNormalSpace X]
    [SemiregularSpace X] [AbelianHomeomorphismGroup X]
    (h : ¬ HomeomorphismFixedPointProperty X) : DiscreteTopology X := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  rw [homeomorphismFixedPointProperty_iff] at h
  simp only [OrderAutomorphismFixedPointProperty, not_forall, not_exists] at h
  obtain ⟨σ, hσ, hfree⟩ := h
  exact FiniteT0.discreteTopology_iff_le_eq.2 fun a b hab ↦ eq_of_le_of_fixedPointFree
    (FiniteT0.completelyNormalSpace_iff_comparable_below.1 ‹_›)
    (FiniteT0.semiregularSpace_iff_common_upper_bounds.1 ‹_›)
    (abelianHomeomorphismGroup_iff.1 ‹_›) hσ hfree a b hab

end TopologyByExample.FinitePoset
