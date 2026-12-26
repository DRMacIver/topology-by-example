/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureModel.Interface
public import TopologyByExample.Forcing.CreatureTower.Described
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.CreatureQSet.Proper
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.CreatureQSet.Params
import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.Iteration.Listing
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# The posets of trees with big sets of labels at all levels

The poset of trees for the set of all levels and a set of indices given by a code is described by
one formula in all models. So the properties of the posets of trees give splitting posets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureModel

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open CreatureTower CreatureQSet

/-- The formula for the set of indices given by a code. -/
def IndexOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (l : ZFSet.{u}) : Prop :=
  ∃ z ∈ W, z = ∅ ∧ ∃ q ∈ W, q = ZFSet.pair l z ∧ ∃ p ∈ ρ 10, ZFSet.pair p q ∈ ρ 9

/-- The formula for the conditions. -/
def MemOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (z p : ZFSet.{u}) : Prop :=
  p = ρ 3 ∨ Params.ValidOn W (ρ 11) (ρ 8) (ρ 7) (ρ 12) ∧
    Params.CondOn W (ρ 3) z (ρ 5) (ρ 8) (ρ 7) (ρ 6) (ρ 7) (IndexOn W ρ) p

/-- The formula for the order. -/
def FullOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ z ∈ W, z = ∅ ∧ MemOn W ρ z (ρ 0) ∧ MemOn W ρ z (ρ 1) ∧ ρ 0 ⊆ ρ 1

open CanjarIteration in
/-- The order is given by a formula. -/
theorem pure_fullOn : PureFormula (FullOn.{u}) := by
  unfold FullOn MemOn Params.CondOn Params.ValidOn Params.DomOn IndexOn IsInjection
  repeat' first
    | with_reducible exact (PureDelta0.isFunc _ _ _).toPureFormula
    | with_reducible exact (delta0_snoc_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.isPair _ _ _).toPureFormula
    | with_reducible exact (pair_pair_mem _ _ _ _).toPureFormula
    | with_reducible refine pure_ex ?_
    | with_reducible refine pure_all ?_
    | with_reducible refine pure_bex _ ?_
    | with_reducible refine pure_ball _ ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.or ?_ ?_
    | with_reducible refine PureFormula.not ?_
    | with_reducible refine PureFormula.iff ?_ ?_
    | with_reducible refine PureFormula.imp ?_ ?_
    | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula
    | with_reducible exact (PureDelta0.isEmpty _).toPureFormula
    | with_reducible exact (PureDelta0.eq _ _).toPureFormula
    | with_reducible exact (PureDelta0.mem _ _).toPureFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The poset of trees for the set of indices given by `c`. -/
def fullPoset (D : Params M) (N : Set ZFSet.{u}) [TransitiveModel N] (hN : M ⊆ N) {c g : ZFSet.{u}}
    (hc : c ∈ N) (hg : g ∈ N) : ForcingPoset N :=
  D.poset hN (omega_mem (M := N)) (target_mem (hN (aleph1In_mem (M := M))) hc hg)

