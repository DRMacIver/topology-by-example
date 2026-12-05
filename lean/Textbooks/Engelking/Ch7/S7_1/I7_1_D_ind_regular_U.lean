import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

universe u

/-! ### Helper lemmas (private) -/

/-- `ind` is never below `-1`. -/
private theorem neg_one_le_ind_aux (Y : Type u) [TopologicalSpace Y] :
    ((-1 : ℤ) : WithTop ℤ) ≤ ind Y := by
  unfold ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- The bound `ind Y ≤ k - 1` for a natural number `k` is the level condition `IndLEShift k`. -/
private theorem ind_le_pred_iff_aux (Y : Type u) [TopologicalSpace Y] (k : ℕ) :
    ind Y ≤ (((k : ℤ) - 1 : ℤ) : WithTop ℤ) ↔ IndLEShift k Y := by
  cases k with
  | zero =>
    rw [show (((0 : ℕ) : ℤ) - 1 : ℤ) = -1 by norm_num]
    constructor
    · intro h
      exact (ind_eq_neg_one_iff Y).1 (le_antisymm h (neg_one_le_ind_aux Y))
    · intro h
      exact ((ind_eq_neg_one_iff Y).2 h).le
  | succ k =>
    rw [show (((k + 1 : ℕ) : ℤ) - 1 : ℤ) = (k : ℤ) by push_cast; ring]
    exact ind_le_iff Y k

