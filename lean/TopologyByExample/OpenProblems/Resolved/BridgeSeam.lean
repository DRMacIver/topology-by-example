/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BridgeRim
import TopologyByExample.OpenProblems.Resolved.AttachCut
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import Mathlib.Tactic

/-!
# The seam of a sequence of bridges

The seam of a sequence of bridges consists of the points of the ends over one point of `S`. We show
that the points outside the seam and the clopen subsets of the seam have small neighbourhoods whose
rims have large inductive dimension at most one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.Bridge

open ClosedUnions Attach

variable {S ι : Type} [TopologicalSpace S] [TopologicalSpace ι] {C : ι → Set S}

/-- The space has small neighbourhoods whose rims have large inductive dimension at most one. -/
def SmallRims (S : Type) [TopologicalSpace S] : Prop :=
  ∀ (y : S) (O : Set S), IsOpen O → y ∈ O → ∃ O₂, IsOpen O₂ ∧ y ∈ O₂ ∧ closure O₂ ⊆ O ∧
    Cut 2 (closure O₂ \ O₂)

/-- The points of the ends over one point. -/
noncomputable def seam (C : ι → Set S) (q : S) : Set (Bk C) := pieces (sgs C) {q} fun _ ↦ ovr C {q}

omit [TopologicalSpace ι] in
theorem countable_seam [Finite ι] (q : S) :
    (seam C q).Countable := by
  refine ((countable_singleton q).image _).union (countable_iUnion fun j ↦ ?_)
  refine Countable.image (Finite.countable ?_) _
  rw [ovr_eq]
  refine finite_iUnion fun o ↦ Set.Subsingleton.finite fun t ht t' ht' ↦ ?_
  exact injOn_sg o ht.1 ht'.1 ((show sg t = q from ht.2).trans (show sg t' = q from ht'.2).symm)

variable [CompactSpace S] [T2Space S] [DiscreteTopology ι] [Finite ι]

theorem isClosed_seam (q : S) : IsClosed (seam C q) := by
  refine isClosed_pieces continuous_sgs (fun _ ↦ isClosed_ovr isClosed_singleton) fun y hy ↦
    ⟨{q}ᶜ, ∅, isOpen_compl_singleton, hy, fun z hz ↦ hz, fun j _ t ht h ↦ ht h.2⟩

