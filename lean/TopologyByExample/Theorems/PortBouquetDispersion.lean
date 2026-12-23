/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PortBouquetTransfers
public import TopologyByExample.Theorems.SharpBouquetCovering

/-!
# Dispersion points and sequences in bouquets along ports

A bouquet of copies of a connected space `Y` along ports is formed over a base `B`. If one of the
shared ports is a dispersion point of `Y`, then the resulting point of the bouquet is a dispersion
point, whenever the base is totally disconnected. We also collect the properties of the sharp
bouquet that need no countability assumption on `Y`: metacompactness, sequential discreteness, and
the countability of the index of a Lindelöf bouquet.

## Main results

* `TopologyByExample.SharpBouquet.hasDispersionPoint`,
  `TopologyByExample.PortBouquet.hasDispersionPoint`: the shared dispersion point.
* `TopologyByExample.SharpBouquet.metacompactSpace_iff'`, `countablyMetacompactSpace_iff'`:
  metacompactness and countable metacompactness are those of the base.
* `TopologyByExample.SharpBouquet.sequentiallyDiscreteSpace_iff`: sequential discreteness.
* `TopologyByExample.SharpBouquet.countable_of_lindelofSpace`,
  `TopologyByExample.SharpBouquet.countable_of_ccc`: small chains and covers force a countable base.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

namespace SharpBouquet

open PortBouquet (Other)

variable {Y : Type} {P : Set Y} (B : Type*) (p₀ : P) (p₁ : Other p₀) (loose : Bool)
variable [TopologicalSpace Y] [TopologicalSpace B]

omit [TopologicalSpace Y] [TopologicalSpace B] in
private theorem ports_injective {q r : Other p₀} (h : q.point = r.point) : q = r := by
  cases q
  cases r
  cases h
  rfl

/-- A nonempty bouquet of copies of a connected space is connected. -/
theorem preconnectedSpace [Nonempty B] [PreconnectedSpace Y] :
    PreconnectedSpace (Space B p₀ p₁ loose) := by
  constructor
  have hcov : (univ : Set (Space B p₀ p₁ loose)) = ⋃ b, range (copy B p₀ p₁ loose b) :=
    (eq_univ_of_forall fun x ↦ by
      obtain ⟨b, y, rfl⟩ := exists_copy B p₀ p₁ loose x
      exact mem_iUnion.mpr ⟨b, mem_range_self _⟩).symm
  rw [hcov]
  exact isPreconnected_iUnion
    ⟨shared B p₀ p₁ loose p₁, mem_iInter.mpr fun b ↦ ⟨_, copy_shared B p₀ p₁ loose b p₁⟩⟩
    (fun b ↦ isPreconnected_range (continuous_copy B p₀ p₁ loose b))

/-- If a shared port is a dispersion point of the model, then without this port the bouquet over a
totally disconnected base is totally disconnected. -/
theorem isTotallyDisconnected_compl_shared [TotallyDisconnectedSpace B]
    (hP : ∀ s ⊆ P, IsClosed s) (q : Other p₀)
    (hq : IsTotallyDisconnected ({q.point.val}ᶜ : Set Y)) :
    IsTotallyDisconnected ({shared B p₀ p₁ loose q}ᶜ : Set (Space B p₀ p₁ loose)) := by
  intro C hC hc x hx y hy
  have hs : (project B p₀ p₁ loose '' C).Subsingleton := by
    refine hq _ ?_ (hc.image _ (continuous_project B p₀ p₁ loose).continuousOn)
    rintro _ ⟨z, hz, rfl⟩ h
    exact hC hz (eq_shared_of_project_eq B p₀ p₁ loose q h)
  exact isTotallyDisconnected_fiber B p₀ p₁ loose hP (project B p₀ p₁ loose x) C
    (fun z hz ↦ hs (mem_image_of_mem _ hz) (mem_image_of_mem _ hx)) hc hx hy

