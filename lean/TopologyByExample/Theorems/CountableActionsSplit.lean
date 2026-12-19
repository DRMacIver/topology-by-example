/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableActionsRigidProduct
public import TopologyByExample.Theorems.CountableActionsProduct

/-!
# Products whose homeomorphisms act coordinatewise

For a connected T₀ Alexandrov space X and a connected T₁ space Y every
homeomorphism of the product acts separately on the two factors.
We use both a homeomorphism and its inverse to show the action on X
is locally constant in Y.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups.SplitProduct

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private abbrev Splits (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] :=
  ∀ e : X × Y ≃ₜ X × Y, ∃ (f : X ≃ₜ X) (g : Y ≃ₜ Y), e = f.prodCongr g

section Alexandrov

variable [AlexandrovDiscrete X] [T0Space X]

private theorem locallyConstant (f : Y → X ≃ₜ X)
    (hc : ∀ x, Continuous (fun y ↦ f y x))
    (hi : ∀ x, Continuous (fun y ↦ (f y).symm x)) (x : X) :
    IsLocallyConstant (fun y ↦ f y x) := by
  apply (IsLocallyConstant.iff_eventually_eq _).mpr
  intro b
  have hp : ∀ᶠ y in 𝓝 b, f y x ⤳ f b x := by
    simp only [← mem_nhdsKer_singleton]
    exact ((hc x).continuousAt) (nhdsKer_singleton_subset_iff_mem_nhds.mp Subset.rfl)
  have hq : ∀ᶠ y in 𝓝 b, (f y).symm (f b x) ⤳ x := by
    simp only [← mem_nhdsKer_singleton]
    apply (hi (f b x)).continuousAt
    simp only [Homeomorph.symm_apply_apply]
    exact nhdsKer_singleton_subset_iff_mem_nhds.mp Subset.rfl
  filter_upwards [hp, hq] with y p q
  have h := q.map (f y).continuous
  rw [Homeomorph.apply_symm_apply] at h
  exact (p.antisymm h).eq

private theorem discrete_of_unique [Nonempty X] [UniquelyHomogeneousSpace X]
    [CompactOpenHomeoGroup X] :
    @DiscreteTopology (X ≃ₜ X) (compactOpenHomeoTopology X) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  obtain ⟨a⟩ := ‹Nonempty X›
  have he (x : X) : Continuous (fun f : X ≃ₜ X ↦ f x) :=
    (continuous_eval_const x (F := C(X, X))).comp
      (show Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) from
        continuous_induced_dom)
  have hc := locallyConstant (X := X) id he
    (fun x ↦ (he x).comp CompactOpenHomeoGroup.continuous_symm) a
  rw [discreteTopology_iff_isOpen_singleton]
  intro f
  have heq : {f} = (fun g : X ≃ₜ X ↦ g a) ⁻¹' {f a} := by
    ext g
    exact ⟨fun h ↦ congrArg (fun h : X ≃ₜ X ↦ h a) h,
      fun h ↦ (UniquelyHomogeneousSpace.out a (f a)).unique h rfl⟩
  rw [heq]
  exact IsLocallyConstant.iff_isOpen_fiber_apply.mp hc f

variable [Nonempty X] [Nonempty Y] [PreconnectedSpace X] [T1Space Y] [PreconnectedSpace Y]

