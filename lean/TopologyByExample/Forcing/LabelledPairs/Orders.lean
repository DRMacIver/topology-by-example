/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OCAZFC.CliqueRule
public import TopologyByExample.Forcing.UniformisingRows.ProductClass
import TopologyByExample.Forcing.Definability.PureNotions
import TopologyByExample.Forcing.Iteration.FiniteSupport.BoundedCCC
import TopologyByExample.Forcing.Preservation.ProductCCC

/-!
# Orders whose product with a prescribed poset is ccc

The admissible orders on the first uncountable ordinal are those with bounded antichains
whose product with the prescribed order is ccc. We include the full relation even when
the prescribed order ceases to be ccc, so that every stage of every potential iteration
can be assigned an admissible order. In the actual iteration the prescribed order
will be ccc throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelledPairs

open TransitiveModel OCAZFC

/-- A preorder with bounded antichains which preserves the prescribed chain condition,
or the full relation. -/
@[expose] def admissible : OrderClass.{u} := fun N O R c ↦
  R ⊆ ZFSet.prod O O ∧ BoundedPreorder N O R ∧
  ((∃ P L, c = ZFSet.pair P L ∧ ProductThin N O R P L) ∨
    ∀ ξ ∈ O, ∀ η ∈ O, ZFSet.pair ξ η ∈ R)

/-- The restriction on the orders can be used in the rule for clique maps. -/
theorem admissible_def : admissible.{u}.Definable := fun o r w ↦
  (PureDelta0.subsetProd r o o).toPureFormula.and ((pureFormula_boundedPreorder' r o).and
    ((PureFormula.bex_pair w (pureFormula_productThin (o + 2) (r + 2) 1 0)).or
      (PureDelta0.ball o (.ball (o + 1) (.pair_mem 1 0 (r + 2)))).toPureFormula))

variable {N V : Set ZFSet.{u}} {O R S P L c : ZFSet.{u}}

theorem admissible_full (h0 : ∅ ∈ O) : admissible N O (ZFSet.prod O O) c :=
  ⟨subset_rfl, boundedPreorder_prod h0, .inr fun _ h _ h' ↦ ZFSet.pair_mem_prod.mpr ⟨h, h'⟩⟩

theorem admissible_of_productThin (hs : R ⊆ ZFSet.prod O O) (hb : BoundedPreorder N O R)
    (hp : ProductThin N O R P L) : admissible N O R (ZFSet.pair P L) :=
  ⟨hs, hb, .inl ⟨P, L, rfl, hp⟩⟩

theorem admissible_anti (h : admissible N O R c) (hs : V ⊆ N) : admissible V O R c := by
  refine ⟨h.1, h.2.1.anti hs, h.2.2.imp_left ?_⟩
  rintro ⟨P, L, rfl, hp⟩
  exact ⟨P, L, rfl, hp.anti hs⟩

theorem isCccOrder_of_admissible [TransitiveModel N] (h : admissible N O R c)
    (h1 : aleph1In N = O) : Book.IsCccOrder N O R := by
  obtain ⟨hs, hb, -⟩ := h
  subst O
  refine ⟨hb.refl, hb.top, fun ξ η ζ h h' ↦ ?_, hb.relCCC⟩
  obtain ⟨hξ, hη⟩ := ZFSet.pair_mem_prod.mp (hs h)
  exact hb.trans ξ hξ η hη ζ (ZFSet.pair_mem_prod.mp (hs h')).2 h h'

theorem prod_hasCCC_of_admissible [TransitiveModel N] {T Q : ForcingPoset N}
    (hT : HasCCC N T) (hQ : Q.P = aleph1In N)
    (h : admissible N Q.P Q.le (ZFSet.pair T.P T.le)) : HasCCC N (prodPoset Q T) := by
  rcases h.2.2 with ⟨P, L, he, hp⟩ | hf
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (productThin_iff hQ).mp (hQ ▸ hp)
  have hm := Q.P_mem
  have hR : Definable2 N (fun x a ↦ ∃ ξ ∈ Q.P, x = ZFSet.pair ξ a) := by zfdef
  refine HasCCC.of_relation hT hR (fun x hx ↦ ?_) ?_
  · obtain ⟨ξ, hξ, a, ha, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ⟨a, ha, ξ, hξ, rfl⟩
  · rintro _ - _ - a ha b hb ⟨ξ, hξ, rfl⟩ ⟨η, hη, rfl⟩ hc
    exact (prodPoset_compat_iff (P := Q) hξ ha hη hb).mpr ⟨⟨ξ, hξ, hf ξ hξ ξ hξ, hf ξ hξ η hη⟩,
      hc⟩

/-- At ordinary stages we use the order on the list whenever it is admissible. -/
@[expose] def Responds (O c : ZFSet.{u}) (N : Set ZFSet.{u}) (R S : ZFSet.{u}) : Prop :=
  admissible N O R c ∧ (admissible N O S c → R = S)

theorem responds_def : PureFormula (fun N (ρ : ℕ → ZFSet.{u}) ↦
    Responds (ρ 2) (ρ 3) N (ρ 0) (ρ 1)) :=
  (admissible_def 2 0 3).and ((admissible_def 2 1 3).imp (PureDelta0.eq 0 1).toPureFormula)

variable {M : CTM.{u}}

/-- Every listed name has a companion which gives a response at that stage. -/
theorem followable_responds (hc : c ∈ M.carrier) :
    (Book.CompanionRule (M := M) (fun N ρ ↦ Responds (ρ 2) (ρ 3) N (ρ 0) (ρ 1)) c).Followable := by
  refine Book.followable_companion responds_def hc fun B α hα K hK S hS hs ↦ ?_
  let N := (M.extend _ hK).carrier
  by_cases h : admissible N (aleph1In M.carrier) S c
  · exact ⟨S, hS, hs, h, fun _ ↦ rfl⟩
  have hO := subset_genericExtension _ hK.one_mem (aleph1In_mem (M := M.carrier))
  exact ⟨_, prod_mem hO hO, subset_rfl, admissible_full (omega_subset_aleph1In ZFSet.omega_zero),
    fun h' ↦ (h h').elim⟩

end TopologyByExample.Forcing.LabelledPairs
