/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.TinyBundle055
public import Mathlib.Topology.Sets.Closeds
import Mathlib.Tactic.TypeStar

/-!
# Orbit and compact-open properties of sums with finitely many clopen sets

Even when a homeomorphism can interchange components, the subgroup preserving the
two summands has finite index and is open in the compact-open topology. Compare
the inverse images of the first summand to detect its cosets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.IndependentProjection

open HomeoGroups

/-- A preconnected space has at most two clopen sets. -/
theorem finiteClopens_of_preconnected (X : Type*) [TopologicalSpace X] [PreconnectedSpace X] :
    Finite (Clopens X) := by
  classical
  apply Finite.of_injective (fun U : Clopens X ↦ decide ((U : Set X).Nonempty))
  intro U V h
  apply Clopens.ext
  have hiff : (U : Set X).Nonempty ↔ (V : Set X).Nonempty := by simpa using h
  by_cases hu : (U : Set X).Nonempty
  · exact (U.isClopen.eq_univ hu).trans (V.isClopen.eq_univ (hiff.mp hu)).symm
  rw [not_nonempty_iff_eq_empty.mp hu, not_nonempty_iff_eq_empty.mp (mt hiff.mpr hu)]

/-- A clopen set of a sum is determined by its two clopen traces. -/
theorem finiteClopens_sum (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y]
    [Finite (Clopens X)] [Finite (Clopens Y)] : Finite (Clopens (X ⊕ Y)) := by
  let traces : Clopens (X ⊕ Y) → Clopens X × Clopens Y := fun U ↦
    (⟨Sum.inl ⁻¹' (U : Set (X ⊕ Y)), U.isClopen.preimage continuous_inl⟩,
      ⟨Sum.inr ⁻¹' (U : Set (X ⊕ Y)), U.isClopen.preimage continuous_inr⟩)
  apply Finite.of_injective traces
  intro U V h
  apply SetLike.ext
  rintro (x | y)
  · exact SetLike.ext_iff.mp (congrArg Prod.fst h) x
  · exact SetLike.ext_iff.mp (congrArg Prod.snd h) y

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

private theorem restrictHomeomorph {i : X → Z} (hi : IsEmbedding i) (f : Z ≃ₜ Z)
    (hf : ∀ z, f z ∈ range i ↔ z ∈ range i) :
    ∃ g : X ≃ₜ X, ∀ x, i (g x) = f (i x) := by
  let e := hi.toHomeomorph
  let h : range i ≃ₜ range i := f.subtype fun z ↦ (hf z).symm
  refine ⟨(e.trans h).trans e.symm, fun x ↦ ?_⟩
  exact congrArg Subtype.val (e.apply_symm_apply (h (e x)))

/-- Each ambient orbit meets only finitely many orbits of a clopen subspace
when the ambient space has finitely many clopen sets. -/
theorem finitelyManyOrbits_of_clopen_embedding [Finite (Clopens Z)] [FinitelyManyOrbitsSpace Z]
    {i : X → Z} (hi : IsEmbedding i) (hc : IsClopen (range i)) :
    FinitelyManyOrbitsSpace X := by
  classical
  obtain ⟨S, hS, hs⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace Z)
  have : Finite S := hS.to_subtype
  have rep (q : Quotient (homeoOrbitSetoid X)) : ∃ (s : S) (f : Z ≃ₜ Z), f s = i q.out := by
    obtain ⟨s, h, f, e⟩ := hs (i q.out)
    exact ⟨⟨s, h⟩, f, e⟩
  choose s f hf using rep
  let code : Quotient (homeoOrbitSetoid X) → S × Clopens Z :=
    fun q ↦ (s q, ⟨f q ⁻¹' range i, hc.preimage (f q).continuous⟩)
  refine ⟨Finite.of_injective code ?_⟩
  intro q r h
  have he : s q = s r := congrArg Prod.fst h
  have he' : f q ⁻¹' range i = f r ⁻¹' range i :=
    congrArg (fun p ↦ (p.2 : Set Z)) h
  let k := (f q).symm.trans (f r)
  have hk (z : Z) : k z ∈ range i ↔ z ∈ range i := by
    change (f q).symm z ∈ f r ⁻¹' range i ↔ _
    rw [← he', mem_preimage, Homeomorph.apply_symm_apply]
  obtain ⟨g, hg⟩ := restrictHomeomorph hi k hk
  refine q.out_eq.symm.trans ((Quotient.sound ?_).trans r.out_eq)
  refine ⟨g, hi.injective ?_⟩
  rw [hg, ← hf q, ← hf r]
  simp [k, he]

/-- Finiteness of the number of orbits in a sum with finitely many clopen sets. -/
theorem finitelyManyOrbits_sum_iff (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y]
    [Finite (Clopens X)] [Finite (Clopens Y)] :
    FinitelyManyOrbitsSpace (X ⊕ Y) ↔ FinitelyManyOrbitsSpace X ∧ FinitelyManyOrbitsSpace Y := by
  have := finiteClopens_sum X Y
  constructor
  · intro _
    exact ⟨finitelyManyOrbits_of_clopen_embedding IsOpenEmbedding.inl.isEmbedding
      (isClopen_range_inl (Y := Y)),
      finitelyManyOrbits_of_clopen_embedding IsOpenEmbedding.inr.isEmbedding
      (isClopen_range_inr (X := X))⟩
  · rintro ⟨_, _⟩
    exact sum_finitelyManyOrbits

section CompactOpen

attribute [local instance] compactOpenHomeoTopology

variable {A : Type*} {l : Filter A}

private theorem tendsto_iff {f : A → (Z ≃ₜ Z)} {h : Z ≃ₜ Z} :
    Tendsto f l (𝓝 h) ↔
      ∀ K, IsCompact K → ∀ U, IsOpen U → MapsTo h K U → ∀ᶠ a in l, MapsTo (f a) K U := by
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
  rfl

private theorem continuous_translate_left (e : Z ≃ₜ Z) :
    Continuous (fun h : Z ≃ₜ Z ↦ e.trans h) := by
  rw [continuous_induced_rng]
  exact (ContinuousMap.continuous_precomp (Z := Z) e.toContinuousMap).comp
    (show Continuous (fun h : Z ≃ₜ Z ↦ h.toContinuousMap) from continuous_induced_dom)

private theorem continuous_translate_right (e : Z ≃ₜ Z) :
    Continuous (fun h : Z ≃ₜ Z ↦ h.trans e) := by
  rw [continuous_induced_rng]
  exact (ContinuousMap.continuous_postcomp (X := Z) e.toContinuousMap).comp
    (show Continuous (fun h : Z ≃ₜ Z ↦ h.toContinuousMap) from continuous_induced_dom)

private theorem eventually_stabilises [Finite (Clopens Z)] {f : A → (Z ≃ₜ Z)}
    (hf : Tendsto f l (𝓝 (Homeomorph.refl Z))) {C : Set Z} (hc : IsClopen C) :
    ∀ᶠ a in l, ∀ z, f a z ∈ C ↔ z ∈ C := by
  have test (z : Z) : ∀ᶠ a in l, f a z ∈ C ↔ z ∈ C := by
    by_cases hz : z ∈ C
    · filter_upwards [tendsto_iff.mp hf {z} isCompact_singleton C hc.isOpen
        (mapsTo_singleton.mpr hz)] with a ha
      exact iff_of_true (ha (mem_singleton z)) hz
    filter_upwards [tendsto_iff.mp hf {z} isCompact_singleton Cᶜ hc.compl.isOpen
      (mapsTo_singleton.mpr hz)] with a ha
    exact iff_of_false (ha (mem_singleton z)) hz
  have all : ∀ᶠ a in l, ∀ U : Clopens Z, f a ⁻¹' C = ↑U → (U : Set Z) = C := by
    rw [eventually_all]
    intro U
    by_cases hu : (U : Set Z) = C
    · exact Eventually.of_forall fun _ _ ↦ hu
    obtain ⟨z, hz⟩ := not_forall.mp (mt Set.ext hu)
    filter_upwards [test z] with a ha he
    exact (hz (by rw [← he]; exact ha)).elim
  filter_upwards [all] with a ha z
  change z ∈ f a ⁻¹' C ↔ z ∈ C
  rw [show f a ⁻¹' C = C from ha ⟨_, hc.preimage (f a).continuous⟩ rfl]

private theorem restrict_tendsto [Finite (Clopens Z)] {f : A → (Z ≃ₜ Z)}
    (hf : Tendsto f l (𝓝 (Homeomorph.refl Z))) {i : X → Z} (hi : IsOpenEmbedding i)
    (hc : IsClopen (range i)) :
    ∃ g : A → (X ≃ₜ X), Tendsto g l (𝓝 (Homeomorph.refl X)) ∧
      ∀ᶠ a in l, ∀ x, i (g a x) = f a (i x) := by
  classical
  have h (a : A) : ∃ g : X ≃ₜ X, (∀ z, f a z ∈ range i ↔ z ∈ range i) →
      ∀ x, i (g x) = f a (i x) := by
    by_cases he : ∀ z, f a z ∈ range i ↔ z ∈ range i
    · obtain ⟨g, hg⟩ := restrictHomeomorph hi.isEmbedding (f a) he
      exact ⟨g, fun _ ↦ hg⟩
    exact ⟨Homeomorph.refl X, fun H ↦ (he H).elim⟩
  choose g hg using h
  have he := (eventually_stabilises hf hc).mono hg
  refine ⟨g, tendsto_iff.mpr fun K hK U hU hKU ↦ ?_, he⟩
  filter_upwards [he, tendsto_iff.mp hf _ (hK.image hi.continuous) _ (hi.isOpenMap U hU)
    (image_mono (show K ⊆ U from hKU))] with a ha hmaps
  intro x hx
  have hm := hmaps (mem_image_of_mem i hx)
  rw [← ha] at hm
  exact (hi.injective.mem_set_image).mp hm

private theorem sum_tendsto {f : A → (X ≃ₜ X)} {g : A → (Y ≃ₜ Y)}
    (hf : Tendsto f l (𝓝 (Homeomorph.refl X)))
    (hg : Tendsto g l (𝓝 (Homeomorph.refl Y))) :
    Tendsto (fun a ↦ (f a).sumCongr (g a)) l (𝓝 (Homeomorph.refl (X ⊕ Y))) := by
  refine tendsto_iff.mpr fun K hK U hU hKU ↦ ?_
  filter_upwards [tendsto_iff.mp hf _ (IsClosedEmbedding.inl.isCompact_preimage hK)
      _ (hU.preimage continuous_inl) (fun _ hx ↦ hKU hx),
    tendsto_iff.mp hg _ (IsClosedEmbedding.inr.isCompact_preimage hK)
      _ (hU.preimage continuous_inr) (fun _ hy ↦ hKU hy)] with a h₁ h₂
  rintro (x | y) h
  · exact h₁ h
  · exact h₂ h

private theorem factors [Finite (Clopens X)] [Finite (Clopens Y)]
    {f : A → ((X ⊕ Y) ≃ₜ (X ⊕ Y))} (hf : Tendsto f l (𝓝 (Homeomorph.refl (X ⊕ Y)))) :
    ∃ (g : A → (X ≃ₜ X)) (h : A → (Y ≃ₜ Y)),
      Tendsto g l (𝓝 (Homeomorph.refl X)) ∧ Tendsto h l (𝓝 (Homeomorph.refl Y)) ∧
      ∀ᶠ a in l, (g a).sumCongr (h a) = f a := by
  have := finiteClopens_sum X Y
  obtain ⟨g, hg, eg⟩ := restrict_tendsto hf IsOpenEmbedding.inl isClopen_range_inl
  obtain ⟨h, hh, eh⟩ := restrict_tendsto hf IsOpenEmbedding.inr isClopen_range_inr
  refine ⟨g, h, hg, hh, ?_⟩
  filter_upwards [eg, eh] with a e₁ e₂
  ext z
  cases z with
  | inl x => exact e₁ x
  | inr y => exact e₂ y

private theorem tendsto_comp_id [CompactOpenHomeoGroup Z] {f g : A → (Z ≃ₜ Z)}
    (hf : Tendsto f l (𝓝 (Homeomorph.refl Z))) (hg : Tendsto g l (𝓝 (Homeomorph.refl Z))) :
    Tendsto (fun a ↦ (f a).trans (g a)) l (𝓝 (Homeomorph.refl Z)) :=
  (CompactOpenHomeoGroup.continuous_comp.tendsto _).comp (hf.prodMk_nhds hg)

private theorem tendsto_symm_id [CompactOpenHomeoGroup Z] {f : A → (Z ≃ₜ Z)}
    (hf : Tendsto f l (𝓝 (Homeomorph.refl Z))) :
    Tendsto (fun a ↦ (f a).symm) l (𝓝 (Homeomorph.refl Z)) :=
  (CompactOpenHomeoGroup.continuous_symm.tendsto _).comp hf

private theorem sum_comp_id [Finite (Clopens X)] [Finite (Clopens Y)]
    [CompactOpenHomeoGroup X] [CompactOpenHomeoGroup Y]
    {f g : A → ((X ⊕ Y) ≃ₜ (X ⊕ Y))}
    (hf : Tendsto f l (𝓝 (Homeomorph.refl (X ⊕ Y))))
    (hg : Tendsto g l (𝓝 (Homeomorph.refl (X ⊕ Y)))) :
    Tendsto (fun a ↦ (f a).trans (g a)) l (𝓝 (Homeomorph.refl (X ⊕ Y))) := by
  obtain ⟨f₁, f₂, h₁, h₂, ef⟩ := factors hf
  obtain ⟨g₁, g₂, k₁, k₂, eg⟩ := factors hg
  apply (sum_tendsto (tendsto_comp_id h₁ k₁) (tendsto_comp_id h₂ k₂)).congr'
  filter_upwards [ef, eg] with a ea eb
  rw [← ea, ← eb]
  ext z
  cases z <;> rfl

private theorem sum_symm_id [Finite (Clopens X)] [Finite (Clopens Y)]
    [CompactOpenHomeoGroup X] [CompactOpenHomeoGroup Y]
    {f : A → ((X ⊕ Y) ≃ₜ (X ⊕ Y))}
    (hf : Tendsto f l (𝓝 (Homeomorph.refl (X ⊕ Y)))) :
    Tendsto (fun a ↦ (f a).symm) l (𝓝 (Homeomorph.refl (X ⊕ Y))) := by
  obtain ⟨f₁, f₂, h₁, h₂, ef⟩ := factors hf
  apply (sum_tendsto (tendsto_symm_id h₁) (tendsto_symm_id h₂)).congr'
  filter_upwards [ef] with a ea
  rw [← ea]
  ext z
  cases z <;> rfl

/-- The compact-open topology makes the homeomorphism group of a sum with
finitely many clopen sets a topological group precisely when it does so for each
summand. At the identity the operations reduce to the two factors. Translation
by a fixed homeomorphism is always continuous, so the same holds everywhere. -/
theorem compactOpenHomeoGroup_sum_iff (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y]
    [Finite (Clopens X)] [Finite (Clopens Y)] :
    CompactOpenHomeoGroup (X ⊕ Y) ↔ CompactOpenHomeoGroup X ∧ CompactOpenHomeoGroup Y := by
  constructor
  · intro _
    exact ⟨sum_compactOpenHomeoGroup_reflects_left (Y := Y),
      sum_compactOpenHomeoGroup_reflects_right (X := X)⟩
  rintro ⟨_, _⟩
  let H := (X ⊕ Y) ≃ₜ (X ⊕ Y)
  refine ⟨continuous_iff_continuousAt.2 ?_, continuous_iff_continuousAt.2 ?_⟩
  · rintro ⟨a, b⟩
    have hf : Tendsto (fun p : H × H ↦ a.symm.trans p.1) (𝓝 (a, b))
        (𝓝 (Homeomorph.refl (X ⊕ Y))) := by
      simpa only [Function.comp_def, Homeomorph.symm_trans_self] using
        ((continuous_translate_left a.symm).comp continuous_fst).tendsto (a, b)
    have hg : Tendsto (fun p : H × H ↦ p.2.trans b.symm) (𝓝 (a, b))
        (𝓝 (Homeomorph.refl (X ⊕ Y))) := by
      simpa only [Function.comp_def, Homeomorph.self_trans_symm] using
        ((continuous_translate_right b.symm).comp continuous_snd).tendsto (a, b)
    have h := (((continuous_translate_right b).comp (continuous_translate_left a)).tendsto
      (Homeomorph.refl _)).comp (sum_comp_id hf hg)
    apply h.congr
    intro p
    ext x
    simp
  · intro a
    have hf : Tendsto (fun p : H ↦ a.symm.trans p) (𝓝 a)
        (𝓝 (Homeomorph.refl (X ⊕ Y))) := by
      simpa only [Homeomorph.symm_trans_self] using (continuous_translate_left a.symm).tendsto a
    have h := ((continuous_translate_right a.symm).tendsto
      (Homeomorph.refl _)).comp (sum_symm_id hf)
    apply h.congr
    intro p
    ext x
    simp

end CompactOpen

end TopologyByExample.IndependentProjection
