/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Stage

/-!
# Open sets in the ordinal block construction

A stationary correct guess of the complement of an open set constrains its
possible size. A countable complement has a finite cover by the blocks.
An uncountable complement has a correct guess that bounds the open set.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]

private theorem clubAbove {b : ZFSet.{0}} (hb : b ∈ aleph1In M) :
    let C := ZFSet.sep (fun a => b ∈ a) (aleph1In M)
    C ∈ M ∧ IsClubIn M C := by
  intro C
  have hW : aleph1In M ∈ M := aleph1In_mem
  have hbM := trans hW hb
  have hOrd := isOrdinal_aleph1In (M := M)
  have hDef : Definable1 M (fun a => b ∈ a) :=
    ((Delta0Pred.mem nonempty 0 1).spec hbM).toDefinable
  refine ⟨sep_mem_of_definable hDef hW, ZFSet.sep_subset, ?_, ?_⟩
  · intro a ha
    rcases (hOrd.mem ha).mem_trichotomous (hOrd.mem hb) with h | rfl | h
    · have hb' := isLimitOrdinal_aleph1In.2.2 b hb
      exact ⟨insert b b, ZFSet.mem_sep.mpr ⟨hb', ZFSet.mem_insert _ _⟩,
        ZFSet.mem_insert_of_mem _ h⟩
    · have hb' := isLimitOrdinal_aleph1In.2.2 a ha
      exact ⟨insert a a, ZFSet.mem_sep.mpr ⟨hb', ZFSet.mem_insert _ _⟩, ZFSet.mem_insert _ _⟩
    · have ha' := isLimitOrdinal_aleph1In.2.2 a ha
      exact ⟨insert a a, ZFSet.mem_sep.mpr ⟨ha', ZFSet.mem_insert_of_mem _ h⟩,
        ZFSet.mem_insert _ _⟩
  · intro a ha hne hlim
    rcases ZFSet.eq_empty_or_nonempty a with h | ⟨x, hx⟩
    · exact (hne h).elim
    · obtain ⟨y, hyC, _, hya⟩ := hlim x hx
      exact ZFSet.mem_sep.mpr ⟨ha, (hOrd.mem ha).mem_trans (ZFSet.mem_sep.mp hyC).2 hya⟩

private theorem finiteOrdinalBound {i : ZFSet.{0}} (hi : i.IsOrdinal) (hiNe : i ≠ ∅)
    {B : Set ZFSet.{0}} (hB : B.Finite) (hBi : B ⊆ i.toSet) :
    ∃ b ∈ i, ∀ c ∈ B, c = b ∨ c ∈ b := by
  refine Set.Finite.induction_on
    (motive := fun B _ => B ⊆ i.toSet → ∃ b ∈ i, ∀ c ∈ B, c = b ∨ c ∈ b) B hB ?_ ?_ hBi
  · intro _
    rcases ZFSet.eq_empty_or_nonempty i with h | ⟨b, hb⟩
    · exact (hiNe h).elim
    · exact ⟨b, hb, fun c hc => (Set.notMem_empty c hc).elim⟩
  · intro a C _ _ ih h
    have hai := h (Set.mem_insert _ _)
    obtain ⟨b, hbi, hC⟩ := ih fun c hc => h (Set.mem_insert_of_mem _ hc)
    rcases (hi.mem hai).mem_trichotomous (hi.mem hbi) with hab | rfl | hba
    · exact ⟨b, hbi, fun c hc => (Set.mem_insert_iff.mp hc).elim
        (fun h => Or.inr (h.symm ▸ hab)) (hC c)⟩
    · exact ⟨a, hai, fun c hc => (Set.mem_insert_iff.mp hc).elim Or.inl (hC c)⟩
    · refine ⟨a, hai, fun c hc => ?_⟩
      rcases Set.mem_insert_iff.mp hc with rfl | hc
      · exact Or.inl rfl
      · exact (hC c hc).elim (fun h => Or.inr (h.symm ▸ hba))
          (fun h => Or.inr ((hi.mem hai).mem_trans h hba))

