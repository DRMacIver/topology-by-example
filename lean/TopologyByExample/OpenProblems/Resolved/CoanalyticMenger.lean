/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.MichaelConcentration
import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# A co-analytic Menger space that is not σ-compact

Let `L` be a Luzin subset of a compact metrizable space `Y` without isolated points and let `D` be a
countable dense subset of `Y`. In the Alexandroff duplicate of `Y` consider the closed subspace `K`
formed by the inner copy of `Y` and the outer copy of `L`. The points of `K` that are outer or
belong to the inner copy of `D` form a Menger space, because the inner copy of `D` is countable and
each of its neighbourhoods contains all but countably many points. The space is not σ-compact, and
its complement in `K` is the inner copy of `Y \ D`, which is a `Gδ` subset of a compact metrizable
space. So a co-analytic Menger space need not be σ-compact under the continuum hypothesis.

A co-analytic Menger set of reals that is not σ-compact exists in the constructible universe:
A. W. Miller and D. H. Fremlin, *On some properties of Hurewicz, Menger, and Rothberger*,
Fund. Math. 129 (1988), 17–33.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal TopologicalSpace
open TopologyByExample TopologyByExample.AlexandroffDuplicate TopologyByExample.SelectionPrinciples

namespace TopologyByExample.OpenProblems.Resolved.CoanalyticMenger

/-- A space with a countable subset all of whose neighbourhoods have countable complement is a
Menger space. -/
theorem menger_of_concentrated {X : Type*} [TopologicalSpace X] {A : Set X} (hA : A.Countable)
    (hne : A.Nonempty) (h : ∀ W, IsOpen W → A ⊆ W → Wᶜ.Countable) : IsMengerSpace X := by
  intro 𝒰 h𝒰
  obtain ⟨d, rfl⟩ := hA.exists_eq_range hne
  have : Nonempty X := ⟨d 0⟩
  choose U hU hxU using fun n (x : X) ↦ (h𝒰 n).covers x
  obtain ⟨e, he⟩ := Set.countable_iff_exists_subset_range.mp (h (⋃ n, U (2 * n) (d n))
    (isOpen_iUnion fun n ↦ (h𝒰 _).isOpen _ (hU _ _)) (range_subset_iff.mpr fun n ↦
      mem_iUnion.mpr ⟨n, hxU _ _⟩))
  let p (n : ℕ) : X := if Even n then d (n / 2) else e (n / 2)
  have hsub : ⋃ n, {U n (p n)} ⊆ ⋃ n, 𝒰 n :=
    iUnion_mono fun n ↦ singleton_subset_iff.mpr (hU n (p n))
  refine ⟨fun n ↦ {U n (p n)}, fun n ↦ ⟨finite_singleton _, singleton_subset_iff.mpr (hU _ _)⟩,
    ⟨⟨_, mem_iUnion.mpr ⟨0, rfl⟩⟩, fun x ↦ ?_, fun hu ↦ ?_⟩, fun V hV ↦ ?_⟩
  · by_cases hx : x ∈ ⋃ n, U (2 * n) (d n)
    · obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      refine ⟨_, mem_iUnion.mpr ⟨2 * n, rfl⟩, ?_⟩
      simpa [p] using hn
    · obtain ⟨n, rfl⟩ := he hx
      refine ⟨_, mem_iUnion.mpr ⟨2 * n + 1, rfl⟩, ?_⟩
      have h1 : p (2 * n + 1) = e n := by
        simp only [p, ite_eq_right (Nat.not_even_two_mul_add_one n)]
        congr 1
        lia
      exact h1 ▸ hxU (2 * n + 1) (e n)
  · obtain ⟨n, hn⟩ := mem_iUnion.mp (hsub hu)
    exact (h𝒰 n).toIsCover.not_univ hn
  · obtain ⟨n, hn⟩ := mem_iUnion.mp (hsub hV)
    exact (h𝒰 n).isOpen V hn

variable {Y : Type} [TopologicalSpace Y]

