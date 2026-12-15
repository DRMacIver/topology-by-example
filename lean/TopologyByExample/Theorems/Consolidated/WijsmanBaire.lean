/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Cofinality.Club
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.MetricSpace.PiNat

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.WijsmanBaire`

Consolidated from 5 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: WijsmanBaire/Baire.lean
section _Consolidated_001

/-!
# Two transfer lemmas for the Baire property

* `baireSpace_of_pi_embedding`: let `e : Z → T` be continuous with open range, and suppose that
  every nonempty open subset of `Z` contains a nonempty set of the form `e ⁻¹' W` with `W` open.
  If `T` is a Baire space, then so is `Z`.
* `baireSpace_of_forall_isOpenMap`: a space in which every point lies in the range of a
  continuous open map from a Baire space is a Baire space.

Both are standard elementary facts, proved here directly from the definition of a Baire space.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.WijsmanBaire

/-- Let `e : Z → T` be continuous with open range, such that every nonempty open subset of `Z`
contains a nonempty preimage `e ⁻¹' W` of an open set `W`. If `T` is a Baire space, so is `Z`. -/
theorem baireSpace_of_pi_embedding {Z T : Type*} [TopologicalSpace Z] [TopologicalSpace T]
    [BaireSpace T] (e : Z → T) (he : Continuous e) (hr : IsOpen (range e))
    (hpi : ∀ U : Set Z, IsOpen U → U.Nonempty →
      ∃ W : Set T, IsOpen W ∧ (e ⁻¹' W).Nonempty ∧ e ⁻¹' W ⊆ U) :
    BaireSpace Z := by
  refine ⟨fun G hGo hGd => ?_⟩
  -- the sets `H n` are open and dense in `T`
  let H : ℕ → Set T := fun n =>
    (⋃₀ {W : Set T | IsOpen W ∧ e ⁻¹' W ⊆ G n}) ∪ (closure (range e))ᶜ
  have hHo : ∀ n, IsOpen (H n) := fun n =>
    (isOpen_sUnion fun W (hW : IsOpen W ∧ e ⁻¹' W ⊆ G n) => hW.1).union
      isClosed_closure.isOpen_compl
  have hHd : ∀ n, Dense (H n) := by
    intro n
    rw [dense_iff_inter_open]
    intro V hVo ⟨v, hv⟩
    by_cases hvc : v ∈ closure (range e)
    · obtain ⟨_, hzV, z, rfl⟩ := mem_closure_iff.1 hvc V hVo hv
      have hUo : IsOpen (e ⁻¹' V ∩ G n) := (hVo.preimage he).inter (hGo n)
      obtain ⟨W, hWo, hWne, hWsub⟩ :=
        hpi _ hUo ((hGd n).inter_open_nonempty _ (hVo.preimage he) ⟨z, hzV⟩)
      obtain ⟨w, hw⟩ := hWne
      refine ⟨e w, (hWsub hw).1, Or.inl ⟨W ∩ V, ⟨hWo.inter hVo, ?_⟩, hw, (hWsub hw).1⟩⟩
      intro y hy
      exact (hWsub hy.1).2
    · exact ⟨v, hv, Or.inr hvc⟩
  have hD := dense_iInter_of_isOpen_nat hHo hHd
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨W, hWo, ⟨z, hz⟩, hWsub⟩ := hpi U hUo hUne
  obtain ⟨_, ⟨hbW, z', rfl⟩, hbH⟩ :=
    hD.inter_open_nonempty (W ∩ range e) (hWo.inter hr) ⟨e z, hz, z, rfl⟩
  refine ⟨z', hWsub hbW, mem_iInter.2 fun n => ?_⟩
  rcases mem_iInter.1 hbH n with h | h
  · obtain ⟨W', ⟨_, hW'⟩, hz'⟩ := h
    exact hW' hz'
  · exact absurd (subset_closure (mem_range_self z')) h

/-- A space is a Baire space if each of its points lies in the range of a continuous open map
from some Baire space. -/
theorem baireSpace_of_forall_isOpenMap {T : Type*} [TopologicalSpace T]
    (h : ∀ t : T, ∃ (Z : Type*) (_ : TopologicalSpace Z) (_ : BaireSpace Z) (g : Z → T),
      Continuous g ∧ IsOpenMap g ∧ t ∈ range g) :
    BaireSpace T := by
  refine ⟨fun G hGo hGd => ?_⟩
  rw [dense_iff_inter_open]
  intro V hVo ⟨t, ht⟩
  obtain ⟨Z, _, _, g, hgc, hgo, z, rfl⟩ := h t
  have hd : ∀ n, Dense (g ⁻¹' G n) := by
    intro n
    rw [dense_iff_inter_open]
    intro U hUo hUne
    obtain ⟨_, ⟨u, hu, rfl⟩, hG⟩ :=
      (hGd n).inter_open_nonempty _ (hgo U hUo) (hUne.image g)
    exact ⟨u, hu, hG⟩
  obtain ⟨w, hwV, hwG⟩ := (dense_iInter_of_isOpen_nat
    (fun n => (hGo n).preimage hgc) hd).inter_open_nonempty _ (hVo.preimage hgc) ⟨z, ht⟩
  exact ⟨g w, hwV, by simpa using hwG⟩

end TopologyByExample.OpenProblems.Solutions.WijsmanBaire

end
end _Consolidated_001

-- Source: WijsmanBaire/CTDefs.lean
section _Consolidated_002

/-!
# The Cao–Tomita space: definitions

We set up the space of J. Cao and A. H. Tomita, *Baire spaces, Tychonoff powers and the Vietoris
topology*, Proc. Amer. Math. Soc. 135 (2007), 1565–1573, Example 3.3 (read directly), over an
abstract well-ordered type `K` (playing the role of the cardinal `𝔠⁺`) and an abstract family
`A : (ℕ → ℕ) → Set K` of sets (playing the role of disjoint stationary sets).

A point of the space is a pair `(y, f)` with `y : ℕ → ℕ` and `f : ℕ → K`; we store it as one
sequence `p : ℕ → Letter K` of pairs, so that the ambient space `ℕ → Letter K` is a countable
power of a discrete space, with the cylinders of `PiNat` as a basis. Write `f*` for the least
element strictly above every `f n` (`IsStar f α` says that `α` is `f*`), and
`z ∈ I_y` (`ctI y z`) when `{k | z k ≥ k}` is finite and every `n` with `y n = z n` lies below
some `k` with `z k ≥ k` (this is the paper's condition
`max {n | y n = z n} ≤ max {n | z n ≥ n} < ω`). The space is
`X = {(y, f) | f* ∈ A z for some z ∈ I_y}`.

The paper takes `A z` inside the set of ordinals of countable cofinality. We only require that
each element of `A z` is `γ*` for some sequence `γ` (`StarSet`); this set also contains the
successor ordinals, which does not affect the arguments.

The main result proved here is the density of `X` in the ambient space (`exists_mem_cylinder`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.WijsmanBaire

/-- A letter: a pair of a natural number and an element of `K`, with the discrete topology. -/
@[ext]
structure Letter (K : Type*) where
  /-- The `ℕ`-coordinate. -/
  yv : ℕ
  /-- The `K`-coordinate. -/
  fv : K

instance (K : Type*) : TopologicalSpace (Letter K) := ⊥

instance (K : Type*) : DiscreteTopology (Letter K) := ⟨rfl⟩

/-- The ambient space `ℕ → Letter K`, i.e. `ℕ^ℕ × K^ℕ` with `ℕ` and `K` discrete. -/
abbrev Amb (K : Type*) := ℕ → Letter K

variable {K : Type*} [LinearOrder K]

/-- `IsStar f α`: `α` is the least element strictly above every `f n`. -/
def IsStar (f : ℕ → K) (α : K) : Prop :=
  (∀ n, f n < α) ∧ ∀ β < α, ∃ n, β ≤ f n

theorem IsStar.unique {f : ℕ → K} {α α' : K} (h : IsStar f α) (h' : IsStar f α') : α = α' := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · obtain ⟨n, hn⟩ := h'.2 α hlt
    exact (h.1 n).not_ge hn
  · obtain ⟨n, hn⟩ := h.2 α' hlt
    exact (h'.1 n).not_ge hn

/-- The set of elements of the form `γ*`. -/
def StarSet (K : Type*) [LinearOrder K] : Set K := {α | ∃ γ : ℕ → K, IsStar γ α}

/-- The relation `z ∈ I_y` of Cao and Tomita. -/
def ctI (y z : ℕ → ℕ) : Prop :=
  (∃ N, ∀ k, N ≤ k → z k < k) ∧ ∀ n, y n = z n → ∃ k, n ≤ k ∧ k ≤ z k

/-- The `ℕ`-part `y` of a point. -/
def yOf (p : Amb K) : ℕ → ℕ := fun n => (p n).yv

/-- The `K`-part `f` of a point. -/
def fOf (p : Amb K) : ℕ → K := fun n => (p n).fv

/-- The Cao–Tomita set `X = {(y, f) | f* ∈ A z for some z ∈ I_y}`. -/
def ctSet (A : (ℕ → ℕ) → Set K) : Set (Amb K) :=
  {p | ∃ z, ctI (yOf p) z ∧ ∃ α ∈ A z, IsStar (fOf p) α}

/-- For every `y` there is a bounded `z ∈ I_y` that never agrees with `y`. -/
theorem exists_ctI (y : ℕ → ℕ) : ∃ z, ctI y z := by
  refine ⟨fun n => if y n = 0 then 1 else 0, ⟨2, fun k hk => ?_⟩, fun n hn => ?_⟩
  · dsimp only
    split_ifs <;> omega
  · dsimp only at hn
    split_ifs at hn with h <;> omega

variable [NoMaxOrder K] [Nonempty K]

/-- A finite set of elements of `K` has a strict upper bound. -/
theorem exists_gt_of_finite {s : Set K} (hs : s.Finite) : ∃ b, ∀ a ∈ s, a < b := by
  rcases s.eq_empty_or_nonempty with rfl | hne
  · exact ⟨Classical.arbitrary K, by simp⟩
  · obtain ⟨b, hb⟩ := hs.bddAbove
    obtain ⟨c, hc⟩ := exists_gt b
    exact ⟨c, fun a ha => (hb ha).trans_lt hc⟩

/-- **Density.** If every `A z` is cofinal and consists of elements of the form `γ*`, every
cylinder of the ambient space meets `X`. -/
theorem exists_mem_cylinder {A : (ℕ → ℕ) → Set K} (hcof : ∀ z, IsCofinal (A z))
    (hstar : ∀ z, A z ⊆ StarSet K) (p : Amb K) (ℓ : ℕ) :
    ∃ x ∈ ctSet A, x ∈ PiNat.cylinder p ℓ := by
  let y : ℕ → ℕ := fun i => if i < ℓ then (p i).yv else 0
  obtain ⟨z, hz⟩ := exists_ctI y
  obtain ⟨b, hb⟩ := exists_gt_of_finite (s := (fun i => (p i).fv) '' Iio ℓ) ((finite_Iio ℓ).image _)
  obtain ⟨α, hαA, hbα⟩ := hcof z b
  obtain ⟨γ, hγ⟩ := hstar z hαA
  let f : ℕ → K := fun i => if i < ℓ then (p i).fv else γ (i - ℓ)
  refine ⟨fun i => ⟨y i, f i⟩, ⟨z, hz, α, hαA, fun i => ?_, fun β hβ => ?_⟩, fun i hi => ?_⟩
  · simp only [fOf, f]
    split_ifs with h
    · exact (hb _ ⟨i, h, rfl⟩).trans_le hbα
    · exact hγ.1 _
  · obtain ⟨n, hn⟩ := hγ.2 β hβ
    refine ⟨n + ℓ, ?_⟩
    simp only [fOf, f, show ¬ (n + ℓ < ℓ) by omega, ↓reduceIte, Nat.add_sub_cancel]
    exact hn
  · ext <;> simp [y, f, hi]

end TopologyByExample.OpenProblems.Solutions.WijsmanBaire

end
end _Consolidated_002

-- Source: WijsmanBaire/CTLemma32.lean
section _Consolidated_003

/-!
# The Fleissner–Kunen lemma for tuples

Let `K` be a well-order of regular uncountable cofinality whose initial segments are smaller than
its cofinality. Let `Ks` be a set of sequences `F : ℕ → (Fin m → K)` (equivalently, `m`-tuples
of sequences in `K`) which is closed in the product of discrete topologies, and let
`W = {α | ∃ F ∈ Ks, every coordinate sequence of F has f* = α}`. If `W` is stationary, then there
is a club `C` with `C ∩ StarSet K ⊆ W` (`exists_club_subset_W`).

This is Lemma 3.2 of J. Cao and A. H. Tomita, *Baire spaces, Tychonoff powers and the Vietoris
topology*, Proc. Amer. Math. Soc. 135 (2007), stated there without proof as an analogue of
Lemma 1 of W. G. Fleissner and K. Kunen, *Barely Baire spaces*, Fund. Math. 101 (1978), 229–240
(both read directly). The proof below is our reconstruction of the Fleissner–Kunen proof,
adapted to tuples: a finite prefix `P` is *good* if the set `W P` of values `α` attained by
members of `Ks` extending `P` is stationary. Given a good `P` and a bound `γ`, the
pressing-down lemma and the smallness of the initial segments give a good proper extension of
`P` with an entry `≥ γ` in each coordinate (`exists_good_ext`). The closure points `C` of the
resulting choice function form a club, and for `δ ∈ C` that is the supremum of an `ω`-sequence,
iterating the extensions along that sequence and using the closedness of `Ks` produces a member
of `Ks` all of whose coordinates have `f* = δ`.

Fleissner and Kunen state the conclusion for points of countable cofinality; the same argument
works for every element of the form `γ*`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal Order

namespace TopologyByExample.OpenProblems.Solutions.WijsmanBaire

universe u

variable {K : Type u} [LinearOrder K] {m : ℕ}

/-- `F` extends the finite prefix `P`. -/
def Ext (F : ℕ → Fin m → K) (P : List (Fin m → K)) : Prop :=
  ∀ i (h : i < P.length), F i = P[i]

/-- Every coordinate sequence of `F` has `f* = α`. -/
def StarAll (F : ℕ → Fin m → K) (α : K) : Prop :=
  ∀ j, IsStar (fun i => F i j) α

/-- The set of values `α` attained by members of `Ks` extending `P`. -/
def Wset (Ks : Set (ℕ → Fin m → K)) (P : List (Fin m → K)) : Set K :=
  {α | ∃ F ∈ Ks, Ext F P ∧ StarAll F α}

/-- `Ks` is closed in the product of discrete topologies. -/
def PrefixClosed (Ks : Set (ℕ → Fin m → K)) : Prop :=
  ∀ F, (∀ ℓ, ∃ G ∈ Ks, ∀ i < ℓ, G i = F i) → F ∈ Ks

/-- All entries of the prefix `P` are at most `ρ`. -/
def EntriesLe (P : List (Fin m → K)) (ρ : K) : Prop :=
  ∀ c ∈ P, ∀ j, c j ≤ ρ

/-- The prefix of length `ℓ` of `F`. -/
def pre (F : ℕ → Fin m → K) (ℓ : ℕ) : List (Fin m → K) := List.ofFn fun i : Fin ℓ => F i

omit [LinearOrder K] in
theorem length_pre (F : ℕ → Fin m → K) (ℓ : ℕ) : (pre F ℓ).length = ℓ := List.length_ofFn

omit [LinearOrder K] in
theorem getElem_pre (F : ℕ → Fin m → K) (ℓ i : ℕ) (h : i < (pre F ℓ).length) :
    (pre F ℓ)[i] = F i := by
  simp [pre]

omit [LinearOrder K] in
theorem ext_pre (F : ℕ → Fin m → K) (ℓ : ℕ) : Ext F (pre F ℓ) :=
  fun i h => (getElem_pre F ℓ i h).symm

/-- A finite set of elements below `δ`, together with `γ < δ`, has an upper bound below `δ`. -/
theorem exists_bound_lt (P : List (Fin m → K)) {γ δ : K} (hγ : γ < δ)
    (hP : ∀ c ∈ P, ∀ j, c j < δ) : ∃ ξ < δ, γ ≤ ξ ∧ EntriesLe P ξ := by
  induction P with
  | nil => exact ⟨γ, hγ, le_rfl, by simp [EntriesLe]⟩
  | cons c P ih =>
    obtain ⟨ξ, hξ, hγξ, hPξ⟩ := ih fun c' hc' j => hP c' (List.mem_cons_of_mem _ hc') j
    have hfin : (Set.range c).Finite := Set.finite_range c
    obtain ⟨ξ', hξ', hξξ', hcξ'⟩ : ∃ ξ' < δ, ξ ≤ ξ' ∧ ∀ j, c j ≤ ξ' := by
      induction m with
      | zero => exact ⟨ξ, hξ, le_rfl, fun j => j.elim0⟩
      | succ k _ =>
        obtain ⟨j₀, hj₀⟩ := Finite.exists_max c
        refine ⟨max ξ (c j₀), max_lt hξ (hP c (List.mem_cons_self) j₀), le_max_left _ _,
          fun j => (hj₀ j).trans (le_max_right _ _)⟩
    refine ⟨ξ', hξ', hγξ.trans hξξ', ?_⟩
    intro c' hc' j
    rcases List.mem_cons.1 hc' with rfl | hc'
    · exact hcξ' j
    · exact (hPξ c' hc' j).trans hξξ'

variable [WellFoundedLT K]

omit [WellFoundedLT K] in
/-- A family of fewer than `cof K` elements is bounded. -/
theorem exists_gt_of_mk_lt {ι : Type u} (g : ι → K) (h : #ι < cof K) : ∃ b, ∀ i, g i < b := by
  by_contra hne
  simp only [not_exists, not_forall, not_lt] at hne
  have hc : IsCofinal (range g) := fun a => by
    obtain ⟨i, hi⟩ := hne a
    exact ⟨g i, ⟨i, rfl⟩, hi⟩
  exact (cof_le hc).not_gt (mk_range_le.trans_lt h)

omit [WellFoundedLT K] in
/-- The prefixes with entries at most `ρ` are fewer than `cof K`. -/
theorem mk_entriesLe_lt (hK : ℵ₀ < cof K) (hsmall : ∀ ρ : K, #(Iic ρ) < cof K) (ρ : K) :
    #{P : List (Fin m → K) // EntriesLe P ρ} < cof K := by
  let φ : List (Fin m → Iic ρ) → List (Fin m → K) := List.map fun c j => (c j).val
  have hsub : {P : List (Fin m → K) | EntriesLe P ρ} ⊆ range φ := by
    intro P hP
    induction P with
    | nil => exact ⟨[], rfl⟩
    | cons c P ih =>
      obtain ⟨L, hL⟩ := ih fun c' hc' j => hP c' (List.mem_cons_of_mem _ hc') j
      exact ⟨(fun j => ⟨c j, hP c List.mem_cons_self j⟩) :: L, by simp [φ, ← hL]⟩
  have h1 : #{P : List (Fin m → K) // EntriesLe P ρ} ≤ #(List (Fin m → Iic ρ)) :=
    (mk_le_mk_of_subset hsub).trans mk_range_le
  refine h1.trans_lt ((mk_list_le_max _).trans_lt (max_lt hK ?_))
  rw [mk_arrow, lift_uzero, Cardinal.mk_fin, lift_natCast]
  rcases lt_or_ge #(Iic ρ) ℵ₀ with hlt | hge
  · exact (power_lt_aleph0 hlt (natCast_lt_aleph0 (n := m))).trans hK
  · exact (power_nat_le hge).trans_lt (hsmall ρ)

/-- A prefix is *good* if the set of values attained by members of `Ks` extending it is
stationary. -/
def Good (Ks : Set (ℕ → Fin m → K)) (P : List (Fin m → K)) : Prop := IsStationary (Wset Ks P)

variable [IsRegularCardinalOrder K] [NoMaxOrder K] [Nonempty K]

omit [Nonempty K] in
/-- **Extension step.** A good prefix has, for every `γ`, a good proper extension with an entry
`≥ γ` in each coordinate. -/
theorem exists_good_ext (hK : ℵ₀ < cof K) (hsmall : ∀ ρ : K, #(Iic ρ) < cof K)
    {Ks : Set (ℕ → Fin m → K)} {P : List (Fin m → K)} (hP : Good Ks P) (γ : K) :
    ∃ P' : List (Fin m → K), Good Ks P' ∧ P.length < P'.length ∧
      (∀ i (h : i < P.length), ∃ h' : i < P'.length, P'[i] = P[i]) ∧
      ∀ j, ∃ i, ∃ h : i < P'.length, γ ≤ P'[i] j := by
  have hK' : cof K ≠ ℵ₀ := hK.ne'
  let S := Wset Ks P ∩ Ioi γ
  have hS : IsStationary S := fun t ht => by
    obtain ⟨α, hαW, hαt, hαγ⟩ := hP (ht.inter_Ioi γ)
    exact ⟨α, ⟨hαW, hαγ⟩, hαt⟩
  choose! F hFK hFext hFstar using fun α (hα : α ∈ Wset Ks P) => hα
  choose! n hn using fun α (hα : α ∈ S) (j : Fin m) => (hFstar α hα.1 j).2 γ hα.2
  let ℓ : K → ℕ := fun α => P.length + 1 + Finset.univ.sup (n α)
  have hnℓ : ∀ α j, n α j < ℓ α := fun α j => by
    have := Finset.le_sup (f := n α) (Finset.mem_univ j)
    simp only [ℓ]; omega
  let t : K → List (Fin m → K) := fun α => pre (F α) (ℓ α)
  have hρ : ∀ α ∈ S, ∃ ρ < α, EntriesLe (t α) ρ := fun α hα =>
    (exists_bound_lt (t α) hα.2 fun c hc j => by
      obtain ⟨i, rfl⟩ := List.mem_ofFn.1 hc
      exact (hFstar α hα.1 j).1 i).imp fun _ h => ⟨h.1, h.2.2⟩
  choose! ρ hρlt hρle using hρ
  obtain ⟨ρ₀, hρ₀⟩ := exists_isStationary_preimage_singleton hK' hS hρlt
  have hcover : S ∩ ρ ⁻¹' {ρ₀} ⊆ ⋃ Q : {P : List (Fin m → K) // EntriesLe P ρ₀},
      (S ∩ ρ ⁻¹' {ρ₀}) ∩ {α | t α = Q.val} := by
    intro α hα
    have hle : EntriesLe (t α) ρ₀ := (show ρ α = ρ₀ from hα.2) ▸ hρle α hα.1
    exact mem_iUnion.2 ⟨⟨t α, hle⟩, hα, rfl⟩
  obtain ⟨⟨Q, _⟩, hQ⟩ := (isStationary_iUnion_iff hK'
    (by rw [lift_id, lift_id]; exact mk_entriesLe_lt hK hsmall ρ₀)).1 (hρ₀.mono hcover)
  obtain ⟨α, ⟨⟨hαS, -⟩, hαQ⟩⟩ := hQ.nonempty
  simp only [mem_ofPred_eq] at hαQ
  subst hαQ
  refine ⟨t α, hQ.mono ?_, ?_, ?_, fun j => ⟨n α j, by simp [t, length_pre, hnℓ], ?_⟩⟩
  · rintro β ⟨⟨hβS, -⟩, hβt⟩
    simp only [mem_ofPred_eq] at hβt
    exact ⟨F β, hFK β hβS.1, hβt ▸ ext_pre (F β) (ℓ β), hFstar β hβS.1⟩
  · simp only [t, length_pre, ℓ]; omega
  · intro i hi
    refine ⟨by simp only [t, length_pre, ℓ]; omega, ?_⟩
    rw [getElem_pre, hFext α hαS.1 i hi]
  · rw [getElem_pre]
    exact hn α hαS j

/-- **Fleissner–Kunen lemma for tuples** (Cao–Tomita, Lemma 3.2). -/
theorem exists_club_subset_W (hK : ℵ₀ < cof K) (hsmall : ∀ ρ : K, #(Iic ρ) < cof K)
    {Ks : Set (ℕ → Fin m → K)} (hcl : PrefixClosed Ks) (hW : IsStationary (Wset Ks [])) :
    ∃ C : Set K, IsClub C ∧ ∀ δ ∈ C, δ ∈ StarSet K → δ ∈ Wset Ks [] := by
  classical
  have hK' : cof K ≠ ℵ₀ := hK.ne'
  -- the choice function
  have hext := fun (P : List (Fin m → K)) (hP : Good Ks P) (γ : K) =>
    exists_good_ext hK hsmall hP γ
  let θ : List (Fin m → K) → K → List (Fin m → K) := fun P γ =>
    if hP : Good Ks P then (hext P hP γ).choose else P
  have hθ : ∀ P γ, Good Ks P → Good Ks (θ P γ) ∧ P.length < (θ P γ).length ∧
      (∀ i (h : i < P.length), ∃ h' : i < (θ P γ).length, (θ P γ)[i] = P[i]) ∧
      ∀ j, ∃ i, ∃ h : i < (θ P γ).length, γ ≤ (θ P γ)[i] j := by
    intro P γ hP
    have e : θ P γ = (hext P hP γ).choose := by simp only [θ, hP, ↓reduceDIte]
    rw [e]
    exact (hext P hP γ).choose_spec
  -- the bound function
  have hbound : ∀ ξ : K, ∃ b, ∀ P, EntriesLe P ξ → ∀ γ ≤ ξ, ∀ c ∈ θ P γ, ∀ j, c j < b := by
    intro ξ
    let ι := {P : List (Fin m → K) // EntriesLe P ξ} × Iic ξ
    have hι : #ι < cof K := by
      simp only [ι, mk_prod, lift_id]
      exact mul_lt_of_lt hK.le (mk_entriesLe_lt hK hsmall ξ) (hsmall ξ)
    have hfin : ∀ L : List (Fin m → K), ∃ b, ∀ c ∈ L, ∀ j, c j < b := fun L => by
      obtain ⟨b, hb⟩ := exists_gt_of_finite (s := ⋃ c ∈ L, range c)
        (L.finite_toSet.biUnion fun c _ => finite_range c)
      exact ⟨b, fun c hc j => hb _ (mem_iUnion₂.2 ⟨c, hc, j, rfl⟩)⟩
    choose bL hbL using hfin
    obtain ⟨b, hb⟩ := exists_gt_of_mk_lt (fun q : ι => bL (θ q.1.val q.2.val)) hι
    exact ⟨b, fun P hP γ hγ c hc j => (hbL _ c hc j).trans (hb (⟨P, hP⟩, ⟨γ, hγ⟩))⟩
  choose h hh using hbound
  let C : Set K := {δ | ∀ ξ < δ, δ ∈ Ici (h ξ)}
  refine ⟨C, IsClub.diag hK' fun ξ => isClub_Ici (h ξ), fun δ hδC ⟨γs, hγs⟩ => ?_⟩
  -- iterate the extensions along `γs`
  let Pk : ℕ → List (Fin m → K) := fun k => Nat.rec [] (fun k Q => θ Q (γs k)) k
  have hPk_succ : ∀ k, Pk (k + 1) = θ (Pk k) (γs k) := fun k => rfl
  have hinv : ∀ k, Good Ks (Pk k) ∧ k ≤ (Pk k).length ∧ ∀ c ∈ Pk k, ∀ j, c j < δ := by
    intro k
    induction k with
    | zero => exact ⟨hW, le_rfl, by simp [Pk]⟩
    | succ k ih =>
      obtain ⟨hg, hlen, hlt⟩ := ih
      obtain ⟨hg', hlen', -, -⟩ := hθ _ (γs k) hg
      obtain ⟨ξ, hξδ, hγξ, hPξ⟩ := exists_bound_lt (Pk k) (hγs.1 k) hlt
      refine ⟨hPk_succ k ▸ hg', by rw [hPk_succ]; omega, fun c hc j => ?_⟩
      rw [hPk_succ] at hc
      exact (hh ξ (Pk k) hPξ (γs k) hγξ c hc j).trans_le (hδC ξ hξδ)
  have hcons : ∀ k k', k ≤ k' → ∀ i (hi : i < (Pk k).length),
      ∃ hi' : i < (Pk k').length, (Pk k')[i] = (Pk k)[i] := by
    intro k k' hkk'
    induction hkk' with
    | refl => exact fun i hi => ⟨hi, rfl⟩
    | step _ ih =>
      intro i hi
      obtain ⟨hi', heq⟩ := ih i hi
      obtain ⟨-, -, hagree, -⟩ := hθ _ (γs _) (hinv _).1
      obtain ⟨hi'', heq'⟩ := hagree i hi'
      exact ⟨hPk_succ _ ▸ hi'', by simp only [hPk_succ]; rw [heq', heq]⟩
  have hlen : ∀ i, i < (Pk (i + 1)).length := fun i => by have := (hinv (i + 1)).2.1; omega
  let F : ℕ → Fin m → K := fun i => (Pk (i + 1))[i]'(hlen i)
  have hF : ∀ k, Ext F (Pk k) := by
    intro k i hi
    rcases le_total k (i + 1) with hk | hk
    · obtain ⟨_, heq⟩ := hcons k (i + 1) hk i hi
      exact heq
    · obtain ⟨_, heq⟩ := hcons (i + 1) k hk i (hlen i)
      exact heq.symm
  refine ⟨F, hcl F fun ℓ => ?_, fun i h => absurd h (Nat.not_lt_zero _), fun j => ⟨fun i => ?_,
    fun β hβ => ?_⟩⟩
  · obtain ⟨_, G, hGK, hGext, -⟩ := (hinv ℓ).1.nonempty
    refine ⟨G, hGK, fun i hi => ?_⟩
    have hi' : i < (Pk ℓ).length := hi.trans_le (hinv ℓ).2.1
    rw [hGext i hi', hF ℓ i hi']
  · exact (hinv (i + 1)).2.2 _ (List.getElem_mem _) j
  · obtain ⟨k, hk⟩ := hγs.2 β hβ
    obtain ⟨-, -, -, hent⟩ := hθ _ (γs k) (hinv k).1
    obtain ⟨i, hi, hγi⟩ := hent j
    refine ⟨i, hk.trans ?_⟩
    have hi' : i < (Pk (k + 1)).length := hi
    have e := hF (k + 1) i hi'
    have hγi' : γs k ≤ (Pk (k + 1))[i] j := hγi
    rw [← e] at hγi'
    exact hγi'

end TopologyByExample.OpenProblems.Solutions.WijsmanBaire

end
end _Consolidated_003

-- Source: WijsmanBaire/CTPowers.lean
section _Consolidated_004

/-!
# The finite powers of the Cao–Tomita space are Baire

Let `X = ctSet A` be the Cao–Tomita space (see `CTDefs.lean`) over a well-order `K` of regular
cofinality `> 𝔠` whose initial segments are smaller than its cofinality, where every `A z` is
stationary and consists of elements of the form `γ*`. We show that `Fin m → X` is a Baire space
for every `m` (`baireSpace_pow_ctSet`).

This is Claim 3.3.1 of J. Cao and A. H. Tomita, *Baire spaces, Tychonoff powers and the Vietoris
topology*, Proc. Amer. Math. Soc. 135 (2007), Example 3.3 (read directly), whose proof we
follow; the paper only sketches the first step (stationarity of `W`), which we write out.

We store an `m`-tuple of points of the ambient space `ℕ → Letter K` as one sequence of columns
`P : ℕ → (Fin m → Letter K)`. Given dense open sets `O i` and a nonempty open set `V` of this
space:
1. the set `W` of `α` such that some `P ∈ V ∩ ⋂ O i` has `f* = α` in every coordinate is
   stationary (`isStationary_W`): given a club, we build nested cylinders alternately refining
   into the `O i` and appending a common element of the club above all earlier entries;
2. `W` is covered by `𝔠` sets `W_{y,h}`, so one of them is stationary, and the Fleissner–Kunen
   lemma (`exists_club_subset_W`) gives a club `C` with `C ∩ StarSet K ⊆ W_{y,h}`;
3. choosing `ŷ` that differs from every `y_j` everywhere and is bounded by `m`, we have
   `ŷ ∈ I_{y_j}` for all `j`, and an element of `A ŷ ∩ C` gives a point of `X ^ m` in
   `V ∩ ⋂ O i`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal Order Topology PiNat

namespace TopologyByExample.OpenProblems.Solutions.WijsmanBaire

universe u

/-- A space is Baire if it embeds with dense range in a space `T` such that the range meets
`V ∩ ⋂ O i` for all dense open `O i` and nonempty open `V` of `T`. -/
theorem baireSpace_of_isInducing {Z T : Type*} [TopologicalSpace Z] [TopologicalSpace T]
    {e : Z → T} (he : IsInducing e) (hd : ∀ V : Set T, IsOpen V → V.Nonempty →
      (V ∩ range e).Nonempty)
    (hcrit : ∀ O : ℕ → Set T, (∀ i, IsOpen (O i)) → (∀ i, Dense (O i)) →
      ∀ V : Set T, IsOpen V → V.Nonempty → ∃ z, e z ∈ V ∩ ⋂ i, O i) :
    BaireSpace Z := by
  refine ⟨fun G hGo hGd => ?_⟩
  choose O hO hOG using fun i => he.isOpen_iff.1 (hGo i)
  have hOd : ∀ i, Dense (O i) := by
    intro i
    rw [dense_iff_inter_open]
    intro V hV hVne
    obtain ⟨_, hzV, z, rfl⟩ := hd V hV hVne
    obtain ⟨z', hz'V, hz'G⟩ :=
      (hGd i).inter_open_nonempty _ (hV.preimage he.continuous) ⟨z, hzV⟩
    exact ⟨e z', hz'V, by rw [← hOG i] at hz'G; exact hz'G⟩
  rw [dense_iff_inter_open]
  intro U hU ⟨z₀, hz₀⟩
  obtain ⟨V, hV, rfl⟩ := he.isOpen_iff.1 hU
  obtain ⟨z, hzV, hzO⟩ := hcrit O hO hOd V hV ⟨e z₀, hz₀⟩
  refine ⟨z, hzV, mem_iInter.2 fun i => ?_⟩
  rw [← hOG i]
  exact mem_iInter.1 hzO i

/-- If `f` takes the value `c k` at a position `L k ≥ k`, all earlier values being below `c k`,
then `f* = sup c`. -/
theorem isStar_of_records {K : Type*} [LinearOrder K] {f : ℕ → K} {L : ℕ → ℕ}
    (hL : ∀ k, k ≤ L k) {c : ℕ → K} (hval : ∀ k, f (L k) = c k)
    (hlt : ∀ k, ∀ i < L k, f i < c k) {α : K} (hα : IsLUB (range c) α) : IsStar f α := by
  refine ⟨fun i => (hlt (i + 1) i (by have := hL (i + 1); omega)).trans_le
    (hα.1 ⟨i + 1, rfl⟩), fun β hβ => ?_⟩
  by_contra hne
  simp only [not_exists, not_le] at hne
  refine (hα.2 fun _ ⟨k, hk⟩ => ?_).not_gt hβ
  rw [← hk, ← hval k]
  exact (hne _).le

variable {K : Type u} [LinearOrder K] {A : (ℕ → ℕ) → Set K} {m : ℕ}

/-- A column: an `m`-tuple of letters. -/
abbrev Col (K : Type u) (m : ℕ) := Fin m → Letter K

/-- The `K`-part of a sequence of columns. -/
def kpart (P : ℕ → Col K m) : ℕ → Fin m → K := fun i j => (P i j).fv

/-- The `ℕ`-part of a sequence of columns. -/
def ypart (P : ℕ → Col K m) : ℕ → Fin m → ℕ := fun i j => (P i j).yv

/-- The sequence of columns with given `ℕ`- and `K`-parts. -/
def join (y : ℕ → Fin m → ℕ) (F : ℕ → Fin m → K) : ℕ → Col K m := fun i j => ⟨y i j, F i j⟩

/-- The `j`-th coordinate point of a sequence of columns. -/
def column (P : ℕ → Col K m) (j : Fin m) : Amb K := fun i => P i j

/-- The embedding of `X ^ m` into the space of sequences of columns. -/
def powEmb (A : (ℕ → ℕ) → Set K) (m : ℕ) (q : Fin m → ctSet A) : ℕ → Col K m :=
  fun i j => (q j).val i

theorem isInducing_powEmb : IsInducing (powEmb A m) := by
  let sw : (Fin m → Amb K) ≃ₜ (ℕ → Col K m) :=
    { toEquiv := Equiv.piComm _
      continuous_toFun := continuous_pi fun i => continuous_pi fun j =>
        (continuous_apply i).comp (continuous_apply j)
      continuous_invFun := continuous_pi fun j => continuous_pi fun i =>
        (continuous_apply j).comp (continuous_apply i) }
  exact sw.isInducing.comp (IsInducing.piMap fun _ => IsInducing.subtypeVal)

variable [NoMaxOrder K] [Nonempty K]

/-- The range of `powEmb` meets every cylinder. -/
theorem exists_powEmb_mem_cylinder (hcof : ∀ z, IsCofinal (A z))
    (hstar : ∀ z, A z ⊆ StarSet K) (P : ℕ → Col K m) (ℓ : ℕ) :
    ∃ q : Fin m → ctSet A, powEmb A m q ∈ cylinder P ℓ := by
  choose x hx hxc using fun j => exists_mem_cylinder hcof hstar (column P j) ℓ
  exact ⟨fun j => ⟨x j, hx j⟩, fun i hi => funext fun j => hxc j i hi⟩

theorem dense_range_powEmb (hcof : ∀ z, IsCofinal (A z)) (hstar : ∀ z, A z ⊆ StarSet K)
    (V : Set (ℕ → Col K m)) (hV : IsOpen V) (hVne : V.Nonempty) :
    (V ∩ range (powEmb A m)).Nonempty := by
  obtain ⟨P, hP⟩ := hVne
  obtain ⟨_, ⟨Q, ℓ, rfl⟩, hPc, hcV⟩ :=
    (isTopologicalBasis_cylinders _).exists_subset_of_mem_open hP hV
  rw [← mem_cylinder_iff_eq.1 hPc] at hcV
  obtain ⟨q, hq⟩ := exists_powEmb_mem_cylinder hcof hstar P ℓ
  exact ⟨_, hcV hq, q, rfl⟩

variable [WellFoundedLT K]

omit [NoMaxOrder K] [Nonempty K] in
/-- A bounded set in a well-order has a least upper bound. -/
theorem exists_isLUB_of_bddAbove {s : Set K} (h : BddAbove s) : ∃ a, IsLUB s a :=
  ⟨wellFounded_lt.min (upperBounds s) h, wellFounded_lt.min_mem _ h,
    fun _ hb => not_lt.1 (wellFounded_lt.not_lt_min _ hb)⟩

/-- **Step 1.** The set `W` is stationary. -/
theorem isStationary_W (hK : ℵ₀ < cof K) {O : ℕ → Set (ℕ → Col K m)}
    (hO : ∀ i, IsOpen (O i)) (hOd : ∀ i, Dense (O i)) {V : Set (ℕ → Col K m)} (hV : IsOpen V)
    (hVne : V.Nonempty) :
    IsStationary {α | ∃ P ∈ V ∩ ⋂ i, O i, StarAll (kpart P) α} := by
  intro C hC
  have hstep : ∀ (i : ℕ) (P : ℕ → Col K m) (ℓ : ℕ), ∃ P' : ℕ → Col K m, ∃ L : ℕ, ∃ c ∈ C,
      ℓ ≤ L ∧ P' ∈ cylinder P ℓ ∧ cylinder P' (L + 1) ⊆ O i ∧ (∀ j, (P' L j).fv = c) ∧
      ∀ i' < L, ∀ j, (P' i' j).fv < c := by
    intro i P ℓ
    obtain ⟨R, hRc, hRO⟩ := (hOd i).inter_open_nonempty (cylinder P ℓ) (isOpen_cylinder _ _ _)
      ⟨P, self_mem_cylinder _ _⟩
    obtain ⟨_, ⟨R', ℓ₁, rfl⟩, hRc', hc'⟩ :=
      (isTopologicalBasis_cylinders _).exists_subset_of_mem_open
      (⟨hRO, hRc⟩ : R ∈ O i ∩ cylinder P ℓ) ((hO i).inter (isOpen_cylinder _ _ _))
    rw [← mem_cylinder_iff_eq.1 hRc'] at hc'
    let L := max ℓ ℓ₁
    obtain ⟨b, hb⟩ := exists_gt_of_finite (s := (fun q : ℕ × Fin m => (R q.1 q.2).fv) ''
      (Iio L ×ˢ Set.univ)) (((finite_Iio L).prod Set.finite_univ).image _)
    obtain ⟨c, hcC, hbc⟩ := hC.isCofinal b
    refine ⟨Function.update R L fun _ => ⟨0, c⟩, L, c, hcC, le_max_left _ _, fun i' hi' => ?_,
      fun Q hQ => ?_, fun j => by simp, fun i' hi' j => ?_⟩
    · rw [Function.update_of_ne (by omega)]
      exact hRc i' hi'
    · refine (hc' (cylinder_anti _ (le_max_right ℓ ℓ₁) fun i' hi' => ?_)).1
      rw [hQ i' (by omega), Function.update_of_ne (by omega)]
    · rw [Function.update_of_ne hi'.ne]
      exact (hb _ ⟨(i', j), ⟨hi', Set.mem_univ _⟩, rfl⟩).trans_le hbc
  choose stP stL stc hstc hℓL hcyl hOsub hval hlt using hstep
  obtain ⟨P₀, hP₀⟩ := hVne
  obtain ⟨_, ⟨R₀, ℓ₀, rfl⟩, hP₀c, hcV⟩ :=
    (isTopologicalBasis_cylinders _).exists_subset_of_mem_open hP₀ hV
  rw [← mem_cylinder_iff_eq.1 hP₀c] at hcV
  let s : ℕ → (ℕ → Col K m) × ℕ := fun k =>
    Nat.rec (P₀, ℓ₀) (fun k st => (stP k st.1 st.2, stL k st.1 st.2 + 1)) k
  have hs : ∀ k, s (k + 1) = (stP k (s k).1 (s k).2, stL k (s k).1 (s k).2 + 1) := fun _ => rfl
  let Lk : ℕ → ℕ := fun k => stL k (s k).1 (s k).2
  let ck : ℕ → K := fun k => stc k (s k).1 (s k).2
  have hlen : ∀ k, k ≤ (s k).2 := by
    intro k
    induction k with
    | zero => exact Nat.zero_le _
    | succ k ih => rw [hs]; have := hℓL k (s k).1 (s k).2; simp only; omega
  have hsnd : ∀ k, (s (k + 1)).2 = Lk k + 1 := fun _ => rfl
  have hmono : Monotone fun k => (s k).2 := monotone_nat_of_le_succ fun k => by
    have := hℓL k (s k).1 (s k).2
    simp only [hsnd]
    exact this.trans (Nat.le_succ _)
  have hnest : ∀ k k', k ≤ k' → (s k').1 ∈ cylinder (s k).1 (s k).2 := by
    intro k k' hkk'
    induction hkk' with
    | refl => exact self_mem_cylinder _ _
    | @step k' hle ih =>
      intro i hi
      have h2 : (s k).2 ≤ (s k').2 := hmono hle
      rw [hs]
      exact (hcyl k' (s k').1 (s k').2 i (by omega)).trans (ih i hi)
  let P : ℕ → Col K m := fun i => (s (i + 1)).1 i
  have hP : ∀ k, P ∈ cylinder (s k).1 (s k).2 := by
    intro k i hi
    rcases le_total k (i + 1) with hk | hk
    · exact hnest k (i + 1) hk i hi
    · exact (hnest (i + 1) k hk i (by have := hlen (i + 1); omega)).symm
  have hPL : ∀ k, ∀ i ≤ Lk k, P i = stP k (s k).1 (s k).2 i := fun k i hi => by
    have := hP (k + 1) i (by rw [hsnd]; omega)
    rw [this, hs]
  -- the supremum of the appended values
  have hbdd : BddAbove (range ck) := by
    refine .of_not_isCofinal fun h => (cof_le h).not_gt (hK.trans_le' ?_)
    simpa using mk_range_le_lift (f := ck)
  obtain ⟨α, hlub⟩ := exists_isLUB_of_bddAbove hbdd
  refine ⟨α, ⟨P, ⟨hcV (hP 0), mem_iInter.2 fun k => hOsub k (s k).1 (s k).2 ?_⟩, fun j =>
    isStar_of_records (L := Lk) (fun k => (hlen k).trans (hℓL k (s k).1 (s k).2)) (c := ck)
      (fun k => ?_) (fun k i hi => ?_) hlub⟩,
    hC.isLUB_mem (by rintro _ ⟨k, rfl⟩; exact hstc k (s k).1 (s k).2) (range_nonempty _) hlub⟩
  · intro i hi
    rw [hPL k i (Nat.lt_succ_iff.1 hi)]
  · simp only [kpart, hPL k (Lk k) le_rfl]
    exact hval k (s k).1 (s k).2 j
  · simp only [kpart, hPL k i hi.le]
    exact hlt k (s k).1 (s k).2 i hi j

/-- For every finite family of sequences there is a sequence bounded by `m` that differs from all
of them everywhere. -/
theorem exists_avoid (y : ℕ → Fin m → ℕ) : ∃ yh : ℕ → ℕ, ∀ i, yh i ≤ m ∧ ∀ j, yh i ≠ y i j := by
  have : ∀ i, ∃ k ∈ Finset.range (m + 1), k ∉ Finset.univ.image (y i) := fun i =>
    Finset.exists_mem_notMem_of_card_lt_card (by
      simpa using (Finset.card_image_le (s := Finset.univ) (f := y i)).trans_lt
        (by simp : (Finset.univ : Finset (Fin m)).card < m + 1))
  choose yh hyh hyn using this
  exact ⟨yh, fun i => ⟨by simpa [Nat.lt_succ_iff] using hyh i, fun j h =>
    hyn i (Finset.mem_image.2 ⟨j, Finset.mem_univ _, h.symm⟩)⟩⟩

variable [IsRegularCardinalOrder K]

/-- **Cao–Tomita, Claim 3.3.1.** All finite powers of the Cao–Tomita space are Baire. -/
theorem baireSpace_pow_ctSet (hK : ℵ₀ < cof K) (hsmall : ∀ ρ : K, #(Iic ρ) < cof K)
    (hc : lift.{u} (𝔠 : Cardinal.{0}) < cof K) (hstat : ∀ z, IsStationary (A z))
    (hstar : ∀ z, A z ⊆ StarSet K) (m : ℕ) :
    BaireSpace (Fin m → ctSet A) := by
  have hK' : cof K ≠ ℵ₀ := hK.ne'
  have hcof : ∀ z, IsCofinal (A z) := fun z => (hstat z).isCofinal
  refine baireSpace_of_isInducing isInducing_powEmb (dense_range_powEmb hcof hstar)
    fun O hO hOd V hV hVne => ?_
  have hW := isStationary_W hK hO hOd hV hVne
  -- the sets `W_{y,h}`
  let Ks : (ℕ → Fin m → ℕ) × (ℕ → ℕ) → Set (ℕ → Fin m → K) := fun yh =>
    {F | ∀ i, cylinder (join yh.1 F) (yh.2 i) ⊆ O i ∩ V}
  have hcover : {α | ∃ P ∈ V ∩ ⋂ i, O i, StarAll (kpart P) α} ⊆
      ⋃ yh, Wset (Ks yh) [] := by
    rintro α ⟨P, ⟨hPV, hPO⟩, hPα⟩
    have : ∀ i, ∃ ℓ, cylinder P ℓ ⊆ O i ∩ V := fun i => by
      obtain ⟨_, ⟨R, ℓ, rfl⟩, hPc, hc⟩ := (isTopologicalBasis_cylinders _).exists_subset_of_mem_open
        (⟨mem_iInter.1 hPO i, hPV⟩ : P ∈ O i ∩ V) ((hO i).inter hV)
      exact ⟨ℓ, by rwa [mem_cylinder_iff_eq.1 hPc]⟩
    choose h hh using this
    exact mem_iUnion.2 ⟨(ypart P, h), kpart P, fun i => hh i, fun i hi => absurd hi (by simp),
      hPα⟩
  have hι : lift.{u} #((ℕ → Fin m → ℕ) × (ℕ → ℕ)) < lift.{0} (cof K) := by
    rw [lift_uzero]
    refine lt_of_le_of_lt (lift_le.2 ?_) hc
    have h1 : #(ℕ → Fin m → ℕ) ≤ #(ℕ → ℕ) := by
      obtain ⟨g, hg⟩ : ∃ g : (Fin m → ℕ) → ℕ, Function.Injective g :=
        exists_injective_nat _
      exact mk_le_of_injective (f := fun F i => g (F i)) fun F F' h =>
        funext fun i => hg (congrFun h i)
    have h2 : #(ℕ → ℕ) = 𝔠 := by simp [aleph0_power_aleph0]
    rw [mk_prod, lift_id, lift_id]
    calc #(ℕ → Fin m → ℕ) * #(ℕ → ℕ) ≤ #(ℕ → ℕ) * #(ℕ → ℕ) := mul_le_mul_left h1 _
      _ = 𝔠 := by rw [h2, continuum_mul_self]
  obtain ⟨⟨y, h⟩, hyh⟩ := (isStationary_iUnion_iff hK' hι).1 (hW.mono hcover)
  have hcl : PrefixClosed (Ks (y, h)) := by
    intro F hF i Q hQ
    obtain ⟨G, hG, hGF⟩ := hF (h i)
    refine hG i fun i' hi' => ?_
    change Q i' = join y G i'
    rw [hQ i' hi']
    funext j
    simp only [join, hGF i' hi']
  obtain ⟨C, hC, hCW⟩ := exists_club_subset_W hK hsmall hcl hyh
  obtain ⟨yh, hyh'⟩ := exists_avoid y
  obtain ⟨β, hβA, hβC⟩ := hstat yh hC
  obtain ⟨F, hFK, -, hFβ⟩ := hCW β hβC (hstar yh hβA)
  have hPO : join y F ∈ V ∩ ⋂ i, O i := by
    refine ⟨(hFK 0 (self_mem_cylinder _ _)).2, mem_iInter.2 fun i => ?_⟩
    exact (hFK i (self_mem_cylinder _ _)).1
  refine ⟨fun j => ⟨column (join y F) j, yh, ⟨⟨m + 1, fun k hk => ?_⟩, fun n hn => ?_⟩, β, hβA,
    hFβ j⟩, hPO⟩
  · exact ((hyh' k).1).trans_lt (by omega)
  · exact absurd hn.symm ((hyh' n).2 j)

end TopologyByExample.OpenProblems.Solutions.WijsmanBaire

end
end _Consolidated_004

-- Source: WijsmanBaire/CTCardinal.lean
section _Consolidated_005

/-!
# The cardinal `𝔠⁺` and `𝔠` disjoint stationary sets

We provide the set-theoretic input of the Cao–Tomita construction:

* in a well-order of uncountable cofinality without maximum, the elements of the form `γ*`
  (suprema of `ω`-sequences, together with successors) form a stationary set
  (`isStationary_starSet`);
* the well-order `CTK` of order type `𝔠⁺` is regular with initial segments of size at most `𝔠`
  (`mk_Iic_le`), and it carries a family of `𝔠` pairwise disjoint stationary sets of elements of
  the form `γ*`, indexed by `ℕ → ℕ` (`exists_disjoint_stationary`).

The second item is Ulam's matrix argument, a standard fact recalled without proof by
J. Cao and A. H. Tomita, *Baire spaces, Tychonoff powers and the Vietoris topology*,
Proc. Amer. Math. Soc. 135 (2007), §3 (read directly), who split the ordinals of countable
cofinality below `𝔠⁺` into `𝔠⁺` disjoint stationary sets. We prove the weaker statement needed:
fix injections `e_α : [0, α) → ℕ^ℕ`; for each `ξ`, some cell
`U(ξ, η) = {α ∈ S | ξ < α, e_α ξ = η}` is stationary; by pigeonhole `𝔠` of the `ξ` share the same
`η`, and their cells are pairwise disjoint.

Part of this file is adapted from the library's `TopologyByExample.Theorems.StationaryOrdinal`
(written by Codex, OpenAI's AI model, working under the direction of David R. MacIver), where the
corresponding lemmas are private and stated for a different cardinal, so they cannot be imported:
the basic facts about the well-order `CTK` (its cofinality, `NoMaxOrder`, the size of initial
segments) and the Ulam-matrix argument of `exists_disjoint_stationary` (the injections of initial
segments, the stationary cells and the pigeonhole step).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal Order Function

namespace TopologyByExample.OpenProblems.Solutions.WijsmanBaire

section General

variable {K : Type*} [LinearOrder K] [WellFoundedLT K] [NoMaxOrder K] [Nonempty K]

/-- The elements of the form `γ*` form a stationary set. -/
theorem isStationary_starSet (hK : ℵ₀ < cof K) : IsStationary (StarSet K) := by
  intro C hC
  have hnext : ∀ a : K, ∃ b ∈ C, a < b := fun a => by
    obtain ⟨a', ha'⟩ := exists_gt a
    obtain ⟨b, hb, hab⟩ := hC.isCofinal a'
    exact ⟨b, hb, ha'.trans_le hab⟩
  choose g hgC hg using hnext
  let c : ℕ → K := fun k => g^[k + 1] (Classical.arbitrary K)
  have hcC : ∀ k, c k ∈ C := fun k => by
    simp only [c, iterate_succ_apply']
    exact hgC _
  have hcs : ∀ k, c k < c (k + 1) := fun k => by
    simp only [c, iterate_succ_apply' g (k + 1)]
    exact hg _
  have hbdd : BddAbove (range c) := by
    refine .of_not_isCofinal fun h => (cof_le h).not_gt (hK.trans_le' ?_)
    simpa using mk_range_le_lift (f := c)
  obtain ⟨δ, hδ⟩ := exists_isLUB_of_bddAbove hbdd
  refine ⟨δ, ⟨c, fun k => (hcs k).trans_le (hδ.1 ⟨k + 1, rfl⟩), fun β hβ => ?_⟩,
    hC.isLUB_mem (by rintro _ ⟨k, rfl⟩; exact hcC k) (range_nonempty _) hδ⟩
  by_contra hne
  simp only [not_exists, not_le] at hne
  exact (hδ.2 (by rintro _ ⟨k, rfl⟩; exact (hne k).le)).not_gt hβ

end General

/-- The well-ordered type of order type `𝔠⁺`. -/
abbrev CTK : Type := (succ 𝔠 : Cardinal.{0}).ord.ToType

theorem isRegular_succ_continuum : (succ 𝔠 : Cardinal.{0}).IsRegular :=
  isRegular_succ aleph0_le_continuum

instance : Nonempty CTK := Cardinal.nonempty_ord_toType isRegular_succ_continuum.ne_zero

theorem cof_CTK : Order.cof CTK = succ 𝔠 :=
  (Ordinal.cof_toType _).trans isRegular_succ_continuum.cof_ord

theorem mk_CTK : #CTK = succ 𝔠 := by simp [CTK]

instance : IsRegularCardinalOrder CTK where
  type_lt_le_ord_cof := by rw [cof_CTK, Ordinal.type_toType]

theorem aleph0_lt_cof_CTK : ℵ₀ < Order.cof CTK := by
  rw [cof_CTK]
  exact aleph0_lt_continuum.trans (lt_succ _)

instance : NoMaxOrder CTK where
  exists_gt a := by
    by_contra! h
    have hc : Order.cof CTK = 1 := Order.cof_eq_one_iff.mpr ⟨a, h⟩
    exact (aleph0_lt_cof_CTK.trans_le (by rw [hc]; exact one_le_aleph0)).false

/-- Initial segments of `𝔠⁺` have cardinality at most `𝔠`. -/
theorem mk_Iic_le (ρ : CTK) : #(Iic ρ) ≤ 𝔠 := by
  have h := Cardinal.mk_Iic_lt ρ (by rw [mk_CTK, Ordinal.type_toType])
    (by rw [mk_CTK]; exact aleph0_le_continuum.trans (le_succ _))
  rw [mk_CTK] at h
  exact lt_succ_iff.mp h

theorem mk_Iic_lt_cof (ρ : CTK) : #(Iic ρ) < Order.cof CTK := by
  rw [cof_CTK]
  exact (mk_Iic_le ρ).trans_lt (lt_succ _)

theorem mk_nat_arrow_nat : #(ℕ → ℕ) = 𝔠 := by simp [aleph0_power_aleph0]

/-- **Ulam splitting.** There are `𝔠` pairwise disjoint stationary subsets of `𝔠⁺` consisting of
elements of the form `γ*`, indexed by `ℕ → ℕ`. -/
theorem exists_disjoint_stationary : ∃ A : (ℕ → ℕ) → Set CTK,
    Pairwise (Disjoint on A) ∧ (∀ z, IsStationary (A z)) ∧ ∀ z, A z ⊆ StarSet CTK := by
  have hK' : Order.cof CTK ≠ ℵ₀ := aleph0_lt_cof_CTK.ne'
  let S := StarSet CTK
  have hS : IsStationary S := isStationary_starSet aleph0_lt_cof_CTK
  have hcode : ∀ α : CTK, Nonempty (Iio α ↪ (ℕ → ℕ)) := fun α => by
    rw [← Cardinal.le_def, mk_nat_arrow_nat]
    exact (mk_le_mk_of_subset Iio_subset_Iic_self).trans (mk_Iic_le α)
  let code : ∀ α : CTK, Iio α ↪ (ℕ → ℕ) := fun α => (hcode α).some
  let U : CTK → (ℕ → ℕ) → Set CTK := fun ξ η => {α | α ∈ S ∧ ∃ h : ξ < α, code α ⟨ξ, h⟩ = η}
  have hU : ∀ ξ, ∃ η, IsStationary (U ξ η) := by
    intro ξ
    have h1 : IsStationary (S ∩ Ioi ξ) := fun t ht => by
      obtain ⟨α, hαS, hαt, hαξ⟩ := hS (ht.inter_Ioi ξ)
      exact ⟨α, ⟨hαS, hαξ⟩, hαt⟩
    have hcover : S ∩ Ioi ξ ⊆ ⋃ η, U ξ η := fun α hα =>
      mem_iUnion.2 ⟨code α ⟨ξ, hα.2⟩, hα.1, hα.2, rfl⟩
    refine (isStationary_iUnion_iff hK' ?_).1 (h1.mono hcover)
    rw [lift_id, lift_id, mk_nat_arrow_nat, cof_CTK]
    exact lt_succ _
  choose η hη using hU
  have hfiber : ∃ η₀, 𝔠 ≤ #(η ⁻¹' {η₀}) := by
    by_contra h
    simp only [not_exists, not_le] at h
    have := mk_le_mk_mul_of_mk_preimage_le η fun b => (h b).le
    rw [mk_CTK, mk_nat_arrow_nat, continuum_mul_self] at this
    exact (lt_succ 𝔠).not_ge this
  obtain ⟨η₀, hη₀⟩ := hfiber
  rw [← mk_nat_arrow_nat, Cardinal.le_def] at hη₀
  obtain ⟨ι⟩ := hη₀
  refine ⟨fun z => U (ι z) η₀, fun z z' hzz' => ?_, fun z => ?_, fun z α hα => hα.1⟩
  · refine Set.disjoint_left.2 fun α ⟨_, h, hα⟩ ⟨_, h', hα'⟩ => hzz' (ι.injective ?_)
    have := code α |>.injective (hα.trans hα'.symm)
    have h2 : (ι z).val = (ι z').val := congrArg (fun x : Iio α => x.val) this
    exact Subtype.ext h2
  · have h : η (ι z) = η₀ := (ι z).property
    simpa [h] using hη (ι z)

end TopologyByExample.OpenProblems.Solutions.WijsmanBaire

end
end _Consolidated_005
