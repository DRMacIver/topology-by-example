/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Seq

/-!
# Threads in inverse sequences of finite graphs

Closed finite constraints allow any prescribed edge to lift. Compactness also lets a
sufficiently deep single graph detect any clopen partition of the thread space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172.GraphSeq

variable (S : GraphSeq)

instance : CompactSpace S.Point := by
  apply (isCompact_iff_compactSpace (s := {x : ∀ i, (S.obj i).V | ∀ (m n : ℕ) (h : m ≤ n),
    S.π h (x n) = x m})).mp
  apply IsClosed.isCompact
  simp only [ofPred_forall]
  exact isClosed_iInter fun m => isClosed_iInter fun n => isClosed_iInter fun h =>
    isClosed_eq (continuous_of_discreteTopology.comp (continuous_apply n)) (continuous_apply m)

theorem continuous_proj (n : ℕ) : Continuous (fun x : S.Point => x.val n) :=
  (continuous_apply n).comp continuous_subtypeVal

private def fill {m : ℕ} (a : (S.obj m).V) (i : ℕ) : (S.obj i).V :=
  if h : i ≤ m then S.π h a else Classical.arbitrary _

private theorem fill_coherent {m k : ℕ} (a : (S.obj m).V) (hk : k ≤ m)
    (i : ℕ) (hi : i ≤ k) (j : ℕ) (hj : j ≤ i) :
    S.π hj (S.fill a i) = S.fill a j := by
  simp only [fill, dite_eq_left (hi.trans hk), dite_eq_left (hj.trans (hi.trans hk))]
  rw [S.comp hj (hi.trans hk)]
  rfl

