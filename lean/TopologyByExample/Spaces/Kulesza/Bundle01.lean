/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.Stream.Init
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Order.SuccPred
public import Mathlib.Topology.Order.T5
public import TopologyByExample.Spaces.OmegaOne

/-!
# `TopologyByExample.Spaces.Kulesza.Bundle01`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.Kulesza.Defs
section _Consolidated_001

/-!
# Kulesza's space: the shared definitions

Kulesza's space `Z ⊆ ω₁^ω` consists of the sequences `a` of countable ordinals whose first
coordinate is not a limit and which have at most one limit coordinate `k`; when there is one, say
`a k = α`, the next coordinate codes it, `a (k + 1) = α + k`, and every later coordinate lies in
`L + k`, where `L` is the set of limit ordinals. With the subspace topology of the product, `Z` is
metrizable with a clopen base, but two of its disjoint closed sets are separated by no clopen set.

We take the tail classes to be exactly the sets `L + k`, as in Sipacheva's account of the space.
Kulesza's original differs in one detail: his first tail class also contains the finite ordinals,
so the coordinates after the code of a limit coordinate `k = 1` may there also be finite. The
space defined here is this slight variant, and the proofs in these files are for it.
Every linearly ordered space with a clopen base separates disjoint closed sets by clopen sets, so
`Z` is not linearly orderable. This file fixes the definitions shared by the parts of the proof.

## Main definitions

* `ClopenSeparated X`: every two disjoint closed sets of `X` are separated by a clopen set.
* `LimPlus k a`: `a = λ + k` for a limit ordinal `λ`.
* `kSet`, `KuleszaSpace`: Kulesza's set and space (in the variant just described).
* `ladder α`: a strictly increasing sequence, cofinal in `α` when `α` is a limit.
* `nbhd m z`: the basic clopen neighbourhoods of a point of `KuleszaSpace`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Order

namespace TopologyByExample.OpenProblems.Solutions.Kulesza

open TopologyByExample

