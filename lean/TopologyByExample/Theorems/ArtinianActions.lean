/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.OrbitSequences
import TopologyByExample.Theorems.StabilizerEvaluation
import TopologyByExample.Theorems.InseparableActions
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Tactic.TypeStar

/-!
# Homeomorphisms of Artinian spaces

Each orbit meets finitely many classes of topologically indistinguishable points.
When the homeomorphism group is countable these classes are themselves finite,
and a diagonal argument with ultralimits shows that the group is finite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.ArtinianSpace

variable {X : Type*} [TopologicalSpace X]

/-- Comparable points in a common homeomorphism orbit are indistinguishable. -/
theorem reverse_specializes [h : ArtinianSpace X] (e : X ≃ₜ X) (x : X)
    (hx : e x ⤳ x) : x ⤳ e x := by
  by_contra hn
  obtain ⟨hm, -⟩ := OrbitSequences.chain e x hx hn
  let U (n : ℕ) : Opens X :=
    ⟨(closure ({(e : X → X)^[n] x} : Set X))ᶜ, isClosed_closure.isOpen_compl⟩
  obtain ⟨_, ⟨n, rfl⟩, hmin⟩ := h.exists_minimal (range U) (range_nonempty U)
  have hs := hm (Nat.lt_succ_self n)
  have hle : U (n + 1) ≤ U n := compl_subset_compl.mpr hs.le
  exact hs.not_ge (compl_subset_compl.mp (hmin (mem_range_self _) hle))

/-- Every homeomorphism orbit in an Artinian space meets only finitely many classes
of topologically indistinguishable points. -/
theorem finite_orbit_nhds [ArtinianSpace X] (x : X) :
    (𝓝 '' range (fun e : X ≃ₜ X ↦ e x)).Finite := by
  have : AlexandrovDiscrete X := alexandrov
  obtain ⟨F, hs, hf, hd⟩ := finite_dense (range (fun e : X ≃ₜ X ↦ e x))
  refine (hf.image (𝓝 : X → Filter X)).subset ?_
  rintro _ ⟨_, ⟨e, rfl⟩, rfl⟩
  obtain ⟨y, hy, hyF⟩ := mem_closure_iff.mp (hd (mem_range_self e))
    (nhdsKer {e x}) isOpen_nhdsKer (subset_nhdsKer (mem_singleton _))
  obtain ⟨g, rfl⟩ := hs hyF
  have hx := mem_nhdsKer_singleton.mp hy
  have hr := reverse_specializes (e.symm.trans g) (e x) (by
    simpa only [Homeomorph.trans_apply, Homeomorph.symm_apply_apply] using hx)
  simp only [Homeomorph.trans_apply, Homeomorph.symm_apply_apply] at hr
  exact ⟨g x, hyF, hx.antisymm hr⟩

/-- Finitely many homeomorphism orbits force an Artinian space to have finite topology. -/
theorem finite_opens_of_finite_orbits [ArtinianSpace X] [h : FinitelyManyOrbitsSpace X] :
    Finite (Opens X) := by
  obtain ⟨S, hS, hs⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  have hr : (range (𝓝 : X → Filter X)).Finite := by
    refine (hS.biUnion fun x _ ↦ finite_orbit_nhds x).subset ?_
    rintro _ ⟨x, rfl⟩
    obtain ⟨y, hy, e, rfl⟩ := hs x
    exact mem_iUnion₂.mpr ⟨y, hy, e y, mem_range_self e, rfl⟩
  have := hr.to_subtype
  let code (U : Opens X) := {q : range (𝓝 : X → Filter X) | (U : Set X) ∈ q.val}
  apply Finite.of_injective code
  intro U V he
  apply SetLike.ext
  intro y
  exact U.isOpen.mem_nhds_iff.symm.trans
    ((Set.ext_iff.mp he ⟨𝓝 y, mem_range_self y⟩).trans V.isOpen.mem_nhds_iff)

