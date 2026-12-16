/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Tactic.IntervalCases
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A separable rigid CW-complex

Start with countably many points. In the open cell of every `n`-cell choose a countable dense set
of marked points, and attach at each marked point `p` a number `κ(p)` of `(n + 1)`-cells, collapsing
each boundary sphere to `p`. The multiplicities are distinct positive multiples of four. Repeating
this at every level gives a countable CW-complex whose marked points are dense.

For a point `p`, count the pairwise disjoint open sets `U` that are not closed but become closed
when `p` is adjoined. Such a set is open and closed in the complement of `p` and has `p` in its
closure. The cells attached at `p`, each with everything attached to it, give `κ(p)` such sets.
Conversely, a small neighbourhood of `p` with `p` removed is covered by these `κ(p)` connected
branches and at most two more connected sets, built on a punctured ball, so there are at most
`κ(p) + 2` of them, and at most two at an unmarked point. Hence every autohomeomorphism fixes each
marked point, and as the marked points are dense it is the identity. A rigid space with a countable
dense set and uncountably many points is not countable dense homogeneous.

The declarations are in the namespace `TopologyByExample.SeparableRigidCW`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric

namespace TopologyByExample.SeparableRigidCW

/-! ### Cells, marked points and multiplicities -/

/-- The parameter space of an `n`-cell, with the maximum norm. -/
abbrev E (n : ℕ) := Fin n → ℝ

/-- The open unit ball of `E n`. -/
abbrev B (n : ℕ) : Set (E n) := ball 0 1

/-- There is a sequence of points of the ball with dense range in it. -/
theorem existsMark (k : ℕ) : ∃ f : ℕ → E k, (∀ j, f j ∈ B k) ∧ B k ⊆ closure (range f) := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (B k)
  have hne : D.Nonempty := hDd.nonempty_iff.2 ⟨⟨0, mem_ball_self one_pos⟩⟩
  obtain ⟨g, hg⟩ := hDc.exists_eq_range hne
  refine ⟨fun j ↦ g j, fun j ↦ (g j).property, fun v hv ↦ ?_⟩
  have h1 : (⟨v, hv⟩ : B k) ∈ closure D := hDd.closure_eq ▸ mem_univ _
  rw [hg] at h1
  exact map_mem_closure continuous_subtypeVal h1 (by rintro _ ⟨j, rfl⟩; exact ⟨j, rfl⟩)

/-- The marked points of a cell of dimension `k`, in coordinates. -/
def mark (k : ℕ) : ℕ → E k := (existsMark k).choose

/-- Marked points lie in the open cell. -/
theorem markMem (k j : ℕ) : mark k j ∈ B k := (existsMark k).choose_spec.1 j

/-- Marked points are dense in the open cell. -/
theorem markDense (k : ℕ) : B k ⊆ closure (range (mark k)) := (existsMark k).choose_spec.2

/-- Number of spheres attached at marked point `j` of cell `c` of level `n`; zero unless `j` is
the first index of its marked point. -/
def mult (n c j : ℕ) : ℕ :=
  if ∃ j' < j, mark n j' = mark n j then 0 else 4 * (Nat.pair n (Nat.pair c j) + 1)

/-- A nonzero multiplicity has the closed form, at a first index. -/
theorem multSpec {n c j : ℕ} (h : mult n c j ≠ 0) :
    mult n c j = 4 * (Nat.pair n (Nat.pair c j) + 1) ∧
      ¬∃ j' < j, mark n j' = mark n j := by
  unfold mult at h ⊢
  by_cases hc : ∃ j' < j, mark n j' = mark n j
  · simp [hc] at h
  · simp [hc]

