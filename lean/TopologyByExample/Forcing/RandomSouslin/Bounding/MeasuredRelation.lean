/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.Incomparable
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Thin
import Mathlib.Combinatorics.Pigeonhole
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.CoveredNodes.Delta
import TopologyByExample.Forcing.RandomSouslin.MeasureWidth

/-!
# Thin relations from names for Souslin trees

Relate two nodes if some condition of relative measure at least `1/k` forces the first to be
equal to or a predecessor of the second. Uncountable sets have arbitrarily large antichains for
this relation, by repeatedly picking a point with an unbounded set of distant successors.

For each node, its predecessors at this threshold meet an antichain at threshold `1/(2k)²`
in at most `2k` points. Indeed any two predecessors are comparable, so the events witnessing
predecessorhood have small pairwise intersections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel CompactLSpaces MeasureTheory CanjarIteration

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
  {p₀ E : ZFSet.{u}}

local notation "W" => aleph1In M.carrier

/-- An ordered pair is forced by a condition of relative measure at least `1/k`. Include
equality so that free sets must be disjoint. -/
@[expose] noncomputable def relatedAt (p₀ E : ZFSet.{u}) (k : ℕ) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦ ∃ p ∈ P.P, P.Le p p₀ ∧ (x = y ∨ Rel E x y p) ∧
    m.μ.real (m.c p₀) ≤ k * m.μ.real (m.c p)) W W

variable (h₀ : IsForcedTransitive M P p₀ E)

namespace IsForcedTransitive

include h₀

theorem relatedAt_mem (k : ℕ) : relatedAt m p₀ E k ∈ M.carrier := by
  have hp := trans P.P_mem h₀.mem_P
  have hc : Definable1 M.carrier (fun p ↦ p ∈ P.P ∧
      m.μ.real (m.c p₀) ≤ k * m.μ.real (m.c p)) :=
    ((m.definable_le 1 k).spec hp).of_iff fun _ _ ↦ by simp [h₀.mem_P]
  have hP := P.P_mem
  have hE := h₀.mem
  have hl : Definable2 M.carrier P.Le := (P.delta0_le 0 1).toDefinable
  refine pairSep_mem ?_ aleph1In_mem aleph1In_mem
  have hd : Definable2 M.carrier (fun x y ↦ ∃ p ∈ P.P, P.Le p p₀ ∧ (x = y ∨ Rel E x y p) ∧
      (p ∈ P.P ∧ m.μ.real (m.c p₀) ≤ k * m.μ.real (m.c p))) := by
    unfold Rel
    zfdef [hc, hl]
  exact hd.of_iff fun _ _ ↦ exists_congr fun p ↦ and_congr_right fun hp ↦ by simp [hp]

private theorem le_of_forced {x y p : ZFSet.{u}} (hp : P.Le p p₀)
    (h : x = y ∨ Rel E x y p) : x = y ∨ x ∈ y := by
  obtain ⟨G, hG, hpG⟩ := exists_generic M P hp.mem_left
  exact h.imp_right fun he ↦
    (h₀.souslin G hG (hG.upward hpG h₀.mem_P hp)).lt x y ⟨p, hpG, he⟩

private theorem le_of_related {x y : ZFSet.{u}} {k : ℕ}
    (h : ZFSet.pair x y ∈ relatedAt m p₀ E k) : x = y ∨ x ∈ y := by
  obtain ⟨-, -, p, -, hp, he, -⟩ := pair_mem_pairSep.mp h
  exact h₀.le_of_forced hp he

