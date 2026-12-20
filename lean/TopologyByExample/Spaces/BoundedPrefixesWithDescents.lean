/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundedPrefixes
import all TopologyByExample.Spaces.BoundedPrefixes

/-!
# Bounded prefixes with descents

Retain only those isolated points whose sequence of bounds drops at least
once. Such a point lies outside all basic neighbourhoods of sufficiently
large length. The obstruction to metacompactness survives because it involves
only a uniformly bounded set of coordinates of a single isolated point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function TopologicalSpace

namespace TopologyByExample.PrefixDescents

open BoundedPrefixes BoundedPrefixes.Space

/-- Keep every branch, and the isolated points whose bounds have a descent. -/
def carrier : Set BoundedPrefixes.Space := {p | match p with
  | branch _ => True
  | dot b _ => ∃ k, b (k + 1) < b k}

/-- The subspace of bounded prefixes with descents. -/
abbrev Space := ↥carrier

private def point (x : Branch) : Space := ⟨branch x, trivial⟩

instance : Nontrivial Space := by
  obtain ⟨a, ha⟩ := exists_gt (⊥ : OmegaOne)
  refine ⟨point ⊥, point (fun _ ↦ a), fun he ↦ ha.ne ?_⟩
  exact congrFun (branch.inj (congrArg Subtype.val he)) 0

/-- Only isolated points were removed. -/
theorem closed : IsClosed carrier :=
  isOpen_compl_iff.mp fun _ h ↦ (h trivial).elim

private def cut (v : Set BoundedPrefixes.Space) : Set Space := Subtype.val ⁻¹' v

private def extend (U : Set (Set Space)) :=
  {v : Set BoundedPrefixes.Space | IsOpen v ∧ ∃ u ∈ U, cut v ⊆ u}

