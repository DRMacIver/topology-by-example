/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CdhPairsStabilizers
public import TopologyByExample.Theorems.CutPoints

/-!
# Cuts in countable dense homogeneous spaces

Three points in distinct open branches of a puncture determine its missing point.
A finite pointwise stabilizer in a separable crowded CDH space cannot fix such an
extra point. Hence each cut has two connected sides. Openness of the orbits of
two-point stabilizers then rules out triples where no point separates the other two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.CdhCut

variable {X : Type*} [TopologicalSpace X]

private theorem split_open {S : Set X} (ho : IsOpen S) (hn : ¬IsPreconnected S) :
    ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ A.Nonempty ∧ B.Nonempty ∧
      Disjoint A B ∧ A ∪ B = S := by
  rw [IsPreconnected] at hn
  push Not at hn
  obtain ⟨A, B, ha, hb, hc, hA, hB, hd⟩ := hn
  refine ⟨S ∩ A, S ∩ B, ho.inter ha, ho.inter hb, hA, hB, disjoint_left.mpr ?_, ?_⟩
  · exact fun z hz hz' ↦ eq_empty_iff_forall_notMem.mp hd z ⟨hz.1, hz.2, hz'.2⟩
  rw [← inter_union_distrib_left, inter_eq_self_of_subset_left hc]

private theorem insert_side [PreconnectedSpace X] {p : X} {A B : Set X}
    (ha : IsOpen A) (hb : IsOpen B) (hd : Disjoint A B) (hc : A ∪ B = {p}ᶜ) :
    IsPreconnected (insert p B) :=
  isPreconnected_insert_of_separatedPair hc ⟨hd.closure_right ha, hd.symm.closure_right hb⟩

private theorem on_opposite_branches [PreconnectedSpace X] {p b c : X} {A B C : Set X}
    (ha : IsOpen A) (hb : IsOpen B) (hc : IsOpen C)
    (hab : Disjoint A B) (hac : Disjoint A C) (hbc : Disjoint B C)
    (hu : A ∪ (B ∪ C) = {p}ᶜ) (hB : b ∈ B) (hC : c ∈ C)
    (g : X ≃ₜ X) (gb : g b = b) (gc : g c = c) (gp : g p ∈ A) : False := by
  have hd := disjoint_union_right.mpr ⟨hab, hac⟩
  -- The preimage joins b to c while avoiding p.
  let S := g ⁻¹' insert p (B ∪ C)
  have hS : IsPreconnected S := g.isPreconnected_preimage.mpr
    (insert_side ha (hb.union hc) hd hu)
  have hp : p ∉ S := by
    rintro (h | h)
    · exact hu.subset (Or.inl (h ▸ gp)) rfl
    exact disjoint_left.mp hd gp h
  have hcov : S ⊆ B ∪ (A ∪ C) := by
    rw [union_left_comm, hu]
    exact fun z hz he ↦ hp ((show z = p from he) ▸ hz)
  have hbS : b ∈ S := by
    change g b ∈ insert p (B ∪ C)
    rw [gb]
    exact Or.inr (Or.inl hB)
  have hcS : c ∈ S := by
    change g c ∈ insert p (B ∪ C)
    rw [gc]
    exact Or.inr (Or.inr hC)
  obtain ⟨_, _, h, h'⟩ := hS B (A ∪ C) hb (ha.union hc) hcov ⟨b, hbS, hB⟩
    ⟨c, hcS, Or.inr hC⟩
  exact disjoint_left.mp (disjoint_union_right.mpr ⟨hab.symm, hbc⟩) h h'

private def separators (x y : X) : Set X :=
  {p | ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ Disjoint A B ∧
    A ∪ B = {p}ᶜ ∧ x ∈ A ∧ y ∈ B}

private theorem map_separator {x y p : X} (g : X ≃ₜ X) (hp : p ∈ separators x y) :
    g p ∈ separators (g x) (g y) := by
  obtain ⟨A, B, ha, hb, hd, hu, hx, hy⟩ := hp
  exact ⟨_, _, g.isOpenMap _ ha, g.isOpenMap _ hb, disjoint_image_of_injective g.injective hd,
    by rw [← image_union, hu, image_compl_eq g.bijective, image_singleton],
    mem_image_of_mem _ hx, mem_image_of_mem _ hy⟩

