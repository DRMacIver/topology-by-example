/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Described
public import TopologyByExample.Wip.OneSidedLabels.Conditions
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TightnessModels.FamilyParams
import all TopologyByExample.Forcing.CreatureQSet.Params
import all TopologyByExample.Forcing.CreatureTower.Described

/-!
# The posets of one-sided trees of labels, given by a formula

The poset of one-sided trees for the set of all levels and a set of indices given by a code is
described by one formula in all models. So these posets can be used in an iteration in which a
bookkeeping function gives the sets of indices.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OneSidedLabels

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet
open CreatureTower CreatureQSet

/-- The formula for the set of indices given by a code. -/
def IndexOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (l : ZFSet.{u}) : Prop :=
  ∃ z ∈ W, z = ∅ ∧ ∃ q ∈ W, q = ZFSet.pair l z ∧ ∃ p ∈ ρ 10, ZFSet.pair p q ∈ ρ 9

/-- The formula for the conditions. -/
def MemOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (z p : ZFSet.{u}) : Prop :=
  p = ρ 3 ∨ Params.ValidOn W (ρ 11) (ρ 8) (ρ 7) (ρ 12) ∧
    Params.OneSidedOn W (ρ 3) z (ρ 5) (ρ 8) (ρ 7) (ρ 6) (ρ 7) (IndexOn W ρ) p

/-- The formula for the order. -/
def OneOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ z ∈ W, z = ∅ ∧ MemOn W ρ z (ρ 0) ∧ MemOn W ρ z (ρ 1) ∧ ρ 0 ⊆ ρ 1

open CanjarIteration in
/-- The order is given by a formula. -/
theorem pure_oneOn : PureFormula (OneOn.{u}) := by
  unfold OneOn MemOn Params.OneSidedOn Params.ValidOn Params.DomOn IndexOn IsInjection
  repeat' first
    | with_reducible exact (PureDelta0.isFunc _ _ _).toPureFormula
    | with_reducible exact (delta0_snoc_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.isPair _ _ _).toPureFormula
    | with_reducible exact (delta0_triple_mem _ _ _ _).toPureFormula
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

/-- All natural numbers are arbitrarily large natural numbers. -/
theorem unbounded_omega : Unbounded ZFSet.omega.{u} := fun k ↦ ⟨k, le_rfl, zfNat_mem_omega k⟩

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The poset of one-sided trees for the set of indices given by `c`. -/
def allLevels (D : Params M) (v : ℕ → ℕ) (N : Set ZFSet.{u}) [TransitiveModel N] (hN : M ⊆ N)
    {c g : ZFSet.{u}} (hc : c ∈ N) (hg : g ∈ N) : ForcingPoset N :=
  D.onePoset v hN (omega_mem (M := N)) (target_mem (hN (aleph1In_mem (M := M))) hc hg)

/-- The formula for validity says that the family avoids the slaloms of the given width. -/
theorem validOn_iff_oneValid (D : Params M) {v : ℕ → ℕ} {σ : ZFSet.{u}} (hσ : Width M v σ)
    (hv : ∀ j, (j + 1) * D.W j ≤ v j) {N : Set ZFSet.{u}} [TransitiveModel N] (hN : M ⊆ N) :
    Params.ValidOn N D.x (aleph1In M) ZFSet.omega σ ↔ D.OneValid v N := by
  refine (LevelCoding.validOn_iff_avoiding hN hσ fun l j a h ↦ ?_).trans
    ⟨fun h ↦ ⟨h.1, hv, h.2⟩, fun h ↦ ⟨h.aleph1, h.avoiding⟩⟩
  exact (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (D.family.sub h)).2).2

/-- The formula describes the order of the posets of one-sided trees. -/
theorem oneOn_iff (D : Params M) {v : ℕ → ℕ} {σ' : ZFSet.{u}} (hσ' : Width M v σ')
    (hv : ∀ j, (j + 1) * D.W j ≤ v j) (N : Set ZFSet.{u}) [TransitiveModel N] (hN : M ⊆ N)
    {c g : ZFSet.{u}} (hc : c ∈ N) (hg : g ∈ N) {σ τ : ZFSet.{u}} (hσ : σ ∈ N) (hτ : τ ∈ N) :
    OneOn N (assign (treeConsts D σ') c g σ τ) ↔ (allLevels D v N hN hc hg).Le σ τ := by
  have hI : aleph1In M ∈ N := hN aleph1In_mem
  have hi {l : ZFSet.{u}} (hl : l ∈ aleph1In M) :
      IndexOn N (assign (treeConsts D σ') c g σ τ) l ↔ l ∈ target (aleph1In M) c g := by
    rw [target, ZFSet.mem_sep, and_iff_right hl]
    constructor
    · rintro ⟨z, -, rfl, q, -, rfl, h⟩
      exact h
    · exact fun h ↦ ⟨∅, empty_mem N, rfl, _, pair_mem (trans hI hl) (empty_mem N), rfl, h⟩
  have hm {p : ZFSet.{u}} (hp : p ∈ N) : MemOn N (assign (treeConsts D σ') c g σ τ) ∅ p ↔
      p ∈ D.oneConds v N ZFSet.omega (target (aleph1In M) c g) := by
    rw [Params.mem_oneConds hN, and_iff_right hp]
    exact or_congr Iff.rfl (and_congr (validOn_iff_oneValid D hσ' hv hN)
      (Params.oneSidedOn_iff hN hp fun l hl ↦ hi hl))
  refine Iff.trans ?_ (Params.onePoset_le hN _ _).symm
  rw [← hm hσ, ← hm hτ]
  constructor
  · rintro ⟨z, -, rfl, h⟩
    exact h
  · exact fun h ↦ ⟨∅, empty_mem N, rfl, h⟩

/-- The posets of one-sided trees for all levels, given by a formula. -/
def described (D : Params M) {v : ℕ → ℕ} {σ : ZFSet.{u}} (hσ : Width M v σ)
    (hv : ∀ j, (j + 1) * D.W j ≤ v j) : Described M where
  form := OneOn
  par := treeConsts D σ
  X := D.full
  one := D.full
  pure := pure_oneOn
  par_mem := treeConsts_mem D hσ.mem
  X_mem := Params.full_mem
  one_mem := Params.full_mem
  one_subset := fun _ h ↦ h
  poset := fun N _ hN _ _ hc hg ↦ allLevels D v N hN hc hg
  poset_one := fun _ _ _ _ _ _ _ ↦ rfl
  poset_subset := fun _ _ hN _ _ _ _ _ hp ↦
    ((Params.mem_oneConds hN).mp hp).2.elim (fun h ↦ h ▸ fun _ h ↦ h) fun h ↦ h.2.sub
  form_iff := fun N _ hN _ _ hc hg _ hσ' _ hτ ↦ oneOn_iff D hσ hv N hN hc hg hσ' hτ

/-- The set of all nodes is small. -/
theorem full_small (D : Params M) : D.full ⊆ PartitionForcing.Small M := fun _ ht ↦ small_trans
  (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular omega_mem_aleph2 omega_small)
    (Params.full_sub ht)

/-- There are at most `ℵ₁` nodes. -/
theorem full_size (D : Params M) : HasInjectionIn M D.full (aleph1In M) := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hF := finSeqs_mem_of_mem (M := M) hω
  exact hasInjectionIn_trans Params.full_mem hF aleph1In_mem
    (hasInjectionIn_of_subset Params.full_mem Params.full_sub)
      (hasInjectionIn_trans hF hω aleph1In_mem isCountableIn_finSeqs_omega
        (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1)))

end TopologyByExample.Forcing.OneSidedLabels
