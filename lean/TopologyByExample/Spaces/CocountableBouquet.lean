/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidCountableHomotopy
import all TopologyByExample.Theorems.RigidCountableHomotopy
import all TopologyByExample.Theorems.PairLoops
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.PSpaceFiniteCompacta

/-!
# A cocountable bouquet of four-point circles

An uncountable family of finite circles meets at a point. Every neighbourhood
of the common point contains all but countably many circles. This gives an
anticompact P-space admitting no injective convergent sequence, with essential
loops in every neighbourhood of that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Function Filter
noncomputable section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A P-space without injective convergent sequences has only finite compact subsets. -/
theorem PSpace.anticompact_of_noSequence [PSpace X] (h : ¬ HasNontrivialConvergentSequence X) :
    AnticompactSpace X :=
  ⟨fun _ ↦ PSpace.finite_of_isCompact_of_not_hasNontrivialConvergentSequence h⟩

/-- A compact set covered by finite neighbourhoods is finite. -/
theorem LocallyFiniteSpace.anticompact [h : LocallyFiniteSpace X] : AnticompactSpace X := by
  choose U hu hf using h.out
  constructor
  intro K hk
  obtain ⟨t, _, ht⟩ := hk.elim_nhds_subcover U fun x _ ↦ hu x
  exact (t.finite_toSet.biUnion fun x _ ↦ hf x).subset ht

namespace CocountableBouquet

/-- The two lower points in each circle are labelled by the group of order two. -/
abbrev G := Multiplicative (ZMod 2)

/-- A common upper point, and in each circle a second upper point and two lower points. -/
inductive Space
  /-- The common point. -/
  | hub
  /-- In branch i, none labels the upper point and some g labels a lower point. -/
  | mark (i : ℝ) (label : Option G)

open Space TwoTops

instance : Nontrivial Space := ⟨hub, mark 0 none, by simp⟩

/-- The indices of circles with some off-centre point outside U. -/
def omitted (U : Set Space) : Set ℝ := {i | ∃ l, mark i l ∉ U}

instance : TopologicalSpace Space where
  IsOpen U := (∀ i g, mark i (some g) ∈ U → hub ∈ U ∧ mark i none ∈ U) ∧
    (hub ∈ U → (omitted U).Countable)
  isOpen_univ := by simp [omitted]
  isOpen_inter U V hu hv := by
    refine ⟨fun i g h ↦ ?_, fun h ↦ ((hu.2 h.1).union (hv.2 h.2)).mono ?_⟩
    · obtain ⟨ha, hb⟩ := hu.1 i g h.1
      obtain ⟨ha', hb'⟩ := hv.1 i g h.2
      exact ⟨⟨ha, ha'⟩, hb, hb'⟩
    rintro i ⟨l, hl⟩
    by_cases hi : mark i l ∈ U
    · exact Or.inr ⟨l, fun h ↦ hl ⟨hi, h⟩⟩
    exact Or.inl ⟨l, hi⟩
  isOpen_sUnion S hs := by
    constructor
    · rintro i g ⟨U, hu, h⟩
      exact ⟨⟨U, hu, ((hs _ hu).1 i g h).1⟩, U, hu, ((hs _ hu).1 i g h).2⟩
    rintro ⟨U, hu, h⟩
    refine ((hs _ hu).2 h).mono ?_
    rintro i ⟨l, hl⟩
    exact ⟨l, fun h ↦ hl ⟨U, hu, h⟩⟩

/-- The exceptions to a countable intersection still involve only countably many branches. -/
theorem pSpace : PSpace Space where
  isOpen_of_isGδ s hs := by
    obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
    constructor
    · intro i g h
      have hv (n : ℕ) := (hu n).1 i g (mem_iInter.mp h n)
      exact ⟨mem_iInter.mpr fun n ↦ (hv n).1, mem_iInter.mpr fun n ↦ (hv n).2⟩
    intro h
    refine (countable_iUnion fun n ↦ (hu n).2 (mem_iInter.mp h n)).mono ?_
    rintro i ⟨l, hl⟩
    simp only [mem_iInter, not_forall] at hl
    obtain ⟨n, hn⟩ := hl
    exact mem_iUnion.mpr ⟨n, l, hn⟩

private def index : Space → ℝ
  | hub => 0
  | mark i _ => i

