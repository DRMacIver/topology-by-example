/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsCompactLimits
import all TopologyByExample.Theorems.AlphaProductsCompactLimits

/-!
# Countable products of core-compact sequential spaces

A sequentially closed set meets every open box about each point of its
closure. To match a given finite set of coordinates exactly, vary the
constraints on the remaining coordinates through the open sets above
fixed neighbourhoods in the way-below relation. Interpolation lets us
keep these constraints when taking limits in the finite subproduct.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.CompactProducts

variable {I : Type} [Countable I] {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

/-- Diagonal extraction for sequences eventually in the prescribed sets
coordinate by coordinate. -/
private theorem diagonal {V U : ∀ i, Set (Y i)} (h : ∀ i, Extracts (V i) (U i))
    {a : ℕ → ∀ i, Y i} (ha : ∀ i, ∀ᶠ n in atTop, a n i ∈ V i) :
    ∃ z : ∀ i, Y i, (∀ i, z i ∈ U i) ∧
      ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (a ∘ φ) atTop (𝓝 z) := by
  rcases isEmpty_or_nonempty I with hi | hi
  · exact ⟨a 0, fun i ↦ isEmptyElim i, id, strictMono_id,
      tendsto_pi_nhds.mpr fun i ↦ isEmptyElim i⟩
  obtain ⟨e, he⟩ := exists_surjective_nat I
  choose t ht using fun i ↦ eventually_atTop.mp (ha i)
  let b (i : I) (n : ℕ) := a (max n (t i)) i
  obtain ⟨φ, hφ, hφb⟩ := exists_strictMono_forall_tendsto (s := fun n ↦ U (e n))
    (fun n ↦ b (e n)) fun n ψ ↦ h (e n) (b (e n) ∘ ψ)
      fun k ↦ ht _ _ (le_max_right _ _)
  have hm (i) : ∃ z ∈ U i, Tendsto (fun k ↦ a (φ k) i) atTop (𝓝 z) := by
    obtain ⟨n, rfl⟩ := he i
    obtain ⟨z, hz, hh⟩ := hφb n
    refine ⟨z, hz, hh.congr' ?_⟩
    filter_upwards [hφ.tendsto_atTop.eventually_ge_atTop (t (e n))] with k hk
    simp only [Function.comp_apply, b, max_eq_left hk]
  choose z hz ht using hm
  exact ⟨z, hz, φ, hφ, tendsto_pi_nhds.mpr ht⟩

variable [∀ i, SequentialSpace (Y i)] [∀ i, CoreCompactSpace (Y i)]
  {A : Set (∀ i, Y i)} {x : ∀ i, Y i}

/-- For a sequentially closed set, every open box about a point of its
closure contains a point of the set. -/
theorem meets_box (ha : IsSeqClosed A) (hx : x ∈ closure A) (U : ∀ i, Set (Y i))
    (hu : ∀ i, IsOpen (U i)) (hm : ∀ i, x i ∈ U i) :
    ∃ z ∈ A, ∀ i, z i ∈ U i := by
  choose V hv hvx hb using fun i ↦ CoreCompactSpace.exists_wayBelowOpen _ (hu i) _ (hm i)
  obtain ⟨e, he⟩ := Countable.exists_injective_nat I
  choose a hV hA using fun n ↦ mem_closure_iff_nhds.mp hx _
    (set_pi_mem_nhds ((finite_Iic n).preimage he.injOn)
      fun i _ ↦ (hv i).mem_nhds (hvx i))
  obtain ⟨z, hz, φ, -, ht⟩ := diagonal (a := a) (fun i ↦ below (hu i) (hb i))
    fun i ↦ (eventually_ge_atTop (e i)).mono fun n hn ↦ hV n i hn
  exact ⟨z, ha (fun _ ↦ hA _) ht, hz⟩

omit [Countable I] in
private theorem finite_core [Finite I] : SequentialSpace (∀ i, Y i) := by
  refine finite_products (fun Z [_] ↦ SequentialSpace Z) ?_
    (fun e ↦ (Homeomorph.sequentialSpace_iff e).mp) (Y := Y) ?_
  · intro Z _ _
    infer_instance
  intro i Z _ h
  exact sequential_core

private def admissible (A : Set (∀ i, Y i)) (J : Set I) (V : ∀ i, Set (Y i)) :
    Set (∀ i : J, Y i) :=
  {z | ∀ T : ∀ i : ↥(Jᶜ), Set (Y i), (∀ i, IsOpen (T i) ∧ WayBelowOpen (V i) (T i)) →
    ∃ a ∈ A, project J a = z ∧ ∀ i, a i.val ∈ T i}

/-- A projected limit admits all the required lifts if each term does. -/
private theorem closed_admissible (ha : IsSeqClosed A) (J : Set I) (hJ : J.Finite)
    (V : ∀ i, Set (Y i)) : IsClosed (admissible A J V) := by
  classical
  have : Finite J := hJ.to_subtype
  have : SequentialSpace (∀ i : J, Y i) := finite_core
  refine IsSeqClosed.isClosed fun u z hu ht T hT ↦ ?_
  choose W ho hvw hwt using fun i ↦ CoreCompactSpace.interpolate (hT i).1 (hT i).2
  choose a hA hp hW using fun n ↦ hu n W (fun i ↦ ⟨ho i, hvw i⟩)
  obtain ⟨w, hw, φ, hφ, ht'⟩ := diagonal (I := ↥(Jᶜ)) (Y := fun i : ↥(Jᶜ) ↦ Y i)
    (a := fun n i ↦ a n i.val) (fun i ↦ below (hT i).1 (hwt i))
    fun i ↦ Eventually.of_forall fun n ↦ hW n i
  let b (i : I) := if h : i ∈ J then z ⟨i, h⟩ else w ⟨i, h⟩
  refine ⟨b, ha (fun n ↦ hA (φ n)) (tendsto_pi_nhds.mpr fun i ↦ ?_), ?_, ?_⟩
  · by_cases hi : i ∈ J
    · simp only [b, dite_eq_left hi]
      have h : Tendsto (project J ∘ a) atTop (𝓝 z) := by
        rwa [show project J ∘ a = u from funext hp]
      exact (tendsto_pi_nhds.mp h ⟨i, hi⟩).comp hφ.tendsto_atTop
    simp only [b, dite_eq_right hi]
    exact tendsto_pi_nhds.mp ht' ⟨i, hi⟩
  · exact funext fun i ↦ dite_eq_left i.property
  intro i
  have hi : i.val ∉ J := i.property
  simpa only [b, dite_eq_right hi] using hw i

/-- Countable products of core-compact sequential spaces are sequential. -/
theorem sequential_core_pi : SequentialSpace (∀ i, Y i) := by
  classical
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  choose V hv hvx hb using fun i ↦
    CoreCompactSpace.exists_wayBelowOpen _ isOpen_univ (x i) (mem_univ _)
  rw [← ha.seqClosure_eq]
  refine match_finite fun J hJ ↦ ?_
  suffices h : project J x ∈ admissible A J V by
    obtain ⟨a, hm, he, -⟩ := h (fun _ ↦ univ) fun i ↦ ⟨isOpen_univ, hb i⟩
    exact ⟨_, hm, he⟩
  refine (closed_admissible ha J hJ V).closure_subset (mem_closure_iff.mpr fun U hu hU ↦ ?_)
  obtain ⟨F, W, hw, hs⟩ := isOpen_pi_iff.mp (hu.preimage (continuous_project J)) x hU
  let D (i) := V i ∩ (if i ∈ F then W i else univ)
  have hd (i) : IsOpen (D i) ∧ x i ∈ D i := by
    by_cases hi : i ∈ F
    · simp only [D, ite_eq_left hi]
      exact ⟨(hv i).inter (hw i hi).1, hvx i, (hw i hi).2⟩
    simp only [D, ite_eq_right hi, inter_univ]
    exact ⟨hv i, hvx i⟩
  obtain ⟨a, hA, hD⟩ := meets_box ha hx D (fun i ↦ (hd i).1) (fun i ↦ (hd i).2)
  refine ⟨project J a, hs (show a ∈ (F : Set I).pi W from fun i hi ↦ ?_), fun T ht ↦
    ⟨a, hA, rfl, fun i ↦ (ht i).2.1 (hD i).1⟩⟩
  have h : i ∈ F := hi
  simpa only [ite_eq_left h] using (hD i).2

end TopologyByExample.Alpha.CompactProducts