private theorem exists_antichain (hP : HasCCC M.carrier P) (k : ℕ) (Z : ZFSet.{u})
    (hZ : Z ∈ M.carrier) (hs : Z ⊆ W) (hu : IsCofinalAleph1In M.carrier Z) (n : ℕ) :
    ∃ x : Fin (n + 1) → ZFSet.{u}, (∀ i, x i ∈ Z) ∧
      ∀ i j, i ≠ j → ZFSet.pair (x i) (x j) ∉ relatedAt m p₀ E k := by
  induction n generalizing Z with
  | zero =>
    obtain ⟨x, hx, -⟩ := hu _ omega_mem_aleph1In
    exact ⟨fun _ ↦ x, fun _ ↦ hx, fun i j h ↦ (h (Fin.ext (by omega))).elim⟩
  | succ n ih =>
    obtain ⟨ξ, hξ, hfar⟩ := h₀.toIsForcedRelation.exists_far m hP hZ hs hu
      (f := fun _ ↦ idFunc W) (fun _ ↦ idFunc_mem aleph1In_mem)
      (fun _ ↦ (isBijection_idFunc _).1.1) {0}
      (fun _ _ γ hγ ↦ ⟨γ, hγ, fun η hη h ↦ (apply_idFunc (hs hη)).symm ▸ h⟩) k
    let Y := ZFSet.sep (fun η ↦ ξ ∈ η ∧ ZFSet.pair ξ η ∉ relatedAt m p₀ E k) Z
    have hξM := trans hZ hξ
    have hR := h₀.relatedAt_mem m k
    have hY : Y ∈ M.carrier := sep_mem_of_definable (by zfdef) hZ
    have hYu : IsCofinalAleph1In M.carrier Y := by
      intro γ hγ
      obtain ⟨δ, hδ, hγδ, hξδ⟩ := exists_mem_aleph1In_above hγ (hs hξ)
      obtain ⟨η, hη, hδη, h⟩ := hfar δ hδ
      have hηt := (isOrdinal_aleph1In.mem (hs hη)).isTransitive
      have hξη := hηt.mem_trans hξδ hδη
      refine ⟨η, ZFSet.mem_sep.mpr ⟨hη, hξη, fun h' ↦ ?_⟩, hηt.mem_trans hγδ hδη⟩
      obtain ⟨-, -, p, -, hp, he, hl⟩ := pair_mem_pairSep.mp h'
      rcases he with he | he
      · exact ZFSet.mem_irrefl _ (he ▸ hξη)
      exact (h 0 (by simp) 0 (by simp) p hp (by rwa [apply_idFunc (hs hξ),
        apply_idFunc (hs hη)])).not_ge hl
    obtain ⟨x, hx, hxi⟩ := ih Y hY (fun _ h ↦ hs (ZFSet.mem_sep.mp h).1) hYu
    refine ⟨Fin.cons ξ x, Fin.cases hξ (fun i ↦ (ZFSet.mem_sep.mp (hx i)).1), fun i j ↦ ?_⟩
    refine Fin.cases ?_ (fun i ↦ ?_) i <;> refine Fin.cases ?_ (fun j ↦ ?_) j
    · exact fun h ↦ (h rfl).elim
    · exact fun _ ↦ (ZFSet.mem_sep.mp (hx j)).2.2
    · intro _ he
      have h := (ZFSet.mem_sep.mp (hx i)).2.1
      rcases h₀.le_of_related m he with he | he
      · change x i = ξ at he
        exact ZFSet.mem_irrefl _ (he ▸ h)
      · exact ZFSet.mem_asymm h he
    · exact fun h ↦ hxi i j fun e ↦ h (e ▸ rfl)