/-- Lifting an edge at one level to an adjacent pair of threads. -/
theorem edge_lift (n : ℕ) (a b : (S.obj n).V) (h : (S.obj n).adj a b) :
    ∃ x y : S.Point, x.val n = a ∧ y.val n = b ∧ S.Adj x y := by
  let X := ∀ i, (S.obj i).V
  let good (k : ℕ) (x : X) := ∀ i ≤ k, ∀ j, ∀ hj : j ≤ i, S.π hj (x i) = x j
  have cg (k : ℕ) : IsClosed {x : X | good k x} := by
    simp only [good, ofPred_forall]
    exact isClosed_iInter fun i => isClosed_iInter fun _ => isClosed_iInter fun j =>
      isClosed_iInter fun hj =>
        isClosed_eq (continuous_of_discreteTopology.comp (continuous_apply i)) (continuous_apply j)
  let F (k : ℕ) : Set (X × X) := {p | p.1 n = a ∧ p.2 n = b ∧ good k p.1 ∧ good k p.2 ∧
    ∀ i ≤ k, (S.obj i).adj (p.1 i) (p.2 i)}
  have hc (k : ℕ) : IsClosed (F k) := by
    simp only [F, ofPred_and, ofPred_forall]
    refine (isClosed_eq ((continuous_apply n).comp continuous_fst) continuous_const).inter
      ((isClosed_eq ((continuous_apply n).comp continuous_snd) continuous_const).inter
        (((cg k).preimage continuous_fst).inter (((cg k).preimage continuous_snd).inter ?_)))
    refine isClosed_iInter fun i => isClosed_iInter fun _ => ?_
    have hh : Continuous (fun p : X × X => (p.1 i, p.2 i)) :=
      ((continuous_apply i).comp continuous_fst).prodMk ((continuous_apply i).comp continuous_snd)
    exact (isClosed_discrete {e : (S.obj i).V × (S.obj i).V | (S.obj i).adj e.1 e.2}).preimage hh
  have hn (k : ℕ) : (F k).Nonempty := by
    obtain ⟨x, y, hx, hy, e⟩ := (S.π (le_max_left n k)).lift a b h
    refine ⟨(S.fill x, S.fill y), ?_, ?_, S.fill_coherent x (le_max_right n k),
      S.fill_coherent y (le_max_right n k), ?_⟩
    · exact (dite_eq_left (le_max_left n k)).trans hx
    · exact (dite_eq_left (le_max_left n k)).trans hy
    · intro i hi
      have h' := hi.trans (le_max_right n k)
      simp only [fill, dite_eq_left h']
      exact (S.π h').hom e
  have hd (k : ℕ) : F (k + 1) ⊆ F k :=
    fun _ hp => ⟨hp.1, hp.2.1, fun i hi => hp.2.2.1 i (Nat.le_succ_of_le hi),
      fun i hi => hp.2.2.2.1 i (Nat.le_succ_of_le hi),
      fun i hi => hp.2.2.2.2 i (Nat.le_succ_of_le hi)⟩
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    F hd hn (hc 0).isCompact hc
  have H := mem_iInter.mp hp
  exact ⟨⟨p.1, fun {i j} hij => (H j).2.2.1 j le_rfl i hij⟩,
    ⟨p.2, fun {i j} hij => (H j).2.2.2.1 j le_rfl i hij⟩, (H 0).1, (H 0).2.1,
    fun i => (H i).2.2.2.2 i le_rfl⟩

theorem proj_onto (n : ℕ) : Surjective (fun x : S.Point => x.val n) := by
  intro a
  obtain ⟨x, _, h, _⟩ := S.edge_lift n a a ((S.obj n).refl a)
  exact ⟨x, h⟩

instance : Nonempty S.Point :=
  (S.proj_onto 0 (Classical.arbitrary _)).nonempty

/-- Finite approximation of a decreasing intersection from the outside. -/
theorem closed_stage {X : Type} [TopologicalSpace X] [CompactSpace X]
    (F : ℕ → Set X) (hc : ∀ i, IsClosed (F i)) (hd : ∀ i, F (i + 1) ⊆ F i)
    {U : Set X} (ho : IsOpen U) (hi : ∀ x, (∀ i, x ∈ F i) → x ∈ U) (n : ℕ) :
    ∃ m ≥ n, F m ⊆ U := by
  by_contra! h
  have ha : Antitone F := antitone_nat_of_succ_le hd
  have hn (k : ℕ) : (F k \ U).Nonempty := by
    obtain ⟨x, hx, hu⟩ := not_subset.mp (h (max k n) (le_max_right k n))
    exact ⟨x, ha (le_max_left k n) hx, hu⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun k => F k \ U) (fun i => sdiff_subset_sdiff_left (hd i)) hn
    ((hc 0).inter ho.isClosed_compl).isCompact (fun i => (hc i).inter ho.isClosed_compl)
  exact (mem_iInter.mp hx 0).2 (hi x fun i => (mem_iInter.mp hx i).1)

/-- Equality at any sufficiently late stage places the pair in the specified entourage. -/
theorem same_stage {U : Set (S.Point × S.Point)} (ho : IsOpen U) (h : ∀ x, (x, x) ∈ U)
    (n : ℕ) : ∃ m ≥ n, ∀ x y : S.Point, x.val m = y.val m → (x, y) ∈ U := by
  let F (k : ℕ) : Set (S.Point × S.Point) := {p | p.1.val k = p.2.val k}
  have hc (k : ℕ) : IsClosed (F k) := isClosed_eq
    ((S.continuous_proj k).comp continuous_fst) ((S.continuous_proj k).comp continuous_snd)
  have hd (k : ℕ) : F (k + 1) ⊆ F k := by
    rintro ⟨x,y⟩ e
    exact (x.property (Nat.le_succ k)).symm.trans
      ((congrArg (S.π (Nat.le_succ k)) e).trans (y.property _))
  have hi (p : S.Point × S.Point) (hp : ∀ k, p ∈ F k) : p ∈ U := by
    obtain ⟨x,y⟩ := p
    have e : x = y := Subtype.ext (funext hp)
    exact e ▸ h x
  obtain ⟨m, hm, he⟩ := closed_stage F hc hd ho hi n
  exact ⟨m, hm, fun x y => @he (x,y)⟩

theorem clopen_stage {U : Set S.Point} (h : IsClopen U) (n : ℕ) :
    ∃ m ≥ n, ∀ x y : S.Point, x.val m = y.val m → (x ∈ U ↔ y ∈ U) := by
  obtain ⟨m, hm, he⟩ := S.same_stage
    ((h.isOpen.prod h.isOpen).union (h.compl.isOpen.prod h.compl.isOpen))
    (fun x => (em (x ∈ U)).imp (fun hx => ⟨hx,hx⟩) (fun hx => ⟨hx,hx⟩)) n
  refine ⟨m, hm, fun x y e => ?_⟩
  rcases he x y e with ⟨a,b⟩ | ⟨a,b⟩
  · exact iff_of_true a b
  · exact iff_of_false a b

theorem cylinder_inside {U : Set S.Point} (ho : IsOpen U) {x : S.Point} (hx : x ∈ U) (n : ℕ) :
    ∃ m ≥ n, ∀ y : S.Point, x.val m = y.val m → y ∈ U := by
  have h : IsOpen (({x}ᶜ : Set S.Point) ×ˢ (univ : Set S.Point) ∪ (U ×ˢ U)) :=
    (isClosed_singleton.isOpen_compl.prod isOpen_univ).union (ho.prod ho)
  obtain ⟨m, hm, he⟩ := S.same_stage h (fun y => by
    by_cases e : y = x
    · exact Or.inr ⟨e.symm ▸ hx, e.symm ▸ hx⟩
    · exact Or.inl ⟨e, mem_univ _⟩) n
  exact ⟨m, hm, fun y e => ((he x y e).resolve_left (fun a => a.1 rfl)).2⟩

theorem closed_adj_stage (k : ℕ) :
    IsClosed {p : S.Point × S.Point | (S.obj k).adj (p.1.val k) (p.2.val k)} := by
  have c : Continuous (fun p : S.Point × S.Point => (p.1.val k, p.2.val k)) :=
    ((S.continuous_proj k).comp continuous_fst).prodMk ((S.continuous_proj k).comp continuous_snd)
  exact (isClosed_discrete {e : (S.obj k).V × (S.obj k).V | (S.obj k).adj e.1 e.2}).preimage c

theorem closed_adj : IsClosed {p : S.Point × S.Point | S.Adj p.1 p.2} := by
  simp only [Adj, ofPred_forall]
  exact isClosed_iInter S.closed_adj_stage

/-- An open neighborhood of the closed adjacency relation contains a finite approximation. -/
theorem adj_stage {U : Set (S.Point × S.Point)} (ho : IsOpen U)
    (h : ∀ x y : S.Point, S.Adj x y → (x, y) ∈ U) (n : ℕ) :
    ∃ m ≥ n, ∀ x y : S.Point, (S.obj m).adj (x.val m) (y.val m) → (x, y) ∈ U := by
  let F (k : ℕ) : Set (S.Point × S.Point) := {p | (S.obj k).adj (p.1.val k) (p.2.val k)}
  have hd (k : ℕ) : F (k + 1) ⊆ F k := by
    rintro ⟨x,y⟩ e
    have h' := (S.π (Nat.le_succ k)).hom (x := x.val _) (y := y.val _) e
    rw [x.property, y.property] at h'
    exact h'
  obtain ⟨m, hm, he⟩ := closed_stage F S.closed_adj_stage hd ho (fun p => h p.1 p.2) n
  exact ⟨m, hm, fun x y => @he (x,y)⟩

theorem neighbor_stage (ht : ∀ {x y z : S.Point}, S.Adj x y → S.Adj y z → S.Adj x z)
    (x : S.Point) (n : ℕ) :
    ∃ m, ∃ h : n ≤ m, ∀ y : S.Point, S.Adj x y → ∀ b, (S.obj m).adj (y.val m) b →
      ∃ z : S.Point, S.Adj x z ∧ z.val n = S.π h b := by
  let A := {z : S.Point | S.Adj x z}
  have ca : IsClosed A := S.closed_adj.preimage (continuous_const.prodMk continuous_id)
  let V := (fun y : S.Point => y.val n) '' A
  obtain ⟨m, hm, he⟩ := S.adj_stage
    ((ca.isOpen_compl.preimage continuous_fst).union
      ((isOpen_discrete V).preimage ((S.continuous_proj n).comp continuous_snd)))
    (fun y z e => (em (S.Adj x y)).symm.imp id (fun hy => ⟨z, ht hy e, rfl⟩)) n
  refine ⟨m, hm, fun y hy b hb => ?_⟩
  obtain ⟨w, rfl⟩ := S.proj_onto m b
  rw [w.property]
  exact (he y w hb).resolve_left (fun a => a hy)

end TopologyByExample.OpenProblems.Solutions.TbeOp0172.GraphSeq
