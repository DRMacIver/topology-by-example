/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Lucas Wiman
-/
module

import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Theorems.Consolidated.GeneralLayer014
public import TopologyByExample.Theorems.Consolidated.GeneralLayer028
public import TopologyByExample.Theorems.Consolidated.GeneralLayer029
public import TopologyByExample.Theorems.Consolidated.GeneralLayer030
public import TopologyByExample.Theorems.Consolidated.GeneralLayer031
import TopologyByExample.Theorems.Consolidated.GeneralLayer033
public import TopologyByExample.Theorems.Consolidated.GeneralLayer035
public import TopologyByExample.Theorems.Consolidated.GeneralLayer037

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer020`

DAG-level domain-clustered bundle of 9 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: ConnectedFilter/Cuts.lean
section _Consolidated_001

/-!
# Independent coordinates for Cvid's connected-set filter problem

Following G. Gruenhage, *Spaces in which the nondegenerate connected sets are the
cofinite sets*, Proc. Amer. Math. Soc. 122 (1994), Lemma 1.1, use pairs of disjoint
opens with a third label for their omitted boundary. Here we choose a maximal filter
preserving independence before defining the cuts. Failure to belong to this filter
is witnessed by a finite pattern, so each cut can use a coordinate of higher level
than all those needed to witness the failure.

The independent family and filter lemmas come from Lucas Wiman's solution of
TBE-OP-0375. This file was written by Codex (OpenAI GPT-6) under the direction of
Evgenii Pavlov.
-/

noncomputable section

open Set Filter Cardinal Function

namespace TopologyByExample.FilterCuts

open OpenProblems.Solutions.TbeOp0375

private abbrev X := ℕ × ℕ
private abbrev Request := Set X × X × X
private abbrev Index := ℕ × Request
private abbrev Family := Index → ℕ → Option Bool

private theorem independent : ∃ h : Family, FunIndependent h := by
  classical
  have hcard : #Index = #(Set ℕ) := by
    simp only [Index, Request, X, mk_prod, lift_id, mk_set, mk_nat, aleph0_mul_aleph0,
      two_power_aleph0, continuum_mul_aleph0, aleph0_mul_continuum]
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hcard.le
  obtain ⟨g, hg⟩ := exists_funIndependent (M := ℕ) (V := Option Bool)
    (by rw [mk_nat]; exact mk_le_aleph0)
  refine ⟨fun i ↦ g (e i), fun E v ↦ ?_⟩
  obtain ⟨n, hn⟩ := hg (E.image e) (v ∘ invFun e)
  refine ⟨n, fun i hi ↦ ?_⟩
  simpa only [comp_apply, leftInverse_invFun e.injective i] using
    hn (e i) (Finset.mem_image_of_mem e hi)

private abbrev Admissible (h : Family) (F : Filter X) :=
  Ind h Prod.snd F univ

private theorem maximal {h : Family} (hh : FunIndependent h) :
    ∃ F : Filter X, F ≤ cofinite ∧ Minimal (Admissible h) F := by
  obtain ⟨F, hF, hm⟩ := zorn_ge_nonempty₀ {G : Filter X | Admissible h G} (by
    intro C hC hc G hG
    have : Nonempty C := ⟨⟨G, hG⟩⟩
    refine ⟨⨅ i : C, i.val, Ind.iInf (fun i ↦ hC i.property) hc.directedOn.directed_val,
      fun H hH ↦ iInf_le _ (⟨H, hH⟩ : C)⟩) _ (ind_comap_fst hh (cofinite : Filter ℕ))
  refine ⟨F, hF.trans ?_, hm⟩
  rw [le_cofinite_iff_compl_singleton_mem]
  intro z
  refine mem_comap.mpr ⟨_, (finite_singleton z.1).compl_mem_cofinite, ?_⟩
  exact fun x hx he ↦ hx (congrArg Prod.fst (show x = z from he))

private structure Block (h : Family) (F : Filter X) (A : Set X) where
  support : Finset Index
  value : Index → Option Bool
  large : Set X
  mem : large ∈ F
  avoid : ∀ z ∈ large, z ∈ pattern h Prod.snd support value → z ∉ A

private theorem has_block {h : Family} {F : Filter X} (hm : Minimal (Admissible h) F)
    (A : Set X) (hA : A ∉ F) : Nonempty (Block h F A) := by
  have hf : ¬Ind h Prod.snd (F ⊓ 𝓟 A) univ := fun he ↦
    hA (hm.2 he inf_le_left (mem_inf_of_right (mem_principal_self A)))
  simp only [Ind, not_forall] at hf
  obtain ⟨E, -, v, U, hU, hmiss⟩ := hf
  rw [mem_inf_principal] at hU
  exact ⟨⟨E, v, _, hU, fun z hz hp ha ↦ hmiss ⟨z, hz ha, hp⟩⟩⟩

private structure Data where
  h : Family
  F : Filter X
  free : F ≤ cofinite
  ind : Admissible h F
  block : ∀ A ∉ F, Block h F A

private theorem has_data : Nonempty Data := by
  obtain ⟨h, hh⟩ := independent
  obtain ⟨F, hf, hm⟩ := maximal hh
  exact ⟨⟨h, F, hf, hm.1, fun A hA ↦ Classical.choice (has_block hm A hA)⟩⟩

namespace Data

variable (d : Data)

private abbrev Cut := {t : Request // t.1 ∉ d.F ∧ t.2.1 ≠ t.2.2}

private def witness (i : d.Cut) := d.block i.val.1 i.property.1

private def level (i : d.Cut) := (d.witness i).support.sup Prod.fst + 1

private def key (i : d.Cut) : Index := (d.level i, i.val)

private theorem key_injective : Injective d.key :=
  fun _ _ h ↦ Subtype.ext (congrArg Prod.snd h)

private theorem fresh {i t : d.Cut} (ht : d.level i ≤ d.level t) :
    d.key t ∉ (d.witness i).support := by
  intro h
  have hle : d.level t ≤ (d.witness i).support.sup Prod.fst :=
    Finset.le_sup (f := Prod.fst) h
  exact Nat.not_succ_le_self _ (ht.trans hle)

open scoped Classical in
private def label (i : d.Cut) (z : X) : Option Bool :=
  if z = i.val.2.1 then some false
  else if z = i.val.2.2 then some true
  else if z ∈ i.val.1 then some ((d.h (d.key i) z.2).getD false)
  else d.h (d.key i) z.2

private def Raw (i : d.Cut) (z : X) (b : Option Bool) : Prop :=
  z ≠ i.val.2.1 ∧ z ≠ i.val.2.2 ∧ d.h (d.key i) z.2 = b

private theorem bit {i : d.Cut} {z : X} {b : Bool} (h : d.Raw i z (some b)) :
    d.label i z = some b := by
  obtain ⟨hx, hy, hc⟩ := h
  simp only [label, ne_eq, hx, ↓reduceIte, hy, hc, Option.getD_some, ite_self]

private theorem boundary {i : d.Cut} {z : X} (hz : z ∉ i.val.1) (h : d.Raw i z none) :
    d.label i z = none := by
  obtain ⟨hx, hy, hc⟩ := h
  simp only [label, ne_eq, hx, ↓reduceIte, hy, hz, hc]

private theorem realize {S : Set X} (hS : S ∈ d.F) (E : Finset Index) (v : Index → Option Bool)
    (K : Finset d.Cut) (w : d.Cut → Option Bool) (hk : ∀ t ∈ K, d.key t ∉ E) :
    ∃ z ∈ S, z ∈ pattern d.h Prod.snd E v ∧ ∀ t ∈ K, d.Raw t z (w t) := by
  classical
  let bad := ((fun t : d.Cut ↦ t.val.2.1) '' (K : Set d.Cut)) ∪
    ((fun t : d.Cut ↦ t.val.2.2) '' (K : Set d.Cut))
  have hb : bad.Finite := (K.finite_toSet.image _).union (K.finite_toSet.image _)
  obtain ⟨z, ⟨hz, hn⟩, hp⟩ := d.ind (E ∪ K.image d.key) (subset_univ _)
    (fun j ↦ if j ∈ E then v j else Function.extend d.key w (fun _ ↦ none) j)
    _ (inter_mem hS (d.free hb.compl_mem_cofinite))
  refine ⟨z, hz, fun j hj ↦ ?_, fun t ht ↦ ⟨?_, ?_, ?_⟩⟩
  · simpa only [ite_eq_left hj] using hp j (Finset.mem_union_left _ hj)
  · exact fun e ↦ hn (Or.inl ⟨t, ht, e.symm⟩)
  · exact fun e ↦ hn (Or.inr ⟨t, ht, e.symm⟩)
  · simpa only [ite_eq_right (hk t ht), d.key_injective.extend_apply] using
      hp (d.key t) (Finset.mem_union_right _ (Finset.mem_image_of_mem d.key ht))

end Data

/-- A filter on a countable set and graded cuts separating every pair on every
set outside the filter. Filter members realize all finite bit patterns and may
also meet a prescribed boundary at or below the levels of those bits. -/
public theorem exists_cuts :
    ∃ (I : Type) (c : I → ℕ × ℕ → Option Bool) (r : I → ℕ) (F : Filter (ℕ × ℕ)),
      (∀ S ∈ F, Set.Nontrivial S) ∧
      (∀ S ∈ F, ∀ (K : Finset I) (v : I → Bool), ∃ x ∈ S, ∀ t ∈ K, c t x = some (v t)) ∧
      (∀ S ∈ F, ∀ (i : I) (K : Finset I) (v : I → Bool), i ∉ K → (∀ t ∈ K, r i ≤ r t) →
        ∃ x ∈ S, c i x = none ∧ ∀ t ∈ K, c t x = some (v t)) ∧
      (∀ S ∉ F, ∀ x y, x ≠ y → ∃ i, c i x = some false ∧ c i y = some true ∧
        ∀ z ∈ S, (c i z).isSome) := by
  classical
  obtain ⟨d⟩ := has_data
  refine ⟨d.Cut, d.label, d.level, d.F, ?_, ?_, ?_, ?_⟩
  · intro S hS
    have : d.F.NeBot := d.ind.neBot
    obtain ⟨x, hx⟩ := d.F.nonempty_of_mem hS
    obtain ⟨y, hy, hn⟩ :=
      d.F.nonempty_of_mem (inter_mem hS (d.free (finite_singleton x).compl_mem_cofinite))
    exact ⟨y, hy, x, hx, hn⟩
  · intro S hS K v
    obtain ⟨z, hz, -, h⟩ := d.realize hS ∅ (fun _ ↦ none) K (fun t ↦ some (v t)) (by simp)
    exact ⟨z, hz, fun t ht ↦ d.bit (h t ht)⟩
  · intro S hS i K v hi hr
    let b := d.witness i
    have hk : ∀ t ∈ insert i K, d.key t ∉ b.support := by
      intro t ht
      rcases Finset.mem_insert.mp ht with rfl | ht
      · exact d.fresh le_rfl
      · exact d.fresh (hr t ht)
    obtain ⟨z, ⟨hz, hb⟩, hp, h⟩ := d.realize (inter_mem hS b.mem) b.support b.value
      (insert i K) (fun t ↦ if t = i then none else some (v t)) hk
    refine ⟨z, hz, d.boundary (b.avoid z hb hp) ?_, fun t ht ↦ d.bit ?_⟩
    · simpa only [ite_true, eq_self] using h i (Finset.mem_insert_self _ _)
    · have hn : t ≠ i := fun he ↦ hi (he ▸ ht)
      simpa only [ite_eq_right hn] using h t (Finset.mem_insert_of_mem ht)
  · intro S hS x y hxy
    let i : d.Cut := ⟨(S, x, y), hS, hxy⟩
    refine ⟨i, ?_, ?_, fun z hz ↦ ?_⟩
    · simp only [Data.label, ↓reduceIte, i]
    · simp only [Data.label, hxy.symm, ↓reduceIte, i]
    · simp only [Data.label, hz, ↓reduceIte, ne_eq, i]
      split_ifs <;> rfl

end TopologyByExample.FilterCuts

end

end _Consolidated_001

-- Source: IngramWordThree.lean
section _Consolidated_002

/-!
# Ingram's four-leg graph-word has no combinatorial triod cover

We prove the case n = 3 of Lemma 7.4 in Hoehn and Maldonado-Garcia,
*Combinatorial n-od covers of graphs* (arXiv:2506.11979). Each source leg is an
eight-edge walk from their common branch vertex. Its placement marks restrict which positions
can collide, and the four legs have distinct radial marks at the three internal even positions.

The distance to the target hub changes by one along an edge. When the image of the common source
vertex is farther than nine edges from the hub, shifting all four walks inward preserves
adjacency and collisions. It therefore suffices to enumerate a finite collection of walks.
The enumeration discards walks as soon as they identify differently colored positions.
Lean's kernel checks that none of the remaining quadruples meets the radial inequality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section
open Function

namespace TopologyByExample.OpenProblems.Solutions.IngramStar.WordThree
/-- Vertices of the subdivided target triod. -/
abbrev V := Vertex 3

/-- The four numbered branch markings, with 4 representing the intermediate origin mark. -/
def color (p : ℕ) := if p % 2 = 1 then 4 else p / 2 % 4

private def neighbors : V → List V
  | none => [some (0, 0), some (1, 0), some (2, 0)]
  | some (i, 0) => [none, some (i, 1)]
  | some (i, j + 1) => [some (i, j), some (i, j + 2)]

private lemma mem_neighbors {v w : V} (h : Adj v w) : w ∈ neighbors v := by
  cases v with
  | none =>
    obtain _ | ⟨i, j⟩ := w
    · exact False.elim h
    change j = 0 at h
    subst j
    fin_cases i <;> decide
  | some v =>
    obtain ⟨i, k⟩ := v
    cases w with
    | none =>
      change k = 0 at h
      subst k
      simp only [neighbors, List.mem_cons, reduceCtorEq, List.not_mem_nil, or_self, or_false]
    | some w =>
      obtain ⟨j, l⟩ := w
      obtain ⟨rfl, hh⟩ := h
      cases k <;> simp [neighbors] <;> omega

private def extend (p : List V) : List (List V) :=
  ((neighbors (p.getLastD none)).filter fun w ↦
    (List.range p.length).all fun j ↦ decide (p[j]! ≠ w ∨ color j = color p.length)).map
    fun w ↦ p ++ [w]

private def walks (r : V) : ℕ → List (List V)
  | 0 => [[r]]
  | k + 1 => (walks r k).flatMap extend

private def word (f : ℕ → V) (k : ℕ) := (List.range (k + 1)).map f

private theorem word_mem (f : ℕ → V) {k : ℕ} (hk : k ≤ 8)
    (hadj : ∀ k < 8, Adj (f k) (f (k + 1)))
    (hci : ∀ i ≤ 8, ∀ j ≤ 8, f i = f j → color i = color j) :
    word f k ∈ walks (f 0) k := by
  induction k with
  | zero => simp only [walks, word, zero_add, List.range_one, List.map_cons, List.map_nil,
      List.mem_cons, List.not_mem_nil, or_false]
  | succ k ih =>
    have hk' : k < 8 := by omega
    apply List.mem_flatMap.2 ⟨_, ih (by omega), ?_⟩
    apply List.mem_map.2 ⟨f (k + 1), ?_, ?_⟩
    · apply List.mem_filter.2
      constructor
      · have hlast : (word f k).getLastD none = f k := by
          simp only [word, List.range_succ, List.map_append, List.map_cons, List.map_nil,
              List.getLastD_eq_getLast?, List.getLast?_append, List.getLast?_singleton,
              List.getLast?_map, Option.some_or, Option.getD_some]
        rw [hlast]
        exact mem_neighbors (hadj _ hk')
      · simp only [List.all_eq_true, List.mem_range, decide_eq_true_eq]
        intro i hi
        have hplen : (word f k).length = k + 1 := by simp [word]
        rw [hplen] at hi ⊢
        have hh : (word f k)[i]! = f i := by simp only [word, List.length_map, List.length_range,
            hi, getElem!_pos, List.getElem_map, List.getElem_range]
        exact or_iff_not_imp_left.2 fun h ↦ hci i (by omega) _ (by omega) (by simpa [hh] using h)
    · simp only [word, List.range_succ, List.map_append, List.map_cons, List.map_nil,
        List.append_assoc, List.cons_append, List.nil_append]

/-- The color collision and radial ordering implications restricted to two legs, with the
first leg carrying the greater radial marks. -/
private def compatible (a b : List V) : Bool :=
  ((List.range 9).all fun i ↦ (List.range 9).all fun j ↦
    decide (a[i]! ≠ b[j]! ∨ color i = color j)) &&
  ([2, 4, 6].all fun p ↦ decide
    (a[p]! ≠ b[p]! ∨ b[p]! = none ∨ b[p - 1]! = b[p + 1]!))

private def obstructed (r : V) : Bool :=
  let ws := walks r 8
  ws.all fun a ↦ ws.all fun b ↦ !compatible a b ||
    ws.all fun c ↦ !(compatible a c && compatible b c) ||
    ws.all fun d ↦ !(compatible a d && compatible b d && compatible c d)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 2000000 in
-- The kernel checks all walks of length eight starting at the finitely many normalized roots.
private theorem computed :
    (obstructed none = true) ∧ ∀ (i : Fin 3) (k : Fin 9), obstructed (some (i, k.val)) = true := by
  decide +kernel


private def depth : V → ℕ
  | none => 0
  | some (_, k) => k + 1

private def shift (t : ℕ) : V → V
  | none => none
  | some (i, k) => some (i, k - t)

private def safe (t : ℕ) (v : V) := t = 0 ∨ t < depth v

private lemma depth_step {v w : V} (h : Adj v w) : depth v ≤ depth w + 1 := by
  cases v with
  | none => simp only [depth, le_add_iff_nonneg_left, zero_le]
  | some v =>
    obtain ⟨i, k⟩ := v
    cases w with
    | none => simpa only [depth, zero_add, add_le_iff_nonpos_left, nonpos_iff_eq_zero, Adj] using h
    | some w =>
      obtain ⟨j, l⟩ := w
      obtain ⟨_, hh⟩ := h
      simp only [depth]
      omega

private theorem shift_adj {t : ℕ} {v w : V} (h : Adj v w) (hv : safe t v) (hw : safe t w) :
    Adj (shift t v) (shift t w) := by
  cases v with
  | none =>
    obtain _ | ⟨i, k⟩ := w
    · exact h
    · change k = 0 at h
      simp only [Adj, shift, h, zero_tsub]
  | some v =>
    obtain ⟨i, k⟩ := v
    cases w with
    | none =>
      change k = 0 at h
      simp only [Adj, shift, h, zero_tsub]
    | some w =>
      obtain ⟨j, l⟩ := w
      obtain ⟨rfl, hh⟩ := h
      simp only [safe, depth] at hv hw
      change i = i ∧ (_ = _ ∨ _ = _)
      exact ⟨rfl, by omega⟩

private theorem shift_inj {t : ℕ} {v w : V} (hv : safe t v) (hw : safe t w) :
    shift t v = shift t w → v = w := by
  cases v with
  | none => cases w <;> simp [shift]
  | some v =>
    obtain ⟨i, k⟩ := v
    cases w with
    | none => simp only [shift, reduceCtorEq, imp_self]
    | some w =>
      obtain ⟨j, l⟩ := w
      simp only [shift, Option.some.injEq, Prod.mk.injEq, and_imp]
      simp only [safe, depth] at hv hw
      exact fun h₁ h₂ ↦ ⟨h₁, by omega⟩

private theorem computed_shift (v : V) : obstructed (shift (depth v - 9) v) = true := by
  obtain _ | ⟨i, k⟩ := v
  · exact computed.1
  · exact computed.2 i ⟨k - (k + 1 - 9), by omega⟩

/-- At an internal even vertex the radial marks decrease as the leg index increases. If
the higher and lower marks collide away from the hub, the walk of the lower mark must turn. -/
def TurnsAtCollisions (f : Fin 4 → ℕ → V) : Prop :=
  ∀ i j, i < j → ∀ p ∈ [2, 4, 6], f i p ≠ f j p ∨ f j p = none ∨ f j (p - 1) = f j (p + 1)

/-- A common starting vertex and four walks cannot realize Ingram's eight - edge word in a
triod while preserving the colors of marked vertices and turning at lower radial collisions. -/
theorem no_four_walks (r : V) (f : Fin 4 → ℕ → V) (hr : ∀ i, f i 0 = r)
    (he : ∀ i k, k < 8 → Adj (f i k) (f i (k + 1)))
    (hc : ∀ i j p q, p ≤ 8 → q ≤ 8 → f i p = f j q → color p = color q)
    (ht : TurnsAtCollisions f) : False := by
  let t := depth r - 9
  let g (i : Fin 4) (k : ℕ) := shift t (f i k)
  have hbound (i : Fin 4) {k : ℕ} (hk : k ≤ 8) : depth r ≤ depth (f i k) + k := by
    induction k with
    | zero => simp only [hr, add_zero, Std.le_refl]
    | succ k ih =>
      have := ih (by omega)
      have := depth_step (he i k (by omega))
      omega
  have hs (i : Fin 4) {k : ℕ} (hk : k ≤ 8) : safe t (f i k) := by
    have := hbound i hk
    dsimp only [safe, t]
    omega
  have hgmem (i : Fin 4) : word (g i) 8 ∈ walks (shift t r) 8 := by
    have := word_mem (g i) (k := 8) le_rfl
      (fun k hk ↦ shift_adj (he i k hk) (hs i (by omega)) (hs i (by omega)))
      (fun p hp q hq heq ↦ hc i i p q hp hq (shift_inj (hs i hp) (hs i hq) heq))
    simpa [g, hr] using this
  have compat {i j : Fin 4} (hij : i < j) : compatible (word (g i) 8) (word (g j) 8) = true := by
    simp only [compatible, Bool.and_eq_true, List.all_eq_true, List.mem_range, decide_eq_true_eq]
    constructor
    · intro p hp q hq
      simpa [word, hp, hq] using (or_iff_not_imp_left.2 fun heq ↦
        hc i j p q (by omega) (by omega)
          (shift_inj (hs i (by omega)) (hs j (by omega)) (not_not.mp heq)) :
          g i p ≠ g j q ∨ color p = color q)
    · intro p hp
      have hp' : p = 2 ∨ p = 4 ∨ p = 6 := by simpa only [List.mem_cons, List.not_mem_nil,
          or_false] using hp
      have hp₁ : p < 9 := by omega
      have hp₂ : p - 1 < 9 := by omega
      have hp₃ : p + 1 < 9 := by omega
      have ev (F : ℕ → V) {k : ℕ} (hk : k < 9) : (word F 8)[k]! = F k := by
        simp only [word, Nat.reduceAdd, List.length_map, List.length_range, hk, getElem!_pos,
            List.getElem_map, List.getElem_range]
      rw [ev _ hp₁, ev _ hp₁, ev _ hp₂, ev _ hp₃]
      rcases ht i j hij p hp with h | h | h
      · exact Or.inl (fun heq ↦ h (shift_inj (hs i (by omega)) (hs j (by omega)) heq))
      · exact Or.inr (Or.inl (by simp only [shift, h, g]))
      · exact Or.inr (Or.inr (congrArg (shift t) h))
  have hcheck := computed_shift r
  change obstructed (shift t r) = true at hcheck
  simp only [obstructed, List.all_eq_true, Bool.or_eq_true, Bool.not_eq_true']
    at hcheck
  specialize hcheck _ (hgmem 0) _ (hgmem 1)
  rcases hcheck with hh | hh
  · simp only [Fin.isValue, compat (i := 0) (j := 1) (by decide), Bool.true_eq_false] at hh
  specialize hh _ (hgmem 2)
  rcases hh with hh | hh
  · simp only [Fin.isValue, compat (i := 0) (j := 2) (by decide),
      compat (i := 1) (j := 2) (by decide), Bool.and_self, Bool.true_eq_false] at hh
  specialize hh _ (hgmem 3)
  simp [compat (i := 0) (j := 3) (by decide), compat (i := 1) (j := 3) (by decide),
    compat (i := 2) (j := 3) (by decide)] at hh

/-- Marks are the origin or a branch number together with a radial coordinate. -/
abbrev Mark := Option (ℕ × ℝ)

/-- The three conditions on marked graphs of Definition 4.1 of Hoehn and Maldonado-Garcia,
*Combinatorial n - od covers of graphs*. -/
structure CombinatorialCover {α : Type*} (n : ℕ) (edge : α → α → Prop)
    (mark : α → Mark) (δ : ℝ) where
  /-- Assignment of marked vertices to the subdivided target star. -/
  vertex : α → Vertex n
  /-- Each collision preserves the origin or the branch number. -/
  color_eq : ∀ u v, vertex u = vertex v → (mark u).map Prod.fst = (mark v).map Prod.fst
  /-- The assignment respects edges. -/
  adjacent : ∀ u v, edge u v → Adj (vertex u) (vertex v)
  /-- Two different radial marks at a noncentral straight passage differ by less than δ
  when the lower mark lies on the passage. -/
  radial : ∀ x y z v, edge x y → edge y z → x ≠ z →
    v ≠ x → v ≠ y → v ≠ z → vertex x ≠ vertex z → vertex v = vertex y → vertex y ≠ none →
    ∀ b s t, 0 ≤ s → s < t → t ≤ 1 →
      mark y = some (b, s) → mark v = some (b, t) → t - s < δ

/-- The branch vertex and the eight further vertices of each of four source legs. -/
abbrev WordVertex := Option (Fin 4 × Fin 8)

/-- The point at index p of a leg, used at indices 0 through 8. -/
def atLeg (i : Fin 4) (p : ℕ) : WordVertex :=
  if p = 0 then none else some (i, ⟨(p - 1) % 8, by omega⟩)

/-- Positions of vertices in the subdivided source four - od. -/
def sourcePosition : WordVertex → Vertex 4
  | none => none
  | some (i, k) => some (i, k.val)

/-- The edges of the eight-times subdivided four - od. -/
def sourceAdj (u v : WordVertex) : Prop := Adj (sourcePosition u) (sourcePosition v)

/-- The placement from Definition 7.2 for n=3. -/
noncomputable def ingramMark : WordVertex → Mark
  | none => some (0, 1)
  | some (i, k) => if color (k.val + 1) = 4 then none else
      some (color (k.val + 1), if k.val = 7 then 1 else 1 - (i.val : ℝ) / 3)

private theorem edges (i : Fin 4) {p : ℕ} (hp : p < 8) :
    sourceAdj (atLeg i p) (atLeg i (p + 1)) := by
  interval_cases p <;> norm_num [sourceAdj, sourcePosition, atLeg, Adj]

private theorem mark_color (i : Fin 4) {p : ℕ} (hp : p ≤ 8) :
    ((ingramMark (atLeg i p)).map Prod.fst).getD 4 = color p := by
  interval_cases p <;> rfl

private theorem marked_even (i : Fin 4) {p : ℕ} (hp : p ∈ [2, 4, 6]) :
    ingramMark (atLeg i p) = some (color p, 1 - (i.val : ℝ) / 3) := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl <;> rfl

/-- Ingram's four-leg graph-word has no δ-combinatorial triod cover for δ ≤ 1 / 3
(Hoehn and Maldonado-Garcia, Lemma 7.4 at n = 3). -/
theorem no_triod_cover {δ : ℝ} (hδ : δ ≤ 1 / 3) :
    ¬ Nonempty (CombinatorialCover 3 sourceAdj ingramMark δ) := by
  rintro ⟨F⟩
  let f (i : Fin 4) (p : ℕ) := F.vertex (atLeg i p)
  apply no_four_walks (F.vertex none) f (fun _ ↦ rfl)
    (fun i k hk ↦ F.adjacent _ _ (edges i hk))
  · intro i j p q hp hq heq
    exact (mark_color i hp).symm.trans <|
      (congrArg (fun a : Option ℕ ↦ a.getD 4) (F.color_eq _ _ heq)).trans (mark_color j hq)
  · intro i j hij p hp
    by_contra! hn
    obtain ⟨heq, hhub, hstraight⟩ := hn
    have hp' : p = 2 ∨ p = 4 ∨ p = 6 := by simpa only [List.mem_cons, List.not_mem_nil,
        or_false] using hp
    have hlt : (i.val : ℝ) + 1 ≤ j.val := by exact_mod_cast (show i.val + 1 ≤ j.val from hij)
    have hle : (j.val : ℝ) ≤ 3 := by exact_mod_cast (show j.val ≤ 3 by omega)
    have h₁ : sourceAdj (atLeg j (p - 1)) (atLeg j p) := by
      have := edges j (p := p - 1) (by omega)
      rwa [show p - 1 + 1 = p by omega] at this
    have h₂ := edges j (p := p) (by omega)
    have hj : (p - 1) ≠ 0 ∧ p ≠ 0 ∧ p + 1 ≠ 0 := by omega
    have hxz : atLeg j (p - 1) ≠ atLeg j (p + 1) := by
      rcases hp' with rfl | rfl | rfl <;> norm_num [atLeg]
    have hdiff {k : ℕ} (hk : k ≠ 0) : atLeg i p ≠ atLeg j k := by
      simp only [atLeg, hj.2.1, ↓reduceIte, hk, ne_eq, Option.some.injEq, Prod.mk.injEq,
          ne_of_lt hij, Fin.mk.injEq, false_and, not_false_eq_true]
    have hd := F.radial _ _ _ _ h₁ h₂ hxz (hdiff hj.1) (hdiff hj.2.1) (hdiff hj.2.2)
      hstraight heq hhub _ _ _ (by linarith : 0 ≤ 1 - (j.val : ℝ) / 3)
      (by linarith : 1 - (j.val : ℝ) / 3 < 1 - i.val / 3)
      (by linarith [Nat.cast_nonneg (α := ℝ) i.val] : 1 - (i.val : ℝ) / 3 ≤ 1)
      (marked_even j hp) (marked_even i hp)
    linarith
assert_standard_axioms no_triod_cover

end TopologyByExample.OpenProblems.Solutions.IngramStar.WordThree

end

end _Consolidated_002

-- Source: MarkovWitness/Fresh.lean
section _Consolidated_003

/-!
# Involutions commuting with finitely many prescribed elements

Choose a row outside the vector supports of the given elements. In that row choose a
column outside their finitely many remaining supports. The corresponding involution
commutes with all of them.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.MarkovWitness
noncomputable section

/-- The finite set of rows used by the grid vector. -/
def rows (x : G) : Finset ℕ := x.p.1.support.image Prod.fst

theorem coc_a_left_zero (x : G) (i : I) (hr : i.1 ∉ rows x) :
    coc (a i).p x.p = 0 := by
  classical
  simp only [coc, kernel, a, Finsupp.bilinearCombination_apply, Finsupp.linearCombination_single,
    one_smul, Pi.zero_apply, Finsupp.zero_apply]
  rw [Finsupp.linearCombination_apply, Finsupp.sum]
  apply Finset.sum_eq_zero
  intro j hj
  have hne : i.1 ≠ j.1 := fun he => hr (Finset.mem_image.mpr ⟨j, hj, he.symm⟩)
  simp only [Pi.add_apply, triangular, hne, false_and, ↓reduceIte, add_zero, smul_eq_mul, mul_zero]

theorem coc_a_right_zero (x : G) (i : I) (hr : i.1 ∉ rows x)
    (ht : i.2 ∉ (x.p.2 i.1).support) : coc x.p (a i).p = 0 := by
  classical
  simp only [coc, kernel, a, Finsupp.bilinearCombination_apply, Finsupp.linearCombination_single,
    one_smul, Pi.add_apply, Finsupp.notMem_support_iff.mp ht, add_zero]
  rw [Finsupp.linearCombination_apply, Finsupp.sum, Finset.sum_apply]
  apply Finset.sum_eq_zero
  intro j hj
  have hne : j.1 ≠ i.1 := fun he => hr (Finset.mem_image.mpr ⟨j, hj, he⟩)
  simp only [Pi.smul_apply, triangular, hne, false_and, ↓reduceIte, smul_eq_mul, mul_zero]

theorem fresh (F : Finset G) : ∃ b ∈ A, b * b = 1 ∧ b ∉ F ∧ ∀ g ∈ F, Commute b g := by
  classical
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset (F.biUnion rows)
  obtain ⟨j, hj⟩ := Infinite.exists_notMem_finset (F.biUnion fun g => (g.p.2 n).support)
  have hr : ∀ g ∈ F, n ∉ rows g := fun g hg h => hn (Finset.mem_biUnion.mpr ⟨g, hg, h⟩)
  refine ⟨a (n, j), ⟨(n, j), rfl⟩, a_invol _, ?_, ?_⟩
  · intro h
    apply hr _ h
    simp only [rows, a, ne_eq, one_ne_zero, not_false_eq_true, Finsupp.support_single,
        Finset.image_singleton, Finset.mem_singleton]
  · intro g hg
    have ht : j ∉ (g.p.2 n).support := fun h => hj (Finset.mem_biUnion.mpr ⟨g, hg, h⟩)
    apply G.ext
    · simp only [mul_p, add_comm]
    · rw [mul_z, mul_z, coc_a_left_zero _ _ (hr _ hg), coc_a_right_zero _ _ (hr _ hg) ht]; abel

end
end TopologyByExample.OpenProblems.Solutions.MarkovWitness

end

end _Consolidated_003

-- Source: TbeOp0461/Decay.lean
section _Consolidated_004

/-!
# Decay of Thom's words under a length function

A *Thom length* on a group `H` is a function `ℓ : H → ℝ` with `0 ≤ ℓ ≤ 2`, invariant under
conjugation, subadditive, and with `ℓ ⁅g, h⁆ ≤ 2 ℓ(g) ℓ(h)`. The function `u ↦ ‖1 - u‖` on a unitary
group is the motivating example (Lemma 2.1 of A. Thom, *Convergent sequences in discrete groups*,
Canad. Math. Bull. 56 (2013)).

For a homomorphism `ρ : F₂ → H` the numbers `x n k = ℓ (ρ (thomWord n k))` satisfy
`x (n + 1) k ≤ 4 x n (k - 1) · x n k · x n (k + 1)`. Following the proof of Thom's Proposition 3.1,
smallness of one `x n₀ k₀` spreads in `k` and decays geometrically in `n`
(`spread_of_small`). We use a single two-step estimate `x (n + 2) k ≤ 2¹¹ (x n k')²` for
`|k - k'| ≤ 1` in place of Thom's separate spreading and decay estimates; the threshold becomes
`2⁻¹²` and the decay rate `1/2` per two steps.

The main result `thomLength_le` says: if `ℓ (ρ a ^ m) ≤ 2⁻¹²` for some `1 ≤ m ≤ q`, then
`ℓ (ρ (thomWord (2 j) 0)) ≤ 2⁻¹² / 2 ^ j` for every `j ≥ q`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open FreeGroup
open scoped commutatorElement

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0461

/-- A *Thom length* on a group: values in `[0, 2]`, conjugation invariant, subadditive, and with
the commutator estimate `ℓ ⁅g, h⁆ ≤ 2 ℓ(g) ℓ(h)`. -/
structure IsThomLength {H : Type*} [Group H] (ℓ : H → ℝ) : Prop where
  /-- Lengths are nonnegative. -/
  nonneg : ∀ g, 0 ≤ ℓ g
  /-- Lengths are at most `2`. -/
  le_two : ∀ g, ℓ g ≤ 2
  /-- Lengths are invariant under conjugation. -/
  conj : ∀ g h, ℓ (g * h * g⁻¹) = ℓ h
  /-- Lengths are subadditive. -/
  mul_le : ∀ g h, ℓ (g * h) ≤ ℓ g + ℓ h
  /-- The commutator estimate. -/
  comm : ∀ g h, ℓ ⁅g, h⁆ ≤ 2 * ℓ g * ℓ h

section Real

variable {x : ℕ → ℤ → ℝ}

/-- One step of the recursion bounds `x (n + 1) j` by `16 x n k'` when `|j - k'| ≤ 1`. -/
theorem one_step (h0 : ∀ n k, 0 ≤ x n k) (h2 : ∀ n k, x n k ≤ 2)
    (hrec : ∀ n k, x (n + 1) k ≤ 4 * x n (k - 1) * x n k * x n (k + 1))
    {n : ℕ} {j k' : ℤ} (hj : |j - k'| ≤ 1) : x (n + 1) j ≤ 16 * x n k' := by
  have hr := hrec n j
  have a := h0 n (j - 1); have b := h0 n j; have c := h0 n (j + 1)
  have a' := h2 n (j - 1); have b' := h2 n j; have c' := h2 n (j + 1)
  rcases abs_le.1 hj with ⟨hl, hu⟩
  have : j = k' - 1 ∨ j = k' ∨ j = k' + 1 := by omega
  rcases this with rfl | rfl | rfl
  · simp only [sub_add_cancel] at hr c c'
    nlinarith [mul_nonneg a b, mul_le_mul_of_nonneg_left a' b]
  · nlinarith [mul_nonneg a c, mul_le_mul_of_nonneg_right a' c, mul_nonneg b c]
  · simp only [add_sub_cancel_right] at hr a a'
    nlinarith [mul_nonneg b c, mul_le_mul_of_nonneg_right b' c]

/-- Two steps of the recursion: `x (n + 2) k ≤ 2¹¹ (x n k')²` when `|k - k'| ≤ 1`. -/
theorem two_step (h0 : ∀ n k, 0 ≤ x n k) (h2 : ∀ n k, x n k ≤ 2)
    (hrec : ∀ n k, x (n + 1) k ≤ 4 * x n (k - 1) * x n k * x n (k + 1))
    {n : ℕ} {k k' : ℤ} (hk : |k - k'| ≤ 1) : x (n + 2) k ≤ 2 ^ 11 * x n k' ^ 2 := by
  have hr := hrec (n + 1) k
  have os := fun j (hj : |j - k'| ≤ 1) => one_step h0 h2 hrec (n := n) hj
  have hx := h0 n k'
  have a := h0 (n + 1) (k - 1); have b := h0 (n + 1) k; have c := h0 (n + 1) (k + 1)
  have a' := h2 (n + 1) (k - 1); have c' := h2 (n + 1) (k + 1)
  have hb := os k hk
  rcases abs_le.1 hk with ⟨hl, hu⟩
  have : k = k' - 1 ∨ k = k' ∨ k = k' + 1 := by omega
  rcases this with rfl | rfl | rfl
  · have hc := os (k' - 1 + 1) (by simp only [sub_add_cancel, sub_self, abs_zero, zero_le_one])
    -- `x (n+1) (k'-2) ≤ 2`, `x (n+1) (k'-1) ≤ 16 x`, `x (n+1) k' ≤ 16 x`
    have e1 : 4 * x (n + 1) (k' - 1 - 1) * x (n + 1) (k' - 1) ≤ 8 * (16 * x n k') := by
      nlinarith [mul_le_mul_of_nonneg_left hb a]
    nlinarith [mul_le_mul e1 hc c (by positivity)]
  · have ha := os (k - 1) (by simp)
    have e1 : 4 * x (n + 1) (k - 1) * x (n + 1) k ≤ 4 * (16 * x n k) * (16 * x n k) := by
      have := mul_le_mul ha hb b (by positivity)
      nlinarith
    nlinarith [mul_le_mul e1 c' c (by positivity)]
  · have ha := os (k' + 1 - 1) (by simp)
    have e1 : 4 * x (n + 1) (k' + 1 - 1) * x (n + 1) (k' + 1) ≤
        4 * (16 * x n k') * (16 * x n k') := by
      have := mul_le_mul ha hb b (by positivity)
      nlinarith
    nlinarith [mul_le_mul e1 c' c (by positivity)]

/-- **Spreading and decay.** If `x n₀ k₀ ≤ 2⁻¹²`, then `x (n₀ + 2 j) k ≤ 2⁻¹² / 2 ^ j` whenever
`|k - k₀| ≤ j`. -/
theorem spread_of_small (h0 : ∀ n k, 0 ≤ x n k) (h2 : ∀ n k, x n k ≤ 2)
    (hrec : ∀ n k, x (n + 1) k ≤ 4 * x n (k - 1) * x n k * x n (k + 1))
    {n₀ : ℕ} {k₀ : ℤ} (hs : x n₀ k₀ ≤ (2 ^ 12)⁻¹) :
    ∀ j : ℕ, ∀ k : ℤ, |k - k₀| ≤ j → x (n₀ + 2 * j) k ≤ (2 ^ 12)⁻¹ / 2 ^ j := by
  intro j
  induction j with
  | zero =>
    intro k hk
    have : k = k₀ := by simpa only [CharP.cast_eq_zero, abs_nonpos_iff, sub_eq_zero] using hk
    subst this
    simpa only [mul_zero, add_zero, pow_zero, div_one, ge_iff_le] using hs
  | succ j ih =>
    intro k hk
    obtain ⟨k', hk'₀, hkk'⟩ : ∃ k', |k' - k₀| ≤ j ∧ |k - k'| ≤ 1 := by
      rcases abs_le.1 hk with ⟨hl, hu⟩
      push_cast at hl hu
      by_cases h1 : k - k₀ ≤ -(j : ℤ) - 1
      · exact ⟨k + 1, abs_le.2 ⟨by omega, by omega⟩, abs_le.2 ⟨by omega, by omega⟩⟩
      · by_cases h3 : (j : ℤ) + 1 ≤ k - k₀
        · exact ⟨k - 1, abs_le.2 ⟨by omega, by omega⟩, abs_le.2 ⟨by omega, by omega⟩⟩
        · exact ⟨k, abs_le.2 ⟨by omega, by omega⟩, by simp only [sub_self, abs_zero, zero_le_one]⟩
    have hx := ih k' hk'₀
    have hx0 := h0 (n₀ + 2 * j) k'
    have hts := two_step h0 h2 hrec (n := n₀ + 2 * j) hkk'
    have hpow : (0 : ℝ) < 2 ^ j := by positivity
    have hsmall : x (n₀ + 2 * j) k' ≤ (2 ^ 12)⁻¹ := by
      refine hx.trans ?_
      rw [div_le_iff₀ hpow]
      have : (1 : ℝ) ≤ 2 ^ j := one_le_pow₀ (by norm_num)
      nlinarith
    have e : n₀ + 2 * (j + 1) = n₀ + 2 * j + 2 := by ring
    rw [e]
    calc x (n₀ + 2 * j + 2) k ≤ 2 ^ 11 * x (n₀ + 2 * j) k' ^ 2 := hts
      _ ≤ 2 ^ 11 * ((2 ^ 12)⁻¹ * x (n₀ + 2 * j) k') := by
          rw [sq]; gcongr
      _ = x (n₀ + 2 * j) k' / 2 := by ring
      _ ≤ (2 ^ 12)⁻¹ / 2 ^ j / 2 := by gcongr
      _ = (2 ^ 12)⁻¹ / 2 ^ (j + 1) := by rw [pow_succ]; ring

end Real

section Group

variable {H : Type*} [Group H] {ℓ : H → ℝ}

/-- The commutator estimate for a double commutator. -/
theorem IsThomLength.comm_comm (hℓ : IsThomLength ℓ) (g h k : H) :
    ℓ ⁅⁅g, h⁆, k⁆ ≤ 4 * ℓ g * ℓ h * ℓ k := by
  have h1 := hℓ.comm ⁅g, h⁆ k
  have h2 := hℓ.comm g h
  have := hℓ.nonneg k
  nlinarith

/-- The recursion estimate for Thom's words. -/
theorem thomLength_rec (hℓ : IsThomLength ℓ) (ρ : FreeGroup (Fin 2) →* H) (n : ℕ) (k : ℤ) :
    ℓ (ρ (thomWord (n + 1) k)) ≤ 4 * ℓ (ρ (thomWord n (k - 1))) * ℓ (ρ (thomWord n k)) *
      ℓ (ρ (thomWord n (k + 1))) := by
  rw [thomWord_succ, _root_.map_mul, _root_.map_mul, _root_.map_inv, hℓ.conj]
  simp only [commutatorElement_def, _root_.map_mul, _root_.map_inv]
  exact hℓ.comm_comm _ _ _

/-- The base words: `ℓ (ρ (thomWord 0 k)) = ℓ (ρ a ^ e(k))`. -/
theorem thomLength_zero (hℓ : IsThomLength ℓ) (ρ : FreeGroup (Fin 2) →* H) (k : ℤ) :
    ℓ (ρ (thomWord 0 k)) = ℓ (ρ (of 0) ^ baseExp k) := by
  rw [thomWord_zero, _root_.map_mul, _root_.map_mul, _root_.map_inv, hℓ.conj, _root_.map_pow]

/-- **Thom's estimate (uniform form).** If `ℓ (ρ a ^ m) ≤ 2⁻¹²` for some `1 ≤ m ≤ q`, then
`ℓ (ρ (thomWord (2 j) 0)) ≤ 2⁻¹² / 2 ^ j` for all `j ≥ q`. -/
theorem thomLength_le (hℓ : IsThomLength ℓ) (ρ : FreeGroup (Fin 2) →* H) {q m : ℕ}
    (hm1 : 1 ≤ m) (hmq : m ≤ q) (hsmall : ℓ (ρ (of 0) ^ m) ≤ (2 ^ 12)⁻¹) {j : ℕ} (hj : q ≤ j) :
    ℓ (ρ (thomWord (2 * j) 0)) ≤ (2 ^ 12)⁻¹ / 2 ^ j := by
  set x : ℕ → ℤ → ℝ := fun n k => ℓ (ρ (thomWord n k))
  have hs : x 0 m ≤ (2 ^ 12)⁻¹ := by
    simp only [x]
    rw [thomLength_zero hℓ]
    have : baseExp (m : ℤ) = m := by
      have := baseExp_of_pos (k := (m : ℤ)) (by exact_mod_cast hm1)
      exact_mod_cast this
    rwa [this]
  have := spread_of_small (x := x) (fun _ _ => hℓ.nonneg _) (fun _ _ => hℓ.le_two _)
    (fun n k => thomLength_rec hℓ ρ n k) hs j 0 (by
      rw [zero_sub, abs_neg, Nat.abs_cast]; exact_mod_cast hmq.trans hj)
  simpa only [ge_iff_le, zero_add] using this

end Group

end TopologyByExample.OpenProblems.Solutions.TbeOp0461

end

end _Consolidated_004

-- Source: TbeOp1142/Strips.lean
section _Consolidated_005

/-!
# Matching convergent sequences with vertical strips

Partition the real line at each term of a strictly increasing convergent sequence and its
limit. Matching corresponding strips gives an area-preserving bijection of the plane.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology MeasureTheory

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1142

private def label (u : ℕ → ℝ) (x : ℝ) : Option ℕ := by
  classical
  exact if h : ∃ n, x < u n then some (Nat.find h) else none

private theorem label_some {u : ℕ → ℝ} {x : ℝ} {n : ℕ} :
    label u x = some n ↔ x < u n ∧ ∀ m < n, u m ≤ x := by
  classical
  unfold label
  split_ifs with h
  · simp only [Option.some.injEq, Nat.find_eq_iff, not_lt]
  · simp only [false_iff, not_and]
    exact fun hx ↦ (h ⟨n, hx⟩).elim

private theorem label_none {u : ℕ → ℝ} {a x : ℝ} (hu : StrictMono u)
    (ha : Tendsto u atTop (𝓝 a)) : label u x = none ↔ a ≤ x := by
  classical
  have hle n : u n ≤ a := ge_of_tendsto ha ((eventually_ge_atTop n).mono fun _ h ↦ hu.monotone h)
  unfold label
  split_ifs with h
  · obtain ⟨n, hn⟩ := h
    simp only [(hn.trans_le (hle n)).not_ge]
  · simp only [true_iff]
    exact le_of_tendsto' ha fun n ↦ le_of_not_gt fun hn ↦ h ⟨n, hn⟩

private theorem label_succ {u : ℕ → ℝ} (hu : StrictMono u) (x : ℝ) (n : ℕ) :
    label u x = some (n + 1) ↔ u n ≤ x ∧ x < u (n + 1) := by
  rw [label_some]
  exact ⟨fun h ↦ ⟨h.2 _ n.lt_succ_self, h.1⟩,
    fun h ↦ ⟨h.2, fun m hm ↦ (hu.monotone (Nat.le_of_lt_succ hm)).trans h.1⟩⟩

private theorem label_cut {u : ℕ → ℝ} (hu : StrictMono u) (x : ℝ) (n : ℕ) :
    x < u n ↔ ∃ k ≤ n, label u x = some k := by
  classical
  constructor
  · intro hx
    have he : ∃ k, x < u k := ⟨n, hx⟩
    exact ⟨Nat.find he, Nat.find_min' he hx, by simp only [label, he, ↓reduceDIte]⟩
  · rintro ⟨k, hk, hh⟩
    exact (label_some.mp hh).1.trans_le (hu.monotone hk)

private theorem measurable_labels {u : ℕ → ℝ} {a : ℝ} (hu : StrictMono u)
    (ha : Tendsto u atTop (𝓝 a)) (k : Option ℕ) :
    MeasurableSet ((fun p : Plane ↦ label u p.1) ⁻¹' {k}) := by
  cases k with
  | none =>
    simpa only [preimage, mem_singleton_iff, label_none hu ha] using
      (measurableSet_le (measurable_const (a := a)) measurable_fst)
  | some n =>
    cases n with
    | zero =>
      simpa [preimage, label_some] using
        (measurableSet_lt (show Measurable (Prod.fst : Plane → ℝ) from measurable_fst)
          (measurable_const (a := u 0)))
    | succ n =>
      simpa only [preimage, mem_singleton_iff, label_succ hu, inter_def, mem_ofPred_eq] using
        ((measurableSet_le (measurable_const (a := u n)) measurable_fst).inter
          (measurableSet_lt measurable_fst (measurable_const (a := u (n + 1)))))

/-- Match the cutoff half-planes at all sequence terms and at their limits, keeping the
horizontal coordinate independent of the vertical coordinate and commuting with vertical
reflection. -/
theorem exists_match_strips {u v : ℕ → ℝ} {a b : ℝ} (hu : StrictMono u)
    (ha : Tendsto u atTop (𝓝 a)) (hv : StrictMono v) (hb : Tendsto v atTop (𝓝 b)) :
    ∃ M : Motion,
      (∀ p : Plane, M.e (p.1, -p.2) = ((M.e p).1, -(M.e p).2)) ∧
      (∀ (p : Plane) n, p.1 < u n ↔ (M.e p).1 < v n) ∧
      (∀ p : Plane, p.1 < a ↔ (M.e p).1 < b) := by
  let c n := (v (n + 1) - v n) / (u (n + 1) - u n)
  have hc n : 0 < c n := div_pos (sub_pos.mpr (hv n.lt_succ_self))
    (sub_pos.mpr (hu n.lt_succ_self))
  let f : Option ℕ → Motion
    | none => stretch 1 (b - a) zero_lt_one
    | some 0 => stretch 1 (v 0 - u 0) zero_lt_one
    | some (n + 1) => stretch (c n) (v n - c n * u n) (hc n)
  have hm k (p : Plane) : label u p.1 = k ↔ label v ((f k).e p).1 = k := by
    cases k with
    | none =>
      rw [label_none hu ha, label_none hv hb]
      change a ≤ p.1 ↔ b ≤ 1 * p.1 + (b - a)
      constructor <;> intro h <;> linarith
    | some n =>
      cases n with
      | zero =>
        simp only [label_some, Nat.not_lt_zero, IsEmpty.forall_iff, implies_true, and_true]
        change p.1 < u 0 ↔ 1 * p.1 + (v 0 - u 0) < v 0
        constructor <;> intro h <;> linarith
      | succ n =>
        rw [label_succ hu, label_succ hv]
        change _ ↔ v n ≤ c n * p.1 + (v n - c n * u n) ∧
          c n * p.1 + (v n - c n * u n) < v (n + 1)
        have ht : c n * (u (n + 1) - u n) = v (n + 1) - v n :=
          div_mul_cancel₀ _ (sub_ne_zero.mpr (hu n.lt_succ_self).ne')
        rw [mul_sub] at ht
        constructor
        · rintro ⟨hl, hr⟩
          constructor
          · linarith [mul_le_mul_of_nonneg_left hl (hc n).le]
          · linarith [mul_lt_mul_of_pos_left hr (hc n)]
        · rintro ⟨hl, hr⟩
          exact ⟨le_of_mul_le_mul_left (by linarith : c n * u n ≤ c n * p.1) (hc n),
            lt_of_mul_lt_mul_left (by linarith : c n * p.1 < c n * u (n + 1)) (hc n).le⟩
  let M := paste _ _ (measurable_labels hu ha) (measurable_labels hv hb) f hm
  have he p : label u p.1 = label v (M.e p).1 := ((hm _ p).mp rfl).symm
  refine ⟨M, ?_, ?_, ?_⟩
  · intro p
    change (f (label u p.1)).e (p.1, -p.2) =
      (((f (label u p.1)).e p).1, -((f (label u p.1)).e p).2)
    cases label u p.1 with
    | none => simp only [stretch, one_mul, inv_one, MeasurableEquiv.coe_mk, Equiv.coe_fn_mk, f]
    | some n => cases n <;> simp [f, stretch]
  · intro p n
    rw [label_cut hu, label_cut hv, he]
  · intro p
    rw [lt_iff_not_ge, lt_iff_not_ge, ← label_none hu ha, ← label_none hv hb, he]

end TopologyByExample.OpenProblems.Solutions.TbeOp1142

end

end _Consolidated_005

-- Source: TbeOp1173/TotallyMinimal.lean
section _Consolidated_006

/-!
# The plane motion group is totally minimal

Every continuous surjective homomorphism `φ` from `PlaneMotion = ℂ ⋊ 𝕋` onto a Hausdorff
topological group `H` is an open map. (A Hausdorff topological group with this property is called
*totally minimal*.)

As W. Xi and M. Shlossberg report (*C-minimal topological groups*, arXiv:2010.03208, Remark 3.12
and Example 3.13), the total minimality of the Euclidean motion groups `ℝⁿ ⋊ SO(n)`, `n ≥ 2`, is
due to M. Mayer (1997, Examples 2.6(i)); T. Banakh (*Categorically closed topological groups*,
2017, Theorem 13) gives another route; and the case `n = 2` answers Question 3.10(b) of Dikranjan
and Megrelishvili. Neither Mayer's nor Banakh's paper was read; the elementary argument below is
the agents' own and may differ from theirs.

## The argument

Let `D = { g | ‖g.z‖ ≤ 1 }`, a compact set containing the rotation subgroup. By the openness
criterion `isOpenMap_of_isCompact_image_mem_nhds` it suffices to show that `φ(D)` is a
neighbourhood of `1`. Suppose not. Then every neighbourhood `W` of `1` in `H` contains `φ(g)` for
some `g` with `‖g.z‖ > 1`. The commutator of `g` with the half-turn `(0, -1)` is the translation
by `c = -2 r⁻¹ z`, of length `> 2`, and its image lies in `W⁻¹ W'`, where `W'` is a conjugate of
`W`. Since the circle is compact, every neighbourhood `V₁` of `1` contains a neighbourhood that
stays inside `V₁` under conjugation by every `φ(0, t)` (a tube-lemma argument). Hence, for a
suitable `W`, the images of the translations by `t c` lie in `V₁` for all unit `t`. Every complex
number of modulus at most `2` is a sum of two unit complex numbers, so the translation by `1` is
the product of the translations by `t c` and `u c` for some unit `t, u`, and its image lies in
`V₁ V₁`. As `V₁` can be chosen inside any given neighbourhood `V`, the image of the translation
by `1` lies in every neighbourhood of `1`, so it is `1` because `H` is Hausdorff. Then `φ` kills
every translation, so `φ(G)` is the image of the rotations, which lie in `D`; thus `φ(D) = H`,
a contradiction.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1173.PlaneMotion

open Topology Filter Set Function Pointwise

/-- Every complex number of modulus at most `2` is the sum of two unit complex numbers. -/
theorem exists_circle_add_eq (v : ℂ) (hv : ‖v‖ ≤ 2) : ∃ t u : Circle, (t : ℂ) + u = v := by
  set α := Complex.arg v
  set β := Real.arccos (‖v‖ / 2)
  refine ⟨Circle.exp (α + β), Circle.exp (α - β), ?_⟩
  have h1 : -1 ≤ ‖v‖ / 2 := by linarith [norm_nonneg v]
  have h2 : ‖v‖ / 2 ≤ 1 := by linarith
  rw [Circle.coe_exp, Circle.coe_exp]
  calc Complex.exp (↑(α + β) * Complex.I) + Complex.exp (↑(α - β) * Complex.I)
      = Complex.exp (α * Complex.I) *
          (Complex.exp (β * Complex.I) + Complex.exp (-β * Complex.I)) := by
        rw [mul_add, ← Complex.exp_add, ← Complex.exp_add]
        push_cast
        ring_nf
    _ = Complex.exp (α * Complex.I) * (2 * Complex.cos β) := by rw [Complex.two_cos]
    _ = ‖v‖ * Complex.exp (α * Complex.I) := by
        rw [← Complex.ofReal_cos, Real.cos_arccos h1 h2]
        push_cast
        ring
    _ = v := Complex.norm_mul_exp_arg_mul_I v

/-- **Total minimality of `ℂ ⋊ 𝕋`.** Every continuous surjective homomorphism from the plane
motion group onto a Hausdorff topological group is an open map. -/
theorem isOpenMap_of_continuous_surjective {H : Type*} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] [T2Space H] (φ : PlaneMotion →* H) (hφ : Continuous φ)
    (hs : Surjective φ) : IsOpenMap φ := by
  refine isOpenMap_of_isCompact_image_mem_nhds φ hφ (isCompact_closedBall_z 1) ?_
  by_contra hD
  set ψ : Circle → H := fun t ↦ φ (rot t) with hψdef
  have hψ : Continuous ψ := hφ.comp continuous_rot
  -- every neighbourhood of `1` contains the image of a long element
  have hi : ∀ W ∈ 𝓝 (1 : H), ∃ g : PlaneMotion, φ g ∈ W ∧ 1 < ‖g.z‖ := by
    intro W hW
    by_contra hcon
    push Not at hcon
    apply hD
    refine mem_of_superset hW fun h hh ↦ ?_
    obtain ⟨g, rfl⟩ := hs h
    exact ⟨g, hcon g hh, rfl⟩
  -- conjugation by the rotations is uniformly continuous at `1`
  have tube : ∀ V ∈ 𝓝 (1 : H),
      {h : H | ∀ t : Circle, ψ t * h * (ψ t)⁻¹ ∈ V} ∈ 𝓝 (1 : H) := by
    intro V hV
    have := (isCompact_univ (X := Circle)).eventually_forall_of_forall_eventually
      (x₀ := (1 : H)) (P := fun h t ↦ ψ t * h * (ψ t)⁻¹ ∈ V) ?_
    · filter_upwards [this] with h hh t using hh t (mem_univ t)
    intro t _
    have hc : Continuous fun p : H × Circle ↦ ψ p.2 * p.1 * (ψ p.2)⁻¹ := by fun_prop
    exact hc.continuousAt.preimage_mem_nhds (by simpa only [mul_one, mul_inv_cancel] using hV)
  have hconj : ∀ (t : Circle) (z : ℂ), φ (trans (t * z)) = ψ t * φ (trans z) * (ψ t)⁻¹ := by
    intro t z
    rw [← rot_mul_trans_mul_rot_inv]
    simp only [map_mul, map_inv, hψdef]
  -- the image of the translation by `1` lies in every neighbourhood of `1`
  have hii : ∀ V ∈ 𝓝 (1 : H), φ (trans 1) ∈ V := by
    intro V hV
    obtain ⟨V₁, hV₁o, hV₁1, hV₁V⟩ := exists_open_nhds_one_mul_subset hV
    have hS := tube V₁ (hV₁o.mem_nhds hV₁1)
    obtain ⟨V₃, hV₃o, hV₃1, hV₃S⟩ := exists_open_nhds_one_mul_subset hS
    have hV₂ : V₃ ∩ V₃⁻¹ ∈ 𝓝 (1 : H) :=
      inter_mem (hV₃o.mem_nhds hV₃1) (inv_mem_nhds_one H (hV₃o.mem_nhds hV₃1))
    obtain ⟨g, hgW, hg⟩ := hi _ (tube _ hV₂)
    have ha : φ g ∈ V₃ ∩ V₃⁻¹ := by simpa [hψdef, show rot 1 = 1 from rfl] using hgW 1
    have hb := hgW (-1)
    set c : ℂ := -2 * ((g.r : ℂ)⁻¹ * g.z) with hc
    have hkey : g⁻¹ * (rot (-1) * g * (rot (-1))⁻¹) = trans c := by
      ext
      · simp only [mul_z, inv_z, inv_r, Circle.coe_inv, rot_z, rot_r, Circle.coe_neg,
          Circle.coe_one, neg_mul, one_mul, zero_add, mul_r, inv_neg, inv_one, mul_zero, neg_zero,
          add_zero, mul_neg, hc, trans_z]
        ring
      · simp only [mul_r, inv_r, rot_r, neg_mul, one_mul, inv_neg, inv_one, mul_neg, mul_one,
          neg_neg, inv_mul_cancel, Circle.coe_one, trans_r]
    have hcS : φ (trans c) ∈ {h : H | ∀ t : Circle, ψ t * h * (ψ t)⁻¹ ∈ V₁} := by
      rw [← hkey, map_mul, map_inv]
      refine hV₃S (Set.mul_mem_mul ha.2 ?_)
      simpa only [map_mul, map_inv, hψdef] using hb.1
    have hcnorm : ‖c‖ = 2 * ‖g.z‖ := by simp only [hc, neg_mul, norm_neg, Complex.norm_mul,
        Complex.norm_ofNat, norm_inv, Circle.norm_coe, inv_one, one_mul]
    have hc0 : c ≠ 0 := by
      intro h0
      rw [h0, norm_zero] at hcnorm
      linarith
    obtain ⟨t, u, htu⟩ := exists_circle_add_eq c⁻¹ (by
      rw [norm_inv, hcnorm]
      have : (1 : ℝ) ≤ 2 * ‖g.z‖ := by linarith
      calc (2 * ‖g.z‖)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ this
        _ ≤ 2 := by norm_num)
    have h1 : trans 1 = trans (t * c) * trans (u * c) := by
      rw [← trans_add, ← add_mul, htu, inv_mul_cancel₀ hc0]
    rw [h1, map_mul, hconj, hconj]
    exact hV₁V (Set.mul_mem_mul (hcS t) (hcS u))
  have h1 : φ (trans 1) = 1 := by
    by_contra hne
    exact hii _ (isOpen_compl_singleton.mem_nhds (Ne.symm hne)) rfl
  -- hence `φ` kills every translation
  have hrot : ∀ t : Circle, φ (trans t) = 1 := by
    intro t
    have := hconj t 1
    rw [mul_one] at this
    rw [this, h1]
    simp only [mul_one, mul_inv_cancel]
  have hdisc : ∀ v : ℂ, ‖v‖ ≤ 2 → φ (trans v) = 1 := by
    intro v hv
    obtain ⟨t, u, rfl⟩ := exists_circle_add_eq v hv
    rw [trans_add, map_mul, hrot, hrot, one_mul]
  have hall : ∀ w : ℂ, φ (trans w) = 1 := by
    intro w
    obtain ⟨n, hn⟩ := exists_nat_ge (‖w‖ / 2)
    have hpos : (0 : ℝ) < n + 1 := by positivity
    have hw : w = ((n + 1 : ℕ) : ℂ) * (w / ((n + 1 : ℕ) : ℂ)) := by
      field_simp
    rw [hw, trans_nsmul, map_pow, hdisc, one_pow]
    rw [norm_div, Complex.norm_natCast, div_le_iff₀ (by exact_mod_cast hpos)]
    push_cast
    linarith
  -- so the image of `D` is everything
  apply hD
  have : φ '' {g : PlaneMotion | ‖g.z‖ ≤ 1} = univ := by
    refine eq_univ_of_forall fun h ↦ ?_
    obtain ⟨g, rfl⟩ := hs h
    refine ⟨rot g.r, by simp only [mem_ofPred_eq, rot_z, norm_zero, zero_le_one], ?_⟩
    conv_rhs => rw [eq_trans_mul_rot g]
    rw [map_mul, hall, one_mul]
  rw [this]
  exact univ_mem

end TopologyByExample.OpenProblems.Solutions.TbeOp1173.PlaneMotion

end

end _Consolidated_006

-- Source: TbeOp3453/Refit.lean
section _Consolidated_007

/-!
# Replacing a homeomorphism off a closed set by piecewise moves

Let `e` be a self-homeomorphism of `Z = ℕ → ℕ → Bool` and `L` a closed set. We build a
homeomorphism `e'` which agrees with `e` on `L`, is as close to `e` as we like (both `e'` and its
inverse agree with `e` and its inverse on any prescribed finite set of entries), and which near
every point outside `L` is a single move.

The complement of `L` is cut into maximal uniform neighbourhoods (a Whitney decomposition): for
`x ∉ L` take the least admissible depth `N ≥ n₀` with `U N x` disjoint from `L`. These sets
partition the complement of `L`, and they become small near `L`. The image of each piece under
`e` is clopen; we cut it into finitely many boxes, cut the piece into equally many boxes, and map
box to box by moves. The resulting map is a continuous bijection of a compact Hausdorff space.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3453

/-- A continuous self-map of `Z` is uniformly continuous with respect to the sets `U n`. -/
theorem exists_depth_map (f : Z → Z) (hf : Continuous f) (n : ℕ) :
    ∃ N, ∀ x, ∀ y ∈ U N x, f y ∈ U n (f x) := by
  have h : ∀ p : Fin n × Fin n, ∃ N, ∀ x, ∀ y ∈ U N x, f y p.1 p.2 = f x p.1 p.2 := fun p ↦
    exists_depth (fun z ↦ f z p.1 p.2)
      ((continuous_apply (p.2 : ℕ)).comp ((continuous_apply (p.1 : ℕ)).comp hf))
  choose N hN using h
  refine ⟨Finset.univ.sup N, fun x y hy i hi j hj ↦ ?_⟩
  exact hN (⟨i, hi⟩, ⟨j, hj⟩) x y (U_mono (Finset.le_sup (Finset.mem_univ _)) x hy)

/-! ### The Whitney decomposition -/

section Whitney

variable {L : Set Z} {n₀ : ℕ}

theorem exists_whitney (hL : IsClosed L) {x : Z} (hx : x ∉ L) :
    ∃ N, n₀ ≤ N ∧ U N x ⊆ Lᶜ := by
  obtain ⟨N, hN⟩ := exists_U_subset hL.isOpen_compl hx
  exact ⟨max N n₀, le_max_right _ _, (U_mono (le_max_left _ _) x).trans hN⟩

open Classical in
/-- The depth of the Whitney piece of `x`. -/
def wN (L : Set Z) (n₀ : ℕ) (x : Z) : ℕ :=
  if h : ∃ N, n₀ ≤ N ∧ U N x ⊆ Lᶜ then Nat.find h else 0

/-- The Whitney piece of `x`. -/
def wV (L : Set Z) (n₀ : ℕ) (x : Z) : Set Z := U (wN L n₀ x) x

theorem wN_spec (hL : IsClosed L) {x : Z} (hx : x ∉ L) :
    n₀ ≤ wN L n₀ x ∧ U (wN L n₀ x) x ⊆ Lᶜ := by
  classical
  have h := exists_whitney (n₀ := n₀) hL hx
  rw [wN, dite_eq_left h]
  exact Nat.find_spec h

theorem wN_le (hL : IsClosed L) {x : Z} (hx : x ∉ L) {N : ℕ} (hN : n₀ ≤ N) (hU : U N x ⊆ Lᶜ) :
    wN L n₀ x ≤ N := by
  classical
  have h := exists_whitney (n₀ := n₀) hL hx
  rw [wN, dite_eq_left h]
  exact Nat.find_min' h ⟨hN, hU⟩

theorem mem_wV_self (L : Set Z) (n₀ : ℕ) (x : Z) : x ∈ wV L n₀ x := mem_U_self _ _

theorem wV_subset_compl (hL : IsClosed L) {x : Z} (hx : x ∉ L) : wV L n₀ x ⊆ Lᶜ :=
  (wN_spec hL hx).2

theorem wV_subset_U (hL : IsClosed L) {x : Z} (hx : x ∉ L) : wV L n₀ x ⊆ U n₀ x :=
  U_mono (wN_spec hL hx).1 x

theorem wV_eq (hL : IsClosed L) {x y : Z} (hx : x ∉ L) (hy : y ∈ wV L n₀ x) :
    wV L n₀ y = wV L n₀ x := by
  have hyL : y ∉ L := wV_subset_compl hL hx hy
  have hUeq : U (wN L n₀ x) y = U (wN L n₀ x) x := U_eq_of_mem hy
  have h₁ : wN L n₀ y ≤ wN L n₀ x :=
    wN_le hL hyL (wN_spec hL hx).1 (hUeq ▸ (wN_spec hL hx).2)
  have h₂ : wN L n₀ x ≤ wN L n₀ y := by
    refine wN_le hL hx (wN_spec hL hyL).1 ?_
    rw [U_eq_of_mem (U_mono h₁ y (mem_U_comm.1 (show y ∈ U (wN L n₀ x) x from hy)))]
    exact (wN_spec hL hyL).2
  have : wN L n₀ y = wN L n₀ x := le_antisymm h₁ h₂
  rw [wV, wV, this, hUeq]

theorem wV_near (hL : IsClosed L) {x₀ y : Z} (hx₀ : x₀ ∈ L) {M : ℕ} (hy : y ∈ U M x₀)
    (hyL : y ∉ L) : wV L n₀ y ⊆ U M x₀ := by
  have hlt : M < wN L n₀ y := by
    by_contra hle
    have := (U_mono (not_lt.1 hle) y).trans (wN_spec hL hyL).2
    exact this (mem_U_comm.1 hy) hx₀
  rw [wV, ← U_eq_of_mem hy]
  exact U_mono hlt.le y

theorem wV_eq_box (L : Set Z) (n₀ : ℕ) (x : Z) : wV L n₀ x = box (code (wN L n₀ x) x) :=
  (box_code _ _).symm

end Whitney

/-! ### Piecewise moves -/

open Classical in
/-- Apply the move of the first pair of `l` whose first box contains the point. -/
def pmap (l : List (List (List Bool) × List (List Bool))) (y : Z) : Z :=
  if h : ∃ p ∈ l, y ∈ box p.1 then move (Classical.choose h).1 (Classical.choose h).2 y else y

theorem pmap_eq {l : List (List (List Bool) × List (List Bool))}
    (hl : l.Pairwise fun p q ↦ DisjBox p.1 q.1) {p : List (List Bool) × List (List Bool)}
    (hp : p ∈ l) {y : Z} (hy : y ∈ box p.1) : pmap l y = move p.1 p.2 y := by
  have h : ∃ p ∈ l, y ∈ box p.1 := ⟨p, hp, hy⟩
  rw [pmap, dite_eq_left h]
  obtain ⟨hq, hyq⟩ := Classical.choose_spec h
  by_contra hne
  have hpq : Classical.choose h ≠ p := fun e ↦ hne (by rw [e])
  have : Std.Symm fun p q : List (List Bool) × List (List Bool) ↦ DisjBox p.1 q.1 :=
    ⟨fun _ _ h ↦ Disjoint.symm h⟩
  exact disjoint_left.1 (hl.forall hq hp hpq) hyq hy

open Classical in
/-- The pieces chosen for a set `V` and its image under `e`. -/
def pc (e : Z ≃ₜ Z) (V : Set Z) : List (List (List Bool) × List (List Bool)) :=
  if h : ∃ l, Pieces V (e '' V) l then Classical.choose h else []

section Refit

variable (e : Z ≃ₜ Z) {L : Set Z} (hL : IsClosed L) (n₀ : ℕ)

theorem pieces_pc (L : Set Z) (x : Z) :
    Pieces (wV L n₀ x) (e '' wV L n₀ x) (pc e (wV L n₀ x)) := by
  have h : ∃ l, Pieces (wV L n₀ x) (e '' wV L n₀ x) l := by
    rw [wV_eq_box]
    refine exists_pieces _ ?_ ((box_nonempty _).image _)
    rw [← wV_eq_box]
    exact ⟨e.isClosedMap _ (isClopen_U _ _).1, e.isOpenMap _ (isClopen_U _ _).2⟩
  rw [pc, dite_eq_left h]
  exact Classical.choose_spec h

open Classical in
/-- The refitted map. -/
def refit (e : Z ≃ₜ Z) (L : Set Z) (n₀ : ℕ) (x : Z) : Z :=
  if x ∈ L then e x else pmap (pc e (wV L n₀ x)) x

include hL

theorem refit_local {x : Z} (hx : x ∉ L) :
    ∃ p ∈ pc e (wV L n₀ x), x ∈ box p.1 ∧ ∀ y ∈ box p.1, y ∉ L ∧
      wV L n₀ y = wV L n₀ x ∧ refit e L n₀ y = move p.1 p.2 y := by
  have hP := pieces_pc e n₀ L x
  have hxV : x ∈ ⋃ p ∈ pc e (wV L n₀ x), box p.1 := by
    rw [hP.union₁]
    exact mem_wV_self _ _ _
  obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.1 hxV
  refine ⟨p, hp, hxp, fun y hy ↦ ?_⟩
  have hyV : y ∈ wV L n₀ x := by
    rw [← hP.union₁]
    exact mem_iUnion₂.2 ⟨p, hp, hy⟩
  have hyL : y ∉ L := wV_subset_compl hL hx hyV
  have hwV : wV L n₀ y = wV L n₀ x := wV_eq hL hx hyV
  refine ⟨hyL, hwV, ?_⟩
  rw [refit, ite_eq_right hyL, hwV]
  exact pmap_eq hP.pw₁ hp hy

theorem refit_mem {x : Z} (hx : x ∉ L) : refit e L n₀ x ∈ e '' wV L n₀ x := by
  obtain ⟨p, hp, hxp, hloc⟩ := refit_local e hL n₀ hx
  rw [(hloc x hxp).2.2, ← (pieces_pc e n₀ L x).union₂]
  exact mem_iUnion₂.2 ⟨p, hp, move_mem_box _ _ _⟩

theorem refit_injective : Function.Injective (refit e L n₀) := by
  intro x y hxy
  by_cases hx : x ∈ L <;> by_cases hy : y ∈ L
  · simp only [refit, ite_eq_left hx, ite_eq_left hy] at hxy
    exact e.injective hxy
  · exfalso
    obtain ⟨z, hz, hzy⟩ := refit_mem e hL n₀ hy
    rw [refit, ite_eq_left hx, ← hzy] at hxy
    exact wV_subset_compl hL hy hz (e.injective hxy ▸ hx)
  · exfalso
    obtain ⟨z, hz, hzx⟩ := refit_mem e hL n₀ hx
    have h' : refit e L n₀ y = e y := by rw [refit, ite_eq_left hy]
    rw [h', ← hzx] at hxy
    exact wV_subset_compl hL hx hz (e.injective hxy ▸ hy)
  · have hV : wV L n₀ x = wV L n₀ y := by
      obtain ⟨z, hz, hzx⟩ := refit_mem e hL n₀ hx
      obtain ⟨w, hw, hwy⟩ := refit_mem e hL n₀ hy
      have hzw : z = w := e.injective (hzx.trans (hxy.trans hwy.symm))
      rw [← wV_eq hL hx hz, wV_eq hL hy (hzw ▸ hw)]
    obtain ⟨p, hp, hxp, hlocx⟩ := refit_local e hL n₀ hx
    obtain ⟨q, hq, hyq, hlocy⟩ := refit_local e hL n₀ hy
    rw [← hV] at hq
    have h₁ := (hlocx x hxp).2.2
    have h₂ := (hlocy y hyq).2.2
    have hpq : p = q := by
      by_contra hne
      have : Std.Symm fun p q : List (List Bool) × List (List Bool) ↦ DisjBox p.2 q.2 :=
        ⟨fun _ _ h ↦ Disjoint.symm h⟩
      refine disjoint_left.1 ((pieces_pc e n₀ L x).pw₂.forall hp hq hne)
        (move_mem_box p.1 p.2 x) ?_
      rw [← h₁, hxy, h₂]
      exact move_mem_box _ _ _
    subst hpq
    rw [← move_move (ps := p.2) hxp, ← move_move (ps := p.2) hyq, ← h₁, ← h₂, hxy]

theorem refit_surjective : Function.Surjective (refit e L n₀) := by
  intro z
  by_cases hz : e.symm z ∈ L
  · exact ⟨e.symm z, by rw [refit, ite_eq_left hz, e.apply_symm_apply]⟩
  · have hP := pieces_pc e n₀ L (e.symm z)
    have hzW : z ∈ ⋃ p ∈ pc e (wV L n₀ (e.symm z)), box p.2 := by
      rw [hP.union₂]
      exact ⟨e.symm z, mem_wV_self _ _ _, e.apply_symm_apply z⟩
    obtain ⟨p, hp, hzp⟩ := mem_iUnion₂.1 hzW
    have hy : move p.2 p.1 z ∈ wV L n₀ (e.symm z) := by
      rw [← hP.union₁]
      exact mem_iUnion₂.2 ⟨p, hp, move_mem_box _ _ _⟩
    have hyL : move p.2 p.1 z ∉ L := wV_subset_compl hL hz hy
    refine ⟨move p.2 p.1 z, ?_⟩
    rw [refit, ite_eq_right hyL, wV_eq hL hz hy, pmap_eq hP.pw₁ hp (move_mem_box _ _ _),
      move_move hzp]

theorem continuous_refit : Continuous (refit e L n₀) := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  by_cases hx : x ∈ L
  · intro O hO
    rw [refit, ite_eq_left hx] at hO
    obtain ⟨t, htO, ht, hxt⟩ := mem_nhds_iff.1 hO
    obtain ⟨M, hM⟩ := exists_U_subset ht hxt
    obtain ⟨M', hM'⟩ := exists_U_subset ((isOpen_U M (e x)).preimage e.continuous)
      (mem_U_self M (e x))
    refine Filter.mem_map.2 (mem_of_superset ((isOpen_U M' x).mem_nhds (mem_U_self _ _))
      fun y hy ↦ ?_)
    refine htO (hM ?_)
    by_cases hyL : y ∈ L
    · rw [refit, ite_eq_left hyL]
      exact hM' hy
    · obtain ⟨w, hw, hwy⟩ := refit_mem e hL n₀ hyL
      rw [← hwy]
      exact hM' (wV_near hL hx hy hyL hw)
  · obtain ⟨p, -, hxp, hloc⟩ := refit_local e hL n₀ hx
    refine (continuous_move p.1 p.2).continuousAt.congr ?_
    exact eventuallyEq_of_mem ((isOpen_box _).mem_nhds hxp) fun y hy ↦ (hloc y hy).2.2.symm

end Refit

/-- **Refitting.** A homeomorphism can be changed off a closed set `L` into one which near every
point outside `L` is a single move, while staying close to the original at depth `n`. -/
theorem exists_refit (e : Z ≃ₜ Z) {L : Set Z} (hL : IsClosed L) (n : ℕ) :
    ∃ e' : Z ≃ₜ Z, (∀ x ∈ L, e' x = e x) ∧ (∀ x, e' x ∈ U n (e x)) ∧
      (∀ y, e'.symm y ∈ U n (e.symm y)) ∧
      ∀ x ∉ L, ∃ qs ps, x ∈ box qs ∧ e' x = move qs ps x := by
  obtain ⟨N, hN⟩ := exists_depth_map e e.continuous n
  set n₀ := max N n
  let f : Z ≃ Z := Equiv.ofBijective (refit e L n₀)
    ⟨refit_injective e hL n₀, refit_surjective e hL n₀⟩
  let e' : Z ≃ₜ Z := Continuous.homeoOfEquivCompactToT2 (f := f) (continuous_refit e hL n₀)
  have he' : ∀ x, e' x = refit e L n₀ x := fun _ ↦ rfl
  have hnear : ∀ x, x ∉ L → e' x ∈ e '' U n₀ x := fun x hx ↦ by
    obtain ⟨w, hw, hwx⟩ := refit_mem e hL n₀ hx
    exact ⟨w, wV_subset_U hL hx hw, by rw [he', hwx]⟩
  refine ⟨e', fun x hx ↦ by rw [he', refit, ite_eq_left hx], fun x ↦ ?_, fun y ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases hx : x ∈ L
    · rw [he', refit, ite_eq_left hx]
      exact mem_U_self _ _
    · obtain ⟨w, hw, hwx⟩ := hnear x hx
      rw [← hwx]
      exact hN x w (U_mono (le_max_left _ _) x hw)
  · set x := e'.symm y
    have hy : e' x = y := e'.apply_symm_apply y
    by_cases hx : x ∈ L
    · rw [← hy, he', refit, ite_eq_left hx, e.symm_apply_apply]
      exact mem_U_self _ _
    · obtain ⟨w, hw, hwx⟩ := hnear x hx
      rw [← hy, ← hwx, e.symm_apply_apply]
      exact mem_U_comm.1 (U_mono (le_max_right _ _) x hw)
  · obtain ⟨p, -, hxp, hloc⟩ := refit_local e hL n₀ hx
    exact ⟨p.1, p.2, hxp, (hloc x hxp).2.2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3453

end

end _Consolidated_007

-- Source: TbeOp4268/Basic.lean
section _Consolidated_008

/-!
# A non-normal space of scattered height two separating countable closed sets

The points are row vertices `row α` and column vertices `col β` (`α, β < ω₁`) and cells
`cell α β`. Cells are isolated. A neighbourhood of `row α` must contain the cells `cell α β` for
all `β` in a left neighbourhood `(t, α)` of `α`, and a neighbourhood of `col β` must contain the
cells `cell α β` for all large enough `α`. (A row with `α` zero or a successor is isolated.)

The space is Hausdorff and has a basis of clopen sets. Its nonisolated points are vertices, so
they form a discrete set of cardinality at most `ℵ₁`, and the column vertices are not isolated.
The closed sets of rows and of columns cannot be separated: closing off a choice of column
neighbourhoods gives a limit ordinal `α` at which the row neighbourhood meets them. A countable
closed set lies in a clopen set containing only countably many vertices, and there the countable
separation lemma
`TopologyByExample.OpenProblems.Solutions.TbeOp4268.exists_open_separation_of_countable`
applies.

This answers Question 3 of L. Ludwig in E. Pearl (ed.), *Problems from Topology Proceedings*,
Topology Atlas, 2003, Oxford 2000 problems, p. 157, with `λ = ℵ₁`. The construction was proposed
by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by
the agents and by Lean. Not claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Order
open scoped Ordinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4268

/-- The points of the space: row vertices, column vertices and cells. -/
inductive Pt : Type
  /-- The row vertex with index `α`. -/
  | row (α : OmegaOne)
  /-- The column vertex with index `β`. -/
  | col (β : OmegaOne)
  /-- The isolated cell in row `α` and column `β`. -/
  | cell (α β : OmegaOne)

namespace Pt

/-- `U` is a neighbourhood of the point `x`, in the sense defining the topology. -/
def Good : Pt → Set Pt → Prop
  | row α, U => ∀ᶠ β in 𝓝[<] α, cell α β ∈ U
  | col β, U => ∀ᶠ α in atTop, cell α β ∈ U
  | cell _ _, _ => True

/-- A superset of a neighbourhood is a neighbourhood. -/
theorem Good.mono {x : Pt} {U V : Set Pt} (h : Good x U) (hUV : U ⊆ V) : Good x V := by
  cases x with
  | row α => exact Eventually.mono (p := fun β ↦ cell α β ∈ U) h fun _ hb ↦ hUV hb
  | col β => exact Eventually.mono (p := fun α ↦ cell α β ∈ U) h fun _ ha ↦ hUV ha
  | cell _ _ => trivial

/-- The intersection of two neighbourhoods is a neighbourhood. -/
theorem Good.inter {x : Pt} {U V : Set Pt} (hU : Good x U) (hV : Good x V) : Good x (U ∩ V) := by
  cases x with
  | row α => exact Eventually.and (p := fun β ↦ cell α β ∈ U) hU hV
  | col β => exact Eventually.and (p := fun α ↦ cell α β ∈ U) hU hV
  | cell _ _ => trivial

/-- The topology: a set is open when it is a neighbourhood of each of its points. -/
instance : TopologicalSpace Pt where
  IsOpen U := ∀ x ∈ U, Good x U
  isOpen_univ x _ := by
    cases x with
    | row α => exact Eventually.of_forall fun _ ↦ mem_univ _
    | col β => exact Eventually.of_forall fun _ ↦ mem_univ _
    | cell _ _ => trivial
  isOpen_inter U V hU hV x hx := (hU x hx.1).inter (hV x hx.2)
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hUS, hxU⟩ := mem_sUnion.1 hx
    exact (hS U hUS x hxU).mono (subset_sUnion_of_mem hUS)

/-- A set is open when it is a neighbourhood of each of its points. -/
theorem isOpen_iff {U : Set Pt} : IsOpen U ↔ ∀ x ∈ U, Good x U := Iff.rfl

/-! ### Filters on the indices -/

/-- The complement of a point is a left neighbourhood of `α` in the filter `𝓝[<] α`. -/
theorem compl_singleton_mem_nhdsLT (α β : OmegaOne) : ({β}ᶜ : Set OmegaOne) ∈ 𝓝[<] α := by
  by_cases h : β < α
  · exact mem_of_superset (Ioo_mem_nhdsLT h) fun _ hx ↦ ne_of_gt hx.1
  · exact mem_of_superset self_mem_nhdsWithin fun _ hx ↦ ne_of_lt (lt_of_lt_of_le hx (not_lt.1 h))

/-- The complement of a point is eventually large. -/
theorem compl_singleton_mem_atTop (α : OmegaOne) : ({α}ᶜ : Set OmegaOne) ∈ atTop :=
  mem_of_superset (Ioi_mem_atTop α) fun _ hx ↦ ne_of_gt hx

/-! ### Clopen sets -/

/-- Cells are isolated. -/
theorem isOpen_singleton_cell (α β : OmegaOne) : IsOpen ({cell α β} : Set Pt) := by
  intro x hx
  rw [mem_singleton_iff] at hx
  subst hx
  trivial

/-- Points are closed. -/
theorem isOpen_compl_singleton (y : Pt) : IsOpen ({y}ᶜ : Set Pt) := by
  intro x hx
  cases x with
  | row α =>
    cases y with
    | cell a b =>
      exact Eventually.mono (p := fun β ↦ β ∈ ({b}ᶜ : Set OmegaOne))
        (compl_singleton_mem_nhdsLT α b) fun β hβ h ↦ hβ (cell.inj h).2
    | _ => exact Eventually.of_forall fun β h ↦ Pt.noConfusion h
  | col β =>
    cases y with
    | cell a b =>
      exact Eventually.mono (p := fun α ↦ α ∈ ({a}ᶜ : Set OmegaOne))
        (compl_singleton_mem_atTop a) fun α hα h ↦ hα (cell.inj h).1
    | _ => exact Eventually.of_forall fun α h ↦ Pt.noConfusion h
  | cell _ _ => trivial

/-- The space is `T₁`. -/
instance : T1Space Pt :=
  ⟨fun y ↦ isOpen_compl_iff.1 (isOpen_compl_singleton y)⟩

/-- The row set over `T`: the row vertex `row α` and the cells `cell α β` with `β ∈ T`. -/
def rowSet (α : OmegaOne) (T : Set OmegaOne) : Set Pt :=
  {x | x = row α ∨ ∃ β ∈ T, x = cell α β}

/-- The column set over `T`: the column vertex `col β` and the cells `cell α β` with `α ∈ T`. -/
def colSet (β : OmegaOne) (T : Set OmegaOne) : Set Pt :=
  {x | x = col β ∨ ∃ α ∈ T, x = cell α β}

/-- Membership of a cell in a row set. -/
theorem cell_mem_rowSet {α a b : OmegaOne} {T : Set OmegaOne} :
    cell a b ∈ rowSet α T ↔ a = α ∧ b ∈ T := by
  simp only [rowSet, mem_ofPred_eq, reduceCtorEq, cell.injEq, and_comm, ↓existsAndEq, true_and,
      false_or]

/-- Membership of a cell in a column set. -/
theorem cell_mem_colSet {β a b : OmegaOne} {T : Set OmegaOne} :
    cell a b ∈ colSet β T ↔ b = β ∧ a ∈ T := by
  simp only [colSet, mem_ofPred_eq, reduceCtorEq, false_or, cell.injEq]
  constructor
  · rintro ⟨_, h, rfl, rfl⟩
    exact ⟨rfl, h⟩
  · rintro ⟨rfl, h⟩
    exact ⟨a, h, rfl, rfl⟩

/-- A row set over a left neighbourhood of `α` is clopen. -/
theorem isClopen_rowSet {α : OmegaOne} {T : Set OmegaOne} (hT : T ∈ 𝓝[<] α) :
    IsClopen (rowSet α T) := by
  refine ⟨isOpen_compl_iff.1 ?_, ?_⟩
  · intro x hx
    cases x with
    | row a =>
      have ha : a ≠ α := fun h ↦ hx (Or.inl (by rw [h]))
      exact Eventually.of_forall fun β h ↦ ha (cell_mem_rowSet.1 h).1
    | col b =>
      exact Eventually.mono (p := fun a ↦ a ∈ ({α}ᶜ : Set OmegaOne))
        (compl_singleton_mem_atTop α) fun a ha h ↦ ha (cell_mem_rowSet.1 h).1
    | cell _ _ => trivial
  · intro x hx
    cases x with
    | row a =>
      have ha : a = α := by simpa only [rowSet, mem_ofPred_eq, row.injEq, reduceCtorEq, and_false,
          exists_const, or_false] using hx
      subst ha
      exact Eventually.mono (p := fun β ↦ β ∈ T) hT fun β hβ ↦ cell_mem_rowSet.2 ⟨rfl, hβ⟩
    | col b => simp only [rowSet, mem_ofPred_eq, reduceCtorEq, and_false, exists_const,
        or_self] at hx
    | cell _ _ => trivial

/-- A column set over a final segment is clopen. -/
theorem isClopen_colSet {β : OmegaOne} {T : Set OmegaOne} (hT : T ∈ atTop) :
    IsClopen (colSet β T) := by
  refine ⟨isOpen_compl_iff.1 ?_, ?_⟩
  · intro x hx
    cases x with
    | row a =>
      exact Eventually.mono (p := fun b ↦ b ∈ ({β}ᶜ : Set OmegaOne))
        (compl_singleton_mem_nhdsLT a β) fun b hb h ↦ hb (cell_mem_colSet.1 h).1
    | col b =>
      have hb : b ≠ β := fun h ↦ hx (Or.inl (by rw [h]))
      exact Eventually.of_forall fun a h ↦ hb (cell_mem_colSet.1 h).1
    | cell _ _ => trivial
  · intro x hx
    cases x with
    | row a => simp only [colSet, mem_ofPred_eq, reduceCtorEq, and_false, exists_const,
        or_self] at hx
    | col b =>
      have hb : b = β := by simpa only [colSet, mem_ofPred_eq, col.injEq, reduceCtorEq, and_false,
          exists_const, or_false] using hx
      subst hb
      exact Eventually.mono (p := fun a ↦ a ∈ T) hT fun a ha ↦ cell_mem_colSet.2 ⟨rfl, ha⟩
    | cell _ _ => trivial

/-- Every point has arbitrarily small clopen neighbourhoods. -/
theorem exists_isClopen_subset (x : Pt) (U : Set Pt) (hU : IsOpen U) (hx : x ∈ U) :
    ∃ W, IsClopen W ∧ x ∈ W ∧ W ⊆ U := by
  have hg := hU x hx
  cases x with
  | row α =>
    refine ⟨rowSet α {β | cell α β ∈ U}, isClopen_rowSet hg, Or.inl rfl, ?_⟩
    rintro y (rfl | ⟨β, hβ, rfl⟩)
    · exact hx
    · exact hβ
  | col β =>
    refine ⟨colSet β {α | cell α β ∈ U}, isClopen_colSet hg, Or.inl rfl, ?_⟩
    rintro y (rfl | ⟨α, hα, rfl⟩)
    · exact hx
    · exact hα
  | cell α β =>
    exact ⟨{cell α β}, ⟨isClosed_singleton, isOpen_singleton_cell α β⟩, rfl,
      singleton_subset_iff.2 hx⟩

/-- The space is Hausdorff. -/
instance : T2Space Pt := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨W, hW, hxW, hWy⟩ := exists_isClopen_subset x {y}ᶜ (isOpen_compl_singleton y) hxy
  exact ⟨W, Wᶜ, hW.isOpen, hW.compl.isOpen, hxW, fun h ↦ hWy h rfl, disjoint_compl_right⟩

/-! ### The nonisolated points -/

/-- The column vertices are not isolated. -/
theorem not_isOpen_singleton_col (β : OmegaOne) : ¬ IsOpen ({col β} : Set Pt) := by
  intro h
  obtain ⟨α, hα⟩ := (h (col β) rfl : ∀ᶠ α in atTop, cell α β ∈ ({col β} : Set Pt)).exists
  exact Pt.noConfusion (mem_singleton_iff.1 hα)

/-- The nonisolated points are vertices. -/
theorem mem_range_of_not_isOpen {x : Pt} (hx : ¬ IsOpen ({x} : Set Pt)) :
    x ∈ range (Sum.elim row col) := by
  cases x with
  | row α => exact ⟨Sum.inl α, rfl⟩
  | col β => exact ⟨Sum.inr β, rfl⟩
  | cell α β => exact absurd (isOpen_singleton_cell α β) hx

/-- The nonisolated points form a discrete set. -/
theorem isDiscrete_nonIso : IsDiscrete {x : Pt | ¬ IsOpen ({x} : Set Pt)} := by
  refine ⟨discreteTopology_iff_isOpen_singleton.2 fun ⟨x, hx⟩ ↦ ?_⟩
  rw [isOpen_induced_iff]
  obtain ⟨v, rfl⟩ := mem_range_of_not_isOpen hx
  cases v with
  | inl α =>
    refine ⟨rowSet α univ, (isClopen_rowSet univ_mem).isOpen, ?_⟩
    ext ⟨y, hy⟩
    simp only [mem_preimage, mem_singleton_iff, Subtype.mk.injEq, Sum.elim_inl]
    refine ⟨?_, fun h ↦ Or.inl h⟩
    rintro (h | ⟨β, -, rfl⟩)
    · exact h
    · exact absurd (isOpen_singleton_cell α β) hy
  | inr β =>
    refine ⟨colSet β univ, (isClopen_colSet univ_mem).isOpen, ?_⟩
    ext ⟨y, hy⟩
    simp only [mem_preimage, mem_singleton_iff, Subtype.mk.injEq, Sum.elim_inr]
    refine ⟨?_, fun h ↦ Or.inl h⟩
    rintro (h | ⟨α, -, rfl⟩)
    · exact h
    · exact absurd (isOpen_singleton_cell α β) hy

/-- There are `ℵ₁` countable ordinals. -/
theorem mk_omegaOne : Cardinal.mk OmegaOne = Cardinal.aleph 1 := by
  change Cardinal.mk (ω₁ : Ordinal.{0}).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- There are at most `ℵ₁` nonisolated points. -/
theorem mk_nonIso_le : Cardinal.mk {x : Pt | ¬ IsOpen ({x} : Set Pt)} ≤ Cardinal.aleph 1 := by
  calc Cardinal.mk {x : Pt | ¬ IsOpen ({x} : Set Pt)}
      ≤ Cardinal.mk (range (Sum.elim row col)) :=
        Cardinal.mk_le_mk_of_subset fun _ hx ↦ mem_range_of_not_isOpen hx
    _ ≤ Cardinal.mk (OmegaOne ⊕ OmegaOne) := Cardinal.mk_range_le
    _ = Cardinal.aleph 1 := by
        rw [Cardinal.mk_sum, Cardinal.lift_id, mk_omegaOne]
        exact Cardinal.add_eq_self (Cardinal.aleph0_le_aleph 1)

/-! ### Non-normality -/

/-- The row vertices form a closed set. -/
theorem isClosed_rows : IsClosed {x : Pt | ∃ α, x = row α} := by
  refine isOpen_compl_iff.1 fun x hx ↦ ?_
  cases x with
  | row α => exact absurd ⟨α, rfl⟩ hx
  | col β => exact Eventually.of_forall fun α ⟨_, h⟩ ↦ Pt.noConfusion h
  | cell _ _ => trivial

/-- The column vertices form a closed set. -/
theorem isClosed_cols : IsClosed {x : Pt | ∃ β, x = col β} := by
  refine isOpen_compl_iff.1 fun x hx ↦ ?_
  cases x with
  | row α => exact Eventually.of_forall fun β ⟨_, h⟩ ↦ Pt.noConfusion h
  | col β => exact absurd ⟨β, rfl⟩ hx
  | cell _ _ => trivial

/-- Closing off: given `s : ω₁ → ω₁`, a countable ordinal above `g` and above `s β` for every
`β ≤ g`. -/
theorem exists_next (s : OmegaOne → OmegaOne) (g : OmegaOne) :
    ∃ b, g < b ∧ ∀ β ≤ g, s β < b := by
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (((OmegaOne.countable_Iic g).image s).insert g)
  exact ⟨succ c, (hc (mem_insert _ _)).trans_lt (lt_succ c),
    fun β hβ ↦ (hc (mem_insert_of_mem _ (mem_image_of_mem s hβ))).trans_lt (lt_succ c)⟩

/-- The space is not normal: the closed sets of rows and of columns cannot be separated. -/
theorem not_normalSpace : ¬ NormalSpace Pt := by
  intro hN
  obtain ⟨U, V, hU, hV, hCU, hRV, hUV⟩ :=
    normal_separation isClosed_cols isClosed_rows (by
      rw [disjoint_left]
      rintro x ⟨β, rfl⟩ ⟨α, h⟩
      exact Pt.noConfusion h)
  have hs : ∀ β, ∃ s, ∀ α, s ≤ α → cell α β ∈ U := fun β ↦
    eventually_atTop.1 (hU (col β) (hCU ⟨β, rfl⟩))
  choose s hs using hs
  choose next hnext using exists_next s
  let γ : ℕ → OmegaOne := fun n ↦ next^[n] ⊥
  have hγ : ∀ n, γ (n + 1) = next (γ n) := fun n ↦ Function.iterate_succ_apply' next n ⊥
  have hbdd : BddAbove (range γ) := OmegaOne.bddAbove_of_countable (countable_range γ)
  let α := ⨆ n, γ n
  have hlt : ∀ n, γ n < α := fun n ↦
    ((hγ n).symm ▸ (hnext (γ n)).1 : γ n < γ (n + 1)).trans_le (le_ciSup hbdd (n + 1))
  have hrow : ∀ᶠ β in 𝓝[<] α, cell α β ∈ V := hV (row α) (hRV ⟨α, rfl⟩)
  obtain ⟨t, ht, htV⟩ := (mem_nhdsLT_iff_exists_Ioo_subset' (hlt 0)).1 hrow
  obtain ⟨n, hn⟩ := (lt_ciSup_iff hbdd).1 ht
  have hcV : cell α (γ n) ∈ V := htV ⟨hn, hlt n⟩
  have hsα : s (γ n) ≤ α :=
    ((hγ n).symm ▸ (hnext (γ n)).2 (γ n) le_rfl : s (γ n) < γ (n + 1)).le.trans
      (le_ciSup hbdd (n + 1))
  exact disjoint_left.1 hUV (hs (γ n) α hsα) hcV

/-! ### Separating countable closed sets -/

/-- The index of a point: its row or column, and for a cell the smaller of the two. -/
noncomputable def rank : Pt → OmegaOne
  | row α => α
  | col β => β
  | cell α β => min α β

/-- The points of index at most `γ` form a clopen set. -/
theorem isClopen_rank_le (γ : OmegaOne) : IsClopen {x : Pt | rank x ≤ γ} := by
  refine ⟨isOpen_compl_iff.1 fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · cases x with
    | row α =>
      have hα : γ < α := not_le.1 hx
      exact Eventually.mono (p := fun β ↦ β ∈ Ioo γ α) (Ioo_mem_nhdsLT hα)
        fun β hβ h ↦ (not_le.2 (lt_min hα hβ.1)) h
    | col β =>
      have hβ : γ < β := not_le.1 hx
      exact Eventually.mono (p := fun α ↦ α ∈ Ioi γ) (Ioi_mem_atTop γ)
        fun α hα h ↦ (not_le.2 (lt_min hα hβ)) h
    | cell _ _ => trivial
  · cases x with
    | row α => exact Eventually.of_forall fun β ↦ (min_le_left α β).trans hx
    | col β => exact Eventually.of_forall fun α ↦ (min_le_right α β).trans hx
    | cell _ _ => trivial

/-- Only countably many nonisolated points have index at most `γ`. -/
theorem countable_rank_le_nonIso (γ : OmegaOne) :
    ({x : Pt | rank x ≤ γ} ∩ {x | ¬ IsOpen ({x} : Set Pt)}).Countable := by
  refine (((OmegaOne.countable_Iic γ).image row).union
    ((OmegaOne.countable_Iic γ).image col)).mono ?_
  rintro x ⟨hr, hx⟩
  obtain ⟨v, rfl⟩ := mem_range_of_not_isOpen hx
  cases v with
  | inl α => exact Or.inl ⟨α, hr, rfl⟩
  | inr β => exact Or.inr ⟨β, hr, rfl⟩

/-- A countable closed set and a disjoint closed set have disjoint open neighbourhoods. -/
theorem exists_separation_of_countable {A B : Set Pt} (hAc : A.Countable) (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ U V : Set Pt, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V := by
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (hAc.image rank)
  set S := {x : Pt | rank x ≤ γ}
  have hS := isClopen_rank_le γ
  have hAS : A ⊆ S := fun x hx ↦ hγ (mem_image_of_mem rank hx)
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    exists_open_separation_of_countable exists_isClopen_subset hA (hB.inter hS.isClosed)
      (hAB.mono_right inter_subset_left)
      ((countable_rank_le_nonIso γ).mono (inter_subset_inter_left _
        (union_subset hAS inter_subset_right)))
  refine ⟨U ∩ S, V ∪ Sᶜ, hU.inter hS.isOpen, hV.union hS.compl.isOpen,
    subset_inter hAU hAS, fun x hx ↦ ?_, ?_⟩
  · by_cases hxS : x ∈ S
    · exact Or.inl (hBV ⟨hx, hxS⟩)
    · exact Or.inr hxS
  · rw [disjoint_union_right]
    exact ⟨hUV.mono_left inter_subset_left, disjoint_compl_right.mono_left inter_subset_right⟩

end Pt

end TopologyByExample.OpenProblems.Solutions.TbeOp4268

end

end _Consolidated_008

-- Source: TbeOp4648/FiniteProjections.lean
section _Consolidated_009

/-!
# Uniformly separated partitions of the pole graph

After any finite set of coordinates has been fixed, the coordinate functions extend over
a connected domain obtained by removing finitely many points of the plane. Its dense
subset cannot split into two sets uniformly separated in those coordinates.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4648

private theorem finite_coordinates {S : Set ℂ} {E : Set (PoleSpace S × PoleSpace S)}
    (hE : E ∈ uniformity (PoleSpace S)) :
    ∃ I : Set (Index S), I.Finite ∧ ∃ r : I → ℝ, (∀ i, 0 < r i) ∧
      ∀ x y : PoleSpace S, (∀ i : I, dist (x.val i.val) (y.val i.val) < r i) → (x, y) ∈ E := by
  rw [uniformity_setCoe, Filter.mem_comap] at hE
  obtain ⟨U, hU, hUE⟩ := hE
  rw [Pi.uniformity, Filter.mem_iInf] at hU
  obtain ⟨I, hI, V, hV, rfl⟩ := hU
  have h (i : I) := (Metric.uniformity_basis_dist.comap
    (fun p : (Index S → ℂ) × (Index S → ℂ) ↦ (p.1 i.val, p.2 i.val))).mem_iff.mp (hV i)
  choose r hr hrV using h
  exact ⟨I, hI, r, hr, fun x y hxy ↦ hUE (mem_iInter.mpr fun i ↦ hrV i (hxy i))⟩

private theorem partition_of_dense {A D I : Type*} [TopologicalSpace D] [PreconnectedSpace D]
    [Finite I] (u : A → D) (hu : DenseRange u) (g : I → D → ℂ) (hg : ∀ i, Continuous (g i))
    (r : I → ℝ) (hr : ∀ i, 0 < r i) (P : Set A)
    (hcrit : ∀ x y, (∀ i, dist (g i (u x)) (g i (u y)) < r i) → (x ∈ P ↔ y ∈ P)) :
    ∀ x y, x ∈ P → y ∈ P := by
  classical
  let L := closure (u '' P)
  let R := closure (u '' Pᶜ)
  have hcov : L ∪ R = univ := by
    rw [show L ∪ R = closure (u '' (P ∪ Pᶜ)) by rw [image_union, closure_union]]
    rw [union_compl_self, image_univ, hu.closure_range]
  have hdis : Disjoint L R := by
    apply disjoint_left.mpr
    intro z hzL hzR
    let W := ⋂ i : I, {v : D | dist (g i v) (g i z) < r i / 2}
    have hW : IsOpen W := isOpen_iInter_of_finite fun i ↦
      isOpen_lt ((hg i).dist continuous_const) continuous_const
    have hzW : z ∈ W := mem_iInter.mpr fun i ↦ by simpa only [mem_ofPred_eq, dist_self,
        Nat.ofNat_pos, div_pos_iff_of_pos_right] using half_pos (hr i)
    obtain ⟨_, hxW, x, hxP, rfl⟩ := mem_closure_iff.mp hzL W hW hzW
    obtain ⟨_, hyW, y, hyP, rfl⟩ := mem_closure_iff.mp hzR W hW hzW
    apply hyP ((hcrit x y ?_).mp hxP)
    intro i
    have hx : dist (g i (u x)) (g i z) < r i / 2 := mem_iInter.mp hxW i
    have hy : dist (g i (u y)) (g i z) < r i / 2 := mem_iInter.mp hyW i
    rw [dist_comm] at hy
    linarith [dist_triangle (g i (u x)) (g i z) (g i (u y))]
  have hside := (isPreconnected_iff_subset_of_fully_disjoint_closed isClosed_univ).mp
    (isPreconnected_univ (α := D)) L R isClosed_closure isClosed_closure hcov.ge hdis
  intro x y hx
  by_contra hy
  have hxL : u x ∈ L := subset_closure (mem_image_of_mem u hx)
  have hyR : u y ∈ R := subset_closure (mem_image_of_mem u hy)
  rcases hside with h | h
  · exact hdis.notMem_of_mem_left (h (mem_univ (u y))) hyR
  · exact hdis.notMem_of_mem_left hxL (h (mem_univ (u x)))

/-- Every partition into two uniformly separated sets in the pole graph is trivial. -/
theorem pole_uniform_partition {S : Set ℂ} (hS : Dense S) (P : Set (PoleSpace S))
    (hE : {p : PoleSpace S × PoleSpace S | p.1 ∈ P ↔ p.2 ∈ P} ∈ uniformity (PoleSpace S)) :
    ∀ x y, x ∈ P → y ∈ P := by
  classical
  obtain ⟨I, hI, r, hr, hcrit⟩ := finite_coordinates hE
  let U : Set ℂ := Subtype.val '' ((some : ↥(Sᶜ) → Index S) ⁻¹' I)
  have hfin : U.Finite := (hI.preimage (fun _ _ _ _ he ↦ Option.some.inj he)).image Subtype.val
  have hconn : IsConnected Uᶜ := hfin.countable.isConnected_compl_of_one_lt_rank
    (by rw [Complex.rank_real_complex]; norm_num)
  let D := ↥(Uᶜ)
  let : ConnectedSpace D := isConnected_iff_connectedSpace.mp hconn
  let : Fintype I := hI.fintype
  have hSU : S ⊆ Uᶜ := by
    rintro z hz ⟨a, _, rfl⟩
    exact a.property hz
  let u : S → D := fun x ↦ ⟨x.val, hSU x.property⟩
  have hu : DenseRange u := by
    intro z
    rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    apply hS z.val |> fun hz ↦ closure_mono ?_ hz
    rintro x hx
    exact ⟨u ⟨x, hx⟩, mem_range_self _, rfl⟩
  let g (i : I) (z : D) := coord S z.val i.val
  have hg (i : I) : Continuous (g i) := by
    obtain ⟨i, hi⟩ := i
    cases i with
    | none => exact continuous_subtypeVal
    | some a =>
      apply (continuous_subtypeVal.sub continuous_const).inv₀
      intro z
      apply sub_ne_zero.mpr
      rintro he
      exact z.property ⟨a, hi, he.symm⟩
  rintro ⟨_, x, rfl⟩ ⟨_, y, rfl⟩
  exact partition_of_dense u hu g hg r hr (polePoint ⁻¹' P)
    (fun a b hab ↦ hcrit (polePoint a) (polePoint b) hab) x y

end TopologyByExample.OpenProblems.Solutions.TbeOp4648

end

end _Consolidated_009
