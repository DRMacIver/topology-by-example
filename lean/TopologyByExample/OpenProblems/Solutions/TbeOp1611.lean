/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17

/-!
# TBE-OP-1611: No coarsest Hausdorff topology making a given weak selection continuous

We disprove `Opit2Ch01To17.GutevNoguraCoarsestTopologyForWeakSelection`
(Gutev–Nogura, Open Problems in Topology II, Ch. 17, Question 7, p. 164): there exist an infinite
Hausdorff space `(X, t)` and a continuous weak selection `f : X × X → X` admitting no coarsest
Hausdorff topology `t*` making `f` continuous.

## Counterexample

Take `X = {a, b} ⊔ {c n | n : ℕ} ⊔ {d n | n : ℕ}` with the discrete topology `t = ⊥`, and define
`f(x, y) = if R x y then x else y` from the strict tournament `R` where `a` beats everything else,
everything else beats `b`, `c n` decreases (`R (c n) (c k) ↔ k < n`), `d m` increases
(`R (d k) (d m) ↔ k < m`), and between `c` and `d` there is a diagonal twist:
`R (c n) (d m) ↔ n ≠ m` and `R (d m) (c n) ↔ m = n`.

Both Hausdorff topologies `t₁` (`c n → a`, all other points isolated) and `t₂` (`d m → b`, all
other points isolated) make `f` continuous. Any Hausdorff topology `t*` coarser than both `t₁` and
`t₂` forces `c n → a` and `d n → b` in `t*`, contradicting `t*`-continuity of `f` at `(a, b)`
since `f(c n, d n) = d n` while `f(a, b) = a`.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1611

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch01To17
open Set Topology Filter

/-- Countably infinite ground set `{a, b} ⊔ {c n} ⊔ {d n}` for the counterexample. -/
inductive Pt : Type
  | a
  | b
  | c (n : ℕ)
  | d (n : ℕ)
  deriving DecidableEq

instance : Infinite Pt :=
  Infinite.of_injective Pt.c fun _ _ h ↦ Pt.c.inj h

/-- Strict tournament relation with a diagonal twist between `c n` and `d m`. -/
def rel : Pt → Pt → Bool
  | .a, .a => false
  | .a, _ => true
  | .b, _ => false
  | .c _, .a => false
  | .c _, .b => true
  | .c n, .c k => decide (k < n)
  | .c n, .d m => decide (n ≠ m)
  | .d _, .a => false
  | .d _, .b => true
  | .d m, .c n => decide (m = n)
  | .d k, .d m => decide (k < m)

/-- The symmetric weak selection induced by `rel`. -/
def sel (p : Pt × Pt) : Pt :=
  if rel p.1 p.2 then p.1 else p.2

lemma sel_comm (x y : Pt) : sel (x, y) = sel (y, x) := by
  cases x <;> cases y <;> simp only [sel, rel, Bool.false_eq_true, ↓reduceIte,
    decide_eq_true_eq]
  · rename_i n k
    split_ifs <;> try rfl
    · omega
    · congr 1; omega
  · rename_i n m
    split_ifs <;> simp_all [eq_comm]
  · rename_i m n
    split_ifs <;> simp_all [eq_comm]
  · rename_i k m
    split_ifs <;> try rfl
    · omega
    · congr 1; omega

lemma sel_mem (x y : Pt) : sel (x, y) = x ∨ sel (x, y) = y := by
  unfold sel
  split_ifs
  · exact Or.inl rfl
  · exact Or.inr rfl

