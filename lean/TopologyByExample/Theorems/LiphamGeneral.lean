/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactScatteredAndT1Biconnected
public import TopologyByExample.Theorems.CompleteBiconnectedPart02
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.OpenProblemTheorems
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.TinyBundle024

/-!
# General facts about Lipham spaces

A *Lipham space* is a nondegenerate `T₁` biconnected space without a dispersion point. This file
collects small general facts used to settle property values of such spaces.

## Main declarations

* `TopologyByExample.CoreIntersection X E`: any two nondegenerate preconnected subsets of `X`
  meet inside `E`.
* `TopologyByExample.coreIntersection_of_light`: the core intersection property lifts along a
  continuous map with totally disconnected fibres that are subsingletons over the core.
* `TopologyByExample.hasCountableDispersionSet_of_coreIntersection`: a countable core is a
  dispersion set.
* `TopologyByExample.not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace`: a nondegenerate
  Hausdorff biconnected space is not locally connected.
* `TopologyByExample.not_countableDenseHomogeneousSpace_of_not_homogeneousSpace`: a preconnected
  second-countable countable dense homogeneous space is homogeneous.
* `TopologyByExample.not_homogeneousSpace_of_not_disjoint_nhds`,
  `TopologyByExample.not_countableDenseHomogeneousSpace_of_not_disjoint_nhds`: a point that is not
  separated from some other point, while some point (or a countable dense set of points) is
  separated from every other point, rules out homogeneity (countable dense homogeneity).
* `TopologyByExample.baireSpace_of_dense_iUnion_range`: a space covered, up to a dense set, by
  the images of open continuous maps from Baire spaces is a Baire space.
* `TopologyByExample.not_isCountablyGenerated_nhds_pi`: an uncountable power of `ℕ` is first
  countable at no point; `not_metrizableSpace_of_not_isCountablyGenerated`: such a point has no
  metrizable open neighbourhood.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The *core intersection property* of `X` with respect to `E`: any two nondegenerate
preconnected subsets of `X` have a common point in `E`. -/
def CoreIntersection (X : Type*) [TopologicalSpace X] (E : Set X) : Prop :=
  ∀ A B : Set X, IsPreconnected A → IsPreconnected B → ¬A.Subsingleton → ¬B.Subsingleton →
    (A ∩ B ∩ E).Nonempty