section

variable [T1Space X] [SeparableSpace X] [CountableDenseHomogeneousSpace X]

private theorem connected_side [ConnectedSpace X] [Nontrivial X] {p : X} {A B : Set X}
    (ha : IsOpen A) (hb : IsOpen B) (hA : A.Nonempty) (hd : Disjoint A B)
    (hu : A ∪ B = {p}ᶜ) : IsPreconnected B := by
  classical
  by_contra hn
  obtain ⟨U, V, hoU, hoV, ⟨b, hB⟩, ⟨c, hC⟩, huv, he⟩ := split_open hb hn
  obtain ⟨a, haA⟩ := hA
  rw [← he] at hu hd
  obtain ⟨hab, hac⟩ := disjoint_union_right.mp hd
  let F : Finset X := {a, b, c}
  have hF : ({p} : Set X) ⊆ (F : Set X)ᶜ := by
    apply singleton_subset_iff.mpr
    intro h
    simp only [F, Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton] at h
    apply hu.subset _ rfl
    rcases h with rfl | rfl | rfl
    · exact Or.inl haA
    · exact Or.inr (Or.inl hB)
    · exact Or.inr (Or.inr hC)
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  obtain ⟨g, hg, hD⟩ := CdhStabilizer.exists_homeomorph_fixing_finset_subset F
    (countable_singleton p) hF (hDc.mono sdiff_subset) (hDd.sdiff_singleton p)
  have gp : g p ≠ p := (hD (mem_image_of_mem _ (mem_singleton p))).2
  have ga := hg a (Finset.mem_insert_self _ _)
  have gb := hg b (Finset.mem_insert_of_mem (Finset.mem_insert_self _ _))
  have gc := hg c (Finset.mem_insert_of_mem (Finset.mem_insert_of_mem
    (Finset.mem_singleton_self _)))
  rcases hu.symm.subset gp with h | h | h
  · exact on_opposite_branches ha hoU hoV hab hac huv hu hB hC g gb gc h
  · exact on_opposite_branches hoU ha hoV hab.symm huv hac
      ((union_left_comm ..).trans hu) haA hC g ga gc h
  exact on_opposite_branches hoV ha hoU hac.symm huv.symm hab
    (by rw [union_left_comm, union_comm V, hu]) haA hB g ga gb h

/-- Each point of a separable CDH T₁ cut-point space has two open connected sides. -/
public theorem two_sides [CutPointSpace X] (p : X) :
    ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ IsConnected A ∧ IsConnected B ∧
      Disjoint A B ∧ A ∪ B = ({p} : Set X)ᶜ := by
  obtain ⟨A, B, ha, hb, hA, hB, hd, hu⟩ :=
    split_open isClosed_singleton.isOpen_compl (CutPointSpace.cut p)
  have : Nontrivial X := by
    obtain ⟨a, haA⟩ := hA
    exact ⟨a, p, hu.subset (Or.inl haA)⟩
  exact ⟨A, B, ha, hb, ⟨hA, connected_side hb ha hB hd.symm ((union_comm ..).trans hu)⟩,
    ⟨hB, connected_side ha hb hA hd hu⟩, hd, hu⟩

variable [ConnectedSpace X] [Nontrivial X]

private theorem exists_separator {x y : X} (hxy : x ≠ y)
    (htwo : ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ IsConnected A ∧ IsConnected B ∧
      Disjoint A B ∧ A ∪ B = ({y} : Set X)ᶜ) :
    (separators x y).Nonempty := by
  obtain ⟨U, V, hoU, hoV, hU, hV, hd, hu⟩ := htwo
  obtain ⟨A, B, ha, hb, hB, hd, hu, hx⟩ :
      ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ B.Nonempty ∧ Disjoint A B ∧
        A ∪ B = {y}ᶜ ∧ x ∈ A := by
    rcases hu.symm.subset hxy with h | h
    · exact ⟨U, V, hoU, hoV, hV.nonempty, hd, hu, h⟩
    exact ⟨V, U, hoV, hoU, hU.nonempty, hd.symm, (union_comm ..).trans hu, h⟩
  obtain ⟨b, hbB⟩ := hB
  have hs : insert y B ⊆ (({x} : Finset X) : Set X)ᶜ := by
    rw [Finset.coe_singleton]
    exact insert_subset hxy.symm (fun z hz he ↦
      disjoint_left.mp hd hx ((show z = x from he) ▸ hz))
  obtain ⟨g, hg, hgb⟩ := CdhStabilizer.exists_homeomorph_fixing_of_mem_preconnected {x}
    (insert_side ha hb hd hu) hs (mem_insert_of_mem y hbB) (mem_insert _ _)
  have hy : y ∈ separators x b := ⟨A, B, ha, hb, hd, hu, hx, hbB⟩
  have h := map_separator g hy
  rw [hg x (Finset.mem_singleton_self _), hgb] at h
  exact ⟨g y, h⟩

