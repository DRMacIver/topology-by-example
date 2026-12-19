/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.LiphamRefinedWitnesses
public import TopologyByExample.Wip.LiphamMultipliedWitnesses
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence

/-!
# Glued blow-ups of a point

Given a space `X`, a point `p` and a space `D`, the glued blow-up `Glued X p D` replaces `p` by a
copy of `D`. A set is open when its trace on `X ∖ {p}` is open, its trace on `D` is open, and,
if it meets `D`, it contains a punctured neighbourhood of `p`. On the carrier of
`MultipliedPoint X p D` this is the topology coinduced jointly by the maps `sigma d : X → _`, which
send `p` to the copy of `d`, and by `copy : D → _`. For discrete `D` it is the multiplied point.

When `X` is a `T₁` space with a core avoiding `p` and `D` is totally disconnected, the glued
blow-up is biconnected (the projection to `X` has totally disconnected fibres). It is never
Hausdorff once `D` has two points, it is not locally connected when `X ∖ {p}` has two disjoint
nonempty open sets, and first countability and Lindelöfness are inherited from `X` and `D`
jointly.

Over a metric base, the glued blow-up is paracompact exactly when `D` is compact
(`LiphamGlued.Glued.paracompactSpace`, `LiphamGlued.Glued.not_paracompactSpace`).

## Main results

Over the planar Cantor tree set this gives three separable, non-Hausdorff Lipham spaces:
* `LiphamGlued.SorgenfreyPlanar` (fibre the Sorgenfrey line), row `000001100010?100000`;
* `LiphamGlued.DoubleArrowPlanar` (fibre the double arrow), row `000001100011?100000`;
* `LiphamGlued.CantorCubePlanar` (fibre the Cantor cube `2 ^ ω₁`), row `000000100011?100000`.

`LiphamGlued.sorgenfreyLine_nontrivial` is the one global `Nontrivial ℝₗ` instance used by the
Lipham files.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace LiphamGlued

/-- The space `X` with the point `p` replaced by a copy of the space `D`. -/
def Glued (X : Type*) (p : X) (D : Type*) : Type _ := MultipliedPoint X p D

namespace Glued

section Carrier

variable {X : Type*} {p : X} {D : Type*}

/-- The copy of `X` sending `p` to the point `d` of the blown-up fibre. -/
def sigma (d : D) (x : X) : Glued X p D := MultipliedPoint.sigma d x

/-- The inclusion of the fibre. -/
def fib (d : D) : Glued X p D := MultipliedPoint.copy d

/-- The projection collapsing the fibre to `p`. -/
def proj (z : Glued X p D) : X := MultipliedPoint.proj (p := p) (I := D) z

/-- A point of `X` other than `p`. -/
def pt (x : X) (hx : x ≠ p) : Glued X p D := MultipliedPoint.pt x hx

theorem proj_sigma (d : D) (x : X) : proj (sigma (p := p) d x) = x :=
  MultipliedPoint.proj_sigma d x

theorem proj_fib (d : D) : proj (fib d : Glued X p D) = p := rfl

theorem sigma_injective (d : D) : Function.Injective (sigma (p := p) d) :=
  MultipliedPoint.sigma_injective d

theorem fib_injective : Function.Injective (fib : D → Glued X p D) :=
  fun _ _ h ↦ MultipliedPoint.copy.inj h

theorem sigma_of_ne (d : D) {x : X} (hx : x ≠ p) : sigma d x = pt x hx :=
  MultipliedPoint.sigma_of_ne d hx

theorem sigma_self (d : D) : sigma d p = (fib d : Glued X p D) := MultipliedPoint.sigma_self d

theorem sigma_eq_fib {d e : D} {x : X} : sigma (p := p) d x = fib e ↔ x = p ∧ d = e :=
  MultipliedPoint.sigma_eq_copy

