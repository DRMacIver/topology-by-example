/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OmegaOneShrinking
public import TopologyByExample.Theorems.DiscreteFamilies

/-!
# Shrinking covers by successive finite multiplicities

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.PiShrink

variable {X : Type*} [TopologicalSpace X] {U : Set (Set X)}

private def through (V : Set (Set X)) (x : X) := {v ∈ V | x ∈ v}

private theorem layer {V : Set (Set X)} (hv : OpenRefinement U V)
    {O : Set X} (ho : IsOpen O) (k : ℕ)
    (hp : ∀ x, (through V x).Finite → (through V x).ncard ≤ k → x ∈ O) :
    ∃ C : U → Set X, (∀ u, IsClosed (C u) ∧ C u ⊆ u.val) ∧ IsClosed (⋃ u, C u) ∧
      ∀ x, (through V x).Finite → (through V x).ncard ≤ k + 1 → x ∈ O ∪ ⋃ u, C u := by
  classical
  let I := {s : Set (Set X) // s ⊆ V ∧ s.Finite ∧ s.ncard = k + 1}
  let F (s : I) := {x | x ∉ O ∧ through V x ⊆ s.val}
  have key (s : I) (x : X) (h : x ∈ F s) : through V x = s.val :=
    eq_of_subset_of_ncard_le h.2 (s.property.2.2.le.trans (Nat.succ_le_of_lt
      (lt_of_not_ge fun he ↦ h.1 (hp x (s.property.2.1.subset h.2) he)))) s.property.2.1
  have hc (s : I) : IsClosed (F s) := by
    have he : F s = Oᶜ ∩ ⋂ v ∈ V \ s.val, vᶜ := by
      ext x
      simp only [F, mem_ofPred_eq, mem_inter_iff, mem_compl_iff, mem_iInter]
      exact and_congr_right fun _ ↦ ⟨fun h v hv' hvx ↦ hv'.2 (h ⟨hv'.1, hvx⟩),
        fun h v hv' ↦ of_not_not fun hn ↦ h v ⟨hv'.1, hn⟩ hv'.2⟩
    rw [he]
    exact ho.isClosed_compl.inter (isClosed_biInter fun v h ↦ (hv.isOpen v h.1).isClosed_compl)
  have hd : IsDiscreteFamily F := by
    intro x
    by_cases hx : x ∈ O
    · exact ⟨_, ho, hx, fun _ _ ⟨_, hy, hf⟩ _ ↦ (hf.1 hy).elim⟩
    have h : ∃ t ⊆ through V x, t.Finite ∧ k + 1 ≤ t.ncard := by
      rcases (through V x).finite_or_infinite with hf | hi
      · exact ⟨_, subset_rfl, hf, Nat.succ_le_of_lt (lt_of_not_ge fun h ↦ hx (hp x hf h))⟩
      obtain ⟨t, ht, hf, he⟩ := hi.exists_subset_ncard_eq (k + 1)
      exact ⟨t, ht, hf, he.ge⟩
    obtain ⟨t, ht, hf, he⟩ := h
    refine ⟨⋂₀ t, (hf.isOpen_sInter fun v h ↦ hv.isOpen v (ht h).1),
      mem_sInter.mpr fun _ h ↦ (ht h).2, ?_⟩
    have aux (s : I) (h : ((⋂₀ t) ∩ F s).Nonempty) :
        t = s.val := by
      obtain ⟨y, hy, hys⟩ := h
      exact eq_of_subset_of_ncard_le
        (fun v h ↦ hys.2 ⟨(ht h).1, mem_sInter.mp hy v h⟩)
        (s.property.2.2.le.trans he) s.property.2.1
    exact fun a b ha hb ↦ Subtype.ext ((aux a ha).symm.trans (aux b hb))
  have pick (s : I) : ∃ u : U, F s ⊆ u.val := by
    obtain ⟨v, hv'⟩ := (ncard_pos s.property.2.1).mp
      (s.property.2.2.symm ▸ Nat.succ_pos k)
    obtain ⟨u, hu, hvu⟩ := hv.refines v (s.property.1 hv')
    exact ⟨⟨u, hu⟩, fun x hx ↦ hvu (show v ∈ through V x from (key s x hx).symm ▸ hv').2⟩
  choose a ha using pick
  let C (u : U) := ⋃ s : {s // a s = u}, F s
  have he : ⋃ u, C u = ⋃ s, F s := by
    apply Subset.antisymm
    · exact iUnion_subset fun _ ↦ iUnion_subset fun s ↦ subset_iUnion F s.val
    exact iUnion_subset fun s ↦ (subset_iUnion (fun t : {t // a t = a s} ↦ F t) ⟨s, rfl⟩).trans
      (subset_iUnion C (a s))
  refine ⟨C, fun u ↦ ⟨(hd.locallyFinite.comp_injective
    (Subtype.val_injective (p := fun s ↦ a s = u))).isClosed_iUnion (fun s ↦ hc s),
    iUnion_subset fun s ↦ (ha s.val).trans (congrArg Subtype.val s.property).le⟩,
    he.symm ▸ hd.locallyFinite.isClosed_iUnion hc, ?_⟩
  intro x hf hn
  by_cases hx : x ∈ O
  · exact Or.inl hx
  rw [he]
  let s : I := ⟨through V x, fun _ h ↦ h.1, hf, le_antisymm hn
    (Nat.succ_le_of_lt (lt_of_not_ge fun h ↦ hx (hp x hf h)))⟩
  exact Or.inr (mem_iUnion.mpr ⟨s, hx, subset_rfl⟩)

private def Done (V : ℕ → Set (Set X)) (k : ℕ) (O : Set X) :=
  IsOpen O ∧ ∀ n x, (through (V n) x).Finite → (through (V n) x).ncard + n ≤ k → x ∈ O

private theorem advance [NormalSpace X] (hu : ∀ u ∈ U, IsOpen u)
    {V : ℕ → Set (Set X)} (hv : ∀ n, OpenRefinement U (V n)) (k : ℕ)
    (O : {O // Done V k O}) :
    ∃ W : U → Set X, (∀ u, IsOpen (W u) ∧ closure (W u) ⊆ u.val) ∧
      Done V (k + 1) (O.val ∪ ⋃ u, W u) := by
  classical
  have hl (i : Fin (k + 1)) := layer (hv i) O.property.1 (k - i.val)
    (fun x hf h ↦ O.property.2 i x hf (by omega))
  choose C hc _ hcov using hl
  have expand (u : U) : ∃ W, IsOpen W ∧ (⋃ i, C i u) ⊆ W ∧ closure W ⊆ u.val :=
    normal_exists_closure_subset (isClosed_iUnion_of_finite fun i ↦ (hc i u).1)
      (hu _ u.property) (iUnion_subset fun i ↦ (hc i u).2)
  choose W hw hcw hwu using expand
  refine ⟨W, fun u ↦ ⟨hw u, hwu u⟩, O.property.1.union (isOpen_iUnion hw), ?_⟩
  intro n x hf h
  have hp : 0 < (through (V n) x).ncard := by
    obtain ⟨v, h1, h2⟩ := mem_sUnion.mp ((hv n).cover.symm ▸ mem_univ x)
    exact (ncard_pos hf).mpr ⟨v, h1, h2⟩
  let i : Fin (k + 1) := ⟨n, by omega⟩
  rcases hcov i x hf (by change (through (V n) x).ncard ≤ k - n + 1; omega) with hx | hx
  · exact Or.inl hx
  obtain ⟨u, hux⟩ := mem_iUnion.mp hx
  exact Or.inr (mem_iUnion.mpr ⟨u, hcw u (mem_iUnion.mpr ⟨i, hux⟩)⟩)

private theorem assemble (O : ℕ → Set X) (W : ℕ → U → Set X)
    (he : O 0 = ∅) (hs : ∀ n, O (n + 1) = O n ∪ ⋃ u, W n u)
    (ho : ∀ n, IsOpen (O n)) (hc : ∀ x, ∃ n, x ∈ O n)
    (hw : ∀ n u, closure (W n u) ⊆ u.val) :
    ∃ F : Set X → Set X, (∀ u ∈ U, IsClosed (F u) ∧ F u ⊆ u) ∧ ∀ x, ∃ u ∈ U, x ∈ F u := by
  classical
  let A (u : U) (n : ℕ) := closure (W n u) \ O n
  have hm : Monotone O := monotone_nat_of_le_succ fun n ↦ by
    rw [hs]; exact subset_union_left
  have hl (u : U) : LocallyFinite (A u) := by
    intro x
    obtain ⟨n, hx⟩ := hc x
    refine ⟨_, (ho n).mem_nhds hx, (finite_Iio n).subset ?_⟩
    rintro m ⟨y, hy, hyn⟩
    exact lt_of_not_ge fun h ↦ hy.2 (hm h hyn)
  let F (u : Set X) := if h : u ∈ U then ⋃ n, A ⟨u, h⟩ n else ∅
  refine ⟨F, fun u hu ↦ ?_, fun x ↦ ?_⟩
  · simp only [F, dite_eq_left hu]
    exact ⟨(hl _).isClosed_iUnion fun n ↦ isClosed_closure.sdiff (ho n),
      iUnion_subset fun n ↦ sdiff_subset.trans (hw n _)⟩
  obtain ⟨n, hx⟩ := hc x
  induction n with
  | zero => simp [he] at hx
  | succ n ih =>
    by_cases hn : x ∈ O n
    · exact ih hn
    rw [hs] at hx
    obtain ⟨u, hux⟩ := mem_iUnion.mp (hx.resolve_left hn)
    refine ⟨_, u.property, ?_⟩
    simp only [F, dite_eq_left u.property]
    exact mem_iUnion.mpr ⟨n, subset_closure hux, hn⟩

/-- Normal submetacompact spaces admit shrinkings of arbitrary open covers. -/
theorem shrinking [SubmetacompactSpace X] [NormalSpace X] : ShrinkingSpace X := by
  classical
  refine SatV2.shrinkingSpace_of_closed fun U hu he ↦ ?_
  obtain ⟨V, hv, hf⟩ := CoverRefinable.refineCover (P := fun V ↦
    ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Finite) U hu he
  have base : Done V 0 ∅ := by
    refine ⟨isOpen_empty, fun n x h hn ↦ ?_⟩
    obtain ⟨v, h1, h2⟩ := mem_sUnion.mp ((hv n).cover.symm ▸ mem_univ x)
    have := (ncard_pos h).mpr ⟨v, h1, h2⟩
    omega
  choose W hw hd using advance hu hv
  let O : (n : ℕ) → {s // Done V n s} := Nat.rec ⟨∅, base⟩ fun n s ↦
    ⟨s.val ∪ ⋃ u, W n s u, hd n s⟩
  refine assemble (fun n ↦ (O n).val) (fun n ↦ W n (O n)) rfl (fun _ ↦ rfl)
    (fun n ↦ (O n).property.1) ?_ (fun n u ↦ (hw n (O n) u).2)
  intro x
  obtain ⟨n, hn⟩ := hf x
  exact ⟨_, (O _).property.2 n x hn le_rfl⟩

end TopologyByExample.PiShrink
