/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniformMarkers
public import Mathlib.Data.Nat.Pairing
import TopologyByExample.Theorems.PolishBaseEmbedding

/-!
# Attaching the markers

Give each marker a dense injective sequence of ordinary points. Marker
`Nat.pair i k + 1` has its root at the `k`-th such point in marker `i`.
We work in the product of all the marker spaces and include infinite
branches. A coordinate can differ from its root only when all earlier
coordinates agree with its prescribed attachment. This is a closed condition.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.ClopenTree

open Fan

theorem ordinary_dense (m : ℕ) : Dense (ordinary m) := by
  rw [dense_iff_inter_open]
  rintro U hu ⟨x, hx⟩
  rcases cases_piece x with rfl | ⟨⟨n, a⟩, rfl⟩ | h
  · obtain ⟨N, V, hv, hs⟩ := band (hu.mem_nhds hx)
    let y : Sheet := (0, fun _ ↦ false)
    refine ⟨_, hs N le_rfl (item inner 0 y, default) ?_, N, 0, y, default, rfl⟩
    change 1 - height 0 ∈ V
    simpa using mem_of_mem_nhds hv
  · have hc : Continuous fun s : Stack ↦ item (outer m) n (s, a) :=
      (item_cont (outer_cont m) n).comp (continuous_id.prodMk continuous_const)
    obtain ⟨K, V, hv, hs⟩ := band ((hu.preimage hc).mem_nhds
      (show tip inner ∈ _ from hx))
    obtain ⟨y, _, hy⟩ := height_small isClopen_univ (univ_nonempty (α := CompleteErdosSpace)) hv
    let z : Sheet := (y, fun _ ↦ false)
    exact ⟨_, hs K le_rfl z hy, n, K, z, a, rfl⟩
  · exact ⟨x, hx, h⟩