/-- Passing the level condition `IndLEShift` to a closed subspace (given by a closed embedding) keeps
it. The induction is over all spaces, so the closed embedding of the frontier is handled uniformly. -/
private theorem indLEShift_of_isClosedEmbedding (k : ℕ) :
    ∀ {Z : Type u} [TopologicalSpace Z], IndLEShift k Z →
      ∀ {Y : Type u} [TopologicalSpace Y] (f : Y → Z), IsClosedEmbedding f → IndLEShift k Y := by
  induction k with
  | zero =>
    intro Z _ hZ Y _ f _
    have : IsEmpty Z := hZ
    exact ⟨fun y => isEmptyElim (f y)⟩
  | succ k ih =>
    intro Z _ hZ Y _ f hf y V hV
    obtain ⟨hVo, hyV⟩ := hV
    obtain ⟨W, hWo, hWV⟩ := hf.isInducing.isOpen_iff.1 hVo
    have hfyW : f y ∈ W := by
      rw [← hWV] at hyV
      exact hyV
    obtain ⟨U, ⟨hUo, hfyU⟩, hUW, hfr⟩ := hZ (f y) W ⟨hWo, hfyW⟩
    have hopen : IsOpen (f ⁻¹' U) := hUo.preimage hf.continuous
    have hsub : ∀ p ∈ frontier (f ⁻¹' U), f p ∈ frontier U := by
      intro p hp
      rw [frontier, hopen.interior_eq] at hp
      rw [frontier, hUo.interior_eq]
      exact ⟨map_mem_closure hf.continuous hp.1 (mapsTo_preimage f U), hp.2⟩
    have hg : IsClosedEmbedding
        (fun p : ↥(frontier (f ⁻¹' U)) => (⟨f p.1, hsub p.1 p.2⟩ : ↥(frontier U))) := by
      apply (IsClosedEmbedding.of_comp_iff isClosed_frontier.isClosedEmbedding_subtypeVal).1
      exact hf.comp isClosed_frontier.isClosedEmbedding_subtypeVal
    refine ⟨f ⁻¹' U, ⟨hopen, hfyU⟩, ?_, ?_⟩
    · rw [← hWV]
      exact Set.preimage_mono hUW
    · exact ih hfr _ hg

/-! ### The theorems of 7.1.D.ind-regular-U -/

/-- Engelking 7.1.D.ind-regular-U. In a regular space with `ind X ≤ n`, the open set `U` from the
definition of `ind` (MU2) can be chosen with closure contained in any prescribed neighbourhood `V`
of the point. -/
theorem regular_exists_nbhd_closure_subset_of_ind_le {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X) (n : ℕ) (hind : ind X ≤ ((n : ℤ) : WithTop ℤ))
    (x : X) (V : Set X) (hV : IsNbhd x V) :
    ∃ U : Set X, IsNbhd x U ∧ closure U ⊆ V ∧
      ind ↥(frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) := by
  have hreg : RegularSpace X := (isRegularSpace_iff.1 hX).2
  obtain ⟨hVo, hxV⟩ := hV
  obtain ⟨t, ht, htc, htV⟩ := exists_mem_nhds_isClosed_subset (hVo.mem_nhds hxV)
  have hW : IsNbhd x (interior t) := ⟨isOpen_interior, mem_interior_iff_mem_nhds.2 ht⟩
  obtain ⟨U, hU, hUW, hfr⟩ := (ind_le_iff X n).1 hind x (interior t) hW
  refine ⟨U, hU, ?_, (ind_le_pred_iff_aux _ n).2 hfr⟩
  exact (closure_mono hUW).trans ((closure_minimal interior_subset htc).trans htV)

/-- Engelking 7.1.D.ind-regular-U. For a regular space and an integer `n ≥ 0`, the inequality
`ind X ≤ n` holds exactly when every point can be separated from each closed set not containing it
by a partition whose subspace has `ind ≤ n - 1`. -/
theorem regular_ind_le_iff_exists_partition_ind_le {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X) (n : ℕ) :
    ind X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ (x : X) (F : Set X), IsClosed F → x ∉ F →
        ∃ L : Set X, IsPartition L {x} F ∧
          ind ↥L ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) := by
  constructor
  · intro hind x F hF hxF
    obtain ⟨U, hU, hUcl, hfr⟩ :=
      regular_exists_nbhd_closure_subset_of_ind_le hX n hind x Fᶜ ⟨hF.isOpen_compl, hxF⟩
    have hFsub : F ⊆ (closure U)ᶜ := fun y hy hcl => hUcl hcl hy
    have hdisj : U ∩ (closure U)ᶜ = ∅ := by
      ext y
      constructor
      · intro h
        exact (h.2 (subset_closure h.1)).elim
      · intro h
        exact False.elim h
    have hcompl : (frontier U)ᶜ = U ∪ (closure U)ᶜ := by
      ext y
      simp only [frontier, hU.1.interior_eq, mem_compl_iff, mem_union, mem_sdiff]
      tauto
    exact ⟨frontier U,
      ⟨isClosed_frontier, U, (closure U)ᶜ, hU.1, isClosed_closure.isOpen_compl,
        Set.singleton_subset_iff.2 hU.2, hFsub, hdisj, hcompl⟩, hfr⟩
  · intro H
    rw [ind_le_iff X n]
    intro x V hV
    obtain ⟨hVo, hxV⟩ := hV
    have hxint : x ∈ interior V := by
      rw [hVo.interior_eq]
      exact hxV
    obtain ⟨L, ⟨hLcl, A, B, hA, hB, hxA, hFB, hAB, hcompl⟩, hLind⟩ :=
      H x (interior V)ᶜ isOpen_interior.isClosed_compl (fun h => h hxint)
    have hdisjAB : Disjoint A B := Set.disjoint_iff_inter_eq_empty.2 hAB
    have hAB' : A ⊆ Bᶜ := fun a ha hb => Set.disjoint_left.1 hdisjAB ha hb
    have hclA : closure A ⊆ Bᶜ := closure_minimal hAB' hB.isClosed_compl
    have hAint : A ⊆ interior V := by
      intro a ha
      by_contra hc
      exact Set.disjoint_left.1 hdisjAB ha (hFB hc)
    have hsubL : frontier A ⊆ L := by
      intro p hp
      rw [frontier, hA.interior_eq] at hp
      by_contra hpL
      have hpc : p ∈ Lᶜ := hpL
      rw [hcompl] at hpc
      rcases hpc with h | h
      · exact hp.2 h
      · exact hclA hp.1 h
    have hf : IsClosedEmbedding (fun p : ↥(frontier A) => (⟨p.1, hsubL p.2⟩ : ↥L)) := by
      apply (IsClosedEmbedding.of_comp_iff hLcl.isClosedEmbedding_subtypeVal).1
      exact isClosed_frontier.isClosedEmbedding_subtypeVal
    have hLI : IndLEShift n ↥L := (ind_le_pred_iff_aux ↥L n).1 hLind
    exact ⟨A, ⟨hA, hxA (Set.mem_singleton x)⟩, hAint.trans interior_subset,
      indLEShift_of_isClosedEmbedding n hLI _ hf⟩

end Engelking
