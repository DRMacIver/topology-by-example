/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DimensionSheets
public import TopologyByExample.Theorems.PathDevelopmentRoutes
public import TopologyByExample.Theorems.PartialLiftAbelianization
import all TopologyByExample.Theorems.DimensionSheets
import TopologyByExample.Theorems.PathDevelopment
import TopologyByExample.Theorems.PathDevelopmentTrans
import TopologyByExample.Theorems.PathDevelopmentHomotopy
public import TopologyByExample.Theorems.FundamentalGroupSupports
import TopologyByExample.Theorems.FreeChartLabels
import Mathlib.Topology.Subpath
import Mathlib.Tactic.TypeStar

/-!
# Partial lifts of the fundamental group

It suffices to control a finite list of loops and the homotopies realising
their products. On a refinement of order at most two covering this compact
support, lift chart values to a free group and develop the loops there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.FreeCharts

variable {X G ι : Type*} [TopologicalSpace X] [Group G] {U : ι → Set X} {k : ι → X → G}
  {x y : X}

private theorem same_endpoint (ho : ∀ i, IsOpen (U i))
    (ha : ∀ r : I → X, Continuous r → Agree U k r)
    {p q : Path x y} (H : Path.Homotopy p q) (hu : ∀ z, ∃ i, H z ∈ U i)
    {D E : I → G} (hd : Develops U k p D) (he : Develops U k q E)
    (hz : D 0 = 1) (he0 : E 0 = 1) : D 1 = E 1 := by
  choose R hr hdr using fun s ↦ exists_development ho (H.eval s).continuous
    (fun t ↦ hu (s, t)) (ha _ (H.eval s).continuous)
  have hc (t : I) : Continuous (fun s ↦ H (s, t)) :=
    H.continuous.comp (continuous_id.prodMk continuous_const)
  choose C _ hdc using fun t ↦ exists_development ho (hc t) (fun s ↦ hu (s, t)) (ha _ (hc t))
  have heq := square ho H H.continuous (fun s t ↦ hu (s, t))
    (fun s ↦ (H.source s).trans (H.source 0).symm)
    (fun s ↦ (H.target s).trans (H.target 0).symm) R hdr hr C hdc
  have row (s : I) (a : I → G) (hd' : Develops U k (H.eval s) a) (ha' : a 0 = 1) :
      a 1 = R s 1 :=
    endpoint ho (H.eval s).continuous (fun t ↦ hu (s, t)) hd' (hdr s) (ha'.trans (hr s).symm)
  exact (row 0 D (by rwa [H.eval_zero]) hz).trans
    (heq.trans (row 1 E (by rwa [H.eval_one]) he0).symm)

private theorem subpath_mem (p : Path x y) {a b : I} (hab : a ≤ b) {V : Set X}
    (h : ∀ t ∈ Icc a b, p t ∈ V) : ∀ t, p.subpath a b t ∈ V := by
  rw [← range_subset_iff, Path.range_subpath_of_le _ _ _ hab]
  exact image_subset_iff.mpr h

omit [Group G] in
private theorem cast_value (v : ∀ {a b : X}, Path a b → G) (p : Path x y)
    {x' y' : X} (hx : x' = x) (hy : y' = y) : v (p.cast hx hy) = v p := by
  subst x' y'
  rfl

private theorem project {g : ι → X → G} {k : ι → X → FreeGroup G}
    (v : ∀ {a b : X}, Path a b → G)
    (ht : ∀ {a b c : X} (p : Path a b) (q : Path b c), v (p.trans q) = v q * v p)
    (hh : ∀ {a b : X} (p q : Path a b), p.Homotopic q → v p = v q)
    (ho : ∀ i, IsOpen (U i))
    (hg : ∀ i {a b : X} (p : Path a b), (∀ t, p t ∈ U i) → (g i b)⁻¹ * g i a = v p)
    (hk : ∀ i z, z ∈ U i → FreeGroup.lift id (k i z) = g i z)
    (p : Path x y) (hp : ∀ t, ∃ i, p t ∈ U i)
    {D : I → FreeGroup G} (hd : Develops U k p D) (hz : D 0 = 1) :
    FreeGroup.lift id (D 1) = v p := by
  have h₁ : Develops U g p (fun s ↦ FreeGroup.lift id (D s)) := by
    intro i a b hab h
    dsimp only
    rw [hd i a b hab h, map_mul, map_mul, map_inv, hk i _ (h _ (right_mem_Icc.mpr hab)),
      hk i _ (h _ (left_mem_Icc.mpr hab))]
  have h₂ : Develops U g p (fun s ↦ v (p.subpath 0 s)) := by
    intro i a b hab h
    rw [hg i _ (subpath_mem p hab h), ← ht]
    exact (hh _ _ (Path.Homotopic.subpath_trans_subpath p 0 a b)).symm
  have h₀ : FreeGroup.lift id (D 0) = v (p.subpath 0 0) := by
    obtain ⟨i, hi⟩ := hp 0
    rw [hz, map_one, Path.subpath_self, ← hg i _ (fun _ ↦ hi), inv_mul_cancel]
  have h := endpoint ho p.continuous hp h₁ h₂ h₀
  rwa [Path.subpath_zero_one, cast_value v] at h