private theorem cover {U : Set (Set Space)} (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    ⋃₀ extend U = univ := by
  apply eq_univ_of_forall
  intro x
  by_cases h : x ∈ carrier
  · obtain ⟨u, hu, hx⟩ := Refinements.member hc ⟨x, h⟩
    obtain ⟨v, hv, rfl⟩ := isOpen_induced_iff.mp (ho u hu)
    exact mem_sUnion.mpr ⟨v, ⟨hv, _, hu, Subset.rfl⟩, hx⟩
  obtain ⟨u, hu, _⟩ := Refinements.member hc (point ⊥)
  exact mem_sUnion.mpr ⟨carrierᶜ, ⟨closed.isOpen_compl, u, hu,
    fun y hy ↦ (hy y.property).elim⟩, h⟩

private theorem restrict {U : Set (Set Space)} {V : Set (Set BoundedPrefixes.Space)}
    (h : OpenRefinement (extend U) V) : OpenRefinement U (cut '' V) := by
  constructor
  · rintro _ ⟨v, hv, rfl⟩
    exact (h.isOpen v hv).preimage continuous_subtypeVal
  · apply eq_univ_of_forall
    intro x
    obtain ⟨v, hv, hx⟩ := Refinements.member h.cover x.val
    exact mem_sUnion.mpr ⟨cut v, mem_image_of_mem _ hv, hx⟩
  rintro _ ⟨v, hv, rfl⟩
  obtain ⟨w, ⟨_, u, hu, hs⟩, ht⟩ := h.refines _ hv
  exact ⟨u, hu, (preimage_mono ht).trans hs⟩

/-- Locally countable open refinements restrict to closed subspaces. -/
theorem para : ParaLindelofSpace Space := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hf⟩ := paraLindelof.refineCover (extend U) (fun _ h ↦ h.1) (cover ho hc)
  refine ⟨fun n ↦ cut '' V n, fun n ↦ restrict (hv n), fun x ↦ ?_⟩
  obtain ⟨t, ht, h⟩ := hf x.val
  refine ⟨cut t, continuous_subtypeVal.continuousAt.preimage_mem_nhds ht,
    (h.image cut).mono ?_⟩
  rintro _ ⟨⟨v, h, rfl⟩, y, hy, hy'⟩
  exact ⟨v, ⟨h, y.val, hy, hy'⟩, rfl⟩

private theorem misses {x b : Branch} {t : Colour → ℕ} {k n : ℕ}
    {F : Finset Colour} (hb : b (k + 1) < b k) (hn : k + 1 < n) :
    dot b t ∉ basic x n F :=
  fun h ↦ hb.not_ge ((h.1.2 k hn).trans (h.1.1 _ hn))

private theorem closed_point (p : Space) : IsClosed ({p.val} : Set BoundedPrefixes.Space) := by
  rw [← isOpen_compl_iff]
  intro x hx
  rcases p with ⟨y | ⟨b, t⟩, hp⟩
  · have h : ∃ i, x i ≠ y i := by
      by_contra! he
      exact hx (congrArg branch (funext he))
    obtain ⟨i, hi⟩ := h
    refine ⟨i + 1, ∅, by simp [Valid], ?_⟩
    rintro z hz (he : z = branch y)
    subst z
    exact hi (hz i (Nat.lt_succ_self _))
  obtain ⟨k, hk⟩ := hp
  refine ⟨k + 2, ∅, by simp [Valid], ?_⟩
  rintro z hz (he : z = dot b t)
  subst z
  exact misses hk (Nat.lt_succ_self _) hz

instance : T1Space Space where
  t1 p := by
    have he : ({p} : Set Space) = cut {p.val} := by ext; exact Subtype.ext_iff
    rw [he]
    exact (closed_point p).preimage continuous_subtypeVal

private theorem clopen_test {x : Branch} {n : ℕ} {F : Finset Colour} (h : Valid x n F) :
    ∃ G, F ⊆ G ∧ IsClopen (basic x n G) := by
  classical
  let c : Colour := fun y ↦ if Agree n x y then 1 else 0
  have hc : c x = 1 := ite_eq_left (show Agree n x x from fun _ _ ↦ rfl)
  have hv : Valid x n (insert c F) := by
    intro y hy a ha
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact (ite_eq_left hy).trans hc.symm
    exact h _ hy a ha
  refine ⟨_, Finset.subset_insert _ _, isOpen_compl_iff.mp ?_, isOpen_basic hv⟩
  intro y hy
  have hn : ¬Agree n x y := hy
  have he : c y = 0 := ite_eq_right hn
  refine ⟨n, {c}, ?_, ?_⟩
  · intro z hz a ha
    obtain rfl := Finset.mem_singleton.mp ha
    exact (ite_eq_right (show ¬Agree n x z from fun h ↦ hn (h.trans hz.symm))).trans he.symm
  rintro (z | ⟨b, t⟩) hz hw
  · exact hn (Agree.trans hw (Agree.symm hz))
  exact Nat.zero_ne_one (he.symm.trans ((hz.2 c (Finset.mem_singleton_self _)).symm.trans
    ((hw.2 c (Finset.mem_insert_self ..)).trans hc)))

instance : ZeroDimensionalSpace Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  rintro ⟨x | ⟨b, t⟩, hp⟩ U hx hu
  · obtain ⟨v, hv, rfl⟩ := isOpen_induced_iff.mp hu
    obtain ⟨n, F, h, hs⟩ := hv x hx
    obtain ⟨G, hg, hc⟩ := clopen_test h
    exact ⟨_, hc.preimage continuous_subtypeVal, self_mem x n G,
      preimage_mono ((basic_mono le_rfl hg).trans hs)⟩
  have h : IsClopen ({dot b t} : Set BoundedPrefixes.Space) :=
    ⟨closed_point ⟨_, hp⟩, isOpen_dot _ _⟩
  refine ⟨_, h.preimage continuous_subtypeVal, rfl, fun y hy ↦ ?_⟩
  exact (Subtype.ext (show y.val = dot b t from hy) : y = ⟨_, hp⟩).symm ▸ hx

/-- Increasing the minimum prefix length gives order one at branches and
eventually order one at each remaining isolated point. -/
theorem subpara : SubparacompactSpace Space := by
  constructor
  intro U ho hc
  have he := cover ho hc
  obtain ⟨s⟩ := select (U := extend U) (fun _ h ↦ h.1) he
  let l (m : ℕ) (x : Branch) := max (s.n x) m
  let W (m : ℕ) (x : Branch) := basic x (l m x) (s.F x)
  have valid (m : ℕ) (x : Branch) : Valid x (l m x) (s.F x) :=
    fun y hy ↦ s.valid x y (hy.mono (le_max_left _ _))
  have eq (m : ℕ) (x y : Branch) (h : branch y ∈ W m x) : W m y = W m x := by
    have ha : Agree (l m x) x y := h
    obtain ⟨hn, _, hf⟩ := s.stable x y (ha.mono (le_max_left _ _))
    have hl : l m y = l m x := by simp [l, hn]
    unfold W
    rw [hl, hf]
    exact Subset.antisymm ((valid m x).subset ha) (((valid m x).move ha).subset ha.symm)
  refine ⟨fun m ↦ cut '' fill (W m), fun m ↦ restrict ?_, ?_⟩
  · refine fill_refines he (fun x ↦ isOpen_basic (valid m x))
      (fun x ↦ ⟨x, self_mem _ _ _⟩) (fun x ↦ ⟨_, (s.j x).property, ?_⟩)
    exact (basic_mono (le_max_left _ _) (Finset.Subset.refl _)).trans (s.sub x)
  intro p
  suffices h : ∃ m, {v ∈ fill (W m) | p.val ∈ v}.Subsingleton by
    obtain ⟨m, hm⟩ := h
    refine ⟨m, (hm.image cut).anti ?_⟩
    rintro _ ⟨⟨v, hv, rfl⟩, hp⟩
    exact ⟨v, ⟨hv, hp⟩, rfl⟩
  rcases p with ⟨x | ⟨b, t⟩, hp⟩
  · refine ⟨0, (subsingleton_singleton (a := W 0 x)).anti ?_⟩
    rintro _ ⟨⟨y, rfl⟩ | ⟨p, hp, rfl⟩, hx⟩
    · exact (eq 0 y x hx).symm
    obtain rfl : p = branch x := (show branch x = p from hx).symm
    exact (hp (mem_iUnion.mpr ⟨x, self_mem _ _ _⟩)).elim
  obtain ⟨k, hk⟩ := hp
  refine ⟨k + 2, (subsingleton_singleton (a := {dot b t})).anti ?_⟩
  rintro _ ⟨⟨y, rfl⟩ | ⟨p, _, rfl⟩, hx⟩
  · exact (misses hk (lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)) hx).elim
  exact congrArg singleton (show dot b t = p from hx).symm