/-- Hausdorff topology `t₁` on `Pt` in which `c n → a` and every point `≠ a` is isolated. -/
@[instance_reducible]
def t1 : TopologicalSpace Pt where
  IsOpen U := Pt.a ∈ U → {n : ℕ | Pt.c n ∉ U}.Finite
  isOpen_univ _ := by simp
  isOpen_inter U V hU hV hmem := by
    have hsub : {n : ℕ | Pt.c n ∉ U ∩ V} ⊆ {n : ℕ | Pt.c n ∉ U} ∪ {n : ℕ | Pt.c n ∉ V} := by
      intro n hn
      by_cases h1 : Pt.c n ∈ U
      · exact Or.inr fun h2 ↦ hn ⟨h1, h2⟩
      · exact Or.inl h1
    exact ((hU hmem.1).union (hV hmem.2)).subset hsub
  isOpen_sUnion S hS hmem := by
    obtain ⟨U, hUS, haU⟩ := mem_sUnion.mp hmem
    refine (hS U hUS haU).subset fun n hn hU ↦ hn (mem_sUnion.mpr ⟨U, hUS, hU⟩)

lemma isOpen_t1_singleton_of_ne_a {x : Pt} (hx : x ≠ Pt.a) : @IsOpen Pt t1 {x} :=
  fun ha ↦ False.elim (hx (mem_singleton_iff.mp ha).symm)

lemma isOpen_t1_tail (N : ℕ) : @IsOpen Pt t1 ({Pt.a} ∪ {x : Pt | ∃ n, N < n ∧ x = Pt.c n}) := by
  intro _
  refine (finite_le_nat N).subset fun n hn ↦ ?_
  by_contra hgt
  exact hn (Or.inr ⟨n, not_le.mp hgt, rfl⟩)

lemma t1_sep_a {y : Pt} (hy : y ≠ Pt.a) :
    ∃ U V : Set Pt, @IsOpen Pt t1 U ∧ @IsOpen Pt t1 V ∧ Pt.a ∈ U ∧ y ∈ V ∧ Disjoint U V := by
  cases y with
  | a => exact False.elim (hy rfl)
  | b =>
    refine ⟨{Pt.a} ∪ {z : Pt | ∃ n, 0 < n ∧ z = Pt.c n}, {Pt.b},
      isOpen_t1_tail 0, isOpen_t1_singleton_of_ne_a (by rintro ⟨⟩), Or.inl rfl, rfl, ?_⟩
    rw [Set.disjoint_left]
    rintro z (rfl | ⟨n, _, rfl⟩) hz <;> cases hz
  | c k =>
    refine ⟨{Pt.a} ∪ {z : Pt | ∃ n, k < n ∧ z = Pt.c n}, {Pt.c k},
      isOpen_t1_tail k, isOpen_t1_singleton_of_ne_a (by rintro ⟨⟩), Or.inl rfl, rfl, ?_⟩
    rw [Set.disjoint_left]
    rintro z (rfl | ⟨n, hn, rfl⟩) hz
    · cases hz
    · exact Nat.ne_of_gt hn (Pt.c.inj (mem_singleton_iff.mp hz))
  | d m =>
    refine ⟨{Pt.a} ∪ {z : Pt | ∃ n, 0 < n ∧ z = Pt.c n}, {Pt.d m},
      isOpen_t1_tail 0, isOpen_t1_singleton_of_ne_a (by rintro ⟨⟩), Or.inl rfl, rfl, ?_⟩
    rw [Set.disjoint_left]
    rintro z (rfl | ⟨n, _, rfl⟩) hz <;> cases hz

lemma t2Space_t1 : @T2Space Pt t1 := by
  let : TopologicalSpace Pt := t1
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases hx : x = Pt.a
  · subst hx; exact t1_sep_a hxy.symm
  · by_cases hy : y = Pt.a
    · subst hy
      obtain ⟨U, V, hUo, hVo, haU, hxV, hdisj⟩ := t1_sep_a hx
      exact ⟨V, U, hVo, hUo, hxV, haU, hdisj.symm⟩
    · exact ⟨{x}, {y}, isOpen_t1_singleton_of_ne_a hx, isOpen_t1_singleton_of_ne_a hy,
        rfl, rfl, disjoint_singleton.mpr hxy⟩

