/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelGuideSeed
public import TopologyByExample.Forcing.CaptureTraces.Represent

/-!
# Base-stage Borel positivity extension (`δ = ∅`) from `Construction`

Proves the `δ = ∅` base case of Statement 3
(`notes/forcing/eight-models/extensions.md` lines 175–183) directly from a
perfect-tree construction `c : Construction V` using `CaptureTraces.represent`,
`BorelGuideSeed.borel_fix_right`, and an `ω`-step closure of countable
thresholds `β_0 < β_1 < … < ω₁`:

1. `construction_pos_ext`: for every `r l : ℕ` and
   `S ∈ borel V c.X (zfNat (r + l))`, there exists a countable set `D₀ ∈ V`,
   `D₀ ⊆ c.X`, such that for every `x ∈ tuples V c.X (zfNat r)`:
   `Positive (S_x) ↔ ∃ y ∈ tuples l, Distinct y ∧ Avoids y D₀ ∧ disj x y ∧
    concatTuple r l x y ∈ S`.
2. `construction_pos_ext_B`: cone-restricted version (`y ∈ B`) obtained by
   applying `construction_pos_ext` to `S ∩ liftTail B`.
3. `construction_pos_ext_swap`: swapped-coordinate version (`z ∈ tuples l`,
   `u ∈ tuples m`) obtained by applying `construction_pos_ext` to the
   swapped Borel set.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta CaptureBorelStep

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_Vcpe (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-- Helper: `c.old α ⊆ c.old β` when `α ∈ β ∈ aleph1In V`. -/
private theorem c_old_sub_of_mem (c : Construction V) {α β : ZFSet.{u}}
    (hβ : β ∈ aleph1In V) (hαβ : α ∈ β) : c.old α ⊆ c.old β :=
  c.old_mono ((isOrdinal_aleph1In.mem hβ).isTransitive α hαβ)

/-- Helper: definability of `Represents c (zfNat m) T E γ`. -/
private theorem def_represents_cpe (c : Construction V) (m : ℕ) :
    Definable3 V fun T E γ ↦ Represents c (zfNat m) T E γ := by
  have _ := zfNat_mem_Vcpe (V := V) m
  have _ := c.forest.mem
  have h : Definable3 V fun T E γ ↦
      ∀ t ∈ V, Late c (zfNat m) γ t → (t ∈ T ↔ ∃ p ∈ E, On (zfNat m) t p) := by
    zfdef [def_late c, definable_on]
  exact h.of_iff fun _ _ ↦
    ⟨fun H t ht ↦ H t (TransitiveModel.trans
        (tuples_mem _ c.mem_X _ (zfNat_mem_Vcpe m)) ht.1) ht,
     fun H t _ ht ↦ H t ht⟩

/-- Helper: finite union of countable ordinals in `aleph1In V` is bounded in `aleph1In V`. -/
private theorem exists_upper_aleph1_list {αs : List ZFSet.{u}}
    (hα : ∀ α ∈ αs, α ∈ aleph1In V) :
    ∃ β ∈ aleph1In V, ∀ α ∈ αs, α ∈ β := by
  induction αs with
  | nil => exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun _ h ↦ nomatch h⟩
  | cons a as ih =>
    obtain ⟨β, hβ, hall⟩ := ih fun α h ↦ hα α (List.mem_cons_of_mem a h)
    obtain ⟨γ, hγ, haγ, hβγ⟩ := higher (hα a (List.mem_cons_self ..)) hβ
    refine ⟨γ, hγ, fun α h ↦ ?_⟩
    rcases List.mem_cons.mp h with rfl | h'
    · exact haγ
    · exact (isOrdinal_aleph1In.mem hγ).isTransitive β hβγ (hall α h')

/-- Helper: `tuples V A (zfNat r)` is countable in `V` whenever `A ∈ V` is countable in `V`. -/
private theorem tuples_countable_in_V {A : ZFSet.{u}} (hA : A ∈ V) (hc : IsCountableIn V A) :
    ∀ r : ℕ, IsCountableIn V (tuples V A (zfNat r))
  | 0 => by
    have hTm : tuples V A (zfNat 0) ∈ V := tuples_mem _ hA _ (zfNat_mem_Vcpe 0)
    have hsub : tuples V A (zfNat 0) ⊆ {∅} := fun t ht ↦ by
      refine ZFSet.mem_singleton.mpr (ZFSet.ext fun z ↦
        ⟨fun hz ↦ ?_, fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩)
      obtain ⟨i, hi, _, _, rfl⟩ :=
        ZFSet.mem_prod.mp (((mem_tuples hA (zfNat_mem_omega 0)).mp ht).1 hz)
      exact (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim
    exact isCountableIn_of_subset hTm (singleton_mem (empty_mem V)) hsub
      (isCountableIn_of_hasInjectionIn (singleton_mem (empty_mem V)) omega_mem
        ⟨ZFSet.pairSep (fun _ y ↦ y = zfNat 0) {∅} ZFSet.omega.{u},
          pairSep_mem (by have _ := zfNat_mem_Vcpe (V := V) 0; zfdef)
            (singleton_mem (empty_mem V)) omega_mem,
          ⟨Filling.pairSep_subset, fun x hx ↦ ⟨zfNat 0,
            Filling.pair_mem_pairSep.mpr ⟨hx, zfNat_mem_omega 0, rfl⟩,
            fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2⟩⟩,
          fun x₁ h1 x₂ h2 _ _ _ _ ↦
            (ZFSet.mem_singleton.mp h1).trans (ZFSet.mem_singleton.mp h2).symm⟩
        isCountableIn_omega)
  | r + 1 => by
    have hih := tuples_countable_in_V hA hc r
    have hTr := tuples_mem _ hA _ (zfNat_mem_Vcpe r)
    have hTr1 := tuples_mem _ hA _ (zfNat_mem_Vcpe (r + 1))
    have hprod_c : IsCountableIn V (ZFSet.prod (tuples V A (zfNat r)) A) :=
      isCountableIn_of_hasInjectionIn (prod_mem hTr hA)
        (prod_mem omega_mem omega_mem)
        (by
          obtain ⟨f, hfm, hfi⟩ := hih
          obtain ⟨g, hgm, hgi⟩ := hc
          have hdef : Definable2 V fun p q ↦
              ∃ u ∈ tuples V A (zfNat r), ∃ a ∈ A, p = ZFSet.pair u a ∧
                q = ZFSet.pair (apply f u) (apply g a) := by
            have _ := hfm; have _ := hgm
            zfdef [def_app (V := V), app_mem (V := V)]
          exact ⟨ZFSet.pairSep (fun p q ↦
              ∃ u ∈ tuples V A (zfNat r), ∃ a ∈ A, p = ZFSet.pair u a ∧
                q = ZFSet.pair (apply f u) (apply g a))
              (ZFSet.prod (tuples V A (zfNat r)) A) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
            pairSep_mem hdef (prod_mem hTr hA) (prod_mem omega_mem omega_mem),
            ⟨Filling.pairSep_subset, fun p hp ↦ by
              obtain ⟨u, hu, a, ha, rfl⟩ := ZFSet.mem_prod.mp hp
              refine ⟨ZFSet.pair (apply f u) (apply g a),
                Filling.pair_mem_pairSep.mpr ⟨hp,
                  ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hfi.1 hu,
                    apply_mem_codomain hgi.1 ha⟩,
                  u, hu, a, ha, rfl, rfl⟩,
                fun q hq ↦ by
                  obtain ⟨_, _, u', _, a', _, hp', hq'⟩ := Filling.pair_mem_pairSep.mp hq
                  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'; exact hq'⟩⟩,
            fun p₁ _ p₂ _ _ _ h1 h2 ↦ by
              obtain ⟨_, _, u₁, hu₁, a₁, ha₁, rfl, hq₁⟩ := Filling.pair_mem_pairSep.mp h1
              obtain ⟨_, _, u₂, hu₂, a₂, ha₂, rfl, hq₂⟩ := Filling.pair_mem_pairSep.mp h2
              obtain ⟨hf1, hg1⟩ := ZFSet.pair_inj.mp (hq₁.symm.trans hq₂)
              have hu := hfi.2 u₁ hu₁ u₂ hu₂ (apply f u₁) (apply_mem_codomain hfi.1 hu₁)
                (CaptureVertices.graph hfi.1 hu₁) (hf1 ▸ CaptureVertices.graph hfi.1 hu₂)
              have ha := hgi.2 a₁ ha₁ a₂ ha₂ (apply g a₁) (apply_mem_codomain hgi.1 ha₁)
                (CaptureVertices.graph hgi.1 ha₁) (hg1 ▸ CaptureVertices.graph hgi.1 ha₂)
              rw [hu, ha]⟩)
        (isCountableIn_of_hasInjectionIn (prod_mem omega_mem omega_mem) omega_mem
          hasInjectionIn_omega_prod_omega isCountableIn_omega)
    have hdef_split : Definable2 V fun t p ↦
        ∃ u ∈ tuples V A (zfNat r), ∃ a ∈ A,
          p = ZFSet.pair u a ∧
          (∀ i ∈ zfNat r, apply u i = apply t i) ∧ a = apply t (zfNat r) := by
      have _ := hTr; have _ := hA; have _ := zfNat_mem_Vcpe (V := V) r
      zfdef [def_app (V := V), app_mem (V := V)]
    refine isCountableIn_of_hasInjectionIn hTr1 (prod_mem hTr hA)
      ⟨ZFSet.pairSep (fun t p ↦
          ∃ u ∈ tuples V A (zfNat r), ∃ a ∈ A,
            p = ZFSet.pair u a ∧
            (∀ i ∈ zfNat r, apply u i = apply t i) ∧ a = apply t (zfNat r))
        (tuples V A (zfNat (r + 1))) (ZFSet.prod (tuples V A (zfNat r)) A),
      pairSep_mem hdef_split hTr1 (prod_mem hTr hA),
      ⟨Filling.pairSep_subset, fun t ht ↦ ?_⟩,
      fun t₁ ht₁ t₂ ht₂ _ _ h1 h2 ↦ ?_⟩ hprod_c
    · have hft := (mem_tuples hA (zfNat_mem_omega (r + 1))).mp ht
      let u := zfFinSeq r fun i : Fin r ↦ apply t (zfNat i.val)
      have hut : u ∈ tuples V A (zfNat r) :=
        (mem_tuples hA (zfNat_mem_omega r)).mpr (tuple_func fun i ↦
          apply_mem_codomain hft (index_mem ⟨i.val, by omega⟩))
      have ha : apply t (zfNat r) ∈ A :=
        apply_mem_codomain hft (index_mem ⟨r, Nat.lt_succ_self r⟩)
      have hagree : ∀ i ∈ zfNat r, apply u i = apply t i := fun i hi ↦ by
        obtain ⟨q, rfl⟩ := index_cases hi; exact tuple_apply _ q
      refine ⟨ZFSet.pair u (apply t (zfNat r)),
        Filling.pair_mem_pairSep.mpr ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hut, ha⟩,
          u, hut, apply t (zfNat r), ha, rfl, hagree, rfl⟩,
        fun p hp ↦ ?_⟩
      obtain ⟨_, _, u', hu', a', _, rfl, hagree', rfl⟩ := Filling.pair_mem_pairSep.mp hp
      have hu_eq : u' = u :=
        func_ext ((mem_tuples hA (zfNat_mem_omega r)).mp hu')
          ((mem_tuples hA (zfNat_mem_omega r)).mp hut) fun i hi ↦
          (hagree' i hi).trans (hagree i hi).symm
      rw [hu_eq]
    · obtain ⟨_, _, u₁, _, a₁, _, rfl, hag₁, ha₁⟩ := Filling.pair_mem_pairSep.mp h1
      obtain ⟨_, _, u₂, _, a₂, _, he, hag₂, ha₂⟩ := Filling.pair_mem_pairSep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have hf1 := (mem_tuples hA (zfNat_mem_omega (r + 1))).mp ht₁
      have hf2 := (mem_tuples hA (zfNat_mem_omega (r + 1))).mp ht₂
      refine func_ext hf1 hf2 fun i hi ↦ ?_
      rcases ZFSet.mem_insert_iff.mp hi with rfl | hir
      · exact ha₁.symm.trans ha₂
      · exact (hag₁ i hir).symm.trans (hag₂ i hir)

/-- Helper: reindexing map for substituting coordinates `i ∈ I` from a
parameter tuple `a ∈ tuples V X (zfNat r)` and collapsing `i ∉ I` via
`π : Fin r → Fin k`. -/
private def substMap (r l k : ℕ) (π : Fin r → Fin k) (I : Finset (Fin r))
    (i : Fin (r + l)) : Fin ((k + l) + r) :=
  if h : i.val < r then
    if ⟨i.val, h⟩ ∈ I then ⟨(k + l) + i.val, by omega⟩
    else ⟨(π ⟨i.val, h⟩).val, by have := (π ⟨i.val, h⟩).isLt; omega⟩
  else ⟨k + (i.val - r), by omega⟩

/-- Helper: reindexing map when ALL coordinates `i : Fin r` lie in `I` (`k = 0`). -/
private def substMapAll (r l : ℕ) (i : Fin (r + l)) : Fin (l + r) :=
  if h : i.val < r then ⟨l + i.val, by omega⟩ else ⟨i.val - r, by have := i.isLt; omega⟩

/-- Helper: substituted Borel set `S_{I, k, π, a} ⊆ tuples V X (zfNat (k + l))`
defined via `borel_reindex` + `borel_fix_right`. -/
private def substBorel (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (r l k : ℕ) (π : Fin r → Fin k) (I : Finset (Fin r)) (S a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦
    ∃ w ∈ tuples V X (zfNat (r + l)), w ∈ S ∧
      ∀ i : Fin (r + l), apply w (zfNat i.val) =
        if (substMap r l k π I i).val < k + l
        then apply t (zfNat (substMap r l k π I i).val)
        else apply a (zfNat ((substMap r l k π I i).val - (k + l))))
    (tuples V X (zfNat (k + l)))

/-- Equivalence of `substBorel` with `borel_fix_right ∘ borel_reindex`. -/
private theorem substBorel_eq_fix {X S a : ZFSet.{u}} (hx : X ∈ V)
    (r l k : ℕ) (π : Fin r → Fin k) (I : Finset (Fin r))
    (ha : a ∈ tuples V X (zfNat r)) :
    substBorel V X r l k π I S a =
      ZFSet.sep (fun t ↦ concatTuple (k + l) r t a ∈
        ZFSet.sep (fun w ↦ reindexTuple ((k + l) + r) (r + l) (substMap r l k π I) w ∈ S)
          (tuples V X (zfNat ((k + l) + r))))
        (tuples V X (zfNat (k + l))) := by
  ext t; simp only [substBorel, ZFSet.mem_sep]
  refine and_congr_right fun ht ↦ ?_
  have hct := concatTuple_mem_tuples hx ht ha
  let w₀ := reindexTuple ((k + l) + r) (r + l) (substMap r l k π I) (concatTuple (k + l) r t a)
  have hw₀t : w₀ ∈ tuples V X (zfNat (r + l)) :=
    reindexTuple_mem_tuples hx (substMap r l k π I) hct
  have hw₀_app : ∀ i : Fin (r + l), apply w₀ (zfNat i.val) =
      if (substMap r l k π I i).val < k + l
      then apply t (zfNat (substMap r l k π I i).val)
      else apply a (zfNat ((substMap r l k π I i).val - (k + l))) := fun i ↦ by
    rw [apply_reindexTuple (substMap r l k π I) _ i]
    change apply (zfFinSeq ((k + l) + r) fun u : Fin ((k + l) + r) ↦
      if u.val < k + l then apply t (zfNat u.val)
      else apply a (zfNat (u.val - (k + l)))) (zfNat (substMap r l k π I i).val) = _
    rw [tuple_apply (i := substMap r l k π I i)]
  constructor
  · rintro ⟨w, hwt, hwS, hall⟩
    have heq : w = w₀ := func_ext ((mem_tuples hx (zfNat_mem_omega (r + l))).mp hwt)
      ((mem_tuples hx (zfNat_mem_omega (r + l))).mp hw₀t) fun idx hidx ↦ by
        obtain ⟨i, rfl⟩ := index_cases hidx; exact (hall i).trans (hw₀_app i).symm
    exact ⟨hct, by change w₀ ∈ S; rw [← heq]; exact hwS⟩
  · rintro ⟨_, hw₀S⟩
    exact ⟨w₀, hw₀t, hw₀S, hw₀_app⟩

/-- `substBorel` belongs to `borel V X (zfNat (k + l))`. -/
private theorem substBorel_borel {X S a : ZFSet.{u}} (hx : X ∈ V)
    (r l k : ℕ) (π : Fin r → Fin k) (I : Finset (Fin r))
    (hS : S ∈ borel V X (zfNat (r + l))) (ha : a ∈ tuples V X (zfNat r)) :
    substBorel V X r l k π I S a ∈ borel V X (zfNat (k + l)) := by
  rw [substBorel_eq_fix hx r l k π I ha]
  exact borel_fix_right hx (borel_reindex hx (substMap r l k π I) hS) ha

/-- Helper: `fixLeft` fixes all `r` prefix coordinates to `a ∈ tuples V X (zfNat r)` (`k = 0`). -/
private def fixLeft (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (r l : ℕ) (S a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ w ∈ tuples V X (zfNat (r + l)), w ∈ S ∧
    ∀ i : Fin (r + l), apply w (zfNat i.val) =
      if (substMapAll r l i).val < l
      then apply z (zfNat (substMapAll r l i).val)
      else apply a (zfNat ((substMapAll r l i).val - l)))
    (tuples V X (zfNat l))

/-- Equivalence of `fixLeft` with `borel_fix_right ∘ borel_reindex`. -/
private theorem fixLeft_eq_fix {X S a : ZFSet.{u}} (hx : X ∈ V)
    (r l : ℕ) (ha : a ∈ tuples V X (zfNat r)) :
    fixLeft V X r l S a =
      ZFSet.sep (fun z ↦ concatTuple l r z a ∈
        ZFSet.sep (fun w ↦ reindexTuple (l + r) (r + l) (substMapAll r l) w ∈ S)
          (tuples V X (zfNat (l + r))))
        (tuples V X (zfNat l)) := by
  ext z; simp only [fixLeft, ZFSet.mem_sep]
  refine and_congr_right fun hz ↦ ?_
  have hct := concatTuple_mem_tuples hx hz ha
  let w₀ := reindexTuple (l + r) (r + l) (substMapAll r l) (concatTuple l r z a)
  have hw₀t : w₀ ∈ tuples V X (zfNat (r + l)) :=
    reindexTuple_mem_tuples hx (substMapAll r l) hct
  have hw₀_app : ∀ i : Fin (r + l), apply w₀ (zfNat i.val) =
      if (substMapAll r l i).val < l
      then apply z (zfNat (substMapAll r l i).val)
      else apply a (zfNat ((substMapAll r l i).val - l)) := fun i ↦ by
    rw [apply_reindexTuple (substMapAll r l) _ i]
    change apply (zfFinSeq (l + r) fun u : Fin (l + r) ↦
      if u.val < l then apply z (zfNat u.val) else apply a (zfNat (u.val - l)))
      (zfNat (substMapAll r l i).val) = _
    rw [tuple_apply (i := substMapAll r l i)]
  constructor
  · rintro ⟨w, hwt, hwS, hall⟩
    have heq : w = w₀ := func_ext ((mem_tuples hx (zfNat_mem_omega (r + l))).mp hwt)
      ((mem_tuples hx (zfNat_mem_omega (r + l))).mp hw₀t) fun idx hidx ↦ by
        obtain ⟨i, rfl⟩ := index_cases hidx; exact (hall i).trans (hw₀_app i).symm
    exact ⟨hct, by change w₀ ∈ S; rw [← heq]; exact hwS⟩
  · rintro ⟨_, hw₀S⟩; exact ⟨w₀, hw₀t, hw₀S, hw₀_app⟩

/-- `fixLeft` belongs to `borel V X (zfNat l)`. -/
private theorem fixLeft_borel {X S a : ZFSet.{u}} (hx : X ∈ V)
    (r l : ℕ) (hS : S ∈ borel V X (zfNat (r + l))) (ha : a ∈ tuples V X (zfNat r)) :
    fixLeft V X r l S a ∈ borel V X (zfNat l) := by
  rw [fixLeft_eq_fix hx r l ha]
  exact borel_fix_right hx (borel_reindex hx (substMapAll r l) hS) ha

/-- Exact membership characterization of `fixLeft`. -/
private theorem mem_fixLeft {X S a z : ZFSet.{u}} (hx : X ∈ V)
    (r l : ℕ) (ha : a ∈ tuples V X (zfNat r)) (hzt : z ∈ tuples V X (zfNat l)) :
    z ∈ fixLeft V X r l S a ↔ concatTuple r l a z ∈ S := by
  rw [fixLeft_eq_fix hx r l ha]
  have hct := concatTuple_mem_tuples hx hzt ha
  have haz := concatTuple_mem_tuples hx ha hzt
  have hEq : reindexTuple (l + r) (r + l) (substMapAll r l) (concatTuple l r z a) =
      concatTuple r l a z := by
    refine func_ext
      ((mem_tuples hx (zfNat_mem_omega (r + l))).mp
        (reindexTuple_mem_tuples hx (substMapAll r l) hct))
      ((mem_tuples hx (zfNat_mem_omega (r + l))).mp haz) fun idx hidx ↦ ?_
    obtain ⟨i, rfl⟩ := index_cases hidx
    rw [apply_reindexTuple (substMapAll r l) _ i]
    change apply (zfFinSeq (l + r) fun u : Fin (l + r) ↦
      if u.val < l then apply z (zfNat u.val) else apply a (zfNat (u.val - l)))
      (zfNat (substMapAll r l i).val) =
      apply (zfFinSeq (r + l) fun u : Fin (r + l) ↦
        if u.val < r then apply a (zfNat u.val) else apply z (zfNat (u.val - r)))
        (zfNat i.val)
    rw [tuple_apply (i := substMapAll r l i), tuple_apply (i := i)]
    dsimp only [substMapAll]
    by_cases h1 : i.val < r
    · simp only [dite_eq_left h1, ite_eq_left h1]
      have hge : ¬ l + i.val < l := by omega
      rw [ite_eq_right hge]; congr 2; omega
    · simp only [dite_eq_right h1, ite_eq_right h1]
      have hlt : i.val - r < l := by omega
      rw [ite_eq_left hlt]
  simp only [ZFSet.mem_sep, hEq]
  exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨hzt, hct, h⟩⟩

/-- Definability of `T = fixLeft V X r l S a` in `(T, a)`. -/
private theorem def_fixLeft {X S : ZFSet.{u}} (hx : X ∈ V)
    (r l : ℕ) (hS : S ∈ borel V X (zfNat (r + l))) :
    Definable2 V fun T a ↦ T = fixLeft V X r l S a := by
  have _ : tuples V X (zfNat l) ∈ V := tuples_mem _ hx _ (zfNat_mem_Vcpe l)
  have _ : tuples V X (zfNat (r + l)) ∈ V := tuples_mem _ hx _ (zfNat_mem_Vcpe (r + l))
  have _ : S ∈ V := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vcpe (r + l))) hS
  let σ := substMapAll r l
  have hdef_coord : ∀ (i : Fin (r + l)),
      Definable3 V fun z a y ↦
        if (σ i).val < l then y = apply z (zfNat (σ i).val)
        else y = apply a (zfNat ((σ i).val - l)) := fun i ↦ by
    split_ifs with hlt
    · have _ := zfNat_mem_Vcpe (V := V) (σ i).val; zfdef [def_app (V := V), app_mem (V := V)]
    · have _ := zfNat_mem_Vcpe (V := V) ((σ i).val - l); zfdef [def_app (V := V), app_mem (V := V)]
  have hfin : ∀ (m : ℕ) (hm : m ≤ r + l),
      Definable3 V fun z a w ↦ ∀ i : Fin m,
        apply w (zfNat i.val) =
          if (σ ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩).val < l
          then apply z (zfNat (σ ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩).val)
          else apply a (zfNat ((σ ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩).val - l)) := by
    intro m; induction m with
    | zero =>
      intro _
      exact (by zfdef : Definable3 V fun _ _ _ ↦ True).of_iff
        fun _ _ ↦ ⟨fun _ i ↦ Fin.elim0 i, fun _ ↦ trivial⟩
    | succ m ih =>
      intro hm
      have h1 := ih (Nat.le_of_succ_le hm)
      have hlast : Definable3 V fun z a w ↦
          ∃ y ∈ V, y = apply w (zfNat m) ∧
            if (σ ⟨m, hm⟩).val < l then y = apply z (zfNat (σ ⟨m, hm⟩).val)
            else y = apply a (zfNat ((σ ⟨m, hm⟩).val - l)) := by
        have hdc := hdef_coord ⟨m, hm⟩
        have _ := zfNat_mem_Vcpe (V := V) m
        zfdef [def_app (V := V), app_mem (V := V), hdc]
      exact (h1.and hlast).of_iff fun ρ hρ ↦ by
        dsimp only; constructor
        · rintro ⟨ha, _, _, hw, hl⟩ i
          refine Fin.lastCases ?_ (fun j ↦ ha j) i
          dsimp only [Fin.last]; rw [← hw]
          split_ifs with hlt
          · rw [ite_eq_left hlt] at hl; exact hl
          · rw [ite_eq_right hlt] at hl; exact hl
        · intro hall
          refine ⟨fun j ↦ hall j.castSucc, apply (ρ 2) (zfNat m),
            apply_mem (hρ 2) (zfNat_mem_Vcpe m), rfl, ?_⟩
          have hl := hall (Fin.last m)
          dsimp only [Fin.last] at hl
          split_ifs with hlt
          · rw [ite_eq_left hlt] at hl; exact hl
          · rw [ite_eq_right hlt] at hl; exact hl
  have hmem_S : Definable2 V fun z a ↦
      z ∈ tuples V X (zfNat l) ∧
      ∃ w ∈ tuples V X (zfNat (r + l)), w ∈ S ∧
        ∀ i : Fin (r + l), apply w (zfNat i.val) =
          if (σ i).val < l then apply z (zfNat (σ i).val)
          else apply a (zfNat ((σ i).val - l)) := by
    have hff := hfin (r + l) le_rfl; zfdef [hff]
  have hdef_all : Definable2 V fun T a ↦
      ∀ z ∈ V, z ∈ T ↔ z ∈ tuples V X (zfNat l) ∧
        ∃ w ∈ tuples V X (zfNat (r + l)), w ∈ S ∧
          ∀ i : Fin (r + l), apply w (zfNat i.val) =
            if (σ i).val < l then apply z (zfNat (σ i).val)
            else apply a (zfNat ((σ i).val - l)) := by zfdef [hmem_S]
  have hsb_mem : ∀ a ∈ V, fixLeft V X r l S a ∈ V := fun a ha ↦ by
    have hTm := tuples_mem _ hx _ (zfNat_mem_Vcpe l)
    have hd1 : Definable1 V fun z ↦
        z ∈ tuples V X (zfNat l) ∧
        ∃ w ∈ tuples V X (zfNat (r + l)), w ∈ S ∧
          ∀ i : Fin (r + l), apply w (zfNat i.val) =
            if (σ i).val < l then apply z (zfNat (σ i).val)
            else apply a (zfNat ((σ i).val - l)) :=
      (hmem_S.app (.var 0) (.const ha)).of_iff fun _ _ ↦ Iff.rfl
    have hEq : fixLeft V X r l S a =
        ZFSet.sep (fun z ↦ z ∈ tuples V X (zfNat l) ∧
          ∃ w ∈ tuples V X (zfNat (r + l)), w ∈ S ∧
            ∀ i : Fin (r + l), apply w (zfNat i.val) =
              if (σ i).val < l then apply z (zfNat (σ i).val)
              else apply a (zfNat ((σ i).val - l))) (tuples V X (zfNat l)) :=
      ZFSet.ext fun z ↦ by simp only [fixLeft, ZFSet.mem_sep]; tauto
    rw [hEq]; exact sep_mem_of_definable hd1 hTm
  exact hdef_all.of_iff fun ρ hρ ↦ by
    have hsm := hsb_mem (ρ 1) (hρ 1)
    constructor
    · intro hall; refine ZFSet.ext fun z ↦ ?_
      by_cases hz : z ∈ V
      · rw [hall z hz, fixLeft, ZFSet.mem_sep]
      · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h1 ↦ (hz (TransitiveModel.trans hsm h1)).elim⟩
    · intro he z _; rw [he, fixLeft, ZFSet.mem_sep]

/-- `substBorel` lies in `V` for every parameter `a ∈ V`. -/
private theorem substBorel_mem_V {X S a : ZFSet.{u}} (hx : X ∈ V)
    (r l k : ℕ) (π : Fin r → Fin k) (I : Finset (Fin r))
    (hS : S ∈ borel V X (zfNat (r + l))) (ha : a ∈ V) :
    substBorel V X r l k π I S a ∈ V := by
  have _ : tuples V X (zfNat (k + l)) ∈ V := tuples_mem _ hx _ (zfNat_mem_Vcpe (k + l))
  have _ : tuples V X (zfNat (r + l)) ∈ V := tuples_mem _ hx _ (zfNat_mem_Vcpe (r + l))
  have _ : S ∈ V := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vcpe (r + l))) hS
  let σ := substMap r l k π I
  have hdef_coord : ∀ (i : Fin (r + l)),
      Definable2 V fun t y ↦
        if (σ i).val < k + l then y = apply t (zfNat (σ i).val)
        else y = apply a (zfNat ((σ i).val - (k + l))) := fun i ↦ by
    split_ifs with hlt
    · have _ := zfNat_mem_Vcpe (V := V) (σ i).val; zfdef [def_app (V := V), app_mem (V := V)]
    · have _ := zfNat_mem_Vcpe (V := V) ((σ i).val - (k + l))
      zfdef [def_app (V := V), app_mem (V := V)]
  have hfin : ∀ (m : ℕ) (hm : m ≤ r + l),
      Definable2 V fun t w ↦ ∀ i : Fin m,
        apply w (zfNat i.val) =
          if (σ ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩).val < k + l
          then apply t (zfNat (σ ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩).val)
          else apply a (zfNat ((σ ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩).val - (k + l))) := by
    intro m; induction m with
    | zero =>
      intro _; exact (by zfdef : Definable2 V fun _ _ ↦ True).of_iff
        fun _ _ ↦ ⟨fun _ i ↦ Fin.elim0 i, fun _ ↦ trivial⟩
    | succ m ih =>
      intro hm
      have h1 := ih (Nat.le_of_succ_le hm)
      have hdc := hdef_coord ⟨m, hm⟩
      have _ := zfNat_mem_Vcpe (V := V) m
      have hlast : Definable2 V fun t w ↦
          ∃ y ∈ V, y = apply w (zfNat m) ∧
            if (σ ⟨m, hm⟩).val < k + l then y = apply t (zfNat (σ ⟨m, hm⟩).val)
            else y = apply a (zfNat ((σ ⟨m, hm⟩).val - (k + l))) := by
        zfdef [def_app (V := V), app_mem (V := V), hdc]
      exact (h1.and hlast).of_iff fun ρ hρ ↦ by
        dsimp only; constructor
        · rintro ⟨hprev, _, _, hw, hl⟩ i
          refine Fin.lastCases ?_ (fun j ↦ hprev j) i
          dsimp only [Fin.last]; rw [← hw]
          split_ifs with hlt
          · rw [ite_eq_left hlt] at hl; exact hl
          · rw [ite_eq_right hlt] at hl; exact hl
        · intro hall
          refine ⟨fun j ↦ hall j.castSucc, apply (ρ 1) (zfNat m),
            apply_mem (hρ 1) (zfNat_mem_Vcpe m), rfl, ?_⟩
          have hl := hall (Fin.last m)
          dsimp only [Fin.last] at hl
          split_ifs with hlt
          · rw [ite_eq_left hlt] at hl; exact hl
          · rw [ite_eq_right hlt] at hl; exact hl
  have hff := hfin (r + l) le_rfl
  exact sep_mem_of_definable (by zfdef [hff]) (tuples_mem _ hx _ (zfNat_mem_Vcpe (k + l)))

/-- `fixLeft` lies in `V` for every parameter `a ∈ V`. -/
private theorem fixLeft_mem_V {X S a : ZFSet.{u}} (hx : X ∈ V)
    (r l : ℕ) (hS : S ∈ borel V X (zfNat (r + l))) (ha : a ∈ V) :
    fixLeft V X r l S a ∈ V := by
  have _ : tuples V X (zfNat l) ∈ V := tuples_mem _ hx _ (zfNat_mem_Vcpe l)
  have _ : tuples V X (zfNat (r + l)) ∈ V := tuples_mem _ hx _ (zfNat_mem_Vcpe (r + l))
  have _ : S ∈ V := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vcpe (r + l))) hS
  let σ := substMapAll r l
  have hdef_coord : ∀ (i : Fin (r + l)),
      Definable2 V fun z y ↦
        if (σ i).val < l then y = apply z (zfNat (σ i).val)
        else y = apply a (zfNat ((σ i).val - l)) := fun i ↦ by
    split_ifs with hlt
    · have _ := zfNat_mem_Vcpe (V := V) (σ i).val; zfdef [def_app (V := V), app_mem (V := V)]
    · have _ := zfNat_mem_Vcpe (V := V) ((σ i).val - l); zfdef [def_app (V := V), app_mem (V := V)]
  have hfin : ∀ (m : ℕ) (hm : m ≤ r + l),
      Definable2 V fun z w ↦ ∀ i : Fin m,
        apply w (zfNat i.val) =
          if (σ ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩).val < l
          then apply z (zfNat (σ ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩).val)
          else apply a (zfNat ((σ ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩).val - l)) := by
    intro m; induction m with
    | zero =>
      intro _; exact (by zfdef : Definable2 V fun _ _ ↦ True).of_iff
        fun _ _ ↦ ⟨fun _ i ↦ Fin.elim0 i, fun _ ↦ trivial⟩
    | succ m ih =>
      intro hm
      have h1 := ih (Nat.le_of_succ_le hm)
      have hdc := hdef_coord ⟨m, hm⟩
      have _ := zfNat_mem_Vcpe (V := V) m
      have hlast : Definable2 V fun z w ↦
          ∃ y ∈ V, y = apply w (zfNat m) ∧
            if (σ ⟨m, hm⟩).val < l then y = apply z (zfNat (σ ⟨m, hm⟩).val)
            else y = apply a (zfNat ((σ ⟨m, hm⟩).val - l)) := by
        zfdef [def_app (V := V), app_mem (V := V), hdc]
      exact (h1.and hlast).of_iff fun ρ hρ ↦ by
        dsimp only; constructor
        · rintro ⟨hprev, _, _, hw, hl⟩ i
          refine Fin.lastCases ?_ (fun j ↦ hprev j) i
          dsimp only [Fin.last]; rw [← hw]
          split_ifs with hlt
          · rw [ite_eq_left hlt] at hl; exact hl
          · rw [ite_eq_right hlt] at hl; exact hl
        · intro hall
          refine ⟨fun j ↦ hall j.castSucc, apply (ρ 1) (zfNat m),
            apply_mem (hρ 1) (zfNat_mem_Vcpe m), rfl, ?_⟩
          have hl := hall (Fin.last m)
          dsimp only [Fin.last] at hl
          split_ifs with hlt
          · rw [ite_eq_left hlt] at hl; exact hl
          · rw [ite_eq_right hlt] at hl; exact hl
  have hff := hfin (r + l) le_rfl
  exact sep_mem_of_definable (by zfdef [hff]) (tuples_mem _ hx _ (zfNat_mem_Vcpe l))

/-- Exact membership characterization of `substBorel`. -/
private theorem mem_substBorel {X S a x y t : ZFSet.{u}} (hx : X ∈ V)
    (r l k : ℕ) (π : Fin r → Fin k) (I : Finset (Fin r))
    (ha : a ∈ tuples V X (zfNat r)) (hxt : x ∈ tuples V X (zfNat k))
    (hyt : y ∈ tuples V X (zfNat l))
    (hrec : ∀ i : Fin r, if i ∈ I then apply a (zfNat i.val) = apply t (zfNat i.val)
      else apply x (zfNat (π i).val) = apply t (zfNat i.val))
    (ht : t ∈ tuples V X (zfNat r)) :
    concatTuple k l x y ∈ substBorel V X r l k π I S a ↔ concatTuple r l t y ∈ S := by
  rw [substBorel_eq_fix hx r l k π I ha]
  have hxy := concatTuple_mem_tuples hx hxt hyt
  have hct := concatTuple_mem_tuples hx hxy ha
  have hty := concatTuple_mem_tuples hx ht hyt
  have hEq : reindexTuple ((k + l) + r) (r + l) (substMap r l k π I)
      (concatTuple (k + l) r (concatTuple k l x y) a) = concatTuple r l t y := by
    refine func_ext
      ((mem_tuples hx (zfNat_mem_omega (r + l))).mp
        (reindexTuple_mem_tuples hx (substMap r l k π I) hct))
      ((mem_tuples hx (zfNat_mem_omega (r + l))).mp hty) fun idx hidx ↦ ?_
    obtain ⟨i, rfl⟩ := index_cases hidx
    rw [apply_reindexTuple (substMap r l k π I) _ i]
    change apply (zfFinSeq ((k + l) + r) fun w : Fin ((k + l) + r) ↦
      if w.val < k + l then apply (concatTuple k l x y) (zfNat w.val)
      else apply a (zfNat (w.val - (k + l)))) (zfNat (substMap r l k π I i).val) =
      apply (zfFinSeq (r + l) fun w : Fin (r + l) ↦
        if w.val < r then apply t (zfNat w.val) else apply y (zfNat (w.val - r)))
        (zfNat i.val)
    rw [tuple_apply (i := substMap r l k π I i), tuple_apply (i := i)]
    dsimp only [substMap]
    by_cases hlt : i.val < r
    · simp only [dite_eq_left hlt, ite_eq_left hlt]
      by_cases hiI : (⟨i.val, hlt⟩ : Fin r) ∈ I
      · simp only [ite_eq_left hiI, Fin.val_mk]
        have hge : ¬ (k + l) + i.val < k + l := by omega
        rw [ite_eq_right hge]
        have hsub : (k + l) + i.val - (k + l) = i.val := by omega
        rw [hsub]
        have hri := hrec ⟨i.val, hlt⟩; rw [ite_eq_left hiI] at hri; exact hri
      · simp only [ite_eq_right hiI, Fin.val_mk]
        have hlt1 : (π ⟨i.val, hlt⟩).val < k + l := by have := (π ⟨i.val, hlt⟩).isLt; omega
        rw [ite_eq_left hlt1]
        change apply (zfFinSeq (k + l) fun w : Fin (k + l) ↦
          if w.val < k then apply x (zfNat w.val) else apply y (zfNat (w.val - k)))
          (zfNat (π ⟨i.val, hlt⟩).val) = _
        rw [tuple_apply (i := ⟨(π ⟨i.val, hlt⟩).val, hlt1⟩), ite_eq_left (π ⟨i.val, hlt⟩).isLt]
        have hri := hrec ⟨i.val, hlt⟩; rw [ite_eq_right hiI] at hri; exact hri
    · simp only [dite_eq_right hlt, ite_eq_right hlt, Fin.val_mk]
      have hlt2 : k + (i.val - r) < k + l := by omega
      rw [ite_eq_left hlt2]
      change apply (zfFinSeq (k + l) fun w : Fin (k + l) ↦
        if w.val < k then apply x (zfNat w.val) else apply y (zfNat (w.val - k)))
        (zfNat (k + (i.val - r))) = _
      rw [tuple_apply (i := ⟨k + (i.val - r), hlt2⟩)]
      have hge2 : ¬ k + (i.val - r) < k := by omega
      rw [ite_eq_right hge2]
      have hsub2 : k + (i.val - r) - k = i.val - r := by omega
      rw [hsub2]
  simp only [ZFSet.mem_sep, hEq]
  exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨hxy, hct, h⟩⟩

/-- Definability of `T = substBorel V X r l k π I S a` in `(T, a)`. -/
private theorem def_substBorel {X S : ZFSet.{u}} (hx : X ∈ V)
    (r l k : ℕ) (π : Fin r → Fin k) (I : Finset (Fin r))
    (hS : S ∈ borel V X (zfNat (r + l))) :
    Definable2 V fun T a ↦ T = substBorel V X r l k π I S a := by
  have _ : tuples V X (zfNat (k + l)) ∈ V := tuples_mem _ hx _ (zfNat_mem_Vcpe (k + l))
  have hS_m : S ∈ V := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_Vcpe (r + l))) hS
  have _ := hS_m
  let σ := substMap r l k π I
  have hdef_coord : ∀ (i : Fin (r + l)),
      Definable3 V fun t a y ↦
        if (σ i).val < k + l then y = apply t (zfNat (σ i).val)
        else y = apply a (zfNat ((σ i).val - (k + l))) := fun i ↦ by
    split_ifs with hlt
    · have _ := zfNat_mem_Vcpe (V := V) (σ i).val
      zfdef [def_app (V := V), app_mem (V := V)]
    · have _ := zfNat_mem_Vcpe (V := V) ((σ i).val - (k + l))
      zfdef [def_app (V := V), app_mem (V := V)]
  have hfin : ∀ (m : ℕ) (hm : m ≤ r + l),
      Definable3 V fun t a w ↦ ∀ i : Fin m,
        apply w (zfNat i.val) =
          if (σ ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩).val < k + l
          then apply t (zfNat (σ ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩).val)
          else apply a (zfNat ((σ ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩).val - (k + l))) := by
    intro m; induction m with
    | zero =>
      intro _
      exact (by zfdef : Definable3 V fun _ _ _ ↦ True).of_iff
        fun _ _ ↦ ⟨fun _ i ↦ Fin.elim0 i, fun _ ↦ trivial⟩
    | succ m ih =>
      intro hm
      have h1 := ih (Nat.le_of_succ_le hm)
      have hlast : Definable3 V fun t a w ↦
          ∃ y ∈ V, y = apply w (zfNat m) ∧
            if (σ ⟨m, hm⟩).val < k + l then y = apply t (zfNat (σ ⟨m, hm⟩).val)
            else y = apply a (zfNat ((σ ⟨m, hm⟩).val - (k + l))) := by
        have hdc := hdef_coord ⟨m, hm⟩
        have _ := zfNat_mem_Vcpe (V := V) m
        zfdef [def_app (V := V), app_mem (V := V), hdc]
      exact (h1.and hlast).of_iff fun ρ hρ ↦ by
        dsimp only; constructor
        · rintro ⟨ha, _, _, hw, hl⟩ i
          refine Fin.lastCases ?_ (fun j ↦ ha j) i
          dsimp only [Fin.last]; rw [← hw]
          split_ifs with hlt
          · rw [ite_eq_left hlt] at hl; exact hl
          · rw [ite_eq_right hlt] at hl; exact hl
        · intro hall
          refine ⟨fun j ↦ hall j.castSucc, apply (ρ 2) (zfNat m),
            apply_mem (hρ 2) (zfNat_mem_Vcpe m), rfl, ?_⟩
          have hl := hall (Fin.last m)
          dsimp only [Fin.last] at hl
          split_ifs with hlt
          · rw [ite_eq_left hlt] at hl; exact hl
          · rw [ite_eq_right hlt] at hl; exact hl
  have hmem_S : Definable2 V fun t a ↦
      t ∈ tuples V X (zfNat (k + l)) ∧
      ∃ w ∈ tuples V X (zfNat (r + l)), w ∈ S ∧
        ∀ i : Fin (r + l), apply w (zfNat i.val) =
          if (σ i).val < k + l then apply t (zfNat (σ i).val)
          else apply a (zfNat ((σ i).val - (k + l))) := by
    have _ : tuples V X (zfNat (r + l)) ∈ V := tuples_mem _ hx _ (zfNat_mem_Vcpe (r + l))
    have hff := hfin (r + l) le_rfl
    zfdef [hff]
  have hdef_all : Definable2 V fun T a ↦
      ∀ t ∈ V, t ∈ T ↔ t ∈ tuples V X (zfNat (k + l)) ∧
        ∃ w ∈ tuples V X (zfNat (r + l)), w ∈ S ∧
          ∀ i : Fin (r + l), apply w (zfNat i.val) =
            if (σ i).val < k + l then apply t (zfNat (σ i).val)
            else apply a (zfNat ((σ i).val - (k + l))) := by
    zfdef [hmem_S]
  have hsb_mem : ∀ a ∈ V, substBorel V X r l k π I S a ∈ V := fun a ha ↦ by
    have hTm := tuples_mem _ hx _ (zfNat_mem_Vcpe (k + l))
    have hd1 : Definable1 V fun t ↦
        t ∈ tuples V X (zfNat (k + l)) ∧
        ∃ w ∈ tuples V X (zfNat (r + l)), w ∈ S ∧
          ∀ i : Fin (r + l), apply w (zfNat i.val) =
            if (σ i).val < k + l then apply t (zfNat (σ i).val)
            else apply a (zfNat ((σ i).val - (k + l))) :=
      (hmem_S.app (.var 0) (.const ha)).of_iff fun _ _ ↦ Iff.rfl
    have hEq : substBorel V X r l k π I S a =
        ZFSet.sep (fun t ↦ t ∈ tuples V X (zfNat (k + l)) ∧
          ∃ w ∈ tuples V X (zfNat (r + l)), w ∈ S ∧
            ∀ i : Fin (r + l), apply w (zfNat i.val) =
              if (σ i).val < k + l then apply t (zfNat (σ i).val)
              else apply a (zfNat ((σ i).val - (k + l)))) (tuples V X (zfNat (k + l))) :=
      ZFSet.ext fun t ↦ by simp only [substBorel, ZFSet.mem_sep]; tauto
    rw [hEq]; exact sep_mem_of_definable hd1 hTm
  exact hdef_all.of_iff fun ρ hρ ↦ by
    have hsm := hsb_mem (ρ 1) (hρ 1)
    constructor
    · intro hall; refine ZFSet.ext fun t ↦ ?_
      by_cases ht : t ∈ V
      · rw [hall t ht, substBorel, ZFSet.mem_sep]
      · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h1 ↦ (ht (TransitiveModel.trans hsm h1)).elim⟩
    · intro he t _; rw [he, substBorel, ZFSet.mem_sep]

