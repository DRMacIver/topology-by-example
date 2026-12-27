/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FoldedFan.Labels
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Metrizable.Urysohn
import TopologyByExample.Theorems.ClosedEquivalence
import TopologyByExample.Theorems.TinyBundle020
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith

/-!
# The closed quotient giving the folded fan

Identify all the lower endpoints in Cantor space times a closed interval,
and on selected spokes fold an interval in two. The radii of the folds
form a null family. This is essential to the closedness of the relation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.FoldedFan


/-- Heights along a spoke before taking the quotient. -/
abbrev Height := Icc (0 : ℝ) 4

/-- The lower end of the interval to be folded. -/
def low (c : Address) := level c - radius c

/-- The upper end of the interval to be folded. -/
def high (c : Address) := level c + radius c

theorem limits (c : Address) :
    1 / 2 ≤ low c ∧ low c ≤ level c ∧ level c ≤ high c ∧ high c ≤ 7 / 2 := by
  unfold low high
  obtain ⟨h, h'⟩ := bounds c
  rcases level_cases c with e | e <;> exact ⟨by linarith, by linarith,
    by linarith, by linarith⟩

/-- Reflection about the marked height within the interval. -/
def Fold (c : Address) (t u : ℝ) : Prop :=
  t + u = 2 * level c ∧ low c ≤ t ∧ t ≤ high c

theorem Fold.symm {c : Address} {t u : ℝ} (h : Fold c t u) : Fold c u t := by
  unfold Fold low high at *
  exact ⟨by linarith, by linarith, by linarith⟩

/-- All height-zero points are identified. On each spoke the only
further identifications come from a single reflection. -/
def Rel (p q : Address × Height) : Prop :=
  (p.2.val = 0 ∧ q.2.val = 0) ∨
    (p.1 = q.1 ∧ (p.2.val = q.2.val ∨ Fold p.1 p.2.val q.2.val))

theorem Rel.bottom {p q : Address × Height} (h : Rel p q) (hz : p.2.val = 0) :
    q.2.val = 0 := by
  rcases h with h | ⟨-, e | e⟩
  · exact h.2
  · exact e.symm.trans hz
  linarith [(limits p.1).1, e.2.1]

theorem Rel.symm {p q : Address × Height} (h : Rel p q) : Rel q p := by
  rcases h with h | ⟨he, h⟩
  · exact .inl h.symm
  exact .inr ⟨he.symm, h.imp Eq.symm fun hf => he ▸ hf.symm⟩

theorem Rel.trans {p q u : Address × Height} (h : Rel p q) (k : Rel q u) : Rel p u := by
  by_cases hz : q.2.val = 0
  · exact .inl ⟨h.symm.bottom hz, k.bottom hz⟩
  rcases h with h | ⟨hp, h⟩
  · exact (hz h.2).elim
  rcases k with k | ⟨hu, k⟩
  · exact (hz k.1).elim
  refine Or.inr ⟨hp.trans hu, ?_⟩
  rcases h with h | h
  · rwa [h, hp]
  rcases k with k | k
  · exact .inr (k ▸ h)
  exact .inl (by linarith [h.1, k.1, congrArg level hp])

/-- Equivalence relation of the folded fan. -/
def gluing : Setoid (Address × Height) where
  r := Rel
  iseqv := ⟨fun _ => .inr ⟨rfl, .inl rfl⟩, fun h => h.symm, fun h k => h.trans k⟩

private abbrev Pairs := (Address × Height) × (Address × Height)

private def extra (c : Address) : Set Pairs :=
  {z | z.1.1 = c ∧ z.2.1 = c ∧ Fold c z.1.2.val z.2.2.val}

private theorem closed_extra (c : Address) : IsClosed (extra c) := by
  unfold extra Fold
  simp only [ofPred_and]
  repeat' first | apply IsClosed.inter | apply isClosed_eq | apply isClosed_le | fun_prop

private def approx (ε : ℝ) : Set Pairs :=
  {z | z.1.2.val = 0 ∧ z.2.2.val = 0} ∪
    {z | z.1.1 = z.2.1 ∧ |z.1.2.val - z.2.2.val| ≤ 2 * ε} ∪
      ⋃ c ∈ {c | ε ≤ radius c}, extra c