/-- Helper for `t₁`-continuity at `(a, y)` when `y ≠ a`. -/
lemma continuousAt_t1_a_left {y : Pt} (hy : y ≠ Pt.a) :
    @ContinuousAt (Pt × Pt) Pt (@instTopologicalSpaceProd Pt Pt t1 t1) t1 sel (Pt.a, y) := by
  let : TopologicalSpace Pt := t1
  have hfa : sel (Pt.a, y) = Pt.a := by cases y <;> simp [sel, rel] at *
  rw [continuousAt_def, hfa]
  intro U hU
  obtain ⟨W, hWsub, hWo, haW⟩ := mem_nhds_iff.mp hU
  let k : ℕ := match y with
    | .a => 0
    | .b => 0
    | .c n => n
    | .d m => m
  let T : Set Pt := {Pt.a} ∪ {z : Pt | ∃ n, k < n ∧ z = Pt.c n}
  have hVo : IsOpen (W ∩ T) := hWo.inter (isOpen_t1_tail k)
  have hmem : (Pt.a, y) ∈ (W ∩ T) ×ˢ ({y} : Set Pt) := ⟨⟨haW, Or.inl rfl⟩, rfl⟩
  refine mem_of_superset ((hVo.prod (isOpen_t1_singleton_of_ne_a hy)).mem_nhds hmem) ?_
  rintro ⟨u, v⟩ ⟨⟨huW, huT⟩, hv⟩
  change v = y at hv
  subst hv
  change sel (u, v) ∈ U
  rcases huT with rfl | ⟨n, hn, rfl⟩
  · exact hWsub (hfa.symm ▸ huW)
  · have hsel : sel (Pt.c n, v) = Pt.c n := by
      cases v with
      | a => exact False.elim (hy rfl)
      | b => rfl
      | c j => simp [sel, rel, k] at hn ⊢; omega
      | d m => simp [sel, rel, k] at hn ⊢; omega
    exact hWsub (hsel.symm ▸ huW)

lemma continuous_t1_sel :
    @Continuous (Pt × Pt) Pt (@instTopologicalSpaceProd Pt Pt t1 t1) t1 sel := by
  let : TopologicalSpace Pt := t1
  rw [continuous_iff_continuousAt]
  rintro ⟨x, y⟩
  by_cases hx : x = Pt.a
  · subst hx
    by_cases hy : y = Pt.a
    · subst hy
      rw [continuousAt_def]
      intro U hU
      have hfa : sel (Pt.a, Pt.a) = Pt.a := rfl
      rw [hfa] at hU
      obtain ⟨W, hWsub, hWo, haW⟩ := mem_nhds_iff.mp hU
      refine mem_of_superset ((hWo.prod hWo).mem_nhds ⟨haW, haW⟩) ?_
      rintro ⟨u, v⟩ ⟨hu, hv⟩
      change sel (u, v) ∈ U
      rcases sel_mem u v with h | h
      · rw [h]; exact hWsub hu
      · rw [h]; exact hWsub hv
    · exact continuousAt_t1_a_left hy
  · by_cases hy : y = Pt.a
    · subst hy
      have hswap : sel = sel ∘ Prod.swap := by
        funext ⟨u, v⟩; exact sel_comm u v
      rw [hswap]
      exact ContinuousAt.comp (g := sel) (f := Prod.swap)
        (continuousAt_t1_a_left hx) continuous_swap.continuousAt
    · rw [continuousAt_def]
      intro U hU
      have ho : IsOpen ({x} ×ˢ {y} : Set (Pt × Pt)) :=
        (isOpen_t1_singleton_of_ne_a hx).prod (isOpen_t1_singleton_of_ne_a hy)
      refine mem_of_superset (ho.mem_nhds ⟨rfl, rfl⟩) ?_
      rintro ⟨u, v⟩ ⟨hu, hv⟩
      change u = x at hu
      change v = y at hv
      subst hu; subst hv
      change sel (u, v) ∈ U
      exact mem_of_mem_nhds hU

