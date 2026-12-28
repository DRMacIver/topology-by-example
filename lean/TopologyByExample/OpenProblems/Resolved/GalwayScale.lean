/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.Scale

/-!
# Finite prefixes of a dominating scale

We use Deklan Webster's formalization of the singular-cardinal scale
theorem. Round each entry up into a cofinal set in its coordinate.
Every finite prefix ending at coordinate `n` now has at most `cf n`
possible values, strictly fewer than the cofinality of the next
coordinate. A single function can thus bound the tails of a family
of representatives chosen at every prefix length.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.Galway

open Set Filter SuccLine DominatingScale
open Cardinal hiding univ

/-- A dominating family with the size of each coordinate controlled by
the cofinality needed to bound its small subsets. -/
structure ScaleData (μ : Cardinal.{0}) where
  /-- The linearly ordered set at each coordinate. -/
  V : ℕ → Type
  [ord : ∀ n, LinearOrder (V n)]
  /-- Cardinal bound on each coordinate and its small subsets. -/
  cf : ℕ → Cardinal.{0}
  mono : StrictMono cf
  inf : ∀ n, ℵ₀ ≤ cf n
  small : ∀ n, cf n ≤ μ
  size : ∀ n, #(V n) ≤ cf n
  bounded : ∀ n, ∀ A : Set (V n), #A < cf n → ∃ x, ∀ a ∈ A, a ≤ x
  /-- Rows indexed by the successor ordinal. -/
  f : Line μ → ∀ n, V n
  dominates : ∀ g : ∀ n, V n, ∃ α, ∀ β, α ≤ β → ∀ᶠ n in atTop, g n < f β n

attribute [instance] ScaleData.ord

variable {μ : Cardinal.{0}}

