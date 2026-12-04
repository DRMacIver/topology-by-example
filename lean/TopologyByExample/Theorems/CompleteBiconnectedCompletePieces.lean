/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCompleteMetricTools
public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedDisconnected

/-!
# Actual normalized complete pieces

Each parametrized thin seed is given a compatible complete bounded metric,
with its ports at unit distance and its carrier map nonexpanding. Missing
core labels are then added as isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.Conj5CompletePieces

open Conj5ThinSeed MetricAmalgam MillerPlane

/-- The thin seed with a chosen compatible complete metric. -/
def Raw (d : StripData) := d.Space

namespace Raw

variable (d : StripData)

instance : TopologicalSpace (Raw d) := inferInstanceAs (TopologicalSpace d.Space)
instance : PolishSpace (Raw d) := inferInstanceAs (PolishSpace d.Space)
instance : MetricSpace (Raw d) := completelyMetrizableMetric (Raw d)
instance : CompleteSpace (Raw d) := complete_completelyMetrizableMetric (Raw d)
instance : TotallyDisconnectedSpace (Raw d) := inferInstanceAs (TotallyDisconnectedSpace d.Space)

/-- The chosen complete metric induces the original seed topology. -/
def homeomorph : Raw d ≃ₜ d.Space := Homeomorph.refl _

/-- The boundary ports in the complete-metric copy of the seed. -/
def ports : Set (Raw d) := (homeomorph d) ⁻¹' range d.boundaryPort

instance : Countable (ports d) :=
  ((countable_range d.boundaryPort).preimage (homeomorph d).injective).to_subtype

instance : DiscreteTopology (ports d) := by
  change DiscreteTopology (range d.boundaryPort)
  exact isDiscrete_iff_discreteTopology.mp d.isDiscrete_boundaryPorts

/-- The boundary-port set is closed in the complete-metric seed. -/
theorem isClosed_ports : IsClosed (ports d) :=
  d.isClosed_boundaryPorts.preimage (homeomorph d).continuous

/-- A continuous real coordinate separating all boundary ports by at least one. -/
def separator : C(Raw d, ℝ) := separatingFunction (ports d) (isClosed_ports d)

end Raw

variable {d : StripData} {D M : Set carrier} (P : Parametrization d D M)

/-- The bounded carrier used for nonexpanding coordinate maps. -/
abbrev Carrier (M : Set carrier) := BoundedMetric M

/-- The full unit-discrete core. -/
abbrev Core (D : Set carrier) := DiscreteCore D

/-- The parametrized map out of the complete-metric seed. -/
def rawMap : C(Raw d, Carrier M) :=
  ⟨fun x ↦ ⟨P.map (Raw.homeomorph d x)⟩,
    BoundedMetric.homeomorph.symm.continuous.comp
      (P.continuous_map.comp (Raw.homeomorph d).continuous)⟩

/-- The bounded complete normalization of one parametrized seed. -/
abbrev Normalized := NormalizedMetric (Raw.separator d) (rawMap P)

/-- Normalization preserves the original seed topology. -/
def normalizedHomeomorph : Normalized P ≃ₜ d.Space :=
  (MetricAmalgam.normalizedHomeomorph (Raw.separator d) (rawMap P)).trans (Raw.homeomorph d)

/-- The original port with its normalized metric. -/
def normalizedPort (k : P.labels) : Normalized P := (normalizedHomeomorph P).symm (P.port k)

/-- The carrier map on the normalized piece. -/
def normalizedMap (x : Normalized P) : Carrier M :=
  rawMap P (MetricAmalgam.normalizedHomeomorph (Raw.separator d) (rawMap P) x)

/-- The normalized carrier map is nonexpanding. -/
theorem lipschitz_normalizedMap : LipschitzWith 1 (normalizedMap P) :=
  lipschitz_normalized_map (Raw.separator d) (rawMap P) (fun _ _ ↦ BoundedMetric.dist_le_one _ _)

