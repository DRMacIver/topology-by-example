/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ProjectAttempts
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ProjectPerfect
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.CreatureQSet.Fusion
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.FiniteNorm.Decide
import TopologyByExample.Forcing.Sequence.Finite
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Branches from a smaller model which contains a code

A countable good set of attempts of a model `V` has a code, which is a set of tuples of natural
numbers. Every set `x` of natural numbers in `V` then gives a branch in `V`. The values of its fresh
entries belong to every model which contains the code and `x`. Conversely `x` can be computed from
the code and any one of these values by a fixed definable function. In particular the values do not
belong to a model which contains the code, but not `x`. No genericity is assumed.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project

open Forcing Forcing.TransitiveModel Forcing.FSFrame Forcing.FilterMiller TrivialAutomorphisms

/-- Tuples of five natural numbers. -/
def tuples : ZFSet.{u} := ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega
  (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega)))

/-- A tuple of five members. -/
def tup (a b c d e : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair a (ZFSet.pair b (ZFSet.pair c (ZFSet.pair d e)))

theorem tup_mem {a b c d e : ZFSet.{u}} : tup a b c d e ∈ tuples ↔ a ∈ ZFSet.omega ∧
    b ∈ ZFSet.omega ∧ c ∈ ZFSet.omega ∧ d ∈ ZFSet.omega ∧ e ∈ ZFSet.omega := by
  simp only [tup, tuples, ZFSet.pair_mem_prod]

/-- The value of an entry along a sequence of attempts. -/
def valueAlong {V : Set ZFSet.{u}} [TransitiveModel V] (A : Attempts V) (t j : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega, A.Ev (apply t n) j p) (ZFSet.prod ZFSet.omega (zfNat 2))

/-- The relations between natural numbers given by a set of tuples. -/
def layout (z : ZFSet.{u}) : Layout where
  le := {p | tup (zfNat 0) (en p.1) (en p.2) (zfNat 0) (zfNat 0) ∈ z}
  req := {p | tup (zfNat 1) (en p.1) (en p.2) (zfNat 0) (zfNat 0) ∈ z}
  fresh := {p | tup (zfNat 2) (en p.1) (en p.2) (zfNat 0) (zfNat 0) ∈ z}
  ev := {p | tup (zfNat 3) (en p.1) (en p.2.1) (en p.2.2.1) (en p.2.2.2) ∈ z}

/-- The graph of a real as a set of pairs of natural numbers. -/
def digits (y : ZFSet.{u}) : Set (ℕ × ℕ) := {p | ZFSet.pair (en p.1) (en p.2) ∈ y}

/-- The set `x` is computed from the code `z` and the real `y`, with finitely many numbers as
further arguments. -/
def Recovers (z y : ZFSet.{u}) (x : Set ℕ) : Prop :=
  ∃ j k a F, (layout z).recover (digits y) j k a F = x

/-- The real `y` belongs to each submodel which contains `z` and `x`, and `x` is computed from `z`
and `y`. -/
structure New (V : Set ZFSet.{u}) (z : ZFSet.{u}) (x : Set ℕ) (y : ZFSet.{u}) : Prop where
  mem : ∀ (N : Set ZFSet.{u}) [TransitiveModel N], N ⊆ V → z ∈ N → Real N x → y ∈ N
  recovers : Recovers z y x

section Recovers

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The relations are definable from the set of tuples. -/
theorem layout_in {z : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hz : DefTerm N z) :
    Layout.In N fun ρ ↦ layout (z ρ) := by
  have hn (n : ℕ) : zfNat.{u} n ∈ N := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  have h0 := hn 0
  have h1 := hn 1
  have h2 := hn 2
  have h3 := hn 3
  have hz' := hz.shift
  have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  have hv' : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  have ha := DefTerm.en hv.fst
  have hb := DefTerm.en hv.snd
  have ha' := DefTerm.en hv'.fst
  have hb' := DefTerm.en hv'.snd.fst
  have hc' := DefTerm.en hv'.snd.snd.fst
  have hd' := DefTerm.en hv'.snd.snd.snd
  constructor <;> refine .setOf ?_ <;> unfold tup
  exacts [by zfdef [ha, hb, hz'], by zfdef [ha, hb, hz'], by zfdef [ha, hb, hz'],
    by zfdef [ha', hb', hc', hd', hz']]

/-- **The computation is definable from the code and the real in every transitive model.** -/
theorem def_recovers : Definable3 N fun z y x ↦ Recovers z y (rd ℕ x) := by
  have hy : STerm N fun ρ : ℕ → ZFSet.{u} ↦ digits (ρ 5) := by
    have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    have h1 := DefTerm.en hv.fst
    have h2 := DefTerm.en hv.snd
    exact .setOf (by zfdef [h1, h2])
  have h1 : STerm N fun ρ : ℕ → ZFSet.{u} ↦ (layout (ρ 4)).recover (digits (ρ 5)) (de ℕ (ρ 3))
      (de ℕ (ρ 2)) (de ℕ (ρ 1)) (de (Finset ℕ) (ρ 0)) :=
    (layout_in (.var 4)).recover hy (.ofDef (.var 3)) (.ofDef (.var 2)) (.ofDef (.var 1))
      (.ofDef (.var 0))
  have h2 : STerm N fun ρ : ℕ → ZFSet.{u} ↦ rd ℕ (ρ 6) := .ofDef (.var 6)
  have h3 : DefinablePred N fun ρ : ℕ → ZFSet.{u} ↦ (layout (ρ 4)).recover (digits (ρ 5))
      (de ℕ (ρ 3)) (de ℕ (ρ 2)) (de ℕ (ρ 1)) (de (Finset ℕ) (ρ 0)) = rd ℕ (ρ 6) :=
    (DefinablePred.and (all_coded (.imp (Term.mem (.ofDef (.var 0)) h1.shift)
      (Term.mem (.ofDef (.var 0)) h2.shift))) (all_coded (.imp (Term.mem (.ofDef (.var 0)) h2.shift)
        (Term.mem (.ofDef (.var 0)) h1.shift)))).of_iff fun _ _ ↦
          Set.Subset.antisymm_iff.symm
  exact ex_coded (ex_coded (ex_coded (ex_coded h3)))

/-- A model which contains the code and the real contains the computed set. -/
theorem Recovers.real {z y : ZFSet.{u}} {x : Set ℕ} (h : Recovers z y x) (hz : z ∈ N)
    (hy : y ∈ N) : Real N x := by
  obtain ⟨j, k, a, F, rfl⟩ := h
  have h1 : Real N (digits y) := by
    have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    have h1 := DefTerm.en hv.fst
    have h2 := DefTerm.en hv.snd
    exact STerm.real (.setOf (by zfdef [h1, h2]))
  exact STerm.real ((layout_in (.const hz)).recover (.const h1) (.const j) (.const k) (.const a)
    (.const F))

end Recovers

/-- A decreasing sequence of attempts which meets every requirement. Values of fresh entries which
are reals satisfy the property in the second place. -/
structure Path {V : Set ZFSet.{u}} [TransitiveModel V] (A : Attempts V) (W : ZFSet.{u} → Prop)
    (S σ t : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc ZFSet.omega S t
  zero : apply t (zfNat 0) = σ
  anti : ∀ m n, m ≤ n → A.Le (apply t (zfNat n)) (apply t (zfNat m))
  meets : ∀ r ∈ ZFSet.omega, ∃ n, A.Req r (apply t (zfNat n))
  fresh : ∀ j ∈ ZFSet.omega, ∀ m, A.Fresh (apply t (zfNat m)) j →
    ZFSet.IsFunc ZFSet.omega (zfNat 2) (valueAlong A t j) → W (valueAlong A t j)

section Code

variable {V : Set ZFSet.{u}} [TransitiveModel V] (A : Attempts V) (e : ZFSet.{u})

/-- The properties recorded by the code. -/
def Recorded (w : ZFSet.{u}) : Prop :=
  (∃ a ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega, w = tup (zfNat 0) a b (zfNat 0) (zfNat 0) ∧
    A.Le (apply e a) (apply e b)) ∨
  (∃ n ∈ ZFSet.omega, ∃ a ∈ ZFSet.omega, w = tup (zfNat 1) n a (zfNat 0) (zfNat 0) ∧
    A.Req n (apply e a)) ∨
  (∃ a ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, w = tup (zfNat 2) a j (zfNat 0) (zfNat 0) ∧
    A.Fresh (apply e a) j) ∨
  ∃ a ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, ∃ c ∈ ZFSet.omega,
    w = tup (zfNat 3) a j n c ∧ A.Ev (apply e a) j (ZFSet.pair n c)

/-- The code of an enumerated set of attempts. -/
def code : ZFSet.{u} := ZFSet.sep (Recorded A e) tuples

theorem code_mem (he : e ∈ V) : code A e ∈ V := by
  have h0 := omega_mem (M := V)
  have hn (n : ℕ) : zfNat.{u} n ∈ V := TransitiveModel.trans h0 (zfNat_mem_omega n)
  have h1 := hn 0
  have h2 := hn 1
  have h3 := hn 2
  have h4 := hn 3
  refine sep_mem_of_definable ?_
    (prod_mem h0 (prod_mem h0 (prod_mem h0 (prod_mem h0 h0))))
  unfold Recorded tup
  zfdef [A.def_le, A.def_req, A.def_fresh, A.def_ev]

variable {A e} {S a b j n c : ZFSet.{u}}

theorem tup_inj {a b c d e a' b' c' d' e' : ZFSet.{u}} :
    tup a b c d e = tup a' b' c' d' e' ↔ a = a' ∧ b = b' ∧ c = c' ∧ d = d' ∧ e = e' := by
  simp only [tup, ZFSet.pair_inj]

theorem no {P : Prop} {m n : ℕ} (h : zfNat.{u} m = zfNat n) (hmn : m ≠ n := by decide) : P :=
  (hmn (zfNat_injective h)).elim

theorem code_le (ha : a ∈ ZFSet.omega) (hb : b ∈ ZFSet.omega) :
    tup (zfNat 0) a b (zfNat 0) (zfNat 0) ∈ code A e ↔ A.Le (apply e a) (apply e b) := by
  rw [code, ZFSet.mem_sep, and_iff_right (tup_mem.2 ⟨zfNat_mem_omega _, ha, hb, zfNat_mem_omega _,
    zfNat_mem_omega _⟩)]
  constructor
  · rintro (⟨a, -, b, -, h, h'⟩ | ⟨a, -, b, -, h, h'⟩ | ⟨a, -, b, -, h, h'⟩ |
      ⟨a, -, b, -, _, -, _, -, h, h'⟩) <;> obtain ⟨h0, rfl, rfl, h1, h2⟩ := tup_inj.1 h
    exacts [h', no h0, no h0, no h0]
  exact fun h ↦ Or.inl ⟨a, ha, b, hb, rfl, h⟩

theorem code_req (hn : n ∈ ZFSet.omega) (ha : a ∈ ZFSet.omega) :
    tup (zfNat 1) n a (zfNat 0) (zfNat 0) ∈ code A e ↔ A.Req n (apply e a) := by
  rw [code, ZFSet.mem_sep, and_iff_right (tup_mem.2 ⟨zfNat_mem_omega _, hn, ha, zfNat_mem_omega _,
    zfNat_mem_omega _⟩)]
  constructor
  · rintro (⟨a, -, b, -, h, h'⟩ | ⟨a, -, b, -, h, h'⟩ | ⟨a, -, b, -, h, h'⟩ |
      ⟨a, -, b, -, _, -, _, -, h, h'⟩) <;> obtain ⟨h0, rfl, rfl, h1, h2⟩ := tup_inj.1 h
    exacts [no h0, h',
      no h0, no h0]
  exact fun h ↦ Or.inr (Or.inl ⟨n, hn, a, ha, rfl, h⟩)

theorem code_fresh (ha : a ∈ ZFSet.omega) (hj : j ∈ ZFSet.omega) :
    tup (zfNat 2) a j (zfNat 0) (zfNat 0) ∈ code A e ↔ A.Fresh (apply e a) j := by
  rw [code, ZFSet.mem_sep, and_iff_right (tup_mem.2 ⟨zfNat_mem_omega _, ha, hj, zfNat_mem_omega _,
    zfNat_mem_omega _⟩)]
  constructor
  · rintro (⟨a, -, b, -, h, h'⟩ | ⟨a, -, b, -, h, h'⟩ | ⟨a, -, b, -, h, h'⟩ |
      ⟨a, -, b, -, _, -, _, -, h, h'⟩) <;> obtain ⟨h0, rfl, rfl, h1, h2⟩ := tup_inj.1 h
    exacts [no h0, no h0,
      h', no h0]
  exact fun h ↦ Or.inr (Or.inr (Or.inl ⟨a, ha, j, hj, rfl, h⟩))

theorem code_ev (ha : a ∈ ZFSet.omega) (hj : j ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hc : c ∈ ZFSet.omega) :
    tup (zfNat 3) a j n c ∈ code A e ↔ A.Ev (apply e a) j (ZFSet.pair n c) := by
  rw [code, ZFSet.mem_sep, and_iff_right (tup_mem.2 ⟨zfNat_mem_omega _, ha, hj, hn, hc⟩)]
  constructor
  · rintro (⟨a, -, b, -, h, h'⟩ | ⟨a, -, b, -, h, h'⟩ | ⟨a, -, b, -, h, h'⟩ |
      ⟨a, -, b, -, _, -, _, -, h, h'⟩) <;> obtain ⟨h0, rfl, rfl, h1, h2⟩ := tup_inj.1 h
    exacts [no h0, no h0, no h0, h1 ▸ h2 ▸ h']
  exact fun h ↦ Or.inr (Or.inr (Or.inr ⟨a, ha, j, hj, n, hn, c, hc, rfl, h⟩))

/-- The numbers of an enumeration as an order with requirements. -/
def scheme (A : Attempts V) (hrefl : ∀ a ∈ A.T, A.Le a a) (hST : S ⊆ A.T) (hg : A.Good S)
    (he : ∀ n ∈ ZFSet.omega, apply e n ∈ S) (hs : ∀ a ∈ S, ∃ n ∈ ZFSet.omega, apply e n = a) :
    Scheme :=
  have hw (n : ℕ) := zfNat_mem_omega.{u} n
  have hT (n : ℕ) : apply e (zfNat n) ∈ A.T := hST (he _ (hw n))
  have hn {a : ZFSet.{u}} (ha : a ∈ S) : ∃ n : ℕ, apply e (zfNat n) = a := by
    obtain ⟨n, hn, h⟩ := hs a ha
    obtain ⟨n, rfl⟩ := mem_omega_iff.1 hn
    exact ⟨n, h⟩
  { le := {p | A.Le (apply e (zfNat p.1)) (apply e (zfNat p.2))}
    req := {p | A.Req (zfNat p.1) (apply e (zfNat p.2))}
    fresh := {p | A.Fresh (apply e (zfNat p.1)) (zfNat p.2)}
    ev := {p | A.Ev (apply e (zfNat p.1)) (zfNat p.2.1)
      (ZFSet.pair (zfNat p.2.2.1) (zfNat p.2.2.2))}
    refl := fun a ↦ hrefl _ (hT a)
    trans := fun a b c ↦ A.trans _ (hT a) _ (hT b) _ (hT c)
    fresh_mono := fun a b j ↦ A.fresh_mono _ (hw j) _ (hT a) _ (hT b)
    ev_mono := fun a b p ↦ A.ev_mono _ (hw p.1) _ (hT a) _ (hT b) _
    meet := fun n a ↦ by
      obtain ⟨b, hb, h, h'⟩ := (hg _ (he _ (hw a))).1 _ (hw n)
      obtain ⟨b, rfl⟩ := hn hb
      exact ⟨b, h, h'⟩
    req_mono := fun n a b ↦ A.req_mono _ (hw n) _ (hT a) _ (hT b)
    split := fun a j h ↦ by
      obtain ⟨b, hb, c, hc, h, h', n, hk, d, hd, d', hd', hne, h3, h4⟩ :=
        (hg _ (he _ (hw a))).2 _ (hw j) h
      obtain ⟨b, rfl⟩ := hn hb
      obtain ⟨c, rfl⟩ := hn hc
      obtain ⟨n, rfl⟩ := mem_omega_iff.1 hk
      obtain ⟨d, h5, rfl⟩ := mem_zfNat_nat_iff.1 hd
      obtain ⟨d', h6, rfl⟩ := mem_zfNat_nat_iff.1 hd'
      exact ⟨b, c, h, h', n, d, d', h5, h6, fun h ↦ hne (h ▸ rfl), h3, h4⟩ }

end Code

/-- The order is read from the code. -/
theorem layout_code {V : Set ZFSet.{u}} [TransitiveModel V] {A : Attempts V} {S e : ZFSet.{u}}
    (hrefl : ∀ a ∈ A.T, A.Le a a) (hST : S ⊆ A.T) (hg : A.Good S)
    (he : ∀ n ∈ ZFSet.omega, apply e n ∈ S) (hs : ∀ a ∈ S, ∃ n ∈ ZFSet.omega, apply e n = a) :
    layout (code A e) = (scheme A hrefl hST hg he hs).toLayout := by
  have hw (n : ℕ) := zfNat_mem_omega.{u} n
  unfold layout scheme
  congr 1 <;> ext p
  exacts [code_le (hw p.1) (hw p.2), code_req (hw p.1) (hw p.2), code_fresh (hw p.1) (hw p.2),
    code_ev (hw p.1) (hw p.2.1) (hw p.2.2.1) (hw p.2.2.2)]

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A : Attempts V} {S σ : ZFSet.{u}}

/-- **A branch from a set of natural numbers.** -/
theorem exists_path (hrefl : ∀ a ∈ A.T, A.Le a a) (hS : S ∈ V) (hST : S ⊆ A.T)
    (hc : IsCountableIn V S) (hg : A.Good S) (hσ : σ ∈ S) :
    ∃ z ∈ V, z ⊆ tuples ∧ ∀ x : Set ℕ, Real V x → ∃ t ∈ V, Path A (New V z x) S σ t := by
  obtain ⟨e, he, hef, hes⟩ := CreatureQSet.exists_repeating hS hc hσ
  have hat (n) (hn : n ∈ ZFSet.omega) : apply e n ∈ S := apply_mem_codomain hef hn
  have heT (n) (hn : n ∈ ZFSet.omega) : apply e n ∈ A.T := hST (hat n hn)
  have hsurj (a) (ha : a ∈ S) : ∃ n ∈ ZFSet.omega, apply e n = a := by
    obtain ⟨k, _, hk⟩ := hes a ha 0
    exact ⟨_, zfNat_mem_omega k, apply_eq_of_mem (isFunction_of_isFunc hef) hk⟩
  refine ⟨code A e, code_mem A e he, ZFSet.sep_subset, fun x hx ↦ ?_⟩
  have h2 {c : ZFSet.{u}} (hc : c ∈ zfNat 2) : c ∈ ZFSet.omega :=
    isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hc
  have hw (n : ℕ) := zfNat_mem_omega.{u} n
  let C := scheme A hrefl hST hg hat hsurj
  have hC : layout (code A e) = C.toLayout := layout_code hrefl hST hg hat hsurj
  obtain ⟨s, hs, hsσ⟩ := hsurj σ hσ
  obtain ⟨s, rfl⟩ := mem_omega_iff.1 hs
  let τ := C.along s x
  let t := ZFSet.pairSep (fun n a ↦ de ℕ a = τ (de ℕ n)) ZFSet.omega ZFSet.omega
  have ht (N : Set ZFSet.{u}) [TransitiveModel N] (hz : code A e ∈ N) (hxN : Real N x) :
      t ∈ N := by
    have h3 : Term N fun ρ : ℕ → ZFSet.{u} ↦ (layout (code A e)).along s x (de ℕ (ρ 0)) :=
      (layout_in (.const hz)).along (.const s) (.const hxN) (.ofDef (.var 0))
    rw [hC] at h3
    have h4 : Definable2 N fun n a : ZFSet.{u} ↦ de ℕ a = τ (de ℕ n) :=
      Term.eq (.ofDef (.var 1)) h3
    exact pairSep_mem h4 omega_mem omega_mem
  have hta (n : ℕ) : apply t (zfNat n) = zfNat (τ n) := by
    refine apply_eq_of_mem ⟨fun z hz ↦ ?_, fun a b c hb hc ↦ ?_⟩
      (pair_mem_pairSep.2 ⟨hw n, hw _, ?_⟩)
    · obtain ⟨a, _, b, _, rfl, _⟩ := ZFSet.mem_pairSep.1 hz
      exact ⟨a, b, rfl⟩
    · obtain ⟨-, hb, hb'⟩ := pair_mem_pairSep.1 hb
      obtain ⟨-, hc, hc'⟩ := pair_mem_pairSep.1 hc
      exact (en_de hb).symm.trans ((congrArg en (hb'.trans hc'.symm)).trans (en_de hc))
    exact (de_en (τ n)).trans (congrArg τ (de_en n)).symm
  have htω (n) (hn : n ∈ ZFSet.omega) : apply t n ∈ ZFSet.omega := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.1 hn
    exact hta n ▸ hw _
  let r := ZFSet.pairSep (fun n a ↦ a = apply e (apply t n)) ZFSet.omega S
  have htV : t ∈ V := ht V (code_mem A e he) hx
  have hrV : r ∈ V := pairSep_mem (by zfdef) omega_mem hS
  have hrf : ZFSet.IsFunc ZFSet.omega S r := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ⟨_, pair_mem_pairSep.2 ⟨hn, hat _ (htω n hn), rfl⟩,
      fun s hs ↦ (pair_mem_pairSep.1 hs).2.2⟩⟩
    obtain ⟨n, hn, s, hs, rfl, _⟩ := ZFSet.mem_pairSep.1 hz
    exact ZFSet.pair_mem_prod.2 ⟨hn, hs⟩
  have hra (n) (hn : n ∈ ZFSet.omega) : apply r n = apply e (apply t n) :=
    apply_eq_of_mem (isFunction_of_isFunc hrf)
      (pair_mem_pairSep.2 ⟨hn, hat _ (htω n hn), rfl⟩)
  have hrn (n : ℕ) : apply r (zfNat n) = apply e (zfNat (τ n)) := by rw [hra _ (hw n), hta]
  refine ⟨r, hrV, hrf, ?_, fun m n h ↦ ?_, fun q hq ↦ ?_, fun j hj m hm hf ↦ ?_⟩
  · exact (hrn 0).trans hsσ
  · exact (hrn n).symm ▸ (hrn m).symm ▸ Scheme.along_anti (S := C) s x h
  · obtain ⟨q, rfl⟩ := mem_omega_iff.1 hq
    exact ⟨q + 1, (hrn _).symm ▸ (Scheme.along_step (S := C) s x q).2⟩
  rw [hrn] at hm
  obtain ⟨j, rfl⟩ := mem_omega_iff.1 hj
  have hval : valueAlong A r (zfNat j) = ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega,
      ∃ c ∈ ZFSet.omega, p = ZFSet.pair k c ∧ tup (zfNat 3) (apply t n) (zfNat j) k c ∈ code A e)
      (ZFSet.prod ZFSet.omega (zfNat 2)) := by
    ext p
    rw [valueAlong, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hp ↦ exists_congr fun n ↦ and_congr_right fun hn ↦ ?_
    obtain ⟨k, hk, c, hc, rfl⟩ := ZFSet.mem_prod.1 hp
    rw [hra n hn]
    constructor
    · exact fun h ↦ ⟨k, hk, c, h2 hc, rfl, (code_ev (htω n hn) hj hk (h2 hc)).2 h⟩
    rintro ⟨k', hk', c', hc', h, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 h
    exact (code_ev (htω n hn) hj hk' hc').1 h'
  constructor
  · intro N _ _ hzN hxN
    rw [hval]
    have h4 := omega_mem (M := N)
    have h3 : zfNat.{u} 2 ∈ N := TransitiveModel.trans h4 (hw 2)
    have h5 := TransitiveModel.trans h4 (hw 3)
    have h6 := TransitiveModel.trans h4 hj
    have h7 := ht N hzN hxN
    refine sep_mem_of_definable ?_ (prod_mem h4 h3)
    unfold tup
    zfdef
  have hmem (n d : ℕ) : (n, d) ∈ C.known s x j ↔
      ZFSet.pair (zfNat n) (zfNat d) ∈ valueAlong A r (zfNat j) := by
    rw [valueAlong, ZFSet.mem_sep, ZFSet.pair_mem_prod, zfNat_mem_iff, and_iff_right (hw n)]
    refine and_congr_right fun _ ↦ ⟨fun ⟨i, hi⟩ ↦ ⟨_, hw i, (hrn i).symm ▸ hi⟩, ?_⟩
    rintro ⟨i, hi, h⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.1 hi
    exact ⟨i, (hrn i ▸ h :)⟩
  obtain ⟨k, F, h⟩ := C.exists_recover (a := s) (m := m) (j := j) x hm
    ⟨fun n ↦ by
      obtain ⟨d, hd, -⟩ := hf.2 _ (hw n)
      obtain ⟨d, -, rfl⟩ := mem_zfNat_nat_iff.1 (ZFSet.pair_mem_prod.1 (hf.1 hd)).2
      exact ⟨d, (hmem n d).2 hd⟩,
    fun n d d' h h' ↦ zfNat_injective
      ((hf.2 _ (hw n)).unique ((hmem n d).1 h) ((hmem n d').1 h'))⟩
  have hY : digits (valueAlong A r (zfNat j)) = C.known s x j :=
    Set.ext fun p ↦ (hmem p.1 p.2).symm
  exact ⟨j, k, _, F, by rw [hC, hY]; exact h⟩

assert_standard_axioms exists_path

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project
