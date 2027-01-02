/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Compactification.StoneCech
import Mathlib.Topology.UrysohnsLemma

/-!
# Homeomorphisms of Stone–Čech compactifications of metrizable spaces

Let `X` be a metrizable space that is not compact. The points of `X` have countable neighbourhood
bases in `βX`, and the points of the remainder do not. So `βX` is not metrizable, every
homeomorphism of `βX` is the extension of a homeomorphism of `X`, and the homeomorphism groups of
`X` and `βX` are isomorphic. If `X` is separable, then a countable dense subset of `X` and the same
set with one point of the remainder added are not equivalent, so `βX` is not countable dense
homogeneous.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StoneCechHomeomorphisms

variable {X : Type*} [TopologicalSpace X]

/-- Every infinite set contains two disjoint infinite subsets. -/
private theorem exists_split {A : Type*} {S : Set A} (hS : S.Infinite) :
    ∃ P Q, P ⊆ S ∧ Q ⊆ S ∧ Disjoint P Q ∧ P.Infinite ∧ Q.Infinite := by
  let f := hS.natEmbedding S
  have hf : Function.Injective fun n ↦ (f n).val := Subtype.val_injective.comp f.injective
  refine ⟨range fun n ↦ (f (2 * n)).val, range fun n ↦ (f (2 * n + 1)).val, ?_, ?_, ?_,
    infinite_range_of_injective ?_, infinite_range_of_injective ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (f _).property
  · rintro _ ⟨n, rfl⟩
    exact (f _).property
  · rw [disjoint_left]
    rintro _ ⟨m, rfl⟩ ⟨n, hn⟩
    have := hf hn
    omega
  · intro m n h
    have := hf h
    omega
  · intro m n h
    have := hf h
    omega

private theorem comap_neBot (y : StoneCech X) : (comap stoneCechUnit (𝓝 y)).NeBot := by
  refine comap_neBot_iff.2 fun t ht ↦ ?_
  obtain ⟨U, hU, ho, hy⟩ := mem_nhds_iff.1 ht
  obtain ⟨x, hx⟩ := denseRange_stoneCechUnit.exists_mem_open ho ⟨y, hy⟩
  exact ⟨x, hU hx⟩

