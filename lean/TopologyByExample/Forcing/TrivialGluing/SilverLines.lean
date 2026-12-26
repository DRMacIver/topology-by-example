/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionQSet.Partition
public import TopologyByExample.Forcing.PartitionTight.Fusion
public import TopologyByExample.Forcing.SilverModels.Poset
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PPoint.LimitPairs
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.ProperModels.TraceReflect
import Mathlib.Data.Set.Finite.Lattice

/-!
# Silver forcing preserves that positive trees meet a line

Let `q ≤ₙ p` for Silver conditions if `q` extends `p` and leaves the following free places of `p`
free: those below `n` and the first one which is not below `n`. These orders allow fusion. If `D`
is dense, then some `q ≤ₙ p` has the property that `q ∪ s` lies in `D` for each function `s` from
the finite set of kept places to `2`. So Silver forcing has fusion with finitely many pieces, and it
has the one-step preservation property for lines (`preservesLines_silver`). Under the continuum
hypothesis there is a partition of Cantor space into closed sets with a tower whose lines are
preserved by Silver forcing over all larger models (`exists_lines_silver`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit PartitionForcing Silver
open ProperIteration (prod_mem_submodel)

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V)
  {f g p q r s t d i n x F D C Ω B X : ZFSet.{u}}

/-- The free places of `p` which are kept at step `n`. -/
private def Kept (n p i : ZFSet.{u}) : Prop :=
  i ∈ ZFSet.omega.{u} ∧ Free p i ∧ ∀ j ∈ i, Free p j → j ∈ n

private theorem free_anti (h : Free q i) (hpq : p ⊆ q) : Free p i :=
  fun b hb h' ↦ h b hb (hpq h')

/-- If the places kept in `p` are free in an extension `q`, then the same places are kept in
`q`. -/
private theorem kept_iff (hn : n ∈ ZFSet.omega) (hpq : p ⊆ q) (h : ∀ i, Kept n p i → Free q i) :
    Kept n q i ↔ Kept n p i := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  constructor
  · rintro ⟨hi, hq, hj⟩
    refine ⟨hi, free_anti hq hpq, ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    have key (j : ℕ) : j < i → Free p (zfNat j) → j < n := by
      induction j using Nat.strong_induction_on with
      | _ j ih =>
        intro hji hpj
        refine zfNat_mem_iff.mp (hj _ (zfNat_mem_iff.mpr hji) (h _ ⟨zfNat_mem_omega j, hpj, ?_⟩))
        intro k hk hpk
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) hk)
        have := zfNat_mem_iff.mp hk
        exact zfNat_mem_iff.mpr (ih k this (this.trans hji) hpk)
    intro j hji hpj
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hi hji)
    exact zfNat_mem_iff.mpr (key j (zfNat_mem_iff.mp hji) hpj)
  · exact fun hi ↦ ⟨hi.1, h i hi, fun j hj hq ↦ hi.2.2 j hj (free_anti hq hpq)⟩

/-- Some place which is not below `n` is kept at step `n`. -/
private theorem exists_kept (hp : IsSilver p) (n : ℕ) :
    ∃ m : ℕ, n ≤ m ∧ Kept (zfNat.{u} n) p (zfNat m) := by
  have hex : ∃ m : ℕ, n ≤ m ∧ Free p (zfNat.{u} m) := by
    obtain ⟨m, hm, hnm, hf⟩ := hp.2.2 _ (zfNat_mem_omega n)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨m, zfNat_subset_iff.mp hnm, hf⟩
  classical
  refine ⟨Nat.find hex, (Nat.find_spec hex).1, zfNat_mem_omega _, (Nat.find_spec hex).2,
    fun j hj hpj ↦ ?_⟩
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hj)
  by_contra hjn
  exact Nat.find_min hex (zfNat_mem_iff.mp hj)
    ⟨not_lt.mp fun h ↦ hjn (zfNat_mem_iff.mpr h), hpj⟩