/-- A convergent sequence is eventually contained in a single circle. -/
theorem not_sequence : ¬ HasNontrivialConvergentSequence Space := by
  rintro ⟨f, x, hi, ht⟩
  let S := range (index ∘ f)
  let U := {v : Space | v = hub ∨ index v = index x ∨ index v ∉ S}
  have ho : IsOpen U := by
    refine ⟨fun _ _ h ↦ ⟨Or.inl rfl, ?_⟩, fun _ ↦ (countable_range (index ∘ f)).mono ?_⟩
    · simpa [U, index] using h
    rintro i ⟨l, hl⟩
    by_contra hn
    exact hl (Or.inr (Or.inr hn))
  have hx : x ∈ U := Or.inr (Or.inl rfl)
  obtain ⟨N, hn⟩ := eventually_atTop.mp (ht (ho.mem_nhds hx))
  let B := insert hub (range (mark (index x)))
  have hb : B.Finite := (finite_range _).insert _
  have hm (n : ℕ) : f (n + N) ∈ B := by
    rcases hn (n + N) (Nat.le_add_left _ _) with h | h | h
    · exact Or.inl h
    · generalize f (n + N) = v at h ⊢
      cases v with
      | hub => exact Or.inl rfl
      | mark i l => exact Or.inr ⟨l, by rw [← h]; rfl⟩
    exact (h (mem_range_self (f := index ∘ f) (n + N))).elim
  have := hb.to_subtype
  have : Finite ℕ := Finite.of_injective (fun n ↦ (⟨f (n + N), hm n⟩ : B))
    fun _ _ h ↦ Nat.add_right_cancel (hi (congrArg Subtype.val h))
  exact not_finite ℕ

private def branch (i : ℝ) : TwoTops G → Space
  | a => hub
  | b => mark i none
  | TwoTops.lower g => mark i (some g)

private def localPoint : Option G → TwoTops G
  | none => b
  | some g => lower g

open Classical in
private def collapse (i : ℝ) : Space → TwoTops G
  | hub => a
  | mark j l => if j = i then localPoint l else a

private theorem retract (i : ℝ) : LeftInverse (collapse i) (branch i) := by
  intro x
  cases x <;> simp [branch, collapse, localPoint]

private theorem continuous_branch (i : ℝ) : Continuous (branch i) :=
  continuous_def.mpr fun _ hu g hg ↦ hu.1 i g hg

private theorem continuous_collapse (i : ℝ) : Continuous (collapse i) := by
  apply continuous_def.mpr
  intro U hu
  constructor
  · intro j g h
    by_cases he : j = i
    · subst j
      have hg : lower g ∈ U := by simpa [collapse, localPoint] using h
      simpa [collapse, localPoint] using hu g hg
    have ha : a ∈ U := by simpa [collapse, he] using h
    simpa [collapse, he] using ha
  intro hh
  refine (countable_singleton i).mono ?_
  rintro j ⟨l, hl⟩
  by_contra h
  have he : j ≠ i := h
  apply hl
  simpa [collapse, he] using (show a ∈ U from hh)

/-- Each point can be joined to the common point inside its branch. -/
theorem pathConnected : PathPreconnectedSpace Space := by
  have h : PathPreconnectedSpace (TwoTops G) := TwoTops.pathConnected
  have hj (i : ℝ) (x : TwoTops G) : Joined hub (branch i x) :=
    (h.joined a x).map (continuous_branch i)
  have hh (v : Space) : Joined hub v := by
    cases v with
    | hub => exact Joined.refl _
    | mark i l =>
      cases l with
      | none => exact hj i b
      | some g => exact hj i (lower g)
  exact ⟨fun x y ↦ (hh x).symm.trans (hh y)⟩

private def other : G := Multiplicative.ofAdd 1

private theorem other_ne : other ≠ 1 := fun h ↦ one_ne_zero
  (show (1 : ZMod 2) = 0 from congrArg Multiplicative.toAdd h)

/-- Every neighbourhood of the common point contains a whole retract with essential loops. -/
theorem not_semiSimple : ¬ LocalHomotopy.SemiSimple Space := by
  intro h
  obtain ⟨V, hv, hc⟩ := h hub
  obtain ⟨U, hu, ho, hh⟩ := mem_nhds_iff.mp hv
  obtain ⟨i, hi⟩ := (ne_univ_iff_exists_notMem (omitted U)).mp
    (fun he ↦ not_countable_univ (α := ℝ) (he ▸ ho.2 hh))
  have hV (v : TwoTops G) : branch i v ∈ V := by
    apply hu
    cases v with
    | a => exact hh
    | b => exact by_contra fun h ↦ hi ⟨none, h⟩
    | lower g => exact by_contra fun h ↦ hi ⟨some g, h⟩
  have : Subsingleton (FundamentalGroup (TwoTops G) a) := by
    apply LocalHomotopy.subsingleton_of_loops
    intro p
    exact LocalHomotopy.contract_section ⟨branch i, continuous_branch i⟩
      ⟨collapse i, continuous_collapse i⟩ (retract i) a V hc p (fun _ ↦ hV _)
  obtain ⟨f, hf⟩ := TwoTops.quotient (G := G)
  exact other_ne (hf.subsingleton.elim _ _)

private abbrev base : TwoTops G := TwoTops.a

private def insertCircle (n : ℝ) : C(TwoTops G, Space) := ⟨branch n, continuous_branch n⟩

private def projectCircle (n : ℝ) : C(Space, TwoTops G) := ⟨collapse n, continuous_collapse n⟩

