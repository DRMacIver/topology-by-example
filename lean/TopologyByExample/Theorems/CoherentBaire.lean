/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Hausdorff separation in coherent first-countable Baire spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T1Space X] [FirstCountableTopology X] [BaireSpace X]

private theorem subsingleton_of_preirreducible_baire [PreirreducibleSpace X] :
    Subsingleton X := by
  constructor
  intro x y
  by_contra h
  obtain ⟨U, hU, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  have hd : Dense (⋂ n, U n) :=
    dense_iInter_of_isOpen (fun n ↦ (hU n).2) fun n ↦ (hU n).2.dense ⟨x, (hU n).1⟩
  obtain ⟨z, hz, hzU⟩ := dense_iff_inter_open.mp hd {x}ᶜ isOpen_compl_singleton ⟨y, Ne.symm h⟩
  have hzx : z ≠ x := hz
  obtain ⟨n, hn⟩ := hb.mem_iff.mp (isOpen_compl_singleton.mem_nhds hzx.symm)
  exact hn (mem_iInter.mp hzU n) rfl

private theorem select_separated (W : ℕ → Set X) (ho : ∀ n, IsOpen (W n))
    (ha : Antitone W) (hne : ∀ n, (W n).Nonempty) (hem : ∀ x, ∃ n, x ∉ W n) :
    ∃ u : ℕ → X, (∀ n, u n ∈ W n) ∧ ¬ IsCompact (range u) := by
  let R := {T : Set X // IsOpen T ∧ ∀ i, (T ∩ W i).Nonempty}
  let cut (s : R) (n : ℕ) : R :=
    ⟨s.val ∩ W n, s.property.1.inter (ho n), fun i ↦ by
      obtain ⟨x, hx, hx'⟩ := s.property.2 (max n i)
      exact ⟨x, ⟨hx, ha (le_max_left _ _) hx'⟩, ha (le_max_right _ _) hx'⟩⟩
  have step (n : ℕ) (s : R) :
      ∃ (t : R) (A : Set X), t.val ⊆ s.val ∧ IsOpen A ∧ A.Nonempty ∧ A ⊆ s.val ∧
        A ⊆ W n ∧ Disjoint A t.val := by
    let v := cut s n
    have hv : ¬ IsPreirreducible v.val := by
      intro hi
      have : PreirreducibleSpace v.val := isPreirreducible_iff_preirreducibleSpace.mp hi
      have : BaireSpace v.val := v.property.1.baireSpace
      have : Subsingleton v.val := subsingleton_of_preirreducible_baire
      obtain ⟨x, hx, _⟩ := v.property.2 0
      obtain ⟨m, hm⟩ := hem x
      obtain ⟨y, hy, hy'⟩ := v.property.2 m
      have eq : y = x := congrArg Subtype.val (Subsingleton.elim (⟨y, hy⟩ : v.val) ⟨x, hx⟩)
      exact hm (eq ▸ hy')
    unfold IsPreirreducible at hv
    push Not at hv
    obtain ⟨A, B, hA, hB, hna, hnb, hd⟩ := hv
    by_cases h : ∀ i, (v.val ∩ A ∩ W i).Nonempty
    · refine ⟨⟨v.val ∩ A, v.property.1.inter hA, h⟩, v.val ∩ B, fun _ hx ↦ hx.1.1,
        v.property.1.inter hB, hnb, fun _ hx ↦ hx.1.1, fun _ hx ↦ hx.1.2, ?_⟩
      exact disjoint_left.mpr fun x hx hy ↦ (eq_empty_iff_forall_notMem.mp hd x) ⟨hx.1, hy.2, hx.2⟩
    · push Not at h
      obtain ⟨m, hm⟩ := h
      exact ⟨cut s m, v.val ∩ A, inter_subset_left, v.property.1.inter hA, hna,
        fun _ hx ↦ hx.1.1, fun _ hx ↦ hx.1.2, disjoint_left.mpr fun x hx hy ↦
          (eq_empty_iff_forall_notMem.mp hm x) ⟨hx, hy.2⟩⟩
  choose nextStep O hsub hopen hn hs hw hd using step
  let s : ℕ → R := Nat.rec ⟨univ, isOpen_univ, fun i ↦ by simpa using hne i⟩ nextStep
  have hanti : Antitone (fun i ↦ (s i).val) := antitone_nat_of_succ_le fun i ↦ hsub i (s i)
  let A (i : ℕ) := O i (s i)
  have hdisj : Pairwise (fun i j ↦ Disjoint (A i) (A j)) := by
    have aux (i j : ℕ) (h : i < j) : Disjoint (A i) (A j) :=
      (hd i (s i)).mono_right ((hs j (s j)).trans (hanti (show i + 1 ≤ j from h)))
    intro i j hij
    exact (lt_or_gt_of_ne hij).elim (aux i j) fun h ↦ (aux j i h).symm
  choose u hu using fun i ↦ hn i (s i)
  refine ⟨u, fun i ↦ hw i (s i) (hu i), fun hc ↦ ?_⟩
  obtain ⟨I, hI⟩ := hc.elim_finite_subcover A (fun i ↦ hopen i (s i))
    (range_subset_iff.mpr fun i ↦ mem_iUnion.mpr ⟨i, hu i⟩)
  obtain ⟨i, hi⟩ := I.finite_toSet.exists_notMem
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (hI (mem_range_self i))
  exact disjoint_left.mp (hdisj (show i ≠ j from fun h ↦ hi (h ▸ hj))) (hu i) hj'


/-- In a coherent first-countable Baire $T_1$ space, distinct points have disjoint
neighbourhoods. Otherwise the intersections of shrinking neighbourhoods supply a
sequence converging to both points whose range fails to be compact. -/
theorem t2Space_of_t1_firstCountable_coherent_baire [CoherentSpace X] : T2Space X := by
  constructor
  intro x y hne
  by_contra h
  obtain ⟨U, hU, hu⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  obtain ⟨V, hV, hv⟩ := (nhds_basis_opens y).exists_antitone_subbasis
  let W (n : ℕ) := U n ∩ V n
  have ho (n : ℕ) : IsOpen (W n) := (hU n).2.inter (hV n).2
  have ha : Antitone W := fun _ _ hij ↦ inter_subset_inter (hu.antitone hij) (hv.antitone hij)
  have hn (n : ℕ) : (W n).Nonempty := by
    by_contra he
    exact h ⟨U n, V n, (hU n).2, (hV n).2, (hU n).1, (hV n).1,
      disjoint_left.mpr fun z hz hz' ↦ he ⟨z, hz, hz'⟩⟩
  have hem (z : X) : ∃ n, z ∉ W n := by
    by_cases hz : x = z
    · subst z
      obtain ⟨n, h'⟩ := hv.mem_iff.mp (isOpen_compl_singleton.mem_nhds hne.symm)
      exact ⟨n, fun hz ↦ h' hz.2 rfl⟩
    · obtain ⟨n, h'⟩ := hu.mem_iff.mp (isOpen_compl_singleton.mem_nhds hz)
      exact ⟨n, fun hz ↦ h' hz.1 rfl⟩
  obtain ⟨u, hw, hnc⟩ := select_separated W ho ha hn hem
  have h₁ : Tendsto u atTop (𝓝 x) := by
    intro S hS
    obtain ⟨n, hn⟩ := hu.mem_iff.mp hS
    exact eventually_atTop.mpr ⟨n, fun m hm ↦ hn (ha hm (hw m)).1⟩
  have h₂ : Tendsto u atTop (𝓝 y) := by
    intro S hS
    obtain ⟨n, hn⟩ := hv.mem_iff.mp hS
    exact eventually_atTop.mpr ⟨n, fun m hm ↦ hn (ha hm (hw m)).2⟩
  have hsat (A : Set X) : IsSaturated A :=
    isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ by
      have : a = b := by simpa [SpecLE] using hab
      exact this ▸ ha
  have hc := CoherentSpace.isCompact_inter _ _ h₁.isCompact_insert_range (hsat _)
    h₂.isCompact_insert_range (hsat _)
  have he : insert x (range u) ∩ insert y (range u) = range u := by
    ext z
    simp only [mem_inter_iff, mem_insert_iff]
    grind
  exact hnc (he ▸ hc)

end TopologyByExample
