/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.GalwayOpen
public import TopologyByExample.OpenProblems.Resolved.HereditaryTests

/-!
# Small hereditary Lindelöf degree of the parameter space

Each open neighbourhood in the parameter space has a finite set of
relevant addresses, a common prefix length and finitely many discrete
labels at these addresses. Thin out a long sequence until all three
are fixed. The comparable pair lemma applied at the relevant addresses
then puts a later point inside an earlier neighbourhood.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.Galway.ScaleData

open Set SuccLine
open Cardinal hiding univ

variable {μ : Cardinal.{0}} {S : ScaleData μ} {I : Type}

private theorem cylinder {V : Set (I → Tile S)} (ho : IsOpen V)
    {x : I → Tile S} (hx : x ∈ V) :
    ∃ J : Finset I, ∃ n : ℕ, ∀ y : I → Tile S,
      (∀ j ∈ J, (y j).2 = (x j).2 ∧ (y j).1 ∈ cone (x j).1 n) → y ∈ V := by
  obtain ⟨J, u, hu, hs⟩ := isOpen_pi_iff.mp ho x hx
  have h (j : J) : ∃ n, ∀ b ∈ cone (x j).1 n, (b, (x j).2) ∈ u j := by
    have hopen : IsOpen ((fun b : Point S true ↦ (b, (x j).2)) ⁻¹' u j) :=
      (hu _ j.property).1.preimage (continuous_id.prodMk continuous_const)
    exact cone_basis hopen (show (x j).1 ∈ _ from (hu _ j.property).2)
  choose n hn using h
  refine ⟨J, Finset.univ.sup n, fun y hy ↦ hs ?_⟩
  intro j hj
  obtain ⟨he, hc⟩ := hy j hj
  have hle : n ⟨j, hj⟩ ≤ Finset.univ.sup n := Finset.le_sup (f := n) (Finset.mem_univ _)
  have hm : ((y j).1, (x j).2) ∈ u j := hn ⟨j, hj⟩ _ (cone_mono _ hle hc)
  rw [← he] at hm
  exact hm

variable (S)

theorem good_power (hI : #I ≤ μ) : Good μ (I → Tile S) := by
  intro f U ho hu
  choose J n hn using fun i ↦ cylinder (ho i) (hu i)
  have hs : #(Finset I) ≤ μ := by
    rcases finite_or_infinite I with h | h
    · exact mk_le_aleph0.trans S.infinite
    · exact (mk_finset_of_infinite I).le.trans hI
  have hl : Large (univ : Set (Line μ)) := fun a ↦ by
    obtain ⟨b, hb⟩ := exists_gt' S.infinite a
    exact ⟨b, mem_univ _, hb⟩
  obtain ⟨T, ht⟩ := large_fibre S.infinite hl J hs
  let M (i : Line μ) := (n i, fun j : T ↦ (f i j).2)
  obtain ⟨m, hm⟩ := large_fibre S.infinite ht M (mk_le_aleph0.trans S.infinite)
  obtain ⟨i, hi, j, hj, hlt, hp⟩ :=
    S.comparable (fun i (t : T) ↦ (f i t).1.row) hm m.1
  refine ⟨i, j, hlt, hn i (f j) ?_⟩
  have he : M j = M i := hj.2.trans hi.2.symm
  have hn' : n i = m.1 := congrArg Prod.fst hi.2
  rw [hi.1.2, hn']
  intro k hk
  let t : T := ⟨k, hk⟩
  exact ⟨congrFun (congrArg Prod.snd he) t, (hp t).2.symm, (hp t).1⟩

/-- Countably many open codes can still be used at once. -/
theorem good_sequences : Good μ (ℕ → μ.out → Tile S) := by
  have hI : #(ℕ × μ.out) ≤ μ := by
    rw [mk_prod, lift_id, lift_id, mk_out, mk_nat]
    exact mul_le_of_le S.infinite S.infinite le_rfl
  let curry (g : ℕ × μ.out → Tile S) (n : ℕ) (i : μ.out) := g (n, i)
  have hc : Continuous curry :=
    continuous_pi fun n ↦ continuous_pi fun i ↦ continuous_apply (n, i)
  intro f V ho hu
  exact S.good_power hI (fun a p ↦ f a p.1 p.2) (fun a ↦ curry ⁻¹' V a)
    (fun a ↦ (ho a).preimage hc) hu

end TopologyByExample.OpenProblems.Resolved.Galway.ScaleData
