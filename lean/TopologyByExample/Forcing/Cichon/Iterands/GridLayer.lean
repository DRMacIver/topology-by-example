/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Iterands.GridShape
public import TopologyByExample.Forcing.Cichon.Bookkeeping.WindowGrid

/-!
# Advancing coherent ultralimits through the root ages

Choose the new root labels using the old ultralimits at their own rows.
Changing these labels has no effect on the old windows, and each new
window gets its bound by coherent amalgamation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Preparation.Engine.Grid

variable {I L : Type u} [Zero L] {d : Layout I} {p : ℕ → Assignment I L}
variable {q : Assignment I L}

/-- Strengthenings of one label are compatible with many sequence terms,
for each choice of ultralimit over the preceding window. -/
def Good (E : Engine d L) (p : ℕ → Assignment I L) (i : I) : Prop :=
  ∀ T : Ultra (E.Val (d.before i)), ∃ l, ∀ b, (E.atStep i).rel b l ≤
    T (fun n => ⨆ c, (E.atStep i).rel c b ⊓ (E.atStep i).rel c (p n i))

theorem Good.exists_label {E : Engine d L} {i : I} {s : Window d}
    (h : Good E p i) (he : d.before i = s) (U : Ultra (E.Val s)) :
    ∃ l, LocalLimit E p i l U := by
  subst s
  obtain ⟨l, hl⟩ := h U
  refine ⟨l, fun _ b => ?_⟩
  simpa only [emb_refl] using hl b

theorem empty_layer (E : Engine d L) (p : ℕ → Assignment I L) (J : Finset ℕ) :
    Nonempty (Layer E p 0 (fun _ => ⊥) J) := by
  obtain ⟨U⟩ := Ultra.nonempty (E.Val ⊥)
  refine ⟨⟨fun _ => U, ?_, fun _ _ _ _ _ _ => Coherent.refl _⟩⟩
  intro j _
  refine (U.const_apply _).ge.trans (U.mono fun n => ?_)
  exact Le.basic (le_of_eqOn fun _ h => False.elim h)

variable {A R : Type u} [LinearOrder A] [WellFoundedLT A] [LinearOrder R]
variable {D : Schedule I A R} {E : Engine D.layout L} {r : Finset I}
variable {a : ℕ}

/-- Fill the root labels of age rank a, preserving the old assignment
on every window with strictly smaller age rank. -/
theorem update (hlim : ∀ i ∈ r, Good E p i)
    (F : Layer E p q (cut D r a) (Finset.range (r.card + 1))) :
    ∃ q' : Assignment I L, (∀ b, Set.EqOn q'.val q.val (cut D r a b)) ∧
      ∀ i ∈ r, ageRank D r i = a → LocalLimit E p i (q' i) (F.limit (rowRank D r i)) := by
  classical
  have hs (i : I) (hi : i ∈ r ∧ ageRank D r i = a) :
      ∃ l, LocalLimit E p i l (F.limit (rowRank D r i)) :=
    (hlim i hi.1).exists_label (by rw [cut_before D r hi.1, hi.2]) _
  choose l hl using hs
  let q' : Assignment I L :=
    ⟨fun i => if h : i ∈ r ∧ ageRank D r i = a then l i h else q i, by
      refine (r.finite_toSet.union q.finite).subset fun i hi => ?_
      by_cases h : i ∈ r ∧ ageRank D r i = a
      · exact Or.inl h.1
      · exact Or.inr (by simpa only [Set.mem_ofPred_eq, dite_eq_right h] using hi)⟩
  refine ⟨q', fun _ i hi => dite_eq_right (fun h => hi.1.ne h.2), fun i hi ha => ?_⟩
  have he : q' i = l i ⟨hi, ha⟩ := dite_eq_left ⟨hi, ha⟩
  rw [he]
  exact hl i _

theorem advance (hdis : Rooted p r) (hlim : ∀ i ∈ r, Good E p i)
    (F : Layer E p q (cut D r a) (Finset.range (r.card + 1))) :
    ∃ q', Nonempty (Layer E p q' (cut D r (a + 1)) (Finset.range (r.card + 1))) := by
  obtain ⟨q', hq, hq'⟩ := update hlim F
  let G : Layer E p q' (cut D r a) (Finset.range (r.card + 1)) :=
    ⟨F.limit, fun j hj => (Le.basic (le_of_eqOn (hq j))).trans (F.bound j hj), F.agree⟩
  have hnew : ∀ j ∈ Finset.range (r.card + 1), ∀ i ∈ (r : Set I),
      i ∈ cut D r (a + 1) j → i ∉ cut D r a j →
      (∀ k ∈ Finset.range (r.card + 1), k < j → i ∉ cut D r (a + 1) k) →
      D.layout.before i = cut D r a j ∧ LocalLimit E p i (q' i) (G.limit j) := by
    intro j _ i hi hn ho he
    obtain ⟨ha, hj⟩ := newly_visible D r hn ho he
    subst j
    exact ⟨by rw [cut_before D r hi, ha], hq' i hi ha⟩
  obtain ⟨H, _⟩ := Layer.lift r.finite_toSet hdis (cut_mono D r a) (cut_mono D r (a + 1))
    (cut_le_succ D r a) (cut_inter D r a) G hnew
  exact ⟨q', ⟨H⟩⟩

end TopologyByExample.Forcing.Preparation.Engine.Grid