private theorem alexandrov_splits : Splits X Y := by
  obtain ⟨a⟩ := ‹Nonempty X›
  obtain ⟨b⟩ := ‹Nonempty Y›
  have hs (h : X × Y ≃ₜ X × Y) (x z : X) (y : Y) : (h (x, y)).2 = (h (z, y)).2 :=
    ProductAction.constant_of_alexandrov
      (continuous_snd.comp (h.continuous.comp (continuous_id.prodMk continuous_const))) x z
  intro e
  let g : Y ≃ₜ Y :=
    { toFun := fun y ↦ (e (a, y)).2
      invFun := fun y ↦ (e.symm (a, y)).2
      left_inv := fun y ↦ by
        dsimp only
        rw [hs e.symm a (e (a, y)).1, Prod.mk.eta, e.symm_apply_apply]
      right_inv := fun y ↦ by
        dsimp only
        rw [hs e a (e.symm (a, y)).1, Prod.mk.eta, e.apply_symm_apply]
      continuous_toFun :=
        continuous_snd.comp (e.continuous.comp (continuous_const.prodMk continuous_id))
      continuous_invFun :=
        continuous_snd.comp (e.symm.continuous.comp (continuous_const.prodMk continuous_id)) }
  let f (y : Y) : X ≃ₜ X :=
    { toFun := fun z ↦ (e (z, y)).1
      invFun := fun z ↦ (e.symm (z, g y)).1
      left_inv := fun z ↦ by
        change (e.symm ((e (z, y)).1, (e (a, y)).2)).1 = z
        rw [hs e a z, Prod.mk.eta, e.symm_apply_apply]
      right_inv := fun z ↦ by
        have h : (e.symm (z, g y)).2 = y :=
          (hs e.symm z a _).trans (g.symm_apply_apply y)
        dsimp only
        nth_rw 2 [← h]
        rw [Prod.mk.eta, e.apply_symm_apply]
      continuous_toFun :=
        continuous_fst.comp (e.continuous.comp (continuous_id.prodMk continuous_const))
      continuous_invFun :=
        continuous_fst.comp (e.symm.continuous.comp (continuous_id.prodMk continuous_const)) }
  have hf := locallyConstant f
    (fun _ ↦ continuous_fst.comp (e.continuous.comp (continuous_const.prodMk continuous_id)))
    (fun _ ↦ continuous_fst.comp (e.symm.continuous.comp
      (continuous_const.prodMk g.continuous)))
  refine ⟨f b, g, Homeomorph.ext ?_⟩
  rintro ⟨x, y⟩
  exact Prod.ext ((hf x).apply_eq_of_preconnectedSpace y b) (hs e x a y)

end Alexandrov

variable [Nonempty X] [Nonempty Y]

private theorem compactOpen (h : Splits X Y)
    (hd : @DiscreteTopology (X ≃ₜ X) (compactOpenHomeoTopology X))
    (hy : CompactOpenHomeoGroup Y) : CompactOpenHomeoGroup (X × Y) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
  obtain ⟨a⟩ := ‹Nonempty X›
  obtain ⟨b⟩ := ‹Nonempty Y›
  let H := X × Y ≃ₜ X × Y
  choose f g he using h
  have hf : Continuous f := by
    let i : C(X, X × Y) := ⟨fun x ↦ (x, b), continuous_id.prodMk continuous_const⟩
    let p : C(X × Y, X) := ⟨Prod.fst, continuous_fst⟩
    apply continuous_induced_rng.mpr
    have hc : Continuous (fun e : H ↦ p.comp (e.toContinuousMap.comp i)) :=
      (ContinuousMap.continuous_postcomp p).comp
        ((ContinuousMap.continuous_precomp i).comp continuous_induced_dom)
    refine hc.congr (fun e ↦ ContinuousMap.ext fun x ↦ ?_)
    exact congrArg (fun u : H ↦ (u (x, b)).1) (he e)
  have hg : Continuous g := by
    let i : C(Y, X × Y) := ⟨Prod.mk a, continuous_const.prodMk continuous_id⟩
    let p : C(X × Y, Y) := ⟨Prod.snd, continuous_snd⟩
    apply continuous_induced_rng.mpr
    have hc : Continuous (fun e : H ↦ p.comp (e.toContinuousMap.comp i)) :=
      (ContinuousMap.continuous_postcomp p).comp
        ((ContinuousMap.continuous_precomp i).comp continuous_induced_dom)
    refine hc.congr (fun e ↦ ContinuousMap.ext fun y ↦ ?_)
    exact congrArg (fun u : H ↦ (u (a, y)).2) (he e)
  have ha : Continuous (fun u : (X ≃ₜ X) × (Y ≃ₜ Y) ↦ u.1.prodCongr u.2) := by
    apply continuous_prod_of_discrete_left.mpr
    intro k
    apply continuous_induced_rng.mpr
    exact (ContinuousMap.continuous_postcomp (k.prodCongr (Homeomorph.refl Y)).toContinuousMap).comp
      (continuous_induced_dom.comp (ProductAction.continuous_extend X Y))
  have hc : Continuous (fun u : (X ≃ₜ X) × (X ≃ₜ X) ↦ u.1.trans u.2) :=
    continuous_of_discreteTopology
  have hi : Continuous (fun u : X ≃ₜ X ↦ u.symm) := continuous_of_discreteTopology
  constructor
  · refine (ha.comp ((hc.comp (hf.prodMap hf)).prodMk
      (hy.continuous_comp.comp (hg.prodMap hg)))).congr ?_
    rintro ⟨u, v⟩
    exact congrArg₂ Homeomorph.trans (he u).symm (he v).symm
  · exact (ha.comp ((hi.comp hf).prodMk (hy.continuous_symm.comp hg))).congr
      fun e ↦ congrArg Homeomorph.symm (he e).symm

