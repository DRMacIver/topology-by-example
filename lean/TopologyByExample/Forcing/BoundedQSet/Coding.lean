/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.AtTopBot.Basic
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Poset.Inclusion
public import TopologyByExample.Forcing.Sequence.Binary

/-!
# Coding a subset of a sparse almost disjoint family

Consider sets `B i` of natural numbers for `i < ω₁`, decreasing modulo finite sets and such that
for each function there are arbitrarily late cuts in one row `B i` whose next point exceeds the
function at the cut. In the rapid case all sufficiently late points of that row work as cuts.
Take infinite sets `A i`, almost
contained in `B i` and almost disjoint from the later `B j`. For `Y ⊆ ω₁` consider the finite
modifications of partial functions from `ω` to `2` whose domain is almost disjoint from some `B i`
and which on each `A i` are almost equal to `1` if `i ∈ Y` and to `0` otherwise. Forcing with
these functions makes the family `{A i : i ∈ Y}` relatively `F_σ` in the family of all `A i`.

The partial functions are represented by sets of finite binary sequences. A code `e` attaches a
sequence to each pair `(k, b)`, and a function is represented by the set of all sequences except
those attached to the pairs in its graph.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel

/-- The predicate holds for all but finitely many natural numbers. -/
def Ev (P : ZFSet.{u} → Prop) : Prop :=
  ∃ m ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, m ⊆ k → P k

/-- A predicate holds for almost all natural numbers in terms of the filter `atTop`. -/
theorem ev_iff {P : ZFSet.{u} → Prop} : Ev P ↔ ∀ᶠ k : ℕ in Filter.atTop, P (zfNat k) := by
  rw [Filter.eventually_atTop]
  constructor
  · rintro ⟨m, hm, h⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨m, fun k hk ↦ h _ (zfNat_mem_omega k) (zfNat_subset_iff.mpr hk)⟩
  · rintro ⟨m, h⟩
    refine ⟨_, zfNat_mem_omega m, fun k hk hmk ↦ ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact h k (zfNat_subset_iff.mp hmk)

/-- The function represented by `T` has the value `b` at `k`. -/
def Has (e T k b : ZFSet.{u}) : Prop :=
  ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair k (ZFSet.pair b s) ∈ e ∧ s ∉ T

/-- The function represented by `T` is not defined at `k`. -/
def Free (e T k : ZFSet.{u}) : Prop := ∀ b ∈ zfNat.{u} 2, ¬ Has e T k b

/-- The set `e` attaches different finite binary sequences to different pairs. -/
def IsCode (e : ZFSet.{u}) : Prop :=
  (∀ k ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ∃ s ∈ rndBinSeqs.{u},
    ZFSet.pair k (ZFSet.pair b s) ∈ e ∧ ∀ t ∈ rndBinSeqs.{u},
      ZFSet.pair k (ZFSet.pair b t) ∈ e → t = s) ∧
  ∀ k ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ∀ l ∈ ZFSet.omega.{u}, ∀ c ∈ zfNat.{u} 2,
    ∀ s ∈ rndBinSeqs.{u}, ZFSet.pair k (ZFSet.pair b s) ∈ e → ZFSet.pair l (ZFSet.pair c s) ∈ e →
      k = l ∧ b = c

/-- The frequency of gaps needed in the tower. -/
inductive GapDemand where
  /-- Every sufficiently late point of a suitable row works. -/
  | rapid
  /-- A suitable row has arbitrarily late cuts. -/
  | unbounded

/-- The point of the row following a cut `x` must exceed `g(x)`. -/
def GapDemand.gaps (d : GapDemand) (B i g : ZFSet.{u}) (w : ZFSet.{u} := ZFSet.omega) : Prop :=
  let good := fun x ↦ ∀ y ∈ w, ZFSet.pair i y ∈ B → x ∈ y →
    ∀ z ∈ w, ZFSet.pair x z ∈ g → z ∈ y
  match d with
  | .rapid => ∃ m ∈ w, ∀ x ∈ w, m ⊆ x → ZFSet.pair i x ∈ B → good x
  | .unbounded => ∀ m ∈ w, ∃ x ∈ w, m ⊆ x ∧ good x

/-- The rows of `B` form a tower with arbitrarily large gaps, and the rows of `A` lie in the
successive differences. -/
def IsTower (V : Set ZFSet.{u}) (I B A : ZFSet.{u}) (d : GapDemand := .rapid) : Prop :=
  (∀ i ∈ I, ∀ j ∈ i, Ev fun k ↦ ZFSet.pair i k ∈ B → ZFSet.pair j k ∈ B) ∧
  (∀ i ∈ I, Ev fun k ↦ ZFSet.pair i k ∈ A → ZFSet.pair i k ∈ B) ∧
  (∀ i ∈ I, ∀ j ∈ i, Ev fun k ↦ ZFSet.pair j k ∈ A → ZFSet.pair i k ∉ B) ∧
  (∀ i ∈ I, ∀ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, m ⊆ k ∧ ZFSet.pair i k ∈ A) ∧
  ∀ g ∈ V, ZFSet.IsFunc ZFSet.omega ZFSet.omega g → ∃ i ∈ I, d.gaps B i g

