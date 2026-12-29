/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.OpenProblems.Resolved.ProfileThinMatchings
import Mathlib.Tactic

/-!
# Finite conditions for coloring a two-thin permutation action

For each finite family of permutations all sufficiently remote orbits
have size at most two. A condition records finitely many permutations
and colors a finite invariant set containing all exceptional vertices.
On newly colored points extensions must respect the old matchings.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.ThinAction

open QagtPartQ3 SetTheory

variable {G : Subgroup (Equiv.Perm ℕ)}

/-- The undirected edges arising from the action of a finite set of permutations. -/
@[expose] public def edge (F : Finset G) (x y : ℕ) : Prop :=
  x ≠ y ∧ ∃ g ∈ F, g.val x = y ∨ g.val y = x

theorem edge_sym {F : Finset G} {x y : ℕ} (h : edge F x y) : edge F y x := by
  obtain ⟨hne, g, hg, h⟩ := h
  exact ⟨hne.symm, g, hg, h.symm⟩

theorem edge_mono {F F' : Finset G} (h : F ⊆ F') {x y : ℕ} (e : edge F x y) :
    edge F' x y := by
  obtain ⟨hne, g, hg, he⟩ := e
  exact ⟨hne, g, h hg, he⟩

/-- A finite family of permutations in a two-thin action induces a
matching outside some finite invariant enlargement of any finite set. -/
public theorem invariant (ht : IsMThinFinitary (permGroupCoarse G) 2 univ)
    (F : Finset G) (W : Set ℕ) (hw : W.Finite) :
    ∃ U : Set ℕ, U.Finite ∧ W ⊆ U ∧
      (∀ x y, x ∈ U → edge F x y → y ∈ U) ∧
      ∀ x, x ∉ U → ∀ y z, edge F x y → edge F x z → y = z := by
  classical
  let E := {p : ℕ × ℕ | p.1 = p.2 ∨ edge F p.1 p.2}
  have he : E ∈ permGroupCoarse G := by
    refine ⟨F ∪ F.image Inv.inv, ?_⟩
    rintro ⟨x,y⟩ (h | ⟨_, g, hg, h | h⟩)
    · exact Or.inl h
    · exact Or.inr ⟨g, Finset.mem_union_left _ hg, h⟩
    · exact Or.inr ⟨g⁻¹, Finset.mem_union_right _ (Finset.mem_image_of_mem _ hg),
        (g.val.symm_apply_eq.mpr h.symm)⟩
  obtain ⟨B, hb⟩ := ht E he
  have deg (x : ℕ) (hx : x ∉ B) (y z : ℕ) (hy : edge F x y) (hz : edge F x z) :
      y = z := by
    by_contra hn
    obtain ⟨hf, hh⟩ := hb x (mem_univ _) hx
    have sub : ({x, y, z} : Set ℕ) ⊆ {v ∈ univ | (x,v) ∈ E} := by
      simp only [insert_subset_iff, singleton_subset_iff, mem_ofPred, mem_univ, true_and]
      exact ⟨Or.inl rfl, Or.inr hy, Or.inr hz⟩
    have ht' := (ncard_le_ncard sub hf).trans hh
    simp [ncard_insert_of_notMem, hy.1, hz.1, hn] at ht'
  let D := W ∪ B
  have hd : D.Finite := hw.union B.finite_toSet
  let U := D ∪ {y | ∃ x ∈ D, edge F x y}
  have hdU : D ⊆ U := subset_union_left
  refine ⟨U, ?_, subset_union_left.trans hdU, ?_, ?_⟩
  · apply hd.union
    refine (F.finite_toSet.biUnion fun g _ => (hd.image g.val).union
      (hd.image g.val.symm)).subset ?_
    rintro y ⟨x, hx, _, g, hg, h⟩
    exact mem_iUnion₂.mpr ⟨g, hg, h.imp (fun e => ⟨x, hx, e⟩)
      fun e => ⟨x, hx, g.val.symm_apply_eq.mpr e.symm⟩⟩
  · intro x y hx he
    by_cases h : x ∈ D
    · exact Or.inr ⟨x, h, he⟩
    obtain ⟨z, hz, hzx⟩ := hx.resolve_left h
    have eq := deg x (fun e => h (Or.inr e)) y z he (edge_sym hzx)
    exact hdU (eq.symm ▸ hz)
  · exact fun x hx => deg x (fun e => hx (hdU (Or.inr e)))

structure Cond (G : Subgroup (Equiv.Perm ℕ)) where
  F : Finset G
  W : Set ℕ
  c : ℕ → Fin 2
  fin : W.Finite
  inv : ∀ x y, x ∈ W → edge F x y → y ∈ W
  deg : ∀ x, x ∉ W → ∀ y z, edge F x y → edge F x z → y = z

instance : Nonempty (Cond G) :=
  ⟨⟨∅, ∅, fun _ => 0, finite_empty, fun _ _ h => h.elim,
    fun _ _ _ _ h => (by simp [edge] at h)⟩⟩

