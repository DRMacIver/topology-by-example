/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Forcing.TreeNormality.Unpredictable
import TopologyByExample.Theorems.CompactHausdorffBatch12GruenhageKoszmider
import TopologyByExample.Theorems.CompactHausdorffBatch7Yakovlev
import TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions
import TopologyByExample.OpenProblems.Resolved.CoherentNormality.AlephOneParacompact
import TopologyByExample.Forcing.TreeNormality.AlephOneSeparated

/-!
# Corson compact spaces under the unpredictability principle

If the unpredictability principle holds, then every completely normal Corson compact space is
hereditarily paracompact. By a theorem of Gruenhage and Koszmider it is enough to separate closed
discrete sets of size at most `ℵ₁` in open subspaces. A retraction of the space onto a subspace
given by `ℵ₁` coordinates reduces this to spaces of weight at most `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal Filter

namespace TopologyByExample.CoherentNormality

open MaMetaLindelof OpenProblems

/-- The box with rational sides given by a finite list of coordinates and intervals. -/
private def box {X A : Type} (e : X → A → ℝ) (L : List (A × ℚ × ℚ)) : Set X :=
  {x | ∀ t ∈ L, (t.2.1 : ℝ) < e x t.1 ∧ e x t.1 < (t.2.2 : ℝ)}

private theorem exists_box {X A : Type} [TopologicalSpace X] {e : X → A → ℝ} (he : IsEmbedding e)
    {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U) : ∃ L, box e L ∈ 𝓝 x ∧ box e L ⊆ U := by
  obtain ⟨V, hV, rfl⟩ := he.isInducing.isOpen_iff.1 hU
  have hVx : V ∈ 𝓝 (e x) := hV.mem_nhds hx
  rw [nhds_pi, Filter.mem_pi] at hVx
  obtain ⟨F, hF, G, hG, hFV⟩ := hVx
  have hrat (a : A) : ∃ p : ℚ × ℚ, (p.1 : ℝ) < e x a ∧ e x a < (p.2 : ℝ) ∧
      Ioo (p.1 : ℝ) (p.2 : ℝ) ⊆ G a := by
    obtain ⟨l, u, ⟨hl, hu⟩, h⟩ := mem_nhds_iff_exists_Ioo_subset.1 (hG a)
    obtain ⟨p, hp, hp'⟩ := exists_rat_btwn hl
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hu
    exact ⟨(p, q), hp', hq, (Ioo_subset_Ioo hp.le hq'.le).trans h⟩
  choose p hp₁ hp₂ hp using hrat
  refine ⟨hF.toFinset.toList.map fun a ↦ (a, p a), ?_, fun y hy ↦ hFV fun a ha ↦
    hp a (hy (a, p a) (List.mem_map.2 ⟨a, by simpa using ha, rfl⟩))⟩
  refine (eventually_all_finite (List.finite_toSet _)).2 fun t ht ↦ ?_
  obtain ⟨a, -, rfl⟩ := List.mem_map.1 ht
  have hc : Continuous fun y ↦ e y a := (continuous_apply a).comp he.continuous
  exact (hc.continuousAt.eventually_const_lt (hp₁ a)).and
    (hc.continuousAt.eventually_lt_const (hp₂ a))

/-- In a space with `ℵ₁` coordinates some family of `ℵ₁` sets contains a set between each compact
set and each of its open neighbourhoods. -/
private theorem exists_family {X A : Type} [TopologicalSpace X] {e : X → A → ℝ}
    (he : IsEmbedding e) (hA : #A ≤ (ℵ₁ : Cardinal.{0})) :
    ∃ B : OrdinalCombinatorics.OmegaOne → Set X, ∀ K U : Set X, IsCompact K → IsOpen U → K ⊆ U →
      ∃ i, K ⊆ B i ∧ B i ⊆ U := by
  classical
  have h01 : (ℵ₀ : Cardinal.{0}) ≤ ℵ₁ := aleph0_lt_aleph_one.le
  have hlist {T : Type} (hT : #T ≤ (ℵ₁ : Cardinal.{0})) : #(List T) ≤ (ℵ₁ : Cardinal.{0}) :=
    (Cardinal.mk_list_le_max T).trans (max_le h01 hT)
  have hprod : #(A × ℚ × ℚ) ≤ (ℵ₁ : Cardinal.{0}) := by
    have : #(A × ℚ × ℚ) = #A * ℵ₀ := by simp
    exact this.le.trans ((mul_le_mul' hA h01).trans (Cardinal.mul_eq_self h01).le)
  obtain ⟨i⟩ : Nonempty (List (List (A × ℚ × ℚ)) ↪ OrdinalCombinatorics.OmegaOne) := by
    rw [← Cardinal.le_def]
    exact (hlist (hlist hprod)).trans (by simp)
  refine ⟨fun a ↦ ⋃ L ∈ {L | L ∈ Function.invFun i a}, box e L, fun K U hK hU hKU ↦ ?_⟩
  choose! L hLn hLU using fun x (hx : x ∈ K) ↦ exists_box he hU (hKU hx)
  obtain ⟨t, htK, ht⟩ := hK.elim_nhds_subcover (fun x ↦ box e (L x)) hLn
  refine ⟨i (t.toList.map L), ?_⟩
  simp only [Function.leftInverse_invFun i.injective _]
  constructor
  · intro y hy
    obtain ⟨x, hx, h⟩ := mem_iUnion₂.1 (ht hy)
    exact mem_iUnion₂.2 ⟨L x, List.mem_map.2 ⟨x, Finset.mem_toList.2 hx, rfl⟩, h⟩
  · refine iUnion₂_subset fun M hM ↦ ?_
    obtain ⟨x, hx, rfl⟩ := List.mem_map.1 hM
    exact hLU x (htK x (Finset.mem_toList.1 hx))

/-- **Corson compact spaces.** The unpredictability principle implies that every completely normal
Corson compactum is hereditarily paracompact. -/
theorem UnpredictabilityPrinciple.hp (h : UnpredictabilityPrinciple) : UniverseProperty.Hp := by
  intro X _ _ _ _ _
  have hcwh := CompactHausdorff.corsonCompact_open_alephOneCWH_of_weightLeAlephOne (X := X)
    fun Y _ _ _ _ A e he hsupp hA V hV D hD hd hc ↦ by
      have : CorsonCompactSpace Y :=
        ⟨⟨inferInstance, inferInstance, A, e, he, hsupp⟩⟩
      have : FrechetUrysohnSpace Y := CompactHausdorff.corsonCompact_frechetUrysohn
      have : NormalSpace V := completelyNormalSpace_iff_forall_normalSpace.1 inferInstance V
      have : LocallyCompactSpace V := hV.locallyCompactSpace
      obtain ⟨B, hB⟩ := exists_family (he.comp IsEmbedding.subtypeVal) (by simpa using hA)
      obtain ⟨O, hO, hdisj⟩ := h.exists_disjoint_open B hB hD ⟨hd⟩ (by simpa using hc)
      exact ⟨O, fun d ↦ (hO d).1, fun d ↦ (hO d).2, hdisj⟩
  rw [CompactHausdorff.hereditarilyParacompactSpace_iff_open_paracompact]
  intro U hUo
  have : NormalSpace U := completelyNormalSpace_iff_forall_normalSpace.1 inferInstance U
  have : LocallyCompactSpace U := hUo.locallyCompactSpace
  refine paracompactSpace_of_alephOneCWH U (fun 𝒰 h𝒰o h𝒰cov ↦ ?_) fun D hD hd hc ↦
    hcwh U hUo D hD hd (by simpa using hc)
  choose O hO hOeq using fun V : 𝒰 ↦ isOpen_induced_iff.1 (h𝒰o V.val V.property)
  obtain ⟨κ, W, hWo, hWref, hWpc, hWcov⟩ :=
    CompactHausdorff.corsonCompact_hereditarilyMetaLindelof (X := X) (I := 𝒰)
      (U := fun V ↦ O V ∩ U) fun V ↦ (hO V).inter hUo
  refine ⟨κ, fun k ↦ Subtype.val ⁻¹' W k, fun x ↦ hWpc x.val,
    fun k ↦ ⟨(hWo k).preimage continuous_subtypeVal, ?_⟩, ?_⟩
  · obtain ⟨V, hWV⟩ := hWref k
    exact ⟨V.val, V.property, fun x hx ↦ hOeq V ▸ (hWV hx).1⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨V, hV, hxV⟩ := mem_sUnion.1 (h𝒰cov.symm ▸ mem_univ x)
    have hxI : x.val ∈ ⋃ V' : 𝒰, (O V' ∩ U) := mem_iUnion.2 ⟨⟨V, hV⟩,
      show x ∈ Subtype.val ⁻¹' O ⟨V, hV⟩ from (hOeq ⟨V, hV⟩).symm ▸ hxV, x.property⟩
    rw [← hWcov] at hxI
    obtain ⟨k, hk⟩ := mem_iUnion.mp hxI
    exact mem_iUnion.mpr ⟨k, hk⟩

end TopologyByExample.CoherentNormality
