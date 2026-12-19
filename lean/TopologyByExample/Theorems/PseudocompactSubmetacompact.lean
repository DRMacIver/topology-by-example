/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.PseudocompactBaire
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Weak Lindelöfness from pseudocompactness and submetacompactness

For each refining cover a finite subfamily suffices to meet every
nonempty open set meeting just finitely many members of that cover.
The Baire property shows that these tests, taken over all levels,
suffice for density.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {U : Set (Set X)}

/-- In every nonmeagre open region some refining cover meets a smaller
open region in just finitely many members. -/
theorem finiteMeeting_region {V : ℕ → Set (Set X)}
    (hv : ∀ n, OpenRefinement U (V n))
    (hf : ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Finite)
    {O : Set X} (ho : IsOpen O) (hm : ¬ IsMeagre O) :
    ∃ n W, IsOpen W ∧ W.Nonempty ∧ W ⊆ O ∧ {v ∈ V n | (W ∩ v).Nonempty}.Finite := by
  classical
  let F (p : ℕ × ℕ) := {x : X | ∃ s : Finset (Set X),
    s.card = p.2 ∧ ∀ v, v ∈ s ↔ v ∈ V p.1 ∧ x ∈ v}
  have hc : O ⊆ ⋃ p, O ∩ F p := by
    intro x hx
    obtain ⟨n, h⟩ := hf x
    exact mem_iUnion.mpr ⟨(n, h.toFinset.card), hx, h.toFinset, rfl,
      fun _ ↦ h.mem_toFinset⟩
  obtain ⟨p, y, hy⟩ : ∃ p, (interior (closure (O ∩ F p))).Nonempty := by
    by_contra! h
    exact hm ((isMeagre_iUnion fun p ↦
      IsNowhereDense.isMeagre (s := O ∩ F p) (h p)).mono hc)
  obtain ⟨z, hz, hzo, -⟩ := mem_closure_iff.mp (interior_subset hy)
    _ isOpen_interior hy
  have hyp := interior_mono (closure_mono (inter_subset_right (s := O) (t := F p))) hz
  let G := O ∩ interior (closure (F p))
  have hg : IsOpen G := ho.inter isOpen_interior
  obtain ⟨x, hxg, s, hs, hmem⟩ := mem_closure_iff.mp (interior_subset hyp) G hg ⟨hzo, hyp⟩
  let W := G ∩ ⋂ v ∈ s, v
  have hw : IsOpen W := hg.inter
    (isOpen_biInter_finset fun v h ↦ (hv _).isOpen v ((hmem v).mp h).1)
  refine ⟨p.1, W, hw, ⟨x, hxg, mem_iInter₂.mpr fun v h ↦ ((hmem v).mp h).2⟩,
    fun _ h ↦ h.1.1, s.finite_toSet.subset ?_⟩
  rintro v ⟨hv', z, hz, hzv⟩
  obtain ⟨w, ⟨hww, hwv⟩, t, ht, hm⟩ :=
    mem_closure_iff.mp (interior_subset hz.1.2) _ (hw.inter ((hv _).isOpen v hv')) ⟨hz, hzv⟩
  have hsub : s ⊆ t := fun u hu ↦ (hm u).mpr
    ⟨((hmem u).mp hu).1, mem_iInter₂.mp hww.2 u hu⟩
  have he := Finset.eq_of_subset_of_card_le hsub (ht.trans hs.symm).le
  exact show v ∈ s from he.symm ▸ (hm v).mpr ⟨hv', hwv⟩

variable [CompletelyRegularSpace X] [PseudocompactSpace X]

/-- Choose finitely many members detecting all nonempty open sets that
meet only finitely many members of this refinement. -/
private theorem finiteMeeting_select {V : Set (Set X)} (hv : OpenRefinement U V) :
    ∃ s : Finset (Set X), ∀ W : Set X, IsOpen W → W.Nonempty →
      {v ∈ V | (W ∩ v).Nonempty}.Finite → ∃ v ∈ s, v ∈ V ∧ (W ∩ v).Nonempty := by
  classical
  by_contra! h
  choose W ho hn hf ha using h
  let T : ℕ → Finset (Set X) := Nat.rec ∅ fun _ s ↦ s ∪ (hf s).toFinset
  have step (n : ℕ) : T (n + 1) = T n ∪ (hf (T n)).toFinset := rfl
  have mono : Monotone T := monotone_nat_of_le_succ fun n ↦ by
    rw [step]
    exact Finset.subset_union_left
  have once (v : Set X) (hV : v ∈ V) (m n : ℕ) (hmn : m < n)
      (hm : (W (T m) ∩ v).Nonempty) : ¬ (W (T n) ∩ v).Nonempty := by
    have hi : v ∈ T (m + 1) := by
      rw [step]
      exact Finset.mem_union_right _ ((hf (T m)).mem_toFinset.mpr ⟨hV, hm⟩)
    exact fun hn ↦ hn.ne_empty (ha _ v (mono hmn hi) hV)
  have hlf : LocallyFinite fun n ↦ W (T n) := by
    intro x
    obtain ⟨v, hV, hx⟩ := mem_sUnion.mp (hv.cover.ge (mem_univ x))
    refine ⟨v, (hv.isOpen v hV).mem_nhds hx, Set.Subsingleton.finite ?_⟩
    intro m hm n hn'
    exact le_antisymm (le_of_not_gt fun l ↦ once v hV n m l hn' hm)
      (le_of_not_gt fun l ↦ once v hV m n l hm hn')
  exact infinite_univ ((finite_nonempty_locallyFinite_open hlf fun _ ↦ ho _).subset
    fun _ _ ↦ hn _)

/-- A completely regular pseudocompact submetacompact space is weakly Lindelöf. -/
theorem weaklyLindelof_of_pseudocompact_submetacompact [SubmetacompactSpace X] :
    WeaklyLindelofSpace X := by
  classical
  have : BaireSpace X := PseudocompactSpace.baireSpace_of_completelyRegularSpace
  constructor
  intro U ho hc
  obtain ⟨V, hv, hf⟩ := (‹SubmetacompactSpace X›).refineCover U ho hc
  choose s hs using fun n ↦ finiteMeeting_select (hv n)
  let S := ⋃ n, (s n : Set (Set X)) ∩ V n
  have hct : S.Countable := countable_iUnion fun n ↦ (s n).countable_toSet.mono inter_subset_left
  have hsub (v : S) : ∃ u ∈ U, v.val ⊆ u := by
    obtain ⟨n, -, hn⟩ := mem_iUnion.mp v.property
    exact (hv n).refines _ hn
  choose f hu hfu using hsub
  have : Countable S := hct.to_subtype
  refine ⟨range f, range_subset_iff.mpr hu, countable_range _, dense_iff_inter_open.mpr ?_⟩
  intro O hO hn
  obtain ⟨n, W, hw, hwne, hwo, hwf⟩ :=
    finiteMeeting_region hv hf hO (not_isMeagre_of_isOpen hO hn)
  obtain ⟨v, hvs, hv', x, hx, hxv⟩ := hs n W hw hwne hwf
  let i : S := ⟨v, mem_iUnion.mpr ⟨n, hvs, hv'⟩⟩
  exact ⟨x, hwo hx, mem_sUnion.mpr ⟨f i, mem_range_self _, hfu i hxv⟩⟩

end TopologyByExample
