/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PlankExtensor
public import TopologyByExample.OpenProblems.Resolved.Subdivision
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.Frames
import TopologyByExample.OpenProblems.Resolved.PolyhedronExtensor
import TopologyByExample.OpenProblems.Resolved.SmallInd
import TopologyByExample.OpenProblems.Resolved.Circle
import TopologyByExample.OpenProblems.Resolved.PolyhedronFibre
import Mathlib.Tactic

/-!
# Extending maps to polyhedra over most of a space with attached blocks

Let `X` and `Y` be compact metrizable spaces of dimension at most two, and attach to `X` products of
convergent sequences and `Y`. Let a connected polyhedron be an absolute extensor for `X` or for `Y`.
Then every map of a closed subset of the space to the polyhedron extends to an open set for whose
complement the polyhedron is an absolute extensor.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Attach

open TopologyByExample.OpenProblems.QagtPartQ1 Polyhedron Solutions.TbeOp1242

variable {m : ℕ} {K : Set (Finset (Fin m))}

/-- A map of a closed set, extended to a neighbourhood with a boundary of dimension at most one. -/
theorem exists_map_frame (hK : IsSimplicialComplex m K) {M : Type} [TopologicalSpace M]
    [CompactSpace M] [MetrizableSpace M] (hM : SmallInductiveDimLe 2 M) {F : Set M}
    (hF : IsClosed F) {f : M → GeomRealization K} (hf : ContinuousOn f F) :
    ∃ (W : Set M) (g : M → GeomRealization K), IsOpen W ∧ F ⊆ W ∧ ContinuousOn g (closure W) ∧
      EqOn g f F ∧ TopologyByExample.CoveringDimLe (frontier W) 1 := by
  obtain ⟨O, g, hO, hFO, hg, hgf⟩ := Modification.nbhdExt_geomRealization hK M F f hF hf
  obtain ⟨W, hW, hFW, hWO, hd⟩ := Frames.exists_frame hM hF hO hFO
  exact ⟨W, g, hW, hFW, hg.mono hWO, hgf, hd⟩

/-- The extension to the complement of the boundary of a frame. -/
theorem exists_frame_extension {M L : Type} [TopologicalSpace M] [TopologicalSpace L] {W : Set M}
    (hW : IsOpen W) (l : L) {g : M → L} (hg : ContinuousOn g W) :
    ∃ g' : M → L, ContinuousOn g' (frontier W)ᶜ ∧ EqOn g' g W := by
  classical
  refine ⟨fun x ↦ if x ∈ W then g x else l, fun x hx ↦ ContinuousAt.continuousWithinAt ?_,
    fun x hx ↦ ite_eq_left hx⟩
  by_cases h : x ∈ W
  · exact (hg.continuousAt (hW.mem_nhds h)).congr
      (mem_of_superset (hW.mem_nhds h) fun y hy ↦ (ite_eq_left hy).symm)
  · have h1 : x ∉ closure W := fun h' ↦ hx ⟨h', by rwa [hW.interior_eq]⟩
    refine ContinuousAt.congr (f := fun _ ↦ l) continuousAt_const
      (mem_of_superset (isClosed_closure.isOpen_compl.mem_nhds h1) fun y hy ↦ ?_)
    exact (ite_eq_right fun h ↦ hy (subset_closure h)).symm

variable {X Y : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]
  [TopologicalSpace Y] [CompactSpace Y] [MetrizableSpace Y]

