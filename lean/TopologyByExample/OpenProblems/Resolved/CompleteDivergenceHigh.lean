/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceTrace

/-!
# A uniform request at a high split

For A. Dow's *Compact C-closed spaces need not be sequential*, two branches
named in the hull which meet the same high split must have equal next bits
in the original generic. This lets a single suffix serve all such branches.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote Split

variable (W : Run.{u}) {N p a b i j β : ZFSet.{u}}

/-- Cut of the hull in the countable ordinals. -/
abbrev cut (N : ZFSet.{u}) := N ∩ W.O

/-- The consequences of reflection needed by the amalgamation. -/
structure Cut (N : ZFSet.{u}) : Prop where
  hull : Hull W.Q N
  tree : ∀ a ∈ W.κ, ∀ j ∈ W.O, slot W.O a j ∈ N → j ∈ N
  index : ∀ a ∈ W.κ, W.last a ∈ N → a ∈ N
  bound : ∀ a ∈ W.κ, a ∈ N → W.bound a ∈ N
  difference : ∀ a ∈ W.κ, a ∈ N → ∀ b ∈ W.κ, b ∈ N → W.r a ≠ W.r b →
    ∃ i ∈ W.cut N, W.T a i ≠ W.T b i

/-- All requests for new colours at high splits. -/
structure Request (N p : ZFSet.{u}) where
  /-- The natural number to be redirected. -/
  k : ℕ
  /-- The exits requested at all high splits. -/
  F : Finset ZFSet.{u}
  /-- Distinguished exits should follow the branch. -/
  special : ZFSet.{u} → Prop
  small : ∀ i ∈ F, i ∈ W.cut N
  above : ∀ i ∈ F, special i → ∀ j ∈ W.cut N, W.Used p j → j ∈ i

open Classical in
/-- The desired bit is true if witnessed by some branch of the hull at this label. -/
def want (N β j : ZFSet.{u}) : Bool :=
  decide (∃ a ∈ W.κ, a ∈ N ∧ W.L a j = β ∧ W.T a j = true)

variable {W}

/-- All the common exits are strictly below all high splits. -/
theorem Cut.below (h : W.Cut N) (hi : i ∈ W.cut N) (hj : j ∈ W.O) (hn : j ∉ N) : i ∈ j := by
  have hd := h.hull.cut
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hd)
    (isOrdinal_aleph1In.mem hj) with ht | ht | ht
  · exact (isOrdinal_aleph1In.mem hj).isTransitive _ ht hi
  · exact ht ▸ hi
  · exact (hn (ZFSet.mem_inter.mp ht).1).elim

/-- In the original filter the entire branches agree if they share a high slot. -/
theorem Cut.same (h : W.Cut N) (ha : a ∈ W.κ) (han : a ∈ N)
    (hb : b ∈ W.κ) (hbn : b ∈ N) (hj : j ∈ W.O) (hn : j ∉ N)
    (he : W.L a j = W.L b j) : W.r a = W.r b := by
  by_contra hh
  obtain ⟨i, hi, hne⟩ := h.difference a ha han b hb hbn hh
  have hc := W.first (W.branch hb) j
  have hi' := h.below hi hj hn
  have he' := W.lower ha hc.1 hj hi' he
  exact hne (he'.2.trans (W.lower hb hc.1 hj hi' rfl).2.symm)

/-- All high requests at one slot agree on the desired bit. -/
theorem Cut.want_eq (h : W.Cut N) (ha : a ∈ W.κ) (han : a ∈ N)
    (hj : j ∈ W.O) (hn : j ∉ N) :
    W.want N (W.L a j) j = W.T a j := by
  apply Bool.eq_iff_iff.mpr
  simp only [want, decide_eq_true_eq]
  exact ⟨fun ⟨b, hb, hbn, he, ht⟩ ↦ by
    unfold T at ht ⊢
    rwa [← h.same hb hbn ha han hj hn he],
    fun ht ↦ ⟨a, ha, han, rfl, ht⟩⟩

namespace Request

variable (C : W.Request N p)

open Classical in
/-- Requested exit values, expressed on a given branch of the hull. -/
def goal (a j i : ZFSet.{u}) : Bool :=
  if C.special i then W.T a j else W.value (W.r a) i j

/-- A new code extends the old raw list and realizes the required reads
on every relevant branch with this label. -/
def Boost (β j v : ZFSet.{u}) : Prop :=
  W.seq p β ⊆ apply W.D.e v ∧
    ∀ a ∈ W.κ, a ∈ N → W.L a j = β →
      (∀ d, read (natural C.k d) (W.list p β j) = none →
        read (natural C.k d) (stem W.O W.D.A j (apply W.D.e v)) = some (!(W.T a j))) ∧
      ∀ i ∈ C.F, ∀ d, (∀ c, read (exit (· ∈ ·) i d) (W.list p β j) = some c →
        c = C.goal a j i) →
          read (exit (· ∈ ·) i d) (stem W.O W.D.A j (apply W.D.e v)) = some (C.goal a j i)

/-- Uniformity in both the relevant branch and the changed filter. -/
theorem boost (h : W.Cut N) (hp : p ∈ W.G) (hb : b ∈ W.κ)
    (hj : j ∈ W.O) (hn : j ∉ N) (hm : slot W.O b j ∈ dom p) :
    ∃ v ∈ W.O, C.Boost (slot W.O b j) j v := by
  classical
  let β := slot W.O b j
  let B := W.want N β j
  let f (i : ZFSet.{u}) := if C.special i then B else W.value (W.r b) i j
  obtain ⟨w, hw, hr, he⟩ := simultaneous ZFSet.mem_wf (W.list p β j) C.k (!B) f C.F
  have hl (x) (hx : x ∈ w) : Legal j x.1 := by
    rcases hw x hx with rfl | ⟨i, hi, rfl⟩
    · trivial
    · exact h.below (C.small i hi) hj hn
  obtain ⟨t, ht, hs, ht'⟩ := Vote.extend isOrdinal_aleph1In W.decoder hj
    (W.visible (W.occurs_at hp hm)).2 w hl
  obtain ⟨v, hv, hv'⟩ := W.D.split.onto.2 _ ht
  refine ⟨v, hv, ?_⟩
  unfold Boost
  rw [apply_eq_of_mem (isFunction_of_isFunc W.D.split.onto.1) hv', ht']
  refine ⟨hs, fun a ha han ha' ↦ ?_⟩
  have hb' : B = W.T a j := by
    unfold B β
    rw [← ha', h.want_eq ha han hj hn]
  refine ⟨fun d hd ↦ by rw [← hb']; exact hr d hd, fun i hi d hd ↦ ?_⟩
  have hi' := h.below (C.small i hi) hj hn
  have hh := W.first (W.branch ha) j
  have hi'' := ZFSet.mem_insert_of_mem W.O hj
  have hx := (Slots.unique hh.1 hb hi'' hi'' ha').1
  rw [hx] at hh
  have hy : W.value (W.r a) i j = W.value (W.r b) i j :=
    W.invariant (W.branch ha) (W.branch hb) (.inl (ZFSet.mem_inter.mp (C.small i hi)).2)
      hj (.inl hi') (fun x h ↦ (hh.2.1 x h).symm)
  have hf : C.goal a j i = f i := by simp only [goal, f, hb', hy]
  rw [hf] at hd ⊢
  exact he i hi d hd

end Request

end TopologyByExample.OpenProblems.Resolved.Dow.Run