/-- A shared dispersion point of the model is a dispersion point of the bouquet. -/
theorem hasDispersionPoint [Nonempty B] [TotallyDisconnectedSpace B] [PreconnectedSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) (q : Other p₀)
    (hq : IsTotallyDisconnected ({q.point.val}ᶜ : Set Y)) :
    HasDispersionPoint (Space B p₀ p₁ loose) where
  toPreconnectedSpace := preconnectedSpace B p₀ p₁ loose
  exists_point := ⟨_, isTotallyDisconnected_compl_shared B p₀ p₁ loose hP q hq⟩

/-- A bouquet is metacompact if and only if its base is. No countability is needed. -/
theorem metacompactSpace_iff' [ParacompactSpace Y] [T2Space Y] (hP : ∀ s ⊆ P, IsClosed s) :
    MetacompactSpace (Space B p₀ p₁ loose) ↔ MetacompactSpace B := by
  refine ⟨fun _ ↦ (isClosedEmbedding_base B p₀ p₁ loose hP).metacompactSpace, fun h ↦ ⟨?_⟩⟩
  intro 𝒰 h𝒰 hcov
  have hb (b : B) : ∃ u ∈ 𝒰, ∃ U V, IsOpen U ∧ IsOpen V ∧ p₀.val ∈ U ∧ b ∈ V ∧
      collar B p₀ p₁ loose U V ⊆ u := by
    obtain ⟨u, hu, hbu⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ (base B p₀ p₁ loose b))
    obtain ⟨U, V, hU, hV, hpU, hbV, hUV⟩ := (h𝒰 u hu).2.1 b hbu
    refine ⟨u, hu, U, V, hU, hV, hpU, hbV, ?_⟩
    rintro _ ⟨d, hd, y, hy, rfl⟩
    exact hUV d hd y hy
  choose u hu U V hU hV hpU hbV hUV using hb
  obtain ⟨𝒲, h𝒲o, h𝒲, h𝒲f, h𝒲𝒱⟩ := h.pointFinite_refinement (range V)
    (forall_mem_range.mpr hV) (eq_univ_of_forall fun b ↦ ⟨_, mem_range_self b, hbV b⟩)
  have hw (w : 𝒲) : ∃ b, w.val ⊆ V b := by
    obtain ⟨_, ⟨b, rfl⟩, h⟩ := h𝒲𝒱 _ w.property
    exact ⟨b, h⟩
  choose b hbv using hw
  obtain ⟨F, hFo, hF, hFu, hFp, -⟩ := exists_refinement B p₀ p₁ loose hP
    (u := fun i : 𝒰 ↦ i.val) (fun i ↦ h𝒰 _ i.property) (by rwa [← sUnion_eq_iUnion])
    (W := fun w : 𝒲 ↦ w.val) (fun w ↦ h𝒲o _ w.property) (by rwa [← sUnion_eq_iUnion]) h𝒲f
    (O := fun w ↦ U (b w)) (fun w ↦ hU _) (fun w ↦ hpU _)
    (fun w ↦ ⟨⟨u (b w), hu _⟩, Subset.trans
      (by
        rintro _ ⟨d, hd, y, hy, rfl⟩
        exact ⟨d, hbv w hd, y, hy, rfl⟩) (hUV _)⟩)
  refine ⟨range F, forall_mem_range.mpr hFo, by rwa [sUnion_range], fun x ↦ ?_,
    forall_mem_range.mpr fun k ↦ ?_⟩
  · refine ((hFp x).image fun k ↦ (⟨F k, mem_range_self k⟩ : range F)).subset ?_
    rintro ⟨_, k, rfl⟩ hk
    exact ⟨k, hk, rfl⟩
  · obtain ⟨j, hj⟩ := hFu k
    exact ⟨j, j.property, hj⟩

