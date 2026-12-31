/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Param
public import TopologyByExample.Forcing.MergingFamilies.Fusion

/-!
# The forcing with trees of finite sets relative to a merging family

The conditions are the trees of finite sets of a transitive model in which the steps above each
node form a member of the merging family; stronger conditions are smaller sets. The section on
fusion turns choice functions for the steps from the members of a countable set of
conditions into a condition whose parts are contained in members of this set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MergeTree

open TransitiveModel FilterMiller

variable {N : Set ZFSet.{u}} {H x y : ZFSet.{u}} {c p q : Set (Finset ℕ)} {o s t : Finset ℕ}

/-! ### The poset -/

/-- The set of all finite sets is a condition with empty stem. -/
theorem Merging.cond_univ [TransitiveModel N] (hH : Merging N H) :
    IsCond H {_s : Finset ℕ | True} ∅ where
  stem := trivial
  ext s _ := ⟨Finset.empty_subset s, fun _ _ _ _ h ↦ absurd h (Finset.notMem_empty _)⟩
  steps s _ := by
    obtain ⟨m, hm⟩ := exists_bound s
    refine hH.up (hH.tail hH.top m) (STerm.real (T := Steps {_s : Finset ℕ | True} s)
      (.steps (.setOf (.prop' _)) (.const s))) fun u hu ↦ ?_
    exact ⟨hu.1, below_of_forall_ge hm hu.2.2, trivial⟩

section Poset

variable [TransitiveModel N]

variable (N H) in
/-- The set of the conditions of the model. -/
noncomputable def conds : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ o, IsCond H (rd (Finset ℕ) x) o) (powersetIn N ZFSet.omega)

/-- The members of the set of conditions. -/
theorem mem_conds : x ∈ conds N H ↔ ∃ p o, Real N p ∧ IsCond H p o ∧ x = st p := by
  rw [conds, ZFSet.mem_sep, mem_powersetIn omega_mem]
  constructor
  · rintro ⟨⟨hx, hs⟩, o, ho⟩
    exact ⟨_, o, real_rd hx, ho, (st_rd hs).symm⟩
  · rintro ⟨p, o, hp, ho, rfl⟩
    exact ⟨⟨hp, st_subset p⟩, o, by rwa [rd_st]⟩

/-- The set of conditions belongs to the model. -/
theorem conds_mem (hH : H ∈ N) : conds N H ∈ N := by
  refine sep_mem_of_definable ?_ (powersetIn_mem omega_mem)
  refine (ex_coded (P := fun o ρ ↦ IsCond H (rd (Finset ℕ) (ρ 0)) o) ?_).of_iff fun _ _ ↦ Iff.rfl
  exact STerm.isCond hH (.ofDef (.var 1)) (.ofDef (.var 0))

/-- The forcing with trees of finite sets relative to a merging family. -/
noncomputable def poset (hH : Merging N H) : ForcingPoset N where
  P := conds N H
  le := ZFSet.pairSep (fun x y ↦ x ⊆ y) (conds N H) (conds N H)
  one := st {_s : Finset ℕ | True}
  P_mem := conds_mem hH.mem
  le_mem := pairSep_mem (by zfdef) (conds_mem hH.mem) (conds_mem hH.mem)
  one_mem := STerm.real (T := {_s : Finset ℕ | True}) (.setOf (.prop' _))
  one_mem_P := mem_conds.mpr ⟨_, _, STerm.real (T := {_s : Finset ℕ | True}) (.setOf (.prop' _)),
    hH.cond_univ, rfl⟩
  le_subset := fun _ h ↦ by
    obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp h
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  le_refl := fun x hx ↦ ZFSet.mem_pairSep.mpr ⟨x, hx, x, hx, rfl, fun _ h ↦ h⟩
  le_trans := fun x y z h h' ↦ by
    obtain ⟨_, hx, _, -, he, h1⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨_, -, _, hz, he, h2⟩ := ZFSet.mem_pairSep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ZFSet.mem_pairSep.mpr ⟨_, hx, _, hz, rfl, fun _ h ↦ h2 (h1 h)⟩
  le_one := fun x hx ↦ by
    obtain ⟨p, o, hp, hpo, rfl⟩ := mem_conds.mp hx
    refine ZFSet.mem_pairSep.mpr ⟨_, hx, _, mem_conds.mpr ⟨_, _,
      STerm.real (T := {_s : Finset ℕ | True}) (.setOf (.prop' _)), hH.cond_univ, rfl⟩, rfl,
      fun y hy ↦ ?_⟩
    obtain ⟨s, -, rfl⟩ := mem_st.mp hy
    exact en_mem_st.mpr trivial

variable {hH : Merging N H}

/-- The members of the poset are the conditions of the model. -/
theorem mem_poset : x ∈ (poset hH).P ↔ ∃ p o, Real N p ∧ IsCond H p o ∧ x = st p := mem_conds

/-- A condition of the model is in the poset. -/
theorem st_mem (hp : Real N p) (hpo : IsCond H p o) : st p ∈ (poset hH).P :=
  mem_conds.mpr ⟨p, o, hp, hpo, rfl⟩

omit [TransitiveModel N] in
/-- Inclusion of the representing sets. -/
theorem st_subset_st {α : Type} [Coded α] {A B : Set α} : st.{u} A ⊆ st B ↔ A ⊆ B :=
  ⟨fun h _ ha ↦ en_mem_st.mp (h (en_mem_st.mpr ha)), fun h _ hx ↦ by
    obtain ⟨a, ha, rfl⟩ := mem_st.mp hx
    exact en_mem_st.mpr (h ha)⟩

/-- The order of the poset. -/
theorem le_iff : (poset hH).Le x y ↔ x ∈ (poset hH).P ∧ y ∈ (poset hH).P ∧ x ⊆ y := by
  constructor
  · intro h
    obtain ⟨_, hx, _, hy, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hx, hy, h⟩
  · exact fun ⟨hx, hy, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hx, _, hy, rfl, h⟩

/-- Smaller sets are stronger conditions. -/
theorem st_le (hq : Real N q) (hp : Real N p) (hqo : IsCond H q o) (hpt : IsCond H p t)
    (h : q ⊆ p) : (poset hH).Le (st q) (st p) :=
  le_iff.mpr ⟨st_mem hq hqo, st_mem hp hpt, st_subset_st.mpr h⟩

end Poset

/-! ### Fusion with numbered conditions -/

section Fusion

variable [TransitiveModel N]

/-- A definable relation between numbers which has a value for each argument contains a function
of the model. -/
theorem exists_fn {Q : ℕ → ℕ → Prop} (hQ : DefinablePred N (fun ρ ↦ Q (de ℕ (ρ 0)) (de ℕ (ρ 1))))
    (h : ∀ n, ∃ k, Q n k) : ∃ f : ℕ → ℕ, Fn N f ∧ ∀ n, Q n (f n) := by
  classical
  refine ⟨fun n ↦ Nat.find (h n), ?_, fun n ↦ Nat.find_spec (h n)⟩
  have h1 : DefinablePred N (fun ρ ↦ Q (de ℕ (ρ 1)) (de ℕ (ρ 0)) ∧
      ∀ m, m < de ℕ (ρ 0) → ¬ Q (de ℕ (ρ 1)) m) := by
    refine .and ((hQ.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl)
      (all_coded (.imp (Term.lt (.ofDef (.var 0)) (.ofDef (.var 1))) (.not ?_)))
    exact (hQ.reindex (fun | 0 => 2 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  exact h1.of_iff fun ρ _ ↦ (eq_comm.trans (Nat.find_eq_iff (h (de ℕ (ρ 1))))).symm

/-- The number of the condition in the step with number `n`, where `n` is the number of a pair of a
state and a further number, and a state is a pair of a condition and a depth. -/
def cnd (n : ℕ) : ℕ := n.unpair.1.unpair.1

/-- The depth in the step with number `n`. -/
def lev (n : ℕ) : ℕ := n.unpair.1.unpair.2

/-- **Fusion.** Let `e k` be conditions with stems `τ k`, let `v` be a choice function and `φ`
a rule, such that the set given for a step from `e k` is a step to the stem of a condition `e k'`
contained in `e k` with the property `D`. Then each `e k` contains a condition `q` with the same
stem such that each condition contained in `q` has, for each `j`, a node above which it is
contained in a condition given by a step of depth `j`. -/
theorem exists_fusion (hH : Merging N H) {e : ℕ → Set (Finset ℕ)} {τ : ℕ → Finset ℕ}
    (he : STerm N (fun ρ ↦ e (de ℕ (ρ 0)))) (hτ : Fn N τ) (hc : ∀ k, IsCond H (e k) (τ k))
    {v : ℕ × ℕ → Finset ℕ} (hv : Combining N H v) {φ : ℕ × ℕ → ℕ} (hφ : Fn N φ)
    {D : ℕ → ℕ → ℕ → Prop}
    (hD : DefinablePred N (fun ρ ↦ D (de ℕ (ρ 0)) (de ℕ (ρ 1)) (de ℕ (ρ 2))))
    (h : ∀ n b, v (φ (n, b), n.unpair.2) ∈ Steps (e (cnd n)) (τ (cnd n)) ∧
      (∀ a ∈ v (φ (n, b), n.unpair.2), b ≤ a) ∧
      ∃ k, D n b k ∧ τ k = τ (cnd n) ∪ v (φ (n, b), n.unpair.2) ∧ e k ⊆ e (cnd n)) (k₀ : ℕ) :
    ∃ q, Real N q ∧ IsCond H q (τ k₀) ∧ q ⊆ e k₀ ∧ ∀ c o, IsCond H c o → c ⊆ q → ∀ j,
      ∃ t ∈ c, ∃ k n b, lev n = j ∧ D n b k ∧ Ext (τ k) t ∧ above t c ⊆ e k := by
  obtain ⟨w, hw, hblocks, hwv, hmem⟩ := hv.exists_blocks hφ fun n b ↦ ⟨(h n b).1.1, (h n b).2.1⟩
  have hun {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term N t) : Term N (fun ρ ↦ (t ρ).unpair) :=
    Term.dec (α := ℕ × ℕ) ht
  have hcnd {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term N t) : Term N (fun ρ ↦ cnd (t ρ)) :=
    .fst (hun (.fst (hun ht)))
  have hlev {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term N t) : Term N (fun ρ ↦ lev (t ρ)) :=
    .snd (hun (.fst (hun ht)))
  have hsub : DefinablePred N (fun ρ ↦ e (de ℕ (ρ 0)) ⊆ e (de ℕ (ρ 1))) := he.subset
    ((he.reindex (fun | 0 => 0 | _ => 2)).of_iff fun _ _ ↦ Iff.rfl)
  -- the next condition
  obtain ⟨g, hg, hgs⟩ := exists_fn (N := N) (Q := fun n k ↦ ∃ b, D n b k ∧ τ k = τ (cnd n) ∪ w n ∧
      e k ⊆ e (cnd n)) (by
    refine ex_coded (.and ?_ (.and ?_ ?_))
    · exact (hD.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).of_iff fun _ _ ↦ Iff.rfl
    · exact (hτ.app (.ofDef (.var 2))).eq (.union (hτ.app (hcnd (.ofDef (.var 1))))
        (hw.app (.ofDef (.var 1))))
    · exact rel2 (R := fun a b ↦ e a ⊆ e b) hsub (.ofDef (.var 2)) (hcnd (.ofDef (.var 1))))
    fun n ↦ by
      obtain ⟨b, hb, -⟩ := hwv n
      obtain ⟨-, -, k, h1, h2, h3⟩ := h n b
      exact ⟨k, b, h1, hb ▸ h2, h3⟩
  let P : Plan := {
    r := fun i ↦ e i.unpair.1
    τ := fun i ↦ τ i.unpair.1
    dep := fun i ↦ i.unpair.2
    σ := fun n ↦ Nat.pair (g n) (lev n + 1)
    w := w }
  have hP : P.Good N H (Nat.pair k₀ 0) {_i | True} := by
    refine {
      def_r := ?_
      def_τ := hτ.app (.fst (hun (.ofDef (.var 0))))
      def_dep := .snd (hun (.ofDef (.var 0)))
      def_σ := .natPair (hg.app (.ofDef (.var 0))) (.succ (hlev (.ofDef (.var 0))))
      blocks := hblocks
      real := STerm.real (.setOf (.prop' _))
      closed := ⟨trivial, fun _ _ _ ↦ trivial⟩
      cond := fun i _ ↦ hc _
      below := fun i _ l ↦ ?_
      τ_σ := fun i _ l ↦ ?_
      r_σ := fun i _ l ↦ ?_
      dep_σ := fun i _ l ↦ by simp [P, lev]
      steps := fun i _ ↦ hmem i }
    · exact rel2 (R := fun s i ↦ s ∈ e i) he (.ofDef (.var 0)) (.fst (hun (.ofDef (.var 1))))
    · obtain ⟨b, hb, -⟩ := hwv (Nat.pair i l)
      have := (h (Nat.pair i l) b).1.2.1
      rw [← hb] at this
      simpa [P, cnd] using this
    · obtain ⟨b, -, h2, -⟩ := hgs (Nat.pair i l)
      simpa [P, cnd] using h2
    · obtain ⟨b, -, -, h2⟩ := hgs (Nat.pair i l)
      simpa [P, cnd] using h2
  have hq := hP.isCond hH
  have hle : P.tree N (Nat.pair k₀ 0) ⊆ P.r (Nat.pair k₀ 0) := fun t ht ↦
    hP.above_subset P.start_reached ⟨ht, hq.ext t ht⟩
  simp only [P, Nat.unpair_pair] at hq hle
  refine ⟨_, hP.real_tree, hq, hle, fun c o hco hcq j ↦ ?_⟩
  obtain ⟨t, ht, i, hi, hd, hit, habove⟩ := hP.exists_state hH hco hcq (n := j + 1) (by simp [P])
  rcases hP.eq_or_step hi with rfl | ⟨m, -, l, rfl⟩
  · simp [P] at hd
  obtain ⟨b, h1, -, -⟩ := hgs (Nat.pair m l)
  exact ⟨t, ht, g (Nat.pair m l), Nat.pair m l, b, by simpa [P] using hd, h1,
    by simpa [P] using hit, by simpa [P] using habove⟩

end Fusion

end TopologyByExample.Forcing.MergeTree
