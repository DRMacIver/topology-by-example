/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Ordinal.Arithmetic
public import Mathlib.Order.OrderIsoNat
public import Mathlib.Data.Set.Card
public import Mathlib.Order.ConditionallyCompleteLattice.Finset

/-!
# Gap-preserving regressive functions on the limit ordinals

This file formalises Part A of the reorganisation of Lawrence's argument that the box product of
`ω₁` copies of `ω + 1` is not normal (L. B. Lawrence, *Failure of normality in the box product of
uncountably many real lines*, Trans. Amer. Math. Soc. 348 (1996) 187-203). Part A consists of the
purely ordinal-combinatorial lemmas about the gap-preserving regressive functions `r` that code
the nodes and maximal branches of Lawrence's tree.

For an ordinal `γ`, `Lim γ` is the set of limit ordinals below `γ` (in Mathlib's sense, so `0` is
not a limit; an ordinal that is not a limit is called *isolated*), and `fib r γ β` is the set of
`ε ∈ Lim γ` with `r ε = β`.

* `Regressive γ r`: `γ` is a limit; on `Lim γ`, `r ε < ε` and `r ε` is isolated; and `r` is
  *gap preserving*: for `δ < ε` in `Lim γ`, `r ε ≤ r δ` or `δ < r ε`.
* `Precode γ r`: moreover every proper restriction has finite fibres. `IsNode γ r`: moreover all
  fibres `fib r γ β` are finite. `IsEnd γ r`: a precode with an infinite fibre.
* `tau γ r`, `sigma r γ`, `Delta r γ n`: for a node, `tau γ r` is the range of the strictly
  increasing sequence `sigma r γ` (`range_sigma`), which is cofinal in `γ`.
* `idx r ε`: the index `n` with `sigma r ε n = r ε`, for `ε ∈ Lim γ` of a precode.

The main statements are `finite_image_antitoneSet` and `finite_antitoneSet` (A1);
`sigma_mem_tau`, `strictMono_sigma`, `notMem_tau_of_lt_of_lt`, `iSup_sigma`, `range_sigma` and
`mem_Delta_of_mem_tau` (A2); `Regressive.mem_tau` and `Precode.sigma_idx` (A3); `IsNode.succ` and
`IsNode.idx_succFun` (A4); and `IsEnd.existsUnique`, `Precode.exists_mem_fib_gt`,
`Precode.le_of_infinite`, `Precode.lt_of_notMem_fib`, `Precode.mem_Delta_idx`,
`Precode.exists_le_ncard` and `Precode.ne_of_mem_fib_le` (A5).

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Lawrence

open Order Set
open scoped Ordinal

/-! ### Limits below an ordinal and fibres -/

/-- The limit ordinals below `γ` (`0` is not a limit). -/
def Lim (γ : Ordinal.{0}) : Set Ordinal.{0} := {ε | IsSuccLimit ε ∧ ε < γ}

/-- The fibre of `r` over `β` among the limits below `γ`. -/
def fib (r : Ordinal.{0} → Ordinal.{0}) (γ β : Ordinal.{0}) : Set Ordinal.{0} :=
  {ε ∈ Lim γ | r ε = β}

