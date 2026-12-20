/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformSpikesOrbits

/-!
# The group and density of a metric hedgehog

Simultaneous movement by squaring and its reflected conjugate gives
infinite order and noncommutativity. Separability depends just on
the number of arms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.UniformSpikes

open CantorFan (middle square square_zero square_one square_val
  other other_zero other_one other_val)

variable (J : Type) (s : Bool)

theorem separable [Countable J] : SeparableSpace (Space J s) := by
  let f (x : Σ _ : J, I) := arm J s x.1 x.2
  have hc : Continuous f := continuous_sigma_iff.mpr (continuous_arm J s)
  have hs : Surjective f := by
    intro x
    obtain ⟨j, t, rfl⟩ := exists_arm J s x
    exact ⟨⟨j, t⟩, rfl⟩
  exact hs.denseRange.separableSpace hc

theorem nonseparable [Uncountable J] : ¬SeparableSpace (Space J s) := by
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (Space J s)
  choose index level he using exists_arm J s
  refine not_countable (α := J) (countable_univ_iff.mp ((hc.image index).mono ?_))
  intro i _
  have hm : arm J s i middle ∈ strip J s i :=
    (mem_strip _ _ _ _ _).mpr ⟨rfl, middle_ne s⟩
  obtain ⟨x, hx, hxD⟩ := hd.inter_open_nonempty _ (open_strip J s i) ⟨_, hm⟩
  refine ⟨x, hxD, ?_⟩
  rw [← he x] at hx
  exact ((mem_strip _ _ _ _ _).mp hx).1

variable [Nonempty J]

/-- Squaring simultaneously on all arms. -/
def down := (transform J s (Equiv.refl _) square square_zero square_one).act

/-- Reflected squaring simultaneously on all arms. -/
def up := (transform J s (Equiv.refl _) other other_zero other_one).act

theorem down_axis (t : I) : down J s (axis J s t) = axis J s (square t) :=
  Change.act_arm _ _ _

theorem up_axis (t : I) : up J s (axis J s t) = axis J s (other t) :=
  Change.act_arm _ _ _

theorem nonabelian : ¬AbelianHomeomorphismGroup (Space J s) := by
  intro h
  have he := DFunLike.congr_fun (h.out (down J s) (up J s)) (axis J s middle)
  rw [Homeomorph.trans_apply, Homeomorph.trans_apply, down_axis, up_axis, up_axis, down_axis] at he
  have ht : other (square middle) = square (other middle) := congrArg (height J s) he
  have hc := congrArg Subtype.val ht
  norm_num [other_val, square_val, middle] at hc

theorem nontorsion : ¬TorsionHomeomorphismGroup (Space J s) := by
  intro h
  obtain ⟨n, hn, he⟩ := h.out (down J s)
  let z := axis J s middle
  have small (k : ℕ) : ∃ t : I, t.val ≤ 1 / 4 ∧ (down J s)^[k+1] z = axis J s t := by
    induction k with
    | zero =>
      exact ⟨square middle, by norm_num [square_val, middle], down_axis J s middle⟩
    | succ k ih =>
      obtain ⟨t, ht, hx⟩ := ih
      refine ⟨square t, ?_, ?_⟩
      · rw [square_val]
        nlinarith [t.property.1]
      rw [iterate_succ_apply', hx, down_axis]
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  obtain ⟨t, ht, hx⟩ := small k
  rw [he] at hx
  have hm : middle = t := congrArg (height J s) hx
  rw [← hm] at ht
  norm_num [middle] at ht

end TopologyByExample.UniformSpikes
