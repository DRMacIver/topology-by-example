/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Readable
public import TopologyByExample.Forcing.Sequence.NaturalNumbers

/-!
# Steps in the language of set theory

We describe conditions, steps and the decision of names by formulas all of whose quantifiers are
bounded by sets. One of these sets is a large transitive set `H`. If it belongs to a countable
elementary submodel, then the formulas can be used in the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionForcing.Different CreatureQSet CreatureQSet.Params
open MeasuredQSet RandomGuess PartitionTight Encodable

/-- The pairs of a finite sequence and its length. -/
noncomputable def lengths : ZFSet.{u} := ZFSet.pairSep (fun t j ↦ j = dom t) natSeqs.{u} ZFSet.omega

/-- The triples of a finite sequence, a number, and the extension by this number. -/
noncomputable def extensions : ZFSet.{u} := ZFSet.pairSep (fun t q ↦ ∃ d ∈ ZFSet.omega.{u},
  ∃ s ∈ natSeqs.{u}, q = ZFSet.pair d s ∧ s = snoc t d) natSeqs.{u}
  (ZFSet.prod ZFSet.omega natSeqs.{u})

/-- The sets which are used in the formulas. -/
structure Env where
  /-- The set of conditions. -/
  C : ZFSet.{u}
  /-- A large transitive set. -/
  H : ZFSet.{u}
  /-- The set of all nodes. -/
  full : ZFSet.{u}
  /-- The big sets of labels. -/
  β : ZFSet.{u}
  /-- The labels of the sets which contain the values of the functions. -/
  E : ZFSet.{u}
  /-- The first uncountable ordinal. -/
  Ω : ZFSet.{u}
  /-- The levels at which the sets of labels are big. -/
  T : ZFSet.{u}
  /-- The set which is coded. -/
  Y : ZFSet.{u}

namespace Env

variable (K : Env.{u}) {V : Set ZFSet.{u}} [TransitiveModel V] {N : ZFSet.{u}}

/-- The extension of `t` by `d` belongs to `p`. -/
def Snoc (p t d : ZFSet.{u}) : Prop :=
  ∃ s ∈ p, ZFSet.pair t (ZFSet.pair d s) ∈ extensions.{u}

/-- From the level `k` on the sets of labels are big with the exponent `n`. -/
def BigFrom (p n k : ZFSet.{u}) : Prop := ∀ t ∈ p, ∀ j ∈ ZFSet.omega.{u},
  ZFSet.pair t j ∈ lengths.{u} → (∀ y ∈ k, y ∈ j) → j ∈ K.T → ∃ O ∈ K.H,
    ZFSet.pair j (ZFSet.pair n O) ∈ K.β ∧ (∀ d ∈ O, d ∈ ZFSet.omega.{u} ∧ Snoc p t d) ∧
      ∀ d ∈ ZFSet.omega.{u}, Snoc p t d → d ∈ O

/-- The label `d` is right for the index `α` at the level `j`. -/
def Right (α j d : ZFSet.{u}) : Prop := ∃ q ∈ ZFSet.prod K.Ω ZFSet.omega.{u}, q = ZFSet.pair α j ∧
  (ZFSet.pair q d ∈ K.E → α ∈ K.Y) ∧ (α ∈ K.Y → ZFSet.pair q d ∈ K.E)

/-- The set `p` is a condition. -/
def Cond (p : ZFSet.{u}) : Prop :=
  (∀ t ∈ p, t ∈ K.full) ∧ ∅ ∈ p ∧ (∀ t ∈ p, ∀ s ∈ K.full, (∀ y ∈ s, y ∈ t) → s ∈ p) ∧
  (∀ t ∈ p, ∃ d ∈ ZFSet.omega.{u}, Snoc p t d) ∧
  (∀ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, K.BigFrom p n k) ∧
  ∀ α ∈ K.Ω, ∃ k ∈ ZFSet.omega.{u}, ∀ t ∈ p, ∀ j ∈ ZFSet.omega.{u},
    ZFSet.pair t j ∈ lengths.{u} → (∀ y ∈ k, y ∈ j) → j ∈ K.T →
      ∃ d ∈ ZFSet.omega.{u}, Snoc p t d ∧ K.Right α j d

