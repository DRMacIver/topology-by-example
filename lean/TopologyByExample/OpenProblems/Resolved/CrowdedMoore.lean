/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Topology.MetricSpace.Perfect
import Mathlib.Topology.Metrizable.CompletelyMetrizable
import Mathlib.Topology.MetricSpace.PiNat
import TopologyByExample.OpenProblems.Resolved.DisjointChoice
import TopologyByExample.OpenProblems.Resolved.NbhdSystem

/-!
# A crowded Moore space with a weak uniform base and no uniform base

The space is a closed discrete copy of the Cantor set `C` together with open copies of `C`, called
pieces. Each piece has a level, and the `n`-th neighbourhood of a point `x` of the discrete copy
contains an open set `R x p` in each piece `p` of level at least `n`. The pieces belong to an
almost disjoint family of convergent sequences `T` in `C`: the sets `R x p`, for `x ∈ T`, shrink to
one point `0` of the piece. The family is chosen so that for each partition of `C` into countably
many parts `S n` some `T` of level `n` lies in `S n`. So the neighbourhoods of the points `x`
cannot be shrunk to be point-finite on the pieces. Further pieces make the points of the discrete
copy non-isolated.

This answers a question of C. E. Aull (Problem B13 in *Problems from Topology Proceedings*).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CrowdedMoore

open PearlTopologyProceedings1

/-- The Cantor set. -/
private abbrev C : Type := ℕ → Bool

private def o : C := fun _ ↦ false

private abbrev cyl (x : C) (n : ℕ) : Set C := PiNat.cylinder x n

private theorem cyl_eq {x y : C} {n : ℕ} (h : y ∈ cyl x n) : cyl y n = cyl x n :=
  PiNat.mem_cylinder_iff_eq.mp h

private theorem exists_notMem_cyl {x y : C} (h : x ≠ y) : ∃ n, y ∉ cyl x n := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h
  exact ⟨i + 1, fun hy ↦ hi (hy i (Nat.lt_succ_self i)).symm⟩

/-! ### The combinatorial data -/

