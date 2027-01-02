/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.Iterand.Formula
import TopologyByExample.Forcing.Iteration.SequenceIterands

/-!
# Iterations of a poset given by a formula

Let `M` be a countable transitive model. To iterate a poset with countable support over `M`, one
has to supply the following data, which form the structure `Iterand.Described M`.

* A set `X ∈ M` which includes all conditions. For a poset of trees of finite sequences of natural
  numbers this is `finSeqs ω`.
* The poset itself in each transitive model `N ⊇ M`. It may depend on a set `c ∈ N` which a
  bookkeeping function gives for the stage, and on the generic filter `g ∈ N` of the preceding
  iteration.
* A formula for the order, uniform in all transitive models, and its parameters in `M`. In the
  formula the variables `0` and `1` are the two conditions, the variable `9` is `c`, the variable
  `10` is `g` and any other variable `i` is the parameter `par i` (`Iterand.assign`).
* One equivalence, `form_iff`: in each `N` the formula defines the order of the poset.

A condition is a member of the poset if it is below itself, so one formula for the order suffices.
Such a formula usually is a bounded formula, and `PureDelta0` and `PureFormula` have closure rules
from which it is obtained by following its shape.

For a bookkeeping function `b ∈ M` this gives the countable support iteration `Described.spec` of
length `ω₂`. The conditions of the iterand are the nice names for subsets of `X`. At the stage `β`
the iterand is the poset for the set `entry b β` (`Described.eval_eq`), and a property which the
poset has in all models is supplied by the iterand (`Described.supplies_spec`). If the poset is
proper in all models, then all iterands are proper (`Described.allProper`), and if `X` consists of
finite sequences of natural numbers, then the iteration satisfies the isomorphism condition for the
`ℵ₂`-chain condition (`Described.isoFixed`). If the poset depends neither on `c` nor on `g`, the
function `b` may be the empty set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Iterand

open TransitiveModel PartitionForcing

/-- Posets of subsets of a set of the ground model whose order is given by a formula. -/
structure Described (M : Set ZFSet.{u}) [TransitiveModel M] where
  /-- The formula for the order. -/
  form : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop
  /-- The parameters of the formula. -/
  par : ℕ → ZFSet.{u}
  /-- The set which includes all conditions. -/
  X : ZFSet.{u}
  /-- The largest condition. -/
  one : ZFSet.{u}
  pure : PureFormula form
  par_mem : ∀ i, par i ∈ M
  X_mem : X ∈ M
  one_mem : one ∈ M
  one_subset : one ⊆ X
  /-- The poset in a larger model. -/
  poset : ∀ (N : Set ZFSet.{u}) [TransitiveModel N], M ⊆ N → ∀ {c g : ZFSet.{u}}, c ∈ N → g ∈ N →
    ForcingPoset N
  poset_one : ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (hN : M ⊆ N) {c g : ZFSet.{u}} (hc : c ∈ N)
    (hg : g ∈ N), (poset N hN hc hg).one = one
  poset_subset : ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (hN : M ⊆ N) {c g : ZFSet.{u}}
    (hc : c ∈ N) (hg : g ∈ N), ∀ p ∈ (poset N hN hc hg).P, p ⊆ X
  form_iff : ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (hN : M ⊆ N) {c g : ZFSet.{u}} (hc : c ∈ N)
    (hg : g ∈ N), ∀ σ ∈ N, ∀ τ ∈ N,
      form N (assign par c g σ τ) ↔ (poset N hN hc hg).Le σ τ

namespace Described

/-- The nice names for subsets of `X`. -/
def names {M : Set ZFSet.{u}} [TransitiveModel M] (E : Described M) (P le : ZFSet.{u}) :
    ZFSet.{u} := niceN M (checkN E.X) P le

