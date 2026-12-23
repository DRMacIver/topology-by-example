/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTrees.Principle
import TopologyByExample.Forcing.FanGuessing.GuessTable
import TopologyByExample.Forcing.OCAZFC.Books
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SmallSplitting.Coherent

/-!
# Codes for bounded subsets of `ω₁`

Fix distinct sets of natural numbers `D δ` and injections `e δ : δ → ω` for all `δ < ω₁`. A subset
`x` of `δ` is coded by the subset of `ω × ω` whose first row is `D δ` and whose second row is the
image of `x` under `e δ`. The code determines `δ` and `x`. So an ideal of countable subsets of `ω₁`
is coded by a family of subsets of a countable set.

* `IsCoding`: the parameters of the coding.
* `exists_isCoding`: they exist in every transitive model.
* `InCode δ x p`: the point `p` belongs to the code of `x ⊆ δ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel FilterMiller

/-- The relation `D` gives distinct subsets of `ω` for the members of `w`, and `E` gives
injections of the members of `w` into `ω`. -/
structure IsCoding (w D E : ZFSet.{u}) : Prop where
  row_inj : ∀ δ ∈ w, ∀ δ' ∈ w, (∀ n ∈ ZFSet.omega, ZFSet.pair δ n ∈ D ↔ ZFSet.pair δ' n ∈ D) →
    δ = δ'
  total : ∀ δ ∈ w, ∀ a ∈ δ, ∃ n ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair δ a) n ∈ E
  nat : ∀ δ a n, ZFSet.pair (ZFSet.pair δ a) n ∈ E → a ∈ δ ∧ n ∈ ZFSet.omega
  unique : ∀ δ a n m, ZFSet.pair (ZFSet.pair δ a) n ∈ E → ZFSet.pair (ZFSet.pair δ a) m ∈ E → n = m
  inj : ∀ δ a b n, ZFSet.pair (ZFSet.pair δ a) n ∈ E → ZFSet.pair (ZFSet.pair δ b) n ∈ E → a = b

/-- Every transitive model contains the parameters of a coding for its `ω₁`. -/
theorem exists_isCoding (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ D ∈ V, ∃ E ∈ V, IsCoding (aleph1In V) D E := by
  have hw := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  obtain ⟨f, hf, hff, hfi⟩ : HasInjectionIn V (aleph1In V) (powersetIn V ZFSet.omega) :=
    hasInjectionIn_aleph1_of_not_isCountableIn (powersetIn_mem hw)
      not_isCountableIn_powersetIn_omega
  obtain ⟨e, he, hei, -⟩ := exists_coherent_injections V
  have hfp {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In V) := (OCAZFC.pair_mem_iff_apply hff hδ).mpr rfl
  let D := ZFSet.pairSep (fun δ n ↦ ∃ y ∈ powersetIn V ZFSet.omega, ZFSet.pair δ y ∈ f ∧ n ∈ y)
    (aleph1In V) ZFSet.omega
  have hP := powersetIn_mem hw
  have hD : D ∈ V := by
    refine pairSep_mem ?_ h1 hw
    generalize powersetIn V ZFSet.omega = P at *
    zfdef
  have hDm {δ n : ZFSet.{u}} (hδ : δ ∈ aleph1In V) (hn : n ∈ ZFSet.omega) :
      ZFSet.pair δ n ∈ D ↔ n ∈ apply f δ := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun h ↦
      ⟨δ, hδ, n, hn, rfl, _, apply_mem_codomain hff hδ, hfp hδ, h⟩⟩
    rintro ⟨δ', -, n', -, he, y, -, hy, hny⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (OCAZFC.pair_mem_iff_apply hff hδ).mp hy ▸ hny
  let E := ZFSet.sep (fun z ↦ ∃ δ ∈ aleph1In V, ∃ a ∈ δ, ∃ n ∈ ZFSet.omega,
    z = ZFSet.pair (ZFSet.pair δ a) n ∧ de ℕ n = e δ a)
      (ZFSet.prod (ZFSet.prod (aleph1In V) (aleph1In V)) ZFSet.omega)
  have hE : E ∈ V := sep_mem_of_definable (by zfdef [he]) (prod_mem (prod_mem h1 h1) hw)
  have hEm {δ a n : ZFSet.{u}} : ZFSet.pair (ZFSet.pair δ a) n ∈ E ↔
      δ ∈ aleph1In V ∧ a ∈ δ ∧ n ∈ ZFSet.omega ∧ de ℕ n = e δ a := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hδ, ha, hn, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, isOrdinal_aleph1In.isTransitive _ hδ ha⟩, hn⟩,
        δ, hδ, a, ha, n, hn, rfl, h⟩⟩
    rintro ⟨-, δ', hδ, a', ha, n', hn, hp, h⟩
    obtain ⟨hp', rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    exact ⟨hδ, ha, hn, h⟩
  refine ⟨D, hD, E, hE, ⟨fun δ hδ δ' hδ' h ↦ ?_, fun δ hδ a ha ↦ ?_, fun δ a n h ↦ ?_,
    fun δ a n m h h' ↦ ?_, fun δ a b n h h' ↦ ?_⟩⟩
  · have hs {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In V) : apply f δ ⊆ ZFSet.omega :=
      ((mem_powersetIn hw).mp (apply_mem_codomain hff hδ)).2
    have heq : apply f δ = apply f δ' := ZFSet.ext fun n ↦
      ⟨fun hn ↦ (hDm hδ' (hs hδ hn)).mp ((h n (hs hδ hn)).mp ((hDm hδ (hs hδ hn)).mpr hn)),
        fun hn ↦ (hDm hδ (hs hδ' hn)).mp ((h n (hs hδ' hn)).mpr ((hDm hδ' (hs hδ' hn)).mpr hn))⟩
    exact hfi δ hδ δ' hδ' _ (apply_mem_codomain hff hδ) (hfp hδ) (heq ▸ hfp hδ')
  · exact ⟨_, zfNat_mem_omega (e δ a), hEm.mpr ⟨hδ, ha, zfNat_mem_omega _, de_en (α := ℕ) _⟩⟩
  · exact ⟨(hEm.mp h).2.1, (hEm.mp h).2.2.1⟩
  · obtain ⟨-, -, hn, h⟩ := hEm.mp h
    obtain ⟨-, -, hm, h'⟩ := hEm.mp h'
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    rw [show n = m from ((de_en (α := ℕ) n).symm.trans h).trans
      (h'.symm.trans (de_en (α := ℕ) m))]
  · obtain ⟨hδ, ha, -, h⟩ := hEm.mp h
    obtain ⟨-, hb, -, h'⟩ := hEm.mp h'
    exact hei δ hδ a ha b hb (h.symm.trans h')

/-- The point `p` of `ω × ω` belongs to the code of the subset `x` of `δ`. -/
@[expose] def InCode (D E δ x p : ZFSet.{u}) : Prop :=
  (∃ n ∈ ZFSet.omega, p = ZFSet.pair ∅ n ∧ ZFSet.pair δ n ∈ D) ∨
    ∃ n ∈ ZFSet.omega, p = ZFSet.pair {∅} n ∧ ∃ a ∈ x, ZFSet.pair (ZFSet.pair δ a) n ∈ E

variable {w D E δ δ' x x' a n p t : ZFSet.{u}}

private theorem zero_ne_one : (∅ : ZFSet.{u}) ≠ {∅} := fun h ↦
  ZFSet.notMem_empty _ (h.symm.subset (ZFSet.mem_singleton.mpr rfl))

theorem inCode_zero (hn : n ∈ ZFSet.omega) :
    InCode D E δ x (ZFSet.pair ∅ n) ↔ ZFSet.pair δ n ∈ D := by
  constructor
  · rintro (⟨m, -, h, h'⟩ | ⟨m, -, h, -⟩)
    · exact (ZFSet.pair_inj.mp h).2 ▸ h'
    · exact (zero_ne_one (ZFSet.pair_inj.mp h).1).elim
  · exact fun h ↦ .inl ⟨n, hn, rfl, h⟩

theorem inCode_one (hn : n ∈ ZFSet.omega) :
    InCode D E δ x (ZFSet.pair {∅} n) ↔ ∃ a ∈ x, ZFSet.pair (ZFSet.pair δ a) n ∈ E := by
  constructor
  · rintro (⟨m, -, h, -⟩ | ⟨m, -, h, h'⟩)
    · exact (zero_ne_one (ZFSet.pair_inj.mp h).1.symm).elim
    · exact (ZFSet.pair_inj.mp h).2 ▸ h'
  · exact fun h ↦ .inr ⟨n, hn, rfl, h⟩

/-- The natural number of a member of `δ` is in the code of `x` exactly if the member is in `x`. -/
theorem IsCoding.mem_iff (h : IsCoding w D E) (hn : ZFSet.pair (ZFSet.pair δ a) n ∈ E) :
    InCode D E δ x (ZFSet.pair {∅} n) ↔ a ∈ x := by
  rw [inCode_one (h.nat _ _ _ hn).2]
  exact ⟨fun ⟨b, hb, h'⟩ ↦ h.inj _ _ _ _ hn h' ▸ hb, fun ha ↦ ⟨a, ha, hn⟩⟩

theorem definable_inCode {V : Set ZFSet.{u}} [TransitiveModel V] (hD : D ∈ V) (hE : E ∈ V) :
    Definable3 V (InCode D E) := by
  have h0 := empty_mem V
  have h1 := singleton_mem h0
  unfold InCode
  zfdef

/-- The code of the subset `x` of `δ`. -/
def code (D E δ x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (InCode D E δ x) (ZFSet.prod ZFSet.omega ZFSet.omega)

theorem code_subset : code D E δ x ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := ZFSet.sep_subset

theorem code_mem {V : Set ZFSet.{u}} [TransitiveModel V] (hD : D ∈ V) (hE : E ∈ V) (hδ : δ ∈ V)
    (hx : x ∈ V) : code D E δ x ∈ V :=
  sep_mem_of_definable (by zfdef [definable_inCode hD hE]) (prod_mem omega_mem omega_mem)

theorem one_mem_omega : ({∅} : ZFSet.{u}) ∈ ZFSet.omega := by
  have h := ZFSet.omega_succ ZFSet.omega_zero.{u}
  rwa [show insert (∅ : ZFSet.{u}) ∅ = {∅} by ext; simp] at h

theorem mem_code (hp : p ∈ ZFSet.prod ZFSet.omega ZFSet.omega) :
    p ∈ code D E δ x ↔ InCode D E δ x p := ZFSet.mem_sep.trans (and_iff_right hp)

theorem zero_mem_code (hn : n ∈ ZFSet.omega) :
    ZFSet.pair ∅ n ∈ code D E δ x ↔ ZFSet.pair δ n ∈ D :=
  (mem_code (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, hn⟩)).trans (inCode_zero hn)

theorem one_mem_code (hn : n ∈ ZFSet.omega) :
    ZFSet.pair {∅} n ∈ code D E δ x ↔ ∃ a ∈ x, ZFSet.pair (ZFSet.pair δ a) n ∈ E :=
  (mem_code (ZFSet.pair_mem_prod.mpr ⟨one_mem_omega, hn⟩)).trans (inCode_one hn)

theorem IsCoding.mem_code_iff (h : IsCoding w D E) (hn : ZFSet.pair (ZFSet.pair δ a) n ∈ E) :
    ZFSet.pair {∅} n ∈ code D E δ x ↔ a ∈ x :=
  (mem_code (ZFSet.pair_mem_prod.mpr ⟨one_mem_omega, (h.nat _ _ _ hn).2⟩)).trans (h.mem_iff hn)

/-- **The code determines the set.** If the codes of two sets have the same first row, then they
are subsets of the same `δ`. -/
theorem IsCoding.eq_of_row (h : IsCoding w D E) (hδ : δ ∈ w) (hδ' : δ' ∈ w)
    (hr : ∀ n ∈ ZFSet.omega, ZFSet.pair ∅ n ∈ code D E δ x ↔ ZFSet.pair ∅ n ∈ code D E δ' x') :
    δ = δ' :=
  h.row_inj δ hδ δ' hδ' fun n hn ↦
    ((zero_mem_code hn).symm.trans (hr n hn)).trans (zero_mem_code hn)

theorem IsCoding.eq_of_code (h : IsCoding w D E) (hδ : δ ∈ w) (hx : x ⊆ δ) (hx' : x' ⊆ δ)
    (hc : code D E δ x = code D E δ x') : x = x' := by
  refine ZFSet.ext fun a ↦ ⟨fun ha ↦ ?_, fun ha ↦ ?_⟩
  · obtain ⟨n, -, hn⟩ := h.total δ hδ a (hx ha)
    exact (h.mem_code_iff hn).mp (hc ▸ (h.mem_code_iff hn).mpr ha)
  · obtain ⟨n, -, hn⟩ := h.total δ hδ a (hx' ha)
    exact (h.mem_code_iff hn).mp (hc ▸ (h.mem_code_iff hn).mpr ha)

/-- A subset of `δ` belongs to every model which contains its code and the parameters. -/
theorem IsCoding.mem_of_code {V : Set ZFSet.{u}} [TransitiveModel V] (h : IsCoding w D E)
    (hE : E ∈ V) (hw : w ∈ V) (hδ : δ ∈ w) (hx : x ⊆ δ) (hc : code D E δ x ∈ V) : x ∈ V := by
  have hδV := trans hw hδ
  have h1 := singleton_mem (empty_mem V)
  have he : x = ZFSet.sep (fun a ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair δ a) n ∈ E ∧
      ZFSet.pair {∅} n ∈ code D E δ x) δ := ZFSet.ext fun a ↦ by
    rw [ZFSet.mem_sep]
    refine ⟨fun ha ↦ ?_, fun ⟨_, n, _, hn, h'⟩ ↦ (h.mem_code_iff hn).mp h'⟩
    obtain ⟨n, hnω, hn⟩ := h.total δ hδ a (hx ha)
    exact ⟨hx ha, n, hnω, hn, (h.mem_code_iff hn).mpr ha⟩
  rw [he]
  generalize code D E δ x = c at hc
  exact sep_mem_of_definable (by zfdef) hδV

/-! ### Finite sets of natural numbers -/

/-- A set of natural numbers is finite if it is bounded. -/
theorem finite_of_bounded {P : ZFSet.{u} → Prop} {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega)
    (h : ∀ n ∈ ZFSet.omega, m ⊆ n → ¬ P n) : {n | n ∈ ZFSet.omega ∧ P n}.Finite :=
  (Capturing.finite_of_mem_omega hm).subset fun n ⟨hn, hp⟩ ↦ by
    rcases (isOrdinal_omega.mem hn).mem_trichotomous (isOrdinal_omega.mem hm) with h' | rfl | h'
    · exact h'
    · exact (h n hn (fun _ h ↦ h) hp).elim
    · exact (h n hn ((isOrdinal_omega.mem hn).isTransitive _ h') hp).elim

/-- A finite set of natural numbers is bounded. -/
theorem exists_bound_of_finite {A : Set ZFSet.{u}} (hA : A.Finite) (hs : ∀ n ∈ A, n ∈ ZFSet.omega) :
    ∃ m ∈ ZFSet.omega, ∀ n ∈ A, n ∈ m := by
  induction A, hA using Set.Finite.induction_on with
  | empty => exact ⟨∅, ZFSet.omega_zero, fun _ h ↦ h.elim⟩
  | @insert a s _ _ ih =>
    obtain ⟨m, hm, h⟩ := ih fun n hn ↦ hs n (Set.mem_insert_of_mem _ hn)
    have ha := hs a (Set.mem_insert _ _)
    have hao := isOrdinal_omega.mem ha
    have hmo := isOrdinal_omega.mem hm
    rcases hao.mem_trichotomous hmo with hl | rfl | hl
    · refine ⟨m, hm, fun n hn ↦ ?_⟩
      rcases hn with rfl | hn
      exacts [hl, h n hn]
    · refine ⟨_, ZFSet.omega_succ hm, fun n hn ↦ ?_⟩
      rcases hn with rfl | hn
      exacts [ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ (h n hn)]
    · refine ⟨_, ZFSet.omega_succ ha, fun n hn ↦ ?_⟩
      rcases hn with rfl | hn
      exacts [ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ (hao.isTransitive _ hl (h n hn))]

end TopologyByExample.Forcing.RandomTrees
