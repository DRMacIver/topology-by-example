/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.ClosedPartition.Cover
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC

/-!
# Countable families of disjoint trees

The conditions are the countable families of binary trees that are pairwise apart and contain the
tree of each eventually constant sequence, ordered by reverse inclusion. The union of a decreasing
sequence of conditions is a condition, so the forcing is countably closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ClosedPartition

open TransitiveModel

/-- The sequence `t` agrees with `s` and takes the value `b` outside the domain of `s`. -/
def Near (t s b : ZFSet.{u}) : Prop :=
  ∀ p ∈ t, p ∈ s ∨ ∃ i ∈ ZFSet.omega.{u}, p = ZFSet.pair i b ∧ i ∉ dom s

/-- The initial segments of the sequence that continues `s` with the constant value `b`. -/
def constTree (s b : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun t ↦ Near t s b) rndBinSeqs

theorem mem_constTree {t s b : ZFSet.{u}} :
    t ∈ constTree s b ↔ t ∈ rndBinSeqs ∧ Near t s b := ZFSet.mem_sep

theorem isTree_constTree (s b : ZFSet.{u}) : IsTree (constTree s b) :=
  ⟨ZFSet.sep_subset, fun _ hr _ ht htr ↦ mem_constTree.mpr
    ⟨ht, fun p hp ↦ (mem_constTree.mp hr).2 p (htr hp)⟩⟩

/-- Two members of the tree of an eventually constant sequence are comparable. -/
theorem constTree_coherent {s b t t' : ZFSet.{u}} (hs : s ∈ rndBinSeqs)
    (ht : t ∈ constTree s b) (ht' : t' ∈ constTree s b) (h : ∀ i ∈ dom t, i ∈ dom t') :
    t ⊆ t' := by
  intro p hp
  obtain ⟨n, _, hf⟩ := mem_finSeqs.mp (mem_constTree.mp ht).1
  obtain ⟨m, _, hg⟩ := mem_finSeqs.mp hs
  obtain ⟨a, _, v, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
  obtain ⟨v', hv'⟩ := mem_dom.mp (h a (mem_dom.mpr ⟨v, hp⟩))
  have hG := isFunction_of_isFunc hg
  have he : v = v' := by
    rcases (mem_constTree.mp ht).2 _ hp with h₁ | ⟨i, _, h₁, hi⟩ <;>
      rcases (mem_constTree.mp ht').2 _ hv' with h₂ | ⟨j, _, h₂, hj⟩
    · exact (apply_eq_of_mem hG h₁).symm.trans (apply_eq_of_mem hG h₂)
    · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h₂
      exact (hj (mem_dom.mpr ⟨v, h₁⟩)).elim
    · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h₁
      exact (hi (mem_dom.mpr ⟨v', h₂⟩)).elim
    · exact (ZFSet.pair_inj.mp h₁).2.trans (ZFSet.pair_inj.mp h₂).2.symm
  exact he ▸ hv'

theorem apart_of_not_subset {s b T : ZFSet.{u}} (hs : s ∈ rndBinSeqs) (hT : IsTree T)
    (h : ¬ constTree s b ⊆ T) : Apart (constTree s b) T := by
  obtain ⟨t, ht, htT⟩ : ∃ t ∈ constTree s b, t ∉ T := by
    by_contra! h'
    exact h h'
  have htB := (mem_constTree.mp ht).1
  obtain ⟨n, hn⟩ := exists_dom htB
  refine ⟨zfNat n, zfNat_mem_omega n, fun r hr hrT ↦ ?_⟩
  by_contra! hall
  exact htT (hT.2 r hrT t htB (constTree_coherent hs ht hr fun i hi ↦ hall i (hn ▸ hi)))

section Family

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem alphabet_mem : zfNat.{u} 2 ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)

theorem near_def (w t s b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∀ p ∈ ρ t, p ∈ ρ s ∨ ∃ i ∈ ρ w, p = ZFSet.pair i (ρ b) ∧ i ∉ dom (ρ s)) :=
  PureDelta0.ball t ((PureDelta0.mem 0 (s + 1)).or (PureDelta0.bex (w + 1)
    ((PureDelta0.isPair 0 (b + 2) 1).and (PureDelta0.mem_dom 0 (s + 2)).not)))

theorem constTree_mem {s b : ZFSet.{u}} (hs : s ∈ M) (hb : b ∈ M) : constTree s b ∈ M :=
  sep_mem (near_def 1 0 2 3) [ZFSet.omega, s, b] (by simp [omega_mem, hs, hb]) rndBinSeqs_mem

variable (M) in
/-- The binary trees of the model. -/
def treesIn : ZFSet.{u} := ZFSet.sep IsTree (powersetIn M rndBinSeqs)

theorem mem_treesIn {T : ZFSet.{u}} : T ∈ treesIn M ↔ T ∈ M ∧ IsTree T := by
  rw [treesIn, ZFSet.mem_sep, mem_powersetIn rndBinSeqs_mem]
  exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, h.2.1⟩, h.2⟩⟩

theorem isTree_def (B T : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ρ T ⊆ ρ B ∧ ∀ s ∈ ρ T, ∀ t ∈ ρ B, t ⊆ s → t ∈ ρ T) :=
  (PureDelta0.subset T B).and (PureDelta0.ball T (PureDelta0.ball (B + 1)
    ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 (T + 2)))))

theorem treesIn_mem : treesIn M ∈ M :=
  sep_mem (isTree_def 1 0) [rndBinSeqs] (by simp [rndBinSeqs_mem]) (powersetIn_mem rndBinSeqs_mem)

variable (M) in
/-- The trees of the eventually constant sequences. -/
def constTreesIn : ZFSet.{u} :=
  ZFSet.sep (fun T ↦ ∃ s ∈ rndBinSeqs.{u}, ∃ b ∈ zfNat.{u} 2,
    ∀ t ∈ rndBinSeqs.{u}, t ∈ T ↔ Near t s b) (treesIn M)

theorem eq_constTree {T s b : ZFSet.{u}} (hT : T ⊆ rndBinSeqs)
    (h : ∀ t ∈ rndBinSeqs.{u}, t ∈ T ↔ Near t s b) : T = constTree s b := by
  ext t
  rw [mem_constTree]
  exact ⟨fun ht ↦ ⟨hT ht, (h t (hT ht)).mp ht⟩, fun ht ↦ (h t ht.1).mpr ht.2⟩

theorem mem_constTreesIn {T : ZFSet.{u}} : T ∈ constTreesIn M ↔
    ∃ s ∈ rndBinSeqs.{u}, ∃ b ∈ zfNat.{u} 2, T = constTree s b := by
  rw [constTreesIn, ZFSet.mem_sep]
  constructor
  · rintro ⟨hT, s, hs, b, hb, h⟩
    exact ⟨s, hs, b, hb, eq_constTree (mem_treesIn.mp hT).2.1 h⟩
  · rintro ⟨s, hs, b, hb, rfl⟩
    exact ⟨mem_treesIn.mpr ⟨constTree_mem (TransitiveModel.trans rndBinSeqs_mem hs)
      (TransitiveModel.trans alphabet_mem hb), isTree_constTree s b⟩, s, hs, b, hb,
      fun t ht ↦ mem_constTree.trans (and_iff_right ht)⟩

theorem constTreesIn_mem : constTreesIn M ∈ M :=
  sep_mem (PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.ball 3
      ((PureDelta0.mem 0 3).iff (near_def 6 0 2 1)))))
    [rndBinSeqs, zfNat 2, ZFSet.omega] (by simp [rndBinSeqs_mem, alphabet_mem, omega_mem])
    treesIn_mem