/-- A countable open cover of a countably metacompact space has a point-finite open refinement
with the same index set. -/
private theorem exists_precise {X : Type*} [TopologicalSpace X] [CountablyMetacompactSpace X]
    {ι : Type*} [Countable ι] {u : ι → Set X} (hu : ∀ i, IsOpen (u i)) (hc : ⋃ i, u i = univ) :
    ∃ v : ι → Set X, (∀ i, IsOpen (v i)) ∧ (∀ x, ∃ i, x ∈ v i) ∧ (∀ i, v i ⊆ u i) ∧
      ∀ x, {i | x ∈ v i}.Finite := by
  obtain ⟨𝒱, ho, hcov, hf, hr⟩ := CountablyMetacompactSpace.pointFinite_refinement (range u)
    (countable_range u) (forall_mem_range.mpr hu) (by rwa [sUnion_range])
  have hi (v : 𝒱) : ∃ i, v.val ⊆ u i := by
    obtain ⟨_, ⟨i, rfl⟩, h⟩ := hr _ v.property
    exact ⟨i, h⟩
  choose i hi using hi
  refine ⟨fun j ↦ ⋃ (v : 𝒱) (_ : i v = j), v.val,
    fun j ↦ isOpen_iUnion fun v ↦ isOpen_iUnion fun _ ↦ ho _ v.property, fun x ↦ ?_,
    fun j ↦ iUnion₂_subset fun v h ↦ h ▸ hi v, fun x ↦ ?_⟩
  · obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ x)
    exact ⟨i ⟨v, hv⟩, mem_iUnion₂.mpr ⟨⟨v, hv⟩, rfl, hx⟩⟩
  · refine ((hf x).image i).subset fun j hj ↦ ?_
    obtain ⟨v, hv, hx⟩ := mem_iUnion₂.mp hj
    exact ⟨v, hx, hv⟩