/-- The set of the places kept at step `n`. -/
private noncomputable def keptSet (n p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun i ↦ Kept n p i) ZFSet.omega

private theorem mem_keptSet : i ∈ keptSet n p ↔ Kept n p i :=
  ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨h.1, h⟩⟩

private theorem keptSet_mem (hn : n ∈ V) (hp : p ∈ V) : keptSet n p ∈ V := by
  have h2 : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  refine sep_mem_of_definable ?_ hω
  unfold Kept Free
  zfdef

private theorem finite_keptSet (hp : IsSilver p) (n : ℕ) :
    {i | i ∈ keptSet (zfNat.{u} n) p}.Finite := by
  obtain ⟨m, hnm, -, hm, -⟩ := exists_kept hp n
  refine ((Finset.range (m + 1)).finite_toSet.image zfNat.{u}).subset fun i hi ↦ ?_
  obtain ⟨hi, -, h⟩ := mem_keptSet.mp hi
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  refine ⟨i, ?_, rfl⟩
  by_contra hlt
  have := zfNat_mem_iff.mp (h _ (zfNat_mem_iff.mpr (show m < i by simpa using hlt)) hm)
  omega

/-- The set of all `(n, (q, p))` with `q ≤ₙ p` for Silver conditions. -/
private noncomputable def silverOrd : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ y ∈ (silver hV).le, z = ZFSet.pair n y ∧
    ∃ q ∈ (silver hV).P, ∃ p ∈ (silver hV).P, y = ZFSet.pair q p ∧
      ∀ i ∈ ZFSet.omega.{u}, (∀ b ∈ zfNat.{u} 2, ZFSet.pair i b ∉ p) →
        (∀ j ∈ i, (∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∉ p) → j ∈ n) →
          ∀ b ∈ zfNat.{u} 2, ZFSet.pair i b ∉ q)
    (ZFSet.prod ZFSet.omega (silver hV).le)

private theorem mem_silverOrd : ZFSet.pair n (ZFSet.pair q p) ∈ silverOrd hV ↔
    n ∈ ZFSet.omega ∧ (silver hV).Le q p ∧ ∀ i, Kept n p i → Free q i := by
  rw [silverOrd, ZFSet.mem_sep, ZFSet.pair_mem_prod, and_assoc]
  refine and_congr_right fun hn ↦ and_congr_right fun hl ↦ ⟨?_, fun h ↦ ⟨n, hn, _, hl, rfl, q,
    ForcingPoset.Le.mem_left (poset := silver hV) hl, p,
      ForcingPoset.Le.mem_right (poset := silver hV) hl, rfl, fun i hi h1 h2 ↦ h i ⟨hi, h1, h2⟩⟩⟩
  rintro ⟨n', -, y, -, h1, q', -, p', -, h2, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
  exact fun i ⟨h3, h4, h5⟩ ↦ h i h3 h4 h5

/-- The set of all `(t, (d, q))` such that `d` is the union of `q` with the finite set `t`. -/
private noncomputable def silverPiece : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ t ∈ b3FinSubsetsIn V cells,
    ∃ y ∈ ZFSet.prod (silver hV).P (silver hV).P,
    z = ZFSet.pair t y ∧ ∃ d ∈ (silver hV).P, ∃ q ∈ (silver hV).P, y = ZFSet.pair d q ∧
      (∀ x ∈ d, x ∈ q ∨ x ∈ t) ∧ (∀ x ∈ q, x ∈ d) ∧ ∀ x ∈ t, x ∈ d)
    (ZFSet.prod (b3FinSubsetsIn V cells) (ZFSet.prod (silver hV).P (silver hV).P))

private theorem mem_silverPiece (h : ZFSet.pair t (ZFSet.pair d q) ∈ silverPiece hV) :
    d = q ∪ t := by
  obtain ⟨-, t', -, y, -, h1, d', -, q', -, h2, h3, h4, h5⟩ := ZFSet.mem_sep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
  ext x
  rw [ZFSet.mem_union]
  exact ⟨h3 x, fun h ↦ h.elim (h4 x) (h5 x)⟩

