/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Combs of hairs on a rigid continuum

There is a metrizable rigid space that is not a Baire space.

Let `D` be a rigid, locally connected, connected, separable metrizable space without isolated
points (the rigid dendrite), `r ∈ D`, and `B ⊆ D` countable and dense. Let `X ⊆ D × D` be the
union of the base `D × {r}` and the hairs `{b} × D` for `b ∈ B`.

* The hairs minus the base form a nonempty open subset of `X`, covered by the countably many
  closed sets `{b} × D`, each with dense complement since `B` has no isolated points. So `X` is
  not a Baire space.
* `X` is locally connected exactly at the base points: a small neighbourhood of a point off the
  base projects into the countable set `B`, so its preconnected subsets lie in one hair, while
  any neighbourhood of `(d, r)` contains a union of `U × {r}` and segments `{b} × V`, with `U` and
  `V` connected.
* A homeomorphism therefore preserves the base, and induces a homeomorphism of `D`, which is the
  identity. It maps each hair into a connected set whose first coordinates lie in `B`, hence into
  the same hair, and again induces a homeomorphism of `D`.

The declarations are in the namespace `TopologyByExample.HairyDendrite`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HairyDendrite

variable {D : Type}

/-- The base `D × {r}` together with the hairs `{b} × D` over the points `b ∈ B`. -/
def Comb (B : Set D) (r : D) : Set (D × D) := {p | p.2 = r ∨ p.1 ∈ B}

variable [TopologicalSpace D] (B : Set D) (r : D)

/-- The comb as a space. -/
abbrev X : Type := ↥(Comb B r)

/-- The base point over `d`. -/
def base (d : D) : X B r := ⟨(d, r), Or.inl rfl⟩

/-- The point at height `z` on the hair over `b ∈ B`. -/
def hair {b : D} (hb : b ∈ B) (z : D) : X B r := ⟨(b, z), Or.inr hb⟩

/-- Local connectedness at a point. -/
def LocConnAt {Y : Type} [TopologicalSpace Y] (x : Y) : Prop :=
  ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, V ⊆ U ∧ IsPreconnected V

/-- Local connectedness at a point is preserved by homeomorphisms. -/
theorem locConnAt_map {Y : Type} [TopologicalSpace Y] (h : Y ≃ₜ Y) {x : Y} (hx : LocConnAt x) :
    LocConnAt (h x) := by
  intro U hU
  have hU' : h ⁻¹' U ∈ 𝓝 x := h.continuous.continuousAt.preimage_mem_nhds hU
  obtain ⟨V, hV, hVU, hVc⟩ := hx _ hU'
  exact ⟨h '' V, h.isOpenMap.image_mem_nhds hV, by rintro _ ⟨y, hy, rfl⟩; exact hVU hy,
    hVc.image _ h.continuous.continuousOn⟩

