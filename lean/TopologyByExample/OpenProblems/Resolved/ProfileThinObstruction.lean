/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import all TopologyByExample.OpenProblems.Resolved.ProfileThinStates
import all TopologyByExample.OpenProblems.Resolved.ProfileThinFinite
import TopologyByExample.OpenProblems.Resolved.ProfileThinLuzin
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Two-thin sets that cannot be covered by two thin sets

Over each base sheet place two families of further sheets on
inseparable supports. Each block of three rows has one matched pair.
Assign different pairs to the base and each of the two families.
In any coloring into two thin sets, all but countably many sheets
have all their matched pairs separated. The vertical translations
would then separate two inseparable supports. This gives a negative
answer to TBE-OP-3281.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.ThinTransfer

open QagtPartQ3 Cardinal

noncomputable section

theorem coloring {G : Type} [Group G] {T : Set G}
    (h : ∃ P : Fin 2 → Set G, T ⊆ ⋃ i, P i ∧
      ∀ i, IsMThinFinitary (finitaryGroupCoarse G) 1 (P i)) :
    ∃ c : G → Fin 2, ∀ d : G, {x | x ∈ T ∧ d * x ∈ T ∧ d * x ≠ x ∧ c x = c (d * x)}.Finite := by
  classical
  obtain ⟨P, hp, ht⟩ := h
  choose c hc using show ∀ x, ∃ i, x ∈ T → x ∈ P i from by
    intro x
    by_cases hx : x ∈ T
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hp hx)
      exact ⟨i, fun _ => hi⟩
    exact ⟨0, fun h => (hx h).elim⟩
  refine ⟨c, fun d => ?_⟩
  let E := {p : G × G | p.2 = p.1 ∨ p.2 = d * p.1}
  have he : E ∈ finitaryGroupCoarse G := by
    refine ⟨{1, d}, ?_⟩
    rintro p (h | h)
    · exact ⟨1, by simp, by simpa using h⟩
    exact ⟨d, by simp, h⟩
  choose B hB using fun i => ht i E he
  refine (finite_iUnion fun i => (B i).finite_toSet).subset ?_
  rintro x ⟨hx, hy, hn, heq⟩
  refine mem_iUnion.mpr ⟨c x, ?_⟩
  by_contra hout
  obtain ⟨hf, hh⟩ := hB (c x) x (hc x hx) hout
  exact hn ((ncard_le_one_iff hf).mp hh ⟨heq.symm ▸ hc _ hy, Or.inr rfl⟩
    ⟨hc x hx, Or.inl rfl⟩)

def endRow : Bool → Fin 3
  | false => 0
  | true => 1

/-- A group of cardinality ℵ₁ with a two-thin set admitting no cover by
two thin sets, refuting TBE-OP-3281. -/
public theorem op3281 : ¬ BanakhProtasovGroupSizeAlephOneNThinPartition := by
  classical
  intro h
  obtain ⟨P, had, hp, gap⟩ := supports
  obtain ⟨c, hc⟩ := coloring (h carrier 2 _ card (by decide) (thin P had))
  let B (d : carrier) := {x | x ∈ sheets P ∧ d * x ∈ sheets P ∧ d * x ≠ x ∧ c x = c (d * x)}
  let bad := ⋃ u : Row, ⋃ v : Row, (fun a : Tag => node a u) ⁻¹' B (offset u v)
  have hbad : bad.Countable :=
    countable_iUnion fun u => countable_iUnion fun v =>
      ((hc (offset u v)).preimage (show InjOn (fun a : Tag => node a u) _ from
        fun _ _ _ _ e => (node_inj e).1)).countable
  obtain ⟨i, hi⟩ : ∃ i, i ∉ Prod.fst '' bad := by
    by_contra! hn
    exact not_countable_univ ((hbad.image Prod.fst).mono fun i _ => hn i)
  let f (j : Option Arm) (n : ℕ) (r : Fin 3) := c (node (i, j) (n,r))
  have matched {j : Option Arm} {n : ℕ} (hn : n ∈ P (i,j)) {r s : Fin 3}
      (hrs : r ≠ s) (hr : r ≠ lone (i,j)) (hs : s ≠ lone (i,j)) :
      f j n r ≠ f j n s := by
    intro he
    have hm : offset (n,r) (n,s) * node (i,j) (n,r) = node (i,j) (n,s) := by
      apply eq_div_iff_mul_eq'.mp
      apply Subtype.ext
      exact (horizontal (i,j) (u := (n,r)) (v := (n,s)) (by simp [block, hr, hs])).symm
    refine hi ⟨(i,j), mem_iUnion.mpr ⟨(n,r), mem_iUnion.mpr ⟨(n,s), ?_⟩⟩, rfl⟩
    simp only [mem_preimage, B, mem_ofPred, hm]
    exact ⟨⟨(i,j), (n,r), hn, rfl⟩, ⟨(i,j), (n,s), hn, rfl⟩,
      fun e => hrs (congrArg Prod.snd (node_inj e).2.symm), he⟩
  let C (b : Bool) := {n | n ∈ P (i, none) ∧ f none n (endRow b) ≠ f none n 2}
  have hdis : Disjoint (C false) (C true) := by
    apply disjoint_left.mpr
    rintro n ⟨hn, h₀⟩ ⟨_, h₁⟩
    have h₂ := matched hn (r := 0) (s := 1) (by decide) (by simp [lone]) (by simp [lone])
    change f none n 0 ≠ f none n 2 at h₀
    change f none n 1 ≠ f none n 2 at h₁
    omega
  have arm (b : Bool) (k : OmegaOne) : (P (i, some (b,k)) \ C b).Finite := by
    let j := some (b,k)
    let x (n : ℕ) (r : Fin 3) := node (i, none) (n,r)
    let d := node (i,j) (0,0) / x 0 0
    let D (r : Fin 3) := (fun n => x n r) ⁻¹' B d
    have hD (r : Fin 3) : (D r).Finite :=
      (hc d).preimage fun _ _ _ _ e => (Prod.mk.inj (node_inj e).2).1
    have flip (n : ℕ) (hn : n ∈ P (i,j)) (r : Fin 3) (hout : n ∉ D r) :
        f none n r ≠ f j n r := by
      intro eq
      have hm : d * x n r = node (i, j) (n,r) := by
        apply eq_div_iff_mul_eq'.mp
        apply Subtype.ext
        exact (vertical (i,none) (i,j) (0,0)).trans (vertical (i,none) (i,j) (n,r)).symm
      apply hout
      change x n r ∈ B d
      simp only [B, mem_ofPred, hm]
      exact ⟨⟨(i,none), (n,r), hp i j hn, rfl⟩, ⟨(i,j), (n,r), hn, rfl⟩,
        fun e => Option.some_ne_none _ (Prod.mk.inj (node_inj e).1).2, eq⟩
    refine ((hD (endRow b)).union (hD 2)).subset ?_
    rintro n ⟨hn, hout⟩
    by_contra hex
    have h₀ := flip n hn (endRow b) (fun e => hex (Or.inl e))
    have h₁ := flip n hn 2 (fun e => hex (Or.inr e))
    have h₂ := matched (j := j) hn (r := endRow b) (s := 2)
      (by cases b <;> decide) (by cases b <;> simp [lone, endRow, j])
      (by cases b <;> simp [lone, j])
    exact hout ⟨hp i j hn, by omega⟩
  exact gap i _ _ hdis (arm false) (arm true)

assert_standard_axioms op3281

end

end TopologyByExample.OpenProblems.Resolved.ThinTransfer