/-- Hausdorff topology `t₂` on `Pt` in which `d m → b` and every point `≠ b` is isolated. -/
@[instance_reducible]
def t2 : TopologicalSpace Pt where
  IsOpen V := Pt.b ∈ V → {m : ℕ | Pt.d m ∉ V}.Finite
  isOpen_univ _ := by simp
  isOpen_inter U V hU hV hmem := by
    have hsub : {m : ℕ | Pt.d m ∉ U ∩ V} ⊆ {m : ℕ | Pt.d m ∉ U} ∪ {m : ℕ | Pt.d m ∉ V} := by
      intro m hm
      by_cases h1 : Pt.d m ∈ U
      · exact Or.inr fun h2 ↦ hm ⟨h1, h2⟩
      · exact Or.inl h1
    exact ((hU hmem.1).union (hV hmem.2)).subset hsub
  isOpen_sUnion S hS hmem := by
    obtain ⟨U, hUS, hbU⟩ := mem_sUnion.mp hmem
    refine (hS U hUS hbU).subset fun m hm hU ↦ hm (mem_sUnion.mpr ⟨U, hUS, hU⟩)

lemma isOpen_t2_singleton_of_ne_b {x : Pt} (hx : x ≠ Pt.b) : @IsOpen Pt t2 {x} :=
  fun hb ↦ False.elim (hx (mem_singleton_iff.mp hb).symm)

lemma isOpen_t2_tail (N : ℕ) : @IsOpen Pt t2 ({Pt.b} ∪ {x : Pt | ∃ m, N < m ∧ x = Pt.d m}) := by
  intro _
  refine (finite_le_nat N).subset fun m hm ↦ ?_
  by_contra hgt
  exact hm (Or.inr ⟨m, not_le.mp hgt, rfl⟩)

lemma t2_sep_b {y : Pt} (hy : y ≠ Pt.b) :
    ∃ U V : Set Pt, @IsOpen Pt t2 U ∧ @IsOpen Pt t2 V ∧ Pt.b ∈ U ∧ y ∈ V ∧ Disjoint U V := by
  cases y with
  | b => exact False.elim (hy rfl)
  | a =>
    refine ⟨{Pt.b} ∪ {z : Pt | ∃ m, 0 < m ∧ z = Pt.d m}, {Pt.a},
      isOpen_t2_tail 0, isOpen_t2_singleton_of_ne_b (by rintro ⟨⟩), Or.inl rfl, rfl, ?_⟩
    rw [Set.disjoint_left]
    rintro z (rfl | ⟨m, _, rfl⟩) hz <;> cases hz
  | c n =>
    refine ⟨{Pt.b} ∪ {z : Pt | ∃ m, 0 < m ∧ z = Pt.d m}, {Pt.c n},
      isOpen_t2_tail 0, isOpen_t2_singleton_of_ne_b (by rintro ⟨⟩), Or.inl rfl, rfl, ?_⟩
    rw [Set.disjoint_left]
    rintro z (rfl | ⟨m, _, rfl⟩) hz <;> cases hz
  | d k =>
    refine ⟨{Pt.b} ∪ {z : Pt | ∃ m, k < m ∧ z = Pt.d m}, {Pt.d k},
      isOpen_t2_tail k, isOpen_t2_singleton_of_ne_b (by rintro ⟨⟩), Or.inl rfl, rfl, ?_⟩
    rw [Set.disjoint_left]
    rintro z (rfl | ⟨m, hm, rfl⟩) hz
    · cases hz
    · exact Nat.ne_of_gt hm (Pt.d.inj (mem_singleton_iff.mp hz))

