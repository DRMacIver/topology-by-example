/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Resolved.SorgenfreyCuts
import TopologyByExample.OpenProblems.Resolved.RoundedDomain
import Mathlib.Topology.Order.Monotone

/-!
# A Scott domain for the Sorgenfrey irrationals (TBE-OP-3064)

Enumerate the missing points as q₀, q₁, … . To form an interval starting at x,
take a new record low qₙ among the rationals above x. Put the right endpoint
just beyond qₙ but below all earlier rationals larger than qₙ. At each stage n
choose endpoints from a set with irrational closure and no left-isolated points.

A pairwise intersecting family of these intervals, rounded under strict
shortening on the right, contains the infimum of its right endpoints. Indeed,
if that infimum were qₖ, every interval would straddle qₖ. Only the first k+1
stages could then occur, and the union of their endpoint sets has irrational
closure. This is a contradiction.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch01To17

namespace TopologyByExample.OpenProblems.Resolved.SorgenfreyCuts

noncomputable section

private abbrev X := {x : SorgenfreyLine // ∀ q : ℚ, x ≠ (q : SorgenfreyLine)}

private def val (x : X) : ℝ := SorgenfreyLine.toReal x.val

private theorem avoids (x : X) (q : ℚ) : val x ≠ q := by
  intro heq
  apply x.property q
  exact SorgenfreyLine.toReal.injective (heq.trans (map_ratCast _ q).symm)

private theorem gap (q : ℕ → ℝ) (n : ℕ) (s : Finset ℕ) :
    ∃ b > q n, ∀ k ∈ s, q n < q k → b ≤ q k := by
  induction s using Finset.induction_on with
  | empty => exact ⟨q n + 1, by simp, by simp⟩
  | @insert i s _ ih =>
    obtain ⟨b, hb, h⟩ := ih
    by_cases hi : q n < q i
    · refine ⟨min b (q i), lt_min hb hi, ?_⟩
      intro k hk hnk
      rcases Finset.mem_insert.mp hk with rfl | hk
      · exact min_le_right _ _
      · exact (min_le_left _ _).trans (h k hk hnk)
    · refine ⟨b, hb, ?_⟩
      intro k hk hnk
      rcases Finset.mem_insert.mp hk with rfl | hk
      · exact (hi hnk).elim
      · exact h k hk hnk

private structure Endpoints (q : ℕ → ℝ) where
  E : ℕ → Set ℝ
  inhabited : ∀ n, (E n).Nonempty
  irr : ∀ n, ∀ y ∈ closure (E n), Irrational y
  left : ∀ n, ∀ y ∈ E n, ∀ z : ℝ, z < y → ∃ w ∈ E n, z < w ∧ w < y
  above : ∀ n, ∀ y ∈ E n, q n < y
  below : ∀ n, ∀ y ∈ E n, ∀ k < n, q n < q k → y < q k

private theorem endpoints (q : ℕ → ℝ) : Nonempty (Endpoints q) := by
  choose b hb h using fun n ↦ gap q n (Finset.range n)
  choose E ne sub irr left using fun n ↦ cuts (q n) (b n) (hb n)
  exact ⟨⟨E, ne, irr, left, fun n _ hy ↦ (sub n (subset_closure hy)).1,
    fun n _ hy k hk hnk ↦ (sub n (subset_closure hy)).2.trans_le
      (h n k (Finset.mem_range.mpr hk) hnk)⟩⟩

variable {q : ℕ → ℝ}

private structure Token (e : Endpoints q) where
  a : X
  n : ℕ
  y : ℝ
  hy : y ∈ e.E n
  lo : val a < q n
  first : ∀ k < n, q k ≤ val a ∨ q n < q k

variable {e : Endpoints q}

private def basic (i : Token e) : Set X := {z | val i.a ≤ val z ∧ val z < i.y}

private def shorter (i j : Token e) : Prop := i.a = j.a ∧ i.y < j.y

private theorem small_interval (e : Endpoints q)
    (hd : ∀ a b : ℝ, a < b → ∃ n, a < q n ∧ q n < b)
    (x : X) (b : ℝ) (hb : val x < b) :
    ∃ i : Token e, i.a = x ∧ x ∈ basic i ∧ i.y < b := by
  classical
  let h := hd _ _ hb
  let m := Nat.find h
  have hm : val x < q m ∧ q m < b := Nat.find_spec h
  let h' := hd _ _ hm.1
  let n := Nat.find h'
  have hn : val x < q n ∧ q n < q m := Nat.find_spec h'
  have hmn : m < n := by
    have hle : m ≤ n := Nat.find_min' h ⟨hn.1, hn.2.trans hm.2⟩
    exact hle.lt_of_ne fun heq ↦ hn.2.ne (congrArg q heq.symm)
  have first : ∀ k < n, q k ≤ val x ∨ q n < q k := by
    intro k hk
    refine or_iff_not_imp_left.mpr fun hl ↦ hn.2.trans_le (le_of_not_gt fun hkm ↦ ?_)
    exact Nat.find_min h' hk ⟨lt_of_not_ge hl, hkm⟩
  obtain ⟨y, hy⟩ := e.inhabited n
  exact ⟨⟨x, n, y, hy, hn.1, first⟩, rfl, ⟨le_rfl, hn.1.trans (e.above n _ hy)⟩,
    (e.below n _ hy m hmn hn.2).trans hm.2⟩

private theorem basis (e : Endpoints q)
    (hd : ∀ a b : ℝ, a < b → ∃ n, a < q n ∧ q n < b) :
    IsTopologicalBasis (range (basic (e := e))) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨i, rfl⟩
    exact (SorgenfreyLine.isOpen_Ico i.a.val (SorgenfreyLine.toReal.symm i.y)).preimage
      continuous_subtypeVal
  · intro x U hx hU
    obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
    obtain ⟨b, hb, hsub⟩ := SorgenfreyLine.isOpen_iff.mp hV x.val hx
    obtain ⟨i, ha, hi, hiy⟩ := small_interval e hd x (SorgenfreyLine.toReal b) hb
    refine ⟨basic i, ⟨i, rfl⟩, hi, ?_⟩
    intro z hz
    refine hsub (show z.val ∈ Ico x.val b from ⟨?_, hz.2.trans hiy⟩)
    -- The left endpoint must agree with x.
    change val x ≤ val z
    rw [← ha]
    exact hz.1

/-- A rational in an interval excludes all stages after its own. -/
private theorem early (i : Token e) (k : ℕ) (h : val i.a < q k) (h' : q k < i.y) :
    i.n ≤ k := by
  by_contra! hkn
  have hlt := (i.first k hkn).resolve_left (not_le.mpr h)
  exact h'.asymm (e.below _ _ i.hy _ hkn hlt)

private theorem centered (e : Endpoints q)
    (cover : ∀ p : ℚ, ∃ k, q k = p) (s : Set (Token e))
    (round : ∀ i ∈ s, ∃ j ∈ s, shorter j i)
    (pair : ∀ i ∈ s, ∀ j ∈ s, (basic i ∩ basic j).Nonempty) :
    ∃ x, ∀ i ∈ s, x ∈ basic i := by
  rcases s.eq_empty_or_nonempty with rfl | hs
  · obtain ⟨y, hy⟩ := e.inhabited 0
    exact ⟨⟨SorgenfreyLine.toReal.symm y, fun p ↦ (e.irr 0 y (subset_closure hy)).ne_rat p⟩,
      by simp⟩
  let T := Token.y '' s
  have hT : T.Nonempty := hs.image _
  have lower (i) (hi : i ∈ s) : val i.a ∈ lowerBounds T := by
    rintro _ ⟨j, hj, rfl⟩
    obtain ⟨z, hz, hz'⟩ := pair i hi j hj
    exact hz.1.trans hz'.2.le
  obtain ⟨i₀, hi₀⟩ := hs
  have bdd : BddBelow T := ⟨_, lower i₀ hi₀⟩
  let r := sInf T
  have lo (i) (hi : i ∈ s) : val i.a ≤ r := le_csInf hT (lower i hi)
  have up (i) (hi : i ∈ s) : r < i.y := by
    obtain ⟨j, hj, hij⟩ := round i hi
    exact (csInf_le bdd (show j.y ∈ T from ⟨j, hj, rfl⟩)).trans_lt hij.2
  have irr (p : ℚ) : r ≠ p := by
    intro hp
    obtain ⟨k, hk⟩ := cover p
    have heq : r = q k := hp.trans hk.symm
    let F := ⋃ n ∈ Finset.range (k + 1), closure (e.E n)
    have closed : IsClosed F := isClosed_biUnion_finset fun _ _ ↦ isClosed_closure
    have sub : T ⊆ F := by
      rintro _ ⟨i, hi, rfl⟩
      have hlt : val i.a < r := (lo i hi).lt_of_ne fun h ↦ avoids _ p (h.trans hp)
      have hle : i.n ≤ k := early i k (heq ▸ hlt) (heq ▸ up i hi)
      exact mem_biUnion (Finset.mem_range.mpr (Nat.lt_succ_of_le hle)) (subset_closure i.hy)
    have hr : r ∈ F := closure_minimal sub closed (csInf_mem_closure hT bdd)
    obtain ⟨n, _, hn⟩ := mem_iUnion₂.mp hr
    exact (e.irr n _ hn).ne_rat p hp
  exact ⟨⟨SorgenfreyLine.toReal.symm r, irr⟩, fun i hi ↦ ⟨lo i hi, up i hi⟩⟩

/-- TBE-OP-3064. The subspace of irrational points of the Sorgenfrey line is
homeomorphic to the maximal elements of a bounded-complete continuous dcpo. -/
public theorem sorgenfrey_irrationals :
    DukeLutzerSorgenfreyIrrationalsScottDomainRepresentable := by
  obtain ⟨f, hf⟩ := exists_surjective_nat ℚ
  let q (n : ℕ) := (f n : ℝ)
  have cover (p : ℚ) : ∃ k, q k = p := by
    obtain ⟨k, rfl⟩ := hf p
    exact ⟨k, rfl⟩
  have hd (a b : ℝ) (h : a < b) : ∃ n, a < q n ∧ q n < b := by
    obtain ⟨p, hp, hp'⟩ := exists_rat_btwn h
    obtain ⟨k, hk⟩ := cover p
    exact ⟨k, hk.symm ▸ hp, hk.symm ▸ hp'⟩
  obtain ⟨e⟩ := endpoints q
  refine represent shorter basic ?_ ?_ ?_ ?_ (basis e hd) (centered e cover)
  · exact fun _ _ _ h g ↦ ⟨h.1.trans g.1, h.2.trans g.2⟩
  · intro i j h
    obtain ⟨w, hw, h₁, h₂⟩ := e.left j.n j.y j.hy i.y h.2
    exact ⟨{ j with y := w, hy := hw }, ⟨h.1, h₁⟩, rfl, h₂⟩
  · intro i j h x hx
    exact ⟨h.1 ▸ hx.1, hx.2.trans h.2⟩
  · intro i x hx
    obtain ⟨w, hw, h₁, h₂⟩ := e.left i.n i.y i.hy (val x) hx.2
    exact ⟨{ i with y := w, hy := hw }, ⟨rfl, h₂⟩, hx.1, h₁⟩

end

end TopologyByExample.OpenProblems.Resolved.SorgenfreyCuts
