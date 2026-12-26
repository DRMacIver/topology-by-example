/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.TinyBundle008
public import TopologyByExample.OpenProblems.Resolved.CircleLogs
public import TopologyByExample.OpenProblems.Resolved.CrookedLoops
public import TopologyByExample.OpenProblems.Resolved.CrookedCube
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.OpenProblems.Resolved.NestedCriterion
import TopologyByExample.OpenProblems.Resolved.PolyhedralRoots
import Mathlib.Tactic

/-!
# A continuum of large dimension without infinitely divisible maps to the circle

We construct a closed connected subset `X` of the Hilbert cube with three properties. Of two
subcontinua of `X` which meet, one contains the other. The covering dimension of `X` is greater than
one. A map of `X` to the circle which has continuous `m`-th roots for arbitrarily large `m` has a
continuous logarithm.

The set is the intersection of a decreasing sequence of connected finite unions of convex sets,
which belongs to a dense sequence of piecewise affine functions. A map of `X` to the circle and a
root of it extend to members of the sequence, and the root descends to all earlier members.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.ConvexPieces

open CircleLogs CrookedLoops

/-- A function which agrees with the zigzag function of a coordinate is crooked. -/
theorem crooked_of_zig {X : Type*} [TopologicalSpace X] {s : X → unitInterval} (hs : Continuous s)
    {v : X → ℝ} (h : ∀ x, zig (s x) = v x) : Crooked v := by
  have hs' : Continuous fun x ↦ (s x : ℝ) := continuous_subtypeVal.comp hs
  have h0 : ∀ x, (s x : ℝ) ≤ 1 / 3 → v x = -(1 / 2) + 4 * s x := fun x hx ↦ by
    rw [← h, zig_of_le hx]
  have h1 : ∀ x, 1 / 3 ≤ (s x : ℝ) → (s x : ℝ) ≤ 2 / 3 → v x = 3 / 2 + -2 * s x :=
    fun x hx hx' ↦ by rw [← h, zig_of_mem hx hx']
  have h2 : ∀ x, 2 / 3 ≤ (s x : ℝ) → v x = -(5 / 2) + 4 * s x := fun x hx ↦ by
    rw [← h, zig_of_ge hx]
  refine ⟨![{x | (s x : ℝ) ≤ 1 / 3}, {x | 1 / 3 ≤ (s x : ℝ) ∧ (s x : ℝ) ≤ 2 / 3},
    {x | 2 / 3 ≤ (s x : ℝ)}], fun i ↦ ?_, fun x ↦ ?_, fun x hx ↦ ?_, fun x hx ↦ ?_, fun x hx ↦ ?_,
    fun x hx hx' ↦ ?_, fun x hx hx' ↦ ?_, fun x hx hx' ↦ ?_⟩
  · fin_cases i
    exacts [isClosed_le hs' continuous_const, (isClosed_le continuous_const hs').inter
      (isClosed_le hs' continuous_const), isClosed_le continuous_const hs']
  · rcases le_total (s x : ℝ) (1 / 3) with h3 | h3
    · exact ⟨0, h3⟩
    · rcases le_total (s x : ℝ) (2 / 3) with h4 | h4
      exacts [⟨1, h3, h4⟩, ⟨2, h4⟩]
  · have h3 : (s x : ℝ) ≤ 1 / 3 := hx
    linarith [h0 x h3]
  · have h3 : 1 / 3 ≤ (s x : ℝ) ∧ (s x : ℝ) ≤ 2 / 3 := hx
    rw [h1 x h3.1 h3.2]
    constructor <;> linarith [h3.1, h3.2]
  · have h3 : 2 / 3 ≤ (s x : ℝ) := hx
    linarith [h2 x h3]
  · have h3 : (s x : ℝ) ≤ 1 / 3 := hx
    have h4 : 1 / 3 ≤ (s x : ℝ) ∧ (s x : ℝ) ≤ 2 / 3 := hx'
    linarith [h0 x h3, h4.1]
  · have h3 : 2 / 3 ≤ (s x : ℝ) := hx'
    have h4 : 1 / 3 ≤ (s x : ℝ) ∧ (s x : ℝ) ≤ 2 / 3 := hx
    linarith [h1 x h4.1 h4.2]
  · have h3 : (s x : ℝ) ≤ 1 / 3 := hx
    have h4 : 2 / 3 ≤ (s x : ℝ) := hx'
    linarith

