/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LiphamAmalgamWitnesses
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.SharpBouquetSeparation
import TopologyByExample.Theorems.TinyBundle044
import Mathlib.Tactic.TypeStar

/-!
# Local metrizability and symmetry of sharp bouquets

In a homogeneous sharp bouquet of metrizable spaces, the subspace indexing the
copies must be locally metrizable. This gives a common obstruction to homogeneity
for bouquets of either metric bridge tree and of the Cantor tree metric amalgam.
For discrete index spaces we prove metrizability by lifting a development, and
derive a second obstruction to homogeneity from the sizes of neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LiphamSharp

variable {Y : Type} [TopologicalSpace Y] [MetrizableSpace Y] {P : Set Y}
  {p₀ : P} {p₁ : PortBouquet.Other p₀} {loose : Bool}
  (B : Type*) [TopologicalSpace B]

/-- A homogeneous bouquet with a metrizable model and a point off the ports
has a locally metrizable base. -/
theorem locallyMetrizable_of_homogeneous (hP : ∀ s ⊆ P, IsClosed s)
    (hy : ∃ y, y ∉ P) (h : HomogeneousSpace (SharpBouquet.Space B p₀ p₁ loose)) :
    LocallyMetrizableSpace B := by
  obtain ⟨y, hy⟩ := hy
  constructor
  intro b
  by_contra hn
  exact not_homogeneousSpace_of_notMem B hP hy (b := b)
    (fun V hV hb hm ↦ hn ⟨V, hV.mem_nhds hb, hm⟩) h

/-- The base embeds as a closed subspace. Complete regularity also extends
from the base by multiplying functions on it by functions on the model. -/
theorem separation [Nonempty B] (p₀ : P) (p₁ : PortBouquet.Other p₀)
    (hP : ∀ s ⊆ P, IsClosed s) :
    (CompletelyRegularSpace B → CompletelyRegularSpace (SharpBouquet.Space B p₀ p₁ false)) ∧
    (NormalSpace (SharpBouquet.Space B p₀ p₁ false) → NormalSpace B) ∧
    (ParacompactSpace (SharpBouquet.Space B p₀ p₁ false) → ParacompactSpace B) := by
  let := metrizableSpaceMetric Y
  let e := SharpBouquet.isClosedEmbedding_base B p₀ p₁ false hP
  exact ⟨fun _ ↦ SharpBouquet.completelyRegularSpace B p₀ p₁ hP,
    fun _ ↦ e.normalSpace, fun _ ↦ e.paracompactSpace⟩

/-- A homogeneous sharp bouquet of metric bridge trees has a locally metrizable base. -/
theorem bridge_locallyMetrizable {A : Type} [FanTests.System A] [Infinite A]
    [PrunedFan.Scale A] (h : HomogeneousSpace (MetricBridge.PlainOver (A := A) false B)) :
    LocallyMetrizableSpace B := by
  obtain ⟨i, j, hij⟩ := exists_pair_ne A
  let := metrizableSpaceMetric (MetricBridge.Space A)
  let F := MetricBridge.ports (A := A)
  have : Nontrivial (MetricBridge.Space A) := ⟨⟨F.a i, F.a j, fun e ↦ hij (F.inj e)⟩⟩
  exact locallyMetrizable_of_homogeneous B F.closed (exists_notMem_of_forall_isClosed F.closed) h

open SharpBouquet Cardinal

omit [MetrizableSpace Y] in
/-- Uniform tubes are a neighbourhood basis at the shared ports. -/
private theorem uniform_open [Nonempty B] {W : Set (Space B p₀ p₁ false)}
    (hW : IsOpen W) {q : PortBouquet.Other p₀} (hq : shared B p₀ p₁ false q ∈ W) :
    ∃ U, IsOpen U ∧ q.point.val ∈ U ∧ project B p₀ p₁ false ⁻¹' U ⊆ W := by
  obtain ⟨U, ho, hu, hs⟩ := (hW.2.2 q hq).resolve_left fun h ↦ Bool.false_ne_true h.1
  refine ⟨U, ho, hu, fun x hx ↦ ?_⟩
  obtain ⟨b, y, rfl⟩ := exists_copy B p₀ p₁ false x
  exact hs b y (by simpa only [mem_preimage, project_copy] using hx)

