/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
public import Mathlib.Data.Set.Card
import Mathlib.Data.Set.Card.Arithmetic
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Data.Set.Finite.Powerset
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PPoint.LimitPairs
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.Proper.LaverDecision

/-!
# Fusion for Silver conditions

A Silver condition is a partial function from `ω` to `2` which is undefined at infinitely many
places, its free places. In a fusion one keeps, at step `n`, a set of `n` free places, and one
meets the `n`-th dense requirement with each of the `2 ^ n` functions on these places. The union of
the functions of the fusion is a condition, since the places which were kept are free in it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Silver

open TransitiveModel PPointLimit

/-- The set of pairs of a natural number and a digit. -/
@[expose] noncomputable def cells : ZFSet.{u} := ZFSet.prod ZFSet.omega (zfNat 2)

/-- The place `i` is free in `f`. -/
@[expose] def Free (f i : ZFSet.{u}) : Prop := ∀ b ∈ zfNat.{u} 2, ZFSet.pair i b ∉ f

/-- A partial function from `ω` to `2` with infinitely many free places. -/
@[expose] def IsSilver (f : ZFSet.{u}) : Prop :=
  f ⊆ cells ∧ (∀ i ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ∀ c ∈ zfNat.{u} 2,
    ZFSet.pair i b ∈ f → ZFSet.pair i c ∈ f → b = c) ∧
      ∀ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, n ⊆ m ∧ Free f m

/-- The part of `f` outside `F`. -/
@[expose] noncomputable def cut (f F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∀ i ∈ F, ∀ b ∈ zfNat.{u} 2, z ≠ ZFSet.pair i b) f

variable {V : Set ZFSet.{u}} [TransitiveModel V] {f g a s i b F n E D : ZFSet.{u}}

/-- The set of cells belongs to every model. -/
theorem cells_mem : cells.{u} ∈ V :=
  prod_mem omega_mem (trans omega_mem (zfNat_mem_omega 2))

/-- A function from a set of natural numbers to `2` consists of cells. -/
theorem subset_cells (hF : F ⊆ ZFSet.omega) (hs : ZFSet.IsFunc F (zfNat.{u} 2) s) :
    s ⊆ cells := fun _ hz ↦ by
  obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hF hi, hb⟩

/-- A finite set of natural numbers with one more element. -/
theorem insert_mem_fin (hi : i ∈ ZFSet.omega) (hF : F ∈ b3FinSubsetsIn V ZFSet.omega) :
    insert i F ∈ b3FinSubsetsIn V ZFSet.omega := by
  obtain ⟨h1, h2, h3⟩ := (mem_b3FinSubsetsIn omega_mem).mp hF
  refine (mem_b3FinSubsetsIn omega_mem).mpr ⟨insert_mem (trans omega_mem hi) h1, fun z hz ↦ ?_,
    isFiniteIn_insert (trans omega_mem hi) h1 h3⟩
  rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
  exacts [hi, h2 hz]

/-- Finite sets of natural numbers of the model are bounded. -/
theorem exists_bound (hF : F ∈ b3FinSubsetsIn V ZFSet.omega) :
    ∃ k : ℕ, ∀ i : ℕ, zfNat.{u} i ∈ F → i < k := by
  obtain ⟨-, -, hfin⟩ := (mem_b3FinSubsetsIn omega_mem).mp hF
  have h : {i : ℕ | zfNat.{u} i ∈ F}.Finite :=
    hfin.finite.preimage (zfNat_injective.injOn)
  obtain ⟨k, hk⟩ := h.bddAbove
  exact ⟨k + 1, fun i hi ↦ Nat.lt_succ_of_le (hk hi)⟩

