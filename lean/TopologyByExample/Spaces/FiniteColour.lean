/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Refinements

/-!
# A space of countable supports tested by colourings

A neighbourhood at a real number imposes finitely many requirements of finite
image on a countable support. One colouring suffices to reduce a countable
cover to point-finite order. A diagonal choice of support defeats any sequence
of refinements of the cover by individual real centres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.FiniteColour

/-- A colouring of the real numbers by natural numbers. -/
abbrev Colour := ℝ → ℕ

/-- The countably infinite subsets of the real numbers. -/
abbrev Support := {M : Set ℝ // M.Countable ∧ M.Infinite}

/-- Every specified colouring has finite image on the support. -/
def Good (F : Finset Colour) (M : Support) : Prop := ∀ c ∈ F, (c '' M.val).Finite

private structure Pool where
  carrier : Set ℝ
  large : ¬carrier.Countable
  point : ℝ
  mem : point ∈ carrier

private theorem thin (P : Pool) (F : Finset Colour) :
    ∃ Q : Pool, Q.carrier ⊆ P.carrier \ {P.point} ∧
      ∀ c ∈ F, ∀ x ∈ Q.carrier, c x = c Q.point := by
  let f (x : ℝ) (c : F) := c.val x
  let T (u : F → ℕ) := {x ∈ P.carrier \ {P.point} | f x = u}
  have ht : ∃ u, ¬(T u).Countable := by
    by_contra! h
    apply P.large
    apply ((countable_iUnion h).insert P.point).mono
    intro x hx
    by_cases he : x = P.point
    · exact Or.inl he
    exact Or.inr (mem_iUnion.mpr ⟨f x, ⟨hx, he⟩, rfl⟩)
  obtain ⟨u, hu⟩ := ht
  obtain ⟨y, hy⟩ := (show (T u).Infinite from fun h ↦ hu h.countable).nonempty
  exact ⟨⟨T u, hu, y, hy⟩, fun _ hx ↦ hx.1,
    fun c hc _ hx ↦ congrFun (hx.2.trans hy.2.symm) ⟨c, hc⟩⟩

/-- On one countably infinite support, infinitely many points at each stage
see only finitely many colours for all their specified colourings. -/
theorem diagonal (F : ℕ → ℝ → Finset Colour) :
    ∃ M : Support, ∀ n, {i ∈ M.val | Good (F n i) M}.Infinite := by
  classical
  choose step hs hm using thin
  let G (k : ℕ) (x : ℝ) := (Finset.range (k+1)).biUnion fun n ↦ F n x
  let start : Pool := ⟨univ, not_countable_univ, 0, trivial⟩
  let P : ℕ → Pool := Nat.rec start fun k p ↦ step p (G k p.point)
  let a (k : ℕ) := (P k).point
  have hstep (k : ℕ) : (P (k+1)).carrier ⊆ (P k).carrier \ {a k} :=
    hs (P k) (G k (a k))
  have hanti : Antitone (fun k ↦ (P k).carrier) :=
    antitone_nat_of_succ_le fun k ↦ (hstep k).trans sdiff_subset
  have hmem {k j : ℕ} (h : k < j) : a j ∈ (P (k+1)).carrier :=
    hanti (Nat.succ_le_iff.mpr h) (P j).mem
  have hne {k j : ℕ} (h : k < j) : a j ≠ a k := (hstep k (hmem h)).2
  have hi : Function.Injective a := by
    intro i j he
    rcases lt_trichotomy i j with h | h | h
    · exact (hne h he.symm).elim
    · exact h
    exact (hne h he).elim
  let M : Support := ⟨range a, countable_range _, infinite_range_of_injective hi⟩
  refine ⟨M, fun n ↦ ((Ici_infinite n).image hi.injOn).mono ?_⟩
  rintro _ ⟨k, hk, rfl⟩
  refine ⟨mem_range_self _, ?_⟩
  intro c hc
  have hg : c ∈ G k (a k) := Finset.mem_biUnion.mpr
    ⟨n, Finset.mem_range.mpr (Nat.lt_succ_of_le hk), hc⟩
  apply (((finite_Iic k).image (c ∘ a)).insert (c (a (k+1)))).subset
  rintro _ ⟨_, ⟨j, rfl⟩, rfl⟩
  rcases le_or_gt j k with h | h
  · exact Or.inr ⟨j, h, rfl⟩
  exact Or.inl (hm (P k) (G k (a k)) c hg (a j) (hmem h))

/-- The extra point has either the whole lower layer or its singleton as
smallest neighbourhood. -/
inductive Space (wide : Bool)
  /-- The extra point. -/
  | root
  /-- A point with a countable support. -/
  | dot : Support → Space wide
  /-- A point indexed by a real number. -/
  | centre : ℝ → Space wide

open Space
variable {w : Bool}

instance : Nonempty (Space w) := ⟨root⟩

instance : Nontrivial (Space w) := ⟨root, centre 0, by simp⟩

open Classical in
instance : TopologicalSpace (Space w) where
  IsOpen U := (root ∈ U → w = true → ∀ M, dot M ∈ U) ∧
    ∀ i, centre i ∈ U → ∃ F : Finset Colour, ∀ M : Support, i ∈ M.val → Good F M → dot M ∈ U
  isOpen_univ := ⟨fun _ _ _ ↦ trivial, fun _ _ ↦ ⟨∅, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨fun h hw M ↦ ⟨hu.1 h.1 hw M, hv.1 h.2 hw M⟩, fun i hi ↦ ?_⟩
    obtain ⟨F, hf⟩ := hu.2 i hi.1
    obtain ⟨G, hg⟩ := hv.2 i hi.2
    exact ⟨F ∪ G, fun M hm hc ↦ ⟨hf M hm (fun c h ↦ hc c (Finset.mem_union_left _ h)),
      hg M hm (fun c h ↦ hc c (Finset.mem_union_right _ h))⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · rintro ⟨U, hu, hr⟩ hw M
      exact mem_sUnion_of_mem ((hs U hu).1 hr hw M) hu
    rintro i ⟨U, hu, hi⟩
    obtain ⟨F, hf⟩ := (hs U hu).2 i hi
    exact ⟨F, fun M hm hc ↦ mem_sUnion_of_mem (hf M hm hc) hu⟩

private def floor : Set (Space w) := insert root (range dot)

private theorem open_floor : IsOpen (floor (w := w)) := by
  refine ⟨fun _ _ M ↦ Or.inr (mem_range_self _), ?_⟩
  rintro i (h | ⟨_, h⟩) <;> cases h

private theorem root_mem_floor : (root : Space w) ∈ floor := Or.inl rfl

private theorem open_dot (M : Support) : IsOpen ({dot M} : Set (Space w)) := by
  exact ⟨fun h ↦ (by cases h), fun _ h ↦ by cases h⟩

instance : WeaklyLocallyCompactSpace (Space true) := by
  have hc : IsCompact (floor (w := true)) := by
    refine isCompact_of_finite_subcover fun U hu hcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov root_mem_floor)
    refine ⟨{i}, fun x hx ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self _, ?_⟩⟩
    rcases hx with h | ⟨M, rfl⟩
    · exact h.symm ▸ hi
    exact (hu i).1 hi rfl M
  constructor
  rintro (_ | M | i)
  · exact ⟨_, hc, open_floor.mem_nhds root_mem_floor⟩
  · exact ⟨_, hc, open_floor.mem_nhds (Or.inr (mem_range_self _))⟩
  have ho : IsOpen (insert (centre i) (floor (w := true))) :=
    ⟨fun _ _ M ↦ Or.inr (Or.inr (mem_range_self M)),
      fun _ _ ↦ ⟨∅, fun M _ _ ↦ Or.inr (Or.inr (mem_range_self M))⟩⟩
  exact ⟨_, hc.insert _, ho.mem_nhds (Or.inl rfl)⟩