/-- The closed subspace of the duplicate formed by the inner points and the outer points over
`L`. -/
abbrev Compactum (L : Set Y) : Type := {p : AlexandroffDuplicate Y // ∀ y ∉ L, p ≠ outer y}

/-- The points that are outer or lie over `D`. -/
abbrev Sub (D L : Set Y) : Type := {k : Compactum L // ∀ y ∉ D, k.val ≠ inner y}

variable {D L : Set Y}

/-- The subspace of inner points and outer points over `L` is closed. -/
theorem isClosed_compactum : IsClosed {p : AlexandroffDuplicate Y | ∀ y ∉ L, p ≠ outer y} := by
  simp only [ofPred_forall]
  exact isClosed_iInter fun y ↦ isClosed_iInter fun _ ↦ (isOpen_singleton_outer y).isClosed_compl

/-- The closed subspace is compact if the base is. -/
instance compactSpace_compactum [CompactSpace Y] [T1Space Y] : CompactSpace (Compactum L) :=
  isCompact_iff_compactSpace.mp isClosed_compactum.isCompact

/-- The inner point over `y`. -/
def innerPoint (L : Set Y) (y : Y) : Compactum L := ⟨inner y, fun _ _ ↦ inner_ne_outer _ _⟩

/-- The inner copy of the base is embedded continuously. -/
theorem continuous_innerPoint : Continuous (innerPoint L) :=
  continuous_inner.subtype_mk _

/-- The inner point over a member of `D`. -/
def innerSub (L : Set Y) (d : D) : Sub D L :=
  ⟨innerPoint L d, fun _ hy h ↦ hy (inner_inj.mp h ▸ d.property)⟩

/-- The outer point over a member of `L`. -/
def outerSub (D : Set Y) (l : L) : Sub D L :=
  ⟨⟨outer l, fun _ hy h ↦ hy (outer_inj.mp h ▸ l.property)⟩, fun _ _ ↦ outer_ne_inner _ _⟩

omit [TopologicalSpace Y] in
/-- Every point is an inner point over `D` or an outer point over `L`. -/
theorem cases (x : Sub D L) : (∃ d, x = innerSub L d) ∨ ∃ l, x = outerSub D l := by
  obtain ⟨⟨p, hp⟩, hx⟩ := x
  induction p using AlexandroffDuplicate.induction with
  | inner y =>
    by_cases hy : y ∈ D
    · exact Or.inl ⟨⟨y, hy⟩, rfl⟩
    · exact absurd rfl (hx y hy)
  | outer y =>
    by_cases hy : y ∈ L
    · exact Or.inr ⟨⟨y, hy⟩, rfl⟩
    · exact absurd rfl (hp y hy)

/-- The subspace is Menger if `L` is concentrated on the countable set `D`. -/
theorem menger [T1Space Y] (hD : D.Countable) (hne : D.Nonempty)
    (h : MichaelModification.Concentrated D L) : IsMengerSpace (Sub D L) := by
  have := hD.to_subtype
  have := hne.to_subtype
  refine menger_of_concentrated (countable_range (innerSub (D := D) L)) (range_nonempty _)
    fun W hW hDW ↦ ?_
  obtain ⟨W', hW', rfl⟩ := isOpen_induced_iff.mp hW
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hW'
  have h1 (d : D) : ∃ O, IsOpen O ∧ d.val ∈ O ∧ ∀ l ∈ O, l ≠ d → outer l ∈ V := by
    obtain ⟨O, hO, h⟩ := mem_nhds_inner_iff.mp
      (hV.mem_nhds (show inner d.val ∈ V from hDW (mem_range_self d)))
    obtain ⟨O', hO', ho, hd⟩ := mem_nhds_iff.mp hO
    exact ⟨O', ho, hd, fun l hl hne ↦ h _ (hO' hl) fun h ↦ hne (outer_inj.mp h)⟩
  choose O hO hdO hOW using h1
  have h2 := (h (⋃ d, O d) (isOpen_iUnion hO) fun d hd ↦ mem_iUnion.mpr ⟨⟨d, hd⟩, hdO _⟩).union hD
  refine ((h2.preimage Subtype.val_injective).image (outerSub (L := L) D)).mono fun x hx ↦ ?_
  obtain ⟨d, rfl⟩ | ⟨l, rfl⟩ := cases x
  · exact absurd (hDW (mem_range_self d)) hx
  refine mem_image_of_mem _ (or_iff_not_imp_right.mpr fun hl ↦ ⟨l.property, fun hlO ↦ ?_⟩)
  obtain ⟨d, hd⟩ := mem_iUnion.mp hlO
  exact hx (hOW d l hd fun h ↦ hl (h ▸ d.property))

/-- If `L` is uncountable, then the subspace is not σ-compact. -/
theorem not_sigmaCompact [T2Space Y] [SecondCountableTopology Y] (hD : D.Countable)
    (hL : ¬ L.Countable) : ¬ SigmaCompactSpace (Sub D L) := by
  intro hs
  let M (n : ℕ) : Set Y := {y | ∃ h : y ∈ L, outerSub D ⟨y, h⟩ ∈ compactCovering (Sub D L) n}
  have hM (n) : (M n \ D).Countable := by
    have hC : IsClosed ((fun x : Sub D L ↦ x.val.val) '' compactCovering (Sub D L) n) :=
      ((isCompact_compactCovering _ n).image
        (continuous_subtypeVal.comp continuous_subtypeVal)).isClosed
    have h1 (y : Y) (hy : y ∈ M n \ D) : ∃ O ∈ 𝓝 y, ∀ z ∈ O, z ∈ M n → z = y := by
      have hin : inner y ∉ (fun x : Sub D L ↦ x.val.val) '' compactCovering (Sub D L) n := by
        rintro ⟨x, -, hx⟩
        exact x.property y hy.2 hx
      obtain ⟨O, hO, h⟩ := mem_nhds_inner_iff.mp (hC.isOpen_compl.mem_nhds hin)
      refine ⟨O, hO, fun z hz ⟨hzL, hzM⟩ ↦ ?_⟩
      by_contra hne
      exact h (outer z) hz (fun h ↦ hne (outer_inj.mp h)) ⟨_, hzM, rfl⟩
    choose! O hO hOM using h1
    obtain ⟨t, ht, htc, hcov⟩ := countable_cover_nhdsWithin (s := M n \ D) (f := O)
      fun y hy ↦ mem_nhdsWithin_of_mem_nhds (hO y hy)
    refine htc.mono fun y hy ↦ ?_
    obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp (hcov hy)
    rwa [hOM z (ht hz) y hyz hy.1]
  refine hL (((countable_iUnion hM).union hD).mono fun y hy ↦ ?_)
  obtain ⟨n, hn⟩ := mem_iUnion.mp ((iUnion_compactCovering (Sub D L)).ge
    (mem_univ (outerSub D ⟨y, hy⟩)))
  by_cases hyD : y ∈ D
  · exact Or.inr hyD
  · exact Or.inl (mem_iUnion.mpr ⟨n, ⟨hy, hn⟩, hyD⟩)

/-- The complement of the subspace is obtained by the Souslin operation from closed sets. -/
theorem coanalytic [CompactSpace Y] [MetrizableSpace Y] (hD : D.Countable) (hne : D.Nonempty) :
    SpmAndArxivSurveys.IsCoAnalyticTychonoff (Sub D L) := by
  let := metrizableSpaceMetric Y
  obtain ⟨d, rfl⟩ := hD.exists_eq_range hne
  choose C hC hCd hCu _ using fun n ↦
    (isOpen_compl_singleton (x := d n)).exists_iUnion_isClosed
  have hinj : Function.Injective (innerPoint L) := fun y z h ↦ inner_inj.mp (congrArg Subtype.val h)
  have hlast (α : ℕ → ℕ) (n : ℕ) : ((List.range (n + 1)).map α).getLast? = some (α n) := by
    simp [List.range_succ]
  let F (s : List ℕ) : Set (Compactum L) :=
    s.getLast?.elim (range (innerPoint L)) fun k ↦ innerPoint L '' C (s.length - 1) k
  have hF (α : ℕ → ℕ) (n : ℕ) :
      F ((List.range (n + 1)).map α) = innerPoint L '' C n (α n) := by
    simp only [F, hlast, Option.elim_some, List.length_map, List.length_range, Nat.add_sub_cancel]
  refine ⟨Compactum L, inferInstance, inferInstance, inferInstance, Subtype.val, F,
    .subtypeVal, fun s ↦ ?_, ?_⟩
  · dsimp only [F]
    cases s.getLast? with
    | none => exact (isCompact_range continuous_innerPoint).isClosed
    | some k => exact ((hC _ k).isCompact.image continuous_innerPoint).isClosed
  ext k
  have hr : k ∈ range (Subtype.val : Sub (range d) L → _) ↔ ∀ y ∉ range d, k.val ≠ inner y :=
    ⟨by rintro ⟨x, rfl⟩; exact x.property, fun h ↦ ⟨⟨k, h⟩, rfl⟩⟩
  rw [mem_compl_iff, hr, mem_iUnion]
  constructor
  · intro hk
    push Not at hk
    obtain ⟨y, hy, hk⟩ := hk
    obtain rfl : k = innerPoint L y := Subtype.ext hk
    have h1 (n) : ∃ i, y ∈ C n i := by
      rw [← mem_iUnion, hCu]
      exact fun h ↦ hy ⟨n, h.symm⟩
    choose α hα using h1
    refine ⟨α, mem_iInter.mpr fun n ↦ ?_⟩
    cases n with
    | zero => exact mem_range_self y
    | succ n => exact hF α n ▸ mem_image_of_mem _ (hα n)
  · rintro ⟨α, hα⟩ hk
    rw [mem_iInter] at hα
    obtain ⟨y, rfl⟩ : k ∈ range (innerPoint L) := hα 0
    refine hk y ?_ rfl
    rintro ⟨n, rfl⟩
    obtain ⟨z, hz, h⟩ := hF α n ▸ hα (n + 1)
    exact hCd n (α n) hz (hinj h)

/-- Under the continuum hypothesis there is a co-analytic Menger space that is not σ-compact. -/
theorem op1007 (hCH : continuum.{0} = aleph 1) :
    ¬ SpmAndArxivSurveys.SpmTallCoAnalyticMengerIsSigmaCompact := by
  intro h
  obtain ⟨L, hL⟩ := SetTheory.exists_luzinSet_of_ch (X := unitInterval) (fun x ↦ by
    rw [IsNowhereDense, closure_singleton, interior_singleton]) hCH
  obtain ⟨D, hD, hd⟩ := TopologicalSpace.exists_countable_dense unitInterval
  exact not_sigmaCompact hD hL.1 (h (Sub D L) (coanalytic hD hd.nonempty)
    (menger hD hd.nonempty (MichaelModification.concentrated_of_luzin hd ⟨hL.1, hL.2⟩)))

end TopologyByExample.OpenProblems.Resolved.CoanalyticMenger
