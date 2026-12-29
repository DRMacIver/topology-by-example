/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoverRows.Row
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A forcing for large spaces of rows

Conditions carry a countable square of entries and countably many promises.
Two old rows agreeing below a cut must continue to agree below it. This lets us
use a point added today to control prefixes on columns added later. The conditions
are modelled on Gorelic's forcing for large Lindelöf spaces with points Gδ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoverRows

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable (M)

/-- Parameters for reflection at the second uncountable cardinal. -/
def prm : TallOrder.Params M := ⟨omega, omega_mem, isCardinalIn_omega, subset_rfl⟩

/-- The ordinal indexing the rows. -/
abbrev K := (prm M).K

theorem km : K M ∈ M := (prm M).km
theorem ord : (K M).IsOrdinal := (prm M).ord
theorem zero : ∅ ∈ K M := (ord M).subset_of_mem (prm M).ok omega_zero

variable {M}

/-- Encode the support A, the bits m and the family of promises D. -/
def pack (A m D : ZFSet.{u}) := pair A (pair m D)

/-- The row and column labels. -/
def labels (p : ZFSet.{u}) := left p

/-- Matrix of bits. -/
def mat (p : ZFSet.{u}) := left (right p)

/-- Family of promises. -/
def promises (p : ZFSet.{u}) := right (right p)

/-- The row with label y. -/
def row (p y : ZFSet.{u}) := line (mat p) y

@[simp] theorem labels_pack (A m D : ZFSet.{u}) : labels (pack A m D) = A := left_pair _ _
@[simp] theorem mat_pack (A m D : ZFSet.{u}) : mat (pack A m D) = m := by
  simp [mat, pack]
@[simp] theorem promises_pack (A m D : ZFSet.{u}) : promises (pack A m D) = D := by
  simp [promises, pack]
@[simp] theorem row_pack (A m D y : ZFSet.{u}) : row (pack A m D) y = line m y := by
  rw [row, mat_pack]

variable {p q r x y A m D C : ZFSet.{u}}

theorem labels_mem (hp : p ∈ M) : labels p ∈ M := left_mem hp
theorem mat_mem (hp : p ∈ M) : mat p ∈ M := left_mem (right_mem hp)
theorem promises_mem (hp : p ∈ M) : promises p ∈ M := right_mem (right_mem hp)
theorem row_mem (hp : p ∈ M) (hx : x ∈ M) : row p x ∈ M := line_mem (mat_mem hp) hx

/-- Requirements on a condition's components. -/
def Valid (M : Set ZFSet.{u}) [TransitiveModel M] (A m D : ZFSet.{u}) : Prop :=
  ∅ ∈ A ∧ A ⊆ K M ∧ IsCountableIn M A ∧ IsCountableIn M D ∧
  m ⊆ prod A (bits A) ∧
  (∀ x ∈ A, ∀ j ∈ A, ((∃ n ∈ omega, pair j n ∈ line m x) ↔ x ≠ j)) ∧
  ∀ C ∈ D, C ⊆ tests M A ∧ ∀ x ∈ A, Sound M A x (line m x) C

/-- Conditions are ordered by enlargement keeping all equalities of prefixes. -/
def Extends (q p : ZFSet.{u}) : Prop :=
  labels p ⊆ labels q ∧ promises p ⊆ promises q ∧
    (∀ x ∈ labels p, EqOn (bits (labels p)) (row q x) (row p x)) ∧
    ∀ x ∈ labels p, ∀ y ∈ labels p, ∀ d ∈ labels p,
      EqOn (bits d) (row p x) (row p y) → EqOn (bits d) (row q x) (row q y)

theorem Extends.refl (p : ZFSet.{u}) : Extends p p :=
  ⟨subset_rfl, subset_rfl, fun _ _ ↦ EqOn.refl _ _, fun _ _ _ _ _ _ h ↦ h⟩

theorem Extends.trans (h : Extends r q) (g : Extends q p) : Extends r p :=
  ⟨g.1.trans h.1, g.2.1.trans h.2.1,
    fun _ hx ↦ ((h.2.2.1 _ (g.1 hx)).mono (bits_mono g.1)).trans (g.2.2.1 _ hx),
    fun _ hx _ hy _ hd e ↦ h.2.2.2 _ (g.1 hx) _ (g.1 hy) _ (g.1 hd) (g.2.2.2 _ hx _ hy _ hd e)⟩

theorem extends_def : Definable2 M Extends := by
  unfold Extends EqOn row line labels mat promises bits left right
  zfdef

theorem valid_def : Definable3 M (Valid M) := by
  have hk := km M
  have hh := definable_hasInjectionIn (V := M)
  have hf := definable1_isFiniteIn (M := M)
  unfold Valid Sound Fits Hits EqOn IsCountableIn tests finSubsetsIn bits line left right
  zfdef [hh, hf]

variable (M)

/-- The possible triples. -/
def triples := prod (powersetIn M (K M))
  (prod (powersetIn M (prod (K M) (bits (K M))))
    (powersetIn M (powersetIn M (tests M (K M)))))

/-- The conditions. -/
def pool := ZFSet.sep (fun p ↦ Valid M (labels p) (mat p) (promises p)) (triples M)

/-- The weakest condition. -/
def top : ZFSet.{u} := pack {∅} ∅ ∅

theorem triples_mem : triples M ∈ M :=
  prod_mem (powersetIn_mem (km M))
    (prod_mem (powersetIn_mem (prod_mem (km M) (bits_mem (km M))))
      (powersetIn_mem (powersetIn_mem (tests_mem (km M)))))

theorem pool_mem : pool M ∈ M := by
  have h := valid_def (M := M)
  exact sep_mem_of_definable (by unfold labels promises mat left right; zfdef [h]) (triples_mem M)

