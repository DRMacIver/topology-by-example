/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.Coded
public import TopologyByExample.Forcing.BoundedQSet.Backdrop
public import TopologyByExample.Forcing.JointProfiles.QSets
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.ProperModels.TreeIterand
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.RandomGuess.TotallyProper
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# An iterand with small names which destroys all Souslin trees

The conditions of the poset of codes are subsets of a fixed set of the ground model. So all
conditions have nice names, and these names are small. We define the iterand of a countable support
iteration. If a preceding extension has a larger `ω₁` than the ground model, then the iterand is a
poset with one condition. The iterands are totally proper and satisfy the isomorphism condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.SmallTrees

open TransitiveModel PPointLimit ProperIteration TreePoset RowHitting BoundedQSet

/-- The poset with the empty set as its only condition. -/
def unitPoset (V : Set ZFSet.{u}) [TransitiveModel V] : ForcingPoset V where
  P := {∅}
  le := {ZFSet.pair ∅ ∅}
  one := ∅
  P_mem := singleton_mem (empty_mem V)
  le_mem := singleton_mem (pair_mem (empty_mem V) (empty_mem V))
  one_mem := empty_mem V
  one_mem_P := ZFSet.mem_singleton.mpr rfl
  le_subset := fun z hz ↦ by
    rw [ZFSet.mem_singleton.mp hz]
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.mem_singleton.mpr rfl⟩
  le_refl := fun p hp ↦ by rw [ZFSet.mem_singleton.mp hp]; exact ZFSet.mem_singleton.mpr rfl
  le_trans := fun p q r h h' ↦ by
    rw [(ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).1,
      (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h')).2]
    exact ZFSet.mem_singleton.mpr rfl
  le_one := fun p hp ↦ by rw [ZFSet.mem_singleton.mp hp]; exact ZFSet.mem_singleton.mpr rfl

open Classical in
/-- The poset of codes if `w` is `ω₁`, and otherwise the poset with one condition. -/
def codedAt (V : Set ZFSet.{u}) [TransitiveModel V] (w : ZFSet.{u}) : ForcingPoset V :=
  if w = aleph1In V then codedPoset V else unitPoset V

section

variable {V : Set ZFSet.{u}} [TransitiveModel V] {w σ τ : ZFSet.{u}}

/-- For the correct value of `ω₁` we obtain the poset of codes. -/
theorem codedAt_aleph1 : codedAt V (aleph1In V) = codedPoset V := by
  rw [codedAt, ite_eq_left rfl]

/-- The set `s` includes only pairs of members of `w` and members of `w`. -/
def Within (w s : ZFSet.{u}) : Prop :=
  ∀ z ∈ s, z ∈ w ∨ ∃ ξ ∈ w, ∃ η ∈ w, z = ZFSet.pair ξ η

private theorem within_iff : Within (aleph1In V) σ ↔ σ ⊆ base V := by
  refine forall₂_congr fun z _ ↦ ?_
  rw [base, ZFSet.mem_union, ZFSet.mem_prod, or_comm]

/-- The order of the poset at `w`. -/
def OrderAt (V : Set ZFSet.{u}) [TransitiveModel V] (w σ τ : ZFSet.{u}) : Prop :=
  (w = aleph1In V ∧ (Within w σ ∧ Within w τ) ∧
    ∃ x ∈ V, ∃ y ∈ V, (treePoset V).Le x y ∧ Codes V σ x ∧ Codes V τ y) ∨
      (w ≠ aleph1In V ∧ σ = ∅ ∧ τ = ∅)

private theorem uniform_codes : Uniform.{u} fun V _ ρ ↦ Codes V (ρ 0) (ρ 1) :=
  ((uniform_aleph1.and (.bounded (pureDelta0_body 0 3 4 2 1))).ex.ex.ex).of_iff
    fun V _ ρ _ ↦ by
      constructor
      · rintro ⟨t, ht, e, he, w, -, hw, h⟩
        have hw : w = aleph1In V := hw
        subst hw
        exact ⟨t, ht, e, he, h⟩
      · rintro ⟨t, ht, e, he, h⟩
        exact ⟨t, ht, e, he, _, aleph1In_mem, rfl, h⟩

/-- The order is uniformly definable. -/
theorem uniform_orderAt : Uniform.{u} fun V _ ρ ↦ OrderAt V (ρ 2) (ρ 0) (ρ 1) := by
  have h1 : Uniform.{u} fun V _ ρ ↦ ρ 2 = aleph1In V := uniform_aleph1.reindex fun _ ↦ 2
  have hw (i : ℕ) : Uniform.{u} fun _ _ ρ ↦ Within (ρ 2) (ρ i) :=
    .bounded (.ball i ((PureDelta0.mem 0 3).or (.bex 3 (.bex 4 (PureDelta0.isPair 1 0 2)))))
  have he (i : ℕ) : Uniform.{u} fun _ _ ρ ↦ ρ i = ∅ := .bounded (PureDelta0.isEmpty i)
  exact (h1.and (((hw 0).and (hw 1)).and
    ((uniform_le.reindex (fun | 0 => 1 | _ => 0)).and ((uniform_codes.reindex
      (fun | 0 => 2 | _ => 1)).and (uniform_codes.reindex (fun | 0 => 3 | _ => 0)))).ex.ex)).or
        (h1.not.and ((he 0).and (he 1)))

/-- A set with a code is small. -/
theorem Codes.small {E x : ZFSet.{u}} (hx : x ∈ V) (h : Codes V E x) : x ∈ Small V := by
  obtain ⟨t, ht, e, he, ⟨-, _, _, rfl, rfl, rfl⟩ | h⟩ := h
  · exact small_pair small_empty small_empty
  · have hs : tc x ⊆ t := tc_subset_of_isTransitive h.2.1 fun y hy z hz ↦ h.2.2.1 y hy z hz
    exact (mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In).mpr ⟨hx, _,
      aleph1In_mem_aleph2In, hasInjectionIn_trans (tc_mem hx) ht aleph1In_mem
        (hasInjectionIn_of_subset (tc_mem hx) hs) ⟨e, he, h.2.2.2.1⟩⟩

/-- The order of the poset at `w` is `OrderAt`. -/
theorem orderAt_iff (hσ : σ ∈ V) (hτ : τ ∈ V) : OrderAt V w σ τ ↔ (codedAt V w).Le σ τ := by
  by_cases hw : w = aleph1In V
  · subst hw
    rw [codedAt_aleph1, OrderAt, within_iff, within_iff]
    constructor
    · rintro (⟨-, ⟨h₁, h₂⟩, x, hx, y, hy, hle, hcx, hcy⟩ | ⟨h, -⟩)
      · obtain ⟨hx', hy', hc⟩ := le_iff.mp hle
        have hxs : x ∈ conds' V := ZFSet.mem_inter.mpr ⟨hx', hcx.small hx⟩
        have hys : y ∈ conds' V := ZFSet.mem_inter.mpr ⟨hy', hcy.small hy⟩
        exact (coded_le_iff (mem_codeConds.mpr ⟨hσ, h₁, x, hxs, hcx⟩)
          (mem_codeConds.mpr ⟨hτ, h₂, y, hys, hcy⟩) hcx hcy).mpr (small_le_iff.mpr ⟨hxs, hys, hc⟩)
      · exact (h rfl).elim
    · intro h
      obtain ⟨-, h₁, x, hx, hcx⟩ := mem_codeConds.mp h.mem_left
      obtain ⟨-, h₂, y, hy, hcy⟩ := mem_codeConds.mp h.mem_right
      obtain ⟨hx', hy', hc⟩ := small_le_iff.mp ((coded_le_iff h.mem_left h.mem_right hcx hcy).mp h)
      exact .inl ⟨rfl, ⟨h₁, h₂⟩, x, trans conds'_mem hx, y, trans conds'_mem hy,
        le_iff.mpr ⟨(ZFSet.mem_inter.mp hx').1, (ZFSet.mem_inter.mp hy').1, hc⟩, hcx, hcy⟩
  · rw [codedAt, ite_eq_right hw]
    refine Iff.trans ⟨fun h ↦ (h.resolve_left fun h ↦ hw h.1).2, fun h ↦ .inr ⟨hw, h⟩⟩ ?_
    exact ZFSet.pair_inj.symm.trans ZFSet.mem_singleton.symm

/-- The iterand is totally proper. -/
theorem totallyProper_codedAt : TotallyProper V (codedAt V w) := by
  by_cases hw : w = aleph1In V
  · subst hw
    exact codedAt_aleph1 (V := V) ▸ totallyProper_codedPoset
  · rw [codedAt, ite_eq_right hw]
    exact totallyProper_of_subsingleton fun p hp q hq ↦
      (ZFSet.mem_singleton.mp hp).trans (ZFSet.mem_singleton.mp hq).symm

/-- The iterand satisfies the isomorphism condition. -/
theorem isPicIn_codedAt : IsPicIn V (codedAt V w) := by
  by_cases hw : w = aleph1In V
  · subst hw
    exact codedAt_aleph1 (V := V) ▸ isPicIn_codedPoset
  · refine isPicIn_of_countable totallyProper_codedAt.isProperIn fun x hx ↦ ?_
    rw [codedAt, ite_eq_right hw] at hx
    rw [ZFSet.mem_singleton.mp hx]
    exact empty_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In omega_mem_aleph1In

end

/-- Totally proper posets have the slalom property. -/
theorem slalom_of_totallyProper {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : TotallyProper N.carrier Q) {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
    Slalom N.carrier (N.extend Q hH).carrier := by
  intro c γ hc hg h1 X hX f hf hfX
  refine Slalom.refl c γ hc hg h1 X hX f ?_ hfX
  have hcount : IsCountableIn (N.extend Q hH).carrier f := by
    have hr := countable_ran_of_isFunction hf (isFunction_of_isFunc hfX)
      ((dom_eq_of_isFunc hfX).symm ▸ isCountableIn_omega)
    refine isCountableIn_of_subset hf (prod_mem omega_mem (ran_mem hf)) (fun z hz ↦ ?_)
      (isCountableIn_prod omega_mem (ran_mem hf) isCountableIn_omega hr)
    obtain ⟨a, ha, b, -, rfl⟩ := ZFSet.mem_prod.mp (hfX.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hz⟩⟩
  exact (RandomGuess.hasMasters_of_totallyProper h).noNew _ hH _ (prod_mem omega_mem hX) _ hf
    hfX.1 hcount

variable (M : CTM.{u})

/-- The iterand as a poset whose order is given by a formula. -/
def codedData : Described M.carrier where
  form := fun T ρ ↦ Realize T (Classical.choose uniform_orderAt.{u}) ρ
  par := fun _ ↦ aleph1In M.carrier
  X := base M.carrier
  one := ∅
  pure := ⟨_, fun _ _ _ _ ↦ Iff.rfl⟩
  par_mem := fun _ ↦ aleph1In_mem
  X_mem := base_mem
  one_mem := empty_mem _
  one_subset := ZFSet.empty_subset _
  poset := fun N _ _ _ _ _ _ ↦ codedAt N (aleph1In M.carrier)
  poset_one := fun N _ _ _ _ _ _ ↦ by
    unfold codedAt
    split <;> rfl
  poset_subset := fun N _ _ _ _ _ _ p hp ↦ by
    unfold codedAt at hp
    split at hp
    case isTrue h => exact base.eq_1 M.carrier ▸ h ▸ (mem_codeConds.mp hp).2.1
    case isFalse h => exact ZFSet.mem_singleton.mp hp ▸ ZFSet.empty_subset _
  form_iff := fun N _ hN c g hc hg σ hσ τ hτ ↦ by
    refine (Classical.choose_spec uniform_orderAt.{u} N _ fun i ↦ ?_).trans (orderAt_iff hσ hτ)
    unfold assign
    split
    exacts [hσ, hτ, hN aleph1In_mem, hN aleph1In_mem, hN aleph1In_mem, hN aleph1In_mem,
      hN aleph1In_mem, hN aleph1In_mem, hc, hg, hN aleph1In_mem, hN aleph1In_mem,
      hN aleph1In_mem, hN aleph1In_mem]

/-- **The countable support iteration which destroys all Souslin trees at every stage**, with small
names for the conditions. -/
def smallTreeSpec : CSIterSpec M (aleph2In M.carrier) := (codedData M).spec (empty_mem M.carrier)

/-- The iterands are the posets of codes. -/
theorem supplies_smallTree :
    Supplies (smallTreeSpec M) fun N Q ↦ Q = codedAt N.carrier (aleph1In M.carrier) :=
  (codedData M).supplies_spec _ fun _ _ _ _ _ _ ↦ rfl

/-- The iterands are totally proper. -/
theorem supplies_smallTree_totallyProper :
    Supplies (smallTreeSpec M) fun N Q ↦ TotallyProper N.carrier Q :=
  (supplies_smallTree M).mono fun _ _ h ↦ h ▸ totallyProper_codedAt

/-- The iterands have the slalom property. -/
theorem suppliesSlalom_smallTree : SuppliesSlalom (smallTreeSpec M) :=
  (supplies_smallTree_totallyProper M).mono fun _ _ h _ hH ↦ slalom_of_totallyProper h hH

/-- The names of the conditions are small. -/
theorem smallTree_small (γ : ZFSet.{u}) (P : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier P) (hs : P.P ⊆ Small M.carrier) :
    (smallTreeSpec M).stageB γ P.P P.le ⊆ Small M.carrier := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hp := prod_mem h1 h1
  have hc1 := isCardinalIn_aleph1In (M := M.carrier)
  have ho : ZFSet.omega ⊆ aleph1In M.carrier := omega_subset_alephNatIn 1
  have hsm {x} (hx : x ∈ aleph1In M.carrier) : x ∈ Small M.carrier :=
    ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hx)
  refine (codedData M).names_small hcc hs (fun x hx ↦ ?_) ?_
  · rcases ZFSet.mem_union.mp hx with h | h
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp h
      exact small_pair (hsm ha) (hsm hb)
    · exact hsm h
  · have hi := hasInjectionIn_card_prod_self h1 hc1 ho
    exact hasInjectionIn_union_aleph1 hp h1 hi (hasInjectionIn_of_subset h1 fun _ h ↦ h)

/-- **The iteration can be used at the stages without a task.** -/
theorem isBackdrop_smallTree : IsBackdrop (smallTreeSpec M) where
  pic := (supplies_smallTree M).mono fun _ _ h ↦ h ▸ isPicIn_codedAt
  bounding := (suppliesSlalom_smallTree M).mono fun _ _ h H hH ↦ (h H hH).bounding
  small := smallTree_small M

end TopologyByExample.Forcing.PartitionForcing.SmallTrees
