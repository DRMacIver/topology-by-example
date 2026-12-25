/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Bookkeeping.CoherentExtend
public import Mathlib.Data.Finset.Max

/-!
# Raising a finite chain of windows

The windows of a lower layer and a higher one form a grid. A higher window
meets a later lower window in the earlier lower window. We can therefore
extend coherent ultralimits starting at the first column and using just
two predecessors at each later column.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u v w

namespace TopologyByExample.Forcing.Preparation.Engine

variable {I : Type u} {L : Type v} [Zero L] {d : Layout I} {E : Engine d L}
variable {R : Type w} [LinearOrder R] {J : Finset R} {j : R}
variable {p : ℕ → Assignment I L} {q : Assignment I L}
variable {f g : R → Window d}

/-- Coherent limits of a fixed sequence with a single assignment giving the
lower bounds at all selected windows. -/
structure Layer (E : Engine d L) (p : ℕ → Assignment I L) (q : Assignment I L)
    (f : R → Window d) (J : Finset R) where
  /-- Only the entries indexed by J are constrained. -/
  limit : ∀ j, Ultra (E.Val (f j))
  /-- Each limit contains the indicated bound. -/
  bound : ∀ j ∈ J, E.basic (f j) q ≤ limit j (fun n ↦ E.basic (f j) (p n))
  /-- Limits of earlier sequences are preserved on later windows. -/
  agree : ∀ i ∈ J, ∀ j ∈ J, i ≤ j → ∀ h : f i ≤ f j, Coherent h (limit i) (limit j)

/-- The root accounts for every coordinate which occurs twice. -/
def Rooted (p : ℕ → Assignment I L) (r : Set I) : Prop :=
  ∀ m n : ℕ, m ≠ n → ∀ i ∉ r, p m i ≠ 0 → p n i ≠ 0 → False

/-- The label at i has the required local compatibility with the sequence,
read in a window equal to its dependency window. -/
def LocalLimit (E : Engine d L) (p : ℕ → Assignment I L) (i : I) (l : L)
    {s : Window d} (U : Ultra (E.Val s)) : Prop :=
  ∀ (e : d.before i = s) (b : L), E.emb e.le ((E.atStep i).rel b l) ≤
    U (fun n ↦ E.emb e.le (⨆ c, (E.atStep i).rel c b ⊓ (E.atStep i).rel c (p n i)))

namespace Layer

private theorem insert_last (D : Layer E p q g J) (h : ∀ i ∈ J, i < j)
    (T : Ultra (E.Val (g j))) (hT : E.basic (g j) q ≤ T (fun n ↦ E.basic (g j) (p n)))
    (hcoh : ∀ i ∈ J, ∀ h : g i ≤ g j, Coherent h (D.limit i) T) :
    ∃ A : Layer E p q g (insert j J), A.limit j = T ∧ ∀ i ∈ J, A.limit i = D.limit i := by
  let F := Function.update D.limit j T
  have hF (i) (hi : i ∈ J) : F i = D.limit i := Function.update_of_ne (h i hi).ne _ _
  have hj : F j = T := Function.update_self _ _ _
  refine ⟨⟨F, ?_, ?_⟩, hj, hF⟩
  · intro i hi
    rcases Finset.mem_insert.mp hi with rfl | hi
    · rw [hj]
      exact hT
    · rw [hF i hi]
      exact D.bound i hi
  · intro i hi k hk hik he
    rcases Finset.mem_insert.mp hi with hi | hi <;>
      rcases Finset.mem_insert.mp hk with hk | hk
    · subst i k
      exact Coherent.refl _
    · exact ((h k hk).not_ge (hi ▸ hik)).elim
    · subst k
      rw [hF i hi, hj]
      exact hcoh i hi he
    · rw [hF i hi, hF k hk]
      exact D.agree i hi k hk hik he

private theorem overlap {s t a : Window d} (ha : a = s ⊓ t)
    {U : Ultra (E.Val s)} {V : Ultra (E.Val t)} {W : Ultra (E.Val a)}
    {hs : a ≤ s} {ht : a ≤ t} (hU : Coherent hs W U) (hV : Coherent ht W V) :
    ∃ X : Ultra (E.Val (s ⊓ t)), Coherent inf_le_left X U ∧ Coherent inf_le_right X V := by
  subst a
  exact ⟨W, hU, hV⟩

