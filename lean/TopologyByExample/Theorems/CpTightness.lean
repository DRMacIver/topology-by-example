/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.OmegaLindelofPowers
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The Arhangel'skii–Pytkeev countable tightness theorem

For a metrizable target, approximation on finite sets turns closure into a sequence
of ω-cover problems. In the converse direction a path in the target lets continuous
functions encode any ω-cover of a completely regular domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Evaluation at a point is continuous for pointwise convergence. -/
theorem continuous_eval (x : X) :
    Continuous fun f : PointwiseFunctionSpace X Y ↦ f.toFun x :=
  (continuous_apply x).comp isEmbedding_toFun.continuous

/-- A pointwise neighbourhood contains a basic neighbourhood on a finite set. -/
theorem exists_finset_nhds {f : PointwiseFunctionSpace X Y}
    {N : Set (PointwiseFunctionSpace X Y)} (hN : N ∈ 𝓝 f) :
    ∃ (s : Finset X) (V : X → Set Y), (∀ x, V x ∈ 𝓝 (f.toFun x)) ∧
      ∀ g : PointwiseFunctionSpace X Y, (∀ x ∈ s, g.toFun x ∈ V x) → g ∈ N := by
  rw [isEmbedding_toFun.isInducing.nhds_eq_comap, mem_comap] at hN
  obtain ⟨W, hW, hw⟩ := hN
  rw [nhds_pi, mem_pi'] at hW
  obtain ⟨s, V, hv, hs⟩ := hW
  exact ⟨s, V, hv, fun g hg ↦ hw (hs (a := g.toFun) hg)⟩

/-- At a closure point one can simultaneously approximate any finite list of values. -/
theorem exists_mem_of_mem_closure {A : Set (PointwiseFunctionSpace X Y)}
    {f : PointwiseFunctionSpace X Y} (hf : f ∈ closure A)
    {s : Set X} (hs : s.Finite) (V : X → Set Y) (ho : ∀ x, IsOpen (V x))
    (hv : ∀ x, f.toFun x ∈ V x) :
    ∃ g ∈ A, ∀ x ∈ s, g.toFun x ∈ V x := by
  let U (x : X) := {g : PointwiseFunctionSpace X Y | g.toFun x ∈ V x}
  have h : IsOpen (⋂ x ∈ s, U x) :=
    hs.isOpen_biInter fun x _ ↦ (ho x).preimage (continuous_eval x)
  obtain ⟨g, hg, hA⟩ := mem_closure_iff.mp hf _ h
    (mem_iInter₂.mpr fun x _ ↦ hv x)
  exact ⟨g, hA, fun x hx ↦ mem_iInter₂.mp hg x hx⟩

/-- For a metrizable target an ω-Lindelöf domain gives countable tightness. -/
theorem countablyTight_of_omega (h : CountableSubcover .omega X) (hm : MetrizableSpace Y) :
    CountablyTightSpace (PointwiseFunctionSpace X Y) := by
  let := metrizableSpaceMetric Y
  constructor
  intro A f hf
  let r (n : ℕ) := 1 / ((n : ℝ) + 1)
  let U (n : ℕ) (g : A) := {x : X | dist (g.val.toFun x) (f.toFun x) < r n}
  have ho (n : ℕ) (g : A) : IsOpen (U n g) := isOpen_lt
    (g.val.toContinuousMap.continuous.dist f.toContinuousMap.continuous) continuous_const
  have hc (n : ℕ) (s : Set X) (hs : s.Finite) : ∃ g : A, s ⊆ U n g := by
    have hr : 0 < r n := by unfold r; positivity
    obtain ⟨g, hg, hv⟩ := exists_mem_of_mem_closure hf hs
      (fun x ↦ Metric.ball (f.toFun x) (r n)) (fun _ ↦ Metric.isOpen_ball)
      (fun _ ↦ Metric.mem_ball_self hr)
    exact ⟨⟨g, hg⟩, fun x hx ↦ hv x hx⟩
  choose I hI hcov using fun n ↦ h.thin_omega (U n) (ho n) (hc n)
  refine ⟨Subtype.val '' (⋃ n, I n), image_subset_iff.mpr fun g _ ↦ g.property,
    (countable_iUnion hI).image _, mem_closure_iff.mpr fun N hN hfN ↦ ?_⟩
  obtain ⟨s, V, hv, hs⟩ := exists_finset_nhds (hN.mem_nhds hfN)
  have he : ∀ᶠ n in atTop, ∀ x ∈ s, Metric.ball (f.toFun x) (r n) ⊆ V x := by
    refine (eventually_all_finset s).mpr fun x _ ↦ ?_
    obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp (hv x)
    exact (tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const hε).mono
      fun _ hn ↦ (Metric.ball_subset_ball hn.le).trans hsub
  obtain ⟨n, hn⟩ := he.exists
  obtain ⟨g, hg, hsg⟩ := hcov n s s.finite_toSet
  exact ⟨g.val, hs _ (fun x hx ↦ hn x hx (hsg hx)),
    mem_image_of_mem _ (mem_iUnion.mpr ⟨n, hg⟩)⟩

/-- Interpolate between a finite set and the complement of an open neighbourhood
along a prescribed path. -/
theorem exists_path_interpolant [CompletelyRegularSpace X] {a b : Y} (p : Path a b)
    {s U : Set X} (hs : s.Finite) (ho : IsOpen U) (hu : s ⊆ U) :
    ∃ g : PointwiseFunctionSpace X Y, (∀ x ∈ s, g.toFun x = a) ∧
      ∀ x ∉ U, g.toFun x = b := by
  classical
  have : Fintype s := hs.fintype
  choose f hf hz he using fun x : s ↦
    CompletelyRegularSpace.completely_regular_isOpen x.val U ho (hu x.property)
  let t (x : X) := ∏ i : s, f i x
  have ht : Continuous t := continuous_finsetProd _ fun i _ ↦ hf i
  refine ⟨⟨⟨fun x ↦ p (t x), p.continuous.comp ht⟩⟩, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · have h0 : t x = 0 := Finset.prod_eq_zero (Finset.mem_univ (⟨x, hx⟩ : s)) (hz _)
    exact (congrArg p h0).trans p.source
  · have h1 : t x = 1 := Finset.prod_eq_one fun i _ ↦ he i hx
    exact (congrArg p h1).trans p.target

/-- Functions equal to the second endpoint off some cover member accumulate at the
first constant whenever the cover catches every finite set. -/
theorem const_mem_closure_of_omega [CompletelyRegularSpace X] {a b : Y} (p : Path a b)
    {U : Set (Set X)} (hu : Legal .omega U) :
    (⟨ContinuousMap.const X a⟩ : PointwiseFunctionSpace X Y) ∈
      closure {g : PointwiseFunctionSpace X Y | ∃ u ∈ U, ∀ x ∉ u, g.toFun x = b} := by
  refine mem_closure_iff.mpr fun N hN ha ↦ ?_
  obtain ⟨F, V, hv, hF⟩ := exists_finset_nhds (hN.mem_nhds ha)
  obtain ⟨u, hm, hs⟩ := hu.2.2.2 F F.finite_toSet
  obtain ⟨g, hg, he⟩ := exists_path_interpolant p F.finite_toSet (hu.2.1 _ hm) hs
  refine ⟨g, hF g (fun x hx ↦ ?_), u, hm, he⟩
  rw [hg x hx]
  exact mem_of_mem_nhds (hv x)

/-- A nonconstant path in the target lets countable tightness detect ω-Lindelöfness
of a completely regular domain. -/
theorem omega_of_countablyTight [CompletelyRegularSpace X] [T1Space Y]
    (hp : ¬TotallyPathDisconnectedSpace Y)
    (h : CountablyTightSpace (PointwiseFunctionSpace X Y)) :
    CountableSubcover .omega X := by
  rw [totallyPathDisconnectedSpace_iff] at hp
  push Not at hp
  obtain ⟨a, b, ⟨p⟩, hab⟩ := hp
  constructor
  intro U hu
  obtain ⟨B, hB, hc, hz⟩ := h.out _ _ (const_mem_closure_of_omega p hu)
  choose u hU he using fun g : B ↦ hB g.property
  have : Countable B := hc.to_subtype
  refine ⟨range u, range_subset_iff.mpr hU, countable_range _, fun s hs ↦ ?_⟩
  obtain ⟨g, hg, hn⟩ := exists_mem_of_mem_closure hz hs
    (fun _ ↦ {b}ᶜ) (fun _ ↦ isClosed_singleton.isOpen_compl) (fun _ ↦ hab)
  exact ⟨_, mem_range_self (f := u) ⟨g, hg⟩, fun x hx ↦
    by_contra fun hxu ↦ hn x hx (he ⟨g, hg⟩ x hxu)⟩

/-- The two alternatives forced on a T₁ target and a completely regular domain by
countable tightness of the pointwise function space. -/
theorem omega_or_totallyPathDisconnected (hx : CompletelyRegularSpace X) (hy : T1Space Y)
    (h : CountablyTightSpace (PointwiseFunctionSpace X Y)) :
    CountableSubcover .omega X ∨ TotallyPathDisconnectedSpace Y :=
  or_iff_not_imp_right.mpr fun hp ↦ omega_of_countablyTight hp h

/-- The Arhangel'skii–Pytkeev theorem for real-valued functions. -/
theorem countablyTight_iff_lindelof_fin [CompletelyRegularSpace X] :
    CountablyTightSpace (PointwiseFunctionSpace X ℝ) ↔
      ∀ n : ℕ, LindelofSpace (Fin n → X) := by
  rw [← countableSubcover_omega_iff_lindelof_fin]
  exact ⟨omega_of_countablyTight fun ht ↦ zero_ne_one
    (ht.eq_of_joined 0 1 (PathConnectedSpace.joined 0 1)),
    fun h ↦ countablyTight_of_omega h inferInstance⟩

end TopologyByExample.PointwiseFunctionSpace