/-- An internally open set in the block construction is internally countable or has
complement covered by finitely many blocks. -/
theorem open_dichotomy {D K : ZFSet.{0}}
    (hguess : ∀ A ∈ powersetIn M (aleph1In M), IsStationaryIn M
      (ZFSet.sep (fun a => apply D a = A ∩ a) (aleph1In M)))
    (hs : ∀ x ∈ aleph1In M, Stage D x K (apply K x))
    (hpersist : ∀ i ∈ aleph1In M, Large i K (apply D i) →
      ∀ x ∈ aleph1In M, i ∈ insert x x → Large x K (apply D i ∩ apply K x))
    {U : ZFSet.{0}} (hu : U ∈ M) (ho : BasicOpen (aleph1In M) K U) :
    IsCountableIn M U ∨ ∃ B : Set ZFSet.{0}, B.Finite ∧ B ⊆ (aleph1In M).toSet ∧
      ∀ x ∈ aleph1In M, x ∉ U → ∃ b ∈ B, x ∈ apply K b := by
  classical
  let W := aleph1In M
  let F := W \ U
  have hW : W ∈ M := aleph1In_mem
  have hOrd : W.IsOrdinal := isOrdinal_aleph1In
  have hFM : F ∈ M := sdiff_mem hW hu
  have hFW : F ⊆ W := fun _ h => (ZFSet.mem_sdiff.mp h).1
  have hGuesses := hguess F ((mem_powersetIn hW).mpr ⟨hFM, hFW⟩)
  have hOutside {i x : ZFSet.{0}} (hi : i ∈ W) (hL : Large i K (apply D i))
      (hDi : apply D i ⊆ F) (hx : x ∈ W) (hix : i ∈ insert x x) : x ∉ U := by
    intro hu
    obtain ⟨B, hBfin, hBx, hB⟩ := ho.2 x hu
    obtain ⟨y, hy, hAvoid⟩ := hpersist i hi hL x hx hix B hBfin hBx
    obtain ⟨hyD, hyK⟩ := ZFSet.mem_inter.mp hy
    exact (ZFSet.mem_sdiff.mp (hDi hyD)).2 (hB y hyK hAvoid)
  by_cases hCount : IsCountableIn M F
  · right
    by_contra hNoCover
    obtain ⟨b, hb, hFb⟩ := exists_bound_of_isCountableIn_aleph1 hFM hFW hCount
    obtain ⟨hCM, hClub⟩ := clubAbove hb
    obtain ⟨i, hiGuess, hiC⟩ := hGuesses.2 _ hCM hClub
    obtain ⟨hi, hDi⟩ := ZFSet.mem_sep.mp hiGuess
    have hbi := (ZFSet.mem_sep.mp hiC).2
    have hFi : F ⊆ i := fun _ hx => (hOrd.mem hi).mem_trans (hFb _ hx) hbi
    have heq : apply D i = F := by
      rw [hDi]
      exact ZFSet.ext fun x => ⟨fun hx => (ZFSet.mem_inter.mp hx).1,
        fun hx => ZFSet.mem_inter.mpr ⟨hx, hFi hx⟩⟩
    have hLarge : Large i K (apply D i) := by
      rw [heq]
      intro B hBfin hBi
      by_contra! hCover
      exact hNoCover ⟨B, hBfin, fun _ hb => hOrd.mem_trans (hBi hb) hi,
        fun x hx hxu => hCover x (ZFSet.mem_sdiff.mpr ⟨hx, hxu⟩)⟩
    have hiU : i ∈ U := by
      by_contra hiNot
      exact ZFSet.mem_irrefl i (hFi (ZFSet.mem_sdiff.mpr ⟨hi, hiNot⟩))
    exact hOutside hi hLarge (fun _ hy => heq ▸ hy) hi (ZFSet.mem_insert _ _) hiU
  · left
    obtain ⟨hCM, hClub⟩ := isClubIn_limitPoints hFM hFW hCount
    obtain ⟨i, hiGuess, hiC⟩ := hGuesses.2 _ hCM hClub
    obtain ⟨hi, hDi⟩ := ZFSet.mem_sep.mp hiGuess
    obtain ⟨_, hLim, hCof⟩ := ZFSet.mem_sep.mp hiC
    have hIo := hOrd.mem hi
    have hLarge : Large i K (apply D i) := by
      intro B hBfin hBi
      obtain ⟨b, hb, hAbove⟩ := finiteOrdinalBound hIo hLim.2.1 hBfin hBi
      obtain ⟨y, hyF, hby, hyi⟩ := hCof b hb
      refine ⟨y, hDi.symm ▸ ZFSet.mem_inter.mpr ⟨hyF, hyi⟩, fun c hc hyK => ?_⟩
      have hcW := hOrd.mem_trans (hBi hc) hi
      have hcy : c ∈ y := (hAbove c hc).elim
        (fun h => h.symm ▸ hby)
        (fun h => (hOrd.mem (hFW hyF)).mem_trans h hby)
      rcases ZFSet.mem_insert_iff.mp ((hs c hcW).2.1 hyK) with h | h
      · exact ZFSet.mem_irrefl _ (h ▸ hcy)
      · exact ZFSet.mem_asymm hcy h
    have hUsub : U ⊆ i := by
      intro x hxU
      have hx := ho.1 hxU
      rcases (hOrd.mem hx).mem_trichotomous hIo with h | rfl | h
      · exact h
      · exact (hOutside hi hLarge (fun _ hy => (ZFSet.mem_inter.mp (hDi ▸ hy)).1)
          hi (ZFSet.mem_insert _ _) hxU).elim
      · exact (hOutside hi hLarge (fun _ hy => (ZFSet.mem_inter.mp (hDi ▸ hy)).1)
          hx (ZFSet.mem_insert_of_mem _ h) hxU).elim
    exact isCountableIn_of_subset hu (trans hW hi) hUsub (isCountableIn_of_mem_aleph1In hi)

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