/-- A single additional colour synchronizes the lengths of all the fits,
so the bounds can be changed beyond the common length. -/
private theorem common (d : Branch → ℕ) (hd : ∀ x, 0 < d x) (F : Branch → Finset Colour) :
    ∃ (x : ℕ → Branch) (p : Space), Injective (fun i ↦ x i 0) ∧
      ∀ i, p.val ∈ basic (x i) (d (x i)) (F (x i)) := by
  classical
  obtain ⟨x, b, t, hi, ht⟩ := common_dot d hd (fun y ↦ insert d (F y))
  obtain ⟨a, ha⟩ := exists_gt (⊥ : OmegaOne)
  let n := t d
  let b' : Branch := fun k ↦ if k < n then b k else if k = n then a else ⊥
  have hb : dot b' t ∈ carrier := ⟨n, by simp [b', ha]⟩
  refine ⟨x, ⟨dot b' t, hb⟩, hi, fun i ↦ ?_⟩
  have hn : n = d (x i) := (ht i).2 d (Finset.mem_insert_self ..)
  refine ⟨⟨?_, ?_⟩, fun c h ↦ (ht i).2 c (Finset.mem_insert_of_mem h)⟩
  · intro k hk
    exact (ht i).1.1 k hk |>.trans_eq (ite_eq_left (show k < n by omega)).symm
  intro k hk
  exact (ite_eq_left (show k < n by omega)).trans_le ((ht i).1.2 k hk)

/-- No point-finite open refinement separates the first coordinates. -/
theorem not_metacompact : ¬MetacompactSpace Space := by
  intro h
  let U := {v : Set Space | IsOpen v ∧ ∀ x y, point x ∈ v → point y ∈ v → x 0 = y 0}
  have hc : ⋃₀ U = univ := by
    apply eq_univ_of_forall
    rintro ⟨x | ⟨b, t⟩, _⟩
    · refine mem_sUnion.mpr ⟨cut (basic x 1 ∅), ⟨(isOpen_basic (by simp [Valid])).preimage
        continuous_subtypeVal, ?_⟩, self_mem x 1 ∅⟩
      intro y z hy hz
      exact (hy 0 (by decide)).symm.trans (hz 0 (by decide))
    exact mem_sUnion.mpr ⟨cut {dot b t}, ⟨(isOpen_dot b t).preimage continuous_subtypeVal,
      fun _ _ hy ↦ by simp [cut, point] at hy⟩, rfl⟩
  obtain ⟨V, hv, hc', hf, hr⟩ := h.pointFinite_refinement U (fun _ hu ↦ hu.1) hc
  choose W hw hw' using fun x ↦ Refinements.member hc' (point x)
  have aux (x : Branch) : ∃ n F, cut (basic x n F) ⊆ W x := by
    obtain ⟨w, ho, he⟩ := isOpen_induced_iff.mp (hv _ (hw x))
    have hm : point x ∈ cut w := by rw [cut, he]; exact hw' x
    obtain ⟨n, F, _, hs⟩ := ho x hm
    exact ⟨n, F, he ▸ preimage_mono hs⟩
  choose n F hs using aux
  obtain ⟨x, p, hi, ht⟩ := common (fun x ↦ n x + 1) (fun _ ↦ Nat.succ_pos _) F
  let f : ℕ → V := fun i ↦ ⟨W (x i), hw _⟩
  have inj : Injective f := by
    intro i j hij
    obtain ⟨_, hu, hsub⟩ := hr _ (hw (x i))
    have he : W (x i) = W (x j) := congrArg Subtype.val hij
    exact hi (hu.2 _ _ (hsub (hw' _)) (hsub (he.symm ▸ hw' (x j))))
  apply (infinite_range_of_injective inj)
  apply (hf p).subset
  rintro _ ⟨i, rfl⟩
  exact hs _ (basic_mono (Nat.le_succ _) (Finset.Subset.refl _) (ht i))

end TopologyByExample.PrefixDescents