/-- All fibres of `r` among the limits below `γ` are finite. -/
def FiniteFibres (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Prop :=
  ∀ β, (fib r γ β).Finite

variable {γ γ' ε δ β : Ordinal.{0}} {r r' : Ordinal.{0} → Ordinal.{0}}

/-- Membership in `Lim γ`. -/
theorem mem_Lim : ε ∈ Lim γ ↔ IsSuccLimit ε ∧ ε < γ := Iff.rfl

/-- Membership in a fibre. -/
theorem mem_fib : ε ∈ fib r γ β ↔ ε ∈ Lim γ ∧ r ε = β := Iff.rfl

/-- `Lim` is monotone. -/
theorem Lim_mono (h : γ ≤ γ') : Lim γ ⊆ Lim γ' := fun _ hε => ⟨hε.1, hε.2.trans_le h⟩

/-- `fib` is monotone in the bound. -/
theorem fib_mono (h : γ ≤ γ') : fib r γ β ⊆ fib r γ' β := fun _ hε => ⟨Lim_mono h hε.1, hε.2⟩

/-- A fibre consists of limits below `γ`. -/
theorem fib_subset_Lim : fib r γ β ⊆ Lim γ := fun _ hε => hε.1

/-- Restricting a fibre to the limits below a smaller bound. -/
theorem fib_inter_Lim (h : γ' ≤ γ) : fib r γ β ∩ Lim γ' = fib r γ' β := by
  ext ε
  exact ⟨fun hε => ⟨hε.2, hε.1.2⟩, fun hε => ⟨fib_mono h hε, hε.1⟩⟩

/-- Fibres depend only on the values of `r` on `Lim γ`. -/
theorem fib_congr (h : EqOn r r' (Lim γ)) : fib r γ β = fib r' γ β := by
  ext ε
  exact ⟨fun hε => ⟨hε.1, (h hε.1).symm.trans hε.2⟩, fun hε => ⟨hε.1, (h hε.1).trans hε.2⟩⟩

/-- Finiteness of fibres passes to smaller bounds. -/
theorem FiniteFibres.mono (hf : FiniteFibres γ r) (h : γ' ≤ γ) : FiniteFibres γ' r :=
  fun β => (hf β).subset (fib_mono h)

/-- `FiniteFibres` depends only on the values on `Lim γ`. -/
theorem FiniteFibres.congr (hf : FiniteFibres γ r) (h : EqOn r r' (Lim γ)) :
    FiniteFibres γ r' := fun β => fib_congr h ▸ hf β

/-- There are no limits below `ω`. -/
theorem Lim_omega0 : Lim ω = ∅ :=
  eq_empty_of_forall_notMem fun _ hε => (Ordinal.omega0_le_of_isSuccLimit hε.1).not_gt hε.2

/-- A limit `ε` lies above `δ + ω` when `δ < ε`. -/
theorem add_omega0_le_of_lt (hε : IsSuccLimit ε) (h : δ < ε) : δ + ω ≤ ε := by
  rw [← Ordinal.add_sub_cancel_of_le h.le] at hε ⊢
  rcases Ordinal.isSuccLimit_add_iff.1 hε with hd | ⟨hd, -⟩
  · exact add_le_add_right (Ordinal.omega0_le_of_isSuccLimit hd) δ
  · have : ε = δ := by rw [← Ordinal.add_sub_cancel_of_le h.le, hd, add_zero]
    exact absurd h (this ▸ lt_irrefl δ)

/-- The limits below `γ + ω` are `γ` (if it is a limit) and the limits below `γ`. -/
theorem Lim_add_omega0 (hγ : IsSuccLimit γ) : Lim (γ + ω) = insert γ (Lim γ) := by
  ext ε
  constructor
  · rintro ⟨hε, hlt⟩
    rcases lt_trichotomy ε γ with h | rfl | h
    · exact Or.inr ⟨hε, h⟩
    · exact Or.inl rfl
    · exact absurd hlt (not_lt.2 (add_omega0_le_of_lt hε h))
  · rintro (rfl | hε)
    · exact ⟨hγ, lt_add_of_pos_right ε Ordinal.omega0_pos⟩
    · exact Lim_mono (le_self_add) hε

/-! ### Blocks -/

/-- The block `ω * (β / ω)` of `β`: the greatest limit or `0` that is at most `β`. -/
noncomputable def block (β : Ordinal.{0}) : Ordinal.{0} := ω * (β / ω)

/-- `β` is its block plus `β % ω`. -/
theorem block_add_mod (β : Ordinal.{0}) : block β + β % ω = β := Ordinal.div_add_mod β ω

/-- The remainder `β % ω` is finite. -/
theorem mod_omega0_lt (β : Ordinal.{0}) : β % ω < ω := Ordinal.mod_lt β Ordinal.omega0_ne_zero

/-- The block of `β` is at most `β`. -/
theorem block_le (β : Ordinal.{0}) : block β ≤ β := Ordinal.mul_div_le β ω

/-- The block of `β` is `0` or a limit. -/
theorem block_eq_zero_or_isSuccLimit (β : Ordinal.{0}) : block β = 0 ∨ IsSuccLimit (block β) := by
  rcases eq_or_ne (β / ω) 0 with h | h
  · left
    simp [block, h]
  · exact Or.inr (Ordinal.isSuccLimit_mul_left Ordinal.isSuccLimit_omega0
      (pos_iff_ne_zero.2 h))

/-- The block of `β < γ` is below `γ`. -/
theorem block_lt (h : β < γ) : block β < γ := (block_le β).trans_lt h

/-! ### A1: antitone values -/

/-- `r` is gap preserving on the limits below `γ`. -/
def GapPreserving (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Prop :=
  ∀ δ ∈ Lim γ, ∀ ε ∈ Lim γ, δ < ε → r ε ≤ r δ ∨ δ < r ε

/-- The limits `ε ≥ δ` below `γ` with `r ε < δ`. -/
def antitoneSet (r : Ordinal.{0} → Ordinal.{0}) (γ δ : Ordinal.{0}) : Set Ordinal.{0} :=
  {ε ∈ Lim γ | δ ≤ ε ∧ r ε < δ}

/-- An infinite set of ordinals contains a strictly increasing sequence. -/
theorem exists_strictMono_of_infinite {s : Set Ordinal.{0}} (hs : s.Infinite) :
    ∃ f : ℕ → Ordinal.{0}, StrictMono f ∧ ∀ n, f n ∈ s := by
  have := hs.to_subtype
  obtain ⟨f, hf | hf⟩ := Infinite.exists_strictMono_or_strictAnti s
  · exact ⟨fun n => (f n).val, fun _ _ h => hf h, fun n => (f n).property⟩
  · exact (not_strictAnti_of_wellFoundedLT f hf).elim

/-- On `antitoneSet r γ δ`, a gap-preserving `r` is antitone. -/
theorem GapPreserving.antitoneOn (hg : GapPreserving γ r) :
    AntitoneOn r (antitoneSet r γ δ) := by
  intro ε hε ε' hε' h
  rcases h.eq_or_lt with rfl | h
  · exact le_rfl
  rcases hg ε hε.1 ε' hε'.1 h with h' | h'
  · exact h'
  · exact absurd (h'.trans hε'.2.2) (not_lt.2 hε.2.1)

/-- **A1**: a gap-preserving `r` takes only finitely many values below `δ` at limits `ε ≥ δ`. -/
theorem finite_image_antitoneSet (hg : GapPreserving γ r) (δ : Ordinal.{0}) :
    (r '' antitoneSet r γ δ).Finite := by
  by_contra hinf
  obtain ⟨a, ha, haR⟩ := exists_strictMono_of_infinite hinf
  choose e he hre using haR
  refine not_strictAnti_of_wellFoundedLT e fun k l hkl => ?_
  by_contra hle
  rw [not_lt] at hle
  have := hg.antitoneOn (he k) (he l) hle
  rw [hre, hre] at this
  exact (ha hkl).not_ge this

/-- **A1**: if moreover all fibres are finite, then `antitoneSet r γ δ` is finite. -/
theorem finite_antitoneSet (hg : GapPreserving γ r) (hf : FiniteFibres γ r)
    (δ : Ordinal.{0}) : (antitoneSet r γ δ).Finite := by
  refine ((finite_image_antitoneSet hg δ).biUnion fun b _ => hf b).subset fun ε hε => ?_
  exact mem_biUnion (mem_image_of_mem r hε) ⟨hε.1, rfl⟩

/-! ### Regressive functions, precodes, nodes and ends -/

/-- Conditions PC1-PC3: `γ` is a limit, and on `Lim γ`, `r ε < ε`, `r ε` is isolated, and `r` is
gap preserving. -/
structure Regressive (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Prop where
  /-- `γ` is a limit ordinal. -/
  isSuccLimit : IsSuccLimit γ
  /-- `r` is regressive on `Lim γ`. -/
  lt : ∀ ε ∈ Lim γ, r ε < ε
  /-- The values of `r` on `Lim γ` are isolated. -/
  not_isSuccLimit : ∀ ε ∈ Lim γ, ¬ IsSuccLimit (r ε)
  /-- `r` is gap preserving on `Lim γ`. -/
  gap : GapPreserving γ r

/-- A precode: `Regressive` and every proper restriction has finite fibres (PC4). -/
structure Precode (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Prop
    extends Regressive γ r where
  /-- PC4: the restriction to each `ε ∈ Lim γ` has finite fibres. -/
  finiteFibres_of_mem : ∀ ε ∈ Lim γ, FiniteFibres ε r

/-- A node: a precode all of whose fibres are finite. -/
structure IsNode (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Prop
    extends Precode γ r where
  /-- All fibres of `r` on `Lim γ` are finite. -/
  finiteFibres : FiniteFibres γ r

/-- An end: a precode with an infinite fibre. -/
structure IsEnd (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Prop
    extends Precode γ r where
  /-- Some fibre of `r` on `Lim γ` is infinite. -/
  exists_infinite : ∃ β, (fib r γ β).Infinite

/-- Gap preservation passes to smaller bounds. -/
theorem GapPreserving.mono (hg : GapPreserving γ r) (h : γ' ≤ γ) : GapPreserving γ' r :=
  fun δ hδ ε hε => hg δ (Lim_mono h hδ) ε (Lim_mono h hε)

/-- Gap preservation depends only on the values on `Lim γ`. -/
theorem GapPreserving.congr (hg : GapPreserving γ r) (h : EqOn r r' (Lim γ)) :
    GapPreserving γ r' := by
  intro δ hδ ε hε hlt
  rw [← h hδ, ← h hε]
  exact hg δ hδ ε hε hlt

/-- Restricting a regressive function to a smaller limit. -/
theorem Regressive.mono (hr : Regressive γ r) (hγ' : IsSuccLimit γ') (h : γ' ≤ γ) :
    Regressive γ' r where
  isSuccLimit := hγ'
  lt ε hε := hr.lt ε (Lim_mono h hε)
  not_isSuccLimit ε hε := hr.not_isSuccLimit ε (Lim_mono h hε)
  gap := hr.gap.mono h

/-- The restriction to some `ε ∈ Lim γ`. -/
theorem Regressive.restrict (hr : Regressive γ r) (hε : ε ∈ Lim γ) : Regressive ε r :=
  hr.mono hε.1 hε.2.le

/-- `Regressive` depends only on the values on `Lim γ`. -/
theorem Regressive.congr (hr : Regressive γ r) (h : EqOn r r' (Lim γ)) : Regressive γ r' where
  isSuccLimit := hr.isSuccLimit
  lt ε hε := h hε ▸ hr.lt ε hε
  not_isSuccLimit ε hε := h hε ▸ hr.not_isSuccLimit ε hε
  gap := hr.gap.congr h

/-- A regressive function with finite fibres is a node (PC4 is then automatic). -/
theorem IsNode.of_finiteFibres (hr : Regressive γ r) (hf : FiniteFibres γ r) : IsNode γ r where
  toRegressive := hr
  finiteFibres_of_mem _ hε := hf.mono hε.2.le
  finiteFibres := hf

/-- The restriction of a precode to some `ε ∈ Lim γ` is a node. -/
theorem Precode.restrict (hc : Precode γ r) (hε : ε ∈ Lim γ) : IsNode ε r :=
  IsNode.of_finiteFibres (hc.toRegressive.restrict hε) (hc.finiteFibres_of_mem ε hε)

/-- The restriction of a node to a smaller limit is a node. -/
theorem IsNode.mono (hc : IsNode γ r) (hγ' : IsSuccLimit γ') (h : γ' ≤ γ) : IsNode γ' r :=
  IsNode.of_finiteFibres (hc.toRegressive.mono hγ' h) (hc.finiteFibres.mono h)

/-- `IsNode` depends only on the values on `Lim γ`. -/
theorem IsNode.congr (hc : IsNode γ r) (h : EqOn r r' (Lim γ)) : IsNode γ r' :=
  IsNode.of_finiteFibres (hc.toRegressive.congr h) (hc.finiteFibres.congr h)

/-- Every precode is a node or an end. -/
theorem Precode.isNode_or_isEnd (hc : Precode γ r) : IsNode γ r ∨ IsEnd γ r := by
  by_cases h : ∃ β, (fib r γ β).Infinite
  · exact Or.inr ⟨hc, h⟩
  · exact Or.inl ⟨hc, fun β => Set.not_infinite.1 fun hi => h ⟨β, hi⟩⟩

/-- `ω` with any `r` is a node (there are no limits below `ω`). -/
theorem isNode_omega0 (r : Ordinal.{0} → Ordinal.{0}) : IsNode ω r :=
  IsNode.of_finiteFibres
    { isSuccLimit := Ordinal.isSuccLimit_omega0
      lt := by simp [Lim_omega0]
      not_isSuccLimit := by simp [Lim_omega0]
      gap := by simp [GapPreserving, Lim_omega0] }
    fun β => (finite_empty).subset fun ε hε => by simpa [Lim_omega0] using hε.1

/-- The supremum of a bounded strictly increasing sequence of ordinals is a limit. -/
theorem isSuccLimit_iSup_of_strictMono {f : ℕ → Ordinal.{0}} (hf : StrictMono f)
    (hb : BddAbove (range f)) : IsSuccLimit (⨆ j, f j) := by
  refine Ordinal.isSuccLimit_iff.2 ⟨?_, isSuccPrelimit_of_succ_lt fun t ht => ?_⟩
  · exact ((zero_le.trans_lt (hf (Nat.lt_succ_self 0))).trans_le (le_ciSup hb 1)).ne'
  · obtain ⟨j, hj⟩ := (lt_ciSup_iff hb).1 ht
    exact (succ_le_of_lt hj).trans_lt ((hf (Nat.lt_succ_self j)).trans_le (le_ciSup hb (j + 1)))

/-! ### A2: the sets `tau` and the sequences `sigma` -/

/-- `τ`: the isolated `δ < γ` with `δ ≤ r ε` for every `ε ∈ Lim γ` above `δ`. -/
def tau (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Set Ordinal.{0} :=
  {δ | δ < γ ∧ ¬ IsSuccLimit δ ∧ ∀ ε ∈ Lim γ, δ < ε → δ ≤ r ε}

/-- `λ`: the largest element of `{b} ∪ fib r γ b`. -/
noncomputable def lam (r : Ordinal.{0} → Ordinal.{0}) (γ b : Ordinal.{0}) : Ordinal.{0} :=
  sSup (insert b (fib r γ b))

/-- `σ`: `σ 0 = 0` and `σ (j + 1) = λ (σ j) + 1`. -/
noncomputable def sigma (r : Ordinal.{0} → Ordinal.{0}) (γ : Ordinal.{0}) : ℕ → Ordinal.{0}
  | 0 => 0
  | n + 1 => lam r γ (sigma r γ n) + 1

/-- `Δ n`: the first `n + 1` values of `σ`. -/
noncomputable def Delta (r : Ordinal.{0} → Ordinal.{0}) (γ : Ordinal.{0}) (n : ℕ) :
    Set Ordinal.{0} :=
  sigma r γ '' Iic n

/-- `σ 0 = 0`. -/
@[simp] theorem sigma_zero : sigma r γ 0 = 0 := rfl

/-- The recursion step of `σ`. -/
theorem sigma_succ (n : ℕ) : sigma r γ (n + 1) = lam r γ (sigma r γ n) + 1 := rfl

/-- `τ` depends only on the values on `Lim γ`. -/
theorem tau_congr (h : EqOn r r' (Lim γ)) : tau γ r = tau γ r' := by
  ext δ
  refine and_congr_right fun _ => and_congr_right fun _ => ?_
  exact forall₂_congr fun ε hε => by rw [h hε]

/-- `λ` depends only on the values on `Lim γ`. -/
theorem lam_congr (h : EqOn r r' (Lim γ)) (b : Ordinal.{0}) : lam r γ b = lam r' γ b := by
  rw [lam, lam, fib_congr h]

/-- `σ` depends only on the values on `Lim γ`. -/
theorem sigma_congr (h : EqOn r r' (Lim γ)) : sigma r γ = sigma r' γ := by
  funext n
  induction n with
  | zero => rfl
  | succ n ih => rw [sigma_succ, sigma_succ, ih, lam_congr h]

/-- `Δ` depends only on the values on `Lim γ`. -/
theorem Delta_congr (h : EqOn r r' (Lim γ)) (n : ℕ) : Delta r γ n = Delta r' γ n := by
  rw [Delta, Delta, sigma_congr h]

section lam

variable {b : Ordinal.{0}} (hb : (fib r γ b).Finite)
include hb

/-- For a finite fibre, `λ b` is `b` or an element of the fibre over `b`. -/
theorem lam_mem : lam r γ b = b ∨ lam r γ b ∈ fib r γ b :=
  (insert_nonempty b _).csSup_mem (hb.insert b)

/-- `b ≤ λ b` for a finite fibre. -/
theorem le_lam : b ≤ lam r γ b := le_csSup (hb.insert b).bddAbove (mem_insert b _)

/-- Every element of a finite fibre over `b` is at most `λ b`. -/
theorem le_lam_of_mem (h : ε ∈ fib r γ b) : ε ≤ lam r γ b :=
  le_csSup (hb.insert b).bddAbove (mem_insert_of_mem b h)

/-- `λ b < γ` when `b < γ` and the fibre over `b` is finite. -/
theorem lam_lt (h : b < γ) : lam r γ b < γ := by
  rcases lam_mem hb with h' | h'
  · rw [h']
    exact h
  · exact h'.1.2

end lam

/-- `0` is not a limit. -/
theorem not_isSuccLimit_zero : ¬ IsSuccLimit (0 : Ordinal.{0}) := fun h => h.pos.ne' rfl

section A2

variable (hr : Regressive γ r) (hf : FiniteFibres γ r)
include hr

/-- `0 ∈ τ`. -/
theorem zero_mem_tau : (0 : Ordinal.{0}) ∈ tau γ r :=
  ⟨hr.isSuccLimit.pos, not_isSuccLimit_zero, fun _ _ _ => zero_le⟩

include hf

/-- The successor step of **A2(b)**: if `b ∈ τ` then `λ b + 1 ∈ τ`. -/
theorem lam_add_one_mem_tau {b : Ordinal.{0}} (hb : b ∈ tau γ r) : lam r γ b + 1 ∈ tau γ r := by
  refine ⟨hr.isSuccLimit.add_one_lt (lam_lt (hf b) hb.1), not_isSuccLimit_add_one _,
    fun ε hε hlt => ?_⟩
  rw [Order.add_one_le_iff]
  have hlam : lam r γ b < ε := (Order.lt_add_one_iff.2 le_rfl).trans hlt
  have hbε : b < r ε := by
    refine (hb.2.2 ε hε ((le_lam (hf b)).trans_lt hlam)).lt_of_ne fun heq => ?_
    exact (le_lam_of_mem (hf b) ⟨hε, heq.symm⟩).not_gt hlam
  rcases lam_mem (hf b) with h | h
  · rw [h]
    exact hbε
  · rcases hr.gap _ h.1 ε hε hlam with h' | h'
    · rw [h.2] at h'
      exact absurd hbε (not_lt.2 h')
    · exact h'

/-- **A2(b)**: `σ j ∈ τ`. -/
theorem sigma_mem_tau (j : ℕ) : sigma r γ j ∈ tau γ r := by
  induction j with
  | zero => exact zero_mem_tau hr
  | succ j ih => exact lam_add_one_mem_tau hr hf ih

/-- **A2(a)**: `σ j < γ`. -/
theorem sigma_lt (j : ℕ) : sigma r γ j < γ := (sigma_mem_tau hr hf j).1

/-- **A2(a)**: `σ j` is isolated. -/
theorem not_isSuccLimit_sigma (j : ℕ) : ¬ IsSuccLimit (sigma r γ j) :=
  (sigma_mem_tau hr hf j).2.1

omit hr hf in
/-- `λ (σ j) < σ (j + 1)`. -/
theorem lam_sigma_lt_sigma_succ (j : ℕ) : lam r γ (sigma r γ j) < sigma r γ (j + 1) :=
  Order.lt_add_one_iff.2 le_rfl

omit hr in
/-- **A2(c)**: `σ` is strictly increasing. -/
theorem strictMono_sigma : StrictMono (sigma r γ) :=
  strictMono_nat_of_lt_succ fun j =>
    (le_lam (hf _)).trans_lt (lam_sigma_lt_sigma_succ j)

omit hr in
/-- **A2(c)**: `σ` is injective. -/
theorem injective_sigma : Function.Injective (sigma r γ) := (strictMono_sigma hf).injective

omit hr in
/-- **A2(d)**: no element of `τ` lies strictly between `σ j` and `σ (j + 1)`. -/
theorem notMem_tau_of_lt_of_lt {j : ℕ} (h₁ : sigma r γ j < δ) (h₂ : δ < sigma r γ (j + 1)) :
    δ ∉ tau γ r := by
  intro hδ
  rw [sigma_succ, Order.lt_add_one_iff] at h₂
  rcases lam_mem (hf (sigma r γ j)) with h | h
  · exact absurd (h₂.trans h.le) (not_le.2 h₁)
  · rcases h₂.eq_or_lt with rfl | h₂
    · exact hδ.2.1 h.1.1
    · have := hδ.2.2 _ h.1 h₂
      rw [h.2] at this
      exact absurd h₁ (not_lt.2 this)

/-- **A2(e)**: `σ` is cofinal in `γ`. -/
theorem exists_lt_sigma (hδ : δ < γ) : ∃ j, δ < sigma r γ j := by
  by_contra hcon
  push Not at hcon
  have hbdd : BddAbove (range (sigma r γ)) := ⟨δ, forall_mem_range.2 hcon⟩
  have hs := isSuccLimit_iSup_of_strictMono (strictMono_sigma hf) hbdd
  have hsγ : (⨆ j, sigma r γ j) < γ := (ciSup_le hcon).trans_lt hδ
  obtain ⟨j, hj⟩ := (lt_ciSup_iff hbdd).1 (hr.lt _ ⟨hs, hsγ⟩)
  have hjs : sigma r γ j < ⨆ j, sigma r γ j :=
    (strictMono_sigma hf (Nat.lt_succ_self j)).trans_le (le_ciSup hbdd (j + 1))
  exact (not_le.2 hj) ((sigma_mem_tau hr hf j).2.2 _ ⟨hs, hsγ⟩ hjs)

/-- **A2(e)**: the supremum of `σ` is `γ`. -/
theorem iSup_sigma : ⨆ j, sigma r γ j = γ := by
  refine le_antisymm (ciSup_le fun j => (sigma_lt hr hf j).le) (le_of_forall_lt fun δ hδ => ?_)
  obtain ⟨j, hj⟩ := exists_lt_sigma hr hf hδ
  exact hj.trans_le (le_ciSup ⟨γ, forall_mem_range.2 fun j => (sigma_lt hr hf j).le⟩ j)

/-- **A2(f)**: `τ` is the range of `σ`. -/
theorem range_sigma : range (sigma r γ) = tau γ r := by
  classical
  refine Subset.antisymm (range_subset_iff.2 (sigma_mem_tau hr hf)) fun δ hδ => ?_
  have h : ∃ j, δ < sigma r γ j := exists_lt_sigma hr hf hδ.1
  obtain ⟨i, hi⟩ : ∃ i, Nat.find h = i + 1 := Nat.exists_eq_succ_of_ne_zero fun h0 => by
    have := Nat.find_spec h
    rw [h0, sigma_zero] at this
    exact (not_lt.2 zero_le) this
  have hlt : δ < sigma r γ (i + 1) := hi ▸ Nat.find_spec h
  have hle : sigma r γ i ≤ δ := not_lt.1 (Nat.find_min h (by rw [hi]; exact Nat.lt_succ_self i))
  rcases hle.eq_or_lt with heq | hlt'
  · exact ⟨i, heq⟩
  · exact absurd hδ (notMem_tau_of_lt_of_lt hf hlt' hlt)

/-- **A2(f)**: membership in `τ`. -/
theorem mem_tau_iff : δ ∈ tau γ r ↔ ∃ j, sigma r γ j = δ := by
  rw [← range_sigma hr hf, mem_range]

/-- **A2(g)**: an element of `τ` that is at most `σ n` lies in `Δ n`. -/
theorem mem_Delta_of_mem_tau {n : ℕ} (hδ : δ ∈ tau γ r) (hle : δ ≤ sigma r γ n) :
    δ ∈ Delta r γ n := by
  obtain ⟨j, rfl⟩ := (mem_tau_iff hr hf).1 hδ
  exact ⟨j, mem_Iic.2 ((strictMono_sigma hf).le_iff_le.1 hle), rfl⟩

omit hr in
/-- **A2(g)**: only finitely many limits below `γ` take a value of `r` in `Δ n`. -/
theorem finite_setOf_mem_Delta (n : ℕ) : {ε ∈ Lim γ | r ε ∈ Delta r γ n}.Finite := by
  refine ((finite_Iic n).biUnion fun j _ => hf (sigma r γ j)).subset ?_
  rintro ε ⟨hε, j, hj, hrε⟩
  exact mem_biUnion hj ⟨hε, hrε.symm⟩

end A2

/-- **A2(g)**: `Δ n` is finite. -/
theorem finite_Delta (n : ℕ) : (Delta r γ n).Finite := (finite_Iic n).image _

/-- `σ j ∈ Δ n` for `j ≤ n`. -/
theorem sigma_mem_Delta {j n : ℕ} (h : j ≤ n) : sigma r γ j ∈ Delta r γ n := ⟨j, mem_Iic.2 h, rfl⟩

/-- `Δ n ⊆ τ`. -/
theorem Delta_subset_tau (hr : Regressive γ r) (hf : FiniteFibres γ r) (n : ℕ) :
    Delta r γ n ⊆ tau γ r := by
  rintro _ ⟨j, -, rfl⟩
  exact sigma_mem_tau hr hf j

/-- `Δ` is monotone. -/
theorem Delta_mono {m n : ℕ} (h : m ≤ n) : Delta r γ m ⊆ Delta r γ n :=
  image_mono (Iic_subset_Iic.2 h)

/-- **A2(h)**: if there are no limits below `γ`, then `σ j = j`. -/
theorem sigma_eq_of_Lim_eq_empty (h : Lim γ = ∅) (j : ℕ) : sigma r γ j = j := by
  have hfib : ∀ b, fib r γ b = ∅ := fun b => subset_empty_iff.1 (h ▸ fib_subset_Lim)
  induction j with
  | zero => rfl
  | succ j ih => rw [sigma_succ, lam, hfib, insert_empty_eq, csSup_singleton, ih, Nat.cast_succ]

/-- **A2(h)** for the root: `σ j = j` when `γ = ω`. -/
theorem sigma_omega0 (j : ℕ) : sigma r ω j = j := sigma_eq_of_Lim_eq_empty Lim_omega0 j

/-! ### A3: the values of `r` lie in `τ` of the restriction -/

/-- **A3**: for `ε ∈ Lim γ`, `r ε ∈ τ` of the restriction of `r` to `ε`. -/
theorem Regressive.mem_tau (hr : Regressive γ r) (hε : ε ∈ Lim γ) : r ε ∈ tau ε r := by
  refine ⟨hr.lt ε hε, hr.not_isSuccLimit ε hε, fun δ hδ hlt => ?_⟩
  rcases hr.gap δ (Lim_mono hε.2.le hδ) ε hε hδ.2 with h | h
  · exact h
  · exact absurd h (not_lt.2 hlt.le)

/-- **A3**: for a precode and `ε ∈ Lim γ` there is exactly one `n` with `σ n = r ε`, where `σ`
is the sequence of the restriction to `ε`. -/
theorem Precode.existsUnique_sigma_eq (hc : Precode γ r) (hε : ε ∈ Lim γ) :
    ∃! n, sigma r ε n = r ε := by
  have hn := hc.restrict hε
  obtain ⟨n, hn'⟩ := (mem_tau_iff hn.toRegressive hn.finiteFibres).1 (hc.mem_tau hε)
  exact ⟨n, hn', fun m hm => injective_sigma hn.finiteFibres (hm.trans hn'.symm)⟩

/-- The index `n_ε`: the `n` with `sigma r ε n = r ε` (it exists and is unique for `ε ∈ Lim γ`
of a precode; see `sigma_idx`, `idx_eq_iff`). -/
noncomputable def idx (r : Ordinal.{0} → Ordinal.{0}) (ε : Ordinal.{0}) : ℕ :=
  Classical.epsilon fun n => sigma r ε n = r ε

/-- If some `σ n` equals `r ε`, then `σ (idx r ε) = r ε`. -/
theorem sigma_idx_of_exists (h : ∃ n, sigma r ε n = r ε) : sigma r ε (idx r ε) = r ε :=
  Classical.epsilon_spec h

/-- With finite fibres below `ε`, `idx r ε` is the unique index of `r ε`. -/
theorem idx_eq_of_sigma_eq {n : ℕ} (hf : FiniteFibres ε r) (h : sigma r ε n = r ε) :
    idx r ε = n :=
  injective_sigma hf ((sigma_idx_of_exists ⟨n, h⟩).trans h.symm)

/-- **A3**: `σ (n_ε) = r ε`. -/
theorem Precode.sigma_idx (hc : Precode γ r) (hε : ε ∈ Lim γ) : sigma r ε (idx r ε) = r ε :=
  sigma_idx_of_exists (hc.existsUnique_sigma_eq hε).exists

/-- **A3**: `n_ε` is the unique index of `r ε`. -/
theorem Precode.idx_eq_iff (hc : Precode γ r) (hε : ε ∈ Lim γ) {n : ℕ} :
    idx r ε = n ↔ sigma r ε n = r ε :=
  ⟨fun h => h ▸ hc.sigma_idx hε, idx_eq_of_sigma_eq (hc.finiteFibres_of_mem ε hε)⟩

/-! ### A4: successors of nodes are nodes -/

/-- The function of the successor of `(γ, r)` at level `n`: `r` updated at `γ` to `σ n`. -/
noncomputable def succFun (r : Ordinal.{0} → Ordinal.{0}) (γ : Ordinal.{0}) (n : ℕ) :
    Ordinal.{0} → Ordinal.{0} :=
  Function.update r γ (sigma r γ n)

/-- The successor function takes the value `σ n` at `γ`. -/
theorem succFun_self (n : ℕ) : succFun r γ n γ = sigma r γ n := Function.update_self _ _ _

/-- The successor function agrees with `r` on `Lim γ`. -/
theorem succFun_eqOn (n : ℕ) : EqOn (succFun r γ n) r (Lim γ) :=
  fun _ hε => Function.update_of_ne hε.2.ne _ _

/-- The successor function has the same `σ` at `γ` as `r`. -/
theorem sigma_succFun (n : ℕ) : sigma (succFun r γ n) γ = sigma r γ :=
  sigma_congr (succFun_eqOn n)

/-- **A4**: the successor of a node at any level is a node. -/
theorem IsNode.succ (hc : IsNode γ r) (n : ℕ) : IsNode (γ + ω) (succFun r γ n) := by
  have hL := Lim_add_omega0 hc.isSuccLimit
  have hτ := sigma_mem_tau hc.toRegressive hc.finiteFibres n
  refine IsNode.of_finiteFibres
    ⟨Ordinal.isSuccLimit_add γ Ordinal.isSuccLimit_omega0, ?_, ?_, ?_⟩ ?_
  · intro ε hε
    rw [hL] at hε
    rcases hε with rfl | hε
    · rw [succFun_self]
      exact hτ.1
    · rw [succFun_eqOn n hε]
      exact hc.lt ε hε
  · intro ε hε
    rw [hL] at hε
    rcases hε with rfl | hε
    · rw [succFun_self]
      exact hτ.2.1
    · rw [succFun_eqOn n hε]
      exact hc.not_isSuccLimit ε hε
  · intro δ hδ ε hε hlt
    rw [hL] at hδ hε
    rcases hδ with rfl | hδ
    · rcases hε with rfl | hε
      · exact absurd hlt (lt_irrefl _)
      · exact absurd (hlt.trans hε.2) (lt_irrefl _)
    rw [succFun_eqOn n hδ]
    rcases hε with hεγ | hε
    · rw [hεγ, succFun_self]
      by_cases h : sigma r γ n < δ
      · exact Or.inl (hτ.2.2 δ hδ h)
      · refine Or.inr ((not_lt.1 h).lt_of_ne fun heq => ?_)
        exact hτ.2.1 (heq ▸ hδ.1)
    · rw [succFun_eqOn n hε]
      exact hc.gap δ hδ ε hε hlt
  · intro β
    refine ((hc.finiteFibres β).insert γ).subset fun ε hε => ?_
    have hε' := hε.1
    rw [hL] at hε'
    rcases hε' with rfl | hε'
    · exact mem_insert _ _
    · exact mem_insert_of_mem _ ⟨hε', (succFun_eqOn n hε').symm.trans hε.2⟩

/-- **A4**: the restriction of the successor to `γ` has the same fibres. -/
theorem fib_succFun (n : ℕ) (β : Ordinal.{0}) : fib (succFun r γ n) γ β = fib r γ β :=
  fib_congr (succFun_eqOn n)

/-- **A4**: the index of the successor at the new level `γ` is `n`. -/
theorem IsNode.idx_succFun (hc : IsNode γ r) (n : ℕ) : idx (succFun r γ n) γ = n :=
  idx_eq_of_sigma_eq (hc.finiteFibres.congr (succFun_eqOn n).symm)
    (by rw [sigma_succFun, succFun_self])

/-! ### A5: ends -/

/-- The supremum of a nonempty bounded set of limits is a limit. -/
theorem isSuccLimit_csSup {s : Set Ordinal.{0}} (hne : s.Nonempty) (hb : BddAbove s)
    (hs : ∀ a ∈ s, IsSuccLimit a) : IsSuccLimit (sSup s) := by
  obtain ⟨a, ha⟩ := hne
  refine Ordinal.isSuccLimit_iff.2 ⟨((hs a ha).pos.trans_le (le_csSup hb ha)).ne',
    isSuccPrelimit_of_succ_lt fun t ht => ?_⟩
  obtain ⟨b, hb', htb⟩ := (lt_csSup_iff hb ⟨a, ha⟩).1 ht
  exact ((hs b hb').succ_lt htb).trans_le (le_csSup hb hb')

section A5

variable {l l' : Ordinal.{0}} (hc : Precode γ r) (hl : (fib r γ l).Infinite)
include hc hl

/-- **A5(a)**: an infinite fibre of a precode is cofinal in `γ`. -/
theorem Precode.exists_mem_fib_gt (hδ : δ < γ) : ∃ ε ∈ fib r γ l, δ < ε := by
  have hne := hl.nonempty
  have hb : BddAbove (fib r γ l) := ⟨γ, fun x hx => hx.1.2.le⟩
  have hsγ : sSup (fib r γ l) = γ := by
    refine (csSup_le hne fun x hx => hx.1.2.le).antisymm (not_lt.1 fun hlt => hl ?_)
    have hs := isSuccLimit_csSup hne hb fun x hx => hx.1.1
    refine ((hc.finiteFibres_of_mem _ ⟨hs, hlt⟩ l).insert (sSup (fib r γ l))).subset ?_
    intro x hx
    rcases (le_csSup hb hx).eq_or_lt with h | h
    · exact h ▸ mem_insert _ _
    · exact mem_insert_of_mem _ ⟨⟨hx.1.1, h⟩, hx.2⟩
  rw [← hsγ] at hδ
  exact (lt_csSup_iff hb hne).1 hδ

/-- **A5(a)**: `γ` is a limit of limits: `ε + ω < γ` for every `ε ∈ Lim γ`. -/
theorem Precode.add_omega0_lt (hε : ε ∈ Lim γ) : ε + ω < γ := by
  obtain ⟨x, hx, hεx⟩ := hc.exists_mem_fib_gt hl hε.2
  exact (add_omega0_le_of_lt hx.1.1 hεx).trans_lt hx.1.2

/-- **A5(a)**: `ε + ω ∈ Lim γ` for every `ε ∈ Lim γ`. -/
theorem Precode.add_omega0_mem_Lim (hε : ε ∈ Lim γ) : ε + ω ∈ Lim γ :=
  ⟨Ordinal.isSuccLimit_add ε Ordinal.isSuccLimit_omega0, hc.add_omega0_lt hl hε⟩

/-- The value of an infinite fibre is below `γ`. -/
theorem Precode.lt_of_infinite : l < γ := by
  obtain ⟨x, hx⟩ := hl.nonempty
  exact hx.2 ▸ (hc.lt x hx.1).trans hx.1.2

/-- The value of an infinite fibre is isolated. -/
theorem Precode.not_isSuccLimit_of_infinite : ¬ IsSuccLimit l := by
  obtain ⟨x, hx⟩ := hl.nonempty
  exact hx.2 ▸ hc.not_isSuccLimit x hx.1

/-- **A5(b)**: for `ε ∈ Lim γ` above `l`, `l ≤ r ε`. -/
theorem Precode.le_of_infinite (hε : ε ∈ Lim γ) (hlt : l < ε) : l ≤ r ε := by
  obtain ⟨x, hx, hεx⟩ := hc.exists_mem_fib_gt hl hε.2
  rcases hc.gap ε hε x hx.1 hεx with h | h
  · exact hx.2 ▸ h
  · exact absurd (hx.2 ▸ h) (not_lt.2 hlt.le)

/-- **A5(c)**: if `ε ∈ Lim γ` is not in the infinite fibre and `γ'` is an element of the fibre
below `ε`, then `γ' < r ε`. -/
theorem Precode.lt_of_notMem_fib (hε : ε ∈ Lim γ) (hnot : ε ∉ fib r γ l)
    (hγ' : γ' ∈ fib r γ l) (hlt : γ' < ε) : γ' < r ε := by
  rcases hc.gap γ' hγ'.1 ε hε hlt with h | h
  · rw [hγ'.2] at h
    have hlγ' : l < γ' := hγ'.2 ▸ hc.lt γ' hγ'.1
    exact absurd ⟨hε, h.antisymm (hc.le_of_infinite hl hε (hlγ'.trans hlt))⟩ hnot
  · exact h

/-- **A5(d)**: for `ε ∈ Lim γ` above `l`, `l ∈ Δ (n_ε)` of the restriction to `ε`. -/
theorem Precode.mem_Delta_idx (hε : ε ∈ Lim γ) (hlt : l < ε) : l ∈ Delta r ε (idx r ε) := by
  have hn := hc.restrict hε
  refine mem_Delta_of_mem_tau hn.toRegressive hn.finiteFibres
    ⟨hlt, hc.not_isSuccLimit_of_infinite hl, fun ε' hε' hlt' =>
      hc.le_of_infinite hl (Lim_mono hε.2.le hε') hlt'⟩ ?_
  rw [hc.sigma_idx hε]
  exact hc.le_of_infinite hl hε hlt

/-- **A5(e)**: the infinite fibre has elements with arbitrarily many elements of the fibre below
them. -/
theorem Precode.exists_le_ncard (N : ℕ) : ∃ γ' ∈ fib r γ l, N ≤ (fib r γ' l).ncard := by
  obtain ⟨T, hT, hTf, hTN⟩ := hl.exists_subset_ncard_eq (N + 1)
  have hTne : T.Nonempty := nonempty_of_ncard_ne_zero (by omega)
  have hm := hTne.csSup_mem hTf
  refine ⟨sSup T, hT hm, ?_⟩
  have hsub : T \ {sSup T} ⊆ fib r (sSup T) l := by
    rintro x ⟨hx, hxm⟩
    exact ⟨⟨(hT hx).1.1, (le_csSup hTf.bddAbove hx).lt_of_ne hxm⟩, (hT hx).2⟩
  have := ncard_sdiff_singleton_add_one hm hTf
  calc N = (T \ {sSup T}).ncard := by omega
    _ ≤ _ := ncard_le_ncard hsub (hc.finiteFibres_of_mem _ (hT hm).1 l)

/-- **A5(f)**: above an element `γ'` of the infinite fibre, `r` never takes a value `β < γ'`
other than `l`. -/
theorem Precode.ne_of_mem_fib_le (hγ' : γ' ∈ fib r γ l) (hβ : β < γ') (hne : β ≠ l)
    (hε : ε ∈ Lim γ) (hle : γ' ≤ ε) : r ε ≠ β := by
  by_cases hεF : ε ∈ fib r γ l
  · exact hεF.2 ▸ hne.symm
  · have hlt : γ' < ε := hle.lt_of_ne fun h => hεF (h ▸ hγ')
    exact (hβ.trans (hc.lt_of_notMem_fib hl hε hεF hγ' hlt)).ne'

/-- **A5(f)**, as a set. -/
theorem Precode.setOf_eq_empty (hγ' : γ' ∈ fib r γ l) (hβ : β < γ') (hne : β ≠ l) :
    {ε ∈ Lim γ | γ' ≤ ε ∧ r ε = β} = ∅ :=
  eq_empty_of_forall_notMem fun _ hε => hc.ne_of_mem_fib_le hl hγ' hβ hne hε.1 hε.2.1 hε.2.2

end A5

/-- **A5(a)**: two infinite fibres of a precode have the same value. -/
theorem Precode.eq_of_infinite {l l' : Ordinal.{0}} (hc : Precode γ r)
    (hl : (fib r γ l).Infinite) (hl' : (fib r γ l').Infinite) : l = l' := by
  have key : ∀ {a b : Ordinal.{0}}, (fib r γ a).Infinite → (fib r γ b).Infinite → ¬ a < b := by
    intro a b ha hb hab
    obtain ⟨x, hx, hbx⟩ := hc.exists_mem_fib_gt ha (hc.lt_of_infinite hb)
    obtain ⟨y, hy, hxy⟩ := hc.exists_mem_fib_gt hb hx.1.2
    rcases hc.gap x hx.1 y hy.1 hxy with h | h
    · rw [hx.2, hy.2] at h
      exact absurd hab (not_lt.2 h)
    · rw [hy.2] at h
      exact absurd hbx (not_lt.2 h.le)
  exact le_antisymm (not_lt.1 (key hl' hl)) (not_lt.1 (key hl hl'))

/-- **A5(a)**: an end has exactly one infinite fibre. -/
theorem IsEnd.existsUnique (hc : IsEnd γ r) : ∃! l, (fib r γ l).Infinite := by
  obtain ⟨l, hl⟩ := hc.exists_infinite
  exact ⟨l, hl, fun l' hl' => (hc.toPrecode.eq_of_infinite hl hl').symm⟩

end TopologyByExample.Lawrence
