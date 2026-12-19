/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Railway trees of pieces inside `ℓ¹`

Let `V` be a normed group. A *tree datum* assigns to every node `ν : List ℕ` (the root is `[]`,
the children of `ν` are the nodes `k :: ν`) a set `piece ν ⊆ V` and attachment points
`att ν k ∈ piece ν`, injective in `k`, such that every non-root piece contains `0` (its root) and
no attachment point of a non-root piece is `0`. The *railway tree* is the set of `x ∈ ℓ¹(List ℕ, V)`
with `x ν ∈ piece ν` for every node and such that `x (k :: ν) ≠ 0` forces `x ν = att ν k`.
A point of the tree lies on a branch: the nodes it passes form a chain, and it is the limit of its
truncations `vec μ (x μ)` (the copy of the point `x μ` of the piece `μ`).

The `ℓ¹` norm realises the railway metric: two points of the same piece `μ` are at distance
`‖p - q‖` (`dist_vec`), and the coordinate `x ↦ x μ` is a `1`-Lipschitz retraction of the branch
through `μ` onto the piece.

* `carrier`: the railway tree; it is `G_δ` when every piece is (`isGδ_carrier`), so it is completely
  metrizable, and separable when every piece is (`isSeparable_carrier`).
* `Passes`: the nodes a point passes; a point passes at most one node of each depth
  (`eq_of_passes_of_length_eq`), and two distinct points have a deepest common node
  (`exists_deepest`).
* `vec`: the embedding of a piece; `eq_vec_of_not_att` and `exists_vec_near` describe every point.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped lp ENNReal

namespace TopologyByExample.MarkerTree

/-- Tree data in a normed group `V`: pieces and attachment points of children. -/
structure Data (V : Type*) [NormedAddCommGroup V] where
  /-- The piece of a node. -/
  piece : List ℕ → Set V
  /-- The attachment point of the child `k :: ν` in the piece of `ν`. -/
  att : List ℕ → ℕ → V
  /-- Every non-root piece contains its root `0`. -/
  zero_mem : ∀ k ν, (0 : V) ∈ piece (k :: ν)
  /-- Attachment points lie in the piece. -/
  att_mem : ∀ ν k, att ν k ∈ piece ν
  /-- Distinct children have distinct attachment points. -/
  att_injective : ∀ ν, Function.Injective (att ν)
  /-- No child is attached at the root of a non-root piece. -/
  att_ne_zero : ∀ k ν j, att (k :: ν) j ≠ 0

variable {V : Type*} [NormedAddCommGroup V]

/-! ### Two facts about `ℓ¹` -/

/-- The norm of an `ℓ¹` element is the sum of the norms of its coordinates. -/
theorem hasSum_norm_one {ι : Type*} (x : ℓ¹(ι, V)) : HasSum (fun i ↦ ‖x i‖) ‖x‖ := by
  have h := lp.hasSum_norm (p := 1) (by norm_num) x
  simpa using h

/-- A coordinate is a `1`-Lipschitz function. -/
theorem lipschitzWith_coord {ι : Type*} (i : ι) :
    LipschitzWith 1 (fun x : ℓ¹(ι, V) ↦ x i) := by
  refine LipschitzWith.of_dist_le_mul fun x y ↦ ?_
  rw [dist_eq_norm, dist_eq_norm, NNReal.coe_one, one_mul]
  have := lp.norm_apply_le_norm (p := 1) one_ne_zero (x - y) i
  simpa using this

/-- Coordinates are continuous. -/
theorem continuous_coord {ι : Type*} (i : ι) : Continuous (fun x : ℓ¹(ι, V) ↦ x i) :=
  (lipschitzWith_coord i).continuous

namespace Data

variable (D : Data V)

/-! ### The carrier and branches -/

/-- The railway tree: coordinates in the pieces, and a nonzero coordinate at a child forces the
parent coordinate to be the attachment point of that child. -/
def carrier : Set ℓ¹(List ℕ, V) :=
  {x | ∀ ν, x ν ∈ D.piece ν ∧ ∀ k, x (k :: ν) ≠ 0 → x ν = D.att ν k}

