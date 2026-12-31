/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofBranches.Palette
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer008
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer010

/-!
# Comparison profiles along branches

Use the universal tournament and the paired recursion for TBE-OP-0906. On each reserved
branch the two sequences give a common limiting profile, are uniformly ordered by the
tournament, and alternate in their prescribed linear order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.LindelofBranches

open TopologicalSpace

open Solutions.TbeOp0906 Solutions.TbeOp0906.PsiSpace

/-- Pad a finite word with zero bits. -/
def pad (w : List Bool) : Bits := fun i => if h : i < w.length then w[i] else false

open Classical in
/-- A finite word records its branch and the comparisons of its length. -/
def ink (w : List Bool) : Label := (pad w, fun j => decide (tau j w.length))

/-- Long enough initial words have the correct bits. -/
theorem pad_pre (f : Bits) {i k : ℕ} (h : i < k) : pad (pre f k) i = f i := by
  have hi : i < (pre f k).length := by simpa using h
  rw [pad, dite_eq_left hi, getElem_pre]

/-- Pointwise stabilization of comparisons implies convergence in the label space. -/
theorem tendsto_ink (f b : Bits) (k : ℕ → ℕ) (hk : Tendsto k atTop atTop)
    (ha : ∀ j n, j ≤ n → (tau j (k n) ↔ b j = true)) :
    Tendsto (fun n => ink (pre f (k n))) atTop (𝓝 (f, b)) := by
  apply Tendsto.prodMk_nhds
  · refine tendsto_pi_nhds.mpr fun i => tendsto_const_nhds.congr' ?_
    filter_upwards [hk.eventually (eventually_gt_atTop i)] with n hn
    exact (pad_pre f hn).symm
  · refine tendsto_pi_nhds.mpr fun j => tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop j] with n hn
    simp [ha j n hn]

/-- Each ordinary label can be approximated by long initial words. -/
theorem ink_dense (q : Label) :
    ∃ w : ℕ → List Bool, Tendsto (fun n => (w n).length) atTop atTop ∧
      Tendsto (fun n => ink (w n)) atTop (𝓝 q) := by
  classical
  have h (n : ℕ) : ∃ k : ℕ, n < k ∧ ∀ j ≤ n, (tau j k ↔ q.2 j = true) := by
    let F := (Finset.range (n + 1)).filter fun j => q.2 j = true
    let G := (Finset.range (n + 1)).filter fun j => q.2 j ≠ true
    have hfg : Disjoint F G := Finset.disjoint_left.mpr fun _ hf hg =>
      (Finset.mem_filter.mp hg).2 (Finset.mem_filter.mp hf).2
    obtain ⟨k, _, hkf, hkg, hf, hg⟩ := univ_tau F G (subset_univ _) (subset_univ _) hfg
    have hkn : n < k := by
      by_contra! hle
      have hkr := Finset.mem_range.mpr (Nat.lt_succ_of_le hle)
      by_cases hh : q.2 k = true
      · exact hkf (Finset.mem_filter.mpr ⟨hkr, hh⟩)
      · exact hkg (Finset.mem_filter.mpr ⟨hkr, hh⟩)
    refine ⟨k, hkn, fun j hj => ?_⟩
    have hm := Finset.mem_range.mpr (Nat.lt_succ_of_le hj)
    exact ⟨fun ht => by_contra fun h' =>
      ((isTournament_tau j k (hj.trans_lt hkn).ne).mp ht) (hg j (Finset.mem_filter.mpr ⟨hm, h'⟩)),
      fun h' => hf j (Finset.mem_filter.mpr ⟨hm, h'⟩)⟩
  choose k hk hb using h
  have hkt : Tendsto k atTop atTop :=
    tendsto_atTop_mono (fun n => (hk n).le) tendsto_id
  exact ⟨fun n => pre q.1 (k n), by simpa using hkt, tendsto_ink q.1 q.2 k hkt (fun j n => hb n j)⟩

/-- An order is assigned its own special branch. -/
def Palette.address (P : Palette) (r : Orders) : Bits := P.special (branch r.val)

/-- Distinct orders get distinct branches. -/
theorem Palette.inj (P : Palette) : Injective P.address :=
  fun _ _ h => Subtype.ext (branch_injective (P.unique h))

/-- The paired positions and their shared limiting profile. -/
structure Track (f : Bits) (r : Orders) where
  /-- Positions for the two sequences. -/
  pos : Bool → ℕ → ℕ
  /-- Common limit profile. -/
  prof : Bits
  /-- Both sequences escape all initial segments. -/
  long : ∀ b, Tendsto (pos b) atTop atTop
  /-- Uniform cross-comparisons. -/
  cross : ∀ m n, tau (pos false m) (pos true n)
  /-- Both sequences give a common limit of labels. -/
  converge : ∀ b, Tendsto (fun n => ink (pre f (pos b n))) atTop (𝓝 (f, prof))
  /-- Alternating order comparisons. -/
  even : ∀ n, Even n → r.val (node f (pos false n)) (node f (pos true n))
  /-- Alternating order comparisons in the other direction. -/
  odd : ∀ n, ¬Even n → r.val (node f (pos true n)) (node f (pos false n))

/-- The universal tournament yields a paired track for every prescribed order. -/
theorem exists_track (f : Bits) (r : Orders) : Nonempty (Track f r) := by
  let R (x y : ℕ) := r.val (node f x) (node f y)
  have hr : IsStrictLinear R :=
    ⟨fun _ => r.property.irrefl _, fun _ _ _ => r.property.trans _ _ _,
      fun _ _ h => r.property.total _ _ fun e => h (node_injective _ e)⟩
  obtain ⟨M, x, y, hs⟩ := exists_seq hr univ_tau
  have hu (j : ℕ) : ∃ b : Bool, ∀ n ≥ j,
      (tau j (x n) ↔ b = true) ∧ (tau j (y n) ↔ b = true) := by
    rcases seq_sideT hs j with h | h
    · exact ⟨true, fun n hn => ⟨iff_of_true (h n hn).1 rfl, iff_of_true (h n hn).2 rfl⟩⟩
    · exact ⟨false, fun n hn =>
        ⟨iff_of_false (h n hn).1 (by decide), iff_of_false (h n hn).2 (by decide)⟩⟩
  choose b hb using hu
  have hx := (seq_x_injective hs).nat_tendsto_atTop
  have hy := (seq_y_injective hs).nat_tendsto_atTop
  refine ⟨⟨fun c => if c then y else x, b, ?_, seq_dom hs, ?_,
    fun n => (hs n).even, fun n => (hs n).odd⟩⟩
  · rintro (_ | _)
    · exact hx
    · exact hy
  · rintro (_ | _)
    · exact tendsto_ink f b x hx (fun j n hn => (hb j n hn).1)
    · exact tendsto_ink f b y hy (fun j n hn => (hb j n hn).2)

end TopologyByExample.OpenProblems.Resolved.LindelofBranches
