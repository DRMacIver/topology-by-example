/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceHigh

/-!
# Replaying exit colours in an arbitrary generic

For the iteration following A. Dow's *Compact C-closed spaces need not be sequential*,
a merged condition must satisfy the comparison in every relevant prefix generic.
We work on one branch at a time and assume only the low readings of that branch.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote Split

variable {W : Run.{u}} {N p a u i j l : ZFSet.{u}} {H : W.Alternative}

/-- A pass is exactly the absence of a mismatch. -/
theorem pass_miss (W : Run.{u}) (a : ZFSet.{u}) (hi : i ∈ W.O) (hj : j ∈ W.O) :
    W.passes a i j ↔ j ∉ W.miss (W.r a) i := by
  rw [passes, W.pass hi hj, W.mismatch, not_not]

/-- A lower test is always passed. -/
theorem passes_lower (W : Run.{u}) (ha : a ∈ W.κ) (hi : i ∈ W.O) (hl : l ∈ i) :
    W.passes a i l := by
  have hl' := isOrdinal_aleph1In.isTransitive _ hi hl
  rw [W.pass_miss _ hi hl', (W.solves (W.branch ha) (.inl hi)).2 l hl']
  rintro (he | ⟨h, -⟩)
  · exact ZFSet.mem_irrefl _ (he ▸ hl)
  · exact h.elim (ZFSet.mem_asymm hl) (fun hn ↦ hn (isOrdinal_aleph1In.mem hi))