/-- The formula describes the order of the posets of trees. -/
theorem fullOn_iff (D : Params M) {s : ZFSet.{u}} (hs : Width M Num.s' s)
    (N : Set ZFSet.{u}) [TransitiveModel N] (hN : M ⊆ N) {c g : ZFSet.{u}} (hc : c ∈ N)
    (hg : g ∈ N) {σ τ : ZFSet.{u}} (hσ : σ ∈ N) (hτ : τ ∈ N) :
    FullOn N (assign (treeConsts D s) c g σ τ) ↔ (fullPoset D N hN hc hg).Le σ τ := by
  have hI : aleph1In M ∈ N := hN aleph1In_mem
  have hi {l : ZFSet.{u}} (hl : l ∈ aleph1In M) :
      IndexOn N (assign (treeConsts D s) c g σ τ) l ↔ l ∈ target (aleph1In M) c g := by
    rw [target, ZFSet.mem_sep, and_iff_right hl]
    constructor
    · rintro ⟨z, -, rfl, q, -, rfl, h⟩
      exact h
    · exact fun h ↦ ⟨∅, empty_mem N, rfl, _, pair_mem (trans hI hl) (empty_mem N), rfl, h⟩
  have hm {p : ZFSet.{u}} (hp : p ∈ N) : MemOn N (assign (treeConsts D s) c g σ τ) ∅ p ↔
      p ∈ D.conds N ZFSet.omega (target (aleph1In M) c g) := by
    rw [Params.mem_conds hN, and_iff_right hp]
    exact or_congr Iff.rfl (and_congr (Params.validOn_iff hN hs)
      (Params.condOn_iff hN hp fun l hl ↦ hi hl))
  refine Iff.trans ?_ (Params.poset_le hN _ _).symm
  rw [← hm hσ, ← hm hτ]
  constructor
  · rintro ⟨z, -, rfl, h⟩
    exact h
  · exact fun h ↦ ⟨∅, empty_mem N, rfl, h⟩

/-- The posets of trees for all levels, given by a formula. -/
def fullDescribed (D : Params M) {s : ZFSet.{u}} (hs : Width M Num.s' s) : Described M where
  form := FullOn
  par := treeConsts D s
  X := D.full
  one := D.full
  pure := pure_fullOn
  par_mem := treeConsts_mem D hs.mem
  X_mem := Params.full_mem
  one_mem := Params.full_mem
  one_subset := fun _ h ↦ h
  poset := fun N _ hN _ _ hc hg ↦ fullPoset D N hN hc hg
  poset_one := fun _ _ _ _ _ _ _ ↦ rfl
  poset_subset := fun _ _ hN _ _ _ _ _ hp ↦
    ((Params.mem_conds hN).mp hp).2.elim (fun h ↦ h ▸ fun _ h ↦ h) fun h ↦ h.2.sub
  form_iff := fun N _ hN _ _ hc hg _ hσ _ hτ ↦ fullOn_iff D hs N hN hc hg hσ hτ

end

/-- The posets of trees, described by one formula, are splitting posets which localize functions for
the widths and the bounds of their parameters. -/
theorem exists_splittingPoset_fullDescribed {M : CTM.{u}} {D : Params M.carrier}
    (h : TreeFacts D) : ∃ F : SplittingPoset M, F.𝒲 = widths M.carrier ∧
      F.𝓑 = CreatureQSet.Bound M.carrier ∧ F.x = D.x ∧
        ∃ (s : ZFSet.{u}) (hs : Width M.carrier Num.s' s), F.E = fullDescribed D hs := by
  obtain ⟨s, hs⟩ := exists_width_of_primrec (V := M.carrier) Num.primrec_s'
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hF := finSeqs_mem_of_mem (M := M.carrier) hω
  have hI (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {c g : ZFSet.{u}} (hc : c ∈ N.carrier)
      (hg : g ∈ N.carrier) : target (aleph1In M.carrier) c g ∈ N.carrier :=
    target_mem (hN aleph1In_mem) hc hg
  have hωi : IsInfiniteSubOmega ZFSet.omega.{u} := ⟨fun _ h ↦ h, fun n hn ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨_, zfNat_mem_omega (n + 1), zfNat_mem_iff.mpr (Nat.lt_succ_self n)⟩⟩
  have h1 (n : ℕ) : 1 ≤ Num.s' n := (Nat.le_add_left 1 n).trans (Num.lt_s' n)
  exact ⟨{
    E := fullDescribed D hs
    𝒲 := widths M.carrier
    𝓑 := CreatureQSet.Bound M.carrier
    P := Num.P
    s := Num.s
    s' := Num.s'
    c := Num.s'
    x := D.x
    small := fun t ht ↦ small_trans (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular
      omega_mem_aleph2 omega_small) (Params.full_sub ht)
    size := hasInjectionIn_trans Params.full_mem hF aleph1In_mem
      (hasInjectionIn_of_subset Params.full_mem Params.full_sub)
        (hasInjectionIn_trans hF hω aleph1In_mem isCountableIn_finSeqs_omega
          (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1)))
    bound_width := fun _ hb ↦ hb.1
    bound_pow := fun _ hb ↦ hb.pow
    bound_P := bound_P
    width_s' := ⟨s, hs⟩
    width_c := ⟨s, hs⟩
    grows := grows_s'
    one_le_c := h1
    wide := wide_s'
    one_le_s' := h1
    mul_le := fun n ↦ (Num.s'_mul n).le
    family := D.family
    avoiding := D.avoiding
    isPicIn := fun N hN _ _ hc hg ↦ h.isPicIn N hN omega_mem (hI N hN hc hg)
    bounding := fun N hN _ _ hc hg ↦ Params.poset_bounding hN omega_mem (hI N hN hc hg)
    souslin := fun N hN _ _ hc hg ↦ h.souslin N hN omega_mem (hI N hN hc hg)
    localizes := fun N hN _ _ hc hg ↦ h.localizes N hN omega_mem (hI N hN hc hg) _
      fun _ hb ↦ hb.prod_le.mono fun _ h _ ↦ h
    meagre := fun N hN _ _ hc hg h1 hx ↦
      h.meagre N hN omega_mem (hI N hN hc hg) ⟨h1, hx⟩ hωi
    splits := fun N hN _ _ hc hg h1 hx H hH ↦ by
      obtain ⟨Δ, hΔ, h'⟩ := h.splits N hN omega_mem (hI N hN hc hg) ⟨h1, hx⟩ hωi H hH
      exact ⟨Δ, hΔ, fun l hl ↦ (h'.2 l hl).mono fun j hj ↦ hj (zfNat_mem_omega j)⟩ },
    rfl, rfl, rfl, s, hs, rfl⟩

/-- The posets of trees are splitting posets which localize functions for the widths and the bounds
of their parameters. -/
theorem exists_splittingPoset {M : CTM.{u}} {D : Params M.carrier} (h : TreeFacts D) :
    ∃ F : SplittingPoset M, F.𝒲 = widths M.carrier ∧ F.𝓑 = CreatureQSet.Bound M.carrier :=
  let ⟨F, h1, h2, _⟩ := exists_splittingPoset_fullDescribed h
  ⟨F, h1, h2⟩

/-- The posets of trees are splitting posets. -/
theorem nonempty_splittingPoset {M : CTM.{u}} {D : Params M.carrier} (h : TreeFacts D) :
    Nonempty (SplittingPoset M) :=
  let ⟨F, _⟩ := exists_splittingPoset h
  ⟨F⟩

end TopologyByExample.Forcing.CreatureModel
