/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelCover.Trees
import Mathlib.Data.Set.Finite.List
import Mathlib.Order.Filter.AtTopBot.Finite
import Mathlib.Order.Filter.AtTopBot.CountablyGenerated

/-!
# Thinning a domain to obtain a meagre image

For a Borel map on Baire space, thin any infinite set of integers to one
on which increasing sequences have meagre image, allowing also finitely
many exceptions. At each stage assign a separate output digit to each
possible initial segment. A tree decides a test at that digit. Thinning
the remaining integers respects all the decisions made so far.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.BorelCover

open Set Filter Topology

/-- Lists of length at most k with entries less than k. -/
private def pool (k : ℕ) : Set (List ℕ) :=
  ⋃ n ∈ Iic k, range (fun f : Fin n → Fin k ↦ List.ofFn (fun i ↦ (f i).val))

private theorem pool_finite (k : ℕ) : (pool k).Finite :=
  (finite_Iic _).biUnion fun _ _ ↦ finite_range _

private theorem in_pool {x : ℕ → ℕ} (hx : StrictMono x) {i k : ℕ}
    (h : ∀ j < i, x j ≤ k) : pre x i ∈ pool (k + 1) := by
  have hi : i ≤ k + 1 := by
    by_contra! hh
    exact (hx.id_le (k + 1)).not_gt (Nat.lt_succ_of_le (h (k + 1) hh))
  exact mem_iUnion₂.mpr ⟨i, hi, (fun j ↦ ⟨x j, Nat.lt_succ_of_le (h j j.isLt)⟩), rfl⟩

private noncomputable def code : List ℕ → ℕ := (Countable.exists_injective_nat _).choose

private theorem code_injective : Function.Injective code :=
  (Countable.exists_injective_nat _).choose_spec

private def hit (w : ℕ → List ℕ → Prop) (c : ℕ → ℕ) (n : ℕ) : Set (ℕ → ℕ) :=
  ⋃ s ∈ pool (c n + 1), {y | y (n + code s) = 0 ↔ w n s}

private theorem hit_meagre (w : ℕ → List ℕ → Prop) (c : ℕ → ℕ) :
    IsMeagre {y | ∀ᶠ n in atTop, y ∈ hit w c n} := by
  classical
  have hc (n : ℕ) : IsClosed (hit w c n) := by
    apply (pool_finite _).isClosed_biUnion
    intro s _
    exact (isClosed_discrete {m : ℕ | m = 0 ↔ w n s}).preimage
      (continuous_apply (A := fun _ : ℕ ↦ ℕ) (n + code s))
  have hm (N : ℕ) : IsMeagre (⋂ n ≥ N, hit w c n) := by
    have hclosed := isClosed_iInter fun n ↦ isClosed_iInter fun _ : n ≥ N ↦ hc n
    apply IsNowhereDense.isMeagre
    apply hclosed.isNowhereDense_iff.mpr
    by_contra! hn
    obtain ⟨x, hx⟩ := hn
    obtain ⟨k, hk⟩ := cylinder_in_open isOpen_interior hx
    let n := max k N
    let y : ℕ → ℕ := fun i ↦ if i < n then x i else
      if w n (Function.invFun code (i - n)) then 1 else 0
    have hpre : pre y k = pre x k := by
      apply congrArg List.ofFn
      funext i
      exact ite_eq_left (i.isLt.trans_le (le_max_left k N))
    obtain ⟨s, _, hs⟩ := mem_iUnion₂.mp
      (mem_iInter₂.mp (interior_subset (hk y hpre)) n (le_max_right k N))
    change y (n + code s) = 0 ↔ w n s at hs
    by_cases hw : w n s <;>
      simp [y, Function.leftInverse_invFun code_injective s, hw] at hs
  refine (isMeagre_iUnion hm).mono fun y hy ↦ ?_
  obtain ⟨N, hN⟩ := eventually_atTop.1 hy
  exact mem_iUnion.mpr ⟨N, mem_iInter₂.mpr hN⟩


private abbrev obey {u : Ultrafilter ℕ} (T : ℕ → List ℕ → Tree u)
    (n k a : ℕ) : Prop :=
  ∀ j ≤ n, ∀ s ∈ pool (k + 1), ∀ t ∈ pool (k + 1), a ∈ (T j s t).val