/-- The core intersection property lifts along a continuous map whose fibres are totally
disconnected and are subsingletons over the core. -/
theorem coreIntersection_of_light {M : Type*} [TopologicalSpace M] {f : X → M}
    (hcont : Continuous f) (hf : ∀ m, IsTotallyDisconnected (f ⁻¹' {m}))
    {D : Set M} (hD : ∀ m ∈ D, (f ⁻¹' {m}).Subsingleton) (hinter : CoreIntersection M D) :
    CoreIntersection X (f ⁻¹' D) := by
  intro A B hA hB hAn hBn
  obtain ⟨m, ⟨⟨x, hx, hxm⟩, ⟨y, hy, hym⟩⟩, hmD⟩ :=
    hinter (f '' A) (f '' B) (hA.image f hcont.continuousOn) (hB.image f hcont.continuousOn)
      (not_subsingleton_image_of_totallyDisconnected_fibers hf hA hAn)
      (not_subsingleton_image_of_totallyDisconnected_fibers hf hB hBn)
  have hxy : x = y := hD m hmD hxm hym
  exact ⟨x, ⟨hx, hxy ▸ hy⟩, show f x ∈ D from hxm ▸ hmD⟩

/-- The complement of a core is totally disconnected. -/
theorem isTotallyDisconnected_compl_of_coreIntersection {E : Set X}
    (h : CoreIntersection X E) : IsTotallyDisconnected Eᶜ := by
  intro C hC hCc
  by_contra hn
  obtain ⟨x, ⟨hx, -⟩, hxE⟩ := h C C hCc hCc hn hn
  exact hC hx hxE

/-- A countable core is a countable dispersion set. -/
theorem hasCountableDispersionSet_of_coreIntersection {E : Set X} (hE : E.Countable)
    (h : CoreIntersection X E) : HasCountableDispersionSet X :=
  ⟨⟨E, hE, isTotallyDisconnected_compl_of_coreIntersection h⟩⟩

/-- A nondegenerate Hausdorff biconnected space is not locally connected: a `T₁` locally
connected biconnected space is hyperconnected. -/
theorem not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace [T2Space X] [Nontrivial X]
    [BiconnectedSpace X] : ¬LocallyConnectedSpace X := by
  intro _
  have hp := preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace (X := X)
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hxy
  obtain ⟨z, -, hzU, hzV⟩ :=
    hp.isPreirreducible_univ U V hU hV ⟨x, trivial, hxU⟩ ⟨y, trivial, hyV⟩
  exact disjoint_left.mp hUV hzU hzV

/-- A preconnected second-countable countable dense homogeneous space is homogeneous: its
homeomorphism orbits are open, hence clopen. -/
theorem not_countableDenseHomogeneousSpace_of_not_homogeneousSpace [SecondCountableTopology X]
    [PreconnectedSpace X] (h : ¬HomogeneousSpace X) : ¬CountableDenseHomogeneousSpace X := by
  intro _
  have ho : OpenOrbitsSpace X := OpenProblemTheorems.openOrbitsSpace_of_secondCountable_cdh
  apply h
  refine ⟨fun x y ↦ ?_⟩
  let O : Set X := {z | ∃ e : X ≃ₜ X, e x = z}
  have hO : IsOpen O := ho.out x
  have hOc : IsOpen Oᶜ := by
    rw [isOpen_iff_forall_mem_open]
    intro z hz
    refine ⟨{w | ∃ e : X ≃ₜ X, e z = w}, ?_, ho.out z, ⟨Homeomorph.refl _, rfl⟩⟩
    rintro w ⟨e₁, rfl⟩ ⟨e₂, he₂⟩
    exact hz ⟨e₂.trans e₁.symm, by simp [he₂]⟩
  have huniv : O = univ := (isClopen_iff.mp ⟨isOpen_compl_iff.mp hOc, hO⟩).resolve_left
    (ne_empty_iff_nonempty.mpr ⟨x, Homeomorph.refl _, rfl⟩)
  exact (huniv ▸ mem_univ y : y ∈ O)

/-- A nondegenerate preconnected `T₁` space has no isolated points. -/
theorem not_isOpen_singleton_of_preconnectedSpace [T1Space X] [PreconnectedSpace X]
    [Nontrivial X] (x : X) : ¬IsOpen ({x} : Set X) := fun h ↦ by
  obtain ⟨y, hy⟩ := exists_ne x
  have := (isClopen_iff.mp ⟨isClosed_singleton, h⟩).resolve_left (singleton_nonempty x).ne_empty
  exact hy (this ▸ mem_univ y : y ∈ ({x} : Set X))

/-- In a nondegenerate preconnected `T₁` space, a set all of whose subsets are closed is not the
whole space. -/
theorem exists_notMem_of_forall_isClosed [T1Space X] [PreconnectedSpace X] [Nontrivial X]
    {P : Set X} (hP : ∀ s ⊆ P, IsClosed s) : ∃ x, x ∉ P := by
  by_contra! h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  apply not_isOpen_singleton_of_preconnectedSpace x
  rw [← isClosed_compl_iff]
  exact hP _ fun y _ ↦ h y

/-- A nondegenerate preconnected metric space is not covered by a countable set. -/
theorem exists_notMem_of_countable {Y : Type*} [MetricSpace Y] [PreconnectedSpace Y]
    [Nontrivial Y] {s : Set Y} (hs : s.Countable) : ∃ x, x ∉ s := by
  by_contra! h
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  have hpre : IsPreconnected (range fun x ↦ dist a x) :=
    isPreconnected_range (continuous_const.dist continuous_id)
  have hI : Icc 0 (dist a b) ⊆ range fun x ↦ dist a x :=
    hpre.Icc_subset ⟨a, dist_self a⟩ ⟨b, rfl⟩
  have hc : (range fun x ↦ dist a x).Countable := by
    rw [← image_univ, ← (eq_univ_of_forall h : s = univ)]
    exact hs.image _
  exact hab (dist_le_zero.mp (Cardinal.Real.Icc_countable_iff.mp (hc.mono hI)))

/-- A first-countable space is countably tight. -/
theorem countablyTightSpace_of_firstCountableTopology [FirstCountableTopology X] :
    CountablyTightSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.mp hx
  exact ⟨range u, range_subset_iff.mpr hu, countable_range u,
    mem_closure_of_tendsto hlim (Eventually.of_forall fun n ↦ mem_range_self n)⟩

/-! ### Homogeneity and points that are not Hausdorff-separated -/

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

/-! ### Further general facts -/

/-- A finite `T₁` space is discrete, so a `T₁` space failing a property of discrete spaces is
infinite. -/
theorem infinite_of_not_of_discreteTopology {X : Type*} [TopologicalSpace X] [T1Space X]
    {C : Prop} (h : ¬C) (hC : DiscreteTopology X → C) : Infinite X := by
  by_contra hX
  rw [not_infinite_iff_finite] at hX
  exact h (hC inferInstance)

/-- A space in which the union of the ranges of a family of continuous open maps out of Baire
spaces is dense is a Baire space. -/
theorem baireSpace_of_dense_iUnion_range {X ι : Type*} [TopologicalSpace X] {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] [∀ i, BaireSpace (Z i)] (e : ∀ i, Z i → X)
    (hc : ∀ i, Continuous (e i)) (ho : ∀ i, IsOpenMap (e i)) (hd : Dense (⋃ i, range (e i))) :
    BaireSpace X := by
  refine ⟨fun f hof hdf ↦ dense_iff_inter_open.mpr fun O hO hne ↦ ?_⟩
  obtain ⟨_, hxO, hx⟩ := hd.inter_open_nonempty O hO hne
  obtain ⟨i, z, rfl⟩ := mem_iUnion.mp hx
  have hdense : Dense (⋂ n, e i ⁻¹' f n) :=
    dense_iInter_of_isOpen_nat (fun n ↦ (hof n).preimage (hc i)) fun n ↦ (hdf n).preimage (ho i)
  obtain ⟨z', hz'O, hz'⟩ := hdense.inter_open_nonempty (e i ⁻¹' O) (hO.preimage (hc i)) ⟨z, hxO⟩
  exact ⟨e i z', hz'O, mem_iInter.mpr fun n ↦ mem_iInter.mp hz' n⟩

/-- In a space without isolated points, a nonempty open set is not contained in a set all of
whose subsets are closed. -/
theorem exists_notMem_of_isOpen {X : Type*} [TopologicalSpace X] {P : Set X}
    (hP : ∀ s ⊆ P, IsClosed s) (hiso : ∀ x : X, ¬IsOpen ({x} : Set X)) {U : Set X}
    (hU : IsOpen U) {x : X} (hx : x ∈ U) : ∃ y ∈ U, y ∉ P := by
  by_contra! h
  apply hiso x
  have : U ∩ (P \ {x})ᶜ = {x} := by
    refine Subset.antisymm (fun z hz ↦ ?_) (singleton_subset_iff.mpr ⟨hx, fun h' ↦ h'.2 rfl⟩)
    by_contra hzx
    exact hz.2 ⟨h z hz.1, hzx⟩
  rw [← this]
  exact hU.inter (hP _ sdiff_subset).isOpen_compl

/-- An uncountable power of `ℕ` is first countable at no point: countably many basic cylinders
restrict only countably many coordinates. -/
theorem not_isCountablyGenerated_nhds_pi {ι : Type*} (hι : ¬Countable ι) (x : ι → ℕ) :
    ¬(𝓝 x).IsCountablyGenerated := by
  classical
  intro _
  obtain ⟨B, hB⟩ := (𝓝 x).exists_antitone_basis
  have hmem : ∀ n, ∃ I : Set ι, I.Finite ∧ ∃ U : ι → Set ℕ, (∀ i, U i ∈ 𝓝 (x i)) ∧
      I.pi U ⊆ B n := fun n ↦ by
    have := hB.mem n
    rwa [nhds_pi, Filter.mem_pi] at this
  choose I hI U hU hIU using hmem
  obtain ⟨j, hj⟩ : ∃ j, j ∉ ⋃ n, I n := by
    by_contra! h
    exact hι (countable_univ_iff.mp
      ((countable_iUnion fun n ↦ (hI n).countable).mono fun j _ ↦ h j))
  have hS : (fun y : ι → ℕ ↦ y j) ⁻¹' {x j} ∈ 𝓝 x :=
    ((isOpen_discrete _).preimage (continuous_apply j)).mem_nhds rfl
  obtain ⟨n, hn⟩ := hB.mem_iff.1 hS
  have hy : Function.update x j (x j + 1) ∈ (I n).pi (U n) := fun i hi ↦ by
    have hij : i ≠ j := fun h ↦ hj (mem_iUnion.2 ⟨n, h ▸ hi⟩)
    rw [Function.update_of_ne hij]
    exact mem_of_mem_nhds (hU n i)
  have := hn (hIU n hy)
  simp at this

/-- A point whose neighbourhood filter is not countably generated has no metrizable open
neighbourhood. -/
theorem not_metrizableSpace_of_not_isCountablyGenerated {X : Type*} [TopologicalSpace X] {x : X}
    (hx : ¬(𝓝 x).IsCountablyGenerated) (V : Set X) (hV : IsOpen V) (hxV : x ∈ V) :
    ¬MetrizableSpace V := fun _ ↦ by
  let := metrizableSpaceMetric V
  apply hx
  rw [← hV.isOpenEmbedding_subtypeVal.map_nhds_eq ⟨x, hxV⟩]
  infer_instance

/-! ### Consequences of failing the Hausdorff axiom in a `T₁` space -/

section NotT2

variable [T1Space X] (h : ¬T2Space X)
include h

theorem not_regularSpace_of_not_t2Space : ¬RegularSpace X := fun _ ↦ h inferInstance

theorem not_completelyRegularSpace_of_not_t2Space : ¬CompletelyRegularSpace X := fun _ ↦
  h inferInstance

theorem not_normalSpace_of_not_t2Space : ¬NormalSpace X := fun _ ↦ h inferInstance

theorem not_perfectlyNormalSpace_of_not_t2Space : ¬PerfectlyNormalSpace X := fun _ ↦
  h inferInstance

omit [T1Space X] in
theorem not_metrizableSpace_of_not_t2Space : ¬MetrizableSpace X := fun _ ↦ h inferInstance

omit [T1Space X] in
theorem not_isCompletelyMetrizableSpace_of_not_t2Space : ¬IsCompletelyMetrizableSpace X :=
  fun _ ↦ h inferInstance

end NotT2

end TopologyByExample
