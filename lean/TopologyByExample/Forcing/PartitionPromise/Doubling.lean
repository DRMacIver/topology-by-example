/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitPairs
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector

/-!
# Binary trees of choices inside a transitive model

Suppose that each state can be followed by two further states, by a definable rule. Then the model
contains the sequence of the levels of a binary tree of states, starting with a given state and
following the rule at each step.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X x₀ : ZFSet.{u}}
  {S : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The step from one level `L` to the next level `L'`, by the function `g`. -/
private def Grow (S : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (X n L L' g : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc L (ZFSet.prod X X) g ∧
    (∀ x ∈ L, ∀ y ∈ X, ∀ z ∈ X, ZFSet.pair x (ZFSet.pair y z) ∈ g → S n x y z) ∧
    ∀ w ∈ X, w ∈ L' ↔ ∃ x ∈ L, ∃ y ∈ X, ∃ z ∈ X, ZFSet.pair x (ZFSet.pair y z) ∈ g ∧
      (w = y ∨ w = z)

private theorem definable_grow (hX : X ∈ V)
    (hS : DefinablePred V fun ρ ↦ S (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :
    DefinablePred V fun ρ ↦ Grow S X (ρ 0) (ρ 1) (ρ 3) (ρ 4) := by
  have hp := prod_mem hX hX
  have h : DefinablePred V fun ρ ↦ S (ρ 3) (ρ 2) (ρ 1) (ρ 0) :=
    (hS.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  unfold Grow
  refine .and (by zfdef) (.and ?_ (by zfdef))
  refine DefinablePred.ball' (.var 1) (DefinablePred.ball' (.const hX) (DefinablePred.ball'
    (.const hX) (.imp (by zfdef) ?_)))
  exact h

/-- **Binary trees of choices.** Let `I n x` say that `x` is a possible state at level `n`, and let
`S` be a definable rule under which every possible state is followed by two possible states. Then
there is a binary tree of states following the rule, and its levels are coded in the model. -/
theorem exists_doubling (hX : X ∈ V)
    (hS : DefinablePred V fun ρ ↦ S (ρ 0) (ρ 1) (ρ 2) (ρ 3)) {I : ℕ → ZFSet.{u} → Prop}
    (hx : x₀ ∈ X) (hI : I 0 x₀)
    (hstep : ∀ n x, x ∈ X → I n x → ∃ y ∈ X, ∃ z ∈ X, S (zfNat n) x y z)
    (hnext : ∀ n x y z, I n x → S (zfNat n) x y z → I (n + 1) y ∧ I (n + 1) z) :
    ∃ s : List Bool → ZFSet.{u}, s [] = x₀ ∧
      (∀ σ, s σ ∈ X ∧ I σ.length (s σ) ∧
        S (zfNat σ.length) (s σ) (s (false :: σ)) (s (true :: σ))) ∧
      ∃ L ∈ V, ∀ (n : ℕ) x, ZFSet.pair (zfNat n) x ∈ L ↔ ∃ σ, σ.length = n ∧ s σ = x := by
  have hXX := prod_mem hX hX
  have hP := prod_mem hX hXX
  have hsubL {L} (h : L ∈ powersetIn V X) := (mem_powersetIn hX).mp h
  obtain ⟨f, hf, hF, L, g, hL0, -, hfL, hs⟩ := partial_sequence (powersetIn_mem hX)
    (powersetIn_mem hP) ((mem_powersetIn hX).mpr ⟨singleton_mem (trans hX hx), fun z hz ↦
      ZFSet.mem_singleton.mp hz ▸ hx⟩) ((mem_powersetIn hP).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩)
    (R := fun n a _ c d ↦ Grow S X n a c d) (definable_grow hX hS)
  have hLm (n : ℕ) : L n ∈ powersetIn V X := by
    have h := apply_mem_codomain hF (zfNat_mem_omega n)
    rw [hfL] at h
    exact (ZFSet.pair_mem_prod.mp h).1
  have hLX (n : ℕ) : L n ⊆ X := (hsubL (hLm n)).2
  have hgrow (n : ℕ) (h : ∀ x ∈ L n, I n x) :
      Grow S X (zfNat n) (L n) (L (n + 1)) (g (n + 1)) := by
    have hn : zfNat.{u} n ∈ V := trans omega_mem (zfNat_mem_omega n)
    have hLV := (hsubL (hLm n)).1
    have hd : Definable3 V fun x y z ↦ S (zfNat n) x y z :=
      ((hS.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | _ => 3)).spec hn).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨e, he, hef, hes⟩ := exists_selector_of_definable hLV hXX
      (P := fun x w ↦ ∃ y ∈ X, ∃ z ∈ X, w = ZFSet.pair y z ∧ S (zfNat n) x y z) (by zfdef [hd])
      fun x hx ↦ by
        obtain ⟨y, hy, z, hz, h⟩ := hstep n x (hLX n hx) (h x hx)
        exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hy, hz⟩, y, hy, z, hz, rfl, h⟩
    refine hs n ⟨ZFSet.sep (fun w ↦ ∃ x ∈ L n, ∃ y ∈ X, ∃ z ∈ X,
      ZFSet.pair x (ZFSet.pair y z) ∈ e ∧ (w = y ∨ w = z)) X, (mem_powersetIn hX).mpr
        ⟨sep_mem_of_definable (by zfdef) hX, ZFSet.sep_subset⟩, e, (mem_powersetIn hP).mpr
          ⟨he, fun p hp ↦ ?_⟩, hef, fun x hx y hy z hz h ↦ ?_, fun w hw ↦
            ZFSet.mem_sep.trans (and_iff_right hw)⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hef.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hLX n ha, hb⟩
    · obtain ⟨y', -, z', -, h', h''⟩ := hes x hx
      rw [apply_eq_of_mem (isFunction_of_isFunc hef) h] at h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
      exact h''
  have hval (n : ℕ) (h : ∀ x ∈ L n, I n x) (x) (hx : x ∈ L n) : ∃ y z, y ∈ L (n + 1) ∧
      z ∈ L (n + 1) ∧ S (zfNat n) x y z ∧
        ∀ p, ZFSet.pair x p ∈ g (n + 1) ↔ p = ZFSet.pair y z := by
    obtain ⟨hgf, hgs, hgl⟩ := hgrow n h
    obtain ⟨p, hp, hu⟩ := hgf.2 x hx
    obtain ⟨y, hy, z, hz, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hgf.1 hp)).2
    exact ⟨y, z, (hgl y hy).mpr ⟨x, hx, y, hy, z, hz, hp, .inl rfl⟩,
      (hgl z hz).mpr ⟨x, hx, y, hy, z, hz, hp, .inr rfl⟩, hgs x hx y hy z hz hp,
      fun q ↦ ⟨hu q, fun h ↦ h ▸ hp⟩⟩
  have hinv (n : ℕ) : ∀ x ∈ L n, I n x := by
    induction n with
    | zero => exact fun x hx ↦ ZFSet.mem_singleton.mp (hL0 ▸ hx) ▸ hI
    | succ n ih =>
      intro w hw
      obtain ⟨-, hgs, hgl⟩ := hgrow n ih
      obtain ⟨x, hx, y, hy, z, hz, hp, h⟩ := (hgl w (hLX _ hw)).mp hw
      have hn := hnext n x y z (ih x hx) (hgs x hx y hy z hz hp)
      rcases h with rfl | rfl
      exacts [hn.1, hn.2]
  choose! l r hl hr hlr hg using fun n ↦ hval n (hinv n)
  let s : List Bool → ZFSet.{u} := fun σ ↦
    σ.rec x₀ fun b τ x ↦ if b then r τ.length x else l τ.length x
  have hsL (σ : List Bool) : s σ ∈ L σ.length := by
    induction σ with
    | nil => exact hL0 ▸ ZFSet.mem_singleton.mpr rfl
    | cons b σ ih =>
      cases b
      exacts [hl _ _ ih, hr _ _ ih]
  have hsurj (n : ℕ) : ∀ x ∈ L n, ∃ σ, σ.length = n ∧ s σ = x := by
    induction n with
    | zero => exact fun x hx ↦ ⟨[], rfl, (ZFSet.mem_singleton.mp (hL0 ▸ hx)).symm⟩
    | succ n ih =>
      intro w hw
      obtain ⟨-, -, hgl⟩ := hgrow n (hinv n)
      obtain ⟨x, hx, y, hy, z, hz, hp, h⟩ := (hgl w (hLX _ hw)).mp hw
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hg n x hx _).mp hp)
      obtain ⟨σ, rfl, rfl⟩ := ih x hx
      rcases h with rfl | rfl
      exacts [⟨false :: σ, rfl, rfl⟩, ⟨true :: σ, rfl, rfl⟩]
  have hPX := powersetIn_mem hX
  have hPP := powersetIn_mem hP
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  refine ⟨s, rfl, fun σ ↦ ⟨hLX _ (hsL σ), hinv _ _ (hsL σ), hlr _ _ (hsL σ)⟩,
    ZFSet.pairSep (fun n x ↦ ∃ a ∈ powersetIn V X, ∃ b ∈ powersetIn V (ZFSet.prod X
      (ZFSet.prod X X)), ZFSet.pair n (ZFSet.pair a b) ∈ f ∧ x ∈ a) ZFSet.omega X,
    pairSep_mem (by zfdef) hw hX, fun n x ↦ ⟨fun h ↦ ?_, ?_⟩⟩
  · obtain ⟨_, -, _, -, he, a, -, b, -, hab, hx⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have h := (hfL n).symm.trans (apply_eq_of_mem (isFunction_of_isFunc hF) hab)
    exact hsurj n x ((ZFSet.pair_inj.mp h).1 ▸ hx)
  · rintro ⟨σ, rfl, rfl⟩
    have h := pair_apply_mem (isFunction_of_isFunc hF)
      ((dom_eq_of_isFunc hF).symm ▸ zfNat_mem_omega σ.length)
    have h' := apply_mem_codomain hF (zfNat_mem_omega σ.length)
    rw [hfL] at h h'
    exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega _, _, hLX _ (hsL σ), rfl, _, hLm _, _,
      (ZFSet.pair_mem_prod.mp h').2, h, hsL σ⟩

end TopologyByExample.Forcing.PartitionPromise
