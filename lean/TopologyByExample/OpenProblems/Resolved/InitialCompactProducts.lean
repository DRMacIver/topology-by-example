/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Topology.Compactification.StoneCech
import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal

/-!
# Testing productivity of initial compactness on spaces of ultrafilters

For each infinite cardinal κ, productivity of initial κ-compactness on regular T₁
spaces implies productivity without any separation assumption. For a net in a product,
replace each factor by the space of ultrafilters on the index set along which that
coordinate has a limit. This is a subspace of a compact Hausdorff space. The key
observation is that it inherits initial κ-compactness from the original factor.
A cluster point of the diagonal net of principal ultrafilters then gives one
ultrafilter along which every original coordinate converges.

We also prove the sufficient direction of R. M. Stephenson and J. E. Vaughan,
*Products of initially m-compact spaces* (1974), Theorem 1.1, extending earlier work
of Saks and Stephenson for regular factors.
At a singular strong limit, products preserve initial compactness. Smaller covers use convergence
along every ultrafilter on a small index set, and singularity reduces the remaining
covers to smaller ones. This identifies the two questions about the converse in
the *Handbook of Set-Theoretic Topology*, Chapter 13, Question 6.18, and Pearl's
*Problems from Topology Proceedings*, C37.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

open Set Filter Topology Cardinal
open TopologyByExample.OpenProblems.PearlTopologyProceedings1

namespace TopologyByExample.OpenProblems.Resolved.InitialCompactProducts

variable {κ : Cardinal.{0}} {X : Type} [TopologicalSpace X]

/-- The two surveys use different conventions for trivial covers. -/
private theorem cover_iff :
    EncyclopediaAndHandbook.IsInitiallyKappaCompact κ X ↔ IsInitiallyKappaCompact X κ := by
  classical
  constructor
  · intro h 𝒰 ho hc hm
    by_cases hu : Set.univ ∈ 𝒰
    · exact ⟨{Set.univ}, by simpa using hu, by simp⟩
    rcases 𝒰.eq_empty_or_nonempty with he | hn
    · exact ⟨∅, by simp, by simpa [he] using hc⟩
    have hcov (x : X) : ∃ U ∈ 𝒰, x ∈ U := mem_sUnion.mp (hc ▸ mem_univ x)
    obtain ⟨F, hf, hfin, hF⟩ := h 𝒰 ⟨⟨hn, hcov, hu⟩, ho⟩ hm
    refine ⟨hfin.toFinset, fun U hU ↦ hf (hfin.mem_toFinset.mp hU), ?_⟩
    simpa only [hfin.mem_toFinset, sUnion_eq_biUnion] using hF
  · intro h 𝒰 ho hm
    obtain ⟨F, hf, hF⟩ := h 𝒰 ho.isOpen
      (eq_univ_of_forall fun x ↦ mem_sUnion.mpr (ho.covers x)) hm
    refine ⟨F, hf, F.finite_toSet, ?_⟩
    simpa only [sUnion_eq_biUnion, Finset.mem_coe] using hF

