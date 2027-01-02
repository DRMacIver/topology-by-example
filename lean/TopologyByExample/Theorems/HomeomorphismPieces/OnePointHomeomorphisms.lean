/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Sequences

/-!
# Homeomorphisms of one-point compactifications

Let `X` be a homogeneous Hausdorff space that is not locally compact, and let `X⁺` be its one-point
compactification. Every point of `X` other than the preimage of the point at infinity under a
homeomorphism that moves infinity would have a compact neighbourhood, as distinct points of `X` have
disjoint neighbourhoods. So all homeomorphisms of `X⁺` fix infinity, and they are the extensions of
the homeomorphisms of `X`.

Suppose that `s i` and `t i` are homeomorphisms of `X` that converge to the identity in the
compact-open topology, together with their inverses, while `s i (t i o)` does not converge to `o`.
If `X` is first countable, then the extensions converge to the identity as well. So composition of
homeomorphisms of `X⁺` is not continuous.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as a library module by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointHomeomorphisms

variable {X : Type} [TopologicalSpace X]

/-- Two families of homeomorphisms converge to the identity with their inverses in the compact-open
topology, but their compositions do not converge at some point. -/
@[expose] def Discontinuous (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (ι : Type) (l : Filter ι) (s t : ι → X ≃ₜ X) (o : X),
    Tendsto (fun i ↦ (s i).toContinuousMap) l (𝓝 (ContinuousMap.id X)) ∧
    Tendsto (fun i ↦ (s i).symm.toContinuousMap) l (𝓝 (ContinuousMap.id X)) ∧
    Tendsto (fun i ↦ (t i).toContinuousMap) l (𝓝 (ContinuousMap.id X)) ∧
    Tendsto (fun i ↦ (t i).symm.toContinuousMap) l (𝓝 (ContinuousMap.id X)) ∧
    ¬Tendsto (fun i ↦ s i (t i o)) l (𝓝 o)

private theorem tendsto_apply {ι : Type} {l : Filter ι} {t : ι → X ≃ₜ X}
    (h : Tendsto (fun i ↦ (t i).toContinuousMap) l (𝓝 (ContinuousMap.id X))) (o : X) :
    Tendsto (fun i ↦ t i o) l (𝓝 o) :=
  ((continuous_eval_const (F := C(X, X)) o).tendsto _).comp h

/-- Such a space is not locally compact. -/
theorem Discontinuous.not_locallyCompact (h : Discontinuous X) :
    ¬LocallyCompactSpace X := by
  intro _
  obtain ⟨ι, l, s, t, o, hs, -, ht, -, hst⟩ := h
  exact hst (((continuous_eval (F := C(X, X)) (X := X)).tendsto (ContinuousMap.id X, o)).comp
    (hs.prodMk_nhds (tendsto_apply ht o)))

/-- All homeomorphisms of the one-point compactification fix infinity. -/
theorem fixes_infty [T2Space X] [HomogeneousSpace X] [Nontrivial X] (h : Discontinuous X)
    (f : OnePoint X ≃ₜ OnePoint X) : f ∞ = ∞ := by
  by_contra hf
  obtain ⟨x, hx⟩ := ne_infty_iff_exists.1 hf
  have hy : f.symm ∞ ≠ ∞ := fun h' ↦ hf (by rw [← h', f.apply_symm_apply, h'])
  obtain ⟨y, hy⟩ := ne_infty_iff_exists.1 hy
  obtain ⟨z, hz⟩ := exists_ne y
  have hfz : f z ≠ ∞ := fun h' ↦ hz (coe_injective (by rw [hy, ← h', f.symm_apply_apply]))
  obtain ⟨w, hw⟩ := ne_infty_iff_exists.1 hfz
  have hwx : w ≠ x := fun h' ↦ coe_ne_infty z (f.injective (by rw [← hw, ← hx, h']))
  obtain ⟨A, B, hA, hB, hwA, hxB, hAB⟩ := t2_separation hwx
  have hA' : IsOpen (f ⁻¹' ((↑) '' A)) := (isOpenMap_coe _ hA).preimage f.continuous
  have hB' : IsOpen (f ⁻¹' ((↑) '' B)) := (isOpenMap_coe _ hB).preimage f.continuous
  have h₁ : (∞ : OnePoint X) ∈ f ⁻¹' ((↑) '' B) := ⟨x, hxB, hx⟩
  have h₂ := ((isOpen_iff_of_mem h₁).1 hB').2
  have h₃ : ((↑) ⁻¹' (f ⁻¹' ((↑) '' A)) : Set X) ⊆ ((↑) ⁻¹' (f ⁻¹' ((↑) '' B)))ᶜ := by
    rintro v ⟨a, ha, hav⟩ ⟨b, hb, hbv⟩
    exact disjoint_left.1 hAB ha (coe_injective (hav.trans hbv.symm) ▸ hb)
  have hzK := mem_of_superset ((hA'.preimage continuous_coe).mem_nhds
    (show z ∈ ((↑) ⁻¹' (f ⁻¹' ((↑) '' A)) : Set X) from ⟨w, hwA, hw⟩)) h₃
  have : WeaklyLocallyCompactSpace X := ⟨fun v ↦ by
    obtain ⟨g, hg⟩ := HomogeneousSpace.out v z
    refine ⟨_, g.isCompact_preimage.2 h₂, g.continuous.continuousAt.preimage_mem_nhds ?_⟩
    rw [hg]
    exact hzK⟩
  exact h.not_locallyCompact inferInstance

