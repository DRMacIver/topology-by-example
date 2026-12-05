import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_3.I3_3_8
import Engelking.Ch3.S3_3.I3_3_9
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.3.10 (if direction). A subspace `M` of a locally compact space `X` that can be
written as `F ∩ V`, with `F` closed and `V` open in `X`, is locally compact. -/
theorem isLocallyCompactSpace_subtype_of_exists_isClosed_isOpen_eq_inter
    {X : Type u} [TopologicalSpace X] (hX : IsLocallyCompactSpace X) (M : Set X)
    (hM : ∃ F V : Set X, IsClosed F ∧ IsOpen V ∧ M = F ∩ V) :
    IsLocallyCompactSpace ↥M :=
  isLocallyCompactSpace_subspace_of_closed_inter_open hX M hM

/-- Private helper: if `M` is locally compact in the subspace topology and `x ∈ M`, then there is
an open `V ∋ x` of `X` with `V ∩ M̄ ⊆ M`. Take an open `U ∋ x` with Hausdorff compact closure, and
a compact `K ⊆ M` that is a neighbourhood of `x` in `M`. The set `C = K ∩ Ū` is compact and
Hausdorff-closed in `Ū`, hence closed in `X`, and it contains `M ∩ V` for `V = O ∩ U`. -/
private theorem exists_isOpen_mem_forall_closure_mem {X : Type u} [TopologicalSpace X]
    (hX : IsLocallyCompactSpace X) (M : Set X) (hM : IsLocallyCompactSpace ↥M) {x : X}
    (hx : x ∈ M) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, y ∈ closure M → y ∈ M := by
  obtain ⟨U, ⟨hUo, hxU⟩, hUc⟩ := hX x
  obtain ⟨hT2, -⟩ := Engelking.isCompactSpace_iff.1 hUc
  have : T2Space ↥(closure U) := hT2
  obtain ⟨U', ⟨hU'o, hxU'⟩, hU'c⟩ := hM ⟨x, hx⟩
  obtain ⟨O, hO, hOU'⟩ := isOpen_induced_iff.1 hU'o
  have hxO : x ∈ O := by
    rw [← hOU'] at hxU'
    exact hxU'
  have hcpt' : IsCompact (closure U') :=
    isCompact_iff_compactSpace.2 (Engelking.isCompactSpace_iff.1 hU'c).2
  set K : Set X := Subtype.val '' closure U' with hKdef
  have hKc : IsCompact K := hcpt'.image continuous_subtype_val
  have hKM : K ⊆ M := by
    rintro _ ⟨c, -, rfl⟩
    exact c.2
  have hKO : ∀ z ∈ M, z ∈ O → z ∈ K := by
    intro z hzM hzO
    refine ⟨⟨z, hzM⟩, subset_closure ?_, rfl⟩
    rw [← hOU']
    exact hzO
  have hCy : IsCompact (Subtype.val ⁻¹' K : Set ↥(closure U)) :=
    (IsClosed.isClosedEmbedding_subtypeVal isClosed_closure).isCompact_preimage hKc
  have hCyc : IsClosed (Subtype.val ⁻¹' K : Set ↥(closure U)) := hCy.isClosed
  set C : Set X := Subtype.val '' (Subtype.val ⁻¹' K : Set ↥(closure U)) with hCdef
  have hCcl : IsClosed C :=
    (IsClosed.isClosedEmbedding_subtypeVal isClosed_closure).isClosedMap _ hCyc
  have hCM : C ⊆ M := by
    rintro _ ⟨c, hc, rfl⟩
    exact hKM hc
  refine ⟨O ∩ U, hO.inter hUo, ⟨hxO, hxU⟩, ?_⟩
  intro y hyV hyc
  have hS : y ∈ closure ((O ∩ U) ∩ M) := (hO.inter hUo).inter_closure ⟨hyV, hyc⟩
  have hSC : (O ∩ U) ∩ M ⊆ C := by
    rintro z ⟨⟨hzO, hzU⟩, hzM⟩
    exact ⟨⟨z, subset_closure hzU⟩, hKO z hzM hzO, rfl⟩
  exact hCM (closure_minimal hSC hCcl hS)

/-- Engelking 3.3.10 (only if direction). A locally compact subspace `M` of a locally compact
(Hausdorff) space `X` can be written as `F ∩ V`, with `F` closed and `V` open in `X`. The
Hausdorff clause is the hypothesis of the book's Proposition 3.3.9, which this corollary uses. -/
theorem exists_isClosed_isOpen_eq_inter_of_isLocallyCompactSpace_subtype
    {X : Type u} [TopologicalSpace X] (hX : IsLocallyCompactSpace X) (M : Set X)
    (hM : IsLocallyCompactSpace ↥M) :
    ∃ F V : Set X, IsClosed F ∧ IsOpen V ∧ M = F ∩ V := by
  have hloc : ∀ x ∈ M, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, y ∈ closure M → y ∈ M :=
    fun x hx => exists_isOpen_mem_forall_closure_mem hX M hM hx
  choose! V hVo hxV hVM using hloc
  refine ⟨closure M, ⋃ x ∈ M, V x, isClosed_closure, isOpen_biUnion fun x hx => hVo x hx, ?_⟩
  ext y
  constructor
  · intro hy
    exact ⟨subset_closure hy, mem_iUnion₂.2 ⟨y, hy, hxV y hy⟩⟩
  · rintro ⟨hyc, hyW⟩
    obtain ⟨x, hx, hyV⟩ := mem_iUnion₂.1 hyW
    exact hVM x hx y hyV hyc

end Engelking