/-- Every point of an Artinian space with infinitely many homeomorphisms has
nontrivial stabilizer. -/
theorem nontrivial_stabilizers [ArtinianSpace X] (h : ¬ FiniteHomeomorphismGroup X) :
    ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  by_contra hn
  by_cases ht : T0Space X
  · obtain ⟨x, hi⟩ := PointStabilizers.exists_injective_eval hn
    exact h ⟨(Set.finite_range_iff hi).mp
      ((finite_orbit_nhds x).of_finite_image fun _ _ _ _ he ↦ Inseparable.eq he)⟩
  exact h (PointStabilizers.finite_of_not_t0 hn ht)

private theorem avoid_on_extension (ho : ∀ x : X, (range (fun e : X ≃ₜ X ↦ e x)).Finite)
    (hi : ¬ FiniteHomeomorphismGroup X) (F : Set X) (hf : F.Finite) (e d : X ≃ₜ X) :
    ∃ f : X ≃ₜ X, EqOn f e F ∧ f ≠ d := by
  by_cases he : e = d
  · subst d
    let code (g : X ≃ₜ X) : ∀ x : F, range (fun k : X ≃ₜ X ↦ k x.val) :=
      fun x ↦ ⟨g x.val, mem_range_self g⟩
    have := hf.to_subtype
    have (x : F) : Finite (range (fun k : X ≃ₜ X ↦ k x.val)) := (ho x.val).to_subtype
    have hn : ¬ Injective code := fun h ↦ hi ⟨Finite.of_injective code h⟩
    rw [Injective] at hn
    push Not at hn
    obtain ⟨a, b, hab, hne⟩ := hn
    refine ⟨(a.trans b.symm).trans e, fun x hx ↦ ?_, fun heq ↦ hne ?_⟩
    · exact congrArg e (b.symm_apply_eq.mpr
        (congrArg Subtype.val (congrFun hab ⟨x, hx⟩)))
    apply Homeomorph.ext
    intro x
    exact b.symm_apply_eq.mp (e.injective (congrArg (fun g : X ≃ₜ X ↦ g x) heq))
  exact ⟨e, fun _ _ ↦ rfl, he⟩

