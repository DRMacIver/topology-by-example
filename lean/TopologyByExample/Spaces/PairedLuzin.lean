/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import Mathlib.Topology.Instances.Irrational
import Mathlib.Logic.Equiv.List

/-!
# A Rothberger space failing the ω-Lindelöf property

Two copies of a Luzin set are concentrated on disjoint countable dense sets of real
parameters. Open sets containing only finitely many matched pairs form an ω-cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace
open Cardinal (continuum aleph)

namespace TopologyByExample.PairedLuzin

open CoverGames

private theorem denseSets : ∃ D : Bool → Set ℝ, (∀ b, (D b).Countable ∧ Dense (D b)) ∧
    Disjoint (D false) (D true) := by
  obtain ⟨T, ht, hc, hd⟩ := dense_irrational.exists_countable_dense_subset
  refine ⟨fun b ↦ if b then T else range (fun q : ℚ ↦ (q : ℝ)), fun b ↦ ?_, ?_⟩
  · cases b
    · exact ⟨countable_range _, Rat.denseRange_cast⟩
    · exact ⟨hc, hd⟩
  · exact disjoint_left.mpr fun _ hx hy ↦ ht hy hx

/-- Two disjoint countable dense subsets of the line. -/
noncomputable def D := denseSets.choose

/-- Each copy has anchor points and isolated points. -/
inductive Point
  /-- An anchor for one copy. -/
  | anchor (b : Bool) (x : D b)
  /-- An isolated point of that copy. -/
  | leaf (b : Bool) (x : GenericLuzinSpace)

open Point

instance : TopologicalSpace Point where
  IsOpen U := ∀ b x, anchor b x ∈ U → ∃ V : Set ℝ, IsOpen V ∧ x.val ∈ V ∧
    ∀ y : GenericLuzinSpace, y.val ∈ V → leaf b y ∈ U
  isOpen_univ _ _ _ := ⟨univ, isOpen_univ, mem_univ _, fun _ _ ↦ mem_univ _⟩
  isOpen_inter _ _ ho hp b x h := by
    obtain ⟨V, hv, hx, hf⟩ := ho b x h.1
    obtain ⟨W, hw, hy, hg⟩ := hp b x h.2
    exact ⟨V ∩ W, hv.inter hw, ⟨hx, hy⟩, fun _ h ↦ ⟨hf _ h.1, hg _ h.2⟩⟩
  isOpen_sUnion _ ho b x h := by
    obtain ⟨U, hu, hm⟩ := mem_sUnion.mp h
    obtain ⟨V, hv, hx, hf⟩ := ho _ hu b x hm
    exact ⟨V, hv, hx, fun y hy ↦ subset_sUnion_of_mem hu (hf y hy)⟩

private theorem facts (b : Bool) : (D b).Countable ∧ Dense (D b) :=
  denseSets.choose_spec.1 b

instance : Nontrivial Point := by
  obtain ⟨x, hx⟩ := (facts false).2.nonempty
  obtain ⟨y, hy⟩ := (facts true).2.nonempty
  exact ⟨_, _, show anchor false ⟨x, hx⟩ ≠ anchor true ⟨y, hy⟩ by simp⟩

/-- The labels occurring in both copies in a given subset. -/
def pair (U : Set Point) :=
  {x : GenericLuzinSpace | leaf false x ∈ U ∧ leaf true x ∈ U}

private def coords : Point → ℝ
  | anchor _ x => x.val
  | leaf _ y => y.val

