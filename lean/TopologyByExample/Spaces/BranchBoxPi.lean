/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchBoxTightness
public import TopologyByExample.Cardinals.TinyBundle004

/-!
# The local π-character at a sequence listing all words

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.BranchBox

open Cardinal TopologyByExample.Cardinals

variable {A : Set Branch} {e : ℕ → ℕ × Word}

/-- A point containing the prescribed words at their prescribed levels. -/
def listAll (A : Set Branch) (e : ℕ → ℕ × Word) : Space A :=
  UniformFun.ofFun fun k ↦ ⟨(e k).1, (e k).2, 0⟩

/-- A basic open set contained in the class for a test at an exhaustive
sequence must name that test, even if it misses the sequence itself. -/
theorem required (he : Surjective e) (a : A) {N : ℕ} {F : Set A} (hf : F.Finite)
    (z : Space A) (hz : ∀ w, Space.agree N F z w → Space.agree 0 {a} (listAll A e) w) :
    a ∈ F := by
  by_contra ha
  obtain ⟨n, hn, hb⟩ := fresh hf ha N
  obtain ⟨k, hk⟩ := he (n, word a n)
  have htest : ((listAll A e).coord k).tests a := by
    simp [listAll, Space.coord, Letter.tests, hk]
  have ht := ((hz z (Space.agree.refl _ _ _) k).2.2 a (mem_singleton _)).mp htest
  have hl : (z.coord k).level = n :=
    (hz z (Space.agree.refl _ _ _) k).1.symm.trans (by simp [listAll, Space.coord, hk])
  have hw : (z.coord k).text = word a n := ht.trans (by rw [hl])
  let w : Space A := UniformFun.ofFun (update (UniformFun.toFun z) k (⟨n, blank n, 0⟩ : Letter A))
  have hs : Space.agree N F z w := by
    intro j
    by_cases h : j = k
    · subst j
      have hd : w.coord k = ⟨n, blank n, 0⟩ := update_self _ _ _
      rw [hd]
      refine ⟨hl, fun h ↦ (Nat.not_lt.mpr hn (hl ▸ h)).elim, fun b h ↦ ?_⟩
      exact iff_of_false (by unfold Letter.tests; rw [hw, hl]; exact hb b h) (never n b)
    have hd : w.coord j = z.coord j := update_of_ne h _ _
    rw [hd]
    exact Letter.agrees.refl _ _ _
  have hp := ((hz w hs k).2.2 a (mem_singleton _)).mp htest
  rw [show w.coord k = ⟨n, blank n, 0⟩ from update_self _ _ _] at hp
  exact never n a hp

/-- The π-character and the character agree, including at singular cardinals. -/
theorem pi (A : Set Branch) : piCharacter (Space A) = max ℵ₀ #A := by
  refine le_antisymm ((piCharacter_le_character _).trans (upper A)) ?_
  have hk := aleph0_le_piCharacter (Space A)
  refine max_le hk ?_
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ × Word)
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := (piCharacter_le_iff hk).mp le_rfl (listAll A e)
  choose z hz using fun U : B ↦ (ho _ U.property).2
  choose N F hf hs using fun U : B ↦ Space.basis.mp ((ho _ U.property).1.mem_nhds (hz U))
  have hu : Set.univ ⊆ ⋃ U, F U := by
    intro a _
    obtain ⟨V, hv, he'⟩ := hr _ (Space.clopen (listAll A e) 0 (finite_singleton a)).isOpen
      (Space.agree.refl _ _ _)
    let U : B := ⟨V, hv⟩
    exact mem_iUnion.mpr ⟨U, required he a (hf U) (z U) fun w h ↦ he' (hs U w h)⟩
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hu).trans ((mk_iUnion_le _).trans
    ((mul_le_mul' hb (ciSup_le' fun U ↦
      (le_aleph0_iff_set_countable.mpr (hf U).countable).trans hk)).trans_eq (mul_eq_self hk)))

theorem not_pi (h : ¬A.Countable) : ¬CountablePiCharacter (Space A) :=
  fun hp ↦ h <| le_aleph0_iff_set_countable.mp
    ((le_max_right _ _).trans ((pi A).symm.trans_le (piCharacter_eq_aleph0_iff.mpr hp).le))

end TopologyByExample.BranchBox