/-- A nonzero multiplicity determines the level, cell and index. -/
theorem multInj {n c j n' c' j' : ℕ} (h : mult n c j ≠ 0) (h' : mult n' c' j' ≠ 0)
    (he : mult n c j = mult n' c' j') : n = n' ∧ c = c' ∧ j = j' := by
  rw [(multSpec h).1, (multSpec h').1] at he
  have : Nat.pair n (Nat.pair c j) = Nat.pair n' (Nat.pair c' j') := by omega
  obtain ⟨h1, h2⟩ := Nat.pair_eq_pair.1 this
  obtain ⟨h3, h4⟩ := Nat.pair_eq_pair.1 h2
  exact ⟨h1, h3, h4⟩

/-- Nonzero multiplicities are positive multiples of four. -/
theorem multFour {n c j : ℕ} (h : mult n c j ≠ 0) : ∃ m, mult n c j = 4 * (m + 1) :=
  ⟨_, (multSpec h).1⟩

/-- Two indices with nonzero multiplicity and the same marked point coincide. -/
theorem markUnique {n c j j' : ℕ} (h : mult n c j ≠ 0) (h' : mult n c j' ≠ 0)
    (he : mark n j = mark n j') : j = j' := by
  have h1 := (multSpec h).2
  have h2 := (multSpec h').2
  push Not at h1 h2
  rcases lt_trichotomy j j' with hl | rfl | hl
  · exact (h2 j hl he).elim
  · rfl
  · exact (h1 j' hl he.symm).elim

/-- Every marked point carries an index with nonzero multiplicity. -/
theorem existsFirst (n c j : ℕ) : ∃ j', mult n c j' ≠ 0 ∧ mark n j' = mark n j := by
  classical
  have hex : ∃ j', mark n j' = mark n j := ⟨j, rfl⟩
  refine ⟨Nat.find hex, ?_, Nat.find_spec hex⟩
  have hc : ¬∃ j' < Nat.find hex, mark n j' = mark n (Nat.find hex) := by
    rintro ⟨j', hj', he⟩
    exact Nat.find_min hex hj' (he.trans (Nat.find_spec hex))
  simp only [mult, hc, ↓reduceIte]
  positivity

/-- The attached spheres at level `n + 1`, indexed by cell, marked point and copy. -/
abbrev Att (n : ℕ) : Type := Σ c j : ℕ, Fin (mult n c j)

/-- There are infinitely many cells at each positive level. -/
theorem infiniteAtt (n : ℕ) : Infinite (Att n) := by
  have h (c : ℕ) : 0 < mult n c 0 := by
    simp [mult]
  exact Infinite.of_injective (fun c ↦ (⟨c, 0, ⟨0, h c⟩⟩ : Att n))
    fun _ _ he ↦ congrArg Sigma.fst he

/-- An enumeration of the cells of level `n + 1` by the natural numbers. -/
def att (n : ℕ) : ℕ ≃ Att n :=
  (@Denumerable.eqv _ (@Denumerable.ofEncodableOfInfinite (Att n) _ (infiniteAtt n))).symm

/-! ### Points -/

/-- Coordinates of a point of an `n`-cell, extended by zero. -/
def ext {n : ℕ} (v : E n) (k : ℕ) : ℝ := if h : k < n then v ⟨k, h⟩ else 0

/-- The first `n` coordinates. -/
def res (n : ℕ) (w : ℕ → ℝ) : E n := fun i ↦ w i

/-- Restricting an extension by zero recovers the coordinates. -/
@[simp] theorem resExt {n : ℕ} (v : E n) : res n (ext v) = v := by
  funext i
  simp [res, ext, i.isLt]

/-- A point: its level, the index of its cell, and its coordinates in that cell. -/
@[ext]
structure Pt where
  /-- The level of the cell containing the point. -/
  lvl : ℕ
  /-- The index of the cell among the cells of its level. -/
  cell : ℕ
  /-- The coordinates, extended by zero. -/
  coord : ℕ → ℝ
  /-- The coordinates vanish beyond the dimension. -/
  supp : ∀ k, lvl ≤ k → coord k = 0
  /-- The point lies in the open cell. -/
  mem : res (lvl) coord ∈ B (lvl)

/-- The position of a point in its open cell. -/
def Pt.pos (x : Pt) : E x.lvl := res x.lvl x.coord

/-- A point's coordinates are the extension by zero of its position. -/
theorem extPos (x : Pt) : ext x.pos = x.coord := by
  funext k
  by_cases h : k < x.lvl
  · simp [Pt.pos, ext, res, h]
  · simp [ext, h, x.supp k (not_lt.1 h)]

/-- An extension by zero vanishes beyond the dimension. -/
theorem extSupp {n : ℕ} (v : E n) (k : ℕ) (hk : n ≤ k) : ext v k = 0 := by
  simp [ext, not_lt.2 hk]

/-- The point of cell `a` of level `n` with coordinates `v`. -/
def mk (n a : ℕ) (v : E n) (hv : v ∈ B n) : Pt :=
  ⟨n, a, ext v, extSupp v, by rwa [resExt]⟩

/-- The position of a constructed point. -/
theorem mkPos {n a : ℕ} {v : E n} (hv : v ∈ B n) : (mk n a v hv).pos = v :=
  resExt v

/-- Every point is constructed from its level, cell and position. -/
theorem mkSelf (x : Pt) : mk x.lvl x.cell x.pos x.mem = x := by
  ext <;> simp [mk, extPos]

/-- When a constructed point equals a given point. -/
theorem mkEq {n a : ℕ} {v : E n} (hv : v ∈ B n) (x : Pt) :
    mk n a v hv = x ↔ x.lvl = n ∧ x.cell = a ∧ res n x.coord = v := by
  constructor
  · rintro rfl
    exact ⟨rfl, rfl, resExt v⟩
  · rintro ⟨rfl, rfl, h⟩
    refine Pt.ext rfl rfl ?_
    change ext v = x.coord
    rw [← h]
    exact extPos x

/-- The attaching point of the cell `a` of level `n + 1`. -/
def parentOf (n a : ℕ) : Pt := mk n (att n a).1 (mark n (att n a).2.1) (markMem _ _)

open Classical in
/-- The characteristic map of cell `a` of level `n`, constant outside the ball. -/
def chart (n a : ℕ) (v : E n) : Pt :=
  if h : v ∈ B n then mk n a v h else
    match n with
    | 0 => mk 0 a 0 (mem_ball_self one_pos)
    | n + 1 => parentOf n a

/-- On the open ball the characteristic map gives the point with those coordinates. -/
theorem chartIn {n a : ℕ} {v : E n} (hv : v ∈ B n) :
    chart n a v = mk n a v hv := by
  unfold chart
  exact dite_eq_left hv

/-- Outside the open ball the characteristic map is constant at the attaching point. -/
theorem chartOut {n a : ℕ} {v : E (n + 1)} (hv : v ∉ B (n + 1)) :
    chart (n + 1) a v = parentOf n a := by
  unfold chart
  exact dite_eq_right hv

/-- The ball of dimension zero is everything. -/
theorem memZeroBall (v : E 0) : v ∈ B 0 := by
  have h (w : Fin 0 → ℝ) : w ∈ ball (0 : Fin 0 → ℝ) 1 := by
    rw [Subsingleton.elim w 0]
    exact mem_ball_self one_pos
  exact h v

/-- The characteristic map of a cell lands at that level or below. -/
theorem chartLvl (n a : ℕ) (v : E n) : (chart n a v).lvl ≤ n := by
  by_cases h : v ∈ B n
  · rw [chartIn h]; exact le_rfl
  cases n with
  | zero => exact (h (memZeroBall v)).elim
  | succ n => rw [chartOut h]; exact Nat.le_succ n

/-- The final topology of the characteristic maps. -/
instance topo : TopologicalSpace Pt :=
  ⨆ n, ⨆ a, TopologicalSpace.coinduced (chart n a) inferInstance

/-- A set is open when its preimage under every characteristic map is open. -/
theorem openIff (U : Set Pt) : IsOpen U ↔ ∀ n a, IsOpen (chart n a ⁻¹' U) := by
  simp only [isOpen_iSup_iff, isOpen_coinduced]

/-- A set is closed when its preimage under every characteristic map is closed. -/
theorem closedIff (U : Set Pt) : IsClosed U ↔ ∀ n a, IsClosed (chart n a ⁻¹' U) := by
  simp only [← isOpen_compl_iff, openIff, preimage_compl]

/-- Characteristic maps are continuous. -/
theorem continuousChart (n a : ℕ) : Continuous (chart n a) :=
  continuous_def.mpr fun U hU ↦ (openIff U).mp hU n a

/-! ### Ancestors and sectors -/

/-- The attaching point of the cell of a point (a point of level zero is its own). -/
def up (x : Pt) : Pt :=
  match x.lvl with
  | 0 => x
  | n + 1 => parentOf n x.cell

/-- The attaching point of a point of positive level. -/
theorem upMk (n a : ℕ) (v : E (n + 1)) (hv : v ∈ B (n + 1)) :
    up (mk (n + 1) a v hv) = parentOf n a := rfl

/-- The attaching point of a cell of level `n + 1` has level `n`. -/
theorem lvlParentOf (n a : ℕ) : (parentOf n a).lvl = n := rfl

/-- Passing to the attaching point lowers the level by one. -/
theorem lvlUp (x : Pt) : (up x).lvl = x.lvl - 1 := by
  rcases x with ⟨_ | n, a, w, hs, hm⟩ <;> rfl

/-- The ancestor of a point at level `n`. -/
def anc (x : Pt) (n : ℕ) : Pt := up^[x.lvl - n] x

/-- The ancestor at level `n` has level `n`. -/
theorem lvlAnc (x : Pt) {n : ℕ} (h : n ≤ x.lvl) : (anc x n).lvl = n := by
  unfold anc
  generalize hk : x.lvl - n = k
  induction k generalizing x with
  | zero => simp; omega
  | succ k ih =>
    rw [iterate_succ_apply]
    exact ih (up x) (by rw [lvlUp]; omega) (by rw [lvlUp]; omega)

/-- A point is its own ancestor at its level. -/
theorem ancSelf (x : Pt) : anc x x.lvl = x := by simp [anc]

/-- A point of an open cell of level `m + 1` has the ancestors of its attaching point. -/
theorem ancMk (n m a : ℕ) (v : E (m + 1)) (hv : v ∈ B (m + 1)) (h : n ≤ m) :
    anc (mk (m + 1) a v hv) n = anc (parentOf m a) n := by
  unfold anc
  rw [show (mk (m + 1) a v hv).lvl - n = (m - n) + 1 by simp [mk]; omega, iterate_succ_apply,
    upMk, lvlParentOf]

/-- The points of cell `a` of level `n` with coordinates in `V`, with all their descendants. -/
def sector (n a : ℕ) (V : Set (E n)) : Set Pt :=
  {x | n ≤ x.lvl ∧ (anc x n).cell = a ∧ res n (anc x n).coord ∈ V}

/-- Sectors are monotone in the set of coordinates. -/
theorem sectorMono (n a : ℕ) {V W : Set (E n)} (h : V ⊆ W) :
    sector n a V ⊆ sector n a W := fun _ hx ↦ ⟨hx.1, hx.2.1, h hx.2.2⟩

/-- Membership of a point of level `n` in a sector of level `n`. -/
theorem mkMemSector (n a b : ℕ) (V : Set (E n)) (v : E n) (hv : v ∈ B n) :
    mk n b v hv ∈ sector n a V ↔ b = a ∧ v ∈ V := by
  have : anc (mk n b v hv) n = mk n b v hv := ancSelf _
  rw [sector, mem_ofPred_eq, this]
  simp [mk]

/-- Membership of a chart point of level `n` in a sector of level `n`. -/
theorem sectorChart (n a b : ℕ) (V : Set (E n)) (v : E n) :
    chart n b v ∈ sector n a V ↔ v ∈ B n ∧ b = a ∧ v ∈ V := by
  by_cases h : v ∈ B n
  · rw [chartIn h, mkMemSector]
    simp [h]
  cases n with
  | zero => exact (h (memZeroBall v)).elim
  | succ n =>
    rw [chartOut h]
    simp only [h, false_and, iff_false]
    intro hx
    have := hx.1
    simp [lvlParentOf] at this

/-- The preimage of a sector under its own characteristic map. -/
theorem preimageOwn (n a : ℕ) (V : Set (E n)) :
    chart n a ⁻¹' sector n a V = B n ∩ V := by
  ext v
  simp [sectorChart]

/-- A point of a higher cell lies in a sector when its attaching point does. -/
theorem sectorAbove (n m a b : ℕ) (V : Set (E n)) (h : n ≤ m) (v : E (m + 1)) :
    chart (m + 1) b v ∈ sector n a V ↔ parentOf m b ∈ sector n a V := by
  by_cases hv : v ∈ B (m + 1)
  · rw [chartIn hv]
    rw [sector, mem_ofPred_eq, mem_ofPred_eq, ancMk n m b v hv h]
    simp [mk, lvlParentOf, h, Nat.le_succ_of_le h]
  rw [chartOut hv]

/-- The preimage of a sector under another characteristic map is empty or everything. -/
theorem preimageOther (n a : ℕ) (V : Set (E n)) (m b : ℕ) (h : (m, b) ≠ (n, a)) :
    chart m b ⁻¹' sector n a V = ∅ ∨ chart m b ⁻¹' sector n a V = univ := by
  rcases lt_trichotomy m n with hlt | rfl | hgt
  · left
    exact eq_empty_of_forall_notMem fun v hv ↦
      (not_le.mpr hlt) (hv.1.trans (chartLvl m b v))
  · left
    exact eq_empty_of_forall_notMem fun v hv ↦
      h (congrArg (Prod.mk m) ((sectorChart m a b V v).mp hv).2.1)
  · cases m with
    | zero => omega
    | succ m =>
      have ha := sectorAbove n m a b V (Nat.le_of_lt_succ hgt)
      by_cases hp : parentOf m b ∈ sector n a V
      · exact Or.inr (eq_univ_of_forall fun v ↦ (ha v).mpr hp)
      exact Or.inl (eq_empty_of_forall_notMem fun v hv ↦ hp ((ha v).mp hv))

/-- A sector over an open set is open. -/
theorem sectorOpen (n a : ℕ) {V : Set (E n)} (ho : IsOpen V) : IsOpen (sector n a V) := by
  rw [openIff]
  intro m b
  by_cases h : (m, b) = (n, a)
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    rw [preimageOwn]
    exact isOpen_ball.inter ho
  rcases preimageOther n a V m b h with e | e
  · rw [e]; exact isOpen_empty
  · rw [e]; exact isOpen_univ

/-- A sector over a closed subset of the open ball is closed. -/
theorem sectorClosed (n a : ℕ) {V : Set (E n)} (hc : IsClosed V) (hb : V ⊆ B n) :
    IsClosed (sector n a V) := by
  rw [closedIff]
  intro m b
  by_cases h : (m, b) = (n, a)
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    rw [preimageOwn, inter_eq_self_of_subset_right hb]
    exact hc
  rcases preimageOther n a V m b h with e | e
  · rw [e]; exact isClosed_empty
  · rw [e]; exact isClosed_univ

/-- A point lies in a sector of its own cell when its position does. -/
theorem memSectorSelf (x : Pt) (V : Set (E x.lvl)) : x ∈ sector x.lvl x.cell V ↔ x.pos ∈ V := by
  have := mkMemSector x.lvl x.cell x.cell V x.pos x.mem
  rw [mkSelf] at this
  simpa using this

/-- Points with the same level, cell and position are equal. -/
theorem eqOfPos {x y : Pt} (hl : y.lvl = x.lvl) (hc : y.cell = x.cell)
    (hp : res x.lvl y.coord = x.pos) : y = x := by
  obtain ⟨l, a, w, hs, hm⟩ := y
  dsimp only at hl hc hp
  subst hl hc
  refine Pt.ext rfl rfl ?_
  dsimp only
  rw [← extPos x, ← hp]
  exact (extPos ⟨x.lvl, x.cell, w, hs, hm⟩).symm

/-- A point is separated from any point of the same or lower level. -/
theorem separate {x y : Pt} (h : y.lvl ≤ x.lvl) (hne : x ≠ y) : Disjoint (𝓝 x) (𝓝 y) := by
  have hex : ∃ V : Set (E x.lvl), IsOpen V ∧ x.pos ∈ V ∧ y ∉ sector x.lvl x.cell V := by
    by_cases hy : y ∈ sector x.lvl x.cell univ
    · have hl : y.lvl = x.lvl := le_antisymm h hy.1
      have ha : anc y x.lvl = y := by rw [← hl]; exact ancSelf y
      have hc : y.cell = x.cell := by rw [← ha]; exact hy.2.1
      refine ⟨{res x.lvl y.coord}ᶜ, isClosed_singleton.isOpen_compl, fun he ↦ hne ?_, ?_⟩
      · exact (eqOfPos hl hc he.symm).symm
      · intro hy'
        have := hy'.2.2
        rw [ha] at this
        exact this rfl
    exact ⟨univ, isOpen_univ, mem_univ _, hy⟩
  obtain ⟨V, ho, hvV, hV⟩ := hex
  obtain ⟨K, hK, hc, hs⟩ :=
    exists_mem_nhds_isClosed_subset ((isOpen_ball.inter ho).mem_nhds ⟨x.mem, hvV⟩)
  refine Filter.disjoint_iff.mpr ⟨sector x.lvl x.cell (interior K), ?_,
    (sector x.lvl x.cell K)ᶜ, ?_,
    disjoint_compl_right.mono_left (sectorMono _ _ interior_subset)⟩
  · exact (sectorOpen _ _ isOpen_interior).mem_nhds
      ((memSectorSelf x _).2 (mem_interior_iff_mem_nhds.mpr hK))
  · exact (sectorClosed _ _ hc (hs.trans inter_subset_left)).isOpen_compl.mem_nhds
      (fun hy ↦ hV (sectorMono _ _ (hs.trans inter_subset_right) hy))

/-- The complex is Hausdorff. -/
instance : T2Space Pt := by
  rw [t2Space_iff_disjoint_nhds]
  intro x y h
  rcases le_total y.lvl x.lvl with hl | hl
  · exact separate hl h
  exact (separate hl h.symm).symm

/-! ### The CW structure -/

/-- The coordinates of a chart point in the open ball. -/
theorem coordChart (n a : ℕ) {v : E n} (hv : v ∈ B n) : res n (chart n a v).coord = v := by
  rw [chartIn hv]
  exact resExt v

/-- The characteristic map as a partial equivalence. -/
def cellMap (n a : ℕ) : PartialEquiv (E n) Pt where
  toFun := chart n a
  invFun x := res n x.coord
  source := B n
  target := chart n a '' B n
  map_source' v hv := mem_image_of_mem _ hv
  map_target' x := by
    rintro ⟨v, hv, rfl⟩
    rw [coordChart n a hv]
    exact hv
  left_inv' _ hv := coordChart n a hv
  right_inv' := by
    rintro _ ⟨v, hv, rfl⟩
    rw [coordChart n a hv]

/-- The coordinates are continuous on an open cell. -/
theorem continuousOnCoord (n a : ℕ) :
    ContinuousOn (fun x : Pt ↦ res n x.coord) (chart n a '' B n) := by
  rw [_root_.continuousOn_iff']
  intro V hV
  refine ⟨sector n a V, sectorOpen n a hV, ?_⟩
  ext x
  by_cases hx : x ∈ chart n a '' B n
  · obtain ⟨v, hv, rfl⟩ := hx
    simp only [mem_inter_iff, mem_preimage, coordChart n a hv, sectorChart, hv, true_and]
  simp [hx]

/-- Distinct open cells are disjoint. -/
theorem chartDisjoint :
    (univ : Set (Σ _ : ℕ, ℕ)).PairwiseDisjoint (fun i ↦ chart i.1 i.2 '' B i.1) := by
  rintro ⟨n, c⟩ _ ⟨m, d⟩ _ hne
  apply Set.disjoint_left.mpr
  rintro _ ⟨v, hv, rfl⟩ ⟨u, hu, he⟩
  change chart m d u = chart n c v at he
  rw [chartIn hu, chartIn hv] at he
  have h1 : m = n := congrArg Pt.lvl he
  have h2 : d = c := congrArg Pt.cell he
  subst h1 h2
  exact hne rfl

/-- A point lies in the closed cell of its own cell. -/
theorem memOwn (x : Pt) : x ∈ chart x.lvl x.cell '' closedBall 0 1 :=
  ⟨x.pos, ball_subset_closedBall x.mem, (chartIn (v := x.pos) x.mem).trans (mkSelf x)⟩

/-- Every value of a characteristic map lies in the closed cell. -/
theorem chartMemClosed (n a : ℕ) (v : E n) : chart n a v ∈ chart n a '' closedBall 0 1 := by
  by_cases hv : v ∈ B n
  · exact mem_image_of_mem _ (ball_subset_closedBall hv)
  cases n with
  | zero => exact (hv (memZeroBall v)).elim
  | succ n =>
    obtain ⟨u, hu⟩ := (NormedSpace.sphere_nonempty (x := (0 : E (n + 1)))).mpr
      (show (0 : ℝ) ≤ 1 from zero_le_one)
    refine ⟨u, sphere_subset_closedBall hu, ?_⟩
    rw [chartOut (Set.disjoint_left.mp sphere_disjoint_ball hu), chartOut hv]

/-- The boundary of a cell lies in a cell of lower level. -/
theorem chartFrontier (n a : ℕ) :
    ∃ I : ℕ → Finset ℕ, MapsTo (chart n a) (sphere 0 1)
      (⋃ m < n, ⋃ j ∈ I m, chart m j '' closedBall 0 1) := by
  cases n with
  | zero =>
    exact ⟨fun _ ↦ ∅, fun v hv ↦
      (Set.disjoint_left.mp sphere_disjoint_ball hv (memZeroBall v)).elim⟩
  | succ n =>
    refine ⟨fun _ ↦ {(parentOf n a).cell}, fun v hv ↦ ?_⟩
    rw [chartOut (Set.disjoint_left.mp sphere_disjoint_ball hv)]
    exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨Nat.lt_succ_self n, mem_iUnion.mpr
      ⟨_, mem_iUnion.mpr ⟨Finset.mem_singleton_self _, memOwn (parentOf n a)⟩⟩⟩⟩

/-- All the attaching maps are constant on the boundary sphere. -/
instance : CWComplexSpace Pt := by
  refine ⟨inferInstance, ⟨Topology.CWComplex.mk (fun _ ↦ ℕ) cellMap (fun _ _ ↦ rfl)
    (fun n a ↦ (continuousChart n a).continuousOn) continuousOnCoord
    chartDisjoint chartFrontier ?_ ?_⟩⟩
  · intro H _ hh
    rw [closedIff]
    intro n a
    have hc := (hh n a).preimage (continuousChart n a)
    rw [preimage_inter, show chart n a ⁻¹' (cellMap n a '' closedBall 0 1) = univ from
      eq_univ_of_forall (chartMemClosed n a), inter_univ] at hc
    exact hc
  · apply eq_univ_of_forall
    intro x
    exact mem_iUnion.mpr ⟨x.lvl, mem_iUnion.mpr ⟨x.cell, memOwn x⟩⟩

/-! ### Connectedness of sectors -/

/-- The attaching point of a point of level `m + 1`. -/
theorem upSucc {y : Pt} {m : ℕ} (h : y.lvl = m + 1) : up y = parentOf m y.cell := by
  rcases y with ⟨l, a, w, hs, hm⟩
  dsimp only at h
  subst h
  rfl

/-- A point and its attaching point have the same ancestors below. -/
theorem ancUp {y : Pt} {n : ℕ} (h : n < y.lvl) : anc (up y) n = anc y n := by
  unfold anc
  rw [lvlUp, show y.lvl - n = (y.lvl - 1 - n) + 1 by omega, iterate_succ_apply]

/-- A point is its own ancestor at its level. -/
theorem ancEqSelf {y : Pt} {n : ℕ} (h : y.lvl = n) : anc y n = y := by
  simp [anc, h]

/-- Each point of a sector lies in a preconnected subset of the sector containing the base. -/
theorem chainStep (n a : ℕ) (W : Set (E n)) (hW : W ⊆ B n) (hc : IsPreconnected W) :
    ∀ k (y : Pt), y.lvl = n + k → y ∈ sector n a W →
      ∃ t ⊆ sector n a W, IsPreconnected t ∧ chart n a '' W ⊆ t ∧ y ∈ t := by
  have hsub : chart n a '' W ⊆ sector n a W := by
    rintro _ ⟨w, hw, rfl⟩
    exact (sectorChart n a a W w).2 ⟨hW hw, rfl, hw⟩
  intro k
  induction k with
  | zero =>
    intro y hy hs
    refine ⟨chart n a '' W, hsub, hc.image _ (continuousChart n a).continuousOn, le_rfl, ?_⟩
    have ha := ancEqSelf (n := n) hy
    have hs' := hs
    rw [sector, mem_ofPred_eq, ha] at hs'
    refine ⟨_, hs'.2.2, ?_⟩
    rw [chartIn (hW hs'.2.2), mkEq]
    exact ⟨hy, hs'.2.1, rfl⟩
  | succ k ih =>
    intro y hy hs
    have hup : up y = parentOf (n + k) y.cell := upSucc hy
    have hps : up y ∈ sector n a W := by
      refine ⟨by rw [lvlUp]; omega, ?_⟩
      rw [ancUp (by omega)]
      exact hs.2
    obtain ⟨t, hts, htc, hWt, hyt⟩ := ih (up y) (by rw [lvlUp]; omega) hps
    rcases y with ⟨l, b, w, hsp, hm⟩
    dsimp only at hy hup
    subst hy
    let T := chart (n + (k + 1)) b '' closedBall 0 1
    have hT : IsPreconnected T :=
      (convex_closedBall _ _).isPreconnected.image _ (continuousChart _ _).continuousOn
    obtain ⟨u, hu⟩ := (NormedSpace.sphere_nonempty (x := (0 : E (n + (k + 1))))).mpr
      (show (0 : ℝ) ≤ 1 from zero_le_one)
    have hpT : up ⟨n + k + 1, b, w, hsp, hm⟩ ∈ T := by
      refine ⟨u, sphere_subset_closedBall hu, ?_⟩
      exact (chartOut (n := n + k) (Set.disjoint_left.mp sphere_disjoint_ball hu)).trans hup.symm
    refine ⟨t ∪ T, union_subset hts ?_, htc.union _ hyt hpT hT, hWt.trans subset_union_left,
      Or.inr (memOwn ⟨n + (k + 1), b, w, hsp, hm⟩)⟩
    rintro _ ⟨v, -, rfl⟩
    exact (sectorAbove n (n + k) a b W (by omega) v).2 (hup ▸ hps)

/-- A sector over a preconnected subset of the ball is preconnected. -/
theorem sectorPreconnected (n a : ℕ) {W : Set (E n)} (hW : W ⊆ B n) (hc : IsPreconnected W) :
    IsPreconnected (sector n a W) := by
  rcases W.eq_empty_or_nonempty with rfl | ⟨w₀, hw₀⟩
  · convert isPreconnected_empty
    exact eq_empty_of_forall_notMem fun x hx ↦ hx.2.2
  refine isPreconnected_of_forall (chart n a w₀) fun y hy ↦ ?_
  obtain ⟨t, hts, htc, hWt, hyt⟩ :=
    chainStep n a W hW hc (y.lvl - n) y (by have := hy.1; omega) hy
  exact ⟨t, hts, hWt ⟨w₀, hw₀, rfl⟩, hyt, htc⟩

/-- A punctured ball is covered by two preconnected subsets avoiding the centre. -/
theorem punct (n : ℕ) (u : E n) (hu : u ∈ B n) :
    ∃ W₁ W₂ : Set (E n), W₁ ⊆ B n ∧ W₂ ⊆ B n ∧ IsPreconnected W₁ ∧ IsPreconnected W₂ ∧
      u ∉ W₁ ∧ u ∉ W₂ ∧ B n \ {u} ⊆ W₁ ∪ W₂ := by
  rcases Nat.lt_or_ge n 2 with hn | hn
  · interval_cases n
    · refine ⟨∅, ∅, empty_subset _, empty_subset _, isPreconnected_empty, isPreconnected_empty,
        notMem_empty _, notMem_empty _, fun w hw ↦ (hw.2 (Subsingleton.elim w u)).elim⟩
    · have hlin : IsLinearMap ℝ (fun w : E 1 ↦ w 0) := (LinearMap.proj (R := ℝ) 0).isLinear
      refine ⟨B 1 ∩ {w | w 0 < u 0}, B 1 ∩ {w | u 0 < w 0}, inter_subset_left,
        inter_subset_left, ((convex_ball _ _).inter (convex_halfSpace_lt hlin _)).isPreconnected,
        ((convex_ball _ _).inter (convex_halfSpace_gt hlin _)).isPreconnected,
        fun h ↦ lt_irrefl (u 0) h.2, fun h ↦ lt_irrefl (u 0) h.2, fun w hw ↦ ?_⟩
      have hne : w 0 ≠ u 0 := fun he ↦ hw.2 (funext fun i ↦ by
        rw [Subsingleton.elim i 0]; exact he)
      rcases hne.lt_or_gt with h | h
      · exact Or.inl ⟨hw.1, h⟩
      · exact Or.inr ⟨hw.1, h⟩
  · let e : E n ≃ₜ B n := Homeomorph.unitBall
    let u' := e.symm ⟨u, hu⟩
    have hr : 1 < Module.rank ℝ (E n) := by
      rw [rank_fin_fun]
      exact_mod_cast hn
    have hcon := (isConnected_compl_singleton_of_one_lt_rank hr u').isPreconnected.image
      (fun z ↦ (e z : E n)) (continuous_subtypeVal.comp e.continuous).continuousOn
    have heq : (fun z ↦ (e z : E n)) '' {u'}ᶜ = B n \ {u} := by
      ext w
      constructor
      · rintro ⟨z, hz, rfl⟩
        refine ⟨(e z).property, fun he ↦ hz ?_⟩
        rw [mem_singleton_iff] at he ⊢
        exact (e.symm_apply_eq.2 (Subtype.ext he).symm).symm
      · rintro ⟨hw, hwu⟩
        refine ⟨e.symm ⟨w, hw⟩, fun he ↦ hwu ?_, by simp⟩
        rw [mem_singleton_iff] at he ⊢
        have := congrArg (fun z ↦ (e z : E n)) he
        simpa [u'] using this
    rw [heq] at hcon
    exact ⟨B n \ {u}, B n \ {u}, sdiff_subset, sdiff_subset, hcon, hcon,
      fun h ↦ h.2 rfl, fun h ↦ h.2 rfl, subset_union_left⟩

/-! ### Counting branches at a point -/

/-- `x` is the marked point with index `j` of its cell. -/
def IsMarked (x : Pt) (j : ℕ) : Prop := mult x.lvl x.cell j ≠ 0 ∧ mark x.lvl j = x.pos

/-- There are `N` pairwise disjoint open sets, none closed, each made closed by adjoining `x`. -/
def Cnt (x : Pt) (N : ℕ) : Prop :=
  ∃ U : Fin N → Set Pt, Pairwise (fun i j ↦ Disjoint (U i) (U j)) ∧
    ∀ i, IsOpen (U i) ∧ ¬IsClosed (U i) ∧ IsClosed (insert x (U i))

/-- The count is preserved by homeomorphisms. -/
theorem cntHomeo (h : Pt ≃ₜ Pt) {x : Pt} {N : ℕ} (hx : Cnt x N) : Cnt (h x) N := by
  obtain ⟨U, hd, hU⟩ := hx
  refine ⟨fun i ↦ h '' U i, fun i j hij ↦ (disjoint_image_iff h.injective).2 (hd hij), fun i ↦
    ⟨h.isOpenMap _ (hU i).1, fun hc ↦ (hU i).2.1 (h.isClosed_image.1 hc), ?_⟩⟩
  rw [← image_insert_eq]
  exact h.isClosed_image.2 (hU i).2.2

/-- The cell of level `n + 1` attached as copy `i` at the marked point `j` of cell `c`. -/
def child (n c j : ℕ) (i : Fin (mult n c j)) : ℕ := (att n).symm ⟨c, j, i⟩

/-- A cell of the next level with everything attached to it. -/
def branch (n a : ℕ) : Set Pt := sector (n + 1) a (B (n + 1))

/-- The cells attached at a marked point are attached at that point. -/
theorem parentOfChild {x : Pt} {j : ℕ} (hj : IsMarked x j) (i : Fin (mult x.lvl x.cell j)) :
    parentOf x.lvl (child x.lvl x.cell j i) = x := by
  have hatt : att x.lvl (child x.lvl x.cell j i) = ⟨x.cell, j, i⟩ :=
    (att x.lvl).apply_symm_apply _
  unfold parentOf
  rw [mkEq]
  refine ⟨rfl, by rw [hatt], ?_⟩
  rw [hatt]
  exact hj.2.symm

/-- A branch is not closed. -/
theorem branchNotClosed (n a : ℕ) : ¬IsClosed (branch n a) := by
  intro h
  have hc := (closedIff _).mp h (n + 1) a
  rw [branch, preimageOwn, inter_self] at hc
  obtain ⟨u, hu⟩ := (NormedSpace.sphere_nonempty (x := (0 : E (n + 1)))).mpr
    (show (0 : ℝ) ≤ 1 from zero_le_one)
  apply Set.disjoint_left.mp sphere_disjoint_ball hu
  change u ∈ B (n + 1)
  rw [← hc.closure_eq, closure_ball _ one_ne_zero]
  exact sphere_subset_closedBall hu

/-- Adjoining the attaching point makes a branch closed. -/
theorem branchClosedInsert (n a : ℕ) : IsClosed (insert (parentOf n a) (branch n a)) := by
  rw [closedIff]
  intro m d
  by_cases h : (m, d) = (n + 1, a)
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h.symm
    suffices chart (n + 1) a ⁻¹' insert (parentOf n a) (branch n a) = univ by
      rw [this]; exact isClosed_univ
    apply eq_univ_of_forall
    intro v
    by_cases hv : v ∈ B (n + 1)
    · exact Or.inr ((sectorChart _ _ _ _ _).mpr ⟨hv, rfl, hv⟩)
    exact Or.inl (chartOut hv)
  rw [insert_eq, preimage_union]
  refine (isClosed_singleton.preimage (continuousChart m d)).union ?_
  unfold branch
  rcases preimageOther _ _ _ _ _ h with e | e
  · rw [e]; exact isClosed_empty
  · rw [e]; exact isClosed_univ

/-- The branches at a marked point. -/
theorem cntLower {x : Pt} {j : ℕ} (hj : IsMarked x j) : Cnt x (mult x.lvl x.cell j) := by
  refine ⟨fun i ↦ branch x.lvl (child x.lvl x.cell j i), fun i i' hii ↦ ?_, fun i ↦
    ⟨sectorOpen _ _ isOpen_ball, branchNotClosed _ _, ?_⟩⟩
  · refine Set.disjoint_left.mpr fun y h1 h2 ↦ hii ?_
    have := (att _).symm.injective (h1.2.1.symm.trans h2.2.1)
    simpa using this
  · have := branchClosedInsert x.lvl (child x.lvl x.cell j i)
    rwa [parentOfChild hj] at this

/-- A cell attached at a point is attached at a marked index of that point. -/
theorem childMarked {x : Pt} {a : ℕ} (h : parentOf x.lvl a = x) :
    IsMarked x (att x.lvl a).2.1 ∧ (att x.lvl a).1 = x.cell := by
  unfold parentOf at h
  obtain ⟨-, hc, hp⟩ := (mkEq _ x).1 h
  revert hc hp
  generalize att x.lvl a = p
  rcases p with ⟨c, j, i⟩
  rintro hc hp
  exact ⟨⟨by rw [hc]; exact Nat.pos_iff_ne_zero.1 i.pos, hp.symm⟩, hc.symm⟩

/-- Cells of the next level are determined by cell, marked index and copy. -/
theorem attExt {n a a' : ℕ} (h1 : (att n a).1 = (att n a').1)
    (h2 : (att n a).2.1 = (att n a').2.1) (h3 : ((att n a).2.2 : ℕ) = (att n a').2.2) :
    a = a' := by
  apply (att n).injective
  revert h1 h2 h3
  generalize att n a = p
  generalize att n a' = q
  obtain ⟨c, j, i⟩ := p
  obtain ⟨c', j', i'⟩ := q
  rintro h1 h2 h3
  dsimp only at h1 h2 h3
  subst h1 h2
  rw [Fin.ext h3]

/-- The position of an ancestor lies in the open ball. -/
theorem ancMem (y : Pt) {n : ℕ} (h : n ≤ y.lvl) : res n (anc y n).coord ∈ B n := by
  have hl := lvlAnc y h
  revert hl
  generalize anc y n = z
  rintro rfl
  exact z.mem

/-- The ancestor one level lower is the attaching point of the ancestor. -/
theorem ancPred (y : Pt) {n : ℕ} (h : n + 1 ≤ y.lvl) : anc y n = up (anc y (n + 1)) := by
  unfold anc
  rw [show y.lvl - n = (y.lvl - (n + 1)) + 1 by omega, iterate_succ_apply']

/-- Counting an injection into two extra values and an initial segment. -/
theorem countBound {N m : ℕ} (ψ : Fin N → Fin 2 ⊕ ℕ) (hψ : Injective ψ)
    (hm : ∀ i a, ψ i = Sum.inr a → a < m) : N ≤ m + 2 := by
  classical
  let S : Finset (Fin 2 ⊕ ℕ) := (Finset.univ.map Embedding.inl) ∪
    ((Finset.range m).map Embedding.inr)
  have hS : Finset.univ.image ψ ⊆ S := by
    intro p hp
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hp
    rcases hi : ψ i with k | a
    · exact Finset.mem_union_left _ (Finset.mem_map_of_mem _ (Finset.mem_univ k))
    · exact Finset.mem_union_right _ (Finset.mem_map_of_mem _
        (Finset.mem_range.2 (hm i a hi)))
  have h1 := Finset.card_le_card hS
  rw [Finset.card_image_of_injective _ hψ, Finset.card_univ, Fintype.card_fin] at h1
  have h2 : S.card ≤ 2 + m := by
    refine (Finset.card_union_le _ _).trans ?_
    simp
  omega

/-- At most two more sets than branches. -/
theorem cntUpper {x : Pt} {N : ℕ} (hx : Cnt x N) :
    N ≤ 2 ∨ ∃ j, IsMarked x j ∧ N ≤ mult x.lvl x.cell j + 2 := by
  classical
  obtain ⟨U, hd, hU⟩ := hx
  obtain ⟨W₁, W₂, h1B, h2B, h1c, h2c, hu1, hu2, hcov⟩ := punct x.lvl x.pos x.mem
  let piece : Fin 2 ⊕ ℕ → Set Pt := Sum.elim
    (fun k ↦ if k = 0 then sector x.lvl x.cell W₁ else sector x.lvl x.cell W₂)
    (fun a ↦ branch x.lvl a)
  have hpc (p) : IsPreconnected (piece p) := by
    rcases p with k | a
    · by_cases hk : k = 0
      · simp only [piece, Sum.elim_inl, hk, ite_true]
        exact sectorPreconnected _ _ h1B h1c
      · simp only [piece, Sum.elim_inl, hk, ite_false]
        exact sectorPreconnected _ _ h2B h2c
    · exact sectorPreconnected _ _ subset_rfl (convex_ball _ _).isPreconnected
  have hpx (p) : x ∉ piece p := by
    rcases p with k | a
    · by_cases hk : k = 0
      · simp only [piece, Sum.elim_inl, hk, ite_true, memSectorSelf]
        exact hu1
      · simp only [piece, Sum.elim_inl, hk, ite_false, memSectorSelf]
        exact hu2
    · intro h
      have := h.1
      omega
  have hxU (i) : x ∉ U i := fun h ↦ (hU i).2.1 (by rw [← insert_eq_of_mem h]; exact (hU i).2.2)
  have hcl (i) : x ∈ closure (U i) := by
    by_contra hn
    apply (hU i).2.1
    have hs : closure (U i) ⊆ U i := fun z hz ↦
      ((closure_minimal (subset_insert x (U i)) (hU i).2.2) hz).resolve_left
        (fun he ↦ hn (he ▸ hz))
    rw [← closure_subset_iff_isClosed]
    exact hs
  have hN : sector x.lvl x.cell (B x.lvl) ∈ 𝓝 x :=
    (sectorOpen _ _ isOpen_ball).mem_nhds ((memSectorSelf x _).2 x.mem)
  have hmeet (i) : ∃ p, (piece p ∩ U i).Nonempty ∧
      ∀ a, p = Sum.inr a → parentOf x.lvl a = x := by
    obtain ⟨y, hyN, hyU⟩ := mem_closure_iff_nhds.1 (hcl i) _ hN
    have hyx : y ≠ x := fun h ↦ hxU i (h ▸ hyU)
    by_cases hz : res x.lvl (anc y x.lvl).coord = x.pos
    · have hzx : anc y x.lvl = x := eqOfPos (lvlAnc y hyN.1) hyN.2.1 hz
      have hlt : x.lvl + 1 ≤ y.lvl := by
        rcases (Nat.lt_or_eq_of_le hyN.1) with h | h
        · omega
        · exact absurd ((ancEqSelf h.symm).symm.trans hzx) hyx
      refine ⟨Sum.inr (anc y (x.lvl + 1)).cell, ⟨y, ⟨hlt, rfl, ancMem y hlt⟩, hyU⟩, ?_⟩
      rintro a ha
      cases ha
      rw [← upSucc (lvlAnc y hlt), ← ancPred y hlt, hzx]
    · have hw : res x.lvl (anc y x.lvl).coord ∈ W₁ ∪ W₂ := hcov ⟨hyN.2.2, hz⟩
      rcases hw with hw | hw
      · exact ⟨Sum.inl 0, ⟨y, by simpa [piece] using ⟨hyN.1, hyN.2.1, hw⟩, hyU⟩,
          fun _ h ↦ by cases h⟩
      · exact ⟨Sum.inl 1, ⟨y, by simpa [piece] using ⟨hyN.1, hyN.2.1, hw⟩, hyU⟩,
          fun _ h ↦ by cases h⟩
  choose φ hφ hφx using hmeet
  have hsub (i) : piece (φ i) ⊆ U i := by
    refine (hpc _).subset_left_of_subset_union (hU i).1 (hU i).2.2.isOpen_compl
      (disjoint_compl_right_iff_subset.2 (subset_insert _ _)) (fun z hz ↦ ?_) (hφ i)
    by_cases hzU : z ∈ U i
    · exact Or.inl hzU
    · refine Or.inr fun h ↦ ?_
      rcases h with h | h
      · exact hpx _ (h ▸ hz)
      · exact hzU h
  have hinj : Injective φ := by
    intro i i' he
    by_contra hne
    obtain ⟨y, hy, hyU⟩ := hφ i
    exact Set.disjoint_left.mp (hd hne) hyU (hsub i' (he ▸ hy))
  let ψ : Fin N → Fin 2 ⊕ ℕ := fun i ↦ Sum.map id (fun a ↦ ((att x.lvl a).2.2 : ℕ)) (φ i)
  have hψ : Injective ψ := by
    intro i i' he
    apply hinj
    rcases h1 : φ i with k | a <;> rcases h2 : φ i' with k' | a' <;>
      simp only [ψ, h1, h2, Sum.map_inl, Sum.map_inr, Sum.inl.injEq, Sum.inr.injEq, id,
        reduceCtorEq] at he
    · rw [he]
    · obtain ⟨m1, c1⟩ := childMarked (hφx i a h1)
      obtain ⟨m2, c2⟩ := childMarked (hφx i' a' h2)
      rw [attExt (c1.trans c2.symm) (markUnique m1.1 m2.1 (m1.2.trans m2.2.symm)) he]
  by_cases hm : ∃ i a, φ i = Sum.inr a
  · obtain ⟨i₀, a₀, h₀⟩ := hm
    obtain ⟨hmk, hc0⟩ := childMarked (hφx i₀ a₀ h₀)
    refine Or.inr ⟨_, hmk, countBound ψ hψ fun i b hb ↦ ?_⟩
    rcases h1 : φ i with k | a
    · simp [ψ, h1] at hb
    · simp only [ψ, h1, Sum.map_inr, Sum.inr.injEq] at hb
      obtain ⟨m1, c1⟩ := childMarked (hφx i a h1)
      have hj := markUnique m1.1 hmk.1 (m1.2.trans hmk.2.symm)
      rw [← hb]
      revert c1 hj
      generalize att x.lvl a = p
      rcases p with ⟨c, j, i⟩
      rintro rfl rfl
      exact i.isLt
  · push Not at hm
    have := countBound (m := 0) ψ hψ fun i a ha ↦ by
      rcases h1 : φ i with k | b
      · simp [ψ, h1] at ha
      · exact (hm i b h1).elim
    exact Or.inl (by simpa using this)

/-! ### Rigidity -/

/-- Every autohomeomorphism fixes every marked point. -/
theorem fixMarked (h : Pt ≃ₜ Pt) {x : Pt} {j : ℕ} (hj : IsMarked x j) : h x = x := by
  obtain ⟨m, hm⟩ := multFour hj.1
  rcases cntUpper (cntHomeo h (cntLower hj)) with hle | ⟨j', hj', hle⟩
  · omega
  obtain ⟨m', hm'⟩ := multFour hj'.1
  have hback := cntHomeo h.symm (cntLower hj')
  rw [h.symm_apply_apply] at hback
  rcases cntUpper hback with hle' | ⟨j'', hj'', hle'⟩
  · omega
  obtain rfl : j'' = j := markUnique hj''.1 hj.1 (hj''.2.trans hj.2.symm)
  have heq : mult (h x).lvl (h x).cell j' = mult x.lvl x.cell j'' := by omega
  obtain ⟨hl, hc, hjj⟩ := multInj hj'.1 hj''.1 heq
  have hp := hj'.2
  unfold Pt.pos at hp
  rw [hl] at hp
  exact eqOfPos hl hc (hp.symm.trans (hjj ▸ hj''.2))

/-- The marked points. -/
def marked : Set Pt := {x | ∃ j, IsMarked x j}

/-- The marked points are dense. -/
theorem markedDense : Dense marked := by
  refine dense_iff_inter_open.2 fun U hU ⟨x, hx⟩ ↦ ?_
  have hO : IsOpen (chart x.lvl x.cell ⁻¹' U ∩ B x.lvl) :=
    ((openIff U).1 hU _ _).inter isOpen_ball
  have hxO : x.pos ∈ chart x.lvl x.cell ⁻¹' U ∩ B x.lvl :=
    ⟨by rw [mem_preimage, chartIn (v := x.pos) x.mem, mkSelf]; exact hx, x.mem⟩
  obtain ⟨_, ⟨hjU, hjB⟩, j, rfl⟩ := mem_closure_iff.1 (markDense _ x.mem) _ hO hxO
  obtain ⟨j', hj', he⟩ := existsFirst x.lvl x.cell j
  refine ⟨chart x.lvl x.cell (mark x.lvl j), hjU, j', ?_⟩
  rw [chartIn hjB]
  exact ⟨hj', by rw [mkPos]; exact he⟩

/-- There are countably many marked points. -/
theorem markedCountable : marked.Countable := by
  refine (countable_range fun p : ℕ × ℕ × ℕ ↦ chart p.1 p.2.1 (mark p.1 p.2.2)).mono ?_
  rintro x ⟨j, hj⟩
  refine ⟨(x.lvl, x.cell, j), ?_⟩
  dsimp only
  rw [hj.2, chartIn (v := x.pos) x.mem, mkSelf]

/-- The complex is rigid. -/
theorem rigidSpace : RigidSpace Pt := by
  refine ⟨fun h ↦ ?_⟩
  have := Continuous.ext_on markedDense h.continuous continuous_id
    fun x ⟨_, hj⟩ ↦ fixMarked h hj
  exact Homeomorph.ext fun x ↦ congrFun this x

/-- The complex is uncountable. -/
theorem notCountable : ¬(univ : Set Pt).Countable := by
  intro hc
  have : Countable Pt := countable_univ_iff.1 hc
  have hmem (t : Ioo (-1 : ℝ) 1) : (fun _ ↦ (t : ℝ) : E 1) ∈ B 1 := by
    rw [mem_ball, dist_zero_right, pi_norm_lt_iff one_pos]
    intro
    rw [Real.norm_eq_abs, abs_lt]
    exact t.property
  let g : Ioo (-1 : ℝ) 1 → Pt := fun t ↦ mk 1 0 _ (hmem t)
  have hg : Injective g := by
    intro t t' he
    have := congrArg (fun x : Pt ↦ x.coord 0) he
    exact Subtype.ext (by simpa [g, mk, ext] using this)
  have : Countable (Ioo (-1 : ℝ) 1) := hg.countable
  have h := Cardinal.mk_le_aleph0 (α := Ioo (-1 : ℝ) 1)
  rw [Cardinal.mk_Ioo_real (by norm_num)] at h
  exact absurd h (not_le.2 Cardinal.aleph0_lt_continuum)

/-- The complex is not countable dense homogeneous. -/
theorem notCountableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace Pt := by
  rintro ⟨hc⟩
  obtain ⟨x, hx⟩ : ∃ x, x ∉ marked := by
    by_contra! h
    exact notCountable (markedCountable.mono fun x _ ↦ h x)
  obtain ⟨h, hh⟩ := hc marked (insert x marked) markedCountable markedDense
    (markedCountable.insert x) (markedDense.mono (subset_insert _ _))
  have hid : (Homeomorph.refl Pt : Pt → Pt) = id := rfl
  rw [rigidSpace.out h, hid, image_id] at hh
  exact hx (hh ▸ mem_insert x marked)

end TopologyByExample.SeparableRigidCW