theorem proj_fiber_subsingleton {m : X} (hm : m ≠ p) :
    (proj ⁻¹' {m} : Set (Glued X p D)).Subsingleton :=
  MultipliedPoint.proj_fiber_subsingleton hm

theorem exists_sigma [Nonempty D] (z : Glued X p D) : ∃ d x, sigma d x = z :=
  MultipliedPoint.exists_sigma z

theorem surjective_proj [Nonempty D] : Function.Surjective (proj : Glued X p D → X) :=
  MultipliedPoint.surjective_proj

theorem nontrivial [Nontrivial D] : Nontrivial (Glued X p D) :=
  fib_injective.nontrivial

end Carrier

variable {X : Type*} [TopologicalSpace X] {p : X} {D : Type*} [TopologicalSpace D]

/-- The topologies coinduced by the copies of `X` (indexed by `some d`) and by the fibre
(indexed by `none`). -/
@[instance_reducible]
def generating : Option D → TopologicalSpace (Glued X p D)
  | some d => coinduced (sigma (p := p) d) ‹_›
  | none => coinduced fib ‹_›

instance : TopologicalSpace (Glued X p D) :=
  ⨆ i, generating i

theorem isOpen_iff {V : Set (Glued X p D)} :
    IsOpen V ↔ (∀ d, IsOpen (sigma d ⁻¹' V)) ∧ IsOpen (fib ⁻¹' V) :=
  isOpen_iSup_iff.trans ⟨fun h ↦ ⟨fun d ↦ h (some d), h none⟩,
    fun h ↦ fun | some d => h.1 d | none => h.2⟩

theorem continuous_sigma (d : D) : Continuous (sigma (p := p) d) :=
  continuous_iSup_rng (i := some d) continuous_coinduced_rng

theorem continuous_fib : Continuous (fib : D → Glued X p D) :=
  continuous_iSup_rng (i := none) continuous_coinduced_rng

theorem continuous_iff {Z : Type*} [TopologicalSpace Z] {f : Glued X p D → Z} :
    Continuous f ↔ (∀ d, Continuous (f ∘ sigma d)) ∧ Continuous (f ∘ fib) := by
  refine continuous_iSup_dom.trans ⟨fun h ↦ ⟨fun d ↦ continuous_coinduced_dom.1 (h (some d)),
    continuous_coinduced_dom.1 (h none)⟩, fun h ↦ ?_⟩
  rintro (_ | d)
  exacts [continuous_coinduced_dom.2 h.2, continuous_coinduced_dom.2 (h.1 d)]

theorem continuous_proj : Continuous (proj : Glued X p D → X) :=
  continuous_iff.2 ⟨fun d ↦ by
    rw [show proj ∘ sigma (p := p) d = id from funext (proj_sigma d)]
    exact continuous_id, by
    rw [show (proj ∘ fib : D → X) = fun _ ↦ p from funext proj_fib]
    exact continuous_const⟩

/-- Sets of points of `X ∖ {p}` that are open in `X` stay open. -/
theorem isOpen_image_sigma {U : Set X} (hU : IsOpen U) (hpU : p ∉ U) (d : D) :
    IsOpen (sigma d '' U : Set (Glued X p D)) := by
  refine isOpen_iff.2 ⟨fun e ↦ ?_, ?_⟩
  · convert hU using 1
    ext x
    refine ⟨?_, fun hx ↦ ⟨x, hx, ?_⟩⟩
    · rintro ⟨y, hy, h⟩
      have := congrArg proj h
      rw [proj_sigma, proj_sigma] at this
      exact this ▸ hy
    · have hx' : x ≠ p := fun e ↦ hpU (e ▸ hx)
      rw [sigma_of_ne d hx', sigma_of_ne e hx']
  · convert isOpen_empty
    ext e
    simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
    intro x hx h
    exact hpU ((sigma_eq_fib.1 h).1 ▸ hx)

/-- The basic open neighbourhoods of the fibre. -/
theorem isOpen_fib_image_union {V : Set D} (hV : IsOpen V) {W : Set X} (hW : IsOpen W)
    (hpW : p ∈ W) (d₀ : D) [T1Space X] :
    IsOpen ((fib '' V ∪ sigma d₀ '' (W \ {p})) : Set (Glued X p D)) := by
  refine isOpen_iff.2 ⟨fun d ↦ ?_, ?_⟩
  · by_cases hd : d ∈ V
    · convert hW using 1
      ext x
      by_cases hx : x = p
      · subst hx
        simp only [mem_preimage, sigma_self, hpW, iff_true]
        exact Or.inl ⟨d, hd, rfl⟩
      · simp only [mem_preimage, mem_union, mem_image, Set.mem_sdiff, mem_singleton_iff]
        constructor
        · rintro (⟨e, -, h⟩ | ⟨y, ⟨hy, -⟩, h⟩)
          · exact absurd (sigma_eq_fib.1 h.symm).1 hx
          · have := congrArg proj h
            rw [proj_sigma, proj_sigma] at this
            exact this ▸ hy
        · intro hxW
          exact Or.inr ⟨x, ⟨hxW, hx⟩, by rw [sigma_of_ne _ hx, sigma_of_ne _ hx]⟩
    · convert hW.sdiff (isClosed_singleton (x := p)) using 1
      ext x
      by_cases hx : x = p
      · subst hx
        simp only [mem_preimage, sigma_self, mem_union, mem_image, Set.mem_sdiff,
          mem_singleton_iff, not_true_eq_false, and_false, iff_false, not_or, not_exists, not_and]
        exact ⟨fun e he h ↦ hd (fib_injective h ▸ he), fun y hy h ↦ hy.2 (sigma_eq_fib.1 h).1⟩
      · simp only [mem_preimage, mem_union, mem_image, Set.mem_sdiff, mem_singleton_iff, hx,
          not_false_eq_true, and_true]
        constructor
        · rintro (⟨e, -, h⟩ | ⟨y, ⟨hy, -⟩, h⟩)
          · exact absurd (sigma_eq_fib.1 h.symm).1 hx
          · have := congrArg proj h
            rw [proj_sigma, proj_sigma] at this
            exact this ▸ hy
        · intro hxW
          exact Or.inr ⟨x, ⟨hxW, hx⟩, by rw [sigma_of_ne _ hx, sigma_of_ne _ hx]⟩
  · convert hV using 1
    ext e
    simp only [mem_preimage, mem_union, mem_image]
    constructor
    · rintro (⟨e', he', h⟩ | ⟨y, ⟨-, hy⟩, h⟩)
      · exact fib_injective h ▸ he'
      · exact absurd (sigma_eq_fib.1 h).1 hy
    · exact fun he ↦ Or.inl ⟨e, he, rfl⟩

theorem t1Space [T1Space X] [T1Space D] : T1Space (Glued X p D) := by
  refine ⟨fun z ↦ ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨fun d ↦ ?_, ?_⟩
  · rw [preimage_compl, isOpen_compl_iff]
    exact (subsingleton_singleton.preimage (sigma_injective d)).finite.isClosed
  · rw [preimage_compl, isOpen_compl_iff]
    exact (subsingleton_singleton.preimage fib_injective).finite.isClosed

/-- The fibre is embedded. -/
theorem isEmbedding_fib [T1Space X] : IsEmbedding (fib : D → Glued X p D) := by
  refine ⟨⟨le_antisymm (continuous_iff_le_induced.1 continuous_fib)
    (TopologicalSpace.le_def.2 fun V hV ↦ ?_)⟩, fib_injective⟩
  rcases isEmpty_or_nonempty D with hD | ⟨⟨d₀⟩⟩
  · exact isOpen_induced_iff.2 ⟨∅, isOpen_empty, Subsingleton.elim _ _⟩
  refine isOpen_induced_iff.2 ⟨_, isOpen_fib_image_union hV isOpen_univ (mem_univ p) d₀, ?_⟩
  ext e
  simp only [mem_preimage, mem_union, mem_image]
  constructor
  · rintro (⟨e', he', h⟩ | ⟨y, ⟨-, hy⟩, h⟩)
    · exact fib_injective h ▸ he'
    · exact absurd (sigma_eq_fib.1 h).1 hy
  · exact fun he ↦ Or.inl ⟨e, he, rfl⟩

omit [TopologicalSpace X] [TopologicalSpace D] in
theorem sigma_eq_sigma_of_ne (d e : D) {x : X} (hx : x ≠ p) :
    sigma (p := p) d x = sigma e x := by
  rw [sigma_of_ne d hx, sigma_of_ne e hx]

omit [TopologicalSpace X] [TopologicalSpace D] in
theorem proj_pt {x : X} (hx : x ≠ p) : proj (pt x hx : Glued X p D) = x := rfl

omit [TopologicalSpace X] [TopologicalSpace D] in
theorem proj_eq_iff [Nonempty D] {z : Glued X p D} : proj z = p ↔ z ∈ range fib := by
  obtain ⟨d, x, rfl⟩ := exists_sigma z
  rw [proj_sigma]
  refine ⟨fun h ↦ ⟨d, by rw [h, sigma_self]⟩, ?_⟩
  rintro ⟨e, he⟩
  exact (sigma_eq_fib.1 he.symm).1

theorem tendsto_sigma_nhdsNE (d : D) :
    Tendsto (sigma (p := p) d) (𝓝[≠] p) (𝓝 (fib d : Glued X p D)) := by
  rw [← sigma_self d]
  exact ((continuous_sigma d).tendsto p).mono_left nhdsWithin_le_nhds

/-- Away from the fibre, each copy of `X` is a local homeomorphism onto its image. -/
theorem nhds_sigma_of_ne [T1Space X] (d : D) {x : X} (hx : x ≠ p) :
    𝓝 (sigma d x : Glued X p D) = map (sigma d) (𝓝 x) := by
  refine le_antisymm (fun U hU ↦ ?_) ((continuous_sigma d).tendsto x)
  obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.1 (mem_map.1 hU)
  refine mem_of_superset ((isOpen_image_sigma (hVo.sdiff isClosed_singleton)
    (fun h ↦ h.2 rfl) d).mem_nhds ⟨x, ⟨hxV, hx⟩, rfl⟩) ?_
  rintro _ ⟨y, hy, rfl⟩
  exact hVU hy.1

/-- A neighbourhood of a point of the fibre contains a neighbourhood of it in the fibre and a
punctured neighbourhood of `p` in the matching copy of `X`. -/
theorem nhds_fib [T1Space X] (e : D) :
    𝓝 (fib e : Glued X p D) = map fib (𝓝 e) ⊔ map (sigma e) (𝓝 p) := by
  refine le_antisymm (fun U hU ↦ ?_) (sup_le (continuous_fib.tendsto e) ?_)
  · obtain ⟨hU₁, hU₂⟩ := mem_sup.1 hU
    obtain ⟨V, hVU, hVo, heV⟩ := mem_nhds_iff.1 (mem_map.1 hU₁)
    obtain ⟨W, hWU, hWo, hpW⟩ := mem_nhds_iff.1 (mem_map.1 hU₂)
    refine mem_of_superset ((isOpen_fib_image_union hVo hWo hpW e).mem_nhds
      (Or.inl ⟨e, heV, rfl⟩)) ?_
    rintro _ (⟨d, hd, rfl⟩ | ⟨y, hy, rfl⟩)
    exacts [hVU hd, hWU hy.1]
  · have := (continuous_sigma (p := p) e).tendsto p
    rwa [sigma_self] at this

theorem firstCountableTopology [T1Space X] [FirstCountableTopology X] [FirstCountableTopology D]
    [Nonempty D] : FirstCountableTopology (Glued X p D) := by
  refine ⟨fun z ↦ ?_⟩
  obtain ⟨d, x, rfl⟩ := exists_sigma z
  by_cases hx : x = p
  · subst hx
    rw [sigma_self, nhds_fib]
    infer_instance
  · rw [nhds_sigma_of_ne d hx]
    infer_instance

/-- Two points of the fibre over a non-isolated point have no disjoint neighbourhoods. -/
theorem not_disjoint_nhds_fib [(𝓝[≠] p).NeBot] (d e : D) :
    ¬Disjoint (𝓝 (fib d : Glued X p D)) (𝓝 (fib e)) := by
  have heq : map (sigma e) (𝓝[≠] p) = map (sigma (p := p) d) (𝓝[≠] p) :=
    map_congr (eventually_mem_nhdsWithin.mono fun x hx ↦ sigma_eq_sigma_of_ne e d hx)
  intro h
  have := h.mono (tendsto_sigma_nhdsNE d)
    (show map (sigma d) (𝓝[≠] p) ≤ 𝓝 (fib e) from heq ▸ tendsto_sigma_nhdsNE e)
  exact (map_neBot (m := sigma (p := p) d) (f := 𝓝[≠] p)).ne (disjoint_self.1 this)

theorem not_t2Space [(𝓝[≠] p).NeBot] [Nontrivial D] : ¬T2Space (Glued X p D) := fun _ ↦ by
  obtain ⟨d, e, hde⟩ := exists_pair_ne D
  exact not_disjoint_nhds_fib (X := X) (p := p) d e
    (disjoint_nhds_nhds.2 (fib_injective.ne hde))

/-- Over a Hausdorff space, a point off the fibre has neighbourhoods disjoint from those of every
other point. -/
theorem disjoint_nhds_pt [T2Space X] {x : X} (hx : x ≠ p) {w : Glued X p D}
    (hw : w ≠ pt x hx) : Disjoint (𝓝 (pt x hx)) (𝓝 w) := by
  have hne : x ≠ proj w := fun h ↦ hw (proj_fiber_subsingleton hx
    (show proj w = x from h.symm) (proj_pt (D := D) hx))
  exact (continuous_proj.tendsto _).disjoint (disjoint_nhds_nhds.mpr hne)
    (continuous_proj.tendsto _)

theorem not_homogeneousSpace [T2Space X] [Nontrivial X] [(𝓝[≠] p).NeBot] [Nontrivial D] :
    ¬HomogeneousSpace (Glued X p D) := by
  obtain ⟨d, e, hde⟩ := exists_pair_ne D
  obtain ⟨x, hx⟩ := exists_ne p
  exact not_homogeneousSpace_of_not_disjoint_nhds (s := fib d) (w := fib e) (z := pt x hx)
    (fun h ↦ hde (fib_injective h).symm) (not_disjoint_nhds_fib d e)
    fun _ hv ↦ disjoint_nhds_pt hx hv

theorem denseRange_sigma [(𝓝[≠] p).NeBot] (d : D) : DenseRange (sigma (p := p) d) := by
  have : Nonempty D := ⟨d⟩
  intro z
  obtain ⟨e, y, rfl⟩ := exists_sigma z
  by_cases hy : y = p
  · subst hy
    rw [sigma_self]
    exact mem_closure_of_tendsto (tendsto_sigma_nhdsNE e)
      (eventually_mem_nhdsWithin.mono fun x hx ↦ ⟨x, sigma_eq_sigma_of_ne d e hx⟩)
  · exact subset_closure ⟨y, sigma_eq_sigma_of_ne d e hy⟩

theorem not_countableDenseHomogeneousSpace [T2Space X] [SeparableSpace X] [(𝓝[≠] p).NeBot]
    [Nontrivial D] : ¬CountableDenseHomogeneousSpace (Glued X p D) := by
  obtain ⟨d, e, hde⟩ := exists_pair_ne D
  obtain ⟨Q, hQc, hQd⟩ := exists_countable_dense X
  refine not_countableDenseHomogeneousSpace_of_not_disjoint_nhds
    ((hQc.mono sdiff_subset).image (sigma (p := p) d))
    ((denseRange_sigma d).dense_image (continuous_sigma d) (hQd.sdiff_singleton p))
    (s := fib d) (w := fib e) (fun h ↦ hde (fib_injective h).symm) (not_disjoint_nhds_fib d e) ?_
  rintro _ ⟨x, ⟨-, hxp⟩, rfl⟩ v hv
  rw [sigma_of_ne d hxp] at hv ⊢
  exact disjoint_nhds_pt hxp hv

theorem separableSpace [SeparableSpace X] [(𝓝[≠] p).NeBot] [Nonempty D] :
    SeparableSpace (Glued X p D) :=
  (denseRange_sigma (Classical.arbitrary D)).separableSpace (continuous_sigma _)

theorem preconnectedSpace [PreconnectedSpace X] [(𝓝[≠] p).NeBot] [Nonempty D] :
    PreconnectedSpace (Glued X p D) :=
  ⟨(denseRange_sigma (p := p) (Classical.arbitrary D)).closure_range ▸
    (isPreconnected_range (continuous_sigma _)).closure⟩

theorem isTotallyDisconnected_fiber [T1Space X] [TotallyDisconnectedSpace D] [Nonempty D]
    (m : X) : IsTotallyDisconnected (proj ⁻¹' {m} : Set (Glued X p D)) := by
  by_cases hm : m = p
  · subst hm
    have hsub : (proj ⁻¹' {m} : Set (Glued X m D)) ⊆ range fib := fun z hz ↦ proj_eq_iff.1 hz
    exact fun t ht htc ↦ (isEmbedding_fib.isTotallyDisconnected_range.2 ‹_›) t
      (ht.trans hsub) htc
  · exact fun R hR _ ↦ (proj_fiber_subsingleton hm).anti hR

/-- The core intersection property lifts along the collapse of the fibre. -/
theorem coreIntersection [T1Space X] [TotallyDisconnectedSpace D] [Nonempty D] {E : Set X}
    (hE : p ∉ E) (h : CoreIntersection X E) : CoreIntersection (Glued X p D) (proj ⁻¹' E) :=
  coreIntersection_of_light continuous_proj isTotallyDisconnected_fiber
    (fun _ hm ↦ proj_fiber_subsingleton fun e ↦ hE (e ▸ hm)) h

/-- Blowing a non-isolated point outside a core up into a totally disconnected space keeps a
preconnected space with the core intersection property biconnected. -/
theorem biconnectedSpace [T1Space X] [PreconnectedSpace X] [(𝓝[≠] p).NeBot]
    [TotallyDisconnectedSpace D] [Nonempty D] {E : Set X} (hE : p ∉ E)
    (h : CoreIntersection X E) : BiconnectedSpace (Glued X p D) :=
  have := preconnectedSpace (X := X) (p := p) (D := D)
  biconnectedSpace_of_core_intersection continuous_proj isTotallyDisconnected_fiber E
    (fun _ hm ↦ proj_fiber_subsingleton fun e ↦ hE (e ▸ hm)) h

/-- A countable core avoiding `p` gives a countable dispersion set. -/
theorem hasCountableDispersionSet [T1Space X] [TotallyDisconnectedSpace D] [Nonempty D]
    {E : Set X} (hEc : E.Countable) (hE : p ∉ E) (h : CoreIntersection X E) :
    HasCountableDispersionSet (Glued X p D) := by
  refine hasCountableDispersionSet_of_coreIntersection ?_ (coreIntersection hE h)
  exact Set.Countable.mono (s₂ := ⋃ k ∈ E, proj ⁻¹' {k})
    (fun z hz ↦ mem_biUnion (x := proj z) hz rfl)
    (hEc.biUnion fun k hk ↦ (proj_fiber_subsingleton (ne_of_mem_of_not_mem hk hE)).countable)

/-- Blowing up a point of a nondegenerate preconnected space without a dispersion point into a
nondegenerate space creates no dispersion point. -/
theorem not_hasDispersionPoint [PreconnectedSpace X] [Nontrivial X] [Nontrivial D]
    (hX : ¬HasDispersionPoint X) : ¬HasDispersionPoint (Glued X p D) := by
  intro h
  obtain ⟨z, hz⟩ := h.exists_point
  obtain ⟨e, y, rfl⟩ := exists_sigma z
  by_cases hy : y = p
  · subst hy
    obtain ⟨l, hl⟩ := exists_ne e
    obtain ⟨a, b, hab⟩ := exists_pair_ne X
    have hsub : range (sigma (p := y) l) ⊆ {sigma e y}ᶜ := by
      rintro _ ⟨x, rfl⟩ h
      rw [mem_singleton_iff, sigma_self] at h
      exact hl (sigma_eq_fib.1 h).2
    exact hab (sigma_injective l
      (hz _ hsub (isPreconnected_range (continuous_sigma l)) ⟨a, rfl⟩ ⟨b, rfl⟩))
  · have hnot : ¬IsTotallyDisconnected ({y}ᶜ : Set X) := fun ht ↦ hX { exists_point := ⟨y, ht⟩ }
    simp only [IsTotallyDisconnected, not_forall] at hnot
    obtain ⟨C, hCs, hCc, hCn⟩ := hnot
    have hsub : sigma e '' C ⊆ ({sigma e y}ᶜ : Set (Glued X p D)) := by
      rintro _ ⟨x, hx, rfl⟩ h
      exact hCs hx (sigma_injective e h)
    have hs := hz _ hsub (hCc.image _ (continuous_sigma e).continuousOn)
    exact hCn fun a ha b hb ↦ sigma_injective e (hs ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)

/-- The blow-up is not locally connected: it is a biconnected `T₁` space containing two disjoint
nonempty open sets, so local connectedness would make it preirreducible. -/
theorem not_locallyConnectedSpace [T2Space X] [Nontrivial X] [(𝓝[≠] p).NeBot] [T1Space D]
    [Nonempty D] [BiconnectedSpace (Glued X p D)] : ¬LocallyConnectedSpace (Glued X p D) := by
  intro _
  have := t1Space (X := X) (p := p) (D := D)
  have := preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
    (X := Glued X p D)
  obtain ⟨x, hx⟩ := exists_ne p
  obtain ⟨U, V, hUo, hVo, hxU, hpV, hUV⟩ := t2_separation hx
  obtain ⟨y, hyV, hyp⟩ := MultipliedPoint.exists_ne_mem (hVo.mem_nhds hpV)
  let d := Classical.arbitrary D
  obtain ⟨_, ⟨a, ha, rfl⟩, b, hb, hab⟩ := nonempty_preirreducible_inter
    (isOpen_image_sigma hUo (disjoint_right.1 hUV hpV) d)
    (isOpen_image_sigma (hVo.sdiff isClosed_singleton) (fun h ↦ h.2 rfl) d)
    ⟨_, x, hxU, rfl⟩ ⟨_, y, ⟨hyV, hyp⟩, rfl⟩
  exact disjoint_left.1 hUV ha (sigma_injective d hab ▸ hb.1)

theorem lindelofSpace [LindelofSpace X] [LindelofSpace D] [Nonempty D] :
    LindelofSpace (Glued X p D) := by
  obtain ⟨d⟩ := ‹Nonempty D›
  have h : (univ : Set (Glued X p D)) = range (sigma d) ∪ range fib := by
    refine (eq_univ_of_forall fun z ↦ ?_).symm
    obtain ⟨e, y, rfl⟩ := exists_sigma z
    by_cases hy : y = p
    · exact Or.inr ⟨e, by rw [hy, sigma_self]⟩
    · exact Or.inl ⟨y, sigma_eq_sigma_of_ne d e hy⟩
  exact ⟨h ▸ (isLindelof_range (continuous_sigma d)).union (isLindelof_range continuous_fib)⟩

theorem not_secondCountableTopology [T1Space X] (hD : ¬SecondCountableTopology D) :
    ¬SecondCountableTopology (Glued X p D) := fun _ ↦
  hD (isEmbedding_fib (X := X) (p := p)).secondCountableTopology

theorem not_sigmaCompactSpace {Y : Type*} [MetricSpace Y] [BiconnectedSpace Y] [Nontrivial Y]
    {q : Y} [Nonempty D] : ¬SigmaCompactSpace (Glued Y q D) := by
  intro _
  have hsc : IsSigmaCompact (univ : Set Y) := by
    rw [← (surjective_proj (p := q) (D := D)).range_eq]
    exact isSigmaCompact_range continuous_proj
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  exact hab (isTotallyDisconnected_of_isSigmaCompact_of_biconnectedSpace hsc univ Subset.rfl
    isPreconnected_univ trivial trivial)

/-- A noncompact fibre rules out paracompactness: in a locally finite open refinement of a cover
by sets meeting the fibre in the members of an open cover of `D` without finite subcover,
infinitely many members meet the fibre, and each of them meets every neighbourhood of every
point of the fibre. -/
theorem not_paracompactSpace [T1Space X] [(𝓝[≠] p).NeBot] (hD : ¬CompactSpace D) :
    ¬ParacompactSpace (Glued X p D) := by
  intro _
  rcases isEmpty_or_nonempty D with hD' | ⟨⟨d₀⟩⟩
  · exact hD inferInstance
  have : Nonempty D := ⟨d₀⟩
  apply hD
  refine ⟨isCompact_iff_finite_subcover.2 fun {ι} V hVo hcov ↦ ?_⟩
  let U : ι → Set (Glued X p D) := fun i ↦ fib '' V i ∪ sigma d₀ '' (univ \ {p})
  have hUo (i : ι) : IsOpen (U i) := isOpen_fib_image_union (hVo i) isOpen_univ (mem_univ p) d₀
  obtain ⟨i₀, -⟩ := mem_iUnion.1 (hcov (mem_univ d₀))
  have hUc : ⋃ i, U i = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨e, y, rfl⟩ := exists_sigma z
    by_cases hy : y = p
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ e))
      exact mem_iUnion.2 ⟨i, Or.inl ⟨e, hi, by rw [hy, sigma_self]⟩⟩
    · exact mem_iUnion.2 ⟨i₀, Or.inr ⟨y, ⟨trivial, hy⟩, sigma_eq_sigma_of_ne d₀ e hy⟩⟩
  obtain ⟨v, hvo, hvc, hvl, hvu⟩ := precise_refinement U hUo hUc
  obtain ⟨t, ht, htf⟩ := hvl (fib d₀)
  have hS : {i | ∃ e, fib e ∈ v i} ⊆ {i | (v i ∩ t).Nonempty} := by
    rintro i ⟨e, he⟩
    have h₁ : sigma e ⁻¹' v i ∈ 𝓝 p := by
      have := (continuous_sigma (p := p) e).tendsto p
      rw [sigma_self] at this
      exact this ((hvo i).mem_nhds he)
    have h₂ : sigma d₀ ⁻¹' t ∈ 𝓝 p := by
      have := (continuous_sigma (p := p) d₀).tendsto p
      rw [sigma_self] at this
      exact this ht
    obtain ⟨x, ⟨hxv, hxt⟩, hxp⟩ := MultipliedPoint.exists_ne_mem (inter_mem h₁ h₂)
    refine ⟨sigma d₀ x, ?_, hxt⟩
    rw [← sigma_eq_sigma_of_ne e d₀ hxp]
    exact hxv
  refine ⟨(htf.subset hS).toFinset, fun e _ ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hvc.symm ▸ mem_univ (fib e : Glued X p D))
  refine mem_biUnion ((htf.subset hS).mem_toFinset.2 ⟨e, hi⟩) ?_
  rcases hvu i hi with ⟨e', he', h⟩ | ⟨x, ⟨-, hx⟩, h⟩
  · exact fib_injective h ▸ he'
  · exact absurd (sigma_eq_fib.1 h).1 hx

theorem not_firstCountableTopology [T1Space X] (hD : ¬FirstCountableTopology D) :
    ¬FirstCountableTopology (Glued X p D) := fun _ ↦
  hD (isEmbedding_fib (X := X) (p := p)).firstCountableTopology

universe u in
/-- Over a metric space, blowing a point up into a compact space keeps paracompactness. Near the
fibre, finitely many open sets `fib '' V ∪ sigma e '' (ball p r ∖ {p})` suffice by compactness;
away from the closed ball of radius `r / 2`, a locally finite refinement of the metric space
`X ∖ {p}` does the rest. -/
theorem paracompactSpace {Y : Type u} [MetricSpace Y] {q : Y} {E : Type u} [TopologicalSpace E]
    [CompactSpace E] [Nonempty E] : ParacompactSpace (Glued Y q E) := by
  refine ⟨fun α s hso hsc ↦ ?_⟩
  obtain ⟨d₀⟩ := ‹Nonempty E›
  have hcov (z : Glued Y q E) : ∃ a, z ∈ s a := mem_iUnion.1 (hsc ▸ mem_univ z)
  choose a ha using fun e : E ↦ hcov (fib e)
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun e ↦ fib ⁻¹' s (a e))
    (fun e ↦ (hso _).preimage continuous_fib) (fun e _ ↦ mem_iUnion.2 ⟨e, ha e⟩)
  have hW : (⋂ e ∈ t, sigma e ⁻¹' s (a e)) ∈ 𝓝 q :=
    (biInter_finset_mem t).2 fun e _ ↦ (continuous_sigma e).continuousAt.preimage_mem_nhds
      ((hso _).mem_nhds (by rw [sigma_self]; exact ha e))
  obtain ⟨r, hr, hrW⟩ := Metric.mem_nhds_iff.1 hW
  obtain ⟨e₁, he₁⟩ : t.Nonempty := by
    obtain ⟨e, he, -⟩ := mem_iUnion₂.1 (ht (mem_univ d₀))
    exact ⟨e, he⟩
  let u : α → Set ({q}ᶜ : Set Y) := fun b ↦ {z | sigma d₀ (z : Y) ∈ s b}
  have huo (b : α) : IsOpen (u b) :=
    (hso b).preimage ((continuous_sigma d₀).comp continuous_subtypeVal)
  have huc : ⋃ b, u b = univ := eq_univ_of_forall fun z ↦ mem_iUnion.2 (hcov _)
  obtain ⟨v, hvo, hvc, hvl, hvu⟩ := precise_refinement u huo huc
  let A : α → Set Y := fun b ↦ Subtype.val '' v b \ Metric.closedBall q (r / 2)
  have hAo (b : α) : IsOpen (A b) :=
    (isOpen_compl_singleton.isOpenMap_subtypeVal _ (hvo b)).sdiff Metric.isClosed_closedBall
  have hqA (b : α) : q ∉ A b := fun h ↦ h.2 (Metric.mem_closedBall_self (by positivity))
  let T : t ⊕ α → Set (Glued Y q E) :=
    Sum.elim (fun e ↦ fib '' (fib ⁻¹' s (a e)) ∪ sigma e '' (Metric.ball q r \ {q}))
      fun b ↦ sigma d₀ '' A b
  refine ⟨t ⊕ α, T, ?_, ?_, ?_, ?_⟩
  · rintro (e | b)
    · exact isOpen_fib_image_union ((hso _).preimage continuous_fib) Metric.isOpen_ball
        (Metric.mem_ball_self hr) e
    · exact isOpen_image_sigma (hAo b) (hqA b) d₀
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨e, y, rfl⟩ := exists_sigma z
    by_cases hy : y = q
    · subst hy
      obtain ⟨e', he', hee'⟩ := mem_iUnion₂.1 (ht (mem_univ e))
      exact mem_iUnion.2 ⟨Sum.inl ⟨e', he'⟩, Or.inl ⟨e, hee', (sigma_self e).symm⟩⟩
    · by_cases hyr : y ∈ Metric.ball q r
      · exact mem_iUnion.2 ⟨Sum.inl ⟨e₁, he₁⟩,
          Or.inr ⟨y, ⟨hyr, hy⟩, sigma_eq_sigma_of_ne e₁ e hy⟩⟩
      · obtain ⟨b, hb⟩ := mem_iUnion.1 (hvc ▸ mem_univ (⟨y, hy⟩ : ({q}ᶜ : Set Y)))
        refine mem_iUnion.2 ⟨Sum.inr b, y, ⟨⟨_, hb, rfl⟩, fun h ↦ hyr ?_⟩,
          sigma_eq_sigma_of_ne d₀ e hy⟩
        exact Metric.closedBall_subset_ball (half_lt_self hr) h
  · refine (locallyFinite_of_finite _).sumElim fun z ↦ ?_
    obtain ⟨e, y, rfl⟩ := exists_sigma z
    by_cases hyr : y ∈ Metric.ball q (r / 2)
    · refine ⟨proj ⁻¹' Metric.ball q (r / 2), continuous_proj.continuousAt.preimage_mem_nhds
        (Metric.isOpen_ball.mem_nhds (by rwa [proj_sigma])), ?_⟩
      refine finite_empty.subset ?_
      rintro b ⟨_, ⟨x, hx, rfl⟩, hx'⟩
      rw [mem_preimage, proj_sigma] at hx'
      exact (hx.2 (Metric.ball_subset_closedBall hx')).elim
    · have hy : y ≠ q := fun h ↦ hyr (h ▸ Metric.mem_ball_self (half_pos hr))
      obtain ⟨M, hM, hMf⟩ := hvl ⟨y, hy⟩
      refine ⟨sigma d₀ '' (Subtype.val '' M), ?_, hMf.subset ?_⟩
      · rw [← sigma_eq_sigma_of_ne d₀ e hy, nhds_sigma_of_ne d₀ hy]
        refine image_mem_map ?_
        rw [← isOpen_compl_singleton.isOpenEmbedding_subtypeVal.map_nhds_eq ⟨y, hy⟩]
        exact image_mem_map hM
      · rintro b ⟨_, ⟨_, ⟨⟨w, hw, rfl⟩, -⟩, rfl⟩, _, ⟨w', hw', rfl⟩, hxx⟩
        exact ⟨w, hw, (Subtype.ext (sigma_injective d₀ hxx) : w' = w) ▸ hw'⟩
  · rintro (e | b)
    · refine ⟨a e, union_subset (image_preimage_subset _ _) ?_⟩
      rintro _ ⟨x, ⟨hxr, -⟩, rfl⟩
      exact mem_iInter₂.1 (hrW hxr) e e.property
    · refine ⟨b, ?_⟩
      rintro _ ⟨_, ⟨⟨w, hw, rfl⟩, -⟩, rfl⟩
      exact hvu b hw

end Glued

section Witnesses

open MetricZFC LiphamDoubled SorgenfreyLine

/-- The Sorgenfrey line is nontrivial. -/
instance sorgenfreyLine_nontrivial : Nontrivial ℝₗ := toReal.injective.nontrivial

/-- The planar Lipham space with the point `planarPoint` blown up into a Sorgenfrey line. -/
abbrev SorgenfreyPlanar := Glued Planar planarPoint ℝₗ

namespace SorgenfreyPlanar

theorem nontrivial : Nontrivial SorgenfreyPlanar := Glued.nontrivial

theorem t1Space : T1Space SorgenfreyPlanar := Glued.t1Space

theorem biconnectedSpace : BiconnectedSpace SorgenfreyPlanar :=
  Glued.biconnectedSpace planarPoint_notMem planar_coreIntersection

theorem not_hasDispersionPoint : ¬HasDispersionPoint SorgenfreyPlanar :=
  Glued.not_hasDispersionPoint planar_no_dispersion

theorem not_t2Space : ¬T2Space SorgenfreyPlanar := Glued.not_t2Space

theorem not_regularSpace : ¬RegularSpace SorgenfreyPlanar :=
  have := t1Space
  not_regularSpace_of_not_t2Space not_t2Space

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace SorgenfreyPlanar :=
  have := t1Space
  not_completelyRegularSpace_of_not_t2Space not_t2Space

theorem not_normalSpace : ¬NormalSpace SorgenfreyPlanar :=
  have := t1Space
  not_normalSpace_of_not_t2Space not_t2Space

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace SorgenfreyPlanar :=
  have := t1Space
  not_perfectlyNormalSpace_of_not_t2Space not_t2Space

theorem not_metrizableSpace : ¬MetrizableSpace SorgenfreyPlanar :=
  not_metrizableSpace_of_not_t2Space not_t2Space

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace SorgenfreyPlanar :=
  not_isCompletelyMetrizableSpace_of_not_t2Space not_t2Space

theorem firstCountableTopology : FirstCountableTopology SorgenfreyPlanar :=
  Glued.firstCountableTopology

theorem separableSpace : SeparableSpace SorgenfreyPlanar := Glued.separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology SorgenfreyPlanar :=
  Glued.not_secondCountableTopology SorgenfreyLine.not_secondCountableTopology

theorem lindelofSpace : LindelofSpace SorgenfreyPlanar := Glued.lindelofSpace

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace SorgenfreyPlanar :=
  Glued.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace SorgenfreyPlanar := fun _ ↦
  not_sigmaCompactSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace SorgenfreyPlanar :=
  Glued.not_paracompactSpace fun _ ↦ SorgenfreyLine.not_sigmaCompactSpace inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet SorgenfreyPlanar :=
  Glued.hasCountableDispersionSet planarCore_countable planarPoint_notMem planar_coreIntersection

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace SorgenfreyPlanar :=
  have := biconnectedSpace
  Glued.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace SorgenfreyPlanar := Glued.not_homogeneousSpace

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace SorgenfreyPlanar :=
  Glued.not_countableDenseHomogeneousSpace

end SorgenfreyPlanar

/-- The planar Lipham space with the point `planarPoint` blown up into the double arrow space. -/
abbrev DoubleArrowPlanar := Glued Planar planarPoint DoubleArrow

namespace DoubleArrowPlanar

/-- The double arrow space is uncountable, hence nontrivial. -/
theorem fibre_nontrivial : Nontrivial DoubleArrow :=
  not_subsingleton_iff_nontrivial.1 fun _ ↦ DoubleArrow.not_countable inferInstance

attribute [local instance] fibre_nontrivial

theorem nontrivial : Nontrivial DoubleArrowPlanar := Glued.nontrivial

theorem t1Space : T1Space DoubleArrowPlanar := Glued.t1Space

theorem biconnectedSpace : BiconnectedSpace DoubleArrowPlanar :=
  Glued.biconnectedSpace planarPoint_notMem planar_coreIntersection

theorem not_hasDispersionPoint : ¬HasDispersionPoint DoubleArrowPlanar :=
  Glued.not_hasDispersionPoint planar_no_dispersion

theorem not_t2Space : ¬T2Space DoubleArrowPlanar := Glued.not_t2Space

theorem not_regularSpace : ¬RegularSpace DoubleArrowPlanar :=
  have := t1Space
  not_regularSpace_of_not_t2Space not_t2Space

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace DoubleArrowPlanar :=
  have := t1Space
  not_completelyRegularSpace_of_not_t2Space not_t2Space

theorem not_normalSpace : ¬NormalSpace DoubleArrowPlanar :=
  have := t1Space
  not_normalSpace_of_not_t2Space not_t2Space

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace DoubleArrowPlanar :=
  have := t1Space
  not_perfectlyNormalSpace_of_not_t2Space not_t2Space

theorem not_metrizableSpace : ¬MetrizableSpace DoubleArrowPlanar :=
  not_metrizableSpace_of_not_t2Space not_t2Space

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace DoubleArrowPlanar :=
  not_isCompletelyMetrizableSpace_of_not_t2Space not_t2Space

theorem firstCountableTopology : FirstCountableTopology DoubleArrowPlanar :=
  Glued.firstCountableTopology

theorem separableSpace : SeparableSpace DoubleArrowPlanar := Glued.separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology DoubleArrowPlanar :=
  Glued.not_secondCountableTopology DoubleArrow.not_secondCountableTopology

theorem lindelofSpace : LindelofSpace DoubleArrowPlanar := Glued.lindelofSpace

theorem paracompactSpace : ParacompactSpace DoubleArrowPlanar := Glued.paracompactSpace

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace DoubleArrowPlanar :=
  Glued.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace DoubleArrowPlanar := fun _ ↦
  not_sigmaCompactSpace inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet DoubleArrowPlanar :=
  Glued.hasCountableDispersionSet planarCore_countable planarPoint_notMem planar_coreIntersection

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace DoubleArrowPlanar :=
  have := biconnectedSpace
  Glued.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace DoubleArrowPlanar := Glued.not_homogeneousSpace

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace DoubleArrowPlanar :=
  Glued.not_countableDenseHomogeneousSpace

end DoubleArrowPlanar

/-- The planar Lipham space with the point `planarPoint` blown up into the Cantor cube `2^ω₁`. -/
abbrev CantorCubePlanar := Glued Planar planarPoint CantorCubeOmegaOne.Space

namespace CantorCubePlanar

attribute [local instance] CantorCubeOmegaOne.nontrivial

/-- The Cantor cube `2^ω₁` is not first countable, since it is not countably tight. -/
theorem fibre_not_firstCountableTopology : ¬FirstCountableTopology CantorCubeOmegaOne.Space :=
  fun _ ↦ CantorCubeOmegaOne.not_countablyTightSpace CompactHausdorff.sequential_countablyTight

theorem nontrivial : Nontrivial CantorCubePlanar := Glued.nontrivial

theorem t1Space : T1Space CantorCubePlanar := Glued.t1Space

theorem biconnectedSpace : BiconnectedSpace CantorCubePlanar :=
  Glued.biconnectedSpace planarPoint_notMem planar_coreIntersection

theorem not_hasDispersionPoint : ¬HasDispersionPoint CantorCubePlanar :=
  Glued.not_hasDispersionPoint planar_no_dispersion

theorem not_t2Space : ¬T2Space CantorCubePlanar := Glued.not_t2Space

theorem not_regularSpace : ¬RegularSpace CantorCubePlanar :=
  have := t1Space
  not_regularSpace_of_not_t2Space not_t2Space

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace CantorCubePlanar :=
  have := t1Space
  not_completelyRegularSpace_of_not_t2Space not_t2Space

theorem not_normalSpace : ¬NormalSpace CantorCubePlanar :=
  have := t1Space
  not_normalSpace_of_not_t2Space not_t2Space

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace CantorCubePlanar :=
  have := t1Space
  not_perfectlyNormalSpace_of_not_t2Space not_t2Space

theorem not_metrizableSpace : ¬MetrizableSpace CantorCubePlanar :=
  not_metrizableSpace_of_not_t2Space not_t2Space

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace CantorCubePlanar :=
  not_isCompletelyMetrizableSpace_of_not_t2Space not_t2Space

theorem not_firstCountableTopology : ¬FirstCountableTopology CantorCubePlanar :=
  Glued.not_firstCountableTopology fibre_not_firstCountableTopology

theorem separableSpace : SeparableSpace CantorCubePlanar := Glued.separableSpace

theorem not_secondCountableTopology : ¬SecondCountableTopology CantorCubePlanar := fun _ ↦
  not_firstCountableTopology inferInstance

theorem lindelofSpace : LindelofSpace CantorCubePlanar := Glued.lindelofSpace

theorem paracompactSpace : ParacompactSpace CantorCubePlanar := Glued.paracompactSpace

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace CantorCubePlanar :=
  Glued.not_sigmaCompactSpace

theorem not_compactSpace : ¬CompactSpace CantorCubePlanar := fun _ ↦
  not_sigmaCompactSpace inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet CantorCubePlanar :=
  Glued.hasCountableDispersionSet planarCore_countable planarPoint_notMem planar_coreIntersection

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace CantorCubePlanar :=
  have := biconnectedSpace
  Glued.not_locallyConnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace CantorCubePlanar := Glued.not_homogeneousSpace

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace CantorCubePlanar :=
  Glued.not_countableDenseHomogeneousSpace

end CantorCubePlanar

end Witnesses

end LiphamGlued

end TopologyByExample