/-- Distinct ports have exact unit distance in the normalized metric. -/
theorem normalizedPort_dist {k l : P.labels} (hkl : k ≠ l) :
    dist (normalizedPort P k) (normalizedPort P l) = 1 := by
  apply normalized_dist_eq_one
  have hk : (Raw.homeomorph d).symm (P.port k) ∈ Raw.ports d := by
    change P.port k ∈ range d.boundaryPort
    rw [← P.range_port]
    exact mem_range_self k
  have hl : (Raw.homeomorph d).symm (P.port l) ∈ Raw.ports d := by
    change P.port l ∈ range d.boundaryPort
    rw [← P.range_port]
    exact mem_range_self l
  exact separatingFunction_dist (Raw.ports d) (Raw.isClosed_ports d) ⟨_, hk⟩ ⟨_, hl⟩
    (fun h ↦ hkl (P.port_injective ((Raw.homeomorph d).symm.injective
      (congrArg Subtype.val h))))

/-- Add all missing core labels to the normalized piece. -/
abbrev Space := Padding (Normalized P) D P.labels

/-- The entire discrete core embedded in one padded piece. -/
def port : Core D → Space P := Padding.port P.labels (normalizedPort P)

/-- The padded core inclusion is isometric. -/
theorem isometry_port : Isometry (port P) :=
  Padding.isometry_port P.labels (normalizedPort P) (fun _ _ h ↦ normalizedPort_dist P h)

/-- The original thin seed included in the padded complete piece. -/
def inclusion (x : d.Space) : Space P := UnitSum.inl ((normalizedHomeomorph P).symm x)

/-- The original seed inclusion is continuous. -/
theorem continuous_inclusion : Continuous (inclusion P) :=
  (UnitSum.isometry_inl (fun _ _ ↦ BoundedMetric.dist_le_one _ _)).continuous.comp
    (normalizedHomeomorph P).symm.continuous

/-- Every label present in the parametrization is included at its original port. -/
theorem port_eq_inclusion (k : P.labels) :
    port P ⟨k.val⟩ = inclusion P (P.port k) := Padding.port_mem _ _ _ k.property

variable (hDM : D ⊆ M)

/-- The core-label inclusion in the bounded carrier. -/
def coreMap (k : D) : Carrier M := ⟨⟨k.val, hDM k.property⟩⟩

/-- The map from the padded piece to the bounded carrier. -/
def map : Space P → Carrier M := Padding.map P.labels (normalizedMap P) (coreMap hDM)

/-- Padding preserves the unit Lipschitz bound of the carrier map. -/
theorem lipschitz_map : LipschitzWith 1 (map P hDM) :=
  Padding.lipschitz_map P.labels (normalizedMap P) (coreMap hDM) (lipschitz_normalizedMap P)
    BoundedMetric.dist_le_one

/-- The padded map takes every port to its prescribed carrier label. -/
theorem map_port (k : Core D) : map P hDM (port P k) = coreMap hDM k.val := by
  apply Padding.map_port
  intro l
  apply congrArg BoundedMetric.mk
  apply Subtype.ext
  exact P.map_port l

/-- Core labels remain distinct in the bounded carrier. -/
theorem coreMap_injective : Injective (coreMap hDM) := by
  intro k l h
  apply Subtype.ext
  have hval : (coreMap hDM k).val = (coreMap hDM l).val :=
    congrArg (fun z : Carrier M ↦ z.val) h
  exact congrArg (fun z : M ↦ z.val) hval

