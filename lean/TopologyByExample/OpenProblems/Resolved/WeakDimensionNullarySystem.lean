/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70

/-!
# A zero-arity closed system changes the weak transfinite dimension

On the interval, two binary systems suffice to cover. The first pair can be
expanded to cover all but finitely many points, and the second can cover those
points. The variable-arity definition also admits the empty system indexed by
`Fin 0`. Together with the two endpoints this gives an essential family of two
systems. The comparison concerns this precise choice of allowed arities.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Metric
namespace TopologyByExample.OpenProblems.Resolved.WeakDimensionNullarySystem

open Opit2Ch57To70

local notation "I" => unitInterval

private theorem finite_boundary {A B : Set I} (ha : IsClosed A) (hb : IsClosed B)
    (hd : Disjoint A B) :
    ∃ U : Set I, IsOpen U ∧ A ⊆ U ∧ closure U ⊆ Bᶜ ∧ (frontier U).Finite := by
  obtain ⟨V, hv, hs, he⟩ :=
    normal_exists_closure_subset ha hb.isOpen_compl (disjoint_left.mp hd)
  apply ha.isCompact.induction_on
    (p := fun S ↦ ∃ U, IsOpen U ∧ S ⊆ U ∧ closure U ⊆ Bᶜ ∧ (frontier U).Finite)
  · exact ⟨∅, by simp⟩
  · rintro S T h ⟨U, hu, htu, hc, hf⟩
    exact ⟨U, hu, h.trans htu, hc, hf⟩
  · rintro S T ⟨U, hu, hsu, hc, hf⟩ ⟨W, hw, htw, hc', hf'⟩
    exact ⟨U ∪ W, hu.union hw, union_subset_union hsu htw,
      by rw [closure_union]; exact union_subset hc hc',
      (hf.union hf').subset ((frontier_union_subset U W).trans
        (union_subset_union inter_subset_left inter_subset_right))⟩
  · intro x hx
    obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp hv x (hs hx)
    refine ⟨ball x r, mem_nhdsWithin_of_mem_nhds (ball_mem_nhds x hr), ball x r,
      isOpen_ball, Subset.rfl, (closure_mono hsub).trans he, ?_⟩
    have hf : (sphere (x : ℝ) r).Finite := by
      rw [Real.sphere_eq_pair _ hr.le]
      exact (finite_singleton _).insert _
    exact (hf.preimage (Subtype.val_injective.injOn (s := _))).subset
      (show frontier (ball x r) ⊆ Subtype.val ⁻¹' sphere (x : ℝ) r from
        frontier_ball_subset_sphere)

private def Good (F : Fin 2 → Set I) : Prop :=
  (∀ i, IsClosed (F i)) ∧ Pairwise (fun i j ↦ Disjoint (F i) (F j))

private def Expands (F : Fin 2 → Set I) (O : Set I → Set I) : Prop :=
  (∀ A ∈ range F, IsOpen (O A) ∧ A ⊆ O A) ∧ (range F).PairwiseDisjoint O

