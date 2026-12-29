/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TwinBranches.Markers
public import TopologyByExample.OpenProblems.RecentProgress2
import Mathlib.Tactic

/-!
# The topology given by translations of the small sets

The neighborhoods from the selection construction are clopen. If two distinct
sequences agree below `n`, then the basic neighborhood at level `n` of either point over
the first meets the one of the point with extra integer zero over the second.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.TwinBranches

/-- The topology with the translates of the small sets as a base. -/
local instance topology : TopologicalSpace Carrier where
  IsOpen U := ∀ x ∈ U, ∃ n, ∀ u, small n u → x + u ∈ U
  isOpen_univ _ _ := ⟨0, fun _ _ ↦ trivial⟩
  isOpen_inter A B hA hB x hx := by
    obtain ⟨a, ha⟩ := hA x hx.1
    obtain ⟨b, hb⟩ := hB x hx.2
    exact ⟨max a b, fun u hu ↦ ⟨ha u (small_mono (le_max_left _ _) hu),
      hb u (small_mono (le_max_right _ _) hu)⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hU, hx⟩ := mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := hS U hU x hx
    exact ⟨n, fun u hu ↦ mem_sUnion_of_mem (hn u hu) hU⟩

/-- A basic neighborhood centered at the indicated point. -/
def box (x : Carrier) (n : ℕ) : Set Carrier := {y | small n (y - x)}

theorem clopen (x : Carrier) (n : ℕ) : IsClopen (box x n) := by
  constructor
  · constructor
    intro y hy
    obtain ⟨m, hm⟩ := stable (y - x) n
    refine ⟨m, fun u hu h ↦ hy ((hm u hu).mp ?_)⟩
    rwa [sub_add_eq_add_sub]
  · intro y hy
    obtain ⟨m, hm⟩ := stable (y - x) n
    refine ⟨m, fun u hu ↦ ?_⟩
    change small n (y + u - x)
    rw [← sub_add_eq_add_sub]
    exact (hm u hu).mpr hy

theorem basis (x : Carrier) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (box x) := by
  refine ⟨fun {s} ↦ ⟨fun h ↦ ?_, ?_⟩⟩
  · obtain ⟨U, hU, ho, hx⟩ := mem_nhds_iff.mp h
    obtain ⟨n, hn⟩ := ho x hx
    refine ⟨n, trivial, fun y hy ↦ hU ?_⟩
    simpa only [add_sub_cancel] using hn (y - x) hy
  · rintro ⟨n, -, hn⟩
    exact mem_of_superset ((clopen x n).isOpen.mem_nhds
      (show small n (x - x) by rw [sub_self]; exact small_zero n)) hn

theorem regular : RegularSpace Carrier :=
  RegularSpace.of_hasBasis basis fun x n _ ↦ (clopen x n).isClosed

theorem firstCountable : FirstCountableTopology Carrier :=
  ⟨fun x ↦ (basis x).isCountablyGenerated⟩

theorem tOne : T1Space Carrier where
  t1 x := by
    constructor
    intro y hy
    have h : ¬ ∀ n, small n (x - y) := fun h ↦ hy (sub_eq_zero.mp (small_all h)).symm
    obtain ⟨n, hn⟩ := not_forall.mp h
    refine ⟨n, fun u hu he ↦ hn ?_⟩
    change y + u = x at he
    rwa [← he, add_sub_cancel_left]

theorem translate (x : Carrier) : Continuous (fun y : Carrier ↦ x + y) := by
  refine continuous_def.mpr fun U hU y hy ↦ ?_
  obtain ⟨n, hn⟩ := hU (x + y) hy
  exact ⟨n, fun u hu ↦ show x + (y + u) ∈ U by rw [← add_assoc]; exact hn u hu⟩


private def pt (x : ℕ → ℤ) (b : ℤ) : Carrier := ((x, b), 0)

private theorem overlap {n : ℕ} {x y : ℕ → ℤ} (hne : x ≠ y)
    (h : ∀ i < n, x i = y i) (b : ℤ) :
    ∃ z, z ∈ box (pt x b) n ∧ z ∈ box (pt y 0) n := by
  classical
  let k := Nat.find (Function.ne_iff.mp hne)
  have hk : x k ≠ y k := Nat.find_spec (Function.ne_iff.mp hne)
  have hn : n ≤ k := le_of_not_gt fun hl ↦ hk (h k hl)
  let p : Entry := (x - y, b)
  let M : Table := Finsupp.single k p
  have hM : ∀ i < n, M i = 0 := fun i hi ↦
    Finsupp.single_eq_of_ne (hi.trans_le hn).ne
  have hp : Good k (M k) := by
    rw [show M k = p from Finsupp.single_eq_same]
    refine ⟨fun j hj ↦ sub_eq_zero.mpr ?_, sub_ne_zero.mpr hk⟩
    by_contra hj'
    exact Nat.find_min (Function.ne_iff.mp hne) hj hj'
  refine ⟨((x, b), M), ?_, ?_⟩
  · change small n (((x, b), M) - ((x, b), (0 : Table)))
    simp only [Prod.mk_sub_mk, sub_self, sub_zero]
    exact ⟨hM, ∅, by simp [Selects], by simp⟩
  · change small n (((x, b), M) - ((y, 0), (0 : Table)))
    simp only [Prod.mk_sub_mk, sub_zero]
    exact ⟨hM, {k}, by simpa [Selects] using hp, by simp [M, p]⟩