instance : T1Space (Space false) where
  t1 x := by
    apply isOpen_compl_iff.mp
    refine ⟨fun _ h ↦ (by cases h), fun i _ ↦ ?_⟩
    cases x with
    | root => exact ⟨∅, fun _ _ _ h ↦ by cases h⟩
    | centre j => exact ⟨∅, fun _ _ _ h ↦ by cases h⟩
    | dot N =>
      obtain ⟨c, hc⟩ := countable_iff_exists_injOn.mp N.property.1
      refine ⟨{c}, fun M _ hm h ↦ ?_⟩
      have he : M = N := dot.inj (show (dot M : Space false) = dot N from h)
      subst M
      exact N.property.2 (Set.Finite.of_finite_image (hm c (Finset.mem_singleton_self _)) hc)

private def spike (i : ℝ) (F : Finset Colour) : Set (Space w) :=
  {x | match x with
    | centre j => i = j
    | dot M => i ∈ M.val ∧ Good F M
    | root => False}

private theorem open_spike (i : ℝ) (F : Finset Colour) :
    IsOpen (spike (w := w) i F) :=
  ⟨fun h ↦ False.elim h, fun j h ↦ ⟨F, fun _ hj hg ↦
    ⟨(show i = j from h).symm ▸ hj, hg⟩⟩⟩

