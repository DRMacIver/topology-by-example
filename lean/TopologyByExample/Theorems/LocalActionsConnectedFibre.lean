/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Actions on products with connected fibres over a totally disconnected factor

A homeomorphism of the product induces a homeomorphism of the base and a family of
homeomorphisms between fibres. The same holds when the base has no nonconstant paths and the
fibres are path connected. This suffices for fixed points, orbits and homogeneity.

This file was written by Codex (OpenAI's AI model) and extended by Claude (Anthropic's AI model),
working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups.ConnectedFibre

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [Nonempty X] [Nonempty Y]

/-- Every homeomorphism of the product maps fibres of the first projection into fibres. -/
@[expose] def Fibred (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∀ (h : X × Y ≃ₜ X × Y) (x : X) (y z : Y), (h (x, y)).1 = (h (x, z)).1

omit [Nonempty X] [Nonempty Y] in
theorem fibred_of_connected [TotallyDisconnectedSpace X] [PreconnectedSpace Y] : Fibred X Y :=
  fun h x y z ↦ TotallyDisconnectedSpace.eq_of_continuous (fun w ↦ (h (x, w)).1)
    (continuous_fst.comp (h.continuous.comp (continuous_const.prodMk continuous_id))) y z

omit [Nonempty X] [Nonempty Y] in
theorem fibred_of_path [TotallyPathDisconnectedSpace X] [PathPreconnectedSpace Y] :
    Fibred X Y := fun h x y z ↦
  TotallyPathDisconnectedSpace.eq_of_joined _ _
    ((PathPreconnectedSpace.joined y z).map (f := fun w ↦ (h (x, w)).1)
      (continuous_fst.comp (h.continuous.comp (continuous_const.prodMk continuous_id))))

omit [Nonempty X] in
/-- A homeomorphism acts by a homeomorphism on the first coordinate and by
homeomorphisms depending on that coordinate on the second. -/
theorem action (hs : Fibred X Y) (e : X × Y ≃ₜ X × Y) :
    ∃ (f : X ≃ₜ X) (g : X → Y ≃ₜ Y), ∀ x y, e (x, y) = (f x, g x y) := by
  obtain ⟨b⟩ := ‹Nonempty Y›
  let f : X ≃ₜ X :=
    { toFun := fun x ↦ (e (x, b)).1
      invFun := fun x ↦ (e.symm (x, b)).1
      left_inv := fun x ↦ by
        dsimp only
        rw [hs e.symm _ b (e (x, b)).2, Prod.mk.eta, e.symm_apply_apply]
      right_inv := fun x ↦ by
        dsimp only
        rw [hs e _ b (e.symm (x, b)).2, Prod.mk.eta, e.apply_symm_apply]
      continuous_toFun :=
        continuous_fst.comp (e.continuous.comp (continuous_id.prodMk continuous_const))
      continuous_invFun :=
        continuous_fst.comp (e.symm.continuous.comp (continuous_id.prodMk continuous_const)) }
  let g (x : X) : Y ≃ₜ Y :=
    { toFun := fun y ↦ (e (x, y)).2
      invFun := fun y ↦ (e.symm (f x, y)).2
      left_inv := fun y ↦ by
        change (e.symm ((e (x, b)).1, (e (x, y)).2)).2 = y
        rw [hs e x b y, Prod.mk.eta, e.symm_apply_apply]
      right_inv := fun y ↦ by
        have h : (e.symm (f x, y)).1 = x :=
          (hs e.symm _ y b).trans (f.symm_apply_apply x)
        have he : (x, (e.symm (f x, y)).2) = e.symm (f x, y) := Prod.ext h.symm rfl
        dsimp only
        rw [he, e.apply_symm_apply]
      continuous_toFun :=
        continuous_snd.comp (e.continuous.comp (continuous_const.prodMk continuous_id))
      continuous_invFun :=
        continuous_snd.comp (e.symm.continuous.comp (continuous_const.prodMk continuous_id)) }
  exact ⟨f, g, fun x y ↦ Prod.ext (hs e x y b) rfl⟩

omit [Nonempty X] in
private theorem cdh_fst (hF : Fibred X Y)
    (hs : SeparableSpace Y) (hc : CountableDenseHomogeneousSpace (X × Y)) :
    CountableDenseHomogeneousSpace X := by
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense Y
  obtain ⟨y, hy⟩ := hdense.nonempty
  refine ⟨fun A B ha hda hb hdb ↦ ?_⟩
  obtain ⟨e, he⟩ := hc.out _ _ (ha.prod hd) (hda.prod hdense)
    (hb.prod hd) (hdb.prod hdense)
  obtain ⟨f, g, hf⟩ := action hF e
  refine ⟨f, Set.ext fun x ↦ ?_⟩
  constructor
  · rintro ⟨u, hu, rfl⟩
    have hm : e (u, y) ∈ B ×ˢ D := he ▸ mem_image_of_mem _
      (show (u, y) ∈ A ×ˢ D from ⟨hu, hy⟩)
    rw [hf] at hm
    exact hm.1
  · intro hx
    obtain ⟨⟨z, w⟩, hp, heq⟩ := show (x, y) ∈ e '' (A ×ˢ D) by
      rw [he]
      exact ⟨hx, hy⟩
    rw [hf] at heq
    exact ⟨z, hp.1, congrArg Prod.fst heq⟩

private theorem cdh_snd (hF : Fibred X Y)
    (hs : SeparableSpace X) (hc : CountableDenseHomogeneousSpace (X × Y)) :
    CountableDenseHomogeneousSpace Y := by
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense X
  obtain ⟨x, hx⟩ := hdense.nonempty
  refine ⟨fun A B ha hda hb hdb ↦ ?_⟩
  obtain ⟨y, hy⟩ := hda.nonempty
  obtain ⟨e, he⟩ := hc.out _ _ (hd.prod ha) (hdense.prod hda)
    (hd.prod hb) (hdense.prod hdb)
  obtain ⟨f, g, hf⟩ := action hF e
  have hmem (z : Y) (hz : z ∈ A) : (f x, g x z) ∈ D ×ˢ B := by
    rw [← hf, ← he]
    exact mem_image_of_mem _ (show (x, z) ∈ D ×ˢ A from ⟨hx, hz⟩)
  refine ⟨g x, Set.ext fun z ↦ ?_⟩
  constructor
  · rintro ⟨w, hw, rfl⟩
    exact (hmem w hw).2
  · intro hz
    obtain ⟨⟨u, w⟩, hp, heq⟩ := show (f x, z) ∈ e '' (D ×ˢ A) by
      rw [he]
      exact ⟨(hmem y hy).1, hz⟩
    rw [hf] at heq
    obtain rfl : u = x := f.injective (congrArg Prod.fst heq)
    exact ⟨w, hp.2, congrArg Prod.snd heq⟩

omit [Nonempty X] in
private theorem slh (hF : Fibred X Y)
    (ht : T0Space Y) (ho : StronglyLocallyHomogeneousSpace (X × Y)) :
    Subsingleton Y ∨ DiscreteTopology X := by
  rcases subsingleton_or_nontrivial Y with hi | hi
  · exact Or.inl hi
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
    obtain ⟨e, he, hfix⟩ := hm _ hx _ hp
    obtain ⟨f, g, hf⟩ := action hF e
    have he' := hfix (x, b) (fun h ↦ hb (hs h))
    rw [hf] at he he'
    exact (congrArg Prod.fst he).symm.trans (congrArg Prod.fst he')
  rw [← he]
  exact isOpenMap_fst _ hu

private theorem lawsOf {R : Prop → Prop} (hR : ∀ P, (Fibred X Y → P) → R P) :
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
    R (T0Space Y → StronglyLocallyHomogeneousSpace (X × Y) →
      Subsingleton Y ∨ DiscreteTopology X) ∧
    R (SeparableSpace Y → CountableDenseHomogeneousSpace (X × Y) →
      CountableDenseHomogeneousSpace X) ∧
    R (SeparableSpace X → CountableDenseHomogeneousSpace (X × Y) →
      CountableDenseHomogeneousSpace Y) := by
  obtain ⟨a⟩ := ‹Nonempty X›
  obtain ⟨b⟩ := ‹Nonempty Y›
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    hR _ slh, hR _ cdh_fst, hR _ cdh_snd⟩
  · refine hR _ fun hF hx hy ↦ ?_
    refine ⟨fun e ↦ ?_⟩
    obtain ⟨f, g, hf⟩ := action hF e
    obtain ⟨x, hfx⟩ := hx.out f
    obtain ⟨y, hgy⟩ := hy.out (g x)
    exact ⟨(x, y), (hf x y).trans (Prod.ext hfx hgy)⟩
  · refine hR _ fun hF ho ↦ ?_
    obtain ⟨s, hs, hm⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp ho
    refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr ⟨_, hs.image Prod.fst, fun x ↦ ?_⟩
    obtain ⟨⟨u, v⟩, hz, e, he⟩ := hm (x, b)
    obtain ⟨f, g, hf⟩ := action hF e
    exact ⟨u, mem_image_of_mem _ hz, f, congrArg Prod.fst ((hf u v).symm.trans he)⟩
  · refine hR _ fun hF ho ↦ ?_
    obtain ⟨s, hs, hm⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp ho
    refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr ⟨_, hs.image Prod.snd, fun y ↦ ?_⟩
    obtain ⟨⟨u, v⟩, hz, e, he⟩ := hm (a, y)
    obtain ⟨f, g, hf⟩ := action hF e
    exact ⟨v, mem_image_of_mem _ hz, g u, congrArg Prod.snd ((hf u v).symm.trans he)⟩
  · refine hR _ fun hF ho ↦ ?_
    refine ⟨fun x ↦ ?_⟩
    convert isOpenMap_fst _ (ho.out (x, b)) using 1
    ext z
    constructor
    · rintro ⟨f, rfl⟩
      exact ⟨(f x, b), ⟨f.prodCongr (Homeomorph.refl Y), rfl⟩, rfl⟩
    · rintro ⟨p, ⟨e, rfl⟩, rfl⟩
      obtain ⟨f, g, hf⟩ := action hF e
      exact ⟨f, congrArg Prod.fst (hf x b).symm⟩
  · refine hR _ fun hF ho ↦ ?_
    refine ⟨fun y ↦ ?_⟩
    convert isOpenMap_snd _ (ho.out (a, y)) using 1
    ext z
    constructor
    · rintro ⟨g, rfl⟩
      exact ⟨(a, g y), ⟨(Homeomorph.refl X).prodCongr g, rfl⟩, rfl⟩
    · rintro ⟨p, ⟨e, rfl⟩, rfl⟩
      obtain ⟨f, g, hf⟩ := action hF e
      exact ⟨g a, congrArg Prod.snd (hf a y).symm⟩
  · refine hR _ fun hF ho ↦ ?_
    refine ⟨fun x z ↦ ?_⟩
    obtain ⟨e, he⟩ := ho.out (x, b) (z, b)
    obtain ⟨f, g, hf⟩ := action hF e
    exact ⟨f, congrArg Prod.fst ((hf x b).symm.trans he)⟩
  · refine hR _ fun hF ho ↦ ?_
    refine ⟨fun y z ↦ ?_⟩
    obtain ⟨e, he⟩ := ho.out (a, y) (a, z)
    obtain ⟨f, g, hf⟩ := action hF e
    exact ⟨g a, congrArg Prod.snd ((hf a y).symm.trans he)⟩
  · refine hR _ fun hF ho ↦ ?_
    refine ⟨fun x z ↦ ?_⟩
    obtain ⟨e, he, he'⟩ := ho.out (x, b) (z, b)
    obtain ⟨f, g, hf⟩ := action hF e
    exact ⟨f, congrArg Prod.fst ((hf x b).symm.trans he),
      congrArg Prod.fst ((hf z b).symm.trans he')⟩
  · refine hR _ fun hF ho ↦ ?_
    refine ⟨fun y z ↦ ?_⟩
    obtain ⟨e, he, he'⟩ := ho.out (a, y) (a, z)
    obtain ⟨f, g, hf⟩ := action hF e
    exact ⟨g a, congrArg Prod.snd ((hf a y).symm.trans he),
      congrArg Prod.snd ((hf a z).symm.trans he')⟩
  · refine hR _ fun hF ho ↦ ?_
    rcases subsingleton_or_nontrivial X with hx | hx
    · exact Or.inl hx
    obtain ⟨x, z, hne⟩ := exists_pair_ne X
    refine Or.inr ⟨fun y w ↦ Classical.byContradiction fun hn ↦ ?_⟩
    obtain ⟨e, he, he'⟩ := ho.out (x, y) (x, w) (x, y) (z, y)
      (fun he ↦ hn (congrArg Prod.snd he)) (fun he ↦ hne (congrArg Prod.fst he))
    obtain ⟨f, g, hf⟩ := action hF e
    rw [hf] at he he'
    exact hne ((congrArg Prod.fst he).symm.trans (congrArg Prod.fst he'))

/-- Common hypotheses on the two factors. -/
abbrev Base (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] (P : Prop) : Prop :=
  TotallyDisconnectedSpace X → PreconnectedSpace Y → P

/-- Fixed points and orbit properties for products over a totally disconnected space
with connected fibres. -/
theorem laws :
    Base X Y (HomeomorphismFixedPointProperty X → HomeomorphismFixedPointProperty Y →
      HomeomorphismFixedPointProperty (X × Y)) ∧
    Base X Y (FinitelyManyOrbitsSpace (X × Y) → FinitelyManyOrbitsSpace X) ∧
    Base X Y (FinitelyManyOrbitsSpace (X × Y) → FinitelyManyOrbitsSpace Y) ∧
    Base X Y (OpenOrbitsSpace (X × Y) → OpenOrbitsSpace X) ∧
    Base X Y (OpenOrbitsSpace (X × Y) → OpenOrbitsSpace Y) ∧
    Base X Y (HomogeneousSpace (X × Y) → HomogeneousSpace X) ∧
    Base X Y (HomogeneousSpace (X × Y) → HomogeneousSpace Y) ∧
    Base X Y (BihomogeneousSpace (X × Y) → BihomogeneousSpace X) ∧
    Base X Y (BihomogeneousSpace (X × Y) → BihomogeneousSpace Y) ∧
    Base X Y (StronglyTwoHomogeneousSpace (X × Y) → Subsingleton X ∨ Subsingleton Y) ∧
    Base X Y (T0Space Y → StronglyLocallyHomogeneousSpace (X × Y) →
      Subsingleton Y ∨ DiscreteTopology X) ∧
    Base X Y (SeparableSpace Y → CountableDenseHomogeneousSpace (X × Y) →
      CountableDenseHomogeneousSpace X) ∧
    Base X Y (SeparableSpace X → CountableDenseHomogeneousSpace (X × Y) →
      CountableDenseHomogeneousSpace Y) :=
  lawsOf fun _ h _ _ ↦ h fibred_of_connected

/-- Common hypotheses when the fibres are path connected. -/
abbrev PathBase (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] (P : Prop) : Prop :=
  TotallyPathDisconnectedSpace X → PathPreconnectedSpace Y → P

/-- Fixed points and orbit properties for products of a space without nonconstant paths and a
path connected space. -/
theorem pathLaws :
    PathBase X Y (HomeomorphismFixedPointProperty X → HomeomorphismFixedPointProperty Y →
      HomeomorphismFixedPointProperty (X × Y)) ∧
    PathBase X Y (FinitelyManyOrbitsSpace (X × Y) → FinitelyManyOrbitsSpace X) ∧
    PathBase X Y (FinitelyManyOrbitsSpace (X × Y) → FinitelyManyOrbitsSpace Y) ∧
    PathBase X Y (OpenOrbitsSpace (X × Y) → OpenOrbitsSpace X) ∧
    PathBase X Y (OpenOrbitsSpace (X × Y) → OpenOrbitsSpace Y) ∧
    PathBase X Y (HomogeneousSpace (X × Y) → HomogeneousSpace X) ∧
    PathBase X Y (HomogeneousSpace (X × Y) → HomogeneousSpace Y) ∧
    PathBase X Y (BihomogeneousSpace (X × Y) → BihomogeneousSpace X) ∧
    PathBase X Y (BihomogeneousSpace (X × Y) → BihomogeneousSpace Y) ∧
    PathBase X Y (StronglyTwoHomogeneousSpace (X × Y) → Subsingleton X ∨ Subsingleton Y) ∧
    PathBase X Y (T0Space Y → StronglyLocallyHomogeneousSpace (X × Y) →
      Subsingleton Y ∨ DiscreteTopology X) ∧
    PathBase X Y (SeparableSpace Y → CountableDenseHomogeneousSpace (X × Y) →
      CountableDenseHomogeneousSpace X) ∧
    PathBase X Y (SeparableSpace X → CountableDenseHomogeneousSpace (X × Y) →
      CountableDenseHomogeneousSpace Y) :=
  lawsOf fun _ h _ _ ↦ h fibred_of_path

end TopologyByExample.HomeoGroups.ConnectedFibre