private theorem common_prefix (n : (ℕ → ℤ) → ℕ) :
    ∃ x y, x ≠ y ∧ n x = n y ∧ ∀ i < n x, x i = y i := by
  let code (x : ℕ → ℤ) : (k : ℕ) × (Fin k → ℤ) := ⟨n x, fun i ↦ x i⟩
  have h : ¬ Function.Injective code := by
    intro hi
    have : Countable (ℕ → ℤ) := hi.countable
    obtain ⟨u, hu⟩ := exists_surjective_nat (ℕ → ℤ)
    obtain ⟨i, hi⟩ := hu (fun j ↦ u j j + 1)
    have h' : u i i = u i i + 1 := congrFun hi i
    omega
  obtain ⟨x, y, he, hne⟩ := Function.not_injective_iff.mp h
  have hn : n x = n y := congrArg Sigma.fst he
  refine ⟨x, y, hne, hn, fun i hi ↦ ?_⟩
  have hi' : i < n y := hi.trans_eq hn
  have h' := congrArg (fun e : (k : ℕ) × (Fin k → ℤ) ↦
    if h : i < e.1 then e.2 ⟨i, h⟩ else 0) he
  simpa only [code, dite_eq_left hi, dite_eq_left hi'] using h'


private theorem no_injection {E : Type} [MetricSpace E] (f : Carrier → E)
    (hf : Continuous f) (hi : Function.Injective f) : False := by
  let r (x : ℕ → ℤ) := dist (f (pt x 0)) (f (pt x 1)) / 5
  have hr (x) : 0 < r x := div_pos (dist_pos.mpr
    (hi.ne (show pt x 0 ≠ pt x 1 by simp [pt]))) (by norm_num)
  have h (x : ℕ → ℤ) (b : ℤ) : ∃ n, ∀ z ∈ box (pt x b) n,
      dist (f z) (f (pt x b)) < r x := by
    obtain ⟨n, -, hn⟩ := (basis (pt x b)).mem_iff.mp
      (hf.continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (hr x)))
    exact ⟨n, fun _ hz ↦ hn hz⟩
  choose m hm using h
  let n x := max (m x 0) (m x 1)
  have close (x y) (hne : x ≠ y) (he : n x = n y) (hp : ∀ i < n x, x i = y i) :
      r x < r y := by
    have aux (b : ℤ) (hb : m x b ≤ n x) :
        dist (f (pt x b)) (f (pt y 0)) < r x + r y := by
      obtain ⟨z, hx, hy⟩ := overlap hne hp b
      refine lt_of_le_of_lt (dist_triangle _ (f z) _) (add_lt_add ?_ ?_)
      · rw [dist_comm]
        exact hm x b z (small_mono hb hx)
      · exact hm y 0 z (small_mono ((le_max_left _ _).trans_eq he.symm) hy)
    have h₀ := aux 0 (le_max_left _ _)
    have h₁ := aux 1 (le_max_right _ _)
    have hd := dist_triangle_right (f (pt x 0)) (f (pt x 1)) (f (pt y 0))
    have hx := hr x
    dsimp only [r] at *
    linarith
  obtain ⟨x, y, hne, he, hp⟩ := common_prefix n
  exact lt_asymm (close x y hne he hp) (close y x hne.symm he.symm
    fun i hi ↦ (hp i (hi.trans_eq he.symm)).symm)

/-- TBE-OP-3962. The group is even abelian and has a clopen base. -/
theorem op3962 : ¬ RecentProgress2.ArhangelskiiFirstCountableSemitopologicalSubmetrizable := by
  intro hall
  let : TopologicalSpace (Multiplicative Carrier) := topology
  have hs : IsSemitopologicalGroup (Multiplicative Carrier) := by
    refine ⟨fun x ↦ translate x.toAdd, fun x ↦ ?_⟩
    change Continuous (fun y : Carrier ↦ y + x.toAdd)
    simpa only [add_comm _ x.toAdd] using translate x.toAdd
  obtain ⟨t, ht, hm⟩ := (hall (Multiplicative Carrier) hs regular tOne
    firstCountable).exists_metrizable_le
  exact @no_injection (Multiplicative Carrier) (@metrizableSpaceMetric _ t hm)
    Multiplicative.ofAdd (continuous_def.mpr fun _ h ↦ ht _ h) Function.injective_id

end TopologyByExample.OpenProblems.Resolved.TwinBranches
