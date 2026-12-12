/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5BridgePresentation

/-!
# Pairs of words differing in at most one coordinate

Over each point of the carrier, consider the pairs of words that differ at
most at one coordinate. The relation is closed. Its first projection is open
because changing a specified coordinate is a continuous operation on a
pullback whose first projection is open.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Conj5Bridge

private theorem open_pullback_fst {A B C : Type} [TopologicalSpace A] [TopologicalSpace B]
    [TopologicalSpace C] {f : A → C} {g : B → C} (hf : Continuous f) (hg : IsOpenMap g) :
    IsOpenMap (fun x : {s : A × B // g s.2 = f s.1} ↦ x.val.1) := by
  intro O hO
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨z, hz, rfl⟩
  obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hO
  obtain ⟨U, W, hUo, hzU, hWo, hzW, hUW⟩ :=
    mem_nhds_prod_iff'.mp (hVo.mem_nhds hz)
  have hx : z.val.1 ∈ U ∩ f ⁻¹' (g '' W) := ⟨hzU, z.val.2, hzW, z.property⟩
  refine mem_of_superset ((hUo.inter ((hg W hWo).preimage hf)).mem_nhds hx) ?_
  rintro x ⟨hxU, y, hyW, he⟩
  exact ⟨⟨(x, y), he⟩, hUW ⟨hxU, hyW⟩, rfl⟩

/-- The space of pairs over one carrier point that differ in at most one
coordinate is Polish, zero-dimensional and nowhere locally compact. Its
projection to the first word is open. -/
theorem edge_space {Z Y : Type} [TopologicalSpace Z] [PolishSpace Z]
    [TopologicalSpace Y] [PolishSpace Y] {p : Z → Y} (hp : Continuous p) (ho : IsOpenMap p) :
    let R := {x : ℕ → Z // ∀ i, p (x i) = p (x 0)}
    let q : R → Y := fun x ↦ p (x.val 0)
    let L := {w : R × R // q w.1 = q w.2 ∧ ∃ i : ℕ, ∀ j, j ≠ i → w.1.val j = w.2.val j}
    ∀ [PolishSpace R] [ZeroDimensionalSpace R] [NowhereLocallyCompactSpace R],
      PolishSpace L ∧ ZeroDimensionalSpace L ∧ NowhereLocallyCompactSpace L ∧
        IsOpenMap (fun x : L ↦ x.val.1) := by
  intro R q L hR hRzero hRnlc
  have hq : Continuous q := hp.comp ((continuous_apply 0).comp continuous_subtypeVal)
  let E (i : ℕ) : Set (R × R) := {w | w.1.val i = w.2.val i}
  have hE (i : ℕ) : IsClosed (E i) :=
    isClosed_eq ((continuous_apply i).comp (continuous_subtypeVal.comp continuous_fst))
      ((continuous_apply i).comp (continuous_subtypeVal.comp continuous_snd))
  have heq : {w : R × R | ∃ i : ℕ, ∀ j, j ≠ i → w.1.val j = w.2.val j} =
      ⋂ i : ℕ, ⋂ j : ℕ, ⋂ _ : i ≠ j, E i ∪ E j := by
    ext w
    simp only [mem_ofPred_eq, mem_iInter, mem_union, E]
    constructor
    · rintro ⟨k, hk⟩ i j hij
      by_cases hi : i = k
      · exact Or.inr (hk j (fun e ↦ hij (hi.trans e.symm)))
      · exact Or.inl (hk i hi)
    · intro h
      by_cases hn : ∃ i, w.1.val i ≠ w.2.val i
      · obtain ⟨i, hi⟩ := hn
        exact ⟨i, fun j hj ↦ (h i j hj.symm).resolve_left hi⟩
      · exact ⟨0, fun j _ ↦ not_ne_iff.mp (fun e ↦ hn ⟨j, e⟩)⟩
  have hclosed : IsClosed
      {w : R × R | q w.1 = q w.2 ∧ ∃ i : ℕ, ∀ j, j ≠ i → w.1.val j = w.2.val j} := by
    rw [ofPred_and, heq]
    exact (isClosed_eq (hq.comp continuous_fst) (hq.comp continuous_snd)).inter
      (isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ (hE i).union (hE j))
  let a : L → R := fun x ↦ x.val.1
  let P := {s : R × Z // p s.2 = q s.1}
  let π : P → R := fun s ↦ s.val.1
  have hπ : IsOpenMap π := open_pullback_fst hq ho
  have hupdate (i j : ℕ) (s : P) : p (update s.val.1.val i s.val.2 j) = q s.val.1 := by
    by_cases hj : j = i
    · subst j
      rw [update_self]
      exact s.property
    · rw [update_of_ne hj]
      exact s.val.1.property j
  let changeWord (i : ℕ) (s : P) : R :=
    ⟨update s.val.1.val i s.val.2, fun j ↦ (hupdate i j s).trans (hupdate i 0 s).symm⟩
  let edge (i : ℕ) (s : P) : L := ⟨(s.val.1, changeWord i s), (hupdate i 0 s).symm,
    i, fun j hj ↦ (update_of_ne hj _ _).symm⟩
  have hEdge (i : ℕ) : Continuous (edge i) := by
    have h₁ : Continuous π := continuous_fst.comp continuous_subtypeVal
    have h₂ : Continuous (fun s : P ↦ s.val.2) := continuous_snd.comp continuous_subtypeVal
    have hc : Continuous (changeWord i) :=
      ((continuous_subtypeVal.comp h₁).update i h₂).subtype_mk _
    exact (h₁.prodMk hc).subtype_mk _
  have covers (x : L) : ∃ i s, edge i s = x := by
    obtain ⟨h, i, hi⟩ := x.property
    let s : P := ⟨(x.val.1, x.val.2.val i), (x.val.2.property i).trans h.symm⟩
    refine ⟨i, s, Subtype.ext (Prod.ext rfl (Subtype.ext (funext fun j ↦ ?_)))⟩
    change update x.val.1.val i (x.val.2.val i) j = x.val.2.val j
    by_cases hj : j = i
    · subst j
      exact update_self _ _ _
    · exact (update_of_ne hj _ _).trans (hi j hj)
  have ha : IsOpenMap a := by
    intro O hO
    have himage : a '' O = ⋃ i : ℕ, π '' (edge i ⁻¹' O) := by
      ext x
      constructor
      · rintro ⟨w, hw, rfl⟩
        obtain ⟨i, s, rfl⟩ := covers w
        exact mem_iUnion.mpr ⟨i, s, hw, rfl⟩
      · intro hx
        obtain ⟨i, s, hs, rfl⟩ := mem_iUnion.mp hx
        exact ⟨edge i s, hs, rfl⟩
    rw [himage]
    exact isOpen_iUnion fun i ↦ hπ _ (hO.preimage (hEdge i))
  have hLnlc : NowhereLocallyCompactSpace L := by
    refine ⟨fun K hK ↦ eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_⟩
    have hz' : a z ∈ interior (a '' K) := interior_maximal
      (image_mono interior_subset) (ha _ isOpen_interior) (mem_image_of_mem a hz)
    have hac : Continuous a := continuous_fst.comp continuous_subtypeVal
    rw [hRnlc.out _ (hK.image hac)] at hz'
    exact hz'
  have hLzero : ZeroDimensionalSpace L :=
    zeroDimensionalSpace_of_isInducing
      (f := (Subtype.val : L → R × R)) ⟨rfl⟩
  exact ⟨hclosed.polishSpace, hLzero, hLnlc, ha⟩

end TopologyByExample.Conj5Bridge