variable {M : CTM.{u}} (E : Described M.carrier) {b β : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- The formula for the order, with its parameters. -/
def orderFormula : OrderFormula M.carrier where
  form V _ := E.form V
  par := E.par
  uniform := .of_pure E.pure
  par_mem := E.par_mem

/-- The poset for the stage `β`, in the extension by `P`. -/
abbrev stagePoset (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hb : b ∈ M.carrier) (hβ : β ∈ M.carrier) : ForcingPoset (M.extend P hG).carrier :=
  E.poset (M.extend P hG).carrier (subset_genericExtension P hG.one_mem)
    (subset_genericExtension P hG.one_mem (entry_mem hb hβ))
    (genericSet_mem_genericExtension P hG.toIsFilter)

/-- The posets for the sets given by the bookkeeping function `b`, with nice names for their
conditions. -/
def iterand : Iterand M where
  names := E.names
  ForcesLe := E.orderFormula.ForcesLe b
  one := check ∅ E.one
  poset hβ P _ _ hG := E.stagePoset P hG hb hβ
  names_mem := niceN_mem (checkN_mem E.X_mem)
  definable_names := definable_niceN (checkN_mem E.X_mem)
  isName_names P ho _ hτ := isName_niceN (checkN_mem E.X_mem) P.P_mem
    (fun _ ↦ isName_checkN (ho ▸ P.one_mem_P)) hτ
  definable_forcesLe := E.orderFormula.definable_forcesLe hb
  forcesLe_iff hβ P ho G hG σ hσ τ hτ := by
    have hB := niceN_mem (checkN_mem E.X_mem) P.P_mem P.le_mem
    have hn {τ} := isName_niceN (τ := τ) (le := P.le) (checkN_mem E.X_mem) P.P_mem
      fun _ ↦ isName_checkN (ho ▸ P.one_mem_P)
    refine (E.orderFormula.forcesLe_iff hb hβ P ho hG (trans hB hσ) (hn hσ) (trans hB hτ)
      (hn hτ)).trans (E.form_iff _ _ _ _ _ ?_ _ ?_)
    exacts [⟨σ, trans hB hσ, hn hσ, rfl⟩, ⟨τ, trans hB hτ, hn hτ, rfl⟩]
  one_mem := check_mem (empty_mem _) E.one_mem
  one_mem_names P ho := check_mem_niceN E.X_mem P.P_mem (ho ▸ P.one_mem_P) E.one_mem E.one_subset
  poset_one hβ P ho G hG := (E.poset_one _ _ _ _).trans (val_check (ho ▸ hG.one_mem) _).symm
  exists_name hβ P ho σ hσ hn := by
    obtain ⟨τ, hτ, h⟩ := exists_niceN M P ho E.X_mem hσ hn
    exact ⟨τ, hτ, fun {G} hG hm ↦ h G hG (E.poset_subset _ _ _ _ _ hm)⟩

/-- **The countable support iteration** of length `ω₂` of the posets for the sets given by the
bookkeeping function `b`. -/
def spec : CSIterSpec M (aleph2In M.carrier) :=
  (E.iterand hb).spec aleph2In_mem isOrdinal_aleph2In

/-- Over every poset, the iterand is the forcing given by the bookkeeping. -/
theorem eval_eq (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier) (ho : P.one = ∅)
    (Q : ForcedPosetData M P) (h₁ : Q.qP = (E.spec hb).stageQP β P.P P.le)
    (h₂ : Q.qLe = (E.spec hb).stageQle β P.P P.le)
    (h₃ : Q.qOne = (E.spec hb).stageQone β P.P P.le) {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
    Q.eval hK = E.stagePoset P hK hb hβ :=
  (E.iterand hb).eval_eq P ho hβ hK Q h₁ h₂ h₃

/-- At a stage at which an iteration agrees with that of `E`, the iterand is the poset given by the
bookkeeping. -/
theorem eval_of_sameStage {S : CSIterSpec M (aleph2In M.carrier)} (h : SameStage S (E.spec hb) β)
    (hβ : β ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K) :
    (csIterStageQ M S hβ).eval hK = E.stagePoset _ hK hb (trans aleph2In_mem hβ) :=
  (E.iterand hb).eval_of_sameStage _ _ h hβ hK

/-- At each stage of the iteration the iterand is the poset given by the bookkeeping. -/
theorem stage_eval_eq (hβ : β ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (E.spec hb) (ZFSet.mem_insert_of_mem _ hβ)) K) :
    (csIterStageQ M (E.spec hb) hβ).eval hK =
      E.stagePoset _ hK hb (trans aleph2In_mem hβ) :=
  E.eval_of_sameStage hb (.refl _ _) hβ hK

/-- A property of the posets in all models which contain `M` is supplied by the iterands. -/
theorem supplies_spec {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {c g : ZFSet.{u}} (hc : c ∈ N.carrier)
      (hg : g ∈ N.carrier), Φ N (E.poset N.carrier hN hc hg)) :
    ProperIteration.Supplies (E.spec hb) Φ :=
  (E.iterand hb).supplies_spec _ _ fun _ P _ _ hG ↦ h (M.extend P hG) _ _ _

/-- If the poset is proper in every model, then all iterands are proper. -/
theorem allProper (h : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) {c g : ZFSet.{u}}
    (hc : c ∈ N.carrier) (hg : g ∈ N.carrier), IsProperIn N.carrier (E.poset N.carrier hN hc hg)) :
    CSIterAllProper M (E.spec hb) := fun γ hγ K hK ↦ by
  rw [E.stage_eval_eq hb hγ hK]
  exact h (M.extend _ hK) _ _ _

/-- If all conditions are sets of finite sequences of natural numbers, then the iterands are
invariant under the isomorphisms used for the `ℵ₂`-chain condition. -/
theorem isoFixed (hX : E.X ⊆ finSeqs ZFSet.omega) : CSIterStageIsoFixed M (E.spec hb) :=
  csIterStageIsoFixed_of_finSeqs M _ fun γ hγ K hK T hT ↦ by
    rw [E.stage_eval_eq hb hγ hK] at hT
    exact fun _ hx ↦ hX (E.poset_subset _ _ _ _ T hT hx)

end Described

end TopologyByExample.Forcing.Iterand
