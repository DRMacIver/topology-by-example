/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ConeDihedral.Properties

/-!
# Finite extensions of the cone-dihedral space

Adjoin finitely many points, allowing any subset of them to accompany
a nonempty open set. Compact sets still have compact trace on the old
space. This preserves the compact-open obstruction and distinguishes
added points by compactness of their complements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.ConeDihedral

/-- A common convergent ultrafilter witnesses hyperconnectedness. -/
theorem hyperconnected : PreirreducibleSpace Pt := by
  apply PreirreducibleSpace.of_forall_nonempty_inter
  rintro U V hu hv ⟨x, hx⟩ ⟨y, hy⟩
  obtain ⟨F, hk, hs⟩ := exists_ultrafilter_K
  exact Filter.nonempty_of_mem (inter_mem (le_nhds_of_K_mem hk hs x (hu.mem_nhds hx))
    (le_nhds_of_K_mem hk hs y (hv.mem_nhds hy)))

/-- The cone-dihedral space with finitely many added points. -/
inductive WithTips (n : ℕ)
  | old : Pt → WithTips n
  | tip : Fin n → WithTips n

namespace WithTips

variable {n : ℕ}

instance : Nonempty (WithTips n) := ⟨old 1⟩

instance : Countable (WithTips n) := by
  let c : WithTips n → Pt ⊕ Fin n
    | old x => Sum.inl x
    | tip j => Sum.inr j
  exact (show Injective c by rintro (_ | x) (_ | y) <;> simp [c]).countable

instance : TopologicalSpace (WithTips n) where
  IsOpen S := IsOpen (old ⁻¹' S) ∧ (S.Nonempty → (old ⁻¹' S).Nonempty)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨1, mem_univ _⟩⟩
  isOpen_inter U V hu hv := by
    have := hyperconnected
    exact ⟨hu.1.inter hv.1, fun h ↦ nonempty_preirreducible_inter hu.1 hv.1
      (hu.2 (h.mono inter_subset_left)) (hv.2 (h.mono inter_subset_right))⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    rintro ⟨z, U, hu, hz⟩
    obtain ⟨x, hx⟩ := (hs U hu).2 ⟨z, hz⟩
    exact ⟨x, U, hu, hx⟩

private theorem continuous_old : Continuous (old : Pt → WithTips n) :=
  continuous_def.mpr fun _ h ↦ h.1

private theorem old_open {U : Set Pt} (hu : IsOpen U) :
    IsOpen ((old : Pt → WithTips n) '' U) := by
  have he : (old : Pt → WithTips n) ⁻¹' (old '' U) = U :=
    preimage_image_eq _ (fun _ _ h ↦ old.inj h)
  exact ⟨he.symm ▸ hu, fun h ↦ he.symm ▸ h.of_image⟩

instance : T1Space (WithTips n) := by
  constructor
  rintro (x | j)
  · constructor
    constructor
    · simp [Set.preimage_singleton]
    intro _
    obtain ⟨y, hy⟩ := exists_ne x
    exact ⟨y, fun h ↦ hy (old.inj h)⟩
  constructor
  refine ⟨?_, fun _ ↦ ⟨1, by simp⟩⟩
  simp [Set.preimage_singleton]

instance : CompactSpace (WithTips n) := by
  have he : (univ : Set (WithTips n)) = range old ∪ range tip := by
    ext z
    cases z <;> simp
  exact ⟨he.symm ▸ (isCompact_range continuous_old).union (finite_range tip).isCompact⟩

instance : PreirreducibleSpace (WithTips n) := by
  have := hyperconnected
  apply PreirreducibleSpace.of_forall_nonempty_inter
  intro U V hu hv hn hm
  obtain ⟨x, hx, hy⟩ := nonempty_preirreducible_inter hu.1 hv.1 (hu.2 hn) (hv.2 hm)
  exact ⟨old x, hx, hy⟩

private def collapse (x : Pt) : WithTips n → Pt
  | old y => y
  | tip _ => x

private theorem continuous_collapse (x : Pt) : Continuous (collapse (n := n) x) := by
  refine continuous_def.mpr fun U hu ↦ ⟨hu, ?_⟩
  rintro ⟨z, hz⟩
  exact ⟨collapse x z, hz⟩