/-- `x` passes the node `ν`: it lies on the branch through `ν`. -/
def Passes (x : ℓ¹(List ℕ, V)) : List ℕ → Prop
  | [] => True
  | k :: ν => Passes x ν ∧ x ν = D.att ν k

@[simp] theorem passes_nil (x : ℓ¹(List ℕ, V)) : D.Passes x [] := trivial

@[simp] theorem passes_cons (x : ℓ¹(List ℕ, V)) (k : ℕ) (ν : List ℕ) :
    D.Passes x (k :: ν) ↔ D.Passes x ν ∧ x ν = D.att ν k := Iff.rfl

variable {D}

/-- A nonzero coordinate forces the point to pass that node. -/
theorem passes_of_ne_zero {x : ℓ¹(List ℕ, V)} (hx : x ∈ D.carrier) :
    ∀ (ν : List ℕ) (k : ℕ), x (k :: ν) ≠ 0 → D.Passes x (k :: ν)
  | [], k, h => ⟨trivial, (hx []).2 k h⟩
  | j :: ν, k, h => by
    have h1 : x (j :: ν) = D.att (j :: ν) k := (hx (j :: ν)).2 k h
    exact ⟨passes_of_ne_zero hx ν j (h1 ▸ D.att_ne_zero j ν k), h1⟩