omit [Nonempty X] [Nonempty Y] in
private theorem swap (h : Splits X Y) : Splits Y X := by
  intro e
  let i := Homeomorph.prodComm X Y
  obtain ⟨f, g, he⟩ := h ((i.trans e).trans i.symm)
  refine ⟨g, f, Homeomorph.ext ?_⟩
  rintro ⟨y, x⟩
  exact congrArg (fun u : X × Y ≃ₜ X × Y ↦ i (u (x, y))) he

omit [Nonempty X] in
private theorem finite_first (h : Splits X Y)
    (ho : FinitelyManyOrbitsSpace (X × Y)) : FinitelyManyOrbitsSpace X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨s, hs, hm⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp ho
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr ⟨_, hs.image Prod.fst, fun x ↦ ?_⟩
  obtain ⟨z, hz, e, he⟩ := hm (x, y)
  obtain ⟨f, g, rfl⟩ := h e
  exact ⟨z.1, mem_image_of_mem _ hz, f, congrArg Prod.fst he⟩

omit [Nonempty X] in
private theorem open_first (h : Splits X Y) (ho : OpenOrbitsSpace (X × Y)) :
    OpenOrbitsSpace X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  refine ⟨fun x ↦ ?_⟩
  let i : X → X × Y := fun z ↦ (z, y)
  have hc : Continuous i := continuous_id.prodMk continuous_const
  have he : {z : X | ∃ f : X ≃ₜ X, f x = z} =
      i ⁻¹' {p : X × Y | ∃ e : X × Y ≃ₜ X × Y, e (x, y) = p} := by
    ext z
    constructor
    · rintro ⟨f, rfl⟩
      exact ⟨f.prodCongr (Homeomorph.refl Y), rfl⟩
    · rintro ⟨e, he⟩
      obtain ⟨f, g, rfl⟩ := h e
      exact ⟨f, congrArg Prod.fst he⟩
  rw [he]
  exact (ho.out _).preimage hc

omit [Nonempty X] in
private theorem cdh_first (h : Splits X Y) (hs : SeparableSpace Y)
    (hc : CountableDenseHomogeneousSpace (X × Y)) : CountableDenseHomogeneousSpace X := by
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense Y
  obtain ⟨y, hy⟩ := hdense.nonempty
  refine ⟨fun A B ha hda hb hdb ↦ ?_⟩
  obtain ⟨e, he⟩ := hc.out _ _ (ha.prod hd) (hda.prod hdense)
    (hb.prod hd) (hdb.prod hdense)
  obtain ⟨f, g, rfl⟩ := h e
  refine ⟨f, Set.ext fun x ↦ ?_⟩
  constructor
  · rintro ⟨u, hu, rfl⟩
    have hm : (f.prodCongr g) (u, y) ∈ B ×ˢ D :=
      he ▸ mem_image_of_mem _ (show (u, y) ∈ A ×ˢ D from ⟨hu, hy⟩)
    exact hm.1
  · intro hx
    obtain ⟨p, hp, heq⟩ := show (x, y) ∈ (f.prodCongr g) '' (A ×ˢ D) by
      rw [he]
      exact ⟨hx, hy⟩
    exact ⟨p.1, hp.1, congrArg Prod.fst heq⟩

