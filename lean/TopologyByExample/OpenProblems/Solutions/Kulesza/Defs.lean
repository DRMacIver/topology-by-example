/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.SuccPred
public import TopologyByExample.Spaces.OmegaOne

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
David R. MacIver, who reviews it and is responsible for it.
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
