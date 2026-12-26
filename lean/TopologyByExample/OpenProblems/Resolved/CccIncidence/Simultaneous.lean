/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Detect

/-!
# One simultaneous space step

We combine the preservation proof with the two generic arguments of
Eisworth, Nyikos and Shelah, for labels inside and outside the maximal
safe family. Under CH the enumeration covers every space satisfying
the basic selection hypothesis.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
namespace Catalogue

open BasicSpace SpaceData TreePoset StageChoice

variable {I J g i j x y u z t n β α γ D F H U W A B r s c : ZFSet.{u}}

variable {T : SpaceData V}

/-- The singleton condition with one positive point bounds its label
by the rank of the carrier. -/
theorem rank_bound (hr : T.Regular) : T.I ⊆ T.poset.P.rank.toZFSet := by
  intro i hi
  have hx : ZFSet.omega ∈ aleph1In V := omega_mem_aleph1In
  have hm : ZFSet.pair i ZFSet.omega ∈ T.scheme.X := ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩
  refine label_lt T.scheme (T.ord i hi) hm ⟨i, hi, _, hx, rfl, {ZFSet.omega},
    (mem_powersetIn aleph1In_mem).mpr ⟨singleton_mem omega_mem,
      fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hx⟩, hr.single i hi _ hx, ?_⟩
  exact fun _ _ h ↦ ZFSet.mem_singleton.mpr (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).2

/-- The full labelling and maximal safe subfamily suffice for a space step
satisfying the iteration's isomorphism requirement. -/
theorem simultaneous {M : CTM.{u}} {T : SpaceData M.carrier}
    (h : Data T T.I g) (hj : J ∈ M.carrier) (hm : T.Maximal J) :
    Guard M (T.select hj hm.1).poset ∧ SpaceStep M (T.select hj hm.1).poset := by
  have := M.model
  let S := T.select hj hm.1
  have hS := h.select hj hm.1
  have hs := T.select_safe hj hm.1 hm
  obtain ⟨ht, hp⟩ := S.of_bases hS.regular hs hS.bases
  refine ⟨hp.mono (rank_bound hS.regular), fun hc D hd hb G hg ↦ ?_⟩
  obtain ⟨i, hi, F, H, e⟩ := h.full.covers hc hd hb
  have hsub : M.carrier ⊆ (M.extend S.poset hg).carrier :=
    subset_genericExtension _ hg.one_mem
  have he := proper_preserves_aleph1 M S.poset ht.isProperIn hg
  have hlarge := T.all_labels hj hm h.regular h.bases (h.restricts hj hm.1) h.detects hS.bases hg hi
  exact discrete (T := T) (N := M.extend S.poset hg) (i := i) he (hsub hd)
    (hsub (trans filters_mem e.core)) e.good.1 e.good.2.1
    (fun _ ha _ hx ↦ (h.core hi e ha hx).mp) (fun _ hs ↦ (h.ideal hi e hs).mp) hlarge

/-- Every ground model has a labelled family with a maximal safe subfamily. -/
theorem exists_data (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ T : SpaceData V, ∃ g, Data T T.I g ∧ ∃ J ∈ V, T.Maximal J := by
  obtain ⟨I, hi, g, hg, h⟩ := full V
  obtain ⟨T, rfl, ht⟩ := table_set hi hg h.1
  have hd : Data T T.I g := ⟨hg, h, fun _ h ↦ h, ht⟩
  exact ⟨T, g, hd, T.maximal hd.regular h.1⟩

/-- Existence of a simultaneous space step over one model. -/
theorem exists_step (M : CTM.{u}) :
    ∃ Q : ForcingPoset M.carrier, Guard M Q ∧ SpaceStep M Q := by
  obtain ⟨T, g, h, J, hj, hm⟩ := exists_data M.carrier
  exact ⟨_, simultaneous h hj hm⟩

end Catalogue

end TopologyByExample.Forcing.ENS