theorem isCountableIn_constTreesIn : IsCountableIn M (constTreesIn M) := by
  let a := ZFSet.prod rndBinSeqs.{u} (zfNat 2)
  have ha : a ∈ M := prod_mem rndBinSeqs_mem alphabet_mem
  let f := ZFSet.sep (fun p ↦ ∃ s ∈ rndBinSeqs.{u}, ∃ b ∈ zfNat.{u} 2, ∃ z ∈ a,
    z = ZFSet.pair s b ∧ ∃ T ∈ treesIn M, p = ZFSet.pair z T ∧
      ∀ t ∈ rndBinSeqs.{u}, t ∈ T ↔ Near t s b) (ZFSet.prod a (treesIn M))
  have hf : f ∈ M := sep_mem (PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 6
      ((PureDelta0.isPair 2 1 0).and (PureDelta0.bex 8 ((PureDelta0.isPair 1 0 4).and
        (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff (near_def 8 0 4 3)))))))))
    [rndBinSeqs, zfNat 2, ZFSet.omega, a, treesIn M]
    (by simp [rndBinSeqs_mem, alphabet_mem, omega_mem, ha, treesIn_mem])
    (prod_mem ha treesIn_mem)
  have hm {s b T : ZFSet.{u}} (hs : s ∈ rndBinSeqs) (hb : b ∈ zfNat.{u} 2) :
      ZFSet.pair (ZFSet.pair s b) T ∈ f ↔ T = constTree s b := by
    constructor
    · intro h
      obtain ⟨_, s', _, b', _, _, _, rfl, T', hT', he, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨h₁, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
      exact eq_constTree (mem_treesIn.mp hT').2.1 h
    · rintro rfl
      have hT : constTree s b ∈ treesIn M := mem_treesIn.mpr
        ⟨constTree_mem (TransitiveModel.trans rndBinSeqs_mem hs)
          (TransitiveModel.trans alphabet_mem hb), isTree_constTree s b⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hb⟩, hT⟩,
        s, hs, b, hb, _, ZFSet.pair_mem_prod.mpr ⟨hs, hb⟩, rfl, _, hT, rfl,
        fun t ht ↦ mem_constTree.trans (and_iff_right ht)⟩
  have hfun : ZFSet.IsFunc a (treesIn M) f := by
    refine ⟨ZFSet.sep_subset, fun z hz ↦ ?_⟩
    obtain ⟨s, hs, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ⟨_, (hm hs hb).mpr rfl, fun _ h ↦ (hm hs hb).mp h⟩
  have hac : IsCountableIn M a := isCountableIn_prod rndBinSeqs_mem alphabet_mem
    isCountableIn_rndBinSeqs (isCountableIn_of_subset alphabet_mem omega_mem
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)) isCountableIn_omega)
  refine isCountableIn_of_subset constTreesIn_mem (ran_mem hf) (fun T hT ↦ ?_)
    (isCountableIn_of_hasInjectionIn (ran_mem hf) ha (hasInjectionIn_ran_of_func ha hf hfun) hac)
  obtain ⟨s, hs, b, hb, rfl⟩ := mem_constTreesIn.mp hT
  exact mem_ran.mpr ⟨_, (hm hs hb).mpr rfl⟩

