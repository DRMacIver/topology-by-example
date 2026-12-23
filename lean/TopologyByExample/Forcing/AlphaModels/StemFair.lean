/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.FairModel
public import TopologyByExample.Forcing.AlphaModels.FrechetLimit
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.AlphaModels.FairModel

/-!
# Orders which keep fair sequences

Let `X` be a fair sequence in a model `N`, and let `R` be a preorder in `N` on the set `O`. A name
for a set of finite measures is a relation in `N` between codes of measures and members of `O`. The
order keeps the sequence fair if from some index on, for each named set with members on all final
segments and each member of the sequence, there are densely many conditions which put into the
named set a measure which almost balances this member of the sequence (`KeepsFair`).

This property holds for orders whose conditions have finite sequences of natural numbers as stems
if two conditions with the same stem are compatible with this stem, and if the sets of values which
a condition may avoid form a family of small sets with this property: each set which is not small
has an infinite subset whose intersection with each small set is finite (`Stems.keepsFair`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SummableLaver

open TransitiveModel PartitionTight Hechler RandomGuess Encodable CreatureQSet

/-- For each name of a set of measures with members on all final segments, from some index on the
named set densely often contains a measure which almost balances the member of the sequence. -/
@[expose] def KeepsFair (N : Set ZFSet.{u}) [TransitiveModel N] (X R : ZFSet.{u}) : Prop :=
  ∀ Pos ∈ N, (∀ j ξ η, ZFSet.pair j ξ ∈ Pos → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Pos) →
    ∀ (b : ℕ) (ξ₀ : ZFSet.{u}), (∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m, ∃ η, ZFSet.pair η ξ ∈ R ∧
      ∃ f : Code, IsCode m f ∧ ZFSet.pair (zfNat (encode f)) η ∈ Pos) →
    ∃ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ξ ∈ η → ∀ ζ, ZFSet.pair ζ ξ₀ ∈ R →
      ∃ ζ', ZFSet.pair ζ' ζ ∈ R ∧ ∃ f : Code, ZFSet.pair (zfNat (encode f)) ζ' ∈ Pos ∧
        Lin zeroCode zeroCode f (b + 1) (row X η)

/-- The members of `O` have finite sequences of natural numbers as stems, by the relation `st`, and
the sets with the property `Sm` can be avoided. -/
structure Stems (N : Set ZFSet.{u}) (R O st : ZFSet.{u}) (Sm : Set ℕ → Prop) : Prop where
  st_mem : st ∈ N
  R_mem : R ∈ N
  O_mem : O ∈ N
  sub : R ⊆ ZFSet.prod O O
  trans : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R
  refl : ∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R
  total : ∀ ξ ∈ O, ∃ v : List ℕ, ZFSet.pair ξ (zfNat (encode v)) ∈ st
  amalg : ∀ ξ ∈ O, ∀ η ∈ O, ∀ v : List ℕ, ZFSet.pair ξ (zfNat (encode v)) ∈ st →
    ZFSet.pair η (zfNat (encode v)) ∈ st → ∃ ζ, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R ∧
      ZFSet.pair ζ (zfNat (encode v)) ∈ st
  small_empty : Sm ∅
  small_mem : ∀ S ∈ reals N, {n | Sm {i | Nat.pair n i ∈ S}} ∈ reals N
  fork : ∀ P ∈ reals N, ¬ Sm P → ∃ D ∈ reals N, D ⊆ P ∧ D.Infinite ∧ ∀ v : List ℕ, ∀ ξ ∈ O,
    ZFSet.pair ξ (zfNat (encode v)) ∈ st → ∃ W, ∀ i ∈ D, W ≤ i →
      ∃ η, ZFSet.pair η ξ ∈ R ∧ ZFSet.pair η (zfNat (encode (v ++ [i]))) ∈ st
  avoid : ∀ S ∈ reals N, (∀ v : List ℕ, Sm {i | Nat.pair (encode v) i ∈ S}) → ∀ s : List ℕ,
    ∃ ξ ∈ O, ZFSet.pair ξ (zfNat (encode s)) ∈ st ∧ ∀ η, ZFSet.pair η ξ ∈ R → ∀ t : List ℕ,
      ZFSet.pair η (zfNat (encode t)) ∈ st → s <+: t ∧
        ∀ u k, s <+: u → u ++ [k] <+: t → Nat.pair (encode u) k ∉ S

/-- A stem, the first number allowed in the measures, a measure and the denominator of the
error. -/
private abbrev Query : Type := (List ℕ × ℕ) × Code × ℕ

variable {N : Set ZFSet.{u}} [TransitiveModel N] {X R O st Pos : ZFSet.{u}} {Sm : Set ℕ → Prop}

/-- For each member of the sequence with index above `ξ`, below each condition with the given stem
there is one which puts into the named set a measure at least as good as `f` up to `1 / k`. -/
private def Below (N : Set ZFSet.{u}) [TransitiveModel N] (X R O st Pos : ZFSet.{u}) (q : Query)
    (ξ : ZFSet.{u}) : Prop :=
  ∀ η ∈ aleph1In N, ξ ∈ η → ∀ ζ ∈ O, ZFSet.pair ζ (zfNat (encode q.1.1)) ∈ st →
    ∃ ζ' ∈ O, ZFSet.pair ζ' ζ ∈ R ∧ ∃ f : Code, ZFSet.pair (zfNat (encode f)) ζ' ∈ Pos ∧
      IsCode q.1.2 f ∧ Lin q.2.1 zeroCode f q.2.2 (row X η)

private theorem exists_below (hX : X ∈ N) (h : Stems N R O st Sm) (hPos : Pos ∈ N) :
    ∃ P : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 N P ∧
      ∀ q ξ, P (zfNat (encode q)) ξ ↔ Below N X R O st Pos q ξ := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hO1 : aleph1In N ∈ N := aleph1In_mem
  have hpw := powersetIn_mem hw
  have hR := h.R_mem
  have hO := h.O_mem
  have hst := h.st_mem
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := N) Primrec₂.natPair
  obtain ⟨D₁, hD₁, hi₁⟩ := exists_definable (R := fun _ _ (p : Query × List ℕ) ↦
    p.1.1.1 = p.2) (by parith : PAr.{u} _)
  obtain ⟨D₂, hD₂, hi₂⟩ := exists_definable (R := fun G _ (p : Query × Code) ↦
    IsCode p.1.1.2 p.2 ∧ Lin p.1.2.1 zeroCode p.2 p.1.2.2 G) (PAr.and
      (par_isCode.comp (f := fun p : Query × Code ↦ (p.1.1.2, p.2)) (by parith))
      (par_lin.{u}.comp (f := fun p : Query × Code ↦ ((p.1.2.1, zeroCode, p.2), p.1.2.2))
        (by parith)))
  have hD₁ := hD₁ N
  have hD₂ := hD₂ N
  have hi₁ (q : Query) (v : List ℕ) (G U : Set ℕ) :
      D₁ (zfNat (Nat.pair (encode q) (encode v))) (natSet G) (natSet U) ↔ q.1.1 = v :=
    (hi₁ _ _ _).trans ⟨fun ⟨a, ha, h⟩ ↦ by
      obtain rfl := Option.some_injective _ ((encodek (q, v)).symm.trans ha); exact h,
      fun h ↦ ⟨(q, v), encodek (q, v), h⟩⟩
  have hi₂ (q : Query) (f : Code) (G U : Set ℕ) :
      D₂ (zfNat (Nat.pair (encode q) (encode f))) (natSet G) (natSet U) ↔
        IsCode q.1.2 f ∧ Lin q.2.1 zeroCode f q.2.2 G :=
    (hi₂ _ _ _).trans ⟨fun ⟨a, ha, h⟩ ↦ by
      obtain rfl := Option.some_injective _ ((encodek (q, f)).symm.trans ha); exact h,
      fun h ↦ ⟨(q, f), encodek (q, f), h⟩⟩
  let C : Set ℕ := {n | ∃ f : Code, n = encode f}
  have hC : natSet C ∈ N := by
    have h𝒩 : ArithClosed (reals N) := arithClosed_reals
    have : Ar (reals N) fun n : ℕ ↦ ∃ f : Code, n = encode f := by arith h𝒩
    have h' : C ∈ reals N := by simpa [Ar, C] using this
    exact h'
  let V : Set ℕ := {n | ∃ f : List ℕ, n = encode f}
  have hV : natSet V ∈ N := by
    have h𝒩 : ArithClosed (reals N) := arithClosed_reals
    have : Ar (reals N) fun n : ℕ ↦ ∃ f : List ℕ, n = encode f := by arith h𝒩
    have h' : V ∈ reals N := by simpa [Ar, V] using this
    exact h'
  refine ⟨fun n ξ ↦ ∀ η ∈ aleph1In N, ξ ∈ η → ∀ ζ ∈ O,
    (∃ x ∈ powersetIn N ZFSet.omega.{u}, ∃ j ∈ natSet V, ∃ c ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair n j) c ∈ π ∧ ZFSet.pair ζ j ∈ st ∧ D₁ c x x) →
    ∃ ζ' ∈ O, ZFSet.pair ζ' ζ ∈ R ∧ ∃ x ∈ powersetIn N ZFSet.omega.{u},
      (∀ j ∈ ZFSet.omega.{u}, j ∈ x ↔ ZFSet.pair η j ∈ X) ∧ ∃ j ∈ natSet C,
        ∃ c ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n j) c ∈ π ∧ ZFSet.pair j ζ' ∈ Pos ∧
          D₂ c x x,
    by zfdef [hD₁, hD₂], fun q ξ ↦ forall₃_congr fun η hη _ ↦ forall₂_congr fun ζ hζ ↦
      imp_congr ?_ (exists_congr fun ζ' ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_)⟩
  · constructor
    · rintro ⟨x, hx, j, hj, c, hc, hp, hs, hd⟩
      obtain ⟨G, -, rfl⟩ := mem_pow hx
      obtain ⟨-, _, ⟨v, rfl⟩, rfl⟩ := ZFSet.mem_sep.mp hj
      obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
      obtain rfl := (hpi _ _ _).mp hp
      rwa [(hi₁ _ _ _ _).mp hd]
    · intro hs
      exact ⟨natSet C, (mem_powersetIn hw).mpr ⟨hC, natSet_subset _⟩, _,
        zfNat_mem_natSet.mpr ⟨_, rfl⟩, _, zfNat_mem_omega _, (hpi _ _ _).mpr rfl, hs,
        (hi₁ _ _ _ _).mpr rfl⟩
  · constructor
    · rintro ⟨x, hx, hxr, j, hj, c, hc, hp, hs, hd⟩
      obtain ⟨G, -, rfl⟩ := mem_pow hx
      obtain rfl := row_spec.mp hxr
      obtain ⟨-, _, ⟨f, rfl⟩, rfl⟩ := ZFSet.mem_sep.mp hj
      obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
      obtain rfl := (hpi _ _ _).mp hp
      exact ⟨f, hs, (hi₂ _ _ _ _).mp hd⟩
    · rintro ⟨f, hs, hd⟩
      exact ⟨_, natSet_mem_pow (row_mem hX (TransitiveModel.trans hO1 hη)), row_spec.mpr rfl, _,
        zfNat_mem_natSet.mpr ⟨f, rfl⟩, _, zfNat_mem_omega _, (hpi _ _ _).mpr rfl, hs,
        (hi₂ _ _ _ _).mpr hd⟩

private theorem Below.mono {q : Query} {ξ ξ' : ZFSet.{u}} (h : Below N X R O st Pos q ξ)
    (hξ : ξ ∈ ξ') : Below N X R O st Pos q ξ' := fun η hη hlt ↦
  h η hη ((isOrdinal_aleph1In.mem hη).isTransitive _ hlt hξ)

/-- The measure `f` is good for the stem. -/
private def GoodAt (N : Set ZFSet.{u}) [TransitiveModel N] (X R O st Pos : ZFSet.{u})
    (q : Query) : Prop :=
  IsCode q.1.2 q.2.1 ∧ 0 < q.2.2 ∧ ∃ ξ ∈ aleph1In N, Below N X R O st Pos q ξ

private theorem ar_goodAt (hX : X ∈ N) (h : Stems N R O st Sm) (hPos : Pos ∈ N) :
    Ar (reals N) (GoodAt N X R O st Pos) := by
  have h𝒩 : ArithClosed (reals N) := arithClosed_reals
  have hO : aleph1In N ∈ N := aleph1In_mem
  obtain ⟨P, hP, hPi⟩ := exists_below hX h hPos
  let S : Set ℕ := {n | ∃ ξ ∈ aleph1In N, P (zfNat n) ξ}
  have hS : S ∈ reals N := mem_reals (P := fun n ↦ ∃ ξ ∈ aleph1In N, P n ξ) (by zfdef [hP])
    fun _ ↦ Iff.rfl
  have hSa : Ar (reals N) fun n : ℕ ↦ n ∈ S := by simpa [Ar] using hS
  obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × Code → Prop, Ar (reals N) Q ∧ ∀ m f, IsCode m f ↔ Q (m, f) :=
    ⟨_, ar_isCode h𝒩, fun _ _ ↦ Iff.rfl⟩
  have : Ar (reals N) fun q : Query ↦ Q (q.1.2, q.2.1) ∧ 0 < q.2.2 ∧ encode q ∈ S := by
    arith h𝒩 [hQ, hSa]
  exact this.of_iff fun q ↦ and_congr (h _ _).symm (and_congr_right fun _ ↦
    exists_congr fun ξ ↦ and_congr_right fun _ ↦ hPi q ξ)

/-- One index serves for all good measures. -/
private theorem exists_below_index (hX : X ∈ N) (h : Stems N R O st Sm) (hPos : Pos ∈ N) :
    ∃ ξ ∈ aleph1In N, ∀ q, GoodAt N X R O st Pos q → Below N X R O st Pos q ξ := by
  have hO : aleph1In N ∈ N := aleph1In_mem
  obtain ⟨P, hP, hPi⟩ := exists_below hX h hPos
  let S : Set ℕ := {n | ∃ q, n = encode q ∧ GoodAt N X R O st Pos q}
  have hS : S ∈ reals N := by
    have h𝒩 : ArithClosed (reals N) := arithClosed_reals
    have hg := ar_goodAt hX h hPos
    have : Ar (reals N) fun n : ℕ ↦ ∃ q : Query, n = encode q ∧ GoodAt N X R O st Pos q := by
      arith h𝒩 [hg]
    simpa [Ar, S] using this
  have hS' : natSet S ∈ N := hS
  obtain ⟨ξ, hξ, h⟩ := exists_uniform (N := N) (I := ZFSet.omega)
    (P := fun n ξ ↦ n ∈ natSet S → P n ξ) omega_mem isCountableIn_omega (by zfdef [hP])
    (fun n hn ↦ by
      by_cases hnS : n ∈ natSet S
      · obtain ⟨-, _, ⟨q, rfl, hq⟩, rfl⟩ := ZFSet.mem_sep.mp hnS
        obtain ⟨-, -, ξ, hξ, hW⟩ := hq
        exact ⟨ξ, hξ, fun _ ↦ (hPi q ξ).mpr hW⟩
      · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun h ↦ (hnS h).elim⟩)
    fun n _ ξ _ ξ' _ hlt hP' hnS ↦ by
      obtain ⟨-, _, ⟨q, rfl, hq⟩, rfl⟩ := ZFSet.mem_sep.mp hnS
      exact (hPi q ξ').mpr (((hPi q ξ).mp (hP' hnS)).mono hlt)
  exact ⟨ξ, hξ, fun q hq ↦ (hPi q ξ).mp (h _ (zfNat_mem_omega _)
    (zfNat_mem_natSet.mpr ⟨q, rfl, hq⟩))⟩

/-- Limits of good measures along an infinite set of values are good, if each condition avoids only
finitely many of these values. -/
private theorem goodAt_step (h : Fair N X (aleph1In N)) (hX : X ∈ N) (hs : Stems N R O st Sm)
    (hPos : Pos ∈ N) {m K : ℕ} {v : List ℕ} {f : Code} {D : Set ℕ} (hD : D ∈ reals N)
    (hK : 0 < K) (hf : IsCode m f) (hDf : ∀ ζ ∈ O, ZFSet.pair ζ (zfNat (encode v)) ∈ st →
      ∃ W, ∀ i ∈ D, W ≤ i →
        ∃ η, ZFSet.pair η ζ ∈ R ∧ ZFSet.pair η (zfNat (encode (v ++ [i]))) ∈ st)
    (hE : ∀ W, ∃ i ∈ D, W ≤ i ∧ ∃ E, IsCode W E ∧ ∃ g,
      GoodAt N X R O st Pos ((v ++ [i], m), g, 4 * K) ∧ ∀ a, Lin f E g (2 * K) a) :
    GoodAt N X R O st Pos ((v, m), f, K) := by
  have h𝒩 : ArithClosed (reals N) := arithClosed_reals
  have hS : Ar (reals N) fun p : ℕ × Code ↦ ∃ i : ℕ, i ∈ D ∧ p.1 ≤ i ∧ ∃ g : Code,
      GoodAt N X R O st Pos ((v ++ [i], m), g, 4 * K) ∧ ∀ a, Lin f p.2 g (2 * K) a := by
    obtain ⟨Q, hQ, hQi⟩ : ∃ Q : (Code × Code × Code) × ℕ → Prop, Ar (reals N) Q ∧
        ∀ f E g k, (∀ a, Lin f E g k a) ↔ Q ((f, E, g), k) :=
      ⟨_, ar_forall_lin h𝒩, fun _ _ _ _ ↦ Iff.rfl⟩
    have hDa : Ar (reals N) fun n : ℕ ↦ n ∈ D := by simpa [Ar] using hD
    have hg := ar_goodAt hX hs hPos
    simp only [hQi]
    arith h𝒩 [hQ, hg, hDa]
  obtain ⟨ξ₁, hξ₁, h1⟩ := h.sections hX (4 * K - 1) hS
  obtain ⟨ξ₂, hξ₂, h2⟩ := exists_below_index hX hs hPos
  obtain ⟨ξ, hξ, habove⟩ := exists_above (isOrdinal_aleph1In (M := N)) hξ₁ hξ₂
  refine ⟨hf, hK, ξ, hξ, fun η hη hlt ζ hζ hζv ↦ ?_⟩
  obtain ⟨hlt₁, hlt₂⟩ := habove η hη hlt
  obtain ⟨W, hW⟩ := hDf ζ hζ hζv
  obtain ⟨E, ⟨a, ha, i, hi, hWi, g, hg, hl⟩, hEl⟩ := h1 W (fun m' ↦ by
    obtain ⟨i, hi, hWi, E, hE, g, hg, hl⟩ := hE (max W m')
    exact ⟨E, hE.mono (le_max_right _ _), (W, E), encodek (W, E), i, hi,
      (le_max_left _ _).trans hWi, g, hg, hl⟩) η hη hlt₁
  obtain rfl := Option.some_injective _ ((encodek (W, E)).symm.trans ha)
  obtain ⟨ζ₁, hζ₁, hζ₁v⟩ := hW i hi hWi
  obtain ⟨ζ₂, hζ₂, hζ₂₁, j, hj, hjm, hl'⟩ := h2 _ hg η hη hlt₂ ζ₁
    (ZFSet.pair_mem_prod.mp (hs.sub hζ₁)).1 hζ₁v
  refine ⟨ζ₂, hζ₂, hs.trans _ _ _ hζ₂₁ hζ₁, j, hj, hjm, hf.1, by simp [zeroCode], hjm.1, hK, ?_⟩
  have e1 := (hl (row X η)).2.2.2.2
  have e2 := hl'.2.2.2.2
  have e3 := hEl.2.2.2.2
  have hK' : (0 : ℝ) < K := by exact_mod_cast hK
  rw [show 4 * K - 1 + 1 = 4 * K by omega] at e3
  simp only [net_zeroCode, add_zero] at e1 e2 e3 ⊢
  push_cast at e1 e2 e3
  have e4 : (1 : ℝ) / K = 1 / (2 * K) + 1 / (4 * K) + 1 / (4 * K) := by field_simp; ring
  linarith

/-- If below each condition with stem `s` the named set gets members on each final segment, then
some measure is good for `s`. -/
private theorem exists_goodAt (h : Fair N X (aleph1In N)) (hX : X ∈ N) (hs : Stems N R O st Sm)
    (hPos : Pos ∈ N)
    (hPm : ∀ j ξ η, ZFSet.pair j ξ ∈ Pos → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Pos)
    {m K₀ : ℕ} (hK₀ : 0 < K₀) {s : List ℕ}
    (hex : ∀ ζ ∈ O, ZFSet.pair ζ (zfNat (encode s)) ∈ st → ∃ ζ', ZFSet.pair ζ' ζ ∈ R ∧
      ∃ f : Code, IsCode m f ∧ ZFSet.pair (zfNat (encode f)) ζ' ∈ Pos) :
    ∃ f k, K₀ ≤ k ∧ GoodAt N X R O st Pos ((s, m), f, k) := by
  classical
  have h𝒩 : ArithClosed (reals N) := arithClosed_reals
  have hg := ar_goodAt hX hs hPos
  by_contra! hno
  let κ (v : List ℕ) : ℕ := K₀ * 4 ^ v.length
  have hκ (v) : 0 < κ v := by positivity
  have hκ' (v : List ℕ) (i : ℕ) : κ (v ++ [i]) = 4 * κ v := by
    simp only [κ, List.length_append, List.length_singleton, pow_succ]
    ring
  let P (v : List ℕ) : Set ℕ :=
    {i | ∃ f, GoodAt N X R O st Pos ((v ++ [i], m), f, κ v + κ v + κ v + κ v)}
  have hP : Ar (reals N) fun a : List ℕ × ℕ ↦ a.2 ∈ P a.1 := by
    have hκp : Primrec κ := Primrec.nat_mul.comp (.const _)
      ((primrec_two_pow.comp (Primrec.nat_mul.comp (.const 2) .list_length)).of_eq fun v ↦ by
        rw [pow_mul]; norm_num)
    simp only [P, Set.mem_ofPred_eq]
    arith h𝒩 [hg, hκp]
  -- the small sections of `P`
  obtain ⟨S, hS, hSi⟩ : ∃ S ∈ reals N, ∀ (v : List ℕ) (i : ℕ),
      Nat.pair (encode v) i ∈ S ↔ i ∈ P v := by
    have : {n : ℕ | ∃ a : List ℕ × ℕ, decode n = some a ∧ a.2 ∈ P a.1} ∈ reals N := hP
    refine ⟨_, this, fun v i ↦ ⟨fun ⟨a, ha, h⟩ ↦ ?_, fun h ↦ ⟨(v, i), encodek (v, i), h⟩⟩⟩
    obtain rfl := Option.some_injective _ ((encodek (v, i)).symm.trans ha)
    exact h
  have hsec (v : List ℕ) : {i | Nat.pair (encode v) i ∈ S} = P v := Set.ext fun i ↦ hSi v i
  let T : Set ℕ := {n | n ∈ S ∧ n.unpair.1 ∈ {n | Sm {i | Nat.pair n i ∈ S}}}
  have hT : T ∈ reals N := by
    have h1 : Ar (reals N) fun n : ℕ ↦ n ∈ S := by simpa [Ar] using hS
    have h2 : Ar (reals N) fun n : ℕ ↦ n ∈ {n | Sm {i | Nat.pair n i ∈ S}} := by
      simpa [Ar] using hs.small_mem S hS
    have h3 : Primrec fun n : ℕ ↦ n.unpair.1 := Primrec.fst.comp .unpair
    have : Ar (reals N) fun n : ℕ ↦ n ∈ S ∧ n.unpair.1 ∈ {n | Sm {i | Nat.pair n i ∈ S}} :=
      Ar.and h𝒩 h1 (h2.comp h𝒩 (f := fun n : ℕ ↦ n.unpair.1) h3)
    simpa [Ar, T] using this
  have hTi (v : List ℕ) (i : ℕ) : Nat.pair (encode v) i ∈ T ↔ i ∈ P v ∧ Sm (P v) := by
    rw [← hsec v]
    simp only [T, Set.mem_ofPred_eq, Nat.unpair_pair]
  obtain ⟨ζ, hζ, hζs, hζa⟩ := hs.avoid T hT (fun v ↦ by
    by_cases hv : Sm (P v)
    · have : {i | Nat.pair (encode v) i ∈ T} = P v := Set.ext fun i ↦ (hTi v i).trans
        (and_iff_left hv)
      rwa [this]
    · have : {i | Nat.pair (encode v) i ∈ T} = ∅ := Set.eq_empty_iff_forall_notMem.mpr
        fun i hi ↦ hv ((hTi v i).mp hi).2
      rw [this]
      exact hs.small_empty) s
  obtain ⟨ζ', hζ', f, hf, hfP⟩ := hex ζ hζ hζs
  have hζ'O := (ZFSet.pair_mem_prod.mp (hs.sub hζ')).1
  obtain ⟨t, ht⟩ := hs.total ζ' hζ'O
  obtain ⟨hst, hr⟩ := hζa ζ' hζ' t ht
  have hbase : GoodAt N X R O st Pos ((t, m), f, κ t) :=
    ⟨hf, hκ t, ∅, omega_subset_aleph1In ZFSet.omega_zero, fun η _ _ χ hχ hχt ↦ by
      obtain ⟨ρ, h1, h2, -⟩ := hs.amalg χ hχ ζ' hζ'O t hχt ht
      exact ⟨ρ, (ZFSet.pair_mem_prod.mp (hs.sub h1)).1, h1, f, hPm _ _ _ hfP h2, hf, hf.1, by
        simp [zeroCode], hf.1, hκ t, by simp⟩⟩
  -- no measure is good along the way to `t`
  suffices h : ∀ w u, u = s ++ w → u <+: t → ∀ f, ¬ GoodAt N X R O st Pos ((u, m), f, κ u) by
    obtain ⟨w, rfl⟩ := hst
    exact h w _ rfl List.prefix_rfl f hbase
  intro w
  induction w using List.reverseRecOn with
  | nil =>
    rintro u rfl - f hf
    rw [List.append_nil] at hf
    exact hno f _ (Nat.le_mul_of_pos_right _ (by positivity)) hf
  | append_singleton w k ih =>
    rintro u rfl hu f hf
    rw [← List.append_assoc] at hu hf
    have hv := ih (s ++ w) rfl ((List.prefix_append _ _).trans hu)
    set v := s ++ w with hvd
    have h4 : κ v + κ v + κ v + κ v = 4 * κ v := by ring
    have hkP : k ∈ P v := ⟨f, by rw [h4, ← hκ']; exact hf⟩
    refine hr v k (List.prefix_append _ _) hu ((hTi v k).mpr ⟨hkP, ?_⟩)
    by_contra hsm
    have hPv : P v ∈ reals N := by
      have h1 : Ar (reals N) fun a : List ℕ × ℕ ↦ a.2 ∈ P a.1 := hP
      have : Ar (reals N) fun i : ℕ ↦ i ∈ P v :=
        h1.comp h𝒩 (f := fun i : ℕ ↦ (v, i)) (Primrec.pair (.const v) .id)
      simpa [Ar] using this
    obtain ⟨D, hD, hDP, hDi, hDf⟩ := hs.fork _ hPv hsm
    choose! e he using fun i (hi : i ∈ P v) ↦ hi
    obtain ⟨f', hf', hl⟩ := exists_limit_of_infinite hDi (fun i hi ↦ (he i (hDP hi)).1) (hκ v)
    refine hv f' (goodAt_step h hX hs hPos hD (hκ v) hf' (hDf v) fun W ↦ ?_)
    obtain ⟨i, hi, hWi, E, hE, hl⟩ := hl W
    exact ⟨i, hi, hWi, E, hE, e i, h4 ▸ he i (hDP hi), hl⟩

/-- Orders with stems as above keep fair sequences. -/
theorem Stems.keepsFair (hs : Stems N R O st Sm) (hX : X ∈ N) (h : Fair N X (aleph1In N)) :
    KeepsFair N X R := by
  intro Pos hPos hPm b ξ₀ hex
  have h𝒩 : ArithClosed (reals N) := arithClosed_reals
  have hg := ar_goodAt hX hs hPos
  have hT : Ar (reals N) fun p : List ℕ × Code ↦ ∃ m k : ℕ, 2 * b + 2 ≤ k ∧
      GoodAt N X R O st Pos ((p.1, m), p.2, k) := by
    arith h𝒩 [hg]
  obtain ⟨ξ₁, hξ₁, h1⟩ := h.sections hX (2 * b + 1) hT
  obtain ⟨ξ₂, hξ₂, h2⟩ := exists_below_index hX hs hPos
  obtain ⟨ξ, hξ, habove⟩ := exists_above (isOrdinal_aleph1In (M := N)) hξ₁ hξ₂
  refine ⟨ξ, hξ, fun η hη hlt ζ hζ ↦ ?_⟩
  obtain ⟨hlt₁, hlt₂⟩ := habove η hη hlt
  have hζO := (ZFSet.pair_mem_prod.mp (hs.sub hζ)).1
  obtain ⟨s, hζs⟩ := hs.total ζ hζO
  obtain ⟨f, ⟨a, ha, m, k, hk, hgk⟩, hfl⟩ := h1 (encode s) (fun m ↦ by
    obtain ⟨f, k, hk, hgk⟩ := exists_goodAt h hX hs hPos hPm (m := m) (K₀ := 2 * b + 2)
      (by omega) (s := s) fun χ hχ hχs ↦ by
        obtain ⟨ρ, hρ, hρζ, -⟩ := hs.amalg χ hχ ζ hζO s hχs hζs
        obtain ⟨σ, hσ, h⟩ := hex ρ (hs.trans _ _ _ hρζ hζ) m
        exact ⟨σ, hs.trans _ _ _ hσ hρ, h⟩
    exact ⟨f, hgk.1, (s, f), encodek (s, f), m, k, hk, hgk⟩) η hη hlt₁
  obtain rfl := Option.some_injective _ ((encodek (s, f)).symm.trans ha)
  obtain ⟨ζ', -, hζ', g, hgP, hgm, hl⟩ := h2 _ hgk η hη hlt₂ ζ hζO hζs
  refine ⟨ζ', hζ', g, hgP, by simp [zeroCode], by simp [zeroCode], hgm.1, by omega, ?_⟩
  have e1 := hl.2.2.2.2
  have e2 := hfl.2.2.2.2
  simp only [net_zeroCode, add_zero] at e1 e2 ⊢
  have e3 : (1 : ℝ) / k ≤ 1 / (2 * b + 2) :=
    one_div_le_one_div_of_le (by positivity) (by exact_mod_cast hk)
  push_cast at e2 ⊢
  have e4 : (1 : ℝ) / (b + 1) = 1 / (2 * b + 2) + 1 / (2 * b + 1 + 1) := by field_simp; ring
  linarith

end TopologyByExample.Forcing.SummableLaver
