/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
public import TopologyByExample.Forcing.Sequence.NaturalNumbers

/-!
# Systems of tests which are avoided almost always and caught infinitely often

A system of tests consists of two sets `A` and `B` of tests, a set of bad members of `A`, and a set
of hits in `B`. A rate is a set of pairs of a number `m` and a member of `A`, which is then called
small of order `m` for this rate. Let `R` be a set of rates. A countable set `N` is good for the
system and for `R` if, for each double sequence in `N` of members of `A` whose `m`-th terms are
small of order `m` for some rate in `R`, almost all rows are free of bad terms from the diagonal on,
and if each sequence in `N` of members of `B` whose `n`-th term is small of order `n` contains
infinitely many hits. Moreover `N` contains exactly a given part of a given set `X`, so that the
hits can be chosen with regard to the other members of `X`.

For example, let `A` consist of the clopen subsets of the Cantor space, small of order `m` if their
measure is at most `2⁻ᵐ`, and bad if they contain a given point `y`. If `y` is random over `N` then
the first condition holds.

We define what it means that a poset preserves this property together with the avoidance of bad
values by finitely many interpreted names. Different rows of a table of names may have different
rates. A system has a distinguished rate `W`, and we have shorter names for the case in which this
is the only rate.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel

section Table

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {I A C W D p x a e m ρ : ZFSet.{u}}

/-- The set `D` of triples `(p, (x, a))` is a table of names of a function from `I` to `C` whose
graph is contained in `W`: `p` decides that the value at `x` is `a`. -/
structure Table (Q : ForcingPoset V) (I C W D : ZFSet.{u}) : Prop where
  sub : D ⊆ ZFSet.prod Q.P (ZFSet.prod I C)
  down : ∀ {p q x}, Q.Le q p → ZFSet.pair p x ∈ D → ZFSet.pair q x ∈ D
  unique : ∀ {p x a b}, ZFSet.pair p (ZFSet.pair x a) ∈ D → ZFSet.pair p (ZFSet.pair x b) ∈ D →
    a = b
  small : ∀ {p x a}, ZFSet.pair p (ZFSet.pair x a) ∈ D → ZFSet.pair x a ∈ W
  dense : ∀ p ∈ Q.P, ∀ x ∈ I, ∃ q a, Q.Le q p ∧ ZFSet.pair q (ZFSet.pair x a) ∈ D

/-- The components of the elements of a table. -/
theorem Table.mem (h : Table Q I C W D) (hx : ZFSet.pair p (ZFSet.pair x a) ∈ D) :
    p ∈ Q.P ∧ x ∈ I ∧ a ∈ C := by
  obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (h.sub hx)
  exact ⟨h1, ZFSet.pair_mem_prod.mp h2⟩

/-- The pairs of a pair `(e, m)` and a test which is small of order `m` for the rate `ρ`. -/
noncomputable def wide (A ρ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ e ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ a ∈ A, ∃ x ∈ natPairs,
    x = ZFSet.pair e m ∧ z = ZFSet.pair x a ∧ ZFSet.pair m a ∈ ρ) (ZFSet.prod natPairs A)

/-- Elements of this set. -/
theorem mem_wide : ZFSet.pair (ZFSet.pair e m) a ∈ wide A ρ ↔
    e ∈ ZFSet.omega ∧ m ∈ ZFSet.omega ∧ a ∈ A ∧ ZFSet.pair m a ∈ ρ := by
  constructor
  · intro h
    obtain ⟨-, e', he, m', hm, a', ha, x, -, rfl, h1, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨h2, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨he, hm, ha, h⟩
  · rintro ⟨he, hm, ha, h⟩
    have hy := ZFSet.pair_mem_prod.mpr ⟨he, hm⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, ha⟩, e, he, m, hm, a, ha, _, hy, rfl, rfl,
      h⟩

/-- Each row of the set `W` of pairs of a place `(e, m)` and a test has a rate in `R`. -/
def Rated (R W : ZFSet.{u}) : Prop := ∀ e ∈ ZFSet.omega, ∃ ρ ∈ R, ∀ m a,
  ZFSet.pair (ZFSet.pair e m) a ∈ W → ZFSet.pair m a ∈ ρ

/-- If there is only one rate, then all values of the table have it. -/
theorem Table.widen (h : Table Q natPairs A W D) (hW : Rated {ρ} W) :
    Table Q natPairs A (wide A ρ) D := by
  refine ⟨h.sub, h.down, h.unique, fun {p x a} hx ↦ ?_, h.dense⟩
  obtain ⟨-, h1, ha⟩ := h.mem hx
  obtain ⟨e, he, m, hm, rfl⟩ := ZFSet.mem_prod.mp h1
  obtain ⟨_, hρ, h2⟩ := hW e he
  obtain rfl := ZFSet.mem_singleton.mp hρ
  exact mem_wide.mpr ⟨he, hm, ha, h2 _ _ (h.small hx)⟩