/-- A family of trees that are pairwise apart and include all eventually constant sequences. -/
def IsFamily (C c : ZFSet.{u}) : Prop := C ⊆ c ∧ ∀ S ∈ c, ∀ T ∈ c, S ≠ T → Apart S T

variable (M) in
/-- The countable families of trees that are pairwise apart. -/
def familiesIn : ZFSet.{u} :=
  ZFSet.sep (IsFamily (constTreesIn M)) (cntSubsetsIn M (treesIn M))

theorem mem_familiesIn {c : ZFSet.{u}} : c ∈ familiesIn M ↔
    (c ∈ M ∧ c ⊆ treesIn M ∧ IsCountableIn M c) ∧ IsFamily (constTreesIn M) c := by
  rw [familiesIn, ZFSet.mem_sep, mem_cntSubsetsIn treesIn_mem]

theorem familiesIn_mem : familiesIn M ∈ M :=
  sep_mem ((PureDelta0.subset 1 0).and (PureDelta0.ball 0 (PureDelta0.ball 1
      ((PureDelta0.eq 1 0).not.imp (PureDelta0.bex 4 (PureDelta0.ball 2
        ((PureDelta0.mem 0 2).imp (PureDelta0.bex 1 (PureDelta0.mem_dom 0 1).not))))))))
    [constTreesIn M, ZFSet.omega] (by simp [constTreesIn_mem, omega_mem])
    (cntSubsetsIn_mem treesIn_mem)

theorem constTreesIn_mem_familiesIn : constTreesIn M ∈ familiesIn M := by
  refine mem_familiesIn.mpr ⟨⟨constTreesIn_mem, ZFSet.sep_subset, isCountableIn_constTreesIn⟩,
    fun _ h ↦ h, fun S hS T hT hne ↦ ?_⟩
  obtain ⟨s, hs, b, _, rfl⟩ := mem_constTreesIn.mp hS
  obtain ⟨t, ht, b', _, rfl⟩ := mem_constTreesIn.mp hT
  by_cases h : constTree s b ⊆ constTree t b'
  · refine (apart_of_not_subset ht (isTree_constTree s b) fun h' ↦ hne ?_).symm
    exact ZFSet.ext fun x ↦ ⟨fun hx ↦ h hx, fun hx ↦ h' hx⟩
  · exact apart_of_not_subset hs (isTree_constTree t b') h

theorem constTreesIn_nonempty : (constTreesIn M).Nonempty :=
  ⟨_, mem_constTreesIn.mpr ⟨∅, mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
    zfNat 0, zfNat_mem_iff.mpr (by decide), rfl⟩⟩

variable (M) in
/-- The relation of reverse inclusion between families. -/
def familyLe : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ c ∈ familiesIn M, ∃ d ∈ familiesIn M, p = ZFSet.pair c d ∧ d ⊆ c)
    (ZFSet.prod (familiesIn M) (familiesIn M))

variable (M) in
/-- The families ordered by reverse inclusion. -/
def familyPoset : ForcingPoset M where
  P := familiesIn M
  le := familyLe M
  one := constTreesIn M
  P_mem := familiesIn_mem
  le_mem := sep_mem (PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.subset 0 1)))) [familiesIn M] (by simp [familiesIn_mem])
    (prod_mem familiesIn_mem familiesIn_mem)
  one_mem := constTreesIn_mem
  one_mem_P := constTreesIn_mem_familiesIn
  le_subset := ZFSet.sep_subset
  le_refl := fun c hc ↦ ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hc⟩, c, hc, c, hc, rfl, fun _ h ↦ h⟩
  le_trans := fun p q r hp hq ↦ by
    obtain ⟨_, c, hc, d, _, he, h₁⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨_, c', _, d', hd', he', h₂⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hd'⟩, _, hc, _, hd', rfl,
      fun _ h ↦ h₁ (h₂ h)⟩
  le_one := fun c hc ↦ ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hc, constTreesIn_mem_familiesIn⟩, c, hc, _,
      constTreesIn_mem_familiesIn, rfl, (mem_familiesIn.mp hc).2.1⟩

