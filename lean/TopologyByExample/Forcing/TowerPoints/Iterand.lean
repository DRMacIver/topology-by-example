/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerPoints.Promise
public import TopologyByExample.Forcing.Iteration.Iterand.SmallNames
import TopologyByExample.Forcing.Definability.PurePairs
import TopologyByExample.Forcing.PartitionForcing.SmallSets

/-!
# Scheduling the finite promise poset

The ground model determines the finite sets of indices and the finite
approximations. Only the order between pairs depends on the filter at a
stage. Each pair is a subset of the finite subsets of the finite subsets
of the index set, so nice names for the conditions are small.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TowerPoints

open TransitiveModel PartitionForcing ProperIteration

/-- The order formula, with the task in slot 9 and the filter in slot 10. -/
def form (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ s ∈ ρ 2, ∃ F ∈ ρ 3, ∃ t ∈ ρ 2, ∃ G ∈ ρ 3,
    ρ 0 = ZFSet.pair s F ∧ ρ 1 = ZFSet.pair t G ∧ t ⊆ s ∧ G ⊆ F ∧
      ∀ n ∈ s, n ∉ t → ∀ α ∈ G, InSection (ρ 9) (ρ 10) n α

/-- The order can be checked by bounded quantifiers. -/
theorem pure_form : PureDelta0 form.{u} :=
  .bex 2 (.bex 4 (.bex 4 (.bex 6 (.and (.isPair 3 2 4) (.and (.isPair 1 0 5)
    (.and (.subset 1 3) (.and (.subset 0 2) (.ball 3 (.imp (.not (.mem 0 2))
      (.ball 1 (.bex 16 (pair_pair_mem 0 1 2 16))))))))))))

/-- The finite subsets of the natural numbers and of the index set. -/
def parameters (V : Set ZFSet.{u}) [TransitiveModel V] : ℕ → ZFSet.{u}
  | 2 => finSubsetsIn V ZFSet.omega
  | 3 => finSubsetsIn V (aleph1In V)
  | _ => ∅

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N] {c g : ZFSet.{u}}

/-- The formula gives the order of the promise poset in any larger model. -/
theorem form_iff (hN : V ⊆ N) (hc : c ∈ N) (hg : g ∈ N) (x y : ZFSet.{u}) :
    form (Iterand.assign (parameters V) c g x y) ↔ (promise (hN aleph1In_mem) hc hg).Le x y := by
  change (∃ s ∈ finSubsetsIn V ZFSet.omega, ∃ F ∈ finSubsetsIn V (aleph1In V),
    ∃ t ∈ finSubsetsIn V ZFSet.omega, ∃ G ∈ finSubsetsIn V (aleph1In V),
    x = ZFSet.pair s F ∧ y = ZFSet.pair t G ∧ t ⊆ s ∧ G ⊆ F ∧
      ∀ n ∈ s, n ∉ t → ∀ α ∈ G, InSection c g n α) ↔ _
  rw [← finSubsetsIn_eq_of_subset hN omega_mem, ← finSubsetsIn_eq_of_subset hN aleph1In_mem]
  constructor
  · rintro ⟨s, hs, F, hF, t, ht, G, hG, rfl, rfl, h⟩
    exact (promise_le _ _ _).mpr ⟨hs, hF, ht, hG, h⟩
  · intro h
    obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp h.mem_left
    obtain ⟨t, ht, G, hG, rfl⟩ := ZFSet.mem_prod.mp h.mem_right
    exact ⟨s, hs, F, hF, t, ht, G, hG, rfl, rfl, ((promise_le _ _ _).mp h).2.2.2.2⟩

