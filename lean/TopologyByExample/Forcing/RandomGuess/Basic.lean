/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Tests

/-!
# Systems of tests which are avoided almost always and caught infinitely often

A system of tests consists of two sets `A` and `B` with notions of smallness, a set of bad members
of `A`, and a set of hits in `B`. A countable set `N` is good for it if, for each double sequence in
`N` of members of `A` whose `m`-th terms are small of order `m`, almost all rows are free of bad
terms from the diagonal on, and if each sequence in `N` of members of `B` whose `n`-th term is
small of order `n` contains infinitely many hits. Moreover `N` contains exactly a given part of a
given set `X`, so that the hits can be chosen with regard to the other members of `X`.

For example, let `A` consist of the clopen subsets of the Cantor space, small of order `m` if their
measure is at most `2⁻ᵐ`, and bad if they contain a given point `y`. If `y` is random over `N` then
the first condition holds.

We define what it means that a poset preserves this property together with the avoidance of bad
values by finitely many interpreted names.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel

/-- Two sets of tests with their notions of smallness, the bad tests in the first set and the hits
in the second set. -/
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
  func : ZFSet.IsFunc (ZFSet.prod ZFSet.omega ZFSet.omega) T.A g
  small : ∀ i m : ℕ, ZFSet.pair (zfNat m) (apply g (ZFSet.pair (zfNat i) (zfNat m))) ∈ T.W

/-- A sequence in `B` whose `n`-th term is small of order `n`. -/
structure Single (t : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc ZFSet.omega T.B t
  small : ∀ n : ℕ, ZFSet.pair (zfNat n) (apply t (zfNat n)) ∈ T.U

/-- The value of the row `i` at `m` is not bad for any `m ≥ k`. -/
def Free (g : ZFSet.{u}) (i k : ℕ) : Prop :=
  ∀ m ≥ k, apply g (ZFSet.pair (zfNat i) (zfNat m)) ∉ T.bad

/-- Double sequences in `N` avoid the bad tests, sequences in `N` are caught infinitely often, and
the trace of `N` on `X` is the given one. -/
structure Good (N : ZFSet.{u}) : Prop where
  avoid : ∀ g ∈ N, T.Double g → ∃ k : ℕ, ∀ i ≥ k, T.Free g i i
  catch_ : ∀ t ∈ N, T.Single t → ∀ k : ℕ, ∃ n ≥ k, apply t (zfNat n) ∈ T.hit
  trace : ∀ x ∈ T.X, x ∈ N ↔ x ∈ T.K

variable {T}

/-- **Selection.** Finitely many double sequences are avoided and a sequence is caught at the same
index. -/
theorem Good.select (h : T.Good N) {c : ℕ} {g : ℕ → ZFSet.{u}} (hg : ∀ e < c, g e ∈ N)
    (hd : ∀ e < c, T.Double (g e)) {t : ZFSet.{u}} (ht : t ∈ N) (hs : T.Single t) (k : ℕ) :
    ∃ i ≥ k, apply t (zfNat i) ∈ T.hit ∧ ∀ e < c, T.Free (g e) i i := by
  have hk : ∃ l : ℕ, ∀ e < c, ∀ i ≥ l, T.Free (g e) i i := by
    clear ht hs k
    induction c with
    | zero => exact ⟨0, fun _ h ↦ by omega⟩
    | succ c ih =>
      obtain ⟨l, hl⟩ := ih (fun e he ↦ hg e (by omega)) (fun e he ↦ hd e (by omega))
      obtain ⟨m, hm⟩ := h.avoid _ (hg c (by omega)) (hd c (by omega))
      refine ⟨max l m, fun e he i hi ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp he with he | rfl
      · exact hl e he i (le_trans (le_max_left _ _) hi)
      · exact hm i (le_trans (le_max_right _ _) hi)
  obtain ⟨l, hl⟩ := hk
  obtain ⟨i, hi, hit⟩ := h.catch_ t ht hs (max k l)
  exact ⟨i, le_trans (le_max_left _ _) hi, hit,
    fun e he ↦ hl e he i (le_trans (le_max_right _ _) hi)⟩

/-- An interpretation which agrees with a row that is free from `k` on up to its index, and is
free from its index on, is free from `k` on. -/
theorem Free.of_agree {g g' : ZFSet.{u}} {i j k : ℕ} (h : T.Free g j k) (h' : T.Free g' i i)
    (ha : ∀ m < i, apply g' (ZFSet.pair (zfNat i) (zfNat m)) =
      apply g (ZFSet.pair (zfNat j) (zfNat m))) : T.Free g' i k := fun m hm ↦ by
  rcases Nat.lt_or_ge m i with hi | hi
  · exact ha m hi ▸ h m hm
  · exact h' m hi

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

end TestSystem

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : TestSystem.{u}} {Q : ForcingPoset V}

/-- The set `D` of triples `(p, ((e, m), a))` is a table of names of a double sequence: `p` decides
that the value at `(e, m)` is `a`. -/
structure NameTable (T : TestSystem.{u}) (Q : ForcingPoset V) (D : ZFSet.{u}) : Prop where
  sub : D ⊆ ZFSet.prod Q.P (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) T.A)
  down : ∀ {p q x}, Q.Le q p → ZFSet.pair p x ∈ D → ZFSet.pair q x ∈ D
  unique : ∀ {p x a b}, ZFSet.pair p (ZFSet.pair x a) ∈ D → ZFSet.pair p (ZFSet.pair x b) ∈ D →
    a = b
  small : ∀ {p a} {e m : ℕ}, ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ D →
    ZFSet.pair (zfNat m) a ∈ T.W
  dense : ∀ p ∈ Q.P, ∀ e m : ℕ, ∃ q a, Q.Le q p ∧
    ZFSet.pair q (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ D

/-- The sequence `r` of conditions below its first term interprets the first `c` rows of the table
`D` as those of `g`: its `i`-th condition decides the values with second index less than `i`. -/
structure Interprets (T : TestSystem.{u}) (Q : ForcingPoset V) (D : ZFSet.{u}) (c : ℕ)
    (r g : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc ZFSet.omega Q.P r
  below : ∀ i : ℕ, Q.Le (apply r (zfNat i)) (apply r (zfNat 0))
  double : T.Double g
  decides : ∀ i : ℕ, ∀ e < c, ∀ m < i, ZFSet.pair (apply r (zfNat i))
    (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m))
      (apply g (ZFSet.pair (zfNat e) (zfNat m)))) ∈ D