/-- Every padded fiber over a core point consists of its one core port. -/
theorem eq_port_of_map_eq (x : Space P) (k : Core D)
    (hx : map P hDM x = coreMap hDM k.val) : x = port P k := by
  apply Padding.eq_port_of_map_eq P.labels (normalizedPort P) (normalizedMap P) (coreMap hDM)
    (coreMap_injective hDM) _ x k hx
  intro y l hy
  have hval : (normalizedMap P y).val = (coreMap hDM l).val :=
    congrArg (fun z : Carrier M ↦ z.val) hy
  have hy' : (P.map (normalizedHomeomorph P y)).val = l.val :=
    congrArg (fun z : M ↦ z.val) hval
  obtain ⟨hl, heq⟩ := P.eq_port_of_map_val_eq (normalizedHomeomorph P y) l hy'
  refine ⟨hl, (normalizedHomeomorph P).injective ?_⟩
  simpa only [normalizedPort, Homeomorph.apply_symm_apply] using heq

omit hDM in
/-- The inclusion of the raw seed is injective. -/
theorem inclusion_injective : Injective (inclusion P) :=
  (UnitSum.isometry_inl (fun _ _ ↦ BoundedMetric.dist_le_one _ _)).injective.comp
    (normalizedHomeomorph P).symm.injective

omit hDM in
/-- An original nonport remains outside the entire padded core. -/
theorem inclusion_notMem_range_port {x : d.Space} (hx : x ∉ range d.boundaryPort) :
    inclusion P x ∉ range (port P) := by
  classical
  rintro ⟨k, hk⟩
  by_cases hkl : k.val ∈ P.labels
  · have he : port P k = inclusion P (P.port ⟨k.val, hkl⟩) := by
      change port P ⟨k.val⟩ = _
      exact port_eq_inclusion P ⟨k.val, hkl⟩
    have heq := inclusion_injective P (he.symm.trans hk)
    apply hx
    rw [← P.range_port]
    exact ⟨⟨k.val, hkl⟩, heq⟩
  · have he : port P k = UnitSum.inr ⟨⟨k.val, hkl⟩⟩ :=
      Padding.port_notMem P.labels (normalizedPort P) _ hkl
    rw [he] at hk
    have hsum : Sum.inr (DiscreteCore.mk (⟨k.val, hkl⟩ : ↥(P.labelsᶜ))) =
        Sum.inl ((normalizedHomeomorph P).symm x) :=
      congrArg (fun z : Space P ↦ z.val) hk
    cases hsum

omit hDM in
/-- Reindexing the original boundary ports by carrier labels preserves robust color detection. -/
theorem detects_original_ports : Padding.DetectsPortColors P.labels P.port := by
  intro F hF f hf x
  obtain ⟨k, hk, heq⟩ := d.detects_ports F hF f hf x
  have hmem : d.boundaryPort k ∈ range P.port := by
    rw [P.range_port]
    exact mem_range_self k
  obtain ⟨l, hl⟩ := hmem
  refine ⟨l, hl ▸ hk, ?_⟩
  convert heq using 1
  congr 1
  exact Subtype.ext hl

omit hDM in
/-- Every color after finite deletion from a padded normalized piece occurs at a core port. -/
theorem detects_ports (F : Set (Space P)) (hF : F.Finite)
    (f : ↥(Fᶜ) → Bool) (hf : Continuous f) (x : ↥(Fᶜ)) :
    ∃ (k : Core D) (hk : port P k ∉ F), f ⟨port P k, hk⟩ = f x := by
  have hn : Padding.DetectsPortColors P.labels (normalizedPort P) :=
    (detects_original_ports P).homeomorph (normalizedHomeomorph P).symm
  exact Padding.detectsPortColors P.labels (normalizedPort P)
    (fun _ _ ↦ BoundedMetric.dist_le_one _ _) hn F hF f hf x

/-- The padded map restricts to the parametrized original map. -/
theorem map_inclusion (x : d.Space) : map P hDM (inclusion P x) = ⟨P.map x⟩ := rfl

/-- Every normalized padded piece is complete. -/
theorem completeSpace : CompleteSpace (Space P) := inferInstance

/-- Every normalized padded piece is totally disconnected. -/
theorem totallyDisconnectedSpace : TotallyDisconnectedSpace (Space P) := inferInstance

end TopologyByExample.Conj5CompletePieces