/-- Pieces with levels, and the traces of the points on the pieces. -/
private structure Data where
  P : Type
  level : P → ℕ
  R : C → P → Set C
  isOpen : ∀ x p, ∀ q ∈ R x p, ∃ k, cyl q k ⊆ R x p
  isClosed : ∀ x p, ∀ q ∉ R x p, ∃ k, Disjoint (cyl q k) (R x p)
  sep : ∀ x y, x ≠ y → ∃ m, ∀ p, m ≤ level p → Disjoint (R x p) (R y p)
  crowded : ∀ x n, ∃ p, n ≤ level p ∧ (R x p).Nonempty
  finite₁ : ∀ p p', p ≠ p' → {x | (R x p).Nonempty ∧ (R x p').Nonempty}.Finite
  finite₂ : ∀ p q q', q ≠ q' → {x | q ∈ R x p ∧ q' ∈ R x p}.Finite
  large : ∀ h : C → ℕ, ∃ p q, {x | h x ≤ level p ∧ q ∈ R x p}.Infinite

/-- Countable sets with uncountable closure, with a level. -/
private abbrev Λ : Type := {s : (ℕ → C) × ℕ // ¬ (closure (range s.1)).Countable}

private theorem mk_Λ : #Λ ≤ 𝔠 := (mk_subtype_le _).trans (by simp)

private theorem continuum_le_mk_closure {s : Set C} (hs : s.Countable)
    (h : ¬ (closure s).Countable) : 𝔠 ≤ #(closure s \ s : Set C) := by
  have : IsCompletelyMetrizableSpace C :=
    IsCompletelyMetrizableSpace_of_isCompletelyPseudoMetrizableSpace
  obtain ⟨f, hf, -, hinj⟩ := isClosed_closure.exists_nat_bool_injection_of_not_countable h
  have h1 : 𝔠 ≤ #(closure s) := by
    have := mk_le_mk_of_subset hf
    rw [mk_range_eq f hinj] at this
    simpa using this
  by_contra! hlt
  have h2 : #(closure s) ≤ #(closure s \ s : Set C) + #s := by
    refine (mk_le_mk_of_subset ?_).trans (mk_union_le _ _)
    intro x hx
    by_cases hxs : x ∈ s
    exacts [.inr hxs, .inl ⟨hx, hxs⟩]
  exact (h1.trans h2).not_gt (add_lt_of_lt aleph0_le_continuum hlt
    ((le_aleph0_iff_set_countable.mpr hs).trans_lt aleph0_lt_continuum))

/-- Distinct limits for the countable sets. -/
private theorem exists_limits : ∃ z : Λ → C, Function.Injective z ∧
    ∀ s : Λ, z s ∈ closure (range s.val.1) \ range s.val.1 := by
  obtain ⟨Q, hQ, hd⟩ := exists_disjoint_choice mk_Λ
    (fun s ↦ singleton '' (closure (range s.val.1) \ range s.val.1)) fun s Z hZ ↦ by
      have hle := continuum_le_mk_closure (countable_range s.val.1) s.property
      obtain ⟨x, hx, hxZ⟩ := not_subset.mp fun hsub ↦
        (hle.trans (mk_le_mk_of_subset hsub)).not_gt hZ
      exact ⟨{x}, mem_image_of_mem _ hx, finite_singleton x, disjoint_singleton_left.mpr hxZ⟩
  choose z hz hzQ using hQ
  refine ⟨z, fun s t h ↦ ?_, hz⟩
  by_contra hne
  have : Disjoint (Q s) (Q t) := hd hne
  rw [← hzQ, ← hzQ, h] at this
  exact disjoint_left.mp this rfl rfl

private theorem exists_data : Nonempty Data := by
  classical
  obtain ⟨z, hzi, hz⟩ := exists_limits
  have hex (s : Λ) (i : ℕ) : ∃ x ∈ range s.val.1, x ∈ cyl (z s) (s.val.2 + i) := by
    obtain ⟨x, hx, hxr⟩ := mem_closure_iff.mp (hz s).1 _ (PiNat.isOpen_cylinder _ (z s) _)
      (PiNat.self_mem_cylinder (z s) (s.val.2 + i))
    exact ⟨x, hxr, hx⟩
  choose y hyr hyc using hex
  have hyz (s : Λ) (i : ℕ) : y s i ≠ z s := fun h ↦ (hz s).2 (h ▸ hyr s i)
  -- a point different from the limit occurs only finitely often
  have hfin (s : Λ) (x : C) (hx : x ≠ z s) : ∃ k, ∀ i ≥ k, y s i ≠ x := by
    obtain ⟨k, hk⟩ := exists_notMem_cyl hx.symm
    refine ⟨k, fun i hi h ↦ hk ?_⟩
    exact PiNat.cylinder_anti _ (hi.trans (Nat.le_add_left i _)) (h ▸ hyc s i)
  have hinter (s t : Λ) (hst : s ≠ t) : (range (y s) ∩ range (y t)).Finite := by
    obtain ⟨k, hk⟩ := exists_notMem_cyl (hzi.ne hst)
    refine ((finite_Iio k).image (y s) |>.union ((finite_Iio k).image (y t))).subset ?_
    rintro _ ⟨⟨i, rfl⟩, j, hj⟩
    by_contra hn
    have hi : k ≤ i := not_lt.mp fun h ↦ hn (.inl ⟨i, h, rfl⟩)
    have hj' : k ≤ j := not_lt.mp fun h ↦ hn (.inr ⟨j, h, hj⟩)
    have h1 : y s i ∈ cyl (z s) k :=
      PiNat.cylinder_anti _ (hi.trans (Nat.le_add_left i _)) (hyc s i)
    have h2 : y s i ∈ cyl (z t) k :=
      hj ▸ PiNat.cylinder_anti _ (hj'.trans (Nat.le_add_left j _)) (hyc t j)
    exact hk (cyl_eq h1 ▸ (PiNat.mem_cylinder_comm _ _ _).mp h2)
  let R (x : C) : Λ ⊕ C × ℕ → Set C
    | .inl s => {q | ∃ i, y s i = x ∧ q ∈ cyl o i}
    | .inr p => {_q | p.1 = x}
  have hR (x : C) (s : Λ) (i : ℕ) (q : C) (h1 : y s i = x) (h2 : q ∈ cyl o i) :
      q ∈ R x (.inl s) := ⟨i, h1, h2⟩
  have hR' (x : C) (s : Λ) (q : C) (h : q ∈ R x (.inl s)) : ∃ i, y s i = x ∧ q ∈ cyl o i := h
  have hS (x : C) (p : C × ℕ) (q : C) : q ∈ R x (.inr p) ↔ p.1 = x := Iff.rfl
  refine ⟨{
    P := Λ ⊕ C × ℕ
    level := Sum.elim (fun s ↦ s.val.2) Prod.snd
    R := R
    isOpen := ?_
    isClosed := ?_
    sep := ?_
    crowded := ?_
    finite₁ := ?_
    finite₂ := ?_
    large := ?_ }⟩
  · rintro x (s | p) q hq
    · obtain ⟨i, hi, hqi⟩ := hq
      exact ⟨i, fun q' hq' ↦ ⟨i, hi, (cyl_eq hqi).subset hq'⟩⟩
    · exact ⟨0, fun _ _ ↦ hq⟩
  · rintro x (s | p) q hq
    · by_cases hx : ∃ i, y s i = x
      · refine ⟨Nat.find hx, disjoint_left.mpr fun q' hq' hq'' ↦ ?_⟩
        obtain ⟨i, hi, hqi⟩ := hR' x s q' hq''
        have h0 : q' ∈ cyl o (Nat.find hx) := PiNat.cylinder_anti _ (Nat.find_min' hx hi) hqi
        refine hq (hR x s _ q (Nat.find_spec hx) ?_)
        rw [← cyl_eq h0]
        exact (PiNat.mem_cylinder_comm _ _ _).mp hq'
      · exact ⟨0, disjoint_left.mpr fun q' _ hq' ↦ hx ((hR' x s q' hq').imp fun _ h ↦ h.1)⟩
    · exact ⟨0, disjoint_left.mpr fun q' _ hq' ↦ hq hq'⟩
  · intro x x' hne
    obtain ⟨m, hm⟩ := exists_notMem_cyl hne
    refine ⟨m, ?_⟩
    rintro (s | p) hl
    · refine disjoint_left.mpr fun q hq hq' ↦ hm ?_
      obtain ⟨i, rfl, -⟩ := hR' x s q hq
      obtain ⟨j, rfl, -⟩ := hR' x' s q hq'
      have hl' : m ≤ s.val.2 := hl
      have h1 : y s i ∈ cyl (z s) m :=
        PiNat.cylinder_anti _ (hl'.trans (Nat.le_add_right _ i)) (hyc s i)
      have h2 : y s j ∈ cyl (z s) m :=
        PiNat.cylinder_anti _ (hl'.trans (Nat.le_add_right _ j)) (hyc s j)
      rwa [cyl_eq h1]
    · exact disjoint_left.mpr fun q hq hq' ↦ hne (Eq.trans (Eq.symm hq) hq')
  · exact fun x n ↦ ⟨.inr (x, n), le_rfl, o, rfl⟩
  · have hrange (x : C) (s : Λ) (h : (R x (.inl s)).Nonempty) : x ∈ range (y s) := by
      obtain ⟨q, hq⟩ := h
      exact (hR' x s q hq).imp fun _ h ↦ h.1
    have hr (x : C) (p : C × ℕ) (h : (R x (.inr p)).Nonempty) : x = p.1 := by
      obtain ⟨q, hq⟩ := h
      exact Eq.symm hq
    rintro (s | p) (s' | p') hne
    · exact (hinter s s' fun h ↦ hne (congrArg Sum.inl h)).subset
        fun x hx ↦ ⟨hrange x s hx.1, hrange x s' hx.2⟩
    · exact (finite_singleton p'.1).subset fun x hx ↦ hr x p' hx.2
    · exact (finite_singleton p.1).subset fun x hx ↦ hr x p hx.1
    · exact (finite_singleton p.1).subset fun x hx ↦ hr x p hx.1
  · rintro (s | p) q q' hne
    · have h0 : ∃ q₀, (q₀ = q ∨ q₀ = q') ∧ o ≠ q₀ := by
        by_cases h : o = q
        · exact ⟨q', .inr rfl, fun h' ↦ hne (h.symm.trans h')⟩
        · exact ⟨q, .inl rfl, h⟩
      obtain ⟨q₀, hq₀, h0⟩ := h0
      obtain ⟨k, hk⟩ := exists_notMem_cyl h0
      refine ((finite_Iio k).image (y s)).subset ?_
      rintro x ⟨h1, h2⟩
      obtain ⟨i, hi, hqi⟩ : ∃ i, y s i = x ∧ q₀ ∈ cyl o i := by
        rcases hq₀ with rfl | rfl
        exacts [hR' x s _ h1, hR' x s _ h2]
      exact ⟨i, not_le.mp fun h ↦ hk (PiNat.cylinder_anti _ h hqi), hi⟩
    · exact (finite_singleton p.1).subset fun x hx ↦ Eq.symm hx.1
  · intro h
    obtain ⟨n, hn⟩ : ∃ n, ¬ (h ⁻¹' {n}).Countable := by
      by_contra! hall
      have hc : (univ : Set C).Countable := (countable_iUnion hall).mono fun x _ ↦
        mem_iUnion.mpr ⟨h x, rfl⟩
      have hle : #C ≤ ℵ₀ := mk_le_aleph0_iff.mpr (countable_univ_iff.mp hc)
      exact hle.not_gt (by simp [aleph0_lt_continuum])
    obtain ⟨c, hcs, hc, hd⟩ :=
      (IsSeparable.of_separableSpace (h ⁻¹' {n})).exists_countable_dense_subset
    have hne : c.Nonempty := by
      by_contra he
      rw [not_nonempty_iff_eq_empty.mp he, closure_empty] at hd
      exact hn (countable_empty.mono hd)
    obtain ⟨f, rfl⟩ := hc.exists_eq_range hne
    let s : Λ := ⟨(f, n), fun hcl ↦ hn (hcl.mono hd)⟩
    refine ⟨.inl s, o, fun hfi ↦ ?_⟩
    have hsub : range (y s) ⊆ {x | h x ≤ n ∧ o ∈ R x (.inl s)} := by
      rintro _ ⟨i, rfl⟩
      exact ⟨le_of_eq (hcs (hyr s i)), i, rfl, PiNat.self_mem_cylinder _ _⟩
    choose k hk using fun x : C ↦ fun hx : x ≠ z s ↦ hfin s x hx
    -- a finite range avoids a neighbourhood of the limit
    have hz' : ∃ m, ∀ x ∈ range (y s), x ∉ cyl (z s) m := by
      have hm (x : C) : ∃ m, x ≠ z s → x ∉ cyl (z s) m := by
        by_cases hx : x = z s
        · exact ⟨0, fun h ↦ (h hx).elim⟩
        · obtain ⟨m, hm⟩ := exists_notMem_cyl (Ne.symm hx)
          exact ⟨m, fun _ ↦ hm⟩
      choose m hm using hm
      obtain ⟨N, hN⟩ := ((hfi.subset hsub).image m).bddAbove
      refine ⟨N, ?_⟩
      rintro _ ⟨i, rfl⟩ hc
      exact hm _ (hyz s i)
        (PiNat.cylinder_anti _ (hN (mem_image_of_mem m (mem_range_self i))) hc)
    obtain ⟨m, hm⟩ := hz'
    exact hm _ (mem_range_self m) (PiNat.cylinder_anti _ (Nat.le_add_left m _) (hyc s m))

/-! ### The space -/

section Space

variable (D : Data)

/-- The points: the discrete copy of the Cantor set and the pieces. -/
private inductive X
  | a (x : C)
  | b (p : D.P) (q : C)

/-- Basic neighbourhoods. -/
private def g (n : ℕ) : X D → Set (X D)
  | .a x => {z | match z with
    | .a y => y = x
    | .b p q => n ≤ D.level p ∧ q ∈ D.R x p}
  | .b p q => {z | match z with
    | .a _ => False
    | .b p' q' => p' = p ∧ q' ∈ cyl q n}

private def S : NbhdSystem (X D) where
  g := g D
  self n z := by
    cases z with
    | a x => exact rfl
    | b p q => exact ⟨rfl, PiNat.self_mem_cylinder q n⟩
  anti z m n h := by
    cases z with
    | a x =>
      rintro (y | ⟨p, q⟩) hw
      · exact hw
      · exact ⟨h.trans hw.1, hw.2⟩
    | b p q =>
      rintro (y | ⟨p', q'⟩) hw
      · exact hw
      · exact ⟨hw.1, PiNat.cylinder_anti _ h hw.2⟩
  nbhd n z w hw := by
    cases z with
    | a x =>
      cases w with
      | a y =>
        obtain rfl : y = x := hw
        exact ⟨n, Subset.rfl⟩
      | b p q =>
        obtain ⟨k, hk⟩ := D.isOpen x p q hw.2
        refine ⟨k, ?_⟩
        rintro (y | ⟨p', q'⟩) hv
        · exact hv.elim
        · obtain ⟨rfl, hv⟩ := hv
          exact ⟨hw.1, hk hv⟩
    | b p q =>
      cases w with
      | a y => exact hw.elim
      | b p' q' =>
        obtain ⟨rfl, hw⟩ := hw
        refine ⟨n, ?_⟩
        rintro (y | ⟨p'', q''⟩) hv
        · exact hv
        · exact ⟨hv.1, cyl_eq hw ▸ hv.2⟩

private instance : TopologicalSpace (X D) := (S D).topology

private instance : (S D).Compatible := ⟨rfl⟩

private theorem t1 : T1Space (X D) := by
  refine (S D).t1Space fun z w hzw ↦ ?_
  cases z with
  | a x =>
    cases w with
    | a y => exact ⟨0, fun h ↦ hzw (congrArg X.a (show y = x from h).symm)⟩
    | b p q => exact ⟨D.level p + 1, fun h ↦ absurd h.1 (by omega)⟩
  | b p q =>
    cases w with
    | a y => exact ⟨0, id⟩
    | b p' q' =>
      by_cases hp : p' = p
      · subst hp
        obtain ⟨n, hn⟩ := exists_notMem_cyl (show q ≠ q' from fun h ↦ hzw (h ▸ rfl))
        exact ⟨n, fun h ↦ hn h.2⟩
      · exact ⟨0, fun h ↦ hp h.1⟩

private theorem regular : RegularSpace (X D) := by
  refine (S D).regularSpace fun n z w hw ↦ ?_
  cases z with
  | a x =>
    cases w with
    | a y =>
      obtain ⟨m, hm⟩ := D.sep y x (show y ≠ x from hw)
      refine ⟨m, disjoint_left.mpr ?_⟩
      rintro (v | ⟨p, q⟩) h1 h2
      · exact hw ((show v = y from h1).symm.trans h2)
      · exact disjoint_left.mp (hm p h1.1) h1.2 h2.2
    | b p q =>
      by_cases hl : n ≤ D.level p
      · obtain ⟨k, hk⟩ := D.isClosed x p q fun h ↦ hw ⟨hl, h⟩
        refine ⟨k, disjoint_left.mpr ?_⟩
        rintro (v | ⟨p', q'⟩) h1 h2
        · exact h1
        · obtain ⟨rfl, h1⟩ := h1
          exact disjoint_left.mp hk h1 h2.2
      · refine ⟨0, disjoint_left.mpr ?_⟩
        rintro (v | ⟨p', q'⟩) h1 h2
        · exact h1
        · obtain ⟨rfl, -⟩ := h1
          exact hl h2.1
  | b p q =>
    cases w with
    | a y =>
      refine ⟨D.level p + 1, disjoint_left.mpr ?_⟩
      rintro (v | ⟨p', q'⟩) h1 h2
      · exact h2
      · obtain ⟨rfl, -⟩ := h2
        exact absurd h1.1 (by omega)
    | b p' q' =>
      refine ⟨n, disjoint_left.mpr ?_⟩
      rintro (v | ⟨p'', q''⟩) h1 h2
      · exact h1
      · obtain ⟨rfl, h1⟩ := h1
        obtain ⟨rfl, h2⟩ := h2
        refine hw ⟨rfl, ?_⟩
        have h3 : cyl q' n = cyl q n := (cyl_eq h1).symm.trans (cyl_eq h2)
        exact h3 ▸ PiNat.self_mem_cylinder q' n

private theorem moore : IsMooreSpace (X D) := by
  refine ⟨regular D, t1 D, fun n ↦ range ((S D).g n), fun n ↦ ⟨?_, ?_⟩, fun z U hU hz ↦ ?_⟩
  · rintro _ ⟨z, rfl⟩
    exact (S D).isOpen n z
  · exact eq_univ_of_forall fun z ↦ ⟨_, mem_range_self z, (S D).self n z⟩
  · obtain ⟨n, hn⟩ := (S D).isOpen_iff.mp hU z hz
    cases z with
    | a x =>
      refine ⟨n, ?_⟩
      rintro w ⟨_, ⟨⟨v, rfl⟩, hv⟩, hw⟩
      cases v with
      | a y =>
        obtain rfl : x = y := hv
        exact hn hw
      | b p q => exact hv.elim
    | b p q =>
      refine ⟨max n (D.level p + 1), ?_⟩
      rintro w ⟨_, ⟨⟨v, rfl⟩, hv⟩, hw⟩
      cases v with
      | a y =>
        have : max n (D.level p + 1) ≤ D.level p := hv.1
        omega
      | b p' q' =>
        obtain ⟨rfl, hv⟩ := hv
        refine hn ((S D).anti _ (le_max_left n (D.level p + 1)) ?_)
        cases w with
        | a y => exact hw
        | b p'' q'' => exact ⟨hw.1, cyl_eq hv ▸ hw.2⟩

private theorem crowded (z : X D) : ¬ IsOpen {z} := by
  intro ho
  obtain ⟨n, hn⟩ := (S D).isOpen_iff.mp ho z rfl
  cases z with
  | a x =>
    obtain ⟨p, hp, q, hq⟩ := D.crowded x n
    cases hn (show X.b p q ∈ (S D).g n (.a x) from ⟨hp, hq⟩)
  | b p q =>
    let q' : C := Function.update q n (!q n)
    have hq' : q' ∈ cyl q n := fun i hi ↦ Function.update_of_ne hi.ne _ _
    have h := X.b.inj (mem_singleton_iff.mp
      (hn (show X.b p q' ∈ (S D).g n (.b p q) from ⟨rfl, hq'⟩)))
    have h2 := congrFun h.2 n
    simp [q'] at h2

/-- Two points lie together in only finitely many basic sets. -/
private theorem finite_pair (z w : X D) (hzw : z ≠ w) :
    {U | (∃ n v, U = (S D).g n v) ∧ z ∈ U ∧ w ∈ U}.Finite := by
  have ab (x : C) (p : D.P) (q : C) :
      {U | (∃ n v, U = (S D).g n v) ∧ X.a x ∈ U ∧ X.b p q ∈ U}.Finite := by
    refine ((finite_Iic (D.level p)).image fun n ↦ (S D).g n (.a x)).subset ?_
    rintro _ ⟨⟨n, v, rfl⟩, h1, h2⟩
    cases v with
    | a y =>
      obtain rfl : x = y := h1
      exact ⟨n, h2.1, rfl⟩
    | b p' q' => exact h1.elim
  cases z with
  | a x =>
    cases w with
    | a y =>
      refine finite_empty.subset ?_
      rintro _ ⟨⟨n, v, rfl⟩, h1, h2⟩
      cases v with
      | a v => exact hzw (congrArg X.a ((show x = v from h1).trans (show y = v from h2).symm))
      | b p q => exact h1
    | b p q => exact ab x p q
  | b p q =>
    cases w with
    | a y => exact (ab y p q).subset fun U hU ↦ ⟨hU.1, hU.2.2, hU.2.1⟩
    | b p' q' =>
      by_cases hp : p = p'
      · subst hp
        have hq : q ≠ q' := fun h ↦ hzw (h ▸ rfl)
        obtain ⟨k, hk⟩ := exists_notMem_cyl hq
        refine ((((finite_Iic (D.level p)).prod (D.finite₂ p q q' hq)).image
          fun i ↦ (S D).g i.1 (.a i.2)).union
            ((finite_Iio k).image fun n ↦ (S D).g n (.b p q))).subset ?_
        rintro _ ⟨⟨n, v, rfl⟩, h1, h2⟩
        cases v with
        | a y => exact .inl ⟨(n, y), ⟨h1.1, h1.2, h2.2⟩, rfl⟩
        | b p₁ q₁ =>
          obtain ⟨rfl, h1⟩ := h1
          have h2' : q' ∈ cyl q n := cyl_eq h1 ▸ h2.2
          refine .inr ⟨n, not_le.mp fun h ↦ hk (PiNat.cylinder_anti _ h h2'), ?_⟩
          ext (y | ⟨p₂, q₂⟩)
          · exact Iff.rfl
          · change p₂ = p ∧ q₂ ∈ cyl q n ↔ p₂ = p ∧ q₂ ∈ cyl q₁ n
            rw [cyl_eq h1]
      · refine (((finite_Iic (D.level p)).prod (D.finite₁ p p' hp)).image
          fun i ↦ (S D).g i.1 (.a i.2)).subset ?_
        rintro _ ⟨⟨n, v, rfl⟩, h1, h2⟩
        cases v with
        | a y => exact ⟨(n, y), ⟨h1.1, ⟨q, h1.2⟩, q', h2.2⟩, rfl⟩
        | b p₁ q₁ => exact (hp (h1.1.trans h2.1.symm)).elim

private theorem weakUniformBase : HasWeakUniformBase (X D) := by
  refine ⟨_, (S D).isTopologicalBasis, fun x H hH hinf hx ↦ ?_⟩
  refine subset_antisymm (fun w hw ↦ ?_) (singleton_subset_iff.mpr hx)
  by_contra hne
  exact hinf ((finite_pair D x w (Ne.symm hne)).subset fun U hU ↦ ⟨hH hU, hx U hU, hw U hU⟩)

private theorem not_uniformBase : ¬ HasUniformBase (X D) := by
  rintro ⟨B, hB, hu⟩
  choose V hVB hxV hV using fun x : C ↦ hB.exists_subset_of_mem_open ((S D).self 0 (.a x))
    ((S D).isOpen 0 (.a x))
  choose h hh using fun x ↦ (S D).isOpen_iff.mp (hB.isOpen (hVB x)) _ (hxV x)
  have hinj : Function.Injective V := fun x y hxy ↦
    show x = y from hV y (hxy ▸ hxV x)
  obtain ⟨p, q, hinf⟩ := D.large h
  obtain ⟨_, ⟨x, -, rfl⟩, hsub⟩ := hu (.b p q) (V '' {x | h x ≤ D.level p ∧ q ∈ D.R x p})
    (by rintro _ ⟨x, -, rfl⟩; exact hVB x) (hinf.image hinj.injOn)
    (by rintro _ ⟨x, hx, rfl⟩; exact hh x hx)
    _ ((S D).isOpen 0 (.b p q)) ((S D).self 0 _)
  exact hsub (hxV x)

end Space

public section

/-- TBE-OP-4326: a Moore space without isolated points and with a weak uniform base need not have
a uniform base. -/
theorem op4326 : ¬ PearlB13DevelopableWubCrowdedHasUniformBase := by
  intro h
  obtain ⟨D⟩ := exists_data
  exact not_uniformBase D (h (X D) (moore D) (crowded D) (weakUniformBase D))

end

end TopologyByExample.OpenProblems.Resolved.CrowdedMoore
