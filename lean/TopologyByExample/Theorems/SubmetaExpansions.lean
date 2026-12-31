/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements

/-!
# Expanding discrete families in a submetacompact space

At each finite order, the part left uncovered at lower orders splits
into a discrete family. This argument uses no extra axioms.

This proof was written by Claude (Anthropic's AI model) and extended by
Codex (OpenAI's AI model) under the direction of David R. MacIver.
It was extracted from DiamondMetaLindelof by Codex.
-/

public section

open Set Topology Order

namespace TopologyByExample.DiamondMetaLindelof

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Every point has an open neighbourhood meeting at most one member of the family. -/
@[expose] def IsDiscreteFamily {I : Type*} (C : I → Set X) : Prop :=
  ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {i | (C i ∩ W).Nonempty}.Subsingleton

/-- The members of a family containing a point. -/
private def star (V : Set (Set X)) (x : X) : Set (Set X) := {v ∈ V | x ∈ v}

private theorem isOpen_sInter_star {V : Set (Set X)} (hV : ∀ v ∈ V, IsOpen v) {s : Set (Set X)}
    (hs : s ⊆ V) (hf : s.Finite) : IsOpen (⋂₀ s) :=
  hf.isOpen_sInter fun v hv ↦ hV v (hs hv)

/-- The points in at most `k` members of an open family form a closed set. -/
private theorem isClosed_order {V : Set (Set X)} (hV : ∀ v ∈ V, IsOpen v) (k : ℕ) :
    IsClosed {x | (star V x).encard ≤ k} := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  have hx' : ((k + 1 : ℕ) : ℕ∞) ≤ (star V x).encard := by
    have := not_le.1 (show ¬ (star V x).encard ≤ k from hx)
    exact_mod_cast Order.add_one_le_of_lt this
  obtain ⟨s, hs, hcard⟩ := exists_subset_encard_eq hx'
  have hf : s.Finite := finite_of_encard_eq_coe hcard
  refine ⟨⋂₀ s, fun y hy hle ↦ ?_, isOpen_sInter_star hV (fun v hv ↦ (hs hv).1) hf,
    fun v hv ↦ (hs hv).2⟩
  have hsub : s ⊆ star V y := fun v hv ↦ ⟨(hs hv).1, hy v hv⟩
  have h := (encard_le_encard hsub).trans hle
  rw [hcard] at h
  have : k + 1 ≤ k := by exact_mod_cast h
  omega

/-- Induction on the order: the points in at most `k` members of an open refinement are covered by a
family of open sets subordinate to the original cover satisfying a union-stable bound. -/
private theorem exists_family_of_order {A V : Set (Set X)} (hV : OpenRefinement A V)
    {P : Set (Set X) → Prop} (h0 : P ∅)
    (hU : ∀ {B D}, P B → P D → P (B ∪ D))
    (hexp : ∀ {I : Type u} {C G : I → Set X}, (∀ i, IsClosed (C i)) → (∀ i, (C i).Nonempty) →
      IsDiscreteFamily C → (∀ i, IsOpen (G i)) → (∀ i, C i ⊆ G i) →
      ∃ W : I → Set X, (∀ i, IsOpen (W i) ∧ C i ⊆ W i ∧ W i ⊆ G i) ∧ P (range W)) (k : ℕ) :
    ∃ B : Set (Set X), (∀ b ∈ B, IsOpen b ∧ ∃ a ∈ A, b ⊆ a) ∧
      P B ∧ {x | (star V x).encard ≤ k} ⊆ ⋃₀ B := by
  induction k with
  | zero =>
    refine ⟨∅, by simp, h0, fun x hx ↦ ?_⟩
    obtain ⟨v, hv, hxv⟩ := Refinements.member hV.cover x
    have h : star V x = ∅ := by simpa using hx
    exact (h ▸ (⟨hv, hxv⟩ : v ∈ star V x) : v ∈ (∅ : Set (Set X))).elim
  | succ k ih =>
    obtain ⟨B, hB, hBc, hcov⟩ := ih
    let Z : Set X := {x | (star V x).encard ≤ (k + 1 : ℕ)} \ ⋃₀ B
    have hZ : IsClosed Z :=
      (isClosed_order hV.isOpen _).sdiff (isOpen_sUnion fun b hb ↦ (hB b hb).1)
    have hZcard : ∀ x ∈ Z, (star V x).encard = (k + 1 : ℕ) := fun x hx ↦ by
      refine le_antisymm hx.1 ?_
      have := not_le.1 fun h : (star V x).encard ≤ k ↦ hx.2 (hcov h)
      exact_mod_cast Order.add_one_le_of_lt this
    have hstar : ∀ x ∈ Z, ∀ s : Set (Set X), s ⊆ star V x → s.encard = (k + 1 : ℕ) →
        s = star V x := fun x hx s hs hcard ↦
      (finite_of_encard_eq_coe hcard).eq_of_subset_of_encard_le hs
        (by rw [hcard, hZcard x hx])
    let I := {s : Set (Set X) // s ⊆ V ∧ s.encard = (k + 1 : ℕ) ∧ (Z ∩ ⋂₀ s).Nonempty}
    have hmem : ∀ (i : I) (y : X), y ∈ Z ∩ ⋂₀ i.val → i.val = star V y := fun i y hy ↦
      hstar y hy.1 i.val (fun v hv ↦ ⟨i.property.1 hv, hy.2 v hv⟩) i.property.2.1
    have hnear : ∀ x ∈ Z, ∀ i : I, ((Z ∩ ⋂₀ i.val) ∩ ⋂₀ star V x).Nonempty → i.val = star V x := by
      rintro x hx i ⟨y, hy, hyx⟩
      rw [hmem i y hy]
      exact (hstar y hy.1 (star V x) (fun v hv ↦ ⟨hv.1, hyx v hv⟩) (hZcard x hx)).symm
    have hopen : ∀ x ∈ Z, IsOpen (⋂₀ star V x) := fun x hx ↦
      isOpen_sInter_star hV.isOpen (fun v hv ↦ hv.1) (finite_of_encard_eq_coe (hZcard x hx))
    obtain ⟨W, hW, hWc⟩ := hexp (I := I) (C := fun i ↦ Z ∩ ⋂₀ i.val) (G := fun i ↦ ⋂₀ i.val)
      (fun i ↦ by
        rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
        intro x hx
        by_cases hxZ : x ∈ Z
        · refine ⟨⋂₀ star V x, fun y hyx hy ↦ hx ⟨hxZ, ?_⟩, hopen x hxZ, fun v hv ↦ hv.2⟩
          rw [hnear x hxZ i ⟨y, hy, hyx⟩]
          exact fun v hv ↦ hv.2
        · exact ⟨Zᶜ, fun y hy h ↦ hy h.1, hZ.isOpen_compl, hxZ⟩)
      (fun i ↦ i.property.2.2)
      (fun x ↦ by
        by_cases hxZ : x ∈ Z
        · exact ⟨⋂₀ star V x, hopen x hxZ, fun v hv ↦ hv.2, fun i hi j hj ↦
            Subtype.ext ((hnear x hxZ i hi).trans (hnear x hxZ j hj).symm)⟩
        · refine ⟨Zᶜ, hZ.isOpen_compl, hxZ, ?_⟩
          rintro i ⟨y, hy, hy'⟩
          exact (hy' hy.1).elim)
      (fun i ↦ isOpen_sInter_star hV.isOpen i.property.1 (finite_of_encard_eq_coe i.property.2.1))
      (fun i ↦ inter_subset_right)
    refine ⟨B ∪ range W, ?_, hU hBc hWc, fun x hx ↦ ?_⟩
    · rintro b (hb | ⟨i, rfl⟩)
      · exact hB b hb
      · obtain ⟨v, hv⟩ : i.val.Nonempty := by
          rw [← encard_ne_zero, i.property.2.1]
          exact_mod_cast k.succ_ne_zero
        obtain ⟨a, ha, hva⟩ := hV.refines v (i.property.1 hv)
        exact ⟨(hW i).1, a, ha, ((hW i).2.2.trans (sInter_subset_of_mem hv)).trans hva⟩
    · by_cases hxB : x ∈ ⋃₀ B
      · exact sUnion_subset_sUnion subset_union_left hxB
      · have hxZ : x ∈ Z := ⟨hx, hxB⟩
        have hxs : x ∈ Z ∩ ⋂₀ star V x := ⟨hxZ, fun v hv ↦ hv.2⟩
        let i : I := ⟨star V x, fun v hv ↦ hv.1, hZcard x hxZ, x, hxs⟩
        exact ⟨W i, Or.inr ⟨i, rfl⟩, (hW i).2.1 hxs⟩

/-- Pass a bound on expansions of discrete closed families to open refinements
in a submetacompact space. The bound must be stable under countable unions. -/
theorem refinement_of_expansions [h : SubmetacompactSpace X]
    {P : Set (Set X) → Prop} (h0 : P ∅)
    (hU : ∀ {B D}, P B → P D → P (B ∪ D))
    (hω : ∀ B : ℕ → Set (Set X), (∀ n, P (B n)) → P (⋃ n, B n))
    (hexp : ∀ {I : Type u} {C G : I → Set X}, (∀ i, IsClosed (C i)) → (∀ i, (C i).Nonempty) →
      IsDiscreteFamily C → (∀ i, IsOpen (G i)) → (∀ i, C i ⊆ G i) →
      ∃ W : I → Set X, (∀ i, IsOpen (W i) ∧ C i ⊆ W i ∧ W i ⊆ G i) ∧ P (range W))
    {A : Set (Set X)} (hA : ∀ a ∈ A, IsOpen a) (hcov : ⋃₀ A = Set.univ) :
    ∃ B, OpenRefinement A B ∧ P B := by
  obtain ⟨V, hV, hfin⟩ := h.refineCover A hA hcov
  choose B hB hBc hBcov using fun n ↦ exists_family_of_order (hV n) h0 hU @hexp
  refine ⟨⋃ n, ⋃ k, B n k, ⟨?_, ?_, ?_⟩, hω _ fun n ↦ hω _ (hBc n)⟩
  · intro b hb
    obtain ⟨n, k, hb⟩ := mem_iUnion₂.1 hb
    exact (hB n k b hb).1
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, hn⟩ := hfin x
    obtain ⟨b, hb, hxb⟩ := hBcov n (star (V n) x).ncard
      (show (star (V n) x).encard ≤ _ from (Finite.cast_ncard_eq hn).ge)
    exact ⟨b, mem_iUnion₂.2 ⟨n, _, hb⟩, hxb⟩
  · intro b hb
    obtain ⟨n, k, hb⟩ := mem_iUnion₂.1 hb
    exact (hB n k b hb).2

end TopologyByExample.DiamondMetaLindelof
