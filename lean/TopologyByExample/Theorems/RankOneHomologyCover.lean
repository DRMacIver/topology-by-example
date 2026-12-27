/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RankOneHomology

/-!
# Mayer–Vietoris with disjoint homology degrees

For a cover by two open sets, assume the positive homology of each
space has one generator in each of a finite list of degrees. When the
three lists are pairwise disjoint and the intersection has no generator
immediately below a generator of either side, the list for the union
consists of the two lists together with the list for the intersection
shifted up by one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.RankOneHomology

open CWComplexes CWManifolds

universe u

section Cover

variable {X : Type u} [TopologicalSpace X] {U V : Set X} {R : Type} [CommRing R]
  {s t b : Finset ℕ} (hU : IsOpen U) (hV : IsOpen V) (hc : U ∪ V = univ)
  (hs : RankOneHomology R U s) (ht : RankOneHomology R V t)
  (hb : RankOneHomology R (U ∩ V : Set X) b) (hd : Disjoint b (s ∪ t))

include hU hV hc hs ht hb hd

/-- A class supported on one side cannot be identified with a class
on the other side when the overlap has zero homology in that degree. -/
theorem sum_injective (n : ℕ) (hn : 0 < n) : Injective (mayerVietorisOut R U V n) := by
  by_cases h : n ∈ b
  · have := hs.vanish_sum ht hn (Finset.disjoint_left.mp hd h)
    exact fun _ _ _ ↦ Subsingleton.elim _ _
  have := hb.vanish n hn h
  exact mayerVietorisOut_injective_of_subsingleton_inter R hU hV hc n

variable [PathConnectedSpace (U ∩ V : Set X)]

/-- The sum map is an isomorphism away from the shifted list for the intersection. -/
theorem sum_bijective (n : ℕ) (hn : n ∉ b) :
    Bijective (mayerVietorisOut R U V (n + 1)) := by
  refine ⟨sum_injective hU hV hc hs ht hb hd _ n.succ_pos, ?_⟩
  cases n with
  | zero => exact mayerVietorisOut_one_surjective_of_pathConnected_inter R hU hV hc
  | succ n =>
    have := hb.vanish _ n.succ_pos hn
    exact mayerVietorisOut_surjective_of_subsingleton_inter R hU hV hc _

/-- Mayer–Vietoris for an open cover with no overlaps between the
positive degrees on the two sides, or between these and the positive
degrees on the intersection before and after shifting by one. -/
theorem openCover (hd' : Disjoint (b.image Nat.succ) (s ∪ t)) (hst : Disjoint s t) :
    RankOneHomology R X (s ∪ t ∪ b.image Nat.succ) := by
  have hz : 0 ∉ s ∪ t ∪ b.image Nat.succ := by simp [hs.positive, ht.positive]
  refine ⟨hz, fun n hn ↦ ?_, fun n hn ha ↦ ?_⟩
  · cases n with
    | zero => exact (hz hn).elim
    | succ n =>
      by_cases h : n ∈ b
      · have hn' := Finset.disjoint_left.mp hd' (Finset.mem_image_of_mem Nat.succ h)
        have := hs.vanish _ n.succ_pos fun hm ↦ hn' (Finset.mem_union_left _ hm)
        have := ht.vanish _ n.succ_pos fun hm ↦ hn' (Finset.mem_union_right _ hm)
        have hn0 : 0 < n := Nat.pos_of_ne_zero fun he ↦ hb.positive (he ▸ h)
        have hi := sum_injective hU hV hc hs ht hb hd n hn0
        have hf := mayerVietorisBoundary_bijective_of_injective_out R hU hV hc n hi
        exact ⟨(LinearEquiv.ofBijective _ hf).trans (hb.generator n h).some⟩
      · have h₀ : n + 1 ∈ s ∪ t := (Finset.mem_union.mp hn).resolve_right (by simpa)
        have hf := sum_bijective hU hV hc hs ht hb hd n h
        exact ⟨(LinearEquiv.ofBijective _ hf).symm.trans (hs.generator_sum ht hst h₀).some⟩
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
    have hk : k ∉ b := fun h ↦ ha (Finset.mem_union_right _ (Finset.mem_image_of_mem _ h))
    have := hs.vanish_sum ht hn fun h ↦ ha (Finset.mem_union_left _ h)
    exact (sum_bijective hU hV hc hs ht hb hd k hk).surjective.subsingleton

end Cover

/-- A cell in dimension at least two creates one generator if the old
space has zero homology in that degree and the preceding one. -/
theorem attach {X : Type} [TopologicalSpace X] [T2Space X] {A : Set X} {R : Type}
    [CommRing R] {s : Finset ℕ} {d : ℕ} (a : CellAttach X A (d + 2))
    (h : RankOneHomology R A s) (h₁ : d + 1 ∉ s) (h₂ : d + 2 ∉ s) :
    RankOneHomology R X (insert (d + 2) s) := by
  let U : Set X := {a.center}ᶜ
  let V : Set X := Aᶜ
  have hc : U ∪ V = univ := eq_univ_of_forall fun x ↦ by
    by_cases hx : x = a.center
    · exact Or.inr (hx.symm ▸ a.center_mem_compl)
    · exact Or.inl hx
  let ei : ContinuousMap.HomotopyEquiv (U ∩ V : Set X) (EuclSphere (d + 1)) :=
    a.interHomeomorphPuncturedBall.toHomotopyEquiv.trans
      ((puncturedBallHomotopyEquivSphere (d + 1)).trans
        (piSphereHomeomorphEuclSphere (d + 1)).toHomotopyEquiv)
  have := euclSphere_pathConnected d
  have := pathConnectedSpace_of_homotopyEquiv ei
  have : ContractibleSpace V := a.openCell_contractible
  have hi := (sphere R d.succ_pos).of_homotopyEquiv ei
  have hs := h.of_homotopyEquiv a.puncturedHomotopyEquiv
  have ht := contractible R V
  have ho := openCover isClosed_singleton.isOpen_compl a.isClosed_A.isOpen_compl hc
    hs ht hi (by simp [h₁]) (by simp [h₂]) (by simp)
  simpa [Finset.union_comm] using ho

end TopologyByExample.RankOneHomology