theorem familyPoset_le {c d : ZFSet.{u}} : (familyPoset M).Le c d ↔
    c ∈ familiesIn M ∧ d ∈ familiesIn M ∧ d ⊆ c := by
  change ZFSet.pair c d ∈ familyLe M ↔ _
  constructor
  · intro h
    obtain ⟨_, c', hc, d', hd, he, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hc, hd, h⟩
  · rintro ⟨hc, hd, h⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hd⟩, c, hc, d, hd, rfl, h⟩

/-- A decreasing sequence of families has a lower bound, its union. -/
theorem familyPoset_countablyClosed : IsCountablyClosedIn M (familyPoset M) := by
  intro f hf hdesc
  obtain ⟨hfM, hff⟩ := (mem_funsIn omega_mem familiesIn_mem).mp hf
  have hF := isFunction_of_isFunc hff
  have hval (n : ℕ) : apply f (zfNat n) ∈ familiesIn M := apply_mem_codomain hff (zfNat_mem_omega n)
  have hmono : ∀ m n : ℕ, m ≤ n → apply f (zfNat m) ⊆ apply f (zfNat n) := by
    intro m n h
    induction n, h using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact fun _ h ↦ (familyPoset_le.mp (hdesc _ (zfNat_mem_omega n))).2.2 (ih h)
  have hran {c : ZFSet.{u}} : c ∈ ran f ↔ ∃ n : ℕ, c = apply f (zfNat n) := by
    rw [mem_ran]
    constructor
    · rintro ⟨x, hx⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hff.1 hx)).1
      exact ⟨n, (apply_eq_of_mem hF hx).symm⟩
    · rintro ⟨n, rfl⟩
      exact ⟨_, pair_apply_mem hF ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)⟩
  let U := ZFSet.sUnion (ran f)
  have hU {S : ZFSet.{u}} : S ∈ U ↔ ∃ n : ℕ, S ∈ apply f (zfNat n) := by
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨c, hc, hS⟩
      obtain ⟨n, rfl⟩ := hran.mp hc
      exact ⟨n, hS⟩
    · rintro ⟨n, hS⟩
      exact ⟨_, hran.mpr ⟨n, rfl⟩, hS⟩
  have hUM : U ∈ M := sUnion_mem (ran_mem hfM)
  have hUP : U ∈ familiesIn M := by
    refine mem_familiesIn.mpr ⟨⟨hUM, fun S hS ↦ ?_,
      isCountableIn_sUnion_of_isCountableIn (ran_mem hfM) ?_ fun c hc ↦ ?_⟩, fun S hS ↦ ?_,
      fun S hS T hT hne ↦ ?_⟩
    · obtain ⟨n, hS⟩ := hU.mp hS
      exact (mem_familiesIn.mp (hval n)).1.2.1 hS
    · exact hasInjectionIn_ran_of_func omega_mem hfM hff
    · obtain ⟨n, rfl⟩ := hran.mp hc
      exact (mem_familiesIn.mp (hval n)).1.2.2
    · exact hU.mpr ⟨0, (mem_familiesIn.mp (hval 0)).2.1 hS⟩
    · obtain ⟨m, hS⟩ := hU.mp hS
      obtain ⟨n, hT⟩ := hU.mp hT
      exact (mem_familiesIn.mp (hval (max m n))).2.2 S (hmono _ _ (le_max_left m n) hS) T
        (hmono _ _ (le_max_right m n) hT) hne
  refine ⟨U, hUP, fun n hn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact familyPoset_le.mpr ⟨hUP, hval n, fun S hS ↦ hU.mpr ⟨n, hS⟩⟩

end Family

end TopologyByExample.Forcing.ClosedPartition