/-- Below `q` the extension of `N` is forced to be good, and the first `c` names avoid the bad tests
from the given thresholds on. -/
def KeepsAt (M : CTM.{u}) (T : TestSystem.{u}) (Q : ForcingPoset M.carrier) (N D : ZFSet.{u})
    (c : ℕ) (n : ℕ → ℕ) (q : ZFSet.{u}) : Prop :=
  ∀ G, IsGeneric Q G → q ∈ G → T.Good (genericSubmodel Q N G) ∧
    ∀ e < c, ∀ m ≥ n e, ∀ p ∈ G, ∀ a,
      ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ D → a ∉ T.bad

/-- **The one-step property.** Let `N` be a good countable elementary submodel which contains the
parameter `z`, a table of names and a sequence `r` interpreting its first `c` rows. If the
interpretation avoids the bad tests from certain thresholds on, then some generic condition below
the first condition of `r` keeps the submodel good, and forces that the named sequences avoid the
bad tests from the same thresholds on. -/
def OneStep (M : CTM.{u}) (T : TestSystem.{u}) (Q : ForcingPoset M.carrier) (z : ZFSet.{u}) :
    Prop :=
  ∀ {θ N D r g : ZFSet.{u}} {c : ℕ} {n : ℕ → ℕ}, θ ∈ M.carrier →
    IsRegularCardinalIn M.carrier θ → aleph1In M.carrier ∈ θ →
    powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ →
    IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ) →
    Q.P ∈ N → Q.le ∈ N → z ∈ N → T.Mem N → T.Good N → D ∈ N → NameTable T Q D → r ∈ N → g ∈ N →
    Interprets T Q D c r g → (∀ e < c, T.Free g e (n e)) →
    ∃ q, Q.Le q (apply r (zfNat 0)) ∧ IsNGenericIn M.carrier Q N q ∧ KeepsAt M T Q N D c n q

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