lemma t2Space_t2 : @T2Space Pt t2 := by
  let : TopologicalSpace Pt := t2
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases hx : x = Pt.b
  · subst hx; exact t2_sep_b hxy.symm
  · by_cases hy : y = Pt.b
    · subst hy
      obtain ⟨U, V, hUo, hVo, hbU, hxV, hdisj⟩ := t2_sep_b hx
      exact ⟨V, U, hVo, hUo, hxV, hbU, hdisj.symm⟩
    · exact ⟨{x}, {y}, isOpen_t2_singleton_of_ne_b hx, isOpen_t2_singleton_of_ne_b hy,
        rfl, rfl, disjoint_singleton.mpr hxy⟩

/-- Helper for `t₂`-continuity at `(x, b)` when `x ≠ b`. -/
lemma continuousAt_t2_b_right {x : Pt} (hx : x ≠ Pt.b) :
    @ContinuousAt (Pt × Pt) Pt (@instTopologicalSpaceProd Pt Pt t2 t2) t2 sel (x, Pt.b) := by
  let : TopologicalSpace Pt := t2
  have hfx : sel (x, Pt.b) = x := by cases x <;> simp [sel, rel] at *
  rw [continuousAt_def, hfx]
  intro U hU
  have hxU : x ∈ U := mem_of_mem_nhds hU
  let k : ℕ := match x with
    | .a => 0
    | .b => 0
    | .c n => n
    | .d j => j
  let T : Set Pt := {Pt.b} ∪ {z : Pt | ∃ m, k < m ∧ z = Pt.d m}
  have ho : IsOpen (({x} : Set Pt) ×ˢ T) :=
    (isOpen_t2_singleton_of_ne_b hx).prod (isOpen_t2_tail k)
  refine mem_of_superset (ho.mem_nhds ⟨rfl, Or.inl rfl⟩) ?_
  rintro ⟨u, v⟩ ⟨hu, hvT⟩
  change u = x at hu
  subst hu
  change sel (u, v) ∈ U
  rcases hvT with rfl | ⟨m, hm, rfl⟩
  · exact hfx.symm ▸ hxU
  · have hsel : sel (u, Pt.d m) = u := by
      cases u with
      | a => rfl
      | b => exact False.elim (hx rfl)
      | c n => simp [sel, rel, k] at hm ⊢; omega
      | d j => simp [sel, rel, k] at hm ⊢; omega
    exact hsel.symm ▸ hxU

lemma continuous_t2_sel :
    @Continuous (Pt × Pt) Pt (@instTopologicalSpaceProd Pt Pt t2 t2) t2 sel := by
  let : TopologicalSpace Pt := t2
  rw [continuous_iff_continuousAt]
  rintro ⟨x, y⟩
  by_cases hy : y = Pt.b
  · subst hy
    by_cases hx : x = Pt.b
    · subst hx
      rw [continuousAt_def]
      intro U hU
      have hfb : sel (Pt.b, Pt.b) = Pt.b := rfl
      rw [hfb] at hU
      obtain ⟨W, hWsub, hWo, hbW⟩ := mem_nhds_iff.mp hU
      refine mem_of_superset ((hWo.prod hWo).mem_nhds ⟨hbW, hbW⟩) ?_
      rintro ⟨u, v⟩ ⟨hu, hv⟩
      change sel (u, v) ∈ U
      rcases sel_mem u v with h | h
      · rw [h]; exact hWsub hu
      · rw [h]; exact hWsub hv
    · exact continuousAt_t2_b_right hx
  · by_cases hx : x = Pt.b
    · subst hx
      have hswap : sel = sel ∘ Prod.swap := by
        funext ⟨u, v⟩; exact sel_comm u v
      rw [hswap]
      exact ContinuousAt.comp (g := sel) (f := Prod.swap)
        (continuousAt_t2_b_right hy) continuous_swap.continuousAt
    · rw [continuousAt_def]
      intro U hU
      have ho : IsOpen ({x} ×ˢ {y} : Set (Pt × Pt)) :=
        (isOpen_t2_singleton_of_ne_b hx).prod (isOpen_t2_singleton_of_ne_b hy)
      refine mem_of_superset (ho.mem_nhds ⟨rfl, rfl⟩) ?_
      rintro ⟨u, v⟩ ⟨hu, hv⟩
      change u = x at hu
      change v = y at hv
      subst hu; subst hv
      change sel (u, v) ∈ U
      exact mem_of_mem_nhds hU

