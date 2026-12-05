import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

/-- A basic open set of the cube is determined by finitely many coordinates, so a nonempty open set contains a
point whose support is finite: take the given point on those coordinates and zero elsewhere. -/
private theorem example31017Space_dense_aux :
    Dense (Set.range (Subtype.val : Example31017Space → (ℝ → unitInterval))) := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨z, hz⟩
  obtain ⟨I, u, hu, hsub⟩ := (isOpen_pi_iff.1 hU) z hz
  have hfin : (↑I : Set ℝ).Finite := I.finite_toSet
  refine ⟨Set.indicator (↑I : Set ℝ) z, ?_, ?_⟩
  · apply hsub
    intro t ht
    rw [Set.indicator_of_mem ht]
    exact (hu t ht).2
  · refine ⟨⟨Set.indicator (↑I : Set ℝ) z, ?_⟩, rfl⟩
    refine ((hfin.subset ?_)).countable
    intro t ht
    by_contra h
    exact ht (Set.indicator_of_notMem h _)

/-- Engelking 3.10.17. The subspace of the cube `ℝ → [0,1]` (with the product topology) consisting of the
points with countably many nonzero coordinates is dense in the cube. -/
theorem example31017Space_dense :
    Dense (Set.range (Subtype.val : Example31017Space → (ℝ → unitInterval))) :=
  example31017Space_dense_aux

/-- Engelking 3.10.17. The subspace of points with countably many nonzero coordinates is a proper subset of the
cube `ℝ → [0,1]`. -/
theorem example31017Space_range_ne_univ :
    Set.range (Subtype.val : Example31017Space → (ℝ → unitInterval)) ≠ univ := by
  intro h
  have hmem : (fun _ : ℝ => (1 : unitInterval)) ∈
      Set.range (Subtype.val : Example31017Space → (ℝ → unitInterval)) := by
    rw [h]
    trivial
  obtain ⟨⟨f, hf⟩, hfe⟩ := hmem
  have hf1 : f = fun _ => (1 : unitInterval) := hfe
  apply Cardinal.not_countable_real
  refine hf.mono ?_
  intro t _
  show f t ≠ 0
  rw [hf1]
  exact one_ne_zero

/-- Engelking 3.10.17. The subspace of points with countably many nonzero coordinates is not compact. -/
theorem example31017Space_not_isCompactSpace :
    ¬ IsCompactSpace Example31017Space := by
  rintro ⟨_, hcpt⟩
  have hK : IsCompact (Set.range (Subtype.val : Example31017Space → (ℝ → unitInterval))) :=
    isCompact_range continuous_subtype_val
  have hcl := hK.isClosed
  have hcl' := example31017Space_dense.closure_eq
  rw [hcl.closure_eq] at hcl'
  exact example31017Space_range_ne_univ hcl'

/-- Auxiliary step of the countable compactness argument: a countably infinite subset `B` of the space lies in a
compact subset `K` of the space. The set `K` is the product of the coordinate sets `I` (for `t` in the countable
set `R0` containing all supports of points of `B`) and `{0}` (otherwise). It is compact in the cube and contained
in the space, so `B` has an accumulation point in `K`. -/
private theorem example31017Space_accPt_of_countable {B : Set Example31017Space} (hB : B.Countable)
    (hBi : B.Infinite) :
    ∃ a : Example31017Space, AccPt a (Filter.principal B) := by
  set R0 : Set ℝ := ⋃ x ∈ B, {t : ℝ | x.1 t ≠ 0} with hR0def
  have hR0 : R0.Countable := hB.biUnion fun x _ => x.2
  set K : Set (ℝ → unitInterval) :=
    ⋂ t ∈ R0ᶜ, (fun f : ℝ → unitInterval => f t) ⁻¹' {0} with hKdef
  have hKc : IsClosed K :=
    isClosed_biInter fun t _ => (isClosed_singleton).preimage (continuous_apply t)
  have hKcpt : IsCompact K := hKc.isCompact
  have hKmem : ∀ f ∈ K, ∀ t, t ∉ R0 → f t = 0 := by
    intro f hf t ht
    have := mem_iInter₂.1 hf t ht
    simpa using this
  have hKsupp : ∀ f ∈ K, {t : ℝ | f t ≠ 0}.Countable := by
    intro f hf
    refine hR0.mono ?_
    intro t ht
    by_contra h
    exact ht (hKmem f hf t h)
  have hKrange : K ⊆ Set.range (Subtype.val : Example31017Space → (ℝ → unitInterval)) :=
    fun f hf => ⟨⟨f, hKsupp f hf⟩, rfl⟩
  set KX : Set Example31017Space := Subtype.val ⁻¹' K with hKX
  have hKXc : IsCompact KX := by
    rw [Topology.IsEmbedding.isCompact_iff Topology.IsEmbedding.subtypeVal, hKX,
      Set.image_preimage_eq_inter_range, Set.inter_eq_left.2 hKrange]
    exact hKcpt
  have hBK : B ⊆ KX := by
    intro x hx
    have hx1 : x.1 ∈ K := by
      rw [hKdef, mem_iInter₂]
      intro t ht
      show x.1 t = 0
      by_contra h
      exact ht (mem_biUnion hx h)
    exact hx1
  obtain ⟨a, _, ha⟩ := hBi.exists_accPt_of_subset_isCompact hKXc hBK
  exact ⟨a, ha⟩

/-- Engelking 3.10.17. The subspace of points with countably many nonzero coordinates is countably compact. -/
theorem example31017Space_isCountablyCompactSpace :
    IsCountablyCompactSpace Example31017Space := by
  refine isCountablyCompactSpace_iff.2 ⟨inferInstance, ?_⟩
  rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff_infinite_subset_has_accPt]
  intro B _ hBi
  obtain ⟨B', hB'B, hB'c, hB'i⟩ := Set.Infinite.exists_subset_countable_infinite hBi
  obtain ⟨a, ha⟩ := example31017Space_accPt_of_countable hB'c hB'i
  exact ⟨a, trivial, ha.mono (Filter.principal_mono.2 hB'B)⟩

end Engelking