theorem scaleData (S : Scale μ) : Nonempty (ScaleData μ) := by
  have hsmall (n : ℕ) : S.cf n ≤ μ := by
    by_contra! h
    have hbound (k : ℕ) : ∃ x < S.h k, n < k → ∀ α, S.f α k < x := by
      by_cases e : n < k
      · have hs : #(range fun α ↦ S.f α k) < S.cf k :=
          mk_range_le.trans_lt (mk_line.trans_lt
            ((Order.succ_le_of_lt h).trans_lt (S.strictMono e)))
        obtain ⟨x, hx, hb⟩ := S.bounded k _ (forall_mem_range.mpr fun α ↦ S.lt_h α k) hs
        exact ⟨x, hx, fun _ α ↦ hb _ (mem_range_self α)⟩
      exact ⟨_, S.lt_h (Classical.arbitrary _) k, fun h' ↦ (e h').elim⟩
    choose g hg hg' using hbound
    obtain ⟨α, hα⟩ := S.dominating g hg
    obtain ⟨k, hk, h₁⟩ := ((eventually_gt_atTop n).and (hα α le_rfl)).exists
    exact (hg' k hk α).not_ge h₁.le
  choose D hD hlt hco using S.cofinal
  have hrow (α : Line μ) (n : ℕ) : ∃ d : D n, S.f α n ≤ d.val := by
    obtain ⟨d, hd, hd'⟩ := hco n _ (S.lt_h α n)
    exact ⟨⟨d, hd⟩, hd'⟩
  choose f hf using hrow
  refine ⟨{
    V := fun n ↦ D n
    cf := S.cf
    mono := S.strictMono
    inf := S.aleph0_le
    small := hsmall
    size := hD
    f := f
    bounded := ?_
    dominates := ?_ }⟩
  · intro n A ha
    obtain ⟨x, hx, hb⟩ := S.bounded n (Subtype.val '' A)
      (by rintro _ ⟨a, -, rfl⟩; exact hlt n _ a.property) (mk_image_le.trans_lt ha)
    obtain ⟨d, hd, hx'⟩ := hco n x hx
    exact ⟨⟨d, hd⟩, fun a h ↦ (hb _ (mem_image_of_mem _ h)).le.trans hx'⟩
  · intro g
    obtain ⟨α, hα⟩ := S.dominating (fun n ↦ (g n).val) (fun n ↦ hlt n _ (g n).property)
    exact ⟨α, fun β hβ ↦ (hα β hβ).mono fun n hn ↦ hn.trans_le (hf β n)⟩

namespace ScaleData

variable (S : ScaleData μ)

include S in
theorem infinite : ℵ₀ ≤ μ := (S.inf 0).trans (S.small 0)

/-- The distinct functions of the scale. -/
abbrev Row := ↥(range S.f)

/-- A prefix includes the coordinate named by its length parameter. -/
abbrev Prefix (n : ℕ) := ∀ i : Fin (n+1), S.V i.val

/-- Restrict a row to the first n + 1 coordinates. -/
def cut (n : ℕ) (x : S.Row) : S.Prefix n := fun i ↦ x.val i.val

theorem prefix_le (n : ℕ) : #(S.Prefix n) ≤ S.cf n := by
  unfold Prefix
  rw [mk_pi]
  refine (Cardinal.prod_le_prod _ (fun _ : Fin (n+1) ↦ S.cf n)
    fun i ↦ (S.size i.val).trans (S.mono.monotone (Nat.lt_succ_iff.mp i.isLt))).trans ?_
  rw [prod_const, lift_id, lift_id, mk_fin]
  exact power_nat_le (S.inf n)

theorem prefix_power_le (n : ℕ) (J : Type) [Finite J] : #(J → S.Prefix n) ≤ S.cf n := by
  let := Fintype.ofFinite J
  rw [← power_def, mk_fintype J]
  exact (power_le_power_right (S.prefix_le n)).trans (power_nat_le (S.inf n))

theorem cut_mono {i n : ℕ} {x y : S.Row} (hin : i ≤ n)
    (h : S.cut n x = S.cut n y) : S.cut i x = S.cut i y := by
  funext k
  exact congrFun h ⟨k.val, k.isLt.trans_le (Nat.succ_le_succ hin)⟩

theorem le_of_cut {n : ℕ} {x y : S.Row} (he : S.cut n x = S.cut n y)
    (ht : ∀ k, n < k → x.val k ≤ y.val k) : x.val ≤ y.val := by
  intro k
  rcases le_or_gt k n with hk | hk
  · exact (congrFun he ⟨k, Nat.lt_succ_iff.mpr hk⟩).le
  exact ht k hk

/-- At coordinate k bound representatives chosen at shorter prefixes. -/
theorem envelope (A : ℕ → Set S.Row) (ha : ∀ n, #(A n) ≤ S.cf n) :
    ∃ g : ∀ k, S.V k, ∀ k n, n < k → ∀ x ∈ A n, x.val k ≤ g k := by
  have hs (k : ℕ) : #(⋃ n ∈ Iio k, A n) < S.cf k := by
    cases k with
    | zero => simp [aleph0_pos.trans_le (S.inf 0)]
    | succ k =>
      refine (mk_biUnion_le A _).trans_lt (lt_of_le_of_lt ?_ (S.mono (Nat.lt_succ_self k)))
      exact mul_le_of_le (S.inf k) (mk_le_aleph0.trans (S.inf k))
        (ciSup_le' fun n ↦ (ha n.val).trans (S.mono.monotone (Nat.lt_succ_iff.mp n.property)))
  choose g hg using fun k ↦ S.bounded k
    ((fun x : S.Row ↦ x.val k) '' (⋃ n ∈ Iio k, A n)) (mk_image_le.trans_lt (hs k))
  exact ⟨g, fun k n hn x hx ↦ hg k _ (mem_image_of_mem _ (mem_biUnion hn hx))⟩

/-- Only a small set of rows can fail eventual strict domination. -/
theorem exceptions (g : ∀ k, S.V k) :
    #{x : S.Row | ¬ ∀ᶠ k in atTop, g k < x.val k} ≤ μ := by
  obtain ⟨α, hα⟩ := S.dominates g
  let row (i : Line μ) : S.Row := ⟨S.f i, mem_range_self i⟩
  refine (mk_le_mk_of_subset (t := row '' Iio α) ?_).trans (mk_image_le.trans (mk_Iio_le α))
  rintro ⟨_, i, rfl⟩ hi
  exact ⟨i, lt_of_not_ge (fun h ↦ hi (hα i h)), rfl⟩

end ScaleData
end TopologyByExample.OpenProblems.Resolved.Galway