theorem ordinary_infinite (m : ℕ) : (ordinary m).Infinite := by
  let f (j : ℕ) : Piece m :=
    item (outer m) 0 (item inner 0 (0, fun i ↦ decide (i = j)), default)
  have hi : Injective f := by
    intro i j h
    have h' := congrArg Prod.fst ((item_embedding (outer_cont m) 0).injective h)
    have h'' := congrFun (congrArg Prod.snd ((item_embedding inner_cont 0).injective h')) i
    simpa using h''
  exact (infinite_range_of_injective hi).mono (by
    rintro _ ⟨j, rfl⟩
    exact ⟨0, 0, (0, fun i ↦ decide (i = j)), default, rfl⟩)

theorem attachments (m : ℕ) : ∃ a : ℕ → Piece m,
    Injective a ∧ (∀ k, a k ∈ ordinary m) ∧ DenseRange a := by
  obtain ⟨a, ha, ho, hd⟩ := PolishBaseEmbedding.exists_seq_dense
    (ordinary_infinite m) (IsSeparable.of_separableSpace _)
  exact ⟨a, ha, ho, fun x ↦ closure_minimal hd isClosed_closure (ordinary_dense m x)⟩

/-- An injective dense sequence of ordinary attachment points. -/
def att (i : ℕ) := (attachments i).choose

/-- The countable product of all markers. -/
abbrev Box := (i : ℕ) → Piece i

/-- The outer tip of a marker. -/
def origin (i : ℕ) : Piece i := tip (outer i)

theorem att_ne (i k : ℕ) : att i k ≠ origin i := by
  intro h
  have ho : origin i ∈ ordinary i := h ▸ (attachments i).choose_spec.2.1 k
  exact no_test_of_detects (detect_ordinary ho) i (root_carries i)

/-- Coordinates of the attachment at which marker `i` starts. -/
def stem : ℕ → Box
  | 0 => origin
  | n + 1 => update (stem n.unpair.1) n.unpair.1 (att n.unpair.1 n.unpair.2)
termination_by n => n
decreasing_by exact Nat.lt_succ_of_le (Nat.unpair_left_le _)

theorem stem_pair (p k : ℕ) :
    stem (Nat.pair p k + 1) = update (stem p) p (att p k) := by
  rw [stem, Nat.unpair_pair]

/-- A point can enter marker `i` only at this prefix. -/
def Reaches (x : Box) (i : ℕ) := ∀ j < i, x j = stem i j

theorem stem_info {i j : ℕ} (h : stem i j ≠ origin j) :
    (∃ k, Nat.pair j k < i ∧ stem i j = att j k) ∧ Reaches (stem i) j := by
  induction i using Nat.strong_induction_on with
  | ind i ih =>
    cases i with
    | zero => exact (h (by rw [stem])).elim
    | succ n =>
      obtain ⟨p, k, rfl⟩ : ∃ p k, n = Nat.pair p k := ⟨_, _, (Nat.pair_unpair n).symm⟩
      have hp := Nat.lt_succ_of_le (Nat.left_le_pair p k)
      rw [stem_pair] at h ⊢
      by_cases hj : j = p
      · subst j
        exact ⟨⟨k, Nat.lt_succ_self _, update_self _ _ _⟩,
          fun t ht ↦ update_of_ne ht.ne _ _⟩
      rw [update_of_ne hj] at h
      obtain ⟨⟨b, hb, he⟩, hr⟩ := ih p hp h
      have hjp := (Nat.left_le_pair j b).trans_lt hb
      refine ⟨⟨b, hb.trans hp, (update_of_ne hj _ _).trans he⟩, fun t ht ↦ ?_⟩
      exact (update_of_ne (ht.trans hjp).ne _ _).trans (hr t ht)

theorem stem_above {i j : ℕ} (h : i ≤ j) : stem i j = origin j := by
  by_contra hn
  obtain ⟨k, hk, _⟩ := (stem_info hn).1
  exact hk.not_ge (h.trans (Nat.left_le_pair j k))

/-- Among two markers reached by the same point, the earlier coordinate
must be an ordinary attachment. -/
theorem earlier {x : Box} {i j : ℕ} (hi : Reaches x i) (hj : Reaches x j)
    (hij : i < j) : x i ∈ ordinary i := by
  induction j using Nat.strong_induction_on with
  | ind j ih =>
    cases j with
    | zero => omega
    | succ n =>
      obtain ⟨p, k, rfl⟩ : ∃ p k, n = Nat.pair p k := ⟨_, _, (Nat.pair_unpair n).symm⟩
      have hp := Nat.lt_succ_of_le (Nat.left_le_pair p k)
      have he : x p = att p k := by rw [hj p hp, stem_pair, update_self]
      rcases lt_trichotomy i p with h | rfl | h
      · apply ih p hp _ h
        intro t ht
        rw [hj t (ht.trans hp), stem_pair, update_of_ne ht.ne]
      · rw [he]
        exact (attachments i).choose_spec.2.1 k
      · have hpk := (hi p h).symm.trans he
        have hne : stem i p ≠ origin p := fun h ↦ att_ne p k (hpk.symm.trans h)
        obtain ⟨k', hk', he'⟩ := (stem_info hne).1
        have hk : k' = k := (attachments p).choose_spec.1 (he'.symm.trans hpk)
        subst k'
        omega

/-- Coherent points of the product. Each active marker requires its prescribed prefix. -/
def paths : Set Box := ⋂ i, ({x | x i = origin i} ∪ {x | Reaches x i})

/-- The closed subspace of coherent paths. -/
abbrev Tree := ↥paths

theorem paths_closed : IsClosed paths := by
  refine isClosed_iInter fun i ↦ (isClosed_eq (continuous_apply i) continuous_const).union ?_
  simp only [Reaches, ofPred_forall]
  exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply j) continuous_const

instance : PolishSpace Tree := by
  have : PolishSpace Box := {}
  exact paths_closed.polishSpace

/-- The ith marker coordinate of a path. -/
def coord (i : ℕ) (x : Tree) := x.val i

theorem coord_cont (i : ℕ) : Continuous (coord i) :=
  (continuous_apply i).comp continuous_subtypeVal

instance : TotallySeparatedSpace Tree := by
  refine totallySeparatedSpace_iff_exists_isClopen.mpr fun x y h ↦ ?_
  obtain ⟨i, hi⟩ := Function.ne_iff.mp (fun e : x.val = y.val ↦ h (Subtype.ext e))
  obtain ⟨U, hu, hx, hy⟩ := exists_isClopen_of_totally_separated hi
  exact ⟨_, hu.preimage (coord_cont i), hx, hy⟩