/-- Large inductive dimension zero in the form we use (Ind X = 0 for nonempty `X`): every two
disjoint closed sets are separated by a clopen set. -/
def ClopenSeparated (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
    ∃ C : Set X, IsClopen C ∧ A ⊆ C ∧ Disjoint C B

/-- `a ∈ L + k`: `a = λ + k` for a limit ordinal `λ`. -/
def LimPlus (k : ℕ) (a : OmegaOne) : Prop :=
  ∃ l : OmegaOne, IsSuccLimit l ∧ a = succ^[k] l

/-- Kulesza's set `Z ⊆ ω₁^ω`: the first coordinate is not a limit; at most one coordinate `k` is
a limit `α`, and then `a (k+1) = α + k` and `a (k+2+i) ∈ L + k` for all `i`. -/
def kSet : Set (ℕ → OmegaOne) :=
  {a | ¬ IsSuccLimit (a 0) ∧ ∀ k, IsSuccLimit (a k) →
      (∀ j, IsSuccLimit (a j) → j = k) ∧ a (k + 1) = succ^[k] (a k) ∧
        ∀ i, LimPlus k (a (k + 2 + i))}

/-- Kulesza's space, with the subspace topology of the product `ω₁^ω`. -/
def KuleszaSpace : Type := ↥kSet

instance : TopologicalSpace KuleszaSpace := inferInstanceAs (TopologicalSpace ↥kSet)

instance : T2Space KuleszaSpace := inferInstanceAs (T2Space ↥kSet)

/-! ### Countable ordinals -/

/-- Closing off with interleaving: for any `F : ω₁ → ω₁` and unbounded sets `A`, `B` there is a
limit `μ` closed under `F` such that both sets have points in every interval `(β, μ)`. -/
theorem exists_isSuccLimit_closed_interleave (F : OmegaOne → OmegaOne) {A B : Set OmegaOne}
    (hA : ¬ BddAbove A) (hB : ¬ BddAbove B) :
    ∃ μ, IsSuccLimit μ ∧ (∀ β < μ, F β < μ) ∧
      ∀ β < μ, (∃ a ∈ A, β < a ∧ a < μ) ∧ ∃ b ∈ B, β < b ∧ b < μ := by
  rw [not_bddAbove_iff] at hA hB
  choose fA hfA using hA
  choose fB hfB using hB
  have hG : ∀ y : OmegaOne, ∃ b, y < b ∧ ∀ β ≤ y, F β < b := fun y ↦ by
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
      (((OmegaOne.countable_Iic y).image F).insert y)
    exact ⟨succ b, (hb (mem_insert _ _)).trans_lt (lt_succ b),
      fun β hβ ↦ (hb (mem_insert_of_mem _ (mem_image_of_mem F hβ))).trans_lt (lt_succ b)⟩
  choose G hGy hGF using hG
  let t : ℕ → OmegaOne := fun n ↦ Nat.rec ⊥ (fun _ y ↦ fB (fA (G y))) n
  have ht : ∀ n, t (n + 1) = fB (fA (G (t n))) := fun _ ↦ rfl
  have hlt : ∀ n, t n < fA (G (t n)) ∧ fA (G (t n)) < t (n + 1) := fun n ↦
    ⟨(hGy _).trans (hfA _).2, (ht n).symm ▸ (hfB _).2⟩
  have hmono : StrictMono t := strictMono_nat_of_lt_succ fun n ↦ (hlt n).1.trans (hlt n).2
  have hbdd : BddAbove (range t) := OmegaOne.bddAbove_of_countable (countable_range t)
  set μ := ⨆ n, t n
  have hle : ∀ n, t n ≤ μ := le_ciSup hbdd
  have hlt' : ∀ n, t n < μ := fun n ↦ (hmono n.lt_succ_self).trans_le (hle (n + 1))
  have hex : ∀ β < μ, ∃ n, β < t n := fun β hβ ↦ exists_lt_of_lt_ciSup hβ
  refine ⟨μ, ⟨not_isMin_of_lt (hlt' 0), isSuccPrelimit_iff_succ_lt.2 fun a ha ↦ ?_⟩,
    fun β hβ ↦ ?_, fun β hβ ↦ ?_⟩
  · obtain ⟨n, hn⟩ := hex a ha
    exact (succ_le_of_lt hn).trans_lt (hlt' n)
  · obtain ⟨n, hn⟩ := hex β hβ
    exact ((hGF _ β hn.le).trans ((hfA _).2.trans (hlt n).2)).trans (hlt' (n + 1))
  · obtain ⟨n, hn⟩ := hex β hβ
    refine ⟨⟨fA (G (t n)), (hfA _).1, hn.trans (hlt n).1, (hlt n).2.trans (hlt' (n + 1))⟩,
      t (n + 1), ?_, hn.trans (hmono n.lt_succ_self), hlt' (n + 1)⟩
    rw [ht]
    exact (hfB _).1

/-- Closing off: for any `F : ω₁ → ω₁` there are limits `μ` above any given `γ` with
`F β < μ` for all `β < μ`. -/
theorem exists_isSuccLimit_closed (F : OmegaOne → OmegaOne) (γ : OmegaOne) :
    ∃ μ, γ < μ ∧ IsSuccLimit μ ∧ ∀ β < μ, F β < μ := by
  have h : ¬ BddAbove (Ioi γ) := not_bddAbove_Ioi γ
  obtain ⟨μ, hμ, hF, hI⟩ := exists_isSuccLimit_closed_interleave F h h
  obtain ⟨⟨a, ha, -, haμ⟩, -⟩ := hI ⊥ (bot_lt_iff_ne_bot.2 fun h ↦ hμ.not_isMin (h ▸ isMin_bot))
  exact ⟨μ, (mem_Ioi.1 ha).trans haμ, hμ, hF⟩

/-- `L + k` is unbounded. -/
theorem exists_limPlus_gt (k : ℕ) (γ : OmegaOne) : ∃ a, LimPlus k a ∧ γ < a := by
  obtain ⟨μ, hγ, hμ, -⟩ := exists_isSuccLimit_closed id γ
  exact ⟨_, ⟨μ, hμ, rfl⟩, hγ.trans_le (le_succ_iterate k μ)⟩

/-- A successor iterate `succ^[k + 1] a` is never a limit. -/
theorem not_isSuccLimit_succ_iterate (k : ℕ) (a : OmegaOne) : ¬ IsSuccLimit (succ^[k + 1] a) := by
  rw [Function.iterate_succ_apply']
  exact not_isSuccLimit_succ _

/-- For `k ≥ 1`, the points of `L + k` are not limits. -/
theorem not_isSuccLimit_of_limPlus {k : ℕ} (hk : 1 ≤ k) {a : OmegaOne} (h : LimPlus k a) :
    ¬ IsSuccLimit a := by
  obtain ⟨l, -, rfl⟩ := h
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hk
  exact not_isSuccLimit_succ_iterate k l

/-- The sets `L + k` are pairwise disjoint. -/
theorem limPlus_injective {k k' : ℕ} {a : OmegaOne} (h : LimPlus k a) (h' : LimPlus k' a) :
    k = k' := by
  have key : ∀ {k k' : ℕ} {a : OmegaOne}, LimPlus k a → LimPlus k' a → k ≤ k' → k = k' := by
    intro k k' a ⟨l, hl, hla⟩ ⟨l', hl', hla'⟩ hkk'
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hkk'
    rw [hla, Function.iterate_add_apply] at hla'
    have hinj : Function.Injective (succ^[k] : OmegaOne → OmegaOne) :=
      succ_injective.iterate k
    have := hinj hla'
    rcases d with - | d
    · rfl
    · exact absurd (this ▸ hl) (not_isSuccLimit_succ_iterate d l')
  rcases le_total k k' with hkk' | hkk'
  · exact key h h' hkk'
  · exact (key h' h hkk').symm

/-! ### Ladders and basic neighbourhoods -/

/-- A fixed ladder: for a limit `α`, strictly increasing and cofinal in `α`. (Its values at
non-limits are irrelevant.) -/
noncomputable def ladder (α : OmegaOne) : ℕ → OmegaOne
  | 0 => ⊥
  | m + 1 => succ (max (ladder α m) (OmegaOne.enumIio α m))

/-- Ladders are strictly increasing. -/
theorem ladder_strictMono (α : OmegaOne) : StrictMono (ladder α) :=
  strictMono_nat_of_lt_succ fun _ ↦ (le_max_left _ _).trans_lt (lt_succ _)

/-- The ladder of a limit `α` lies below `α`. -/
theorem ladder_lt {α : OmegaOne} (hα : IsSuccLimit α) (m : ℕ) : ladder α m < α := by
  have hbot : ⊥ < α := bot_lt_iff_ne_bot.2 fun h ↦ hα.not_isMin (h ▸ isMin_bot)
  induction m with
  | zero => exact hbot
  | succ m ih =>
    exact hα.succ_lt (max_lt ih (OmegaOne.enumIio_lt ⟨⊥, hbot⟩ m))

/-- The ladder of `α` is cofinal in `α` (in particular when `α` is a limit). -/
theorem exists_lt_ladder {α γ : OmegaOne} (hγ : γ < α) :
    ∃ m, γ < ladder α m := by
  obtain ⟨j, hj⟩ := OmegaOne.exists_enumIio_eq hγ
  exact ⟨j + 1, hj ▸ (le_max_right _ _).trans_lt (lt_succ _)⟩

/-- The basic neighbourhood `N_m(z)`: agree with `z` below `m`, except that at a limit
coordinate `α = z i` the value may lie anywhere in `(ladder α m, α]`. -/
def nbhd (m : ℕ) (z : KuleszaSpace) : Set KuleszaSpace :=
  {w | ∀ i < m, (IsSuccLimit (z.val i) → ladder (z.val i) m < w.val i ∧ w.val i ≤ z.val i) ∧
    (¬ IsSuccLimit (z.val i) → w.val i = z.val i)}

/-- A point lies in its basic neighbourhoods. -/
theorem mem_nbhd_self (m : ℕ) (z : KuleszaSpace) : z ∈ nbhd m z :=
  fun _ _ ↦ ⟨fun h ↦ ⟨ladder_lt h m, le_rfl⟩, fun _ ↦ rfl⟩

/-- The basic neighbourhoods of a point decrease. -/
theorem nbhd_antitone (z : KuleszaSpace) : Antitone (nbhd · z) := by
  intro m m' hmm' w hw i hi
  obtain ⟨h1, h2⟩ := hw i (hi.trans_le hmm')
  exact ⟨fun h ↦ ⟨((ladder_strictMono _).monotone hmm').trans_lt (h1 h).1, (h1 h).2⟩, h2⟩

open Classical in
/-- The set of values allowed at coordinate `i` in `nbhd m z`: the interval
`(ladder (z i) m, z i]` when `z i` is a limit, and `{z i}` otherwise. -/
noncomputable def nbhdCoord (m : ℕ) (z : KuleszaSpace) (i : ℕ) : Set OmegaOne :=
  if IsSuccLimit (z.val i) then Ioc (ladder (z.val i) m) (z.val i) else {z.val i}

/-- Membership in `nbhd m z`, coordinatewise. -/
theorem mem_nbhd_iff {m : ℕ} {z w : KuleszaSpace} :
    w ∈ nbhd m z ↔ ∀ i < m, w.val i ∈ nbhdCoord m z i := by
  refine forall₂_congr fun i _ ↦ ?_
  by_cases h : IsSuccLimit (z.val i) <;> simp [nbhdCoord, h]

/-- `nbhd m z` is the intersection of finitely many coordinate preimages. -/
theorem nbhd_eq_biInter (m : ℕ) (z : KuleszaSpace) :
    nbhd m z = ⋂ i ∈ Finset.range m, (fun w : KuleszaSpace ↦ w.val i) ⁻¹' nbhdCoord m z i := by
  ext w
  simp [mem_nbhd_iff]

/-- A half-open interval `(a, b]` of `ω₁` is clopen. -/
theorem OmegaOne.isClopen_Ioc (a b : OmegaOne) : IsClopen (Ioc a b) := by
  refine ⟨?_, SuccOrder.isOpen_Ioc⟩
  rw [← Ioi_inter_Iic, ← Ici_succ]
  exact isClosed_Ici.inter isClosed_Iic

/-- The allowed values at each coordinate form a clopen set. -/
theorem isClopen_nbhdCoord (m : ℕ) (z : KuleszaSpace) (i : ℕ) : IsClopen (nbhdCoord m z i) := by
  unfold nbhdCoord
  split_ifs with h
  · exact OmegaOne.isClopen_Ioc _ _
  · exact ⟨isClosed_singleton, SuccOrder.isOpen_singleton_of_not_isSuccLimit h⟩

/-- The coordinate maps of `KuleszaSpace` are continuous. -/
@[fun_prop]
theorem continuous_coord (i : ℕ) : Continuous fun w : KuleszaSpace ↦ w.val i :=
  (continuous_apply i).comp continuous_subtypeVal

/-- The basic neighbourhoods are clopen. -/
theorem isClopen_nbhd (m : ℕ) (z : KuleszaSpace) : IsClopen (nbhd m z) := by
  rw [nbhd_eq_biInter]
  exact isClopen_biInter_finset fun i _ ↦
    (isClopen_nbhdCoord m z i).preimage (continuous_coord i)

/-- Every neighbourhood of `z i` contains the allowed values `nbhdCoord m z i` for all large
`m`. -/
theorem exists_nbhdCoord_subset {z : KuleszaSpace} {i : ℕ} {s : Set OmegaOne}
    (hs : s ∈ 𝓝 (z.val i)) : ∃ M, ∀ m ≥ M, nbhdCoord m z i ⊆ s := by
  unfold nbhdCoord
  by_cases h : IsSuccLimit (z.val i)
  · obtain ⟨l, hl, hls⟩ := exists_Ioc_subset_of_mem_nhds hs ⟨ladder _ 0, ladder_lt h 0⟩
    obtain ⟨M, hM⟩ := exists_lt_ladder hl
    refine ⟨M, fun m hm ↦ ?_⟩
    simp only [h, ↓reduceIte]
    exact (Ioc_subset_Ioc_left (hM.trans_le ((ladder_strictMono _).monotone hm)).le).trans hls
  · exact ⟨0, fun m _ ↦ by simpa [h] using mem_of_mem_nhds hs⟩

/-- The basic neighbourhoods form a neighbourhood base. -/
theorem nhds_hasBasis_nbhd (z : KuleszaSpace) : (𝓝 z).HasBasis (fun _ => True) (nbhd · z) := by
  refine ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨m, _, hm⟩ ↦
    mem_of_superset ((isClopen_nbhd m z).isOpen.mem_nhds (mem_nbhd_self m z)) hm⟩⟩
  obtain ⟨u, hu, hut⟩ := (mem_nhds_subtype kSet z t).1 ht
  rw [nhds_pi, Filter.mem_pi'] at hu
  obtain ⟨I, s, hs, hIu⟩ := hu
  choose M hM using fun i ↦ exists_nbhdCoord_subset (z := z) (i := i) (hs i)
  refine ⟨I.sup fun i ↦ max (i + 1) (M i), trivial, fun w hw ↦ hut (hIu fun i hi ↦ ?_)⟩
  have hle : max (i + 1) (M i) ≤ I.sup fun i ↦ max (i + 1) (M i) :=
    Finset.le_sup (f := fun i ↦ max (i + 1) (M i)) hi
  exact hM i _ ((le_max_right _ _).trans hle)
    (mem_nbhd_iff.1 hw i ((le_max_left _ _).trans hle))

end TopologyByExample.OpenProblems.Solutions.Kulesza

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.Kulesza.Metrizable
section _Consolidated_002

/-!
# Kulesza's space is metrizable and zero-dimensional

The basic neighbourhoods `nbhd m z` are clopen and form a base, so Kulesza's space is
zero-dimensional. The sets `V_m = ⋃_z N_m(z) × N_m(z)` form a basis of a uniformity inducing the
topology: the key point is the pairwise star refinement `V_{m+1} ○ V_{m+1} ⊆ V_m`, which uses
exactly the two coding conditions of the space (the code `a (k+1) = α + k` of a limit coordinate
and the `L + k` tails). A countably generated uniformity on a Hausdorff space is metrizable.

## Main results

* `metrizableSpace`: Kulesza's space is metrizable.
* `zeroDimensionalSpace`: Kulesza's space has a clopen base.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Order Uniformity

namespace TopologyByExample.OpenProblems.Solutions.Kulesza

open TopologyByExample

/-! ### Elementary facts about basic neighbourhoods -/

/-- Membership in `nbhd n z` depends only on the first `n` coordinates of the point. -/
theorem mem_nbhd_of_eq {n : ℕ} {z v w : KuleszaSpace} (hv : v ∈ nbhd n z)
    (h : ∀ i < n, w.val i = v.val i) : w ∈ nbhd n z := by
  intro i hi
  rw [h i hi]
  exact hv i hi

/-- `nbhd n z` depends only on the first `n` coordinates of the centre. -/
theorem nbhd_congr {n : ℕ} {z z' : KuleszaSpace} (h : ∀ i < n, z.val i = z'.val i) :
    nbhd n z = nbhd n z' := by
  ext w
  constructor <;> intro hw i hi
  · rw [← h i hi]
    exact hw i hi
  · rw [h i hi]
    exact hw i hi

/-- At a non-limit coordinate below `n`, the points of `nbhd n z` agree with `z`. -/
theorem eq_of_mem_nbhd {n : ℕ} {z v : KuleszaSpace} (hv : v ∈ nbhd n z) {i : ℕ} (hi : i < n)
    (hz : ¬ IsSuccLimit (z.val i)) : v.val i = z.val i :=
  (hv i hi).2 hz

/-- A limit coordinate of a point of Kulesza's space is positive. -/
theorem pos_of_isSuccLimit (z : KuleszaSpace) {k : ℕ} (hk : IsSuccLimit (z.val k)) : 0 < k := by
  rcases k with - | k
  · exact absurd hk z.property.1
  · exact k.succ_pos

/-- The code coordinate after a limit coordinate `k` lies in `L + k`. -/
theorem limPlus_code (z : KuleszaSpace) {k : ℕ} (hk : IsSuccLimit (z.val k)) :
    LimPlus k (z.val (k + 1)) :=
  ⟨z.val k, hk, (z.property.2 k hk).2.1⟩

/-- The code coordinate after a limit coordinate is not a limit. -/
theorem not_isSuccLimit_code (z : KuleszaSpace) {k : ℕ} (hk : IsSuccLimit (z.val k)) :
    ¬ IsSuccLimit (z.val (k + 1)) :=
  not_isSuccLimit_of_limPlus (pos_of_isSuccLimit z hk) (limPlus_code z hk)

/-! ### Pairwise star refinement -/

/-- If `z₂` has no limit coordinate below `m` and `N_{m+1}(z₁)`, `N_{m+1}(z₂)` meet, then
`N_{m+1}(z₂) ⊆ N_m(z₁)`. -/
theorem nbhd_succ_subset_of_forall_not_isSuccLimit {m : ℕ} {z₁ z₂ w : KuleszaSpace}
    (hw₁ : w ∈ nbhd (m + 1) z₁) (hw₂ : w ∈ nbhd (m + 1) z₂)
    (h₂ : ∀ i < m, ¬ IsSuccLimit (z₂.val i)) : nbhd (m + 1) z₂ ⊆ nbhd m z₁ := by
  intro v hv
  refine mem_nbhd_of_eq (nbhd_antitone z₁ m.le_succ hw₁) fun i hi ↦ ?_
  rw [eq_of_mem_nbhd hv (by omega) (h₂ i hi), eq_of_mem_nbhd hw₂ (by omega) (h₂ i hi)]

/-- Two points whose neighbourhoods `N_{m+1}` meet cannot have limit coordinates `k₁ < k₂ < m`:
the coordinate `k₂ + 1` would lie in both `L + k₁` and `L + k₂`. -/
theorem not_lt_of_isSuccLimit {m : ℕ} {z₁ z₂ w : KuleszaSpace}
    (hw₁ : w ∈ nbhd (m + 1) z₁) (hw₂ : w ∈ nbhd (m + 1) z₂) {k₁ k₂ : ℕ} (hk : k₁ < k₂)
    (hk₂ : k₂ < m) (h₁ : IsSuccLimit (z₁.val k₁)) (h₂ : IsSuccLimit (z₂.val k₂)) : False := by
  have e₂ : w.val (k₂ + 1) = z₂.val (k₂ + 1) :=
    eq_of_mem_nbhd hw₂ (by omega) (not_isSuccLimit_code z₂ h₂)
  obtain ⟨d, hd⟩ : ∃ d, k₂ + 1 = k₁ + 2 + d := ⟨k₂ - k₁ - 1, by omega⟩
  have hL₁ : LimPlus k₁ (z₁.val (k₂ + 1)) := by
    rw [hd]
    exact (z₁.property.2 k₁ h₁).2.2 d
  have e₁ : w.val (k₂ + 1) = z₁.val (k₂ + 1) :=
    eq_of_mem_nbhd hw₁ (by omega) (not_isSuccLimit_of_limPlus (pos_of_isSuccLimit z₁ h₁) hL₁)
  have hL₂ := limPlus_code z₂ h₂
  rw [← e₂, e₁] at hL₂
  have := limPlus_injective hL₁ hL₂
  omega

/-- If both centres have a limit coordinate below `m` and `N_{m+1}(z₁)`, `N_{m+1}(z₂)` meet, the
two neighbourhoods are equal. -/
theorem nbhd_succ_eq_of_isSuccLimit {m : ℕ} {z₁ z₂ w : KuleszaSpace}
    (hw₁ : w ∈ nbhd (m + 1) z₁) (hw₂ : w ∈ nbhd (m + 1) z₂) {k₁ k₂ : ℕ} (hk₁ : k₁ < m)
    (hk₂ : k₂ < m) (h₁ : IsSuccLimit (z₁.val k₁)) (h₂ : IsSuccLimit (z₂.val k₂)) :
    nbhd (m + 1) z₁ = nbhd (m + 1) z₂ := by
  obtain rfl : k₁ = k₂ := by
    rcases lt_trichotomy k₁ k₂ with hk | hk | hk
    · exact (not_lt_of_isSuccLimit hw₁ hw₂ hk hk₂ h₁ h₂).elim
    · exact hk
    · exact (not_lt_of_isSuccLimit hw₂ hw₁ hk hk₁ h₂ h₁).elim
  have hα : z₁.val k₁ = z₂.val k₁ := by
    have e := (eq_of_mem_nbhd hw₁ (by omega) (not_isSuccLimit_code z₁ h₁)).symm.trans
      (eq_of_mem_nbhd hw₂ (by omega) (not_isSuccLimit_code z₂ h₂))
    rw [(z₁.property.2 k₁ h₁).2.1, (z₂.property.2 k₁ h₂).2.1] at e
    exact succ_injective.iterate k₁ e
  refine nbhd_congr fun i hi ↦ ?_
  by_cases hik : i = k₁
  · exact hik ▸ hα
  have n₁ : ¬ IsSuccLimit (z₁.val i) := fun h ↦ hik ((z₁.property.2 k₁ h₁).1 i h)
  have n₂ : ¬ IsSuccLimit (z₂.val i) := fun h ↦ hik ((z₂.property.2 k₁ h₂).1 i h)
  exact (eq_of_mem_nbhd hw₁ hi n₁).symm.trans (eq_of_mem_nbhd hw₂ hi n₂)

/-- Pairwise star refinement (the key combinatorial lemma; uses `a (k+1) = α + k` and the
`L + k` tails). -/
theorem nbhd_union_subset {m : ℕ} {z₁ z₂ : KuleszaSpace}
    (h : (nbhd (m + 1) z₁ ∩ nbhd (m + 1) z₂).Nonempty) :
    ∃ z₃ : KuleszaSpace, nbhd (m + 1) z₁ ∪ nbhd (m + 1) z₂ ⊆ nbhd m z₃ := by
  obtain ⟨w, hw₁, hw₂⟩ := h
  by_cases h₂ : ∀ i < m, ¬ IsSuccLimit (z₂.val i)
  · exact ⟨z₁, union_subset (nbhd_antitone z₁ m.le_succ)
      (nbhd_succ_subset_of_forall_not_isSuccLimit hw₁ hw₂ h₂)⟩
  by_cases h₁ : ∀ i < m, ¬ IsSuccLimit (z₁.val i)
  · exact ⟨z₂, union_subset (nbhd_succ_subset_of_forall_not_isSuccLimit hw₂ hw₁ h₁)
      (nbhd_antitone z₂ m.le_succ)⟩
  push Not at h₁ h₂
  obtain ⟨k₁, hk₁, l₁⟩ := h₁
  obtain ⟨k₂, hk₂, l₂⟩ := h₂
  refine ⟨z₁, ?_⟩
  rw [← nbhd_succ_eq_of_isSuccLimit hw₁ hw₂ hk₁ hk₂ l₁ l₂, union_self]
  exact nbhd_antitone z₁ m.le_succ

/-! ### Small stars -/

/-- Small stars: the union of the `N_{m'}(z')` containing `z` shrinks into `N_m(z)`. -/
theorem exists_star_subset (z : KuleszaSpace) (m : ℕ) :
    ∃ m', ∀ z' : KuleszaSpace, z ∈ nbhd m' z' → nbhd m' z' ⊆ nbhd m z := by
  by_cases hlim : ∃ k, IsSuccLimit (z.val k)
  · -- `z` has a limit coordinate `k`: a neighbourhood `N_{m'}(z')` containing `z` is `N_{m'}(z)`.
    obtain ⟨k, hk⟩ := hlim
    refine ⟨max m (k + 2), fun z' hz ↦ ?_⟩
    rw [nbhd_congr (z := z') (z' := z) fun i hi ↦ ?_]
    · exact nbhd_antitone z (le_max_left _ _)
    by_cases hi' : IsSuccLimit (z'.val i)
    · have hk' : IsSuccLimit (z'.val k) := by
        by_contra hn
        exact hn (eq_of_mem_nbhd hz (by omega) hn ▸ hk)
      obtain rfl : i = k := (z'.property.2 i hi').1 k hk' |>.symm
      have e : z.val (i + 1) = z'.val (i + 1) :=
        eq_of_mem_nbhd hz (by omega) (not_isSuccLimit_code z' hk')
      rw [(z.property.2 i hk).2.1, (z'.property.2 i hk').2.1] at e
      exact (succ_injective.iterate i e).symm
    · exact (eq_of_mem_nbhd hz hi hi').symm
  · -- `z` has no limit coordinate: for large `m'`, no `z'` with `z ∈ N_{m'}(z')` has a limit
    -- coordinate below `m`, by the code coordinate and the cofinality of the ladders.
    push Not at hlim
    let P : ℕ → ℕ → Prop := fun k M ↦ ∀ γ, IsSuccLimit γ → z.val (k + 1) = succ^[k] γ →
      z.val k < γ → z.val k < ladder γ M
    have hP : ∀ k, ∃ M, P k M := by
      intro k
      by_cases hex : ∃ γ, IsSuccLimit γ ∧ z.val (k + 1) = succ^[k] γ ∧ z.val k < γ
      · obtain ⟨γ, -, hc, hlt⟩ := hex
        obtain ⟨M, hM⟩ := exists_lt_ladder hlt
        refine ⟨M, fun γ' _ hc' _ ↦ ?_⟩
        obtain rfl : γ' = γ := succ_injective.iterate k (hc'.symm.trans hc)
        exact hM
      · exact ⟨0, fun γ hγ hc hlt ↦ absurd ⟨γ, hγ, hc, hlt⟩ hex⟩
    have hev : ∀ᶠ M in atTop, m + 1 ≤ M ∧ ∀ k ∈ Finset.range m, P k M := by
      refine (eventually_ge_atTop (m + 1)).and ((eventually_all_finset _).2 fun k _ ↦ ?_)
      obtain ⟨M, hM⟩ := hP k
      filter_upwards [eventually_ge_atTop M] with M' hM' γ hγ hc hlt
      exact (hM γ hγ hc hlt).trans_le ((ladder_strictMono γ).monotone hM')
    obtain ⟨M, hmM, hM⟩ := hev.exists
    refine ⟨M, fun z' hz ↦ ?_⟩
    have hnl : ∀ i < m, ¬ IsSuccLimit (z'.val i) := by
      intro i hi hl
      have hc : z.val (i + 1) = succ^[i] (z'.val i) := by
        rw [eq_of_mem_nbhd hz (by omega) (not_isSuccLimit_code z' hl)]
        exact (z'.property.2 i hl).2.1
      obtain ⟨h1, h2⟩ := (hz i (by omega)).1 hl
      have hlt : z.val i < z'.val i := lt_of_le_of_ne h2 fun e ↦ hlim i (e ▸ hl)
      exact lt_asymm h1 (hM i (Finset.mem_range.2 hi) _ hl hc hlt)
    intro v hv i hi
    refine ⟨fun h ↦ absurd h (hlim i), fun _ ↦ ?_⟩
    rw [eq_of_mem_nbhd hv (by omega) (hnl i hi), ← eq_of_mem_nbhd hz (by omega) (hnl i hi)]

/-! ### The uniformity -/

/-- The entourages `V_m = ⋃_z N_m(z) × N_m(z)`. -/
def entourage (m : ℕ) : Set (KuleszaSpace × KuleszaSpace) :=
  {p | ∃ z, p.1 ∈ nbhd m z ∧ p.2 ∈ nbhd m z}

/-- The entourages decrease. -/
theorem entourage_antitone : Antitone entourage := fun _ _ h _ ⟨z, h₁, h₂⟩ ↦
  ⟨z, nbhd_antitone z h h₁, nbhd_antitone z h h₂⟩

/-- The entourages form a basis of the filter they generate. -/
theorem hasBasis_entourage :
    (⨅ m, 𝓟 (entourage m)).HasBasis (fun _ ↦ True) entourage :=
  hasBasis_iInf_principal entourage_antitone.directed_ge

/-- The uniform structure generated by the entourages `V_m`. -/
noncomputable def uniformCore : UniformSpace.Core KuleszaSpace :=
  UniformSpace.Core.mk' (⨅ m, 𝓟 (entourage m))
    (fun r hr x ↦ by
      obtain ⟨m, -, hm⟩ := hasBasis_entourage.mem_iff.1 hr
      exact hm ⟨x, mem_nbhd_self m x, mem_nbhd_self m x⟩)
    (fun r hr ↦ by
      obtain ⟨m, -, hm⟩ := hasBasis_entourage.mem_iff.1 hr
      exact hasBasis_entourage.mem_iff.2 ⟨m, trivial, fun _ ⟨z, h₁, h₂⟩ ↦ hm ⟨z, h₂, h₁⟩⟩)
    (fun r hr ↦ by
      obtain ⟨m, -, hm⟩ := hasBasis_entourage.mem_iff.1 hr
      refine ⟨entourage (m + 1), hasBasis_entourage.mem_of_mem trivial, ?_⟩
      rintro ⟨x, y⟩ ⟨u, ⟨z₁, hx, hu⟩, ⟨z₂, hu', hy⟩⟩
      obtain ⟨z₃, hz₃⟩ := nbhd_union_subset ⟨u, hu, hu'⟩
      exact hm ⟨z₃, hz₃ (Or.inl hx), hz₃ (Or.inr hy)⟩)

/-- The entourages induce the topology of Kulesza's space. -/
theorem nhds_eq_comap_entourage (x : KuleszaSpace) :
    𝓝 x = comap (Prod.mk x) (⨅ m, 𝓟 (entourage m)) := by
  refine (nhds_hasBasis_nbhd x).ext (hasBasis_entourage.comap _) (fun m _ ↦ ?_) (fun m _ ↦ ?_)
  · obtain ⟨m', hm'⟩ := exists_star_subset x m
    exact ⟨m', trivial, fun y ⟨z, h₁, h₂⟩ ↦ hm' z h₁ h₂⟩
  · exact ⟨m, trivial, fun y hy ↦ ⟨x, mem_nbhd_self m x, hy⟩⟩

/-- The uniform structure on Kulesza's space generated by the entourages `V_m`, with the given
topology. -/
@[instance_reducible]
noncomputable def uniformSpace : UniformSpace KuleszaSpace :=
  .ofCoreEq uniformCore inferInstance <| TopologicalSpace.ext_nhds fun x ↦ by
    rw [uniformCore.nhds_toTopologicalSpace]
    exact nhds_eq_comap_entourage x

/-- Kulesza's space is metrizable. -/
theorem metrizableSpace : TopologicalSpace.MetrizableSpace KuleszaSpace := by
  let := uniformSpace
  have : IsCountablyGenerated (𝓤 KuleszaSpace) := hasBasis_entourage.isCountablyGenerated
  exact UniformSpace.metrizableSpace

/-- Kulesza's space is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace KuleszaSpace :=
  .of_hasBasis fun x ↦ ⟨ℕ, fun _ ↦ True, (nbhd · x), fun m _ ↦ isClopen_nbhd m x,
    nhds_hasBasis_nbhd x⟩

end TopologyByExample.OpenProblems.Solutions.Kulesza

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.Kulesza.NotClopenSeparated
section _Consolidated_003

/-!
# Kulesza's space is not strongly zero-dimensional

The closed sets `A = {a : a 0 = 0, a 1 limit}` and `B = {a : a 0 = 0, a 1 non-limit, a 2 limit}`
of Kulesza's space are disjoint, and no clopen set separates them. The proof is a game-like
argument with regulators: a finite list `x` of non-limits is `P`-regular if some regulator
`f : List ω₁ → ω₁` forces every continuation `x ++ c` that obeys `f` (each move a non-limit above
the bound `f` assigns to the earlier moves) into `P`.

* An open set containing a point with no limit coordinate makes some prefix of it regular.
* A regular prefix of a closed set `P` forces a limit point `x ++ [α, α + n] ++ t` into `P`.
* For clopen `C`, if every one-step extension of `x` is regular for `C` or for `Cᶜ`, so is `x`; by
  a branch argument every nonempty prefix is regular for `C` or for `Cᶜ`.

Applied to `[0]`, the two cases put a point of `B` in `C` or a point of `A` in `Cᶜ`.

## Main results

* `not_clopenSeparated`: Kulesza's space is not `ClopenSeparated`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Order

namespace TopologyByExample.OpenProblems.Solutions.Kulesza

open TopologyByExample

/-! ### Finite prefixes and points -/

/-- The point `x ++ c` of `ω₁^ω`. -/
abbrev pt (x : List OmegaOne) (c : ℕ → OmegaOne) : ℕ → OmegaOne := Stream'.appendStream' x c

/-- The list of the first `n` terms of a sequence. -/
def pre (c : ℕ → OmegaOne) (n : ℕ) : List OmegaOne := List.ofFn fun j : Fin n => c j

/-- The first `|x|` coordinates of `x ++ c` are those of `x`. -/
theorem pt_lt {x : List OmegaOne} {c : ℕ → OmegaOne} {i : ℕ} (h : i < x.length) :
    pt x c i = x[i] := by
  induction x generalizing i with
  | nil => simp at h
  | cons a x ih =>
    cases i with
    | zero => rfl
    | succ i => exact ih (by simpa using h)

/-- The coordinates of `x ++ c` from `|x|` on are those of `c`. -/
theorem pt_add (x : List OmegaOne) (c : ℕ → OmegaOne) (i : ℕ) : pt x c (x.length + i) = c i := by
  induction x with
  | nil => simp only [List.length_nil, Nat.zero_add]; rfl
  | cons a x ih =>
    rw [List.length_cons, Nat.add_right_comm]
    exact ih

/-- Appending lists, then a sequence. -/
theorem pt_append (x y : List OmegaOne) (c : ℕ → OmegaOne) : pt (x ++ y) c = pt x (pt y c) :=
  Stream'.append_append_stream x y c

/-- A sequence is its first term followed by the rest. -/
theorem pt_head_tail (c : ℕ → OmegaOne) : pt [c 0] (fun i => c (i + 1)) = c :=
  funext fun i => by cases i <;> rfl

/-- A property of every entry of `x` and every term of `c` holds at every coordinate of
`x ++ c`. -/
theorem pt_forall (p : OmegaOne → Prop) {x : List OmegaOne} (hx : ∀ y ∈ x, p y)
    {c : ℕ → OmegaOne} (hc : ∀ j, p (c j)) (i : ℕ) : p (pt x c i) := by
  rcases lt_or_ge i x.length with h | h
  · rw [pt_lt h]
    exact hx _ (List.getElem_mem h)
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le h
    rw [pt_add]
    exact hc j

/-- The prefix `pre c n` has length `n`. -/
@[simp] theorem length_pre (c : ℕ → OmegaOne) (n : ℕ) : (pre c n).length = n :=
  List.length_ofFn

/-- The entries of `pre c n` are the terms of `c`. -/
@[simp] theorem getElem_pre (c : ℕ → OmegaOne) (n i : ℕ) (h : i < (pre c n).length) :
    (pre c n)[i] = c i := by
  simp [pre]

/-- The empty prefix. -/
@[simp] theorem pre_zero (c : ℕ → OmegaOne) : pre c 0 = [] := List.ofFn_zero

/-- The prefix of length `n + 1` extends that of length `n` by `c n`. -/
theorem pre_succ (c : ℕ → OmegaOne) (n : ℕ) : pre c (n + 1) = pre c n ++ [c n] := by
  simp only [pre]
  rw [List.ofFn_succ', List.concat_eq_append]
  rfl

/-- Prefixes of sequences that agree below `n`. -/
theorem pre_congr {c d : ℕ → OmegaOne} {n : ℕ} (h : ∀ i < n, c i = d i) : pre c n = pre d n :=
  congrArg List.ofFn (funext fun j => h j j.isLt)

/-- The prefix of length `|x| + j` of `x ++ c` is `x` followed by `pre c j`. -/
theorem pre_pt (x : List OmegaOne) (c : ℕ → OmegaOne) (j : ℕ) :
    pre (pt x c) (x.length + j) = x ++ pre c j := by
  induction j with
  | zero =>
    simp only [Nat.add_zero, pre_zero, List.append_nil]
    exact List.ext_getElem (by simp) fun i h1 h2 => by rw [getElem_pre, pt_lt h2]
  | succ j ih => rw [← Nat.add_assoc, pre_succ, ih, pt_add, pre_succ, List.append_assoc]

/-- The prefix of length `i + 1` of `a :: d`. -/
theorem pre_pt_cons (a : OmegaOne) (d : ℕ → OmegaOne) (i : ℕ) :
    pre (pt [a] d) (i + 1) = a :: pre d i := by
  rw [Nat.add_comm]
  exact pre_pt [a] d i

/-- Recursion on the finite history: a sequence each of whose terms is a given function of the
earlier ones. -/
theorem exists_seq_eq_next (G : List OmegaOne → OmegaOne) :
    ∃ c : ℕ → OmegaOne, ∀ j, c j = G (pre c j) := by
  let L : ℕ → List OmegaOne := fun n => Nat.rec [] (fun _ l => l ++ [G l]) n
  have h : ∀ j, pre (fun j => G (L j)) j = L j := by
    intro j
    induction j with
    | zero => exact pre_zero _
    | succ j ih => rw [pre_succ, ih]
  exact ⟨fun j => G (L j), fun j => by rw [h]⟩

/-! ### Membership in Kulesza's set -/

/-- A list of non-limits followed by a sequence of non-limits is a point of Kulesza's set. -/
theorem pt_mem_kSet {x : List OmegaOne} (hxs : ∀ y ∈ x, ¬ IsSuccLimit y)
    {c : ℕ → OmegaOne} (hc : ∀ i, ¬ IsSuccLimit (c i)) : pt x c ∈ kSet := by
  have h := pt_forall _ hxs hc
  exact ⟨h 0, fun k hk => absurd hk (h k)⟩

/-- The limit point `x ++ [α, α + n] ++ t`, `n = |x|`. -/
theorem limitPt_mem_kSet {x : List OmegaOne} (hx : x ≠ []) (hxs : ∀ y ∈ x, ¬ IsSuccLimit y)
    {α : OmegaOne} (hα : IsSuccLimit α) {t : ℕ → OmegaOne} (ht : ∀ j, LimPlus x.length (t j)) :
    pt (x ++ [α, succ^[x.length] α]) t ∈ kSet := by
  have hn : 0 < x.length := List.length_pos_iff.2 hx
  have hγ : ¬ IsSuccLimit (succ^[x.length] α) := not_isSuccLimit_of_limPlus hn ⟨α, hα, rfl⟩
  rw [pt_append]
  have hpn : pt x (pt [α, succ^[x.length] α] t) x.length = α := pt_add x _ 0
  have hpn1 : pt x (pt [α, succ^[x.length] α] t) (x.length + 1) = succ^[x.length] α :=
    pt_add x _ 1
  have htail : ∀ i, pt x (pt [α, succ^[x.length] α] t) (x.length + 2 + i) = t i := fun i => by
    rw [Nat.add_assoc, pt_add]
    exact pt_add [α, succ^[x.length] α] t i
  have hlt : ∀ i (h : i < x.length), pt x (pt [α, succ^[x.length] α] t) i = x[i] :=
    fun i h => pt_lt h
  have key : ∀ j, IsSuccLimit (pt x (pt [α, succ^[x.length] α] t) j) → j = x.length := by
    intro j hj
    rcases lt_trichotomy j x.length with h | h | h
    · rw [hlt j h] at hj
      exact absurd hj (hxs _ (List.getElem_mem h))
    · exact h
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt h
      rcases k with _ | k
      · rw [hpn1] at hj
        exact absurd hj hγ
      · rw [show x.length + (k + 1) + 1 = x.length + 2 + k by omega, htail] at hj
        exact absurd hj (not_isSuccLimit_of_limPlus hn (ht k))
  refine ⟨fun h0 => absurd (key 0 h0) hn.ne, fun k hk => ?_⟩
  obtain rfl := key k hk
  exact ⟨key, by rw [hpn1, hpn], fun i => by rw [htail]; exact ht i⟩

/-! ### Regulators -/

/-- Player II's moves obey the regulator `f`: each is a non-limit above the bound `f` assigns
to the moves so far. -/
def Obeys (f : List OmegaOne → OmegaOne) (c : ℕ → OmegaOne) : Prop :=
  ∀ i, ¬ IsSuccLimit (c i) ∧ f (pre c i) < c i

/-- The regulator `f` forces every obedient continuation of `x` into `P`. -/
def RegBy (P : Set KuleszaSpace) (x : List OmegaOne) (f : List OmegaOne → OmegaOne) : Prop :=
  ∀ c, Obeys f c → ∀ w : KuleszaSpace, w.val = pt x c → w ∈ P

/-- `x` is `P`-regular: some regulator forces every obedient continuation of `x` into `P`. -/
def Reg (P : Set KuleszaSpace) (x : List OmegaOne) : Prop :=
  ∃ f : List OmegaOne → OmegaOne, RegBy P x f

/-- `a :: d` obeys `f` iff `a` is an obedient first move and `d` obeys the shifted regulator. -/
theorem obeys_cons_iff {f : List OmegaOne → OmegaOne} {a : OmegaOne} {d : ℕ → OmegaOne} :
    Obeys f (pt [a] d) ↔ (¬ IsSuccLimit a ∧ f [] < a) ∧ Obeys (fun l => f (a :: l)) d := by
  constructor
  · intro h
    refine ⟨?_, fun i => ?_⟩
    · have := h 0
      rw [pre_zero] at this
      exact this
    · have := h (i + 1)
      rw [pre_pt_cons] at this
      exact this
  · rintro ⟨h0, h⟩ i
    cases i with
    | zero => rw [pre_zero]; exact h0
    | succ i => rw [pre_pt_cons]; exact h i

/-- (R0) An open set containing a point with no limit coordinate makes every long enough prefix
of the point regular. -/
theorem reg_of_isOpen {P : Set KuleszaSpace} (hP : IsOpen P) {b : KuleszaSpace}
    (hb : ∀ i, ¬ IsSuccLimit (b.val i)) (hbP : b ∈ P) :
    ∃ n₀, ∀ n ≥ n₀, Reg P (pre b.val n) := by
  obtain ⟨M, -, hM⟩ := (nhds_hasBasis_nbhd b).mem_iff.1 (hP.mem_nhds hbP)
  refine ⟨M, fun n hn => ⟨fun _ => ⊥, fun c _ w hw => hM fun i hi =>
    ⟨fun h => absurd h (hb i), fun _ => ?_⟩⟩⟩
  rw [hw, pt_lt (by rw [length_pre]; omega), getElem_pre]

/-- (R0') Shifting a regulator: one obedient move keeps a prefix regular. -/
theorem reg_cons {P : Set KuleszaSpace} {x : List OmegaOne} {f : List OmegaOne → OmegaOne}
    (hf : RegBy P x f) {β : OmegaOne} (hβ : ¬ IsSuccLimit β) (hβf : f [] < β) :
    Reg P (x ++ [β]) :=
  ⟨fun l => f (β :: l), fun c hc w hw =>
    hf (pt [β] c) (obeys_cons_iff.2 ⟨⟨hβ, hβf⟩, hc⟩) w (by rw [hw, pt_append])⟩

/-! ### Limit points -/

/-- A tail in `(L + n)^ω` growing past the bounds `B (t|j) β` for all `β < α`. -/
theorem exists_tail (n : ℕ) (α : OmegaOne) (B : List OmegaOne → OmegaOne → OmegaOne) :
    ∃ t : ℕ → OmegaOne, ∀ j, LimPlus n (t j) ∧ ∀ β < α, B (pre t j) β < t j := by
  have : ∀ l, ∃ a, LimPlus n a ∧ ∀ β < α, B l β < a := by
    intro l
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable ((OmegaOne.countable_Iio α).image (B l))
    obtain ⟨a, ha, hba⟩ := exists_limPlus_gt n b
    exact ⟨a, ha, fun β hβ => (hb (mem_image_of_mem _ hβ)).trans_lt hba⟩
  choose G hG using this
  obtain ⟨t, ht⟩ := exists_seq_eq_next G
  exact ⟨t, fun j => by rw [ht j]; exact hG _⟩

/-- The core of (R1) and Lemma B: replacing the limit `α` of the limit point by a non-limit
`β ∈ (ladder α M, α]`, and continuing along the tail below `M` and then obediently, gives a
point of the basic neighbourhood `N_M` of the limit point. -/
theorem exists_near {x : List OmegaOne} (hx : x ≠ []) (hxs : ∀ y ∈ x, ¬ IsSuccLimit y)
    {α : OmegaOne} (hα : IsSuccLimit α) {t : ℕ → OmegaOne} (ht : ∀ j, LimPlus x.length (t j))
    (M : ℕ) {β : OmegaOne} (hβ : ¬ IsSuccLimit β) (hβM : ladder α M < β) (hβα : β ≤ α)
    {g : List OmegaOne → OmegaOne} (hg : ∀ j, g (pre t j) < t j) :
    ∃ d, Obeys g d ∧ ∃ h : pt (x ++ [β, succ^[x.length] α]) d ∈ kSet,
      (⟨_, h⟩ : KuleszaSpace) ∈ nbhd M ⟨_, limitPt_mem_kSet hx hxs hα ht⟩ := by
  have hn : 0 < x.length := List.length_pos_iff.2 hx
  have hγ : ¬ IsSuccLimit (succ^[x.length] α) := not_isSuccLimit_of_limPlus hn ⟨α, hα, rfl⟩
  have htn : ∀ j, ¬ IsSuccLimit (t j) := fun j => not_isSuccLimit_of_limPlus hn (ht j)
  obtain ⟨d, hd⟩ := exists_seq_eq_next fun l => if l.length < M then t l.length else succ (g l)
  have hd' : ∀ j, d j = if j < M then t j else succ (g (pre d j)) := fun j => by
    rw [hd j, length_pre]
  have hagree : ∀ j < M, d j = t j := fun j hj => by simp [hd', hj]
  have hobeys : Obeys g d := fun j => by
    by_cases hj : j < M
    · rw [hagree j hj, pre_congr fun i hi => hagree i (hi.trans hj)]
      exact ⟨htn j, hg j⟩
    · simp only [hd' j, hj, ↓reduceIte]
      exact ⟨not_isSuccLimit_succ _, lt_succ _⟩
  have hxs' : ∀ y ∈ x ++ [β, succ^[x.length] α], ¬ IsSuccLimit y := by
    intro y hy
    simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hy
    rcases hy with hy | rfl | rfl
    exacts [hxs y hy, hβ, hγ]
  refine ⟨d, hobeys, pt_mem_kSet hxs' fun j => (hobeys j).1, ?_⟩
  have key : ∀ i < M, i ≠ x.length →
      pt (x ++ [β, succ^[x.length] α]) d i = pt (x ++ [α, succ^[x.length] α]) t i := by
    intro i hi hin
    rw [pt_append, pt_append]
    rcases lt_or_ge i x.length with h | h
    · rw [pt_lt h, pt_lt h]
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
      rw [pt_add, pt_add]
      rcases k with _ | _ | k
      · exact absurd rfl hin
      · rfl
      · exact hagree k (by omega)
  have hwn : pt (x ++ [β, succ^[x.length] α]) d x.length = β := by
    rw [pt_append]; exact pt_add x _ 0
  have hpn : pt (x ++ [α, succ^[x.length] α]) t x.length = α := by
    rw [pt_append]; exact pt_add x _ 0
  intro i hi
  dsimp only
  by_cases hin : i = x.length
  · rw [hin, hwn, hpn]
    exact ⟨fun _ => ⟨hβM, hβα⟩, fun h => absurd hα h⟩
  · rw [key i hi hin]
    exact ⟨fun h => ⟨ladder_lt h M, le_rfl⟩, fun _ => rfl⟩

/-- (R1) A regular prefix forces a limit point into a closed set. -/
theorem exists_limitPt_mem {P : Set KuleszaSpace} (hP : IsClosed P) {x : List OmegaOne}
    (hx : x ≠ []) (hxs : ∀ y ∈ x, ¬ IsSuccLimit y) (hreg : Reg P x) :
    ∃ (α : OmegaOne) (t : ℕ → OmegaOne) (hα : IsSuccLimit α)
      (ht : ∀ j, LimPlus x.length (t j)),
      (⟨_, limitPt_mem_kSet hx hxs hα ht⟩ : KuleszaSpace) ∈ P := by
  obtain ⟨f, hf⟩ := hreg
  have hn : 0 < x.length := List.length_pos_iff.2 hx
  obtain ⟨α, hfα, hα, hαF⟩ := exists_isSuccLimit_closed (fun β => f [β]) (f [])
  have hγ : ¬ IsSuccLimit (succ^[x.length] α) := not_isSuccLimit_of_limPlus hn ⟨α, hα, rfl⟩
  obtain ⟨t, ht⟩ := exists_tail x.length α fun l β => f (β :: succ^[x.length] α :: l)
  refine ⟨α, t, hα, fun j => (ht j).1, ?_⟩
  refine hP.closure_subset ((mem_closure_iff_nhds_basis (nhds_hasBasis_nbhd _)).2 fun M _ => ?_)
  have hβα : succ (max (ladder α M) (f [])) < α := hα.succ_lt (max_lt (ladder_lt hα M) hfα)
  obtain ⟨d, hd, hw, hwM⟩ := exists_near hx hxs hα (fun j => (ht j).1) M
    (not_isSuccLimit_succ _) ((le_max_left _ _).trans_lt (lt_succ _)) hβα.le
    (g := fun l => f (succ (max (ladder α M) (f [])) :: succ^[x.length] α :: l))
    (fun j => (ht j).2 _ hβα)
  have hob : Obeys f (pt [succ (max (ladder α M) (f []))] (pt [succ^[x.length] α] d)) :=
    obeys_cons_iff.2 ⟨⟨not_isSuccLimit_succ _, (le_max_right _ _).trans_lt (lt_succ _)⟩,
      obeys_cons_iff.2 ⟨⟨hγ, (hαF _ hβα).trans_le (le_succ_iterate _ _)⟩, hd⟩⟩
  exact ⟨_, hf _ hob _ (pt_append _ _ _), hwM⟩

/-! ### Lemma B and the branch argument -/

/-- (Lemma B) If every one-step extension is regular for `C` or for `Cᶜ`, so is `x`. -/
theorem reg_of_forall_reg_append {C : Set KuleszaSpace} (hC : IsClopen C) {x : List OmegaOne}
    (hx : x ≠ []) (hxs : ∀ y ∈ x, ¬ IsSuccLimit y)
    (h : ∀ β, ¬ IsSuccLimit β → Reg C (x ++ [β]) ∨ Reg Cᶜ (x ++ [β])) :
    Reg C x ∨ Reg Cᶜ x := by
  have hf : ∀ β, ∃ f, ¬ IsSuccLimit β → (Reg C (x ++ [β]) → RegBy C (x ++ [β]) f) ∧
      (¬ Reg C (x ++ [β]) → RegBy Cᶜ (x ++ [β]) f) := by
    intro β
    by_cases hR : Reg C (x ++ [β])
    · obtain ⟨f, hf⟩ := hR
      exact ⟨f, fun _ => ⟨fun _ => hf, fun h' => absurd ⟨f, hf⟩ h'⟩⟩
    · by_cases hβ : IsSuccLimit β
      · exact ⟨fun _ => ⊥, fun h' => absurd hβ h'⟩
      · obtain ⟨f, hf⟩ := (h β hβ).resolve_left hR
        exact ⟨f, fun _ => ⟨fun h' => absurd h' hR, fun _ => hf⟩⟩
  choose f hf using hf
  -- Gluing: if one side wins for every move above `γ`, that side wins at `x`.
  have glue : ∀ (Q : Set KuleszaSpace) (γ : OmegaOne),
      (∀ β, γ < β → ¬ IsSuccLimit β → RegBy Q (x ++ [β]) (f β)) → Reg Q x := by
    intro Q γ hQ
    refine ⟨fun l => l.casesOn γ fun β l => f β l, fun c hc w hw => ?_⟩
    rw [← pt_head_tail c] at hc hw
    obtain ⟨⟨h0, h0'⟩, htail⟩ := obeys_cons_iff.1 hc
    exact hQ (c 0) h0' h0 _ htail w (hw.trans (pt_append _ _ _).symm)
  by_cases hA : ∃ γ, ∀ β, γ < β → ¬ IsSuccLimit β → Reg C (x ++ [β])
  · obtain ⟨γ, hγ⟩ := hA
    exact Or.inl (glue C γ fun β hβ hβl => (hf β hβl).1 (hγ β hβ hβl))
  by_cases hB : ∃ γ, ∀ β, γ < β → ¬ IsSuccLimit β → ¬ Reg C (x ++ [β])
  · obtain ⟨γ, hγ⟩ := hB
    exact Or.inr (glue Cᶜ γ fun β hβ hβl => (hf β hβl).2 (hγ β hβ hβl))
  exfalso
  push Not at hA hB
  have hU₁ : ¬ BddAbove {β | ¬ IsSuccLimit β ∧ Reg C (x ++ [β])} := by
    rw [not_bddAbove_iff]
    intro γ
    obtain ⟨β, h1, h2, h3⟩ := hB γ
    exact ⟨β, ⟨h2, h3⟩, h1⟩
  have hU₂ : ¬ BddAbove {β | ¬ IsSuccLimit β ∧ ¬ Reg C (x ++ [β])} := by
    rw [not_bddAbove_iff]
    intro γ
    obtain ⟨β, h1, h2, h3⟩ := hA γ
    exact ⟨β, ⟨h2, h3⟩, h1⟩
  obtain ⟨α, hα, hαF, hαI⟩ := exists_isSuccLimit_closed_interleave (fun β => f β []) hU₁ hU₂
  have hn : 0 < x.length := List.length_pos_iff.2 hx
  have hγ : ¬ IsSuccLimit (succ^[x.length] α) := not_isSuccLimit_of_limPlus hn ⟨α, hα, rfl⟩
  obtain ⟨t, ht⟩ := exists_tail x.length α fun l β => f β (succ^[x.length] α :: l)
  let p : KuleszaSpace := ⟨_, limitPt_mem_kSet hx hxs hα fun j => (ht j).1⟩
  have near : ∀ M β, ¬ IsSuccLimit β → ladder α M < β → β < α →
      ∃ w ∈ nbhd M p, (Reg C (x ++ [β]) → w ∈ C) ∧ (¬ Reg C (x ++ [β]) → w ∈ Cᶜ) := by
    intro M β hβ hβM hβα
    obtain ⟨d, hd, hw, hwM⟩ := exists_near hx hxs hα (fun j => (ht j).1) M hβ hβM hβα.le
      (g := fun l => f β (succ^[x.length] α :: l)) (fun j => (ht j).2 β hβα)
    have hob : Obeys (f β) (pt [succ^[x.length] α] d) :=
      obeys_cons_iff.2 ⟨⟨hγ, (hαF β hβα).trans_le (le_succ_iterate _ _)⟩, hd⟩
    have hval : pt (x ++ [β, succ^[x.length] α]) d =
        pt (x ++ [β]) (pt [succ^[x.length] α] d) := by
      rw [pt_append, pt_append]
      rfl
    exact ⟨_, hwM, fun hR => (hf β hβ).1 hR _ hob _ hval,
      fun hR => (hf β hβ).2 hR _ hob _ hval⟩
  by_cases hpC : p ∈ C
  · obtain ⟨M, -, hM⟩ := (nhds_hasBasis_nbhd p).mem_iff.1 (hC.isOpen.mem_nhds hpC)
    obtain ⟨-, β, ⟨hβ, hR⟩, hβM, hβα⟩ := hαI (ladder α M) (ladder_lt hα M)
    obtain ⟨w, hwM, -, hw⟩ := near M β hβ hβM hβα
    exact hw hR (hM hwM)
  · obtain ⟨M, -, hM⟩ :=
      (nhds_hasBasis_nbhd p).mem_iff.1 (hC.isClosed.isOpen_compl.mem_nhds hpC)
    obtain ⟨⟨β, ⟨hβ, hR⟩, hβM, hβα⟩, -⟩ := hαI (ladder α M) (ladder_lt hα M)
    obtain ⟨w, hwM, hw, -⟩ := near M β hβ hβM hβα
    exact hM hwM (hw hR)

/-- Every nonempty non-limit prefix is regular for `C` or `Cᶜ` (branch argument). -/
theorem reg_or_reg_compl {C : Set KuleszaSpace} (hC : IsClopen C) {x : List OmegaOne}
    (hx : x ≠ []) (hxs : ∀ y ∈ x, ¬ IsSuccLimit y) : Reg C x ∨ Reg Cᶜ x := by
  by_contra hbad
  let Bad : List OmegaOne → Prop :=
    fun y => y ≠ [] ∧ (∀ z ∈ y, ¬ IsSuccLimit z) ∧ ¬ (Reg C y ∨ Reg Cᶜ y)
  have hnext : ∀ y, ∃ β, ¬ IsSuccLimit β ∧ (Bad y → Bad (y ++ [β])) := by
    intro y
    by_cases hy : Bad y
    · obtain ⟨hy1, hy2, hy3⟩ := hy
      have : ¬ ∀ β, ¬ IsSuccLimit β → Reg C (y ++ [β]) ∨ Reg Cᶜ (y ++ [β]) := fun h =>
        hy3 (reg_of_forall_reg_append hC hy1 hy2 h)
      push Not at this
      obtain ⟨β, hβ, h1, h2⟩ := this
      refine ⟨β, hβ, fun _ => ⟨by simp, fun z hz => ?_, ?_⟩⟩
      · rcases List.mem_append.1 hz with hz | hz
        · exact hy2 z hz
        · rw [List.mem_singleton.1 hz]
          exact hβ
      · rintro (h | h)
        exacts [h1 h, h2 h]
    · exact ⟨succ ⊥, not_isSuccLimit_succ _, fun h => absurd h hy⟩
  choose nx hnx using hnext
  obtain ⟨c, hc⟩ := exists_seq_eq_next fun l => nx (x ++ l)
  replace hc : ∀ j, c j = nx (x ++ pre c j) := hc
  have hcl : ∀ j, ¬ IsSuccLimit (c j) := fun j => by rw [hc j]; exact (hnx _).1
  have hbadj : ∀ j, Bad (x ++ pre c j) := by
    intro j
    induction j with
    | zero => rw [pre_zero, List.append_nil]; exact ⟨hx, hxs, hbad⟩
    | succ j ih =>
      rw [pre_succ, ← List.append_assoc, hc j]
      exact (hnx _).2 ih
  let b : KuleszaSpace := ⟨pt x c, pt_mem_kSet hxs hcl⟩
  have hb : ∀ i, ¬ IsSuccLimit (b.val i) := pt_forall _ hxs hcl
  by_cases hbC : b ∈ C
  · obtain ⟨n₀, hn₀⟩ := reg_of_isOpen hC.isOpen hb hbC
    have := hn₀ (x.length + n₀) (Nat.le_add_left _ _)
    change Reg C (pre (pt x c) (x.length + n₀)) at this
    rw [pre_pt] at this
    exact (hbadj n₀).2.2 (Or.inl this)
  · obtain ⟨n₀, hn₀⟩ := reg_of_isOpen hC.isClosed.isOpen_compl hb hbC
    have := hn₀ (x.length + n₀) (Nat.le_add_left _ _)
    change Reg Cᶜ (pre (pt x c) (x.length + n₀)) at this
    rw [pre_pt] at this
    exact (hbadj n₀).2.2 (Or.inr this)

/-- The closed set `A`: first coordinate `0`, second coordinate a limit. -/
def setA : Set KuleszaSpace := {a | a.val 0 = ⊥ ∧ IsSuccLimit (a.val 1)}

/-- The closed set `B`: first coordinate `0`, second a non-limit, third a limit. -/
def setB : Set KuleszaSpace :=
  {a | a.val 0 = ⊥ ∧ ¬ IsSuccLimit (a.val 1) ∧ IsSuccLimit (a.val 2)}

/-- `A` is closed. -/
theorem isClosed_setA : IsClosed setA := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro b hb
  rw [(nhds_hasBasis_nbhd b).mem_iff]
  refine ⟨2, trivial, fun w hw hwA => hb ?_⟩
  have e0 : w.val 0 = b.val 0 := (hw 0 (by norm_num)).2 b.property.1
  by_cases h1 : IsSuccLimit (b.val 1)
  · exact ⟨e0.symm.trans hwA.1, h1⟩
  · exact absurd (((hw 1 (by norm_num)).2 h1) ▸ hwA.2) h1

/-- `B` is closed. -/
theorem isClosed_setB : IsClosed setB := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro b hb
  rw [(nhds_hasBasis_nbhd b).mem_iff]
  refine ⟨3, trivial, fun w hw hwB => hb ?_⟩
  have e0 : w.val 0 = b.val 0 := (hw 0 (by norm_num)).2 b.property.1
  by_cases h2 : IsSuccLimit (b.val 2)
  · by_cases h1 : IsSuccLimit (b.val 1)
    · have h21 : b.val 2 = succ^[0 + 1] (b.val 1) := (b.property.2 1 h1).2.1
      rw [h21] at h2
      exact absurd h2 (not_isSuccLimit_succ_iterate 0 _)
    · exact ⟨e0.symm.trans hwB.1, h1, h2⟩
  · exact absurd (((hw 2 (by norm_num)).2 h2) ▸ hwB.2.2) h2

/-- `A` and `B` are disjoint. -/
theorem disjoint_setA_setB : Disjoint setA setB :=
  Set.disjoint_left.2 fun _ ha hb => hb.2.1 ha.2

/-- No clopen set separates `A` from `B`. -/
theorem not_exists_isClopen_separating :
    ¬ ∃ C : Set KuleszaSpace, IsClopen C ∧ setA ⊆ C ∧ Disjoint C setB := by
  rintro ⟨C, hC, hAC, hCB⟩
  have h0 : ∀ y ∈ [(⊥ : OmegaOne)], ¬ IsSuccLimit y := by simp [not_isSuccLimit_bot]
  rcases reg_or_reg_compl hC (List.cons_ne_nil _ _) h0 with ⟨f, hf⟩ | hreg
  · have hs : ¬ IsSuccLimit (succ (f [])) := not_isSuccLimit_succ _
    have hxs : ∀ y ∈ [⊥] ++ [succ (f [])], ¬ IsSuccLimit y := by
      simp [not_isSuccLimit_bot, hs]
    obtain ⟨α, t, hα, ht, hp⟩ :=
      exists_limitPt_mem hC.isClosed (by simp) hxs (reg_cons hf hs (lt_succ _))
    exact Set.disjoint_left.1 hCB hp ⟨rfl, hs, hα⟩
  · obtain ⟨α, t, hα, ht, hp⟩ :=
      exists_limitPt_mem hC.isOpen.isClosed_compl (List.cons_ne_nil _ _) h0 hreg
    exact hp (hAC ⟨rfl, hα⟩)

/-- Kulesza's space is not `ClopenSeparated`. -/
theorem not_clopenSeparated : ¬ ClopenSeparated KuleszaSpace := fun h =>
  not_exists_isClopen_separating (h _ _ isClosed_setA isClosed_setB disjoint_setA_setB)

end TopologyByExample.OpenProblems.Solutions.Kulesza

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.Kulesza.Orderable
section _Consolidated_004

/-!
# Herrlich's lemma: linearly ordered spaces with a clopen base

A linearly ordered topological space with a clopen base separates every two disjoint closed sets
`A`, `B` by a clopen set. For each component `K` of `Bᶜ` (a maximal order-convex subset) meeting
`A`, the clopen cuts below and above `A ∩ K` give a clopen `J(K)` with `A ∩ K ⊆ J(K) ⊆ K`; the
union of the `J(K)` is the separating clopen set.

## Main results

* `clopenSeparated_of_orderTopology`: a linearly ordered space with a clopen base is
  `ClopenSeparated`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Order Interval

namespace TopologyByExample.OpenProblems.Solutions.Kulesza

variable {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]

/-- The order-connected components of an open set are open. -/
theorem isOpen_ordConnectedComponent {U : Set X} (hU : IsOpen U) (x : X) :
    IsOpen (ordConnectedComponent U x) := by
  refine isOpen_iff_mem_nhds.2 fun y hy => ?_
  rw [ordConnectedComponent_eq (mem_ordConnectedComponent.1 hy)]
  exact ordConnectedComponent_mem_nhds.2 (hU.mem_nhds (ordConnectedComponent_subset hy))

/-- The closure of an order-connected component of an open set `U` adds only points outside
`U`. -/
theorem closure_ordConnectedComponent_subset {U : Set X} (hU : IsOpen U) (x : X) :
    closure (ordConnectedComponent U x) ⊆ ordConnectedComponent U x ∪ Uᶜ := by
  intro y hy
  by_cases hyU : y ∈ U
  · left
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff_nhds.1 hy _
      ((isOpen_ordConnectedComponent hU y).mem_nhds (self_mem_ordConnectedComponent.2 hyU))
    exact mem_ordConnectedComponent_trans hz2 (mem_ordConnectedComponent_comm.1 hz1)
  · exact Or.inr hyU

/-- Lower cut: if every point of a closed set `F` has a clopen neighbourhood inside `K`, some
clopen set contains every strict lower bound of `K` and misses `F`. -/
theorem exists_isClopen_lowerCut {F K : Set X} (hF : IsClosed F)
    (hV : ∀ x ∈ F, ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ V ⊆ K) :
    ∃ D : Set X, IsClopen D ∧ (∀ y, (∀ k ∈ K, y < k) → y ∈ D) ∧ Disjoint D F := by
  by_cases hmin : ∃ a ∈ F, ∀ b ∈ F, a ≤ b
  · obtain ⟨a, haF, ha⟩ := hmin
    obtain ⟨V, hVc, haV, hVK⟩ := hV a haF
    refine ⟨Iic a \ V, ⟨isClosed_Iic.sdiff hVc.isOpen, ?_⟩, ?_, ?_⟩
    · have : Iic a \ V = Iio a \ V := by
        ext y
        simp only [Set.mem_sdiff, mem_Iic, mem_Iio]
        constructor
        · rintro ⟨h1, h2⟩
          exact ⟨lt_of_le_of_ne h1 (by rintro rfl; exact h2 haV), h2⟩
        · rintro ⟨h1, h2⟩
          exact ⟨h1.le, h2⟩
      rw [this]
      exact isOpen_Iio.sdiff hVc.isClosed
    · intro y hy
      exact ⟨(hy a (hVK haV)).le, fun hyV => (hy y (hVK hyV)).false⟩
    · rw [Set.disjoint_left]
      rintro y ⟨hya, hyV⟩ hyF
      exact hyV (le_antisymm hya (ha y hyF) ▸ haV)
  · push Not at hmin
    refine ⟨{y | ∀ a ∈ F, y < a}, ⟨?_, ?_⟩, ?_, ?_⟩
    · have : {y | ∀ a ∈ F, y < a} = ⋂ a ∈ F, Iic a := by
        ext y
        simp only [mem_ofPred_eq, mem_iInter, mem_Iic]
        refine ⟨fun h a ha => (h a ha).le, fun h a ha => ?_⟩
        obtain ⟨b, hbF, hba⟩ := hmin a ha
        exact lt_of_le_of_lt (h b hbF) hba
      rw [this]
      exact isClosed_biInter fun a _ => isClosed_Iic
    · refine isOpen_iff_mem_nhds.2 fun y hy => ?_
      have hyF : y ∉ F := fun h => (hy y h).false
      refine mem_of_superset
        (ordConnectedComponent_mem_nhds.2 (hF.isOpen_compl.mem_nhds hyF)) ?_
      intro z hz a ha
      rcases le_or_gt z y with h | h
      · exact h.trans_lt (hy a ha)
      · by_contra hza
        push Not at hza
        exact mem_ordConnectedComponent.1 hz (Icc_subset_uIcc ⟨(hy a ha).le, hza⟩) ha
    · intro y hy a ha
      obtain ⟨V, -, haV, hVK⟩ := hV a ha
      exact hy a (hVK haV)
    · rw [Set.disjoint_left]
      intro y hy hyF
      exact (hy y hyF).false

/-- Upper cut, the order dual of `exists_isClopen_lowerCut`. -/
theorem exists_isClopen_upperCut {F K : Set X} (hF : IsClosed F)
    (hV : ∀ x ∈ F, ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ V ⊆ K) :
    ∃ E : Set X, IsClopen E ∧ (∀ y, (∀ k ∈ K, k < y) → y ∈ E) ∧ Disjoint E F :=
  exists_isClopen_lowerCut (X := Xᵒᵈ) (F := OrderDual.ofDual ⁻¹' F)
    (K := OrderDual.ofDual ⁻¹' K) hF hV

/-- A closed set inside an open order-connected set `K` of a linearly ordered space with a
clopen base lies in a clopen subset of `K`. -/
theorem exists_isClopen_between_of_ordConnected [ZeroDimensionalSpace X] {F K : Set X}
    (hF : IsClosed F) (hK : IsOpen K) (hKc : K.OrdConnected) (hFK : F ⊆ K) :
    ∃ J : Set X, IsClopen J ∧ F ⊆ J ∧ J ⊆ K := by
  have hV : ∀ x ∈ F, ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ V ⊆ K := fun x hx => by
    obtain ⟨V, hV, hxV, hVK⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open (hFK hx) hK
    exact ⟨V, hV, hxV, hVK⟩
  obtain ⟨D, hD, hD1, hD2⟩ := exists_isClopen_lowerCut hF hV
  obtain ⟨E, hE, hE1, hE2⟩ := exists_isClopen_upperCut hF hV
  refine ⟨(D ∪ E)ᶜ, (hD.union hE).compl, fun y hy hyDE => ?_, fun y hy => ?_⟩
  · rcases hyDE with h | h
    · exact Set.disjoint_left.1 hD2 h hy
    · exact Set.disjoint_left.1 hE2 h hy
  · by_contra hyK
    by_cases h : ∀ k ∈ K, y < k
    · exact hy (Or.inl (hD1 y h))
    · push Not at h
      obtain ⟨k₁, hk₁, hk₁y⟩ := h
      refine hy (Or.inr (hE1 y fun k hk => ?_))
      by_contra hky
      push Not at hky
      exact hyK (hKc.out hk₁ hk ⟨hk₁y, hky⟩)

/-- A clopen set between `A ∩ K` and `K`, for the component `K` of `Bᶜ` through `x ∈ A`. -/
theorem exists_isClopen_between [ZeroDimensionalSpace X] {A B : Set X} (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) {x : X} (_hx : x ∈ A) :
    ∃ J : Set X, IsClopen J ∧ A ∩ ordConnectedComponent Bᶜ x ⊆ J ∧
      J ⊆ ordConnectedComponent Bᶜ x := by
  refine exists_isClopen_between_of_ordConnected ?_
    (isOpen_ordConnectedComponent hB.isOpen_compl x) inferInstance inter_subset_right
  refine closure_subset_iff_isClosed.1 fun y hy => ?_
  have hyA : y ∈ A := closure_minimal inter_subset_left hA hy
  rcases closure_ordConnectedComponent_subset hB.isOpen_compl x
    (closure_mono inter_subset_right hy) with h | h
  · exact ⟨hyA, h⟩
  · exact absurd (not_not.1 h) (Set.disjoint_left.1 hAB hyA)

omit [TopologicalSpace X] [OrderTopology X] in
/-- A pure order lemma for the assembly: two points `z`, `z'` on the same side of `y`, with
points `x`, `x'` such that neither `[z, x]` nor `[z', x']` contains `y`, and neither `[y, z]` nor
`[y, z']` contains `x` or `x'`. -/
private lemma uIcc_aux {x x' y z z' : X} (h₁ : y ∉ [[z, x]]) (h₂ : x ∉ [[y, z]])
    (h₃ : y ∉ [[z', x']]) (h₄ : x' ∉ [[y, z']]) (h₅ : x ∉ [[y, z']]) (h₆ : x' ∉ [[y, z]])
    (hs : z < y ↔ z' < y) (hz : z ≠ y) (hz' : z' ≠ y) : z ∈ [[x', z']] ∨ z' ∈ [[x, z]] := by
  rcases lt_or_gt_of_ne hz with hzy | hzy
  · have hzy' := hs.1 hzy
    have hx : x < z := by
      by_contra hc
      push Not at hc
      rcases le_total x y with h | h
      · exact h₂ (mem_uIcc.2 (Or.inr ⟨hc, h⟩))
      · exact h₁ (mem_uIcc.2 (Or.inl ⟨hzy.le, h⟩))
    have hx' : x' < z' := by
      by_contra hc
      push Not at hc
      rcases le_total x' y with h | h
      · exact h₄ (mem_uIcc.2 (Or.inr ⟨hc, h⟩))
      · exact h₃ (mem_uIcc.2 (Or.inl ⟨hzy'.le, h⟩))
    rcases le_total z z' with hzz | hzz
    · refine Or.inl (mem_uIcc.2 (Or.inl ⟨?_, hzz⟩))
      by_contra hc
      push Not at hc
      exact h₆ (mem_uIcc.2 (Or.inr ⟨hc.le, (hx'.trans hzy').le⟩))
    · refine Or.inr (mem_uIcc.2 (Or.inl ⟨?_, hzz⟩))
      by_contra hc
      push Not at hc
      exact h₅ (mem_uIcc.2 (Or.inr ⟨hc.le, (hx.trans hzy).le⟩))
  · have hzy' : y < z' := lt_of_le_of_ne (not_lt.1 fun h => (hs.2 h).not_gt hzy) hz'.symm
    have hx : z < x := by
      by_contra hc
      push Not at hc
      rcases le_total y x with h | h
      · exact h₂ (mem_uIcc.2 (Or.inl ⟨h, hc⟩))
      · exact h₁ (mem_uIcc.2 (Or.inr ⟨h, hzy.le⟩))
    have hx' : z' < x' := by
      by_contra hc
      push Not at hc
      rcases le_total y x' with h | h
      · exact h₄ (mem_uIcc.2 (Or.inl ⟨h, hc⟩))
      · exact h₃ (mem_uIcc.2 (Or.inr ⟨h, hzy'.le⟩))
    rcases le_total z z' with hzz | hzz
    · refine Or.inr (mem_uIcc.2 (Or.inr ⟨hzz, ?_⟩))
      by_contra hc
      push Not at hc
      exact h₅ (mem_uIcc.2 (Or.inl ⟨(hzy.trans hx).le, hc.le⟩))
    · refine Or.inl (mem_uIcc.2 (Or.inr ⟨hzz, ?_⟩))
      by_contra hc
      push Not at hc
      exact h₆ (mem_uIcc.2 (Or.inl ⟨(hzy'.trans hx').le, hc.le⟩))

/-- **Herrlich's lemma** (for spaces with a clopen base): a linearly ordered topological space
with a clopen base has large inductive dimension zero. -/
theorem clopenSeparated_of_orderTopology [ZeroDimensionalSpace X] : ClopenSeparated X := by
  intro A B hA hB hAB
  classical
  set K : X → Set X := fun x => ordConnectedComponent Bᶜ x with hKdef
  have hKeq : ∀ {y z : X}, z ∈ K y → K z = K y := fun hz =>
    (ordConnectedComponent_eq (mem_ordConnectedComponent.1 hz)).symm
  have hKnhds : ∀ {y : X}, y ∉ B → K y ∈ 𝓝 y := fun hyB =>
    ordConnectedComponent_mem_nhds.2 (hB.isOpen_compl.mem_nhds hyB)
  have hJ : ∀ x : {x // x ∈ A}, ∃ J : Set X, IsClopen J ∧ A ∩ K x ⊆ J ∧ J ⊆ K x :=
    fun x => exists_isClopen_between hA hB hAB x.property
  choose g hg using hJ
  let G : Set X → Set X := fun S => if h : ∃ x : {x // x ∈ A}, K x = S then g h.choose else ∅
  have hG : ∀ y, IsClopen (G (K y)) ∧ G (K y) ⊆ K y ∧ (y ∈ A → y ∈ G (K y)) ∧
      ((G (K y)).Nonempty → ∃ x ∈ A, x ∈ K y) := by
    intro y
    by_cases h : ∃ x : {x // x ∈ A}, K x = K y
    · have hGy : G (K y) = g h.choose := dite_eq_left h
      have hc : K h.choose = K y := h.choose_spec
      obtain ⟨h1, h2, h3⟩ := hg h.choose
      rw [hc] at h2 h3
      rw [hGy]
      refine ⟨h1, h3, fun hyA => h2 ⟨hyA, ?_⟩, fun _ => ⟨h.choose, h.choose.property, ?_⟩⟩
      · exact self_mem_ordConnectedComponent.2 (Set.disjoint_left.1 hAB hyA)
      · have hm : (h.choose : X) ∈ K h.choose :=
          self_mem_ordConnectedComponent.2 (Set.disjoint_left.1 hAB h.choose.property)
        rwa [hc] at hm
    · have hGy : G (K y) = ∅ := dite_eq_right h
      rw [hGy]
      exact ⟨isClopen_empty, empty_subset _, fun hyA => (h ⟨⟨y, hyA⟩, rfl⟩).elim,
        fun hne => absurd hne (by simp)⟩
  set C : Set X := {y | y ∉ B ∧ y ∈ G (K y)} with hCdef
  -- two points of `C` in an order-connected set missing `A`, on the same side of a point of `B`,
  -- lie in the same component of `Bᶜ`
  have hside : ∀ {y z z' : X}, y ∈ B → z ∈ C → z' ∈ C → z ∈ ordConnectedComponent Aᶜ y →
      z' ∈ ordConnectedComponent Aᶜ y → (z < y ↔ z' < y) → K z = K z' := by
    intro y z z' hyB hz hz' hzU hz'U hs
    obtain ⟨x, hxA, hxK⟩ := (hG z).2.2.2 ⟨z, hz.2⟩
    obtain ⟨x', hx'A, hx'K⟩ := (hG z').2.2.2 ⟨z', hz'.2⟩
    have h₁ : y ∉ [[z, x]] := fun h => mem_ordConnectedComponent.1 hxK h hyB
    have h₂ : x ∉ [[y, z]] := fun h => mem_ordConnectedComponent.1 hzU h hxA
    have h₃ : y ∉ [[z', x']] := fun h => mem_ordConnectedComponent.1 hx'K h hyB
    have h₄ : x' ∉ [[y, z']] := fun h => mem_ordConnectedComponent.1 hz'U h hx'A
    have h₅ : x ∉ [[y, z']] := fun h => mem_ordConnectedComponent.1 hz'U h hxA
    have h₆ : x' ∉ [[y, z]] := fun h => mem_ordConnectedComponent.1 hzU h hx'A
    rcases uIcc_aux h₁ h₂ h₃ h₄ h₅ h₆ hs (by rintro rfl; exact hz.1 hyB)
      (by rintro rfl; exact hz'.1 hyB) with h | h
    · have hzK : z ∈ K z' := (inferInstance : (K z').OrdConnected).uIcc_subset hx'K
        (self_mem_ordConnectedComponent.2 hz'.1) h
      exact hKeq hzK
    · have hzK : z' ∈ K z := (inferInstance : (K z).OrdConnected).uIcc_subset hxK
        (self_mem_ordConnectedComponent.2 hz.1) h
      exact (hKeq hzK).symm
  refine ⟨C, ⟨?_, ?_⟩, fun y hyA => ⟨Set.disjoint_left.1 hAB hyA, (hG y).2.2.1 hyA⟩, ?_⟩
  · refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun y hy => ?_)
    by_cases hyB : y ∈ B
    · have hyA : y ∉ A := fun hyA => Set.disjoint_left.1 hAB hyA hyB
      set U := ordConnectedComponent Aᶜ y
      have hU : U ∈ 𝓝 y := ordConnectedComponent_mem_nhds.2 (hA.isOpen_compl.mem_nhds hyA)
      let L : Set X := if h : ∃ z, z ∈ C ∧ z ∈ U ∧ z < y then G (K h.choose) else ∅
      let R : Set X := if h : ∃ z, z ∈ C ∧ z ∈ U ∧ y < z then G (K h.choose) else ∅
      have hL : IsClosed L ∧ y ∉ L ∧ ∀ z, z ∈ C → z ∈ U → z < y → z ∈ L := by
        by_cases h : ∃ z, z ∈ C ∧ z ∈ U ∧ z < y
        · have hL' : L = G (K h.choose) := dite_eq_left h
          obtain ⟨hc1, hc2, hc3⟩ := h.choose_spec
          refine ⟨hL' ▸ (hG _).1.isClosed, fun hyL => ?_, fun z hz hzU hzy => ?_⟩
          · exact ordConnectedComponent_subset ((hG _).2.1 (hL' ▸ hyL)) hyB
          · rw [hL', ← hside hyB hz hc1 hzU hc2 (iff_of_true hzy hc3)]
            exact hz.2
        · have hL' : L = ∅ := dite_eq_right h
          exact ⟨hL' ▸ isClosed_empty, hL' ▸ notMem_empty y,
            fun z hz hzU hzy => (h ⟨z, hz, hzU, hzy⟩).elim⟩
      have hR : IsClosed R ∧ y ∉ R ∧ ∀ z, z ∈ C → z ∈ U → y < z → z ∈ R := by
        by_cases h : ∃ z, z ∈ C ∧ z ∈ U ∧ y < z
        · have hR' : R = G (K h.choose) := dite_eq_left h
          obtain ⟨hc1, hc2, hc3⟩ := h.choose_spec
          refine ⟨hR' ▸ (hG _).1.isClosed, fun hyR => ?_, fun z hz hzU hzy => ?_⟩
          · exact ordConnectedComponent_subset ((hG _).2.1 (hR' ▸ hyR)) hyB
          · rw [hR', ← hside hyB hz hc1 hzU hc2
              (iff_of_false (not_lt.2 hzy.le) (not_lt.2 hc3.le))]
            exact hz.2
        · have hR' : R = ∅ := dite_eq_right h
          exact ⟨hR' ▸ isClosed_empty, hR' ▸ notMem_empty y,
            fun z hz hzU hzy => (h ⟨z, hz, hzU, hzy⟩).elim⟩
      refine mem_of_superset (inter_mem hU ((hL.1.union hR.1).isOpen_compl.mem_nhds ?_)) ?_
      · rintro (h | h)
        · exact hL.2.1 h
        · exact hR.2.1 h
      · rintro z ⟨hzU, hzLR⟩ hz
        rcases lt_trichotomy z y with h | rfl | h
        · exact hzLR (Or.inl (hL.2.2 z hz hzU h))
        · exact hz.1 hyB
        · exact hzLR (Or.inr (hR.2.2 z hz hzU h))
    · have hyG : y ∉ G (K y) := fun h => hy ⟨hyB, h⟩
      refine mem_of_superset (inter_mem (hKnhds hyB)
        ((hG y).1.isClosed.isOpen_compl.mem_nhds hyG)) ?_
      rintro z ⟨hzK, hzG⟩ ⟨-, hz⟩
      rw [hKeq hzK] at hz
      exact hzG hz
  · refine isOpen_iff_mem_nhds.2 fun y hy => ?_
    refine mem_of_superset (inter_mem (hKnhds hy.1) ((hG y).1.isOpen.mem_nhds hy.2)) ?_
    rintro z ⟨hzK, hzG⟩
    exact ⟨ordConnectedComponent_subset hzK, by rw [hKeq hzK]; exact hzG⟩
  · exact Set.disjoint_left.2 fun y hy => hy.1

end TopologyByExample.OpenProblems.Solutions.Kulesza

end

end _Consolidated_004
