/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0555.Closure
public import TopologyByExample.Forcing.Examples.CohenCardinals

/-!
# A countable transitive model containing the group

Diagonalize over the finitely many possible changes up to each coordinate.
The closure of every internal open set is then open. The forcing is applied
over a model of CH so that the internal power set has cardinality ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

local notation "W" => FilterModel.natDomain

open FilterModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {U O x y i : ZFSet.{0}}

/-- Changes confined to coordinates through i. -/
def Initial (x i y : ZFSet.{0}) : Prop :=
  ∀ j ∈ W, ¬(j ∈ x ↔ j ∈ y) → j ∈ i ∨ j = i

theorem initial_iff {n : ℕ} : Initial x (zfNat n) y ↔ delta x y ⊆ Iic n := by
  constructor
  · intro h j hj
    rcases h _ (zfNat_mem_omega j) (delta_bit.mp hj) with he | he
    · exact le_of_lt (zfNat_mem_iff.mp he)
    exact le_of_eq (zfNat_injective he)
  intro h j hj hh
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hj
  rcases lt_or_eq_of_le (show k ≤ n from h (delta_bit.mpr hh)) with hl | rfl
  · exact Or.inl (zfNat_mem_iff.mpr hl)
  exact Or.inr rfl

theorem initial_finite (M : Set ZFSet.{0}) [TransitiveModel M] (x : ZFSet.{0}) (n : ℕ) :
    {y | y ∈ reals M ∧ Initial x (zfNat n) y}.Finite := by
  refine Set.Finite.of_injOn (f := delta x) (fun _ h => initial_iff.mp h.2) ?_
    (finite_Iic n).powerset
  intro y hy z hz he
  apply eq_of_bits hy.1 hz.1
  intro j hj
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  have hh := Set.ext_iff.mp he j
  simp only [delta_bit] at hh
  tauto

/-- Intersect finitely many large sets, without requiring the indexing type
to be small. -/
theorem DiagonalBase.finite {α : Type*} (h : DiagonalBase M U) {s : Set α} (hs : s.Finite)
    {P : α → ZFSet.{0} → Prop} (hp : ∀ x ∈ s, ∃ a ∈ U, ∀ j ∈ a, P x j) :
    ∃ a ∈ U, ∀ x ∈ s, ∀ j ∈ a, P x j := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨_, h.full, by simp⟩
  | @insert x s _ _ ih =>
    obtain ⟨a, ha, hx⟩ := hp x (mem_insert _ _)
    obtain ⟨b, hb, h'⟩ := ih fun y hy => hp y (mem_insert_of_mem _ hy)
    refine ⟨_, h.inter _ ha _ hb, fun y hy j hj => ?_⟩
    rcases hy with rfl | hy
    · exact hx _ (ZFSet.mem_inter.mp hj).1
    exact h' _ hy _ (ZFSet.mem_inter.mp hj).2

/-- The simultaneous good changes from the initial segment. -/
def Request (M : Set ZFSet.{0}) [TransitiveModel M] (U O x i a : ZFSet.{0}) : Prop :=
  ∀ y ∈ reals M, Initial x i y → Near M U O y →
    ∀ j ∈ a, ∀ z ∈ reals M, Step y j z → Near M U O z

theorem request_def (h : DiagonalBase M U) (ho : O ∈ M) (hx : x ∈ reals M) :
    Definable3 M (fun i _ a => a ∈ U ∧ Request M U O x i a) := by
  have t := TransitiveModel.trans (M := M)
  have e := TransitiveModel.nonempty (M := M)
  have hi : Delta0Pred M (fun ρ => Initial (ρ 1) (ρ 2) (ρ 0)) :=
    Delta0Pred.ball_const t TransitiveModel.omega_mem
      (((Delta0Pred.mem e 0 2).iff (Delta0Pred.mem e 0 1)).not.imp
        ((Delta0Pred.mem e 0 3).or (Delta0Pred.eq e 0 3)))
  exact ((Delta0Pred.mem_const h.mem 2).and
    ((Delta0Pred.ball_const t reals_mem (hi.imp ((near_def h ho 0).imp
      (Delta0Pred.ball t 4 (Delta0Pred.ball_const t reals_mem
        ((step_def M 2 1 0).imp (near_def h ho 0))))))).spec (real_iff.mp hx).1)).toDefinable

theorem request_exists (h : DiagonalBase M U) (ho : O ∈ M)
    (hop : OpenData (reals M) U (tubes M) O) (x : ZFSet.{0}) (hi : i ∈ W) :
    ∃ a ∈ U, Request M U O x i a := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  let P (y j : ZFSet.{0}) := Near M U O y → ∀ z ∈ reals M, Step y j z → Near M U O z
  obtain ⟨a, ha, hh⟩ := h.finite (P := P) (initial_finite M x n) (by
    intro y hy
    by_cases hc : Near M U O y
    · exact ⟨_, hits_large h ho hy.1 hop hc, fun _ hj _ => (ZFSet.mem_sep.mp hj).2⟩
    exact ⟨_, h.full, fun _ _ he => (hc he).elim⟩)
  exact ⟨_, ha, fun y hy hs hc j hj => hh y ⟨hy, hs⟩ j hj hc⟩

theorem delta_swap (x y : ZFSet.{0}) : delta x y = delta y x := by
  ext n
  simp only [delta_bit]
  tauto

