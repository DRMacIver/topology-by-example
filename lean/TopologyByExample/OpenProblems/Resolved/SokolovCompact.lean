/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Remainder
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Resolved.SokolovTight
public import TopologyByExample.OpenProblems.Resolved.DiagonalPairs

/-!
# Compact Sokolov spaces with small point-finite families in `C_p(X)`

V. V. Tkachuk asked whether a compact Sokolov space `X` is metrizable if every point-finite family
of nonempty open subsets of `C_p(X)` is countable. We prove that the answer is positive under the
P-ideal alternative for stationary subsets of `ω₁`, a principle of A. Dow and F. D. Tall which
follows from the P-ideal dichotomy.

A compact Sokolov space is countably tight, and the closures of its countable sets are second
countable. If it is not metrizable, there are pairs `(y α, z α)`, `α < ω₁`, of distinct points
such that along every uncountable set of indices the pairs accumulate at the diagonal. The
countable sets of indices along which the pairs converge to the diagonal form a P-ideal. If all
countable subsets of an uncountable set `E` belong to it, then the open sets of all `f ∈ C_p(X)`
with `f (y α) < 0` and `f (z α) > 1`, `α ∈ E`, form an uncountable point-finite family. The other
alternative, an uncountable set of indices with only finite subsets in the ideal, contradicts the
choice of the pairs.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Order Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SokolovCompact

open CompactHausdorff QagtPartQ2 DiagonalPairs TightReflection

variable {X : Type} [TopologicalSpace X]

/-- The functions which are negative at the first point of a pair and larger than `1` at the
second. -/
def gap (q : X × X) : Set (CpSpace X) := {f | f.val q.1 < 0 ∧ 1 < f.val q.2}

theorem isOpen_gap (q : X × X) : IsOpen (gap q) := by
  have h (x : X) : Continuous fun f : CpSpace X ↦ f.val x :=
    (continuous_apply x).comp continuous_subtypeVal
  exact (isOpen_lt (h _) continuous_const).inter (isOpen_lt continuous_const (h _))

theorem gap_nonempty [CompactSpace X] [T2Space X] {q : X × X} (hq : q.1 ≠ q.2) :
    (gap q).Nonempty := by
  obtain ⟨f, h₀, h₁, -⟩ := exists_continuous_zero_one_of_isClosed (isClosed_singleton (x := q.1))
    (isClosed_singleton (x := q.2)) (disjoint_singleton.2 hq)
  have h₀ : f q.1 = 0 := h₀ rfl
  have h₁ : f q.2 = 1 := h₁ rfl
  refine ⟨⟨fun x ↦ 3 * f x - 1, by fun_prop⟩, ?_, ?_⟩
  · change 3 * f q.1 - 1 < 0
    rw [h₀]
    norm_num
  · change 1 < 3 * f q.2 - 1
    rw [h₁]
    norm_num

/-- If pairs of distinct points converge to the diagonal along every countable set of indices in an
uncountable set, then `C_p(X)` has an uncountable point-finite family of nonempty open sets. -/
theorem countable_of_converges [CompactSpace X] [T2Space X]
    (hcp : ∀ 𝒰 : Set (Set (CpSpace X)), (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) →
      (∀ f : CpSpace X, {U ∈ 𝒰 | f ∈ U}.Finite) → 𝒰.Countable)
    {I : Type} (p : I → X × X) (hp : ∀ α, (p α).1 ≠ (p α).2) {E : Set I}
    (hE : ∀ A ⊆ E, A.Countable → Converges p A) : E.Countable := by
  have hfin (f : CpSpace X) : {α ∈ E | f ∈ gap (p α)}.Finite := by
    by_contra hinf
    obtain ⟨A, hA, hAc, hAi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
    have hO : IsOpen {q : X × X | f.val q.2 < f.val q.1 + 1} :=
      isOpen_lt (f.property.comp continuous_snd) ((f.property.comp continuous_fst).add_const 1)
    refine hAi ((hE A (hA.trans (sep_subset _ _)) hAc _ hO ?_).subset fun α hα ↦ ⟨hα, fun h ↦ ?_⟩)
    · rintro ⟨x, y⟩ (rfl : x = y)
      exact lt_add_one (f.val x)
    · have h₁ : f.val (p α).1 < 0 := (hA hα).2.1
      have h₂ : 1 < f.val (p α).2 := (hA hα).2.2
      have h₃ : f.val (p α).2 < f.val (p α).1 + 1 := h
      linarith
  have hc := hcp ((fun α ↦ gap (p α)) '' E) (by
    rintro _ ⟨α, -, rfl⟩
    exact ⟨isOpen_gap _, gap_nonempty (hp α)⟩) fun f ↦ by
      refine ((hfin f).image fun α ↦ gap (p α)).subset ?_
      rintro _ ⟨⟨α, hα, rfl⟩, hf⟩
      exact ⟨α, ⟨hα, hf⟩, rfl⟩
  have hfib : ∀ U ∈ (fun α ↦ gap (p α)) '' E, {α ∈ E | gap (p α) = U}.Countable := by
    rintro _ ⟨α, -, rfl⟩
    obtain ⟨f, hf⟩ := gap_nonempty (hp α)
    have hsub : {β ∈ E | gap (p β) = gap (p α)} ⊆ {β ∈ E | f ∈ gap (p β)} :=
      fun β hβ ↦ ⟨hβ.1, by rw [hβ.2]; exact hf⟩
    exact ((hfin f).subset hsub).countable
  have hsub : E ⊆ ⋃ U ∈ (fun α ↦ gap (p α)) '' E, {α ∈ E | gap (p α) = U} :=
    fun α hα ↦ mem_iUnion₂.2 ⟨_, ⟨α, hα, rfl⟩, hα, rfl⟩
  exact (hc.biUnion hfib).mono hsub