private theorem expand {F : Fin 2 → Set I} (h : Good F) (D : Set I) (hd : D.Finite) :
    ∃ O, Expands F O ∧ D ⊆ ⋃ A ∈ range F, O A ∧ (⋃ A ∈ range F, O A)ᶜ.Finite := by
  classical
  have hr : range F = {F 0, F 1} := by
    ext x
    simp [Fin.exists_fin_two, eq_comm]
  by_cases he : F 0 = F 1
  · refine ⟨fun _ ↦ univ, ?_⟩
    simp [Expands, hr, he]
  have hdis : Disjoint (F 0 ∪ (D \ F 1)) (F 1) := by
    exact disjoint_union_left.mpr ⟨h.2 (by decide), disjoint_sdiff_left⟩
  obtain ⟨U, hu, ha, hb, hf⟩ :=
    finite_boundary ((h.1 0).union hd.sdiff.isClosed) (h.1 1) hdis
  let O := fun A : Set I ↦ if A = F 0 then U else (closure U)ᶜ
  have h0 : O (F 0) = U := by simp [O]
  have h1 : O (F 1) = (closure U)ᶜ := by simp [O, Ne.symm he]
  have hcov : (⋃ A ∈ range F, O A) = U ∪ (closure U)ᶜ := by simp [hr, h0, h1]
  refine ⟨O, ⟨?_, ?_⟩, ?_, ?_⟩
  · rw [hr]
    simp only [forall_mem_insert, forall_mem_singleton, h0, h1]
    exact ⟨⟨hu, subset_union_left.trans ha⟩, isClosed_closure.isOpen_compl,
      fun _ hx h ↦ hb h hx⟩
  · rw [hr]
    intro A ha B hb hne
    simp only [mem_insert_iff, mem_singleton_iff] at ha hb
    have hs : Disjoint (O (F 0)) (O (F 1)) := by
      rw [h0, h1]
      exact disjoint_compl_right.mono_left subset_closure
    rcases ha with rfl | rfl <;> rcases hb with rfl | rfl
    · exact (hne rfl).elim
    · exact hs
    · exact hs.symm
    · exact (hne rfl).elim
  · rw [hcov]
    intro x hx
    by_cases hx' : x ∈ F 1
    · exact Or.inr fun hy ↦ hb hy hx'
    exact Or.inl (ha (Or.inr ⟨hx, hx'⟩))
  · rw [hcov]
    exact hf.subset fun _ hx ↦ ⟨by by_contra h; exact hx (Or.inr h),
      fun hy ↦ hx (Or.inl (interior_subset hy))⟩

private theorem binary : TransfiniteDimWmLe 2 1 I := by
  classical
  have aux (σ : Set (Fin 2 → Set I)) (hg : ∀ f ∈ σ, Good f)
      (he : IsEssentialClosedSystems (fun f : σ ↦ range f.val)) : σ.Subsingleton := by
    intro a ha b hb
    by_contra hab
    obtain ⟨U, hu, -, hf⟩ := expand (hg a ha) ∅ finite_empty
    obtain ⟨V, hv, hc, -⟩ := expand (hg b hb) _ hf
    choose W hw using fun f : σ ↦ show ∃ O, Expands f.val O from by
      obtain ⟨O, ho, -⟩ := expand (hg _ f.property) ∅ finite_empty
      exact ⟨O, ho⟩
    let O (f : σ) := if f.val = a then U else if f.val = b then V else W f
    apply he.2
    refine ⟨O, fun f ↦ ?_, eq_univ_of_forall fun x ↦ ?_⟩
    · change Expands f.val (O f)
      unfold O
      split_ifs with h₁ h₂
      · rwa [h₁]
      · rwa [h₂]
      · exact hw f
    · by_cases hx : x ∈ ⋃ A ∈ range a, U A
      · exact mem_iUnion.mpr ⟨⟨a, ha⟩, by simpa [O] using hx⟩
      · exact mem_iUnion.mpr ⟨⟨b, hb⟩, by simpa [O, Ne.symm hab] using hc hx⟩
  refine ⟨fun σ ↦ if σ = ∅ then 1 else 0, by simp, ?_, ?_⟩
  · rintro σ _ ⟨τ, _, ⟨a, ha⟩, hd, _, _, hg, he⟩
    have hs : σ = ∅ := eq_empty_of_forall_notMem fun b hb ↦
      (disjoint_left.mp hd hb) ((aux _ hg he (Or.inl hb) (Or.inr ha)).symm ▸ ha)
    simp [hs]
  · rintro σ a _ _ ⟨τ, _, ⟨b, hb⟩, hd, _, _, hg, he⟩
    have hab : a = b := aux _ hg he (Or.inl (mem_insert _ _)) (Or.inr hb)
    exact (disjoint_left.mp hd (mem_insert a σ) (hab.symm ▸ hb)).elim

private theorem not_variable : ¬ TransfiniteDimWInftyLe 1 I := by
  classical
  let L := Σ n : ℕ, Fin n → Set I
  let a : L := ⟨0, Fin.elim0⟩
  let b : L := ⟨2, fun i ↦ if i = 0 then {0} else {1}⟩
  let σ : Set L := {a, b}
  have hab : a ≠ b := fun h ↦ (show (0 : ℕ) ≠ 2 by decide) (congrArg Sigma.fst h)
  have hva (u : L) (hu : u ∈ σ) :
      (∀ i, IsClosed (u.snd i)) ∧ Pairwise (fun i j ↦ Disjoint (u.snd i) (u.snd j)) := by
    rcases (show u = a ∨ u = b from hu) with rfl | rfl
    · exact ⟨fun i ↦ Fin.elim0 i, fun i ↦ Fin.elim0 i⟩
    · constructor
      · intro i
        change IsClosed (if i = 0 then ({0} : Set I) else {1})
        split <;> exact isClosed_singleton
      · change Pairwise (fun i j : Fin 2 ↦ Disjoint
          (if i = 0 then ({0} : Set I) else {1}) (if j = 0 then {0} else {1}))
        intro i j hij
        fin_cases i <;> fin_cases j <;> simp_all only [Fin.zero_eta,
          Fin.isValue, ne_eq, not_true_eq_false, Fin.mk_one, ite_true, ite_false, one_ne_zero,
          disjoint_singleton, zero_ne_one, not_false_eq_true]
  let z : σ := ⟨b, by simp [σ]⟩
  have h0 : ({0} : Set I) ∈ range z.val.snd := ⟨(0 : Fin 2), by simp [z, b]⟩
  have h1 : ({1} : Set I) ∈ range z.val.snd := ⟨(1 : Fin 2), by simp [z, b]⟩
  have hess : IsEssentialClosedSystems (fun f : σ ↦ range f.val.snd) := by
    refine ⟨⟨z, _, h0⟩, ?_⟩
    rintro ⟨O, ho, he⟩
    have hu := (ho z).1 _ h0
    have hv := (ho z).1 _ h1
    have hd := (ho z).2 h0 h1 (by simp)
    have hc : (O z {0})ᶜ = O z {1} := by
      ext x
      refine ⟨fun hx ↦ ?_, fun hy ↦ disjoint_left.mp hd.symm hy⟩
      have hx' : x ∈ ⋃ i : σ, ⋃ F ∈ range i.val.snd, O i F := by rw [he]; trivial
      obtain ⟨u, hu'⟩ := mem_iUnion.mp hx'
      rcases (show u.val = a ∨ u.val = b from u.property) with ha | hb
      · obtain ⟨_, ⟨i, _⟩, _⟩ := mem_iUnion₂.mp hu'
        have hi : u.val.fst = 0 := congrArg Sigma.fst ha
        exact (Nat.not_lt_zero i.val (hi ▸ i.isLt)).elim
      · have hz : u = z := Subtype.ext hb
        subst u
        obtain ⟨_, ⟨i, rfl⟩, hxF⟩ := mem_iUnion₂.mp hu'
        change x ∈ O z (if i = 0 then {0} else {1}) at hxF
        split at hxF
        · exact (hx hxF).elim
        · exact hxF
    have hcl : IsClopen (O z {0}) :=
      ⟨isOpen_compl_iff.mp (hc.symm ▸ hv.1), hu.1⟩
    rcases isClopen_iff.mp hcl with h | h
    · exact (show (0 : I) ∉ O z {0} by simp [h]) (hu.2 rfl)
    · exact disjoint_left.mp hd (show (1 : I) ∈ O z {0} by simp [h]) (hv.2 rfl)
  rintro ⟨r, hle, hpos, hlt⟩
  have hσ : σ.Finite := (finite_singleton b).insert a
  have hne : σ.Nonempty := ⟨a, by simp [σ]⟩
  have hdis : Disjoint ({a} : Set L) {b} := by simp [hab]
  have hp := hpos {a} (finite_singleton a)
    ⟨{b}, finite_singleton _, singleton_nonempty _, hdis, by
      rw [singleton_union]; exact ⟨hσ, hne, hva, hess⟩⟩
  have hlt' := hlt ∅ a finite_empty (by simp)
    ⟨{b}, finite_singleton _, singleton_nonempty _, by rw [insert_empty_eq]; exact hdis, by
      rw [insert_empty_eq, singleton_union]; exact ⟨hσ, hne, hva, hess⟩⟩
  rw [insert_empty_eq] at hlt'
  have hge : 1 ≤ r {a} := by simpa using (Order.succ_le_of_lt hp)
  exact (not_lt_of_ge hge) (hlt'.trans_le hle)

/-- TBE-OP-4595. The interval separates the two formal ranks at one. -/
public theorem interval : FedorchukTransfiniteDimW2LtDimWInfty :=
  ⟨I, inferInstance, 1, inferInstance, inferInstance, binary, not_variable⟩

end TopologyByExample.OpenProblems.Resolved.WeakDimensionNullarySystem