private theorem union_mem_silverPiece (ht : t ∈ b3FinSubsetsIn V cells) (hq : q ∈ (silver hV).P)
    (hd : q ∪ t ∈ (silver hV).P) : ZFSet.pair t (ZFSet.pair (q ∪ t) q) ∈ silverPiece hV := by
  have h1 := ZFSet.pair_mem_prod.mpr ⟨hd, hq⟩
  exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, h1⟩, t, ht, _, h1, rfl, _, hd, q, hq, rfl,
    fun x hx ↦ ZFSet.mem_union.mp hx, fun x hx ↦ ZFSet.mem_union.mpr (.inl hx),
      fun x hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩

/-- A function from a finite set of natural numbers to `2` is a finite set of cells in the
model. -/
private theorem function_mem (hF : F ∈ b3FinSubsetsIn V ZFSet.omega)
    (hs : ZFSet.IsFunc F (zfNat.{u} 2) s) (hsV : s ∈ V) : s ∈ b3FinSubsetsIn V cells := by
  obtain ⟨-, hFω, hfin⟩ := (mem_b3FinSubsetsIn omega_mem).mp hF
  refine (mem_b3FinSubsetsIn cells_mem).mpr ⟨hsV, subset_cells hFω hs, ?_⟩
  refine PartitionPromise.isFiniteIn_of_finite hsV ?_
  refine (hfin.finite.image fun i ↦ ZFSet.pair i (apply s i)).subset fun z hz ↦ ?_
  obtain ⟨i, hi, b, -, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hz)
  exact ⟨i, hi, congrArg (ZFSet.pair i) (apply_eq_of_mem (isFunction_of_isFunc hs) hz)⟩

/-- Each condition is compatible with some function on a given finite set of places. -/
private theorem exists_compatible (hF : F ∈ b3FinSubsetsIn V ZFSet.omega) (hr : r ∈ V)
    (hrs : IsSilver r) :
    ∃ s ∈ V, ZFSet.IsFunc F (zfNat.{u} 2) s ∧ IsSilver (r ∪ s) := by
  obtain ⟨hFV, hFω, -⟩ := (mem_b3FinSubsetsIn omega_mem).mp hF
  have h2 : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  let s := ZFSet.pairSep (fun i b ↦ ZFSet.pair i b ∈ r ∨
    ((∀ c ∈ zfNat.{u} 2, ZFSet.pair i c ∉ r) ∧ b = ∅)) F (zfNat 2)
  have hsi {i b} : ZFSet.pair i b ∈ s ↔ i ∈ F ∧ b ∈ zfNat.{u} 2 ∧ (ZFSet.pair i b ∈ r ∨
      ((∀ c ∈ zfNat.{u} 2, ZFSet.pair i c ∉ r) ∧ b = ∅)) := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, h⟩
    · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
  have hsf : ZFSet.IsFunc F (zfNat.{u} 2) s := by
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
  refine ⟨s, pairSep_mem (by zfdef) hFV h2, hsf, hrs.union hF hsf fun i b d hb hd ↦ ?_⟩
  obtain ⟨hi, hd, h | h⟩ := hsi.mp hd
  · exact hrs.2.1 i (hFω hi) b (ZFSet.pair_mem_prod.mp (hrs.1 hb)).2 d hd hb h
  · exact (h.1 b (ZFSet.pair_mem_prod.mp (hrs.1 hb)).2 hb).elim