/-- A point of the remainder of a normal space has no countable neighbourhood base. -/
theorem mem_range_of_isCountablyGenerated [T4Space X] {y : StoneCech X}
    [(𝓝 y).IsCountablyGenerated] : y ∈ range (stoneCechUnit : X → StoneCech X) := by
  by_contra hy
  have hne : (comap (stoneCechUnit : X → StoneCech X) (𝓝 y)).NeBot :=
    comap_neBot y
  obtain ⟨x, hx⟩ := exists_seq_tendsto (comap (stoneCechUnit : X → StoneCech X) (𝓝 y))
  have hx' : Tendsto (fun n ↦ stoneCechUnit (x n)) atTop (𝓝 y) :=
    (tendsto_comap (f := stoneCechUnit) (x := 𝓝 y)).comp hx
  have hinf : (range x).Infinite := by
    intro hf
    have h1 := ((hf.image stoneCechUnit).isClosed).mem_of_tendsto hx'
      (Eventually.of_forall fun n ↦ mem_image_of_mem _ (mem_range_self n))
    exact hy (image_subset_range _ _ h1)
  have hcl {A : Set X} (hA : A ⊆ range x) : IsClosed A := by
    refine isClosed_of_closure_subset fun z hz ↦ ?_
    by_contra hzA
    have hzy : stoneCechUnit z ≠ y := fun h ↦ hy ⟨z, h⟩
    obtain ⟨U, V, hU, hV, hzU, hyV, hUV⟩ := t2_separation hzy
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hx' (hV.mem_nhds hyV))
    have hfin : (x '' Iio N \ {z}).Finite := ((finite_Iio N).image x).sdiff
    obtain ⟨a, ⟨haU, haN⟩, haA⟩ := mem_closure_iff.1 hz
      (stoneCechUnit ⁻¹' U ∩ (x '' Iio N \ {z})ᶜ)
      ((hU.preimage continuous_stoneCechUnit).inter hfin.isClosed.isOpen_compl)
      ⟨hzU, fun h ↦ h.2 rfl⟩
    obtain ⟨n, rfl⟩ := hA haA
    have hn : n < N := by
      by_contra hn
      exact disjoint_left.1 hUV haU (hN n (not_lt.1 hn))
    exact haN ⟨⟨n, hn, rfl⟩, fun h ↦ hzA (h ▸ haA)⟩
  obtain ⟨P, Q, hP, hQ, hPQ, hPi, hQi⟩ := exists_split hinf
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed (hcl hP) (hcl hQ) hPQ
  let g : X → unitInterval := fun a ↦ projIcc 0 1 zero_le_one (f a)
  have hg : Continuous g := continuous_projIcc.comp f.continuous
  have hfr {A : Set X} (hA : A ⊆ range x) (hi : A.Infinite) : ∃ᶠ n in atTop, x n ∈ A := by
    intro h
    obtain ⟨N, hN⟩ := eventually_atTop.1 h
    refine hi (((finite_Iio N).image x).subset fun a ha ↦ ?_)
    obtain ⟨n, rfl⟩ := hA ha
    exact ⟨n, not_le.1 fun hn ↦ hN n hn ha, rfl⟩
  have ht : Tendsto (fun n ↦ g (x n)) atTop (𝓝 (stoneCechExtend hg y)) := by
    refine (((continuous_stoneCechExtend hg).tendsto y).comp hx').congr fun n ↦ ?_
    exact stoneCechExtend_stoneCechUnit hg (x n)
  have hval {A : Set X} {c : unitInterval} (hA : A ⊆ range x) (hi : A.Infinite)
      (hc : ∀ a ∈ A, g a = c) : stoneCechExtend hg y = c :=
    isClosed_singleton.mem_of_frequently_of_tendsto ((hfr hA hi).mono fun n hn ↦ hc _ hn) ht
  have h0 := hval (c := 0) hP hPi fun a ha ↦ by
    change projIcc 0 1 _ (f a) = 0
    rw [show f a = 0 from hf0 ha]
    exact projIcc_left _
  have h1 := hval (c := 1) hQ hQi fun a ha ↦ by
    change projIcc 0 1 _ (f a) = 1
    rw [show f a = 1 from hf1 ha]
    exact projIcc_right _
  exact zero_ne_one (h0.symm.trans h1)

variable [MetrizableSpace X]

private theorem isCountablyGenerated_nhds (x : X) :
    (𝓝 (stoneCechUnit x : StoneCech X)).IsCountablyGenerated := by
  have : T4Space X := inferInstance
  obtain ⟨u, hu⟩ := (𝓝 x).exists_antitone_basis
  exact (hu.toHasBasis.hasBasis_of_isDenseInducing
    ⟨isEmbedding_stoneCechUnit.isInducing, denseRange_stoneCechUnit⟩).isCountablyGenerated

private theorem isEmbedding_unit : IsEmbedding (stoneCechUnit : X → StoneCech X) := by
  have : T4Space X := inferInstance
  exact isEmbedding_stoneCechUnit

private theorem mem_range_apply (f : StoneCech X ≃ₜ StoneCech X) (x : X) :
    f (stoneCechUnit x) ∈ range (stoneCechUnit : X → StoneCech X) := by
  have h := isCountablyGenerated_nhds x
  have : (𝓝 (f (stoneCechUnit x))).IsCountablyGenerated := by
    rw [← f.map_nhds_eq]
    infer_instance
  exact mem_range_of_isCountablyGenerated

/-- Every homeomorphism of the compactification of a metrizable space is the extension of a
homeomorphism of the space. -/
theorem exists_eq (f : StoneCech X ≃ₜ StoneCech X) :
    ∃ r : X ≃ₜ X, ∀ x, f (stoneCechUnit x) = stoneCechUnit (r x) := by
  choose r hr using mem_range_apply f
  choose s hs using mem_range_apply f.symm
  have hi := (isEmbedding_unit (X := X)).injective
  refine ⟨⟨⟨r, s, fun x ↦ hi ?_, fun x ↦ hi ?_⟩, ?_, ?_⟩, fun x ↦ (hr x).symm⟩
  · rw [hs, hr, f.symm_apply_apply]
  · rw [hr, hs, f.apply_symm_apply]
  · refine isEmbedding_unit.continuous_iff.2 ?_
    exact (f.continuous.comp continuous_stoneCechUnit).congr fun x ↦ (hr x).symm
  · refine isEmbedding_unit.continuous_iff.2 ?_
    exact (f.symm.continuous.comp continuous_stoneCechUnit).congr fun x ↦ (hs x).symm

omit [MetrizableSpace X] in
private theorem hom_ext {f g : StoneCech X ≃ₜ StoneCech X}
    (h : ∀ x : X, f (stoneCechUnit x) = g (stoneCechUnit x)) : f = g :=
  Homeomorph.ext (congrFun (stoneCech_hom_ext f.continuous g.continuous (funext h)))

/-- The compactification has finitely many homeomorphisms if the space has. -/
theorem finite_homeomorph [Finite (X ≃ₜ X)] : Finite (StoneCech X ≃ₜ StoneCech X) := by
  choose r hr using exists_eq (X := X)
  exact Finite.of_injective r fun f g h ↦ hom_ext fun x ↦ by rw [hr, hr, h]

omit [MetrizableSpace X] in
/-- Every homeomorphism of a space extends to a homeomorphism of the compactification. -/
theorem exists_extend (f : X ≃ₜ X) :
    ∃ F : StoneCech X ≃ₜ StoneCech X, ∀ x, F (stoneCechUnit x) = stoneCechUnit (f x) := by
  have h1 := continuous_stoneCechUnit.comp f.continuous
  have h2 := continuous_stoneCechUnit.comp f.symm.continuous
  have e1 (x : X) : stoneCechExtend h1 (stoneCechUnit x) = stoneCechUnit (f x) :=
    stoneCechExtend_stoneCechUnit h1 x
  have e2 (x : X) : stoneCechExtend h2 (stoneCechUnit x) = stoneCechUnit (f.symm x) :=
    stoneCechExtend_stoneCechUnit h2 x
  have h3 : stoneCechExtend h2 ∘ stoneCechExtend h1 = id := by
    refine stoneCech_hom_ext ((continuous_stoneCechExtend h2).comp (continuous_stoneCechExtend h1))
      continuous_id (funext fun x ↦ ?_)
    simp only [Function.comp_apply, e1, e2, f.symm_apply_apply, id]
  have h4 : stoneCechExtend h1 ∘ stoneCechExtend h2 = id := by
    refine stoneCech_hom_ext ((continuous_stoneCechExtend h1).comp (continuous_stoneCechExtend h2))
      continuous_id (funext fun x ↦ ?_)
    simp only [Function.comp_apply, e1, e2, f.apply_symm_apply, id]
  exact ⟨{ toFun := stoneCechExtend h1
           invFun := stoneCechExtend h2
           left_inv := congrFun h3
           right_inv := congrFun h4
           continuous_toFun := continuous_stoneCechExtend h1
           continuous_invFun := continuous_stoneCechExtend h2 }, e1⟩

/-- Every homeomorphism of the compactification of a metrizable space maps the space onto itself,
and restriction to the space is an isomorphism of the homeomorphism groups. -/
theorem exists_mulEquiv :
    (∀ F : StoneCech X ≃ₜ StoneCech X,
      F '' range (stoneCechUnit : X → StoneCech X) = range stoneCechUnit) ∧
    ∃ e : (StoneCech X ≃ₜ StoneCech X) ≃* (X ≃ₜ X),
      ∀ F x, stoneCechUnit (e F x) = F (stoneCechUnit x) := by
  have hi := (isEmbedding_unit (X := X)).injective
  choose r hr using exists_eq (X := X)
  choose s hs using exists_extend (X := X)
  refine ⟨fun F ↦ ?_, ⟨⟨r, s, fun F ↦ hom_ext fun x ↦ ?_, fun f ↦ Homeomorph.ext fun x ↦ hi ?_⟩,
    fun F G ↦ Homeomorph.ext fun x ↦ hi ?_⟩, fun F x ↦ (hr F x).symm⟩
  · rw [← range_comp, show F ∘ stoneCechUnit = stoneCechUnit ∘ r F from funext (hr F),
      (r F).surjective.range_comp]
  · rw [hs, hr]
  · rw [← hr, hs]
  · change stoneCechUnit (r (F * G) x) = stoneCechUnit (r F (r G x))
    rw [← hr, ← hr, ← hr]
    rfl

/-- The compactification has a nontrivial homeomorphism if the space has. -/
theorem not_rigidSpace (h : ¬RigidSpace X) : ¬RigidSpace (StoneCech X) := by
  intro hr
  refine h ⟨fun f ↦ Homeomorph.ext fun x ↦ ?_⟩
  obtain ⟨F, hF⟩ := exists_extend f
  have h5 : F (stoneCechUnit x) = stoneCechUnit x := by rw [hr.out F]; rfl
  exact isEmbedding_unit.injective ((hF x).symm.trans h5)

private theorem exists_remainder (hc : ¬CompactSpace X) :
    ∃ y : StoneCech X, y ∉ range (stoneCechUnit : X → StoneCech X) := by
  by_contra h
  push Not at h
  exact hc (isEmbedding_unit.toHomeomorphOfSurjective h).symm.compactSpace

/-- The compactification of a metrizable space that is not compact is not metrizable. -/
theorem not_metrizableSpace (hc : ¬CompactSpace X) : ¬MetrizableSpace (StoneCech X) := by
  intro h
  obtain ⟨y, hy⟩ := exists_remainder hc
  exact hy mem_range_of_isCountablyGenerated

/-- The compactification of a separable metrizable space that is not compact is not countable dense
homogeneous. -/
theorem not_countableDenseHomogeneousSpace [SeparableSpace X] (hc : ¬CompactSpace X) :
    ¬CountableDenseHomogeneousSpace (StoneCech X) := by
  intro h
  obtain ⟨y, hy⟩ := exists_remainder hc
  obtain ⟨D, hD, hd⟩ := exists_countable_dense X
  have h1 : Dense (stoneCechUnit '' D : Set (StoneCech X)) :=
    denseRange_stoneCechUnit.dense_image continuous_stoneCechUnit hd
  obtain ⟨f, hf⟩ := h.out (stoneCechUnit '' D) (insert y (stoneCechUnit '' D)) (hD.image _) h1
    ((hD.image _).insert y) (h1.mono (subset_insert _ _))
  obtain ⟨_, ⟨x, -, rfl⟩, hx⟩ : y ∈ f '' (stoneCechUnit '' D) := hf ▸ mem_insert _ _
  exact hy (hx ▸ mem_range_apply f x)

/-- The homeomorphism group of the compactification is abelian if the group of the space is. -/
theorem abelian (h : AbelianHomeomorphismGroup X) : AbelianHomeomorphismGroup (StoneCech X) := by
  refine ⟨fun f g ↦ hom_ext fun x ↦ ?_⟩
  obtain ⟨r, hr⟩ := exists_eq f
  obtain ⟨s, hs⟩ := exists_eq g
  change g (f (stoneCechUnit x)) = f (g (stoneCechUnit x))
  rw [hr, hs, hs, hr]
  exact congrArg _ (DFunLike.congr_fun (h.out r s) x)

/-- If every homeomorphism of the space has a fixed point, then so does every homeomorphism of the
compactification. -/
theorem fixedPoint (h : HomeomorphismFixedPointProperty X) :
    HomeomorphismFixedPointProperty (StoneCech X) := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨r, hr⟩ := exists_eq f
  obtain ⟨x, hx⟩ := h.out r
  exact ⟨stoneCechUnit x, by rw [hr, hx]⟩

end TopologyByExample.StoneCechHomeomorphisms
