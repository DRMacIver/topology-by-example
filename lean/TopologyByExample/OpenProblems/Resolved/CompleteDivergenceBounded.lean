/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceBlocks

/-!
# Bounded families of exits

In A. Dow's *Compact C-closed spaces need not be sequential*, to handle a bounded
positive family, schedule the branch and a bound after the family appears. It is
enough to know that each test in this block still agrees with the final table.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Iteration.Plan

open TopologyByExample.Forcing TransitiveModel Slots

variable {M : CTM.{u}} {P : Test.{u}} {D : Plan M} {B : Book M} {G : Set ZFSet.{u}}
  {b d α r R Y : ZFSet.{u}}

/-- Agreement of the individual tests on the given branch, at all its blocks. -/
def Agrees (D : Plan M) (P : Test.{u}) (B : Book M) (G : Set ZFSet.{u}) (r R : ZFSet.{u}) :=
  ∀ b ∈ aleph2In M.carrier, D.S.branch B G b = r →
    ∀ α (hα : α ∈ aleph2In M.carrier), α = slot (aleph1In M.carrier) b (aleph1In M.carrier) →
      ∀ hK : IsGeneric (B.poset (B.index_lt hα)) (B.res G α),
        ∀ i ∈ aleph1In M.carrier, ∀ j ∈ aleph1In M.carrier,
          P (M.extend _ hK).carrier D.param
            (genericSet (B.poset (B.index_lt hα)) (B.res G α)) b i j ↔ ZFSet.pair i j ∈ R

/-- A valid scheduled bound is read correctly by the block's last stage. -/
theorem limit_of_bound (hb : b ∈ aleph2In M.carrier) (hα : α ∈ aleph2In M.carrier)
    (hba : b ⊆ α) (hK : IsGeneric (B.poset (B.index_lt hα)) (B.res G α))
    (hh : D.S.Bound B G b d) :
    Limit (aleph1In M.carrier) D.S.f (genericSet (B.poset (B.index_lt hα)) (B.res G α)) b d := by
  refine Or.inl ⟨hh.1, fun x hx ↦ ?_⟩
  rw [D.S.column_iff (B.index_lt hα) hK hb hx 1, Schedule.entry,
    Book.res_res (B.index_lt hα) (B.index_lt hb) hba]
  exact hh.2 x hx

/-- Every bounded positive family has an infinite subset eventually passing
each test, provided that the final tests agree with their earlier readings. -/
theorem Runs.diagonalizes (h : D.Runs P B) (hP : Uniform P)
    (hG : IsGeneric (B.poset B.index_top) G)
    (hr : r ∈ (M.extend _ hG).carrier) (hrs : r ⊆ aleph1In M.carrier)
    (hd : d ∈ aleph1In M.carrier) (hy : Y ∈ (M.extend _ hG).carrier) (hys : Y ⊆ d)
    (ha : D.Agrees P B G r R) (hf : ∀ i ∈ d, ZFSet.pair i i ∉ R)
    (hp : Promise.Positive (M.extend _ hG).carrier (aleph1In M.carrier) R Y) :
    ∃ Z ∈ (M.extend _ hG).carrier, Z ⊆ Y ∧ ¬IsFiniteIn (M.extend _ hG).carrier Z ∧
      ∀ j ∈ aleph1In M.carrier, ∃ s ∈ b3FinSubsetsIn (M.extend _ hG).carrier d,
        ∀ i ∈ Z, i ∉ s → ZFSet.pair i j ∈ R := by
  have hs := isOrdinal_aleph1In.isTransitive _ hd
  obtain ⟨b, hb, -, he, hh, hY⟩ := D.S.branch_often B hG hr hrs hd hy
    (fun _ hi ↦ hs (hys hi)) (omega_subset_alephNatIn 2 ZFSet.omega_zero)
  let α := slot (aleph1In M.carrier) b (aleph1In M.carrier)
  have hα : α ∈ aleph2In M.carrier := slot_mem hb (ZFSet.mem_insert _ _)
  have hba : b ⊆ α := B.subset_of_mem (B.index_lt hα) (after hb isOrdinal_aleph1In)
  have hg := Book.res_generic B.index_top (B.index_lt hb) (B.index_subset (B.index_lt hb)) hG
  have hK := Book.res_generic B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα)) hG
  have hyl := Book.stage_mono (B.index_lt hα) (B.index_lt hb) hba hK hg (hY hg)
  have hl := limit_of_bound hb hα hba hK hh
  have ht := h.order hP hb hα rfl hK hd hl
  let T := tests P (M.extend _ hK).carrier (aleph1In M.carrier) D.param
    (genericSet (B.poset (B.index_lt hα)) (B.res G α)) b
  have hag (i) (hi : i ∈ d) (j) (hj : j ∈ aleph1In M.carrier) :
      ZFSet.pair i j ∈ T ↔ ZFSet.pair i j ∈ R :=
    (tests_iff (hs hi) hj).trans (ha b hb he α hα rfl hK i (hs hi) j hj)
  have hpos : Promise.Positive (M.extend _ hK).carrier (aleph1In M.carrier) T Y := by
    intro J hJ
    have ho : aleph1In M.carrier ∈ (M.extend _ hK).carrier :=
      subset_genericExtension _ hK.one_mem aleph1In_mem
    have ho' := Book.extend_mono B.index_top (B.index_lt hα)
      (B.index_subset (B.index_lt hα)) hG hK ho
    have hj := (mem_finSubsetsIn_iff ho).mp hJ
    obtain ⟨i, hi, hx⟩ := hp J ((mem_finSubsetsIn_iff ho').mpr hj)
    exact ⟨i, hi, fun j hm ↦ (hag i (hys hi) j (hj.1 hm)).mpr (hx j hm)⟩
  obtain ⟨Z, hz, hsub, hi, pass⟩ := Promise.final_selection hα hd (D.promise _ hd)
    (h.last hP hb hα rfl) hG hK ht (fun i hi ↦ mt (hag i hi i (hs hi)).mp (hf i hi)) hyl hys hpos
  refine ⟨Z, hz, hsub, hi, fun j hj ↦ ?_⟩
  obtain ⟨s, hsm, hpass⟩ := pass j hj
  exact ⟨s, hsm, fun i hi hni ↦ (hag i (hys (hsub hi)) j hj).mp (hpass i hi hni)⟩

end TopologyByExample.OpenProblems.Resolved.Dow.Iteration.Plan