private theorem diagonal_sequence (ho : ∀ x : X, (range (fun e : X ≃ₜ X ↦ e x)).Finite)
    (hi : ¬ FiniteHomeomorphismGroup X) (d : ℕ → X ≃ₜ X) :
    ∃ u : ℕ → X ≃ₜ X, ∀ n, ∃ x : X, ∀ᶠ m in atTop, u m x ≠ d n x := by
  let S := {F : Set X // F.Finite} × (X ≃ₜ X)
  have step (n : ℕ) (s : S) : ∃ t : S, s.1.val ⊆ t.1.val ∧ EqOn t.2 s.2 s.1.val ∧
      ∃ x ∈ t.1.val, t.2 x ≠ d n x := by
    obtain ⟨f, he, hn⟩ := avoid_on_extension ho hi _ s.1.property s.2 (d n)
    obtain ⟨x, hx⟩ := not_forall.mp (mt Homeomorph.ext hn)
    exact ⟨⟨⟨insert x s.1.val, s.1.property.insert x⟩, f⟩, subset_insert _ _, he,
      x, mem_insert _ _, hx⟩
  choose next hsub he hd using step
  let s : ℕ → S := Nat.rec ⟨⟨∅, finite_empty⟩, Homeomorph.refl X⟩ next
  refine ⟨fun m ↦ (s m).2, fun n ↦ ?_⟩
  obtain ⟨x, hx, hn⟩ := hd n (s n)
  have keep (m : ℕ) (hm : n + 1 ≤ m) : x ∈ (s m).1.val ∧ (s m).2 x ≠ d n x := by
    induction m, hm using Nat.le_induction with
    | base => exact ⟨hx, hn⟩
    | succ m _ ih =>
      exact ⟨hsub m (s m) ih.1, (he m (s m) ih.1).trans_ne ih.2⟩
  exact ⟨x, (eventually_ge_atTop (n + 1)).mono fun m hm ↦ (keep m hm).2⟩

private theorem ultralimit [AlexandrovDiscrete X]
    (ho : ∀ x : X, (range (fun e : X ≃ₜ X ↦ e x)).Finite) (u : ℕ → X ≃ₜ X) :
    ∃ g : X ≃ₜ X, ∀ x, ∀ᶠ n in hyperfilter ℕ, u n x = g x := by
  have lim (v : ℕ → X ≃ₜ X) (x : X) : ∃ y : X, ∀ᶠ n in hyperfilter ℕ, v n x = y := by
    obtain ⟨y, -, hy⟩ := (Ultrafilter.eventually_exists_mem_iff (f := hyperfilter ℕ)
      (P := fun y n ↦ v n x = y) (ho x)).mp
      (Eventually.of_forall fun n ↦ ⟨v n x, mem_range_self (v n), rfl⟩)
    exact ⟨y, hy⟩
  have cont (v : ℕ → X ≃ₜ X) (f : X → X)
      (hf : ∀ x, ∀ᶠ n in hyperfilter ℕ, v n x = f x) : Continuous f := by
    apply continuous_def.mpr
    intro U hU
    refine isOpen_iff_forall_specializes.mpr fun x y hxy hy ↦ ?_
    obtain ⟨n, hx', hy'⟩ := ((hf x).and (hf y)).exists
    have hs : f x ⤳ f y := by rw [← hx', ← hy']; exact hxy.map (v n).continuous
    exact hs.mem_open hU hy
  choose f hf using lim u
  choose g hg using lim (fun n ↦ (u n).symm)
  have hleft : LeftInverse g f := by
    intro x
    obtain ⟨n, hx, hy⟩ := ((hf x).and (hg (f x))).exists
    exact hy.symm.trans ((u n).symm_apply_eq.mpr hx.symm)
  have hright : RightInverse g f := by
    intro x
    obtain ⟨n, hx, hy⟩ := ((hg x).and (hf (g x))).exists
    exact hy.symm.trans ((u n).symm_apply_eq.mp hx).symm
  exact ⟨⟨⟨f, g, hleft, hright⟩, cont u f hf, cont _ g hg⟩, hf⟩

end TopologyByExample.ArtinianSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countable homeomorphism group of an Alexandrov space is finite if all its
point orbits are finite. -/
theorem finite_homeomorphism_group_of_finite_orbits [AlexandrovDiscrete X]
    [CountableHomeomorphismGroup X] (ho : ∀ x : X, (range (fun e : X ≃ₜ X ↦ e x)).Finite) :
    FiniteHomeomorphismGroup X := by
  by_contra hi
  have := CountableHomeomorphismGroup.out (X := X)
  obtain ⟨d, hd⟩ := exists_surjective_nat (X ≃ₜ X)
  obtain ⟨u, hu⟩ := ArtinianSpace.diagonal_sequence ho hi d
  obtain ⟨g, hg⟩ := ArtinianSpace.ultralimit ho u
  obtain ⟨n, rfl⟩ := hd g
  obtain ⟨x, hx⟩ := hu n
  obtain ⟨m, he, hn⟩ := ((hg x).and (hx.filter_mono Nat.hyperfilter_le_atTop)).exists
  exact hn he

/-- An Artinian space cannot have a countably infinite homeomorphism group. -/
theorem ArtinianSpace.finite_homeomorphism_group [ArtinianSpace X]
    [CountableHomeomorphismGroup X] : FiniteHomeomorphismGroup X := by
  have : AlexandrovDiscrete X := alexandrov
  apply finite_homeomorphism_group_of_finite_orbits
  intro x
  apply Set.Finite.of_finite_fibers (𝓝 : X → Filter X) (finite_orbit_nhds x)
  rintro _ ⟨y, -, rfl⟩
  refine ((HomeoGroups.finite_inseparable_points (X := X)).insert y).subset fun z hz ↦ ?_
  by_cases h : z = y
  · exact Or.inl h
  exact Or.inr ⟨y, Ne.symm h, hz.2⟩

end TopologyByExample