end Table

/-- Two sets of tests, the bad tests in the first set and the hits in the second set. The first set
has a distinguished rate, and the second set a notion of smallness. -/
structure TestSystem where
  /-- The tests which should be avoided. -/
  A : ZFSet.{u}
  /-- The pairs of a number `m` and a member of `A` which is small of order `m`. -/
  W : ZFSet.{u}
  /-- The bad members of `A`. -/
  bad : ZFSet.{u}
  /-- The tests which should be caught. -/
  B : ZFSet.{u}
  /-- The pairs of a number `n` and a member of `B` which is small of order `n`. -/
  U : ZFSet.{u}
  /-- The members of `B` which are caught. -/
  hit : ZFSet.{u}
  /-- A set of points, of which the submodels under consideration contain a given part. -/
  X : ZFSet.{u}
  /-- The part of `X` which belongs to the submodels. -/
  K : ZFSet.{u}

namespace TestSystem

variable (T : TestSystem.{u}) {N : ZFSet.{u}}

/-- A double sequence in `A` whose terms with second index `m` are small of order `m`. -/
structure Double (g : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc natPairs T.A g
  small : ∀ i m : ℕ, ZFSet.pair (zfNat m) (apply g (ZFSet.pair (zfNat i) (zfNat m))) ∈ T.W

/-- A sequence in `B` whose `n`-th term is small of order `n`. -/
structure Single (t : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc ZFSet.omega T.B t
  small : ∀ n : ℕ, ZFSet.pair (zfNat n) (apply t (zfNat n)) ∈ T.U

/-- The value of the row `i` at `m` is not bad for any `m ≥ k`. -/
def Free (g : ZFSet.{u}) (i k : ℕ) : Prop :=
  ∀ m ≥ k, apply g (ZFSet.pair (zfNat i) (zfNat m)) ∉ T.bad

/-- The parameters of the system which belong to the submodels under consideration. -/
structure Mem (N : ZFSet.{u}) : Prop where
  A : T.A ∈ N
  W : T.W ∈ N
  B : T.B ∈ N
  U : T.U ∈ N
  X : T.X ∈ N

/-- The sets which describe the system belong to the model `V`. -/
structure IsIn (V : Set ZFSet.{u}) : Prop where
  A : T.A ∈ V
  W : T.W ∈ V
  bad : T.bad ∈ V
  B : T.B ∈ V
  U : T.U ∈ V
  hit : T.hit ∈ V
  X : T.X ∈ V
  K : T.K ∈ V

variable {T}

/-- An interpretation which agrees with a row that is free from `k` on up to its index, and is
free from its index on, is free from `k` on. -/
theorem Free.of_agree {g g' : ZFSet.{u}} {i j k : ℕ} (h : T.Free g j k) (h' : T.Free g' i i)
    (ha : ∀ m < i, apply g' (ZFSet.pair (zfNat i) (zfNat m)) =
      apply g (ZFSet.pair (zfNat j) (zfNat m))) : T.Free g' i k := fun m hm ↦ by
  rcases Nat.lt_or_ge m i with hi | hi
  · exact ha m hi ▸ h m hm
  · exact h' m hi

/-- A test system of a model belongs to each larger model. -/
theorem IsIn.mono {T : TestSystem.{u}} {V W : Set ZFSet.{u}} (hT : T.IsIn V) (hVW : V ⊆ W) :
    T.IsIn W :=
  ⟨hVW hT.A, hVW hT.W, hVW hT.bad, hVW hT.B, hVW hT.U, hVW hT.hit, hVW hT.X, hVW hT.K⟩

end TestSystem

variable {T : TestSystem.{u}} {R N W D g r z : ZFSet.{u}}

/-! ### Good submodels -/

/-- Double sequences in `N` which have a rate in `R` avoid the bad tests, sequences in `N` are
caught infinitely often, and the trace of `N` on `X` is the given one. -/
structure GoodR (T : TestSystem.{u}) (R N : ZFSet.{u}) : Prop where
  avoid : ∀ ρ ∈ R, ∀ g ∈ N, ZFSet.IsFunc natPairs T.A g →
    (∀ i m : ℕ, ZFSet.pair (zfNat m) (apply g (ZFSet.pair (zfNat i) (zfNat m))) ∈ ρ) →
      ∃ k : ℕ, ∀ i ≥ k, T.Free g i i
  catch_ : ∀ t ∈ N, T.Single t → ∀ k : ℕ, ∃ n ≥ k, apply t (zfNat n) ∈ T.hit
  trace : ∀ x ∈ T.X, x ∈ N ↔ x ∈ T.K

/-- Finitely many double sequences with rates are free from the diagonal on at almost all rows. -/
theorem GoodR.avoid_all (h : GoodR T R N) {c : ℕ} {g : ℕ → ZFSet.{u}} (hg : ∀ e < c, g e ∈ N)
    (hf : ∀ e < c, ZFSet.IsFunc natPairs T.A (g e)) (hd : ∀ e < c, ∃ ρ ∈ R, ∀ i m : ℕ,
      ZFSet.pair (zfNat m) (apply (g e) (ZFSet.pair (zfNat i) (zfNat m))) ∈ ρ) :
    ∃ l : ℕ, ∀ e < c, ∀ i ≥ l, T.Free (g e) i i := by
  induction c with
  | zero => exact ⟨0, fun _ h ↦ by omega⟩
  | succ c ih =>
    obtain ⟨l, hl⟩ := ih (fun e he ↦ hg e (by omega)) (fun e he ↦ hf e (by omega))
      fun e he ↦ hd e (by omega)
    obtain ⟨ρ, hρ, h1⟩ := hd c (by omega)
    obtain ⟨m, hm⟩ := h.avoid ρ hρ _ (hg c (by omega)) (hf c (by omega)) h1
    refine ⟨max l m, fun e he i hi ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp he with he | rfl
    · exact hl e he i (le_trans (le_max_left _ _) hi)
    · exact hm i (le_trans (le_max_right _ _) hi)

/-- The submodel is good for the distinguished rate of the system. -/
abbrev TestSystem.Good (T : TestSystem.{u}) (N : ZFSet.{u}) : Prop := GoodR T {T.W} N

/-- A submodel is good for a system if it avoids the bad tests by double sequences, catches the
sequences, and has the given trace. -/
theorem TestSystem.Good.of_double (h1 : ∀ g ∈ N, T.Double g → ∃ k : ℕ, ∀ i ≥ k, T.Free g i i)
    (h2 : ∀ t ∈ N, T.Single t → ∀ k : ℕ, ∃ n ≥ k, apply t (zfNat n) ∈ T.hit)
    (h3 : ∀ x ∈ T.X, x ∈ N ↔ x ∈ T.K) : T.Good N := by
  refine ⟨fun ρ hρ g hg hf hd ↦ ?_, h2, h3⟩
  obtain rfl := ZFSet.mem_singleton.mp hρ
  exact h1 g hg ⟨hf, hd⟩

/-- Double sequences in a good submodel avoid the bad tests. -/
theorem TestSystem.Good.avoid (h : T.Good N) (g : ZFSet.{u}) (hg : g ∈ N) (hd : T.Double g) :
    ∃ k : ℕ, ∀ i ≥ k, T.Free g i i :=
  GoodR.avoid h _ (ZFSet.mem_singleton.mpr rfl) g hg hd.func hd.small

/-- **Selection.** Finitely many double sequences are avoided and a sequence is caught at the same
index. -/
theorem TestSystem.Good.select (h : T.Good N) {c : ℕ} {g : ℕ → ZFSet.{u}} (hg : ∀ e < c, g e ∈ N)
    (hd : ∀ e < c, T.Double (g e)) {t : ZFSet.{u}} (ht : t ∈ N) (hs : T.Single t) (k : ℕ) :
    ∃ i ≥ k, apply t (zfNat i) ∈ T.hit ∧ ∀ e < c, T.Free (g e) i i := by
  obtain ⟨l, hl⟩ := h.avoid_all hg (fun e he ↦ (hd e he).func) fun e he ↦
    ⟨_, ZFSet.mem_singleton.mpr rfl, (hd e he).small⟩
  obtain ⟨i, hi, hit⟩ := h.catch_ t ht hs (max k l)
  exact ⟨i, le_trans (le_max_left _ _) hi, hit,
    fun e he ↦ hl e he i (le_trans (le_max_right _ _) hi)⟩

/-! ### The one-step property -/

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}

/-- The sequence `r` of conditions below its first term interprets the first `c` rows of the table
`D` as those of `g`, and each row of `g` has a rate in `R`. -/
structure InterpretsR (T : TestSystem.{u}) (R : ZFSet.{u}) (Q : ForcingPoset V) (D : ZFSet.{u})
    (c : ℕ) (r g : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc ZFSet.omega Q.P r
  below : ∀ i : ℕ, Q.Le (apply r (zfNat i)) (apply r (zfNat 0))
  value : ZFSet.IsFunc natPairs T.A g
  rate : ∀ e : ℕ, ∃ ρ ∈ R, ∀ m : ℕ,
    ZFSet.pair (zfNat m) (apply g (ZFSet.pair (zfNat e) (zfNat m))) ∈ ρ
  decides : ∀ i : ℕ, ∀ e < c, ∀ m < i, ZFSet.pair (apply r (zfNat i))
    (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m))
      (apply g (ZFSet.pair (zfNat e) (zfNat m)))) ∈ D

/-- With one rate the interpretation is a double sequence. -/
theorem InterpretsR.double {c : ℕ} (h : InterpretsR T {T.W} Q D c r g) : T.Double g := by
  refine ⟨h.value, fun i m ↦ ?_⟩
  obtain ⟨ρ, hρ, h1⟩ := h.rate i
  obtain rfl := ZFSet.mem_singleton.mp hρ
  exact h1 m

/-- Below `q` the extension of `N` is forced to be good, and the first `c` names avoid the bad tests
from the given thresholds on. -/
def KeepsAtR (M : CTM.{u}) (T : TestSystem.{u}) (R : ZFSet.{u}) (Q : ForcingPoset M.carrier)
    (N D : ZFSet.{u}) (c : ℕ) (n : ℕ → ℕ) (q : ZFSet.{u}) : Prop :=
  ∀ G, IsGeneric Q G → q ∈ G → GoodR T R (genericSubmodel Q N G) ∧
    ∀ e < c, ∀ m ≥ n e, ∀ p ∈ G, ∀ a,
      ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ D → a ∉ T.bad

/-- **The one-step property.** Let `N` be a countable elementary submodel which is good for the
rates in `R` and contains the parameter `z`, a table of names whose rows have rates in `R`, and a
sequence `r` interpreting its first `c` rows. If the interpretation avoids the bad tests from
certain thresholds on, then some generic condition below the first condition of `r` keeps the
submodel good, and forces that the named sequences avoid the bad tests from the same thresholds
on. -/
def OneStepR (M : CTM.{u}) (T : TestSystem.{u}) (R : ZFSet.{u}) (Q : ForcingPoset M.carrier)
    (z : ZFSet.{u}) : Prop :=
  ∀ {θ N W D r g : ZFSet.{u}} {c : ℕ} {n : ℕ → ℕ}, θ ∈ M.carrier →
    IsRegularCardinalIn M.carrier θ → aleph1In M.carrier ∈ θ →
    powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ →
    IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ) →
    Q.P ∈ N → Q.le ∈ N → z ∈ N → T.Mem N → R ∈ N → GoodR T R N → D ∈ N → W ∈ N →
    Table Q natPairs T.A W D → Rated R W → r ∈ N → g ∈ N →
    InterpretsR T R Q D c r g → (∀ e < c, T.Free g e (n e)) →
    ∃ q, Q.Le q (apply r (zfNat 0)) ∧ IsNGenericIn M.carrier Q N q ∧ KeepsAtR M T R Q N D c n q

