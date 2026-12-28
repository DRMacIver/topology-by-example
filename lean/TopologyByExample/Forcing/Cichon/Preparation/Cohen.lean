/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Cell
public import TopologyByExample.Forcing.Cichon.Preparation.Names

/-!
# Reading Cohen coordinates

At a Cohen coordinate the order between labels is independent of earlier
generics. A value beyond the current stem can therefore be chosen freely
after strengthening on any window which omits the coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Preparation

variable {I L : Type*} [Zero L] {d : Layout I}

/-- The order of finite stems, with repetitions of a stem allowed. -/
def cohenStep (B : Type*) [CompleteBooleanAlgebra B] (word : L → List ℕ)
    (h : word 0 = []) : Step L B where
  rel a b := if word b <+: word a then ⊤ else ⊥
  refl a := ite_eq_left (List.prefix_refl _)
  trans a b c := by
    split_ifs with h₁ h₂ h₃
    · exact le_top
    · exact (h₃ (h₂.trans h₁)).elim
    all_goals simp
  weakest a := ite_eq_left (h.symm ▸ List.nil_prefix)

namespace Engine

open Assignment

/-- A presentation of the coordinate as Cohen forcing on Baire space. -/
structure Cohen (E : Engine d L) (i : I) where
  /-- The finite stem of a label. -/
  word : L → List ℕ
  /-- A label for every finite stem. -/
  onto : Function.Surjective word
  /-- Ground-computed prefix order. -/
  order : ∀ a b, (E.atStep i).rel a b = if word b <+: word a then ⊤ else ⊥

namespace Cohen

variable {E : Engine d L} {i : I} {s t : Window d} (c : E.Cohen i)
variable {p q : Assignment I L}

theorem initial (hi : i ∈ s) (h : E.Le s p q) : c.word (q i) <+: c.word (p i) := by
  have hk := h.rel hi
  rw [c.order] at hk
  by_contra hn
  rw [ite_eq_right hn] at hk
  exact E.basic_ne_bot _ _ (bot_unique hk)

theorem extend_at (p : Assignment I L) (n : ℕ) (hn : (c.word (p i)).length ≤ n) (k : ℕ) :
    ∃ a, E.Le t (p.put i a) p ∧ ∃ h : n < (c.word a).length, (c.word a)[n] = k := by
  obtain ⟨a, ha⟩ := c.onto (c.word (p i) ++ List.replicate (n + 1 - (c.word (p i)).length) k)
  refine ⟨a, put_le_of_rel ?_, ?_⟩
  · rw [c.order, ha, ite_eq_left (List.prefix_append _ _)]
    exact le_top
  · rw [ha]
    refine ⟨by simp only [List.length_append, List.length_replicate]; omega, ?_⟩
    rw [List.getElem_append_right hn, List.getElem_replicate]

/-- The truth value of a readout of one entry. -/
def value (s : Window d) (n k : ℕ) : E.Val s :=
  ⨆ a, ⨆ h : n < (c.word a).length, ⨆ _ : (c.word a)[n] = k, E.cell s i a

theorem certifies {n k : ℕ} (h : n < (c.word (p i)).length) (hk : (c.word (p i))[n] = k) :
    E.basic s p ≤ c.value s n k :=
  le_iSup_of_le (p i) (le_iSup₂_of_le h hk (E.basic_le_cell _ _ _))

theorem total (s : Window d) (n : ℕ) : (⨆ k, c.value s n k) = ⊤ := by
  refine top_unique (RO.le_iff.mpr fun p _ => basic_le.mp (basic_le_of_dense fun q _ => ?_))
  by_cases h : n < (c.word (q i)).length
  · exact ⟨q, .refl _ _, le_iSup_of_le _ (c.certifies h rfl)⟩
  · obtain ⟨a, ha, ht, hk⟩ := c.extend_at (t := s) q n (le_of_not_gt h) 0
    exact ⟨q.put i a, ha, le_iSup_of_le 0
      (c.certifies (by rw [put_at]; exact ht) (by simpa only [put_at] using hk))⟩

theorem disjoint (hi : i ∈ s) (n : ℕ) : Pairwise fun j k => Disjoint (c.value s n j)
    (c.value s n k) := by
  intro j k hjk
  unfold value
  rw [disjoint_iff_inf_le]
  simp only [iSup_inf_eq]
  simp only [inf_iSup_eq]
  refine iSup_le fun a => iSup₂_le fun ha haj => iSup_le fun b => iSup₂_le fun hb hbk => ?_
  suffices E.cell s i a ⊓ E.cell s i b = ⊥ from this.le
  by_contra hn
  obtain ⟨r, hra, hrb⟩ : ∃ r, E.Le s r ((0 : Assignment I L).put i a) ∧
      E.Le s r ((0 : Assignment I L).put i b) :=
    (RO.inf_principal_ne_bot (P := E.Pos s)).mp hn
  have hra' := c.initial hi hra
  have hrb' := c.initial hi hrb
  rw [put_at] at hra' hrb'
  exact hjk (haj.symm.trans ((hra'.getElem ha).trans ((hrb'.getElem hb).symm.trans hbk)))

/-- The Baire real read off at a Cohen coordinate. -/
def read (hi : i ∈ s) : RealName (E.Val s) :=
  fun n => ⟨c.value s n, c.total s n, c.disjoint hi n⟩

theorem map_read (h : s ≤ t) (hi : i ∈ s) :
    mapReal (E.emb h) (c.read hi) = c.read (h hi) := by
  ext n k
  simp only [mapReal_val, read, value, map_iSup, E.emb_cell h hi]

/-- A fresh coordinate can take every prescribed value beyond the stem,
without changing anything on a window which omits it. -/
theorem free (h : s ≤ t) (hs : i ∉ s) (ht : i ∈ t)
    {n : ℕ} (hn : (c.word (p i)).length ≤ n) (k : ℕ) {v : E.Val s}
    (hv : E.basic t p ⊓ (c.read ht n).val k ≤ E.emb h v) :
    E.basic s p ≤ v := by
  obtain ⟨a, ha, ht', hk⟩ := c.extend_at (t := t) p n hn k
  have hp : E.Le s p (p.put i a) :=
    le_of_eqOn fun j hj => (put_of_ne p (show j ≠ i from fun hji => hs (hji ▸ hj)) a).symm
  refine hp.basic.trans ((basic_emb h).mp ((le_inf ha.basic ?_).trans hv))
  exact c.certifies (by rw [put_at]; exact ht') (by simpa only [put_at] using hk)

end Cohen

end Engine

end TopologyByExample.Forcing.Preparation
