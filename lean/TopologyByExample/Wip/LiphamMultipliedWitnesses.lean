/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.LiphamPortWitnesses

/-!
# Multiplying a point of a Lipham space

Let `X` be a `T₁` space, `p` a non-isolated point and `I` an index set. The space
`MultipliedPoint X p I` replaces `p` by one copy for every index, and carries the final topology
for the maps `MultipliedPoint.sigma i : X → MultipliedPoint X p I` sending `p` to its `i`-th copy;
each of them is an open embedding. Collapsing the copies gives a continuous open map back to `X`.
With two copies this is `BaireMiller.DoubledPoint`.

If `X` is preconnected, without a dispersion point and with the core intersection property with
respect to a set avoiding `p`, the multiplied space is biconnected and has no dispersion point.
Two copies of `p` are never separated by disjoint neighbourhoods, while for Hausdorff `X` every
other point is; so the multiplied space is not homogeneous, and it is not countable dense
homogeneous when `X` is separable. For infinite `I` it is not paracompact, and for uncountable
`I` it is not Lindelöf.

We record the values of the study properties for countably many copies of a point of the planar
Cantor tree set, of the complete metric amalgam and of the countable and uniform metric bridge
trees, for uncountably many copies of a point of the planar set, and for the doubled port
bouquets of the amalgam over the discrete natural numbers and over `ω₁`.

## Main declarations

* `TopologyByExample.MultipliedPoint`: the space with a point multiplied.
* `TopologyByExample.MultipliedPoint.biconnectedSpace`,
  `TopologyByExample.MultipliedPoint.not_hasDispersionPoint`: the Lipham property transfers.
* `TopologyByExample.MultipliedPoint.not_paracompactSpace`: infinitely many copies of a
  non-isolated point rule out paracompactness.
* The witnesses `MultipliedPlanar`, `UncountablyMultipliedPlanar`, `MultipliedAmalgam`,
  `MultipliedCountableBridge`, `MultipliedUniformBridge`, `DoubledPortNaturals` and
  `DoubledPortOmegaOne`, each with one declaration per property value.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

/-! ### Points that are not Hausdorff-separated -/

section NotSeparated

variable {Z : Type*} [TopologicalSpace Z]

theorem disjoint_nhds_homeomorph (e : Z ≃ₜ Z) {a b : Z} :
    Disjoint (𝓝 (e a)) (𝓝 (e b)) ↔ Disjoint (𝓝 a) (𝓝 b) := by
  rw [← e.map_nhds_eq, ← e.map_nhds_eq, Filter.disjoint_map e.injective]

/-- If a point is not separated by disjoint neighbourhoods from some other point, while another
point is separated from every other point, the space is not homogeneous. -/
theorem not_homogeneousSpace_of_not_disjoint_nhds {s w z : Z} (hw : w ≠ s)
    (hs : ¬Disjoint (𝓝 s) (𝓝 w)) (hz : ∀ v, v ≠ z → Disjoint (𝓝 z) (𝓝 v)) :
    ¬HomogeneousSpace Z := by
  intro hh
  obtain ⟨e, he⟩ := hh.out s z
  apply hs
  rw [← disjoint_nhds_homeomorph e, he]
  exact hz _ (by rw [← he]; exact e.injective.ne hw)

/-- If a countable dense set consists of points separated from every other point, and some point
is not separated from another one, the space is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace_of_not_disjoint_nhds {Q : Set Z} (hQc : Q.Countable)
    (hQd : Dense Q) {s w : Z} (hw : w ≠ s) (hs : ¬Disjoint (𝓝 s) (𝓝 w))
    (hQ : ∀ z ∈ Q, ∀ v, v ≠ z → Disjoint (𝓝 z) (𝓝 v)) : ¬CountableDenseHomogeneousSpace Z := by
  intro hc
  obtain ⟨e, he⟩ := hc.out (insert s Q) Q (hQc.insert s) (hQd.mono (subset_insert s Q)) hQc hQd
  have hes : e s ∈ Q := he ▸ mem_image_of_mem e (mem_insert s Q)
  apply hs
  rw [← disjoint_nhds_homeomorph e]
  exact hQ _ hes _ (e.injective.ne hw)

end NotSeparated

/-- A non-isolated point has a nontrivial punctured neighbourhood filter. -/
theorem neBot_of_not_isOpen {X : Type*} [TopologicalSpace X] {p : X}
    (hni : ¬IsOpen ({p} : Set X)) : (𝓝[≠] p).NeBot :=
  ⟨fun h ↦ hni ((isOpen_singleton_iff_punctured_nhds p).mpr h)⟩

/-! ### Multiplying a point -/

/-- The space `X` with the point `p` replaced by one copy for every index in `I`. -/
inductive MultipliedPoint (X : Type*) (p : X) (I : Type*)
  /-- A point of `X` other than `p`. -/
  | pt (x : X) (hx : x ≠ p)
  /-- The copy of `p` with index `i`. -/
  | copy (i : I)

namespace MultipliedPoint

section Carrier

variable {X : Type*} {p : X} {I : Type*}

open scoped Classical in
/-- The `i`-th copy of `X`: it sends `p` to its copy with index `i` and fixes the other
points. -/
def sigma (i : I) (x : X) : MultipliedPoint X p I := if hx : x = p then copy i else pt x hx

/-- The map collapsing every copy of `p` to `p`. -/
def proj : MultipliedPoint X p I → X
  | pt x _ => x
  | copy _ => p

theorem sigma_self (i : I) : sigma i p = (copy i : MultipliedPoint X p I) := by simp [sigma]

theorem sigma_of_ne (i : I) {x : X} (hx : x ≠ p) :
    sigma i x = (pt x hx : MultipliedPoint X p I) := by
  simp [sigma, hx]

theorem proj_sigma (i : I) (x : X) : proj (sigma (p := p) i x) = x := by
  by_cases hx : x = p
  · rw [hx, sigma_self]
    rfl
  · rw [sigma_of_ne i hx]
    rfl

theorem sigma_injective (i : I) : Function.Injective (sigma (p := p) i) :=
  Function.LeftInverse.injective (proj_sigma i)

theorem copy_injective : Function.Injective (copy : I → MultipliedPoint X p I) :=
  fun _ _ h ↦ copy.inj h

theorem sigma_eq_copy {i j : I} {x : X} :
    sigma (p := p) i x = copy j ↔ x = p ∧ i = j := by
  by_cases hx : x = p
  · rw [hx, sigma_self]
    constructor
    · intro h
      exact ⟨rfl, copy_injective h⟩
    · rintro ⟨-, rfl⟩
      rfl
  · rw [sigma_of_ne i hx]
    constructor
    · intro h
      cases h
    · rintro ⟨h, -⟩
      exact (hx h).elim

theorem sigma_eq_sigma {i j : I} {x y : X} :
    sigma (p := p) i x = sigma j y ↔ x = y ∧ (x = p → i = j) := by
  constructor
  · intro h
    have hxy : x = y := by simpa only [proj_sigma] using congrArg proj h
    subst hxy
    refine ⟨rfl, fun hx ↦ ?_⟩
    rw [hx, sigma_self, sigma_self] at h
    exact copy.inj h
  · rintro ⟨rfl, h⟩
    by_cases hx : x = p
    · rw [hx, sigma_self, sigma_self, h hx]
    · rw [sigma_of_ne i hx, sigma_of_ne j hx]

theorem exists_sigma [Nonempty I] (z : MultipliedPoint X p I) : ∃ i x, sigma i x = z := by
  cases z with
  | pt x hx => exact ⟨Classical.arbitrary I, x, sigma_of_ne _ hx⟩
  | copy i => exact ⟨i, p, sigma_self i⟩

theorem iUnion_range_sigma [Nonempty I] : ⋃ i, range (sigma (p := p) (I := I) i) = univ :=
  eq_univ_of_forall fun z ↦ mem_iUnion.mpr (let ⟨i, x, h⟩ := exists_sigma z; ⟨i, x, h⟩)

theorem surjective_proj [Nonempty I] : Function.Surjective (proj : MultipliedPoint X p I → X) :=
  fun x ↦ ⟨sigma (Classical.arbitrary I) x, proj_sigma _ x⟩