private theorem comparable {x x' y p : ZFSet.{u}} (hp : P.Le p p₀)
    (hx : x = y ∨ Rel E x y p) (hx' : x' = y ∨ Rel E x' y p)
    (hle : x = x' ∨ x ∈ x') : x = x' ∨ Rel E x x' p := by
  rcases hle with he | hlt
  · exact .inl he
  rcases hx' with rfl | hr'
  · exact hx
  rcases hx with rfl | hr
  · rcases h₀.le_of_forced hp (.inr hr') with he | he
    · exact .inl he.symm
    · exact (ZFSet.mem_asymm hlt he).elim
  exact .inr (((h₀.same_of_rel hp (γ := x') (fun _ h ↦ h) hr').2 p hp.mem_left
    (.refl hp.mem_left) x hlt).mpr hr)

/-- The predecessors at one threshold of a fixed point cannot contain a long antichain at a
smaller threshold. -/
theorem boundsPredecessors {k : ℕ} (hk : 0 < k) :
    BoundsPredecessors W (relatedAt m p₀ E k) (relatedAt m p₀ E ((2 * k) ^ 2)) (2 * k) := by
  classical
  intro n a ha han x hx hf
  by_contra! hn
  choose y hy hxy using hn
  have haf := Set.finite_of_encard_le_coe han
  have hac : haf.toFinset.card ≤ n := by
    rw [haf.encard_eq_coe_toFinset_card] at han
    exact_mod_cast han
  obtain ⟨b, _, hcard⟩ := Finset.exists_lt_card_fiber_of_mul_lt_card_of_maps_to
    (s := Finset.univ) (t := haf.toFinset) (f := y) (n := 2 * k) (by simpa using hy)
    ((Nat.mul_le_mul_right _ hac).trans_lt (by simp))
  let F := Finset.univ.filter (fun i ↦ y i = b)
  have hmem i : ∃ p, P.Le p p₀ ∧ (x i = y i ∨ Rel E (x i) (y i) p) ∧
      m.μ.real (m.c p₀) ≤ k * m.μ.real (m.c p) := by
    obtain ⟨-, -, p, -, hp, hr⟩ := pair_mem_pairSep.mp (hxy i)
    exact ⟨p, hp, hr⟩
  choose p hp hr hl using hmem
  have hrel i (hi : i ∈ F) (r) (hrp : P.Le r (p i)) : x i = b ∨ Rel E (x i) b r := by
    rw [← (Finset.mem_filter.mp hi).2]
    exact (hr i).imp_right ((h₀.regular _).down _ _ hrp)
  refine hcard.not_ge (m.card_le_of_inter h₀.mem_P F p hk (fun i _ ↦ hp i) (fun i _ ↦ hl i)
    (fun i hi j hj hij ↦ ?_))
  by_contra! hμ
  have hpos : 0 < m.μ.real (m.c (p i) ∩ m.c (p j)) :=
    pos_of_mul_pos_right ((m.pos _ h₀.mem_P).trans hμ) (sq_nonneg _)
  obtain ⟨r, hri, hrj, he⟩ := m.inter _ (hp i).mem_left _ (hp j).mem_left hpos
  have hr₀ := hri.trans (hp i)
  have hle : m.μ.real (m.c p₀) ≤ (((2 * k) ^ 2 : ℕ) : ℝ) * m.μ.real (m.c r) := by
    rw [he]
    push_cast
    exact hμ.le
  rcases (isOrdinal_aleph1In.mem (hx i)).mem_trichotomous (isOrdinal_aleph1In.mem (hx j)) with
    h | h | h
  · exact hf i j hij (pair_mem_pairSep.mpr ⟨hx i, hx j, r, hri.mem_left, hr₀,
      h₀.comparable hr₀ (hrel i hi r hri) (hrel j hj r hrj) (.inr h), hle⟩)
  · exact hf i j hij (pair_mem_pairSep.mpr ⟨hx i, hx j, r, hri.mem_left, hr₀, .inl h, hle⟩)
  · exact hf j i hij.symm (pair_mem_pairSep.mpr ⟨hx j, hx i, r, hrj.mem_left, hr₀,
      h₀.comparable hr₀ (hrel j hj r hrj) (hrel i hi r hri) (.inr h), hle⟩)

/-- Every positive threshold gives a thin relation on the ordinals. -/
theorem thinRelation (hP : HasCCC M.carrier P) {k : ℕ} (hk : 0 < k) :
    IsThinRelation M.carrier W (relatedAt m p₀ E k) := by
  have hW := aleph1In_mem (M := M.carrier)
  have hR := h₀.relatedAt_mem m k
  refine ⟨hW, hR, fun y hy ↦ ?_, _, _, h₀.boundsPredecessors m hk, fun Z hZ hs hu ↦
    h₀.exists_antichain m hP _ Z hZ hs (PnRows.isCofinal_of_uncountable hZ hs hu)⟩
  have hyM := trans hW hy
  exact isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hW) (insert_mem hyM hyM)
    (fun x hx ↦ ZFSet.mem_insert_iff.mpr (h₀.le_of_related m (ZFSet.mem_sep.mp hx).2))
    (isCountableIn_insert hyM hyM (isCountableIn_of_mem_aleph1In hy))

end IsForcedTransitive

end TopologyByExample.Forcing