omit [Nonempty X] [Nonempty Y] in
private theorem slh_first [T0Space Y] (h : Splits X Y)
    (ho : StronglyLocallyHomogeneousSpace (X × Y)) : Subsingleton Y ∨ DiscreteTopology X := by
  rcases subsingleton_or_nontrivial Y with ht | ht
  · exact Or.inl ht
  right
  obtain ⟨y, z, hyz⟩ := exists_pair_ne Y
  obtain ⟨W, hw, hn⟩ := exists_isOpen_xor_mem hyz
  obtain ⟨a, b, ha, hb⟩ : ∃ a b : Y, a ∈ W ∧ b ∉ W := by
    rcases hn with ⟨hy, hz⟩ | ⟨hy, hz⟩
    · exact ⟨y, z, hy, hz⟩
    · exact ⟨z, y, hy, hz⟩
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  obtain ⟨U, hu, hx, hs, hm⟩ := ho.out (x, a) _ (hw.preimage continuous_snd) ha
  have he : Prod.fst '' U = {x} := by
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr (mem_image_of_mem _ hx))
    rintro _ ⟨p, hp, rfl⟩
    obtain ⟨e, he, hf⟩ := hm _ hx _ hp
    obtain ⟨f, g, rfl⟩ := h e
    exact (congrArg Prod.fst he).symm.trans
      (congrArg Prod.fst (hf (x, b) (fun h ↦ hb (hs h))))
  rw [← he]
  exact isOpenMap_fst _ hu

omit [Nonempty X] [Nonempty Y] in
private theorem unique (h : Splits X Y) (hx : UniquelyHomogeneousSpace X)
    (hy : UniquelyHomogeneousSpace Y) : UniquelyHomogeneousSpace (X × Y) := by
  refine ⟨fun p q ↦ ?_⟩
  obtain ⟨f, hf, uf⟩ := hx.out p.1 q.1
  obtain ⟨g, hg, ug⟩ := hy.out p.2 q.2
  refine ⟨f.prodCongr g, Prod.ext hf hg, fun e he ↦ ?_⟩
  obtain ⟨u, v, rfl⟩ := h e
  rw [uf u (congrArg Prod.fst he), ug v (congrArg Prod.snd he)]

/-- Algebraic properties, orbits and homogeneity of products on which all
homeomorphisms act coordinatewise. The parameter R supplies common assumptions. -/
abbrev Laws (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] (R : Prop → Prop) : Prop :=
  R (FiniteHomeomorphismGroup X → FiniteHomeomorphismGroup Y →
    FiniteHomeomorphismGroup (X × Y)) ∧
  R (CountableHomeomorphismGroup X → CountableHomeomorphismGroup Y →
    CountableHomeomorphismGroup (X × Y)) ∧
  R (AbelianHomeomorphismGroup X → AbelianHomeomorphismGroup Y →
    AbelianHomeomorphismGroup (X × Y)) ∧
  R (TorsionHomeomorphismGroup X → TorsionHomeomorphismGroup Y →
    TorsionHomeomorphismGroup (X × Y)) ∧
  R (HomeomorphismFixedPointProperty X → HomeomorphismFixedPointProperty Y →
    HomeomorphismFixedPointProperty (X × Y)) ∧
  R (FinitelyManyOrbitsSpace (X × Y) → FinitelyManyOrbitsSpace X) ∧
  R (FinitelyManyOrbitsSpace (X × Y) → FinitelyManyOrbitsSpace Y) ∧
  R (OpenOrbitsSpace (X × Y) → OpenOrbitsSpace X) ∧
  R (OpenOrbitsSpace (X × Y) → OpenOrbitsSpace Y) ∧
  R (HomogeneousSpace (X × Y) → HomogeneousSpace X) ∧
  R (HomogeneousSpace (X × Y) → HomogeneousSpace Y) ∧
  R (BihomogeneousSpace (X × Y) → BihomogeneousSpace X) ∧
  R (BihomogeneousSpace (X × Y) → BihomogeneousSpace Y) ∧
  R (StronglyTwoHomogeneousSpace (X × Y) → Subsingleton X ∨ Subsingleton Y) ∧
  R (StronglyLocallyHomogeneousSpace (X × Y) → Subsingleton Y ∨ DiscreteTopology X) ∧
  R (StronglyLocallyHomogeneousSpace (X × Y) → Subsingleton X ∨ DiscreteTopology Y) ∧
  R (SeparableSpace X → CountableDenseHomogeneousSpace (X × Y) → CountableDenseHomogeneousSpace Y)

