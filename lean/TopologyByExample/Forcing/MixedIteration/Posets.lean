/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedIteration.Basic
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
import all TopologyByExample.Forcing.Examples.MartinAxiomConsequences
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.Sacks.Luzin
import TopologyByExample.Forcing.PartitionForcing.Width

/-!
# Filling families and Martin's axiom

If a family of functions is filling then `σ`-centred posets and Souslin trees are filling posets.
A `σ`-centred poset has a centred piece with uncountably many of the indexed conditions, and a
Souslin tree adds no function `ω → ω`.

On the other hand Martin's axiom at `ℵ₁` contradicts the existence of a filling family in which
initial segments recur. Consider the finite sets `F` of indices such that, for each `n > 1`, some
`v < n` is not a value at `n` of a function with index in `F`. Two sets of size at most `i` which
have the same values at arguments up to `2i` are compatible, because more than `2i` values are
needed at larger arguments. A sufficiently generic filter gives an uncountable set of indices
which contradicts filling.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel
open PartitionForcing (definable_hasInjectionIn)

namespace Filling

variable {M : Set ZFSet.{u}} [TransitiveModel M] {f : ZFSet.{u}}

/-- Finitely many requirements which hold somewhere on a centred set hold for elements with a
common lower bound. -/
private theorem exists_centred {P : ForcingPoset M} {C : ZFSet.{u}} (hC : IsCentredIn M P C)
    {φ : ZFSet.{u} → ZFSet.{u} → Prop} (n : ℕ) (h : ∀ v ∈ zfNat.{u} n, ∃ p ∈ C, φ v p) :
    ∃ r ∈ P.P, ∀ v ∈ zfNat.{u} n, ∃ p ∈ C, φ v p ∧ P.Le r p := by
  have hF : ∃ F ∈ M, F ⊆ C ∧ IsFiniteIn M F ∧ ∀ v ∈ zfNat.{u} n, ∃ p ∈ F, φ v p := by
    induction n with
    | zero => exact ⟨∅, empty_mem M, fun x hx ↦ (ZFSet.notMem_empty x hx).elim, isFiniteIn_empty,
        fun v hv ↦ (ZFSet.notMem_empty v hv).elim⟩
    | succ n ih =>
      obtain ⟨F, hF, hFC, hFf, hFn⟩ := ih fun v hv ↦ h v (ZFSet.mem_insert_of_mem _ hv)
      obtain ⟨p, hp, hpn⟩ := h _ (ZFSet.mem_insert _ _)
      have hpM := trans P.P_mem (hC.1 hp)
      refine ⟨insert p F, insert_mem hpM hF, fun x hx ↦ ?_, isFiniteIn_insert hpM hF hFf,
        fun v hv ↦ ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
        · exact hp
        · exact hFC hx
      · rcases ZFSet.mem_insert_iff.mp hv with rfl | hv
        · exact ⟨p, ZFSet.mem_insert _ _, hpn⟩
        · obtain ⟨p, hp, h⟩ := hFn v hv
          exact ⟨p, ZFSet.mem_insert_of_mem _ hp, h⟩
  obtain ⟨F, hF, hFC, hFf, hFn⟩ := hF
  obtain ⟨r, hr, hrF⟩ := hC.2 F hF hFC hFf
  exact ⟨r, hr, fun v hv ↦ let ⟨p, hp, h⟩ := hFn v hv; ⟨p, hFC hp, h, hrF p hp⟩⟩