private theorem closed_approx (ε : ℝ) (he : 0 < ε) : IsClosed (approx ε) := by
  unfold approx
  refine IsClosed.union (IsClosed.union ?_ ?_)
    ((finite_large he).isClosed_biUnion fun c _ => closed_extra c)
  · exact (isClosed_eq (by fun_prop) continuous_const).inter
      (isClosed_eq (by fun_prop) continuous_const)
  simp only [ofPred_and]
  repeat' first | apply IsClosed.inter | apply isClosed_eq | apply isClosed_le | fun_prop

private theorem closed_relation : IsClosed {p : Pairs | Rel p.1 p.2} := by
  suffices {p : Pairs | Rel p.1 p.2} = ⋂ ε > 0, approx ε from
    this.symm ▸ isClosed_iInter fun ε => isClosed_iInter fun he => closed_approx ε he
  ext ⟨p, q⟩
  constructor
  · intro h
    refine mem_iInter₂.mpr fun ε he => ?_
    rcases h with h | ⟨h, e | e⟩
    · exact .inl (.inl h)
    · exact .inl (.inr ⟨h, by rw [e, sub_self, abs_zero]; linarith⟩)
    by_cases hr : ε ≤ radius p.1
    · exact .inr (mem_iUnion₂.mpr ⟨p.1, hr, rfl, h.symm, e⟩)
    refine .inl (.inr ⟨h, ?_⟩)
    unfold Fold low high at e
    exact abs_le.mpr ⟨by linarith, by linarith⟩
  intro h
  let ε := |p.2.val - q.2.val| / 4
  have aux {δ : ℝ} (hd : 0 < δ) :
      Rel p q ∨ (p.1 = q.1 ∧ |p.2.val - q.2.val| ≤ 2 * δ) := by
    rcases mem_iInter₂.mp h δ hd with (hz | hn) | hf
    · exact .inl (.inl hz)
    · exact .inr hn
    obtain ⟨c, -, hx, hy, f⟩ := mem_iUnion₂.mp hf
    change p.1 = c at hx
    change q.1 = c at hy
    exact .inl (.inr ⟨hx.trans hy.symm, .inr (hx.symm ▸ f)⟩)
  by_cases ht : p.2.val = q.2.val
  · exact (aux zero_lt_one).elim id fun e => .inr ⟨e.1, .inl ht⟩
  have hp := abs_pos.mpr (sub_ne_zero.mpr ht)
  exact (aux (δ := ε) (by unfold ε; positivity)).resolve_right fun he =>
    by unfold ε at he; linarith [he.2]

/-- The fan with small folds at the two marked heights. -/
def Space := Quotient gluing

instance : TopologicalSpace Space := inferInstanceAs (TopologicalSpace (Quotient gluing))
instance : CompactSpace Space := inferInstanceAs (CompactSpace (Quotient gluing))
instance : T2Space Space := t2Space_of_closed_relation gluing closed_relation

/-- Parametrization of a spoke by height, doubling back over the folded arm. -/
def point (c : Address) (t : Height) : Space := Quotient.mk gluing (c, t)

theorem eq_iff {c d : Address} {t u : Height} :
    point c t = point d u ↔ Rel (c, t) (d, u) :=
  ⟨Quotient.exact, fun h => Quotient.sound (s := gluing) h⟩

theorem continuous_quot : Continuous (fun p : Address × Height => point p.1 p.2) :=
  continuous_quotient_mk'

theorem continuous_point (c : Address) : Continuous (point c) :=
  continuous_quot.comp (continuous_const.prodMk continuous_id)

theorem exists_rep (x : Space) : ∃ c t, point c t = x := by
  obtain ⟨⟨c, t⟩, h⟩ := Quotient.exists_rep (s := gluing) x
  exact ⟨c, t, h⟩

instance : SecondCountableTopology Space := secondCountable_of_compact_surjection
  continuous_quot fun x => by
    obtain ⟨c, t, h⟩ := exists_rep x
    exact ⟨(c, t), h⟩

instance : MetrizableSpace Space := by infer_instance

end TopologyByExample.FoldedFan
