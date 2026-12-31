/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.Axioms.SetTheoryFoundation
import all TopologyByExample.OpenProblems.Resolved.ProfileThinConditions
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Coloring two-thin actions on the natural numbers

Martin's axiom for ℵ₁ dense sets gives a coloring into two thin sets
for any two-thin permutation action of size at most ℵ₁. Each element of
the group must act across colors except at a finite stage of the filter.
This gives the negative consistency direction of TBE-OP-3282.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.ThinAction

open QagtPartQ3 Cardinal SetTheory

variable {G : Subgroup (Equiv.Perm ℕ)}

/-- Under MA(ℵ₁) a two-thin action of size at most ℵ₁ on ℕ has a coloring
by two colors with only finitely many nontrivial conflicts per permutation. -/
public theorem action_color (ma : MartinsAxiomKappa ℵ₁) (hg : #G ≤ ℵ₁)
    (ht : IsMThinFinitary (permGroupCoarse G) 2 univ) :
    ∃ c : ℕ → Fin 2, ∀ g : G, {x | x ≠ g.val x ∧ c x = c (g.val x)}.Finite := by
  let D (t : G × ℕ) := {q : Cond G | t.1 ∈ q.F ∧ t.2 ∈ q.W}
  have hD : ∀ d ∈ range D, IsCofinal d := by
    rintro _ ⟨t, rfl⟩ p
    obtain ⟨q, hq, _, hf, hw⟩ := merge ht p p rfl (fun _ _ => rfl) t.1 t.2
    exact ⟨q, ⟨hf, hw⟩, hq⟩
  have hd : #(range D) ≤ ℵ₁ := by
    refine mk_range_le.trans ?_
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact mul_le_of_le aleph0_lt_aleph_one.le hg aleph0_lt_aleph_one.le
  obtain ⟨H, ⟨_, hdir, _⟩, hgen⟩ := (martinsAxiomKappa_iff_cofinal ℵ₁).mp ma
    (Cond G) (chain_condition ht) _ hD hd
  choose p hp using fun t => hgen (D t) (mem_range_self t)
  let c (x : ℕ) := (p (1,x)).c x
  have hc (x : ℕ) (q : Cond G) (hq : q ∈ H) (hx : x ∈ q.W) : c x = q.c x := by
    obtain ⟨r, _, h₁, h₂⟩ := hdir _ (hp (1,x)).1 q hq
    exact (h₁.2.2.1 (hp (1,x)).2.2).trans (h₂.2.2.1 hx).symm
  refine ⟨c, fun g => (p (g,0)).fin.subset ?_⟩
  rintro x ⟨hn, he⟩
  by_contra hout
  obtain ⟨q, hq, h₁, h₂⟩ := hdir _ (hp (1,x)).1 _ (hp (g,0)).1
  have hx : x ∈ q.W := h₁.2.1 (hp (1,x)).2.2
  have e : edge (p (g,0)).F x (g.val x) := ⟨hn, g, (hp (g,0)).2.1, Or.inl rfl⟩
  have hy := q.inv _ _ hx (edge_mono h₂.1 e)
  exact h₂.2.2.2 _ _ hx hout e ((hc _ _ hq hx).symm.trans (he.trans (hc _ _ hq hy)))

/-- Under MA(ℵ₁) the subgroup of TBE-OP-3282 does not exist. -/
public theorem op3282MA (ma : MartinsAxiomKappa ℵ₁) :
    ¬ BanakhProtasovSubgroupSizeAlephOneTwoThinNotFiniteThin := by
  rintro ⟨G, hG, ht, hnot⟩
  obtain ⟨c, hc⟩ := action_color ma hG.le ht
  refine hnot ⟨2, fun i => {x | c x = i}, eq_univ_of_forall (fun x =>
    mem_iUnion.mpr ⟨c x, rfl⟩), ?_⟩
  rintro i E ⟨F, hf⟩
  have hb := F.finite_toSet.biUnion (fun g _ => hc g)
  refine ⟨hb.toFinset, fun x hx hout => ?_⟩
  have sub : {y ∈ {z | c z = i} | (x,y) ∈ E} ⊆ {x} := by
    rintro y ⟨hy, he⟩
    rcases hf he with eq | ⟨g, hg, eq⟩
    · exact Eq.symm eq
    change g.val x = y at eq
    subst y
    by_contra hn
    exact hout (Finite.mem_toFinset _ |>.mpr (mem_iUnion₂.mpr ⟨g, hg,
      Ne.symm hn, (show c x = i from hx).trans (Eq.symm hy)⟩))
  exact ⟨(finite_singleton _).subset sub, (ncard_le_ncard sub).trans_eq (ncard_singleton x)⟩

assert_standard_axioms op3282MA

end TopologyByExample.OpenProblems.Resolved.ThinAction
