/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.SparseTwin060`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.DSpaceNoConvergentSequence
section _Consolidated_001

/-!
# A `T₀` space without injective convergent sequences is a $d$-space

In a `T₀` space with no injective convergent sequence, every nonempty directed set (for the
specialisation preorder) has a greatest element. Otherwise one builds a strictly increasing
sequence in the directed set; it is injective, and it converges to its first term, because every
open set containing the first term contains all later terms. A greatest element is a least upper
bound lying in the set itself, so the space is a $d$-space.

Main result: `TopologyByExample.dSpace_of_not_hasNontrivialConvergentSequence`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A sequence increasing for the specialisation preorder converges to its first term. -/
theorem tendsto_of_specLE_succ {x : ℕ → X} (hx : ∀ n, SpecLE (x n) (x (n + 1))) :
    Tendsto x atTop (𝓝 (x 0)) := by
  have h : ∀ n, SpecLE (x 0) (x n) := by
    intro n
    induction n with
    | zero => exact specLE_refl _
    | succ n ih =>
      rw [specLE_iff_specializes] at ih ⊢
      exact (hx n |> specLE_iff_specializes.mp).trans ih
  refine tendsto_nhds.mpr fun U hU h0 ↦ Eventually.of_forall fun n ↦ ?_
  exact (specLE_iff_forall_isOpen.mp (h n)) U hU h0

/-- A sequence strictly increasing for the specialisation preorder is injective. -/
theorem injective_of_strictSpec {x : ℕ → X} (hx : ∀ n, SpecLE (x n) (x (n + 1)))
    (hx' : ∀ n, ¬ SpecLE (x (n + 1)) (x n)) : Function.Injective x := by
  have hle : ∀ m k, SpecLE (x m) (x (m + k)) := by
    intro m k
    induction k with
    | zero => exact specLE_refl _
    | succ k ih =>
      rw [specLE_iff_specializes] at ih ⊢
      exact (hx (m + k) |> specLE_iff_specializes.mp).trans ih
  have key : ∀ m n, m < n → x m ≠ x n := by
    intro m n hmn heq
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hmn
    have h1 := hle (m + 1) k
    rw [show m + 1 + k = m + k + 1 by omega, ← heq] at h1
    exact hx' m h1
  intro m n hmn
  rcases lt_trichotomy m n with h | h | h
  · exact absurd hmn (key m n h)
  · exact h
  · exact absurd hmn.symm (key n m h)

/-- In a space without injective convergent sequences, every nonempty directed set has a
greatest element for the specialisation preorder. -/
theorem exists_greatest_of_directedOn
    (hX : ¬ TopologyByExample.HasNontrivialConvergentSequence X) {D : Set X} (hne : D.Nonempty)
    (hD : DirectedOn SpecLE D) : ∃ g ∈ D, ∀ d ∈ D, SpecLE d g := by
  by_contra hcon
  push Not at hcon
  have step : ∀ x : D, ∃ z : D, SpecLE (x : X) z ∧ ¬ SpecLE (z : X) x := by
    intro x
    obtain ⟨d, hd, hdx⟩ := hcon x x.property
    obtain ⟨z, hz, hxz, hdz⟩ := hD x x.property d hd
    refine ⟨⟨z, hz⟩, hxz, fun hzx ↦ hdx ?_⟩
    rw [specLE_iff_specializes] at hdz hzx ⊢
    exact hzx.trans hdz
  choose f hf1 hf2 using step
  let x : ℕ → X := fun n ↦ (f^[n] ⟨hne.some, hne.some_mem⟩ : D)
  have hs : ∀ n, x (n + 1) = f (f^[n] ⟨hne.some, hne.some_mem⟩) := fun n ↦ by
    simp only [x, Function.iterate_succ_apply']
  have h1 : ∀ n, SpecLE (x n) (x (n + 1)) := fun n ↦ by rw [hs]; exact hf1 _
  have h2 : ∀ n, ¬ SpecLE (x (n + 1)) (x n) := fun n ↦ by rw [hs]; exact hf2 _
  exact hX ⟨⟨x, x 0, injective_of_strictSpec h1 h2, tendsto_of_specLE_succ h1⟩⟩

/-- A `T₀` space without injective convergent sequences is a $d$-space. -/
theorem dSpace_of_not_hasNontrivialConvergentSequence [T0Space X]
    (hX : ¬ TopologyByExample.HasNontrivialConvergentSequence X) : TopologyByExample.DSpace X where
  t0 := inferInstance
  exists_lub_and_mem_closure D hne hD := by
    obtain ⟨g, hg, hgD⟩ := exists_greatest_of_directedOn hX hne hD
    exact ⟨g, ⟨hgD, fun u hu ↦ hu g hg⟩, subset_closure hg⟩

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.HereditarilyParacompactCompactSets
section _Consolidated_002

/-!
# Hereditarily paracompact spaces without convergent sequences are coherent

Let `X` be hereditarily paracompact with no injective convergent sequence. If `K` is compact and
`K \ {p}` is not compact, a locally finite open cover of the paracompact subspace `K \ {p}` with
no finite subcover yields an injective sequence meeting new members of the cover; since the
compact set `K` minus a neighbourhood of `p` meets only finitely many members, the sequence
converges to `p`. Hence removing finitely many points from a compact set leaves it compact. An
infinite compact set `K` then has, by Zorn's lemma, a closed set `M` meeting `K` in an infinite
set and minimal with this property: a closed subset of `M` missing a point of `M` meets `K` in a
finite set, so every injective sequence in `M ∩ K` converges to every point of `M ∩ K`. So every
compact set is finite, and the intersection of two compact sets is compact.

The declarations are in the namespace `TopologyByExample.HereditarilyParacompactCompactSets`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.HereditarilyParacompactCompactSets

variable {X : Type*} [TopologicalSpace X]

/-- In a hereditarily paracompact space with no injective convergent sequence, removing a point
from a compact set leaves a compact set. -/
theorem isCompact_diff_singleton_of_hereditarilyParacompact
    (hpc : ∀ S : Set X, ParacompactSpace S) (hns : ¬HasNontrivialConvergentSequence X)
    {K : Set X} (hK : IsCompact K) (p : X) : IsCompact (K \ {p}) := by
  classical
  by_contra hS
  set S := K \ {p} with hSdef
  have := hpc S
  have hSu : ¬IsCompact (univ : Set S) := by
    rwa [isCompact_iff_isCompact_univ] at hS
  obtain ⟨ι, u, huo, huc, hnf⟩ : ∃ (ι : Type _) (u : ι → Set S), (∀ i, IsOpen (u i)) ∧
      ⋃ i, u i = univ ∧ ∀ t : Finset ι, ¬univ ⊆ ⋃ i ∈ t, u i := by
    rw [isCompact_iff_finite_subcover] at hSu
    simp only [not_forall, exists_prop] at hSu
    obtain ⟨ι, u, huo, huc, hnf⟩ := hSu
    exact ⟨ι, u, huo, univ_subset_iff.1 huc, not_exists.1 hnf⟩
  obtain ⟨v, hvo, hvc, hvlf, hvu⟩ := precise_refinement u huo huc
  have hvnf : ∀ t : Finset ι, ∃ x : S, x ∉ ⋃ i ∈ t, v i := by
    intro t
    by_contra! h
    exact hnf t fun x _ ↦ biUnion_mono subset_rfl (fun i _ ↦ hvu i) (h x)
  have hcov : ∀ x : S, ∃ i, x ∈ v i := fun x ↦ mem_iUnion.1 (hvc ▸ mem_univ x)
  let next : Finset ι → S × ι := fun t ↦
    ⟨(hvnf t).choose, (hcov (hvnf t).choose).choose⟩
  have hnext1 : ∀ t, (next t).1 ∉ ⋃ i ∈ t, v i := fun t ↦ (hvnf t).choose_spec
  have hnext2 : ∀ t, (next t).1 ∈ v (next t).2 := fun t ↦ (hcov _).choose_spec
  let T : ℕ → Finset ι := fun n ↦ Nat.rec ∅ (fun _ t ↦ insert (next t).2 t) n
  let x : ℕ → S := fun n ↦ (next (T n)).1
  let b : ℕ → ι := fun n ↦ (next (T n)).2
  have hxb : ∀ n, x n ∈ v (b n) := fun n ↦ hnext2 _
  have hT : ∀ m n, m < n → b m ∈ T n := by
    intro m n hmn
    induction n with
    | zero => omega
    | succ n ih =>
      change b m ∈ insert (next (T n)).2 (T n)
      rcases Nat.lt_succ_iff_lt_or_eq.1 hmn with h | rfl
      · exact Finset.mem_insert_of_mem (ih h)
      · exact Finset.mem_insert_self _ _
  have hxnot : ∀ m n, m < n → x n ∉ v (b m) := fun m n hmn hx ↦
    hnext1 (T n) (mem_biUnion (hT m n hmn) hx)
  have hb : Function.Injective b := by
    intro m n hmn
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact hxnot m n h (hmn ▸ hxb n)
    · exact hxnot n m h (hmn.symm ▸ hxb m)
  have hx : Function.Injective fun n ↦ (x n : X) := by
    intro m n hmn
    have hmn' : x m = x n := Subtype.ext hmn
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact hxnot m n h (hmn' ▸ hxb m)
    · exact hxnot n m h (hmn'.symm ▸ hxb n)
  refine hns ⟨⟨fun n ↦ (x n : X), p, hx, ?_⟩⟩
  rw [(nhds_basis_opens p).tendsto_right_iff]
  rintro W ⟨hpW, hWo⟩
  let C : Set S := (↑) ⁻¹' (K ∩ Wᶜ)
  have hC : IsCompact C := by
    rw [Subtype.isCompact_iff]
    have : (↑) '' C = K ∩ Wᶜ := by
      rw [Subtype.image_preimage_coe]
      ext y
      simp only [mem_inter_iff, mem_compl_iff, hSdef, Set.mem_sdiff, mem_singleton_iff]
      constructor
      · rintro ⟨⟨hyK, -⟩, hy⟩
        exact hy
      · rintro ⟨hyK, hyW⟩
        exact ⟨⟨hyK, fun h ↦ hyW (h ▸ hpW)⟩, hyK, hyW⟩
    rw [this]
    exact hK.inter_right hWo.isClosed_compl
  have hfin := hvlf.finite_nonempty_inter_compact hC
  have hev : ∀ᶠ n in atTop, b n ∉ {i | (v i ∩ C).Nonempty} := by
    rw [← Nat.cofinite_eq_atTop]
    exact (hfin.preimage hb.injOn).eventually_cofinite_notMem
  filter_upwards [hev] with n hn
  by_contra hnW
  exact hn ⟨x n, hxb n, (x n).property.1, hnW⟩

/-- In a hereditarily paracompact space with no injective convergent sequence, removing finitely
many points from a compact set leaves a compact set. -/
theorem isCompact_diff_finite_of_hereditarilyParacompact
    (hpc : ∀ S : Set X, ParacompactSpace S) (hns : ¬HasNontrivialConvergentSequence X)
    {K : Set X} (hK : IsCompact K) {F : Set X} (hF : F.Finite) : IsCompact (K \ F) := by
  induction F, hF using Set.Finite.induction_on with
  | empty => simpa using hK
  | @insert a F _ _ ih =>
    rw [insert_eq, union_comm, ← sdiff_sdiff]
    exact isCompact_diff_singleton_of_hereditarilyParacompact hpc hns ih a

/-- In a hereditarily paracompact space with no injective convergent sequence, every compact set
is finite. -/
theorem finite_of_isCompact_of_hereditarilyParacompact
    (hpc : ∀ S : Set X, ParacompactSpace S) (hns : ¬HasNontrivialConvergentSequence X)
    {K : Set X} (hK : IsCompact K) : K.Finite := by
  by_contra hKi
  let 𝒮 : Set (Set X) := {C | IsClosed C ∧ (C ∩ K).Infinite}
  have huniv : univ ∈ 𝒮 := ⟨isClosed_univ, by simpa using hKi⟩
  obtain ⟨M, -, hM⟩ := zorn_superset_nonempty 𝒮 (fun c hc hch hne ↦ by
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun s hs ↦ (hc hs).1, ?_⟩, fun s hs ↦ sInter_subset_of_mem hs⟩
    intro hfin
    have hK' := isCompact_diff_finite_of_hereditarilyParacompact hpc hns hK hfin
    have : Nonempty c := hne.to_subtype
    obtain ⟨⟨i, hi⟩, hdis⟩ := hK'.elim_directed_family_closed (fun s : c ↦ (s : Set X))
      (fun s ↦ (hc s.property).1) (by
        rw [disjoint_iff_inter_eq_empty, eq_empty_iff_forall_notMem]
        rintro y ⟨⟨hyK, hyF⟩, hy⟩
        exact hyF ⟨by simpa [sInter_eq_iInter] using hy, hyK⟩)
      (fun a b ↦ (hch.total a.property b.property).elim (fun h ↦ ⟨a, subset_rfl, h⟩)
        (fun h ↦ ⟨b, h, subset_rfl⟩))
    obtain ⟨y, hy⟩ := ((hc hi).2.sdiff hfin).nonempty
    exact hdis.ne_of_mem ⟨hy.1.2, hy.2⟩ hy.1.1 rfl) univ huniv
  obtain ⟨hMc, hMi⟩ := hM.prop
  obtain ⟨p, hp⟩ := hMi.nonempty
  let f := hMi.natEmbedding
  refine hns ⟨⟨fun n ↦ (f n : X), p, fun m n h ↦ f.injective (Subtype.ext h), ?_⟩⟩
  rw [(nhds_basis_opens p).tendsto_right_iff]
  rintro W ⟨hpW, hWo⟩
  have hfin : ((M ∩ Wᶜ) ∩ K).Finite := by
    by_contra h
    have := hM.2 ⟨hMc.inter hWo.isClosed_compl, h⟩ inter_subset_left hp.1
    exact this.2 hpW
  have hev : ∀ᶠ n in atTop, (f n : X) ∉ (M ∩ Wᶜ) ∩ K := by
    rw [← Nat.cofinite_eq_atTop]
    exact (hfin.preimage (Subtype.val_injective.comp f.injective).injOn).eventually_cofinite_notMem
  filter_upwards [hev] with n hn
  by_contra hnW
  exact hn ⟨⟨(f n).property.1, hnW⟩, (f n).property.2⟩

end TopologyByExample.HereditarilyParacompactCompactSets

end
end _Consolidated_002
