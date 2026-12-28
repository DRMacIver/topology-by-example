/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ClosureFilter

/-!
# A master in the prefix generic at a prescribed stationary set of heights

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

/-- The generic contains a master for a ground hull of stationary height. -/
theorem Family.at_stationary (F : Family P θ R z) (hg : IsGeneric P G)
    (hc : HasAleph2CC M.carrier P) (he : aleph1In (M.extend _ hg).carrier = aleph1In M.carrier)
    (hs : IsStationaryIn (M.extend _ hg).carrier S) :
    ∃ K, Model M.carrier θ K ∧ z ∈ K ∧ Model.height M.carrier K ∈ S ∧
      ∃ q ∈ G, IsNGenericIn M.carrier P K q := by
  let A := heredCardLtIn M.carrier θ
  have sub : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨C, hC, hc', h⟩ := cofinal_club
    (closes_def (sub F.ambient) (sub F.order) (sub F.param) (sub P.P_mem) (sub P.le_mem)
      (genericSet_mem_genericExtension P hg.toIsFilter))
    (fun _ hi ↦ F.closes hg hc he hi)
  obtain ⟨δ, hδ, hδ'⟩ := hs.2 _ hC hc'
  have hd : δ ∈ aleph1In M.carrier := he ▸ hs.1 hδ
  have ho := isOrdinal_aleph1In.mem hd
  obtain ⟨hne, hcl⟩ := h _ hδ'
  obtain ⟨H, ha, _⟩ := F.stage _ hd
  refine ⟨_, H, skolemHull_subset_base ha (ZFSet.mem_insert _ _), ?_,
    master hg H.elem.1 ?_⟩
  · refine (height_at (R := R) hd hne ha ?_).symm ▸ hδ
    intro i hi
    obtain ⟨b, hb, hib, j, hj, _, _, rfl, hb', _⟩ := hcl _ hi
    have hb₁ := isOrdinal_aleph1In.isTransitive.mem_trans hb hd
    obtain ⟨J, hx, _⟩ := F.stage _ hb₁
    rw [he] at hb'
    exact ⟨b, hb, hib, j, hj, _, (mem_powersetIn F.ambient).mpr
      ⟨insert_mem F.param (trans aleph1In_mem hb₁), hx⟩, rfl,
      _, (mem_powersetIn F.ambient).mpr ⟨J.elem.1, J.elem.2.2.1⟩, rfl, hb'⟩
  intro D hD hsub hden
  have hl : ∀ i ∈ δ, ∃ j ∈ δ, i ∈ j := by
    intro i hi
    obtain ⟨b, hb, hib, _⟩ := hcl _ hi
    exact ⟨_, hb, hib⟩
  obtain ⟨i, hi, hiD⟩ := earlier ho hne hl ha hD
  obtain ⟨b, hb, hib, j, hj, _, _, rfl, _, hhit⟩ := hcl _ hi
  have hbD : D ∈ cut A R z b :=
    cut_mono (fun _ h ↦ ha (gen_mono (ho.subset_of_mem hb) h)) ((ho.mem hb).subset_of_mem hib) hiD
  obtain ⟨a, haj, hm⟩ := hhit _ hbD
  obtain ⟨_, _, rfl, p, hpg, hpd, hpk⟩ := hm hsub hden
  exact ⟨p, (mem_genericSet hg.subset).mp hpg, hpd,
    cut_mono ha (ho.subset_of_mem (ho.isTransitive.mem_trans haj hj)) hpk⟩

/-- The height and the master can be chosen with any finite list of ground parameters. -/
theorem at_stationary (hg : IsGeneric P G) (hc : HasAleph2CC M.carrier P)
    (he : aleph1In (M.extend _ hg).carrier = aleph1In M.carrier)
    (hs : IsStationaryIn (M.extend _ hg).carrier S)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ M.carrier) :
    ∃ θ K, Model M.carrier θ K ∧ Model.height M.carrier K ∈ S ∧ (∀ x ∈ l, x ∈ K) ∧
      ∃ q ∈ G, IsNGenericIn M.carrier P K q := by
  have pack (a : List ZFSet.{u}) (ha : ∀ x ∈ a, x ∈ M.carrier) :
      ∃ z ∈ M.carrier, ∀ θ K, Model M.carrier θ K → z ∈ K → ∀ x ∈ a, x ∈ K := by
    induction a with
    | nil => exact ⟨∅, empty_mem _, by simp⟩
    | cons x a ih =>
      obtain ⟨y, hy, h⟩ := ih fun _ hx ↦ ha _ (List.mem_cons_of_mem x hx)
      refine ⟨_, pair_mem (ha x List.mem_cons_self) hy, fun θ K H hz w hw ↦ ?_⟩
      rcases List.mem_cons.mp hw with rfl | hw
      · exact (H.unpair hz).1
      exact h _ _ H (H.unpair hz).2 w hw
  obtain ⟨z, hz, h⟩ := pack (P.P :: P.le :: lists P :: l) (by
    simp only [List.mem_cons, forall_eq_or_imp]
    exact ⟨P.P_mem, P.le_mem, lists_mem P, hl⟩)
  simp only [List.mem_cons, forall_eq_or_imp] at h
  obtain ⟨θ, ht, hr, h₁, hzA⟩ := exists_regular_uncountable_cardinal_with hz
  have ha := heredCardLtIn_mem ht
  obtain ⟨R, hR, hw⟩ := exists_strictWellOrder_mem ha
  have F : Family P θ R z := by
    refine ⟨ha, hR, hz, fun i hi ↦ ?_⟩
    obtain ⟨H, hi⟩ := stage_model ht hr h₁ hz hzA hR hw hi
    obtain ⟨hp, hl, hd, _⟩ := h _ _ H (skolemHull_subset_base hi (ZFSet.mem_insert _ _))
    exact ⟨H, hi, hp, hl, hd⟩
  obtain ⟨K, H, hzk, hδ, hm⟩ := F.at_stationary hg hc he hs
  exact ⟨_, _, H, hδ, (h _ _ H hzk).2.2.2, hm⟩

end Prefix

end TopologyByExample.Forcing.TightIteration
