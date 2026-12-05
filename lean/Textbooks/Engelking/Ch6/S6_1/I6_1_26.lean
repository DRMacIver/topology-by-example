import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_1.I6_1_25
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.26. Let `Z` be a continuum covered by a sequence `X 0, X 1, …` of pairwise disjoint closed
sets, at least two of which are non-empty. Then for every index `i` there is a continuum `C ⊆ Z` with
`C ∩ X i = ∅` such that at least two of the sets `C ∩ X j` are non-empty. -/
theorem exists_continuum_avoiding_piece_meeting_two_pieces {Z : Type u} [TopologicalSpace Z]
    (hZ : IsContinuum Z) (X : ℕ → Set Z) (hclosed : ∀ n, IsClosed (X n))
    (hdisj : Pairwise fun m n => Disjoint (X m) (X n))
    (hcover : ⋃ n, X n = univ)
    (hnonempty : ∃ m n, m ≠ n ∧ (X m).Nonempty ∧ (X n).Nonempty) :
    ∀ i : ℕ, ∃ C : Set Z, IsContinuum ↥C ∧ C ∩ X i = ∅ ∧
      ∃ j k, j ≠ k ∧ (C ∩ X j).Nonempty ∧ (C ∩ X k).Nonempty := by
  -- Pass to Mathlib's classes: Z is Hausdorff, compact and connected.
  obtain ⟨hT2, hCS, hPC⟩ := isContinuum_iff.1 hZ
  intro i
  by_cases hXi : (X i).Nonempty
  · -- Pick `j ≠ i` with `X j` non-empty; it exists since two pieces are non-empty.
    obtain ⟨j, hji, hXj⟩ : ∃ j, j ≠ i ∧ (X j).Nonempty := by
      obtain ⟨m, n, hmn, hm, hn⟩ := hnonempty
      by_cases h : m = i
      · exact ⟨n, fun e => hmn (h.trans e.symm), hn⟩
      · exact ⟨m, h, hm⟩
    -- `X i` and `X j` are disjoint closed sets in the compact Hausdorff (hence normal) space `Z`.
    have hdij : Disjoint (X i) (X j) := hdisj (Ne.symm hji)
    obtain ⟨U, V, hUo, hVo, hUi, hVj, hUV⟩ := normal_separation (hclosed i) (hclosed j) hdij
    -- The closure of `V` misses `U`, since `U` is open and disjoint from `V`.
    have hdisjUA : Disjoint U (closure V) := hUV.closure_right hUo
    obtain ⟨a, ha⟩ := hXi
    obtain ⟨x, hx⟩ := hXj
    -- `A = cl V` is closed, non-empty and proper (it misses the point `a` of `X i`).
    have hA : IsClosed (closure V) := isClosed_closure
    have hne : (closure V).Nonempty := ⟨x, subset_closure (hVj hx)⟩
    have hproper : closure V ≠ univ := by
      intro h
      have haA : a ∈ closure V := by
        rw [h]
        exact mem_univ a
      exact Set.disjoint_left.1 hdisjUA (hUi ha) haA
    -- The component of `x` in the subspace `cl V`, viewed inside `Z`.
    have hAc : IsCompact (closure V) := hA.isCompact
    have : CompactSpace ↥(closure V) := isCompact_iff_compactSpace.1 hAc
    let xA : ↥(closure V) := ⟨x, subset_closure (hVj hx)⟩
    let C : Set Z := Subtype.val '' connectedComponent xA
    -- `C` is a continuum: the component is closed in the compact space `cl V`, and its image is
    -- compact and connected.
    have hCcomp : IsCompact C := (isClosed_connectedComponent (x := xA)).isCompact.image
      continuous_subtype_val
    have hCconn : IsPreconnected C := isPreconnected_connectedComponent.image _
      continuous_subtype_val.continuousOn
    have hCcont : IsContinuum ↥C := by
      refine isContinuum_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hCcomp,
        isPreconnected_iff_preconnectedSpace.1 hCconn⟩
    -- `C` misses `X i`, because `C ⊆ cl V` and `cl V` misses `U ⊇ X i`.
    have hCXi : C ∩ X i = ∅ := by
      rw [Set.eq_empty_iff_forall_notMem]
      rintro y ⟨⟨p, _, rfl⟩, hyi⟩
      exact Set.disjoint_left.1 hdisjUA (hUi hyi) p.2
    -- `C` meets `X j`, at the point `x`.
    have hxC : x ∈ C := ⟨xA, mem_connectedComponent, rfl⟩
    -- By 6.1.25 the component `C` meets the frontier of `cl V` in `Z`.
    have hfr : ((Subtype.val '' connectedComponent xA) ∩ frontier (closure V)).Nonempty :=
      component_inter_frontier_nonempty hZ hA hne hproper (connectedComponent xA) ⟨xA, rfl⟩
    obtain ⟨p, hpC, hpFr⟩ := hfr
    -- The frontier point `p` lies in some piece `X k`.
    have hpU : p ∈ ⋃ n, X n := by
      rw [hcover]
      exact mem_univ p
    obtain ⟨k, hk⟩ := Set.mem_iUnion.1 hpU
    -- Such a `k` differs from `j`: `X j ⊆ V` lies in the interior of `cl V`, which misses the frontier.
    have hkj : k ≠ j := by
      intro e
      rw [e] at hk
      exact hpFr.2 (interior_maximal subset_closure hVo (hVj hk))
    refine ⟨C, hCcont, hCXi, j, k, Ne.symm hkj, ⟨x, hxC, hx⟩, ⟨p, hpC, hk⟩⟩
  · -- If `X i` is empty, take `C = Z`.
    have hXe : X i = ∅ := Set.not_nonempty_iff_eq_empty.1 hXi
    refine ⟨univ, ?_, ?_, ?_⟩
    · exact isContinuum_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_univ,
        isPreconnected_iff_preconnectedSpace.1 isPreconnected_univ⟩
    · rw [hXe, Set.inter_empty]
    · obtain ⟨m, n, hmn, hm, hn⟩ := hnonempty
      exact ⟨m, n, hmn, by rw [univ_inter]; exact hm, by rw [univ_inter]; exact hn⟩

end Engelking