/-- Every homeomorphism of the one-point compactification comes from a homeomorphism of the
space. -/
theorem exists_eq_congr [T2Space X] [HomogeneousSpace X] [Nontrivial X] (h : Discontinuous X)
    (f : OnePoint X ≃ₜ OnePoint X) : ∃ g : X ≃ₜ X, ∀ x : X, f x = g x := by
  have hf := fixes_infty h f
  have hf' := fixes_infty h f.symm
  have h₁ (x : X) : f x ≠ ∞ := fun h' ↦ coe_ne_infty x (f.injective (h'.trans hf.symm))
  have h₂ (x : X) : f.symm x ≠ ∞ := fun h' ↦
    coe_ne_infty x (f.symm.injective (h'.trans hf'.symm))
  choose g hg using fun x ↦ ne_infty_iff_exists.1 (h₁ x)
  choose g' hg' using fun x ↦ ne_infty_iff_exists.1 (h₂ x)
  refine ⟨{ toFun := g
            invFun := g'
            left_inv := fun x ↦ coe_injective (by rw [hg', hg, f.symm_apply_apply])
            right_inv := fun x ↦ coe_injective (by rw [hg, hg', f.apply_symm_apply])
            continuous_toFun := ?_
            continuous_invFun := ?_ }, fun x ↦ (hg x).symm⟩
  · rw [isOpenEmbedding_coe.isInducing.continuous_iff]
    exact (f.continuous.comp continuous_coe).congr fun x ↦ (hg x).symm
  · rw [isOpenEmbedding_coe.isInducing.continuous_iff]
    exact (f.symm.continuous.comp continuous_coe).congr fun x ↦ (hg' x).symm

/-- A compact subset of the one-point compactification has a closed trace. -/
private theorem isClosed_trace [T2Space X] [FirstCountableTopology X] {K : Set (OnePoint X)}
    (hK : IsCompact K) : IsClosed ((↑) ⁻¹' K : Set X) := by
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  obtain ⟨u, hu, hux⟩ := mem_closure_iff_seq_limit.1 hx
  obtain ⟨y, hyK, hy⟩ := hK (f := map (fun n ↦ (u n : OnePoint X)) atTop)
    (tendsto_principal.2 (Eventually.of_forall hu))
  have hc : IsCompact (insert x (range u)) := hux.isCompact_insert_range
  induction y using OnePoint.rec with
  | infty =>
    have h₁ : IsOpen ((↑) '' (insert x (range u)) : Set (OnePoint X))ᶜ :=
      isOpen_compl_image_coe.2 ⟨hc.isClosed, hc⟩
    have h₂ : ((↑) '' (insert x (range u)) : Set (OnePoint X))ᶜ ∈ 𝓝 ∞ :=
      h₁.mem_nhds fun ⟨v, _, hv⟩ ↦ coe_ne_infty v hv
    obtain ⟨n, hn⟩ := (mapClusterPt_iff_frequently.1 hy _ h₂).exists
    exact (hn (mem_image_of_mem _ (.inr (mem_range_self n)))).elim
  | coe y =>
    have h₁ : MapClusterPt y atTop u := by
      refine mapClusterPt_iff_frequently.2 fun s hs ↦ ?_
      refine (mapClusterPt_iff_frequently.1 hy _ (isOpenEmbedding_coe.image_mem_nhds.2 hs)).mono
        fun n ⟨v, hv, hvn⟩ ↦ coe_injective hvn ▸ hv
    have h₂ : y = x := by
      by_contra hne
      obtain ⟨A, B, hA, hB, hyA, hxB, hAB⟩ := t2_separation hne
      obtain ⟨n, hn, hn'⟩ := ((mapClusterPt_iff_frequently.1 h₁ A (hA.mem_nhds hyA)).and_eventually
        (hux.eventually (hB.mem_nhds hxB))).exists
      exact disjoint_left.1 hAB hn hn'
    exact h₂ ▸ hyK

private theorem tendsto_congr [T2Space X] [FirstCountableTopology X] {ι : Type} {l : Filter ι}
    {s : ι → X ≃ₜ X} (hs : Tendsto (fun i ↦ (s i).toContinuousMap) l (𝓝 (ContinuousMap.id X)))
    (hs' : Tendsto (fun i ↦ (s i).symm.toContinuousMap) l (𝓝 (ContinuousMap.id X))) :
    Tendsto (fun i ↦ (s i).onePointCongr.toContinuousMap) l
      (𝓝 (ContinuousMap.id (OnePoint X))) := by
  rw [ContinuousMap.tendsto_nhds_compactOpen] at hs hs' ⊢
  intro K hK U hU hKU
  have hKU : K ⊆ U := hKU
  by_cases hi : ∞ ∈ U
  · have hZ := ((isOpen_iff_of_mem hi).1 hU).2
    filter_upwards [hs' _ hZ _ (isClosed_trace hK).isOpen_compl fun z hz hz' ↦ hz (hKU hz')]
      with i h
    intro k hk
    induction k using OnePoint.rec with
    | infty => exact hi
    | coe k =>
      by_contra hc
      have h₁ : (s i).symm (s i k) ∈ ((↑) ⁻¹' K : Set X)ᶜ := h (show s i k ∈ _ from hc)
      rw [Homeomorph.symm_apply_apply] at h₁
      exact h₁ hk
  · have hKr : K ⊆ range ((↑) : X → OnePoint X) := fun k hk ↦
      ne_infty_iff_exists.1 fun h ↦ hi (h ▸ hKU hk)
    have hK' : IsCompact ((↑) ⁻¹' K : Set X) :=
      isOpenEmbedding_coe.isInducing.isCompact_preimage' hK hKr
    filter_upwards [hs _ hK' _ (hU.preimage continuous_coe) fun k hk ↦ hKU hk] with i h
    intro k hk
    obtain ⟨k, rfl⟩ := hKr hk
    exact h hk

/-- The homeomorphism group of the one-point compactification is not a topological group. -/
theorem not_compactOpen [T2Space X] [FirstCountableTopology X] (h : Discontinuous X) :
    ¬CompactOpenHomeoGroup (OnePoint X) := by
  intro hG
  obtain ⟨ι, l, s, t, o, hs, hs', ht, ht', hst⟩ := h
  let : TopologicalSpace (OnePoint X ≃ₜ OnePoint X) := compactOpenHomeoTopology _
  have key {r : ι → OnePoint X ≃ₜ OnePoint X} (h : Tendsto (fun i ↦ (r i).toContinuousMap) l
      (𝓝 (ContinuousMap.id (OnePoint X)))) : Tendsto r l (𝓝 (Homeomorph.refl (OnePoint X))) := by
    rw [nhds_induced, tendsto_comap_iff]
    exact h
  have h₁ := key (tendsto_congr hs hs')
  have h₂ := key (tendsto_congr ht ht')
  have h₃ := (hG.continuous_comp.tendsto (Homeomorph.refl _, Homeomorph.refl _)).comp
    (h₂.prodMk_nhds h₁)
  have h₄ := ((continuous_eval_const (F := C(OnePoint X, OnePoint X))
    (o : OnePoint X)).comp continuous_induced_dom).tendsto _ |>.comp h₃
  exact hst (isOpenEmbedding_coe.isInducing.tendsto_nhds_iff.2 h₄)

/-! ### Properties of the one-point compactification -/

section

variable [T2Space X] [HomogeneousSpace X] [Nontrivial X]

/-- All homeomorphisms have a fixed point. -/
theorem fixedPoint (h : Discontinuous X) : HomeomorphismFixedPointProperty (OnePoint X) :=
  ⟨fun f ↦ ⟨∞, fixes_infty h f⟩⟩

/-- If the homeomorphism group of the space is abelian, then so is the one of the one-point
compactification. -/
theorem abelian (h : Discontinuous X) (ha : AbelianHomeomorphismGroup X) :
    AbelianHomeomorphismGroup (OnePoint X) := by
  refine ⟨fun f g ↦ ?_⟩
  obtain ⟨f', hf⟩ := exists_eq_congr h f
  obtain ⟨g', hg⟩ := exists_eq_congr h g
  ext x
  induction x using OnePoint.rec with
  | infty => rw [fixes_infty h, fixes_infty h]
  | coe x =>
    change g (f x) = f (g x)
    rw [hf, hg, hg, hf]
    exact congrArg OnePoint.some (DFunLike.congr_fun (ha.out f' g') x)

/-- If the homeomorphism group of the space is periodic, then so is the one of the one-point
compactification. -/
theorem torsion (h : Discontinuous X) (ht : TorsionHomeomorphismGroup X) :
    TorsionHomeomorphismGroup (OnePoint X) := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨g, hg⟩ := exists_eq_congr h f
  obtain ⟨n, hn, hgn⟩ := ht.out g
  refine ⟨n, hn, funext fun x ↦ ?_⟩
  induction x using OnePoint.rec with
  | infty => exact Function.iterate_fixed (fixes_infty h f) n
  | coe x =>
    have h1 (m : ℕ) : (f : OnePoint X → OnePoint X)^[m] x = ((g : X → X)^[m] x : X) := by
      induction m with
      | zero => rfl
      | succ m ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih, hg]
    rw [h1, hgn]
    rfl

omit [T2Space X] [Nontrivial X] in
/-- The one-point compactification of a homogeneous space has at most two orbits. -/
theorem finitelyManyOrbits [Nonempty X] : FinitelyManyOrbitsSpace (OnePoint X) := by
  refine ⟨Finite.of_surjective (fun b : Bool ↦ (⟦if b then ∞ else
    ((Classical.arbitrary X : X) : OnePoint X)⟧ : Quotient (homeoOrbitSetoid (OnePoint X)))) ?_⟩
  refine Quotient.ind fun x ↦ ?_
  induction x using OnePoint.rec with
  | infty => exact ⟨true, rfl⟩
  | coe x =>
    obtain ⟨h, hh⟩ := HomogeneousSpace.out (Classical.arbitrary X) x
    exact ⟨false, Quotient.sound ⟨h.onePointCongr, congrArg OnePoint.some hh⟩⟩

/-- The point at infinity is an orbit, so the space is not homogeneous. -/
theorem not_homogeneous (h : Discontinuous X) : ¬HomogeneousSpace (OnePoint X) := by
  intro hX
  obtain ⟨f, hf⟩ := hX.out ∞ ((Classical.arbitrary X : X) : OnePoint X)
  exact coe_ne_infty _ (hf.symm.trans (fixes_infty h f))

/-- The orbit of the point at infinity is not open if the space is not compact. -/
theorem not_openOrbits [NoncompactSpace X] (h : Discontinuous X) :
    ¬OpenOrbitsSpace (OnePoint X) := by
  intro hX
  have h1 : {y : OnePoint X | ∃ h : OnePoint X ≃ₜ OnePoint X, h ∞ = y} = {∞} := by
    ext y
    exact ⟨fun ⟨f, hf⟩ ↦ hf.symm.trans (fixes_infty h f), fun h ↦ ⟨Homeomorph.refl _, h.symm⟩⟩
  obtain ⟨x, hx⟩ := denseRange_coe.exists_mem_open (h1 ▸ hX.out ∞) ⟨∞, rfl⟩
  exact coe_ne_infty x hx

/-- If the space is not countable dense homogeneous, then neither is its one-point
compactification. -/
theorem not_cdh [NoncompactSpace X] (h : Discontinuous X)
    (hX : ¬CountableDenseHomogeneousSpace X) :
    ¬CountableDenseHomogeneousSpace (OnePoint X) := by
  refine fun hY ↦ hX ⟨fun D₁ D₂ h₁ h₁' h₂ h₂' ↦ ?_⟩
  obtain ⟨f, hf⟩ := hY.out ((↑) '' D₁) ((↑) '' D₂) (h₁.image _)
    (denseRange_coe.dense_image continuous_coe h₁') (h₂.image _)
    (denseRange_coe.dense_image continuous_coe h₂')
  obtain ⟨r, hr⟩ := exists_eq_congr h f
  refine ⟨r, coe_injective.image_injective ?_⟩
  rw [← hf, image_image, image_image]
  exact image_congr fun x _ ↦ (hr x).symm

end

/-- If the homeomorphism group of the space is uncountable, then so is the one of the one-point
compactification. -/
theorem not_countable (hX : ¬CountableHomeomorphismGroup X) :
    ¬CountableHomeomorphismGroup (OnePoint X) := by
  rintro ⟨h⟩
  refine hX ⟨(show Function.Injective fun f : X ≃ₜ X ↦ f.onePointCongr from
    fun f g hfg ↦ Homeomorph.ext fun x ↦ coe_injective ?_).countable⟩
  exact DFunLike.congr_fun hfg (x : OnePoint X)

end TopologyByExample.OnePointHomeomorphisms