/-- In a rigid space, a continuous map with a continuous inverse is the identity. -/
theorem eq_of_homeomorph [TopologyByExample.RigidSpace D] {g g' : D → D} (hg : Continuous g)
    (hg' : Continuous g') (h1 : ∀ d, g' (g d) = d) (h2 : ∀ d, g (g' d) = d) (d : D) :
    g d = d := by
  let e : D ≃ₜ D :=
    { toFun := g, invFun := g', left_inv := h1, right_inv := h2, continuous_toFun := hg,
      continuous_invFun := hg' }
  have he := TopologyByExample.RigidSpace.out e
  exact DFunLike.congr_fun he d

variable {B r}

/-- Points of `B` other than `b` come close to any point, at any height. -/
theorem exists_near [T1Space D] (hB : Dense B) (hiso : ∀ x : D, ¬IsOpen ({x} : Set D)) (q : X B r)
    {V : Set (X B r)} (hV : V ∈ 𝓝 q) (b : D) :
    ∃ b', ∃ hb' : b' ∈ B, b' ≠ b ∧ hair B r hb' q.val.2 ∈ V := by
  obtain ⟨t, ht, htV⟩ := (mem_nhds_subtype _ q V).1 hV
  have ht' : {d | (d, q.val.2) ∈ t} ∈ 𝓝 q.val.1 :=
    (Continuous.prodMk_left q.val.2).continuousAt.preimage_mem_nhds ht
  have hd : Dense (B ∩ {b}ᶜ) :=
    hB.inter_of_isOpen_right (dense_compl_singleton_iff_not_open.2 (hiso b))
      isOpen_compl_singleton
  obtain ⟨b', hb't, hb'B, hb'b⟩ :=
    mem_closure_iff_nhds.1 (hd.closure_eq ▸ mem_univ q.val.1) _ ht'
  exact ⟨b', hb'B, hb'b, htV hb't⟩

/-- The comb is locally connected at base points. -/
theorem locConnAt_base [LocallyConnectedSpace D] (d : D) : LocConnAt (base B r d) := by
  intro U hU
  obtain ⟨t, ht, htU⟩ := (mem_nhds_subtype _ _ U).1 hU
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 ht
  obtain ⟨u', ⟨hu'o, hdu', hu'c⟩, hu'u⟩ :=
    (LocallyConnectedSpace.open_connected_basis d).mem_iff.1 hu
  obtain ⟨v', ⟨hv'o, hrv', hv'c⟩, hv'v⟩ :=
    (LocallyConnectedSpace.open_connected_basis r).mem_iff.1 hv
  refine ⟨Subtype.val ⁻¹' (u' ×ˢ v'), ?_, ?_, ?_⟩
  · exact (continuous_subtypeVal.isOpen_preimage _ (hu'o.prod hv'o)).mem_nhds ⟨hdu', hrv'⟩
  · intro q hq
    exact htU (huv ⟨hu'u hq.1, hv'v hq.2⟩)
  · rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, image_preimage_eq_inter_range,
      Subtype.range_coe]
    have hrow : IsPreconnected (u' ×ˢ ({r} : Set D)) :=
      hu'c.isPreconnected.prod isPreconnected_singleton
    have hrowsub : u' ×ˢ ({r} : Set D) ⊆ u' ×ˢ v' ∩ Comb B r := fun p hp ↦
      ⟨⟨hp.1, (mem_singleton_iff.1 hp.2) ▸ hrv'⟩, Or.inl hp.2⟩
    refine isPreconnected_of_forall (d, r) fun y hy ↦ ?_
    rcases hy.2 with hyr | hyB
    · refine ⟨_, hrowsub, ⟨hdu', rfl⟩, ⟨hy.1.1, hyr⟩, hrow⟩
    · refine ⟨u' ×ˢ ({r} : Set D) ∪ {y.1} ×ˢ v', union_subset hrowsub ?_, Or.inl ⟨hdu', rfl⟩,
        Or.inr ⟨rfl, hy.1.2⟩, ?_⟩
      · intro p hp
        exact ⟨⟨(mem_singleton_iff.1 hp.1) ▸ hy.1.1, hp.2⟩,
          Or.inr ((mem_singleton_iff.1 hp.1) ▸ hyB)⟩
      · exact hrow.union (y.1, r) ⟨hy.1.1, rfl⟩ ⟨rfl, hrv'⟩
          (isPreconnected_singleton.prod hv'c.isPreconnected)

/-- The comb is not locally connected off the base. -/
theorem not_locConnAt [MetrizableSpace D] (hB : Dense B) (hBc : B.Countable)
    (hiso : ∀ x : D, ¬IsOpen ({x} : Set D)) {q : X B r} (hq : q.val.2 ≠ r) :
    ¬LocConnAt q := by
  intro hlc
  have hU : {p : X B r | p.val.2 ≠ r} ∈ 𝓝 q :=
    (isOpen_compl_singleton.preimage (continuous_snd.comp continuous_subtypeVal)).mem_nhds hq
  obtain ⟨V, hV, hVU, hVc⟩ := hlc _ hU
  obtain ⟨b', hb', hne, hmem⟩ := exists_near hB hiso q hV q.val.1
  have hpc : IsPreconnected ((fun p : X B r ↦ p.val.1) '' V) :=
    hVc.image _ (continuous_fst.comp continuous_subtypeVal).continuousOn
  have hsub : (fun p : X B r ↦ p.val.1) '' V ⊆ B := by
    rintro _ ⟨p, hp, rfl⟩
    exact p.property.resolve_left (hVU hp)
  exact hne (hBc.isTotallyDisconnected _ hsub hpc ⟨_, hmem, rfl⟩
    ⟨q, mem_of_mem_nhds hV, rfl⟩)

/-- The base is the set of points of local connectedness. -/
theorem locConnAt_iff [MetrizableSpace D] [LocallyConnectedSpace D] (hB : Dense B)
    (hBc : B.Countable) (hiso : ∀ x : D, ¬IsOpen ({x} : Set D)) (q : X B r) :
    LocConnAt q ↔ q.val.2 = r := by
  refine ⟨fun h ↦ by_contra fun hq ↦ not_locConnAt hB hBc hiso hq h, fun h ↦ ?_⟩
  have hq : q = base B r q.val.1 := Subtype.ext (Prod.ext rfl h)
  rw [hq]
  exact locConnAt_base _

/-- The comb over a rigid space is rigid. -/
theorem rigidSpace [MetrizableSpace D] [LocallyConnectedSpace D] [PreconnectedSpace D]
    [TopologyByExample.RigidSpace D] (hB : Dense B) (hBc : B.Countable)
    (hiso : ∀ x : D, ¬IsOpen ({x} : Set D)) : TopologyByExample.RigidSpace (X B r) := by
  refine ⟨fun h ↦ ?_⟩
  have hbase : ∀ (k : X B r ≃ₜ X B r) (q : X B r), (k q).val.2 = r ↔ q.val.2 = r := by
    intro k q
    rw [← locConnAt_iff hB hBc hiso, ← locConnAt_iff hB hBc hiso]
    refine ⟨fun hk ↦ ?_, locConnAt_map k⟩
    simpa using locConnAt_map k.symm hk
  have hbase' : ∀ (k : X B r ≃ₜ X B r) (d : D), k (base B r d) = base B r (k (base B r d)).val.1 :=
    fun k d ↦ Subtype.ext (Prod.ext rfl ((hbase k _).2 rfl))
  have hcb : Continuous (base B r) :=
    (continuous_id.prodMk continuous_const).subtype_mk _
  have hg : ∀ d, (h (base B r d)).val.1 = d := by
    refine eq_of_homeomorph
      (continuous_fst.comp (continuous_subtypeVal.comp (h.continuous.comp hcb)))
      (continuous_fst.comp (continuous_subtypeVal.comp (h.symm.continuous.comp hcb)))
      (fun d ↦ ?_) (fun d ↦ ?_)
    · simp only [Function.comp_apply]
      rw [← hbase' h, Homeomorph.symm_apply_apply]
      rfl
    · simp only [Function.comp_apply]
      rw [← hbase' h.symm, Homeomorph.apply_symm_apply]
      rfl
  have hfixb : ∀ d, h (base B r d) = base B r d := fun d ↦ by
    rw [hbase' h, hg]
  have hhair : ∀ (k : X B r ≃ₜ X B r), (∀ d, k (base B r d) = base B r d) →
      ∀ {b : D} (hb : b ∈ B) (z : D), (k (hair B r hb z)).val.1 = b := by
    intro k hk b hb z
    have hch : Continuous (hair B r hb) :=
      (continuous_const.prodMk continuous_id).subtype_mk _
    have hpc : IsPreconnected ((fun p : X B r ↦ p.val.1) '' (k '' range (hair B r hb))) :=
      (isPreconnected_range hch).image _ k.continuous.continuousOn |>.image _
        (continuous_fst.comp continuous_subtypeVal).continuousOn
    have hsub : (fun p : X B r ↦ p.val.1) '' (k '' range (hair B r hb)) ⊆ B := by
      rintro _ ⟨_, ⟨_, ⟨w, rfl⟩, rfl⟩, rfl⟩
      by_cases hw : w = r
      · have : hair B r hb w = base B r b := Subtype.ext (Prod.ext rfl hw)
        rw [this, hk]
        exact hb
      · exact (k (hair B r hb w)).property.resolve_left fun h' ↦ hw ((hbase k _).1 h')
    have hr : hair B r hb r = base B r b := rfl
    refine hBc.isTotallyDisconnected _ hsub hpc ⟨_, ⟨hair B r hb z, mem_range_self z, rfl⟩, rfl⟩
      ⟨_, ⟨hair B r hb r, mem_range_self r, rfl⟩, ?_⟩
    change (k (hair B r hb r)).val.1 = b
    rw [hr, hk]
    rfl
  have hfixb' : ∀ d, h.symm (base B r d) = base B r d := fun d ↦ by
    conv_lhs => rw [← hfixb d]
    exact h.symm_apply_apply _
  have hhairEq : ∀ (k : X B r ≃ₜ X B r), (∀ d, k (base B r d) = base B r d) →
      ∀ {b : D} (hb : b ∈ B) (z : D), k (hair B r hb z) = hair B r hb (k (hair B r hb z)).val.2 :=
    fun k hk b hb z ↦ Subtype.ext (Prod.ext (hhair k hk hb z) rfl)
  have hfixh : ∀ {b : D} (hb : b ∈ B) (z : D), h (hair B r hb z) = hair B r hb z := by
    intro b hb z
    have hch : Continuous (hair B r hb) :=
      (continuous_const.prodMk continuous_id).subtype_mk _
    have hk : ∀ z, (h (hair B r hb z)).val.2 = z := by
      refine eq_of_homeomorph
        (continuous_snd.comp (continuous_subtypeVal.comp (h.continuous.comp hch)))
        (continuous_snd.comp (continuous_subtypeVal.comp (h.symm.continuous.comp hch)))
        (fun d ↦ ?_) (fun d ↦ ?_)
      · simp only [Function.comp_apply]
        rw [← hhairEq h hfixb hb, Homeomorph.symm_apply_apply]
        rfl
      · simp only [Function.comp_apply]
        rw [← hhairEq h.symm hfixb' hb, Homeomorph.apply_symm_apply]
        rfl
    rw [hhairEq h hfixb hb, hk]
  ext q : 1
  change h q = q
  by_cases hq : q.val.2 = r
  · have : q = base B r q.val.1 := Subtype.ext (Prod.ext rfl hq)
    rw [this, hfixb]
  · have hqB : q.val.1 ∈ B := q.property.resolve_left hq
    have : q = hair B r hqB q.val.2 := rfl
    rw [this, hfixh]

/-- The comb is not a Baire space. -/
theorem not_baireSpace [T1Space D] (hB : Dense B) (hBc : B.Countable)
    (hiso : ∀ x : D, ¬IsOpen ({x} : Set D)) : ¬BaireSpace (X B r) := by
  intro _
  have hopen : ∀ b ∈ B, IsOpen {q : X B r | q.val.1 = b}ᶜ := fun b _ ↦
    (isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)).isOpen_compl
  have hdense : ∀ b ∈ B, Dense {q : X B r | q.val.1 = b}ᶜ := by
    intro b _
    refine fun q ↦ mem_closure_iff_nhds.2 fun V hV ↦ ?_
    obtain ⟨b', hb', hne, hmem⟩ := exists_near hB hiso q hV b
    exact ⟨_, hmem, hne⟩
  have hd := dense_biInter_of_isOpen hopen hBc hdense
  have hsub : (⋂ b ∈ B, {q : X B r | q.val.1 = b}ᶜ) ⊆ {q : X B r | q.val.2 = r} := by
    intro q hq
    by_contra hne
    exact (mem_iInter₂.1 hq q.val.1 (q.property.resolve_left hne)) rfl
  have hcl : IsClosed {q : X B r | q.val.2 = r} :=
    isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  have : Nonempty D := ⟨r⟩
  obtain ⟨b, hb⟩ := hB.nonempty
  obtain ⟨z, hz⟩ := (dense_compl_singleton_iff_not_open.2 (hiso r)).nonempty
  have hmem := (hcl.closure_subset_iff.2 hsub) (hd.closure_eq ▸ mem_univ (hair B r hb z))
  exact hz hmem

end TopologyByExample.HairyDendrite
