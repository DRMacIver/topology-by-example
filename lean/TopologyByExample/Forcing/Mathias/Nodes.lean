/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HighSplitting.Select
public import TopologyByExample.Forcing.Mathias.Basic
public import TopologyByExample.Forcing.Proper.CountableWitnesses

/-!
# Nodes of Mathias conditions

The nodes of a condition of Mathias forcing are the finite sequences built from its stem and its
infinite part. The set of nodes belongs to the model, there are finitely many nodes with terms
below a given bound, and every condition has arbitrarily long nodes. The operations on conditions
are definable. The generic real is the union of the stems of the conditions in a filter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Mathias

open TransitiveModel

variable {N G : Set ZFSet.{u}} [TransitiveModel N] {s t v A B D X Y n p q r k m : ZFSet.{u}}

/-- `m` is the least element of `X`. -/
def Least (X m : ZFSet.{u}) : Prop := m ∈ X ∧ ∀ k ∈ X, m = k ∨ m ∈ k

/-- A nonempty set of natural numbers has a least member. -/
theorem exists_least (hX : X ⊆ ZFSet.omega) (hk : k ∈ X) : ∃ m, Least X m := by
  classical
  have h : ∃ i : ℕ, zfNat i ∈ X := by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hX hk)
    exact ⟨i, hk⟩
  refine ⟨_, Nat.find_spec h, fun l hl ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hX hl)
  rcases (Nat.find_min' h hl).eq_or_lt with he | he
  · exact .inl (congrArg zfNat he)
  · exact .inr (zfNat_mem_iff.mpr he)

omit [TransitiveModel N] in
/-- The order of the natural numbers is transitive. -/
theorem mem_trans_omega {k l m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (h : k ∈ l) (h' : l ∈ m) :
    k ∈ m :=
  (isOrdinal_omega.mem hm).isTransitive _ h' h

/-- The members of `X` larger than `m`. -/
theorem exists_beyond (hX : X ∈ N) (hi : IsInfiniteSubOmega X) (hm : m ∈ ZFSet.omega) :
    ∃ Y ∈ N, IsInfiniteSubOmega Y ∧ Y ⊆ X ∧ ∀ k ∈ Y, m ∈ k := by
  refine ⟨ZFSet.sep (fun k ↦ m ∈ k) X, sep_mem_of_definable
    (((PureDelta0.mem 0 1).toDefinablePred.spec (trans omega_mem hm)).of_iff
      fun _ _ ↦ by simp only [envCons_zero, envCons_succ]) hX,
    ⟨fun _ h ↦ hi.1 (ZFSet.sep_subset h), fun n hn ↦ ?_⟩, ZFSet.sep_subset,
    fun k hk ↦ (ZFSet.mem_sep.mp hk).2⟩
  have ho := isOrdinal_omega.{u}
  rcases (ho.mem hn).mem_trichotomous (ho.mem hm) with h | h | h
  · obtain ⟨k, hk, hmk⟩ := hi.2 m hm
    exact ⟨k, ZFSet.mem_sep.mpr ⟨hk, hmk⟩, mem_trans_omega (hi.1 hk) h hmk⟩
  · obtain ⟨k, hk, hmk⟩ := hi.2 m hm
    exact ⟨k, ZFSet.mem_sep.mpr ⟨hk, hmk⟩, h ▸ hmk⟩
  · obtain ⟨k, hk, hnk⟩ := hi.2 n hn
    exact ⟨k, ZFSet.mem_sep.mpr ⟨hk, mem_trans_omega (hi.1 hk) h hnk⟩, hnk⟩

/-- The set of sequences built from `s` and `A`. -/
noncomputable def nodes (s A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (Node s A) (finSeqs ZFSet.omega)

/-- The members of the set of nodes. -/
theorem mem_nodes (hs : s ∈ finSeqs ZFSet.omega) (hA : A ⊆ ZFSet.omega) :
    t ∈ nodes s A ↔ Node s A t :=
  ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨h.seq hs hA, h⟩⟩

/-- The set of nodes of a condition belongs to the model. -/
theorem nodes_mem (h : Cond N s A) : nodes s A ∈ N := by
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hs : s ∈ N := trans hF h.seq
  have hd := (((delta0_flat 0 1 2).toDefinablePred (M := N)).spec hs).spec (code_mem hs h.mem)
  have he : nodes s A = ZFSet.sep (Flat s (code s A)) (finSeqs ZFSet.omega) :=
    ZFSet.ext fun t ↦ by
      rw [nodes, ZFSet.mem_sep, ZFSet.mem_sep]
      exact and_congr_right fun ht ↦ node_iff h.seq h.inf.1 ht
  rw [he]
  exact sep_mem_of_definable (hd.of_iff fun _ _ ↦ by simp only [envCons_zero, envCons_succ]) hF

omit [TransitiveModel N] in
/-- There are finitely many nodes with terms below a given bound. -/
theorem finite_nodes (s A : ZFSet.{u}) (l : ℕ) :
    {t | Node s A t ∧ Above t (zfNat l)}.Finite := by
  induction l with
  | zero =>
    refine (Set.finite_singleton s).subset ?_
    rintro t ⟨ht, ha⟩
    cases ht with
    | base => rfl
    | step _ _ _ => exact (ZFSet.notMem_empty _ (above_snoc_iff.mp ha).2).elim
  | succ l ih =>
    refine (((ih.image fun t ↦ snoc t (zfNat l)).union ih).union
      (Set.finite_singleton s)).subset ?_
    rintro t ⟨ht, ha⟩
    cases ht with
    | base => exact .inr rfl
    | @step t k ht hk hak =>
      obtain ⟨h1, h2⟩ := above_snoc_iff.mp ha
      rcases ZFSet.mem_insert_iff.mp h2 with rfl | h2
      · exact .inl (.inl ⟨t, ⟨ht, hak⟩, rfl⟩)
      · refine .inl (.inr ⟨.step ht hk hak, above_snoc_iff.mpr ⟨?_, h2⟩⟩)
        exact hak.mono h2 (zfNat_mem_omega l)

/-! ### Infinite sets of the model -/

/-- The infinite subsets of `A` in the model. -/
noncomputable def parts (N : Set ZFSet.{u}) [TransitiveModel N] (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep IsInfiniteSubOmega (powersetIn N A)

/-- The members of the set of infinite subsets. -/
theorem mem_parts (hA : A ∈ N) : X ∈ parts N A ↔ X ∈ N ∧ X ⊆ A ∧ IsInfiniteSubOmega X := by
  rw [parts, ZFSet.mem_sep, mem_powersetIn hA, and_assoc]

/-- Being an infinite set of natural numbers is definable. -/
theorem definable_inf : Definable1 N IsInfiniteSubOmega :=
  ((((PureDelta0.ball 1 (PureDelta0.mem 0 1)).and
    (PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.mem 1 0)))).toDefinablePred.spec
      omega_mem).of_iff fun _ _ ↦ by simp only [envCons_zero, envCons_succ]; rfl)

/-- The set of infinite subsets belongs to the model. -/
theorem parts_mem (hA : A ∈ N) : parts N A ∈ N :=
  sep_mem_of_definable definable_inf (powersetIn_mem hA)

/-- The infinite sets of natural numbers in the model. -/
theorem mem_nat_parts : X ∈ parts N ZFSet.omega ↔ X ∈ N ∧ IsInfiniteSubOmega X :=
  (mem_parts omega_mem).trans ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, h.2.1, h.2⟩⟩

/-! ### Definability -/

omit [TransitiveModel N] in
/-- Substituting a definable value in a definable predicate. -/
theorem definable_subst {Q : (ℕ → ZFSet.{u}) → Prop} {g : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hg : DefinablePred N (fun ρ ↦ ρ 0 = g (fun i ↦ ρ (i + 1))))
    (hm : ∀ ρ, (∀ i, ρ i ∈ N) → g ρ ∈ N) (hQ : DefinablePred N Q) :
    DefinablePred N (fun ρ ↦ Q (envCons (g ρ) ρ)) := by
  refine (DefinablePred.ex (hg.and hQ)).of_iff fun ρ hρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, hm ρ hρ, rfl, h⟩⟩

/-- The function `code` is definable. -/
theorem definable_eq_code (p s A : ℕ) : DefinablePred N (fun ρ ↦ ρ p = code (ρ s) (ρ A)) := by
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  refine ((((PureDelta0.ball (p + 1) ((PureDelta0.mem 0 1).and (PureDelta0.bex (A + 2)
    (PureDelta0.isSnoc (s + 3) 0 1)))).and (PureDelta0.ball 0 ((PureDelta0.bex (A + 2)
      (PureDelta0.isSnoc (s + 3) 0 1)).imp (PureDelta0.mem 0 (p + 2))))).toDefinablePred
        (M := N)).spec hF).of_iff fun ρ _ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun h ↦ ZFSet.ext fun t ↦ ⟨fun ht ↦ ZFSet.mem_sep.mpr (h.1 t ht), fun ht ↦
    h.2 t (ZFSet.mem_sep.mp ht).1 (ZFSet.mem_sep.mp ht).2⟩, fun h ↦ h ▸
      ⟨fun t ht ↦ ZFSet.mem_sep.mp ht, fun t h1 h2 ↦ ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩⟩

/-- The function `tail` is definable. -/
theorem definable_eq_tail (p s B : ℕ) : DefinablePred N (fun ρ ↦ ρ p = tail (ρ s) (ρ B)) := by
  refine (((PureDelta0.ball p ((PureDelta0.mem 0 (B + 1)).and (delta0_above (s + 1) 0))).and
    (PureDelta0.ball B ((delta0_above (s + 1) 0).imp
      (PureDelta0.mem 0 (p + 1))))).toDefinablePred (M := N)).of_iff fun ρ _ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun h ↦ ZFSet.ext fun t ↦ ⟨fun ht ↦ mem_tail.mpr (h.1 t ht), fun ht ↦
    h.2 t (mem_tail.mp ht).1 (mem_tail.mp ht).2⟩, fun h ↦ h ▸
      ⟨fun t ht ↦ mem_tail.mp ht, fun t h1 h2 ↦ mem_tail.mpr ⟨h1, h2⟩⟩⟩

/-- Predensity below a condition is definable. -/
theorem definable_predenseBelow (P : ForcingPoset N) (hD : D ∈ N) :
    Definable1 N (IsPredenseBelow P D) := by
  have hT : IsTransitiveClass N := trans
  refine (DefinablePred.ball_const hT P.P_mem ((P.delta0_le 0 1).toDefinable.imp
    (DefinablePred.bex_const hT hD (P.delta0_compat 1 0).toDefinable))).of_iff fun ρ _ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun h r hr ↦ h r (hr.mem_left) hr, fun h r _ hr ↦ h r hr⟩

/-! ### Conditions below a condition -/

/-- Each extension of a condition has a node as its stem and a smaller infinite set. -/
theorem cond_of_le (h : Cond N s A) (hq : (mathiasPoset N).Le q (code s A)) :
    ∃ t X, Cond N t X ∧ q = code t X ∧ Node s A t ∧ X ⊆ A := (le_code_iff h).mp hq

/-- Shrinking the infinite set gives a stronger condition. -/
theorem Cond.le_shrink (h : Cond N s A) (hB : Cond N s B) (hs : B ⊆ A) :
    (mathiasPoset N).Le (code s B) (code s A) := code_le_code h hB .base hs

omit [TransitiveModel N] in
/-- A condition below `s, A` with stem `t` lies below the part of `A` above `t`. -/
theorem Cond.subset_tail (h : Cond N t X) (hXA : X ⊆ A) : X ⊆ tail t A :=
  fun k hk ↦ mem_tail.mpr ⟨hXA hk, h.above k hk⟩

/-- Predensity below a condition passes to stronger conditions. -/
theorem predense_mono (P : ForcingPoset N) (h : IsPredenseBelow P D p) (hq : P.Le q p) :
    IsPredenseBelow P D q := fun r hr ↦ h r (P.le_trans hr hq)

/-! ### Long nodes and the generic real -/

/-- The union of the stems of the conditions in `G`. -/
noncomputable def real (N G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ s A, Cond N s A ∧ code s A ∈ G ∧ x ∈ s) (ZFSet.prod ZFSet.omega ZFSet.omega)

omit [TransitiveModel N] in
/-- The generic real is the union of the stems of the conditions in the filter. -/
theorem mem_real {x : ZFSet.{u}} :
    x ∈ real N G ↔ ∃ s A, Cond N s A ∧ code s A ∈ G ∧ x ∈ s := by
  refine ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨?_, h⟩⟩
  obtain ⟨s, A, h, -, hx⟩ := h
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_isFunc_dom h.seq).1 hx)
  exact ZFSet.pair_mem_prod.mpr
    ⟨isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega h.seq) ha, hb⟩