/-- A `σ`-centred poset is filling for every filling family. -/
theorem fillsRel_of_isSigmaCentredIn (h : Fills M (aleph1In M) f) {P : ForcingPoset M}
    (hP : IsSigmaCentredIn M P) : FillsRel M (aleph1In M) f P.P P.le := by
  intro W hW _ hu k hk
  obtain ⟨𝒞, h𝒞, hc, hcen, hcov⟩ := hP
  have h1 := aleph1In_mem (M := M)
  let R (C γ : ZFSet.{u}) := ∀ ξ ∈ aleph1In M, γ ∈ ξ → ∀ η ∈ C, ZFSet.pair ξ η ∉ W
  have hR : Definable2 M R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ ξ ∈ ρ 2, ρ 1 ∈ ξ → ∀ η ∈ ρ 0,
        ZFSet.pair ξ η ∉ ρ 3) :=
      PureDelta0.ball 2 ((PureDelta0.mem 2 0).imp
        (PureDelta0.ball 1 (PureDelta0.pair_mem 1 0 5).not))
    exact (h.toDefinable2 (M := M) [aleph1In M, W] (by simp [h1, hW])).of_iff fun _ _ ↦ Iff.rfl
  have hC : ∃ C ∈ 𝒞, ∀ γ ∈ aleph1In M, ∃ ξ ∈ aleph1In M, γ ∈ ξ ∧ ∃ η ∈ C, ZFSet.pair ξ η ∈ W := by
    by_contra! hno
    obtain ⟨α, hα, hb⟩ := exists_countable_bound h𝒞 hc hR fun C hC ↦ hno C hC
    obtain ⟨ξ, hξ, η, hη, hαξ, hW'⟩ := hu α hα
    obtain ⟨C, hC, hηC⟩ := hcov η hη
    obtain ⟨γ, hγ, h⟩ := hb C hC
    exact h ξ hξ ((isOrdinal_aleph1In.mem hξ).isTransitive _ hαξ hγ) η hηC hW'
  obtain ⟨C, hC, hCu⟩ := hC
  let S := ZFSet.sep (fun ξ ↦ ∃ η ∈ C, ZFSet.pair ξ η ∈ W) (aleph1In M)
  have hS : S ∈ M := sep_mem_of_definable ((DefinablePred.bex_const trans (trans h𝒞 hC)
    (Delta0Pred.pair_mem_const trans nonempty hW 1 0).toDefinable).of_iff fun _ _ ↦ Iff.rfl) h1
  obtain ⟨n, hn, hkn, hv⟩ := h S hS ZFSet.sep_subset (fun γ hγ ↦ by
    obtain ⟨ξ, hξ, hγξ, h⟩ := hCu γ hγ
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, h⟩, hγξ⟩) k hk
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨r, hr, hr'⟩ := exists_centred (hcen C hC)
    (φ := fun v η ↦ ∃ ξ ∈ aleph1In M, ZFSet.pair ξ η ∈ W ∧ Val f ξ (zfNat m) v) m fun v hvm ↦ by
      obtain ⟨ξ, hξ, hval⟩ := hv v hvm
      obtain ⟨hξ, η, hη, h⟩ := ZFSet.mem_sep.mp hξ
      exact ⟨η, hη, ξ, hξ, h, hval⟩
  refine ⟨_, hn, hkn, r, hr, fun v hvm ↦ ?_⟩
  obtain ⟨η, hη, ⟨ξ, hξ, hW', hval⟩, hrη⟩ := hr' v hvm
  exact ⟨ξ, hξ, η, (hcen C hC).1 hη, hW', hval, hrη⟩

/-- A family remains filling in a larger model with the same functions `ω → ω`. -/
theorem Fills.of_functions {N : Set ZFSet.{u}} [TransitiveModel N] (hs : M ⊆ N)
    {w : ZFSet.{u}} (hw : w ∈ M) (hf : f ∈ M) (h : Fills M w f)
    (hN : ∀ y ∈ N, ZFSet.IsFunc ZFSet.omega ZFSet.omega y → y ∈ M) : Fills N w f := by
  intro S hS hSw hu k hk
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  by_contra! hno
  obtain ⟨y, hy, hyf, hyR⟩ := Singular.select_rel (M := N) omega_mem omega_mem
    (R := fun n v ↦ k ∈ n → v ∈ n ∧ ∀ ξ ∈ S, ¬ Val f ξ n v)
    ((((PureDelta0.mem 2 0).imp ((PureDelta0.mem 1 0).and
      (PureDelta0.ball 3 (pureDelta0_val 5 0 1 2).not))).toDefinable2
      (M := N) [k, S, f] (by simp [hs (trans hW hk), hS, hs hf])).of_iff fun _ _ ↦ Iff.rfl)
    fun n hn ↦ by
      by_cases h : k ∈ n
      · obtain ⟨v, hv, h'⟩ := hno n hn h
        exact ⟨v, isOrdinal_omega.isTransitive _ hn hv, fun _ ↦ ⟨hv, h'⟩⟩
      · exact ⟨∅, ZFSet.omega_zero, fun h' ↦ (h h').elim⟩
  have hyM := hN y hy hyf
  let S' := ZFSet.sep (fun ξ ↦ ∀ n ∈ ZFSet.omega, k ∈ n → ∀ v ∈ ZFSet.omega, ZFSet.pair n v ∈ y →
    ¬ Val f ξ n v) w
  have hS' : S' ∈ M := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ n ∈ ρ 1, ρ 2 ∈ n → ∀ v ∈ ρ 1,
        ZFSet.pair n v ∈ ρ 3 → ¬ Val (ρ 4) (ρ 0) n v) :=
      PureDelta0.ball 1 ((PureDelta0.mem 3 0).imp (PureDelta0.ball 2
        ((PureDelta0.pair_mem 1 0 5).imp (pureDelta0_val 6 2 1 0).not)))
    exact sep_mem_of_definable ((h.toDefinable1 (M := M) [ZFSet.omega, k, y, f]
      (by simp [hW, trans hW hk, hyM, hf])).of_iff fun _ _ ↦ Iff.rfl) hw
  obtain ⟨n, hn, hkn, hv⟩ := h S' hS' ZFSet.sep_subset (fun γ hγ ↦ by
    obtain ⟨ξ, hξ, hγξ⟩ := hu γ hγ
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hSw hξ, fun n _ hkn v _ hnv ↦ (hyR n v hnv hkn).2 ξ hξ⟩, hγξ⟩)
    k hk
  obtain ⟨v, hnv, -⟩ := hyf.2 n hn
  obtain ⟨ξ, hξ, hval⟩ := hv v (hyR n v hnv hkn).1
  exact (ZFSet.mem_sep.mp hξ).2 n hn hkn v (ZFSet.pair_mem_prod.mp (hyf.1 hnv)).2 hnv hval

