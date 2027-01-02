/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartSquareLifts
public import TopologyByExample.Theorems.CountableChartSupports
public import TopologyByExample.Theorems.LocalCompactCharts
import Mathlib.Topology.WithTopology

/-!
# Free countable subgroups under compactness of point closures

Use the final topology of the chosen multiplication homotopies. The
shrunk sets are open in this topology, and the identity map back to the
original topology is continuous. Thus the lifted charts use exactly
the original parallel-path comparisons.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace WithTopology
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [t : TopologicalSpace X]

private theorem free_from_tested_charts (x : X) (H : Subgroup (FundamentalGroup X x))
    (p : H → Path x x) (hp : ∀ a, Path.Homotopic.Quotient.mk (p a) = a.val.toPath)
    (F : ∀ a b, Path.Homotopy (p (a * b)) ((p b).trans (p a)))
    (v : ∀ {a b : X}, Path a b → FundamentalGroup X x)
    (ht : ∀ {a b c : X} (p : Path a b) (q : Path b c), v (p.trans q) = v q * v p)
    (hl : ∀ q : Path x x, v q = FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk q))
    (hh : ∀ {a b : X} (p q : Path a b), p.Homotopic q → v p = v q)
    (U : ℕ → Set X) (g : ℕ → X → FundamentalGroup X x)
    (hu : ∀ i a b, IsOpen ((F a b) ⁻¹' U i))
    (hv : ∀ i {a b : X} (q : Path a b), (∀ s, q s ∈ U i) → (g i b)⁻¹ * g i a = v q)
    (hc : ∀ a b z, ∃ i, F a b z ∈ U i)
    (hord : ∀ z i j k, z ∈ U i → z ∈ U j → z ∈ U k → i = j ∨ i = k ∨ j = k) :
    IsFreeGroup H := by
  let τ : TopologicalSpace X := ⨆ a, ⨆ b, coinduced (F a b) inferInstance
  let : TopologicalSpace X := t
  let Y := WithTopology X τ
  let e := toTopology τ
  have hτ : τ ≤ t :=
    iSup_le fun a ↦ iSup_le fun b ↦ (F a b).continuous.coinduced_le
  let c : C(Y, X) := ⟨ofTopology, ⟨fun _ ho ↦
    (WithTopology.isOpen_iff τ).mpr (hτ _ ho)⟩⟩
  have hcF (a b : H) : Continuous (e ∘ F a b) := by
    refine ⟨fun O hO ↦ ?_⟩
    have h := (WithTopology.isOpen_iff τ).mp hO
    exact isOpen_iSup_iff.mp (isOpen_iSup_iff.mp h a) b
  have hcp (a : H) : Continuous (e ∘ p a) := by
    have h : (fun s : I ↦ e (F a 1 (0, s))) = e ∘ p a := by
      ext s
      simp [(F a 1).apply_zero, e]
    rw [← h]
    exact (hcF a 1).comp (continuous_const.prodMk continuous_id)
  let q (a : H) : Path (e x) (e x) :=
    ⟨⟨_, hcp a⟩, congrArg e (p a).source, congrArg e (p a).target⟩
  have eq (a : H) : (q a).map c.continuous = p a := by ext; rfl
  let J (a b : H) : Path.Homotopy (q (a * b)) ((q b).trans (q a)) :=
    { toFun := e ∘ F a b
      continuous_toFun := hcF a b
      map_zero_left := fun s ↦ congrArg e ((F a b).apply_zero s)
      map_one_left := fun s ↦ by
        apply ofTopology_injective τ
        change F a b (1, s) = (((q b).trans (q a)).map c.continuous) s
        rw [(F a b).apply_one, Path.map_trans, eq, eq]
        rfl
      prop' := fun u s hs ↦ congrArg e ((F a b).prop' u s hs) }
  let V (i : ℕ) := c ⁻¹' U i
  have hV (i) : IsOpen (V i) := by
    apply (WithTopology.isOpen_iff τ).mpr
    exact isOpen_iSup_iff.mpr fun a ↦ isOpen_iSup_iff.mpr fun b ↦
      isOpen_coinduced.mpr (hu i a b)
  refine FreeCharts.free_of_squares q J (fun r ↦ v (r.map c.continuous)) ?_ ?_ ?_
    V (fun i ↦ g i ∘ c) hV ?_ (fun a b z ↦ hc a b z)
    (fun z ↦ hord (c z))
  · intro a
    rw [eq, hl, hp]
  · intro a b d r s
    rw [Path.map_trans, ht]
  · exact fun r s h ↦ hh _ _ (h.map c)
  · exact fun i {_ _} r h ↦ hv i (r.map c.continuous) h

/-- With local homotopy of parallel paths and dimension at most one,
every countable subgroup of every fundamental group is free under either
local relative compactness or compact point closures and meta-Lindelöfness. -/
theorem isFreeGroup_countable_subgroup_of_compactPoints
    [DimAtMostOneSpace X]
    (hcl : (MetaLindelofSpace X ∧ CompactPointClosures X) ∨ LocallyRelativelyCompactSpace X)
    (hs : CWComplexes.SemilocallySimple X) (x : X)
    (H : Subgroup (FundamentalGroup X x)) [Countable H] : IsFreeGroup H := by
  classical
  choose p hp using fun a : H ↦ Path.Homotopic.Quotient.mk_surjective a.val.toPath
  have rel (a b : H) : (p (a * b)).Homotopic ((p b).trans (p a)) := by
    apply Path.Homotopic.Quotient.eq.mp
    rw [hp, Path.Homotopic.Quotient.mk_trans, hp, hp]
    rfl
  let F (a b : H) : Path.Homotopy (p (a * b)) ((p b).trans (p a)) := (rel a b).some
  let : TopologicalSpace (H × H) := ⊥
  let : DiscreteTopology (H × H) := ⟨rfl⟩
  let f (z : (H × H) × I × I) := F z.1.1 z.1.2 z.2
  have hf : Continuous f :=
    continuous_prod_of_discrete_left.mpr fun z ↦ (F z.1 z.2).continuous
  obtain ⟨W, g, v, ho, hw, hg, ht, hl, -, hh⟩ := FreeCharts.routes x hs
  rcases hcl with ⟨hm, hcl⟩ | hloc
  · obtain ⟨U, r, hu, hr, hc, hord⟩ := TailDimension.family_cover hcl hf W ho hw
    exact free_from_tested_charts x H p hp F v ht hl hh U (g ∘ r)
      (fun i a b ↦ hu i (a, b)) (fun i {_ _} q h ↦ hg _ q fun s ↦ hr i (h s))
      (fun a b z ↦ hc ((a, b), z)) hord
  obtain ⟨U, r, hu, hr, hc, hord⟩ := TailDimension.local_compact_charts
    (isLindelof_range hf) (range_nonempty f) W ho hw
  exact free_from_tested_charts x H p hp F v ht hl hh U (g ∘ r)
    (fun i a b ↦ (hu i).preimage (F a b).continuous)
    (fun i {_ _} q h ↦ hg _ q fun s ↦ hr i (h s))
    (fun a b z ↦ hc _ (mem_range_self ((a, b), z))) hord

end TopologyByExample