/-- Free lifts of finite multiplication tables of loops, from order-two
refinements of open charts on compact sequential images. -/
theorem partial_lifts_sequential (hs : CWComplexes.SemilocallySimple X)
    (hb : ∀ K : Set X, IsCompact K → SequentialSupport K →
      CoverSheetColour.BoundedRefinements K 1)
    (x : X) : PartialLifts (FundamentalGroup X x) := by
  classical
  intro S
  obtain ⟨p, K, hc, hK, hp, hm, hrel⟩ := sequential_relations x S
  obtain ⟨W, g, v, ho, hw, hg, ht, hl, -, hh⟩ := routes x hs
  obtain ⟨m, U, r, hu, hr, hcov, h₂⟩ := hb K hc hK W ho hw
  have hv (i : Fin m) {a b : X} (q : Path a b) (hq : ∀ t, q t ∈ U i) :
      (g (r i) b)⁻¹ * g (r i) a = v q := hg _ _ fun t ↦ hr i (hq t)
  obtain ⟨k, hk, hinc⟩ := liftCharts U (g ∘ r) h₂
  have ha (q : I → X) (hq : Continuous q) : Agree U k q := by
    let γ : Path (q 0) (q 1) := ⟨⟨q, hq⟩, rfl, rfl⟩
    intro i j a b hab hi hj
    refine hinc i j _ _ (hi _ (left_mem_Icc.mpr hab)) (hj _ (left_mem_Icc.mpr hab))
      (hi _ (right_mem_Icc.mpr hab)) (hj _ (right_mem_Icc.mpr hab)) ?_
    exact (hv i _ (subpath_mem γ hab hi)).trans (hv j _ (subpath_mem γ hab hj)).symm
  have hpc (a) (h : a ∈ S) (t : I) : ∃ i, p a t ∈ U i := hcov _ (hm a h t)
  choose! D hz hd using fun a h ↦
    exists_development hu (p a).continuous (hpc a h) (ha _ (p a).continuous)
  refine ⟨fun a ↦ D a 1, fun a h ↦ ?_, fun a h b h' h'' ↦ ?_⟩
  · exact (project v ht hh hu hv hk (p a) (hpc a h) (hd a h) (hz a h)).trans
      ((hl (p a)).trans (hp a))
  obtain ⟨H, hH⟩ := hrel a h b h' h''
  have he (t : I) : ∃ i, ((p b).trans (p a)) t ∈ U i := by
    rw [Path.trans_apply]
    split
    · exact hpc b h' _
    exact hpc a h _
  obtain ⟨E, he₀, he'⟩ := exists_development hu ((p b).trans (p a)).continuous he
    (ha _ ((p b).trans (p a)).continuous)
  refine (same_endpoint hu ha H (fun z ↦ hcov _ (hH z)) (hd _ h'') he' (hz _ h'') he₀).trans ?_
  exact develops_trans _ _ (hd b h') (hd a h) he' (hz b h') (hz a h) he₀ hu (hpc b h') (hpc a h)

/-- Free lifts of finite multiplication tables of loops, from order-two
refinements of open charts on which parallel paths are homotopic. -/
theorem partial_lifts (hs : CWComplexes.SemilocallySimple X)
    (hb : ∀ K : Set X, IsCompact K → CoverSheetColour.BoundedRefinements K 1)
    (x : X) : PartialLifts (FundamentalGroup X x) :=
  partial_lifts_sequential hs (fun K hk _ ↦ hb K hk) x

end TopologyByExample.FreeCharts
