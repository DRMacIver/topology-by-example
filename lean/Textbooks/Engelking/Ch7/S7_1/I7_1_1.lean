import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

universe u

/-- A lower bound `ind X ≥ -1` holds for every space (the values of `levelValue` are at least `-1`). -/
private theorem ind_ge_neg_one_aux (X : Type u) [TopologicalSpace X] : ((-1 : ℤ) : WithTop ℤ) ≤ ind X := by
  classical
  unfold ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- The levels `IndLEShift k` pass to every space that embeds in a space of that level. Each step
uses the same argument as the book: an open `U1` with small frontier in the big space pulls back to
an open set whose frontier embeds into the frontier of `U1`. -/
private theorem indLEShift_of_isEmbedding (k : ℕ) :
    ∀ (X : Type u) [TopologicalSpace X] (Y : Type u) [TopologicalSpace Y] (f : Y → X),
      IsEmbedding f → IndLEShift k X → IndLEShift k Y := by
  induction k with
  | zero =>
    intro X _ Y _ f hf h
    have hE : IsEmpty X := h
    show IsEmpty Y
    exact ⟨fun y => isEmptyElim (f y)⟩
  | succ k ih =>
    intro X _ Y _ f hf h y V hV
    obtain ⟨hVo, hyV⟩ := hV
    obtain ⟨V1, hV1o, hV1⟩ := hf.isInducing.isOpen_iff.1 hVo
    have hfy : f y ∈ V1 := by
      rw [← hV1] at hyV
      exact hyV
    obtain ⟨U1, hU1, hU1V1, hk⟩ := h (f y) V1 ⟨hV1o, hfy⟩
    obtain ⟨hU1o, hfyU1⟩ := hU1
    have hUo : IsOpen (f ⁻¹' U1) := hU1o.preimage hf.continuous
    have hmap : ∀ p ∈ frontier (f ⁻¹' U1), f p ∈ frontier U1 := by
      intro p hp
      rw [frontier, hUo.interior_eq] at hp
      rw [frontier, hU1o.interior_eq]
      exact ⟨closure_minimal (Set.preimage_mono subset_closure)
        (isClosed_closure.preimage hf.continuous) hp.1, hp.2⟩
    have hg : IsEmbedding (Set.codRestrict (f ∘ Subtype.val) (frontier U1)
        (fun p => hmap p.1 p.2)) :=
      (hf.comp IsEmbedding.subtypeVal).codRestrict (frontier U1) (fun p => hmap p.1 p.2)
    refine ⟨f ⁻¹' U1, ⟨hUo, hfyU1⟩, ?_, ih ↥(frontier U1) ↥(frontier (f ⁻¹' U1)) _ hg hk⟩
    intro z hz
    rw [← hV1]
    exact hU1V1 hz

/-- Engelking 7.1.1: for a subspace `M` of a regular space `X`, the small inductive dimension of `M`
is at most that of `X`. -/
theorem ind_subspace_le_ind {X : Type u} [TopologicalSpace X] (hX : IsRegularSpace X) (M : Set X) :
    ind ↥M ≤ ind X := by
  -- The argument below does not use regularity; `ind` is only defined for regular spaces in the book.
  have _hreg : IsRegularSpace X := hX
  rcases eq_or_ne (ind X) ⊤ with htop | hne
  · rw [htop]
    exact le_top
  obtain ⟨m, hm⟩ := WithTop.ne_top_iff_exists.1 hne
  have hm1 : -1 ≤ m := WithTop.coe_le_coe.1 (hm ▸ ind_ge_neg_one_aux X)
  rcases eq_or_lt_of_le hm1 with hm' | hm'
  · subst hm'
    have hE : IsEmpty X := (ind_eq_neg_one_iff X).1 hm.symm
    have hEM : IsEmpty ↥M := ⟨fun x => isEmptyElim x.1⟩
    exact le_of_eq (((ind_eq_neg_one_iff ↥M).2 hEM).trans hm)
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le (by omega : 0 ≤ m)
    have hle : ind X ≤ ((n : ℤ) : WithTop ℤ) := hm.symm.le
    have h2 : IndLEShift (n + 1) X := (ind_le_iff X n).1 hle
    have h3 : IndLEShift (n + 1) ↥M :=
      indLEShift_of_isEmbedding (n + 1) X ↥M Subtype.val IsEmbedding.subtypeVal h2
    exact ((ind_le_iff ↥M n).2 h3).trans hm.le

end Engelking
