import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_6
open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.7.4. A perfect mapping `f` from a subspace `S` of a Hausdorff space `Z` cannot be
extended to a continuous map on `Z`, provided `S` is dense in `Z` and is a proper subset of `Z`. -/
theorem not_exists_continuous_extension_of_isPerfectMapping
    {Z : Type u} [TopologicalSpace Z] {Y : Type v} [TopologicalSpace Y]
    (S : Set Z) {f : S → Y} (hf : IsPerfectMapping f)
    (hZ : T2Space Z) (hdense : Dense S) (hproper : S ≠ univ) :
    ¬ ∃ F : Z → Y, Continuous F ∧ ∀ x : S, F x = f x := by
  rintro ⟨F, hFc, hF⟩
  -- Step 1: `S` is closed. It then equals its closure, which is the whole space.
  have hclosed : IsClosed S := by
    rw [← closure_subset_iff_isClosed]
    intro z hz
    by_contra hzS
    -- The fibre of `f` over `F z` is a compact subset of `S`, hence of `Z`, and misses `z`.
    have hKc : IsCompact (Subtype.val '' (f ⁻¹' {F z})) :=
      (hf.2.2 (F z)).image continuous_subtype_val
    have hzK : z ∉ Subtype.val '' (f ⁻¹' {F z}) := by
      rintro ⟨s, -, rfl⟩
      exact hzS s.2
    -- Separate the fibre from `z` by disjoint open sets `V ⊇ fibre` and `U ∋ z`.
    obtain ⟨V, U, hV, hU, hKV, hzU, hd⟩ := hKc.separation_of_notMem hzK
    -- The set of points of `S` outside `V`, viewed in `S`, is closed.
    have hCc : IsClosed (Subtype.val ⁻¹' Vᶜ : Set S) :=
      hV.isClosed_compl.preimage continuous_subtype_val
    -- Its image under `f` is closed in `Y`, since `f` is a closed mapping.
    have hGc : IsClosed (f '' (Subtype.val ⁻¹' Vᶜ : Set S)) := hf.2.1.2 _ hCc
    -- `F` pulls this closed set back to a closed subset of `Z`.
    have hpre : IsClosed (F ⁻¹' (f '' (Subtype.val ⁻¹' Vᶜ : Set S))) := hGc.preimage hFc
    -- `S ∩ Vᶜ` lies in that preimage.
    have hA : (Subtype.val '' (Subtype.val ⁻¹' Vᶜ : Set S)) ⊆
        F ⁻¹' (f '' (Subtype.val ⁻¹' Vᶜ : Set S)) := by
      rintro _ ⟨s, hs, rfl⟩
      exact ⟨s, hs, (hF s).symm⟩
    have hA' := closure_minimal hA hpre
    -- Since `z` is in the closure of `S` and `U` is a neighbourhood of `z` disjoint from `V`,
    -- `z` is in the closure of `S ∩ Vᶜ`.
    have hzA : z ∈ closure (Subtype.val '' (Subtype.val ⁻¹' Vᶜ : Set S)) := by
      rw [mem_closure_iff]
      intro W hW hzW
      obtain ⟨w, hwWU, hwS⟩ := mem_closure_iff.1 hz (W ∩ U) (hW.inter hU) ⟨hzW, hzU⟩
      refine ⟨w, hwWU.1, ⟨⟨w, hwS⟩, ?_, rfl⟩⟩
      exact fun hwV => Set.disjoint_left.1 hd hwV hwWU.2
    -- So `F z` lies in `f '' (S ∩ Vᶜ)`: `F z = f s` for some `s` outside `V`.
    obtain ⟨s, hs, hsF⟩ := hA' hzA
    -- But then `s` lies in the fibre of `F z`, which is inside `V`. Contradiction.
    exact hs (hKV ⟨s, hsF, rfl⟩)
  apply hproper
  rw [← hclosed.closure_eq]
  exact hdense.closure_eq

end Engelking
