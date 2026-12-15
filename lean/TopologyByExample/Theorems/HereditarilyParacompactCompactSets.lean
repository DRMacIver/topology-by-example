/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties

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