/-- A condition has free places outside a finite set and beyond a given number. -/
theorem IsSilver.exists_free (hf : IsSilver f) (hF : F ∈ b3FinSubsetsIn V ZFSet.omega)
    (hn : n ∈ ZFSet.omega) : ∃ m ∈ ZFSet.omega, n ⊆ m ∧ Free f m ∧ m ∉ F := by
  obtain ⟨k, hk⟩ := exists_bound hF
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m, hm, hnm, hfm⟩ := hf.2.2 _ (zfNat_mem_omega (max n k))
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have := zfNat_subset_iff.mp hnm
  exact ⟨_, hm, zfNat_subset_iff.mpr (by omega), hfm, fun h ↦ by have := hk m h; omega⟩

/-- A condition may be extended by a compatible function on a finite set. -/
theorem IsSilver.union (hf : IsSilver f) (hF : F ∈ b3FinSubsetsIn V ZFSet.omega)
    (hs : ZFSet.IsFunc F (zfNat.{u} 2) s)
    (hc : ∀ i b c, ZFSet.pair i b ∈ f → ZFSet.pair i c ∈ s → b = c) : IsSilver (f ∪ s) := by
  have hFω := ((mem_b3FinSubsetsIn omega_mem).mp hF).2.1
  have hsf := isFunction_of_isFunc hs
  refine ⟨fun z hz ↦ (ZFSet.mem_union.mp hz).elim (hf.1 ·) (subset_cells hFω hs ·),
    fun i hi b hb c hc' h h' ↦ ?_, fun n hn ↦ ?_⟩
  · rcases ZFSet.mem_union.mp h with h | h <;> rcases ZFSet.mem_union.mp h' with h' | h'
    exacts [hf.2.1 i hi b hb c hc' h h', hc _ _ _ h h', (hc _ _ _ h' h).symm, hsf.2 _ _ _ h h']
  · obtain ⟨m, hm, hnm, hfm, hmF⟩ := hf.exists_free hF hn
    exact ⟨m, hm, hnm, fun b hb h ↦ (ZFSet.mem_union.mp h).elim (hfm b hb)
      fun h ↦ hmF (ZFSet.pair_mem_prod.mp (hs.1 h)).1⟩

/-- A subset of a condition is a condition. -/
theorem IsSilver.mono (hf : IsSilver f) (h : g ⊆ f) : IsSilver g :=
  ⟨fun _ hz ↦ hf.1 (h hz), fun i hi b hb c hc h₁ h₂ ↦ hf.2.1 i hi b hb c hc (h h₁) (h h₂),
    fun n hn ↦ by
      obtain ⟨m, hm, hnm, hfm⟩ := hf.2.2 n hn
      exact ⟨m, hm, hnm, fun b hb h' ↦ hfm b hb (h h')⟩⟩

omit [TransitiveModel V] in
/-- The part of `f` outside `F` is contained in `f`. -/
theorem cut_subset : cut f F ⊆ f := ZFSet.sep_subset

/-- The places in `F` are free in the part of `f` outside `F`. -/
theorem free_cut (hi : i ∈ F) : Free (cut f F) i := fun b hb h ↦
  (ZFSet.mem_sep.mp h).2 i hi b hb rfl

/-- If `f` is free on `F` then it is contained in the part of each extension outside `F`. -/
theorem subset_cut (h : f ⊆ a) (hf : ∀ i ∈ F, Free f i) : f ⊆ cut a F := fun _ hz ↦
  ZFSet.mem_sep.mpr ⟨h hz, fun i hi b hb he ↦ hf i hi b hb (he ▸ hz)⟩

/-- If a condition contains the function `s` on `F`, then it consists of `s` and of its part
outside `F`. -/
theorem IsSilver.subset_cut_union (ha : IsSilver a) (hF : F ⊆ ZFSet.omega)
    (hs : ZFSet.IsFunc F (zfNat.{u} 2) s) (h : s ⊆ a) : a ⊆ cut a F ∪ s := fun z hz ↦ by
  refine ZFSet.mem_union.mpr (or_iff_not_imp_left.mpr fun hn ↦ ?_)
  have : ∃ i ∈ F, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair i b := by
    by_contra h
    push Not at h
    exact hn (ZFSet.mem_sep.mpr ⟨hz, h⟩)
  obtain ⟨i, hi, b, hb, rfl⟩ := this
  obtain ⟨c, hc, -⟩ := hs.2 i hi
  exact ha.2.1 i (hF hi) c (ZFSet.pair_mem_prod.mp (hs.1 hc)).2 b hb (h hc) hz ▸ hc