private theorem select {u : Ultrafilter ℕ} (hu : (u : Filter ℕ) ≤ atTop)
    (T : ℕ → List ℕ → Tree u) {B : Set ℕ} (hb : B ∈ u) :
    ∃ c : ℕ → ℕ, StrictMono c ∧ range c ⊆ B ∧ ∀ n, obey T n (c n) (c (n + 1)) := by
  have step (n k : ℕ) : ∃ a ∈ B, k < a ∧ obey T n k a := by
    have hh : (⋂ j ∈ Iic n, ⋂ s ∈ pool (k + 1), ⋂ t ∈ pool (k + 1),
        (T j s t).val) ∈ (u : Filter ℕ) :=
      (biInter_mem (finite_Iic _)).mpr fun _ _ ↦ (biInter_mem (pool_finite _)).mpr
        fun _ _ ↦ (biInter_mem (pool_finite _)).mpr fun _ _ ↦ (T _ _ _).property
    obtain ⟨a, ha, hl, h'⟩ := Filter.nonempty_of_mem
      (inter_mem hb (inter_mem (hu (eventually_gt_atTop k)) hh))
    exact ⟨a, ha, hl, fun j hj s hs t ht ↦
      mem_iInter₂.mp (mem_iInter₂.mp (mem_iInter₂.mp h' j hj) s hs) t ht⟩
  choose next hnext hlt hob using step
  obtain ⟨z, hz⟩ := Filter.nonempty_of_mem (show B ∈ (u : Filter ℕ) from hb)
  let c : ℕ → ℕ := Nat.rec z next
  refine ⟨c, strictMono_nat_of_lt_succ fun n ↦ hlt n (c n), ?_, fun n ↦ hob n (c n)⟩
  rintro _ ⟨_ | n, rfl⟩
  · exact hz
  · exact hnext n (c n)

private theorem follows_tail {u : Ultrafilter ℕ} {T : ℕ → List ℕ → Tree u}
    {c x : ℕ → ℕ} (hc : StrictMono c) (ho : ∀ n, obey T n (c n) (c (n + 1)))
    (hx : StrictMono x) (he : ∀ᶠ i in atTop, x i ∈ range c) :
    ∀ᶠ n in atTop, ∃ j, pre x j ∈ pool (c n + 1) ∧ Follows (T n (pre x j)) x j := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp he
  filter_upwards [eventually_ge_atTop (x N)] with n hn
  have ha : ∃ j, c n < x j := ⟨c n + 1, Nat.lt_of_succ_le (hx.id_le _)⟩
  let j := Nat.find ha
  have hj : c n < x j := Nat.find_spec ha
  have hsmall (k) (hk : k < j) : x k ≤ c n := not_lt.mp (Nat.find_min ha hk)
  have hn' : N < j := hx.lt_iff_lt.mp ((hn.trans (hc.id_le n)).trans_lt hj)
  refine ⟨j, in_pool hx hsmall, fun m hm ↦ ?_⟩
  obtain ⟨l, hl⟩ := hN m (hn'.le.trans hm)
  have hnl : n < l := hc.lt_iff_lt.mp (hl.symm ▸ hj.trans_le (hx.monotone hm))
  cases l with
  | zero => omega
  | succ l =>
    have hle : n ≤ l := Nat.le_of_lt_succ hnl
    rw [← hl]
    apply ho l n hle _ (in_pool hx fun i hi ↦ (hsmall i hi).trans (hc.monotone hle))
    apply in_pool hx
    intro i hi
    rcases lt_or_ge i j with hij | hij
    · exact (hsmall _ hij).trans (hc.monotone hle)
    obtain ⟨p, hp⟩ := hN i (hn'.le.trans hij)
    have hpl : p < l + 1 := hc.lt_iff_lt.mp (by rw [hp, hl]; exact hx hi)
    rw [← hp]
    exact hc.monotone (Nat.le_of_lt_succ hpl)


/-- Increasing enumerations of infinite sets almost contained in B. -/
@[expose] def cone (B : Set ℕ) : Set (ℕ → ℕ) := {x | StrictMono x ∧ ∀ᶠ i in atTop, x i ∈ B}

/-- On a sufficiently thin subcone every Borel map has meagre image. -/
theorem thin {g : (ℕ → ℕ) → ℕ → ℕ} (hg : Measurable g) {B : Set ℕ} (hB : B.Infinite) :
    ∃ C ⊆ B, C.Infinite ∧ IsMeagre (g '' cone C) := by
  have : ((atTop : Filter ℕ) ⊓ 𝓟 B).NeBot :=
    frequently_mem_iff_neBot.mp (Nat.frequently_atTop_iff_infinite.mpr hB)
  let u := Ultrafilter.of ((atTop : Filter ℕ) ⊓ 𝓟 B)
  have hu : (u : Filter ℕ) ≤ atTop := (Ultrafilter.of_le _).trans inf_le_left
  have hb : B ∈ u := ((Ultrafilter.of_le _).trans inf_le_right) (mem_principal_self B)
  let A (n : ℕ) (s : List ℕ) := {x | g x (n + code s) = 0}
  let w (n : ℕ) (s : List ℕ) := Wins u s (A n s)
  have step (n : ℕ) (s : List ℕ) : ∃ T : Tree u, ∀ x k, pre x k = s →
      Follows T x k → (x ∈ A n s ↔ w n s) := by
    by_cases h : w n s
    · obtain ⟨T, ht⟩ := show Wins u s (A n s) from h
      exact ⟨T, fun x k he hx ↦ iff_of_true (ht x k he hx) h⟩
    have hm : MeasurableSet (A n s) :=
      (measurableSet_singleton (0 : ℕ)).preimage (measurable_pi_apply _ |>.comp hg)
    obtain ⟨T, ht⟩ := (decides u hm s).resolve_left h
    exact ⟨T, fun x k he hx ↦ iff_of_false (ht x k he hx) h⟩
  choose T ht using step
  obtain ⟨c, hc, hsub, ho⟩ := select hu T hb
  refine ⟨range c, hsub, infinite_range_of_injective hc.injective, (hit_meagre w c).mono ?_⟩
  rintro _ ⟨x, ⟨hx, he⟩, rfl⟩
  filter_upwards [follows_tail hc ho hx he] with n hn
  obtain ⟨j, hp, hj⟩ := hn
  exact mem_iUnion₂.mpr ⟨_, hp, ht n _ x j rfl hj⟩

end TopologyByExample.OpenProblems.Resolved.BorelCover
