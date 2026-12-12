/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2238.Algebra

/-!
# A countable crowded Hausdorff submaximal space

Extend the usual open subsets of the rationals to a maximal family closed under finite
intersections whose nonempty members are infinite. Adjoining a dense set to the resulting
basis preserves this property. Hence every dense set is open. Each discrete set has dense
complement because the space has no isolated points, so each discrete set is closed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ComplementWitness

private def Good (B : Set (Set ℚ)) : Prop :=
  {U : Set ℚ | IsOpen U} ⊆ B ∧ (∀ U ∈ B, ∀ V ∈ B, U ∩ V ∈ B) ∧
    ∀ U ∈ B, U.Nonempty → U.Infinite

private theorem exists_maximal_good : ∃ B, Maximal Good B := by
  let O := {U : Set ℚ | IsOpen U}
  have hO : Good O := ⟨subset_rfl, fun U hU V hV ↦
    (show IsOpen (U ∩ V) from IsOpen.inter (show IsOpen U from hU) (show IsOpen V from hV)),
    fun _ hU ↦ TbeOp2238.rat_infinite_of_isOpen hU⟩
  have upper (c : Set (Set (Set ℚ))) (hc : c ⊆ {B | Good B}) (hchain : IsChain (· ⊆ ·) c)
      (hne : c.Nonempty) : ∃ C ∈ {B | Good B}, ∀ B ∈ c, B ⊆ C := by
    obtain ⟨A, hA⟩ := hne
    refine ⟨⋃₀ c, ⟨fun U hU ↦ ⟨A, hA, (hc hA).1 hU⟩, ?_, ?_⟩,
      fun _ ht ↦ subset_sUnion_of_mem ht⟩
    · rintro U ⟨V, hV, hU⟩ W ⟨Z, hZ, hW⟩
      rcases hchain.total hV hZ with h | h
      · exact ⟨Z, hZ, (hc hZ).2.1 U (h hU) W hW⟩
      · exact ⟨V, hV, (hc hV).2.1 U hU W (h hW)⟩
    · rintro U ⟨V, hV, hU⟩
      exact (hc hV).2.2 U hU
  obtain ⟨B, -, hB⟩ := zorn_subset_nonempty {B | Good B} upper O hO
  exact ⟨B, hB⟩

private theorem dense_compl_of_isDiscrete {X : Type*} [TopologicalSpace X]
    (hc : ∀ x : X, ¬ IsOpen ({x} : Set X)) {D : Set X} (hd : IsDiscrete D) : Dense Dᶜ := by
  rw [dense_iff_inter_open]
  intro U hU hn
  by_contra! h
  have hUD : U ⊆ D := by
    intro x hx
    by_contra hxD
    exact (show (U ∩ Dᶜ).Nonempty from ⟨x, hx, hxD⟩).ne_empty h
  obtain ⟨x, hx⟩ := hn
  obtain ⟨V, hV, hVD⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x (hUD hx)
  have hxV : x ∈ V := (show x ∈ V ∩ D by rw [hVD]; rfl).1
  have hUV : U ∩ V = {x} :=
    Subset.antisymm (fun y hy ↦ hVD ▸ (show y ∈ V ∩ D from ⟨hy.2, hUD hy.1⟩))
      (singleton_subset_iff.mpr ⟨hx, hxV⟩)
  exact hc x (hUV ▸ hU.inter hV)

/-- The rationals admit a crowded Hausdorff topology in which every dense set is open and every
discrete subset is closed. -/
theorem exists_topology : ∃ t : TopologicalSpace ℚ, letI := t
    T2Space ℚ ∧ (∀ x : ℚ, ¬ IsOpen ({x} : Set ℚ)) ∧
      (∀ D : Set ℚ, Dense D → IsOpen D) ∧ (∀ D : Set ℚ, IsDiscrete D → IsClosed D) := by
  obtain ⟨B, hB⟩ := exists_maximal_good
  have hu : univ ∈ B := hB.1.1 (show IsOpen (univ : Set ℚ) from isOpen_univ)
  let standard := (inferInstance : TopologicalSpace ℚ)
  have hTstandard : @T2Space ℚ standard := inferInstance
  let t := generateFrom B
  have ht : t ≤ standard := fun _ hU ↦
    isOpen_generateFrom_of_mem (hB.1.1 hU)
  have hT : @T2Space ℚ t := t2Space_antitone ht hTstandard
  refine ⟨t, hT, ?_⟩
  have hb : IsTopologicalBasis B := by
    simpa [insert_eq_of_mem hu] using
      (isTopologicalBasis_of_subbasis_of_inter (t := t) rfl
        (fun {_} hU {_} hV ↦ hB.1.2.1 _ hU _ hV))
  have hcrowd (x : ℚ) : ¬ IsOpen ({x} : Set ℚ) := by
    intro h
    obtain ⟨U, hU, hx, hsub⟩ := hb.exists_subset_of_mem_open (mem_singleton x) h
    exact (hB.1.2.2 U hU ⟨x, hx⟩) ((finite_singleton x).subset hsub)
  have hopen (D : Set ℚ) (hD : Dense D) : IsOpen D := by
    let C := {W : Set ℚ | ∃ U ∈ B, W = U ∨ W = U ∩ D}
    have hBC : B ⊆ C := fun W hW ↦ ⟨W, hW, Or.inl rfl⟩
    have hg : Good C := by
      refine ⟨hB.1.1.trans hBC, ?_, ?_⟩
      · rintro W ⟨U, hU, hWU⟩ Z ⟨V, hV, hZV⟩
        refine ⟨U ∩ V, hB.1.2.1 _ hU _ hV, ?_⟩
        rcases hWU with h | h <;> rcases hZV with h' | h' <;>
          simp [h, h', inter_left_comm, inter_comm]
      · rintro W ⟨U, hU, hWU⟩ hn
        rcases hWU with he | he <;> rw [he] at hn ⊢
        · exact hB.1.2.2 U hU hn
        · intro hfin
          obtain ⟨y, hy, hyD⟩ := hD.inter_open_nonempty (U \ (U ∩ D))
            ((hb.isOpen hU).sdiff hfin.isClosed)
            ((hB.1.2.2 U hU (hn.mono inter_subset_left)).sdiff hfin).nonempty
          exact hy.2 ⟨hy.1, hyD⟩
    apply hb.isOpen
    apply hB.2 hg hBC
    exact ⟨univ, hu, Or.inr (univ_inter D).symm⟩
  exact ⟨hcrowd, hopen, fun D hD ↦ isOpen_compl_iff.mp
    (hopen Dᶜ (dense_compl_of_isDiscrete hcrowd hD))⟩

end TopologyByExample.OpenProblems.Solutions.ComplementWitness
