/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinFree.Countable.Iterand
public import TopologyByExample.Forcing.Submodels.CountableModel
import TopologyByExample.Forcing.Submodels.BoundedSeparation

/-!
# A single table test for genericity and row preservation

Dense subsets of the poset also give tables, by allowing every natural number.
Conversely, parts of a table outside the product are irrelevant to the witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RowHitting

open TransitiveModel PPointLimit
open LaverHitting (choices)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N θ E H q : ZFSet.{u}}

/-- It suffices to hit the tables contained in the product, with witnesses in
the submodel. Dense sets themselves give such tables. -/
theorem generic_of_tables {Q : ForcingPoset V} (hm : Model V θ N) (hP : Q.P ∈ N)
    (hne : MeetsSet E ZFSet.omega) (hq : q ∈ Q.P)
    (h : ∀ X ∈ N, X ⊆ ZFSet.prod Q.P ZFSet.omega → SetTable Q E X → ∀ r, Q.Le r q →
      ∃ i ∈ H, ∃ b ∈ N, b ∈ Q.P ∧ ZFSet.pair b i ∈ X ∧ Q.Compat r b) :
    IsNGenericIn V Q N q ∧ ∀ X ∈ N, SetTable Q E X → IsPredenseBelow Q (choices Q X H) q := by
  have hω := hm.omega_mem hP
  have hprod := hm.prod_mem hP hω
  refine ⟨⟨hq, fun D hDN hD hd r hr ↦ ?_⟩, fun X hXN ht r hr ↦ ?_⟩
  · obtain ⟨i, -, b, hbN, -, hbi, hbr⟩ := h _ (hm.prod_mem hDN hω) (fun z hz ↦ by
      obtain ⟨b, hb, i, hi, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hD hb, hi⟩) (fun v hv m hm ↦ by
        obtain ⟨i, hi, hmi⟩ := hne.2 m hm
        obtain ⟨b, hb, hbv⟩ := hd v hv
        exact ⟨i, hi, hmi, b, hD hb, hbv, ZFSet.pair_mem_prod.mpr ⟨hb, hi⟩⟩) r hr
    exact ⟨b, ZFSet.mem_inter.mpr ⟨(ZFSet.pair_mem_prod.mp hbi).1, hbN⟩, hbr⟩
  · have hX : X ∩ ZFSet.prod Q.P ZFSet.omega ∈ N :=
      elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem hXN
        (PureDelta0.mem 0 1) [ZFSet.prod Q.P ZFSet.omega] (by simpa using hprod)
        fun _ _ ↦ Iff.rfl
    obtain ⟨i, hi, b, -, hb, hbi, hbr⟩ := h _ hX (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
      (fun v hv m hm ↦ by
        obtain ⟨i, hi, hmi, b, hb, hbv, hbi⟩ := ht v hv m hm
        exact ⟨i, hi, hmi, b, hb, hbv,
          ZFSet.mem_inter.mpr ⟨hbi, ZFSet.pair_mem_prod.mpr ⟨hb, hi⟩⟩⟩) r hr
    exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, i, hi, (ZFSet.mem_inter.mp hbi).1⟩, hbr⟩

end TopologyByExample.Forcing.RowHitting