theorem toggle_twice (x i : ZFSet.{0}) : add (add x {i}) {i} = x := by
  rw [add_assoc, add_eq_zero.mpr rfl, add_zero]

theorem open_closure (h : DiagonalBase M U) (ho : O ∈ M)
    (hop : OpenData (reals M) U (tubes M) O) (hx : x ∈ reals M) (hc : Near M U O x) :
    ∃ a ∈ U, ∀ y ∈ reals M, Tube a x y → Near M U O y := by
  obtain ⟨D, hd, H⟩ := h.choose (P := Request M U O x) (request_def h ho hx)
    (fun _ hi => request_exists h ho hop x hi)
  let a := D ∩ hitsClosure M U O x
  have ha : a ∈ U := h.inter _ hd _ (hits_large h ho hx hop hc)
  refine ⟨_, ha, fun y hy ht => ?_⟩
  obtain ⟨hf, hs⟩ := tube_iff.mp ht
  obtain ⟨n, hn⟩ := hf.bddAbove
  clear ht hf
  induction n generalizing y with
  | zero =>
    by_cases he : delta x y = ∅
    · rwa [← delta_empty hx hy he]
    obtain ⟨j, hj⟩ := Set.ne_empty_iff_nonempty.mp he
    have hj0 := Nat.eq_zero_of_le_zero (hn hj)
    subst j
    have hh := (step_member hx (zfNat_mem_omega 0)).mp (ZFSet.mem_inter.mp (hs hj)).2
    have he' : delta (add x {zfNat 0}) y = ∅ := by
      rw [delta_step hj]
      exact eq_empty_of_forall_notMem fun k hk => hk.2 (Nat.eq_zero_of_le_zero (hn hk.1))
    rwa [← delta_empty (add_real hx (single_real (zfNat_mem_omega 0))) hy he']
  | succ n ih =>
    by_cases hj : n+1 ∈ delta x y
    case neg =>
      exact ih _ hy hs fun j h' => Nat.le_of_lt_succ
        (lt_of_le_of_ne (hn h') fun he => hj (by rw [he] at h'; exact h'))
    have hi := zfNat_mem_omega.{0} (n+1)
    let z := add y {zfNat (n+1)}
    have hz : z ∈ reals M := add_real hy (single_real hi)
    have he : delta x z = delta x y \ {n+1} := by
      rw [delta_swap x z, delta_swap x y]
      exact delta_step (by rwa [delta_swap])
    have hs' : delta x z ⊆ decode a := he ▸ sdiff_subset.trans hs
    have hb : n ∈ upperBounds (delta x z) := by
      rw [he]
      exact fun _ h' => Nat.le_of_lt_succ (lt_of_le_of_ne (hn h'.1) h'.2)
    have hz' := ih _ hz hs' hb
    obtain ⟨hjd, hjg⟩ := ZFSet.mem_inter.mp (hs hj)
    have hzy : y = add z {zfNat (n+1)} := (toggle_twice y _).symm
    by_cases he' : delta x z = ∅
    · rw [hzy, ← delta_empty hx hz he']
      exact (step_member hx hi).mp hjg
    obtain ⟨k, hk, hmax⟩ := Set.exists_max_image (delta x z) id
      ((finite_Iic n).subset hb) (Set.ne_empty_iff_nonempty.mp he')
    obtain ⟨b, _, hreq, hall⟩ := H _ (ZFSet.mem_inter.mp (hs' hk)).1
    exact hreq _ hz (initial_iff.mpr (fun _ h' => hmax _ h')) hz' _
      (hall _ hjd (zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hb hk)))) _ hy
      ((step_iff hz hi hy).mpr hzy)

theorem space_tubes (h : DiagonalBase M U) : SpaceData M (reals M) ∅ U (tubes M) := by
  refine ⟨fun _ hx _ hy => separate_tubes h hx hy, fun _ ha => nondiscrete_tubes h ha, ?_⟩
  intro O ho hop x hx hc
  obtain ⟨a, ha, hh⟩ := open_closure h ho hop hx ((close_iff h hx).mp hc)
  exact ⟨_, ha, fun _ hy ht => (close_iff h hy).mpr (hh _ hy
    ((trip_tubes (h.real _ ha) hx hy).mp ht))⟩

theorem group_of_ch (h : DiagonalBase M U) (hch : CHIn M) : ExistsGroup M :=
  ⟨_, reals_mem, _, TransitiveModel.empty_mem M, _, law_mem, _, h.mem, _, tubes_mem,
    hch, hasInjectionIn_cardSuccIn_powersetIn TransitiveModel.omega_mem,
    group_law, basis_tubes h, continuous_law h, space_tubes h⟩

/-- The generic extension of a model of CH has the required group. -/
theorem group_model : ∃ N : CTM.{0}, ExistsGroup N.carrier := by
  obtain ⟨M, hch⟩ := exists_ctm_CH.{0}
  obtain ⟨G, h, _⟩ := exists_generic M (poset M.carrier) (poset M.carrier).one_mem_P
  exact ⟨_, group_of_ch (generic_diagonal M h) (countablyClosed_preserves_chIn M _
    ((isCountablyClosedIn_iff_isSigmaClosed _).mpr sigmaClosed) h hch)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0555
