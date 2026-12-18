/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.OneManifoldClassification
import all TopologyByExample.Theorems.CWCompact1D
import all TopologyByExample.Theorems.LeafBundle024
import all TopologyByExample.Theorems.PiCharts

/-!
# Dispersion sets, homeomorphisms and local charts of finite graphs

Deletion of the vertices and a countable dense subset of the interior of each edge
leaves a totally disconnected subspace. A single edge suffices to exhibit two
noncommuting homeomorphisms, one of infinite order. If the graph is connected,
nondegenerate, locally a Euclidean half-space and has no cut point, it is a circle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Function Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.FiniteGraphProfile

open CWComplexes FinGraph

variable {G : FinGraph} {X : Type*} [TopologicalSpace X]
  [CWComplexSpace X] [CompactSpace X] [DimAtMostOneSpace X]

private theorem open_edge (e : G.E) : IsOpenEmbedding (Space.edgePt e) := by
  rw [isOpenEmbedding_iff_continuous_injective_isOpenMap]
  refine ⟨?_, fun _ _ h ↦ (Space.edgePt.inj h).2, ?_⟩
  · let j : Ioo (0 : ℝ) 1 → I := fun r ↦ ⟨r.val, r.property.1.le, r.property.2.le⟩
    have hj : Continuous j := continuous_subtypeVal.subtype_mk _
    exact ((continuous_edge e).comp hj).congr fun r ↦
      edge_of_mem_Ioo e r.property.1 r.property.2
  intro U hU
  rw [FinGraph.isOpen_iff]
  intro d
  by_cases hd : d = e
  · subst d
    have heq : G.edge e ⁻¹' (Space.edgePt e '' U) =
        Subtype.val ⁻¹' (Subtype.val '' U) := by
      ext t
      constructor
      · rintro ⟨r, hr, ht⟩
        rcases unitInterval_cases t with rfl | rfl | ⟨h₀, h₁⟩
        · rw [edge_zero] at ht
          cases ht
        · rw [edge_one] at ht
          cases ht
        rw [edge_of_mem_Ioo e h₀ h₁] at ht
        exact ⟨r, hr, congrArg Subtype.val (Space.edgePt.inj ht).2⟩
      · rintro ⟨r, hr, ht⟩
        have htr : t = (⟨r.val, r.property.1.le, r.property.2.le⟩ : I) := Subtype.ext ht.symm
        subst t
        exact ⟨r, hr, (edge_of_mem_Ioo e (t := ⟨r.val, r.property.1.le, r.property.2.le⟩)
          r.property.1 r.property.2).symm⟩
    rw [heq]
    exact (isOpen_Ioo.isOpenMap_subtypeVal U hU).preimage continuous_subtypeVal
  have heq : G.edge d ⁻¹' (Space.edgePt e '' U) = ∅ := by
    apply eq_empty_of_forall_notMem
    rintro t ⟨r, _, ht⟩
    rcases unitInterval_cases t with rfl | rfl | ⟨h₀, h₁⟩
    · rw [edge_zero] at ht
      cases ht
    · rw [edge_one] at ht
      cases ht
    rw [edge_of_mem_Ioo d h₀ h₁] at ht
    exact hd (Space.edgePt.inj ht).1.symm
  rw [heq]
  exact isOpen_empty