/-- The functions from a finite set of `k` elements to `2` form a set of at most `2 ^ k`
elements. -/
theorem encard_functions (F : ZFSet.{u}) (hF : {x | x ∈ F}.Finite) :
    {s | ZFSet.IsFunc F (zfNat.{u} 2) s}.Finite ∧
      {s | ZFSet.IsFunc F (zfNat.{u} 2) s}.encard ≤ 2 ^ {x | x ∈ F}.ncard := by
  let t (s : ZFSet.{u}) : Set ZFSet.{u} := {i | i ∈ F ∧ ZFSet.pair i ∅ ∈ s}
  have ht : Set.MapsTo t {s | ZFSet.IsFunc F (zfNat.{u} 2) s} (𝒫 {x | x ∈ F}) :=
    fun s _ i hi ↦ hi.1
  have hinj : Set.InjOn t {s | ZFSet.IsFunc F (zfNat.{u} 2) s} := by
    have key {s s' : ZFSet.{u}} (hs : ZFSet.IsFunc F (zfNat.{u} 2) s)
        (hs' : ZFSet.IsFunc F (zfNat.{u} 2) s') (he : t s = t s') : s ⊆ s' := fun z hz ↦ by
      obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hz)
      obtain ⟨c, hc, -⟩ := hs'.2 i hi
      have hsf := (isFunction_of_isFunc hs).2
      have hsf' := (isFunction_of_isFunc hs').2
      have h0 : ZFSet.pair i ∅ ∈ s ↔ ZFSet.pair i ∅ ∈ s' :=
        ⟨fun h ↦ ((Set.ext_iff.mp he i).mp ⟨hi, h⟩).2,
          fun h ↦ ((Set.ext_iff.mp he i).mpr ⟨hi, h⟩).2⟩
      have hc2 := (ZFSet.pair_mem_prod.mp (hs'.1 hc)).2
      by_cases hs0 : ZFSet.pair i ∅ ∈ s
      · exact hsf _ _ _ hs0 hz ▸ h0.mp hs0
      · have hb1 := (mem_zfNat_two.mp hb).resolve_left fun h ↦
          hs0 ((show b = ∅ from h) ▸ hz)
        have hc1 := (mem_zfNat_two.mp hc2).resolve_left fun h ↦
          hs0 (h0.mpr ((show c = ∅ from h) ▸ hc))
        exact hb1.trans hc1.symm ▸ hc
    exact fun s hs s' hs' he ↦ ZFSet.ext fun z ↦ ⟨(key hs hs' he ·), (key hs' hs he.symm ·)⟩
  have hp : (𝒫 {x | x ∈ F}).Finite := hF.finite_subsets
  refine ⟨Set.Finite.of_injOn ht hinj hp, (Set.encard_le_encard_of_injOn ht hinj).trans ?_⟩
  rw [← hp.cast_ncard_eq, Set.ncard_powerset _ hF]
  exact_mod_cast le_rfl

/-- A set of conditions which is closed under the finite changes used in a fusion, and in which a
sequence of requirements is dense. -/
structure Pool (V : Set ZFSet.{u}) [TransitiveModel V] (E D : ZFSet.{u}) : Prop where
  mem : E ∈ V
  rel : D ∈ V
  silver : ∀ f ∈ E, IsSilver f
  add : ∀ f ∈ E, ∀ F ∈ b3FinSubsetsIn V ZFSet.omega, ∀ s, ZFSet.IsFunc F (zfNat.{u} 2) s →
    (∀ i ∈ F, Free f i) → f ∪ s ∈ E
  cut : ∀ f ∈ E, ∀ F ∈ b3FinSubsetsIn V ZFSet.omega, cut f F ∈ E
  dense : ∀ n ∈ ZFSet.omega.{u}, ∀ r ∈ E, ∃ a ∈ E, ZFSet.pair n a ∈ D ∧ r ⊆ a

/-- One step of the fusion: finitely many functions on the kept places are treated. -/
private theorem Pool.exists_extension (hE : Pool V E D) (hf : f ∈ E)
    (hF : F ∈ b3FinSubsetsIn V ZFSet.omega) (hfree : ∀ i ∈ F, Free f i) (hn : n ∈ ZFSet.omega) :
    ∃ g ∈ E, f ⊆ g ∧ (∀ i ∈ F, Free g i) ∧ ∀ s, ZFSet.IsFunc F (zfNat.{u} 2) s →
      ∃ a ∈ E, ZFSet.pair n a ∈ D ∧ a ⊆ g ∪ s := by
  obtain ⟨-, hFω, hfin⟩ := (mem_b3FinSubsetsIn omega_mem).mp hF
  have key (S : Set ZFSet.{u}) (hS : S.Finite) : (∀ s ∈ S, ZFSet.IsFunc F (zfNat.{u} 2) s) →
      ∃ g ∈ E, f ⊆ g ∧ (∀ i ∈ F, Free g i) ∧ ∀ s ∈ S,
        ∃ a ∈ E, ZFSet.pair n a ∈ D ∧ a ⊆ g ∪ s := by
    induction S, hS using Set.Finite.induction_on with
    | empty => exact fun _ ↦ ⟨f, hf, fun _ h ↦ h, hfree, fun _ h ↦ h.elim⟩
    | @insert s S _ _ ih =>
      intro hs
      obtain ⟨g, hg, hfg, hgF, h⟩ := ih fun t ht ↦ hs t (.inr ht)
      have hsF := hs s (.inl rfl)
      obtain ⟨a, ha, haD, hga⟩ := hE.dense n hn _ (hE.add g hg F hF s hsF hgF)
      have hgc : g ⊆ Silver.cut a F :=
        subset_cut (fun z hz ↦ hga (ZFSet.mem_union.mpr (.inl hz))) hgF
      refine ⟨_, hE.cut a ha F hF, fun z hz ↦ hgc (hfg hz), fun i hi ↦ free_cut hi, ?_⟩
      rintro t (rfl | ht)
      · exact ⟨a, ha, haD, (hE.silver a ha).subset_cut_union hFω hsF
          fun z hz ↦ hga (ZFSet.mem_union.mpr (.inr hz))⟩
      · obtain ⟨c, hc, hcD, h⟩ := h t ht
        exact ⟨c, hc, hcD, fun z hz ↦ ZFSet.mem_union.mpr
          ((ZFSet.mem_union.mp (h hz)).imp_left (hgc ·))⟩
  exact key _ (encard_functions F hfin.finite).1 fun s hs ↦ hs

/-- The requirement `n` is met by the condition `f` with each function on `F`. -/
private def Front (V : Set ZFSet.{u}) [TransitiveModel V] (E D n f F : ZFSet.{u}) : Prop :=
  ∀ s ∈ powersetIn V cells, ZFSet.IsFunc F (zfNat.{u} 2) s →
    ∃ a ∈ E, ZFSet.pair n a ∈ D ∧ a ⊆ f ∪ s

/-- The step of the fusion. -/
private def Next (V : Set ZFSet.{u}) [TransitiveModel V] (E D n f F f' F' : ZFSet.{u}) : Prop :=
  f ⊆ f' ∧ (∀ i ∈ F', Free f' i) ∧ (∃ m ∈ ZFSet.omega.{u}, n ⊆ m ∧ m ∈ F' ∧ F ⊆ F' ∧
    ∀ x ∈ F', x = m ∨ x ∈ F) ∧
    ∃ k ∈ ZFSet.omega.{u}, k = insert n n ∧ Front V E D k f' F'

private theorem definable_front (hE : E ∈ V) (hD : D ∈ V) : Definable3 V (Front V E D) := by
  have h1 := powersetIn_mem (cells_mem (V := V))
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have h : Definable3 V fun n f F ↦ ∀ s ∈ powersetIn V cells, ZFSet.IsFunc F (zfNat.{u} 2) s →
      ∃ a ∈ E, ZFSet.pair n a ∈ D ∧ ∀ z ∈ a, z ∈ f ∨ z ∈ s := by
    zfdef
  refine h.of_iff fun ρ _ ↦ ?_
  simp only [Front, ZFSet.subset_def, ZFSet.mem_union]

private theorem definable_next (hE : E ∈ V) (hD : D ∈ V) :
    DefinablePred V (fun ρ ↦ Next V E D (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hf := definable_front hE hD
  unfold Next Free
  zfdef [hf]

/-- **Fusion.** Countably many dense requirements are met below one condition, the `n`-th of them
by at most `2 ^ n` members of the pool. -/
theorem Pool.exists_fusion (hE : Pool V E D) (hf : f ∈ E) :
    ∃ q ∈ V, IsSilver q ∧ f ⊆ q ∧ ∃ A ∈ V, A ⊆ D ∧ ∀ n : ℕ,
      Set.encard {a | ZFSet.pair (zfNat n) a ∈ A} ≤ 2 ^ n ∧
      ∀ r ∈ V, IsSilver r → q ⊆ r → ∃ a, ZFSet.pair (zfNat n) a ∈ A ∧
        ∃ r' ∈ V, IsSilver r' ∧ r ⊆ r' ∧ a ⊆ r' := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h2 : zfNat.{u} 2 ∈ V := trans hω (zfNat_mem_omega 2)
  have hEV := hE.mem
  have hDV := hE.rel
  have hC := cells_mem (V := V)
  let B := b3FinSubsetsIn V ZFSet.omega.{u}
  have hB : B ∈ V := b3FinSubsetsIn_mem hω
  let S := powersetIn V cells.{u}
  have hS : S ∈ V := powersetIn_mem hC
  have h0 : (∅ : ZFSet.{u}) ∈ B := (mem_b3FinSubsetsIn hω).mpr
    ⟨empty_mem V, ZFSet.empty_subset _, isFiniteIn_empty⟩
  obtain ⟨f₀, hf₀, hff₀, -, hfr₀⟩ := hE.exists_extension hf h0
    (fun i hi ↦ (ZFSet.notMem_empty i hi).elim) ZFSet.omega_zero
  obtain ⟨e, he, hef, g, F, hg0, hF0, hgF, hstep⟩ :=
    partial_sequence hEV hB hf₀ h0 (definable_next hEV hDV)
  have hmem (n : ℕ) : g n ∈ E ∧ F n ∈ B := by
    have := apply_mem_codomain hef (zfNat_mem_omega n)
    rwa [hgF, ZFSet.pair_mem_prod] at this
  have hpe (n : ℕ) : ZFSet.pair (zfNat n) (ZFSet.pair (g n) (F n)) ∈ e := hgF n ▸
    pair_apply_mem (isFunction_of_isFunc hef) ((dom_eq_of_isFunc hef).symm ▸ zfNat_mem_omega n)
  have huniq {n : ℕ} {x y} (h : ZFSet.pair (zfNat n) (ZFSet.pair x y) ∈ e) : x = g n ∧ y = F n :=
    ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h (hpe n))
  have hinv (n : ℕ) : (∀ i ∈ F n, Free (g n) i) ∧ Next V E D (zfNat n) (g n) (F n) (g (n + 1))
      (F (n + 1)) := by
    have hnext (n : ℕ) (h : ∀ i ∈ F n, Free (g n) i) :
        Next V E D (zfNat n) (g n) (F n) (g (n + 1)) (F (n + 1)) := by
      refine hstep n ?_
      obtain ⟨m, hm, hnm, hfm, hmF⟩ := (hE.silver _ (hmem n).1).exists_free (hmem n).2
        (zfNat_mem_omega n)
      have hF' : insert m (F n) ∈ B := insert_mem_fin hm (hmem n).2
      obtain ⟨f', hf', h₁, h₂, h₃⟩ := hE.exists_extension (hmem n).1 hF' (fun i hi ↦ by
        rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
        exacts [hfm, h i hi]) (zfNat_mem_omega (n + 1))
      exact ⟨f', hf', _, hF', h₁, h₂, ⟨m, hm, hnm,
        ZFSet.mem_insert _ _, fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ h ↦
          ZFSet.mem_insert_iff.mp h⟩, _, zfNat_mem_omega (n + 1), rfl,
        fun s _ hs ↦ h₃ s hs⟩
    have hfree (n : ℕ) : ∀ i ∈ F n, Free (g n) i := by
      induction n with
      | zero => exact fun i hi ↦ (ZFSet.notMem_empty i (hF0 ▸ hi)).elim
      | succ n ih => exact (hnext n ih).2.1
    exact ⟨hfree n, hnext n (hfree n)⟩
  have hgm {m n : ℕ} (h : m ≤ n) : g m ⊆ g n := by
    induction h with
    | refl => exact fun _ h ↦ h
    | step _ ih => exact fun z hz ↦ (hinv _).2.1 (ih hz)
  have hFm {m n : ℕ} (h : m ≤ n) : F m ⊆ F n := by
    induction h with
    | refl => exact fun _ h ↦ h
    | step _ ih =>
      obtain ⟨-, -, ⟨_, -, -, -, h, -⟩, -⟩ := (hinv _).2
      exact fun z hz ↦ h (ih hz)
  have hcard (n : ℕ) : {x | x ∈ F n}.ncard ≤ n := by
    induction n with
    | zero => simp [hF0]
    | succ n ih =>
      obtain ⟨-, -, ⟨m, -, -, -, -, he⟩, -⟩ := (hinv n).2
      have hfin := ((mem_b3FinSubsetsIn hω).mp (hmem n).2).2.2.finite
      refine (Set.ncard_le_ncard (fun x hx ↦ he x hx) (hfin.insert m)).trans ?_
      exact (Set.ncard_insert_le _ _).trans (Nat.succ_le_succ ih)
  have hfront (n : ℕ) : Front V E D (zfNat n) (g n) (F n) := by
    cases n with
    | zero => exact fun s _ hs ↦ by rw [hg0]; exact hfr₀ s (hF0 ▸ hs)
    | succ n =>
      obtain ⟨-, -, -, k, -, rfl, h⟩ := (hinv n).2
      exact h
  -- The union of the functions.
  let q := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ E, ∃ y ∈ B,
    ZFSet.pair n (ZFSet.pair x y) ∈ e ∧ z ∈ x) cells
  have hq : q ∈ V := sep_mem_of_definable (by zfdef) hC
  have hqi {z} : z ∈ q ↔ ∃ n, z ∈ g n := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨n, hn⟩ ↦ ⟨(hE.silver _ (hmem n).1).1 hn, zfNat n,
      zfNat_mem_omega n, _, (hmem n).1, _, (hmem n).2, hpe n, hn⟩⟩
    rintro ⟨-, n, hn, x, -, y, -, h, hz⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨n, (huniq h).1 ▸ hz⟩
  have hfreeq {n : ℕ} {i} (hi : i ∈ F n) : Free q i := fun b hb h ↦ by
    obtain ⟨m, hm⟩ := hqi.mp h
    exact (hinv _).1 i (hFm (le_max_left n m) hi) b hb (hgm (le_max_right n m) hm)
  have hqs : IsSilver q := by
    refine ⟨ZFSet.sep_subset, fun i hi b hb c hc h h' ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨m, hm⟩ := hqi.mp h
      obtain ⟨n, hn⟩ := hqi.mp h'
      exact (hE.silver _ (hmem _).1).2.1 i hi b hb c hc (hgm (le_max_left m n) hm)
        (hgm (le_max_right m n) hn)
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨-, -, ⟨m, hm, hnm, h, -⟩, -⟩ := (hinv n).2
      exact ⟨m, hm, hnm, hfreeq h⟩
  -- The members of the pool which were met, one for each function on the kept places.
  let P (x a : ZFSet.{u}) := ∃ n ∈ ZFSet.omega.{u}, ∃ s ∈ S, x = ZFSet.pair n s ∧ ∃ u ∈ E, ∃ y ∈ B,
    ZFSet.pair n (ZFSet.pair u y) ∈ e ∧ ZFSet.IsFunc y (zfNat.{u} 2) s ∧ ZFSet.pair n a ∈ D ∧
      ∀ z ∈ a, z ∈ u ∨ z ∈ s
  have hP : Definable2 V P := by
    unfold P
    zfdef
  let I := ZFSet.sep (fun x ↦ ∃ a ∈ E, P x a) (ZFSet.prod ZFSet.omega S)
  have hI : I ∈ V := sep_mem_of_definable (by zfdef [hP]) (prod_mem hω hS)
  obtain ⟨c, hc, hcf, hcP⟩ := exists_selector_of_definable hI hEV hP
    fun x hx ↦ (ZFSet.mem_sep.mp hx).2
  let A := ZFSet.pairSep (fun n a ↦ ∃ s ∈ S, ZFSet.pair (ZFSet.pair n s) a ∈ c) ZFSet.omega E
  have hA : A ∈ V := pairSep_mem (by zfdef) hω hEV
  have hAi {n a} (h : ZFSet.pair n a ∈ A) : ∃ s ∈ S, ZFSet.pair n s ∈ I ∧
      a = apply c (ZFSet.pair n s) := by
    obtain ⟨_, -, _, -, he, s, hs, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨s, hs, (ZFSet.pair_mem_prod.mp (hcf.1 h)).1,
      (apply_eq_of_mem (isFunction_of_isFunc hcf) h).symm⟩
  have hPi {n : ℕ} {s a} (h : P (ZFSet.pair (zfNat n) s) a) : ZFSet.IsFunc (F n) (zfNat.{u} 2) s ∧
      ZFSet.pair (zfNat n) a ∈ D ∧ a ⊆ g n ∪ s := by
    obtain ⟨_, -, _, -, he, x, -, y, -, hxy, hs, haD, h⟩ := h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := huniq hxy
    exact ⟨hs, haD, fun z hz ↦ ZFSet.mem_union.mpr (h z hz)⟩
  refine ⟨q, hq, hqs, fun z hz ↦ hqi.mpr ⟨0, hg0 ▸ hff₀ hz⟩, A, hA, fun z hz ↦ ?_, fun n ↦
    ⟨?_, fun r hr hrs hqr ↦ ?_⟩⟩
  · obtain ⟨n, hn, a, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨s, -, hs, rfl⟩ := hAi hz
    exact (hPi (hcP _ hs)).2.1
  · obtain ⟨-, -, hfin⟩ := (mem_b3FinSubsetsIn hω).mp (hmem n).2
    have hsub : {a | ZFSet.pair (zfNat n) a ∈ A} ⊆ (fun s ↦ apply c (ZFSet.pair (zfNat n) s)) ''
        {s | ZFSet.IsFunc (F n) (zfNat.{u} 2) s} := fun a ha ↦ by
      obtain ⟨s, -, hs, rfl⟩ := hAi ha
      exact ⟨s, (hPi (hcP _ hs)).1, rfl⟩
    refine (Set.encard_le_encard hsub).trans ((Set.encard_image_le _ _).trans
      ((encard_functions _ hfin.finite).2.trans ?_))
    exact pow_le_pow_right₀ one_le_two (hcard n)
  · -- A function on the kept places which is compatible with `r`.
    have hFV : F n ∈ V := trans hB (hmem n).2
    have hFω := ((mem_b3FinSubsetsIn hω).mp (hmem n).2).2.1
    let s := ZFSet.pairSep (fun i b ↦ ZFSet.pair i b ∈ r ∨
      ((∀ c ∈ zfNat.{u} 2, ZFSet.pair i c ∉ r) ∧ b = ∅)) (F n) (zfNat 2)
    have hsV : s ∈ V := pairSep_mem (by zfdef) hFV h2
    have hsi {i b} : ZFSet.pair i b ∈ s ↔ i ∈ F n ∧ b ∈ zfNat.{u} 2 ∧ (ZFSet.pair i b ∈ r ∨
        ((∀ c ∈ zfNat.{u} 2, ZFSet.pair i c ∉ r) ∧ b = ∅)) := by
      constructor
      · intro h
        obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨h₁, h₂, h⟩
      · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
    have hsf : ZFSet.IsFunc (F n) (zfNat.{u} 2) s := by
      refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
      · obtain ⟨i, hi, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hi, hb⟩
      · by_cases h : ∃ b ∈ zfNat.{u} 2, ZFSet.pair i b ∈ r
        · obtain ⟨b, hb, hbr⟩ := h
          refine ⟨b, hsi.mpr ⟨hi, hb, .inl hbr⟩, fun d hd ↦ ?_⟩
          obtain ⟨-, hd, h | h⟩ := hsi.mp hd
          · exact hrs.2.1 i (hFω hi) d hd b hb h hbr
          · exact (h.1 b hb hbr).elim
        · push Not at h
          refine ⟨∅, hsi.mpr ⟨hi, mem_zfNat_two.mpr (.inl rfl), .inr ⟨h, rfl⟩⟩, fun d hd ↦ ?_⟩
          obtain ⟨-, hd, h' | h'⟩ := hsi.mp hd
          · exact (h d hd h').elim
          · exact h'.2
    have hsS : s ∈ S := (mem_powersetIn hC).mpr ⟨hsV, subset_cells hFω hsf⟩
    obtain ⟨a, ha, haD, hag⟩ := hfront n s hsS hsf
    have hI' : ZFSet.pair (zfNat n) s ∈ I := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hsS⟩, a, ha, _, zfNat_mem_omega n, s, hsS, rfl,
        _, (hmem n).1, _, (hmem n).2, hpe n, hsf, haD, fun z hz ↦ ZFSet.mem_union.mp (hag hz)⟩
    refine ⟨apply c (ZFSet.pair (zfNat n) s), ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _,
      apply_mem_codomain hcf hI', rfl, s, hsS, pair_apply_mem (isFunction_of_isFunc hcf)
        ((dom_eq_of_isFunc hcf).symm ▸ hI')⟩, r ∪ s, union_mem hr hsV,
      hrs.union (hmem n).2 hsf fun i b d hb hd ↦ ?_, fun z hz ↦ ZFSet.mem_union.mpr (.inl hz),
      fun z hz ↦ ?_⟩
    · obtain ⟨hi, hd, h | h⟩ := hsi.mp hd
      · exact hrs.2.1 i (hFω hi) b (ZFSet.pair_mem_prod.mp (hrs.1 hb)).2 d hd hb h
      · exact (h.1 b (ZFSet.pair_mem_prod.mp (hrs.1 hb)).2 hb).elim
    · exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp ((hPi (hcP _ hI')).2.2 hz)).imp_left
        fun h ↦ hqr (hqi.mpr ⟨n, h⟩))

end TopologyByExample.Forcing.Silver