/-- A point passes at most one node of each depth. -/
theorem eq_of_passes_of_length_eq {x : ℓ¹(List ℕ, V)} :
    ∀ {ν ν' : List ℕ}, D.Passes x ν → D.Passes x ν' → ν.length = ν'.length → ν = ν'
  | [], [], _, _, _ => rfl
  | k :: ν, k' :: ν', ⟨h1, h2⟩, ⟨h1', h2'⟩, hl => by
    have h := eq_of_passes_of_length_eq h1 h1' (by simpa using hl)
    subst h
    rw [D.att_injective ν (h2.symm.trans h2')]

/-- The nodes passed by a point are closed under taking ancestors. -/
theorem Passes.of_suffix {x : ℓ¹(List ℕ, V)} :
    ∀ {ν μ : List ℕ}, μ <:+ ν → D.Passes x ν → D.Passes x μ
  | [], μ, hμ, _ => by rw [List.suffix_nil.mp hμ]; trivial
  | k :: ν, μ, hμ, h => by
    rcases List.suffix_cons_iff.mp hμ with rfl | hμ'
    · exact h
    · exact Passes.of_suffix hμ' h.1

/-- The nodes passed by a point form a chain. -/
theorem suffix_or_suffix_of_passes {x : ℓ¹(List ℕ, V)} {ν ν' : List ℕ} (h : D.Passes x ν)
    (h' : D.Passes x ν') : ν <:+ ν' ∨ ν' <:+ ν := by
  rcases le_total ν.length ν'.length with hl | hl
  · left
    have hs : ν'.drop (ν'.length - ν.length) <:+ ν' := List.drop_suffix _ _
    have hlen : (ν'.drop (ν'.length - ν.length)).length = ν.length := by
      rw [List.length_drop]; omega
    rw [eq_of_passes_of_length_eq h (h'.of_suffix hs) hlen.symm]
    exact hs
  · right
    have hs : ν.drop (ν.length - ν'.length) <:+ ν := List.drop_suffix _ _
    have hlen : (ν.drop (ν.length - ν'.length)).length = ν'.length := by
      rw [List.length_drop]; omega
    rw [eq_of_passes_of_length_eq h' (h.of_suffix hs) hlen.symm]
    exact hs

/-- A strict ancestor of a node has a child that is an ancestor of the node. -/
theorem exists_cons_suffix {ν μ : List ℕ} (h : ν <:+ μ) (hne : ν ≠ μ) :
    ∃ k, k :: ν <:+ μ := by
  obtain ⟨l, rfl⟩ := h
  rcases List.eq_nil_or_concat l with rfl | ⟨l', k, rfl⟩
  · exact (hne rfl).elim
  · exact ⟨k, l', by simp⟩

/-- Passing a node in terms of the coordinates of its strict ancestors. -/
theorem passes_iff {x : ℓ¹(List ℕ, V)} :
    ∀ {μ : List ℕ}, D.Passes x μ ↔ ∀ k ν, k :: ν <:+ μ → x ν = D.att ν k
  | [] => by simp
  | j :: μ => by
    rw [passes_cons, passes_iff]
    constructor
    · rintro ⟨h1, h2⟩ k ν hs
      rcases List.suffix_cons_iff.mp hs with h | h
      · obtain ⟨rfl, rfl⟩ := List.cons_eq_cons.mp h
        exact h2
      · exact h1 k ν h
    · intro h
      exact ⟨fun k ν hs ↦ h k ν (hs.trans (List.suffix_cons _ _)), h j μ List.suffix_rfl⟩

/-- A point passing `μ` whose `μ`-coordinate is not an attachment point vanishes off the
ancestors of `μ`. -/
theorem coord_eq_zero_of_not_suffix {x : ℓ¹(List ℕ, V)} (hx : x ∈ D.carrier) {μ : List ℕ}
    (hμ : D.Passes x μ) (hna : ∀ k, x μ ≠ D.att μ k) {ν : List ℕ} (hν : ¬ ν <:+ μ) :
    x ν = 0 := by
  by_contra hne
  cases ν with
  | nil => exact hν (List.nil_suffix)
  | cons k ν' =>
    have hp := passes_of_ne_zero hx ν' k hne
    rcases suffix_or_suffix_of_passes hp hμ with h | h
    · exact hν h
    · obtain ⟨j, hj⟩ := exists_cons_suffix h (fun he ↦ hν (he ▸ List.suffix_rfl))
      exact hna j (hp.of_suffix hj).2

/-- Two points passing `μ` with the same non-attachment coordinate there are equal. -/
theorem eq_of_passes_of_not_att {x y : ℓ¹(List ℕ, V)} (hx : x ∈ D.carrier) (hy : y ∈ D.carrier)
    {μ : List ℕ} (hxμ : D.Passes x μ) (hyμ : D.Passes y μ) (hxy : x μ = y μ)
    (hna : ∀ k, x μ ≠ D.att μ k) : x = y := by
  apply lp.ext
  funext ν
  by_cases hs : ν <:+ μ
  · by_cases he : ν = μ
    · subst he; exact hxy
    · obtain ⟨k, hk⟩ := exists_cons_suffix hs he
      rw [(hxμ.of_suffix hk).2, (hyμ.of_suffix hk).2]
  · rw [coord_eq_zero_of_not_suffix hx hxμ hna hs,
      coord_eq_zero_of_not_suffix hy hyμ (hxy ▸ hna) hs]

/-- Two points that pass common nodes of every depth are equal. -/
theorem eq_of_forall_depth {x y : ℓ¹(List ℕ, V)} (hx : x ∈ D.carrier) (hy : y ∈ D.carrier)
    (h : ∀ n, ∃ μ : List ℕ, μ.length = n ∧ D.Passes x μ ∧ D.Passes y μ) : x = y := by
  apply lp.ext
  funext ν
  obtain ⟨μ, hl, hxμ, hyμ⟩ := h (ν.length + 1)
  cases μ with
  | nil => simp at hl
  | cons k ν' =>
    simp only [List.length_cons, Nat.add_right_cancel_iff] at hl
    by_cases he : ν' = ν
    · subst he; rw [hxμ.2, hyμ.2]
    · have hz : ∀ z : ℓ¹(List ℕ, V), z ∈ D.carrier → D.Passes z ν' → z ν = 0 := by
        intro z hz hzν'
        by_contra hne
        cases ν with
        | nil => exact he (List.length_eq_zero_iff.mp hl)
        | cons j ν'' =>
          exact he (eq_of_passes_of_length_eq hzν' (passes_of_ne_zero hz ν'' j hne) hl)
      rw [hz x hx hxμ.1, hz y hy hyμ.1]

/-- Two distinct points have a deepest common node. -/
theorem exists_deepest {x y : ℓ¹(List ℕ, V)} (hx : x ∈ D.carrier) (hy : y ∈ D.carrier)
    (hne : x ≠ y) : ∃ μ, D.Passes x μ ∧ D.Passes y μ ∧
      ∀ k, ¬ (D.Passes x (k :: μ) ∧ D.Passes y (k :: μ)) := by
  by_contra hcon
  push Not at hcon
  apply hne
  apply eq_of_forall_depth hx hy
  intro n
  induction n with
  | zero => exact ⟨[], rfl, trivial, trivial⟩
  | succ n ih =>
    obtain ⟨μ, hl, hxμ, hyμ⟩ := ih
    obtain ⟨k, hk⟩ := hcon μ hxμ hyμ
    exact ⟨k :: μ, by simp [hl], hk⟩

/-! ### The embedding of a piece -/

variable (D)

/-- The point `p` of the piece of `μ`, as a point of `ℓ¹`. -/
def vec : List ℕ → V → ℓ¹(List ℕ, V)
  | [], p => lp.single 1 [] p
  | k :: μ, p => vec μ (D.att μ k) + lp.single 1 (k :: μ) p

variable {D}

theorem vec_apply_of_not_suffix : ∀ {μ ν : List ℕ} (p : V), ¬ ν <:+ μ → D.vec μ p ν = 0
  | [], ν, p, h => by
    rw [vec, lp.single_apply_ne]
    rintro rfl; exact h List.suffix_rfl
  | k :: μ, ν, p, h => by
    rw [vec, lp.coeFn_add, Pi.add_apply,
      vec_apply_of_not_suffix _ (fun h' ↦ h (h'.trans (List.suffix_cons _ _))),
      lp.single_apply_ne, add_zero]
    rintro rfl; exact h List.suffix_rfl

@[simp] theorem vec_apply_self : ∀ (μ : List ℕ) (p : V), D.vec μ p μ = p
  | [], p => by rw [vec, lp.single_apply_self]
  | k :: μ, p => by
    rw [vec, lp.coeFn_add, Pi.add_apply, vec_apply_of_not_suffix, lp.single_apply_self, zero_add]
    intro h
    have := h.length_le
    simp at this

theorem vec_apply_of_cons_suffix : ∀ {μ ν : List ℕ} {k : ℕ} (p : V), k :: ν <:+ μ →
    D.vec μ p ν = D.att ν k
  | [], ν, k, p, h => by simp at h
  | j :: μ, ν, k, p, h => by
    rw [vec, lp.coeFn_add, Pi.add_apply]
    rcases List.suffix_cons_iff.mp h with h' | h'
    · obtain ⟨rfl, rfl⟩ := List.cons_eq_cons.mp h'
      rw [vec_apply_self, lp.single_apply_ne, add_zero]
      intro he
      have := congrArg List.length he
      simp at this
    · rw [vec_apply_of_cons_suffix _ h', lp.single_apply_ne, add_zero]
      rintro rfl
      have := h'.length_le
      simp at this

theorem passes_vec (μ : List ℕ) (p : V) : D.Passes (D.vec μ p) μ :=
  passes_iff.mpr fun _ _ h ↦ vec_apply_of_cons_suffix p h

theorem vec_sub : ∀ (μ : List ℕ) (p q : V), D.vec μ p - D.vec μ q = lp.single 1 μ (p - q)
  | [], p, q => by rw [vec, vec, ← lp.single_sub]
  | k :: μ, p, q => by
    rw [vec, vec, add_sub_add_left_eq_sub, ← lp.single_sub]

theorem dist_vec (μ : List ℕ) (p q : V) : dist (D.vec μ p) (D.vec μ q) = dist p q := by
  rw [dist_eq_norm, dist_eq_norm, vec_sub, lp.norm_single (by norm_num)]

theorem isometry_vec (μ : List ℕ) : Isometry (D.vec μ) :=
  Isometry.of_dist_eq (dist_vec μ)

theorem continuous_vec (μ : List ℕ) : Continuous (D.vec μ) := (isometry_vec μ).continuous

theorem vec_mem {μ : List ℕ} {p : V} (hp : p ∈ D.piece μ) : D.vec μ p ∈ D.carrier := by
  intro ν
  refine ⟨?_, fun k hk ↦ ?_⟩
  · by_cases hs : ν <:+ μ
    · by_cases he : ν = μ
      · subst he; rw [vec_apply_self]; exact hp
      · obtain ⟨k, hk⟩ := exists_cons_suffix hs he
        rw [vec_apply_of_cons_suffix p hk]; exact D.att_mem ν k
    · rw [vec_apply_of_not_suffix p hs]
      cases ν with
      | nil => exact (hs (List.nil_suffix)).elim
      | cons j ν' => exact D.zero_mem j ν'
  · by_cases hs : k :: ν <:+ μ
    · exact vec_apply_of_cons_suffix p hs
    · exact (hk (vec_apply_of_not_suffix p hs)).elim

/-- A point whose coordinate at a passed node is not an attachment point is the copy of that
coordinate. -/
theorem eq_vec_of_not_att {x : ℓ¹(List ℕ, V)} (hx : x ∈ D.carrier) {μ : List ℕ}
    (hμ : D.Passes x μ) (hna : ∀ k, x μ ≠ D.att μ k) : x = D.vec μ (x μ) :=
  eq_of_passes_of_not_att hx (vec_mem (hx μ).1) hμ (passes_vec μ _) (vec_apply_self μ _).symm hna

/-- A point agrees with its truncation at a passed node on every ancestor of the node. -/
theorem coord_eq_vec_of_suffix {x : ℓ¹(List ℕ, V)} {μ ν : List ℕ} (hμ : D.Passes x μ)
    (hs : ν <:+ μ) : x ν = D.vec μ (x μ) ν := by
  by_cases he : ν = μ
  · subst he; rw [vec_apply_self]
  · obtain ⟨k, hk⟩ := exists_cons_suffix hs he
    rw [vec_apply_of_cons_suffix _ hk, (hμ.of_suffix hk).2]

/-- Either a point passes a node of depth `N`, or its branch stops at a node whose coordinate is
not an attachment point. -/
theorem exists_deep_or_stop (x : ℓ¹(List ℕ, V)) (N : ℕ) :
    (∃ μ : List ℕ, μ.length = N ∧ D.Passes x μ) ∨
      ∃ μ, D.Passes x μ ∧ ∀ k, x μ ≠ D.att μ k := by
  induction N with
  | zero => exact Or.inl ⟨[], rfl, trivial⟩
  | succ N ih =>
    rcases ih with ⟨μ, hl, hμ⟩ | h
    · by_cases ha : ∃ k, x μ = D.att μ k
      · obtain ⟨k, hk⟩ := ha
        exact Or.inl ⟨k :: μ, by simp [hl], hμ, hk⟩
      · push Not at ha
        exact Or.inr ⟨μ, hμ, ha⟩
    · exact Or.inr h

/-- Every point of the tree is approximated by the copy of one of its coordinates. -/
theorem exists_vec_near {x : ℓ¹(List ℕ, V)} (hx : x ∈ D.carrier) {ε : ℝ} (hε : 0 < ε) :
    ∃ μ, D.Passes x μ ∧ dist x (D.vec μ (x μ)) < ε := by
  classical
  obtain ⟨s, hs⟩ := ((tendsto_tsum_compl_atTop_zero fun ν ↦ ‖x ν‖).eventually
    (gt_mem_nhds hε)).exists
  rcases exists_deep_or_stop x (s.sup List.length + 1) with ⟨μ, hl, hμ⟩ | ⟨μ, hμ, hna⟩
  · refine ⟨μ, hμ, ?_⟩
    rw [dist_eq_norm]
    have hle : ∀ ν, ‖(x - D.vec μ (x μ)) ν‖ ≤ Set.indicator (↑s)ᶜ (fun ν ↦ ‖x ν‖) ν := by
      intro ν
      rw [lp.coeFn_sub, Pi.sub_apply]
      by_cases hsν : ν <:+ μ
      · rw [← coord_eq_vec_of_suffix hμ hsν, sub_self, norm_zero]
        by_cases hm : ν ∈ ((↑s)ᶜ : Set (List ℕ)) <;> simp [Set.indicator, hm]
      · rw [vec_apply_of_not_suffix _ hsν, sub_zero]
        by_cases hνs : ν ∈ s
        · have hx0 : x ν = 0 := by
            by_contra hne
            cases ν with
            | nil => exact hsν (List.nil_suffix)
            | cons k ν' =>
              have hp := passes_of_ne_zero hx ν' k hne
              rcases suffix_or_suffix_of_passes hp hμ with h | h
              · exact hsν h
              · have h1 := h.length_le
                have h2 : (k :: ν').length ≤ s.sup List.length := Finset.le_sup hνs
                omega
          rw [hx0, norm_zero]
          by_cases hm : ν ∈ ((↑s)ᶜ : Set (List ℕ)) <;> simp [Set.indicator, hm]
        · rw [Set.indicator_of_mem (by simpa using hνs)]
    have hsum : Summable (Set.indicator (↑s)ᶜ (fun ν ↦ ‖x ν‖)) :=
      (hasSum_norm_one x).summable.indicator _
    calc ‖x - D.vec μ (x μ)‖ = ∑' ν, ‖(x - D.vec μ (x μ)) ν‖ :=
          (hasSum_norm_one _).tsum_eq.symm
      _ ≤ ∑' ν, Set.indicator (↑s)ᶜ (fun ν ↦ ‖x ν‖) ν :=
          (hasSum_norm_one _).summable.tsum_le_tsum hle hsum
      _ = ∑' ν : {ν // ν ∉ s}, ‖x ν‖ := (tsum_subtype ((↑s)ᶜ : Set (List ℕ)) _).symm
      _ < ε := hs
  · exact ⟨μ, hμ, by rw [← eq_vec_of_not_att hx hμ hna, dist_self]; exact hε⟩

/-! ### Topology of the carrier -/

/-- Every point of the tree is a limit of finite-branch points. -/
theorem carrier_subset_closure : D.carrier ⊆ closure (⋃ μ, D.vec μ '' D.piece μ) := by
  intro x hx
  rw [Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨μ, -, hμ⟩ := exists_vec_near hx hε
  exact ⟨_, mem_iUnion.mpr ⟨μ, x μ, (hx μ).1, rfl⟩, hμ⟩

/-- The tree is `G_δ` when every piece is. -/
theorem isGδ_carrier (hG : ∀ ν, IsGδ (D.piece ν)) : IsGδ D.carrier := by
  have heq : D.carrier = ⋂ ν, ((fun x : ℓ¹(List ℕ, V) ↦ x ν) ⁻¹' D.piece ν ∩
      ⋂ k, {x : ℓ¹(List ℕ, V) | x (k :: ν) = 0 ∨ x ν = D.att ν k}) := by
    ext x
    simp only [carrier, mem_ofPred_eq, mem_iInter, mem_inter_iff, mem_preimage]
    refine forall_congr' fun ν ↦ and_congr Iff.rfl (forall_congr' fun k ↦ ?_)
    tauto
  rw [heq]
  refine IsGδ.iInter fun ν ↦ ((hG ν).preimage (continuous_coord ν)).inter
    (IsGδ.iInter fun k ↦ IsClosed.isGδ ?_)
  exact (isClosed_eq (continuous_coord _) continuous_const).union
    (isClosed_eq (continuous_coord _) continuous_const)

/-- The tree is separable when every piece is. -/
theorem isSeparable_carrier (hS : ∀ ν, IsSeparable (D.piece ν)) : IsSeparable D.carrier :=
  ((IsSeparable.iUnion fun μ ↦ (hS μ).image (continuous_vec μ)).closure).mono
    carrier_subset_closure

end Data

end TopologyByExample.MarkerTree
