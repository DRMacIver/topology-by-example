/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.HullStages

/-!
# Club many hulls with their dense sets met internally

The ordinal witnesses are bounded in the intermediate model. Countability
of a ground hull and preservation of ω₁ suffice for the bound.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open ENS PartitionTight PPointLimit TreePromises

variable {θ K D R z δ S W₀ : ZFSet.{u}} {W : Set ZFSet.{u}} [TransitiveModel W]

namespace Prefix


variable {g : ZFSet.{u}}

/-- A later bound on both the height and the successful stages. -/
def Closes (V : Set ZFSet.{u}) [TransitiveModel V] (A R z C L g i j : ZFSet.{u}) :=
  ∃ K ∈ V, K = cut A R z i ∧ (∀ k ∈ K, k ∈ aleph1In V → k ∈ j) ∧
    ∀ D ∈ K, ∃ b ∈ j, Meets V A R z C L g D b

/-- A first-order closure requirement in the extension. -/
theorem closes_def (ha : A ∈ V) (hr : R ∈ V) (hz : z ∈ V)
    (hc : C ∈ V) (hl : L ∈ V) (hg : g ∈ V) : Definable2 V (Closes V A R z C L g) := by
  have ho : aleph1In V ∈ V := aleph1In_mem
  unfold Closes
  zfdef [cut_def ha hr hz, meets_def ha hr hz hc hl hg]

/-- The properties of a continuous family of ground hulls needed here. -/
structure Family (P : ForcingPoset M.carrier) (θ R z : ZFSet.{u}) : Prop where
  /-- The ambient set of the hull is internal. -/
  ambient : heredCardLtIn M.carrier θ ∈ M.carrier
  /-- The Skolem well-order is internal. -/
  order : R ∈ M.carrier
  /-- The parameter is internal. -/
  param : z ∈ M.carrier
  /-- The hull is an elementary submodel containing the required parameters. -/
  stage : ∀ i ∈ aleph1In M.carrier, let K := cut (heredCardLtIn M.carrier θ) R z i
    Model M.carrier θ K ∧ insert z i ⊆ heredCardLtIn M.carrier θ ∧
      P.P ∈ K ∧ P.le ∈ K ∧ lists P ∈ K

namespace Family

variable (F : Family P θ R z) (hg : IsGeneric P G)
  (hc : HasAleph2CC M.carrier P) (he : aleph1In (M.extend _ hg).carrier = aleph1In M.carrier)

include F hc he in
/-- For each dense set in a hull some stage contains a meeting point. -/
theorem eventually (hi : i ∈ aleph1In M.carrier)
    (hd : D ∈ cut (heredCardLtIn M.carrier θ) R z i) :
    ∃ j ∈ aleph1In (M.extend _ hg).carrier,
      Meets (M.extend _ hg).carrier (heredCardLtIn M.carrier θ) R z P.P P.le
        (genericSet P G) D j := by
  rw [he]
  by_cases h : D ⊆ P.P ∧ P.IsDense D
  · obtain ⟨H, _, hp, hl, ha⟩ := F.stage i hi
    obtain ⟨b, hb, p, hpg, hpd, hh⟩ := hit_index hg hc H hp hl ha hd h.1 h.2
    have hj := union_mem_of_isOrdinal isOrdinal_aleph1In hi (isLimitOrdinal_aleph1In.2.2 b hb)
    obtain ⟨J, hj', _⟩ := F.stage _ hj
    refine ⟨_, hj, fun _ _ ↦ ⟨_, subset_genericExtension _ hg.one_mem J.elem.1, rfl, p,
      (mem_genericSet hg.subset).mpr hpg, hpd, ?_⟩⟩
    exact hh _ J (cut_mono hj' (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)))
      (skolemHull_subset_base hj' (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)))))
  exact ⟨_, hi, fun h₁ h₂ ↦ (h ⟨h₁, h₂⟩).elim⟩

include F hc he in
/-- Bound the meeting stages of all dense sets in one hull simultaneously. -/
theorem closes (hi : i ∈ aleph1In (M.extend _ hg).carrier) :
    ∃ j ∈ aleph1In (M.extend _ hg).carrier, i ∈ j ∧
      Closes (M.extend _ hg).carrier (heredCardLtIn M.carrier θ) R z
        P.P P.le (genericSet P G) i j := by
  have hi' := he ▸ hi
  have H := (F.stage i hi').1
  have hs : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨b, hb, h⟩ := exists_countable_bound (hs H.elem.1)
    (H.elem.2.1.in_larger_model hs) (meets_def (hs F.ambient) (hs F.order) (hs F.param)
      (hs P.P_mem) (hs P.le_mem) (genericSet_mem_genericExtension P hg.toIsFilter))
      (fun _ hd ↦ F.eventually hg hc he hi' hd)
  rw [he] at hb ⊢
  have hj := union_mem_of_isOrdinal isOrdinal_aleph1In H.height_mem
    (isLimitOrdinal_aleph1In.2.2 i hi')
  refine ⟨_, union_mem_of_isOrdinal isOrdinal_aleph1In hj hb,
    ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)))), _,
    hs H.elem.1, rfl, fun k hk hk' ↦ ?_, fun D hd ↦ ?_⟩
  · rw [he] at hk'
    exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_inter.mpr ⟨hk, hk'⟩))))
  obtain ⟨a, ha, hh⟩ := h _ hd
  exact ⟨a, ZFSet.mem_union.mpr (.inr ha), hh⟩

end Family

end Prefix

end TopologyByExample.Forcing.TightIteration