private theorem previous (D : Layer E p q f (insert j J)) (A : Layer E p q g J)
    (hprev : ∀ i ∈ J, ∀ h : f i ≤ g i, Coherent h (D.limit i) (A.limit i))
    (hj : ∀ i ∈ J, i < j) (hf : Monotone f) (hg : Monotone g) (hfg : f ≤ g)
    (hgrid : ∀ i j, i ≤ j → f i = f j ⊓ g i) :
    ∃ t ≤ g j, ∃ V : Ultra (E.Val t), ∃ W : Ultra (E.Val (f j ⊓ t)),
      Coherent inf_le_left W (D.limit j) ∧ Coherent inf_le_right W V ∧
      E.basic t q ≤ V (fun n ↦ E.basic t (p n)) ∧
      ∀ i ∈ J, ∃ h : g i ≤ t, Coherent h (A.limit i) V := by
  rcases J.eq_empty_or_nonempty with rfl | hJ
  · obtain ⟨W, hW, hW'⟩ := overlap (s := f j) (t := f j) (by rw [inf_idem])
      (Coherent.refl (D.limit j)) (Coherent.refl (D.limit j))
    exact ⟨f j, hfg j, D.limit j, W, hW, hW', D.bound j (Finset.mem_insert_self _ _), by simp⟩
  let m := J.max' hJ
  have hm : m ∈ J := J.max'_mem hJ
  have hmj := (hj m hm).le
  have hD := D.agree m (Finset.mem_insert_of_mem hm) j (Finset.mem_insert_self _ _) hmj (hf hmj)
  obtain ⟨W, hW, hW'⟩ := overlap (hgrid m j hmj) hD (hprev m hm (hfg m))
  refine ⟨g m, hg hmj, A.limit m, W, hW, hW', A.bound m hm, fun i hi ↦ ?_⟩
  have him : i ≤ m := J.le_max' i hi
  exact ⟨hg him, A.agree i hi m hm him (hg him)⟩

/-- Lift a layer to a larger family of windows. The new root at each position
depends on the old window at that position. The higher layer retains all
ultralimits computed in the lower one. -/
theorem lift {r : Set I} (hr : r.Finite) (hdis : Rooted p r)
    (hf : Monotone f) (hg : Monotone g) (hfg : f ≤ g)
    (hgrid : ∀ i j, i ≤ j → f i = f j ⊓ g i)
    (D : Layer E p q f J)
    (hnew : ∀ j ∈ J, ∀ i ∈ r, i ∈ g j → i ∉ f j → (∀ k ∈ J, k < j → i ∉ g k) →
      d.before i = f j ∧ LocalLimit E p i (q i) (D.limit j)) :
    ∃ A : Layer E p q g J, ∀ j ∈ J, ∀ h : f j ≤ g j, Coherent h (D.limit j) (A.limit j) := by
  classical
  induction J using Finset.induction_on_max with
  | empty =>
    exact ⟨⟨fun _ ↦ Classical.choice (Ultra.nonempty _), by simp, by simp⟩, by simp⟩
  | insert j J hj ih =>
    let D' : Layer E p q f J := ⟨D.limit,
      fun i hi ↦ D.bound i (Finset.mem_insert_of_mem hi),
      fun i hi k hk ↦ D.agree i (Finset.mem_insert_of_mem hi) k (Finset.mem_insert_of_mem hk)⟩
    obtain ⟨A, hA⟩ := ih D' (by
      intro l hl i hi hgi hfi hprev
      apply hnew l (Finset.mem_insert_of_mem hl) i hi hgi hfi
      intro k hk hkl
      rcases Finset.mem_insert.mp hk with rfl | hk
      · exact ((hj l hl).not_gt hkl).elim
      · exact hprev k hk hkl)
    obtain ⟨t, ht, V, W, hW, hW', hV, hprev⟩ := previous D A hA hj hf hg hfg hgrid
    let b := {i ∈ r | i ∈ g j ∧ i ∉ f j ∧ i ∉ t}
    have hb : b.Finite := hr.subset fun _ hi ↦ hi.1
    have hL (i : I) (hi : i ∈ b) : d.before i = f j ∧ LocalLimit E p i (q i) (D.limit j) := by
      apply hnew j (Finset.mem_insert_self _ _) i hi.1 hi.2.1 hi.2.2.1
      intro k hk hkj hki
      have hk' := (Finset.mem_insert.mp hk).resolve_left hkj.ne
      obtain ⟨hle, _⟩ := hprev k hk'
      exact hi.2.2.2 (hle hki)
    obtain ⟨T, hT, hT', hq⟩ := coherent_extend (hfg j) ht (D.limit j) V W hW hW' p q
      (D.bound j (Finset.mem_insert_self _ _)) hV b hb
      (fun i hi ↦ ⟨hi.2.1, hi.2.2.1, hi.2.2.2, (hL i hi).1⟩)
      (fun m n hmn i hgi hfi hti hbi ↦
        hdis m n hmn i fun hir ↦ hbi ⟨hir, hgi, hfi, hti⟩)
      (fun i hi e l ↦ inf_le_of_right_le ((hL i hi).2 e l))
    obtain ⟨A', he, hs⟩ := insert_last A hj T hq (fun i hi _ ↦ by
      obtain ⟨_, hc⟩ := hprev i hi
      exact hc.trans hT')
    refine ⟨A', fun i hi h ↦ ?_⟩
    rcases Finset.mem_insert.mp hi with rfl | hi
    · rw [he]
      exact hT
    · rw [hs i hi]
      exact hA i hi h

end Layer

end TopologyByExample.Forcing.Preparation.Engine