private theorem isOpen_separators (x y : X) :
    IsOpen (separators x y) ∧ IsOpen ((separators x y)ᶜ ∩ ({x, y} : Set X)ᶜ) := by
  classical
  let F : Finset X := {x, y}
  have hF : (F : Set X) = {x, y} := by rw [Finset.coe_insert, Finset.coe_singleton]
  have hinv (g : X ≃ₜ X) (hg : ∀ z ∈ F, g z = z) (p : X) :
      g p ∈ separators x y ↔ p ∈ separators x y := by
    have hx := hg x (Finset.mem_insert_self _ _)
    have hy := hg y (Finset.mem_insert_of_mem (Finset.mem_singleton_self _))
    constructor
    · intro hp
      have h := map_separator g.symm hp
      rwa [g.symm_apply_apply, g.symm_apply_eq.mpr hx.symm, g.symm_apply_eq.mpr hy.symm] at h
    intro hp
    have h := map_separator g hp
    rwa [hx, hy] at h
  have hs : separators x y ⊆ (F : Set X)ᶜ := by
    rw [hF]
    rintro p ⟨A, B, _, _, _, hu, hx, hy⟩ (rfl | h)
    · exact hu.subset (Or.inl hx) rfl
    exact hu.subset (Or.inr hy) (Eq.symm h)
  have ho := CdhStabilizer.isOpen_of_invariant F hinv
  rw [inter_eq_self_of_subset_left hs] at ho
  rw [← hF]
  exact ⟨ho, CdhStabilizer.isOpen_of_invariant F fun g hg z ↦ not_congr (hinv g hg z)⟩

end

private theorem no_fork_on_left {x y z p : X} {S A B : Set X}
    (hopen : IsOpen (separators x y) ∧ IsOpen ((separators x y)ᶜ ∩ ({x, y} : Set X)ᶜ))
    (ha : IsOpen A) (hb : IsOpen B) (hd : Disjoint A B) (hu : A ∪ B = {p}ᶜ)
    (hx : x ∈ A) (hy : y ∈ B) (hz : z ∈ A) (hz' : z ∉ separators x y)
    (hc : IsPreconnected S) (hzS : z ∈ S) (hyS : y ∈ S) (hxS : x ∉ S) : False := by
  obtain ⟨ho, ho'⟩ := hopen
  let L := (separators x y)ᶜ ∩ ({x, y} : Set X)ᶜ
  have hp : p ∈ separators x y := ⟨A, B, ha, hb, hd, hu, hx, hy⟩
  have hmem (w : X) (hw : w ∈ S) (hwa : w ∈ A) (hn : w ∉ separators x y) : w ∈ L := by
    refine ⟨hn, ?_⟩
    rintro (h | h)
    · exact hxS (h ▸ hw)
    exact disjoint_left.mp hd ((show w = y from h) ▸ hwa) hy
  have hcov : S ⊆ (L ∩ A) ∪ (separators x y ∪ B) := by
    intro w hw
    by_cases hn : w ∈ separators x y
    · exact Or.inr (Or.inl hn)
    have hwp : w ≠ p := fun he ↦ hn (he.symm ▸ hp)
    rcases hu.symm.subset hwp with h | h
    · exact Or.inl ⟨hmem w hw h hn, h⟩
    exact Or.inr (Or.inr h)
  obtain ⟨_, _, ⟨hn, h⟩, h'⟩ := hc _ _ (ho'.inter ha) (ho.union hb) hcov
    ⟨z, hzS, hmem z hzS hz hz', hz⟩ ⟨y, hyS, Or.inr hy⟩
  exact h'.elim hn.1 (disjoint_left.mp hd h)

