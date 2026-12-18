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
* `TopologyByExample.not_separable_countableDenseHomogeneous`: nonseparable spaces
  are countable dense homogeneous, vacuously.
* `TopologyByExample.not_countableDenseHomogeneousSpace_of_not_homogeneousSpace`: a preconnected
  second-countable countable dense homogeneous space is homogeneous.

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