/-- A root of a map on a member of the sequence descends to the earlier members. -/
theorem descend {d : ℕ → ℕ} {v : ℕ → Q → ℝ} {K : ℕ → Set Q}
    (hK : ∀ j, IsStage (height d j) (K j)) (hs : ∀ j, IsStep (height d j) (v j) (K j) (K (j + 1)))
    {g : Q → Circle} {m : ℕ} (hm : m ≠ 0) (i k : ℕ) (hg : ContinuousOn g (K i))
    (h : ∃ r : Q → Circle, ContinuousOn r (K (i + k)) ∧ ∀ x ∈ K (i + k), r x ^ m = g x) :
    ∃ r : Q → Circle, ContinuousOn r (K i) ∧ ∀ x ∈ K i, r x ^ m = g x := by
  have hanti : Antitone K := antitone_nat_of_succ_le fun j ↦ (hs j).subset
  induction k with
  | zero => exact h
  | succ k ih =>
    obtain ⟨r, hr, hrg⟩ := h
    exact ih ((hs (i + k)).cuts.exists_root le_rfl (hK _).polyhedral.free (hK _).polyhedral.isClosed
      (hK (i + k + 1)).polyhedral.isClosed (hg.mono (hanti (Nat.le_add_right i k))) hm hr hrg)