/-- Both sets in the Kuratowski pair are finite sets of finite sets of indices. -/
theorem pair_subset {s F : ZFSet.{u}} (hs : s ∈ finSubsetsIn V ZFSet.omega)
    (hF : F ∈ finSubsetsIn V (aleph1In V)) :
    ZFSet.pair s F ⊆ finSubsetsIn V (finSubsetsIn V (aleph1In V)) := by
  have hs' := mem_finSubsetsIn_of_finite (aleph1In_mem (M := V))
    (finite_of_mem_finSubsetsIn omega_mem hs)
    ((subset_of_mem_finSubsetsIn omega_mem hs).trans omega_subset_aleph1In)
  have h := finSubsetsIn_mem (aleph1In_mem (M := V))
  intro z hz
  rcases ZFSet.mem_pair.mp hz with rfl | rfl
  · exact singleton_mem_finSubsetsIn h hs'
  exact insert_mem_finSubsetsIn h hs' (singleton_mem_finSubsetsIn h hF)

/-- The iterand for the family specified by the bookkeeping table. -/
def described (V : Set ZFSet.{u}) [TransitiveModel V] : Iterand.Described V where
  form _ := form
  par := parameters V
  X := finSubsetsIn V (finSubsetsIn V (aleph1In V))
  one := ZFSet.pair ∅ ∅
  pure := pure_form.toPureFormula
  par_mem i := by
    unfold parameters
    split
    exacts [finSubsetsIn_mem omega_mem, finSubsetsIn_mem aleph1In_mem, empty_mem _]
  X_mem := finSubsetsIn_mem (finSubsetsIn_mem aleph1In_mem)
  one_mem := pair_mem (empty_mem _) (empty_mem _)
  one_subset := pair_subset (empty_mem_finSubsetsIn omega_mem) (empty_mem_finSubsetsIn aleph1In_mem)
  poset _ _ hN _ _ hc hg := promise (hN aleph1In_mem) hc hg
  poset_one _ _ _ _ _ _ _ := rfl
  poset_subset _ _ hN _ _ _ _ _ hp := by
    obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
    rw [finSubsetsIn_eq_of_subset hN omega_mem] at hs
    rw [finSubsetsIn_eq_of_subset hN aleph1In_mem] at hF
    exact pair_subset hs hF
  form_iff _ _ hN _ _ hc hg x _ y _ := form_iff hN hc hg x y

variable {M : CTM.{u}} {b : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- The stages supplying finite promises. -/
abbrev schedule : CSIterSpec M (aleph2In M.carrier) := (described M.carrier).spec hb

/-- Each promise stage satisfies the isomorphism condition. -/
theorem supplies_pic : Supplies (schedule hb) fun N Q ↦ IsPicIn N.carrier Q :=
  (described M.carrier).supplies_spec hb fun _ hN _ _ hc hg ↦
    promise_pic (hN aleph1In_mem) hc hg (aleph1In_subset_of_subset hN)

/-- Each promise stage is σ-centred. -/
theorem supplies_centred : Supplies (schedule hb) fun N Q ↦ IsSigmaCentredIn N.carrier Q :=
  (described M.carrier).supplies_spec hb fun _ hN _ _ hc hg ↦
    promise_centred (hN aleph1In_mem) hc hg

/-- The nice names for the conditions are hereditarily of size at most ℵ₁. -/
theorem small_names : Iterand.HasSmallNames (schedule hb) := by
  intro _ _ hcc hs
  have h1 := aleph1In_mem (M := M.carrier)
  have h := aleph1In_mem_heredCardLtIn (aleph2In_mem (M := M.carrier)) isCardinalIn_aleph2In
    aleph1In_mem_aleph2In
  exact (described M.carrier).names_small hcc hs
    (fun _ ha ↦ small_trans (small_fin (small_fin h)) ha)
    (hasInjectionIn_finSubsetsIn (finSubsetsIn_mem h1) h1 isCardinalIn_aleph1In
      omega_subset_aleph1In (hasInjectionIn_finSubsetsIn h1 h1 isCardinalIn_aleph1In
        omega_subset_aleph1In (hasInjectionIn_refl h1)))

end TopologyByExample.Forcing.TowerPoints
