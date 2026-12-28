/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Formula
public import TopologyByExample.Forcing.FilledTowers.Order
public import TopologyByExample.Forcing.HechlerIteration.Book
import TopologyByExample.Forcing.FilledTowers.Exists
import TopologyByExample.Forcing.IndependentSplitting.GenericBook

/-!
# Describing the tower order

A single formula, with a parameter in the ground model, specifies the order
from the stage and its generic filter. This gives a rule independent of the
other orders in the iteration.

This file was written by Claude (Anthropic's AI model) and extended by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel IndependentSplitting Tower

variable {D : Code.{u}} {N : CTM.{u}}

/-- One first-order property with a parameter in the ground model describes the orders of the tower
forcings at all stages, and there are relations with this property. -/
theorem exists_order_property (ok : D.Ok N.carrier) : ∃ c ∈ N.carrier, ∀ (B : Book N)
    (α : ZFSet.{u}) (hα : α ∈ aleph2In N.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K),
      (∀ R, OrderF (N.extend _ hK).carrier R (genericSet (B.poset (B.index_lt hα)) K)
        (aleph1In N.carrier) (ZFSet.pair α c) ↔ ∀ a ∈ aleph1In N.carrier,
          ∀ b ∈ aleph1In N.carrier, ZFSet.pair a b ∈ R ↔ Rel D K α a b) ∧
      ∃ R ∈ (N.extend _ hK).carrier, R ⊆ ZFSet.prod (aleph1In N.carrier) (aleph1In N.carrier) ∧
        OrderF (N.extend _ hK).carrier R (genericSet (B.poset (B.index_lt hα)) K)
          (aleph1In N.carrier) (ZFSet.pair α c) := by
  have hpr {β a : ZFSet.{u}} (hβ : β ∈ aleph2In N.carrier) (ha : a ∈ aleph1In N.carrier) :
      ∀ x ∈ D.pr β a, ∃ ζ ν, x = ZFSet.pair ζ ν := fun x hx ↦
    let ⟨ζ, _, ν, h, _⟩ := ok.name _ (ok.prom β hβ a ha).1 x hx
    ⟨ζ, ν, h⟩
  have hnice : (∅ : ZFSet.{u}) ∈ N.carrier := empty_mem _
  obtain ⟨P, hP, hPn⟩ : ∃ Q ∈ N.carrier, ∀ B : Book N,
      ∀ p ∈ fsDomain N.carrier (aleph2In N.carrier), p ∈ Q ↔ Normal D p := by
    by_cases h : Nonempty (Book N)
    · obtain ⟨Q, hQ, h'⟩ := exists_normal_set ok h.some
      exact ⟨Q, hQ, fun _ ↦ h'⟩
    · exact ⟨∅, hnice, fun B ↦ (h ⟨B⟩).elim⟩
  let c := ZFSet.pair D.S (ZFSet.pair D.E (ZFSet.pair P (ZFSet.pair ZFSet.omega D.T)))
  have hc : c ∈ N.carrier :=
    pair_mem ok.S_mem (pair_mem ok.E_mem (pair_mem hP (pair_mem omega_mem ok.T_mem)))
  have key (B : Book N) (α : ZFSet.{u}) (hα : α ∈ aleph2In N.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) (R : ZFSet.{u}) :
      OrderF (N.extend _ hK).carrier R (genericSet (B.poset (B.index_lt hα)) K)
        (aleph1In N.carrier) (ZFSet.pair α c) ↔ ∀ a ∈ aleph1In N.carrier,
          ∀ b ∈ aleph1In N.carrier, ZFSet.pair a b ∈ R ↔ Rel D K α a b := by
    have h := holds ok (B.index_lt hα) hK (hPn B) fun x ↦ mem_genericSet hK.subset
    have hs : N.carrier ⊆ (N.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    constructor
    · rintro ⟨β, -, S, -, E, -, Q, -, o, -, W, -, x, -, y, -, z, -, v, -,
        ⟨h1, h2, h3, h4, h6⟩, h5⟩ a ha b hb
      subst h6 h4 h3 h2
      simp only [c, ZFSet.pair_inj] at h1
      obtain ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩ := h1
      exact (h5 a ha b hb).trans (relF_iff h (hpr hα ha) (hpr hα hb))
    · intro h'
      refine ⟨α, hs (trans aleph2In_mem hα), D.S, hs ok.S_mem, D.E, hs ok.E_mem, P, hs hP,
        ZFSet.omega, hs omega_mem, D.T, hs ok.T_mem, c, hs hc, _,
        hs (pair_mem ok.E_mem (pair_mem hP (pair_mem omega_mem ok.T_mem))), _,
        hs (pair_mem hP (pair_mem omega_mem ok.T_mem)), _, hs (pair_mem omega_mem ok.T_mem),
        ⟨rfl, rfl, rfl, rfl, rfl⟩, fun a ha b hb ↦ ?_⟩
      exact (h' a ha b hb).trans (relF_iff h (hpr hα ha) (hpr hα hb)).symm
  refine ⟨c, hc, fun B α hα K hK ↦ ⟨key B α hα K hK, ?_⟩⟩
  have h := holds ok (B.index_lt hα) hK (hPn B) fun x ↦ mem_genericSet hK.subset
  have hs : N.carrier ⊆ (N.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hG : genericSet (B.poset (B.index_lt hα)) K ∈ (N.extend _ hK).carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hO : aleph1In N.carrier ∈ (N.extend _ hK).carrier := hs aleph1In_mem
  have hf := (relF_def.{u}.reindex fun | 0 => 1 | 1 => 0 | n + 2 => n + 3).and
    (PureDelta0.isPair 1 0 2).toPureFormula
  have hd := PureFormula.toDefinable1 (M := (N.extend _ hK).carrier) hf.ex.ex
    [genericSet (B.poset (B.index_lt hα)) K, P, D.S, D.E, ZFSet.omega, D.T, α] (by
      simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
      exact ⟨hG, hs hP, hs ok.S_mem, hs ok.E_mem, hs omega_mem, hs ok.T_mem,
        hs (trans aleph2In_mem hα)⟩)
  refine ⟨_, sep_mem_of_definable hd (prod_mem hO hO), ZFSet.sep_subset, ?_⟩
  refine (key B α hα K hK _).mpr fun a ha b hb ↦ ?_
  refine ZFSet.mem_sep.trans ?_
  rw [ZFSet.pair_mem_prod, and_iff_right ⟨ha, hb⟩]
  constructor
  · rintro ⟨a', ha', b', hb', h1, h2⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact (relF_iff h (hpr hα ha) (hpr hα hb)).mp h1
  · intro h1
    exact ⟨a, trans hO ha, b, trans hO hb, (relF_iff h (hpr hα ha) (hpr hα hb)).mpr h1, rfl⟩

end TopologyByExample.Forcing.MixedTower