/-- Small filter bases suffice to find a cluster point. -/
private theorem cluster {ι : Type} {P : ι → Prop} {S : ι → Set X}
    {l : Filter X} [l.NeBot] (hb : l.HasBasis P S)
    (hx : IsInitiallyKappaCompact X κ) (hi : #ι ≤ κ) :
    ∃ x, ClusterPt x l := by
  by_contra! hn
  let 𝒰 := range fun i : Subtype P ↦ (closure (S i.val))ᶜ
  have hc : ⋃₀ 𝒰 = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    have h := mt hb.clusterPt_iff_forall_mem_closure.mpr (hn x)
    push Not at h
    obtain ⟨i, hi', hxi⟩ := h
    exact mem_sUnion.mpr ⟨_, ⟨⟨i, hi'⟩, rfl⟩, hxi⟩
  obtain ⟨F, hf, hF⟩ := hx 𝒰 (by
    rintro _ ⟨i, rfl⟩
    exact isClosed_closure.isOpen_compl) hc
    (mk_range_le.trans ((mk_subtype_le _).trans hi))
  have hmem : ∀ U ∈ F, Uᶜ ∈ l := by
    intro U hU
    obtain ⟨i, rfl⟩ := hf U hU
    rw [compl_compl]
    exact mem_of_superset (hb.mem_of_mem i.property) subset_closure
  obtain ⟨x, hx'⟩ := Filter.nonempty_of_mem ((biInter_finset_mem F).mpr hmem)
  obtain ⟨U, hU, hxU⟩ := mem_iUnion₂.mp (show x ∈ ⋃ U ∈ F, U from hF ▸ mem_univ x)
  exact mem_iInter₂.mp hx' U hU hxU

private theorem net_limit {ι : Type} (hk : ℵ₀ ≤ κ) (hx : IsInitiallyKappaCompact X κ)
    (hi : #ι ≤ κ) (x : Finset ι → X) :
    ∃ (z : X) (p : Ultrafilter (Finset ι)),
      (p : Filter (Finset ι)) ≤ atTop ∧ Tendsto x p (𝓝 z) := by
  have h : #(Finset ι) ≤ κ := by
    cases finite_or_infinite ι with
    | inl hfin => exact (lt_aleph0_of_finite _).le.trans hk
    | inr hinf => exact (mk_finset_of_infinite _).trans_le hi
  obtain ⟨z, hz⟩ := cluster (atTop_basis.map x) hx h
  exact ⟨z, mapClusterPt_iff_ultrafilter.mp hz⟩

/-- Choose a point missed by each finite subfamily, then pass to an ultrafilter limit. -/
private theorem finite_cover {ι : Type} (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i)
    (h : ∀ x : Finset ι → X, ∃ (z : X) (p : Ultrafilter (Finset ι)),
      (p : Filter (Finset ι)) ≤ atTop ∧ Tendsto x p (𝓝 z)) :
    ∃ F : Finset ι, ∀ x, ∃ i ∈ F, x ∈ U i := by
  classical
  by_contra! hn
  choose x hx using hn
  obtain ⟨z, p, hp, hz⟩ := h x
  obtain ⟨i, hi⟩ := hc z
  have he : ∀ᶠ F in (p : Filter (Finset ι)), ({i} : Finset ι) ≤ F :=
    (eventually_ge_atTop _).filter_mono hp
  obtain ⟨F, hF, hFx⟩ := (he.and (hz.eventually ((ho i).mem_nhds hi))).exists
  exact hx F i (hF (Finset.mem_singleton_self _)) hFx

omit [TopologicalSpace X] in
private theorem subcover {𝒰 : Set (Set X)}
    (h : ∃ F : Finset 𝒰, ∀ x, ∃ i ∈ F, x ∈ i.val) :
    ∃ F : Finset (Set X), (∀ U ∈ F, U ∈ 𝒰) ∧ (⋃ U ∈ F, U) = Set.univ := by
  classical
  obtain ⟨F, hF⟩ := h
  refine ⟨F.image Subtype.val, ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · intro U hU
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hU
    exact i.property
  · obtain ⟨i, hi, hx⟩ := hF x
    exact mem_iUnion₂.mpr ⟨i.val, Finset.mem_image_of_mem _ hi, hx⟩

private theorem of_nets (h : ∀ (ι : Type), #ι ≤ κ → ∀ x : Finset ι → X,
    ∃ (z : X) (p : Ultrafilter (Finset ι)), (p : Filter (Finset ι)) ≤ atTop ∧ Tendsto x p (𝓝 z)) :
    IsInitiallyKappaCompact X κ := by
  intro 𝒰 ho hc hm
  refine subcover (finite_cover (fun i : 𝒰 ↦ i.val) (fun i ↦ ho _ i.property) ?_ (h 𝒰 hm))
  intro x
  obtain ⟨U, hU, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ 𝒰 from hc ▸ mem_univ x)
  exact ⟨⟨U, hU⟩, hx⟩

/-- The subspace of ultrafilters along which a given map has a limit. -/
private abbrev good {D : Type} (f : D → X) :=
  {p : Ultrafilter D // ∃ x, Tendsto f p (𝓝 x)}

private theorem good_compact {D : Type} (hk : ℵ₀ ≤ κ)
    (hx : IsInitiallyKappaCompact X κ) (f : D → X) :
    IsInitiallyKappaCompact (good f) κ := by
  apply of_nets
  intro ι hi u
  choose x hx' using fun F ↦ (u F).property
  obtain ⟨z, p, hp, hz⟩ := net_limit hk hx hi x
  let v : Finset ι → Ultrafilter D := fun F ↦ (u F).val
  let q := (p.map v).lim
  have hq : Tendsto v p (𝓝 q) := (p.map v).le_nhds_lim
  have hf : Tendsto f q (𝓝 z) := by
    intro W hW
    obtain ⟨V, hVW, hV, hzV⟩ := mem_nhds_iff.mp hW
    have hh : f ⁻¹' V ∈ q := by
      apply (ultrafilter_isClosed_basic (f ⁻¹' V)).mem_of_tendsto hq
      filter_upwards [hz.eventually (hV.mem_nhds hzV)] with F hF
      exact hx' F (hV.mem_nhds hF)
    exact mem_of_superset hh (preimage_mono hVW)
  exact ⟨⟨q, z, hf⟩, p, hp, tendsto_subtype_rng.mpr hq⟩

/-- Initial compactness of all products of regular T₁ factors already suffices. -/
private theorem reflect_product (hk : ℵ₀ ≤ κ)
    (h : ∀ (I : Type) (Y : I → Type) [∀ i, TopologicalSpace (Y i)],
      (∀ i, RegularSpace (Y i) ∧ T1Space (Y i) ∧
        EncyclopediaAndHandbook.IsInitiallyKappaCompact κ (Y i)) →
      EncyclopediaAndHandbook.IsInitiallyKappaCompact κ (∀ i, Y i))
    {I : Type} (Y : I → Type) [∀ i, TopologicalSpace (Y i)]
    (hy : ∀ i, IsInitiallyKappaCompact (Y i) κ) :
    IsInitiallyKappaCompact (∀ i, Y i) κ := by
  apply of_nets
  intro ι hi x
  let f (i : I) (F : Finset ι) := x F i
  have hc := cover_iff.mp (h I (fun i ↦ good (f i))
    (fun i ↦ ⟨inferInstance, inferInstance, cover_iff.mpr (good_compact hk (hy i) (f i))⟩))
  let d (F : Finset ι) (i : I) : good (f i) :=
    ⟨pure F, f i F, by rw [Ultrafilter.coe_pure]; exact tendsto_pure_nhds _ _⟩
  obtain ⟨y, p, hp, hy'⟩ := net_limit hk hc hi d
  have hall (i : I) : ∃ z, Tendsto (f i) p (𝓝 z) := by
    have hq : Tendsto (pure : Finset ι → Ultrafilter (Finset ι)) p (𝓝 (y i).val) :=
      tendsto_subtype_rng.mp (tendsto_pi_nhds.mp hy' i)
    have he : p = (y i).val := tendsto_nhds_unique p.tendsto_pure_self hq
    rw [he]
    exact (y i).property
  choose z hz using hall
  exact ⟨z, p, hp, tendsto_pi_nhds.mpr hz⟩

/-- At a strong limit each ultrafilter on a smaller index set has a small base. -/
private theorem small_limit {D : Type} (hstrong : ∀ μ < κ, (2 : Cardinal.{0}) ^ μ < κ)
    (hx : IsInitiallyKappaCompact X κ) (hd : #D < κ) (p : Ultrafilter D) (f : D → X) :
    ∃ z, Tendsto f p (𝓝 z) := by
  have hs : #(Set D) ≤ κ := by rw [mk_set]; exact (hstrong _ hd).le
  obtain ⟨z, hz⟩ := cluster ((p : Filter D).basis_sets.map f) hx hs
  exact ⟨z, Ultrafilter.clusterPt_iff.mp (show ClusterPt z (p.map f) from hz)⟩

/-- At a singular cardinal an open cover can be grouped into fewer, smaller families. -/
private theorem singular_cover {ι : Type} (hk : ℵ₀ ≤ κ) (hs : κ.ord.cof < κ)
    (hu : ∀ (J : Type), #J < κ → ∀ (V : J → Set X), (∀ j, IsOpen (V j)) →
      (∀ x, ∃ j, x ∈ V j) → ∃ F : Finset J, ∀ x, ∃ j ∈ F, x ∈ V j)
    (hi : #ι ≤ κ) (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ F : Finset ι, ∀ x, ∃ i ∈ F, x ∈ U i := by
  classical
  rcases hi.lt_or_eq with h | h
  · exact hu ι h U ho hc
  have ht : #κ.ord.ToType = κ := by simp
  have : Nonempty κ.ord.ToType := mk_ne_zero_iff.mp
    (ht.trans_ne (aleph0_pos.trans_le hk).ne')
  obtain ⟨e⟩ : Nonempty (κ.ord.ToType ≃ ι) := Cardinal.eq.mp (ht.trans h.symm)
  obtain ⟨s, hcof, hcard⟩ := Order.exists_cof_eq κ.ord.ToType
  rw [Ordinal.cof_toType] at hcard
  let V (j : s) := ⋃ a : Iic j.val, U (e a.val)
  have hv (x : X) : ∃ j, x ∈ V j := by
    obtain ⟨i, hxi⟩ := hc x
    obtain ⟨j, hj, hij⟩ := hcof (e.symm i)
    exact ⟨⟨j, hj⟩, mem_iUnion.mpr ⟨⟨e.symm i, hij⟩, by simpa using hxi⟩⟩
  obtain ⟨F, hF⟩ := hu s (hcard.trans_lt hs) V
    (fun _ ↦ isOpen_iUnion fun _ ↦ ho _) hv
  obtain ⟨b, hb⟩ := (F.finite_toSet.image (fun j : s ↦ j.val)).bddAbove
  have hsmall : #(Iic b) < κ :=
    (mk_Iic_lt b (by rw [ht, Ordinal.type_toType]) (hk.trans ht.symm.le)).trans_eq ht
  have hw (x : X) : ∃ a : Iic b, x ∈ U (e a.val) := by
    obtain ⟨j, hj, hx⟩ := hF x
    obtain ⟨a, ha⟩ := mem_iUnion.mp hx
    exact ⟨⟨a.val, le_trans a.property (hb (mem_image_of_mem _ hj))⟩, ha⟩
  obtain ⟨G, hG⟩ := hu (Iic b) hsmall (fun a ↦ U (e a.val)) (fun _ ↦ ho _) hw
  refine ⟨G.image (fun a ↦ e a.val), fun x ↦ ?_⟩
  obtain ⟨a, ha, hx⟩ := hG x
  exact ⟨_, Finset.mem_image_of_mem _ ha, hx⟩

/-- The singular strong limit implication of Stephenson and Vaughan. -/
private theorem singular_product (hk : ℵ₀ ≤ κ) (hs : κ.ord.cof < κ)
    (hstrong : ∀ μ < κ, (2 : Cardinal.{0}) ^ μ < κ)
    {I : Type} (Y : I → Type) [∀ i, TopologicalSpace (Y i)]
    (hy : ∀ i, IsInitiallyKappaCompact (Y i) κ) :
    IsInitiallyKappaCompact (∀ i, Y i) κ := by
  intro 𝒰 ho hc hm
  refine subcover (singular_cover hk hs ?_ hm (fun i : 𝒰 ↦ i.val)
    (fun i ↦ ho _ i.property) ?_)
  · intro J hJ V hv hcov
    refine finite_cover V hv hcov fun x ↦ ?_
    have hsmall : #(Finset J) < κ := by
      refine lt_of_le_of_lt (mk_le_of_injective (f := fun F : Finset J ↦ (F : Set J))
        Finset.coe_injective) ?_
      rw [mk_set]
      exact hstrong _ hJ
    let p := Ultrafilter.of (atTop : Filter (Finset J))
    choose z hz using fun i ↦ small_limit hstrong (hy i) hsmall p (fun F ↦ x F i)
    exact ⟨z, p, Ultrafilter.of_le _, tendsto_pi_nhds.mpr hz⟩
  · intro x
    obtain ⟨U, hU, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ 𝒰 from hc ▸ mem_univ x)
    exact ⟨⟨U, hU⟩, hx⟩

/-- TBE-OP-2108 is equivalent to TBE-OP-0593. -/
public theorem regular_iff_arbitrary :
    EncyclopediaAndHandbook.InitialKappaCompactProductiveOnlySingularStrongLimit ↔
      PearlC37InitialKappaCompactProductiveIffStrongLim := by
  constructor
  · intro h κ hk
    constructor
    · intro hall
      apply h κ hk
      intro I Y t hy
      exact cover_iff.mpr (hall I Y t fun i ↦ cover_iff.mp (hy i).2.2)
    · rintro ⟨hs, hstrong⟩ I Y t hy
      exact singular_product hk hs hstrong Y hy
  · intro h κ hk hr
    apply (h κ hk).mp
    intro I Y t hy
    exact reflect_product hk hr Y hy

end TopologyByExample.OpenProblems.Resolved.InitialCompactProducts
