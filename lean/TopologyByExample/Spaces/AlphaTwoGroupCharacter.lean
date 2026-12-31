/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoGroupSmall

/-!
# Blocking convergence of one uncontrolled set

Every uncontrolled set admits a character taking nonzero values on an
infinite subset and agreeing with a finite mask on each previously
protected set. We make successive corrections, fixing the earlier
values and exhausting the whole group. A sequence of finite masks
can respect all old sets eventually when there are fewer than 𝔭 of them.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology Cardinal

namespace TopologyByExample.Alpha.RamseyGroup

variable {A : Set (Set V)} {T : Set V}

private theorem detected (h : ¬Controlled A T) {P : Set V} (hp : Controlled A P) :
    ∃ c, Mask c ∧ Kills c P ∧ ∃ v ∈ T, c v ≠ 0 := by
  by_contra hn
  obtain ⟨H, ha, hf, E, he, hk⟩ := hp
  apply h
  exact ⟨H, ha, hf, E, he, fun c hc h' v hv ↦ by_contra fun hv' ↦
    hn ⟨c, hc, hk c hc h', v, hv, hv'⟩⟩

private theorem masks_countable : {c : C | Mask c}.Countable := by
  classical
  have hf (s : Finset D) : {c : C | Uses coord s c}.Finite := by
    let read (v : V) (t : s) : F := coord t.val v
    let g (c : {c : C // Uses coord s c}) (u : s → F) := c.val (invFun read u)
    have he (c : {c : C // Uses coord s c}) (v : V) : g c (read v) = c.val v := by
      unfold g
      rw [← sub_eq_zero, ← map_sub]
      refine c.property _ fun t ht ↦ ?_
      rw [map_sub, sub_eq_zero]
      exact congrFun (invFun_eq (mem_range_self v : read v ∈ range read)) ⟨t, ht⟩
    apply Finite.of_injective g
    refine fun c d h ↦ Subtype.ext (AddMonoidHom.ext fun v ↦ ?_)
    exact (he c v).symm.trans ((congrFun h _).trans (he d v))
  have h : (⋃ s, {c : C | Uses coord s c}).Countable :=
    countable_iUnion fun s ↦ (hf s).countable
  refine h.mono fun c hc ↦ ?_
  obtain ⟨s, hs⟩ := hc
  exact mem_iUnion.mpr ⟨s, hs⟩

/-- An increasing exhaustion of the vectors containing each old set
eventually, with a detecting correction available at every step. -/
private theorem corrections (ha : Small A) (ht : ¬Controlled A T) :
    ∃ H : ℕ → Set V, Monotone H ∧ (∀ v, ∃ n, v ∈ H n) ∧
      (∀ P ∈ A, ∃ n, P ⊆ H n) ∧
      ∀ n (E : Set V), E.Finite → ∃ c, Mask c ∧ Kills c (H n ∪ E) ∧ ∃ v ∈ T, c v ≠ 0 := by
  classical
  let R (i : A ⊕ V) := Sum.elim (fun p : A ↦ p.val) (fun v ↦ {v}) i
  have hr (i) : Controlled A (R i) := by
    cases i with
    | inl p =>
      change Controlled A p.val
      refine ⟨{p.val}, singleton_subset_iff.mpr p.property, finite_singleton _, ∅,
        finite_empty, fun _ _ hk ↦ ?_⟩
      simpa only [sUnion_singleton, union_empty] using hk
    | inr v => exact Controlled.finite _ (finite_singleton _)
  let D := {c : C | Mask c ∧ ∃ v ∈ T, c v ≠ 0}
  have : Countable D := (masks_countable.mono (show D ⊆ _ from fun _ hc ↦ hc.1)).to_subtype
  have hi : #(A ⊕ V) < CardinalCharacteristics.pseudoIntersectionNumber := by
    rw [mk_sum, lift_id, lift_id]
    exact add_lt_of_lt omega_lt_p.le ha (mk_le_aleph0.trans_lt omega_lt_p)
  obtain ⟨u, hu⟩ := exists_eventually_of_lt_pseudoIntersectionNumber hi
    (fun i (c : D) ↦ Kills c.val (R i)) (by
      intro J
      obtain ⟨c, hc, hk, hv⟩ := detected ht (Controlled.biUnion J.finite_toSet fun i _ ↦ hr i)
      exact ⟨⟨c, hc, hv⟩, fun i hi v hv ↦ hk v (mem_iUnion₂.mpr ⟨i, hi, hv⟩)⟩)
  let H (n : ℕ) := {v | ∀ m ≥ n, (u m).val v = 0}
  have hp (v : V) : ∀ᶠ m in atTop, (u m).val v = 0 :=
    (hu (.inr v)).mono fun _ h ↦ h v (mem_singleton _)
  refine ⟨H, fun _ _ h _ hv m hm ↦ hv m (h.trans hm),
    fun v ↦ eventually_atTop.mp (hp v), ?_, ?_⟩
  · intro P hP
    obtain ⟨n, hn⟩ := eventually_atTop.mp (hu (.inl ⟨P, hP⟩))
    exact ⟨n, fun v hv m hm ↦ hn m hm v hv⟩
  intro n E he
  obtain ⟨m, hm, hE⟩ := ((eventually_ge_atTop n).and
    ((eventually_all_finite he).mpr fun v _ ↦ hp v)).exists
  exact ⟨_, (u m).property.1, fun v hv ↦ hv.elim (fun h ↦ h m hm) (hE v), (u m).property.2⟩

private theorem limit_char (c : ℕ → C) (P : ℕ → Set V) (hm : Monotone P)
    (hu : ∀ v, ∃ n, v ∈ P n) (hs : ∀ n v, v ∈ P n → c (n + 1) v = c n v) :
    ∃ d : C, ∀ n v, v ∈ P n → d v = c n v := by
  choose f hf using hu
  let d (v) := c (f v) v
  have he (n) (v) (hv : v ∈ P n) (m) (hn : n ≤ m) : c m v = c n v := by
    induction m, hn using Nat.le_induction with
    | base => rfl
    | succ k hk ih => exact (hs k v (hm hk hv)).trans ih
  have heq (n) (v) (hv : v ∈ P n) : d v = c n v :=
    ((he (f v) v (hf v) _ (le_max_left (f v) n)).symm.trans (he n v hv _ (le_max_right _ _)))
  have hl (v) : ∀ᶠ n in atTop, d v = c n v :=
    (eventually_ge_atTop (f v)).mono fun n hn ↦ heq n v (hm hn (hf v))
  refine ⟨{ toFun := d, map_zero' := map_zero (c (f 0)), map_add' := ?_ }, heq⟩
  intro v w
  obtain ⟨n, ha, hv, hw⟩ := ((hl (v + w)).and ((hl v).and (hl w))).exists
  exact ha.trans ((map_add (c n) v w).trans (congrArg₂ (· + ·) hv hw).symm)

private abbrev Record := {c : C // Mask c} × {E : Set V // E.Finite}

private def Extend (T P : Set V) (s : Record) (v : V) (t : Record) : Prop :=
  v ∈ T ∧ v ∉ s.2.val ∧ t.2.val = insert v s.2.val ∧ t.1.val v ≠ 0 ∧
    ∀ x ∈ P ∪ s.2.val, t.1.val x = s.1.val x

private theorem extend {P : Set V}
    (hp : ∀ E : Set V, E.Finite → ∃ c, Mask c ∧ Kills c (P ∪ E) ∧ ∃ v ∈ T, c v ≠ 0)
    (s : Record) : ∃ v t, Extend T P s v t := by
  obtain ⟨c, hc, hk, v, hv, he⟩ := hp _ s.2.property
  have hn : v ∉ s.2.val := fun h ↦ he (hk v (Or.inr h))
  let E : {E : Set V // E.Finite} := ⟨insert v s.2.val, s.2.property.insert _⟩
  by_cases hz : s.1.val v = 0
  · refine ⟨v, (⟨s.1.val - c, s.1.property.sub hc⟩, E), hv, hn, rfl, ?_, ?_⟩
    · exact sub_ne_zero.mpr fun h ↦ he (h.symm.trans hz)
    intro x hx
    exact (show s.1.val x - c x = s.1.val x by rw [hk x hx, sub_zero])
  exact ⟨v, (s.1, E), hv, hn, rfl, hz, fun _ _ ↦ rfl⟩

/-- One more character can ensure that an uncontrolled set fails to
converge, without disturbing any set on the existing list. -/
theorem prevent (ha : Small A) (h : ∀ P ∈ A, ∀ t, Null (coord t) P)
    (ht : ¬Controlled A T) : ∃ c, (∀ P ∈ A, Null c P) ∧ ¬Null c T := by
  obtain ⟨H, hh, hpt, hset, hext⟩ := corrections ha ht
  let init : Record := (⟨0, Built.zero⟩, ⟨∅, finite_empty⟩)
  obtain ⟨v, s, -, hs⟩ := steps init (fun n ↦ Extend T (H n))
    (fun n ↦ extend (hext n))
  have hm : Monotone (fun n ↦ (s n).2.val) := by
    refine monotone_nat_of_le_succ fun n ↦ ?_
    change (s n).2.val ⊆ (s (n + 1)).2.val
    rw [(hs n).2.2.1]
    exact subset_insert _ _
  have hv (n) : v n ∈ (s (n + 1)).2.val := by rw [(hs n).2.2.1]; exact mem_insert _ _
  have hn {i j} (hij : i < j) : v i ≠ v j :=
    fun he ↦ (hs j).2.1 (he ▸ (show v i ∈ (s j).2.val from hm hij (hv i)))
  have hi : Injective v := by
    intro i j he
    exact le_antisymm (le_of_not_gt fun h ↦ hn h he.symm) (le_of_not_gt fun h ↦ hn h he)
  obtain ⟨c, hc⟩ := limit_char (fun n ↦ (s n).1.val) (fun n ↦ H n ∪ (s n).2.val)
    (fun _ _ h ↦ union_subset_union (hh h) (hm h))
    (fun v ↦ (hpt v).imp fun _ he ↦ Or.inl he) (fun n ↦ (hs n).2.2.2.2)
  refine ⟨c, fun P hp ↦ ?_, (infinite_range_of_injective hi).mono ?_⟩
  · obtain ⟨n, hn⟩ := hset P hp
    exact ((s n).1.property.null (h P hp)).subset fun x hx ↦
      ⟨hx.1, fun he ↦ hx.2 ((hc n x (Or.inl (hn hx.1))).trans he)⟩
  rintro _ ⟨n, rfl⟩
  exact ⟨(hs n).1, fun he ↦ (hs n).2.2.2.1
    ((hc (n + 1) _ (Or.inr (hv n))).symm.trans he)⟩

end TopologyByExample.Alpha.RamseyGroup