/-- A dense set is met with each function on a finite set of free places. -/
private theorem exists_extension (hp : p ∈ (silver hV).P)
    (hden : ∀ r, (silver hV).Le r p → ∃ d ∈ D, (silver hV).Le d r)
    (hF : F ∈ b3FinSubsetsIn V ZFSet.omega) (hfree : ∀ i ∈ F, Free p i) :
    ∃ q, (silver hV).Le q p ∧ (∀ i ∈ F, Free q i) ∧
      ∀ s, ZFSet.IsFunc F (zfNat.{u} 2) s → q ∪ s ∈ (silver hV).P ∧ ∃ a ∈ D, a ⊆ q ∪ s := by
  obtain ⟨hFV, hFω, hfin⟩ := (mem_b3FinSubsetsIn omega_mem).mp hF
  have h2 : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have hsV {s : ZFSet.{u}} (hs : ZFSet.IsFunc F (zfNat.{u} 2) s) : s ∈ V := by
    suffices h : {z | z ∈ s}.Finite by
      obtain ⟨A, hA, hAs⟩ := finite_mem (V := V) h fun z hz ↦
        TransitiveModel.trans cells_mem (subset_cells hFω hs hz)
      exact (ZFSet.ext hAs : A = s) ▸ hA
    refine (hfin.finite.image fun i ↦ ZFSet.pair i (apply s i)).subset fun z hz ↦ ?_
    obtain ⟨i, hi, b, -, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hz)
    exact ⟨i, hi, congrArg (ZFSet.pair i) (apply_eq_of_mem (isFunction_of_isFunc hs) hz)⟩
  have hun {g s : ZFSet.{u}} (hg : g ∈ (silver hV).P) (hgF : ∀ i ∈ F, Free g i)
      (hs : ZFSet.IsFunc F (zfNat.{u} 2) s) : g ∪ s ∈ (silver hV).P := by
    obtain ⟨hgV, hgs⟩ := (mem_silver hV).mp hg
    exact (mem_silver hV).mpr ⟨union_mem hgV (hsV hs), hgs.union hF hs fun i b c hb hc ↦
      (hgF i (ZFSet.pair_mem_prod.mp (hs.1 hc)).1 b (ZFSet.pair_mem_prod.mp (hgs.1 hb)).2
        hb).elim⟩
  have key (S : Set ZFSet.{u}) (hS : S.Finite) : (∀ s ∈ S, ZFSet.IsFunc F (zfNat.{u} 2) s) →
      ∃ q, (silver hV).Le q p ∧ (∀ i ∈ F, Free q i) ∧ ∀ s ∈ S, ∃ a ∈ D, a ⊆ q ∪ s := by
    induction S, hS using Set.Finite.induction_on with
    | empty => exact fun _ ↦ ⟨p, .refl hp, hfree, fun _ h ↦ h.elim⟩
    | @insert s S _ _ ih =>
      intro hs
      obtain ⟨g, hg, hgF, h⟩ := ih fun t ht ↦ hs t (.inr ht)
      have hsF := hs s (.inl rfl)
      have hgs := hun hg.mem_left hgF hsF
      obtain ⟨hg1, hp1, hpg⟩ := (silver_le hV).mp hg
      obtain ⟨a, ha, hga⟩ := hden _ ((silver_le hV).mpr ⟨(mem_silver hV).mp hgs, hp1,
        fun z hz ↦ ZFSet.mem_union.mpr (.inl (hpg hz))⟩)
      obtain ⟨⟨haV, has⟩, -, hga⟩ := (silver_le hV).mp hga
      have hgc : g ⊆ cut a F := subset_cut (fun z hz ↦ hga (ZFSet.mem_union.mpr (.inl hz))) hgF
      refine ⟨cut a F, (silver_le hV).mpr ⟨⟨sep_mem_of_definable (by zfdef) haV,
        has.mono cut_subset⟩, hp1, fun z hz ↦ hgc (hpg hz)⟩, fun i hi ↦ free_cut hi, ?_⟩
      rintro t (rfl | ht)
      · exact ⟨a, ha, has.subset_cut_union hFω hsF
          fun z hz ↦ hga (ZFSet.mem_union.mpr (.inr hz))⟩
      · obtain ⟨c, hc, h⟩ := h t ht
        exact ⟨c, hc, fun z hz ↦ ZFSet.mem_union.mpr
          ((ZFSet.mem_union.mp (h hz)).imp_left (hgc ·))⟩
  obtain ⟨q, hq, hqF, h⟩ := key _ (encard_functions F hfin.finite).1 fun s hs ↦ hs
  exact ⟨q, hq, hqF, fun s hs ↦ ⟨hun hq.mem_left hqF hs, h s hs⟩⟩

