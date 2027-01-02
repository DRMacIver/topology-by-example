/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ProjectRank
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Recursion
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Model.Elements

/-!
# Approximations to finitely many countable compact sets

An approximation consists of a level and of finitely many entries. An entry has a name, a
coordinate, a rank below a fixed ordinal and a point. The point is an allowed real of the model,
or a finite sequence whose length is the level. Two entries at the same coordinate differ below
the level. A new entry of a stronger approximation lies below an older one: it has the same
first digits and a smaller rank. Therefore the points obtained in the limit form countable closed
sets, and no requirement is needed for this.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project

open Forcing Forcing.TransitiveModel Forcing.FSFrame

/-- An entry with a name, a coordinate, a rank and a point. -/
def entry (e i r v : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair e (ZFSet.pair (ZFSet.pair i r) v)

/-- The name of an entry. -/
def ent (z : ZFSet.{u}) : ZFSet.{u} := pairFst z

/-- The coordinate of an entry. -/
def crd (z : ZFSet.{u}) : ZFSet.{u} := pairFst (pairFst (pairSnd z))

/-- The rank of an entry. -/
def rnk (z : ZFSet.{u}) : ZFSet.{u} := pairSnd (pairFst (pairSnd z))

/-- The point of an entry, or the known part of it. -/
def pnt (z : ZFSet.{u}) : ZFSet.{u} := pairSnd (pairSnd z)

section Entries

variable (e i r v : ZFSet.{u})

@[simp] theorem ent_entry : ent (entry e i r v) = e := by simp [ent, entry, pairFst_pair]
@[simp] theorem crd_entry : crd (entry e i r v) = i := by
  simp [crd, entry, pairFst_pair, pairSnd_pair]
@[simp] theorem rnk_entry : rnk (entry e i r v) = r := by
  simp [rnk, entry, pairFst_pair, pairSnd_pair]
@[simp] theorem pnt_entry : pnt (entry e i r v) = v := by simp [pnt, entry, pairSnd_pair]

end Entries

variable {V : Set ZFSet.{u}} [TransitiveModel V]

section Terms

variable {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem dt_fst (h : DefTerm V t) : DefTerm V fun ρ ↦ pairFst (t ρ) := h.singleton.dom.sUnion
theorem dt_snd (h : DefTerm V t) : DefTerm V fun ρ ↦ pairSnd (t ρ) := h.singleton.ran.sUnion
theorem dt_ent (h : DefTerm V t) : DefTerm V fun ρ ↦ ent (t ρ) := dt_fst h
theorem dt_crd (h : DefTerm V t) : DefTerm V fun ρ ↦ crd (t ρ) := dt_fst (dt_fst (dt_snd h))
theorem dt_rnk (h : DefTerm V t) : DefTerm V fun ρ ↦ rnk (t ρ) := dt_snd (dt_fst (dt_snd h))
theorem dt_pnt (h : DefTerm V t) : DefTerm V fun ρ ↦ pnt (t ρ) := dt_snd (dt_snd h)

theorem dp_agree {a b c : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ha : DefTerm V a) (hb : DefTerm V b)
    (hc : DefTerm V c) : DefinablePred V fun ρ ↦ Agree (a ρ) (b ρ) (c ρ) :=
  def_agree.app ha hb hc

scoped macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible first
  | exact DefTerm.const rndBinSeqs_mem
  | refine dt_fst ?_
  | refine dt_snd ?_
  | refine dt_ent ?_
  | refine dt_crd ?_
  | refine dt_rnk ?_
  | refine dt_pnt ?_
  | refine dp_agree ?_ ?_ ?_)

end Terms

/-- The data of a system of approximations: coordinates, a bound for the ranks, the allowed points
of the model, the forbidden nodes, and for the indices in `N` a list of nodes of which one has to
be met. -/
structure Data (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The coordinates. -/
  J : ZFSet.{u}
  /-- The bound for the ranks. -/
  δ : ZFSet.{u}
  /-- Pairs of a coordinate and an allowed point. -/
  O : ZFSet.{u}
  /-- Pairs of a coordinate and a forbidden node. -/
  U : ZFSet.{u}
  /-- Triples of an index, a coordinate and a node. -/
  W : ZFSet.{u}
  /-- The indices with a requirement. -/
  N : ZFSet.{u}
  memJ : J ∈ V
  memδ : δ ∈ V
  memO : O ∈ V
  memU : U ∈ V
  memW : W ∈ V
  memN : N ∈ V
  subN : N ⊆ ZFSet.omega
  ord : ZFSet.IsOrdinal δ
  real : ∀ i x, ZFSet.pair i x ∈ O → x ∈ cantorRealsIn V

namespace Data

variable (D : Data V) {n f a b c z w i x : ZFSet.{u}}

/-- All possible entries. -/
def box : ZFSet.{u} := ZFSet.prod ZFSet.omega
  (ZFSet.prod (ZFSet.prod D.J D.δ) (rndBinSeqs ∪ cantorRealsIn V))

theorem box_mem : D.box ∈ V := prod_mem omega_mem (prod_mem (prod_mem D.memJ D.memδ)
  (union_mem rndBinSeqs_mem cantorRealsIn_mem))

/-- The conditions on a finite set of entries at a given level. -/
structure Legal (n f : ZFSet.{u}) : Prop where
  node : ∀ z ∈ f, (pnt z ∈ rndBinSeqs ∧ dom (pnt z) = n) ∨ ZFSet.pair (crd z) (pnt z) ∈ D.O
  safe : ∀ z ∈ f, ∀ s ∈ rndBinSeqs, ZFSet.pair (crd z) s ∈ D.U → ¬ s ⊆ pnt z
  apart : ∀ z ∈ f, ∀ w ∈ f, (ent z = ent w ∨ crd z = crd w ∧ Agree n (pnt z) (pnt w)) → z = w

theorem def_legal : Definable2 V D.Legal := by
  have h1 := D.memO
  have h2 := D.memU
  have h : Definable2 V fun n f ↦
      (∀ z ∈ f, (pnt z ∈ rndBinSeqs ∧ dom (pnt z) = n) ∨ ZFSet.pair (crd z) (pnt z) ∈ D.O) ∧
      (∀ z ∈ f, ∀ s ∈ rndBinSeqs, ZFSet.pair (crd z) s ∈ D.U → ¬ s ⊆ pnt z) ∧
      ∀ z ∈ f, ∀ w ∈ f, (ent z = ent w ∨ crd z = crd w ∧ Agree n (pnt z) (pnt w)) → z = w := by
    zfdef
  exact h.of_iff fun _ _ ↦ ⟨fun ⟨h, h', h''⟩ ↦ ⟨h, h', h''⟩, fun ⟨h, h', h''⟩ ↦ ⟨h, h', h''⟩⟩

/-- The approximations. -/
def conditions : ZFSet.{u} := ZFSet.pairSep D.Legal ZFSet.omega (finSubsetsIn V D.box)

theorem conditions_mem : D.conditions ∈ V :=
  pairSep_mem D.def_legal omega_mem (finSubsetsIn_mem D.box_mem)

theorem mem_conditions : ZFSet.pair n f ∈ D.conditions ↔
    n ∈ ZFSet.omega ∧ f ∈ finSubsetsIn V D.box ∧ D.Legal n f := pair_mem_pairSep

/-- An entry extends another one: it knows more digits. -/
def Extends (w z : ZFSet.{u}) : Prop := ent w = ent z ∧ crd w = crd z ∧ rnk w = rnk z ∧
  pnt z ⊆ pnt w ∧ (pnt z ∈ rndBinSeqs → pnt w ∈ rndBinSeqs)

/-- An entry is new below another one. -/
def Under (n z w : ZFSet.{u}) : Prop :=
  crd z = crd w ∧ (ent z = ent w ∨ rnk w ∈ rnk z ∧ Agree n (pnt z) (pnt w))

/-- The order of the approximations. -/
def Stronger (a b : ZFSet.{u}) : Prop := pairFst b ⊆ pairFst a ∧
  (∀ z ∈ pairSnd b, ∃ w ∈ pairSnd a, Extends w z) ∧
  ∀ w ∈ pairSnd a, ∃ z ∈ pairSnd b, Under (pairFst b) z w

theorem def_stronger : Definable2 V Stronger := by
  unfold Stronger Extends Under
  zfdef

variable {D}

theorem entry_shape (h : ZFSet.pair n f ∈ D.conditions) (hz : z ∈ f) :
    ent z ∈ ZFSet.omega ∧ crd z ∈ D.J ∧ rnk z ∈ D.δ ∧
      z = entry (ent z) (crd z) (rnk z) (pnt z) := by
  obtain ⟨-, hf, -⟩ := D.mem_conditions.1 h
  obtain ⟨e, he, y, hy, rfl⟩ := ZFSet.mem_prod.1 (subset_of_mem_finSubsetsIn D.box_mem hf hz)
  obtain ⟨y, hy', v, -, rfl⟩ := ZFSet.mem_prod.1 hy
  obtain ⟨i, hi, r, hr, rfl⟩ := ZFSet.mem_prod.1 hy'
  have h' : ZFSet.pair e (ZFSet.pair (ZFSet.pair i r) v) = entry e i r v := rfl
  rw [h']
  simp [he, hi, hr]

/-- The known part of a point is a function defined at least up to the level. -/
theorem pnt_func (h : ZFSet.pair n f ∈ D.conditions) (hz : z ∈ f) :
    ∃ d, n ⊆ d ∧ ZFSet.IsFunc d (zfNat 2) (pnt z) := by
  obtain ⟨hn, -, hl⟩ := D.mem_conditions.1 h
  rcases hl.node z hz with ⟨h1, rfl⟩ | h1
  · exact ⟨_, fun _ h ↦ h, BinarySequence.seq_isFunc h1⟩
  exact ⟨_, isOrdinal_omega.isTransitive _ hn, (mem_cantorRealsIn.1 (D.real _ _ h1)).2⟩

theorem agree_of_subset {d d' p q : ZFSet.{u}} (hp : ZFSet.IsFunc d (zfNat 2) p)
    (hq : ZFSet.IsFunc d' (zfNat 2) q) (hn : n ⊆ d) (h : p ⊆ q) : Agree n p q := fun _ hk ↦
  (apply_eq_of_mem (isFunction_of_isFunc hq) (h (pair_apply_mem_of_isFunc hp (hn hk)))).symm

theorem stronger_refl (a : ZFSet.{u}) : Stronger a a :=
  ⟨fun _ h ↦ h, fun z hz ↦ ⟨z, hz, rfl, rfl, rfl, fun _ h ↦ h, fun h ↦ h⟩,
    fun w hw ↦ ⟨w, hw, rfl, Or.inl rfl⟩⟩

theorem mem_shape (h : a ∈ D.conditions) : ∃ n f, a = ZFSet.pair n f :=
  let ⟨n, _, f, _, he, _⟩ := ZFSet.mem_pairSep.1 h
  ⟨n, f, he⟩

theorem stronger_trans (ha : a ∈ D.conditions) (hb : b ∈ D.conditions) (hc : c ∈ D.conditions)
    (hab : Stronger a b) (hbc : Stronger b c) : Stronger a c := by
  obtain ⟨na, fa, rfl⟩ := mem_shape ha
  obtain ⟨nb, fb, rfl⟩ := mem_shape hb
  obtain ⟨nc, fc, rfl⟩ := mem_shape hc
  simp only [Stronger, pairFst_pair, pairSnd_pair] at hab hbc ⊢
  obtain ⟨h1, h2, h3⟩ := hab
  obtain ⟨h4, h5, h6⟩ := hbc
  refine ⟨fun _ h ↦ h1 (h4 h), fun z hz ↦ ?_, fun w hw ↦ ?_⟩
  · obtain ⟨y, hy, hy1, hy2, hy3, hy4, hy5⟩ := h5 z hz
    obtain ⟨x, hx, hx1, hx2, hx3, hx4, hx5⟩ := h2 y hy
    exact ⟨x, hx, hx1.trans hy1, hx2.trans hy2, hx3.trans hy3, fun _ h ↦ hx4 (hy4 h),
      fun h ↦ hx5 (hy5 h)⟩
  obtain ⟨y, hy, hyc, hy'⟩ := h3 w hw
  obtain ⟨z, hz, hzc, hz'⟩ := h6 y hy
  obtain ⟨d, hd, hyf⟩ := pnt_func hb hy
  refine ⟨z, hz, hzc.trans hyc, ?_⟩
  have hla := (D.mem_conditions.1 ha).2.2
  have hlb := (D.mem_conditions.1 hb).2.2
  rcases hy' with he | ⟨hr, hag⟩
  · -- the entry `w` extends `y`
    obtain ⟨w', hw', hw1, -, hw3, hw4, -⟩ := h2 y hy
    obtain rfl := hla.apart _ hw' _ hw (Or.inl (hw1.trans he))
    rcases hz' with he' | ⟨hr', hag'⟩
    · exact Or.inl (he'.trans he)
    obtain ⟨d', -, hwf⟩ := pnt_func ha hw
    exact Or.inr ⟨hw3 ▸ hr', hag'.trans (agree_of_subset hyf hwf (fun _ h ↦ hd (h4 h)) hw4)⟩
  rcases hz' with he' | ⟨hr', hag'⟩
  · obtain ⟨y', hy', hy1, -, hy3, hy4, -⟩ := h5 z hz
    obtain rfl := hlb.apart _ hy' _ hy (Or.inl (hy1.trans he'))
    obtain ⟨d', hd', hzf⟩ := pnt_func hc hz
    exact Or.inr ⟨hy3 ▸ hr, (agree_of_subset hzf hyf hd' hy4).trans (hag.mono h4)⟩
  refine Or.inr ⟨?_, hag'.trans (hag.mono h4)⟩
  exact (D.ord.mem (entry_shape hc hz).2.2.1).isTransitive _ hr' hr

/-- The system of approximations. An index requires that the level is large, and that one of the
nodes listed for it is met. -/
def attempts (D : Data V) : Attempts V where
  T := D.conditions
  mem := D.conditions_mem
  Le := Stronger
  def_le := def_stronger
  trans _ ha _ hb _ hc := stronger_trans ha hb hc
  Req n a := n ⊆ pairFst a ∧ (n ∈ D.N → ∃ z ∈ pairSnd a, ∃ s ∈ rndBinSeqs,
    ZFSet.pair n (ZFSet.pair (crd z) s) ∈ D.W ∧ s ⊆ pnt z)
  def_req := by
    have h1 := D.memN
    have h2 := D.memW
    zfdef
  req_mono := by
    rintro n - a - b - ⟨h1, h2, -⟩ ⟨h3, h4⟩
    refine ⟨fun _ h ↦ h1 (h3 h), fun hn ↦ ?_⟩
    obtain ⟨z, hz, s, hs, hW, hsz⟩ := h4 hn
    obtain ⟨w, hw, -, hwc, -, hzw, -⟩ := h2 z hz
    exact ⟨w, hw, s, hs, hwc ▸ hW, fun _ h ↦ hzw (hsz h)⟩
  Fresh a j := ∃ z ∈ pairSnd a, ent z = j ∧ pnt z ∈ rndBinSeqs
  def_fresh := by zfdef
  fresh_mono := by
    rintro j - a - b - ⟨-, h2, -⟩ ⟨z, hz, rfl, hz'⟩
    obtain ⟨w, hw, hwe, -, -, -, h⟩ := h2 z hz
    exact ⟨w, hw, hwe, h hz'⟩
  Ev a j p := ∃ z ∈ pairSnd a, ent z = j ∧ p ∈ pnt z
  def_ev := by zfdef
  ev_mono := by
    rintro j - a - b - p ⟨-, h2, -⟩ ⟨z, hz, rfl, hz'⟩
    obtain ⟨w, hw, hwe, -, -, h, -⟩ := h2 z hz
    exact ⟨w, hw, hwe, h hz'⟩

theorem attempts_refl : ∀ a ∈ D.attempts.T, D.attempts.Le a a := fun a _ ↦ stronger_refl a

end Data

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project
