/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import all TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart08
import all TopologyByExample.OpenProblems.Resolved.ClopenOrbitReductions
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# A fixed point with dense open neighbourhoods

Adjoin a point to a nonregular Hausdorff space. Its neighbourhoods contain a dense
open subset of the original space. All homeomorphisms fix the added point and the
compact test isolating the identity on the original space still works.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.DenseOpenApexActions

private inductive A (X : Type) where
  | tip
  | base (x : X)

open A

variable {X : Type} [TopologicalSpace X]

private instance : TopologicalSpace (A X) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ (tip ∈ U → Dense (base ⁻¹' U))
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ dense_univ⟩
  isOpen_inter _ _ h k :=
    ⟨h.1.inter k.1, fun e ↦ (h.2 e.1).inter_of_isOpen_right (k.2 e.2) k.1⟩
  isOpen_sUnion _ h :=
    ⟨by rw [preimage_sUnion]; exact isOpen_biUnion fun U hu ↦ (h U hu).1,
      fun ⟨U, hu, he⟩ ↦ ((h U hu).2 he).mono (preimage_mono (subset_sUnion_of_mem hu))⟩

private theorem emb : IsOpenEmbedding (base : X → A X) := by
  have hi : Injective (base : X → A X) := fun _ _ ↦ A.base.inj
  have hc : Continuous (base : X → A X) := ⟨fun _ h ↦ h.1⟩
  apply IsOpenEmbedding.of_continuous_injective_isOpenMap hc hi
  intro U hu
  exact ⟨by rwa [hi.preimage_image], by rintro ⟨_, _, he⟩; contradiction⟩

private theorem meets {V W : Set (A X)} (hv : IsOpen V) (hw : IsOpen W)
    (ht : tip ∈ V) (hn : W.Nonempty) : (W ∩ V).Nonempty := by
  obtain ⟨_ | x, hx⟩ := hn
  · exact ⟨_, hx, ht⟩
  obtain ⟨x, h, k⟩ := (hv.2 ht).inter_open_nonempty _ hw.1 ⟨x, hx⟩
  exact ⟨base x, h, k⟩

private instance : PreconnectedSpace (A X) := by
  rw [preconnectedSpace_iff_clopen]
  intro U hu
  by_cases h : tip ∈ U
  · right
    apply eq_univ_of_forall
    intro x
    by_contra hx
    obtain ⟨_, a, b⟩ := meets hu.2 hu.1.isOpen_compl h ⟨x, hx⟩
    exact a b
  left
  by_contra he
  obtain ⟨_, a, b⟩ := meets hu.1.isOpen_compl hu.2 h (ne_empty_iff_nonempty.mp he)
  exact b a

private theorem base_closed {S : Set X} (hs : IsClosed S) (hd : Dense Sᶜ) :
    IsClosed (base '' S) := by
  apply isOpen_compl_iff.mp
  constructor <;> rw [preimage_compl, emb.injective.preimage_image]
  · exact hs.isOpen_compl
  · exact fun _ ↦ hd

private instance [T1Space X] [∀ x : X, NeBot (𝓝[≠] x)] : T1Space (A X) where
  t1 := by
    rintro (_ | x)
    · apply isOpen_compl_iff.mp
      have he : (base : X → A X) ⁻¹' {tip} = ∅ := by ext; simp
      exact ⟨by rw [preimage_compl, he, compl_empty]; exact isOpen_univ, fun h ↦ (h rfl).elim⟩
    simpa using base_closed isClosed_singleton (dense_compl_singleton x)

private theorem noncompact [T2Space X] (hn : ¬RegularSpace X) : ¬CompactSpace (A X) := by
  intro _
  apply hn
  constructor
  intro S x hs hx
  have hc : IsCompact (frontier S) := emb.isEmbedding.isCompact_iff.mpr
    (base_closed isClosed_frontier (interior_eq_empty_iff_dense_compl.mp
      (interior_frontier hs))).isCompact
  have hd := hc.disjoint_nhdsSet_nhds (x := x) (by rw [hs.frontier_eq]; exact fun h ↦ hx h.1)
  obtain ⟨U, hu, V, hv, hd⟩ := Filter.disjoint_iff.mp hd
  apply Filter.disjoint_iff.mpr
  refine ⟨U ∪ interior S, ?_, V ∩ Sᶜ, inter_mem hv (hs.isOpen_compl.mem_nhds hx), ?_⟩
  · rw [← subset_interior_iff_mem_nhdsSet] at hu ⊢
    intro y hy
    by_cases hi : y ∈ interior S
    · exact interior_mono subset_union_right (by rwa [interior_interior])
    exact interior_mono subset_union_left (hu (by rw [hs.frontier_eq]; exact ⟨hy, hi⟩))
  exact disjoint_left.mpr fun _ h k ↦ h.elim (fun a ↦ disjoint_left.mp hd a k.1)
    (fun a ↦ k.2 (interior_subset a))

private def up (e : X ≃ₜ X) : A X → A X
  | tip => tip
  | base x => base (e x)

private theorem up_cont (e : X ≃ₜ X) : Continuous (up e) :=
  ⟨fun _ h ↦ ⟨h.1.preimage e.continuous, fun ht ↦ (h.2 ht).preimage e.isOpenMap⟩⟩

private def lift (e : X ≃ₜ X) : A X ≃ₜ A X :=
  ⟨⟨up e, up e.symm, by rintro (_ | x) <;> simp [up],
    by rintro (_ | x) <;> simp [up]⟩, up_cont e, up_cont e.symm⟩

private theorem lift_inj : Injective (lift (X := X)) := by
  intro e f h
  ext x
  exact emb.injective (DFunLike.congr_fun h (base x))

variable [T2Space X] [Nontrivial X]

private theorem fixed (e : A X ≃ₜ A X) : e tip = tip := by
  cases h : e tip with
  | tip => rfl
  | base x =>
    obtain ⟨y, hy⟩ := exists_ne x
    obtain ⟨U, V, hu, hv, hx, hy', hd⟩ := t2_separation hy.symm
    obtain ⟨z, hz, hw⟩ := meets ((emb.isOpenMap _ hu).preimage e.continuous)
      ((emb.isOpenMap _ hv).preimage e.continuous)
      (show e tip ∈ _ by rw [h]; exact mem_image_of_mem _ hx)
      ⟨e.symm (base y), by simpa using mem_image_of_mem base hy'⟩
    exact (disjoint_left.mp (disjoint_image_of_injective emb.injective hd) hw hz).elim

private theorem lift_surj : Surjective (lift (X := X)) := by
  intro e
  let g := (emb (X := X)).isEmbedding.toHomeomorph
  have stable (z) : z ∈ range (base : X → A X) ↔ e z ∈ range base := by
    have hr (w : A X) : w ∈ range base ↔ w ≠ tip := by cases w <;> simp
    rw [hr, hr, ← e.injective.ne_iff (x := z) (y := tip), fixed]
  let f := e.subtype stable
  refine ⟨(g.trans f).trans g.symm, ?_⟩
  apply Homeomorph.ext
  rintro (_ | x)
  · exact (fixed e).symm
  exact congrArg Subtype.val (g.apply_symm_apply (f (g x)))

private theorem tors [TorsionHomeomorphismGroup X] : TorsionHomeomorphismGroup (A X) := by
  constructor
  intro e
  obtain ⟨f, rfl⟩ := lift_surj e
  obtain ⟨n, hn, h⟩ := TorsionHomeomorphismGroup.out f
  refine ⟨n, hn, ?_⟩
  funext z
  cases z with
  | tip => exact iterate_fixed (fixed (lift f)) n
  | base x =>
    have hs : Semiconj base (f : X → X) (lift f : A X → A X) := fun _ ↦ rfl
    exact ((hs.iterate_right n) x).symm.trans (congrArg base (congrFun h x))

private theorem ab [AbelianHomeomorphismGroup X] : AbelianHomeomorphismGroup (A X) := by
  constructor
  intro e f
  obtain ⟨g, rfl⟩ := lift_surj e
  obtain ⟨k, rfl⟩ := lift_surj f
  apply Homeomorph.ext
  rintro (_ | x)
  · rfl
  exact congrArg base (DFunLike.congr_fun (AbelianHomeomorphismGroup.out g k) x)

omit [T2Space X] in
private theorem fo [HomogeneousSpace X] : FinitelyManyOrbitsSpace (A X) := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨{tip, base x}, (finite_singleton _).insert _, ?_⟩
  rintro (_ | y)
  · exact ⟨_, mem_insert _ _, Homeomorph.refl _, rfl⟩
  obtain ⟨g, hg⟩ := HomogeneousSpace.out x y
  exact ⟨_, .inr rfl, lift g, congrArg base hg⟩

omit [T2Space X] [Nontrivial X] in
private theorem cdh (hn : ¬SeparableSpace X) : CountableDenseHomogeneousSpace (A X) := by
  constructor
  intro D _ hc hd _ _
  exact (hn ⟨⟨_, hc.preimage emb.injective, hd.preimage emb.isOpenMap⟩⟩).elim

private def test (X : Type) [TopologicalSpace X] : Prop :=
  ∃ K U : Set X, IsCompact K ∧ IsOpen U ∧ K ⊆ U ∧ K.Nonempty ∧
    ∀ f : X ≃ₜ X, MapsTo f K U → f = Homeomorph.refl X

private theorem cog (ht : test X) : CompactOpenHomeoGroup (A X) := by
  obtain ⟨K, U, hk, hu, hsub, -, hdet⟩ := ht
  let : TopologicalSpace (A X ≃ₜ A X) := compactOpenHomeoTopology (A X)
  have : DiscreteTopology (A X ≃ₜ A X) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro e
    have ha : IsOpen {g : A X ≃ₜ A X | MapsTo g (base '' K) (e '' (base '' U))} :=
      (ContinuousMap.isOpen_setOfPred_mapsTo (hk.image emb.continuous)
        (e.isOpenMap _ (emb.isOpenMap _ hu))).preimage
        (show Continuous (Homeomorph.toContinuousMap : (A X ≃ₜ A X) → C(A X, A X))
          from continuous_induced_dom)
    convert ha using 1
    ext g
    constructor
    · rintro rfl x hx
      exact mem_image_of_mem _ (image_mono hsub hx)
    intro hg
    obtain ⟨f, hf⟩ := lift_surj (g.trans e.symm)
    have h : MapsTo f K U := by
      intro x hx
      obtain ⟨_, ⟨y, hy, rfl⟩, hey⟩ := hg (mem_image_of_mem _ hx)
      have he : base (f x) = base y := by
        change lift f (base x) = _
        rw [hf, Homeomorph.trans_apply, ← hey, Homeomorph.symm_apply_apply]
      exact (emb.injective he).symm ▸ hy
    apply Homeomorph.ext
    intro z
    have he : e.symm (g z) = z := by
      rw [← Homeomorph.trans_apply, ← hf, hdet f h]
      cases z <;> rfl
    exact e.symm_apply_eq.mp he
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

open Solutions.AgyHomeoUncountableCog HomeoGroups

private theorem seed : ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧
    Nontrivial Y ∧ (∀ y : Y, NeBot (𝓝[≠] y)) ∧ ¬ RegularSpace Y ∧
    ¬ SeparableSpace Y ∧ ¬ CountableHomeomorphismGroup Y ∧
    AbelianHomeomorphismGroup Y ∧ TorsionHomeomorphismGroup Y ∧
    HomogeneousSpace Y ∧ PreconnectedSpace Y ∧ test Y := by
  have hi : Surjective (Int.cast : ℤ → ZMod 3) := fun x ↦ ⟨x.val, by simp⟩
  let H := AbSumW1CogData (ZMod 3) (by decide) hi
    (fun _ hf h ↦ abTouch_rigid (ZMod 3) (by decide) (by decide) hi hf h)
  obtain ⟨P⟩ := H.exists_paint
  let _ := P.seqTop
  have : T2Space H.G := P.seq_t2
  have : UniquelyHomogeneousSpace H.G := P.seq_uniquelyHomogeneous
  have hne : Nontrivial H.G := by
    by_contra! h
    exact P.seq_not_regular inferInstance
  refine ⟨H.G, P.seqTop, P.seq_t2, hne, ?_, P.seq_not_regular, P.seq_not_separable,
    P.seq_not_countableHomeo, P.seq_homeo_abelian_iff.mpr ?_, P.seq_homeo_torsion_iff.mpr
      (fun g ↦ isOfFinOrder_iff_pow_eq_one.mpr ⟨3, by decide, abSumW1_zmod3_pow3 g⟩),
    uniquelyHomogeneous_homogeneous, ?_, ?_⟩
  · intro y
    apply mem_closure_iff_nhdsWithin_neBot.mp
    rw [mem_closure_iff]
    intro U hu hy
    by_contra h
    apply P.seq_not_isOpen_singleton y
    have he : U = {y} := Subset.antisymm (fun z hz ↦ by
      by_contra hzy
      exact h ⟨z, hz, hzy⟩) (singleton_subset_iff.mpr hy)
    exact he ▸ hu
  · exact fun x y ↦ @mul_comm (AbSumW1 (ZMod 3)) _ x y
  · by_contra hd
    have : DiscreteTopology H.G := uniquelyHomogeneous_disconnected_discrete hd
    exact P.seq_not_regular inferInstance
  refine ⟨insert 1 (range fun n ↦ (H.a n).val), {x | P.c x ⊆ {0}}, P.seq_compact_K,
    P.isOpen_zeroTest, ?_, ⟨1, mem_insert _ _⟩, ?_⟩
  · rintro _ (rfl | ⟨n, rfl⟩)
    · exact P.val_one.le
    · exact (P.val_a n).le
  intro f hf
  obtain ⟨a, ha⟩ := P.seq_homeo_eq_mulLeft f
  have he : a = 1 := by
    by_contra hne
    have hs : P.c a ⊆ {0} := by
      have h : P.c (f 1) ⊆ {0} := hf (mem_insert 1 _)
      rwa [ha, mul_one] at h
    obtain ⟨i, hi⟩ := (P.legal a).1
    have hi0 : i = 0 := Finset.mem_singleton.mp (hs hi)
    subst i
    obtain ⟨n, hn⟩ := P.cog_kill a hne (Finset.Subset.antisymm hs
      (Finset.singleton_subset_iff.mpr hi))
    have h : P.c (f (H.a n).val) ⊆ {0} := hf (mem_insert_of_mem _ (mem_range_self n))
    rw [ha, hn] at h
    exact (by decide : ¬({1} : Finset (Fin 4)) ⊆ {0}) h
  ext y
  rw [ha, he, one_mul]
  rfl

private theorem one : ∃ (Y : Type) (_ : TopologicalSpace Y), T1Space Y ∧
    ¬ CountableHomeomorphismGroup Y ∧ AbelianHomeomorphismGroup Y ∧
    TorsionHomeomorphismGroup Y ∧ FinitelyManyOrbitsSpace Y ∧
    HomeomorphismFixedPointProperty Y ∧ CountableDenseHomogeneousSpace Y ∧
    ¬ CompactSpace Y ∧ PreconnectedSpace Y ∧ CompactOpenHomeoGroup Y := by
  obtain ⟨Y, t, _, _, _, hr, hs, hcnt, _, _, _, _, ht⟩ := seed
  exact ⟨A Y, inferInstance, inferInstance, fun hc ↦ hcnt
    ⟨@Injective.countable _ _ hc.out _ lift_inj⟩, ab, tors, fo,
    ⟨fun e ↦ ⟨_, fixed e⟩⟩, cdh hs, noncompact hr, inferInstance, cog ht⟩

/-- An uncountable periodic group with two orbits and a fixed point. -/
public theorem op11505 : FrontierMined.HomeomorphismObstructionRowMUA11505 := by
  obtain ⟨Y, t, _, h, _, ht, ho, hf, _, hn, hp, _⟩ := one
  exact ⟨Y, t, inferInstance, h, ht, ho, hf, inferInstance, hn, hp⟩

/-- No countable dense set exists, so the periodic example is CDH. -/
public theorem op11517 : FrontierMined.HomeomorphismObstructionRowMUA11517 := by
  obtain ⟨Y, t, _, _, _, ht, ho, hf, hd, hn, hp, _⟩ := one
  exact ⟨Y, t, inferInstance, ht, ho, hf, hd, hn, hp⟩

/-- The periodic group with a fixed point is abelian. -/
public theorem op11532 : FrontierMined.HomeomorphismObstructionRowMUA11532 := by
  obtain ⟨Y, t, _, h, ha, _, ho, hf, _, hn, hp, _⟩ := one
  exact ⟨Y, t, inferInstance, h, ha, ho, hf, inferInstance, hn, hp⟩

/-- The compact-open topology on this full abelian group is discrete. -/
public theorem op11556 : FrontierMined.HomeomorphismObstructionRowMUA11556 := by
  obtain ⟨Y, t, _, _, ha, _, ho, hf, hd, hn, hp, hg⟩ := one
  exact ⟨Y, t, inferInstance, ha, hg, ho, hf, hd, hn, hp⟩

omit [T2Space X] [Nontrivial X] in
private theorem component_test [PreconnectedSpace X] {Y : Type} [TopologicalSpace Y]
    {j : X → Y} (hj : IsEmbedding j) (hc : IsClopen (range j))
    {K U : Set X} (hn : K.Nonempty) (ht : ∀ f : X ≃ₜ X, MapsTo f K U → f = Homeomorph.refl X)
    (e : Y ≃ₜ Y) (hm : MapsTo e (j '' K) (j '' U)) (x : X) : e (j x) = j x := by
  obtain ⟨a, ha⟩ := hn
  obtain ⟨b, -, hb⟩ := hm (mem_image_of_mem j ha)
  have hs (z) : z ∈ range j ↔ e z ∈ range j := by
    have hp := isPreconnected_range hj.continuous
    refine ⟨fun h ↦ (hp.image e e.continuous.continuousOn).subset_isClopen hc
      ⟨j b, ⟨j a, mem_range_self _, hb.symm⟩, mem_range_self _⟩ (mem_image_of_mem _ h), ?_⟩
    intro h
    have hh := (hp.image e.symm e.symm.continuous.continuousOn).subset_isClopen hc
      ⟨j a, ⟨j b, mem_range_self _, e.symm_apply_eq.mpr hb⟩, mem_range_self _⟩
      (mem_image_of_mem _ h)
    rwa [e.symm_apply_apply] at hh
  let g := hj.toHomeomorph
  let f := e.subtype hs
  let k := (g.trans f).trans g.symm
  have he (y : X) : j (k y) = e (j y) := congrArg Subtype.val (g.apply_symm_apply (f (g y)))
  have hk : MapsTo k K U := by
    intro y hy
    obtain ⟨z, hz, hz'⟩ := hm (mem_image_of_mem j hy)
    exact hj.injective (hz'.trans (he y).symm) ▸ hz
  rw [← he, ht k hk]
  rfl

private theorem two_cog [PreconnectedSpace X] (ht : test X) :
    CompactOpenHomeoGroup (A (X ⊕ X)) := by
  obtain ⟨K, U, hk, hu, hsub, hn, hdet⟩ := ht
  let Y := A (X ⊕ X)
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  have : DiscreteTopology (Y ≃ₜ Y) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro e
    let S (j : X → X ⊕ X) := {g : Y ≃ₜ Y | MapsTo g (base '' (j '' K))
      (e '' (base '' (j '' U)))}
    have ho {j : X → X ⊕ X} (hj : IsOpenEmbedding j) : IsOpen (S j) :=
      (ContinuousMap.isOpen_setOfPred_mapsTo ((hk.image hj.continuous).image emb.continuous)
        (e.isOpenMap _ (emb.isOpenMap _ (hj.isOpenMap _ hu)))).preimage
        (show Continuous (Homeomorph.toContinuousMap : (Y ≃ₜ Y) → C(Y, Y))
          from continuous_induced_dom)
    have hm (j) : e ∈ S j := fun _ hx ↦ mem_image_of_mem _ (image_mono (image_mono hsub) hx)
    convert (ho IsOpenEmbedding.inl).inter (ho IsOpenEmbedding.inr) using 1
    ext g
    refine ⟨fun h ↦ (show g = e from h).symm ▸ ⟨hm _, hm _⟩, ?_⟩
    intro hg
    obtain ⟨f, hf⟩ := lift_surj (g.trans e.symm)
    have section_map {j} (h : g ∈ S j) : MapsTo f (j '' K) (j '' U) := by
      intro x hx
      obtain ⟨_, ⟨y, hy, rfl⟩, hey⟩ := h (mem_image_of_mem _ hx)
      have he : base (f x) = base y := by
        change lift f (base x) = _
        rw [hf, Homeomorph.trans_apply, ← hey, Homeomorph.symm_apply_apply]
      exact (emb.injective he).symm ▸ hy
    have he : f = Homeomorph.refl _ := by
      apply Homeomorph.ext
      rintro (x | x)
      · exact component_test IsEmbedding.inl isClopen_range_inl hn hdet f (section_map hg.1) x
      · exact component_test IsEmbedding.inr isClopen_range_inr hn hdet f (section_map hg.2) x
    apply Homeomorph.ext
    intro z
    have he' : e.symm (g z) = z := by
      rw [← Homeomorph.trans_apply, ← hf, he]
      cases z <;> rfl
    exact e.symm_apply_eq.mp he'
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

omit [T2Space X] [Nontrivial X] in
private theorem crowded [∀ x : X, NeBot (𝓝[≠] x)] {Y : Type} [TopologicalSpace Y]
    {j : X → Y} (hj : IsEmbedding j) (x : X) : NeBot (𝓝[≠] (j x)) := by
  apply mem_closure_iff_nhdsWithin_neBot.mp
  have hx := mem_closure_iff_nhdsWithin_neBot.mpr (inferInstance : NeBot (𝓝[≠] x))
  apply closure_mono _ (image_closure_subset_closure_image hj.continuous
    (mem_image_of_mem j hx))
  rintro _ ⟨y, hy, rfl⟩ he
  exact hy (hj.injective he)

omit [T2Space X] in
private theorem fails_abelian [HomogeneousSpace X] :
    ¬ AbelianHomeomorphismGroup (A (X ⊕ X)) := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨e, he⟩ := HomogeneousSpace.out x y
  let f := lift (sumMapLeft (Y := X) e)
  let g := lift (Homeomorph.sumComm X X)
  have ha := DFunLike.congr_fun (h.out f g) (base (Sum.inl x))
  change base (Sum.inr (e x) : X ⊕ X) = base (Sum.inr x) at ha
  rw [he] at ha
  exact hxy (Sum.inr.inj (A.base.inj ha)).symm

/-- Two copies allow both an interchange and a motion supported on just one copy. -/
public theorem op11522 : FrontierMined.HomeomorphismObstructionRowMUA11522 := by
  obtain ⟨Y, t, _, _, _, hr, hs, _, _, _, _, _, ht⟩ := seed
  have : ∀ z : Y ⊕ Y, NeBot (𝓝[≠] z) := by
    rintro (x | y)
    · exact crowded IsEmbedding.inl x
    · exact crowded IsEmbedding.inr y
  have : HomogeneousSpace (Y ⊕ Y) := PolishSpaces.sum_homogeneous_of_homogeneous_self
  have : TorsionHomeomorphismGroup (Y ⊕ Y) := Solutions.ClopenOrbitReductions.torsion_double
  have hnr : ¬ RegularSpace (Y ⊕ Y) := fun _ ↦
    hr (IsEmbedding.inl (X := Y) (Y := Y)).isInducing.regularSpace
  have hns : ¬ SeparableSpace (Y ⊕ Y) := by
    rintro ⟨D, hc, hd⟩
    exact hs ⟨⟨_, hc.preimage Sum.inl_injective, hd.preimage isOpenMap_inl⟩⟩
  refine ⟨A (Y ⊕ Y), inferInstance, inferInstance, fails_abelian, tors, two_cog ht, ?_,
    fo, cdh hns, inferInstance, noncompact hnr, inferInstance⟩
  intro h
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  obtain ⟨e, he, -⟩ := h.out tip (base (Sum.inl y))
  rw [fixed] at he
  contradiction

end TopologyByExample.OpenProblems.Resolved.DenseOpenApexActions