theorem nontrivial [Nontrivial X] [Nonempty I] : Nontrivial (MultipliedPoint X p I) :=
  (sigma_injective (p := p) (Classical.arbitrary I)).nontrivial

theorem proj_fiber_subsingleton {m : X} (hm : m ≠ p) :
    (proj ⁻¹' {m} : Set (MultipliedPoint X p I)).Subsingleton := by
  intro y hy z hz
  cases y with
  | copy i =>
    have h : p = m := hy
    exact (hm h.symm).elim
  | pt x hx =>
    cases z with
    | copy j =>
      have h : p = m := hz
      exact (hm h.symm).elim
    | pt x' hx' =>
      have h1 : x = m := hy
      have h2 : x' = m := hz
      subst h1
      subst h2
      rfl

end Carrier

section Topology

variable {X : Type*} [TopologicalSpace X] {p : X} {I : Type*}

instance : TopologicalSpace (MultipliedPoint X p I) :=
  ⨆ i, TopologicalSpace.coinduced (sigma i) ‹_›

theorem isOpen_iff {V : Set (MultipliedPoint X p I)} :
    IsOpen V ↔ ∀ i, IsOpen (sigma i ⁻¹' V) :=
  isOpen_iSup_iff

theorem isClosed_iff {V : Set (MultipliedPoint X p I)} :
    IsClosed V ↔ ∀ i, IsClosed (sigma i ⁻¹' V) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

theorem continuous_sigma (i : I) : Continuous (sigma (p := p) i) :=
  continuous_iSup_rng continuous_coinduced_rng

theorem continuous_iff {Z : Type*} [TopologicalSpace Z] {f : MultipliedPoint X p I → Z} :
    Continuous f ↔ ∀ i, Continuous (f ∘ sigma i) :=
  continuous_iSup_dom.trans (forall_congr' fun _ ↦ continuous_coinduced_dom)

theorem continuous_proj : Continuous (proj : MultipliedPoint X p I → X) :=
  continuous_iff.mpr fun i ↦ by
    rw [show proj ∘ sigma (p := p) i = id from funext (proj_sigma i)]
    exact continuous_id

omit [TopologicalSpace X] in
theorem preimage_sigma_image (i j : I) (U : Set X) :
    sigma j ⁻¹' (sigma (p := p) i '' U) = {x | x ∈ U ∧ (x = p → j = i)} := by
  ext x
  constructor
  · rintro ⟨y, hy, h⟩
    obtain ⟨rfl, h'⟩ := sigma_eq_sigma.mp h
    exact ⟨hy, fun hx ↦ (h' hx).symm⟩
  · rintro ⟨hx, h⟩
    exact ⟨x, hx, sigma_eq_sigma.mpr ⟨rfl, fun hx' ↦ (h hx').symm⟩⟩

theorem isOpenMap_sigma [T1Space X] (i : I) : IsOpenMap (sigma (p := p) i) := by
  intro U hU
  refine isOpen_iff.mpr fun j ↦ ?_
  rw [preimage_sigma_image]
  by_cases hji : j = i
  · convert hU using 1
    ext x
    exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, fun _ ↦ hji⟩⟩
  · have he : {x | x ∈ U ∧ (x = p → j = i)} = U \ {p} := by
      ext x
      exact ⟨fun h ↦ ⟨h.1, fun hx ↦ hji (h.2 hx)⟩, fun h ↦ ⟨h.1, fun hx ↦ (h.2 hx).elim⟩⟩
    rw [he]
    exact hU.sdiff isClosed_singleton

theorem isOpenEmbedding_sigma [T1Space X] (i : I) : IsOpenEmbedding (sigma (p := p) i) :=
  .of_continuous_injective_isOpenMap (continuous_sigma i) (sigma_injective i) (isOpenMap_sigma i)

theorem t1Space [T1Space X] : T1Space (MultipliedPoint X p I) :=
  ⟨fun _ ↦ isClosed_iff.mpr fun i ↦
    (subsingleton_singleton.preimage (sigma_injective i)).finite.isClosed⟩

theorem isOpenMap_proj [Nonempty I] : IsOpenMap (proj : MultipliedPoint X p I → X) := by
  intro U hU
  have he : proj '' U = ⋃ i, sigma i ⁻¹' U := by
    ext x
    simp only [mem_image, mem_iUnion, mem_preimage]
    constructor
    · rintro ⟨z, hz, rfl⟩
      obtain ⟨i, y, rfl⟩ := exists_sigma z
      exact ⟨i, by rwa [proj_sigma]⟩
    · rintro ⟨i, hi⟩
      exact ⟨_, hi, proj_sigma i x⟩
  rw [he]
  exact isOpen_iUnion fun i ↦ isOpen_iff.mp hU i

/-- A neighbourhood of a non-isolated point contains another point. -/
theorem exists_ne_mem [(𝓝[≠] p).NeBot] {W : Set X} (hW : W ∈ 𝓝 p) : ∃ x ∈ W, x ≠ p := by
  obtain ⟨x, hxp, hxW⟩ := Filter.nonempty_of_mem (inter_mem_nhdsWithin {p}ᶜ hW)
  exact ⟨x, hxW, hxp⟩

/-- Two copies of a non-isolated point have no disjoint neighbourhoods. -/
theorem not_disjoint_nhds_copy [(𝓝[≠] p).NeBot] (i j : I) :
    ¬Disjoint (𝓝 (copy i : MultipliedPoint X p I)) (𝓝 (copy j)) := by
  intro h
  obtain ⟨U, hU, V, hV, hUV⟩ := Filter.disjoint_iff.mp h
  have hU' : sigma i ⁻¹' U ∈ 𝓝 p :=
    (continuous_sigma i).continuousAt.preimage_mem_nhds (by rwa [sigma_self])
  have hV' : sigma j ⁻¹' V ∈ 𝓝 p :=
    (continuous_sigma j).continuousAt.preimage_mem_nhds (by rwa [sigma_self])
  obtain ⟨x, ⟨hxU, hxV⟩, hxp⟩ := exists_ne_mem (inter_mem hU' hV')
  rw [mem_preimage, sigma_of_ne i hxp] at hxU
  rw [mem_preimage, sigma_of_ne j hxp] at hxV
  exact disjoint_left.mp hUV hxU hxV

/-- Over a Hausdorff space, a point other than the copies has disjoint neighbourhoods from
every other point. -/
theorem disjoint_nhds_pt [T2Space X] {x : X} (hx : x ≠ p) {w : MultipliedPoint X p I}
    (hw : w ≠ pt x hx) : Disjoint (𝓝 (pt x hx)) (𝓝 w) := by
  have hne : x ≠ proj w := by
    cases w with
    | pt y hy =>
      intro h
      change x = y at h
      subst h
      exact hw rfl
    | copy j => exact hx
  exact (continuous_proj.tendsto _).disjoint (disjoint_nhds_nhds.mpr hne)
    (continuous_proj.tendsto _)

theorem not_t2Space [(𝓝[≠] p).NeBot] {i j : I} (hij : i ≠ j) :
    ¬T2Space (MultipliedPoint X p I) := fun _ ↦
  not_disjoint_nhds_copy (X := X) (p := p) i j (disjoint_nhds_nhds.mpr fun h ↦ hij (copy.inj h))

theorem denseRange_sigma [(𝓝[≠] p).NeBot] (i : I) : DenseRange (sigma (p := p) i) := by
  refine fun z ↦ mem_closure_iff_nhds.mpr fun t ht ↦ ?_
  cases z with
  | pt x hx => exact ⟨pt x hx, mem_of_mem_nhds ht, x, sigma_of_ne i hx⟩
  | copy j =>
    have ht' : sigma j ⁻¹' t ∈ 𝓝 p :=
      (continuous_sigma j).continuousAt.preimage_mem_nhds (by rwa [sigma_self])
    obtain ⟨x, hxt, hxp⟩ := exists_ne_mem ht'
    refine ⟨sigma j x, hxt, x, ?_⟩
    rw [sigma_of_ne i hxp, sigma_of_ne j hxp]

theorem preconnectedSpace [PreconnectedSpace X] [(𝓝[≠] p).NeBot] [Nonempty I] :
    PreconnectedSpace (MultipliedPoint X p I) :=
  ⟨(denseRange_sigma (p := p) (Classical.arbitrary I)).closure_range ▸
    (isPreconnected_range (continuous_sigma _)).closure⟩

theorem isTotallyDisconnected_fiber [T1Space X] (m : X) :
    IsTotallyDisconnected (proj ⁻¹' {m} : Set (MultipliedPoint X p I)) := by
  by_cases hm : m = p
  · intro R hR hRc a ha b hb
    have hcopy : ∀ c ∈ R, ∃ i, c = copy i := by
      intro c hc
      cases c with
      | pt x hx =>
        have h : x = m := hR hc
        exact (hx (h.trans hm)).elim
      | copy i => exact ⟨i, rfl⟩
    obtain ⟨i, rfl⟩ := hcopy a ha
    by_contra hab
    have := t1Space (X := X) (p := p) (I := I)
    obtain ⟨z, hzR, ⟨x, rfl⟩, hzV⟩ := hRc (range (sigma i)) {copy i}ᶜ
      (isOpenEmbedding_sigma i).isOpen_range isClosed_singleton.isOpen_compl
      (fun z _ ↦ (em (z = copy i)).elim (fun h ↦ Or.inl ⟨p, (sigma_self i).trans h.symm⟩)
        Or.inr)
      ⟨copy i, ha, p, sigma_self i⟩ ⟨b, hb, Ne.symm hab⟩
    obtain ⟨j, hj⟩ := hcopy _ hzR
    exact hzV (by rw [(sigma_eq_copy.mp hj).1, sigma_self]; exact mem_singleton _)
  · exact fun R hR _ ↦ (proj_fiber_subsingleton hm).anti hR

/-- The core intersection property lifts to the multiplied space. -/
theorem coreIntersection [T1Space X] {E : Set X} (hE : p ∉ E) (h : CoreIntersection X E) :
    CoreIntersection (MultipliedPoint X p I) (proj ⁻¹' E) :=
  coreIntersection_of_light continuous_proj isTotallyDisconnected_fiber
    (fun _ hm ↦ proj_fiber_subsingleton fun e ↦ hE (e ▸ hm)) h

/-- Multiplying a non-isolated point outside a core keeps a preconnected space with the core
intersection property biconnected. -/
theorem biconnectedSpace [T1Space X] [PreconnectedSpace X] [(𝓝[≠] p).NeBot] [Nonempty I]
    {E : Set X} (hE : p ∉ E) (h : CoreIntersection X E) :
    BiconnectedSpace (MultipliedPoint X p I) :=
  have := preconnectedSpace (X := X) (p := p) (I := I)
  biconnectedSpace_of_core_intersection continuous_proj isTotallyDisconnected_fiber E
    (fun _ hm ↦ proj_fiber_subsingleton fun e ↦ hE (e ▸ hm)) h

/-- Multiplying a point of a nondegenerate preconnected space without a dispersion point
creates none. -/
theorem not_hasDispersionPoint [PreconnectedSpace X] [Nontrivial X] {i j : I} (hij : i ≠ j)
    (hX : ¬HasDispersionPoint X) : ¬HasDispersionPoint (MultipliedPoint X p I) := by
  intro h
  obtain ⟨z, hz⟩ := h.exists_point
  cases z with
  | copy k =>
    obtain ⟨l, hl⟩ : ∃ l, l ≠ k :=
      (em (i = k)).elim (fun h ↦ ⟨j, h ▸ hij.symm⟩) fun h ↦ ⟨i, h⟩
    obtain ⟨a, b, hab⟩ := exists_pair_ne X
    have hsub : range (sigma (p := p) l) ⊆ {copy k}ᶜ := by
      rintro _ ⟨x, rfl⟩ e
      exact hl (sigma_eq_copy.mp e).2
    exact hab (sigma_injective l
      (hz _ hsub (isPreconnected_range (continuous_sigma l)) ⟨a, rfl⟩ ⟨b, rfl⟩))
  | pt q hq =>
    have hnot : ¬IsTotallyDisconnected ({q}ᶜ : Set X) := fun ht ↦ hX { exists_point := ⟨q, ht⟩ }
    simp only [IsTotallyDisconnected, not_forall] at hnot
    obtain ⟨C, hCs, hCc, hCn⟩ := hnot
    have hsub : sigma i '' C ⊆ ({pt q hq}ᶜ : Set (MultipliedPoint X p I)) := by
      rintro _ ⟨x, hx, rfl⟩ e
      have he := congrArg proj e
      rw [proj_sigma] at he
      exact hCs hx he
    have hs := hz _ hsub (hCc.image _ (continuous_sigma i).continuousOn)
    exact hCn fun a ha b hb ↦ sigma_injective i (hs ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)

/-- A countable core avoiding `p` gives a countable dispersion set. -/
theorem hasCountableDispersionSet [T1Space X] {E : Set X} (hEc : E.Countable) (hE : p ∉ E)
    (h : CoreIntersection X E) : HasCountableDispersionSet (MultipliedPoint X p I) := by
  refine hasCountableDispersionSet_of_coreIntersection ?_ (coreIntersection hE h)
  exact Set.Countable.mono (s₂ := ⋃ k ∈ E, proj ⁻¹' {k})
    (fun z hz ↦ mem_biUnion (x := proj z) hz rfl)
    (hEc.biUnion fun k hk ↦ (proj_fiber_subsingleton (ne_of_mem_of_not_mem hk hE)).countable)

theorem not_hasCountableDispersionSet [Nonempty I] (h : ¬HasCountableDispersionSet X) :
    ¬HasCountableDispersionSet (MultipliedPoint X p I) := by
  intro hd
  obtain ⟨D, hc, ht⟩ := hd.exists_set
  let i := Classical.arbitrary I
  have hinj := sigma_injective (p := p) i
  apply h
  refine ⟨⟨sigma i ⁻¹' D, hc.preimage hinj, ?_⟩⟩
  intro C hs hC x hx y hy
  exact hinj (ht _ (image_subset_iff.mpr hs) (hC.image _ (continuous_sigma i).continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

theorem firstCountableTopology [T1Space X] [FirstCountableTopology X] [Nonempty I] :
    FirstCountableTopology (MultipliedPoint X p I) := by
  refine ⟨fun z ↦ ?_⟩
  obtain ⟨i, x, rfl⟩ := exists_sigma z
  rw [← (isOpenEmbedding_sigma i).map_nhds_eq x]
  infer_instance

theorem separableSpace [SeparableSpace X] [(𝓝[≠] p).NeBot] [Nonempty I] :
    SeparableSpace (MultipliedPoint X p I) :=
  (denseRange_sigma (Classical.arbitrary I)).separableSpace (continuous_sigma _)

theorem not_separableSpace [Nonempty I] (h : ¬SeparableSpace X) :
    ¬SeparableSpace (MultipliedPoint X p I) := fun _ ↦
  h ((surjective_proj (p := p) (I := I)).denseRange.separableSpace continuous_proj)

/-- Countably many copies of a second countable space make a second countable space. -/
theorem secondCountableTopology [T1Space X] [SecondCountableTopology X] [Countable I]
    [Nonempty I] : SecondCountableTopology (MultipliedPoint X p I) := by
  have (i : I) : SecondCountableTopology (range (sigma (p := p) i)) :=
    (isOpenEmbedding_sigma i).isEmbedding.toHomeomorph.symm.secondCountableTopology
  exact secondCountableTopology_of_countable_cover
    (fun i ↦ (isOpenEmbedding_sigma (p := p) i).isOpen_range) iUnion_range_sigma

theorem not_lindelofSpace [Nonempty I] (h : ¬LindelofSpace X) :
    ¬LindelofSpace (MultipliedPoint X p I) := fun _ ↦
  h (LindelofSpace.of_continuous_surjective continuous_proj (surjective_proj (p := p) (I := I)))

theorem isClosed_of_subset_range_copy [T1Space X] {S : Set (MultipliedPoint X p I)}
    (hS : S ⊆ range copy) : IsClosed S := by
  refine isClosed_iff.mpr fun i ↦ ?_
  have hsub : sigma i ⁻¹' S ⊆ {p} := fun x hx ↦ by
    obtain ⟨j, hj⟩ := hS hx
    exact (sigma_eq_copy.mp hj.symm).1
  exact (subsingleton_singleton.anti hsub).finite.isClosed

/-- Uncountably many copies form an uncountable closed discrete set. -/
theorem not_lindelofSpace_of_uncountable [T1Space X] [Uncountable I] :
    ¬LindelofSpace (MultipliedPoint X p I) := by
  intro _
  have hd : IsDiscrete (range (copy : I → MultipliedPoint X p I)) :=
    isDiscrete_iff_forall_mem_exists_isClosed.mpr fun s hs ↦
      ⟨s, isClosed_of_subset_range_copy hs, inter_eq_left.mpr hs⟩
  have hc := (isClosed_of_subset_range_copy (p := p) Subset.rfl).isLindelof.countable_of_isDiscrete
    hd
  exact not_countable (α := I) (countable_univ_iff.mp (by
    simpa using hc.preimage (copy_injective (X := X) (p := p))))

/-- Infinitely many copies of a non-isolated point rule out paracompactness: in a locally finite
refinement of the cover by the copies of `X`, every member around one copy of `p` meets every
neighbourhood of any other copy. -/
theorem not_paracompactSpace [T1Space X] [(𝓝[≠] p).NeBot] [Infinite I] :
    ¬ParacompactSpace (MultipliedPoint X p I) := by
  intro _
  obtain ⟨v, hvo, hvc, hvl, hvu⟩ := precise_refinement (fun i : I ↦ range (sigma (p := p) i))
    (fun i ↦ (isOpenEmbedding_sigma (p := p) i).isOpen_range) (iUnion_range_sigma (p := p))
  have hmem (i : I) : copy i ∈ v i := by
    have hi : (copy i : MultipliedPoint X p I) ∈ ⋃ j, v j := by
      rw [hvc]
      trivial
    obtain ⟨j, hj⟩ := mem_iUnion.mp hi
    obtain ⟨x, hx⟩ := hvu j hj
    obtain ⟨-, rfl⟩ := sigma_eq_copy.mp hx
    exact hj
  let i₀ := Classical.arbitrary I
  obtain ⟨N, hN, hfin⟩ := hvl (copy i₀)
  refine Set.infinite_univ.mono (fun i _ ↦ ?_) hfin
  have h1 : sigma i ⁻¹' v i ∈ 𝓝 p := (continuous_sigma i).continuousAt.preimage_mem_nhds
    (by rw [sigma_self]; exact (hvo i).mem_nhds (hmem i))
  have h2 : sigma i₀ ⁻¹' N ∈ 𝓝 p :=
    (continuous_sigma i₀).continuousAt.preimage_mem_nhds (by rwa [sigma_self])
  obtain ⟨x, ⟨hx1, hx2⟩, hxp⟩ := exists_ne_mem (inter_mem h1 h2)
  rw [mem_preimage, sigma_of_ne _ hxp] at hx1 hx2
  exact ⟨_, hx1, hx2⟩

theorem baireSpace [T1Space X] [BaireSpace X] [Nonempty I] :
    BaireSpace (MultipliedPoint X p I) :=
  baireSpace_of_dense_iUnion_range (fun i ↦ sigma (p := p) i) continuous_sigma
    isOpenMap_sigma (by rw [iUnion_range_sigma]; exact dense_univ)

theorem not_baireSpace [Nonempty I] (h : IsMeagre (univ : Set X)) :
    ¬BaireSpace (MultipliedPoint X p I) := fun _ ↦
  not_isMeagre_of_isOpen isOpen_univ ⟨copy (Classical.arbitrary I), trivial⟩
    (by simpa only [preimage_univ] using
      h.preimage_of_isOpenMap continuous_proj (isOpenMap_proj (p := p) (I := I)))

theorem not_locallyConnectedSpace [T1Space X] [Nonempty I] (h : ¬LocallyConnectedSpace X) :
    ¬LocallyConnectedSpace (MultipliedPoint X p I) := fun _ ↦
  h (isOpenEmbedding_sigma (p := p) (Classical.arbitrary I)).locallyConnectedSpace

/-- If `X` is a nondegenerate biconnected metric space, the multiplied space is not
σ-compact. -/
theorem not_sigmaCompactSpace {Y : Type*} [MetricSpace Y] [BiconnectedSpace Y] [Nontrivial Y]
    {q : Y} [Nonempty I] : ¬SigmaCompactSpace (MultipliedPoint Y q I) := by
  intro _
  have hsc : IsSigmaCompact (univ : Set Y) := by
    rw [← (surjective_proj (p := q) (I := I)).range_eq]
    exact isSigmaCompact_range continuous_proj
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  exact hab (isTotallyDisconnected_of_isSigmaCompact_of_biconnectedSpace hsc univ Subset.rfl
    isPreconnected_univ trivial trivial)

theorem not_homogeneousSpace [T2Space X] [(𝓝[≠] p).NeBot] {i j : I} (hij : i ≠ j) {x : X}
    (hx : x ≠ p) : ¬HomogeneousSpace (MultipliedPoint X p I) :=
  not_homogeneousSpace_of_not_disjoint_nhds (s := copy i) (w := copy j) (z := pt x hx)
    (fun h ↦ hij (copy.inj h).symm) (not_disjoint_nhds_copy i j)
    fun _ hv ↦ disjoint_nhds_pt hx hv

/-- Over a separable Hausdorff space, a countable dense set off the copies of `p` cannot be
carried onto the same set with one copy added. -/
theorem not_countableDenseHomogeneousSpace [T2Space X] [SeparableSpace X] [(𝓝[≠] p).NeBot]
    {i j : I} (hij : i ≠ j) : ¬CountableDenseHomogeneousSpace (MultipliedPoint X p I) := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  refine not_countableDenseHomogeneousSpace_of_not_disjoint_nhds
    ((hDc.mono sdiff_subset).image (sigma (p := p) i))
    ((denseRange_sigma i).dense_image (continuous_sigma i) (hDd.sdiff_singleton p))
    (s := copy i) (w := copy j) (fun h ↦ hij (copy.inj h).symm) (not_disjoint_nhds_copy i j) ?_
  rintro _ ⟨x, ⟨-, hxp⟩, rfl⟩ v hv
  rw [sigma_of_ne i hxp] at hv ⊢
  exact disjoint_nhds_pt hxp hv

end Topology

end MultipliedPoint

/-! ### Doubled points and closed subspaces -/

/-- A closed subspace avoiding the doubled point stays a closed subspace of the doubled space, so
a non-paracompact one rules out paracompactness. -/
theorem doubledPoint_not_paracompactSpace {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]
    {p₀ : X} {f : Z → X} (hf : IsClosedEmbedding f) (hp : p₀ ∉ range f)
    (hZ : ¬ParacompactSpace Z) : ¬ParacompactSpace (BaireMiller.DoubledPoint X p₀) := by
  intro _
  have hc : IsClosed
      (BaireMiller.DoubledPoint.of '' range f : Set (BaireMiller.DoubledPoint X p₀)) := by
    rw [← isOpen_compl_iff]
    refine ⟨?_, fun _ ↦ ⟨(range f)ᶜ, hf.isClosed_range.isOpen_compl, hp,
      fun x hx _ ⟨y, hy, he⟩ ↦ hx (BaireMiller.DoubledPoint.of_injective he ▸ hy)⟩⟩
    rw [preimage_compl, BaireMiller.DoubledPoint.of_injective.preimage_image]
    exact hf.isClosed_range.isOpen_compl
  have he : IsClosedEmbedding (BaireMiller.DoubledPoint.of (p₀ := p₀) ∘ f) :=
    ⟨LiphamDoubled.isOpenEmbedding_of.isEmbedding.comp hf.isEmbedding, by
      rw [range_comp]
      exact hc⟩
  exact hZ he.paracompactSpace

/-! ### Port bouquets of the amalgam: a bulk point -/

namespace LiphamPort

open PortBouquet LiphamAmalgam LiphamDoubled

/-- A point off the ports in one copy of the amalgam. -/
def bulkPoint (B : Type) [Nonempty B] : Over B :=
  copy B port (Classical.arbitrary B) exists_notMem.choose

variable (B : Type) [TopologicalSpace B]

/-- The bouquet has the core intersection property with respect to the shared ports over the
core of the amalgam. -/
theorem coreIntersection [TotallyDisconnectedSpace B] :
    CoreIntersection (Over B) (project B port ⁻¹' amalgamCore) := by
  have hD : ∀ k ∈ amalgamCore, (project B port ⁻¹' {k}).Subsingleton := by
    intro k hk x hx y hy
    have hkP : k ∈ ports := mem_insert_of_mem _ hk
    have hne : (⟨k, hkP⟩ : ports) ≠ port := fun h ↦ amalgamPoint_notMem (by
      have := congrArg Subtype.val h
      simp only [port] at this
      rwa [← this])
    let q : Other port := ⟨⟨k, hkP⟩, hne⟩
    exact (eq_shared_of_project_eq B port q hx).trans (eq_shared_of_project_eq B port q hy).symm
  exact coreIntersection_of_light (continuous_project B port)
    (isTotallyDisconnected_fiber B port ports_closed) hD amalgam_coreIntersection

omit [TopologicalSpace B] in
theorem bulkPoint_notMem_core [Nonempty B] : bulkPoint B ∉ project B port ⁻¹' amalgamCore := by
  intro h
  rw [mem_preimage, bulkPoint, project_copy] at h
  exact exists_notMem.choose_spec (mem_insert_of_mem _ h)

omit [TopologicalSpace B] in
theorem bulkPoint_notMem_range_base [Nonempty B] : bulkPoint B ∉ range (base B port) := by
  rintro ⟨b, hb⟩
  have h := congrArg (project B port) hb
  rw [← copy_base, bulkPoint, project_copy, project_copy] at h
  exact exists_notMem.choose_spec (h ▸ port.property)

end LiphamPort

/-! ### The witnesses -/

namespace LiphamMultiplied

open LiphamDoubled MultipliedPoint BaireMiller

/-- The chosen point of the planar Cantor tree set is not isolated. -/
instance planarPoint_neBot : (𝓝[≠] planarPoint).NeBot :=
  neBot_of_not_isOpen DoubledPlanar.not_isOpen_singleton

/-- The chosen point of the amalgam is not isolated. -/
instance amalgamPoint_neBot : (𝓝[≠] amalgamPoint).NeBot :=
  neBot_of_not_isOpen DoubledAmalgam.not_isOpen_singleton

/-- The chosen point of the countable metric bridge tree is not isolated. -/
instance countableBridgePoint_neBot : (𝓝[≠] bridgePoint ℕ).NeBot :=
  neBot_of_not_isOpen DoubledCountableBridge.not_isOpen_singleton

/-- The chosen point of the uniform metric bridge tree is not isolated. -/
instance uniformBridgePoint_neBot : (𝓝[≠] bridgePoint SequentialBridge.I).NeBot :=
  neBot_of_not_isOpen DoubledUniformMetricBridge.not_isOpen_singleton

/-- The planar Cantor tree set with a non-core point replaced by countably many copies. -/
abbrev MultipliedPlanar := MultipliedPoint MetricZFC.Planar planarPoint ℕ

namespace MultipliedPlanar

theorem nontrivial : Nontrivial MultipliedPlanar := by
  exact MultipliedPoint.nontrivial

theorem t1Space : T1Space MultipliedPlanar := by
  exact MultipliedPoint.t1Space

theorem biconnectedSpace : BiconnectedSpace MultipliedPlanar := by
  exact MultipliedPoint.biconnectedSpace planarPoint_notMem planar_coreIntersection

theorem not_hasDispersionPoint : ¬HasDispersionPoint MultipliedPlanar := by
  exact MultipliedPoint.not_hasDispersionPoint (zero_ne_one (α := ℕ)) MetricZFC.planar_no_dispersion

theorem not_t2Space : ¬T2Space MultipliedPlanar := by
  exact MultipliedPoint.not_t2Space (zero_ne_one (α := ℕ))

theorem not_regularSpace : ¬RegularSpace MultipliedPlanar :=
  have := t1Space
  not_regularSpace_of_not_t2Space not_t2Space

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace MultipliedPlanar :=
  have := t1Space
  not_completelyRegularSpace_of_not_t2Space not_t2Space

theorem not_normalSpace : ¬NormalSpace MultipliedPlanar :=
  have := t1Space
  not_normalSpace_of_not_t2Space not_t2Space

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace MultipliedPlanar :=
  have := t1Space
  not_perfectlyNormalSpace_of_not_t2Space not_t2Space

theorem not_metrizableSpace : ¬MetrizableSpace MultipliedPlanar :=
  not_metrizableSpace_of_not_t2Space not_t2Space

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace MultipliedPlanar :=
  not_isCompletelyMetrizableSpace_of_not_t2Space not_t2Space

theorem firstCountableTopology : FirstCountableTopology MultipliedPlanar := by
  exact MultipliedPoint.firstCountableTopology

theorem not_paracompactSpace : ¬ParacompactSpace MultipliedPlanar := by
  exact MultipliedPoint.not_paracompactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace MultipliedPlanar := by
  exact MultipliedPoint.not_locallyConnectedSpace
    not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace MultipliedPlanar := by
  exact MultipliedPoint.not_homogeneousSpace (zero_ne_one (α := ℕ))
    (exists_ne planarPoint).choose_spec

theorem separableSpace : SeparableSpace MultipliedPlanar := MultipliedPoint.separableSpace

theorem secondCountableTopology : SecondCountableTopology MultipliedPlanar :=
  MultipliedPoint.secondCountableTopology

theorem lindelofSpace : LindelofSpace MultipliedPlanar :=
  have := secondCountableTopology
  inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet MultipliedPlanar :=
  MultipliedPoint.hasCountableDispersionSet planarCore_countable planarPoint_notMem
    planar_coreIntersection

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace MultipliedPlanar :=
  MultipliedPoint.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace MultipliedPlanar :=
  fun _ ↦ not_sigmaCompactSpace inferInstance

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace MultipliedPlanar :=
  MultipliedPoint.not_countableDenseHomogeneousSpace (zero_ne_one (α := ℕ))

end MultipliedPlanar

/-- The planar Cantor tree set with a non-core point replaced by uncountably many copies. -/
abbrev UncountablyMultipliedPlanar := MultipliedPoint MetricZFC.Planar planarPoint OmegaOne

namespace UncountablyMultipliedPlanar

theorem nontrivial : Nontrivial UncountablyMultipliedPlanar := by
  exact MultipliedPoint.nontrivial

theorem t1Space : T1Space UncountablyMultipliedPlanar := by
  exact MultipliedPoint.t1Space

theorem biconnectedSpace : BiconnectedSpace UncountablyMultipliedPlanar := by
  exact MultipliedPoint.biconnectedSpace planarPoint_notMem planar_coreIntersection

theorem not_hasDispersionPoint : ¬HasDispersionPoint UncountablyMultipliedPlanar := by
  obtain ⟨i, j, hij⟩ := exists_pair_ne OmegaOne
  exact MultipliedPoint.not_hasDispersionPoint hij MetricZFC.planar_no_dispersion

theorem not_t2Space : ¬T2Space UncountablyMultipliedPlanar := by
  obtain ⟨i, j, hij⟩ := exists_pair_ne OmegaOne
  exact MultipliedPoint.not_t2Space hij

theorem not_regularSpace : ¬RegularSpace UncountablyMultipliedPlanar :=
  have := t1Space
  not_regularSpace_of_not_t2Space not_t2Space

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace UncountablyMultipliedPlanar :=
  have := t1Space
  not_completelyRegularSpace_of_not_t2Space not_t2Space

theorem not_normalSpace : ¬NormalSpace UncountablyMultipliedPlanar :=
  have := t1Space
  not_normalSpace_of_not_t2Space not_t2Space

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace UncountablyMultipliedPlanar :=
  have := t1Space
  not_perfectlyNormalSpace_of_not_t2Space not_t2Space

theorem not_metrizableSpace : ¬MetrizableSpace UncountablyMultipliedPlanar :=
  not_metrizableSpace_of_not_t2Space not_t2Space

theorem not_isCompletelyMetrizableSpace :
    ¬IsCompletelyMetrizableSpace UncountablyMultipliedPlanar :=
  not_isCompletelyMetrizableSpace_of_not_t2Space not_t2Space

theorem firstCountableTopology : FirstCountableTopology UncountablyMultipliedPlanar := by
  exact MultipliedPoint.firstCountableTopology

theorem not_paracompactSpace : ¬ParacompactSpace UncountablyMultipliedPlanar := by
  exact MultipliedPoint.not_paracompactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace UncountablyMultipliedPlanar := by
  exact MultipliedPoint.not_locallyConnectedSpace
    not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace UncountablyMultipliedPlanar := by
  obtain ⟨i, j, hij⟩ := exists_pair_ne OmegaOne
  exact MultipliedPoint.not_homogeneousSpace hij (exists_ne planarPoint).choose_spec

theorem separableSpace : SeparableSpace UncountablyMultipliedPlanar :=
  MultipliedPoint.separableSpace

theorem not_lindelofSpace : ¬LindelofSpace UncountablyMultipliedPlanar :=
  MultipliedPoint.not_lindelofSpace_of_uncountable

theorem not_secondCountableTopology : ¬SecondCountableTopology UncountablyMultipliedPlanar :=
  fun _ ↦ not_lindelofSpace inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet UncountablyMultipliedPlanar :=
  MultipliedPoint.hasCountableDispersionSet planarCore_countable planarPoint_notMem
    planar_coreIntersection

theorem not_compactSpace : ¬CompactSpace UncountablyMultipliedPlanar :=
  fun _ ↦ not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace UncountablyMultipliedPlanar := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace UncountablyMultipliedPlanar := by
  obtain ⟨i, j, hij⟩ := exists_pair_ne OmegaOne
  exact MultipliedPoint.not_countableDenseHomogeneousSpace hij

end UncountablyMultipliedPlanar

/-- The complete metric amalgam with a non-core point replaced by countably many copies. -/
abbrev MultipliedAmalgam := MultipliedPoint MetricZFC.Amalgam amalgamPoint ℕ

namespace MultipliedAmalgam

theorem nontrivial : Nontrivial MultipliedAmalgam := by
  exact MultipliedPoint.nontrivial

theorem t1Space : T1Space MultipliedAmalgam := by
  exact MultipliedPoint.t1Space

theorem biconnectedSpace : BiconnectedSpace MultipliedAmalgam := by
  exact MultipliedPoint.biconnectedSpace amalgamPoint_notMem amalgam_coreIntersection

theorem not_hasDispersionPoint : ¬HasDispersionPoint MultipliedAmalgam := by
  exact MultipliedPoint.not_hasDispersionPoint (zero_ne_one (α := ℕ))
    MetricZFC.amalgam_no_dispersion

theorem not_t2Space : ¬T2Space MultipliedAmalgam := by
  exact MultipliedPoint.not_t2Space (zero_ne_one (α := ℕ))

theorem not_regularSpace : ¬RegularSpace MultipliedAmalgam :=
  have := t1Space
  not_regularSpace_of_not_t2Space not_t2Space

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace MultipliedAmalgam :=
  have := t1Space
  not_completelyRegularSpace_of_not_t2Space not_t2Space

theorem not_normalSpace : ¬NormalSpace MultipliedAmalgam :=
  have := t1Space
  not_normalSpace_of_not_t2Space not_t2Space

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace MultipliedAmalgam :=
  have := t1Space
  not_perfectlyNormalSpace_of_not_t2Space not_t2Space

theorem not_metrizableSpace : ¬MetrizableSpace MultipliedAmalgam :=
  not_metrizableSpace_of_not_t2Space not_t2Space

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace MultipliedAmalgam :=
  not_isCompletelyMetrizableSpace_of_not_t2Space not_t2Space

theorem firstCountableTopology : FirstCountableTopology MultipliedAmalgam := by
  exact MultipliedPoint.firstCountableTopology

theorem not_paracompactSpace : ¬ParacompactSpace MultipliedAmalgam := by
  exact MultipliedPoint.not_paracompactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace MultipliedAmalgam := by
  exact MultipliedPoint.not_locallyConnectedSpace
    not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace MultipliedAmalgam := by
  exact MultipliedPoint.not_homogeneousSpace (zero_ne_one (α := ℕ))
    (exists_ne amalgamPoint).choose_spec

theorem not_separableSpace : ¬SeparableSpace MultipliedAmalgam :=
  MultipliedPoint.not_separableSpace MetricZFC.amalgam_not_separable

theorem not_secondCountableTopology : ¬SecondCountableTopology MultipliedAmalgam := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace MultipliedAmalgam :=
  MultipliedPoint.not_lindelofSpace amalgam_not_lindelofSpace

theorem not_compactSpace : ¬CompactSpace MultipliedAmalgam :=
  fun _ ↦ not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace MultipliedAmalgam := fun _ ↦
  not_lindelofSpace inferInstance

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace MultipliedAmalgam :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem baireSpace : BaireSpace MultipliedAmalgam := MultipliedPoint.baireSpace

theorem hasCountableDispersionSet : HasCountableDispersionSet MultipliedAmalgam :=
  MultipliedPoint.hasCountableDispersionSet amalgamCore_countable amalgamPoint_notMem
    amalgam_coreIntersection

end MultipliedAmalgam

/-- The countable metric bridge tree with a non-port point replaced by countably many copies. -/
abbrev MultipliedCountableBridge := MultipliedPoint MetricBridge.Countable (bridgePoint ℕ) ℕ

namespace MultipliedCountableBridge

theorem nontrivial : Nontrivial MultipliedCountableBridge := by
  have := bridge_t2Space ℕ
  have := bridge_nontrivial ℕ
  have := bridge_firstCountableTopology ℕ
  exact MultipliedPoint.nontrivial

theorem t1Space : T1Space MultipliedCountableBridge := by
  have := bridge_t2Space ℕ
  have := bridge_nontrivial ℕ
  have := bridge_firstCountableTopology ℕ
  exact MultipliedPoint.t1Space

theorem biconnectedSpace : BiconnectedSpace MultipliedCountableBridge := by
  have := bridge_t2Space ℕ
  have := bridge_nontrivial ℕ
  have := bridge_firstCountableTopology ℕ
  exact MultipliedPoint.biconnectedSpace (bridgePoint_notMem ℕ) (frame_coreIntersection _)

theorem not_hasDispersionPoint : ¬HasDispersionPoint MultipliedCountableBridge := by
  have := bridge_t2Space ℕ
  have := bridge_nontrivial ℕ
  have := bridge_firstCountableTopology ℕ
  exact MultipliedPoint.not_hasDispersionPoint (zero_ne_one (α := ℕ))
    (bridge_not_hasDispersionPoint ℕ)

theorem not_t2Space : ¬T2Space MultipliedCountableBridge := by
  exact MultipliedPoint.not_t2Space (zero_ne_one (α := ℕ))

theorem not_regularSpace : ¬RegularSpace MultipliedCountableBridge :=
  have := t1Space
  not_regularSpace_of_not_t2Space not_t2Space

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace MultipliedCountableBridge :=
  have := t1Space
  not_completelyRegularSpace_of_not_t2Space not_t2Space

theorem not_normalSpace : ¬NormalSpace MultipliedCountableBridge :=
  have := t1Space
  not_normalSpace_of_not_t2Space not_t2Space

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace MultipliedCountableBridge :=
  have := t1Space
  not_perfectlyNormalSpace_of_not_t2Space not_t2Space

theorem not_metrizableSpace : ¬MetrizableSpace MultipliedCountableBridge :=
  not_metrizableSpace_of_not_t2Space not_t2Space

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace MultipliedCountableBridge :=
  not_isCompletelyMetrizableSpace_of_not_t2Space not_t2Space

theorem firstCountableTopology : FirstCountableTopology MultipliedCountableBridge := by
  have := bridge_t2Space ℕ
  have := bridge_nontrivial ℕ
  have := bridge_firstCountableTopology ℕ
  exact MultipliedPoint.firstCountableTopology

theorem not_paracompactSpace : ¬ParacompactSpace MultipliedCountableBridge := by
  have := bridge_t2Space ℕ
  have := bridge_nontrivial ℕ
  have := bridge_firstCountableTopology ℕ
  exact MultipliedPoint.not_paracompactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace MultipliedCountableBridge := by
  have := bridge_t2Space ℕ
  have := bridge_nontrivial ℕ
  have := bridge_firstCountableTopology ℕ
  exact MultipliedPoint.not_locallyConnectedSpace
    not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace MultipliedCountableBridge := by
  have := bridge_t2Space ℕ
  have := bridge_nontrivial ℕ
  have := bridge_firstCountableTopology ℕ
  exact MultipliedPoint.not_homogeneousSpace (zero_ne_one (α := ℕ))
    (exists_ne (bridgePoint ℕ)).choose_spec

theorem not_separableSpace : ¬SeparableSpace MultipliedCountableBridge :=
  MultipliedPoint.not_separableSpace (bridge_not_separableSpace ℕ)

theorem not_secondCountableTopology : ¬SecondCountableTopology MultipliedCountableBridge := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace MultipliedCountableBridge :=
  MultipliedPoint.not_lindelofSpace (MetricBridge.notLindelof (A := ℕ))

theorem not_compactSpace : ¬CompactSpace MultipliedCountableBridge :=
  fun _ ↦ not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace MultipliedCountableBridge := fun _ ↦
  not_lindelofSpace inferInstance

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace MultipliedCountableBridge :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_baireSpace : ¬BaireSpace MultipliedCountableBridge :=
  MultipliedPoint.not_baireSpace (MetricBridge.meagre (A := ℕ))

theorem hasCountableDispersionSet : HasCountableDispersionSet MultipliedCountableBridge := by
  have := bridge_t2Space ℕ
  exact MultipliedPoint.hasCountableDispersionSet (countable_range _) (bridgePoint_notMem ℕ)
    (frame_coreIntersection _)

end MultipliedCountableBridge

/-- The uniform metric bridge tree with a non-port point replaced by countably many copies. -/
abbrev MultipliedUniformBridge :=
  MultipliedPoint MetricBridge.Uniform (bridgePoint SequentialBridge.I) ℕ

namespace MultipliedUniformBridge

theorem nontrivial : Nontrivial MultipliedUniformBridge := by
  have := bridge_t2Space SequentialBridge.I
  have := bridge_nontrivial SequentialBridge.I
  have := bridge_firstCountableTopology SequentialBridge.I
  exact MultipliedPoint.nontrivial

theorem t1Space : T1Space MultipliedUniformBridge := by
  have := bridge_t2Space SequentialBridge.I
  have := bridge_nontrivial SequentialBridge.I
  have := bridge_firstCountableTopology SequentialBridge.I
  exact MultipliedPoint.t1Space

theorem biconnectedSpace : BiconnectedSpace MultipliedUniformBridge := by
  have := bridge_t2Space SequentialBridge.I
  have := bridge_nontrivial SequentialBridge.I
  have := bridge_firstCountableTopology SequentialBridge.I
  exact MultipliedPoint.biconnectedSpace (bridgePoint_notMem SequentialBridge.I)
    (frame_coreIntersection _)

theorem not_hasDispersionPoint : ¬HasDispersionPoint MultipliedUniformBridge := by
  have := bridge_t2Space SequentialBridge.I
  have := bridge_nontrivial SequentialBridge.I
  have := bridge_firstCountableTopology SequentialBridge.I
  exact MultipliedPoint.not_hasDispersionPoint (zero_ne_one (α := ℕ))
    (bridge_not_hasDispersionPoint SequentialBridge.I)

theorem not_t2Space : ¬T2Space MultipliedUniformBridge := by
  exact MultipliedPoint.not_t2Space (zero_ne_one (α := ℕ))

theorem not_regularSpace : ¬RegularSpace MultipliedUniformBridge :=
  have := t1Space
  not_regularSpace_of_not_t2Space not_t2Space

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace MultipliedUniformBridge :=
  have := t1Space
  not_completelyRegularSpace_of_not_t2Space not_t2Space

theorem not_normalSpace : ¬NormalSpace MultipliedUniformBridge :=
  have := t1Space
  not_normalSpace_of_not_t2Space not_t2Space

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace MultipliedUniformBridge :=
  have := t1Space
  not_perfectlyNormalSpace_of_not_t2Space not_t2Space

theorem not_metrizableSpace : ¬MetrizableSpace MultipliedUniformBridge :=
  not_metrizableSpace_of_not_t2Space not_t2Space

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace MultipliedUniformBridge :=
  not_isCompletelyMetrizableSpace_of_not_t2Space not_t2Space

theorem firstCountableTopology : FirstCountableTopology MultipliedUniformBridge := by
  have := bridge_t2Space SequentialBridge.I
  have := bridge_nontrivial SequentialBridge.I
  have := bridge_firstCountableTopology SequentialBridge.I
  exact MultipliedPoint.firstCountableTopology

theorem not_paracompactSpace : ¬ParacompactSpace MultipliedUniformBridge := by
  have := bridge_t2Space SequentialBridge.I
  have := bridge_nontrivial SequentialBridge.I
  have := bridge_firstCountableTopology SequentialBridge.I
  exact MultipliedPoint.not_paracompactSpace

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace MultipliedUniformBridge := by
  have := bridge_t2Space SequentialBridge.I
  have := bridge_nontrivial SequentialBridge.I
  have := bridge_firstCountableTopology SequentialBridge.I
  exact MultipliedPoint.not_locallyConnectedSpace
    not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace MultipliedUniformBridge := by
  have := bridge_t2Space SequentialBridge.I
  have := bridge_nontrivial SequentialBridge.I
  have := bridge_firstCountableTopology SequentialBridge.I
  exact MultipliedPoint.not_homogeneousSpace (zero_ne_one (α := ℕ))
    (exists_ne (bridgePoint SequentialBridge.I)).choose_spec

theorem not_separableSpace : ¬SeparableSpace MultipliedUniformBridge :=
  MultipliedPoint.not_separableSpace (bridge_not_separableSpace SequentialBridge.I)

theorem not_secondCountableTopology : ¬SecondCountableTopology MultipliedUniformBridge := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace MultipliedUniformBridge :=
  MultipliedPoint.not_lindelofSpace (MetricBridge.notLindelof (A := SequentialBridge.I))

theorem not_compactSpace : ¬CompactSpace MultipliedUniformBridge :=
  fun _ ↦ not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace MultipliedUniformBridge := fun _ ↦
  not_lindelofSpace inferInstance

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace MultipliedUniformBridge :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_baireSpace : ¬BaireSpace MultipliedUniformBridge :=
  MultipliedPoint.not_baireSpace (MetricBridge.meagre (A := SequentialBridge.I))

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet MultipliedUniformBridge :=
  MultipliedPoint.not_hasCountableDispersionSet MetricBridge.noCountable

end MultipliedUniformBridge

/-- The port bouquet of the amalgam over the discrete natural numbers with a bulk point doubled. -/
abbrev DoubledPortNaturals := DoubledPoint (LiphamPort.Over ℕ) (LiphamPort.bulkPoint ℕ)

namespace DoubledPortNaturals

theorem not_isOpen_singleton : ¬IsOpen ({LiphamPort.bulkPoint ℕ} : Set (LiphamPort.Over ℕ)) :=
  have := LiphamPort.t1Space ℕ
  have := (LiphamPort.biconnectedSpace_and ℕ).1
  not_isOpen_singleton_of_preconnectedSpace _

theorem nontrivial : Nontrivial DoubledPortNaturals := LiphamDoubled.nontrivial

theorem t1Space : T1Space DoubledPortNaturals :=
  have := LiphamPort.t1Space ℕ
  DoubledPoint.t1Space

theorem biconnectedSpace : BiconnectedSpace DoubledPortNaturals :=
  have := LiphamPort.t1Space ℕ
  have := (LiphamPort.biconnectedSpace_and ℕ).1
  LiphamDoubled.biconnectedSpace not_isOpen_singleton (LiphamPort.bulkPoint_notMem_core ℕ)
    (LiphamPort.coreIntersection ℕ)

theorem not_hasDispersionPoint : ¬HasDispersionPoint DoubledPortNaturals :=
  have := (LiphamPort.biconnectedSpace_and ℕ).1
  LiphamDoubled.not_hasDispersionPoint (LiphamPort.biconnectedSpace_and ℕ).2

theorem not_t2Space : ¬T2Space DoubledPortNaturals := DoubledPoint.not_t2Space not_isOpen_singleton

theorem not_regularSpace : ¬RegularSpace DoubledPortNaturals :=
  have := t1Space
  not_regularSpace_of_not_t2Space not_t2Space

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace DoubledPortNaturals :=
  have := t1Space
  not_completelyRegularSpace_of_not_t2Space not_t2Space

theorem not_normalSpace : ¬NormalSpace DoubledPortNaturals :=
  have := t1Space
  not_normalSpace_of_not_t2Space not_t2Space

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace DoubledPortNaturals :=
  have := t1Space
  not_perfectlyNormalSpace_of_not_t2Space not_t2Space

theorem not_metrizableSpace : ¬MetrizableSpace DoubledPortNaturals :=
  not_metrizableSpace_of_not_t2Space not_t2Space

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace DoubledPortNaturals :=
  not_isCompletelyMetrizableSpace_of_not_t2Space not_t2Space

theorem not_firstCountableTopology : ¬FirstCountableTopology DoubledPortNaturals :=
  LiphamDoubled.not_firstCountableTopology (LiphamPort.not_firstCountableTopology ℕ)

theorem not_separableSpace : ¬SeparableSpace DoubledPortNaturals :=
  LiphamDoubled.not_separableSpace (LiphamPort.not_separableSpace ℕ)

theorem not_secondCountableTopology : ¬SecondCountableTopology DoubledPortNaturals := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace DoubledPortNaturals :=
  LiphamDoubled.not_lindelofSpace (LiphamPort.not_lindelofSpace ℕ)

theorem not_compactSpace : ¬CompactSpace DoubledPortNaturals :=
  fun _ ↦ not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace DoubledPortNaturals := fun _ ↦
  not_lindelofSpace inferInstance

theorem paracompactSpace : ParacompactSpace DoubledPortNaturals :=
  have := LiphamPort.t1Space ℕ
  have := LiphamPort.paracompactSpace ℕ
  DoubledPoint.paracompactSpace

theorem baireSpace : BaireSpace DoubledPortNaturals :=
  have := LiphamPort.t1Space ℕ
  have := LiphamPort.baireSpace ℕ
  DoubledPoint.baireSpace not_isOpen_singleton

theorem hasCountableDispersionSet : HasCountableDispersionSet DoubledPortNaturals :=
  LiphamDoubled.hasCountableDispersionSet (LiphamPort.hasCountableDispersionSet ℕ)

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace DoubledPortNaturals :=
  have := LiphamPort.t2Space ℕ
  have := (LiphamPort.biconnectedSpace_and ℕ).1
  LiphamDoubled.not_locallyConnectedSpace not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace DoubledPortNaturals :=
  have := LiphamPort.t2Space ℕ
  DoubledPoint.not_homogeneousSpace not_isOpen_singleton (exists_ne (LiphamPort.bulkPoint
      ℕ)).choose_spec

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace DoubledPortNaturals :=
  not_separable_countableDenseHomogeneous not_separableSpace

end DoubledPortNaturals

/-- The port bouquet of the amalgam over `ω₁` with a bulk point doubled. -/
abbrev DoubledPortOmegaOne :=
  DoubledPoint (LiphamPort.Over OmegaOne) (LiphamPort.bulkPoint OmegaOne)

namespace DoubledPortOmegaOne

theorem not_isOpen_singleton : ¬IsOpen ({LiphamPort.bulkPoint OmegaOne} : Set (LiphamPort.Over
    OmegaOne)) :=
  have := LiphamPort.t1Space OmegaOne
  have := (LiphamPort.biconnectedSpace_and OmegaOne).1
  not_isOpen_singleton_of_preconnectedSpace _

theorem nontrivial : Nontrivial DoubledPortOmegaOne := LiphamDoubled.nontrivial

theorem t1Space : T1Space DoubledPortOmegaOne :=
  have := LiphamPort.t1Space OmegaOne
  DoubledPoint.t1Space

theorem biconnectedSpace : BiconnectedSpace DoubledPortOmegaOne :=
  have := LiphamPort.t1Space OmegaOne
  have := (LiphamPort.biconnectedSpace_and OmegaOne).1
  LiphamDoubled.biconnectedSpace not_isOpen_singleton (LiphamPort.bulkPoint_notMem_core OmegaOne)
    (LiphamPort.coreIntersection OmegaOne)

theorem not_hasDispersionPoint : ¬HasDispersionPoint DoubledPortOmegaOne :=
  have := (LiphamPort.biconnectedSpace_and OmegaOne).1
  LiphamDoubled.not_hasDispersionPoint (LiphamPort.biconnectedSpace_and OmegaOne).2

theorem not_t2Space : ¬T2Space DoubledPortOmegaOne := DoubledPoint.not_t2Space not_isOpen_singleton

theorem not_regularSpace : ¬RegularSpace DoubledPortOmegaOne :=
  have := t1Space
  not_regularSpace_of_not_t2Space not_t2Space

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace DoubledPortOmegaOne :=
  have := t1Space
  not_completelyRegularSpace_of_not_t2Space not_t2Space

theorem not_normalSpace : ¬NormalSpace DoubledPortOmegaOne :=
  have := t1Space
  not_normalSpace_of_not_t2Space not_t2Space

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace DoubledPortOmegaOne :=
  have := t1Space
  not_perfectlyNormalSpace_of_not_t2Space not_t2Space

theorem not_metrizableSpace : ¬MetrizableSpace DoubledPortOmegaOne :=
  not_metrizableSpace_of_not_t2Space not_t2Space

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace DoubledPortOmegaOne :=
  not_isCompletelyMetrizableSpace_of_not_t2Space not_t2Space

theorem not_firstCountableTopology : ¬FirstCountableTopology DoubledPortOmegaOne :=
  LiphamDoubled.not_firstCountableTopology (LiphamPort.not_firstCountableTopology OmegaOne)

theorem not_separableSpace : ¬SeparableSpace DoubledPortOmegaOne :=
  LiphamDoubled.not_separableSpace (LiphamPort.not_separableSpace OmegaOne)

theorem not_secondCountableTopology : ¬SecondCountableTopology DoubledPortOmegaOne := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace DoubledPortOmegaOne :=
  LiphamDoubled.not_lindelofSpace (LiphamPort.not_lindelofSpace OmegaOne)

theorem not_compactSpace : ¬CompactSpace DoubledPortOmegaOne :=
  fun _ ↦ not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace DoubledPortOmegaOne := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace DoubledPortOmegaOne :=
  doubledPoint_not_paracompactSpace
    (PortBouquet.isClosedEmbedding_base _ _ LiphamAmalgam.ports_closed)
    (LiphamPort.bulkPoint_notMem_range_base OmegaOne) LiphamSharp.omegaOne_not_paracompactSpace

theorem baireSpace : BaireSpace DoubledPortOmegaOne :=
  have := LiphamPort.t1Space OmegaOne
  have := LiphamPort.baireSpace OmegaOne
  DoubledPoint.baireSpace not_isOpen_singleton

theorem hasCountableDispersionSet : HasCountableDispersionSet DoubledPortOmegaOne :=
  LiphamDoubled.hasCountableDispersionSet (LiphamPort.hasCountableDispersionSet OmegaOne)

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace DoubledPortOmegaOne :=
  have := LiphamPort.t2Space OmegaOne
  have := (LiphamPort.biconnectedSpace_and OmegaOne).1
  LiphamDoubled.not_locallyConnectedSpace not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace DoubledPortOmegaOne :=
  have := LiphamPort.t2Space OmegaOne
  DoubledPoint.not_homogeneousSpace not_isOpen_singleton (exists_ne (LiphamPort.bulkPoint
      OmegaOne)).choose_spec

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace DoubledPortOmegaOne :=
  not_separable_countableDenseHomogeneous not_separableSpace

end DoubledPortOmegaOne

end LiphamMultiplied

end TopologyByExample
