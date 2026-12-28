/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OdExpansion.Paint

/-!
# Combinatorial covers descend through expansion

If the compressed traversal has a straight passage through a noncentral
endpoint, the incoming and outgoing edges in the full subdivision are
distinct. Otherwise a word would already have visited its end before
the last step. This proves the radial part of the contraction argument
of Hoehn and Maldonado-Garcia, Proposition 6.4.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions.IngramStar
open TopologyByExample.GraphApprox.Star

namespace TopologyByExample.OdExpansion

variable {n : ℕ} {G H : Diagram n} {δ : ℝ}

namespace Expansion

variable (D : Expansion G H) (F : H.Cover δ)

private theorem climb (e : G.E) (i : Fin n) (y : G.V)
    (h : level i (D.image F (G.lo e)) < level i (D.image F y)) :
    level i (D.walk F e (2 * n + 1)) < level i (D.image F y) := by
  by_contra! he
  rw [← D.walk_start] at h
  have hs (k : ℕ) (hk : k < 2 * n + 1) : Step (D.walk F e k) (D.walk F e (k + 1)) :=
    Or.inr (F.adjacent _ _ (D.step e k (by omega)))
  obtain ⟨_, l, hl, hl', _, heq⟩ := cross_pair hs le_rfl h he
  exact D.internal F e (by omega : 0 < l) (by omega) y
    (heq.trans (ray_level (by omega)))

private theorem descend (e : G.E) (i : Fin n) (y : G.V)
    (hy : 0 < level i (D.image F y))
    (h : level i (D.image F y) < level i (D.image F (G.lo e))) :
    level i (D.image F y) < level i (D.walk F e (2 * n + 1)) := by
  by_contra! he
  let f (k : ℕ) := D.walk F e (2 * n + 1 - k)
  have hs (k : ℕ) (hk : k < 2 * n + 1) : Step (f k) (f (k + 1)) := by
    apply Step.symm
    have h' : Adj (f (k + 1)) (D.walk F e (2 * n + 1 - (k + 1) + 1)) :=
      F.adjacent _ _ (D.step e (2 * n + 1 - (k + 1)) (by omega))
    rw [show 2 * n + 1 - (k + 1) + 1 = 2 * n + 1 - k by omega] at h'
    exact Or.inr h'
  have hh : level i (D.image F y) < level i (f (2 * n + 1)) := by
    simpa only [f, Nat.sub_self, D.walk_start] using h
  obtain ⟨k, hk, heq⟩ := cross hs he hh
  exact D.internal F e (by omega : 0 < 2 * n + 1 - k) (by omega) y
    (heq.trans (ray_level hy))

namespace Paint

variable {D F} (P : D.Paint F)

private theorem distinct {e d : G.E} {y : G.V}
    (hy : P.pos y ≠ none) (h₁ : Adj (P.pos y) (P.pos (G.lo e)))
    (h₂ : Adj (P.pos y) (P.pos (G.lo d))) (hne : P.pos (G.lo e) ≠ P.pos (G.lo d)) :
    D.walk F e (2 * n + 1) ≠ D.walk F d (2 * n + 1) := by
  obtain ⟨i, hi, h⟩ := straight hy h₁ h₂ hne
  have hp : 0 < level i (D.image F y) := by
    change 0 < level i (P.compress (D.image F y)) at hi
    rw [P.level_compress] at hi
    by_contra! h
    rw [Nat.eq_zero_of_le_zero h] at hi
    exact lt_irrefl 0 hi
  intro he
  rcases h with ⟨ha, hb⟩ | ⟨ha, hb⟩
  · have h₃ := D.climb F e i y (P.level_lt ha)
    have h₄ := D.descend F d i y hp (P.level_lt hb)
    rw [he] at h₃
    exact h₃.not_ge h₄.le
  have h₃ := D.climb F d i y (P.level_lt ha)
  have h₄ := D.descend F e i y hp (P.level_lt hb)
  rw [he] at h₄
  exact h₃.not_ge h₄.le

private theorem terminal {e : G.E} {y : G.V} (hy : G.hi e = y) :
    H.edge (D.word e (2 * n + 1)) (D.old y) := by
  have := D.step e (2 * n + 1) (by omega)
  rwa [show 2 * n + 1 + 1 = 2 * n + 2 by omega, D.last, hy] at this

private theorem radial {x y z v : G.V} {b : ℕ} {s t : ℝ}
    (hx : G.edge x y) (hz : G.edge y z) (hne : P.pos x ≠ P.pos z)
    (he : P.pos v = P.pos y) (hcen : P.pos y ≠ none)
    (hy : G.mark y = some (b, s)) (hv : G.mark v = some (b, t)) (hlt : s < t) :
    t - s < δ := by
  have h₁ := P.adjacent (G.symm hx)
  have h₂ := P.adjacent hz
  obtain ⟨e, ⟨rfl, hey⟩ | ⟨hey, _⟩⟩ := hx
  · obtain ⟨d, ⟨hdy, _⟩ | ⟨rfl, hdy⟩⟩ := hz
    · rw [hdy, G.lower] at hy
      contradiction
    have hx' := terminal (D := D) hey.symm
    have hz' := terminal (D := D) hdy.symm
    have hv' : H.mark (D.old v) = some (0, t) := by simp [D.kept, Diagram.folded, hv]
    have hy' : H.mark (D.old y) = some (0, s) := by simp [D.kept, Diagram.folded, hy]
    apply Diagram.radial_bound F hx' (H.symm hz') (P.distinct hcen h₁ h₂ hne)
      (P.outer he (by simp [Diagram.colour, hv])) _ hy' hv' hlt
    intro hh
    change D.image F y = none at hh
    exact hcen (by rw [pos, hh]; rfl)
  rw [hey, G.lower] at hy
  contradiction

/-- Contracting a cover gives a combinatorial cover at the original scale. -/
private def contract (hn : 2 ≤ n) (hd : δ ≤ 1 / (n : ℝ)) (P : D.Paint F) : G.Cover δ where
  vertex := P.pos
  color_eq _ _ := P.colours hn hd
  adjacent _ _ := P.adjacent
  radial _ _ _ _ hx hz _ _ _ _ hne he hc _ _ _ _ hlt _ hy hv :=
    P.radial hx hz hne he hc hy hv hlt

end Paint

/-- A combinatorial cover of an expansion induces a cover on the preceding diagram. -/
theorem contract (hn : 2 ≤ n) (hd : δ ≤ 1 / (n : ℝ)) (D : Expansion G H) (F : H.Cover δ) :
    Nonempty (G.Cover δ) := by
  obtain ⟨P⟩ := D.paint F hn hd
  exact ⟨P.contract hn hd⟩

end Expansion

end TopologyByExample.OdExpansion
