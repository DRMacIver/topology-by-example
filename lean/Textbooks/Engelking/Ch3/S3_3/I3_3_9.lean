import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_3.I1_3_6
open Set Topology
namespace Engelking

universe u

/-- Key step: a set `M` that is locally compact in the subspace topology is locally closed in a
Hausdorff space. Near each point `x ∈ M`, a compact neighbourhood `K` of `x` in `M` gives a compact,
hence closed, set `C ⊆ M` in `X`. Shrinking to an open `O ∋ x` with `O ∩ M ⊆ C`, any point of
`O ∩ M̄` lies in the closure of `O ∩ M`, hence in `C ⊆ M`. -/
private theorem isLocallyClosed_of_locallyCompactSpace_subtype {X : Type u} [TopologicalSpace X]
    [T2Space X] (M : Set X) (hM : LocallyCompactSpace ↥M) : IsLocallyClosed M := by
  rw [isLocallyClosed_iff_isLocallyClosedAt]
  intro x hx
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds (⟨x, hx⟩ : ↥M)
  have hCc : IsCompact (Subtype.val '' K : Set X) := hK.image continuous_subtype_val
  have hCcl : IsClosed (Subtype.val '' K : Set X) := hCc.isClosed
  have hCM : (Subtype.val '' K : Set X) ⊆ M := by
    rintro _ ⟨y, _, rfl⟩
    exact y.2
  obtain ⟨U, hUn, hUK⟩ := (mem_nhds_subtype M ⟨x, hx⟩ K).1 hKn
  have hUC : ∀ z ∈ M, z ∈ U → z ∈ (Subtype.val '' K : Set X) := by
    intro z hzM hzU
    exact ⟨⟨z, hzM⟩, hUK hzU, rfl⟩
  rw [isLocallyClosedAt_iff_exists_inter_closure_subset]
  refine ⟨interior U, interior_mem_nhds.2 hUn, ?_⟩
  rintro y ⟨hyO, hyc⟩
  have h1 : y ∈ closure (interior U ∩ M) := isOpen_interior.inter_closure ⟨hyO, hyc⟩
  have h2 : closure (interior U ∩ M) ⊆ (Subtype.val '' K : Set X) :=
    closure_minimal (fun z hz => hUC z hz.2 (interior_subset hz.1)) hCcl
  exact hCM (h2 h1)

/-- Engelking 3.3.9. A locally compact subspace `M` of a Hausdorff space `X` is open in the closure
`M̄` of `M` in `X`, regarded as a subspace of `M̄`. -/
theorem isOpen_preimage_val_closure_of_isLocallyCompactSpace {X : Type u} [TopologicalSpace X]
    [T2Space X] (M : Set X) (hM : IsLocallyCompactSpace ↥M) :
    IsOpen (Subtype.val ⁻¹' M : Set ↥(closure M)) := by
  have hLC : LocallyCompactSpace ↥M :=
    (isLocallyCompactSpace_iff_locallyCompactSpace).1 hM
  exact isLocallyClosed_iff_isOpen_preimage_val_closure.1
    (isLocallyClosed_of_locallyCompactSpace_subtype M hLC)

/-- Engelking 3.3.9. Equivalently, a locally compact subspace `M` of a Hausdorff space `X` has the
form `F ∩ V` for some closed set `F` and open set `V` of `X`. -/
theorem exists_isClosed_isOpen_eq_inter_of_isLocallyCompactSpace {X : Type u} [TopologicalSpace X]
    [T2Space X] (M : Set X) (hM : IsLocallyCompactSpace ↥M) :
    ∃ F V : Set X, IsClosed F ∧ IsOpen V ∧ M = F ∩ V := by
  have hLC : LocallyCompactSpace ↥M :=
    (isLocallyCompactSpace_iff_locallyCompactSpace).1 hM
  obtain ⟨U, Z, hU, hZ, h⟩ := isLocallyClosed_of_locallyCompactSpace_subtype M hLC
  exact ⟨Z, U, hZ, hU, by rw [h, inter_comm]⟩

end Engelking