/-- **Silver forcing** has fusion with finitely many pieces. -/
private theorem fusing_silver :
    Fusing V (silver hV) (silverOrd hV) (silverPiece hV) (b3FinSubsetsIn V cells) where
  mem := by
    have h1 := (silver hV).P_mem
    have h2 := (silver hV).le_mem
    have h3 : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
    have hω : ZFSet.omega.{u} ∈ V := omega_mem
    exact sep_mem_of_definable (by zfdef) (prod_mem hω h2)
  le _ _ _ h := ((mem_silverOrd hV).mp h).2.1
  refl n p hp := (mem_silverOrd hV).mpr ⟨zfNat_mem_omega n, .refl hp, fun _ h ↦ h.2.1⟩
  trans n r q p h h' := by
    obtain ⟨hn, h1, h2⟩ := (mem_silverOrd hV).mp h
    obtain ⟨-, h3, h4⟩ := (mem_silverOrd hV).mp h'
    exact (mem_silverOrd hV).mpr ⟨hn, h1.trans h3, fun i hi ↦
      h2 i ((kept_iff hn ((silver_le hV).mp h3).2.2 h4).mpr hi)⟩
  fuse f hf hff h := by
    have h1 := (silver hV).P_mem
    have hω : ZFSet.omega.{u} ∈ V := omega_mem
    have hm (n : ℕ) : apply f (zfNat n) ∈ (silver hV).P :=
      apply_mem_codomain hff (zfNat_mem_omega n)
    have hs (n : ℕ) := ((mem_silver hV).mp (hm n)).2
    have hstep (n : ℕ) := (mem_silverOrd hV).mp (h n)
    have hgm {m n : ℕ} (h : m ≤ n) : apply f (zfNat m) ⊆ apply f (zfNat n) := by
      induction h with
      | refl => exact fun _ h ↦ h
      | step _ ih => exact fun z hz ↦ ((silver_le hV).mp (hstep _).2.1).2.2 (ih hz)
    have hK {m n : ℕ} (h : m ≤ n) {i : ZFSet.{u}} (hi : Kept (zfNat m) (apply f (zfNat m)) i) :
        Kept (zfNat n) (apply f (zfNat n)) i := by
      induction h with
      | refl => exact hi
      | @step n _ ih =>
        obtain ⟨h2, h3, h4⟩ := (kept_iff (zfNat_mem_omega n)
          ((silver_le hV).mp (hstep n).2.1).2.2 (hstep n).2.2).mpr ih
        exact ⟨h2, h3, fun j hj hf ↦ zfNat_subset_iff.mpr n.le_succ (h4 j hj hf)⟩
    let q := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ (silver hV).P,
      ZFSet.pair n x ∈ f ∧ z ∈ x) cells
    have hqi {z} : z ∈ q ↔ ∃ n : ℕ, z ∈ apply f (zfNat n) := by
      refine ZFSet.mem_sep.trans ⟨?_, fun ⟨n, hn⟩ ↦ ⟨(hs n).1 hn, zfNat n, zfNat_mem_omega n, _,
        hm n, pair_apply_mem (isFunction_of_isFunc hff)
          ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n), hn⟩⟩
      rintro ⟨-, n, hn, x, -, h, hz⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨n, (apply_eq_of_mem (isFunction_of_isFunc hff) h).symm ▸ hz⟩
    have hfree {n : ℕ} {i} (hi : Kept (zfNat n) (apply f (zfNat n)) i) : Free q i :=
      fun b hb h ↦ by
        obtain ⟨m, hm⟩ := hqi.mp h
        exact (hK (le_max_left n m) hi).2.1 b hb (hgm (le_max_right n m) hm)
    have hqs : IsSilver q := by
      refine ⟨ZFSet.sep_subset, fun i hi b hb c hc h h' ↦ ?_, fun n hn ↦ ?_⟩
      · obtain ⟨m, hm⟩ := hqi.mp h
        obtain ⟨n, hn⟩ := hqi.mp h'
        exact (hs _).2.1 i hi b hb c hc (hgm (le_max_left m n) hm) (hgm (le_max_right m n) hn)
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        obtain ⟨m, hnm, hk⟩ := exists_kept (hs n) n
        exact ⟨_, zfNat_mem_omega m, zfNat_subset_iff.mpr hnm, hfree hk⟩
    have hqP : q ∈ (silver hV).P := (mem_silver hV).mpr
      ⟨sep_mem_of_definable (by zfdef) cells_mem, hqs⟩
    exact ⟨q, hqP, fun n ↦ (mem_silverOrd hV).mpr ⟨zfNat_mem_omega n, (silver_le hV).mpr
      ⟨(mem_silver hV).mp hqP, (mem_silver hV).mp (hm n), fun z hz ↦ hqi.mpr ⟨n, hz⟩⟩,
        fun i hi ↦ hfree hi⟩⟩
  func _ _ _ _ h h' := (mem_silverPiece hV h).trans (mem_silverPiece hV h').symm
  fin D hD hDP hopen p hp hden n := by
    obtain ⟨hpV, hps⟩ := (mem_silver hV).mp hp
    have hF : keptSet (zfNat n) p ∈ b3FinSubsetsIn V ZFSet.omega := by
      have h1 := keptSet_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n)) hpV
      exact (mem_b3FinSubsetsIn omega_mem).mpr ⟨h1, ZFSet.sep_subset,
        PartitionPromise.isFiniteIn_of_finite h1 (finite_keptSet hps n)⟩
    obtain ⟨q, hqp, hqF, h⟩ := exists_extension hV hp hden hF
      fun i hi ↦ (mem_keptSet.mp hi).2.1
    have hfin := ((mem_b3FinSubsetsIn omega_mem).mp hF).2.2.finite
    refine ⟨q, (mem_silverOrd hV).mpr ⟨zfNat_mem_omega n, hqp, fun i hi ↦
      hqF i (mem_keptSet.mpr hi)⟩,
      (q ∪ ·) '' {s | s ∈ V ∧ ZFSet.IsFunc (keptSet (zfNat n) p) (zfNat.{u} 2) s},
      (Set.Finite.subset (encard_functions _ hfin).1 Set.inter_subset_right).image _, ?_,
      fun r hr ↦ ?_⟩
    · rintro _ ⟨s, ⟨hsV, hs⟩, rfl⟩
      obtain ⟨h1, a, ha, h2⟩ := h s hs
      have hsI := function_mem hF hs hsV
      exact ⟨hopen a ha _ ((silver_le hV).mpr ⟨(mem_silver hV).mp h1,
        (mem_silver hV).mp (hDP ha), h2⟩), s, hsI,
          union_mem_silverPiece hV hsI hqp.mem_left h1⟩
    · obtain ⟨⟨hrV, hrs⟩, -, hqr⟩ := (silver_le hV).mp hr
      obtain ⟨s, hsV, hs, h1⟩ := exists_compatible hF hrV hrs
      have h2 : r ∪ s ∈ V ∧ IsSilver (r ∪ s) := ⟨union_mem hrV hsV, h1⟩
      refine ⟨_, ⟨s, ⟨hsV, hs⟩, rfl⟩, r ∪ s, (silver_le hV).mpr ⟨h2, ⟨hrV, hrs⟩,
        fun z hz ↦ ZFSet.mem_union.mpr (.inl hz)⟩, (silver_le hV).mpr ⟨h2,
          (mem_silver hV).mp (h s hs).1, fun z hz ↦ ?_⟩⟩
      exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hz).imp_left (hqr ·))

