/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.StarCovering

/-!
# Upper sets of finite faces, with and without a size threshold

The vertices are all subsets of the real line. Both topologies have
large density, are hyperconnected and admit no countable point star
for the cover by vertex stars. Requiring a threshold on the size of
every proper extension of a face makes the space T₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.LargeFaces

/-- The vertex set. -/
abbrev Vertex := Set ℝ

/-- A nonempty finite face. The parameter controls whether size thresholds apply. -/
@[ext] structure Space (threshold : Bool) where
  /-- The vertices in the face. -/
  face : Finset Vertex
  /-- Every face has at least one vertex. -/
  nonempty : face.Nonempty

variable {b : Bool}

/-- The face at a single vertex. -/
def single (a : Vertex) : Space b := ⟨{a}, Finset.singleton_nonempty a⟩

theorem single_injective : Function.Injective (single (b := b)) := by
  intro a c he
  have h : ({a} : Finset Vertex) = {c} := congrArg Space.face he
  exact Finset.mem_singleton.mp (h ▸ Finset.mem_singleton_self a)

instance : Nontrivial (Space b) := single_injective.nontrivial

/-- Basic neighbourhood of a face. With the threshold disabled this is
just the upper cone of the face. -/
def patch (x : Space b) (n : ℕ) : Set (Space b) :=
  {y | x.face ⊆ y.face ∧ (x = y ∨ b = false ∨ n ≤ y.face.card)}

theorem self_patch (x : Space b) (n : ℕ) : x ∈ patch x n :=
  ⟨Finset.Subset.refl _, .inl rfl⟩

