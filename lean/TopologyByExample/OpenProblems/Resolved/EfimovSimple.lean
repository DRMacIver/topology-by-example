/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import Mathlib.Order.WithBot
import Mathlib.Topology.Separation.Regular
import Mathlib.Topology.Metrizable.Basic

/-!
# Inverse limits of two-point simple extensions from families of clopen sets

Let `A s`, for `s` in a well-ordered set `N`, be clopen sets which separate the points of a compact
Hausdorff space `X`. Identifying the points which are not separated by the sets `A s` with `s < i`
gives a continuous inverse system with limit `X`. If for every `s` all pairs of points that are
separated by `A s` but by no earlier set belong to one class of the earlier identification, then the
successor steps of this system are simple extensions which split at most one point into two. This is
the topological form of the minimally generated Boolean algebras of Koppelberg.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CoherentEfimov

variable {X N : Type} [TopologicalSpace X] [LinearOrder N]

/-- A compact totally disconnected Hausdorff space has small inductive dimension zero. -/
theorem smallInductiveDimLe_zero (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    [TotallyDisconnectedSpace Y] : SmallInductiveDimLe 0 Y := by
  intro x U hU hx
  obtain ⟨V, hV, hxV, hVU⟩ := exists_isClopen_mem_of_isOpen hU hx
  exact ⟨V, hV.isOpen, hxV, hVU, hV.frontier_eq⟩

/-- The sets with index below `i` which contain `x`. -/
@[expose] noncomputable def trace (A : N → Set X) (i : WithTop N) (x : X) :
    {s : N // (s : WithTop N) < i} → Bool :=
  open Classical in fun s ↦ decide (x ∈ A s)

omit [TopologicalSpace X] in
theorem trace_eq_iff {A : N → Set X} {i : WithTop N} {x y : X} :
    trace A i x = trace A i y ↔ ∀ s : N, (s : WithTop N) < i → (x ∈ A s ↔ y ∈ A s) := by
  simp [trace, funext_iff]

theorem continuous_trace {A : N → Set X} (hA : ∀ s, IsClopen (A s)) (i : WithTop N) :
    Continuous (trace A i) := by
  classical
  refine continuous_pi fun s ↦ ?_
  exact (IsLocallyConstant.iff_continuous _).mp (by
    refine (IsLocallyConstant.iff_exists_open _).mpr fun x ↦ ?_
    by_cases hx : x ∈ A s
    · exact ⟨A s, (hA s).isOpen, hx, fun y hy ↦ by simp [trace, hx, hy]⟩
    · exact ⟨(A s)ᶜ, (hA s).compl.isOpen, hx, fun y hy ↦ by
        have : y ∉ A s := hy
        simp [trace, hx, this]⟩)

/-- The quotient of `X` by the sets with index below `i`. -/
@[expose] def Level (A : N → Set X) (i : WithTop N) : Type := range (trace A i)

instance (A : N → Set X) (i : WithTop N) : TopologicalSpace (Level A i) :=
  inferInstanceAs (TopologicalSpace (range (trace A i)))

/-- The bonding maps between the quotients. -/
@[expose] def bond (A : N → Set X) (i j : WithTop N) (h : i ≤ j) (y : Level A j) : Level A i :=
  ⟨fun s ↦ y.val ⟨s, s.property.trans_le h⟩, by
    obtain ⟨_, x, rfl⟩ := y
    exact ⟨x, rfl⟩⟩

/-- The quotient map from `X`. -/
@[expose] noncomputable def toLevel (A : N → Set X) (i : WithTop N) (x : X) : Level A i :=
  ⟨trace A i x, mem_range_self x⟩

omit [TopologicalSpace X] in
theorem toLevel_surjective (A : N → Set X) (i : WithTop N) : Surjective (toLevel A i) := by
  rintro ⟨_, x, rfl⟩
  exact ⟨x, rfl⟩

omit [TopologicalSpace X] in
theorem bond_toLevel (A : N → Set X) {i j : WithTop N} (h : i ≤ j) (x : X) :
    bond A i j h (toLevel A j x) = toLevel A i x := rfl

omit [TopologicalSpace X] in
theorem toLevel_eq_iff {A : N → Set X} {i : WithTop N} {x y : X} :
    toLevel A i x = toLevel A i y ↔ ∀ s : N, (s : WithTop N) < i → (x ∈ A s ↔ y ∈ A s) :=
  Subtype.ext_iff.trans trace_eq_iff

/-- A compact space with a suitable well-ordered family of clopen sets which separates points is the
limit of a continuous inverse system of two-point simple extensions. So it has a nontrivial
convergent sequence if all such limits have one. -/
theorem hasNontrivialConvergentSequence_of_simple [WellFoundedLT N] [CompactSpace X] [T2Space X]
    [Infinite X] {A : N → Set X} (hA : ∀ s, IsClopen (A s))
    (hsep : ∀ x y, (∀ s, x ∈ A s ↔ y ∈ A s) → x = y)
    (hstep : ∀ s, ∃ p, ∀ x y, (∀ r < s, x ∈ A r ↔ y ∈ A r) → x ∈ A s → y ∉ A s →
      ∀ r < s, x ∈ A r ↔ p ∈ A r)
    (H : Opit2Ch18To37.HartSimpleInverseLimitConvergentSequence) :
    HasNontrivialConvergentSequence X := by
  classical
  have hcont : ∀ i, Continuous (toLevel A i) :=
    fun i ↦ (continuous_trace hA i).subtype_mk _
  have hcomp : ∀ i, CompactSpace (Level A i) := fun i ↦
    ⟨(toLevel_surjective A i).range_eq ▸ isCompact_range (hcont i)⟩
  have ht2 : ∀ i, T2Space (Level A i) := fun i ↦ inferInstanceAs (T2Space (range (trace A i)))
  have htd : ∀ i, TotallyDisconnectedSpace (Level A i) := fun i ↦
    inferInstanceAs (TotallyDisconnectedSpace (range (trace A i)))
  have hinj : Injective (toLevel A ⊤) := fun x y hxy ↦
    hsep x y fun s ↦ toLevel_eq_iff.mp hxy s (WithTop.coe_lt_top s)
  have htdX : TotallyDisconnectedSpace X :=
    ⟨isTotallyDisconnected_of_image (f := toLevel A ⊤) (hcont ⊤).continuousOn hinj
      (isTotallyDisconnected_of_totallyDisconnectedSpace _)⟩
  let i₀ : WithTop N := wellFounded_lt.min univ univ_nonempty
  have hi₀ : ∀ i, i₀ ≤ i := fun i ↦ not_lt.mp (wellFounded_lt.not_lt_min univ (mem_univ i))
  have hsub : Subsingleton (Level A i₀) := by
    refine ⟨fun y z ↦ ?_⟩
    obtain ⟨x, rfl⟩ := toLevel_surjective A i₀ y
    obtain ⟨x', rfl⟩ := toLevel_surjective A i₀ z
    exact toLevel_eq_iff.mpr fun s hs ↦ absurd (hi₀ s) hs.not_ge
  refine H X inferInstance inferInstance inferInstance (smallInductiveDimLe_zero X)
    ⟨WithTop N, inferInstance, inferInstance, i₀, Level A, inferInstance, bond A, hi₀, ?_,
      fun i ↦ ⟨hcomp i, ht2 i, smallInductiveDimLe_zero _⟩, fun i j h ↦ ⟨?_, ?_⟩, fun i ↦ rfl,
      fun i j k _ _ _ ↦ rfl, ?_, ?_, ?_⟩
  · have : DiscreteTopology (Level A i₀) := inferInstance
    infer_instance
  · refine Continuous.subtype_mk (continuous_pi fun s ↦ ?_) _
    exact (continuous_apply (⟨s, s.property.trans_le h⟩ : {s : N // (s : WithTop N) < j})).comp
      continuous_subtypeVal
  · intro y
    obtain ⟨x, rfl⟩ := toLevel_surjective A i y
    exact ⟨toLevel A j x, bond_toLevel A h x⟩
  · intro i j hji hmax
    obtain ⟨s, rfl⟩ := WithTop.ne_top_iff_exists.mp (hji.trans_le le_top).ne
    have hs : ∀ r : N, (r : WithTop N) < i → r < s ∨ r = s := fun r hr ↦
      (WithTop.coe_le_coe.mp (hmax r hr)).lt_or_eq
    obtain ⟨p, hp⟩ := hstep s
    refine ⟨toLevel A s p, ?_, fun q hq y hy z hz ↦ ?_⟩
    · have h1 : Injective fun y : (bond A s i hji.le ⁻¹' {toLevel A s p} : Set (Level A i)) ↦
          y.val.val ⟨s, hji⟩ := by
        rintro ⟨y, hy⟩ ⟨z, hz⟩ hyz
        have h2 : bond A s i hji.le y = bond A s i hji.le z := hy.trans hz.symm
        refine Subtype.ext (Subtype.ext (funext fun ⟨r, hr⟩ ↦ ?_))
        rcases hs r hr with h3 | rfl
        · exact congrFun (congrArg Subtype.val h2) ⟨r, WithTop.coe_lt_coe.mpr h3⟩
        · exact hyz
      simpa using mk_le_of_injective h1
    · obtain ⟨x, rfl⟩ := toLevel_surjective A i y
      obtain ⟨x', rfl⟩ := toLevel_surjective A i z
      have h1 : toLevel A s x = q := hy
      have h2 : toLevel A s x' = q := hz
      have h3 := toLevel_eq_iff.mp (h1.trans h2.symm)
      refine toLevel_eq_iff.mpr fun r hr ↦ ?_
      rcases hs r hr with h4 | rfl
      · exact h3 r (WithTop.coe_lt_coe.mpr h4)
      · by_contra h4
        obtain h5 | h5 : (x ∈ A r ∧ x' ∉ A r) ∨ (x' ∈ A r ∧ x ∉ A r) := by tauto
        · refine hq (h1.symm.trans (toLevel_eq_iff.mpr fun r' hr' ↦ ?_))
          exact hp x x' (fun r'' hr'' ↦ h3 r'' (WithTop.coe_lt_coe.mpr hr'')) h5.1 h5.2 r'
            (WithTop.coe_lt_coe.mp hr')
        · refine hq (h2.symm.trans (toLevel_eq_iff.mpr fun r' hr' ↦ ?_))
          exact hp x' x (fun r'' hr'' ↦ (h3 r'' (WithTop.coe_lt_coe.mpr hr'')).symm) h5.1 h5.2 r'
            (WithTop.coe_lt_coe.mp hr')
  · intro i _ hlim y z hyz
    refine Subtype.ext (funext fun ⟨r, hr⟩ ↦ ?_)
    obtain ⟨k, hk, hki⟩ := hlim r hr
    exact congrFun (congrArg Subtype.val (congrFun hyz ⟨k, hki⟩)) ⟨r, hk⟩
  · let g : X → {x : ∀ i, Level A i // ∀ i j (h : i ≤ j), bond A i j h (x j) = x i} :=
      fun x ↦ ⟨fun i ↦ toLevel A i x, fun i j h ↦ bond_toLevel A h x⟩
    have hg : Continuous g := (continuous_pi hcont).subtype_mk _
    have hgb : Bijective g := by
      refine ⟨fun x y hxy ↦ hinj (congrFun (congrArg Subtype.val hxy) ⊤), fun ⟨z, hz⟩ ↦ ?_⟩
      obtain ⟨x, hx⟩ := toLevel_surjective A ⊤ (z ⊤)
      refine ⟨x, Subtype.ext (funext fun i ↦ ?_)⟩
      change toLevel A i x = z i
      rw [← hz i ⊤ le_top, ← hx, bond_toLevel]
    exact ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective g hgb) hg⟩

end TopologyByExample.OpenProblems.Resolved.CoherentEfimov