set_option linter.longDeclaration false in
/-- For any `c : Construction V`, `r l : ℕ`, and `S ∈ borel V c.X (zfNat (r + l))`,
there exists a countable set `D₀ ∈ V`, `D₀ ⊆ c.X`, such that for every
`x ∈ tuples V c.X (zfNat r)`, positivity of `S_x` is equivalent to the existence
of a single distinct `y ∈ tuples V c.X (zfNat l)` avoiding `D₀ ∪ ran x` with
`concatTuple r l x y ∈ S`. -/
theorem construction_pos_ext (c : Construction V) (r l : ℕ) {S : ZFSet.{u}}
    (hS : S ∈ borel V c.X (zfNat (r + l))) :
    ∃ D₀ ∈ V, D₀ ⊆ c.X ∧ IsCountableIn V D₀ ∧
      ∀ x ∈ tuples V c.X (zfNat r),
        Positive V c.X (zfNat l)
          (ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) (tuples V c.X (zfNat l))) ↔
          ∃ y ∈ tuples V c.X (zfNat l), Distinct (zfNat l) y ∧
            CaptureVertices.Avoids (zfNat l) y D₀ ∧
            (∀ i ∈ zfNat r, ∀ j ∈ zfNat l, apply x i ≠ apply y j) ∧
            concatTuple r l x y ∈ S := by
  classical
  have hx := c.mem_X
  have hSsub : S ⊆ tuples V c.X (zfNat (r + l)) := borel_sub hx (zfNat_mem_Vcpe (r + l)) hS
  -- Helper: given any `α ∈ aleph1In V`, find `β ∈ aleph1In V` with `α ∈ β` such that
  -- for every `(I, k, π)` and every `a ∈ tuples V (c.old α) (zfNat r)`,
  -- `substBorel V c.X r l k.val π I S a` has a rectangular representation at threshold `β`.
  have hstep : ∀ α ∈ aleph1In V, ∃ β ∈ aleph1In V, α ∈ β ∧
      ∀ (I : Finset (Fin r)) (k : Fin (r + 1)) (π : Fin r → Fin k.val),
        ∀ a ∈ tuples V (c.old α) (zfNat r),
          ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc (zfNat (k.val + l)) c.J d) ∧
            ∃ β' ∈ β, Represents c (zfNat (k.val + l))
              (substBorel V c.X r l k.val π I S a) E β' := by
    intro α hα
    have hAm := c.mem_old hα
    have hAX := c.old_sub hα
    have hAc := c.count_old hα
    have hTm := tuples_mem _ hAm _ (zfNat_mem_Vcpe r)
    have hTc := tuples_countable_in_V hAm hAc r
    have hsub_t : tuples V (c.old α) (zfNat r) ⊆ tuples V c.X (zfNat r) := fun a ha ↦ by
      have hf := (mem_tuples hAm (zfNat_mem_omega r)).mp ha
      exact (mem_tuples hx (zfNat_mem_omega r)).mpr
        ⟨fun z hz ↦ by
            obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hi, hAX hv⟩,
         hf.2⟩
    have hone : ∀ (I : Finset (Fin r)) (k : Fin (r + 1)) (π : Fin r → Fin k.val),
        ∃ β' ∈ aleph1In V, ∀ a ∈ tuples V (c.old α) (zfNat r),
          ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc (zfNat (k.val + l)) c.J d) ∧
            ∃ γ ∈ β', Represents c (zfNat (k.val + l))
              (substBorel V c.X r l k.val π I S a) E γ := by
      intro I k π
      let R (a γ : ZFSet.{u}) : Prop :=
        ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc (zfNat (k.val + l)) c.J d) ∧
          Represents c (zfNat (k.val + l)) (substBorel V c.X r l k.val π I S a) E γ
      have hR_def : Definable2 V R := by
        have hdef_sb := def_substBorel hx r l k.val π I hS
        have hrep : Definable3 V fun T E γ ↦
            Represents c (zfNat (k.val + l)) T E γ :=
          def_represents_cpe c (k.val + l)
        have _ := c.forest.mem; have _ := zfNat_mem_Vcpe (V := V) (k.val + l)
        have h : Definable2 V fun a γ ↦
              ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc (zfNat (k.val + l)) c.J d) ∧
                ∃ T ∈ V, T = substBorel V c.X r l k.val π I S a ∧
                  Represents c (zfNat (k.val + l)) T E γ := by
          zfdef [definable1_isCountableIn (M := V), hdef_sb, hrep]
        exact h.of_iff fun ρ hρ ↦ by
          refine exists_congr fun E ↦ and_congr_right fun _ ↦
            and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
          exact ⟨fun ⟨_, _, he, hr⟩ ↦ he ▸ hr,
            fun hr ↦ ⟨_, substBorel_mem_V hx r l k.val π I hS (hρ 0), rfl, hr⟩⟩
      obtain ⟨β', hβ', hbound⟩ := bound_requests hTm hTc hR_def fun a ha ↦ by
        obtain ⟨E, hEm, hEc, hEf, γ, hγ, hrep⟩ :=
          represent c (zfNat_mem_omega (k.val + l))
            (substBorel_borel hx r l k.val π I hS (hsub_t ha))
        exact ⟨γ, hγ, E, hEm, hEc, hEf, hrep⟩
      refine ⟨β', hβ', fun a ha ↦ ?_⟩
      obtain ⟨γ, hγ, E, hEm, hEc, hEf, hrep⟩ := hbound a ha
      exact ⟨E, hEm, hEc, hEf, γ, hγ, hrep⟩
    let configs : List (Finset (Fin r) × Σ k : Fin (r + 1), Fin r → Fin k.val) :=
      (Finset.univ : Finset (Finset (Fin r) × Σ k : Fin (r + 1), Fin r → Fin k.val)).toList
    let αs : List ZFSet.{u} := configs.map fun cfg ↦ (hone cfg.1 cfg.2.1 cfg.2.2).choose
    have hαs : ∀ α ∈ αs, α ∈ aleph1In V := by
      intro α hα; obtain ⟨cfg, _, rfl⟩ := List.mem_map.mp hα
      exact (hone cfg.1 cfg.2.1 cfg.2.2).choose_spec.1
    obtain ⟨β₀, hβ₀, hge⟩ := exists_upper_aleph1_list hαs
    obtain ⟨β, hβ, hαβ, hβ₀β⟩ := higher hα hβ₀
    refine ⟨β, hβ, hαβ, fun I k π a ha ↦ ?_⟩
    have hcfg : (hone I k π).choose ∈ αs :=
      List.mem_map.mpr ⟨(I, ⟨k, π⟩), Finset.mem_toList.mpr (Finset.mem_univ _), rfl⟩
    obtain ⟨E, hEm, hEc, hEf, γ, hγ, hrep⟩ := (hone I k π).choose_spec.2 a ha
    have hγβ : γ ∈ β :=
      (isOrdinal_aleph1In.mem hβ).isTransitive β₀ hβ₀β
        ((isOrdinal_aleph1In.mem hβ₀).isTransitive _ (hge _ hcfg) hγ)
    exact ⟨E, hEm, hEc, hEf, γ, hγβ, hrep⟩
  -- Build the `ω`-sequence `β : ω → aleph1In V` internally by recursion on `ω`.
  have hdef_cfg : ∀ (I : Finset (Fin r)) (k : Fin (r + 1)) (π : Fin r → Fin k.val),
      Definable2 V fun α β ↦
        ∀ a ∈ tuples V (c.old α) (zfNat r),
          ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc (zfNat (k.val + l)) c.J d) ∧
            ∃ β' ∈ β, Represents c (zfNat (k.val + l))
              (substBorel V c.X r l k.val π I S a) E β' := fun I k π ↦ by
    have hdef_sb := def_substBorel hx r l k.val π I hS
    have hrep : Definable3 V fun T E γ ↦ Represents c (zfNat (k.val + l)) T E γ :=
      def_represents_cpe c (k.val + l)
    have hdef_old : Definable2 V fun A α ↦ A = c.old α := by
      have _ := c.all.mem; unfold Construction.old; zfdef [def_gather 2, gather_mem 2]
    have _ := c.forest.mem; have _ := zfNat_mem_Vcpe (V := V) (k.val + l)
    have _ := zfNat_mem_Vcpe (V := V) r
    have hmem_t : Definable2 V fun a α ↦
        ∃ A ∈ V, A = c.old α ∧ ∃ T ∈ V, T = tuples V A (zfNat r) ∧ a ∈ T := by
      have hTd : Definable2 V fun T A ↦ T = tuples V A (zfNat r) := by zfdef [def_tuples]
      zfdef [hdef_old, hTd]
    have hmem_t' : Definable2 V fun a α ↦ a ∈ tuples V (c.old α) (zfNat r) :=
      hmem_t.of_iff fun ρ hρ ↦ by
        have hAm : ∀ α ∈ V, c.old α ∈ V := fun _ h ↦ gather_mem 2 _ h _ c.all.mem
        constructor
        · rintro ⟨_, _, rfl, _, _, rfl, ha⟩; exact ha
        · intro ha
          exact ⟨c.old (ρ 1), hAm _ (hρ 1), rfl,
            tuples V (c.old (ρ 1)) (zfNat r),
            tuples_mem _ (hAm _ (hρ 1)) _ (zfNat_mem_Vcpe r), rfl, ha⟩
    have hbody : Definable2 V fun a β ↦
        ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc (zfNat (k.val + l)) c.J d) ∧
          ∃ β' ∈ β, ∃ T ∈ V, T = substBorel V c.X r l k.val π I S a ∧
            Represents c (zfNat (k.val + l)) T E β' := by
      zfdef [definable1_isCountableIn (M := V), hdef_sb, hrep]
    have hbody' : Definable2 V fun a β ↦
        ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc (zfNat (k.val + l)) c.J d) ∧
          ∃ β' ∈ β, Represents c (zfNat (k.val + l))
            (substBorel V c.X r l k.val π I S a) E β' :=
      hbody.of_iff fun ρ hρ ↦
        exists_congr fun E ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ exists_congr fun β' ↦ and_congr_right fun _ ↦
            ⟨fun ⟨_, _, he, hr⟩ ↦ he ▸ hr,
             fun hr ↦ ⟨_, substBorel_mem_V hx r l k.val π I hS (hρ 0), rfl, hr⟩⟩
    exact (by zfdef [hmem_t', hbody'] : Definable2 V fun α β ↦
      ∀ a ∈ V, a ∈ tuples V (c.old α) (zfNat r) →
        ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc (zfNat (k.val + l)) c.J d) ∧
          ∃ β' ∈ β, Represents c (zfNat (k.val + l))
            (substBorel V c.X r l k.val π I S a) E β').of_iff fun ρ hρ ↦
      ⟨fun h a ha ↦ h a (TransitiveModel.trans
          (tuples_mem _ (gather_mem 2 _ (hρ 0) _ c.all.mem) _ (zfNat_mem_Vcpe r)) ha) ha,
       fun h a _ ha ↦ h a ha⟩
  let configs : List (Finset (Fin r) × Σ k : Fin (r + 1), Fin r → Fin k.val) :=
    (Finset.univ : Finset (Finset (Fin r) × Σ k : Fin (r + 1), Fin r → Fin k.val)).toList
  have hdef_list : ∀ (cs : List (Finset (Fin r) × Σ k : Fin (r + 1), Fin r → Fin k.val)),
      Definable2 V fun α β ↦ ∀ cfg ∈ cs,
        ∀ a ∈ tuples V (c.old α) (zfNat r),
          ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc (zfNat (cfg.2.1.val + l)) c.J d) ∧
            ∃ β' ∈ β, Represents c (zfNat (cfg.2.1.val + l))
              (substBorel V c.X r l cfg.2.1.val cfg.2.2 cfg.1 S a) E β' := by
    intro cs; induction cs with
    | nil =>
      exact (by zfdef : Definable2 V fun _ _ ↦ True).of_iff
        fun _ _ ↦ ⟨(fun _ _ h ↦ False.elim (by simp at h)), fun _ ↦ trivial⟩
    | cons cfg rest ih =>
      exact ((hdef_cfg cfg.1 cfg.2.1 cfg.2.2).and ih).of_iff fun _ _ ↦ by
        simp only [List.mem_cons]
        exact ⟨fun ⟨h1, h2⟩ cfg' hc' ↦ hc'.elim (· ▸ h1) (h2 cfg'),
          fun h ↦ ⟨h cfg (.inl rfl), fun cfg' hc' ↦ h cfg' (.inr hc')⟩⟩
  have hdef_all0 : Definable2 V fun α β ↦
      ∀ a ∈ tuples V (c.old α) (zfNat r),
        ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc (zfNat l) c.J d) ∧
          ∃ β' ∈ β, Represents c (zfNat l) (fixLeft V c.X r l S a) E β' := by
    have hdef_fl := def_fixLeft hx r l hS
    have hrep : Definable3 V fun T E γ ↦ Represents c (zfNat l) T E γ :=
      def_represents_cpe c l
    have hdef_old : Definable2 V fun A α ↦ A = c.old α := by
      have _ := c.all.mem; unfold Construction.old; zfdef [def_gather 2, gather_mem 2]
    have _ := c.forest.mem; have _ := zfNat_mem_Vcpe (V := V) l
    have _ := zfNat_mem_Vcpe (V := V) r
    have hmem_t : Definable2 V fun a α ↦
        ∃ A ∈ V, A = c.old α ∧ ∃ T ∈ V, T = tuples V A (zfNat r) ∧ a ∈ T := by
      have hTd : Definable2 V fun T A ↦ T = tuples V A (zfNat r) := by zfdef [def_tuples]
      zfdef [hdef_old, hTd]
    have hmem_t' : Definable2 V fun a α ↦ a ∈ tuples V (c.old α) (zfNat r) :=
      hmem_t.of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, rfl, _, _, rfl, ha⟩ ↦ ha,
         fun ha ↦ ⟨c.old (ρ 1), gather_mem 2 _ (hρ 1) _ c.all.mem, rfl,
           tuples V (c.old (ρ 1)) (zfNat r),
           tuples_mem _ (gather_mem 2 _ (hρ 1) _ c.all.mem) _ (zfNat_mem_Vcpe r), rfl, ha⟩⟩
    have hbody : Definable2 V fun a β ↦
        ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc (zfNat l) c.J d) ∧
          ∃ β' ∈ β, ∃ T ∈ V, T = fixLeft V c.X r l S a ∧
            Represents c (zfNat l) T E β' := by
      zfdef [definable1_isCountableIn (M := V), hdef_fl, hrep]
    have hbody' : Definable2 V fun a β ↦
        ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc (zfNat l) c.J d) ∧
          ∃ β' ∈ β, Represents c (zfNat l) (fixLeft V c.X r l S a) E β' :=
      hbody.of_iff fun ρ hρ ↦
        exists_congr fun E ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ exists_congr fun β' ↦ and_congr_right fun _ ↦
            ⟨fun ⟨_, _, he, hr⟩ ↦ he ▸ hr,
             fun hr ↦ ⟨_, fixLeft_mem_V hx r l hS (hρ 0), rfl, hr⟩⟩
    exact (by zfdef [hmem_t', hbody'] : Definable2 V fun α β ↦
      ∀ a ∈ V, a ∈ tuples V (c.old α) (zfNat r) →
        ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc (zfNat l) c.J d) ∧
          ∃ β' ∈ β, Represents c (zfNat l) (fixLeft V c.X r l S a) E β').of_iff fun ρ hρ ↦
      ⟨fun h a ha ↦ h a (TransitiveModel.trans
          (tuples_mem _ (gather_mem 2 _ (hρ 0) _ c.all.mem) _ (zfNat_mem_Vcpe r)) ha) ha,
       fun h a _ ha ↦ h a ha⟩
  have hGood_step : Definable2 V fun α β ↦
      α ∈ aleph1In V ∧ β ∈ aleph1In V ∧ α ∈ β ∧
      (∀ a ∈ tuples V (c.old α) (zfNat r),
        ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc (zfNat l) c.J d) ∧
          ∃ β' ∈ β, Represents c (zfNat l) (fixLeft V c.X r l S a) E β') ∧
      ∀ cfg ∈ configs,
        ∀ a ∈ tuples V (c.old α) (zfNat r),
          ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc (zfNat (cfg.2.1.val + l)) c.J d) ∧
            ∃ β' ∈ β, Represents c (zfNat (cfg.2.1.val + l))
              (substBorel V c.X r l cfg.2.1.val cfg.2.2 cfg.1 S a) E β' := by
    have _ : aleph1In V ∈ V := aleph1In_mem
    zfdef [hdef_all0, hdef_list configs]
  obtain ⟨α₀, hα₀, hα₀_ne⟩ : ∃ α₀ ∈ aleph1In V, ∃ x₀, x₀ ∈ c.old α₀ := by
    obtain ⟨t₀, ht₀, _⟩ := late_rectangle c (zfNat_mem_omega 1)
      (c.forest.mem_power.mp (c.forest.power 1).one_mem_P)
      (omega_subset_aleph1In ZFSet.omega_zero)
    have hx₀ : apply t₀ (zfNat 0) ∈ c.X :=
      apply_mem_codomain (ht₀.func (zfNat_mem_omega 1)) (index_mem ⟨0, by omega⟩)
    have hx₀V : apply t₀ (zfNat 0) ∈ V := TransitiveModel.trans hx hx₀
    obtain ⟨α₀, hα₀, hsub⟩ := c.bound (singleton_mem hx₀V)
      (isCountableIn_of_hasInjectionIn (singleton_mem hx₀V) omega_mem
        ⟨ZFSet.pairSep (fun _ y ↦ y = zfNat 0) {apply t₀ (zfNat 0)} ZFSet.omega.{u},
          pairSep_mem (by have _ := zfNat_mem_Vcpe (V := V) 0; zfdef)
            (singleton_mem hx₀V) omega_mem,
          ⟨Filling.pairSep_subset, fun x hx' ↦ ⟨zfNat 0,
            Filling.pair_mem_pairSep.mpr ⟨hx', zfNat_mem_omega 0, rfl⟩,
            fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2⟩⟩,
          fun x₁ h1 x₂ h2 _ _ _ _ ↦
            (ZFSet.mem_singleton.mp h1).trans (ZFSet.mem_singleton.mp h2).symm⟩
        isCountableIn_omega)
      (fun _ hx' ↦ (ZFSet.mem_singleton.mp hx') ▸ hx₀)
    exact ⟨α₀, hα₀, apply t₀ (zfNat 0), hsub (ZFSet.mem_singleton.mpr rfl)⟩
  let rule (h β : ZFSet.{u}) : Prop :=
    (dom h = ∅ ∧ β = α₀) ∨
    (∃ k ∈ dom h, (∀ m ∈ dom h, m ∈ insert k k) ∧
      (apply h k ∈ aleph1In V ∧ β ∈ aleph1In V ∧ apply h k ∈ β ∧
        (∀ a ∈ tuples V (c.old (apply h k)) (zfNat r),
          ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc (zfNat l) c.J d) ∧
            ∃ β' ∈ β, Represents c (zfNat l) (fixLeft V c.X r l S a) E β') ∧
        ∀ cfg ∈ configs,
          ∀ a ∈ tuples V (c.old (apply h k)) (zfNat r),
            ∃ E ∈ V, IsCountableIn V E ∧
              (∀ d ∈ E, ZFSet.IsFunc (zfNat (cfg.2.1.val + l)) c.J d) ∧
              ∃ β' ∈ β, Represents c (zfNat (cfg.2.1.val + l))
                (substBorel V c.X r l cfg.2.1.val cfg.2.2 cfg.1 S a) E β'))
  have hrule_def : Definable3 V fun _ h β ↦ rule h β := by
    have _ : α₀ ∈ V := TransitiveModel.trans aleph1In_mem hα₀
    have _ : (∅ : ZFSet.{u}) ∈ V := empty_mem V
    zfdef [def_dom, def_app (V := V), app_mem (V := V), hGood_step]
  obtain ⟨βseq, hβm, hβf, hβspec⟩ :=
    exists_recursion_of_definable omega_mem isOrdinal_omega aleph1In_mem
      (omega_subset_aleph1In ZFSet.omega_zero) hrule_def
  have hβ_mem : ∀ n : ℕ, apply βseq (zfNat n) ∈ aleph1In V := fun n ↦
    apply_mem_codomain hβf (zfNat_mem_omega n)
  have hβ_zero : apply βseq (zfNat 0) = α₀ := by
    have hdom0 : dom (restrict βseq (zfNat 0)) = ∅ := by
      rw [dom_restrict_of_subset (by
        rw [dom_eq_of_isFunc hβf]
        exact isOrdinal_omega.isTransitive _ (zfNat_mem_omega 0))]
      rfl
    have h0 := hβspec (zfNat 0) (zfNat_mem_omega 0) ⟨α₀, hα₀, .inl ⟨hdom0, rfl⟩⟩
    rcases h0 with ⟨_, h⟩ | ⟨k, hk, _, _⟩
    · exact h
    · exact (ZFSet.notMem_empty k (hdom0 ▸ hk)).elim
  have hβ_succ : ∀ n : ℕ, apply βseq (zfNat n) ∈ apply βseq (zfNat (n + 1)) ∧
      (∀ a ∈ tuples V (c.old (apply βseq (zfNat n))) (zfNat r),
        ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc (zfNat l) c.J d) ∧
          ∃ β' ∈ apply βseq (zfNat (n + 1)), Represents c (zfNat l)
            (fixLeft V c.X r l S a) E β') ∧
      ∀ (I : Finset (Fin r)) (k : Fin (r + 1)) (π : Fin r → Fin k.val),
        ∀ a ∈ tuples V (c.old (apply βseq (zfNat n))) (zfNat r),
          ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc (zfNat (k.val + l)) c.J d) ∧
            ∃ β' ∈ apply βseq (zfNat (n + 1)), Represents c (zfNat (k.val + l))
              (substBorel V c.X r l k.val π I S a) E β' := by
    intro n
    have hs := hβspec (zfNat (n + 1)) (zfNat_mem_omega (n + 1))
    have hsub : zfNat.{u} (n + 1) ⊆ dom βseq := by
      rw [dom_eq_of_isFunc hβf]
      exact isOrdinal_omega.isTransitive _ (zfNat_mem_omega (n + 1))
    have hdom_r : dom (restrict βseq (zfNat (n + 1))) = zfNat (n + 1) :=
      dom_restrict_of_subset hsub
    have happ_n : apply (restrict βseq (zfNat (n + 1))) (zfNat n) = apply βseq (zfNat n) :=
      apply_eq_of_mem (isFunction_of_isFunc (restrict_func hβf
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (n + 1)))))
        (pair_mem_restrict.mpr ⟨CaptureVertices.graph hβf (zfNat_mem_omega n),
          zfNat_mem_iff.mpr (Nat.lt_succ_self n)⟩)
    have hstep_n : ∃ y ∈ aleph1In V, rule (restrict βseq (zfNat (n + 1))) y := by
      obtain ⟨β₁, hβ₁, hlt₁, hcfg₁⟩ := hstep (apply βseq (zfNat n)) (hβ_mem n)
      -- Also bound `fixLeft` on `tuples V (c.old (apply βseq (zfNat n))) (zfNat r)`
      obtain ⟨β₂, hβ₂, hfl₂⟩ := by
        have hAm := c.mem_old (hβ_mem n)
        have hAX := c.old_sub (hβ_mem n)
        have hAc := c.count_old (hβ_mem n)
        have hTm := tuples_mem _ hAm _ (zfNat_mem_Vcpe r)
        have hTc := tuples_countable_in_V hAm hAc r
        let R₀ (a γ : ZFSet.{u}) : Prop :=
          ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc (zfNat l) c.J d) ∧
            Represents c (zfNat l) (fixLeft V c.X r l S a) E γ
        have hR₀ : Definable2 V R₀ := by
          have hdef_fl := def_fixLeft hx r l hS
          have hrep : Definable3 V fun T E γ ↦ Represents c (zfNat l) T E γ :=
            def_represents_cpe c l
          have _ := c.forest.mem; have _ := zfNat_mem_Vcpe (V := V) l
          have h := (by zfdef [definable1_isCountableIn (M := V), hdef_fl, hrep] :
            Definable2 V fun a γ ↦
              ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc (zfNat l) c.J d) ∧
                ∃ T ∈ V, T = fixLeft V c.X r l S a ∧ Represents c (zfNat l) T E γ)
          exact h.of_iff fun ρ hρ ↦ exists_congr fun E ↦ and_congr_right fun _ ↦
            and_congr_right fun _ ↦ and_congr_right fun _ ↦
              ⟨fun ⟨_, _, he, hr⟩ ↦ he ▸ hr,
               fun hr ↦ ⟨_, fixLeft_mem_V hx r l hS (hρ 0), rfl, hr⟩⟩
        exact bound_requests hTm hTc hR₀ fun a ha ↦ by
          have hax : a ∈ tuples V c.X (zfNat r) := by
            have hf := (mem_tuples hAm (zfNat_mem_omega r)).mp ha
            exact (mem_tuples hx (zfNat_mem_omega r)).mpr
              ⟨fun z hz ↦ by
                  obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
                  exact ZFSet.pair_mem_prod.mpr ⟨hi, hAX hv⟩, hf.2⟩
          obtain ⟨E, hEm, hEc, hEf, γ, hγ, hrep⟩ :=
            represent c (zfNat_mem_omega l) (fixLeft_borel hx r l hS hax)
          exact ⟨γ, hγ, E, hEm, hEc, hEf, hrep⟩
      obtain ⟨β, hβ, h1β, h2β⟩ := higher hβ₁ hβ₂
      refine ⟨β, hβ, .inr ⟨zfNat n, by rw [hdom_r]; exact zfNat_mem_iff.mpr (Nat.lt_succ_self n),
        fun m hm ↦ by
          rw [hdom_r] at hm
          rcases ZFSet.mem_insert_iff.mp hm with rfl | h'
          · exact ZFSet.mem_insert _ _
          · exact ZFSet.mem_insert_of_mem _ h',
        by rw [happ_n]; exact hβ_mem n, hβ,
        by rw [happ_n]; exact (isOrdinal_aleph1In.mem hβ).isTransitive β₁ h1β hlt₁,
        fun a ha ↦ by
          rw [happ_n] at ha
          obtain ⟨γ, hγ, E, hEm, hEc, hEf, hrep⟩ := hfl₂ a ha
          exact ⟨E, hEm, hEc, hEf, γ, (isOrdinal_aleph1In.mem hβ).isTransitive β₂ h2β hγ, hrep⟩,
        fun cfg _ a ha ↦ by
          rw [happ_n] at ha
          obtain ⟨E, hEm, hEc, hEf, γ, hγ, hrep⟩ := hcfg₁ cfg.1 cfg.2.1 cfg.2.2 a ha
          exact ⟨E, hEm, hEc, hEf, γ, (isOrdinal_aleph1In.mem hβ).isTransitive β₁ h1β hγ, hrep⟩⟩⟩
    have hs := hβspec (zfNat (n + 1)) (zfNat_mem_omega (n + 1)) hstep_n
    rcases hs with ⟨he, _⟩ | ⟨k, hk, hmax, _, _, hlt, hall0, hall⟩
    · rw [hdom_r] at he
      exact (ZFSet.notMem_empty (zfNat n) (he ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self n))).elim
    · rw [hdom_r] at hk hmax
      have hk_eq : k = zfNat n := by
        obtain ⟨j, rfl⟩ := index_cases hk
        have h1 := hmax (zfNat n) (zfNat_mem_iff.mpr (Nat.lt_succ_self n))
        rcases ZFSet.mem_insert_iff.mp h1 with h | h
        · exact h.symm
        · have hjlt : j.val < n + 1 := j.isLt
          have hnlt : n < j.val := zfNat_mem_iff.mp h
          omega
      subst hk_eq
      have happ : apply (restrict βseq (zfNat (n + 1))) (zfNat n) = apply βseq (zfNat n) :=
        apply_eq_of_mem (isFunction_of_isFunc (restrict_func hβf
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (n + 1)))))
          (pair_mem_restrict.mpr ⟨CaptureVertices.graph hβf (zfNat_mem_omega n),
            zfNat_mem_iff.mpr (Nat.lt_succ_self n)⟩)
      rw [happ] at hlt hall0 hall
      exact ⟨hlt, hall0, fun I k' π a ha ↦
        hall (I, ⟨k', π⟩) (Finset.mem_toList.mpr (Finset.mem_univ _)) a ha⟩
  have hβ_mono : ∀ n m : ℕ, n ≤ m →
      apply βseq (zfNat n) = apply βseq (zfNat m) ∨
      apply βseq (zfNat n) ∈ apply βseq (zfNat m) := by
    intro n m hnm
    induction m with
    | zero =>
      have : n = 0 := Nat.le_zero.mp hnm; subst this; exact .inl rfl
    | succ m ih =>
      rcases Nat.eq_or_lt_of_le hnm with rfl | hlt
      · exact .inl rfl
      · rcases ih (Nat.le_of_lt_succ hlt) with he | hmem
        · exact .inr (he ▸ (hβ_succ m).1)
        · exact .inr ((isOrdinal_aleph1In.mem (hβ_mem (m + 1))).isTransitive _
            (hβ_succ m).1 hmem)
  have hold_mono : ∀ n m : ℕ, n ≤ m →
      c.old (apply βseq (zfNat n)) ⊆ c.old (apply βseq (zfNat m)) := fun n m hnm ↦ by
    rcases hβ_mono n m hnm with he | hmem
    · rw [he]
    · exact c_old_sub_of_mem c (hβ_mem m) hmem
  -- Define `D₀ := ⋃_{n ∈ ω} c.old (apply βseq n)`.
  have hdef_g : Definable2 V fun n d ↦ d = c.old (apply βseq n) := by
    have _ := hβm; have _ := c.all.mem; unfold Construction.old
    zfdef [def_app (V := V), app_mem (V := V), def_gather 2, gather_mem 2]
  let g := ZFSet.pairSep (fun n d ↦ d = c.old (apply βseq n)) ZFSet.omega.{u} (powersetIn V c.X)
  have hgm : g ∈ V := pairSep_mem hdef_g omega_mem (powersetIn_mem hx)
  have hgf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn V c.X) g :=
    ⟨Filling.pairSep_subset, fun n hn ↦ by
      have hα := apply_mem_codomain hβf hn
      exact ⟨c.old (apply βseq n),
        Filling.pair_mem_pairSep.mpr ⟨hn,
          (mem_powersetIn hx).mpr ⟨c.mem_old hα, c.old_sub hα⟩, rfl⟩,
        fun _ hd ↦ (Filling.pair_mem_pairSep.mp hd).2.2⟩⟩
  have hg_app : ∀ n : ℕ, apply g (zfNat n) = c.old (apply βseq (zfNat n)) := fun n ↦
    apply_eq_of_mem (isFunction_of_isFunc hgf)
      (Filling.pair_mem_pairSep.mpr ⟨zfNat_mem_omega n,
        (mem_powersetIn hx).mpr ⟨c.mem_old (hβ_mem n), c.old_sub (hβ_mem n)⟩, rfl⟩)
  let D₀ := ZFSet.sUnion (ran g)
  have hD₀m : D₀ ∈ V := sUnion_mem (ran_mem hgm)
  have hD₀X : D₀ ⊆ c.X := fun d hd ↦ by
    obtain ⟨A, hA, hdA⟩ := ZFSet.mem_sUnion.mp hd
    obtain ⟨n, hn⟩ := mem_ran.mp hA
    have hnω := (ZFSet.pair_mem_prod.mp (hgf.1 hn)).1
    exact ((mem_powersetIn hx).mp (apply_mem_codomain hgf hnω)).2
      (by rwa [apply_eq_of_mem (isFunction_of_isFunc hgf) hn])
  have hD₀c : IsCountableIn V D₀ :=
    hasInjectionIn_sUnion_of_indexed_countable omega_mem hasInjectionIn_omega_prod_omega
      hgm (isFunction_of_isFunc hgf) (dom_eq_of_isFunc hgf) fun n hn ↦ by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
        rw [hg_app k]; exact c.count_old (hβ_mem k)
  have hmem_D₀ : ∀ d, d ∈ D₀ ↔ ∃ n : ℕ, d ∈ c.old (apply βseq (zfNat n)) := fun d ↦ by
    simp only [D₀, ZFSet.mem_sUnion, mem_ran]
    constructor
    · rintro ⟨A, ⟨n, hng⟩, hdA⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgf.1 hng)).1
      refine ⟨k, ?_⟩
      rwa [← hg_app k, apply_eq_of_mem (isFunction_of_isFunc hgf) hng]
    · rintro ⟨n, hd⟩
      exact ⟨c.old (apply βseq (zfNat n)),
        ⟨zfNat n, hg_app n ▸ CaptureVertices.graph hgf (zfNat_mem_omega n)⟩, hd⟩
  have hfin_D₀ : ∀ (I : Finset (Fin r)) (x : ZFSet.{u}),
      (∀ i ∈ I, apply x (zfNat i.val) ∈ D₀) →
      ∃ n : ℕ, ∀ i ∈ I, apply x (zfNat i.val) ∈ c.old (apply βseq (zfNat n)) := by
    intro I x hI
    induction I using Finset.induction_on with
    | empty => exact ⟨0, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
    | @insert a t _ ih =>
      obtain ⟨n₁, h₁⟩ := (hmem_D₀ _).mp (hI a (Finset.mem_insert_self a t))
      obtain ⟨n₂, h₂⟩ := ih fun i hi ↦ hI i (Finset.mem_insert_of_mem hi)
      refine ⟨max n₁ n₂, fun i hi ↦ ?_⟩
      rcases Finset.mem_insert.mp hi with rfl | ht
      · exact hold_mono n₁ (max n₁ n₂) (le_max_left _ _) h₁
      · exact hold_mono n₂ (max n₁ n₂) (le_max_right _ _) (h₂ i ht)
  refine ⟨D₀, hD₀m, hD₀X, hD₀c, fun x hxt ↦ ?_⟩
  have hfx := (mem_tuples hx (zfNat_mem_omega r)).mp hxt
  have hrx_m : ran x ∈ V :=
    ran_mem (TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_Vcpe r)) hxt)
  have hrx_X : ran x ⊆ c.X := fun v hv ↦ by
    obtain ⟨i, hi⟩ := mem_ran.mp hv
    exact (ZFSet.pair_mem_prod.mp (hfx.1 hi)).2
  have hrx_c : IsCountableIn V (ran x) :=
    countable_range (zfNat_mem_Vcpe r)
      (isCountableIn_of_subset (zfNat_mem_Vcpe r) omega_mem
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega r)) isCountableIn_omega)
      (TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_Vcpe r)) hxt) hfx
  constructor
  · -- `(→)`: apply `Positive` to `D₀ ∪ ran x`.
    intro hpos
    obtain ⟨y, hyt, hyd, hya, hys⟩ := hpos (D₀ ∪ ran x) (union_mem hD₀m hrx_m)
      (fun v hv ↦ (ZFSet.mem_union.mp hv).elim (hD₀X ·) (hrx_X ·))
      (isCountableIn_union hD₀m hrx_m hD₀c hrx_c)
    refine ⟨y, hyt, hyd,
      fun j hj hd ↦ hya j hj (ZFSet.mem_union.mpr (.inl hd)),
      fun i hi j hj heq ↦ hya j hj (ZFSet.mem_union.mpr (.inr
        (mem_ran.mpr ⟨i, heq ▸ pair_apply_mem (isFunction_of_isFunc hfx)
          ((dom_eq_of_isFunc hfx).symm ▸ hi)⟩))),
      (ZFSet.mem_sep.mp hys).2⟩
  · -- `(←)`: apply `hβ_succ` on the finite partition `I = { i | x_i ∈ D₀ }` and deduplicate `Iᶜ`.
    rintro ⟨y, hyt, hyd, hya, hdisj, hSxy⟩
    let I : Finset (Fin r) := Finset.univ.filter fun i : Fin r ↦ apply x (zfNat i.val) ∈ D₀
    obtain ⟨n, hnI⟩ := hfin_D₀ I x fun i hi ↦ (Finset.mem_filter.mp hi).2
    let x₀ : ZFSet.{u} := hα₀_ne.choose
    have hx₀_n : x₀ ∈ c.old (apply βseq (zfNat n)) :=
      hold_mono 0 n (Nat.zero_le n) (hβ_zero.symm ▸ hα₀_ne.choose_spec)
    let a := zfFinSeq r fun i : Fin r ↦ if i ∈ I then apply x (zfNat i.val) else x₀
    have ha_old : a ∈ tuples V (c.old (apply βseq (zfNat n))) (zfNat r) :=
      (mem_tuples (c.mem_old (hβ_mem n)) (zfNat_mem_omega r)).mpr (tuple_func fun i ↦ by
        split_ifs with hi
        · exact hnI i hi
        · exact hx₀_n)
    -- Deduplicate `{ apply x i | i ∉ I }` into a distinct tuple of length `k ≤ r`.
    let vals : Finset ZFSet.{u} := (Finset.univ.filter fun i : Fin r ↦ i ∉ I).image
      fun i ↦ apply x (zfNat i.val)
    have hcard : vals.card ≤ r := by
      calc vals.card
          ≤ (Finset.univ.filter fun i : Fin r ↦ i ∉ I).card := Finset.card_image_le
        _ ≤ (Finset.univ : Finset (Fin r)).card := Finset.card_filter_le _ _
        _ = r := Fintype.card_fin r
    let k : Fin (r + 1) := ⟨vals.card, Nat.lt_succ_of_le hcard⟩
    let eV : Fin k.val ≃ { v // v ∈ vals } :=
      (finCongr (Fintype.card_coe vals).symm).trans (Fintype.equivFin { v // v ∈ vals }).symm
    let x_new := zfFinSeq k.val fun j : Fin k.val ↦ (eV j).val
    have hxn_mem : ∀ j : Fin k.val, apply x_new (zfNat j.val) ∈ vals := fun j ↦ by
      rw [tuple_apply]; exact (eV j).property
    have hxn_X : ∀ j : Fin k.val, apply x_new (zfNat j.val) ∈ c.X := fun j ↦ by
      obtain ⟨i, _, hi⟩ := Finset.mem_image.mp (hxn_mem j)
      rw [← hi]; exact apply_mem_codomain hfx (index_mem i)
    have hxnt : x_new ∈ tuples V c.X (zfNat k.val) :=
      (mem_tuples hx (zfNat_mem_omega k.val)).mpr (tuple_func fun j ↦ by
        have := hxn_X j; rwa [tuple_apply] at this)
    have hxn_dist : Distinct (zfNat k.val) x_new := by
      intro i hi j hj heq
      obtain ⟨a', rfl⟩ := index_cases hi
      obtain ⟨b', rfl⟩ := index_cases hj
      rw [tuple_apply, tuple_apply] at heq
      have := eV.injective (Subtype.ext heq)
      exact congrArg (fun u : Fin k.val ↦ zfNat.{u} u.val) this
    have hxn_not_D₀ : ∀ j : Fin k.val, apply x_new (zfNat j.val) ∉ D₀ := fun j ↦ by
      obtain ⟨i, hi, heq⟩ := Finset.mem_image.mp (hxn_mem j)
      rw [← heq]
      have hni := (Finset.mem_filter.mp hi).2
      simpa only [I, Finset.mem_filter, Finset.mem_univ, true_and] using hni
    have hxn_disj_y : ∀ i ∈ zfNat k.val, ∀ j ∈ zfNat l, apply x_new i ≠ apply y j := by
      intro i hi j hj heq
      obtain ⟨a', rfl⟩ := index_cases hi
      obtain ⟨i₀, _, hi₀⟩ := Finset.mem_image.mp (hxn_mem a')
      exact hdisj (zfNat i₀.val) (index_mem i₀) j hj (hi₀.trans heq)
    by_cases hI_all : ∀ i : Fin r, i ∈ I
    · -- All coordinates of `x` lie in `D₀`, so use `fixLeft` directly!
      have ha_eq : a = x := func_ext
        ((mem_tuples hx (zfNat_mem_omega r)).mp
          (by
            have hf := (mem_tuples (c.mem_old (hβ_mem n)) (zfNat_mem_omega r)).mp ha_old
            exact (mem_tuples hx (zfNat_mem_omega r)).mpr
              ⟨fun z hz ↦ by
                  obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
                  exact ZFSet.pair_mem_prod.mpr ⟨hi, c.old_sub (hβ_mem n) hv⟩,
               hf.2⟩))
        hfx fun idx hidx ↦ by
          obtain ⟨i, rfl⟩ := index_cases hidx
          rw [tuple_apply, ite_eq_left (hI_all i)]
      obtain ⟨E, hEm, hEc, hEf, γ, hγ, hrep⟩ := (hβ_succ n).2.1 a ha_old
      rw [ha_eq] at hrep
      have hγ_ord : γ ∈ aleph1In V :=
        isOrdinal_aleph1In.isTransitive _ (hβ_mem (n + 1)) hγ
      have hy_late : Late c (zfNat l) γ y :=
        ⟨hyt, hyd, fun j hj hd ↦ hya j hj
          ((hmem_D₀ _).mpr ⟨n + 1, c_old_sub_of_mem c (hβ_mem (n + 1)) hγ hd⟩)⟩
      obtain ⟨p, hpE, hOn⟩ := (hrep y hy_late).mp ((mem_fixLeft hx r l hxt hyt).mpr hSxy)
      have hpf : ZFSet.IsFunc (zfNat l) c.J p := hEf p hpE
      intro D hDm hDX hDc
      let D' := D ∪ D₀
      obtain ⟨γ₀, hγ₀, hD'_sub⟩ := c.bound (union_mem hDm hD₀m)
        (isCountableIn_union hDm hD₀m hDc hD₀c)
        (fun v hv ↦ (ZFSet.mem_union.mp hv).elim (hDX ·) (hD₀X ·))
      obtain ⟨δ, hδ, hγ₀δ, hγδ⟩ := higher hγ₀ hγ_ord
      obtain ⟨z, hz_late, hOn_z⟩ := late_rectangle c (zfNat_mem_omega l) hpf hδ
      have hz_γ : Late c (zfNat l) γ z := hz_late.earlier (sub_stage hδ hγδ)
      have hSxz : concatTuple r l x z ∈ S :=
        (mem_fixLeft hx r l hxt hz_late.1).mp ((hrep z hz_γ).mpr ⟨p, hpE, hOn_z⟩)
      exact ⟨z, hz_late.1, hz_late.2.1,
        fun j hj hd ↦ hz_late.2.2 j hj
          (c_old_sub_of_mem c hδ hγ₀δ (hD'_sub (ZFSet.mem_union.mpr (.inl hd)))),
        ZFSet.mem_sep.mpr ⟨hz_late.1, hSxz⟩⟩
    · -- There is at least one index outside `I`, so `0 < k.val` and `π` is well-defined!
      push Not at hI_all
      obtain ⟨i₁, hi₁⟩ := hI_all
      have hk_pos : 0 < k.val := by
        refine Finset.card_pos.mpr ⟨apply x (zfNat i₁.val),
          Finset.mem_image.mpr ⟨i₁, Finset.mem_filter.mpr ⟨Finset.mem_univ i₁, hi₁⟩, rfl⟩⟩
      let π' : Fin r → Fin k.val := fun i ↦
        if hi : i ∈ I then ⟨0, hk_pos⟩
        else eV.symm ⟨apply x (zfNat i.val), Finset.mem_image.mpr
          ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ i, hi⟩, rfl⟩⟩
      have hrec : ∀ i : Fin r, if i ∈ I then apply a (zfNat i.val) = apply x (zfNat i.val)
          else apply x_new (zfNat (π' i).val) = apply x (zfNat i.val) := fun i ↦ by
        by_cases hi : i ∈ I
        · rw [ite_eq_left hi, tuple_apply, ite_eq_left hi]
        · rw [ite_eq_right hi]; dsimp only [π']; rw [dite_eq_right hi, tuple_apply]; simp
      obtain ⟨E, hEm, hEc, hEf, γ, hγ, hrep⟩ := (hβ_succ n).2.2 I k π' a ha_old
      have hγ_ord : γ ∈ aleph1In V :=
        isOrdinal_aleph1In.isTransitive _ (hβ_mem (n + 1)) hγ
      have ht_late : Late c (zfNat (k.val + l)) γ (concatTuple k.val l x_new y) := by
        refine ⟨concatTuple_mem_tuples hx hxnt hyt, ?_, ?_⟩
        · intro i hi j hj heq
          obtain ⟨a', rfl⟩ := index_cases hi
          obtain ⟨b', rfl⟩ := index_cases hj
          change apply (zfFinSeq (k.val + l) fun t : Fin (k.val + l) ↦
            if t.val < k.val then apply x_new (zfNat t.val) else apply y (zfNat (t.val - k.val)))
            (zfNat a'.val) =
            apply (zfFinSeq (k.val + l) fun t : Fin (k.val + l) ↦
              if t.val < k.val then apply x_new (zfNat t.val) else apply y (zfNat (t.val - k.val)))
              (zfNat b'.val) at heq
          rw [tuple_apply (i := a'), tuple_apply (i := b')] at heq
          split_ifs at heq with ha' hb' hb'
          · exact hxn_dist (zfNat a'.val) (zfNat_mem_iff.mpr ha')
              (zfNat b'.val) (zfNat_mem_iff.mpr hb') heq
          · exact (hxn_disj_y (zfNat a'.val) (zfNat_mem_iff.mpr ha')
              (zfNat (b'.val - k.val)) (zfNat_mem_iff.mpr (by omega)) heq).elim
          · exact (hxn_disj_y (zfNat b'.val) (zfNat_mem_iff.mpr hb')
              (zfNat (a'.val - k.val)) (zfNat_mem_iff.mpr (by omega)) heq.symm).elim
          · have hsub_eq := zfNat_injective (hyd (zfNat (a'.val - k.val))
              (zfNat_mem_iff.mpr (by omega)) (zfNat (b'.val - k.val))
              (zfNat_mem_iff.mpr (by omega)) heq)
            exact congrArg zfNat (by omega)
        · intro i hi hd
          obtain ⟨a', rfl⟩ := index_cases hi
          change apply (zfFinSeq (k.val + l) fun t : Fin (k.val + l) ↦
            if t.val < k.val then apply x_new (zfNat t.val) else apply y (zfNat (t.val - k.val)))
            (zfNat a'.val) ∈ c.old γ at hd
          rw [tuple_apply (i := a')] at hd
          have hd0 : _ ∈ D₀ := (hmem_D₀ _).mpr ⟨n + 1, c_old_sub_of_mem c (hβ_mem (n + 1)) hγ hd⟩
          split_ifs at hd0 with ha'
          · exact hxn_not_D₀ ⟨a'.val, ha'⟩ hd0
          · exact hya (zfNat (a'.val - k.val)) (zfNat_mem_iff.mpr (by omega)) hd0
      have ht_in : concatTuple k.val l x_new y ∈ substBorel V c.X r l k.val π' I S a :=
        (mem_substBorel hx r l k.val π' I
          (by
            have hf := (mem_tuples (c.mem_old (hβ_mem n)) (zfNat_mem_omega r)).mp ha_old
            exact (mem_tuples hx (zfNat_mem_omega r)).mpr
              ⟨fun z hz ↦ by
                  obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
                  exact ZFSet.pair_mem_prod.mpr ⟨hi, c.old_sub (hβ_mem n) hv⟩,
               hf.2⟩)
          hxnt hyt hrec hxt).mpr hSxy
      obtain ⟨p, hpE, hOn⟩ := (hrep _ ht_late).mp ht_in
      have hpf : ZFSet.IsFunc (zfNat (k.val + l)) c.J p := hEf p hpE
      let q := zfFinSeq l fun j : Fin l ↦ apply p (zfNat (k.val + j.val))
      have hqf : ZFSet.IsFunc (zfNat l) c.J q :=
        tuple_func fun j ↦ apply_mem_codomain hpf (index_mem ⟨k.val + j.val, by omega⟩)
      intro D hDm hDX hDc
      let D' := D ∪ D₀ ∪ ran x
      obtain ⟨γ₀, hγ₀, hD'_sub⟩ := c.bound (union_mem (union_mem hDm hD₀m) hrx_m)
        (isCountableIn_union (union_mem hDm hD₀m) hrx_m
          (isCountableIn_union hDm hD₀m hDc hD₀c) hrx_c)
        (fun v hv ↦ (ZFSet.mem_union.mp hv).elim
          (fun h ↦ (ZFSet.mem_union.mp h).elim (hDX ·) (hD₀X ·)) (hrx_X ·))
      obtain ⟨δ, hδ, hγ₀δ, hγδ⟩ := higher hγ₀ hγ_ord
      obtain ⟨z, hz_late, hOn_z⟩ := late_rectangle c (zfNat_mem_omega l) hqf hδ
      have hza_D' : CaptureVertices.Avoids (zfNat l) z D' :=
        fun j hj hd ↦ hz_late.2.2 j hj (c_old_sub_of_mem c hδ hγ₀δ (hD'_sub hd))
      have hxz_disj : ∀ i ∈ zfNat k.val, ∀ j ∈ zfNat l, apply x_new i ≠ apply z j := by
        intro i hi j hj heq
        obtain ⟨a', rfl⟩ := index_cases hi
        obtain ⟨i₀, _, hi₀⟩ := Finset.mem_image.mp (hxn_mem a')
        exact hza_D' j hj (ZFSet.mem_union.mpr (.inr
          (mem_ran.mpr ⟨zfNat i₀.val, hi₀.trans heq ▸ pair_apply_mem (isFunction_of_isFunc hfx)
            ((dom_eq_of_isFunc hfx).symm ▸ index_mem i₀)⟩)))
      have ht'_late : Late c (zfNat (k.val + l)) γ (concatTuple k.val l x_new z) := by
        refine ⟨concatTuple_mem_tuples hx hxnt hz_late.1, ?_, ?_⟩
        · intro i hi j hj heq
          obtain ⟨a', rfl⟩ := index_cases hi
          obtain ⟨b', rfl⟩ := index_cases hj
          change apply (zfFinSeq (k.val + l) fun t : Fin (k.val + l) ↦
            if t.val < k.val then apply x_new (zfNat t.val) else apply z (zfNat (t.val - k.val)))
            (zfNat a'.val) =
            apply (zfFinSeq (k.val + l) fun t : Fin (k.val + l) ↦
              if t.val < k.val then apply x_new (zfNat t.val) else apply z (zfNat (t.val - k.val)))
              (zfNat b'.val) at heq
          rw [tuple_apply (i := a'), tuple_apply (i := b')] at heq
          split_ifs at heq with ha' hb' hb'
          · exact hxn_dist (zfNat a'.val) (zfNat_mem_iff.mpr ha')
              (zfNat b'.val) (zfNat_mem_iff.mpr hb') heq
          · exact (hxz_disj (zfNat a'.val) (zfNat_mem_iff.mpr ha')
              (zfNat (b'.val - k.val)) (zfNat_mem_iff.mpr (by omega)) heq).elim
          · exact (hxz_disj (zfNat b'.val) (zfNat_mem_iff.mpr hb')
              (zfNat (a'.val - k.val)) (zfNat_mem_iff.mpr (by omega)) heq.symm).elim
          · have hsub_eq := zfNat_injective (hz_late.2.1 (zfNat (a'.val - k.val))
              (zfNat_mem_iff.mpr (by omega)) (zfNat (b'.val - k.val))
              (zfNat_mem_iff.mpr (by omega)) heq)
            exact congrArg zfNat (by omega)
        · intro i hi hd
          obtain ⟨a', rfl⟩ := index_cases hi
          change apply (zfFinSeq (k.val + l) fun t : Fin (k.val + l) ↦
            if t.val < k.val then apply x_new (zfNat t.val) else apply z (zfNat (t.val - k.val)))
            (zfNat a'.val) ∈ c.old γ at hd
          rw [tuple_apply (i := a')] at hd
          split_ifs at hd with ha'
          · exact hxn_not_D₀ ⟨a'.val, ha'⟩
              ((hmem_D₀ _).mpr ⟨n + 1, c_old_sub_of_mem c (hβ_mem (n + 1)) hγ hd⟩)
          · exact hz_late.2.2 (zfNat (a'.val - k.val)) (zfNat_mem_iff.mpr (by omega))
              (c_old_sub_of_mem c hδ hγδ hd)
      have ht'_on : On (zfNat (k.val + l)) (concatTuple k.val l x_new z) p := by
        intro i hi
        obtain ⟨a', rfl⟩ := index_cases hi
        change InTreeBody (apply (zfFinSeq (k.val + l) fun t : Fin (k.val + l) ↦
          if t.val < k.val then apply x_new (zfNat t.val) else apply z (zfNat (t.val - k.val)))
          (zfNat a'.val)) (apply p (zfNat a'.val))
        rw [tuple_apply (i := a')]
        split_ifs with ha'
        · have h := hOn (zfNat a'.val) (index_mem a')
          change InTreeBody (apply (zfFinSeq (k.val + l) fun t : Fin (k.val + l) ↦
            if t.val < k.val then apply x_new (zfNat t.val) else apply y (zfNat (t.val - k.val)))
            (zfNat a'.val)) (apply p (zfNat a'.val)) at h
          rw [tuple_apply (i := a'), ite_eq_left ha'] at h; exact h
        · have h := hOn_z (zfNat (a'.val - k.val)) (zfNat_mem_iff.mpr (by omega))
          have hq_app : apply q (zfNat (a'.val - k.val)) = apply p (zfNat a'.val) := by
            change apply (zfFinSeq l fun j : Fin l ↦ apply p (zfNat (k.val + j.val)))
              (zfNat (a'.val - k.val)) = _
            rw [tuple_apply (i := ⟨a'.val - k.val, by omega⟩)]
            simp only; congr 2; omega
          rwa [hq_app] at h
      have ht'_in : concatTuple k.val l x_new z ∈ substBorel V c.X r l k.val π' I S a :=
        (hrep _ ht'_late).mpr ⟨p, hpE, ht'_on⟩
      have hSxz : concatTuple r l x z ∈ S :=
        (mem_substBorel hx r l k.val π' I
          (by
            have hf := (mem_tuples (c.mem_old (hβ_mem n)) (zfNat_mem_omega r)).mp ha_old
            exact (mem_tuples hx (zfNat_mem_omega r)).mpr
              ⟨fun z hz ↦ by
                  obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
                  exact ZFSet.pair_mem_prod.mpr ⟨hi, c.old_sub (hβ_mem n) hv⟩,
               hf.2⟩)
          hxnt hz_late.1 hrec hxt).mp ht'_in
      exact ⟨z, hz_late.1, hz_late.2.1,
        fun j hj hd ↦ hza_D' j hj (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl hd)))),
        ZFSet.mem_sep.mpr ⟨hz_late.1, hSxz⟩⟩

/-- Cone-restricted base-stage witness equivalence (`y ∈ B`) for
`c : Construction V`, obtained by applying `construction_pos_ext` to
`S ∩ liftTail B`. -/
theorem construction_pos_ext_B (c : Construction V) (r l : ℕ) {B S : ZFSet.{u}}
    (hB : B ∈ borel V c.X (zfNat l))
    (hS : S ∈ borel V c.X (zfNat (r + l))) :
    ∃ D₀ ∈ V, D₀ ⊆ c.X ∧ IsCountableIn V D₀ ∧
      ∀ x ∈ tuples V c.X (zfNat r),
        Positive V c.X (zfNat l)
          (ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) B) ↔
          ∃ y ∈ B, Distinct (zfNat l) y ∧
            CaptureVertices.Avoids (zfNat l) y D₀ ∧
            (∀ i ∈ zfNat r, ∀ j ∈ zfNat l, apply x i ≠ apply y j) ∧
            concatTuple r l x y ∈ S := by
  let tailMap : Fin l → Fin (r + l) := fun q ↦ ⟨r + q.val, by omega⟩
  let S_B := S ∩ ZFSet.sep (fun t ↦ reindexTuple (r + l) l tailMap t ∈ B)
    (tuples V c.X (zfNat (r + l)))
  have hSB_b : S_B ∈ borel V c.X (zfNat (r + l)) :=
    borel_inter c.mem_X (zfNat_mem_Vcpe (r + l)) hS (borel_reindex c.mem_X tailMap hB)
  obtain ⟨D₀, hD₀m, hD₀X, hD₀c, hext⟩ := construction_pos_ext c r l hSB_b
  have hBsub : B ⊆ tuples V c.X (zfNat l) := borel_sub c.mem_X (zfNat_mem_Vcpe l) hB
  have htail_eq : ∀ {x y : ZFSet.{u}},
      x ∈ tuples V c.X (zfNat r) → y ∈ tuples V c.X (zfNat l) →
      reindexTuple (r + l) l tailMap (concatTuple r l x y) = y := fun {x y} hx hy ↦ by
    have hct := concatTuple_mem_tuples c.mem_X hx hy
    exact func_ext
      ((mem_tuples c.mem_X (zfNat_mem_omega l)).mp (reindexTuple_mem_tuples c.mem_X tailMap hct))
      ((mem_tuples c.mem_X (zfNat_mem_omega l)).mp hy) fun idx hidx ↦ by
        obtain ⟨q, rfl⟩ := index_cases hidx
        rw [apply_reindexTuple tailMap _ q]
        change apply (zfFinSeq (r + l) fun t : Fin (r + l) ↦
          if t.val < r then apply x (zfNat t.val) else apply y (zfNat (t.val - r)))
          (zfNat (r + q.val)) = _
        rw [tuple_apply (i := ⟨r + q.val, by omega⟩)]
        simp
  refine ⟨D₀, hD₀m, hD₀X, hD₀c, fun x hxt ↦ ?_⟩
  have hsep_eq : ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) B =
      ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S_B) (tuples V c.X (zfNat l)) := by
    ext z; simp only [S_B, ZFSet.mem_sep, ZFSet.mem_inter]
    constructor
    · rintro ⟨hzB, hzS⟩
      have hzt := hBsub hzB
      have hct := concatTuple_mem_tuples c.mem_X hxt hzt
      exact ⟨hzt, hzS, hct, (htail_eq hxt hzt).symm ▸ hzB⟩
    · rintro ⟨hzt, hzS, _, htailB⟩
      exact ⟨(htail_eq hxt hzt) ▸ htailB, hzS⟩
  rw [hsep_eq, hext x hxt]
  constructor
  · rintro ⟨y, hyt, hyd, hya, hdisj, hSBxy⟩
    obtain ⟨hSxy, hsep⟩ := ZFSet.mem_inter.mp hSBxy
    exact ⟨y, (htail_eq hxt hyt) ▸ (ZFSet.mem_sep.mp hsep).2, hyd, hya, hdisj, hSxy⟩
  · rintro ⟨y, hyB, hyd, hya, hdisj, hSxy⟩
    have hyt := hBsub hyB
    have hct := concatTuple_mem_tuples c.mem_X hxt hyt
    exact ⟨y, hyt, hyd, hya, hdisj,
      ZFSet.mem_inter.mpr ⟨hSxy, ZFSet.mem_sep.mpr ⟨hct, (htail_eq hxt hyt).symm ▸ hyB⟩⟩⟩

/-- Swapped-coordinate base-stage witness equivalence for `c : Construction V`. -/
theorem construction_pos_ext_swap (c : Construction V) (m l : ℕ) {R : ZFSet.{u}}
    (hR : R ∈ borel V c.X (zfNat (m + l))) :
    ∃ D₁ ∈ V, D₁ ⊆ c.X ∧ IsCountableIn V D₁ ∧
      ∀ z ∈ tuples V c.X (zfNat l),
        Positive V c.X (zfNat m)
          (ZFSet.sep (fun u ↦ concatTuple m l u z ∈ R) (tuples V c.X (zfNat m))) ↔
          ∃ u ∈ tuples V c.X (zfNat m), Distinct (zfNat m) u ∧
            CaptureVertices.Avoids (zfNat m) u D₁ ∧
            (∀ q ∈ zfNat l, ∀ i ∈ zfNat m, apply z q ≠ apply u i) ∧
            concatTuple m l u z ∈ R := by
  let swapMap : Fin (m + l) → Fin (l + m) := fun i ↦
    if h : i.val < m then ⟨l + i.val, by omega⟩ else ⟨i.val - m, by have := i.isLt; omega⟩
  let Rswap := ZFSet.sep (fun t ↦ reindexTuple (l + m) (m + l) swapMap t ∈ R)
    (tuples V c.X (zfNat (l + m)))
  have hRs_b : Rswap ∈ borel V c.X (zfNat (l + m)) := borel_reindex c.mem_X swapMap hR
  obtain ⟨D₁, hD₁m, hD₁X, hD₁c, hext⟩ := construction_pos_ext c l m hRs_b
  have hsw_eq : ∀ {u z : ZFSet.{u}},
      u ∈ tuples V c.X (zfNat m) → z ∈ tuples V c.X (zfNat l) →
      reindexTuple (l + m) (m + l) swapMap (concatTuple l m z u) = concatTuple m l u z := by
    intro u z hu hz
    have hct1 := concatTuple_mem_tuples c.mem_X hz hu
    have hct2 := concatTuple_mem_tuples c.mem_X hu hz
    exact func_ext
      ((mem_tuples c.mem_X (zfNat_mem_omega (m + l))).mp
        (reindexTuple_mem_tuples c.mem_X swapMap hct1))
      ((mem_tuples c.mem_X (zfNat_mem_omega (m + l))).mp hct2) fun idx hidx ↦ by
        obtain ⟨i, rfl⟩ := index_cases hidx
        rw [apply_reindexTuple swapMap _ i]
        change apply (zfFinSeq (l + m) fun t : Fin (l + m) ↦
          if t.val < l then apply z (zfNat t.val) else apply u (zfNat (t.val - l)))
          (zfNat (swapMap i).val) =
          apply (zfFinSeq (m + l) fun t : Fin (m + l) ↦
            if t.val < m then apply u (zfNat t.val) else apply z (zfNat (t.val - m)))
          (zfNat i.val)
        rw [tuple_apply (i := swapMap i), tuple_apply (i := i)]
        dsimp only [swapMap]
        by_cases h1 : i.val < m
        · simp only [dite_eq_left h1, ite_eq_left h1]
          have hge : ¬ l + i.val < l := by omega
          rw [ite_eq_right hge]; congr 2; omega
        · simp only [dite_eq_right h1, ite_eq_right h1]
          have hlt : i.val - m < l := by omega
          rw [ite_eq_left hlt]
  refine ⟨D₁, hD₁m, hD₁X, hD₁c, fun z hzt ↦ ?_⟩
  have hsep_eq : ZFSet.sep (fun u ↦ concatTuple m l u z ∈ R) (tuples V c.X (zfNat m)) =
      ZFSet.sep (fun u ↦ concatTuple l m z u ∈ Rswap) (tuples V c.X (zfNat m)) := by
    ext u; simp only [Rswap, ZFSet.mem_sep]
    exact and_congr_right fun hut ↦ by
      rw [hsw_eq hut hzt]
      exact ⟨fun h ↦ ⟨concatTuple_mem_tuples c.mem_X hzt hut, h⟩, fun h ↦ h.2⟩
  rw [hsep_eq, hext z hzt]
  exact exists_congr fun u ↦ and_congr_right fun hut ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ by
      simp only [Rswap, ZFSet.mem_sep, hsw_eq hut hzt]
      exact ⟨fun h ↦ h.2, fun h ↦ ⟨concatTuple_mem_tuples c.mem_X hzt hut, h⟩⟩

end TopologyByExample.Forcing.CaptureWideModels