private theorem patch_mono {n m : ℕ} (h : n ≤ m) (x : Space b) :
    patch x m ⊆ patch x n := by
  rintro y ⟨hy, he | h' | hh⟩
  · exact ⟨hy, .inl he⟩
  · exact ⟨hy, .inr (.inl h')⟩
  exact ⟨hy, .inr (.inr (h.trans hh))⟩

instance : TopologicalSpace (Space b) where
  IsOpen U := ∀ x ∈ U, ∃ n, patch x n ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter _ _ hu hv := by
    intro x hx
    obtain ⟨n, hn⟩ := hu x hx.1
    obtain ⟨m, hm⟩ := hv x hx.2
    exact ⟨max n m, subset_inter ((patch_mono (le_max_left _ _) x).trans hn)
      ((patch_mono (le_max_right _ _) x).trans hm)⟩
  isOpen_sUnion _ h := by
    intro x hx
    obtain ⟨U, hu, hm⟩ := mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := h U hu x hm
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

theorem open_patch (x : Space b) (n : ℕ) : IsOpen (patch x n) := by
  intro y hy
  refine ⟨n, ?_⟩
  rintro z ⟨hz, rfl | h | h⟩
  · exact hy
  · exact ⟨hy.1.trans hz, .inr (.inl h)⟩
  exact ⟨hy.1.trans hz, .inr (.inr h)⟩

instance : T0Space (Space b) where
  t0 x y h := Space.ext (Finset.Subset.antisymm
    ((h.mem_open_iff (open_patch x 0)).mp (self_patch x 0)).1
    ((h.mem_open_iff (open_patch y 0)).mpr (self_patch y 0)).1)

instance : PreirreducibleSpace (Space b) where
  isPreirreducible_univ := by
    classical
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    obtain ⟨n, hn⟩ := hu x hx
    obtain ⟨m, hm⟩ := hv y hy
    let F := (Finset.range (max n m)).map (Infinite.natEmbedding Vertex)
    let z : Space b := ⟨x.face ∪ y.face ∪ F,
      x.nonempty.mono (Finset.subset_union_left.trans Finset.subset_union_left)⟩
    have hs : max n m ≤ z.face.card := by
      have he : F.card = max n m := by simp [F]
      exact he.ge.trans (Finset.card_le_card Finset.subset_union_right)
    exact ⟨z, mem_univ _, hn ⟨Finset.subset_union_left.trans Finset.subset_union_left,
      .inr (.inr ((le_max_left _ _).trans hs))⟩,
      hm ⟨Finset.subset_union_right.trans Finset.subset_union_left,
        .inr (.inr ((le_max_right _ _).trans hs))⟩⟩

private theorem finite_at (n : ℕ) (x : Space b) :
    {U ∈ range (fun y ↦ patch y n) | x ∈ U}.Finite := by
  classical
  have h : Function.Injective (Space.face (threshold := b)) := fun _ _ ↦ Space.ext
  refine (((x.face.powerset.finite_toSet.preimage h.injOn).image
    (fun y ↦ patch y n))).subset ?_
  rintro _ ⟨⟨y, rfl⟩, hy⟩
  exact ⟨y, Finset.mem_powerset.mpr hy.1, rfl⟩

theorem pointFinite : HasPointFiniteBase (Space false) := by
  refine ⟨range (fun y ↦ patch y 0), isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, finite_at 0⟩
  · rintro _ ⟨y, rfl⟩
    exact open_patch _ _
  intro x U hx hu
  obtain ⟨n, hn⟩ := hu x hx
  exact ⟨_, mem_range_self x, self_patch x 0, fun _ hy ↦ hn ⟨hy.1, .inr (.inl rfl)⟩⟩

theorem sigmaPointFinite : HasSigmaPointFiniteBase (Space true) := by
  refine ⟨fun n ↦ range (fun y ↦ patch y n), isTopologicalBasis_of_isOpen_of_nhds ?_ ?_,
    finite_at⟩
  · intro U hu
    obtain ⟨n, y, rfl⟩ := mem_iUnion.mp hu
    exact open_patch _ _
  intro x U hx hu
  obtain ⟨n, hn⟩ := hu x hx
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_range_self x⟩, self_patch x n, hn⟩

private theorem small_patch (x y : Space true) {n : ℕ} (hy : y.face.card ≤ n)
    (h : y ∈ patch x (n + 1)) : y = x :=
  h.2.elim Eq.symm fun h' ↦ h'.elim (by simp) fun he ↦ (Nat.not_succ_le_self n (he.trans hy)).elim

instance : T1Space (Space true) where
  t1 y := by
    refine isOpen_compl_iff.mp fun x hx ↦ ⟨y.face.card + 1, ?_⟩
    intro z h hz
    have he : z = y := hz
    subst z
    exact hx (small_patch x y le_rfl h).symm

instance : SigmaClosedDiscreteSpace (Space true) where
  out := by
    let F (n : ℕ) := {x : Space true | x.face.card ≤ n}
    refine ⟨F, eq_univ_of_forall fun x ↦ mem_iUnion.mpr
      ⟨x.face.card, show x.face.card ≤ x.face.card from le_rfl⟩, fun n ↦ ⟨?_, ?_⟩⟩
    · refine isOpen_compl_iff.mp fun x hx ↦ ⟨n + 1, ?_⟩
      intro y h hy
      exact hx (small_patch x y hy h ▸ hy)
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨_, open_patch x (n + 1), Subset.antisymm ?_
        (singleton_subset_iff.mpr ⟨self_patch _ _, hx⟩)⟩
    exact fun y hy ↦ small_patch x y hy.2 hy.1

/-- The star of a vertex, common to both topologies. -/
def star (a : Vertex) : Set (Space b) := {x | a ∈ x.face}

theorem open_star (a : Vertex) : IsOpen (star (b := b) a) :=
  fun _ hx ↦ ⟨0, fun _ hy ↦ hy.1 hx⟩

theorem self_star (a : Vertex) : single a ∈ star (b := b) a := Finset.mem_singleton_self _

theorem closedDiscreteContinuum : ∃ s : Set (Space b), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨range single, isOpen_compl_iff.mp ?_,
    isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_, ?_⟩
  · refine fun x hx ↦ ⟨0, ?_⟩
    rintro _ h ⟨a, rfl⟩
    obtain ⟨c, hc⟩ := x.nonempty
    have he : c = a := Finset.mem_singleton.mp (h.1 hc)
    subst c
    exact hx ⟨a, Space.ext (Finset.Subset.antisymm
      (Finset.singleton_subset_iff.mpr hc) h.1)⟩
  · rintro _ ⟨a, rfl⟩
    refine ⟨_, open_star a, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨self_star _, mem_range_self _⟩)⟩
    rintro _ ⟨h, c, rfl⟩
    have he : a = c := Finset.mem_singleton.mp h
    exact congrArg single he.symm
  rw [mk_range_eq _ single_injective, show #Vertex = 2 ^ 𝔠 by rw [Vertex, mk_set, mk_real]]
  exact (Cardinal.cantor _).le

private theorem large {D : Set (Space b)} (h : ∀ a, (D ∩ star a).Nonempty) :
    ¬ #D ≤ 𝔠 := by
  intro hs
  let f (x : D) := (x.val.face : Set Vertex)
  have he : (⋃ x, f x) = univ := by
    refine eq_univ_of_forall fun a ↦ ?_
    obtain ⟨x, hx, hm⟩ := h a
    exact mem_iUnion.mpr ⟨⟨x, hx⟩, hm⟩
  have hc := (mk_iUnion_le f).trans (Cardinal.mul_le_of_le aleph0_le_continuum hs
    (ciSup_le' fun x ↦ x.val.face.finite_toSet.countable.le_aleph0.trans aleph0_le_continuum))
  rw [he, mk_univ, show #Vertex = 2 ^ 𝔠 by rw [Vertex, mk_set, mk_real]] at hc
  exact (Cardinal.cantor _).not_ge hc

theorem not_density : ¬ Cardinals.density (Space b) ≤ 𝔠 := by
  intro h
  obtain ⟨D, hd, hs⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  refine large (D := D) (fun a ↦ ?_) hs
  rw [inter_comm]
  exact hd.inter_open_nonempty _ (open_star a) ⟨single a, self_star a⟩

theorem not_stronglyStarLindelof : ¬ StarCover.StronglyStarLindelof (Space b) := by
  intro h
  have he : ⋃₀ range (star (b := b)) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨a, ha⟩ := x.nonempty
    exact mem_sUnion.mpr ⟨_, mem_range_self a, ha⟩
  obtain ⟨A, ha, hm⟩ := h _ (by rintro _ ⟨a, rfl⟩; exact open_star a) he
  refine large (D := A) (fun a ↦ ?_) ((show A.Countable from ha).le_aleph0.trans
    aleph0_le_continuum)
  obtain ⟨c, hc, hh⟩ := StarCover.mem_star_range.mp (hm.symm.subset (mem_univ (single a)))
  have hca : c = a := Finset.mem_singleton.mp hc
  exact hca ▸ hh

end TopologyByExample.LargeFaces