private theorem at_base (n : ℝ) : insertCircle n base = hub := by
  simp [insertCircle, branch, base]

private def push (n : ℝ) : FundamentalGroup (TwoTops G) base →* FundamentalGroup Space hub :=
  FundamentalGroup.mapOfEq (insertCircle n) (at_base n)

private theorem collapse_hub (n : ℝ) : projectCircle n hub = base := rfl

private def pull (n : ℝ) : FundamentalGroup Space hub →* FundamentalGroup (TwoTops G) base :=
  FundamentalGroup.mapOfEq (projectCircle n) (collapse_hub n)

private theorem pull_push (n : ℝ) (x : FundamentalGroup (TwoTops G) base) :
    pull n (push n x) = x := by
  unfold pull push
  rw [FundamentalGroup.mapOfEq_apply, FundamentalGroup.mapOfEq_apply]
  rcases x with ⟨p⟩
  refine Quotient.inductionOn p fun γ ↦ ?_
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl γ).cast (by ext t; exact (retract n (γ t)).symm) rfl⟩

private theorem pull_other {m n : ℝ} (hmn : m ≠ n) (x : FundamentalGroup (TwoTops G) base) :
    pull m (push n x) = 1 := by
  have he (v : TwoTops G) : collapse m (branch n v) = base := by
    cases v <;> simp [branch, collapse, hmn.symm, base]
  unfold pull push
  rw [FundamentalGroup.mapOfEq_apply, FundamentalGroup.mapOfEq_apply]
  rcases x with ⟨p⟩
  refine Quotient.inductionOn p fun γ ↦ ?_
  change _ = (CategoryTheory.End.of ⟦Path.refl base⟧ : FundamentalGroup (TwoTops G) base)
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl (Path.refl base)).cast (by ext t; exact (he (γ t)).symm) rfl⟩

/-- The retractions give infinitely many characters to the group of order two. -/
theorem infinite_characters : Infinite (FundamentalGroup Space hub →* Multiplicative (ZMod 2)) := by
  obtain ⟨χ, hχ⟩ := TwoTops.quotient (G := G)
  obtain ⟨x, hx⟩ := hχ other
  refine Infinite.of_injective (fun n : ℝ ↦ χ.comp (pull n)) fun n m h ↦ ?_
  by_contra hne
  have he : χ (pull n (push n x)) = χ (pull m (push n x)) :=
    DFunLike.congr_fun h (push n x)
  rw [pull_push, pull_other (Ne.symm hne), map_one, hx] at he
  exact other_ne he

/-- Characters of a finitely generated fundamental group into a finite group would be finite. -/
theorem not_fg : ¬FinitelyGeneratedFundamentalGroupSpace Space := by
  intro h
  have := h.out hub
  have := infinite_characters
  exact (not_finite_iff_infinite.mpr this) FiniteCircleEarring.finite_homs

private theorem abelianization_infinite :
    Infinite (Group.Abelianization (FundamentalGroup Space hub) →* G) := by
  have := infinite_characters
  refine Infinite.of_injective (fun f : FundamentalGroup Space hub →* G ↦
    Group.Abelianization.lift f) fun f g h ↦ ?_
  apply MonoidHom.ext
  intro x
  simpa only [Group.Abelianization.lift_apply_of] using
    DFunLike.congr_fun h (Group.Abelianization.of x)

/-- The first integral homology group cannot be finitely generated. -/
theorem not_fgHomology : ¬FinitelyGeneratedHomologySpace Space := by
  intro h
  have hfg := h.fg 1
  have heq : (SingularHomology ℤ Space 1).isModule =
      AddCommGroup.toIntModule _ := Subsingleton.elim _ _
  rw [heq] at hfg
  have := AddGroup.fg_iff_mul_fg.mp (Module.Finite.iff_addGroup_fg.mp hfg)
  have : PathPreconnectedSpace Space := pathConnected
  have : PathConnectedSpace Space := PathPreconnectedSpace.pathConnectedSpace
  have : Group.FG (Group.Abelianization (FundamentalGroup Space hub)) :=
    Group.fg_of_surjective (f := (hurewiczH1 hub).symm.toMonoidHom)
      (hurewiczH1 hub).symm.surjective
  exact (not_finite_iff_infinite.mpr abelianization_infinite) FiniteCircleEarring.finite_homs

/-- A nonzero character factors through first integral homology. -/
theorem not_trivialFirstHomology : ¬TrivialFirstHomologySpace Space := by
  intro h
  have : PathPreconnectedSpace Space := pathConnected
  have : PathConnectedSpace Space := PathPreconnectedSpace.pathConnectedSpace
  have := h.out
  have : Subsingleton (Group.Abelianization (FundamentalGroup Space hub)) :=
    (hurewiczH1 hub).injective.subsingleton
  exact (not_finite_iff_infinite.mpr abelianization_infinite) FiniteCircleEarring.finite_homs

end CocountableBouquet

end TopologyByExample