/-- A map of the intersection to the circle with roots of arbitrarily large order has a
logarithm. -/
theorem inessential_of_roots {d : ℕ → ℕ} {v : ℕ → Q → ℝ} {K : ℕ → Set Q}
    (hK : ∀ j, IsStage (height d j) (K j)) (hs : ∀ j, IsStep (height d j) (v j) (K j) (K (j + 1)))
    {f : ↥(⋂ j, K j) → Circle} (hf : Continuous f)
    (h : ∀ M : ℕ, ∃ m ≥ M, ∃ r : ↥(⋂ j, K j) → Circle, Continuous r ∧ ∀ x, r x ^ m = f x) :
    Inessential f := by
  classical
  have hanti : Antitone K := antitone_nat_of_succ_le fun j ↦ (hs j).subset
  have hcl : ∀ j, IsClosed (K j) := fun j ↦ (hK j).polyhedral.isClosed
  have hnhds : ∀ O : Set Q, IsOpen O → (⋂ j, K j) ⊆ O → ∃ j, K j ⊆ O := fun O hO hXO ↦
    exists_subset_nhds_of_isCompact' hanti.directed_ge (fun j ↦ (hcl j).isCompact) hcl
      (hO.mem_nhdsSet.2 hXO)
  have hXc : IsClosed (⋂ j, K j) := isClosed_iInter hcl
  let ext : (↥(⋂ j, K j) → Circle) → Q → Circle := fun f x ↦
    if hx : x ∈ ⋂ j, K j then f ⟨x, hx⟩ else 1
  have hext : ∀ f (x : ↥(⋂ j, K j)), ext f x.val = f x := fun f x ↦ dite_eq_left x.property
  have hextc : ∀ f, Continuous f → ContinuousOn (ext f) (⋂ j, K j) := fun f hf ↦
    continuousOn_iff_continuous_domRestrict.2 (hf.congr fun x ↦ (hext f x).symm)
  obtain ⟨O, g, hO, hXO, hg, hgf⟩ := CircleRoots.exists_extend_nhds hXc (hextc f hf)
  obtain ⟨i, hi⟩ := hnhds O hO hXO
  have hXi : (⋂ j, K j) ⊆ K i := iInter_subset _ i
  obtain ⟨t, ht, hte⟩ := (hK i).polyhedral.inessential_of_roots (hg.mono hi) fun M ↦ by
    obtain ⟨m, hm, r, hr, hrf⟩ := h (M + 1)
    have hm0 : m ≠ 0 := by omega
    refine ⟨m, by omega, ?_⟩
    obtain ⟨O', z, hO', hXO', hz, hzg⟩ := CircleRoots.exists_root_nhds
      (L := (Subtype.val ⁻¹' (⋂ j, K j) : Set (K i))) (g := fun x ↦ g x)
      (r := fun x ↦ ext r x) (hXc.preimage continuous_subtypeVal)
      (continuousOn_iff_continuous_domRestrict.1 (hg.mono hi))
      ((hextc r hr).comp continuous_subtypeVal.continuousOn fun x hx ↦ hx) hm0 fun x hx ↦ by
        rw [hgf _ hx, hext r ⟨x, hx⟩, hext f ⟨x, hx⟩, hrf]
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hO'
    obtain ⟨l, hl⟩ := hnhds W hW fun x hx ↦ hXO' (a := ⟨x, hXi hx⟩) hx
    refine descend hK hs hm0 i l (hg.mono hi)
      ⟨fun x ↦ if hx : x ∈ K i then z ⟨x, hx⟩ else 1, ?_, fun x hx ↦ ?_⟩
    · have hsub : K (i + l) ⊆ K i := hanti (Nat.le_add_right i l)
      refine continuousOn_iff_continuous_domRestrict.2 ?_
      refine (hz.comp_continuous (f := fun x : K (i + l) ↦ (⟨x.val, hsub x.property⟩ : K i))
        (by fun_prop) fun x ↦ hl (hanti (Nat.le_add_left l i) x.property)).congr fun x ↦ ?_
      simp only [comp_apply, domRestrict_apply, hsub x.property, dite_true]
    · have hxi : x ∈ K i := hanti (Nat.le_add_right i l) hx
      simp only [hxi, dite_true]
      exact hzg ⟨x, hxi⟩ (hl (hanti (Nat.le_add_left l i) hx))
  refine ⟨fun x ↦ t ⟨x.val, hXi x.property⟩, by fun_prop, fun x ↦ ?_⟩
  exact ((hgf _ x.property).trans (hext f x)).symm.trans (hte ⟨x.val, hXi x.property⟩)

/-- The continuum. -/
theorem exists_continuum : ∃ X : Set Q, IsClosed X ∧ IsConnected X ∧ HasNestedSubcontinua X ∧
    ¬ CoveringDimLe 1 X ∧ ∀ f : X → Circle, Continuous f →
      (∀ M : ℕ, ∃ m ≥ M, ∃ r : X → Circle, Continuous r ∧ ∀ x, r x ^ m = f x) →
      Inessential f := by
  obtain ⟨u, d, hu, hdense⟩ := exists_dense_sequence
  let v : ℕ → Q → ℝ := fun j x ↦
    max (-(2 / 5) + 0 * (x 0 : ℝ)) (min (7 / 5 + 0 * (x 0 : ℝ)) (u j x))
  have hve : ∀ j x, v j x = max (-(2 / 5)) (min (7 / 5) (u j x)) := fun j x ↦ by
    simp only [v, zero_mul, add_zero]
  have hv : ∀ j, IsPiecewise (d j + 1) (v j) := fun j ↦
    (isPiecewise_coord (Nat.succ_pos _) _ _).max
      ((isPiecewise_coord (Nat.succ_pos _) _ _).min ((hu j).mono (Nat.le_succ _)))
  obtain ⟨K, hK, hs⟩ := exists_tower (d := fun j ↦ d j + 1) hv (fun j x ↦ by
    rw [hve]
    exact lt_max_of_lt_left (by norm_num)) fun j x ↦ by
      rw [hve]
      exact max_lt (by norm_num) (min_lt_of_left_lt (by norm_num))
  have hanti : Antitone K := antitone_nat_of_succ_le fun j ↦ (hs j).subset
  have hcl : ∀ j, IsClosed (K j) := fun j ↦ (hK j).polyhedral.isClosed
  have hXc : IsClosed (⋂ j, K j) := isClosed_iInter hcl
  have : CompactSpace ↥(⋂ j, K j) := isCompact_iff_compactSpace.1 hXc.isCompact
  refine ⟨⋂ j, K j, hXc, CompactLimits.isConnected_iInter K hanti
    (fun j ↦ (hcl j).isCompact) hcl
    (fun j ↦ ⟨(hK j).nonempty, (hK j).preconnected⟩), nested_of_crooked fun w hw ↦ ?_,
    not_coveringDimLe_one fun O hO hXO ↦ ?_, fun f hf ↦ inessential_of_roots hK hs hf⟩
  · obtain ⟨S, hS, hSw, hSb⟩ := exists_extend_real hXc.isClosedEmbedding_subtypeVal
      (s := fun x ↦ w x - 1 / 2) (by fun_prop) zero_le_one fun x ↦
        abs_le.2 ⟨by linarith [(hw x).1], by linarith [(hw x).2]⟩
    obtain ⟨j, hj⟩ := hdense ⟨fun x ↦ S x + 1 / 2, by fun_prop⟩ (1 / 15) (by norm_num)
    refine ⟨fun x ↦ v j x, crooked_of_zig (s := fun x ↦ x.val (height (fun j ↦ d j + 1) j))
      ((continuous_apply _).comp continuous_subtypeVal)
      fun x ↦ (hs j).zig_eq x (mem_iInter.1 x.property (j + 1)), fun x ↦ ?_⟩
    have h1 : |(S x + 1 / 2) - u j x| < 1 / 15 :=
      (ContinuousMap.dist_apply_le_dist x.val).trans_lt hj
    have h2 := hSw x
    have h3 := hw x
    rw [abs_lt] at h1 ⊢
    beta_reduce
    rw [hve]
    constructor
    · rcases le_total (7 / 5) (u j x) with h4 | h4
      · have := le_max_right (-(2 / 5)) (min (7 / 5) (u j x))
        rw [min_eq_left h4] at this ⊢
        linarith
      · have := le_max_right (-(2 / 5)) (min (7 / 5) (u j x))
        rw [min_eq_right h4] at this ⊢
        linarith
    · have h5 : max (-(2 / 5)) (min (7 / 5) (u j x)) < w x + 1 / 6 :=
        max_lt (by linarith) ((min_le_right _ _).trans_lt (by linarith))
      linarith
  · obtain ⟨j, hj⟩ := exists_subset_nhds_of_isCompact' hanti.directed_ge
      (fun j ↦ (hcl j).isCompact) hcl (hO.mem_nhdsSet.2 hXO)
    exact ⟨_, (hK j).essential O hO hj⟩

end TopologyByExample.OpenProblems.Resolved.ConvexPieces