/-- A bouquet is countably metacompact if and only if its base is. No countability of the model is
needed. -/
theorem countablyMetacompactSpace_iff' [ParacompactSpace Y] [T2Space Y]
    (hP : ∀ s ⊆ P, IsClosed s) :
    CountablyMetacompactSpace (Space B p₀ p₁ loose) ↔ CountablyMetacompactSpace B := by
  refine ⟨fun _ ↦ (isClosedEmbedding_base B p₀ p₁ loose hP).countablyMetacompactSpace,
    fun _ ↦ ⟨fun 𝒰 h𝒰c h𝒰 hcov ↦ ?_⟩⟩
  obtain ⟨E, hEo, hpE, hEclP, hEd⟩ := shrink_port_expansion (P := P) hP
  have hEP (p : P) : E p ∩ P ⊆ {p.val} := fun z ⟨hz, hzP⟩ ↦ hEclP p ⟨subset_closure hz, hzP⟩
  have hEdis {p q : P} {y : Y} (hp : y ∈ E p) (hq : y ∈ E q) : p = q := by
    obtain ⟨U, -, hyU, hU⟩ := hEd y
    exact hU p q ⟨y, hyU, subset_closure hp⟩ ⟨y, hyU, subset_closure hq⟩
  have := h𝒰c.to_subtype
  have hcov' (x : Space B p₀ p₁ loose) : ∃ u : 𝒰, x ∈ u.val := by
    obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ x)
    exact ⟨⟨u, hu⟩, hx⟩
  have hprojo {V : Set Y} (hV : IsOpen V) : IsOpen (project B p₀ p₁ loose ⁻¹' V) :=
    hV.preimage (continuous_project B p₀ p₁ loose)
  obtain ⟨V, hVo, hVc, hVu, hVf⟩ := exists_precise
    (u := fun u : 𝒰 ↦ base B p₀ p₁ loose ⁻¹' u.val)
    (fun u ↦ (h𝒰 _ u.property).preimage (continuous_base B p₀ p₁ loose))
    (eq_univ_of_forall fun b ↦ mem_iUnion.mpr (hcov' _))
  choose k hk using fun q : Other p₀ ↦ hcov' (shared B p₀ p₁ loose q)
  choose W hWo hWc hWu hWf using fun b ↦ exists_precise
    (u := fun u : 𝒰 ↦ copy B p₀ p₁ loose b ⁻¹' u.val)
    (fun u ↦ (h𝒰 _ u.property).preimage (continuous_copy B p₀ p₁ loose b))
    (eq_univ_of_forall fun b ↦ mem_iUnion.mpr (hcov' _))
  let G : 𝒰 ⊕ Other p₀ ⊕ 𝒰 → Set (Space B p₀ p₁ loose) := Sum.elim
    (fun u ↦ collar B p₀ p₁ loose (E p₀) (V u) ∩ u.val)
    (Sum.elim (fun q ↦ project B p₀ p₁ loose ⁻¹' E q.point ∩ (k q).val)
      fun u ↦ ⋃ b, copy B p₀ p₁ loose b '' (W b u ∩ Pᶜ))
  refine ⟨range G, forall_mem_range.mpr ?_, ?_, fun x ↦ ?_, forall_mem_range.mpr ?_⟩
  · rintro (u | q | u)
    · exact (isOpen_collar B p₀ p₁ loose (hEo p₀) (hVo u) (hEP p₀)).inter (h𝒰 _ u.property)
    · exact (hprojo (hEo _)).inter (h𝒰 _ (k q).property)
    · exact isOpen_iUnion fun b ↦ open_copy B p₀ p₁ loose b
        ((hWo b u).inter (hP P Subset.rfl).isOpen_compl) fun _ h ↦ h.2
  · rw [sUnion_range]
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    rcases cases_point B p₀ p₁ loose x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, z, hz, rfl⟩
    · obtain ⟨u, hu⟩ := hVc b
      exact ⟨.inl u, ⟨b, hu, p₀.val, hpE p₀, (copy_base _ _ _ _ _).symm⟩, hVu u hu⟩
    · refine ⟨.inr (.inl q), ?_, hk q⟩
      rw [mem_preimage, project_shared]
      exact hpE _
    · obtain ⟨u, hu⟩ := hWc b z
      exact ⟨.inr (.inr u), mem_iUnion.mpr ⟨b, z, ⟨hu, hz⟩, rfl⟩⟩
  · have hfin : {j | x ∈ G j}.Finite := by
      have h₂ : {q : Other p₀ | project B p₀ p₁ loose x ∈ E q.point}.Subsingleton :=
        fun q hq r hr ↦ ports_injective _ (hEdis hq hr)
      rcases cases_point B p₀ p₁ loose x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, z, hz, rfl⟩
      · refine ((hVf b).image Sum.inl).union
          (h₂.finite.image (Sum.inr ∘ Sum.inl)) |>.subset ?_
        rintro (u | q | u) hj
        · refine Or.inl ⟨u, ?_, rfl⟩
          have := hj.1
          rw [← copy_base, mem_collar_iff B p₀ p₁ loose (hEP p₀)] at this
          exact this.1
        · exact Or.inr ⟨q, hj.1, rfl⟩
        · obtain ⟨d, y, hy, he⟩ := mem_iUnion.mp hj
          exact (hy.2 (((copy_eq_base_iff B p₀ p₁ loose).mp he).2 ▸ p₀.property)).elim
      · refine (h₂.finite.image (Sum.inr ∘ Sum.inl)).subset ?_
        rintro (u | r | u) hj
        · obtain ⟨d, -, y, hy, he⟩ := hj.1
          have hyq := (copy_eq_shared_iff B p₀ p₁ loose).mp he.symm
          exact (q.ne (Subtype.ext (hyq.symm.trans (hEP p₀ ⟨hy, hyq ▸ q.point.property⟩)))).elim
        · exact ⟨r, hj.1, rfl⟩
        · obtain ⟨d, y, hy, he⟩ := mem_iUnion.mp hj
          exact (hy.2 ((copy_eq_shared_iff B p₀ p₁ loose).mp he ▸ q.point.property)).elim
      · refine (((hVf b).image Sum.inl).union
          ((h₂.finite.image (Sum.inr ∘ Sum.inl)).union
            ((hWf b z).image (Sum.inr ∘ Sum.inr)))).subset ?_
        rintro (u | r | u) hj
        · exact Or.inl ⟨u, ((mem_collar_iff B p₀ p₁ loose (hEP p₀)).mp hj.1).1, rfl⟩
        · exact Or.inr (Or.inl ⟨r, hj.1, rfl⟩)
        · obtain ⟨d, y, hy, he⟩ := mem_iUnion.mp hj
          obtain ⟨rfl, rfl⟩ := sameCopy B p₀ p₁ loose he hy.2
          exact Or.inr (Or.inr ⟨u, hy.1, rfl⟩)
    refine (hfin.image fun j ↦ (⟨G j, mem_range_self j⟩ : range G)).subset ?_
    rintro ⟨_, j, rfl⟩ hj
    exact ⟨j, hj, rfl⟩
  · rintro (u | q | u)
    · exact ⟨u, u.property, inter_subset_right⟩
    · exact ⟨k q, (k q).property, inter_subset_right⟩
    · exact ⟨u, u.property, iUnion_subset fun b ↦
        image_subset_iff.mpr fun y hy ↦ hWu b u hy.1⟩

/-- A bouquet of copies of a sequentially discrete space is sequentially discrete if and only if
its base is. -/
theorem sequentiallyDiscreteSpace_iff [SequentiallyDiscreteSpace Y] (hP : ∀ s ⊆ P, IsClosed s) :
    SequentiallyDiscreteSpace (Space B p₀ p₁ loose) ↔ SequentiallyDiscreteSpace B := by
  have he := (isClosedEmbedding_base B p₀ p₁ loose hP).isEmbedding
  refine ⟨fun h ↦ ⟨fun u x hu ↦ ?_⟩, fun h ↦ ⟨fun u x hu ↦ ?_⟩⟩
  · exact (h.eventually_eq_of_tendsto _ _ ((he.continuous.tendsto x).comp hu)).mono
      fun _ e ↦ he.injective e
  have hp := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
    (((continuous_project B p₀ p₁ loose).tendsto x).comp hu)
  rcases cases_point B p₀ p₁ loose x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, z, hz, rfl⟩
  · have hr : ∀ᶠ n in atTop, ∃ d, u n = base B p₀ p₁ loose d := hp.mono fun n hn ↦ by
      rw [comp_apply, project_base] at hn
      rcases cases_point B p₀ p₁ loose (u n) with ⟨d, hd⟩ | ⟨q, hq⟩ | ⟨d, y, hy, hd⟩
      · exact ⟨d, hd⟩
      · rw [hq, project_shared] at hn
        exact (q.ne (Subtype.ext hn)).elim
      · rw [hd, project_copy] at hn
        exact (hy (hn ▸ p₀.property)).elim
    let v (n : ℕ) : B := open scoped Classical in
      if h : ∃ d, u n = base B p₀ p₁ loose d then h.choose else b
    have hv : ∀ᶠ n in atTop, u n = base B p₀ p₁ loose (v n) := hr.mono fun n hn ↦ by
      simp only [v, dite_eq_left hn]
      exact hn.choose_spec
    have hvb : Tendsto v atTop (𝓝 b) :=
      he.tendsto_nhds_iff.mpr (hu.congr' hv)
    filter_upwards [hv, h.eventually_eq_of_tendsto v b hvb] with n h₁ h₂
    rw [h₁, h₂]
  · exact hp.mono fun n hn ↦ eq_shared_of_project_eq B p₀ p₁ loose q
      (hn.trans (project_shared B p₀ p₁ loose q))
  · have ho := open_copy B p₀ p₁ loose b (hP P Subset.rfl).isOpen_compl fun _ h ↦ h
    filter_upwards [hp, hu.eventually_mem (ho.mem_nhds ⟨z, hz, rfl⟩)] with n h₁ ⟨y, _, h₂⟩
    rw [comp_apply, ← h₂, project_copy, project_copy] at h₁
    rw [← h₂, h₁]

/-- If the bouquet satisfies the countable chain condition, then its base is countable. -/
theorem countable_of_ccc (hP : IsClosed P) (hPne : (Pᶜ).Nonempty)
    (h : ∀ S : Set (Set (Space B p₀ p₁ loose)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : Countable B := by
  obtain ⟨z, hz⟩ := hPne
  let f (b : B) : Set (Space B p₀ p₁ loose) := copy B p₀ p₁ loose b '' Pᶜ
  have hd {b d : B} {x : Space B p₀ p₁ loose} (hb : x ∈ f b) (hd : x ∈ f d) : b = d := by
    obtain ⟨y, hy, rfl⟩ := hb
    obtain ⟨w, -, hw⟩ := hd
    exact (sameCopy B p₀ p₁ loose hw.symm hy).1
  have hc := h (range f) (forall_mem_range.mpr fun b ↦
    ⟨open_copy B p₀ p₁ loose b hP.isOpen_compl fun _ h ↦ h, _, z, hz, rfl⟩) (by
      rintro _ ⟨b, rfl⟩ _ ⟨d, rfl⟩ hne
      exact disjoint_left.mpr fun x hx hy ↦ hne (congrArg f (hd hx hy)))
  have hf : Injective f := fun b d hbd ↦
    hd (x := copy B p₀ p₁ loose b z) ⟨z, hz, rfl⟩ (hbd ▸ ⟨z, hz, rfl⟩)
  have := hc.to_subtype
  exact (rangeFactorization_injective.mpr hf).countable

/-- If the bouquet is a Lindelöf space, then its base is countable. -/
theorem countable_of_lindelofSpace [T1Space Y] (hP : IsClosed P) (hPne : (Pᶜ).Nonempty)
    [LindelofSpace (Space B p₀ p₁ loose)] : Countable B := by
  obtain ⟨z, hz⟩ := hPne
  let s : Set (Space B p₀ p₁ loose) := project B p₀ p₁ loose ⁻¹' {z}
  have hs : IsClosed s := isClosed_singleton.preimage (continuous_project B p₀ p₁ loose)
  let f (b : B) : s := ⟨copy B p₀ p₁ loose b z, project_copy B p₀ p₁ loose b z⟩
  have hf : Injective f := fun b d h ↦
    (sameCopy B p₀ p₁ loose (congrArg Subtype.val h) hz).1
  have : LindelofSpace s := isLindelof_iff_lindelofSpace.mp hs.isLindelof
  have : DiscreteTopology s := discreteTopology_iff_isOpen_singleton.mpr fun ⟨x, hx⟩ ↦ by
    obtain ⟨b, y, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hy, rfl⟩ := cases_point B p₀ p₁ loose x
    · exact (hz ((project_base B p₀ p₁ loose _).symm.trans hx ▸ p₀.property)).elim
    · exact (hz ((project_shared B p₀ p₁ loose q).symm.trans hx ▸ q.point.property)).elim
    · have ho := open_copy B p₀ p₁ loose b hP.isOpen_compl fun _ h ↦ h
      convert ho.preimage (continuous_subtypeVal (p := (· ∈ s)))
      ext ⟨w, hw⟩
      refine ⟨fun h ↦ h ▸ ⟨y, hy, rfl⟩, fun ⟨v, hv, h⟩ ↦ Subtype.ext ?_⟩
      have h₁ : v = z := by rw [← project_copy B p₀ p₁ loose b v, h]; exact hw
      have h₂ : y = z := (project_copy B p₀ p₁ loose b y).symm.trans hx
      exact h.symm.trans (congrArg (copy B p₀ p₁ loose b) (h₁.trans h₂.symm))
  have : Countable s := countable_of_Lindelof_of_discrete
  exact hf.countable

/-- A bouquet of copies of a separable space over a countable base is separable. -/
theorem separableSpace [Countable B] [Nonempty B] [SeparableSpace Y] :
    SeparableSpace (Space B p₀ p₁ loose) := by
  have : Nonempty Y := ⟨p₀.val⟩
  refine ⟨⋃ b, copy B p₀ p₁ loose b '' denseSeq Y '' univ, ?_, fun x ↦ ?_⟩
  · exact countable_iUnion fun b ↦ (countable_univ.image _).image _
  · obtain ⟨b, y, rfl⟩ := exists_copy B p₀ p₁ loose x
    refine closure_mono (subset_iUnion _ b) (image_closure_subset_closure_image
      (continuous_copy B p₀ p₁ loose b) ⟨y, ?_, rfl⟩)
    rw [image_univ]
    exact denseRange_denseSeq Y y

/-- A bouquet of copies of a Lindelöf space over a countable base is a Lindelöf space. -/
theorem lindelofSpace [Countable B] [Nonempty B] [LindelofSpace Y] :
    LindelofSpace (Space B p₀ p₁ loose) := by
  refine ⟨?_⟩
  rw [show (univ : Set (Space B p₀ p₁ loose)) = ⋃ b, range (copy B p₀ p₁ loose b) from
    (eq_univ_of_forall fun x ↦ by
      obtain ⟨b, y, rfl⟩ := exists_copy B p₀ p₁ loose x
      exact mem_iUnion.mpr ⟨b, mem_range_self _⟩).symm]
  exact isLindelof_iUnion fun b ↦ isLindelof_range (continuous_copy B p₀ p₁ loose b)

end SharpBouquet

namespace PortBouquet

variable {Y : Type} {P : Set Y} (B : Type*) (p : P) [TopologicalSpace Y] [TopologicalSpace B]

/-- A shared dispersion point of the model is a dispersion point of the bouquet with the final
topology. -/
theorem hasDispersionPoint [Nonempty B] [TotallyDisconnectedSpace B] [PreconnectedSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) (q : Other p)
    (hq : IsTotallyDisconnected ({q.point.val}ᶜ : Set Y)) :
    HasDispersionPoint (Space B p) where
  isPreconnected_univ := by
    have hcov : (univ : Set (Space B p)) = ⋃ b, range (copy B p b) :=
      (eq_univ_of_forall fun x ↦ by
        obtain ⟨b, y, h⟩ := SharpBouquet.exists_copy B p q false (toSharp B p q x)
        have h' := (congrArg SharpBouquet.Space.val h).trans (toSharp_val B p q x)
        exact mem_iUnion.mpr ⟨b, y, h'⟩).symm
    rw [hcov]
    exact isPreconnected_iUnion ⟨shared B p q, mem_iInter.mpr fun b ↦ ⟨_, copy_shared B p b q⟩⟩
      (fun b ↦ isPreconnected_range (PortAdjunction.continuous_copy b))
  exists_point := by
    refine ⟨shared B p q, fun C hC hc x hx y hy ↦ injective_toSharp B p q ?_⟩
    refine SharpBouquet.isTotallyDisconnected_compl_shared B p q false hP q hq
      (toSharp B p q '' C) ?_ (hc.image _ (continuous_toSharp B p q).continuousOn)
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
    rintro _ ⟨z, hz, rfl⟩ h
    have h' := (toSharp_val B p q z).symm.trans
      (congrArg SharpBouquet.Space.val (mem_singleton_iff.mp h))
    exact hC hz h'

end PortBouquet

end TopologyByExample