/-- A Souslin tree is filling for every filling family. -/
theorem fillsRel_souslinTree (N : CTM.{u}) (hf : f ∈ N.carrier)
    (h : Fills N.carrier (aleph1In N.carrier) f) {T : ZFSet.{u}} (hT : T ∈ N.carrier)
    (hTs : IsBinarySouslinTreeIn N.carrier T) :
    FillsRel N.carrier (aleph1In N.carrier) f T (b3SouslinTreePoset T hT hTs).le :=
  fillsRel_of_fills N _ (b3SouslinTreePoset_hasCCC T hT hTs) fun G hG ↦ by
    have : TransitiveModel (N.extend _ hG).carrier := (N.extend _ hG).model
    exact h.of_functions (N := (N.extend _ hG).carrier) (subset_genericExtension _ hG.one_mem)
      aleph1In_mem hf fun y hy hyf ↦ souslinTree_subset_mem N hT hTs hG hy
        (prod_mem omega_mem omega_mem) (isCountableIn_prod omega_mem omega_mem
          (hasInjectionIn_refl omega_mem) (hasInjectionIn_refl omega_mem)) hyf.1

omit [TransitiveModel M] in
/-- Two sets of indices with fewer than `n` elements together miss a value below `n`. -/
private theorem exists_missing {F F' : ZFSet.{u}} (hf : IsFunction f) {i n : ℕ} (hin : i + i < n)
    (hF : HasInjectionIn M F (zfNat i)) (hF' : HasInjectionIn M F' (zfNat i)) :
    ∃ v ∈ zfNat.{u} n, ∀ ξ ∈ F ∪ F', ¬ Val f ξ (zfNat n) v := by
  by_contra! h
  obtain ⟨g, -, hg, hgi⟩ := hF
  obtain ⟨g', -, hg', hgi'⟩ := hF'
  have h1 (v : Fin n) : ∃ c : Fin i ⊕ Fin i, ∃ ξ, Val f ξ (zfNat n) (zfNat v) ∧
      c.elim (fun a : Fin i ↦ ξ ∈ F ∧ ZFSet.pair ξ (zfNat a) ∈ g)
        (fun a : Fin i ↦ ξ ∈ F' ∧ ZFSet.pair ξ (zfNat a) ∈ g') := by
    obtain ⟨ξ, hξ, hval⟩ := h _ (zfNat_mem_iff.mpr v.isLt)
    rcases ZFSet.mem_union.mp hξ with hξ | hξ
    · obtain ⟨a, ha, -⟩ := hg.2 ξ hξ
      obtain ⟨a, hai, rfl⟩ := mem_zfNat_nat_iff.mp (ZFSet.pair_mem_prod.mp (hg.1 ha)).2
      exact ⟨.inl ⟨a, hai⟩, ξ, hval, hξ, ha⟩
    · obtain ⟨a, ha, -⟩ := hg'.2 ξ hξ
      obtain ⟨a, hai, rfl⟩ := mem_zfNat_nat_iff.mp (ZFSet.pair_mem_prod.mp (hg'.1 ha)).2
      exact ⟨.inr ⟨a, hai⟩, ξ, hval, hξ, ha⟩
  choose c x hx hc using h1
  have hinj : Function.Injective c := fun v v' he ↦ by
    have h1 := hc v
    have h2 := hc v'
    rw [he] at h1
    have hxx : x v = x v' := by
      cases hcv : c v' with
      | inl a =>
        rw [hcv] at h1 h2
        exact hgi _ h1.1 _ h2.1 _ (zfNat_mem_iff.mpr a.isLt) h1.2 h2.2
      | inr a =>
        rw [hcv] at h1 h2
        exact hgi' _ h1.1 _ h2.1 _ (zfNat_mem_iff.mpr a.isLt) h1.2 h2.2
    have h3 := hx v
    rw [hxx] at h3
    exact Fin.ext (zfNat_injective (hf.2 _ _ _ h3 (hx v')))
  have := Fintype.card_le_of_injective c hinj
  simp only [Fintype.card_fin, Fintype.card_sum] at this
  omega

/-- Finite sets of indices whose functions miss a value at each argument above one. -/
private noncomputable def missing (M : Set ZFSet.{u}) [TransitiveModel M] (f : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun F ↦ ∀ n ∈ ZFSet.omega, zfNat.{u} 1 ∈ n → ∃ v ∈ n, ∀ ξ ∈ F, ¬ Val f ξ n v)
    (nsvFinSubsetsIn M (aleph1In M))

private theorem missing_mem (hf : f ∈ M) : missing M f ∈ M := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ n ∈ ρ 1, ρ 2 ∈ n → ∃ v ∈ n, ∀ ξ ∈ ρ 0,
      ¬ Val (ρ 3) ξ n v) :=
    PureDelta0.ball 1 ((PureDelta0.mem 3 0).imp (PureDelta0.bex 0 (PureDelta0.ball 2
      (pureDelta0_val 6 0 2 1).not)))
  exact sep_mem_of_definable ((h.toDefinable1 (M := M) [ZFSet.omega, zfNat 1, f]
    (by simp [omega_mem (M := M), trans (omega_mem (M := M)) (zfNat_mem_omega 1), hf])).of_iff
      fun _ _ ↦ Iff.rfl) (nsvFinSubsetsIn_mem aleph1In_mem)

private theorem mem_missing {F : ZFSet.{u}} : F ∈ missing M f ↔
    (F ∈ M ∧ F ⊆ aleph1In M ∧ IsFiniteIn M F) ∧
      ∀ n : ℕ, 1 < n → ∃ v ∈ zfNat.{u} n, ∀ ξ ∈ F, ¬ Val f ξ (zfNat n) v := by
  rw [missing, ZFSet.mem_sep, mem_nsvFinSubsetsIn aleph1In_mem]
  refine and_congr Iff.rfl ⟨fun h n hn ↦ h _ (zfNat_mem_omega n) (zfNat_mem_iff.mpr hn),
    fun h n hn h1 ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact h n (zfNat_mem_iff.mp h1)

private theorem empty_mem_missing : (∅ : ZFSet.{u}) ∈ missing M f :=
  mem_missing.mpr ⟨⟨empty_mem M, fun x hx ↦ (ZFSet.notMem_empty x hx).elim, isFiniteIn_empty⟩,
    fun n hn ↦ ⟨zfNat 0, zfNat_mem_iff.mpr (by omega),
      fun ξ hξ ↦ (ZFSet.notMem_empty ξ hξ).elim⟩⟩

private theorem le_iff {T : ZFSet.{u}} (hT : T ∈ M) (h0 : ∅ ∈ T) {s t : ZFSet.{u}} :
    (souslinTreePoset M hT h0).Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s := by
  rw [ForcingPoset.Le]; simp only [souslinTreePoset]
  exact ⟨fun h ↦ let ⟨_, s1, hs1, t1, ht1, hEq, hsub⟩ := ZFSet.mem_sep.mp h
      let ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq; h1 ▸ h2 ▸ ⟨hs1, ht1, hsub⟩,
    fun ⟨hs, ht, hsub⟩ ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩,
      s, hs, t, ht, rfl, hsub⟩⟩

private theorem missing_union (hff : IsFunction f) {F F' : ZFSet.{u}} (hF : F ∈ missing M f)
    (hF' : F' ∈ missing M f) {i : ℕ} (hi : HasInjectionIn M F (zfNat i))
    (hi' : HasInjectionIn M F' (zfNat i))
    (h : ∀ n < i + i + 1, 1 < n → ∀ v ∈ zfNat.{u} n, (∃ ξ ∈ F', Val f ξ (zfNat n) v) →
      ∃ ξ ∈ F, Val f ξ (zfNat n) v) : F ∪ F' ∈ missing M f := by
  obtain ⟨⟨h1, h2, h3⟩, h4⟩ := mem_missing.mp hF
  obtain ⟨⟨h1', h2', h3'⟩, -⟩ := mem_missing.mp hF'
  refine mem_missing.mpr ⟨⟨union_mem h1 h1', fun x hx ↦ (ZFSet.mem_union.mp hx).elim (h2 ·) (h2' ·),
    isFiniteIn_union h1 h1' h3 h3'⟩, fun n hn ↦ ?_⟩
  by_cases hni : n < i + i + 1
  · obtain ⟨v, hv, hvF⟩ := h4 n hn
    refine ⟨v, hv, fun ξ hξ hval ↦ ?_⟩
    rcases ZFSet.mem_union.mp hξ with hξ | hξ
    · exact hvF ξ hξ hval
    · obtain ⟨ξ', hξ', hval'⟩ := h n hni hn v hv ⟨ξ, hξ, hval⟩
      exact hvF ξ' hξ' hval'
  · exact exists_missing hff (by omega) hi hi'

private theorem isFiniteIn_prod_zfNat (a b : ℕ) :
    IsFiniteIn M (ZFSet.prod (zfNat.{u} a) (zfNat.{u} b)) := by
  have hn (n : ℕ) : zfNat.{u} n ∈ M := trans omega_mem (zfNat_mem_omega n)
  induction a with
  | zero =>
    have h : ZFSet.prod (zfNat.{u} 0) (zfNat.{u} b) = ∅ := by
      refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
      obtain ⟨x, hx, -⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.notMem_empty x hx
    exact h ▸ isFiniteIn_empty
  | succ a ih =>
    have h1 : ∃ E ∈ M, IsFiniteIn M E ∧ ∀ y ∈ zfNat.{u} b, ZFSet.pair (zfNat a) y ∈ E := by
      clear ih
      induction b with
      | zero => exact ⟨∅, empty_mem M, isFiniteIn_empty, fun y hy ↦ (ZFSet.notMem_empty y hy).elim⟩
      | succ b ih =>
        obtain ⟨E, hE, hEf, h⟩ := ih
        refine ⟨insert (ZFSet.pair (zfNat a) (zfNat b)) E, insert_mem (pair_mem (hn a) (hn b)) hE,
          isFiniteIn_insert (pair_mem (hn a) (hn b)) hE hEf, fun y hy ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
        · exact ZFSet.mem_insert _ _
        · exact ZFSet.mem_insert_of_mem _ (h y hy)
    obtain ⟨E, hE, hEf, h⟩ := h1
    have hP := prod_mem (hn a) (hn b)
    refine isFiniteIn_of_subset (prod_mem (hn (a + 1)) (hn b)) (union_mem hP hE) (fun z hz ↦ ?_)
      (isFiniteIn_union hP hE ih hEf)
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · exact ZFSet.mem_union.mpr (.inr (h y hy))
    · exact ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩))

private theorem missing_hasCCC (hf : f ∈ M) (hff : IsFunction f) :
    HasCCC M (souslinTreePoset M (missing_mem hf) empty_mem_missing) := by
  intro A hA ⟨hAP, hAi⟩
  by_contra hAc
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  -- uncountably many conditions have the same bound on their size
  obtain ⟨g, hg, hgf, hgR⟩ := Singular.select_rel hA hW
    (definable_hasInjectionIn (V := M)) fun F hF ↦
      (isFiniteIn_iff_exists_hasInjectionIn_omega (mem_missing.mp (hAP hF)).1.1).mp
        (mem_missing.mp (hAP hF)).1.2.2
  obtain ⟨i, hi, hB⟩ := pigeonhole_uncountable_to_countable hA hW hg hAc
    (hasInjectionIn_refl hW) hgf
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  let B := ZFSet.sep (fun F ↦ ZFSet.pair F (zfNat i) ∈ g) A
  have hBM : B ∈ M := sep_mem_of_definable
    (((PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [zfNat i, g]
      (by simp [trans hW hi, hg])).of_iff fun _ _ ↦ Iff.rfl) hA
  let j := i + i + 1
  have hj : zfNat.{u} j ∈ M := trans hW (zfNat_mem_omega j)
  have hJ : ZFSet.prod (zfNat.{u} j) (zfNat.{u} j) ∈ M := prod_mem hj hj
  have hJO : ZFSet.prod ZFSet.omega ZFSet.omega ∈ M := prod_mem hW hW
  have hjs : zfNat.{u} j ⊆ ZFSet.omega := isOrdinal_omega.isTransitive _ (zfNat_mem_omega j)
  -- finite traces distinguish these conditions
  obtain ⟨t, ht, htf, htR⟩ := Singular.select_rel hBM (nsvFinSubsetsIn_mem hJO)
    (R := fun F s ↦ ∀ n ∈ zfNat.{u} j, ∀ v ∈ zfNat.{u} j,
      ZFSet.pair n v ∈ s ↔ ∃ ξ ∈ F, Val f ξ n v)
    ((((PureDelta0.ball 2 (PureDelta0.ball 3 ((PureDelta0.pair_mem 1 0 3).iff
      (PureDelta0.bex 2 (pureDelta0_val 6 0 2 1)))))).toDefinable2 (M := M) [zfNat j, f]
      (by simp [hj, hf])).of_iff fun _ _ ↦ Iff.rfl) fun F hF ↦ by
      have hFM := trans hBM hF
      have hd : Definable2 M (fun n v ↦ ∃ ξ ∈ F, Val f ξ n v) :=
        ((PureDelta0.bex 2 (pureDelta0_val 4 0 1 2)).toDefinable2 (M := M) [F, f]
          (by simp [hFM, hf])).of_iff fun _ _ ↦ Iff.rfl
      have hs := pairSep_mem hd hj hj
      refine ⟨_, (mem_nsvFinSubsetsIn hJO).mpr ⟨hs, fun z hz ↦ ?_,
        isFiniteIn_of_subset hs hJ pairSep_subset (isFiniteIn_prod_zfNat j j)⟩,
        fun n hn v hv ↦ pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hn, hv, h⟩⟩⟩
      obtain ⟨n, hn, v, hv, rfl⟩ := ZFSet.mem_prod.mp (pairSep_subset hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hjs hn, hjs hv⟩
  refine hB (hasInjectionIn_trans hBM (nsvFinSubsetsIn_mem hJO) hW
    ⟨t, ht, htf, fun F hF F' hF' s _ h h' ↦ ?_⟩ (isCountableIn_nsvFinSubsetsIn hJO
      (isCountableIn_prod hW hW (hasInjectionIn_refl hW) (hasInjectionIn_refl hW))))
  obtain ⟨hFA, hFi⟩ := ZFSet.mem_sep.mp hF
  obtain ⟨hFA', hFi'⟩ := ZFSet.mem_sep.mp hF'
  by_contra hne
  refine hAi F hFA F' hFA' hne ?_
  have hU := missing_union hff (hAP hFA) (hAP hFA') (hgR _ _ hFi) (hgR _ _ hFi')
    fun n hn _ v hv hvF ↦ by
      have hn' : zfNat.{u} n ∈ zfNat.{u} j := zfNat_mem_iff.mpr hn
      have hv' := (isOrdinal_omega.mem (zfNat_mem_omega j)).isTransitive _ hn' hv
      exact (htR _ _ h _ hn' v hv').mp ((htR _ _ h' _ hn' v hv').mpr hvF)
  exact ⟨F ∪ F', hU, (le_iff _ _).mpr ⟨hU, hAP hFA, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
    (le_iff _ _).mpr ⟨hU, hAP hFA', fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

private theorem singleton_mem_missing (hff : IsFunction f) {ξ : ZFSet.{u}}
    (hξ : ξ ∈ aleph1In M) : {ξ} ∈ missing M f := by
  have hξM := trans aleph1In_mem hξ
  refine mem_missing.mpr ⟨⟨singleton_mem hξM, fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hξ, ?_⟩,
    fun n hn ↦ ?_⟩
  · have h : ({ξ} : ZFSet.{u}) = insert ξ ∅ := by ext; simp
    exact h ▸ isFiniteIn_insert hξM (empty_mem M) isFiniteIn_empty
  · by_cases h : Val f ξ (zfNat n) (zfNat 0)
    · refine ⟨zfNat 1, zfNat_mem_iff.mpr hn, fun ξ' hξ' h' ↦ ?_⟩
      rw [ZFSet.mem_singleton.mp hξ'] at h'
      exact absurd (zfNat_injective (hff.2 _ _ _ h h')) (by omega)
    · exact ⟨zfNat 0, zfNat_mem_iff.mpr (by omega), fun ξ' hξ' ↦ by
        rwa [ZFSet.mem_singleton.mp hξ']⟩

private theorem missing_dense (hff : IsFunction f) (hr : Recurs (aleph1In M) f)
    {F γ : ZFSet.{u}} (hF : F ∈ missing M f) (hγ : γ ∈ aleph1In M) :
    ∃ F' ∈ missing M f, F ⊆ F' ∧ ∃ ξ ∈ F', γ ∈ ξ := by
  by_cases h0 : ∃ η, η ∈ F
  · obtain ⟨η, hη⟩ := h0
    obtain ⟨⟨hFM, hFs, hFf⟩, -⟩ := mem_missing.mp hF
    obtain ⟨i, hi, hFi⟩ := (isFiniteIn_iff_exists_hasInjectionIn_omega hFM).mp hFf
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    have hn (n : ℕ) : zfNat.{u} n ∈ M := trans omega_mem (zfNat_mem_omega n)
    obtain ⟨ξ, hξ, hγξ, h⟩ := hr η (hFs hη) _ (zfNat_mem_omega (i + 1 + (i + 1) + 1)) γ hγ
    have hξM := trans aleph1In_mem hξ
    have hs : HasInjectionIn M {ξ} (zfNat.{u} (i + 1)) := by
      have h0 : zfNat.{u} 0 ∈ zfNat.{u} (i + 1) := zfNat_mem_iff.mpr (by omega)
      refine ⟨{ZFSet.pair ξ (zfNat 0)}, singleton_mem (pair_mem hξM (hn 0)),
        ⟨fun z hz ↦ ?_, fun x hx ↦ ⟨zfNat 0, ?_, fun y hy ↦ ?_⟩⟩, fun x hx y hy _ _ _ _ ↦ ?_⟩
      · rw [ZFSet.mem_singleton.mp hz]
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, h0⟩
      · rw [ZFSet.mem_singleton.mp hx]
        exact ZFSet.mem_singleton.mpr rfl
      · exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2
      · rw [ZFSet.mem_singleton.mp hx, ZFSet.mem_singleton.mp hy]
    have hFi' := hasInjectionIn_trans hFM (hn i) (hn (i + 1)) hFi
      (hasInjectionIn_of_subset (hn i) fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
    refine ⟨F ∪ {ξ}, missing_union hff hF (singleton_mem_missing hff hξ) hFi' hs
      fun n hn _ v hv ⟨ξ', hξ', hval⟩ ↦ ⟨η, hη, ?_⟩, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
      ξ, ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl)), hγξ⟩
    rw [ZFSet.mem_singleton.mp hξ'] at hval
    exact h _ (zfNat_mem_iff.mpr hn) v (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hv) hval
  · exact ⟨_, singleton_mem_missing hff (isLimitOrdinal_aleph1In.2.2 γ hγ),
      fun x hx ↦ (h0 ⟨x, hx⟩).elim, _, ZFSet.mem_singleton.mpr rfl, ZFSet.mem_insert _ _⟩

/-- A definable family of dense sets indexed by `ω₁` belongs to the model, with size at
most `ℵ₁`. -/
theorem exists_dense_family (P : ForcingPoset M) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 M R) (hd : ∀ γ ∈ aleph1In M, P.IsDense (ZFSet.sep (R γ) P.P)) :
    ∃ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) ∧ (∀ D ∈ 𝒟, P.IsDense D) ∧
      ∀ γ ∈ aleph1In M, ZFSet.sep (R γ) P.P ∈ 𝒟 := by
  have h1 := aleph1In_mem (M := M)
  have hP := P.P_mem
  have hpow := powersetIn_mem hP
  let Q (γ D : ZFSet.{u}) := ∀ F ∈ P.P, F ∈ D ↔ R γ F
  have hQ : Definable2 M Q := (DefinablePred.ball_const trans hP
    ((PureDelta0.mem 0 2).toDefinablePred.iff
      (hR.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun _ _ ↦ Iff.rfl
  let 𝒟 := ZFSet.sep (fun D ↦ ∃ γ ∈ aleph1In M, Q γ D) (powersetIn M P.P)
  have h𝒟 : 𝒟 ∈ M := sep_mem_of_definable
    ((DefinablePred.bex_const trans h1 hQ).of_iff fun _ _ ↦ Iff.rfl) hpow
  have he {γ D : ZFSet.{u}} (hD : D ∈ 𝒟) (h : Q γ D) : D = ZFSet.sep (R γ) P.P := by
    have hs := ((mem_powersetIn hP).mp (ZFSet.mem_sep.mp hD).1).2
    ext F
    rw [ZFSet.mem_sep]
    exact ⟨fun hF ↦ ⟨hs hF, (h F (hs hF)).mp hF⟩, fun ⟨hF, hRF⟩ ↦ (h F hF).mpr hRF⟩
  have hm (γ : ZFSet.{u}) (hγ : γ ∈ aleph1In M) : ZFSet.sep (R γ) P.P ∈ 𝒟 ∧
      Q γ (ZFSet.sep (R γ) P.P) := by
    have hq : Q γ (ZFSet.sep (R γ) P.P) := fun F hF ↦
      ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hF, h⟩⟩
    have hS : ZFSet.sep (R γ) P.P ∈ M := sep_mem_of_definable
      ((DefinablePred.spec hR (trans h1 hγ)).of_iff fun _ _ ↦ Iff.rfl) hP
    exact ⟨ZFSet.mem_sep.mpr ⟨(mem_powersetIn hP).mpr ⟨hS, ZFSet.sep_subset⟩, γ, hγ, hq⟩, hq⟩
  refine ⟨𝒟, h𝒟, hasInjectionIn_of_hasSurjectionIn h𝒟 h1 ⟨_, pairSep_mem hQ h1 h𝒟,
    ⟨pairSep_subset, fun γ hγ ↦ ⟨_, pair_mem_pairSep.mpr ⟨hγ, hm γ hγ⟩, fun D hD ↦ ?_⟩⟩,
    fun D hD ↦ ?_⟩, fun D hD ↦ ?_, fun γ hγ ↦ (hm γ hγ).1⟩
  · obtain ⟨-, hD, h⟩ := pair_mem_pairSep.mp hD
    exact he hD h
  · obtain ⟨-, γ, hγ, h⟩ := ZFSet.mem_sep.mp hD
    exact ⟨γ, hγ, pair_mem_pairSep.mpr ⟨hγ, hD, h⟩⟩
  · obtain ⟨-, γ, hγ, h⟩ := ZFSet.mem_sep.mp hD
    exact he hD h ▸ hd γ hγ

/-- Martin's axiom at `ℵ₁` fails if there is a filling family in which initial segments
recur. -/
theorem not_martinAxiomAleph1In (hf : f ∈ M) (hff : IsFunction f)
    (h : Fills M (aleph1In M) f) (hr : Recurs (aleph1In M) f) : ¬ MartinAxiomAleph1In M := by
  intro hMA
  have h1 := aleph1In_mem (M := M)
  let P := souslinTreePoset M (missing_mem hf) empty_mem_missing
  have hle {s t : ZFSet.{u}} : P.Le s t ↔ s ∈ missing M f ∧ t ∈ missing M f ∧ t ⊆ s := le_iff _ _
  obtain ⟨𝒟, h𝒟, h𝒟i, h𝒟d, h𝒟m⟩ := exists_dense_family P (R := fun γ F ↦ ∃ ξ ∈ F, γ ∈ ξ)
    ((PureDelta0.bex 1 (PureDelta0.mem 1 0)).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    fun γ hγ F hF ↦ by
      obtain ⟨F', hF', hFF, h⟩ := missing_dense hff hr hF hγ
      exact ⟨F', ZFSet.mem_sep.mpr ⟨hF', h⟩, hle.mpr ⟨hF', hF, hFF⟩⟩
  have hinj : HasInjectionIn M (missing M f) (aleph1In M) :=
    hasInjectionIn_trans (missing_mem hf) (nsvFinSubsetsIn_mem h1) h1
      (hasInjectionIn_of_subset (missing_mem hf) ZFSet.sep_subset)
      (b3_hasInjectionIn_finSubsetsIn h1 h1 isCardinalIn_aleph1In omega_subset_aleph1In
        (hasInjectionIn_refl h1))
  obtain ⟨H, hH, hHP, hH1, hHu, hHd, hHm⟩ := hMA P (missing_hasCCC hf hff) hinj 𝒟 h𝒟 h𝒟i h𝒟d
  have hfil : IsFilter P {p | p ∈ H} :=
    ⟨fun p hp ↦ hHP hp, hH1, fun p q hp hq hpq ↦ hHu p hp q hq hpq,
      fun p q hp hq ↦ hHd p hp q hq⟩
  obtain ⟨n, hn, h1n, hv⟩ := h (ZFSet.sUnion H) (sUnion_mem hH) (fun ξ hξ ↦ by
      obtain ⟨F, hF, hξ⟩ := ZFSet.mem_sUnion.mp hξ
      exact (mem_missing.mp (hHP hF)).1.2.1 hξ) (fun γ hγ ↦ by
      obtain ⟨F, hF, hFD⟩ := hHm _ (h𝒟m γ hγ)
      obtain ⟨-, ξ, hξ, hγξ⟩ := ZFSet.mem_sep.mp hFD
      exact ⟨ξ, ZFSet.mem_sUnion.mpr ⟨F, hF, hξ⟩, hγξ⟩) (zfNat 1) (zfNat_mem_omega 1)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨F, hF, hFv⟩ := hfil.exists_forall_lt (φ := fun v F ↦ ∃ ξ ∈ F, Val f ξ (zfNat n) v) n
    fun v hvn ↦ by
      obtain ⟨ξ, hξ, hval⟩ := hv v hvn
      obtain ⟨F, hF, hξ⟩ := ZFSet.mem_sUnion.mp hξ
      exact ⟨F, hF, ξ, hξ, hval⟩
  obtain ⟨v, hvn, hno⟩ := (mem_missing.mp (hHP hF)).2 n (zfNat_mem_iff.mp h1n)
  obtain ⟨F', -, ⟨ξ, hξ, hval⟩, hle'⟩ := hFv v hvn
  exact hno ξ ((hle.mp hle').2.2 hξ) hval

end Filling

end TopologyByExample.Forcing