/-- Every finite set has an open neighbourhood meeting both copies at only finitely many
matching isolated points. -/
theorem finite_pairs (s : Set Point) (hs : s.Finite) :
    ∃ U : Set Point, IsOpen U ∧ s ⊆ U ∧ (pair U).Finite := by
  let A (b : Bool) := (coords '' s) ∩ D b
  have ha (b : Bool) : IsClosed (A b) := ((hs.image _).inter_of_left _).isClosed
  have hd : Disjoint (A false) (A true) :=
    denseSets.choose_spec.2.mono inter_subset_right inter_subset_right
  obtain ⟨V, W, hv, hw, hV, hW, hd⟩ := normal_separation (ha false) (ha true) hd
  let O (b : Bool) := if b then W else V
  let U := s ∪ {y | ∃ b x, y = leaf b x ∧ x.val ∈ O b}
  refine ⟨U, ?_, subset_union_left, ?_⟩
  · intro b x hx
    have hm : anchor b x ∈ s := by
      rcases hx with h | ⟨i, y, h, -⟩
      · exact h
      · cases h
    have ht : x.val ∈ A b := ⟨⟨_, hm, rfl⟩, x.property⟩
    refine ⟨O b, ?_, ?_, fun y hy ↦ Or.inr ⟨b, y, rfl, hy⟩⟩
    · cases b <;> assumption
    · cases b
      · exact hV ht
      · exact hW ht
  · have hi (b : Bool) : Function.Injective (leaf b) := fun _ _ h ↦ (leaf.inj h).2
    apply ((hs.preimage (hi false).injOn).union (hs.preimage (hi true).injOn)).subset
    rintro x ⟨hx, hy⟩
    rcases hx with h | ⟨i, y, e, h⟩
    · exact Or.inl h
    rcases hy with h' | ⟨j, z, e', h'⟩
    · exact Or.inr h'
    cases e
    cases e'
    exact (disjoint_left.mp hd h h').elim

/-- There is no countable ω-subcover of the indicated cover. -/
theorem not_omegaLindelof (ch : continuum.{0} = aleph 1) :
    ¬CountableSubcover .omega Point := by
  intro h
  let U := {u : Set Point | IsOpen u ∧ (pair u).Finite}
  have hn := GenericLuzinSpace.not_countable ch
  have hu : Legal .omega U := by
    obtain ⟨u, ho, -, hf⟩ := finite_pairs _ finite_empty
    refine ⟨⟨u, ho, hf⟩, fun _ he ↦ he.1, fun _ he ↦ ?_, fun s hs ↦ ?_⟩
    · have ht : (pair univ).Finite := he.2
      have eq : pair univ = univ := eq_univ_of_forall fun _ ↦ ⟨mem_univ _, mem_univ _⟩
      exact hn (countable_univ_iff.mp (eq ▸ ht.countable))
    · obtain ⟨v, hv, hh, hf⟩ := finite_pairs s hs
      exact ⟨v, ⟨hv, hf⟩, hh⟩
  obtain ⟨V, hv, hc, hh⟩ := h.out U hu
  apply hn
  apply countable_univ_iff.mp
  apply (hc.biUnion fun u hm ↦ (hv hm).2.countable).mono
  intro x _
  obtain ⟨v, hm, he⟩ := hh {leaf false x, leaf true x} (finite_singleton _ |>.insert _)
  exact mem_iUnion₂.mpr ⟨v, hm, he (by simp), he (by simp)⟩

/-- Any open set containing all anchors misses only countably many points. -/
theorem concentrated (ch : continuum.{0} = aleph 1) (U : Set Point) (ho : IsOpen U)
    (ha : ∀ b x, anchor b x ∈ U) : Uᶜ.Countable := by
  have small (b : Bool) : {y : GenericLuzinSpace | leaf b y ∉ U}.Countable := by
    choose V hv hm hs using fun x ↦ ho b x (ha b x)
    have hd : Dense (⋃ x, V x) := (facts b).2.mono fun x hx ↦
      mem_iUnion.mpr ⟨⟨x, hx⟩, hm _⟩
    have hn := (isClosed_compl_and_isNowhereDense_compl.mpr ⟨isOpen_iUnion hv, hd⟩).2
    have hc := (GenericLuzinSpace.isLuzinSet ch).countable_inter _ hn.isMeagre
    apply (hc.preimage (Subtype.val_injective (p := fun z ↦ z ∈ genericLuzinSet))).mono
    intro y hy
    refine ⟨y.property, fun hh ↦ ?_⟩
    obtain ⟨x, hx⟩ := mem_iUnion.mp hh
    exact hy (hs x y hx)
  apply (countable_iUnion fun b ↦ (small b).image (leaf b)).mono
  rintro (⟨b, x⟩ | ⟨b, y⟩) h
  · exact (h (ha b x)).elim
  · exact mem_iUnion.mpr ⟨b, y, h, rfl⟩

/-- Use the first block of selections for the anchors and the second for the leftover set. -/
theorem rothberger (ch : continuum.{0} = aleph 1) : Wins .point .one .sequence Point := by
  classical
  let A := ⋃ b, range (anchor b)
  have hc : A.Countable := countable_iUnion fun b ↦ by
    have := (facts b).1.to_subtype
    exact countable_range _
  have hn : A.Nonempty := by
    obtain ⟨x, hx⟩ := (facts true).2.nonempty
    exact ⟨anchor true ⟨x, hx⟩, mem_iUnion.mpr ⟨true, mem_range_self _⟩⟩
  obtain ⟨a, ha⟩ := hc.exists_eq_range hn
  let e := Denumerable.eqv (ℕ × ℕ)
  have sel (U : ℕ → Set (Set Point)) (hu : ∀ n, Legal .point (U n)) :
      ∃ f : ℕ → Set Point, (∀ n, f n ∈ U n) ∧ ∀ x, ∃ n, x ∈ f n := by
    choose v hv hm using fun n (x : Point) ↦ (hu n).2.2.2 {x} ⟨x, rfl⟩
    let B := ⋃ i, v (e (0, i)) (a i)
    have ho : IsOpen B := isOpen_iUnion fun _ ↦ (hu _).2.1 _ (hv _ _)
    have hb := concentrated ch B ho (by
      intro b x
      have hmem : anchor b x ∈ A := mem_iUnion.mpr ⟨b, mem_range_self _⟩
      rw [ha] at hmem
      obtain ⟨j, he⟩ := hmem
      exact mem_iUnion.mpr ⟨j, hm _ _ (mem_singleton_iff.mpr he.symm)⟩)
    obtain ⟨r, hr⟩ := (hb.insert (a 0)).exists_eq_range (insert_nonempty _ _)
    let t (n : ℕ) := if (e.symm n).1 = 0 then a (e.symm n).2 else r (e.symm n).2
    refine ⟨fun n ↦ v n (t n), fun _ ↦ hv _ _, fun x ↦ ?_⟩
    by_cases hx : x ∈ B
    · obtain ⟨j, hj⟩ := mem_iUnion.mp hx
      exact ⟨e (0, j), by simpa [t] using hj⟩
    have hh : x ∈ range r := hr ▸ (show x ∈ insert (a 0) Bᶜ from Or.inr hx)
    obtain ⟨j, rfl⟩ := hh
    exact ⟨e (1, j), by simpa [t] using hm (e (1, j)) (r j) (mem_singleton _)⟩
  choose! f hf hh using sel
  refine ⟨fun U n ↦ {f U n}, fun U V _ he ↦ ?_, fun U hu ↦ ?_⟩
  · rw [show U = V from funext fun i ↦ he i trivial]
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf U hu n), _, rfl⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨j, hj⟩ := hh U hu x
  exact ⟨_, mem_iUnion.mpr ⟨j, rfl⟩, singleton_subset_iff.mpr hj⟩

end TopologyByExample.PairedLuzin
