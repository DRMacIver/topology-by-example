/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecificLimits.Basic
public import TopologyByExample.Theorems.SparseTwin008

/-!
# `TopologyByExample.Theorems.MillerStripGraphs`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.MillerGraphStages
section _Consolidated_001

/-!
# Recursive graph stages with retained avoidance radii

Each finite stage stores exact graph points in the prescribed dense set and
an avoidance margin for its newest forbidden point. Extensions preserve
all old graph points and all stored margins, while making a perturbation
small enough for every earlier geometric tail bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MillerGraphs

variable {X : Type*} [TopologicalSpace X]

/-- A finite graph approximation with exact pins and a new positive avoidance margin. -/
structure Stage (T : Set (X × ℝ)) (q : ℕ → X × ℝ) (n : ℕ) where
  /-- The actual continuous graph function. -/
  map : C(X, ℝ)
  /-- Finitely many exact points already required to remain on the graph. -/
  pins : Finset (X × ℝ)
  /-- Every retained point lies in the prescribed set. -/
  pins_mem : ∀ p ∈ pins, p ∈ T
  /-- The graph contains every retained point exactly. -/
  pins_eq : ∀ p ∈ pins, map p.1 = p.2
  /-- Positive radii retained for all earlier stages. -/
  radius : ℕ → ℝ
  /-- All stored radii are positive. -/
  radius_pos : ∀ i, 0 < radius i
  /-- The current forbidden point is separated by more than twice its stored radius. -/
  avoids : 2 * radius n < dist (map (q n).1) (q n).2

variable [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X]

/-- Start arbitrarily close to a supplied function, with enough spare room for the uniform tail. -/
theorem exists_initial_stage (T : Set (X × ℝ)) (q : ℕ → X × ℝ) (f : C(X, ℝ))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ P : Stage T q 0, dist P.map f + P.radius 0 < ε := by
  classical
  obtain ⟨g, hgf, hgq, _⟩ := exists_pinned_avoid f ∅ (by simp) (q 0) (by simp)
    (half_pos hε)
  let r : ℝ := min (ε / 4) (dist (g (q 0).1) (q 0).2 / 4)
  have hgap : 0 < dist (g (q 0).1) (q 0).2 := dist_pos.mpr hgq
  have hr : 0 < r := lt_min (by positivity) (by positivity)
  have hrg : r ≤ dist (g (q 0).1) (q 0).2 / 4 := min_le_right _ _
  have hrε : r ≤ ε / 4 := min_le_left _ _
  refine ⟨{ map := g
            pins := ∅
            pins_mem := by simp
            pins_eq := by simp
            radius := fun _ ↦ r
            radius_pos := fun _ ↦ hr
            avoids := by linarith }, ?_⟩
  dsimp
  linarith