/-- **TBE-OP-1611** is false: `(Pt, ⊥, sel)` admits no coarsest Hausdorff topology making `sel`
continuous. -/
theorem disproved : ¬ Opit2Ch01To17.GutevNoguraCoarsestTopologyForWeakSelection := by
  intro h
  have hdisc_t2 : @T2Space Pt ⊥ := by
    let : TopologicalSpace Pt := ⊥
    have : DiscreteTopology Pt := ⟨rfl⟩
    infer_instance
  have hdisc_cont :
      @Continuous (Pt × Pt) Pt (@instTopologicalSpaceProd Pt Pt ⊥ ⊥) ⊥ sel := by
    let : TopologicalSpace Pt := ⊥
    have : DiscreteTopology Pt := ⟨rfl⟩
    exact continuous_of_discreteTopology
  obtain ⟨tStar, htStar_t2, _, htStar_cont, htStar_max⟩ :=
    h Pt ⊥ sel inferInstance hdisc_t2 hdisc_cont sel_comm sel_mem
  have hle1 : t1 ≤ tStar := htStar_max t1 t2Space_t1 continuous_t1_sel
  have hle2 : t2 ≤ tStar := htStar_max t2 t2Space_t2 continuous_t2_sel
  let : TopologicalSpace Pt := tStar
  have : T2Space Pt := htStar_t2
  obtain ⟨U₀, V₀, hU₀o, hV₀o, haU₀, hbV₀, hdisj⟩ :=
    t2_separation (show Pt.a ≠ Pt.b by rintro ⟨⟩)
  have hpre : IsOpen (sel ⁻¹' U₀) := hU₀o.preimage htStar_cont
  have hab_mem : (Pt.a, Pt.b) ∈ sel ⁻¹' U₀ := by simpa [sel, rel] using haU₀
  obtain ⟨U, V, hUo, hVo, haU, hbV, hUVsub⟩ := isOpen_prod_iff.mp hpre Pt.a Pt.b hab_mem
  have hU_t1 : @IsOpen Pt t1 U := hle1 U hUo
  have hV'_t2 : @IsOpen Pt t2 (V ∩ V₀) := hle2 (V ∩ V₀) (hVo.inter hV₀o)
  have hfin1 : {n : ℕ | Pt.c n ∉ U}.Finite := hU_t1 haU
  have hfin2 : {m : ℕ | Pt.d m ∉ V ∩ V₀}.Finite := hV'_t2 ⟨hbV, hbV₀⟩
  obtain ⟨N₁, hN₁⟩ := hfin1.bddAbove
  obtain ⟨N₂, hN₂⟩ := hfin2.bddAbove
  let n := max N₁ N₂ + 1
  have hcnU : Pt.c n ∈ U := by
    by_contra hnot
    have hle : n ≤ N₁ := hN₁ hnot
    omega
  have hdnV : Pt.d n ∈ V ∩ V₀ := by
    by_contra hnot
    have hle : n ≤ N₂ := hN₂ hnot
    omega
  have hsel_mem : sel (Pt.c n, Pt.d n) ∈ U₀ := hUVsub ⟨hcnU, hdnV.1⟩
  have hsel_eq : sel (Pt.c n, Pt.d n) = Pt.d n := by simp [sel, rel]
  rw [hsel_eq] at hsel_mem
  exact Set.disjoint_left.mp hdisj hsel_mem hdnV.2

end TopologyByExample.OpenProblems.Solutions.TbeOp1611
