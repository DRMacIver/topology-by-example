/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

import Mathlib.Data.Nat.Pairing
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
public import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Separation.PerfectlyNormal
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Theorems.Compactness.Bundle01

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.SingularFibers`

Consolidated from 2 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: SingularFibers/Curve.lean
section _Consolidated_001

/-!
# Oscillation near a continuum in the Hilbert cube

Two given points of a continuum can be joined by paths in arbitrarily small
neighborhoods of that continuum. Running these paths back and forth produces
a curve whose cluster set at zero is a subcontinuum containing the two points.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.SingularFibers

variable {X : Type*} [TopologicalSpace X] {a b : X}

/-- Run the `n`-th path forwards and backwards on the `n`-th unit interval. -/
private noncomputable def travel (p : ℕ → Path a b) (x : ℝ) : X :=
  (p ⌊x⌋₊).extend (4 * (x - ⌊x⌋₊) * (⌊x⌋₊ + 1 - x))

private theorem travel_nat (p : ℕ → Path a b) (n : ℕ) : travel p n = a := by
  simp [travel]

private theorem travel_mid (p : ℕ → Path a b) (n : ℕ) :
    travel p (n + 1 / 2) = b := by
  have hf := Nat.floor_eq_on_Ico n (n + 1 / 2 : ℝ) ⟨by linarith, by linarith⟩
  unfold travel
  rw [hf, show (4 * (n + 1 / 2 - n) * (n + 1 - (n + 1 / 2)) : ℝ) = 1 by ring,
    Path.extend_one]

private theorem travel_continuous (p : ℕ → Path a b) : ContinuousOn (travel p) (Ioi 0) := by
  have step (n : ℕ) : ContinuousOn (travel p) (Icc n (n + 1 : ℝ)) := by
    have hf : Continuous (fun x : ℝ ↦ (p n).extend (4 * (x - n) * (n + 1 - x))) :=
      (p n).continuous_extend.comp (by fun_prop)
    apply hf.continuousOn.congr
    intro x hx
    rcases hx.2.eq_or_lt with rfl | h
    · rw [← Nat.cast_succ, travel_nat]
      simp
    · unfold travel
      rw [Nat.floor_eq_on_Ico n x ⟨hx.1, h⟩]
  have whole (n : ℕ) : ContinuousOn (travel p) (Icc 0 (n : ℝ)) := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Nat.cast_succ, ← Icc_union_Icc_eq_Icc (Nat.cast_nonneg n) (by linarith : (n : ℝ) ≤ n + 1)]
      exact ih.union_of_isClosed (step n) isClosed_Icc isClosed_Icc
  intro x hx
  obtain ⟨n, hn⟩ := exists_nat_gt x
  exact ((whole n).continuousAt (Icc_mem_nhds hx hn)).continuousWithinAt

private theorem small_paths [LocallyPathConnectedSpace X] {H : Set X}
    (hp : IsPreconnected H) (ha : a ∈ H) (hb : b ∈ H) (f : C(X, ℝ))
    (hf : H = f ⁻¹' {0}) (n : ℕ) :
    ∃ p : Path a b, ∀ t : ℝ, f (p.extend t) < 1 / (n + 1 : ℝ) := by
  let U := {x | f x < 1 / (n + 1 : ℝ)}
  have ho : IsOpen U := isOpen_lt f.continuous continuous_const
  have hsub : H ⊆ U := by
    rw [hf]
    intro x hx
    change f x = 0 at hx
    change f x < _
    rw [hx]
    positivity
  have hh := hp.subset_connectedComponentIn ha hsub
  have hpath := ho.connectedComponentIn.isConnected_iff_isPathConnected.mp
    (show IsConnected (connectedComponentIn U a) from
      ⟨⟨a, hh ha⟩, isPreconnected_connectedComponentIn⟩)
  obtain ⟨p, h⟩ := hpath.joinedIn a (hh ha) b (hh hb)
  refine ⟨p, fun t ↦ ?_⟩
  obtain ⟨s, hs⟩ : p.extend t ∈ range ⇑p := by
    rw [← p.extend_range]
    exact mem_range_self t
  rw [← hs]
  exact connectedComponentIn_subset _ _ (h s)

private theorem closed_graph [T2Space X] {H : Set X} (f : C(X, ℝ))
    (hf : H = f ⁻¹' {0}) (hn : ∀ x, 0 ≤ f x)
    {g : ℝ → X} (hg : ContinuousOn g (Ioi 0)) (hs : ∀ t, 0 < t → f (g t) ≤ t) :
    IsClosed {p : ℝ × X | (p.1 = 0 ∧ p.2 ∈ H) ∨ (0 < p.1 ∧ p.2 = g p.1)} := by
  refine isClosed_of_closure_subset fun p hp ↦ ?_
  have h : f p.2 ≤ p.1 := by
    refine closure_minimal ?_ (isClosed_le (f.continuous.comp continuous_snd) continuous_fst) hp
    rintro ⟨t, y⟩ (⟨ht, hy⟩ | ⟨ht, hy⟩)
    · rw [hf] at hy
      change f y = 0 at hy
      exact hy.le.trans (le_of_eq ht.symm)
    · change f y ≤ t
      rw [show y = g t from hy]
      exact hs t ht
  rcases ((hn p.2).trans h).eq_or_lt with hz | ht
  · left
    rw [hf]
    exact ⟨hz.symm, le_antisymm (h.trans hz.ge) (hn _)⟩
  right
  have hpos : ∀ᶠ q : ℝ × X in 𝓝 p, 0 < q.1 :=
    continuous_fst.continuousAt.preimage_mem_nhds (Ioi_mem_nhds ht)
  refine ⟨ht, tendsto_nhds_unique_of_frequently_eq continuous_snd.continuousAt
    ((hg.continuousAt (Ioi_mem_nhds ht)).comp continuous_fst.continuousAt) ?_⟩
  exact ((mem_closure_iff_frequently.mp hp).and_eventually hpos).mono fun q hq ↦
    (hq.1.resolve_left fun hz ↦ hq.2.ne' hz.1).2

/-- Oscillate between two points of a continuum in the Hilbert cube. The graph
becomes closed on adding the continuum itself as the fiber over zero. -/
theorem exists_oscillation {H : Set (ℕ → unitInterval)} (hc : IsCompact H)
    (hp : IsPreconnected H) {a b : ℕ → unitInterval} (ha : a ∈ H) (hb : b ∈ H) :
    ∃ g : ℝ → (ℕ → unitInterval), ContinuousOn g (Ioi 0) ∧
      IsClosed {p : ℝ × (ℕ → unitInterval) |
        (p.1 = 0 ∧ p.2 ∈ H) ∨ (0 < p.1 ∧ p.2 = g p.1)} ∧
      ∀ δ : ℝ, 0 < δ → (∃ t ∈ Ioo 0 δ, g t = a) ∧ (∃ t ∈ Ioo 0 δ, g t = b) := by
  let : LocallyPathConnectedSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let : PathConnectedSpace unitInterval :=
    PathConnectedSpace.of_locallyPathConnectedSpace
  obtain ⟨f, hf, hr⟩ := perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.mp
    inferInstance H hc.isClosed
  choose p hpath using small_paths hp ha hb f hf
  let g (t : ℝ) := travel p (1 / t)
  have hg : ContinuousOn g (Ioi 0) :=
    (travel_continuous p).comp (continuousOn_const.div continuousOn_id
      (fun _ h ↦ (mem_Ioi.mp h).ne')) (fun _ h ↦ one_div_pos.mpr h)
  refine ⟨g, hg, closed_graph f hf (fun x ↦ (hr x).1) hg ?_, fun δ hδ ↦ ?_⟩
  · intro t ht
    change f ((p ⌊1 / t⌋₊).extend _) ≤ t
    exact (hpath _ _).le.trans ((one_div_le (by positivity) ht).mpr
      (Nat.lt_floor_add_one _).le)
  · obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
    rw [← Nat.cast_succ] at hn
    have ht : 1 / (↑n.succ + 1 / 2 : ℝ) < δ :=
      lt_trans (one_div_lt_one_div_of_lt (by positivity) (by linarith)) hn
    refine ⟨⟨1 / ↑n.succ, ⟨by positivity, hn⟩, ?_⟩,
      ⟨1 / (↑n.succ + 1 / 2), ⟨by positivity, ht⟩, ?_⟩⟩
    · simp only [g, one_div_one_div, travel_nat]
    · simp only [g, one_div_one_div, travel_mid]

/-- The cluster set of the oscillation is a connected compact subset of the
prescribed fiber and contains both endpoints. -/
theorem exists_cluster_continuum {H : Set (ℕ → unitInterval)} {a b : ℕ → unitInterval}
    {g : ℝ → (ℕ → unitInterval)} (hg : ContinuousOn g (Ioi 0))
    (hclosed : IsClosed {p : ℝ × (ℕ → unitInterval) |
      (p.1 = 0 ∧ p.2 ∈ H) ∨ (0 < p.1 ∧ p.2 = g p.1)})
    (hv : ∀ δ : ℝ, 0 < δ → (∃ t ∈ Ioo 0 δ, g t = a) ∧ (∃ t ∈ Ioo 0 δ, g t = b)) :
    ∃ K : Set (ℕ → unitInterval), K ⊆ H ∧ IsPreconnected K ∧ a ∈ K ∧ b ∈ K ∧
      ∀ δ : ℝ, 0 < δ → K ⊆ closure (g '' Ioo 0 δ) := by
  let C (n : ℕ) := closure (g '' Ioo 0 (1 / (n + 1 : ℝ)))
  have hanti : Antitone C := by
    intro i j hij
    exact closure_mono (image_mono (Ioo_subset_Ioo_right
      (one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.succ_le_succ hij))))
  have hK : IsPreconnected (⋂ n, C n) :=
    CompactLimits.isPreconnected_iInter C hanti (fun _ ↦ isClosed_closure.isCompact)
      (fun _ ↦ isClosed_closure) (fun _ ↦
        (isPreconnected_Ioo.image g (hg.mono Ioo_subset_Ioi_self)).closure)
  have ht (δ : ℝ) (hδ : 0 < δ) : (⋂ n, C n) ⊆ closure (g '' Ioo 0 δ) := by
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
    exact (iInter_subset C n).trans (closure_mono (image_mono (Ioo_subset_Ioo_right hn.le)))
  refine ⟨_, ?_, hK, mem_iInter.mpr fun n ↦ subset_closure (hv _ (by positivity)).1,
    mem_iInter.mpr fun n ↦ subset_closure (hv _ (by positivity)).2, ht⟩
  intro x hx
  have hm : (0, x) ∈ closure {p : ℝ × (ℕ → unitInterval) |
      (p.1 = 0 ∧ p.2 ∈ H) ∨ (0 < p.1 ∧ p.2 = g p.1)} := by
    rw [mem_closure_iff_nhds]
    intro W hW
    obtain ⟨U, hU, V, hV, huv⟩ := mem_nhds_prod_iff.mp hW
    obtain ⟨l, r, h, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hU
    obtain ⟨_, hvx, t, htr, rfl⟩ := mem_closure_iff_nhds.mp (ht r h.2 hx) V hV
    exact ⟨(t, g t), huv ⟨hsub ⟨h.1.trans htr.1, htr.2⟩, hvx⟩, Or.inr ⟨htr.1, rfl⟩⟩
  rw [hclosed.closure_eq] at hm
  exact (hm.resolve_right fun h ↦ lt_irrefl _ h.1).2

end TopologyByExample.OpenProblems.SingularFibers

end
end _Consolidated_001

-- Source: SingularFibers/Heights.lean
section _Consolidated_002

/-!
# Heights avoiding a vertical graph

For a Gδ set with at most one point per vertical fiber, we choose countably many
distinct heights and closed sets of base points where the corresponding heights
avoid the graph. At each base point the available heights are dense in the unit
interval.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.SingularFibers

private noncomputable def pickDistinct {α : Type*} (s : ℕ → Set α)
    (hs : ∀ n, (s n).Infinite) (n : ℕ) : α :=
  ((hs n).sdiff (finite_range fun i : Fin n ↦ pickDistinct s hs i)).nonempty.choose
termination_by n
decreasing_by exact i.isLt

private theorem pickDistinct_spec {α : Type*} (s : ℕ → Set α)
    (hs : ∀ n, (s n).Infinite) (n : ℕ) :
    pickDistinct s hs n ∈ s n \ range (fun i : Fin n ↦ pickDistinct s hs i) := by
  have heq : pickDistinct s hs n =
      ((hs n).sdiff (finite_range fun i : Fin n ↦ pickDistinct s hs i)).nonempty.choose := by
    conv_lhs => unfold pickDistinct
  rw [heq]
  exact Exists.choose_spec _

private theorem exists_injective_selection {α : Type*} (s : ℕ → Set α)
    (hs : ∀ n, (s n).Infinite) : ∃ r : ℕ → α, Function.Injective r ∧ ∀ n, r n ∈ s n := by
  refine ⟨pickDistinct s hs, ?_, fun n ↦ (pickDistinct_spec s hs n).1⟩
  have hne (m n : ℕ) (hmn : m < n) : pickDistinct s hs m ≠ pickDistinct s hs n := by
    intro heq
    exact (pickDistinct_spec s hs n).2 ⟨⟨m, hmn⟩, heq⟩
  intro m n heq
  rcases lt_trichotomy m n with h | h | h
  · exact (hne m n h heq).elim
  · exact h
  · exact (hne n m h heq.symm).elim

private theorem interval_open_infinite {V : Set unitInterval} (hV : IsOpen V) (hne : V.Nonempty) :
    V.Infinite := by
  have : Infinite unitInterval := Icc.infinite (zero_lt_one : (0 : ℝ) < 1)
  intro hfin
  have heq : V = univ := IsClopen.eq_univ ⟨hfin.isClosed, hV⟩ hne
  exact infinite_univ (heq ▸ hfin)

/-- Choose distinct heights with closed sets of base points at which the heights avoid the graph.
At every base point, some available height lies between any two strictly ordered heights. -/
theorem exists_heights {C : Type*} [TopologicalSpace C] {G : Set (C × unitInterval)}
    (hG : IsGδ G) (hone : ∀ c t s, (c, t) ∈ G → (c, s) ∈ G → t = s) :
    ∃ (r : ℕ → unitInterval) (D : ℕ → Set C), Function.Injective r ∧
      (∀ n, IsClosed (D n)) ∧ (∀ n c, c ∈ D n → (c, r n) ∉ G) ∧
      ∀ (c : C) (x y : unitInterval), x < y → ∃ n, c ∈ D n ∧ x < r n ∧ r n < y := by
  classical
  obtain ⟨U, hUo, hU⟩ := hG.eq_iInter_nat
  have hb := isBasis_countableBasis unitInterval
  have hbne : (countableBasis unitInterval).Nonempty := by
    obtain ⟨V, hV, -, -⟩ := hb.exists_subset_of_mem_open (mem_univ (0 : unitInterval)) isOpen_univ
    exact ⟨V, hV⟩
  obtain ⟨B, hB⟩ := (countable_countableBasis unitInterval).exists_eq_range hbne
  have hBmem (j : ℕ) : B j ∈ countableBasis unitInterval := hB.symm ▸ mem_range_self j
  obtain ⟨r, hr, hrB⟩ := exists_injective_selection (fun n ↦ B (Nat.unpair n).2) fun n ↦
    interval_open_infinite (hb.isOpen (hBmem _)) (nonempty_of_mem_countableBasis (hBmem _))
  let D (n : ℕ) := (fun c : C ↦ (c, r n)) ⁻¹' (U (Nat.unpair n).1)ᶜ
  refine ⟨r, D, hr, fun n ↦ (hUo _).isClosed_compl.preimage (continuous_id.prodMk continuous_const),
    ?_, ?_⟩
  · intro n c hc hmem
    exact hc (mem_iInter.mp (hU ▸ hmem) _)
  intro c x y hxy
  let T : Set unitInterval := {t | (c, t) ∈ G}
  have hT : T.Subsingleton := fun _ ht _ hs ↦ hone c _ _ ht hs
  have hTdense : Dense Tᶜ := by
    refine dense_iff_inter_open.mpr fun V hV hVne ↦ ?_
    obtain ⟨t, ht, hn⟩ := (interval_open_infinite hV hVne).exists_notMem_finite hT.finite
    exact ⟨t, ht, hn⟩
  let A (i : ℕ) := (fun t : unitInterval ↦ (c, t)) ⁻¹' (U i)ᶜ
  have hAclosed (i : ℕ) : IsClosed (A i) :=
    (hUo i).isClosed_compl.preimage (continuous_const.prodMk continuous_id)
  have hcover : Tᶜ ⊆ ⋃ i, A i := by
    intro t ht
    change (c, t) ∉ G at ht
    rw [hU, mem_iInter] at ht
    exact mem_iUnion.mpr (not_forall.mp ht)
  have hDense : Dense (⋃ i, interior (A i)) :=
    hT.isClosed.isOpen_compl.isGδ.dense_iUnion_interior_of_closed hTdense hAclosed hcover
  obtain ⟨t, ht⟩ := hDense.inter_open_nonempty _ isOpen_Ioo (nonempty_Ioo.mpr hxy)
  obtain ⟨i, hi⟩ := mem_iUnion.mp ht.2
  obtain ⟨V, hV, -, hsub⟩ := hb.exists_subset_of_mem_open
    (show t ∈ Ioo x y ∩ interior (A i) from ⟨ht.1, hi⟩) (isOpen_Ioo.inter isOpen_interior)
  obtain ⟨j, rfl⟩ := mem_range.mp (hB ▸ hV)
  have hpoint : r (Nat.pair i j) ∈ Ioo x y ∩ interior (A i) :=
    hsub (by simpa only [Nat.unpair_pair] using hrB (Nat.pair i j))
  refine ⟨Nat.pair i j, ?_, hpoint.1.1, hpoint.1.2⟩
  simpa only [D, A, Nat.unpair_pair, mem_preimage] using interior_subset hpoint.2

end TopologyByExample.OpenProblems.SingularFibers

end
end _Consolidated_002