/-- The two standard copies of the first uncountable ordinal are isomorphic. -/
theorem nonempty_orderIso : Nonempty (OrdinalCombinatorics.OmegaOne ≃o OmegaOne) := by
  have key : ∀ {a b : Ordinal.{0}}, a = b → Nonempty (a.ToType ≃o b.ToType) := by
    rintro a _ rfl
    exact ⟨.refl _⟩
  obtain ⟨f⟩ := key (a := Ordinal.omega ((0 : ℕ) + 1)) (b := Ordinal.omega 1) (by simp)
  exact ⟨f⟩

/-- **Metrizability of compact Sokolov spaces.** Under the P-ideal alternative for stationary
subsets of `ω₁`, a compact Sokolov space `X` is metrizable if every point-finite family of nonempty
open subsets of `C_p(X)` is countable. -/
theorem metrizable_of_p22 (hP : P22) :
    TkachukSokolovCompactCpPointFiniteOpenCountableMetrizable := by
  intro X _ _ _ hS hcp
  by_contra hX
  have := countablyTightSpace hS
  have hmon (D : Set X) (hD : D.Countable) : SecondCountableTopology (closure D) :=
    secondCountable_closure hS hD
  obtain ⟨p, hp, hpD⟩ := exists_pairs hmon fun h ↦ hX inferInstance
  obtain ⟨g⟩ := nonempty_orderIso
  -- stationary sets are uncountable
  have hunc (S : Set Idx) (hS : IsStationary S) : ¬(g '' S).Countable := by
    intro hc
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hc
    obtain ⟨β, hβ, hbβ⟩ := hS (isClub_Ioi (g.symm b))
    exact ((g.symm_apply_lt).1 hbβ).not_ge (hb ⟨β, hβ, rfl⟩)
  rcases hP univ IsStationary.univ {A | A.Countable ∧ Converges (p ∘ g) A}
    (fun A hA ↦ ⟨subset_univ _, hA.1⟩)
    (fun A _ hA ↦ ⟨hA.countable, fun O _ _ ↦ hA.subset (sep_subset _ _)⟩)
    (fun A hA B hB ↦ ⟨hA.1.mono hB, fun O hO hd ↦
      (hA.2 O hO hd).subset fun α hα ↦ ⟨hB hα.1, hα.2⟩⟩)
    (fun A hA B hB ↦ ⟨hA.1.union hB.1, fun O hO hd ↦
      ((hA.2 O hO hd).union (hB.2 O hO hd)).subset fun α hα ↦
        hα.1.imp (fun h ↦ ⟨h, hα.2⟩) fun h ↦ ⟨h, hα.2⟩⟩)
    (fun A hA ↦ by
      obtain ⟨B, hB, hBc, h⟩ :=
        converges_directed hmon (p ∘ g) A (fun n ↦ (hA n).1) fun n ↦ (hA n).2
      exact ⟨B, ⟨(countable_iUnion fun n ↦ (hA n).1).mono hB, hBc⟩, h⟩) with
    ⟨E, -, hE, h⟩ | ⟨D, -, hD, h⟩
  · exact hunc E hE ((countable_of_converges hcp (p ∘ g) (fun α ↦ hp _)
      fun A hA hAc ↦ (h A hA hAc).2).image g)
  · obtain ⟨A, hA, hAc, hAi, hconv⟩ := exists_infinite_converges hmon (p ∘ g)
      (fun α ↦ hp _) (E := D) (by rw [image_comp]; exact hpD _ (hunc D hD))
    exact hAi (h A hA ⟨hAc, hconv⟩)

/-- **TBE-OP-3450, consistency of a positive answer.** In the model of the hypotheses, compact
Sokolov spaces `X` such that all point-finite families of nonempty open subsets of `C_p(X)` are
countable are metrizable. -/
theorem op3450_of_p22 : (TreeArithmetic ∧ P22 ∧ SmallPPI ∧ HigherDiamond) →
    TkachukSokolovCompactCpPointFiniteOpenCountableMetrizable :=
  fun h ↦ metrizable_of_p22 h.2.1

end TopologyByExample.OpenProblems.Resolved.SokolovCompact
