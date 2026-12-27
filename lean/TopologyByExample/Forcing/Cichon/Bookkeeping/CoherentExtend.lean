/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Bookkeeping.Amalgamate
public import TopologyByExample.Forcing.Cichon.Bookkeeping.Coherent

/-!
# Extending coherent ultralimits to a larger window

A new finite part of the common root may appear outside both old windows.
For each new coordinate we assume a local compatibility test over the first
window. Their finite conjunction is read by its ultralimit. The remaining
parts of the supports eventually miss any fixed assignment outside the old
windows. These are exactly the two ingredients needed for amalgamation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.Preparation.Engine

variable {I : Type u} {L : Type v} [Zero L] {d : Layout I} {E : Engine d L}
variable {s t v : Window d}

/-- Extend two coherent ultralimits while keeping a lower bound q on the
limit of a sequence p. At the new root r all orders are read on s. Elsewhere,
outside the two old windows, the sequence has pairwise disjoint supports. -/
theorem coherent_extend (hs : s ≤ v) (ht : t ≤ v)
    (U : Ultra (E.Val s)) (V : Ultra (E.Val t)) (W : Ultra (E.Val (s ⊓ t)))
    (hU : Coherent inf_le_left W U) (hV : Coherent inf_le_right W V)
    (p : ℕ → Assignment I L) (q : Assignment I L)
    (hsq : E.basic s q ≤ U (fun n ↦ E.basic s (p n)))
    (htq : E.basic t q ≤ V (fun n ↦ E.basic t (p n)))
    (r : Set I) (hr : r.Finite)
    (hnew : ∀ i ∈ r, i ∈ v ∧ i ∉ s ∧ i ∉ t ∧ d.before i = s)
    (hdis : ∀ m n : ℕ, m ≠ n → ∀ i ∈ v, i ∉ s → i ∉ t → i ∉ r →
      p m i ≠ 0 → p n i ≠ 0 → False)
    (hlim : ∀ i ∈ r, ∀ (e : d.before i = s) (b : L),
      E.basic s q ⊓ E.emb e.le ((E.atStep i).rel b (q i)) ≤
        U (fun n ↦ E.emb e.le
          (⨆ c, (E.atStep i).rel c b ⊓ (E.atStep i).rel c (p n i)))) :
    ∃ T : Ultra (E.Val v), Coherent hs U T ∧ Coherent ht V T ∧
      E.basic v q ≤ T (fun n ↦ E.basic v (p n)) := by
  classical
  refine Ultra.extend (E.emb hs) (E.emb ht) U V _ _
    (coherent_consistent hs ht hU hV) ?_
  intro a b x k h
  rw [inf_comm] at h
  obtain ⟨z, hz, hz'⟩ := basic_refine h
  have hxa := hz'.trans inf_le_left
  have hx := hxa.trans inf_le_left
  have ha := (basic_emb hs).mp (hxa.trans inf_le_right)
  have hb := (basic_emb ht).mp (hz'.trans inf_le_right)
  have hsz := (hz.mono hs).basic.trans hsq
  have htz := (hz.mono ht).basic.trans htq
  let _ := hr.fintype
  let prev (i : r) := (hnew i i.property).2.2.2
  let F (i : r) (n : ℕ) := E.emb (prev i).le
    (⨆ c, (E.atStep i).rel c (z i) ⊓ (E.atStep i).rel c (p n i))
  let A := Finset.univ.inf F
  have hA : E.basic s z ≤ U A := by
    unfold A
    rw [map_finset_inf]
    refine Finset.le_inf fun i _ ↦ ?_
    exact (le_inf (hz.mono hs).basic
      ((basic_emb (prev i).le).mpr (hz.rel (hnew i i.property).1))).trans
        (hlim i i.property (prev i) (z i))
  have htest : E.basic s z ≤ U (fun n ↦ a n ⊓ A n) := by
    rw [U.inf]
    exact le_inf ha hA
  obtain ⟨K, hK⟩ := eventually_disjoint hdis z
  obtain ⟨n, hn, u, hsa, htb, huz, hup⟩ :=
    coherent_samples hU hV htest hb hsz htz (max k K)
  have hp (i : r) : E.basic s u ≤ F i n :=
    (hsa.trans inf_le_right).trans ((Finset.inf_le (f := F) (Finset.mem_univ i)) n)
  obtain ⟨w, hw, hwz, hwp⟩ :=
    merge_outside hr hnew (hK n (max_le_iff.mp hn).2) huz hup (fun i hi _ ↦ hp ⟨i, hi⟩)
  have hs' := (basic_emb hs).mpr ((hw.mono le_sup_left).basic.trans (hsa.trans inf_le_left))
  have ht' := (basic_emb ht).mpr ((hw.mono le_sup_right).basic.trans htb)
  have hw' := le_inf (le_inf (le_inf (hwz.basic.trans hx) hs') ht') hwp.basic
  exact ⟨n, (max_le_iff.mp hn).1, fun he ↦ E.basic_ne_bot v w (bot_unique (hw'.trans he.le))⟩

end TopologyByExample.Forcing.Preparation.Engine