private theorem trace {K : Set (WithTips n)} (hk : IsCompact K) :
    IsCompact (old ⁻¹' K) := by
  rcases (old ⁻¹' K).eq_empty_or_nonempty with he | ⟨x, hx⟩
  · rw [he]
    exact isCompact_empty
  have he : old ⁻¹' K = collapse x '' K := by
    refine Subset.antisymm (fun y hy ↦ ⟨old y, hy, rfl⟩) ?_
    rintro y ⟨z, hz, rfl⟩
    cases z
    · exact hz
    exact hx
  rw [he]
  exact hk.image (continuous_collapse x)

attribute [local instance] compactOpenHomeoTopology

private theorem not_compact_puncture (x : Pt) : ¬IsCompact ({x}ᶜ : Set Pt) := by
  intro hk
  have : DiscreteTopology (Pt ≃ₜ Pt) := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun f ↦ ?_
    have ho : IsOpen {g : Pt ≃ₜ Pt | MapsTo g {x}ᶜ {f x}ᶜ} :=
      (ContinuousMap.isOpen_setOfPred_mapsTo hk isOpen_compl_singleton).preimage
        continuous_induced_dom
    convert ho using 1
    ext g
    constructor
    · rintro rfl z hz he
      exact hz (g.injective he)
    intro hg
    refine (UniquelyHomogeneousSpace.out x (f x)).unique ?_ rfl
    by_contra hn
    exact hg (show g.symm (f x) ∈ ({x}ᶜ : Set Pt) from fun he ↦
      hn (g.symm_apply_eq.mp he).symm) (g.apply_symm_apply _)
  exact not_compactOpenHomeoGroup
    ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

private theorem compact_puncture (j : Fin n) : IsCompact ({tip j}ᶜ : Set (WithTips n)) := by
  have he : ({tip j}ᶜ : Set (WithTips n)) = range old ∪ (range tip \ {tip j}) := by
    ext z
    cases z <;> simp
  rw [he]
  exact (isCompact_range continuous_old).union ((finite_range tip).sdiff).isCompact

private theorem old_image (f : WithTips n ≃ₜ WithTips n) (x : Pt) :
    f (old x) = old (collapse 1 (f (old x))) := by
  cases he : f (old x) with
  | old y => rfl
  | tip j =>
    have hk : IsCompact ({old x}ᶜ : Set (WithTips n)) := by
      simpa [f.symm.image_compl, f.symm_apply_eq.mpr he.symm] using
        (compact_puncture j).image f.symm.continuous
    exact (not_compact_puncture x (by simpa [Set.preimage_singleton] using trace hk)).elim

private def restrict (f : WithTips n ≃ₜ WithTips n) : Pt ≃ₜ Pt where
  toFun x := collapse 1 (f (old x))
  invFun x := collapse 1 (f.symm (old x))
  left_inv x := by
    dsimp only
    rw [← old_image, f.symm_apply_apply]
    rfl
  right_inv x := by
    dsimp only
    rw [← old_image, f.apply_symm_apply]
    rfl
  continuous_toFun := (continuous_collapse 1).comp (f.continuous.comp continuous_old)
  continuous_invFun := (continuous_collapse 1).comp (f.symm.continuous.comp continuous_old)

private theorem old_restrict (f : WithTips n ≃ₜ WithTips n) (x : Pt) :
    f (old x) = old (restrict f x) := old_image f x

instance : CountableHomeomorphismGroup (WithTips n) := by
  have := CountableHomeomorphismGroup.out (X := Pt)
  let code (f : WithTips n ≃ₜ WithTips n) := (restrict f, fun j ↦ f (tip j))
  refine ⟨(show Injective code from ?_).countable⟩
  intro f g h
  have he : restrict f = restrict g := congrArg Prod.fst h
  refine Homeomorph.ext fun z ↦ ?_
  cases z with
  | old x => rw [old_restrict, old_restrict, he]
  | tip j => exact congrFun (congrArg Prod.snd h) j

private def maps (f : Pt ≃ₜ Pt) (u : Equiv.Perm (Fin n)) : WithTips n → WithTips n
  | old x => old (f x)
  | tip j => tip (u j)

private theorem continuous_maps (f : Pt ≃ₜ Pt) (u : Equiv.Perm (Fin n)) :
    Continuous (maps f u) := by
  refine continuous_def.mpr fun U hu ↦ ⟨hu.1.preimage f.continuous, ?_⟩
  rintro ⟨z, hz⟩
  obtain ⟨x, hx⟩ := hu.2 ⟨_, hz⟩
  exact ⟨f.symm x, show old (f (f.symm x)) ∈ U by rwa [f.apply_symm_apply]⟩

private def act (f : Pt ≃ₜ Pt) (u : Equiv.Perm (Fin n)) : WithTips n ≃ₜ WithTips n where
  toFun := maps f u
  invFun := maps f.symm u.symm
  left_inv z := by cases z <;> simp [maps]
  right_inv z := by cases z <;> simp [maps]
  continuous_toFun := continuous_maps f u
  continuous_invFun := continuous_maps f.symm u.symm

private def extend (f : Pt ≃ₜ Pt) : WithTips n ≃ₜ WithTips n := act f (Equiv.refl _)

/-- The old orbit is transitive and only finitely many points have been added. -/
theorem few : FinitelyManyOrbitsSpace (WithTips n) := by
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨insert (old 1) (range tip), (finite_range _).insert _, fun z ↦ ?_⟩
  cases z with
  | old x =>
    obtain ⟨u, hu, _⟩ := UniquelyHomogeneousSpace.out 1 x
    exact ⟨old 1, mem_insert _ _, extend u, congrArg old hu⟩
  | tip j => exact ⟨tip j, Or.inr ⟨j, rfl⟩, Homeomorph.refl _, rfl⟩

private theorem tip_ne_old (f : WithTips n ≃ₜ WithTips n) (j : Fin n) (x : Pt) :
    f (tip j) ≠ old x := by
  intro he
  have h := old_restrict f.symm x
  rw [f.symm_apply_eq.mpr he.symm] at h
  cases h

/-- No orbit of an added point is open. -/
theorem not_open [NeZero n] : ¬OpenOrbitsSpace (WithTips n) := by
  intro h
  obtain ⟨x, f, hf⟩ := (h.out (tip 0)).2 ⟨_, Homeomorph.refl _, rfl⟩
  exact tip_ne_old f 0 x hf

/-- A single added point is fixed by every homeomorphism. -/
theorem fixed : HomeomorphismFixedPointProperty (WithTips 1) := by
  refine ⟨fun f ↦ ⟨tip 0, ?_⟩⟩
  cases he : f (tip 0) with
  | old x => exact (tip_ne_old f 0 x he).elim
  | tip j => exact congrArg tip (Subsingleton.elim _ _)

/-- With two added points, interchange them while translating the old space. -/
theorem free : ¬HomeomorphismFixedPointProperty (WithTips 2) := by
  intro h
  obtain ⟨z, hz⟩ := h.out (act (mulLeftHomeo ct) (Equiv.swap 0 1))
  cases z with
  | old x =>
    have he : ct * x = x := old.inj hz
    have hc : ct = 1 := mul_eq_right.mp he
    have ht := congrArg Pt.z hc
    simp [ct] at ht
  | tip j => exact (show ∀ i : Fin 2, Equiv.swap 0 1 i ≠ i by decide) j (tip.inj hz)

/-- Noncommuting translations remain noncommuting. -/
theorem nonabelian : ¬AbelianHomeomorphismGroup (WithTips n) := by
  intro h
  refine not_abelianHomeomorphismGroup ⟨fun f g ↦ Homeomorph.ext fun x ↦ ?_⟩
  have he := h.out (extend f) (extend g)
  exact old.inj (n := n) (congrArg (fun k : WithTips n ≃ₜ WithTips n ↦ k (old x)) he)

/-- An element of infinite order retains its order. -/
theorem nontorsion : ¬TorsionHomeomorphismGroup (WithTips n) := by
  intro h
  refine not_torsionHomeomorphismGroup ⟨fun f ↦ ?_⟩
  obtain ⟨m, hm, he⟩ := h.out (extend f)
  have hs : Semiconj (old : Pt → WithTips n) f (extend f) := fun _ ↦ rfl
  refine ⟨m, hm, funext fun x ↦ old.inj (n := n) ?_⟩
  rw [hs.iterate_right, he]
  rfl

private theorem continuous_extend : Continuous (extend (n := n)) := by
  rw [continuous_induced_rng]
  refine ContinuousMap.continuous_compactOpen.mpr fun K hk U hu ↦ ?_
  by_cases ht : ∀ j, tip j ∈ K → tip j ∈ U
  · have he : {g : Pt ≃ₜ Pt | MapsTo ((Homeomorph.toContinuousMap ∘ extend) g) K U} =
        {g : Pt ≃ₜ Pt | MapsTo g (old ⁻¹' K) (old ⁻¹' U)} := by
      ext g
      constructor
      · exact fun hg x hx ↦ hg hx
      rintro hg (x | j) hz
      · exact hg hz
      exact ht j hz
    rw [he]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo (trace hk) hu.1).preimage
      continuous_induced_dom
  convert isOpen_empty using 1
  exact eq_empty_of_forall_notMem fun _ hg ↦ ht fun j hj ↦ hg hj

/-- The compact-open homeomorphism group remains non-topological. -/
theorem bad : ¬CompactOpenHomeoGroup (WithTips n) := by
  intro h
  apply not_compactOpenHomeoGroup
  have hr : Continuous (restrict (n := n)) := by
    let i : C(Pt, WithTips n) := ⟨old, continuous_old⟩
    let p : C(WithTips n, Pt) := ⟨collapse 1, continuous_collapse 1⟩
    apply continuous_induced_rng.mpr
    have hc : Continuous (Homeomorph.toContinuousMap :
        (WithTips n ≃ₜ WithTips n) → C(WithTips n, WithTips n)) := continuous_induced_dom
    exact (ContinuousMap.continuous_postcomp p).comp
      ((ContinuousMap.continuous_precomp i).comp hc)
  have he := continuous_extend (n := n)
  exact ⟨hr.comp (h.continuous_comp.comp (he.prodMap he)),
    hr.comp (h.continuous_symm.comp he)⟩

end WithTips
end TopologyByExample.ConeDihedral