/-- Neighbourhoods of parts of the seam. -/
theorem exists_nhds_seam_aux (hS : SmallRims S) {q : S} {D : Set (Bk C)} (hD : IsClosed D)
    (hDq : D ⊆ seam C q) {O' : Set (Bk C)} (hO' : IsOpen O') (hDO : D ⊆ O') :
    ∃ G : Set (Bk C), IsOpen G ∧ D ⊆ G ∧ G ⊆ O' ∧ Cut 2 (closure G \ G) := by
  classical
  let b : Prop := base (sgs C) q ∈ D
  obtain ⟨Oq, E, hOq, hqO, h1, h2⟩ : ∃ (Oq : Set S) (E : Finset ℕ), IsOpen Oq ∧ q ∈ Oq ∧
      (b → (∀ y ∈ Oq, base (sgs C) y ∈ O') ∧ ∀ j ∉ E, ∀ t, sg t ∈ Oq →
        block (sgs C) j t ∈ O') ∧ (¬b → ∀ j ∉ E, ∀ t, sg t ∈ Oq → block (sgs C) j t ∉ D) := by
    by_cases hb : b
    · obtain ⟨Oq, E, h1, h2, h3, h4⟩ := Attach.exists_nhds hO' (hDO hb)
      exact ⟨Oq, E, h1, h2, fun _ ↦ ⟨h3, h4⟩, fun h ↦ (h hb).elim⟩
    · obtain ⟨Oq, E, h1, h2, h3, h4⟩ := Attach.exists_nhds hD.isOpen_compl hb
      exact ⟨Oq, E, h1, h2, fun h ↦ (hb h).elim, fun _ ↦ h4⟩
  let d (j : ℕ) (o : Option ι) : Prop := ∀ t ∈ eo o, sg t = q → block (sgs C) j t ∈ D
  have key (j : ℕ) (o : Option ι) : ∃ O₁ : Set S, IsOpen O₁ ∧ q ∈ O₁ ∧
      ∀ O : Set S, IsOpen O → closure O ⊆ O₁ → ∃ G L : Set (Br C), IsOpen G ∧
        G ⊆ block (sgs C) j ⁻¹' O' ∧ (∀ t ∈ eo o, sg t ∈ O → d j o → t ∈ G) ∧
          IsClosed L ∧ Cut 1 L ∧ (∀ t ∈ L, ¬IsEnd t) ∧
            closure G ⊆ G ∪ (ovr C (closure O \ O) ∪ L) := by
    by_cases hd : d j o
    · obtain ⟨O₁, h3, h4, h5⟩ := exists_nhds_end o q
        (hO'.preimage (continuous_block continuous_sgs j)) fun t ht hq ↦ hDO (hd t ht hq)
      refine ⟨O₁, h3, h4, fun O hO hOO ↦ ?_⟩
      obtain ⟨G, L, h6, h7, h8, h9, h10, h11, h12⟩ := h5 O hO hOO
      refine ⟨G, L, h6, h7, fun t ht htO _ ↦ (h8 t (isEnd_iff.2 ⟨o, ht⟩)).2 ⟨ht, htO⟩, h9, h10,
        h11, h12.trans ?_⟩
      gcongr
      exact fun t ht ↦ ⟨isEnd_iff.2 ⟨o, ht.1⟩, ht.2⟩
    · refine ⟨univ, isOpen_univ, mem_univ q, fun O _ _ ↦ ⟨∅, ∅, isOpen_empty, empty_subset _,
        fun _ _ _ h ↦ (hd h).elim, isClosed_empty, ?_, fun _ h ↦ h.elim, by simp⟩⟩
      exact (Splits.cut_one_iff isClosed_empty).2 isTotallyDisconnected_empty
  choose O₁ hO₁ hqO₁ hO₁' using key
  obtain ⟨O, hO, hqO', hOO, hF⟩ := hS q (Oq ∩ ⋂ j ∈ E, ⋂ o, O₁ j o)
    (hOq.inter (isOpen_biInter_finset fun j _ ↦ isOpen_iInter_of_finite (hO₁ j)))
    ⟨hqO, mem_iInter₂.2 fun j _ ↦ mem_iInter.2 (hqO₁ j)⟩
  obtain ⟨W, hW, hOW, hWO, -, hWcl⟩ := exists_full (C := C) hO
  have key2 (j : ℕ) : ∃ G L : Set (Br C), IsOpen G ∧ IsClosed L ∧ Cut 1 L ∧ (∀ t ∈ L, ¬IsEnd t) ∧
      closure G ⊆ G ∪ (ovr C (closure O \ O) ∪ L) ∧ (j ∉ E → L = ∅ ∧ (b → G = W) ∧
        (¬b → G = ∅)) ∧ (j ∈ E → G ⊆ block (sgs C) j ⁻¹' O' ∧
          ∀ o, ∀ t ∈ eo o, sg t ∈ O → d j o → t ∈ G) := by
    by_cases hj : j ∈ E
    · choose G L h3 h4 h5 h6 h7 h8 h9 using fun o ↦ hO₁' j o O hO fun y hy ↦
        mem_iInter.1 (mem_iInter₂.1 (hOO hy).2 j hj) o
      refine ⟨⋃ o, G o, ⋃ o, L o, isOpen_iUnion h3, isClosed_iUnion_of_finite h6, ?_, ?_, ?_,
        fun h ↦ (h hj).elim, fun _ ↦ ⟨iUnion_subset h4, fun o t ht htO hd ↦
          mem_iUnion.2 ⟨o, h5 o t ht htO hd⟩⟩⟩
      · have := Fintype.ofFinite ι
        exact (Splits.cut_one_biUnion_finset Finset.univ (fun o _ ↦ h6 o) fun o _ ↦ h7 o).mono
          (iUnion_mono fun o ↦ subset_iUnion_of_subset (Finset.mem_univ o) subset_rfl)
      · intro t ht
        obtain ⟨o, ho⟩ := mem_iUnion.1 ht
        exact h8 o t ho
      · rw [closure_iUnion_of_finite]
        refine iUnion_subset fun o t ht ↦ ?_
        rcases h9 o ht with h | h | h
        · exact .inl (mem_iUnion.2 ⟨o, h⟩)
        · exact .inr (.inl h)
        · exact .inr (.inr (mem_iUnion.2 ⟨o, h⟩))
    · have h3 : Cut 1 (∅ : Set (Br C)) :=
        (Splits.cut_one_iff isClosed_empty).2 isTotallyDisconnected_empty
      by_cases hb : b
      · exact ⟨W, ∅, hW, isClosed_empty, h3, fun _ h ↦ h.elim, by rwa [union_empty],
          fun _ ↦ ⟨rfl, fun _ ↦ rfl, fun h ↦ (h hb).elim⟩, fun h ↦ (hj h).elim⟩
      · exact ⟨∅, ∅, isOpen_empty, isClosed_empty, h3, fun _ h ↦ h.elim, by simp,
          fun _ ↦ ⟨rfl, fun h ↦ (hb h).elim, fun _ ↦ rfl⟩, fun h ↦ (hj h).elim⟩
  choose G L hG hL hL1 hLe hcl hE hE' using key2
  obtain ⟨h3, h4⟩ := exists_rim hO hF b E hG hL hL1 hLe hcl (fun j hj ↦ (hE j hj).1)
    (fun j hj hb ↦ by rwa [(hE j hj).2.1 hb]) (fun j hj t ht ↦ by
      by_cases hb : b
      · exact ⟨hb, hWO t ((hE j hj).2.1 hb ▸ ht)⟩
      · exact ((hE j hj).2.2 hb ▸ ht : t ∈ (∅ : Set (Br C))).elim)
  refine ⟨_, h3, fun x hx ↦ ?_, ?_, h4⟩
  · rcases Attach.cases _ x with ⟨y, rfl⟩ | ⟨j, t, rfl⟩
    · obtain rfl : y = q := base_mem_pieces.1 (hDq hx)
      exact base_mem_pieces.2 ⟨hx, hqO'⟩
    · obtain ⟨h5, h6⟩ : IsEnd t ∧ sg t = q := block_mem_pieces.1 (hDq hx)
      obtain ⟨o, ho⟩ := isEnd_iff.1 h5
      refine block_mem_pieces.2 ?_
      by_cases hj : j ∈ E
      · refine (hE' j hj).2 o t ho (h6 ▸ hqO') fun t' ht' hq ↦ ?_
        rwa [injOn_sg o ht' ho (hq.trans h6.symm)]
      · have hb : b := by
          by_contra hb
          exact h2 hb j hj t (h6 ▸ hqO) hx
        rw [(hE j hj).2.1 hb]
        exact hOW (show sg t ∈ O from h6 ▸ hqO')
  · refine pieces_ext (fun y hy ↦ ?_) fun j t ht ↦ ?_
    · obtain ⟨hb, hy⟩ := base_mem_pieces.1 hy
      exact (h1 hb).1 y (hOO (subset_closure hy)).1
    · have h5 := block_mem_pieces.1 ht
      by_cases hj : j ∈ E
      · exact (hE' j hj).1 h5
      · by_cases hb : b
        · exact (h1 hb).2 j hj t (hOO (hWO t ((hE j hj).2.1 hb ▸ h5))).1
        · exact ((hE j hj).2.2 hb ▸ h5 : t ∈ (∅ : Set (Br C))).elim

/-- Neighbourhoods of the clopen parts of the seam. -/
theorem exists_nhds_seam (hS : SmallRims S) {q : S} {D : Set (Bk C)} (hD : IsClosed D)
    (hDq : D ⊆ seam C q) (hD' : IsClosed (seam C q \ D)) {O' : Set (Bk C)} (hO' : IsOpen O')
    (hDO : D ⊆ O') : ∃ G : Set (Bk C), IsOpen G ∧ D ⊆ G ∧ closure G ⊆ O' ∧
      closure G ∩ seam C q ⊆ D ∧ Cut 2 (closure G \ G) := by
  obtain ⟨V, hV, hDV, hVO⟩ := normal_exists_closure_subset hD (hO'.sdiff hD') fun x hx ↦
    ⟨hDO hx, fun h ↦ h.2 hx⟩
  obtain ⟨G, h1, h2, h3, h4⟩ := exists_nhds_seam_aux hS hD hDq hV hDV
  have h5 := (closure_mono h3).trans hVO
  exact ⟨G, h1, h2, fun x hx ↦ (h5 hx).1, fun x hx ↦ not_not.1 fun h ↦ (h5 hx.1).2 ⟨hx.2, h⟩, h4⟩

theorem exists_nhds_off_aux (hS : SmallRims S) {x : Bk C} {O' : Set (Bk C)} (hO' : IsOpen O')
    (hx : x ∈ O') : ∃ G : Set (Bk C), IsOpen G ∧ x ∈ G ∧ G ⊆ O' ∧ Cut 2 (closure G \ G) := by
  classical
  have h0 : Cut 1 (∅ : Set (Br C)) :=
    (Splits.cut_one_iff isClosed_empty).2 isTotallyDisconnected_empty
  rcases Attach.cases _ x with ⟨y, rfl⟩ | ⟨j, t, rfl⟩
  · obtain ⟨Oy, E, h1, h2, h3, h4⟩ := Attach.exists_nhds hO' hx
    obtain ⟨O, hO, hyO, hOO, hF⟩ := hS y Oy h1 h2
    obtain ⟨W, hW, hOW, hWO, -, hWcl⟩ := exists_full (C := C) hO
    obtain ⟨h5, h6⟩ := exists_rim (C := C) hO hF True E (G := fun j ↦ if j ∈ E then ∅ else W)
      (L := fun _ ↦ ∅) (fun j ↦ by split_ifs <;> first | exact isOpen_empty | exact hW)
      (fun _ ↦ isClosed_empty) (fun _ ↦ h0) (fun _ _ h ↦ h.elim)
      (fun j ↦ by
        split_ifs
        · simp
        · rwa [union_empty]) (fun _ _ ↦ rfl)
      (fun j hj _ ↦ by simpa only [ite_eq_right hj] using hOW)
      (fun j hj t ht ↦ ⟨trivial, hWO t (by simpa only [ite_eq_right hj] using ht)⟩)
    refine ⟨_, h5, base_mem_pieces.2 ⟨trivial, hyO⟩, pieces_ext (fun z hz ↦ ?_) (fun j t ht ↦ ?_),
      h6⟩
    · exact h3 z (hOO (subset_closure (base_mem_pieces.1 hz).2))
    · have h7 := block_mem_pieces.1 ht
      by_cases hj : j ∈ E
      · simp only [ite_eq_left hj] at h7
        exact h7.elim
      · simp only [ite_eq_right hj] at h7
        exact h4 j hj t (hOO (hWO t h7))
  · obtain ⟨O, G, L, hO, hF, hG, htG, hGO, hL, hL1, hLe, hcl⟩ : ∃ (O : Set S) (G L : Set (Br C)),
        IsOpen O ∧ Cut 2 (closure O \ O) ∧ IsOpen G ∧ t ∈ G ∧ G ⊆ block (sgs C) j ⁻¹' O' ∧
          IsClosed L ∧ Cut 1 L ∧ (∀ t ∈ L, ¬IsEnd t) ∧
            closure G ⊆ G ∪ (ovr C (closure O \ O) ∪ L) := by
      have hj := hO'.preimage (continuous_block continuous_sgs j)
      by_cases ht : IsEnd t
      · obtain ⟨o, ho⟩ := isEnd_iff.1 ht
        obtain ⟨O₁, h1, h2, h3⟩ := exists_nhds_end o (sg t) hj fun t' ht' h ↦ by
          rwa [injOn_sg o ht' ho h]
        obtain ⟨O, hO, htO, hOO, hF⟩ := hS (sg t) O₁ h1 h2
        obtain ⟨G, L, h4, h5, h6, h7, h8, h9, h10⟩ := h3 O hO hOO
        refine ⟨O, G, L, hO, hF, h4, (h6 t ht).2 ⟨ho, htO⟩, h5, h7, h8, h9, h10.trans ?_⟩
        gcongr
        exact fun t ht ↦ ⟨isEnd_iff.2 ⟨o, ht.1⟩, ht.2⟩
      · obtain ⟨G, h1, h2, h3, h4, h5⟩ := exists_nhds_inner ht hj hx
        refine ⟨∅, G, closure G \ G, isOpen_empty, ?_, h1, h2, h3, isClosed_closure.sdiff h1, h5,
          fun x hx ↦ h4 x hx.1, fun x hx ↦ ?_⟩
        · rw [closure_empty, empty_sdiff]
          exact GeneralPosition.cut_le (Nat.zero_le 2) (show Cut 0 (∅ : Set S) from rfl)
        · exact (em (x ∈ G)).imp id fun h ↦ .inr ⟨hx, h⟩
    obtain ⟨h5, h6⟩ := exists_rim (C := C) hO hF False {j} (G := fun i ↦ if i = j then G else ∅)
      (L := fun i ↦ if i = j then L else ∅)
      (fun i ↦ by split_ifs <;> first | exact isOpen_empty | exact hG)
      (fun i ↦ by split_ifs <;> first | exact isClosed_empty | exact hL)
      (fun i ↦ by split_ifs <;> assumption)
      (fun i t ht ↦ by
        split_ifs at ht
        · exact hLe t ht
        · exact ht.elim)
      (fun i ↦ by
        split_ifs
        · exact hcl
        · simp) (fun i hi ↦ by simp [Finset.notMem_singleton.1 hi])
      (fun i hi h ↦ h.elim) (fun i hi t ht ↦ by simp [Finset.notMem_singleton.1 hi] at ht)
    refine ⟨_, h5, block_mem_pieces.2 (by simpa using htG),
      pieces_ext (fun z hz ↦ (base_mem_pieces.1 hz).1.elim) (fun i t ht ↦ ?_), h6⟩
    have h7 := block_mem_pieces.1 ht
    by_cases hi : i = j
    · subst hi
      exact hGO (by simpa using h7)
    · simp [hi] at h7

/-- Neighbourhoods of the points outside the seam. -/
theorem exists_nhds_off (hS : SmallRims S) {q : S} {x : Bk C} (hxq : x ∉ seam C q)
    {O' : Set (Bk C)} (hO' : IsOpen O') (hx : x ∈ O') : ∃ G : Set (Bk C), IsOpen G ∧ x ∈ G ∧
      closure G ⊆ O' ∧ Disjoint (closure G) (seam C q) ∧ Cut 2 (closure G \ G) := by
  obtain ⟨V, hV, hxV, hVO⟩ := normal_exists_closure_subset (isClosed_singleton (x := x))
    (hO'.sdiff (isClosed_seam q)) (singleton_subset_iff.2 ⟨hx, hxq⟩)
  obtain ⟨G, h1, h2, h3, h4⟩ := exists_nhds_off_aux hS hV (hxV rfl)
  have h5 := (closure_mono h3).trans hVO
  exact ⟨G, h1, h2, fun x hx ↦ (h5 hx).1, disjoint_left.2 fun x hx ↦ (h5 hx).2, h4⟩

end TopologyByExample.OpenProblems.Resolved.Bridge
