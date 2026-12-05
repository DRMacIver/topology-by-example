import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u v w

/-- Step of the book's proof (the content of Engelking 3.3.2, proved here directly): in a locally
compact space `Y`, every point `x` of an open set `V` has an open neighbourhood `W` whose closure
lies in `V` and is compact. The closure of a neighbourhood `U` from the definition is compact and
Hausdorff; inside that compact Hausdorff subspace we separate `x` from the complement of `V`. -/
private theorem exists_isOpen_closure_subset_compact {Y : Type u} [TopologicalSpace Y]
    (hY : IsLocallyCompactSpace Y) {x : Y} {V : Set Y} (hV : IsOpen V) (hxV : x ∈ V) :
    ∃ W : Set Y, IsOpen W ∧ x ∈ W ∧ closure W ⊆ V ∧ IsCompact (closure W) := by
  obtain ⟨U, ⟨hUo, hxU⟩, hc⟩ := hY x
  obtain ⟨hT2, hCS⟩ := hc
  have := hT2
  have := hCS
  have hKcomp : IsCompact (closure U) := isCompact_iff_compactSpace.2 hCS
  have hxK : x ∈ closure U := subset_closure hxU
  have hV' : IsOpen (Subtype.val ⁻¹' V : Set (closure U)) := hV.preimage continuous_subtype_val
  obtain ⟨t, ht, htc, htV⟩ :=
    exists_mem_nhds_isClosed_subset (hV'.mem_nhds (show (⟨x, hxK⟩ : closure U) ∈ _ from hxV))
  obtain ⟨O, hOt, hOo, hxO⟩ := mem_nhds_iff.1 ht
  obtain ⟨W0, hW0, hO⟩ := isOpen_induced_iff.1 hOo
  refine ⟨W0 ∩ U, hW0.inter hUo, ?_, ?_, ?_⟩
  · have hx0 : (⟨x, hxK⟩ : closure U) ∈ O := hxO
    rw [← hO] at hx0
    exact ⟨hx0, hxU⟩
  · intro z hz
    have hzK : z ∈ closure U := closure_mono inter_subset_right hz
    have himg : Subtype.val '' O = closure U ∩ W0 := by
      rw [← hO, Subtype.image_preimage_coe]
    have hsub : W0 ∩ U ⊆ Subtype.val '' O := by
      rw [himg]
      exact fun y hy => ⟨subset_closure hy.2, hy.1⟩
    have hmemcl : (⟨z, hzK⟩ : closure U) ∈ closure O := by
      rw [closure_subtype]
      exact closure_mono hsub hz
    have hmemt : (⟨z, hzK⟩ : closure U) ∈ t := closure_minimal hOt htc hmemcl
    exact htV hmemt
  · exact hKcomp.of_isClosed_subset isClosed_closure
      (closure_mono inter_subset_right)

/-- Engelking 3.4.2. For a locally compact space `Y` and spaces `X` and `Z`, composition of
mappings is continuous from `Z^Y × Y^X` to `Z^X`, where all function spaces carry the
compact-open topology (the default topology on `C(·, ·)`). -/
theorem continuous_comp_compactOpen {X : Type v} [TopologicalSpace X]
    {Y : Type u} [TopologicalSpace Y] {Z : Type w} [TopologicalSpace Z]
    (hY : IsLocallyCompactSpace Y) :
    Continuous (fun p : C(Y, Z) × C(X, Y) => p.1.comp p.2) := by
  -- Every neighbourhood of a point contains a compact neighbourhood of it, so Mathlib's
  -- `LocallyCompactSpace Y` holds.
  have : _root_.LocallyCompactSpace Y := by
    refine ⟨fun x n hn => ?_⟩
    obtain ⟨V, hVn, hVo, hxV⟩ := mem_nhds_iff.1 hn
    obtain ⟨W, hWo, hxW, hWV, hWc⟩ := exists_isOpen_closure_subset_compact hY hVo hxV
    exact ⟨closure W, Filter.mem_of_superset (hWo.mem_nhds hxW) subset_closure,
      hWV.trans hVn, hWc⟩
  exact ContinuousMap.continuous_comp'.comp continuous_swap

end Engelking