theorem reaches_or (x : Tree) (i : ℕ) : coord i x = origin i ∨ Reaches x.val i :=
  mem_iInter.mp x.property i

/-- The attachment point of the ith marker, represented by its stem. -/
def node (i : ℕ) : Tree :=
  ⟨stem i, mem_iInter.mpr fun _ ↦ or_iff_not_imp_left.mpr fun h ↦ (stem_info h).2⟩

/-- Place the entire `i`-th marker in the tree. -/
def place (i : ℕ) (z : Piece i) : Tree := by
  refine ⟨update (stem i) i z, mem_iInter.mpr fun j ↦ ?_⟩
  by_cases h : j = i
  · subst j
    exact Or.inr fun t ht ↦ update_of_ne ht.ne _ _
  by_cases h' : i ≤ j
  · exact Or.inl ((update_of_ne h _ _).trans (stem_above h'))
  apply or_iff_not_imp_left.mpr
  intro he
  have hj : stem i j ≠ origin j := fun hn ↦ he ((update_of_ne h _ _).trans hn)
  exact fun t ht ↦ (update_of_ne (ht.trans (not_le.mp h')).ne _ _).trans
    ((stem_info hj).2 t ht)

@[simp] theorem coord_place (i : ℕ) (z : Piece i) : coord i (place i z) = z := update_self _ _ _

theorem place_embedding (i : ℕ) : IsEmbedding (place i) :=
  IsEmbedding.of_leftInverse (show LeftInverse (coord i) (place i) from coord_place i)
    (coord_cont i) ((continuous_const.update i continuous_id).subtype_mk _)

theorem place_origin (i : ℕ) : place i (origin i) = node i := by
  apply Subtype.ext
  change update (stem i) i (origin i) = stem i
  rw [← stem_above (le_refl i), update_eq_self]

theorem dense_nodes : DenseRange node := by
  have hplace (i : ℕ) (z : Piece i) : place i z ∈ closure (range node) := by
    apply closure_minimal (s := place i '' range (att i)) ?_ isClosed_closure
    · exact image_closure_subset_closure_image (place_embedding i).continuous
        ⟨z, (attachments i).choose_spec.2.2 z, rfl⟩
    rintro _ ⟨_, ⟨k, rfl⟩, rfl⟩
    exact subset_closure ⟨Nat.pair i k + 1, Subtype.ext (stem_pair i k)⟩
  intro x
  let cut (n : ℕ) : Box := fun j ↦ if j < n then coord j x else origin j
  have hc (n : ℕ) : ∃ y : Tree, y ∈ closure (range node) ∧ y.val = cut n := by
    induction n with
    | zero =>
      refine ⟨node 0, subset_closure (mem_range_self _), ?_⟩
      change stem 0 = cut 0
      rw [stem]
      funext j
      simp [cut]
    | succ n ih =>
      rcases reaches_or x n with h | h
      · obtain ⟨y, hy, he⟩ := ih
        refine ⟨y, hy, he.trans ?_⟩
        funext j
        by_cases hj : j = n
        · subst j
          simp [cut, h]
        simp only [cut, Nat.lt_succ_iff, le_iff_lt_or_eq, hj, or_false]
      refine ⟨place n (coord n x), hplace _ _, ?_⟩
      change update (stem n) n (coord n x) = cut (n+1)
      funext j
      rcases lt_trichotomy j n with hj | rfl | hj
      · simp only [cut, coord, update_of_ne hj.ne, h j hj, ite_eq_left (Nat.lt_succ_of_lt hj)]
      · simp [cut]
      · rw [update_of_ne hj.ne', stem_above hj.le]
        exact (ite_eq_right (not_lt.mpr hj)).symm
  choose y hy hcut using hc
  refine isClosed_closure.mem_of_tendsto (f := y) (b := atTop) ?_ (Eventually.of_forall hy)
  refine tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun j ↦ ?_)
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_gt_atTop j] with n hn
  rw [hcut n]
  exact (ite_eq_left hn).symm

end TopologyByExample.OpenProblems.Resolved.ClopenTree