/-- Either gap condition suffices for finding a single late cut. -/
theorem IsTower.cuts {V : Set ZFSet.{u}} {I B A i g : ZFSet.{u}} {d : GapDemand}
    (h : IsTower V I B A d) (hi : i ∈ I) (hgap : d.gaps B i g) :
    GapDemand.unbounded.gaps B i g := by
  cases d with
  | unbounded => exact hgap
  | rapid =>
    intro m hm
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨k, hk⟩ := Filter.eventually_atTop.mp ((ev_iff.mp (h.2.1 i hi)).and
      (ev_iff.mp hgap))
    obtain ⟨x, hx, hmx, hxA⟩ := h.2.2.2.1 i hi _ (zfNat_mem_omega (max m k))
    obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
    have hmx := zfNat_subset_iff.mp hmx
    exact ⟨_, zfNat_mem_omega x, zfNat_subset_iff.mpr (by omega),
      (hk x (by omega)).2 ((hk x (by omega)).1 hxA)⟩

/-- A tower with either frequency of gaps has unbounded gaps. -/
theorem IsTower.unbounded {V : Set ZFSet.{u}} {I B A : ZFSet.{u}} {d : GapDemand}
    (h : IsTower V I B A d) : IsTower V I B A .unbounded := by
  refine ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, fun g hg hgf ↦ ?_⟩
  obtain ⟨i, hi, hgap⟩ := h.2.2.2.2 g hg hgf
  exact ⟨i, hi, h.cuts hi hgap⟩

/-- The set `T` represents a partial function which codes the predicate `y`. -/
def IsCoding (I B A e : ZFSet.{u}) (y : ZFSet.{u} → Prop) (T : ZFSet.{u}) : Prop :=
  T ⊆ rndBinSeqs.{u} ∧
  (∀ s ∈ rndBinSeqs.{u}, s ∉ T → ∃ k ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
    ZFSet.pair k (ZFSet.pair b s) ∈ e) ∧
  (∀ k ∈ ZFSet.omega.{u}, ¬(Has e T k ∅ ∧ Has e T k (zfNat 1))) ∧
  (∃ i ∈ I, Ev fun k ↦ ZFSet.pair i k ∈ B → Free e T k) ∧
  ∀ i ∈ I, Ev fun k ↦ ZFSet.pair i k ∈ A →
    (y i → ¬Has e T k ∅) ∧ (¬y i → ¬Has e T k (zfNat 1))

/-- The set representing the partial function whose graph is `h`. -/
def tree (e : ZFSet.{u}) (h : ZFSet.{u} → ZFSet.{u} → Prop) : ZFSet.{u} :=
  ZFSet.sep (fun s ↦ ¬∃ k ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
    ZFSet.pair k (ZFSet.pair b s) ∈ e ∧ h k b) rndBinSeqs.{u}

section Trees

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I B A e T S k b Y : ZFSet.{u}}
  {h : ZFSet.{u} → ZFSet.{u} → Prop} {y : ZFSet.{u} → Prop}

/-- The values of the function represented by a tree. -/
theorem has_tree (he : IsCode e) (hk : k ∈ ZFSet.omega) (hb : b ∈ zfNat.{u} 2) :
    Has e (tree e h) k b ↔ h k b := by
  constructor
  · rintro ⟨s, hs, hse, hn⟩
    have hn : ¬¬∃ k ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
        ZFSet.pair k (ZFSet.pair b s) ∈ e ∧ h k b := fun h' ↦ hn (ZFSet.mem_sep.mpr ⟨hs, h'⟩)
    obtain ⟨l, hl, c, hc, hle, hh⟩ := not_not.mp hn
    obtain ⟨rfl, rfl⟩ := he.2 k hk b hb l hl c hc s hs hse hle
    exact hh
  · intro hh
    obtain ⟨s, hs, hse, -⟩ := he.1 k hk b hb
    exact ⟨s, hs, hse, fun h' ↦ (ZFSet.mem_sep.mp h').2 ⟨k, hk, b, hb, hse, hh⟩⟩

/-- A definable partial function has a tree in the model. -/
theorem tree_mem (he : e ∈ V) (hh : Definable2 V h) : tree e h ∈ V := by
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  exact sep_mem_of_definable (by zfdef [hh]) rndBinSeqs_mem

/-- Smaller trees represent functions with more values. -/
theorem Has.mono (hST : S ⊆ T) (h : Has e T k b) : Has e S k b :=
  let ⟨s, hs, hse, hn⟩ := h
  ⟨s, hs, hse, fun h ↦ hn (hST h)⟩

/-- Smaller trees represent functions with larger domain. -/
theorem Free.mono (hST : S ⊆ T) (h : Free e S k) : Free e T k :=
  fun b hb hh ↦ h b hb (hh.mono hST)