/-- A condition has an extension whose stem has any given length. -/
theorem exists_long (h : Cond N s A) (n : ℕ) : ∃ t, Node s A t ∧ zfNat n ∈ dom t := by
  have key : ∀ n : ℕ, ∃ t, Node s A t ∧ zfNat n ⊆ dom t := by
    intro n
    induction n with
    | zero => exact ⟨s, .base, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    | succ n ih =>
      obtain ⟨t, ht, hn⟩ := ih
      obtain ⟨k, hk⟩ := nonempty_of_inf (h.node ht).inf
      obtain ⟨hkA, hak⟩ := mem_tail.mp hk
      refine ⟨_, .step ht hkA hak, fun x hx ↦ ?_⟩
      rw [dom_snoc (ht.seq h.seq h.inf.1) (h.inf.1 hkA)]
      obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (ht.seq h.seq h.inf.1))
      rw [hm] at hn ⊢
      exact zfNat_subset_iff.mpr (Nat.succ_le_succ (zfNat_subset_iff.mp hn)) hx
  obtain ⟨t, ht, hn⟩ := key (n + 1)
  exact ⟨t, ht, hn (zfNat_mem_iff.mpr n.lt_succ_self)⟩

omit [TransitiveModel N] in
/-- The node of length `n` below a longer node. -/
theorem Node.split (hs : s ∈ finSeqs ZFSet.omega) (hB : B ⊆ ZFSet.omega) (h : Node s B v)
    (hn : n ∈ dom v) (hns : n ∉ dom s) : ∃ t k, Node s B t ∧ k ∈ B ∧ Above t k ∧ dom t = n ∧
      Node (snoc t k) B v := by
  induction h with
  | base => exact (hns hn).elim
  | @step v k hv hk hvk ih =>
    rw [dom_snoc (hv.seq hs hB) (hB hk)] at hn
    rcases ZFSet.mem_insert_iff.mp hn with rfl | hn
    · exact ⟨v, k, hv, hk, hvk, rfl, .base⟩
    · obtain ⟨t, l, h1, h2, h3, h4, h5⟩ := ih hn
      exact ⟨t, l, h1, h2, h3, h4, .step h5 hk hvk⟩

end TopologyByExample.Forcing.Mathias
