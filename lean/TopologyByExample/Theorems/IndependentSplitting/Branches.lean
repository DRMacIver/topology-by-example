/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IndependentSplitting.Basic
public import TopologyByExample.Theorems.IndependentSplitting.Traces

/-!
# Node systems and traces

The covering property of a node system at a point `x` depends only on the enumerations and on the
functions `ℕ → 2` at the nodes below `x`. It is stated here in terms of traces: subsets of `ω₁`
instead of points of the space. The independent splitting principle becomes a statement about
subsets of `ω₁` and a set of codes of nodes, which can be interpreted in transitive models.

* `StationaryCovering`: the covering property for all stationary sets, in terms of traces;
* `coversAt_iff`: the comparison at a point of the space of a node system;
* `exists_nodeSystem_iff`: the independent splitting principle in terms of subsets of `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.IndependentSplitting

open OrdinalCombinatorics (OmegaOne)

/-- For each stationary set `S` there is a finite set `F` such that for each `β` the traces which
contain `β` meet `F` or hit an element of some finite subset of `S`. -/
def StationaryCovering (i : OmegaOne → OmegaOne → ℕ) (h : OmegaOne → ℕ → Prop) : Prop :=
  ∀ S : Set OmegaOne, IsStationary S → ∃ F : Finset OmegaOne, ∀ β, ∃ T : Finset OmegaOne, ↑T ⊆ S ∧
    Covers univ (· < ·) i h F T β

/-- The sets of numbers along the branch `(s, r)`, for a set `g` of codes: the number `n` belongs
to the set at `γ` if the value of the function at the node of length `γ` at `n` differs from the
value of `s` at `γ`. -/
def branchHits (g : Set (OmegaOne × Set OmegaOne × Set OmegaOne × ℕ)) (s r : Set OmegaOne)
    (γ : OmegaOne) (n : ℕ) : Prop :=
  ¬((γ, s ∩ Iio γ, r ∩ Iio γ, n) ∈ g ↔ γ ∈ s)

theorem Hits.congr_of_agree {i : OmegaOne → OmegaOne → ℕ} {h : OmegaOne → ℕ → Prop}
    {V W : Set OmegaOne} {γ : OmegaOne} (hVW : ∀ η < γ, η ∈ V ↔ η ∈ W)
    (hh : Hits (· < ·) i h V γ) : Hits (· < ·) i h W γ :=
  let ⟨η, h1, h2, h3, h4⟩ := hh
  ⟨η, (hVW η h2).mp h1, h2, h3, fun ζ hζ hr ↦ h4 ζ ((hVW ζ hr).mpr hζ) hr⟩

namespace NodeSystem

variable {N : NodeSystem} {i : OmegaOne → OmegaOne → ℕ} {γ : OmegaOne}

/-- The number `i γ η` is the least place of `η` in the enumeration of the predecessors
of `γ`. -/
def IsIndex (N : NodeSystem) (i : OmegaOne → OmegaOne → ℕ) : Prop :=
  ∀ γ, ∀ η < γ, N.enum γ (i γ η) = η ∧ ∀ n, N.enum γ n = η → i γ η ≤ n

/-- The numbers for which the value at the node of length `γ` below `x` is not the next first
coordinate of `x`. -/
def oppositeAt (x : N.Space) (γ : OmegaOne) (n : ℕ) : Prop :=
  N.data γ (fun β ↦ x.val.1 β.val) (fun β ↦ x.val.2 β.val) n ≠ x.val.1 γ

theorem mem_away_iff_of_forall (x y : N.Space) (h : ∀ η < γ, y ∉ miss x η) :
    y ∈ away x γ ↔ y.val.1 γ ≠ x.val.1 γ := by
  rw [away, mem_ofPred_eq, side_eq, ite_eq_right]
  rintro ⟨n, hn, hy⟩
  exact h _ hn hy

/-- A point which is in some set `miss x η` for `η < γ` is on the wrong side at `γ` if and only if
its trace hits `γ`. -/
theorem mem_away_iff_hits (hi : N.IsIndex i) (x y : N.Space) (h : ∃ η < γ, y ∈ miss x η) :
    y ∈ away x γ ↔ Hits (· < ·) i (oppositeAt x) {η | y ∈ miss x η} γ := by
  let P (n : ℕ) : Prop := N.enum γ n < γ ∧ y.val ∈ N.missSet x.val.1 x.val.2 (N.enum γ n)
  obtain ⟨η₀, hη₀, hy₀⟩ := h
  have hP {η : OmegaOne} (hη : η < γ) (hy : y ∈ miss x η) : P (i γ η) := by
    simp only [P, (hi γ η hη).1]
    exact ⟨hη, hy⟩
  have hex : ∃ n, P n := ⟨_, hP hη₀ hy₀⟩
  have hm := Nat.sInf_mem (s := {n | P n}) hex
  have hmin {n : ℕ} (hn : P n) : sInf {n | P n} ≤ n := Nat.sInf_le hn
  have hside : y ∈ away x γ ↔ oppositeAt x γ (sInf {n | P n}) := by
    rw [away, mem_ofPred_eq, side_eq, ite_eq_left hex]
    rfl
  rw [hside]
  constructor
  · intro h1
    have h2 : i γ (N.enum γ (sInf {n | P n})) = sInf {n | P n} :=
      le_antisymm ((hi γ _ hm.1).2 _ rfl) (hmin (hP hm.1 hm.2))
    exact ⟨_, hm.2, hm.1, h2.symm ▸ h1, fun ζ hζ hr ↦ h2.symm ▸ hmin (hP hr hζ)⟩
  · rintro ⟨η, h1, h2, h3, h4⟩
    have h5 : i γ η = sInf {n | P n} :=
      le_antisymm ((h4 _ hm.2 hm.1).trans ((hi γ _ hm.1).2 _ rfl)) (hmin (hP h2 h1))
    exact h5 ▸ h3

/-- The set of all `η` with `y ∈ miss x η` is a trace. -/
theorem isTrace_miss (hi : N.IsIndex i) (x y : N.Space) :
    IsTrace univ (· < ·) i (oppositeAt x) {η | y ∈ miss x η} :=
  ⟨subset_univ _, fun _ _ hh ↦ Or.inr ((mem_away_iff_hits hi x y
    (let ⟨η, h1, h2, _⟩ := hh; ⟨η, h2, h1⟩)).mpr hh)⟩

/-- Each trace is the set of all `η` with `y ∈ miss x η` for some point `y`, and this point is on
the wrong side only at the elements which the trace hits. -/
theorem exists_point (hi : N.IsIndex i) (x : N.Space) {W : Set OmegaOne}
    (hW : IsTrace univ (· < ·) i (oppositeAt x) W) :
    ∃ y : N.Space, (∀ γ, y ∈ miss x γ ↔ γ ∈ W) ∧
      ∀ γ, y ∈ away x γ → Hits (· < ·) i (oppositeAt x) W γ := by
  classical
  let y : N.Space := ⟨x.val.1, fun η ↦ if η ∈ W then !x.val.2 η else x.val.2 η⟩
  have haway (γ) (h : ∀ η < γ, y ∈ miss x η ↔ η ∈ W) (hy : y ∈ away x γ) :
      Hits (· < ·) i (oppositeAt x) W γ := by
    by_cases hex : ∃ η < γ, y ∈ miss x η
    · exact ((mem_away_iff_hits hi x y hex).mp hy).congr_of_agree h
    · push Not at hex
      exact ((mem_away_iff_of_forall x y hex).mp hy rfl).elim
  have hmiss (γ : OmegaOne) : y ∈ miss x γ ↔ γ ∈ W := by
    induction γ using WellFoundedLT.induction with
    | ind γ ih =>
      refine ⟨?_, fun h ↦ Or.inl ?_⟩
      · rintro (h | h)
        · by_contra hγ
          exact h (ite_eq_right hγ)
        · exact hW.mem_of_hits γ (mem_univ γ) (haway γ ih h)
      · have h1 : y.val.2 γ = !x.val.2 γ := ite_eq_left h
        rw [h1]
        exact Bool.not_ne_self _
  exact ⟨y, hmiss, fun γ ↦ haway γ fun η _ ↦ hmiss η⟩

/-- The covering property at a point in terms of traces. -/
theorem coversAt_iff (hi : N.IsIndex i) (x : N.Space) (S : Set OmegaOne) :
    CoversAt x S ↔ ∃ F : Finset OmegaOne, ∀ β, ∃ T : Finset OmegaOne, ↑T ⊆ S ∧
      Covers univ (· < ·) i (oppositeAt x) F T β := by
  refine exists_congr fun F ↦ forall_congr' fun β ↦ exists_congr fun T ↦
    and_congr_right fun _ ↦ ⟨fun h W hW hβ ↦ ?_, fun h y hy ↦ ?_⟩
  · obtain ⟨y, h1, h2⟩ := exists_point hi x hW
    exact (h y ((h1 β).mpr hβ)).imp (fun ⟨γ, h3, h4⟩ ↦ ⟨γ, h3, (h1 γ).mp h4⟩)
      fun ⟨γ, h3, h4⟩ ↦ ⟨γ, h3, h2 γ h4⟩
  · refine (h _ (isTrace_miss hi x y) hy).imp id fun ⟨γ, h3, h4⟩ ↦ ⟨γ, h3, ?_⟩
    exact (mem_away_iff_hits hi x y (let ⟨η, h5, h6, _⟩ := h4; ⟨η, h6, h5⟩)).mpr h4

/-- Every node system has an index. -/
theorem exists_isIndex (N : NodeSystem) : ∃ i, N.IsIndex i :=
  ⟨fun γ η ↦ sInf {n | N.enum γ n = η}, fun γ η hη ↦
    ⟨Nat.sInf_mem (s := {n | N.enum γ n = η}) (N.exists_enum_eq γ η hη), fun _ hn ↦
      Nat.sInf_le hn⟩⟩

theorem IsIndex.injOn (hi : N.IsIndex i) (γ : OmegaOne) : InjOn (i γ) (Iio γ) := by
  intro η hη ζ hζ h
  rw [← (hi γ η hη).1, ← (hi γ ζ hζ).1, h]

end NodeSystem

open NodeSystem

private theorem not_iff_iff_ne_decide (a : Bool) (p : Prop) [Decidable p] :
    ¬(a = true ↔ p) ↔ a ≠ decide p := by
  cases a <;> by_cases p <;> simp [*]

private theorem decide_ne_iff_not_iff (p : Prop) [Decidable p] (a : Bool) :
    decide p ≠ a ↔ ¬(p ↔ a = true) := by
  cases a <;> by_cases p <;> simp [*]

open Classical in
/-- Some node system has the covering property at all points for all stationary sets if and only if
there are injections of the countable ordinals into `ℕ` and a set of codes for which all branches
have the covering property. -/
theorem exists_nodeSystem_iff :
    (∃ N : NodeSystem, ∀ x : N.Space, ∀ S, IsStationary S → CoversAt x S) ↔
      ∃ i : OmegaOne → OmegaOne → ℕ, (∀ γ, InjOn (i γ) (Iio γ)) ∧
        ∃ g : Set (OmegaOne × Set OmegaOne × Set OmegaOne × ℕ),
          ∀ s r, StationaryCovering i (branchHits g s r) := by
  constructor
  · rintro ⟨N, hN⟩
    obtain ⟨i, hi⟩ := N.exists_isIndex
    refine ⟨i, hi.injOn, {p | N.data p.1 (fun β ↦ decide (β.val ∈ p.2.1))
      (fun β ↦ decide (β.val ∈ p.2.2.1)) p.2.2.2 = true}, fun s r S hS ↦ ?_⟩
    let x : N.Space := ⟨fun β ↦ decide (β ∈ s), fun β ↦ decide (β ∈ r)⟩
    suffices h : branchHits _ s r = oppositeAt x from h ▸ (coversAt_iff hi x S).mp (hN x S hS)
    funext γ n
    refine propext ((not_congr (iff_congr (Eq.congr_left ?_) Iff.rfl)).trans
      (not_iff_iff_ne_decide (N.data γ (fun β ↦ x.val.1 β.val) (fun β ↦ x.val.2 β.val) n) _))
    refine congrArg₂ (fun a b ↦ N.data γ a b n) (funext fun β ↦ ?_) (funext fun β ↦ ?_)
    all_goals exact decide_eq_decide.mpr (and_iff_left β.property)
  · rintro ⟨i, hi, g, hg⟩
    let e (γ : OmegaOne) (n : ℕ) : OmegaOne := if h : ∃ η < γ, i γ η = n then h.choose else γ
    have he (γ η : OmegaOne) (hη : η < γ) : e γ (i γ η) = η := by
      have h : ∃ ζ < γ, i γ ζ = i γ η := ⟨η, hη, rfl⟩
      simp only [e, dite_eq_left h]
      exact hi γ h.choose_spec.1 hη h.choose_spec.2
    let N : NodeSystem := ⟨e, fun γ η hη ↦ ⟨_, he γ η hη⟩, fun γ a b n ↦
      decide ((γ, {β | ∃ h : β < γ, a ⟨β, h⟩ = true}, {β | ∃ h : β < γ, b ⟨β, h⟩ = true}, n) ∈ g)⟩
    have hN : N.IsIndex i := fun γ η hη ↦ ⟨he γ η hη, fun n hn ↦ by
      by_cases h : ∃ ζ < γ, i γ ζ = n
      · have h1 : e γ n = h.choose := dite_eq_left h
        rw [← h.choose_spec.2, ← h1]
        exact (congrArg (i γ) (show e γ n = η from hn)).ge
      · have h1 : e γ n = γ := dite_eq_right h
        exact (hη.ne ((show e γ n = η from hn).symm.trans h1)).elim⟩
    refine ⟨N, fun x S hS ↦ (coversAt_iff hN x S).mpr ?_⟩
    suffices h : oppositeAt x = branchHits g {β | x.val.1 β = true} {β | x.val.2 β = true} from
      h ▸ hg {β | x.val.1 β = true} {β | x.val.2 β = true} S hS
    funext γ n
    have h2 (a : OmegaOne → Bool) : {β | ∃ _ : β < γ, a β = true} = {β | a β = true} ∩ Iio γ := by
      ext β
      simp only [mem_ofPred_eq, exists_prop, mem_inter_iff, mem_Iio, and_comm]
    simp only [branchHits, oppositeAt, N, h2, mem_ofPred_eq]
    exact propext (decide_ne_iff_not_iff _ _)

end TopologyByExample.IndependentSplitting