def Ext (p q : Cond G) : Prop :=
  p.F ⊆ q.F ∧ p.W ⊆ q.W ∧ EqOn p.c q.c p.W ∧
    ∀ x y, x ∈ q.W → x ∉ p.W → edge p.F x y → q.c x ≠ q.c y

instance : Preorder (Cond G) where
  le := Ext
  le_refl p := ⟨Finset.Subset.refl _, Subset.rfl, fun _ _ => rfl, fun _ _ h hn => (hn h).elim⟩
  le_trans p q r h k := by
    change Ext p q at h
    change Ext q r at k
    refine ⟨h.1.trans k.1, h.2.1.trans k.2.1, fun x hx =>
      (h.2.2.1 hx).trans (k.2.2.1 (h.2.1 hx)), ?_⟩
    intro x y hx hn he
    by_cases hq : x ∈ q.W
    · have hy := q.inv x y hq (edge_mono h.1 he)
      rw [← k.2.2.1 hq, ← k.2.2.1 hy]
      exact h.2.2.2 x y hq hn he
    exact k.2.2.2 x y hx hq (edge_mono h.1 he)


theorem merge (ht : IsMThinFinitary (permGroupCoarse G) 2 univ) (p q : Cond G)
    (hw : p.W = q.W) (hc : EqOn p.c q.c p.W) (g : G) (v : ℕ) :
    ∃ r : Cond G, p ≤ r ∧ q ≤ r ∧ g ∈ r.F ∧ v ∈ r.W := by
  classical
  let F := insert g (p.F ∪ q.F)
  have hp : p.F ⊆ F := fun _ h => Finset.mem_insert_of_mem (Finset.mem_union_left _ h)
  have hq : q.F ⊆ F := fun _ h => Finset.mem_insert_of_mem (Finset.mem_union_right _ h)
  obtain ⟨U, hf, hsub, hi, hd⟩ := invariant ht F _ (p.fin.insert v)
  let t : Bool → Cond G := fun b => if b then q else p
  let M (b : Bool) (x y : ℕ) := x ∉ (t b).W ∧ edge (t b).F x y
  have hs (b x y) (h : M b x y) : M b y x :=
    ⟨fun hy => h.1 ((t b).inv y x hy (edge_sym h.2)), edge_sym h.2⟩
  obtain ⟨c, hcol⟩ := matching_colors (M := M) hs (fun _ _ _ h => h.2.1)
    (fun b x y z h k => (t b).deg x h.1 y z h.2 k.2)
  let r : Cond G := ⟨F, U, fun x => if x ∈ p.W then p.c x else c x, hf, hi, hd⟩
  have heu : p.W ⊆ U := (subset_insert _ _).trans hsub
  refine ⟨r, ?_, ?_, Finset.mem_insert_self _ _, hsub (mem_insert _ _)⟩
  · refine ⟨hp, heu, ?_, ?_⟩
    · intro x hx
      simp [r, hx]
    · intro x y _ hn he
      have hny : y ∉ p.W := fun e => hn (p.inv y x e (edge_sym he))
      simpa only [r, ite_eq_right hn, ite_eq_right hny] using
        hcol false x y ⟨hn, he⟩
  · refine ⟨hq, hw ▸ heu, ?_, ?_⟩
    · intro x hx
      have hxp : x ∈ p.W := hw.symm ▸ hx
      simpa only [r, ite_eq_left hxp] using (hc hxp).symm
    · intro x y _ hn he
      have hny : y ∉ q.W := fun e => hn (q.inv y x e (edge_sym he))
      simpa only [r, hw, ite_eq_right hn, ite_eq_right hny] using
        hcol true x y ⟨hn, he⟩

noncomputable def code (p : Cond G) : Finset (ℕ × Fin 2) :=
  (p.fin.image (fun x => (x,p.c x))).toFinset

theorem decode {p q : Cond G} (h : code p = code q) :
    p.W ⊆ q.W ∧ EqOn p.c q.c p.W := by
  have hp (x) (hx : x ∈ p.W) : x ∈ q.W ∧ p.c x = q.c x := by
    have hh : (x, p.c x) ∈ code q := h ▸ (show (x, p.c x) ∈ code p from
      Finite.mem_toFinset _ |>.mpr (mem_image_of_mem _ hx))
    rw [code, Finite.mem_toFinset] at hh
    obtain ⟨y, hy, e⟩ := hh
    obtain ⟨rfl, eq⟩ := Prod.mk.inj e
    exact ⟨hy, eq.symm⟩
  exact ⟨fun x hx => (hp x hx).1, fun x hx => (hp x hx).2⟩

theorem chain_condition (ht : IsMThinFinitary (permGroupCoarse G) 2 univ) :
    CCC (Cond G) := by
  intro A ha
  refine (mapsTo_image code A).countable_of_injOn ?_ (to_countable _)
  intro p hp q hq e
  by_contra hn
  obtain ⟨r, hr, hs, _⟩ := merge ht p q (Subset.antisymm (decode e).1 (decode e.symm).1)
    (decode e).2 1 0
  exact ha p hp q hq hn ⟨r, hr, hs⟩

end TopologyByExample.OpenProblems.Resolved.ThinAction