/-- Extend by an exact dense-set hit and a forbidden-point avoidance, retaining old bounds. -/
theorem exists_next_stage (T : Set (X × ℝ)) (hT : Dense T) (q : ℕ → X × ℝ)
    (hq : ∀ n, q n ∉ T) (n : ℕ) (P : Stage T q n)
    {U : Set X} (hU : IsOpen U) (hUne : U.Nonempty) :
    ∃ Q : Stage T q (n + 1),
      (∀ i, i ≤ n → Q.radius i = P.radius i) ∧ P.pins ⊆ Q.pins ∧
      (∀ i, i ≤ n → dist P.map Q.map ≤ P.radius i / 2 / 2 ^ n) ∧
      ∃ p ∈ Q.pins, p.1 ∈ U := by
  classical
  let δ : Fin (n + 1) → ℝ := fun i ↦ P.radius i / 2 / 2 ^ n
  have hδ (i : Fin (n + 1)) : 0 < δ i := by
    have := P.radius_pos i
    dsimp [δ]
    positivity
  let η : ℝ := Finset.univ.inf' Finset.univ_nonempty δ
  have hη : 0 < η := (Finset.lt_inf'_iff _).mpr fun i _ ↦ hδ i
  obtain ⟨g, p, hpT, hpU, hgp, hgdist, hgq, hgF⟩ := exists_pinned_hit_avoid T hT
    P.map P.pins P.pins_mem P.pins_eq hU hUne (q (n + 1)) (hq (n + 1)) hη
  let r : ℝ := dist (g (q (n + 1)).1) (q (n + 1)).2 / 4
  have hr : 0 < r := div_pos (dist_pos.mpr hgq) (by norm_num)
  let Q : Stage T q (n + 1) :=
    { map := g
      pins := insert p P.pins
      pins_mem := by
        intro z hz
        rcases Finset.mem_insert.mp hz with rfl | hz
        · exact hpT
        · exact P.pins_mem z hz
      pins_eq := by
        intro z hz
        rcases Finset.mem_insert.mp hz with rfl | hz
        · exact hgp
        · exact hgF z hz
      radius := Function.update P.radius (n + 1) r
      radius_pos := by
        intro i
        by_cases hi : i = n + 1
        · simp only [hi, Function.update_self]; exact hr
        · simpa only [Function.update_of_ne hi] using P.radius_pos i
      avoids := by
        simp only [Function.update_self]
        dsimp [r] at hr ⊢
        linarith }
  refine ⟨Q, (fun i hi ↦ Function.update_of_ne (by omega) _ _), ?_, ?_, ?_⟩
  · exact Finset.subset_insert _ _
  · intro i hi
    rw [dist_comm]
    exact hgdist.le.trans (Finset.inf'_le δ (Finset.mem_univ (⟨i, by omega⟩ : Fin (n + 1))))
  · exact ⟨p, Finset.mem_insert_self _ _, hpU⟩

end TopologyByExample.MillerGraphs

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.MillerGraphFusion
section _Consolidated_002

/-!
# Uniform fusion constructs a countably avoiding graph

Finite clopen perturbations are chosen with all earlier radii retained.
Their uniform limit avoids every enumerated forbidden point and contains
an exact prescribed-set point in each enumerated open horizontal region.
The limit can be required to approximate any initial continuous function.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.MillerGraphs

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [ZeroDimensionalSpace X] [T1Space X]

/-- An actual uniform limit hits all chosen open regions and avoids all chosen forbidden points. -/
theorem exists_graph_of_sequences (T : Set (X × ℝ)) (hT : Dense T)
    (q : ℕ → X × ℝ) (hq : ∀ n, q n ∉ T) (U : ℕ → Set X)
    (hU : ∀ n, IsOpen (U n)) (hUne : ∀ n, (U n).Nonempty)
    (f : C(X, ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), dist g f < ε ∧ (∀ n, g (q n).1 ≠ (q n).2) ∧
      ∀ n, ∃ x ∈ U n, (x, g x) ∈ T := by
  classical
  obtain ⟨P₀, hP₀⟩ := exists_initial_stage T q f hε
  choose next hradius hpins hstep hhit using fun n (P : Stage T q n) ↦
    exists_next_stage T hT q hq n P (hU n) (hUne n)
  let P : (n : ℕ) → Stage T q n := Nat.rec P₀ next
  let r : ℕ → ℝ := fun i ↦ (P i).radius i
  let u : ℕ → C(X, ℝ) := fun n ↦ (P n).map
  have rpos (i : ℕ) : 0 < r i := (P i).radius_pos i
  have radius_eq (i n : ℕ) (hin : i ≤ n) : (P n).radius i = r i := by
    induction n with
    | zero =>
      have hi : i = 0 := by omega
      subst i
      rfl
    | succ n ih =>
      by_cases he : i = n + 1
      · subst i
        rfl
      · have hn : i ≤ n := by omega
        exact (hradius n (P n) i hn).trans (ih hn)
  have hbound (i n : ℕ) (hin : i ≤ n) : dist (u n) (u (n + 1)) ≤ r i / 2 / 2 ^ n := by
    have h := hstep n (P n) i hin
    rw [radius_eq i n hin] at h
    exact h
  have hcauchy : CauchySeq u := cauchySeq_of_le_geometric_two (C := r 0)
    (fun n ↦ hbound 0 n (Nat.zero_le n))
  obtain ⟨g, hg⟩ := cauchySeq_tendsto_of_complete hcauchy
  have herror (i : ℕ) : dist (u i) g ≤ r i := by
    let v : ℕ → C(X, ℝ) := fun n ↦ u (max i n)
    have hvs (n : ℕ) : dist (v n) (v (n + 1)) ≤ r i / 2 / 2 ^ n := by
      have hr := rpos i
      by_cases hin : i ≤ n
      · simpa only [v, max_eq_right hin, max_eq_right (show i ≤ n + 1 by omega)]
          using hbound i n hin
      · simp only [v, max_eq_left (show n ≤ i by omega),
          max_eq_left (show n + 1 ≤ i by omega), dist_self]
        positivity
    have heq : v =ᶠ[atTop] u := by
      filter_upwards [eventually_ge_atTop i] with n hn
      exact congrArg u (max_eq_right hn)
    have hv : Tendsto v atTop (𝓝 g) := hg.congr' heq.symm
    have hb := dist_le_of_le_geometric_two_of_tendsto₀ (C := r i) hvs hv
    simpa only [v, max_eq_left (Nat.zero_le i)] using hb
  have hretained {i j : ℕ} (hij : i ≤ j) : (P i).pins ⊆ (P j).pins := by
    induction j, hij using Nat.le_induction with
    | base => exact Finset.Subset.refl _
    | succ j hij ih => exact ih.trans (hpins j (P j))
  have hpersistent (i : ℕ) (p : X × ℝ) (hp : p ∈ (P i).pins) : g p.1 = p.2 := by
    have heq : (fun n ↦ u n p.1) =ᶠ[atTop] (fun _ ↦ p.2) := by
      filter_upwards [eventually_ge_atTop i] with n hn
      exact (P n).pins_eq p (hretained hn hp)
    have hlim : Tendsto (fun n ↦ u n p.1) atTop (𝓝 (g p.1)) :=
      (continuous_eval_const p.1).continuousAt.tendsto.comp hg
    exact tendsto_nhds_unique hlim (tendsto_const_nhds.congr' heq.symm)
  refine ⟨g, ?_, ?_, ?_⟩
  · have he := herror 0
    have ht := dist_triangle g (u 0) f
    rw [dist_comm g (u 0)] at ht
    change dist P₀.map f + r 0 < ε at hP₀
    change dist (u 0) f + r 0 < ε at hP₀
    linarith
  · intro n he
    have hsep := (P n).avoids
    have herr := (ContinuousMap.dist_apply_le_dist (q n).1).trans (herror n)
    rw [he] at herr
    change 2 * r n < dist (u n (q n).1) (q n).2 at hsep
    have hr := rpos n
    linarith
  · intro n
    obtain ⟨p, hp, hpU⟩ := hhit n (P n)
    refine ⟨p.1, hpU, ?_⟩
    have he : g p.1 = p.2 := hpersistent (n + 1) p hp
    rw [he]
    exact (P (n + 1)).pins_mem p hp

end TopologyByExample.MillerGraphs

end
end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.MillerDenseGraphs
section _Consolidated_003

/-!
# Continuous graphs with a prescribed dense trace and countable avoidance

Enumerating a nonempty countable basis turns the graph-fusion construction
into density of the exact prescribed-set trace. A disjoint countable set
is avoided point by point, and the resulting graph can approximate any
initial continuous function arbitrarily closely.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MillerGraphs

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [ZeroDimensionalSpace X] [T1Space X] [SecondCountableTopology X] [Nonempty X]

/-- A graph with dense prescribed trace can avoid a nonempty countable disjoint set. -/
theorem exists_dense_trace_graph_of_nonempty (T H : Set (X × ℝ)) (hT : Dense T)
    (hH : H.Countable) (hHne : H.Nonempty) (hdis : Disjoint H T)
    (f : C(X, ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), dist g f < ε ∧ (∀ p ∈ H, g p.1 ≠ p.2) ∧
      Dense {x | (x, g x) ∈ T} := by
  classical
  obtain ⟨q, hq⟩ := hH.exists_eq_range hHne
  have hqH (n : ℕ) : q n ∈ H := hq ▸ mem_range_self n
  obtain ⟨B, hBc, hBempty, hBbasis⟩ := exists_countable_basis X
  have hBne : B.Nonempty := by
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨V, hVB, _, _⟩ := hBbasis.exists_subset_of_mem_open (mem_univ x) isOpen_univ
    exact ⟨V, hVB⟩
  obtain ⟨U, hU⟩ := hBc.exists_eq_range hBne
  have hUB (n : ℕ) : U n ∈ B := hU ▸ mem_range_self n
  obtain ⟨g, hg, havoid, hhit⟩ := exists_graph_of_sequences T hT q
    (fun n ↦ hdis.notMem_of_mem_left (hqH n)) U
    (fun n ↦ hBbasis.isOpen (hUB n))
    (fun n ↦ Set.ne_empty_iff_nonempty.mp (fun he ↦ hBempty (he ▸ hUB n))) f hε
  refine ⟨g, hg, ?_, hBbasis.dense_iff.mpr ?_⟩
  · intro p hp
    obtain ⟨n, rfl⟩ := hq ▸ hp
    exact havoid n
  · intro V hVB _
    obtain ⟨n, rfl⟩ := hU ▸ hVB
    obtain ⟨x, hxU, hxT⟩ := hhit n
    exact ⟨x, hxU, hxT⟩

omit [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X]
  [SecondCountableTopology X] in
/-- A countable prescribed set omits some point in a nonempty product with the real line. -/
theorem exists_point_notMem_countable {T : Set (X × ℝ)} (hT : T.Countable) :
    ∃ p : X × ℝ, p ∉ T := by
  obtain ⟨x⟩ := ‹Nonempty X›
  have hcount : (Prod.snd '' T).Countable := hT.image Prod.snd
  have hne : Prod.snd '' T ≠ univ := fun he ↦ Set.not_countable_univ (he ▸ hcount)
  have hyex : ∃ y, y ∉ Prod.snd '' T := by
    by_contra h
    push Not at h
    exact hne (eq_univ_of_forall h)
  obtain ⟨y, hy⟩ := hyex
  exact ⟨(x, y), fun hp ↦ hy ⟨(x, y), hp, rfl⟩⟩

/-- A graph has dense prescribed countable trace while avoiding a disjoint countable set. -/
theorem exists_dense_trace_graph (T H : Set (X × ℝ)) (hT : Dense T) (hTc : T.Countable)
    (hH : H.Countable) (hdis : Disjoint H T) (f : C(X, ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), dist g f < ε ∧ (∀ p ∈ H, g p.1 ≠ p.2) ∧
      Dense {x | (x, g x) ∈ T} := by
  obtain ⟨p, hp⟩ := exists_point_notMem_countable hTc
  have hd : Disjoint (insert p H) T := disjoint_insert_left.mpr ⟨hp, hdis⟩
  obtain ⟨g, hg, havoid, hdense⟩ := exists_dense_trace_graph_of_nonempty T (insert p H) hT
    (hH.insert p) (insert_nonempty p H) hd f hε
  exact ⟨g, hg, fun q hq ↦ havoid q (mem_insert_of_mem _ hq), hdense⟩

end TopologyByExample.MillerGraphs

end
end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.MillerStripGraphs
section _Consolidated_004

/-!
# Avoiding graphs in a prescribed open strip

Density inside an open horizontal strip is enough to construct a graph
contained in that strip. A temporary dense enlargement outside the strip
allows the uniform-fusion theorem to apply; uniform approximation of the
middle height then ensures that every retained graph point belongs to the
original prescribed set. All countably many forbidden points are avoided.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MillerGraphs

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [ZeroDimensionalSpace X] [T1Space X] [SecondCountableTopology X] [Nonempty X]

omit [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X]
  [SecondCountableTopology X] in
/-- A countable subset cannot fill any open vertical strip. -/
theorem exists_strip_point_notMem {T : Set (X × ℝ)} (hT : T.Countable)
    {a b : ℝ} (hab : a < b) : ∃ p : X × ℝ, p.2 ∈ Ioo a b ∧ p ∉ T := by
  obtain ⟨x⟩ := ‹Nonempty X›
  have hcount := hT.image Prod.snd
  have hex : ∃ y ∈ Ioo a b, y ∉ Prod.snd '' T := by
    by_contra h
    push Not at h
    have hc : (Ioo a b).Countable := hcount.mono h
    exact (not_le_of_gt hab) (Cardinal.Real.Ioo_countable_iff.mp hc)
  obtain ⟨y, hy, hyT⟩ := hex
  exact ⟨(x, y), hy, fun hp ↦ hyT ⟨(x, y), hp, rfl⟩⟩

/-- Construct a continuous graph inside an open strip with dense exact trace and avoidance. -/
theorem exists_graph_in_strip (T H : Set (X × ℝ)) (hTc : T.Countable) (hH : H.Countable)
    (hdis : Disjoint H T) {a b : ℝ} (hab : a < b)
    (hT : {p : X × ℝ | p.2 ∈ Ioo a b} ⊆ closure T) :
    ∃ g : C(X, ℝ), (∀ x, g x ∈ Ioo a b) ∧ (∀ p ∈ H, g p.1 ≠ p.2) ∧
      Dense {x | (x, g x) ∈ T} := by
  classical
  let S : Set (X × ℝ) := {p | p.2 ∈ Ioo a b}
  let D : Set (X × ℝ) := T ∪ Sᶜ
  have hD : Dense D := by
    intro p
    by_cases hp : p ∈ S
    · exact closure_mono subset_union_left (hT hp)
    · exact subset_closure (Or.inr hp)
  obtain ⟨p, hpS, hpT⟩ := exists_strip_point_notMem hTc hab
  let K : Set (X × ℝ) := insert p (H ∩ S)
  have hKc : K.Countable := (hH.mono inter_subset_left).insert p
  have hKne : K.Nonempty := insert_nonempty _ _
  have hKD : Disjoint K D := by
    apply disjoint_left.mpr
    intro z hz hzD
    have hzS : z ∈ S := by
      rcases hz with rfl | hz
      · exact hpS
      · exact hz.2
    have hzT : z ∉ T := by
      rcases hz with rfl | hz
      · exact hpT
      · exact hdis.notMem_of_mem_left hz.1
    exact hzD.elim hzT (fun h ↦ h hzS)
  let f : C(X, ℝ) := ContinuousMap.const X ((a + b) / 2)
  obtain ⟨g, hgf, havoid, hdense⟩ := exists_dense_trace_graph_of_nonempty D K hD
    hKc hKne hKD f (show 0 < (b - a) / 4 by linarith)
  have hgS (x : X) : g x ∈ Ioo a b := by
    have hx := (ContinuousMap.dist_apply_le_dist x).trans_lt hgf
    change dist (g x) ((a + b) / 2) < (b - a) / 4 at hx
    rw [Real.dist_eq, abs_lt] at hx
    constructor <;> linarith [hx.1, hx.2]
  refine ⟨g, hgS, ?_, ?_⟩
  · intro z hz he
    have hzS : z ∈ S := by change z.2 ∈ Ioo a b; rw [← he]; exact hgS z.1
    exact havoid z (mem_insert_of_mem _ ⟨hz, hzS⟩) he
  · apply hdense.mono
    intro x hx
    exact hx.resolve_right (fun h ↦ h (hgS x))

omit [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X]
  [SecondCountableTopology X] [Nonempty X] in
/-- A continuous graph intersects a closed set in a nowhere-dense horizontal set
if that closed set misses a dense exact trace on the graph. -/
theorem isNowhereDense_graph_preimage (g : C(X, ℝ)) {T R : Set (X × ℝ)}
    (hT : Dense {x | (x, g x) ∈ T}) (hR : IsClosed R) (hdis : Disjoint R T) :
    IsNowhereDense ((fun x ↦ (x, g x)) ⁻¹' R) := by
  have hc : Continuous (fun x ↦ (x, g x)) := continuous_id.prodMk g.continuous
  have hclosed : IsClosed ((fun x ↦ (x, g x)) ⁻¹' R) := hR.preimage hc
  rw [IsNowhereDense, hclosed.closure_eq]
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨y, hy, hyT⟩ := hT.inter_open_nonempty _ isOpen_interior ⟨x, hx⟩
  have hyR := interior_subset (s := (fun x ↦ (x, g x)) ⁻¹' R) hy
  exact hdis.notMem_of_mem_left hyR hyT

end TopologyByExample.MillerGraphs

end
end
end _Consolidated_004