private theorem laws (R : Prop → Prop)
    (hr : ∀ P, (T0Space X → T0Space Y → Splits X Y → P) → R P) :
    Laws X Y R := by
  obtain ⟨a⟩ := ‹Nonempty X›
  obtain ⟨b⟩ := ‹Nonempty Y›
  let i := Homeomorph.prodComm X Y
  refine ⟨hr _ ?_, hr _ ?_, hr _ ?_, hr _ ?_, hr _ ?_, hr _ (fun _ _ h ↦ finite_first h),
    hr _ ?_, hr _ (fun _ _ h ↦ open_first h), hr _ ?_, hr _ ?_, hr _ ?_, hr _ ?_, hr _ ?_,
    hr _ ?_, hr _ (fun _ _ h ↦ slh_first h), hr _ ?_, hr _ ?_⟩
  · intro _ _ h hx hy
    have := hx.out
    have := hy.out
    refine ⟨Finite.of_surjective (fun p : (X ≃ₜ X) × (Y ≃ₜ Y) ↦ p.1.prodCongr p.2) ?_⟩
    intro e
    obtain ⟨f, g, he⟩ := h e
    exact ⟨(f, g), he.symm⟩
  · intro _ _ h hx hy
    have := hx.out
    have := hy.out
    refine ⟨Function.Surjective.countable
      (f := fun p : (X ≃ₜ X) × (Y ≃ₜ Y) ↦ p.1.prodCongr p.2) ?_⟩
    intro e
    obtain ⟨f, g, he⟩ := h e
    exact ⟨(f, g), he.symm⟩
  · intro _ _ h hx hy
    refine ⟨fun u v ↦ ?_⟩
    obtain ⟨f, g, rfl⟩ := h u
    obtain ⟨k, l, rfl⟩ := h v
    exact congrArg₂ Homeomorph.prodCongr (hx.out f k) (hy.out g l)
  · intro _ _ h hx hy
    refine ⟨fun e ↦ ?_⟩
    obtain ⟨f, g, rfl⟩ := h e
    obtain ⟨m, hm, hf⟩ := hx.out f
    obtain ⟨n, hn, hg⟩ := hy.out g
    have h₁ : Function.Semiconj Prod.fst (f.prodCongr g) f := fun _ ↦ rfl
    have h₂ : Function.Semiconj Prod.snd (f.prodCongr g) g := fun _ ↦ rfl
    refine ⟨m * n, Nat.mul_pos hm hn, funext fun z ↦ Prod.ext ?_ ?_⟩
    · rw [h₁.iterate_right, Function.iterate_mul, hf, Function.iterate_id]
      rfl
    · rw [h₂.iterate_right, Nat.mul_comm, Function.iterate_mul, hg, Function.iterate_id]
      rfl
  · intro _ _ h hx hy
    refine ⟨fun e ↦ ?_⟩
    obtain ⟨f, g, rfl⟩ := h e
    obtain ⟨x, hfx⟩ := hx.out f
    obtain ⟨y, hgy⟩ := hy.out g
    exact ⟨(x, y), Prod.ext hfx hgy⟩
  · exact fun _ _ h ho ↦ finite_first (swap h) ((Homeomorph.finitelyManyOrbitsSpace_iff i).mp ho)
  · exact fun _ _ h ho ↦ open_first (swap h) ((Homeomorph.openOrbitsSpace_iff i).mp ho)
  · intro _ _ h ho
    refine ⟨fun x z ↦ ?_⟩
    obtain ⟨e, he⟩ := ho.out (x, b) (z, b)
    obtain ⟨f, g, rfl⟩ := h e
    exact ⟨f, congrArg Prod.fst he⟩
  · intro _ _ h ho
    refine ⟨fun y z ↦ ?_⟩
    obtain ⟨e, he⟩ := ho.out (a, y) (a, z)
    obtain ⟨f, g, rfl⟩ := h e
    exact ⟨g, congrArg Prod.snd he⟩
  · intro _ _ h ho
    refine ⟨fun x z ↦ ?_⟩
    obtain ⟨e, he, he'⟩ := ho.out (x, b) (z, b)
    obtain ⟨f, g, rfl⟩ := h e
    exact ⟨f, congrArg Prod.fst he, congrArg Prod.fst he'⟩
  · intro _ _ h ho
    refine ⟨fun y z ↦ ?_⟩
    obtain ⟨e, he, he'⟩ := ho.out (a, y) (a, z)
    obtain ⟨f, g, rfl⟩ := h e
    exact ⟨g, congrArg Prod.snd he, congrArg Prod.snd he'⟩
  · intro _ _ h ho
    rcases subsingleton_or_nontrivial X with hx | hx
    · exact Or.inl hx
    obtain ⟨x, z, hne⟩ := exists_pair_ne X
    refine Or.inr ⟨fun y w ↦ Classical.byContradiction fun hn ↦ ?_⟩
    obtain ⟨e, he, he'⟩ := ho.out (x, y) (x, w) (x, y) (z, y)
      (fun he ↦ hn (congrArg Prod.snd he)) (fun he ↦ hne (congrArg Prod.fst he))
    obtain ⟨f, g, rfl⟩ := h e
    exact hne ((congrArg Prod.fst he).symm.trans (congrArg Prod.fst he'))
  · exact fun _ _ h ho ↦ slh_first (swap h)
      ((Homeomorph.stronglyLocallyHomogeneousSpace_iff i).mp ho)
  · exact fun _ _ h hs ho ↦ cdh_first (swap h) hs
      ((Homeomorph.countableDenseHomogeneousSpace_iff i).mp ho)

/-- Common assumptions for the Alexandrov product theorem. -/
abbrev AlexandrovCase (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] (P : Prop) : Prop :=
  PreconnectedSpace X → T0Space X → AlexandrovDiscrete X → T1Space Y → PreconnectedSpace Y → P

/-- Homeomorphism groups and orbit properties of products with a connected
T₀ Alexandrov factor and a connected T₁ factor. -/
theorem alexandrov :
    AlexandrovCase X Y (UniquelyHomogeneousSpace X → UniquelyHomogeneousSpace Y →
      UniquelyHomogeneousSpace (X × Y)) ∧
    AlexandrovCase X Y (UniquelyHomogeneousSpace X → CompactOpenHomeoGroup X →
      CompactOpenHomeoGroup Y → CompactOpenHomeoGroup (X × Y)) ∧
    AlexandrovCase X Y (SeparableSpace Y → CountableDenseHomogeneousSpace (X × Y) →
      CountableDenseHomogeneousSpace X) ∧
    Laws X Y (AlexandrovCase X Y) :=
  ⟨fun _ _ _ _ _ ↦ unique alexandrov_splits,
    fun _ _ _ _ _ _ _ ↦ compactOpen alexandrov_splits discrete_of_unique,
    fun _ _ _ _ _ ↦ cdh_first alexandrov_splits,
    laws _ fun _ h _ _ _ _ _ ↦ h inferInstance inferInstance alexandrov_splits⟩

/-- Common assumptions for the hyperconnected product theorem. -/
abbrev HyperconnectedCase (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] (P : Prop) :
    Prop :=
  PreirreducibleSpace X → T1Space X → NoetherianSpace X → UniquelyHomogeneousSpace X →
    T2Space Y → PreconnectedSpace Y → P

/-- Further transfers for products with a hyperconnected uniquely homogeneous
Noetherian T₁ factor and a connected Hausdorff factor. -/
theorem hyperconnected :
    HyperconnectedCase X Y (CompactOpenHomeoGroup Y → CompactOpenHomeoGroup (X × Y)) ∧
    Laws X Y (HyperconnectedCase X Y) :=
  ⟨fun _ _ _ _ _ _ ↦ compactOpen HyperconnectedProduct.splits discreteHomeo_of_noetherian_unique,
    laws _ fun _ h _ _ _ _ _ _ ↦ h inferInstance inferInstance HyperconnectedProduct.splits⟩

end TopologyByExample.HomeoGroups.SplitProduct