/-- The separation argument uses only the existence of a separator for each pair and the
relative clopenness of the set of separators away from its two endpoints. -/
private theorem not_mutual_branch_of_separators
    (hex : ∀ {x y : X}, x ≠ y → (separators x y).Nonempty)
    (hopen : ∀ x y : X, IsOpen (separators x y) ∧ IsOpen ((separators x y)ᶜ ∩ ({x, y} : Set X)ᶜ))
    {x₀ x y : X} {S₁ S₂ S₃ : Set X}
    (hS₁c : IsPreconnected S₁) (hx₀₁ : x₀ ∈ S₁) (hy₁ : y ∈ S₁) (hx_not₁ : x ∉ S₁)
    (hS₂c : IsPreconnected S₂) (hx₀₂ : x₀ ∈ S₂) (hx₂ : x ∈ S₂) (hy_not₂ : y ∉ S₂)
    (hS₃c : IsPreconnected S₃) (hx₃ : x ∈ S₃) (hy₃ : y ∈ S₃) (hx₀_not₃ : x₀ ∉ S₃) : False := by
  have hxy : x ≠ y := fun h ↦ hy_not₂ (h ▸ hx₂)
  have hn : x₀ ∉ separators x y := by
    rintro ⟨A, B, ha, hb, hd, hu, hx, hy⟩
    have hs : S₃ ⊆ A ∪ B := fun z hz ↦ hu.symm.subset
      (fun he ↦ hx₀_not₃ ((show z = x₀ from he) ▸ hz))
    obtain ⟨_, _, h, h'⟩ := hS₃c A B ha hb hs ⟨x, hx₃, hx⟩ ⟨y, hy₃, hy⟩
    exact disjoint_left.mp hd h h'
  obtain ⟨p, hp⟩ := hex hxy
  have hne : x₀ ≠ p := fun h ↦ hn (h.symm ▸ hp)
  obtain ⟨A, B, ha, hb, hd, hu, hx, hy⟩ := hp
  rcases hu.symm.subset hne with h | h
  · exact no_fork_on_left (hopen x y) ha hb hd hu hx hy h hn hS₁c hx₀₁ hy₁ hx_not₁
  have hn' : x₀ ∉ separators y x := by
    rintro ⟨U, V, hoU, hoV, hd', hu', hyU, hxV⟩
    exact hn ⟨V, U, hoV, hoU, hd'.symm, (union_comm ..).trans hu', hxV, hyU⟩
  exact no_fork_on_left (hopen y x) hb ha hd.symm ((union_comm ..).trans hu) hy hx h hn'
    hS₂c hx₀₂ hx₂ hy_not₂

/-- Among any three distinct points, one separates the other two. -/
public theorem not_mutual_branch_of_two_components
    [T1Space X] [SeparableSpace X] [CountableDenseHomogeneousSpace X]
    [ConnectedSpace X] [Nontrivial X]
    (htwo : ∀ x : X, ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ IsConnected A ∧ IsConnected B ∧
      Disjoint A B ∧ A ∪ B = ({x} : Set X)ᶜ)
    {x₀ x y : X} {S₁ S₂ S₃ : Set X}
    (hS₁c : IsPreconnected S₁) (hx₀₁ : x₀ ∈ S₁) (hy₁ : y ∈ S₁) (hx_not₁ : x ∉ S₁)
    (hS₂c : IsPreconnected S₂) (hx₀₂ : x₀ ∈ S₂) (hx₂ : x ∈ S₂) (hy_not₂ : y ∉ S₂)
    (hS₃c : IsPreconnected S₃) (hx₃ : x ∈ S₃) (hy₃ : y ∈ S₃) (hx₀_not₃ : x₀ ∉ S₃) : False :=
  not_mutual_branch_of_separators (fun {_ y} h ↦ exists_separator h (htwo y))
    isOpen_separators hS₁c hx₀₁ hy₁ hx_not₁ hS₂c hx₀₂ hx₂ hy_not₂ hS₃c hx₃ hy₃ hx₀_not₃

end TopologyByExample.CdhCut