private theorem lower_refinement {U : Set (Set (Space w))}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    ∃ B : Set (Set (Space w)), (∀ v ∈ B, IsOpen v) ∧
      (∀ v ∈ B, ∃ u ∈ U, v ⊆ u) ∧ floor ⊆ ⋃₀ B ∧
      ∀ x, {v ∈ B | x ∈ v}.Finite := by
  obtain ⟨W, hw, hr⟩ := Refinements.member hc root
  let V (M : Support) := ({dot M} : Set (Space w))
  refine ⟨insert (W ∩ floor) (range V), ?_, ?_, ?_, ?_⟩
  · rintro v (rfl | ⟨M, rfl⟩)
    · exact (ho _ hw).inter open_floor
    exact open_dot M
  · rintro v (rfl | ⟨M, rfl⟩)
    · exact ⟨W, hw, inter_subset_left⟩
    obtain ⟨u, hu, hm⟩ := Refinements.member hc (dot M)
    exact ⟨u, hu, singleton_subset_iff.mpr hm⟩
  · rintro x (rfl | ⟨M, rfl⟩)
    · exact mem_sUnion_of_mem (show root ∈ W ∩ floor from ⟨hr, root_mem_floor⟩)
        (mem_insert _ _)
    exact mem_sUnion_of_mem (show dot M ∈ V M from rfl)
      (mem_insert_of_mem _ (mem_range_self _))
  · intro x
    apply ((finite_singleton {x}).insert (W ∩ floor)).subset
    rintro _ ⟨rfl | ⟨M, rfl⟩, hx⟩
    · exact Or.inl rfl
    exact Or.inr (congrArg singleton (show x = dot M from hx).symm)

private theorem extend {U : Set (Set (Space w))} (ho : ∀ u ∈ U, IsOpen u)
    (hc : ⋃₀ U = univ) {ι : Type} (V : ι → Set (Space w)) (hv : ∀ i, IsOpen (V i))
    (hr : ∀ i, ∃ u ∈ U, V i ⊆ u) (hm : ∀ i, ∃ j, centre i ∈ V j) :
    ∃ B, OpenRefinement U (B ∪ range V) ∧ ∀ x, {v ∈ B | x ∈ v}.Finite := by
  obtain ⟨B, hb, hbu, hf, hp⟩ := lower_refinement ho hc
  refine ⟨B, ⟨forall_mem_union.mpr ⟨hb, forall_mem_range.mpr hv⟩, ?_,
    forall_mem_union.mpr ⟨hbu, forall_mem_range.mpr hr⟩⟩, hp⟩
  rw [sUnion_union, sUnion_range]
  apply eq_univ_of_forall
  rintro (_ | M | i)
  · exact Or.inl (hf root_mem_floor)
  · exact Or.inl (hf (Or.inr (mem_range_self M)))
  · exact Or.inr (mem_iUnion.mpr (hm i))

/-- Choose one neighbourhood for each centre. Only countably many can
contain a given isolated point. -/
theorem metaLindelof : MetaLindelofSpace (Space w) := by
  constructor
  intro U ho hc
  choose W hw hm using fun i ↦ Refinements.member hc (centre i)
  let V (i : ℝ) := W i ∩ spike i ∅
  obtain ⟨B, hB, hp⟩ := extend ho hc V (fun i ↦ (ho _ (hw i)).inter (open_spike i _))
    (fun i ↦ ⟨_, hw i, inter_subset_left⟩) (fun i ↦ ⟨i, hm i, rfl⟩)
  refine ⟨fun _ ↦ _, fun _ ↦ hB, fun x ↦ ?_⟩
  have hx : {i | x ∈ V i}.Countable := by
    cases x with
    | root => exact countable_empty.mono fun _ h ↦ h.2
    | dot M => exact M.property.1.mono fun _ h ↦ h.2.1
    | centre j => exact (countable_singleton j).mono fun _ h ↦ h.2
  apply ((hp x).countable.union (hx.image V)).mono
  rintro _ ⟨h | ⟨i, rfl⟩, hm⟩
  · exact Or.inl ⟨h, hm⟩
  exact Or.inr ⟨i, hm, rfl⟩