variable {M}

theorem obj (hp : p ∈ pool M) : p ∈ M := trans (pool_mem M) hp

theorem valid (hp : p ∈ pool M) : Valid M (labels p) (mat p) (promises p) := (mem_sep.mp hp).2

theorem pack_mem (ha : A ∈ M) (hm : m ∈ M) (hd : D ∈ M) (h : Valid M A m D) :
    pack A m D ∈ pool M := by
  have hk := km M
  refine mem_sep.mpr ⟨pair_mem_prod.mpr ⟨(mem_powersetIn hk).mpr ⟨ha, h.2.1⟩,
    pair_mem_prod.mpr ⟨(mem_powersetIn (prod_mem hk (bits_mem hk))).mpr ⟨hm, ?_⟩,
      (mem_powersetIn (powersetIn_mem (tests_mem hk))).mpr ⟨hd, ?_⟩⟩⟩, ?_⟩
  · intro z hz
    obtain ⟨i, hi, b, hb, rfl⟩ := mem_prod.mp (h.2.2.2.2.1 hz)
    exact pair_mem_prod.mpr ⟨h.2.1 hi, bits_mono h.2.1 hb⟩
  · intro C hc
    exact (mem_powersetIn (tests_mem hk)).mpr ⟨trans hd hc,
      (h.2.2.2.2.2.2 _ hc).1.trans (tests_mono ha hk h.2.1)⟩
  simpa only [labels_pack, mat_pack, promises_pack] using h

theorem zero_mem (hp : p ∈ pool M) : ∅ ∈ labels p := (valid hp).1
theorem sub (hp : p ∈ pool M) : labels p ⊆ K M := (valid hp).2.1
theorem small (hp : p ∈ pool M) : IsCountableIn M (labels p) := (valid hp).2.2.1
theorem count (hp : p ∈ pool M) : IsCountableIn M (promises p) := (valid hp).2.2.2.1
theorem mat_sub (hp : p ∈ pool M) : mat p ⊆ prod (labels p) (bits (labels p)) :=
  (valid hp).2.2.2.2.1

theorem row_sub (hp : p ∈ pool M) (x) : row p x ⊆ bits (labels p) :=
  fun _ hb ↦ (pair_mem_prod.mp (mat_sub hp (mem_line.mp hb))).2

theorem diag (hp : p ∈ pool M) (hx : x ∈ labels p) (hy : y ∈ labels p) :
    (∃ n ∈ omega, pair y n ∈ row p x) ↔ x ≠ y := (valid hp).2.2.2.2.2.1 _ hx _ hy

theorem supported (hp : p ∈ pool M) (hc : C ∈ promises p) : C ⊆ tests M (labels p) :=
  ((valid hp).2.2.2.2.2.2 _ hc).1

theorem sound (hp : p ∈ pool M) (hc : C ∈ promises p) (hx : x ∈ labels p) :
    Sound M (labels p) x (row p x) C := ((valid hp).2.2.2.2.2.2 _ hc).2 _ hx

theorem top_mem : top ∈ pool M := by
  have e := empty_mem M
  refine pack_mem (singleton_mem e) e e ⟨mem_singleton.mpr rfl, ?_, ?_, isCountableIn_empty,
    empty_subset _, ?_, fun C hc ↦ (notMem_empty C hc).elim⟩
  · intro j hj
    exact (mem_singleton.mp hj).symm ▸ zero M
  · exact isCountableIn_of_isFiniteIn (singleton_mem e)
      (isFiniteIn_of_finite (singleton_mem e) (by simp))
  intro x hx y hy
  simp [mem_singleton.mp hx, mem_singleton.mp hy]

theorem extends_top (hp : p ∈ pool M) : Extends p top := by
  simp only [Extends, top, labels_pack, promises_pack, row_pack]
  refine ⟨fun _ h ↦ (mem_singleton.mp h).symm ▸ zero_mem hp, empty_subset _, ?_, ?_⟩
  · intro x hx b hb
    obtain rfl := mem_singleton.mp hx
    obtain ⟨j, hj, n, hn, rfl⟩ := mem_prod.mp hb
    obtain rfl := mem_singleton.mp hj
    exact iff_of_false (fun h ↦ (diag hp (zero_mem hp) (zero_mem hp)).mp ⟨n, hn, h⟩ rfl)
      (fun h ↦ notMem_empty _ (mem_line.mp h))
  intro x hx y hy d _ _
  rw [mem_singleton.mp hx, mem_singleton.mp hy]
  exact EqOn.refl _ _

variable (M)

/-- Countable squares with promises, ordered by extension. -/
def poset : ForcingPoset M where
  P := pool M
  le := ZFSet.pairSep Extends (pool M) (pool M)
  one := top
  P_mem := pool_mem M
  le_mem := pairSep_mem extends_def (pool_mem M) (pool_mem M)
  one_mem := obj top_mem
  one_mem_P := top_mem
  le_subset z hz := by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := mem_pairSep.mp hz
    exact pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl p hp := pair_mem_pairSep.mpr ⟨hp, hp, Extends.refl _⟩
  le_trans p q r h h' := by
    obtain ⟨hp, _, e⟩ := pair_mem_pairSep.mp h
    obtain ⟨_, hr, e'⟩ := pair_mem_pairSep.mp h'
    exact pair_mem_pairSep.mpr ⟨hp, hr, e.trans e'⟩
  le_one p hp := pair_mem_pairSep.mpr ⟨hp, top_mem, extends_top hp⟩

variable {M}

theorem le_iff : (poset M).Le p q ↔ p ∈ pool M ∧ q ∈ pool M ∧ Extends p q :=
  pair_mem_pairSep

end TopologyByExample.Forcing.CoverRows
