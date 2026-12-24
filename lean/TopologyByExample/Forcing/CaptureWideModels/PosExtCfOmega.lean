/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PosExtStage
public import TopologyByExample.Forcing.CaptureWideModels.LimitInduced
public import TopologyByExample.Forcing.Internal.HTheta

/-!
# `HasPosExt` from countable elementary submodel extensions

Reduces `HasPosExt W₀.carrier X` (used at `cf(δ) = ω` limit cuts of the wide
iteration, before Case 2 `C_l ↾ B` steps) to Statement 3's extension
property over a countable elementary submodel `N ≺ H(θ)^{W₀}`:

1. `matchesSpec` and `pullbackSpec`: finite substitution/fixing of coordinates
   on `tuples V X (zfNat (m + l))` mapping into `tuples V X (zfNat (r + l))`.
2. `pullbackSpec_borel`: `pullbackSpec` preserves Borelness (`borel V X`).
3. `hasPosExt_of_elem_extension`: given `S ∈ borel W₀.carrier X (zfNat (r + l))`,
   choose a regular uncountable cardinal `θ` and a countable elementary
   submodel `N ≺ H(θ)^{W₀}` containing `X` and `S`, and set `D₀ := N ∩ X`.
   For any `x ∈ tuples W₀.carrier X (zfNat r)` and distinct
   `y ∈ tuples W₀.carrier X (zfNat l)` avoiding `D₀ ∪ ran x` with
   `concatTuple r l x y ∈ S`, deduplicating the entries of `x` outside `N`
   yields a strictly distinct `x_out ∈ tuples W₀ (X \ N) (zfNat m)` and a
   Borel relation `pullbackSpec W₀ X S r l m spec ∈ borel W₀ X (zfNat (m + l))`
   with `concatTuple m l x_out z ∈ pullbackSpec ... ↔ concatTuple r l x z ∈ S`.
   Applying the elementary extension hypothesis yields positivity of `S_x`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep

/-! ### 1. Finite tuple substitution -/

/-- Helper: membership in `zfFinSeq r f`. -/
private theorem mem_zfFinSeq_pe {r : ℕ} (f : Fin r → ZFSet.{u}) {z : ZFSet.{u}} :
    z ∈ zfFinSeq r f ↔ ∃ i : Fin r, z = ZFSet.pair (zfNat i.val) (f i) := by
  induction r with
  | zero =>
    change z ∈ (∅ : ZFSet.{u}) ↔ _
    exact ⟨fun h ↦ (ZFSet.notMem_empty z h).elim, fun ⟨i, _⟩ ↦ Fin.elim0 i⟩
  | succ k ih =>
    change z ∈ insert (ZFSet.pair (zfNat k) (f (Fin.last k)))
      (zfFinSeq k fun i ↦ f i.castSucc) ↔ _
    rw [ZFSet.mem_insert_iff, ih]
    constructor
    · rintro (rfl | ⟨i, rfl⟩)
      · exact ⟨Fin.last k, rfl⟩
      · exact ⟨i.castSucc, rfl⟩
    · rintro ⟨i, rfl⟩
      refine Fin.lastCases ?_ (fun j ↦ ?_) i
      · exact .inl rfl
      · exact .inr ⟨j, rfl⟩

/-- Helper: `zfFinSeq r f` is a function `zfNat r → X` whenever every `f i ∈ X`. -/
private theorem isFunc_zfFinSeq_pe {X : ZFSet.{u}} {r : ℕ} (f : Fin r → ZFSet.{u})
    (hf : ∀ i : Fin r, f i ∈ X) : ZFSet.IsFunc (zfNat r) X (zfFinSeq r f) := by
  refine ⟨fun z hz ↦ ?_, fun a ha ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := (mem_zfFinSeq_pe f).mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt, hf i⟩
  · obtain ⟨i, rfl⟩ := index_cases ha
    refine ⟨f i, (mem_zfFinSeq_pe f).mpr ⟨i, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨j, hj⟩ := (mem_zfFinSeq_pe f).mp hy
    obtain ⟨e1, e2⟩ := ZFSet.pair_inj.mp hj
    have : j = i := Fin.ext (zfNat_injective e1.symm)
    rw [e2, this]

/-- Substitute constants (`Sum.inl a`) and projected coordinates (`Sum.inr j`)
of `t : Fin m → X` to build an `r`-tuple in `X`. -/
def matchesSpec (r m : ℕ) (spec : Fin r → Sum ZFSet.{u} (Fin m)) (t : ZFSet.{u}) : ZFSet.{u} :=
  zfFinSeq r fun i ↦
    match spec i with
    | .inl a => a
    | .inr j => apply t (zfNat j.val)

/-- `matchesSpec` produces an element of `tuples V X (zfNat r)` whenever every
constant lies in `X` and `t ∈ tuples V X (zfNat m)`. -/
theorem matchesSpec_mem_tuples {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hX : X ∈ V) {r m : ℕ} (spec : Fin r → Sum ZFSet.{u} (Fin m))
    (hconst : ∀ i a, spec i = .inl a → a ∈ X)
    {t : ZFSet.{u}} (ht : t ∈ tuples V X (zfNat m)) :
    matchesSpec r m spec t ∈ tuples V X (zfNat r) := by
  have htf := (mem_tuples hX (zfNat_mem_omega m)).mp ht
  refine (mem_tuples hX (zfNat_mem_omega r)).mpr (isFunc_zfFinSeq_pe _ fun i ↦ ?_)
  cases hs : spec i with
  | inl a => exact hconst i a hs
  | inr j => exact apply_mem_codomain htf (zfNat_mem_iff.mpr j.isLt)

/-- Coordinate evaluation of `matchesSpec`. -/
theorem apply_matchesSpec (r m : ℕ) (spec : Fin r → Sum ZFSet.{u} (Fin m))
    (t : ZFSet.{u}) (i : Fin r) :
    apply (matchesSpec r m spec t) (zfNat i.val) =
      match spec i with
      | .inl a => a
      | .inr j => apply t (zfNat j.val) :=
  tuple_apply _ i