/-- Add the colouring by the chosen cover member to all the constraints,
then unite neighbourhoods of the same colour. -/
theorem countablyMetacompact : CountablyMetacompactSpace (Space w) := by
  classical
  constructor
  intro U hu ho hc
  have hem (i : ℝ) : ∃ u : U, centre i ∈ u.val := by
    obtain ⟨u, h, hm⟩ := Refinements.member hc (centre i)
    exact ⟨⟨u,h⟩, hm⟩
  choose W hw using hem
  let : Encodable U := hu.toEncodable
  let e : U → ℕ := Encodable.encode
  have he : Function.Injective e := Encodable.encode_injective
  let c : Colour := e ∘ W
  let V (u : U) := u.val ∩ (⋃ i ∈ W ⁻¹' {u}, spike (w := w) i {c})
  have hv (u : U) : IsOpen (V u) :=
    (ho _ u.property).inter (isOpen_biUnion fun i _ ↦ open_spike _ _)
  have hm (i : ℝ) : centre i ∈ V (W i) :=
    ⟨hw i, mem_iUnion₂.mpr ⟨i, rfl, rfl⟩⟩
  obtain ⟨B, hB, hp⟩ := extend ho hc V hv (fun u ↦ ⟨_, u.property, inter_subset_left⟩)
    (fun i ↦ ⟨W i, hm i⟩)
  refine ⟨_, hB.isOpen, hB.cover, ?_, hB.refines⟩
  intro x
  have hx : {u | x ∈ V u}.Finite := by
    by_cases h : {u | x ∈ V u}.Nonempty
    swap
    · exact (not_nonempty_iff_eq_empty.mp h).symm ▸ finite_empty
    obtain ⟨u, hu⟩ := h
    obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp (show x ∈ V u from hu).2
    cases x with
    | root => exact False.elim hi
    | centre j =>
      apply (finite_singleton (W j)).subset
      intro v hv
      obtain ⟨k, hk, h⟩ := mem_iUnion₂.mp (show centre j ∈ V v from hv).2
      exact (show W k = v from hk).symm.trans (congrArg W (show k = j from h))
    | dot M =>
      have hfin := (show i ∈ M.val ∧ Good {c} M from hi).2 c (Finset.mem_singleton_self _)
      apply (hfin.preimage he.injOn).subset
      intro v hv
      obtain ⟨k, hk, h⟩ := mem_iUnion₂.mp (show dot M ∈ V v from hv).2
      exact ⟨k, h.1, congrArg e (show W k = v from hk)⟩
  apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
  apply ((hp x).union (hx.image V)).subset
  rintro _ ⟨⟨_, h | ⟨u, rfl⟩⟩, hm, rfl⟩
  · exact Or.inl ⟨h, hm⟩
  exact Or.inr ⟨u, hm, rfl⟩

/-- The cover by individual centres has no sequence of refinements
attaining finite order at every point. -/
theorem not_submetacompact : ¬SubmetacompactSpace (Space w) := by
  intro h
  let U := {u : Set (Space w) | IsOpen u ∧
    ∀ i j, centre i ∈ u → centre j ∈ u → i = j}
  have hw : floor ∈ U := by
    refine ⟨open_floor, ?_⟩
    rintro i j (he | ⟨_, he⟩) <;> cases he
  have hc : ⋃₀ U = univ := by
    apply eq_univ_of_forall
    rintro (_ | M | i)
    · exact mem_sUnion_of_mem root_mem_floor hw
    · exact mem_sUnion_of_mem (Or.inr (mem_range_self M)) hw
    exact mem_sUnion_of_mem (show centre i ∈ spike (w := w) i ∅ from rfl)
      ⟨open_spike _ _, fun _ _ hj hk ↦ (show i = _ from hj).symm.trans hk⟩
  obtain ⟨V, hv, hp⟩ := h.refineCover U (fun _ hu ↦ hu.1) hc
  choose W hw hm using fun n i ↦ Refinements.member (hv n).cover (centre i)
  choose F hf using fun n i ↦ ((hv n).isOpen _ (hw n i)).2 i (hm n i)
  obtain ⟨M, hM⟩ := diagonal F
  obtain ⟨n, hn⟩ := hp (dot M)
  have hi : Function.Injective (W n) := by
    intro i j he
    obtain ⟨u, hu, hs⟩ := (hv n).refines _ (hw n i)
    exact hu.2 i j (hs (hm n i)) (hs (he.symm ▸ hm n j))
  apply hM n
  exact (hn.preimage hi.injOn).subset fun i h ↦ ⟨hw n i, hf n i M h.1 h.2⟩

end TopologyByExample.FiniteColour