/-- Any answer at the first slot in a condition in the filter gives the actual colour. -/
theorem exit_read (W : Run.{u}) (ha : a ∈ W.κ) (hp : p ∈ W.G) (hj : j ∈ W.O)
    (hi : i ∈ j) (hm : W.L a j ∈ dom p) {c : Bool}
    (hc : read (exit (· ∈ ·) i (· ∈ W.miss (W.r a) i)) (W.list p (W.L a j) j) = some c) :
    c = W.value (W.r a) i j := by
  have hi' := isOrdinal_aleph1In.isTransitive _ hj hi
  apply W.decides (W.branch ha) (.inl hi') hj (.inl hi) (W.first (W.branch ha) j)
    (W.occurs_at hp hm)
  rw [hit, matches_exit (isOrdinal_aleph1In.mem hi')]
  exact hc

namespace Request

variable (C : W.Request N p)

/-- A condition realizes all the high split requests. -/
def Applied (u : ZFSet.{u}) :=
  ∀ b ∈ W.κ, ∀ j ∈ W.O, j ∉ N → slot W.O b j ∈ dom p →
    slot W.O b j ∈ dom u ∧ C.Boost (slot W.O b j) j (apply u (slot W.O b j))

/-- A distinguished exit passes. For other exits the outcome is unchanged. -/
def Response (H : W.Alternative) (a i j : ZFSet.{u}) :=
  (W.change H).passes a i j ↔ C.special i ∨ W.passes a i j

/-- Only non-distinguished exits require any decisions on low levels. -/
def Low (H : W.Alternative) (a i : ZFSet.{u}) :=
  ¬C.special i → ∀ j ∈ W.cut N, W.Used p j →
    ((W.change H).passes a i j ↔ W.passes a i j)

variable {C}

private theorem low_response (ha : a ∈ W.κ) (hi : i ∈ C.F) (h : C.Low H a i)
    (hl : l ∈ W.cut N) (hu : W.Used p l) : C.Response H a i l := by
  by_cases hs : C.special i
  · exact iff_of_true ((W.change H).passes_lower ha (ZFSet.mem_inter.mp (C.small i hi)).2
      (C.above i hi hs l hl hu)) (Or.inl hs)
  · exact (h hs l hl hu).trans (or_iff_right hs).symm

private theorem old_read (h : W.Cut N) (ha : a ∈ W.κ) (hp : p ∈ W.G) (hi : i ∈ C.F)
    (hj : j ∈ W.O) (hn : j ∉ N) (hf : W.Fixed p H a j)
    (hr : ∀ l x, (Sum.inr l, x) ∈ W.list p (W.L a j) j →
      W.Used p l ∧ C.Response H a i l) :
    ∀ c, read (exit (· ∈ ·) i (· ∈ (W.change H).miss ((W.change H).r a) i))
      (W.list p (W.L a j) j) = some c → c = C.goal a j i := by
  classical
  have hi' := (ZFSet.mem_inter.mp (C.small i hi)).2
  intro c hc
  by_cases hs : C.special i
  · exfalso
    refine (Option.some_ne_none c) (hc.symm.trans (read_none ?_))
    rintro ⟨_ | l, x⟩ hm
    · exact id
    have hl := isOrdinal_aleph1In.isTransitive _ hj (W.below hj hm)
    obtain ⟨hu, hx⟩ := hr l x hm
    rintro (rfl | ⟨-, hm'⟩)
    · exact ZFSet.mem_irrefl _ (C.above _ hi hs _ (C.small _ hi) hu)
    · exact ((W.change H).pass_miss _ hi' hl).mp (hx.mpr (Or.inl hs)) hm'
  · rw [goal, ite_eq_right hs]
    apply W.exit_read ha hp hj (h.below (C.small i hi) hj hn) hf.mem
    refine Eq.trans (read_congr ?_) hc
    rintro ⟨_ | l, x⟩ hm
    · exact Iff.rfl
    have hl := isOrdinal_aleph1In.isTransitive _ hj (W.below hj hm)
    have hx := (hr l x hm).2
    rw [Response, or_iff_right hs, W.pass_miss _ hi' hl,
      (W.change H).pass_miss _ hi' hl] at hx
    exact or_congr Iff.rfl (and_congr Iff.rfl (not_iff_not.mp hx).symm)

/-- Branchwise induction. The old condition need only be present below the split
being checked. Dependencies at higher stages impose no requirements. -/
theorem replay (h : W.Cut N) (hp : p ∈ W.G) (hd : W.Prepared p) (hu : C.Applied u)
    (hg : u ∈ H.val) (ha : a ∈ W.κ) (han : a ∈ N) (hi : i ∈ C.F) (hl : C.Low H a i)
    (hj : j ∈ W.O) (hf : W.Fixed p H a j) (hr : restrict p (W.L a j) ∈ H.val) :
    C.Response H a i j := by
  classical
  induction j using ZFSet.inductionOn with
  | h j ih =>
    by_cases hn : j ∈ N
    · exact low_response ha hi hl (ZFSet.mem_inter.mpr ⟨hn, hj⟩) (hf.used ha)
    have hb := (W.first (W.branch ha) j).1
    obtain ⟨hm, hb'⟩ := hu _ hb j hj hn hf.mem
    have he := (hb'.2 a ha han rfl).2 i hi (· ∈ (W.change H).miss ((W.change H).r a) i)
      (old_read h ha hp hi hj hn hf (by
        intro l x hx
        have hlt := W.below hj hx
        have ht := hd.down ha hj hf hr hx
        exact ⟨ht.used ha, ih l hlt (isOrdinal_aleph1In.isTransitive _ hj hlt) ht
          (shorter hr (W.label_mem (W.branch ha) hj) (W.label_lt (W.branch ha) hj hlt))⟩))
    have hi' := (ZFSet.mem_inter.mp (C.small i hi)).2
    have hv : C.goal a j i = (W.change H).value ((W.change H).r a) i j := by
      apply (W.change H).exit_read ha hg hj (h.below (C.small i hi) hj hn)
      · rw [hf.label]
        exact hm
      · rw [hf.label]
        exact he
    rw [Response, passes, passes, (W.change H).pass hi' hj, W.pass hi' hj, ← hv]
    change C.goal a j i = (W.change H).T a j ↔ C.special i ∨ W.value (W.r a) i j = W.T a j
    rw [hf.bit, goal]
    by_cases hs : C.special i <;> simp [hs]

end Request

end TopologyByExample.OpenProblems.Resolved.Dow.Run