/-- The condition `S'` is a step from `S`. -/
def IsStep (S a n l S' : ZFSet.{u}) : Prop :=
  (∀ t ∈ S', t ∈ S) ∧ (∀ t ∈ S, ∀ j ∈ ZFSet.omega.{u}, ZFSet.pair t j ∈ lengths.{u} →
    (∀ y ∈ j, y ∈ l) → t ∈ S') ∧ K.BigFrom S' n l ∧
  ∀ t ∈ S', ∀ j ∈ ZFSet.omega.{u}, ZFSet.pair t j ∈ lengths.{u} → (∀ y ∈ l, y ∈ j) → j ∈ K.T →
    ∀ d ∈ ZFSet.omega.{u}, Snoc S' t d → ∀ α ∈ a, K.Right α j d

/-- The set `c` is the cone of the node `v` of `S`. -/
def IsCone (S v c : ZFSet.{u}) : Prop :=
  (∀ x ∈ c, x ∈ S ∧ ((∀ y ∈ x, y ∈ v) ∨ ∀ y ∈ v, y ∈ x)) ∧
    ∀ x ∈ S, ((∀ y ∈ x, y ∈ v) ∨ ∀ y ∈ v, y ∈ x) → x ∈ c

/-- The value at the place `x` of the function with the table `G` is decided at the level `m`. -/
def Dec (S G x m : ZFSet.{u}) : Prop := ∀ v ∈ S, ZFSet.pair v m ∈ lengths.{u} →
  ∃ a ∈ codeSet.{u}, ∃ c ∈ K.C, IsCone S v c ∧ ZFSet.pair c (ZFSet.pair x a) ∈ G

/-- The values of the functions with tables in `F` are decided at the level `l` for all places below
the number `L`. -/
def DecBelow (S F L l : ZFSet.{u}) : Prop := ∀ j ∈ L, ∀ i ∈ ZFSet.omega.{u}, (∀ y ∈ i, y ∈ j) →
  ∀ L' ∈ ZFSet.omega.{u}, ∀ G ∈ K.H, ZFSet.pair L' G ∈ F → ∀ x ∈ natPairs.{u}, x = ZFSet.pair i j →
    K.Dec S G x l

/-- All values of the function with the table `G` are decided at some levels. -/
def DecAll (S G : ZFSet.{u}) : Prop := ∀ x ∈ natPairs.{u}, ∃ m ∈ ZFSet.omega.{u}, K.Dec S G x m

/-- The set `F'` arises from `F` by adding the table `G` with the threshold `L`. -/
def Adds (F L G F' : ZFSet.{u}) : Prop :=
  (∀ z ∈ F', z ∈ F ∨ z = ZFSet.pair L G) ∧ (∀ z ∈ F, z ∈ F') ∧ ZFSet.pair L G ∈ F'

/-- The entry with the index `L` of a sequence of steps from `S`. -/
def Entry (S F a n G L l S' F' : ZFSet.{u}) : Prop :=
  L ∈ l ∧ Adds F L G F' ∧ K.IsStep S a n l S' ∧ K.DecBelow S F L l ∧ K.DecAll S' G

/-- The entry with the index `L` of a sequence of conditions below the conditions given by `r`. -/
def Start (r G L S' F' : ZFSet.{u}) : Prop :=
  (∃ p ∈ K.C, ZFSet.pair L p ∈ r ∧ ∀ t ∈ S', t ∈ p) ∧ Adds ∅ L G F' ∧ K.DecAll S' G

/-- All entries of the sequence `s` have the property `R`. -/
def All (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (s : ZFSet.{u}) : Prop :=
  ∀ L ∈ ZFSet.omega.{u}, ∃ l ∈ ZFSet.omega.{u}, ∃ z ∈ ZFSet.prod K.C K.H,
    ZFSet.pair L (ZFSet.pair l z) ∈ s ∧
      ∃ S ∈ K.C, ∃ F ∈ K.H, z = ZFSet.pair S F ∧ R L l S F

/-- The sets of an environment belong to `N`. -/
structure In (N : Set ZFSet.{u}) : Prop where
  C : K.C ∈ N
  H : K.H ∈ N
  full : K.full ∈ N
  β : K.β ∈ N
  E : K.E ∈ N
  Ω : K.Ω ∈ N
  T : K.T ∈ N
  Y : K.Y ∈ N
  omega : ZFSet.omega ∈ N
  empty : ∅ ∈ N
  lengths : lengths ∈ N
  extensions : extensions ∈ N
  code : codeSet ∈ N
  grid : natPairs ∈ N
  index : ZFSet.prod K.Ω ZFSet.omega ∈ N
  entry : ZFSet.prod K.C K.H ∈ N

variable {K} {S F a n G r : ZFSet.{u}}

/-- The formula for conditions can be used in submodels. -/
theorem bdef_cond (h : K.In {x | x ∈ N}) (hne : ∃ a, a ∈ N) : BDef N fun ρ ↦ K.Cond (ρ 0) := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16⟩ := h
  simp only [Set.mem_ofPred_eq] at *
  unfold Cond BigFrom Snoc Env.Right
  bdef hne

/-- The formula for sequences of steps can be used in submodels. -/
theorem bdef_entry (h : K.In {x | x ∈ N}) (hne : ∃ a, a ∈ N) (hS : S ∈ N) (hF : F ∈ N)
    (ha : a ∈ N) (hn : n ∈ N) (hG : G ∈ N) :
    BDef N fun ρ ↦ K.All (K.Entry S F a n G) (ρ 0) := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16⟩ := h
  simp only [Set.mem_ofPred_eq] at *
  unfold All Entry Adds IsStep DecBelow DecAll Dec IsCone BigFrom Snoc Env.Right
  bdef hne

/-- The formula for sequences of first steps can be used in submodels. -/
theorem bdef_start (h : K.In {x | x ∈ N}) (hne : ∃ a, a ∈ N) (hr : r ∈ N) (hG : G ∈ N) :
    BDef N fun ρ ↦ K.All (fun L _ ↦ K.Start r G L) (ρ 0) := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16⟩ := h
  simp only [Set.mem_ofPred_eq] at *
  unfold All Start Adds DecAll Dec IsCone
  bdef hne

/-- Steps are definable in the model. -/
theorem definable_entry (h : K.In V) (hS : S ∈ V) (hF : F ∈ V) (ha : a ∈ V) (hn : n ∈ V)
    (hG : G ∈ V) : Definable2 V fun L y ↦ ∃ l ∈ ZFSet.omega.{u}, ∃ S' ∈ K.C, ∃ F' ∈ K.H,
      y = ZFSet.pair l (ZFSet.pair S' F') ∧ K.Entry S F a n G L l S' F' := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16⟩ := h
  unfold Entry Adds IsStep DecBelow DecAll Dec IsCone BigFrom Snoc Env.Right
  zfdef

/-- First steps are definable in the model. -/
theorem definable_start (h : K.In V) (hr : r ∈ V) (hG : G ∈ V) :
    Definable2 V fun L y ↦ ∃ l ∈ ZFSet.omega.{u}, ∃ S' ∈ K.C, ∃ F' ∈ K.H,
      y = ZFSet.pair l (ZFSet.pair S' F') ∧ K.Start r G L S' F' := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16⟩ := h
  unfold Start Adds DecAll Dec IsCone
  zfdef

end Env

end TopologyByExample.Forcing.PointKept