/-- Over a discrete index space, split a development into copies away from the
shared ports and use uniform tubes at the ports. -/
theorem metrizable_of_discrete [Nonempty B] [DiscreteTopology B]
    (p₀ : P) (p₁ : PortBouquet.Other p₀) (hP : ∀ s ⊆ P, IsClosed s) :
    MetrizableSpace (Space B p₀ p₁ false) := by
  let := metrizableSpaceMetric Y
  let := metrizableSpaceMetric B
  have := SharpBouquet.t2Space B p₀ p₁ false hP
  have := SharpBouquet.paracompactSpace B p₀ p₁ false hP
  have := collectionwiseNormalSpace_of_paracompactSpace (X := Space B p₀ p₁ false)
  let R := P \ {p₀.val}
  have hR : IsClosed R := hP _ sdiff_subset
  let D := metricDevelopment Y
  let π := project B p₀ p₁ false
  let c := SharpBouquet.copy B p₀ p₁ false
  let C := collar B p₀ p₁ false
  have hgood {U : Set Y} (hu : U ⊆ Rᶜ) : U ∩ P ⊆ {p₀.val} :=
    fun _ h ↦ by_contra fun hn ↦ hu h.1 ⟨h.2, hn⟩
  refine metrizableSpace_of_collectionwiseNormal_development {
    cover := fun n ↦ {W | ∃ U ∈ D.cover n,
      (¬U ⊆ Rᶜ ∧ W = π ⁻¹' U) ∨ (U ⊆ Rᶜ ∧ ∃ b, W = C U {b})}
    isOpen := ?_
    sUnion_eq := ?_
    refines := ?_ }
  · rintro n _ ⟨U, hu, (⟨_, rfl⟩ | ⟨ha, b, rfl⟩)⟩
    · exact (D.isOpen n U hu).preimage (continuous_project B p₀ p₁ false)
    · exact isOpen_collar B p₀ p₁ false (D.isOpen n U hu)
        (isOpen_discrete _) (hgood ha)
  · intro n
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨b, y, rfl⟩ := exists_copy B p₀ p₁ false x
    obtain ⟨U, hu, hy⟩ := D.exists_mem n y
    apply mem_sUnion.mpr
    by_cases ha : U ⊆ Rᶜ
    · exact ⟨C U {b}, ⟨U, hu, Or.inr ⟨ha, b, rfl⟩⟩, b, rfl, y, hy, rfl⟩
    · exact ⟨π ⁻¹' U, ⟨U, hu, Or.inl ⟨ha, rfl⟩⟩,
        by simpa only [π, mem_preimage, project_copy] using hy⟩
  · intro x W hw hx
    obtain ⟨b, y, rfl⟩ := exists_copy B p₀ p₁ false x
    by_cases hy : y ∈ R
    · let q : PortBouquet.Other p₀ := ⟨⟨y, hy.1⟩, fun e ↦ hy.2 (congrArg Subtype.val e)⟩
      obtain ⟨V, hv, hyV, hV⟩ := uniform_open B hw (q := q)
        (by rw [← copy_shared B p₀ p₁ false b q]; exact hx)
      obtain ⟨n, hn⟩ := D.refines y V hv hyV
      refine ⟨n, ?_⟩
      rintro _ ⟨U, hu, (⟨_, rfl⟩ | ⟨ha, d, rfl⟩)⟩ h
      · have hyU : y ∈ U := by simpa only [mem_preimage, π, project_copy] using h
        exact (preimage_mono (hn U hu hyU)).trans hV
      · exact (ha ((mem_collar_iff B p₀ p₁ false (hgood ha)).mp h).2 hy).elim
    · have ho : IsOpen (c b ⁻¹' W ∩ Rᶜ) :=
        (hw.preimage (continuous_copy B p₀ p₁ false b)).inter hR.isOpen_compl
      obtain ⟨n, hn⟩ := D.refines y _ ho ⟨hx, hy⟩
      refine ⟨n, ?_⟩
      rintro _ ⟨U, hu, (⟨ha, rfl⟩ | ⟨ha, d, rfl⟩)⟩ h
      · have hyU : y ∈ U := by simpa only [mem_preimage, π, project_copy] using h
        exact (ha ((hn U hu hyU).trans inter_subset_right)).elim
      · obtain ⟨hb, hyU⟩ := (mem_collar_iff B p₀ p₁ false (hgood ha)).mp h
        obtain rfl := mem_singleton_iff.mp hb
        rintro _ ⟨a, ha, z, hz, rfl⟩
        obtain rfl := mem_singleton_iff.mp ha
        exact (hn U hu hyU hz).1

/-- Every neighbourhood of a shared port contains at least as many points as
there are copies. Homogeneity bounds their number by the size of the model. -/
theorem size_of_homogeneous [Nonempty B] [PreconnectedSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s)
    (h : HomogeneousSpace (Space B p₀ p₁ false)) : #B ≤ lift #Y := by
  let := metrizableSpaceMetric Y
  have : Nontrivial Y := ⟨⟨p₁.point.val, p₀.val, fun e ↦ p₁.ne (Subtype.ext e)⟩⟩
  let b := Classical.arbitrary B
  let c := SharpBouquet.copy B p₀ p₁ false
  let π := project B p₀ p₁ false
  obtain ⟨y, hy⟩ := exists_notMem_of_forall_isClosed hP
  obtain ⟨e, he⟩ := h.out (shared B p₀ p₁ false p₁) (c b y)
  have ho : IsOpen (c b '' Pᶜ) :=
    open_copy B p₀ p₁ false b (hP _ Subset.rfl).isOpen_compl (fun _ h ↦ h)
  obtain ⟨U, hu, hq, hU⟩ := uniform_open B (ho.preimage e.continuous)
    (q := p₁) (show e _ ∈ c b '' Pᶜ by rw [he]; exact mem_image_of_mem _ hy)
  have hex : ∃ z ∈ U, z ∉ P := by
    by_contra! hn
    apply not_isOpen_singleton_of_preconnectedSpace p₁.point.val
    have heq : {p₁.point.val} = U ∩ (U \ {p₁.point.val})ᶜ := by
      ext z
      by_cases h : z = p₁.point.val <;> simp [h, hq]
    rw [heq]
    exact hu.inter (hP (U \ {p₁.point.val}) (fun z hz ↦ hn z hz.1)).isOpen_compl
  obtain ⟨z, hz, hzP⟩ := hex
  have hcopy (d : B) : c b (π (e (c d z))) = e (c d z) := by
    have hm : e (c d z) ∈ c b '' Pᶜ := hU (by simp only [c, mem_preimage, project_copy, hz])
    obtain ⟨w, _, hw⟩ := hm
    rw [← hw]
    exact congrArg (c b) (project_copy B p₀ p₁ false b w)
  have hi : Function.Injective (fun d ↦ π (e (c d z))) := by
    intro a d had
    have heq := (hcopy a).symm.trans ((congrArg (c b) had).trans (hcopy d))
    exact (sameCopy B p₀ p₁ false (e.injective heq) hzP).1
  simpa using lift_mk_le_lift_mk_of_injective hi

end TopologyByExample.LiphamSharp