/-- The one-step property for the distinguished rate of the system. -/
abbrev OneStep (M : CTM.{u}) (T : TestSystem.{u}) (Q : ForcingPoset M.carrier) (z : ZFSet.{u}) :
    Prop := OneStepR M T {T.W} Q z

/-- Every element of the model belongs to a countable elementary submodel which is good for some
system in the given class. In the applications the systems of the class belong to a ground model.
The one-step property of a poset may depend on this property of the stage. -/
def Supplied (V : Set ZFSet.{u}) [TransitiveModel V] (𝒯 : Set TestSystem.{u}) : Prop :=
  ∀ x ∈ V, ∃ θ ∈ V, IsRegularCardinalIn V θ ∧ aleph1In V ∈ θ ∧ ∃ N,
    IsCountableElemSubmodel V N (heredCardLtIn V θ) ∧ x ∈ N ∧ ∃ T ∈ 𝒯, T.Mem N ∧ T.Good N

/-- **Fatou's lemma for a system of tests.** For each quadruple sequence in `N`, given as a sequence
of double sequences indexed by pairs `(i, l)`, and for almost all `i`, there are infinitely many `l`
such that the first `c` rows are free from `i` on. -/
def FatouAt (T : TestSystem.{u}) (N : ZFSet.{u}) : Prop :=
  ∀ h ∈ N, ∀ c : ℕ, IsFunction h →
    (∀ i l : ℕ, T.Double (apply h (ZFSet.pair (zfNat i) (zfNat l)))) →
    ∃ k : ℕ, ∀ i ≥ k, ∀ j : ℕ, ∃ l ≥ j, ∀ e < c,
      T.Free (apply h (ZFSet.pair (zfNat i) (zfNat l))) e i

end TopologyByExample.Forcing.RandomGuess