/-- Inclusion of trees is extension of functions. -/
theorem subset_of_has (hS : S ⊆ rndBinSeqs) (hT : ∀ s ∈ rndBinSeqs.{u}, s ∉ T →
      ∃ k ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair k (ZFSet.pair b s) ∈ e)
    (he : IsCode e) (h : ∀ k ∈ ZFSet.omega, ∀ b ∈ zfNat.{u} 2, Has e T k b → Has e S k b) :
    S ⊆ T := by
  intro s hs
  by_contra hsT
  obtain ⟨k, hk, b, hb, hse⟩ := hT s (hS hs) hsT
  obtain ⟨t, ht, hte, htS⟩ := h k hk b hb ⟨s, hS hs, hse, hsT⟩
  obtain ⟨r, -, -, hr⟩ := he.1 k hk b hb
  exact htS ((hr t ht hte).trans (hr s (hS hs) hse).symm ▸ hs)

/-- The values of the function represented by a tree are definable. -/
theorem definable_has (he : e ∈ V) : Definable3 V (Has e) := by
  have hB := rndBinSeqs_mem (M := V)
  unfold Has
  zfdef

/-- The domain of the function represented by a tree is definable. -/
theorem definable_free (he : e ∈ V) : Definable2 V (Free e) := by
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have h := definable_has he
  unfold Free
  zfdef [h]

/-- Coding conditions are definable. -/
theorem definable_isCoding (hI : I ∈ V) (hB : B ∈ V) (hA : A ∈ V) (he : e ∈ V)
    (hy : Definable1 V y) : Definable1 V (IsCoding I B A e y) := by
  have hr := rndBinSeqs_mem (M := V)
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have h := definable_has he
  have h' := definable_free he
  unfold IsCoding Ev
  zfdef [h, h', hy]

end Trees

/-- The conditions: the set of all sequences, and the coding conditions if the rows form a tower. -/
def IsCond (V : Set ZFSet.{u}) (I B A e : ZFSet.{u}) (y : ZFSet.{u} → Prop) (T : ZFSet.{u})
    (d : GapDemand := .rapid) : Prop :=
  T = rndBinSeqs.{u} ∨ (IsCode e ∧ IsTower V I B A d) ∧ IsCoding I B A e y T

/-- The set of conditions. -/
def codeP (V : Set ZFSet.{u}) [TransitiveModel V] (I B A e Y : ZFSet.{u})
    (d : GapDemand := .rapid) : ZFSet.{u} :=
  ZFSet.sep (fun T ↦ IsCond V I B A e (· ∈ Y) T d) (powersetIn V rndBinSeqs.{u})

section Poset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I B A e Y S T : ZFSet.{u}}
  {d : GapDemand}

/-- The members of the set of conditions. -/
theorem mem_codeP : T ∈ codeP V I B A e Y d ↔ T ∈ V ∧ IsCond V I B A e (· ∈ Y) T d := by
  refine ZFSet.mem_sep.trans ⟨fun h ↦ ⟨((mem_powersetIn rndBinSeqs_mem).mp h.1).1, h.2⟩,
    fun h ↦ ⟨(mem_powersetIn rndBinSeqs_mem).mpr ⟨h.1, ?_⟩, h.2⟩⟩
  rcases h.2 with rfl | h
  · exact fun _ h ↦ h
  · exact h.2.1

/-- The set of conditions belongs to the model. -/
theorem codeP_mem (hI : I ∈ V) (hB : B ∈ V) (hA : A ∈ V) (he : e ∈ V) (hY : Y ∈ V)
    (d : GapDemand := .rapid) : codeP V I B A e Y d ∈ V := by
  have hr := rndBinSeqs_mem (M := V)
  have h := definable_isCoding (y := (· ∈ Y)) hI hB hA he (by zfdef)
  refine sep_mem_of_definable ?_ (powersetIn_mem hr)
  unfold IsCond
  zfdef [h]

/-- Conditions consist of finite binary sequences. -/
theorem codeP_subset (h : T ∈ codeP V I B A e Y d) : T ⊆ rndBinSeqs.{u} :=
  ((mem_powersetIn rndBinSeqs_mem).mp (ZFSet.mem_sep.mp h).1).2

/-- The forcing which codes the set `Y`. -/
def codePoset (V : Set ZFSet.{u}) [TransitiveModel V] (hI : I ∈ V) (hB : B ∈ V) (hA : A ∈ V)
    (he : e ∈ V) (hY : Y ∈ V) (d : GapDemand := .rapid) : ForcingPoset V :=
  .ofInclusion (codeP_mem hI hB hA he hY d) (mem_codeP.mpr ⟨rndBinSeqs_mem, .inl rfl⟩)
    fun _ ↦ codeP_subset

/-- The order of the coding forcing. -/
theorem codePoset_le {hI : I ∈ V} {hB : B ∈ V} {hA : A ∈ V} {he : e ∈ V} {hY : Y ∈ V}
    {s t : ZFSet.{u}} : (codePoset V hI hB hA he hY d).Le s t ↔
      s ∈ codeP V I B A e Y d ∧ t ∈ codeP V I B A e Y d ∧ s ⊆ t :=
  ForcingPoset.ofInclusion_le

end Poset

end TopologyByExample.Forcing.BoundedQSet