private theorem one_edge {S : Set G.Space} (hs : IsPreconnected S)
    (hv : ∀ v, Space.vtx v ∉ S) {e : G.E} {r : Ioo (0 : ℝ) 1}
    (hr : Space.edgePt e r ∈ S) : S ⊆ range (Space.edgePt e) := by
  have hc := (isCompact_range (continuous_edge e)).isClosed
  refine hs.subset_left_of_subset_union (open_edge e).isOpen_range
    hc.isOpen_compl ?_ ?_ ⟨_, hr, r, rfl⟩
  · apply disjoint_left.mpr
    rintro _ ⟨s, rfl⟩ hn
    exact hn ⟨⟨s.val, s.property.1.le, s.property.2.le⟩,
      edge_of_mem_Ioo e s.property.1 s.property.2⟩
  intro y hy
  by_cases hym : y ∈ range (G.edge e)
  · obtain ⟨t, rfl⟩ := hym
    rcases unitInterval_cases t with rfl | rfl | ⟨ht, ht'⟩
    · rw [edge_zero] at hy
      exact (hv _ hy).elim
    · rw [edge_one] at hy
      exact (hv _ hy).elim
    · exact Or.inl ⟨_, (edge_of_mem_Ioo e ht ht').symm⟩
  exact Or.inr hym

/-- A compact CW-complex of covering dimension at most one has a countable dispersion set. -/
theorem dispersion : HasCountableDispersionSet X := by
  obtain ⟨G, ⟨f⟩⟩ := cw_compact_dimAtMostOne_exists_finGraph_homeomorph (X := X)
  apply (Homeomorph.hasCountableDispersionSet_iff f).mpr
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (Ioo (0 : ℝ) 1)
  refine ⟨range Space.vtx ∪ ⋃ e : G.E, Space.edgePt e '' D,
    (countable_range _).union (countable_iUnion fun _ ↦ hc.image _), ?_⟩
  intro S hS hs x hx y hy
  have hv (v : G.V) : Space.vtx v ∉ S := fun h ↦ hS h (Or.inl ⟨v, rfl⟩)
  cases x with
  | vtx v => exact (hv v hx).elim
  | edgePt e r =>
    have hsub := one_edge hs hv hx
    obtain ⟨s, rfl⟩ := hsub hy
    have hi : IsPreconnected (Space.edgePt e ⁻¹' S) := by
      rw [← (open_edge e).isInducing.isPreconnected_image,
        image_preimage_eq_of_subset hsub]
      exact hs
    have hle {a b} (ha : Space.edgePt e a ∈ S) (hb : Space.edgePt e b ∈ S) : a ≤ b := by
      by_contra! h
      obtain ⟨t, ht, hbt, hta⟩ := hd.exists_between h
      have hm : Space.edgePt e t ∈ S := hi.ordConnected.out hb ha ⟨hbt.le, hta.le⟩
      exact hS hm (Or.inr (mem_iUnion.mpr ⟨e, t, ht, rfl⟩))
    exact congrArg _ (le_antisymm (hle hx hy) (hle hy hx))

omit [CWComplexSpace X] [CompactSpace X] [DimAtMostOneSpace X] in
private theorem edge_exists (f : X ≃ₜ G.Space) (hn : ¬DiscreteTopology X) :
    Nonempty G.E := by
  by_contra! he
  apply hn
  apply f.discreteTopology_iff.mpr
  exact discreteTopology_iff_isOpen_singleton.mpr fun x ↦
    (FinGraph.isOpen_iff _).mpr fun e ↦ isEmptyElim e

private abbrev J := Ioo (0 : ℝ) 1
private def leftQuarter : J := ⟨1 / 4, by norm_num, by norm_num⟩
private def rightQuarter : J := ⟨3 / 4, by norm_num, by norm_num⟩
private def middle : J := ⟨1 / 2, by norm_num, by norm_num⟩

private def stretch (e : G.E) (r : J) : G.Space ≃ₜ G.Space :=
  G.edgeHomeo e (unitIntervalStretch r.val r.property.1 r.property.2)
    (Subtype.ext (by simp [unitIntervalStretch, stretchVal]))
    (Subtype.ext (by
      change stretchVal r.val 1 = 1
      unfold stretchVal
      rw [ite_eq_right (by norm_num)]
      ring))

private theorem stretch_apply (e : G.E) (r s t : J) (h : stretchVal r.val s.val = t.val) :
    stretch e r (.edgePt e s) = .edgePt e t := by
  change (if e = e then Space.edgePt e _ else _) = Space.edgePt e t
  rw [ite_eq_left rfl]
  exact congrArg (Space.edgePt e) (Subtype.ext h)

/-- A nondiscrete compact CW-complex of covering dimension at most one has
noncommuting self-homeomorphisms. -/
theorem not_abelian (hn : ¬DiscreteTopology X) : ¬AbelianHomeomorphismGroup X := by
  obtain ⟨G, ⟨f⟩⟩ := cw_compact_dimAtMostOne_exists_finGraph_homeomorph (X := X)
  obtain ⟨e⟩ := edge_exists f hn
  intro h
  have : AbelianHomeomorphismGroup G.Space :=
    (Homeomorph.abelianHomeomorphismGroup_iff f).mp h
  have he := congrArg (fun g : G.Space ≃ₜ G.Space ↦ g (.edgePt e middle))
    (AbelianHomeomorphismGroup.out (stretch e leftQuarter) (stretch e rightQuarter))
  let a : J := ⟨3 / 8, by norm_num, by norm_num⟩
  let b : J := ⟨5 / 8, by norm_num, by norm_num⟩
  simp only [Homeomorph.trans_apply] at he
  rw [stretch_apply e leftQuarter middle leftQuarter (by
        norm_num [stretchVal, leftQuarter, middle]),
      stretch_apply e rightQuarter middle rightQuarter (by
        norm_num [stretchVal, rightQuarter, middle]),
      stretch_apply e rightQuarter leftQuarter a (by
        norm_num [stretchVal, leftQuarter, rightQuarter, a]),
      stretch_apply e leftQuarter rightQuarter b (by
        norm_num [stretchVal, leftQuarter, rightQuarter, b])] at he
  have hab := congrArg Subtype.val (Space.edgePt.inj he).2
  norm_num [a, b] at hab

private theorem left_iterates (e : G.E) (n : ℕ) :
    ∃ t : J, t.val ≤ 1 / 2 ∧
      (stretch e leftQuarter : G.Space → G.Space)^[n] (.edgePt e middle) = .edgePt e t := by
  induction n with
  | zero => exact ⟨middle, le_rfl, rfl⟩
  | succ n ih =>
    obtain ⟨s, hs, hs'⟩ := ih
    let t : J := ⟨s.val / 2, half_pos s.property.1, by linarith⟩
    rw [iterate_succ_apply', hs']
    refine ⟨t, by dsimp [t]; linarith, stretch_apply e _ _ _ ?_⟩
    simp only [stretchVal, ite_eq_left hs, leftQuarter, t]
    ring

/-- A nondiscrete compact CW-complex of covering dimension at most one has
a self-homeomorphism of infinite order. -/
theorem not_torsion (hn : ¬DiscreteTopology X) : ¬TorsionHomeomorphismGroup X := by
  obtain ⟨G, ⟨f⟩⟩ := cw_compact_dimAtMostOne_exists_finGraph_homeomorph (X := X)
  obtain ⟨e⟩ := edge_exists f hn
  intro h
  have : TorsionHomeomorphismGroup G.Space :=
    (Homeomorph.torsionHomeomorphismGroup_iff f).mp h
  obtain ⟨n, hn', he⟩ := TorsionHomeomorphismGroup.out (stretch e leftQuarter)
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn'.ne'
  obtain ⟨s, hs, hs'⟩ := left_iterates e m
  have hp := congrFun he (.edgePt e middle)
  rw [iterate_succ_apply', hs', id_eq] at hp
  let t : J := ⟨s.val / 2, half_pos s.property.1, by linarith⟩
  rw [stretch_apply e leftQuarter s t (by
    simp only [stretchVal, ite_eq_left hs, leftQuarter, t]
    ring)] at hp
  have ht := congrArg Subtype.val (Space.edgePt.inj hp).2
  dsimp only [middle, t] at ht
  linarith

open LocalModels

/-- A nondegenerate connected finite graph without cut points which admits local
Euclidean half-space charts is homeomorphic to the circle. -/
theorem circle [PreconnectedSpace X] (hn : ¬Subsingleton X) (hc : ¬HasCutPoint X)
    (h : Variable true X) : Nonempty (X ≃ₜ Circle) := by
  have : T2Space X := CWComplexSpace.t2
  have : SecondCountableTopology X := h.second_countable
  obtain ⟨G, ⟨f⟩⟩ := cw_compact_dimAtMostOne_exists_finGraph_homeomorph (X := X)
  obtain ⟨e⟩ := edge_exists f (fun _ ↦ hn subsingleton_of_preconnected_totallyDisconnected)
  have hm : At middle ℝ :=
    At.pull isOpen_Ioo.isOpenEmbedding_subtypeVal (LocalModels.self middle.val)
  have he := (hm.push (open_edge e)).map f.symm
  have h₁ : ModelAt true (f.symm (.edgePt e middle)) 1 :=
    boundary_at (he.change (_root_.Homeomorph.funUnique (Fin 1) ℝ).symm)
  obtain ⟨n, hdim⟩ := (fixedConnectedBoundary h).out
  have hn₁ : n = 1 := halfUnique (hdim _) h₁
  subst n
  have hr : Charts X (Ici (0 : ℝ)) := by
    refine ⟨fun x ↦ ?_⟩
    have hx : At x ((Fin 0 → ℝ) × Ici (0 : ℝ)) := hdim x
    exact hx.change (_root_.Homeomorph.uniqueProd _ _)
  by_cases hline : Charts X ℝ
  · exact Characterisations.compact_connected_oneManifold hline (fun _ ↦ hn inferInstance)
  obtain ⟨g⟩ :=
    Characterisations.compact_connected_oneManifold_with_boundary_not_manifold hr hline
  exact (hc ((Homeomorph.hasCutPoint_iff g).mpr (hasCutPoint_of_linearlyOrderable
    (not_subsingleton_iff_nontrivial.mpr inferInstance) ⟨inferInstance, inferInstance⟩))).elim

end TopologyByExample.FiniteGraphProfile