/-- The finite subsets of a set of a model are the same in all larger models. -/
private theorem finSubsets_eq {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (h : V ⊆ W) {A : ZFSet.{u}} (hA : A ∈ V) : b3FinSubsetsIn W A = b3FinSubsetsIn V A := by
  ext F
  rw [mem_b3FinSubsetsIn hA, mem_b3FinSubsetsIn (h hA)]
  constructor
  · rintro ⟨-, hFA, hF⟩
    have hfin : {x | x ∈ F}.Finite := hF.finite
    obtain ⟨F', hF', he⟩ := finite_mem hfin fun x hx ↦ TransitiveModel.trans hA (hFA hx)
    obtain rfl : F' = F := ZFSet.ext he
    exact ⟨hF', hFA, PartitionPromise.isFiniteIn_of_finite hF' hfin⟩
  · rintro ⟨hFV, hFA, hF⟩
    exact ⟨h hFV, hFA, PartitionPromise.isFiniteIn_of_finite (h hFV) hF.finite⟩

/-- **Silver forcing** has the one-step preservation property for lines, for each parameter `X`
such that suitable submodels containing `X` contain the set of finite sets of cells. -/
theorem preservesLines_silver {W : CTM.{u}} (hW : M.carrier ⊆ W.carrier)
    (hX : ∀ θ N, ArithModel W.carrier θ N → X ∈ N → b3FinSubsetsIn W.carrier cells.{u} ∈ N) :
    PreservesLines W.carrier (silver hW) C Ω B X := by
  refine preservesLines_of_fusing (fusing_silver hW) fun θ N A hP hl hXN ↦ ?_
  have hm := A.model
  have hne := A.nonempty
  have hω := A.omega
  have hI := hX θ N A hXN
  have h2 : zfNat.{u} 2 ∈ N := A.nat 2
  have hPP := prod_mem_submodel hm hP hP
  refine ⟨sep_mem_model hm (prod_mem_submodel hm hω hl) (by bdef hne),
    sep_mem_model hm (prod_mem_submodel hm hI hPP) (by bdef hne), hI, fun t ht ↦ ?_⟩
  obtain ⟨-, htc, hfin⟩ := (mem_b3FinSubsetsIn cells_mem).mp ht
  refine mem_of_finite hm hne hfin.finite fun z hz ↦ ?_
  obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (htc hz)
  have hωs := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 hne
  exact elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2 (hωs hi)
    (hωs (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb))

/-- Under the continuum hypothesis there are a tower and a family of closed sets whose lines are
preserved by Silver forcing over all larger models. The parameter can be chosen such that suitable
submodels which contain it also contain a given set `Y`. -/
theorem exists_lines_silver (hCH : CHIn M.carrier) {Y : ZFSet.{u}} (hY : Y ∈ M.carrier) :
    ∃ C B A e X : ZFSet.{u}, PartitionQSet.Lines M.carrier C B A e X ∧
      (∀ {W : CTM.{u}} (hW : M.carrier ⊆ W.carrier),
        PreservesLines W.carrier (silver hW) C (Index M.carrier) B X) ∧
      ∀ (W : Set ZFSet.{u}) [TransitiveModel W] (θ N : ZFSet.{u}),
        ArithModel W θ N → X ∈ N → Y ∈ N := by
  obtain ⟨C, B, A, e, _, L⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨X, L, hX⟩ := L.withParam (pair_mem (b3FinSubsetsIn_mem (cells_mem (V := M.carrier))) hY)
  have hp (W : Set ZFSet.{u}) [TransitiveModel W] (θ N : ZFSet.{u}) (hm : ArithModel W θ N)
      (hN : X ∈ N) := elemSubmodel_pair_proj_mem hm.model.mem hm.model.regular hm.model.elem.2.2
        (hX W θ N hm hN)
  refine ⟨C, B, A, e, X, L, fun {W} hW ↦ preservesLines_silver hW fun θ N hm hN ↦ ?_,
    fun W _ θ N hm hN ↦ (hp W θ N hm hN).2⟩
  rw [finSubsets_eq hW cells_mem]
  exact (hp W.carrier θ N hm hN).1

end TopologyByExample.Forcing.PartitionTight