/-- The extension of a map, given a map on the closure of an open subset of the base. -/
theorem exists_extension_of_base (hK : IsSimplicialComplex m K) (hKc : Cocycle.EdgeConnected K)
    (hY : SmallInductiveDimLe 2 Y) {F : Set (Plank X Y)} (hF : IsClosed F)
    {f : Plank X Y → GeomRealization K} {W : Set X} (hW : IsOpen W)
    (hFW : ∀ x, base (plankMap X Y) x ∈ F → x ∈ W)
    (hf : ContinuousOn f (F ∪ base (plankMap X Y) '' closure W))
    (h₀ : IsAbsExtensor ↥(frontier W) (GeomRealization K))
    (h : ∀ i, IsAbsExtensor ↥(plankMap X Y i ⁻¹' frontier W) (GeomRealization K)) :
    ∃ (U : Set (Plank X Y)) (g : Plank X Y → GeomRealization K), IsOpen U ∧ F ⊆ U ∧
      ContinuousOn g U ∧ EqOn g f F ∧ IsAbsExtensor ↥Uᶜ (GeomRealization K) := by
  classical
  have hc := continuous_plankMap X Y
  have := compactSpace hc
  have := t2Space (g := plankMap X Y)
  have := Frames.metrizableSpace_sequence
  let b := base (plankMap X Y)
  let e := block (plankMap X Y)
  have hbW : IsClosed (b '' closure W) := isClosedEmbedding_base.isClosedMap _ isClosed_closure
  obtain ⟨φ, O, hφ, hO, hFO, hφO, hφf⟩ := exists_nhds_extension hK (hF.union hbW)
    (continuousOn_iff_continuous_domRestrict.1 hf)
  obtain ⟨O₁, E₁, hO₁, hWO₁, -, hE₁⟩ := exists_uniform_nhds hO isClosed_closure
    fun x hx ↦ hFO (Or.inr ⟨x, hx, rfl⟩)
  obtain ⟨O₂, E₂, hO₂, hWO₂, -, hE₂⟩ := exists_uniform_nhds hF.isOpen_compl hW.isClosed_compl
    fun x hx h ↦ hx (hFW x h)
  let E := E₁ ∪ E₂
  -- the exceptional blocks
  have hsmall : SmallInductiveDimLe 2 (OnePoint ℕ × Y) := by
    refine SmallInd.prod_of_zero ?_ hY
    have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
    exact (smallInductiveDimLe_congr (Homeomorph.Set.univ _)).1
      (SmallInd.zero_of_subset_iUnion isClosed_univ (fun x : OnePoint ℕ ↦ {x})
        (fun x ↦ isClosed_singleton) (fun x _ ↦ mem_iUnion.2 ⟨x, rfl⟩) fun x ↦
          smallInductiveDimLe_zero)
  have hex : ∀ i, ∃ (V : Set (OnePoint ℕ × Y)) (g : OnePoint ℕ × Y → GeomRealization K),
      IsOpen V ∧ e i ⁻¹' F ⊆ V ∧ ContinuousOn g V ∧ EqOn g (f ∘ e i) (e i ⁻¹' F) ∧
      TopologyByExample.CoveringDimLe ↥Vᶜ 1 := by
    intro i
    have h1 : ContinuousOn (f ∘ e i) (e i ⁻¹' F) :=
      (hf.mono subset_union_left).comp (continuous_block hc i).continuousOn fun _ h ↦ h
    obtain ⟨V, g, hV, hFV, hg, hgf, hd⟩ := exists_map_frame hK hsmall
      (hF.preimage (continuous_block hc i)) h1
    obtain ⟨g', hg', hgg'⟩ := exists_frame_extension hV (vert hK ⟨0, hK.1⟩)
      (hg.mono subset_closure)
    refine ⟨(frontier V)ᶜ, g', isClosed_frontier.isOpen_compl, fun x hx h' ↦ h'.2 ?_, hg',
      fun x hx ↦ (hgg' (hFV hx)).trans (hgf hx), ?_⟩
    · rw [hV.interior_eq]
      exact hFV hx
    · rwa [compl_compl]
  choose V g hV hFV hg hgf hVd using hex
  -- the map away from the exceptional blocks
  let A : Set (Plank X Y) := ⋂ i ∈ E, (range (e i))ᶜ
  have hA : IsOpen A := isOpen_biInter_finset fun i _ ↦
    (isClopen_range_block hc i).isClosed.isOpen_compl
  let φ' : Plank X Y → GeomRealization K := fun z ↦
    if h : φ z ∈ GeomRealization K then ⟨φ z, h⟩ else vert hK ⟨0, hK.1⟩
  have hφ' : ContinuousOn φ' O := by
    rw [continuousOn_iff_continuous_domRestrict]
    have : Continuous fun z : O ↦ (⟨φ z.val, hφO _ z.property⟩ : GeomRealization K) :=
      (hφ.comp continuous_subtypeVal).subtype_mk _
    convert this using 1
    exact funext fun z ↦ dite_eq_left _
  have hAcases : ∀ z ∈ A, (∃ x, z = b x) ∨ ∃ i p, z = e i p ∧ i ∉ E := by
    intro z hz
    rcases cases _ z with h | ⟨i, p, rfl⟩
    · exact Or.inl h
    · exact Or.inr ⟨i, p, rfl, fun hi ↦ mem_iInter₂.1 hz i hi ⟨p, rfl⟩⟩
  let W' : Set (Plank X Y) := A ∩ proj _ ⁻¹' W
  have hW' : IsOpen W' := hA.inter (hW.preimage (continuous_proj _))
  have hW'O : W' ⊆ O := by
    rintro z ⟨hzA, hzW⟩
    rcases hAcases z hzA with ⟨x, rfl⟩ | ⟨i, p, rfl, hi⟩
    · exact hFO (Or.inr ⟨x, subset_closure hzW, rfl⟩)
    · exact hE₁ i (fun h ↦ hi (Finset.mem_union_left _ h)) p (hWO₁ (subset_closure hzW))
  let g₀ : Plank X Y → GeomRealization K := fun z ↦
    if proj _ z ∈ W then φ' z else vert hK ⟨0, hK.1⟩
  have hg₀ : ∀ z ∈ A, proj _ z ∉ frontier W → ContinuousAt g₀ z := by
    intro z hzA hz
    by_cases h : proj _ z ∈ W
    · have h1 := hW'.mem_nhds ⟨hzA, h⟩
      exact ((hφ'.mono hW'O).continuousAt h1).congr
        (mem_of_superset h1 fun y hy ↦ (ite_eq_left hy.2).symm)
    · have h1 : proj _ z ∉ closure W := fun h' ↦ hz ⟨h', by rwa [hW.interior_eq]⟩
      refine ContinuousAt.congr (f := fun _ ↦ vert hK ⟨0, hK.1⟩) continuousAt_const (mem_of_superset
        ((isClosed_closure.isOpen_compl.preimage (continuous_proj _)).mem_nhds h1) fun y hy ↦ ?_)
      exact (ite_eq_right fun h ↦ hy (subset_closure h)).symm
  let G : Plank X Y → GeomRealization K := fun z ↦
    if h : ∃ (i : Seqs X) (p : OnePoint ℕ × Y), i ∈ E ∧ e i p = z then
      g h.choose h.choose_spec.choose else g₀ z
  have hG1 : ∀ i ∈ E, ∀ p, G (e i p) = g i p := by
    intro i hi p
    have h : ∃ (j : Seqs X) (q : OnePoint ℕ × Y), j ∈ E ∧ e j q = e i p := ⟨i, p, hi, rfl⟩
    refine (dite_eq_left h).trans ?_
    have h1 : ∀ (j : Seqs X) (q : OnePoint ℕ × Y), e j q = e i p → g j q = g i p := by
      intro j q hq
      obtain rfl := block_index _ hq
      rw [block_injective _ _ hq]
    exact h1 _ _ h.choose_spec.choose_spec.2
  have hG2 : ∀ z ∈ A, G z = g₀ z := by
    intro z hz
    refine dite_eq_right ?_
    rintro ⟨i, p, hi, rfl⟩
    exact mem_iInter₂.1 hz i hi ⟨p, rfl⟩
  have hbA : ∀ x, b x ∈ A := fun x ↦ mem_iInter₂.2 fun i _ ⟨p, hp⟩ ↦
    block_ne_base (plankMap X Y) i p x hp
  have heA : ∀ i ∉ E, ∀ p, e i p ∈ A := fun i hi p ↦ mem_iInter₂.2 fun j hj ⟨q, hq⟩ ↦
    hi (block_index _ hq ▸ hj)
  have heA' : ∀ i ∈ E, ∀ p, e i p ∉ A := fun i hi p h ↦ mem_iInter₂.1 h i hi ⟨p, rfl⟩
  let U : Set (Plank X Y) := (A ∩ (proj _ ⁻¹' frontier W)ᶜ) ∪ ⋃ i ∈ E, e i '' V i
  have hU : IsOpen U := (hA.inter
    (isClosed_frontier.preimage (continuous_proj _)).isOpen_compl).union (isOpen_biUnion
      fun i _ ↦ isOpenMap_block i _ (hV i))
  have hUb : ∀ x, b x ∈ U ↔ x ∉ frontier W := fun x ↦ by
    refine ⟨fun h ↦ h.elim (fun h ↦ h.2) fun h ↦ ?_, fun h ↦ Or.inl ⟨hbA x, h⟩⟩
    obtain ⟨i, -, p, -, hp⟩ := mem_iUnion₂.1 h
    exact (block_ne_base (plankMap X Y) i p x hp).elim
  have hUe : ∀ i ∉ E, ∀ p, e i p ∈ U ↔ plankMap X Y i p ∉ frontier W := fun i hi p ↦ by
    refine ⟨fun h ↦ h.elim (fun h ↦ h.2) fun h ↦ ?_, fun h ↦ Or.inl ⟨heA i hi p, h⟩⟩
    obtain ⟨j, hj, q, -, hq⟩ := mem_iUnion₂.1 h
    exact (hi (block_index _ hq ▸ hj)).elim
  have hUE : ∀ i ∈ E, ∀ p, e i p ∈ U ↔ p ∈ V i := fun i hi p ↦ by
    refine ⟨fun h ↦ h.elim (fun h ↦ (heA' i hi p h.1).elim) fun h ↦ ?_,
      fun h ↦ Or.inr (mem_iUnion₂.2 ⟨i, hi, p, h, rfl⟩)⟩
    obtain ⟨j, hj, q, hq, hqp⟩ := mem_iUnion₂.1 h
    obtain rfl := block_index _ hqp
    rwa [← block_injective _ _ hqp]
  have hfar : ∀ z ∈ A, proj _ z ∈ W → z ∈ F → G z = f z := fun z hzA hzW hzF ↦ by
    rw [hG2 z hzA]
    refine (ite_eq_left hzW).trans ?_
    refine (dite_eq_left (hφO z (hW'O ⟨hzA, hzW⟩))).trans (Subtype.ext ?_)
    exact hφf ⟨z, Or.inl hzF⟩
  have hFproj : ∀ i ∉ E, ∀ p, e i p ∈ F → plankMap X Y i p ∈ W := fun i hi p h ↦ by
    by_contra h'
    exact hE₂ i (fun h ↦ hi (Finset.mem_union_right _ h)) p (hWO₂ h') h
  have hWf : ∀ x ∈ W, x ∉ frontier W := fun x hx h ↦ h.2 (by rwa [hW.interior_eq])
  refine ⟨U, G, hU, fun z hz ↦ ?_, fun z hz ↦ ContinuousAt.continuousWithinAt ?_, fun z hz ↦ ?_, ?_⟩
  · rcases cases _ z with ⟨x, rfl⟩ | ⟨i, p, rfl⟩
    · exact (hUb x).2 (hWf x (hFW x hz))
    · by_cases hi : i ∈ E
      · exact (hUE i hi p).2 (hFV i hz)
      · exact (hUe i hi p).2 (hWf _ (hFproj i hi p hz))
  · rcases hz with hz | hz
    · exact (hg₀ z hz.1 hz.2).congr (mem_of_superset (hA.mem_nhds hz.1) fun y hy ↦ (hG2 y hy).symm)
    · obtain ⟨i, hi, p, hp, rfl⟩ := mem_iUnion₂.1 hz
      refine (isOpenEmbedding_block hc i).continuousAt_iff.1 ?_
      have h1 : G ∘ block (plankMap X Y) i = g i := funext fun p ↦ hG1 i hi p
      rw [h1]
      exact (hg i).continuousAt ((hV i).mem_nhds hp)
  · rcases cases _ z with ⟨x, rfl⟩ | ⟨i, p, rfl⟩
    · exact hfar _ (hbA x) (hFW x hz) hz
    · by_cases hi : i ∈ E
      · exact (hG1 i hi p).trans (hgf i hz)
      · exact hfar _ (heA i hi p) (hFproj i hi p hz) hz
  · refine isAbsExtensor_plank_subset hK hU.isClosed_compl ?_ fun i ↦ ?_
    · have h1 : b ⁻¹' Uᶜ = frontier W := by
        ext x
        rw [mem_preimage, mem_compl_iff, hUb, not_not]
      exact h1 ▸ h₀
    · by_cases hi : i ∈ E
      · have h1 : e i ⁻¹' Uᶜ = (V i)ᶜ := by
          ext p
          rw [mem_preimage, mem_compl_iff, hUE i hi, mem_compl_iff]
        have h2 : IsAbsExtensor ↥(V i)ᶜ (GeomRealization K) := by
          have := (hV i).isClosed_compl.isClosedEmbedding_subtypeVal.normalSpace
          exact isAbsExtensor_of_joined hK (hKc.joined hK) (hVd i)
        exact h1 ▸ h2
      · have h1 : e i ⁻¹' Uᶜ = plankMap X Y i ⁻¹' frontier W := by
          ext p
          rw [mem_preimage, mem_compl_iff, hUe i hi, not_not, mem_preimage]
        exact h1 ▸ h i

/-- Extension to an open set for whose complement the polyhedron is an absolute extensor. -/
theorem exists_challenge_extension (hK : IsSimplicialComplex m K)
    (hKc : Cocycle.EdgeConnected K) (hX : SmallInductiveDimLe 2 X)
    (hY : SmallInductiveDimLe 2 Y)
    (hXY : IsAbsExtensor X (GeomRealization K) ∨ IsAbsExtensor Y (GeomRealization K))
    {F : Set (Plank X Y)} (hF : IsClosed F) {f : Plank X Y → GeomRealization K}
    (hf : ContinuousOn f F) :
    ∃ (U : Set (Plank X Y)) (g : Plank X Y → GeomRealization K), IsOpen U ∧ F ⊆ U ∧
      ContinuousOn g U ∧ EqOn g f F ∧ IsAbsExtensor ↥Uᶜ (GeomRealization K) := by
  classical
  let b := base (plankMap X Y)
  have hb : IsClosedEmbedding b := isClosedEmbedding_base
  have hfb : ContinuousOn (f ∘ b) (b ⁻¹' F) := hf.comp hb.continuous.continuousOn fun _ h ↦ h
  -- a map on the closure of an open subset of the base
  obtain ⟨W, g, hW, hFW, hg, hgf, h₀, h⟩ : ∃ (W : Set X) (g : X → GeomRealization K), IsOpen W ∧
      b ⁻¹' F ⊆ W ∧ ContinuousOn g (closure W) ∧ EqOn g (f ∘ b) (b ⁻¹' F) ∧
      IsAbsExtensor ↥(frontier W) (GeomRealization K) ∧
      ∀ i, IsAbsExtensor ↥(plankMap X Y i ⁻¹' frontier W) (GeomRealization K) := by
    rcases hXY with h | h
    · obtain ⟨g, hg, hgf⟩ := h _ (hF.preimage hb.continuous) _
        (continuousOn_iff_continuous_domRestrict.1 hfb)
      have hemp : ∀ {T : Type} [TopologicalSpace T] {S : Set T}, S = ∅ →
          IsAbsExtensor ↥S (GeomRealization K) := by
        rintro T _ _ rfl F _ f _
        exact ⟨fun x ↦ x.property.elim, continuous_of_const fun x ↦ x.property.elim,
          fun x ↦ x.val.property.elim⟩
      exact ⟨univ, g, isOpen_univ, subset_univ _, hg.continuousOn, fun x hx ↦ hgf ⟨x, hx⟩,
        hemp frontier_univ, fun i ↦ hemp (by rw [frontier_univ, preimage_empty])⟩
    · obtain ⟨W, g, hW, hFW, hg, hgf, hd⟩ := exists_map_frame hK hX
        (hF.preimage hb.continuous) hfb
      refine ⟨W, g, hW, hFW, hg, hgf, ?_, fun i ↦ ?_⟩
      · exact isAbsExtensor_of_joined hK (hKc.joined hK) hd
      · exact CircleExtensor.isAbsExtensor_of_isClosedEmbedding
          (isClosed_frontier.preimage (continuous_plankMap X Y i)).isClosedEmbedding_subtypeVal
          (isAbsExtensor_sequence_prod hK h)
  let f' : Plank X Y → GeomRealization K := fun z ↦ if z ∈ F then f z else g (proj _ z)
  have h1 : EqOn f' f F := fun z hz ↦ ite_eq_left hz
  have h2 : EqOn f' (g ∘ proj _) (b '' closure W) := by
    rintro _ ⟨x, hx, rfl⟩
    by_cases hxF : b x ∈ F
    · exact (ite_eq_left hxF).trans (hgf hxF).symm
    · exact ite_eq_right hxF
  have h3 : ContinuousOn (g ∘ proj (plankMap X Y)) (b '' closure W) :=
    hg.comp (continuous_proj _).continuousOn (by rintro _ ⟨x, hx, rfl⟩; exact hx)
  obtain ⟨U, G, hU, hFU, hG, hGf, hUA⟩ := exists_extension_of_base hK hKc hY hF hW
    (fun x hx ↦ hFW hx) ((hf.congr h1).union_of_isClosed (h3.congr h2) hF
      (hb.isClosedMap _ isClosed_closure)) h₀ h
  exact ⟨U, G, hU, hFU, hG, hGf.trans h1, hUA⟩

end TopologyByExample.OpenProblems.Resolved.Attach
