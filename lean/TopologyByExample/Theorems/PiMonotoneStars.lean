/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompleteProperties

/-!
# Inverse stars in complete monotonically normal spaces

The centers of the neighborhoods containing a given point can be covered by
finitely many members of a prescribed cover. We well-order the filters that
escape the cover and use their failure to be Cauchy to choose neighborhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter Uniformity

namespace TopologyByExample.MonotoneCover

variable {X ι : Type*}

private def Small (U : ι → Set X) (S : Set X) : Prop :=
  ∃ s : Set ι, s.Finite ∧ ∀ y ∈ S, ∃ i ∈ s, y ∈ U i

private def Escaping (U : ι → Set X) :=
  {p : Filter X // p.NeBot ∧ ∀ i, (U i)ᶜ ∈ p}

private theorem escape {U : ι → Set X} (S : ℕ → Set X) (hs : Antitone S)
    (hb : ∀ n, ¬Small U (S n)) : ∃ p : Escaping U, ∀ n, S n ∈ p.val := by
  let p : Filter X := {
    sets := {T | ∃ n, ∃ s : Set ι, s.Finite ∧ ∀ y ∈ S n, (∀ i ∈ s, y ∉ U i) → y ∈ T}
    univ_sets := ⟨0, ∅, finite_empty, fun _ _ _ ↦ trivial⟩
    sets_of_superset := by
      rintro a b ⟨n,s,hf,h⟩ hab
      exact ⟨n,s,hf, fun y hy ht ↦ hab (h y hy ht)⟩
    inter_sets := by
      rintro a b ⟨n,s,hf,h⟩ ⟨m,t,hg,g⟩
      exact ⟨max n m, s ∪ t, hf.union hg, fun y hy ht ↦
        ⟨h y (hs (le_max_left _ _) hy) (fun i hi ↦ ht i (.inl hi)),
          g y (hs (le_max_right _ _) hy) (fun i hi ↦ ht i (.inr hi))⟩⟩ }
  have hp : p.NeBot := by
    apply neBot_iff.mpr
    intro heq
    have : ∅ ∈ p := heq.symm ▸ (show (∅ : Set X) ∈ (⊥ : Filter X) from trivial)
    revert this
    rintro ⟨n,s,hf,h⟩
    refine hb n ⟨s,hf, fun y hy ↦ ?_⟩
    by_contra! he
    exact h y hy he
  exact ⟨⟨p, hp, fun i ↦ ⟨0,{i},finite_singleton _, fun _ _ h ↦ h i rfl⟩⟩,
    fun n ↦ ⟨n,∅,finite_empty, fun _ h _ ↦ h⟩⟩

private theorem separate [UniformSpace X] [CompleteSpace X]
    {U : ι → Set X} (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i)
    (p : Escaping U) : ∃ E : X → Set X, (∀ x, IsOpen (E x) ∧ x ∈ E x) ∧
      ∀ T ∈ p.val, ∃ a ∈ T, ∃ b ∈ T, ∀ z, a ∈ E z → b ∉ E z := by
  have hp := p.property.1
  have h : ¬Cauchy p.val := by
    intro h
    obtain ⟨x, hx⟩ := cauchy_iff_exists_le_nhds.mp h
    obtain ⟨i, hi⟩ := hc x
    obtain ⟨y, hy, hny⟩ := Filter.nonempty_of_mem (inter_mem (hx ((ho i).mem_nhds hi))
      (p.property.2 i))
    exact hny hy
  rw [cauchy_iff] at h
  obtain ⟨s, hs, ht⟩ := not_forall.mp (show ¬∀ s ∈ 𝓤 X, ∃ t ∈ p.val, t ×ˢ t ⊆ s from
    fun h' ↦ h ⟨hp, h'⟩) |>.imp fun _ h' ↦ not_imp.mp h'
  obtain ⟨w, hw, hsym, hsub⟩ := comp_symm_mem_uniformity_sets hs
  refine ⟨fun z ↦ interior (SetRel.ball w z), fun z ↦
    ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr (SetRel.ball_mem_nhds z hw)⟩, ?_⟩
  intro T hT
  by_contra! h
  refine ht ⟨T, hT, ?_⟩
  rintro ⟨a,b⟩ ⟨ha,hb⟩
  obtain ⟨z, hz, hz'⟩ := h a ha b hb
  exact hsub (SetRel.prodMk_mem_comp (show a ∈ SetRel.ball w z from interior_subset hz)
    (SetRel.symm w (show b ∈ SetRel.ball w z from interior_subset hz')))

/-- Each point belongs to neighborhoods whose centers can all be covered by
finitely many members of the original open cover. -/
theorem finiteStars [t : TopologicalSpace X] [MonotonicallyNormalSpace X]
    [DieudonneCompleteSpace X] (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ W : X → Set X, (∀ x, IsOpen (W x) ∧ x ∈ W x) ∧
      ∀ x, ∃ s : Set ι, s.Finite ∧ ∀ y, x ∈ W y → ∃ i ∈ s, y ∈ U i := by
  classical
  obtain ⟨u, he, hu⟩ := DieudonneCompleteSpace.out (X := X)
  subst t
  choose i hi using hc
  obtain ⟨m, hm, cross⟩ := MonotonicallyNormalSpace.operator (X := X)
  let V (x : X) : ℕ → Set X := Nat.rec (U (i x)) fun _ s ↦ m x s ∩ s
  have hv (x : X) (n : ℕ) : IsOpen (V x n) ∧ x ∈ V x n := by
    induction n with
    | zero => exact ⟨ho _, hi x⟩
    | succ n ih =>
      obtain ⟨ha, hb⟩ := hm x _ ih.1 ih.2
      exact ⟨ha.inter ih.1, hb, ih.2⟩
  have hd (x : X) : Antitone (V x) :=
    antitone_nat_of_succ_le fun n ↦ inter_subset_right
  let S (x : X) (n : ℕ) := {y | x ∈ V y n}
  have hs (x : X) : Antitone (S x) := fun _ _ h y hy ↦ hd y h hy
  let R (x : X) : Set (Escaping U) := {p | ∀ n, S x n ∈ p.val}
  have propagate (x y : X) (h : x ∈ V y 1) (p : Escaping U) (hp : p ∈ R x) : p ∈ R y := by
    intro n
    refine mem_of_superset (inter_mem (hp (n+1)) (p.property.2 (i y))) ?_
    rintro z ⟨hz, hn⟩
    exact (cross y _ (ho _) (hi y) z _ (hv z n).1 (hv z n).2
      ⟨x, h.1, (show x ∈ V z (n+1) from hz).1⟩).resolve_right hn
  have small (y : X) (h : ¬(R y).Nonempty) : ∃ n, Small U (S y n) := by
    by_contra! hf
    exact h (escape _ (hs y) hf)
  let G (n : ℕ) := {x | Small U (S x n)}
  have good (y : X) (h : ¬(R y).Nonempty) : ∃ n, y ∈ interior (G n) := by
    obtain ⟨n, s, hf, hc'⟩ := small y h
    refine ⟨n+1, mem_interior.mpr ⟨V y 1, ?_, (hv y 1).1, (hv y 1).2⟩⟩
    intro x hx
    refine ⟨insert (i y) s, hf.insert _, ?_⟩
    intro z hz
    rcases cross y _ (ho _) (hi y) z _ (hv z n).1 (hv z n).2
      ⟨x, hx.1, (show x ∈ V z (n+1) from hz).1⟩ with h'|h'
    · obtain ⟨j, hj, hz'⟩ := hc' z h'
      exact ⟨j, .inr hj, hz'⟩
    exact ⟨i y, .inl rfl, h'⟩
  choose E hopen hsep using separate ho (fun x ↦ ⟨i x, hi x⟩)
  have wf : WellFounded (WellOrderingRel : Escaping U → Escaping U → Prop) :=
    WellOrderingRel.isWellOrder.wf
  let P (y : X) := if h : (R y).Nonempty then E (wf.min _ h) y ∩ V y 1
    else interior (G (good y h).choose) ∩ V y (good y h).choose
  have hp (y : X) : IsOpen (P y) ∧ y ∈ P y := by
    unfold P
    split
    · exact ⟨(hopen _ y).1.inter (hv y 1).1, (hopen _ y).2, (hv y 1).2⟩
    · rename_i h
      exact ⟨isOpen_interior.inter (hv y _).1, (good y h).choose_spec, (hv y _).2⟩
  have hsub (y : X) : P y ⊆ U (i y) := by
    unfold P
    split
    · exact fun _ h ↦ hd y (Nat.zero_le 1) h.2
    · rename_i h
      exact fun _ h' ↦ hd y (Nat.zero_le (good y h).choose) h'.2
  let Q (y : X) := m y (P y) ∩ P y
  have hq (y : X) : IsOpen (Q y) ∧ y ∈ Q y :=
    ⟨(hm y _ (hp y).1 (hp y).2).1.inter (hp y).1,
      (hm y _ (hp y).1 (hp y).2).2, (hp y).2⟩
  let W (y : X) := m y (Q y) ∩ Q y
  refine ⟨W, fun y ↦ ⟨(hm y _ (hq y).1 (hq y).2).1.inter (hq y).1,
    (hm y _ (hq y).1 (hq y).2).2, (hq y).2⟩, ?_⟩
  intro x
  have goodBound : Small U {y | x ∈ W y ∧ ¬(R y).Nonempty} := by
    by_cases h : ∃ n, x ∈ G n
    · obtain ⟨s, hf, hb⟩ := (show Small U (S x (Nat.find h)) from Nat.find_spec h)
      refine ⟨s, hf, ?_⟩
      rintro y ⟨hy, hn⟩
      have hy' := hy.2.2
      rw [show P y = _ from dite_eq_right hn] at hy'
      exact hb y (hd y (Nat.find_min' h (interior_subset hy'.1)) hy'.2)
    refine ⟨∅, finite_empty, ?_⟩
    rintro y ⟨hy, hn⟩
    have hy' := hy.2.2
    simp only [P, dite_eq_right hn] at hy'
    exact (h ⟨_, interior_subset hy'.1⟩).elim
  obtain ⟨s, hf, hb⟩ := goodBound
  let T := ⋃ y, ⋃ (_ : x ∈ W y), R y
  by_cases ht : T.Nonempty
  · let p := wf.min T ht
    obtain ⟨y, hy, hr⟩ := mem_iUnion₂.mp (show p ∈ T from wf.min_mem T ht)
    obtain ⟨a, ha, b, hb', hsep'⟩ := hsep p _ (hr 1)
    refine ⟨insert (i y) (insert (i a) (insert (i b) s)),
      ((hf.insert _).insert _).insert _, ?_⟩
    intro z hz
    by_cases hn : (R z).Nonempty
    case neg =>
      obtain ⟨j, hj, hz'⟩ := hb z ⟨hz, hn⟩
      exact ⟨j, .inr (.inr (.inr hj)), hz'⟩
    by_cases h : z ∈ U (i y)
    · exact ⟨i y, .inl rfl, h⟩
    have hyz : y ∈ Q z :=
      (cross y _ (hq y).1 (hq y).2 z _ (hq z).1 (hq z).2
        ⟨x, hy.1, hz.1⟩).resolve_right fun h' ↦ h (hsub y h'.2)
    have hyz' := hyz.2
    simp only [P, dite_eq_left hn] at hyz'
    have hpz := propagate y z hyz'.2 p hr
    have heq : wf.min (R z) hn = p :=
      Std.Trichotomous.trichotomous (r := WellOrderingRel) _ _
        (wf.not_lt_min T (mem_iUnion₂.mpr ⟨z, hz, wf.min_mem _ hn⟩))
        (wf.not_lt_min _ hpz)
    have aux (t : X) (ht' : t ∈ S y 1) : z ∈ U (i t) ∨ t ∈ E p z := by
      apply Or.imp_right _ (cross z _ (hp z).1 (hp z).2 t _ (ho _) (hi t)
        ⟨y, hyz.1, (show y ∈ V t 1 from ht').1⟩)
      simp only [P, dite_eq_left hn, heq]
      exact fun h' ↦ h'.1
    rcases aux a ha with h'|h'
    · exact ⟨i a, .inr (.inl rfl), h'⟩
    exact ⟨i b, .inr (.inr (.inl rfl)), (aux b hb').resolve_right (hsep' z h')⟩
  exact ⟨s, hf, fun y hy ↦ hb y ⟨hy, fun ⟨p, hp⟩ ↦ ht ⟨p, mem_iUnion₂.mpr ⟨y, hy, hp⟩⟩⟩⟩

end TopologyByExample.MonotoneCover