/-- Pull back `S ⊆ tuples V X (zfNat (r + l))` along a substitution spec
fixing constants in `X` and leaving the last `l` coordinates untouched. -/
def pullbackSpec (V : Set ZFSet.{u}) [TransitiveModel V] (X S : ZFSet.{u})
    (r l m : ℕ) (spec : Fin r → Sum ZFSet.{u} (Fin m)) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦
    concatTuple r l (matchesSpec r m spec (dropLast m t)) (dropFirst m l t) ∈ S)
    (tuples V X (zfNat (m + l)))

/-- Helper: `dropLast m (concatTuple m l x z) = x`. -/
private theorem dropLast_concat_pe {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hX : X ∈ V) {m l : ℕ} {x z : ZFSet.{u}}
    (hx : x ∈ tuples V X (zfNat m)) (hz : z ∈ tuples V X (zfNat l)) :
    dropLast m (concatTuple m l x z) = x := by
  have hct : concatTuple m l x z ∈ tuples V X (zfNat (m + l)) :=
    concatTuple_mem_tuples hX hx hz
  have hctf : ZFSet.IsFunc (zfNat (m + l)) X (concatTuple m l x z) :=
    (mem_tuples hX (zfNat_mem_omega (m + l))).mp hct
  have h1 : ZFSet.IsFunc (zfNat m) X (dropLast m (concatTuple m l x z)) :=
    (mem_tuples hX (zfNat_mem_omega m)).mp (dropLast_mem_tuples hX (k := l) hct)
  have h2 : ZFSet.IsFunc (zfNat m) X x := (mem_tuples hX (zfNat_mem_omega m)).mp hx
  refine func_ext h1 h2 fun idx hidx ↦ ?_
  obtain ⟨i, rfl⟩ := index_cases hidx
  have ha := apply_dropLast (n := m) (k := l) (p := concatTuple m l x z) hctf hidx
  exact ha.trans (apply_concatTuple_lt' i.isLt)

/-- Helper: `dropFirst m l (concatTuple m l x z) = z`. -/
private theorem dropFirst_concat_pe {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hX : X ∈ V) {m l : ℕ} {x z : ZFSet.{u}}
    (hx : x ∈ tuples V X (zfNat m)) (hz : z ∈ tuples V X (zfNat l)) :
    dropFirst m l (concatTuple m l x z) = z := by
  have hct : concatTuple m l x z ∈ tuples V X (zfNat (m + l)) :=
    concatTuple_mem_tuples hX hx hz
  have hctf : ZFSet.IsFunc (zfNat (m + l)) X (concatTuple m l x z) :=
    (mem_tuples hX (zfNat_mem_omega (m + l))).mp hct
  have h1 : ZFSet.IsFunc (zfNat l) X (dropFirst m l (concatTuple m l x z)) :=
    isFunc_zfFinSeq_pe (fun j : Fin l ↦ apply (concatTuple m l x z) (zfNat (m + j.val)))
      fun j ↦ apply_mem_codomain hctf (zfNat_mem_iff.mpr (by omega))
  have h2 : ZFSet.IsFunc (zfNat l) X z := (mem_tuples hX (zfNat_mem_omega l)).mp hz
  refine func_ext h1 h2 fun idx hidx ↦ ?_
  obtain ⟨i, rfl⟩ := index_cases hidx
  have ha := apply_dropFirst (p := concatTuple m l x z) (l := m) (n := l) (i := i)
  exact ha.trans (apply_concatTuple_add' i.isLt)

/-- Membership in `pullbackSpec` for concatenated tuples. -/
theorem concat_mem_pullbackSpec {V : Set ZFSet.{u}} [TransitiveModel V] {X S : ZFSet.{u}}
    (hX : X ∈ V) {r l m : ℕ} (spec : Fin r → Sum ZFSet.{u} (Fin m))
    {x z : ZFSet.{u}} (hx : x ∈ tuples V X (zfNat m)) (hz : z ∈ tuples V X (zfNat l)) :
    concatTuple m l x z ∈ pullbackSpec V X S r l m spec ↔
      concatTuple r l (matchesSpec r m spec x) z ∈ S := by
  have hct : concatTuple m l x z ∈ tuples V X (zfNat (m + l)) :=
    concatTuple_mem_tuples hX hx hz
  rw [pullbackSpec, ZFSet.mem_sep, dropLast_concat_pe hX hx hz, dropFirst_concat_pe hX hx hz]
  exact and_iff_right hct

/-- Helper: `∅` lies in `borel V X (zfNat n)`. -/
private theorem empty_mem_borel_pe {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hX : X ∈ V) (n : ℕ) : (∅ : ZFSet.{u}) ∈ borel V X (zfNat n) := by
  have hcl := borel_closed hX (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have hc0 : IsCountableIn V (∅ : ZFSet.{u}) :=
    isCountableIn_of_subset (empty_mem V) omega_mem (ZFSet.empty_subset _) isCountableIn_omega
  have hu := hcl.join ∅ (empty_mem V) (ZFSet.empty_subset _) hc0
  have heq : ZFSet.sUnion (∅ : ZFSet.{u}) = ∅ := ZFSet.ext fun z ↦ by simp
  rwa [heq] at hu

/-- Helper: `tuples V X (zfNat n)` lies in `borel V X (zfNat n)`. -/
private theorem tuples_mem_borel_pe {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hX : X ∈ V) (n : ℕ) : tuples V X (zfNat n) ∈ borel V X (zfNat n) := by
  have hcl := borel_closed hX (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have hneg : neg (tuples V X (zfNat n)) ∅ = tuples V X (zfNat n) := by
    ext t; simp only [mem_neg, ZFSet.notMem_empty, not_false_eq_true, and_true]
  rw [← hneg]; exact hcl.compl ∅ (empty_mem_borel_pe hX n)

/-- Definability of the finite coordinate-matching graph of `pullbackSpec`. -/
private theorem def_specGraph {V : Set ZFSet.{u}} [TransitiveModel V]
    {r l m : ℕ} (spec : Fin r → Sum ZFSet.{u} (Fin m))
    (hconst_m : ∀ i a, spec i = .inl a → a ∈ V) :
    Definable2 V fun u t ↦
      (∀ i : Fin r, match spec i with
        | .inl a => apply u (zfNat i.val) = a
        | .inr j => apply u (zfNat i.val) = apply t (zfNat j.val)) ∧
      (∀ q : Fin l, apply u (zfNat (r + q.val)) = apply t (zfNat (m + q.val))) := by
  have hfin1 : ∀ k : ℕ, Definable2 V fun u t ↦
      ∀ i : Fin r, i.val < k → match spec i with
        | .inl a => apply u (zfNat i.val) = a
        | .inr j => apply u (zfNat i.val) = apply t (zfNat j.val) := by
    intro k; induction k with
    | zero => exact (by zfdef : Definable2 V fun _ _ ↦ True).of_iff fun _ _ ↦ by simp
    | succ k ih =>
      by_cases hk : k < r
      · let idx : Fin r := ⟨k, hk⟩
        have _ : zfNat.{u} k ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
        have hstep : Definable2 V fun u t ↦ match spec idx with
            | .inl a => apply u (zfNat idx.val) = a
            | .inr j => apply u (zfNat idx.val) = apply t (zfNat j.val) := by
          cases hs : spec idx with
          | inl a => have _ := hconst_m idx a hs; zfdef [def_app, app_mem]
          | inr j =>
            have _ : zfNat.{u} j.val ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega j.val)
            zfdef [def_app, app_mem]
        exact (ih.and hstep).of_iff fun _ _ ↦
          ⟨fun ⟨h1, h2⟩ i hi ↦ by
              rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | heq
              · exact h1 i hlt
              · have : i = idx := Fin.ext heq; simpa [this] using h2,
           fun h ↦ ⟨fun i hi ↦ h i (Nat.lt_succ_of_lt hi), h idx (Nat.lt_succ_self k)⟩⟩
      · exact ih.of_iff fun _ _ ↦
          ⟨fun h i hi ↦ h i (by omega), fun h i hi ↦ h i (Nat.lt_succ_of_lt hi)⟩
  have hfin2 : ∀ k : ℕ, Definable2 V fun u t ↦
      ∀ q : Fin l, q.val < k →
        apply u (zfNat (r + q.val)) = apply t (zfNat (m + q.val)) := by
    intro k; induction k with
    | zero => exact (by zfdef : Definable2 V fun _ _ ↦ True).of_iff fun _ _ ↦ by simp
    | succ k ih =>
      by_cases hk : k < l
      · let idx : Fin l := ⟨k, hk⟩
        have _ : zfNat.{u} (r + k) ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega (r + k))
        have _ : zfNat.{u} (m + k) ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega (m + k))
        have hstep : Definable2 V fun u t ↦
            apply u (zfNat (r + idx.val)) = apply t (zfNat (m + idx.val)) := by
          zfdef [def_app, app_mem]
        exact (ih.and hstep).of_iff fun _ _ ↦
          ⟨fun ⟨h1, h2⟩ q hq ↦ by
              rcases Nat.lt_succ_iff_lt_or_eq.mp hq with hlt | heq
              · exact h1 q hlt
              · have : q = idx := Fin.ext heq; simpa [this] using h2,
           fun h ↦ ⟨fun q hq ↦ h q (Nat.lt_succ_of_lt hq), h idx (Nat.lt_succ_self k)⟩⟩
      · exact ih.of_iff fun _ _ ↦
          ⟨fun h q hq ↦ h q (by omega), fun h q hq ↦ h q (Nat.lt_succ_of_lt hq)⟩
  exact ((hfin1 r).and (hfin2 l)).of_iff fun _ _ ↦
    ⟨fun ⟨h1, h2⟩ ↦ ⟨fun i ↦ h1 i i.isLt, fun q ↦ h2 q q.isLt⟩,
     fun ⟨h1, h2⟩ ↦ ⟨fun i _ ↦ h1 i, fun q _ ↦ h2 q⟩⟩

/-- `pullbackSpec` preserves membership in `V`. -/
theorem pullbackSpec_mem {V : Set ZFSet.{u}} [TransitiveModel V] {X S : ZFSet.{u}}
    (hX : X ∈ V) {r l m : ℕ} (spec : Fin r → Sum ZFSet.{u} (Fin m))
    (hconst : ∀ i a, spec i = .inl a → a ∈ X) (hSm : S ∈ V) :
    pullbackSpec V X S r l m spec ∈ V := by
  have hrlw := zfNat_mem_omega (r + l)
  have hmlw := zfNat_mem_omega (m + l)
  have hTm : tuples V X (zfNat (m + l)) ∈ V :=
    tuples_mem _ hX _ (TransitiveModel.trans omega_mem hmlw)
  have hTr : tuples V X (zfNat (r + l)) ∈ V :=
    tuples_mem _ hX _ (TransitiveModel.trans omega_mem hrlw)
  have hsg := def_specGraph (l := l) spec fun i a h ↦ TransitiveModel.trans hX (hconst i a h)
  have hmap_mem : ∀ t ∈ tuples V X (zfNat (m + l)),
      concatTuple r l (matchesSpec r m spec (dropLast m t)) (dropFirst m l t) ∈
        tuples V X (zfNat (r + l)) := fun t ht ↦
    concatTuple_mem_tuples hX
      (matchesSpec_mem_tuples hX spec hconst (dropLast_mem_tuples hX ht))
      (dropFirst_mem_tuples hX ht)
  have heq : pullbackSpec V X S r l m spec = ZFSet.sep (fun t ↦
      ∃ u ∈ tuples V X (zfNat (r + l)), u ∈ S ∧
        (∀ i : Fin r, match spec i with
          | .inl a => apply u (zfNat i.val) = a
          | .inr j => apply u (zfNat i.val) = apply t (zfNat j.val)) ∧
        (∀ q : Fin l, apply u (zfNat (r + q.val)) = apply t (zfNat (m + q.val))))
      (tuples V X (zfNat (m + l))) := by
    ext t; simp only [pullbackSpec, ZFSet.mem_sep]
    refine and_congr_right fun ht ↦ ?_
    have hct := hmap_mem t ht
    constructor
    · intro hmem
      refine ⟨_, hct, hmem, fun i ↦ ?_, fun q ↦ ?_⟩
      · rw [apply_concatTuple_lt' i.isLt, apply_matchesSpec]
        cases hs : spec i with
        | inl _ => rfl
        | inr j => exact apply_dropLast ((mem_tuples hX hmlw).mp ht) (zfNat_mem_iff.mpr j.isLt)
      · rw [apply_concatTuple_add' q.isLt, apply_dropFirst (l := m) (n := l) (i := q)]
    · rintro ⟨u, hu, huS, h1, h2⟩
      have hu_eq : u = concatTuple r l (matchesSpec r m spec (dropLast m t))
          (dropFirst m l t) :=
        func_ext ((mem_tuples hX hrlw).mp hu) ((mem_tuples hX hrlw).mp hct) fun idx hidx ↦ by
          obtain ⟨i, rfl⟩ := index_cases hidx
          by_cases hi : i.val < r
          · rw [apply_concatTuple_lt' hi, apply_matchesSpec r m spec _ ⟨i.val, hi⟩]
            have hh := h1 ⟨i.val, hi⟩
            cases hs : spec ⟨i.val, hi⟩ with
            | inl a => simpa [hs] using hh
            | inr j =>
              dsimp only
              rw [apply_dropLast ((mem_tuples hX hmlw).mp ht) (zfNat_mem_iff.mpr j.isLt)]
              simpa [hs] using hh
          · have hlt : i.val - r < l := by have := i.isLt; omega
            have he : i.val = r + (i.val - r) := by omega
            rw [he, apply_concatTuple_add' hlt,
              apply_dropFirst (l := m) (n := l) (i := ⟨i.val - r, hlt⟩)]
            simpa [← he] using h2 ⟨i.val - r, hlt⟩
      rwa [← hu_eq]
  rw [heq]; exact sep_mem_of_definable (by zfdef [hsg]) hTm

/-- Definability of `R = pullbackSpec V X S r l m spec` inside `V`. -/
private theorem def_pullbackSpec_eq {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hX : X ∈ V) {r l m : ℕ} (spec : Fin r → Sum ZFSet.{u} (Fin m))
    (hconst : ∀ i a, spec i = .inl a → a ∈ X) :
    Definable2 V fun S R ↦ R = pullbackSpec V X S r l m spec := by
  have hrlw := zfNat_mem_omega (r + l)
  have hmlw := zfNat_mem_omega (m + l)
  have hTm : tuples V X (zfNat (m + l)) ∈ V :=
    tuples_mem _ hX _ (TransitiveModel.trans omega_mem hmlw)
  have hTr : tuples V X (zfNat (r + l)) ∈ V :=
    tuples_mem _ hX _ (TransitiveModel.trans omega_mem hrlw)
  have hsg := def_specGraph (l := l) spec fun i a h ↦ TransitiveModel.trans hX (hconst i a h)
  have hmap_mem : ∀ t ∈ tuples V X (zfNat (m + l)),
      concatTuple r l (matchesSpec r m spec (dropLast m t)) (dropFirst m l t) ∈
        tuples V X (zfNat (r + l)) := fun t ht ↦
    concatTuple_mem_tuples hX
      (matchesSpec_mem_tuples hX spec hconst (dropLast_mem_tuples hX ht))
      (dropFirst_mem_tuples hX ht)
  have h1 : Definable2 V fun S R ↦
      ∀ t ∈ V, t ∈ R ↔ t ∈ tuples V X (zfNat (m + l)) ∧
        ∃ u ∈ tuples V X (zfNat (r + l)), u ∈ S ∧
          (∀ i : Fin r, match spec i with
            | .inl a => apply u (zfNat i.val) = a
            | .inr j => apply u (zfNat i.val) = apply t (zfNat j.val)) ∧
          (∀ q : Fin l, apply u (zfNat (r + q.val)) = apply t (zfNat (m + q.val))) := by
    zfdef [hsg]
  exact h1.of_iff fun ρ hρ ↦ by
    have hpm : pullbackSpec V X (ρ 0) r l m spec ∈ V := pullbackSpec_mem hX spec hconst (hρ 0)
    have hiff : ∀ t ∈ tuples V X (zfNat (m + l)),
        concatTuple r l (matchesSpec r m spec (dropLast m t)) (dropFirst m l t) ∈ ρ 0 ↔
        ∃ u ∈ tuples V X (zfNat (r + l)), u ∈ ρ 0 ∧
          (∀ i : Fin r, match spec i with
            | .inl a => apply u (zfNat i.val) = a
            | .inr j => apply u (zfNat i.val) = apply t (zfNat j.val)) ∧
          (∀ q : Fin l, apply u (zfNat (r + q.val)) = apply t (zfNat (m + q.val))) :=
      fun t ht ↦ by
        have hct := hmap_mem t ht
        constructor
        · intro hmem
          refine ⟨_, hct, hmem, fun i ↦ ?_, fun q ↦ ?_⟩
          · rw [apply_concatTuple_lt' i.isLt, apply_matchesSpec]
            cases hs : spec i with
            | inl _ => rfl
            | inr j => exact apply_dropLast ((mem_tuples hX hmlw).mp ht) (zfNat_mem_iff.mpr j.isLt)
          · rw [apply_concatTuple_add' q.isLt, apply_dropFirst (l := m) (n := l) (i := q)]
        · rintro ⟨u, hu, huS, h1', h2'⟩
          have hu_eq : u = concatTuple r l (matchesSpec r m spec (dropLast m t))
              (dropFirst m l t) :=
            func_ext ((mem_tuples hX hrlw).mp hu) ((mem_tuples hX hrlw).mp hct) fun idx hidx ↦ by
              obtain ⟨i, rfl⟩ := index_cases hidx
              by_cases hi : i.val < r
              · rw [apply_concatTuple_lt' hi, apply_matchesSpec r m spec _ ⟨i.val, hi⟩]
                have hh := h1' ⟨i.val, hi⟩
                cases hs : spec ⟨i.val, hi⟩ with
                | inl a => simpa [hs] using hh
                | inr j =>
                  dsimp only
                  rw [apply_dropLast ((mem_tuples hX hmlw).mp ht) (zfNat_mem_iff.mpr j.isLt)]
                  simpa [hs] using hh
              · have hlt : i.val - r < l := by have := i.isLt; omega
                have he : i.val = r + (i.val - r) := by omega
                rw [he, apply_concatTuple_add' hlt,
                  apply_dropFirst (l := m) (n := l) (i := ⟨i.val - r, hlt⟩)]
                simpa [← he] using h2' ⟨i.val - r, hlt⟩
          rwa [← hu_eq]
    constructor
    · intro hall; ext t
      by_cases ht : t ∈ V
      · exact (hall t ht).trans (by
          simp only [pullbackSpec, ZFSet.mem_sep]
          exact and_congr_right fun htm ↦ (hiff t htm).symm)
      · exact ⟨fun h ↦ (ht (TransitiveModel.trans (hρ 1) h)).elim,
          fun h ↦ (ht (TransitiveModel.trans hpm h)).elim⟩
    · intro he t _; rw [he]; simp only [pullbackSpec, ZFSet.mem_sep]
      exact and_congr_right fun htm ↦ hiff t htm

/-- `pullbackSpec` preserves Borelness (`borel V X (zfNat (m + l))`). -/
theorem pullbackSpec_borel {V : Set ZFSet.{u}} [TransitiveModel V] {X S : ZFSet.{u}}
    (hX : X ∈ V) {r l m : ℕ} (spec : Fin r → Sum ZFSet.{u} (Fin m))
    (hconst : ∀ i a, spec i = .inl a → a ∈ X)
    (hS : S ∈ borel V X (zfNat (r + l))) :
    pullbackSpec V X S r l m spec ∈ borel V X (zfNat (m + l)) := by
  have hrlw := zfNat_mem_omega (r + l)
  have hmlw := zfNat_mem_omega (m + l)
  have hrlm : zfNat.{u} (r + l) ∈ V := TransitiveModel.trans omega_mem hrlw
  have hmlm : zfNat.{u} (m + l) ∈ V := TransitiveModel.trans omega_mem hmlw
  have hdef_pb := def_pullbackSpec_eq hX spec hconst (l := l)
  have hmap_mem : ∀ t ∈ tuples V X (zfNat (m + l)),
      concatTuple r l (matchesSpec r m spec (dropLast m t)) (dropFirst m l t) ∈
        tuples V X (zfNat (r + l)) := fun t ht ↦
    concatTuple_mem_tuples hX
      (matchesSpec_mem_tuples hX spec hconst (dropLast_mem_tuples hX ht))
      (dropFirst_mem_tuples hX ht)
  have hBsub : borel V X (zfNat (r + l)) ⊆
      ZFSet.sep (fun S₀ ↦ pullbackSpec V X S₀ r l m spec ∈ borel V X (zfNat (m + l)))
        (borel V X (zfNat (r + l))) := by
    have hBm : ZFSet.sep (fun S₀ ↦ pullbackSpec V X S₀ r l m spec ∈ borel V X (zfNat (m + l)))
        (borel V X (zfNat (r + l))) ∈ V := by
      have _ : borel V X (zfNat (m + l)) ∈ V := borel_mem _ hX _ hmlm
      exact sep_mem_of_definable
        ((by zfdef [hdef_pb] : Definable1 V fun S₀ ↦
          ∃ R ∈ borel V X (zfNat (m + l)), R = pullbackSpec V X S₀ r l m spec).of_iff
          fun ρ _ ↦ ⟨fun ⟨R, hRb, he⟩ ↦ he ▸ hRb,
            fun h ↦ ⟨pullbackSpec V X (ρ 0) r l m spec, h, rfl⟩⟩)
        (borel_mem _ hX _ hrlm)
    refine borel_le hX hrlm hBm ?_ ?_
    · refine ⟨?_, ?_, ?_⟩
      · exact fun S₀ hS₀ ↦ borel_sub hX hrlm (ZFSet.mem_sep.mp hS₀).1
      · intro S₀ hS₀
        obtain ⟨hSb, hgenS⟩ := ZFSet.mem_sep.mp hS₀
        have hcl := borel_closed hX hmlm
        have hcl_r := borel_closed hX hrlm
        refine ZFSet.mem_sep.mpr ⟨hcl_r.compl S₀ hSb, ?_⟩
        have heq : pullbackSpec V X (neg (tuples V X (zfNat (r + l))) S₀) r l m spec =
            neg (tuples V X (zfNat (m + l))) (pullbackSpec V X S₀ r l m spec) := by
          ext t; simp only [pullbackSpec, ZFSet.mem_sep, mem_neg]
          exact ⟨fun ⟨ht, _, hnot⟩ ↦ ⟨ht, fun ⟨_, hm⟩ ↦ hnot hm⟩,
            fun ⟨ht, hnot⟩ ↦ ⟨ht, hmap_mem t ht, fun hm ↦ hnot ⟨ht, hm⟩⟩⟩
        rw [heq]; exact hcl.compl _ hgenS
      · intro A hAm hAsub hAc
        have hcl := borel_closed hX hmlm
        have hcl_r := borel_closed hX hrlm
        refine ZFSet.mem_sep.mpr
          ⟨hcl_r.join A hAm (fun S₀ hS₀ ↦ (ZFSet.mem_sep.mp (hAsub hS₀)).1) hAc, ?_⟩
        obtain ⟨f, hfm, hff, hfspec⟩ := exists_selector_of_definable hAm
          (borel_mem _ hX _ hmlm) (P := fun S₀ R ↦ R = pullbackSpec V X S₀ r l m spec)
          hdef_pb fun S₀ hS₀ ↦ ⟨_, (ZFSet.mem_sep.mp (hAsub hS₀)).2, rfl⟩
        have heq : pullbackSpec V X (ZFSet.sUnion A) r l m spec = ZFSet.sUnion (ran f) := by
          ext t; simp only [pullbackSpec, ZFSet.mem_sep, ZFSet.mem_sUnion, mem_ran]
          constructor
          · rintro ⟨ht, S₀, hS₀, hmem⟩
            refine ⟨pullbackSpec V X S₀ r l m spec, ⟨S₀, hfspec S₀ hS₀ ▸
              pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hS₀)⟩,
              ZFSet.mem_sep.mpr ⟨ht, hmem⟩⟩
          · rintro ⟨R, ⟨S₀, hSR⟩, htR⟩
            have hS₀A := (ZFSet.pair_mem_prod.mp (hff.1 hSR)).1
            have hReq : R = pullbackSpec V X S₀ r l m spec :=
              (apply_eq_of_mem (isFunction_of_isFunc hff) hSR).symm.trans (hfspec S₀ hS₀A)
            rw [hReq] at htR
            exact ⟨(ZFSet.mem_sep.mp htR).1, S₀, hS₀A, (ZFSet.mem_sep.mp htR).2⟩
        rw [heq]
        exact hcl.join (ran f) (ran_mem hfm) (fun R hR ↦ by
          obtain ⟨S₀, hS₀⟩ := mem_ran.mp hR
          exact (ZFSet.pair_mem_prod.mp (hff.1 hS₀)).2)
          (countable_range hAm hAc hfm hff)
    · intro C hC
      refine ZFSet.mem_sep.mpr ⟨cylinder_borel hX hrlm hC, ?_⟩
      obtain ⟨_, _, i, hi, j, hj, k, hk, hcyl⟩ := (mem_cylinders hX hrlm).mp hC
      obtain ⟨idx, rfl⟩ := index_cases hi
      have hcl := borel_closed hX hmlm
      by_cases hlt : idx.val < r
      · cases hsp : spec ⟨idx.val, hlt⟩ with
        | inl a =>
          classical
          have heq : pullbackSpec V X C r l m spec =
              if apply a j = k then tuples V X (zfNat (m + l)) else ∅ := by
            ext t; simp only [pullbackSpec, ZFSet.mem_sep]
            by_cases ha : apply a j = k
            · rw [ite_eq_left ha]
              refine ⟨And.left, fun ht ↦ ⟨ht, (hcyl _ (hmap_mem t ht)).mpr ?_⟩⟩
              rw [apply_concatTuple_lt' hlt,
                apply_matchesSpec r m spec _ ⟨idx.val, hlt⟩, hsp]
              exact ha
            · rw [ite_eq_right ha]
              refine ⟨fun ⟨ht, hmem⟩ ↦ ?_, fun h ↦ (ZFSet.notMem_empty t h).elim⟩
              have := (hcyl _ (hmap_mem t ht)).mp hmem
              rw [apply_concatTuple_lt' hlt,
                apply_matchesSpec r m spec _ ⟨idx.val, hlt⟩, hsp] at this
              exact (ha this).elim
          rw [heq]; split_ifs
          · exact tuples_mem_borel_pe hX (m + l)
          · exact empty_mem_borel_pe hX (m + l)
        | inr p =>
          have hdef_c : Definable1 V fun t ↦ apply (apply t (zfNat p.val)) j = k := by
            have _ : zfNat.{u} p.val ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega p.val)
            have _ : j ∈ V := TransitiveModel.trans omega_mem hj
            have _ : k ∈ V := TransitiveModel.trans omega_mem hk
            zfdef [def_app, app_mem]
          have hCm' : pullbackSpec V X C r l m spec ∈ V :=
            pullbackSpec_mem hX spec hconst (by
              exact (mem_cylinders hX hrlm).mp hC |>.1)
          have hcyl' : Cylinder (tuples V X (zfNat (m + l)))
              (pullbackSpec V X C r l m spec) (zfNat p.val) j k := by
            intro t ht; simp only [pullbackSpec, ZFSet.mem_sep, ht, true_and]
            rw [hcyl _ (hmap_mem t ht), apply_concatTuple_lt' hlt,
              apply_matchesSpec r m spec _ ⟨idx.val, hlt⟩, hsp]
            dsimp only
            rw [apply_dropLast ((mem_tuples hX hmlw).mp ht) (zfNat_mem_iff.mpr p.isLt)]
          exact cylinder_borel hX hmlm ((mem_cylinders hX hmlm).mpr
            ⟨hCm', ZFSet.sep_subset, zfNat p.val, zfNat_mem_iff.mpr (by omega),
              j, hj, k, hk, hcyl'⟩)
      · have hq : idx.val - r < l := by have := idx.isLt; omega
        have he : idx.val = r + (idx.val - r) := by omega
        have hCm' : pullbackSpec V X C r l m spec ∈ V :=
          pullbackSpec_mem hX spec hconst ((mem_cylinders hX hrlm).mp hC).1
        have hcyl' : Cylinder (tuples V X (zfNat (m + l)))
            (pullbackSpec V X C r l m spec) (zfNat (m + (idx.val - r))) j k := by
          intro t ht; simp only [pullbackSpec, ZFSet.mem_sep, ht, true_and]
          rw [hcyl _ (hmap_mem t ht), he, apply_concatTuple_add' hq,
            apply_dropFirst (l := m) (n := l) (i := ⟨idx.val - r, hq⟩)]
          dsimp only; rw [Nat.add_sub_cancel_left]
        exact cylinder_borel hX hmlm ((mem_cylinders hX hmlm).mpr
          ⟨hCm', ZFSet.sep_subset, zfNat (m + (idx.val - r)),
            zfNat_mem_iff.mpr (by omega), j, hj, k, hk, hcyl'⟩)
  exact (ZFSet.mem_sep.mp (hBsub hS)).2

/-! ### 2. `HasPosExt` from elementary-submodel extension -/

/-- Deduplicate the coordinates of `x : Fin r → X` lying outside `N`,
producing a finite cardinality `m`, a strictly distinct tuple `x_out` of
elements outside `N`, and a surjective substitution spec
`spec : Fin r → Sum ZFSet (Fin m)` whose constants all lie in `N ∩ X`. -/
private theorem split_tuple_elem {V : Set ZFSet.{u}} [TransitiveModel V] {X N x : ZFSet.{u}}
    (hX : X ∈ V) {r : ℕ} (hx : x ∈ tuples V X (zfNat r)) :
    ∃ (m : ℕ) (x_out : ZFSet.{u}) (spec : Fin r → Sum ZFSet.{u} (Fin m)),
      x_out ∈ tuples V X (zfNat m) ∧
      Distinct (zfNat m) x_out ∧
      (∀ j : Fin m, apply x_out (zfNat j.val) ∉ N) ∧
      (∀ j : Fin m, ∃ i : Fin r, spec i = .inr j) ∧
      (∀ i a, spec i = .inl a → a ∈ N ∧ a ∈ X) ∧
      matchesSpec r m spec x_out = x := by
  classical
  have hxf := (mem_tuples hX (zfNat_mem_omega r)).mp hx
  let outs : List ZFSet.{u} :=
    ((List.finRange r).map fun i ↦ apply x (zfNat i.val)).filter (· ∉ N) |>.dedup
  let m := outs.length
  let x_out := zfFinSeq m fun j ↦ outs.get j
  have houts_X : ∀ a ∈ outs, a ∈ X := fun a ha ↦ by
    obtain ⟨i, -, rfl⟩ := List.mem_map.mp (List.mem_filter.mp (List.mem_dedup.mp ha)).1
    exact apply_mem_codomain hxf (zfNat_mem_iff.mpr i.isLt)
  have houts_nN : ∀ a ∈ outs, a ∉ N := fun a ha ↦
    of_decide_eq_true (List.mem_filter.mp (List.mem_dedup.mp ha)).2
  have hxo_t : x_out ∈ tuples V X (zfNat m) :=
    (mem_tuples hX (zfNat_mem_omega m)).mpr
      (isFunc_zfFinSeq_pe _ fun j ↦ houts_X _ (List.get_mem ..))
  have hxo_d : Distinct (zfNat m) x_out := fun i hi j hj heq ↦ by
    obtain ⟨i', rfl⟩ := index_cases hi
    obtain ⟨j', rfl⟩ := index_cases hj
    rw [tuple_apply _ i', tuple_apply _ j'] at heq
    exact congrArg (fun k : Fin m ↦ zfNat k.val) ((List.nodup_dedup _).get_inj_iff.mp heq)
  have hxo_nN : ∀ j : Fin m, apply x_out (zfNat j.val) ∉ N := fun j ↦ by
    rw [tuple_apply _ j]; exact houts_nN _ (List.get_mem ..)
  let spec : Fin r → Sum ZFSet.{u} (Fin m) := fun i ↦
    let a := apply x (zfNat i.val)
    if h : a ∈ outs then .inr ⟨outs.idxOf a, List.idxOf_lt_length_of_mem h⟩ else .inl a
  have hsurj : ∀ j : Fin m, ∃ i : Fin r, spec i = .inr j := fun j ↦ by
    have hmem : outs.get j ∈ outs := List.get_mem ..
    obtain ⟨i, -, hi⟩ := List.mem_map.mp (List.mem_filter.mp (List.mem_dedup.mp hmem)).1
    refine ⟨i, ?_⟩
    dsimp only [spec]; rw [hi, dite_eq_left hmem]
    congr 1; ext
    exact (List.nodup_dedup _).idxOf_getElem j.val j.isLt
  have hconst : ∀ i a, spec i = .inl a → a ∈ N ∧ a ∈ X := fun i a hs ↦ by
    dsimp only [spec] at hs; split_ifs at hs with hm
    · obtain ⟨rfl⟩ := Sum.inl.inj hs
      refine ⟨?_, apply_mem_codomain hxf (zfNat_mem_iff.mpr i.isLt)⟩
      by_contra hnN
      exact hm (List.mem_dedup.mpr (List.mem_filter.mpr
        ⟨List.mem_map.mpr ⟨i, List.mem_finRange i, rfl⟩, decide_eq_true hnN⟩))
  have heq : matchesSpec r m spec x_out = x :=
    func_ext ((mem_tuples hX (zfNat_mem_omega r)).mp (matchesSpec_mem_tuples hX spec
      (fun i a h ↦ (hconst i a h).2) hxo_t)) hxf fun idx hidx ↦ by
        obtain ⟨i, rfl⟩ := index_cases hidx
        rw [apply_matchesSpec]; dsimp only [spec]; split_ifs with hm
        · dsimp only
          let j₀ : Fin m := ⟨outs.idxOf (apply x (zfNat i.val)), List.idxOf_lt_length_of_mem hm⟩
          change apply (zfFinSeq m fun j ↦ outs.get j) (zfNat j₀.val) = _
          rw [tuple_apply]
          exact List.getElem_idxOf (List.idxOf_lt_length_of_mem hm)
        · rfl
  exact ⟨m, x_out, spec, hxo_t, hxo_d, hxo_nN, hsurj, hconst, heq⟩

/-- Reduce `HasPosExt W₀.carrier X` to Statement 3's extension property over
countable elementary submodels `N ≺ H(θ)^{W₀}` containing `X` and `S`. -/
theorem hasPosExt_of_elem_extension {W₀ : CTM.{u}} {X : ZFSet.{u}}
    (hX : X ∈ W₀.carrier)
    (hext : ∀ r l S, S ∈ borel W₀.carrier X (zfNat (r + l)) →
      ∃ θ ∈ W₀.carrier, IsRegularCardinalIn W₀.carrier θ ∧
      ∃ N ∈ W₀.carrier, IsCountableElemSubmodel W₀.carrier N (heredCardLtIn W₀.carrier θ) ∧
        X ∈ N ∧ S ∈ N ∧
        ∀ (m : ℕ) (spec : Fin r → Sum ZFSet.{u} (Fin m)),
          (∀ i a, spec i = .inl a → a ∈ N ∧ a ∈ X) →
          ∀ x_out ∈ tuples W₀.carrier X (zfNat m),
            Distinct (zfNat m) x_out →
            (∀ j : Fin m, apply x_out (zfNat j.val) ∉ N) →
            ∀ y ∈ tuples W₀.carrier X (zfNat l),
              Distinct (zfNat l) y →
              (∀ q : Fin l, apply y (zfNat q.val) ∉ N) →
              (∀ j : Fin m, ∀ q : Fin l, apply x_out (zfNat j.val) ≠ apply y (zfNat q.val)) →
              concatTuple m l x_out y ∈ pullbackSpec W₀.carrier X S r l m spec →
              Positive W₀.carrier X (zfNat l)
                (ZFSet.sep (fun z ↦
                  concatTuple m l x_out z ∈ pullbackSpec W₀.carrier X S r l m spec)
                  (tuples W₀.carrier X (zfNat l)))) :
    HasPosExt W₀.carrier X := by
  intro r l S hS
  obtain ⟨θ, _, _, N, hNm, hEl, _, _, hN_ext⟩ := hext r l S hS
  let D₀ := ZFSet.sep (fun z ↦ z ∈ N) X
  have hD₀m : D₀ ∈ W₀.carrier := sep_mem_of_definable (by zfdef) hX
  have hD₀X : D₀ ⊆ X := ZFSet.sep_subset
  have hD₀c : IsCountableIn W₀.carrier D₀ :=
    isCountableIn_of_subset hD₀m hNm (fun _ h ↦ (ZFSet.mem_sep.mp h).2) hEl.2.1
  refine ⟨D₀, hD₀m, hD₀X, hD₀c, fun x hx ↦ ?_⟩
  constructor
  · intro hpos
    have hrm : zfNat.{u} r ∈ W₀.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega r)
    have hxm : x ∈ W₀.carrier := TransitiveModel.trans (tuples_mem _ hX _ hrm) hx
    have hrxm : ran x ∈ W₀.carrier := ran_mem hxm
    have hrxX : ran x ⊆ X := fun a ha ↦ by
      obtain ⟨i, hi⟩ := mem_ran.mp ha
      exact (ZFSet.pair_mem_prod.mp (((mem_tuples hX (zfNat_mem_omega r)).mp hx).1 hi)).2
    have hrxc : IsCountableIn W₀.carrier (ran x) :=
      countable_range hrm
        (isCountableIn_of_subset hrm omega_mem
          (fun _ h ↦ isOrdinal_omega.isTransitive _ (zfNat_mem_omega r) h) isCountableIn_omega)
        hxm ((mem_tuples hX (zfNat_mem_omega r)).mp hx)
    obtain ⟨y, hyt, hyd, hya, hyS⟩ := hpos (D₀ ∪ ran x) (union_mem hD₀m hrxm)
      (fun a ha ↦ (ZFSet.mem_union.mp ha).elim (hD₀X ·) (hrxX ·))
      (isCountableIn_union hD₀m hrxm hD₀c hrxc)
    obtain ⟨_, hyS'⟩ := ZFSet.mem_sep.mp hyS
    refine ⟨y, hyt, hyd,
      fun i hi ha ↦ hya i hi (ZFSet.mem_union.mpr (.inl ha)),
      fun i hi j hj heq ↦ hya j hj (ZFSet.mem_union.mpr (.inr
        (mem_ran.mpr ⟨i, heq ▸ pair_apply_mem
          (isFunction_of_isFunc ((mem_tuples hX (zfNat_mem_omega r)).mp hx))
          ((dom_eq_of_isFunc ((mem_tuples hX (zfNat_mem_omega r)).mp hx)).symm ▸ hi)⟩))),
      hyS'⟩
  · rintro ⟨y, hy, hyd, hya, hdisj, hyS⟩
    obtain ⟨m, x_out, spec, hxo_t, hxo_d, hxo_nN, hsurj, hconst, hms⟩ :=
      split_tuple_elem (N := N) hX hx
    have hynN : ∀ q : Fin l, apply y (zfNat q.val) ∉ N := fun q hqN ↦
      hya (zfNat q.val) (zfNat_mem_iff.mpr q.isLt)
        (ZFSet.mem_sep.mpr ⟨apply_mem_codomain ((mem_tuples hX (zfNat_mem_omega l)).mp hy)
          (zfNat_mem_iff.mpr q.isLt), hqN⟩)
    have hdj_out : ∀ j : Fin m, ∀ q : Fin l,
        apply x_out (zfNat j.val) ≠ apply y (zfNat q.val) := fun j q heq ↦ by
      obtain ⟨i, hi⟩ := hsurj j
      have hxi : apply x (zfNat i.val) = apply x_out (zfNat j.val) := by
        rw [← hms, apply_matchesSpec, hi]
      exact hdisj (zfNat i.val) (zfNat_mem_iff.mpr i.isLt)
        (zfNat q.val) (zfNat_mem_iff.mpr q.isLt) (hxi.trans heq)
    have hpb_mem : concatTuple m l x_out y ∈ pullbackSpec W₀.carrier X S r l m spec :=
      (concat_mem_pullbackSpec hX spec hxo_t hy).mpr (hms.symm ▸ hyS)
    have hpos_pb := hN_ext m spec hconst x_out hxo_t hxo_d hxo_nN y hy hyd hynN hdj_out hpb_mem
    have hfib_eq : ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) (tuples W₀.carrier X (zfNat l)) =
        ZFSet.sep (fun z ↦ concatTuple m l x_out z ∈ pullbackSpec W₀.carrier X S r l m spec)
          (tuples W₀.carrier X (zfNat l)) := by
      ext z; simp only [ZFSet.mem_sep]
      refine and_congr_right fun hz ↦ ?_
      rw [concat_mem_pullbackSpec hX spec hxo_t hz, hms]
    rwa [hfib_eq]

end TopologyByExample.Forcing.CaptureWideModels
