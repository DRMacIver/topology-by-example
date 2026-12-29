/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.PointLifting

/-!
# Automorphisms given by names

Let `Y` be a sequence of events, for instance the digits of a random real. We consider sequences of
Boolean combinations of the terms of `Y` which are given in a transitive model `N`, and regard them
as random sets of natural numbers. A map `Z` from such sequences to random sets represents an
automorphism of the algebra of sets of natural numbers modulo finite sets if it respects the Boolean
operations up to a finite error. We say this without the points of the probability space: two random
sets are close if they agree beyond some place except on a small set.

* `Close`: closeness of random sets.
* `gen`: the sequences given in the model.
* `NameAut`: the properties of the map `Z`. It also fixes sets which do not depend on the point,
  and sequences with only one term.
* `NameAut.exists_points`: for pairwise disjoint finite sets `J j` and lengths `l k` there are
  random strings `θ k` of length `l k` which describe `Z` for all random sets which on `J j`
  consist of all `k` for which a pair formed from `k` and the first `l k` digits is in a given
  finite set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.FilterMiller MeasureTheory Filter

variable {N : Set ZFSet.{u}} {Ω : Type v}

/-! ### Close random sets -/

/-- The set of the points at which two random sets differ at some place from `m` on. -/
def tailDiffer (m : ℕ) (A B : ℕ → Set Ω) : Set Ω := {ω | ∃ k, m ≤ k ∧ ¬ (ω ∈ A k ↔ ω ∈ B k)}

theorem tailDiffer_anti {m m' : ℕ} (h : m ≤ m') (A B : ℕ → Set Ω) :
    tailDiffer m' A B ⊆ tailDiffer m A B :=
  fun _ ⟨k, hk, h'⟩ ↦ ⟨k, h.trans hk, h'⟩

section Close

variable [MeasurableSpace Ω] {μ : Measure Ω}

/-- Two random sets are close if they agree beyond some place, except on a small set. -/
def Close (μ : Measure Ω) (A B : ℕ → Set Ω) : Prop :=
  ∀ ε > 0, ∃ m, μ.real (tailDiffer m A B) ≤ ε

theorem Close.of_eq {A B : ℕ → Set Ω} (h : ∀ k, A k = B k) : Close μ A B := fun ε hε ↦ ⟨0, by
  have : tailDiffer 0 A B = ∅ := by
    ext ω
    simp [tailDiffer, h]
  rw [this, measureReal_empty]
  exact hε.le⟩

theorem Close.symm {A B : ℕ → Set Ω} (h : Close μ A B) : Close μ B A := by
  have : ∀ m, tailDiffer m B A = tailDiffer m A B := fun m ↦ by
    ext ω
    simp only [tailDiffer, Set.mem_ofPred_eq, iff_comm]
  simpa only [Close, this] using h

variable [IsFiniteMeasure μ]

/-- Random sets formed from close random sets are close. -/
theorem Close.op {A A' B B' C C' : ℕ → Set Ω} (hA : Close μ A A') (hB : Close μ B B')
    (h : ∀ k ω, (ω ∈ A k ↔ ω ∈ A' k) → (ω ∈ B k ↔ ω ∈ B' k) → (ω ∈ C k ↔ ω ∈ C' k)) :
    Close μ C C' := by
  intro ε hε
  obtain ⟨m, hm⟩ := hA (ε / 2) (by positivity)
  obtain ⟨m', hm'⟩ := hB (ε / 2) (by positivity)
  refine ⟨max m m', ?_⟩
  have h1 : tailDiffer (max m m') C C' ⊆ tailDiffer m A A' ∪ tailDiffer m' B B' := by
    rintro ω ⟨k, hk, hne⟩
    by_cases h1 : ω ∈ A k ↔ ω ∈ A' k
    · exact .inr ⟨k, (le_max_right _ _).trans hk, fun h2 ↦ hne (h k ω h1 h2)⟩
    · exact .inl ⟨k, (le_max_left _ _).trans hk, h1⟩
  have h2 := (measureReal_mono (μ := μ) h1).trans (measureReal_union_le _ _)
  linarith

theorem Close.trans {A B C : ℕ → Set Ω} (h : Close μ A B) (h' : Close μ B C) : Close μ A C :=
  h.op h' fun _ _ ↦ Iff.trans

/-- Close random sets agree on almost all sets of a disjoint family, except on small sets. -/
theorem Close.eventually {A B : ℕ → Set Ω} (h : Close μ A B) {J : ℕ → Finset ℕ}
    (hJ : ∀ i j k, k ∈ J i → k ∈ J j → i = j) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ j in atTop, μ.real (differ (J j) A B) ≤ ε := by
  obtain ⟨m, hm⟩ := h ε hε
  have h1 : ∀ᶠ j in atTop, ∀ k ∈ Finset.range m, k ∉ J j := by
    rw [eventually_all_finset]
    intro k _
    by_cases hk : ∃ i, k ∈ J i
    · obtain ⟨i, hi⟩ := hk
      filter_upwards [eventually_gt_atTop i] with j hj hkj
      exact hj.ne (hJ _ _ _ hi hkj)
    · exact .of_forall fun j hj ↦ hk ⟨j, hj⟩
  filter_upwards [h1] with j hj
  refine (measureReal_mono ?_).trans hm
  rintro ω ⟨k, hk, hne⟩
  exact ⟨k, not_lt.mp fun h ↦ hj k (Finset.mem_range.mpr h) hk, hne⟩

end Close

/-! ### Sequences given in the model -/

/-- The sequences of Boolean combinations of the terms of `Y` which are given in the model. -/
def gen (N : Set ZFSet.{u}) (Y : ℕ → Set Ω) : Set (ℕ → Set Ω) :=
  {A | ∃ t : ℕ → ℕ × Finset ℕ, RealFun N t ∧ A = fun k ↦ combo Y (t k)}

/-- The random symmetric difference. -/
def rSymm (A B : ℕ → Set Ω) : ℕ → Set Ω := fun k ↦ {ω | ¬ (ω ∈ A k ↔ ω ∈ B k)}

/-- The random intersection. -/
def rInter (A B : ℕ → Set Ω) : ℕ → Set Ω := fun k ↦ A k ∩ B k

/-- A set of natural numbers as a random set which does not depend on the point. -/
def rConst (L : Set ℕ) : ℕ → Set Ω := fun k ↦ {_ω | k ∈ L}

/-- The numbers of the finite subsets of the numbers below `l`. -/
def codes (l : ℕ) : Finset ℕ := (Finset.range l).powerset.image Coded.enc

theorem mem_codes {l n : ℕ} : n ∈ codes l ↔ ∀ i ∈ (Coded.dec n : Finset ℕ), i < l := by
  simp only [codes, Finset.mem_image, Finset.mem_powerset]
  constructor
  · rintro ⟨v, hv, rfl⟩ i hi
    rw [Coded.dec_enc] at hi
    exact Finset.mem_range.mp (hv hi)
  · exact fun h ↦ ⟨Coded.dec n, fun i hi ↦ Finset.mem_range.mpr (h i hi), Coded.enc_dec n⟩

theorem trace_mem_codes (Y : ℕ → Set Ω) (l : ℕ) (ω : Ω) : Coded.enc (trace Y l ω) ∈ codes l :=
  mem_codes.mpr fun i hi ↦ by
    rw [Coded.dec_enc] at hi
    exact (mem_trace.mp hi).1

/-- The random set which consists, on `J j`, of all `k` for which the pair of `k` and the first
`l k` digits is in `b j`. -/
def lev (Y : ℕ → Set Ω) (J : ℕ → Finset ℕ) (l : ℕ → ℕ) (b : ℕ → Finset ℕ) : ℕ → Set Ω :=
  fun k ↦ {ω | ∃ j, k ∈ J j ∧ Nat.pair k (Coded.enc (trace Y (l k) ω)) ∈ b j}

theorem mem_lev {Y : ℕ → Set Ω} {J : ℕ → Finset ℕ} (hJ : ∀ i j k, k ∈ J i → k ∈ J j → i = j)
    {l : ℕ → ℕ} {b : ℕ → Finset ℕ} {j k : ℕ} (hk : k ∈ J j) {ω : Ω} :
    ω ∈ lev Y J l b k ↔ Nat.pair k (Coded.enc (trace Y (l k) ω)) ∈ b j :=
  ⟨fun ⟨i, hi, h⟩ ↦ hJ i j k hi hk ▸ h, fun h ↦ ⟨j, hk, h⟩⟩

section Gen

variable [TransitiveModel N] {Y : ℕ → Set Ω}

theorem gen_of_evTerm {A : ℕ → Set Ω} (h : EvTerm N Y (fun ρ ↦ A (de ℕ (ρ 0)))) : A ∈ gen N Y := by
  obtain ⟨t, ht, h⟩ := EventModel.exists_combo h
  exact ⟨t, ht, h.symm⟩

theorem evTerm_of_gen {A : ℕ → Set Ω} (h : A ∈ gen N Y) {a : (ℕ → ZFSet.{u}) → ℕ}
    (ha : Term N a) : EvTerm N Y (fun ρ ↦ A (a ρ)) := by
  obtain ⟨t, ht, rfl⟩ := h
  exact EvTerm.combo (Term.app ht ha)

private theorem var0 : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0)) := .ofDef (.var 0)

theorem rSymm_mem {A B : ℕ → Set Ω} (hA : A ∈ gen N Y) (hB : B ∈ gen N Y) :
    rSymm A B ∈ gen N Y :=
  gen_of_evTerm ((evTerm_of_gen hA var0).iff (evTerm_of_gen hB var0)).compl

theorem rInter_mem {A B : ℕ → Set Ω} (hA : A ∈ gen N Y) (hB : B ∈ gen N Y) :
    rInter A B ∈ gen N Y :=
  gen_of_evTerm ((evTerm_of_gen hA var0).inter (evTerm_of_gen hB var0))

theorem rConst_mem {L : Set ℕ} (hL : Real N L) : rConst L ∈ gen N Y :=
  gen_of_evTerm (EvTerm.prop (Term.mem var0 (.const hL)))

theorem lev_mem {J : ℕ → Finset ℕ} {l : ℕ → ℕ} {b : ℕ → Finset ℕ} (hJ : RealFun N J)
    (hl : RealFun N l) (hb : RealFun N b) : lev Y J l b ∈ gen N Y := by
  refine gen_of_evTerm (EvTerm.of_trace (P := fun v ρ ↦ ∃ j, de ℕ (ρ 0) ∈ J j ∧
    Nat.pair (de ℕ (ρ 0)) (Coded.enc v) ∈ b j) (Term.app hl var0) (ex_coded ?_))
  have w (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ i)) := .ofDef (.var i)
  exact .and (Term.finMem (w 2) (Term.app hJ (w 0)))
    (Term.finMem (Term.enc (α := ℕ × ℕ) (.prodMk (w 2) (Term.enc (α := Finset ℕ)
      (.ofDef (.var 1))))) (Term.app hb (w 0)))

theorem Term.codes {l : (ℕ → ZFSet.{u}) → ℕ} (hl : Term N l) : Term N (fun ρ ↦ codes (l ρ)) := by
  refine .finset (DefinablePred.of_iff (P := fun ρ ↦ ∀ i : ℕ,
    i ∈ (Coded.dec (de ℕ (ρ 0)) : Finset ℕ) → i < l (fun n ↦ ρ (n + 1))) ?_
    fun _ _ ↦ mem_codes.symm)
  exact all_coded (.imp (Term.finMem (.ofDef (.var 0)) (Term.dec (.ofDef (.var 1))))
    (Term.lt (.ofDef (.var 0)) hl.shift.shift))

/-- Disjoint finite sets with the sets of all strings of given lengths. -/
theorem blocks_codes {J : ℕ → Finset ℕ} {l : ℕ → ℕ} (hJ : RealFun N J) (hl : RealFun N l)
    (hd : ∀ i j k, k ∈ J i → k ∈ J j → i = j) : Blocks N J (fun k ↦ codes (l k)) where
  realJ := hJ
  realS := by
    have p : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ 0)) := .ofDef (.var 0)
    exact STerm.real (.setOf (Term.eq p.snd (Term.codes (Term.app hl p.fst))))
  disjoint := hd
  nonempty k := ⟨Coded.enc (∅ : Finset ℕ), mem_codes.mpr (by simp)⟩

end Gen

/-! ### Automorphisms -/

variable [MeasurableSpace Ω] {μ : Measure Ω}

/-- The map `Z` on the sequences given in the model represents an automorphism which fixes the sets
which do not depend on the point. -/
structure NameAut (E : EventModel N μ) (Y : ℕ → Set Ω) (Z : (ℕ → Set Ω) → ℕ → Set Ω) :
    Prop where
  base_mem : Y ∈ E.seqs
  mem : ∀ A ∈ gen N Y, Z A ∈ E.seqs
  symm : ∀ A ∈ gen N Y, ∀ B ∈ gen N Y, Close μ (Z (rSymm A B)) (rSymm (Z A) (Z B))
  inter : ∀ A ∈ gen N Y, ∀ B ∈ gen N Y, Close μ (Z (rInter A B)) (rInter (Z A) (Z B))
  /-- A random set which is empty or everything is fixed. -/
  const : ∀ t : ℕ × Finset ℕ, Close μ (Z fun _ ↦ combo Y t) (fun _ ↦ combo Y t)
  /-- The sets in the model are fixed. -/
  ground : ∀ L : Set ℕ, Real N L → Close μ (Z (rConst L)) (rConst L)
  /-- Sets which are almost surely finite are mapped to such sets. -/
  null : ∀ A ∈ gen N Y, Close μ A (rConst ∅) → Close μ (Z A) (rConst ∅)

namespace NameAut

variable [TransitiveModel N] [IsFiniteMeasure μ] {E : EventModel N μ} {Y : ℕ → Set Ω}
  {Z : (ℕ → Set Ω) → ℕ → Set Ω} (hZ : NameAut E Y Z)

include hZ

/-- The map is local on sets in the model. -/
theorem cut {A B : ℕ → Set Ω} (hA : A ∈ gen N Y) (hB : B ∈ gen N Y) {L : Set ℕ} (hL : Real N L)
    (h : ∀ k ∈ L, A k = B k) :
    Close μ (rInter (Z A) (rConst L)) (rInter (Z B) (rConst L)) := by
  have h1 {A : ℕ → Set Ω} (hA : A ∈ gen N Y) :
      Close μ (Z (rInter A (rConst L))) (rInter (Z A) (rConst L)) :=
    (hZ.inter A hA _ (rConst_mem hL)).trans ((Close.of_eq fun _ ↦ rfl : Close μ (Z A) (Z A)).op
      (hZ.ground L hL) fun k ω a1 a2 ↦ by simp only [rInter, Set.mem_inter_iff, a2])
  have h2 : rInter A (rConst L) = rInter B (rConst L) := by
    funext k
    ext ω
    by_cases hk : k ∈ L
    · simp [rInter, rConst, h k hk]
    · simp [rInter, rConst, hk]
  exact (h1 hA).symm.trans (h2 ▸ h1 hB)

/-- The map gives a set in the model at the places at which the random set is this set. -/
theorem cut_ground {A : ℕ → Set Ω} (hA : A ∈ gen N Y) {L K : Set ℕ} (hL : Real N L)
    (hK : Real N K) (h : ∀ k ∈ L, A k = {_ω | k ∈ K}) :
    Close μ (rInter (Z A) (rConst L)) (rInter (rConst K) (rConst L)) :=
  (hZ.cut hA (rConst_mem hK) hL h).trans ((hZ.ground K hK).op
    (Close.of_eq fun _ ↦ rfl : Close μ (rConst L) (rConst L))
    fun k ω a1 a2 ↦ by simp only [rInter, Set.mem_inter_iff, a1])

variable {J : ℕ → Finset ℕ} {l : ℕ → ℕ}

omit [IsFiniteMeasure μ] hZ [MeasurableSpace Ω] in
/-- Cutting two random sets with the same set does not change the difference inside this set. -/
theorem differ_eq_of_cut {L : Set ℕ} {A B : ℕ → Set Ω} {s : Finset ℕ}
    (h : ∀ k ∈ s, k ∈ L) :
    differ s (rInter A (rConst L)) (rInter B (rConst L)) = differ s A B := by
  ext ω
  refine exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
  simp [rInter, rConst, h k hk]

/-- The map respects symmetric differences and intersections in the sense of `IsHom`. -/
theorem isHom (hJ : RealFun N J) (hl : RealFun N l) (hd : ∀ i j k, k ∈ J i → k ∈ J j → i = j) :
    IsHom N μ J (fun k ↦ codes (l k)) (fun b ↦ Z (lev Y J l b)) where
  symmDiff b b' hb hb' ε hε := by
    have h1 : lev Y J l (fun j ↦ symmDiff (b j) (b' j)) = rSymm (lev Y J l b) (lev Y J l b') := by
      funext k
      ext ω
      by_cases hk : ∃ j, k ∈ J j
      · obtain ⟨j, hj⟩ := hk
        simp only [rSymm, Set.mem_ofPred_eq]
        rw [mem_lev hd hj, mem_lev hd hj, mem_lev hd hj, Finset.mem_symmDiff]
        tauto
      · have h2 : ∀ b, ω ∉ lev Y J l b k := fun b ⟨j, hj, _⟩ ↦ hk ⟨j, hj⟩
        simp [rSymm, h2]
    rw [h1]
    exact (hZ.symm _ (lev_mem hJ hl hb) _ (lev_mem hJ hl hb')).eventually hd hε
  inter b b' hb hb' ε hε := by
    have h1 : lev Y J l (fun j ↦ b j ∩ b' j) = rInter (lev Y J l b) (lev Y J l b') := by
      funext k
      ext ω
      by_cases hk : ∃ j, k ∈ J j
      · obtain ⟨j, hj⟩ := hk
        simp only [rInter, Set.mem_inter_iff]
        rw [mem_lev hd hj, mem_lev hd hj, mem_lev hd hj, Finset.mem_inter]
      · have h2 : ∀ b, ω ∉ lev Y J l b k := fun b ⟨j, hj, _⟩ ↦ hk ⟨j, hj⟩
        simp [rInter, h2]
    rw [h1]
    exact (hZ.inter _ (lev_mem hJ hl hb) _ (lev_mem hJ hl hb')).eventually hd hε
  over b K hb hK ε hε := by
    let L : Set ℕ := {k | ∃ j, k ∈ J j ∧ Over (J j) (fun k ↦ codes (l k)) (b j) (K j)}
    let K' : Set ℕ := {k | ∃ j, k ∈ J j ∧ k ∈ K j}
    have w (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ i)) := .ofDef (.var i)
    have hL : Real N L := STerm.real (.setOf (ex_coded (.and
      (Term.finMem (w 1) (Term.app hJ (w 0))) (Term.over (blocks_codes hJ hl hd).realS
        (Term.app hJ (w 0)) (Term.app hb (w 0)) (Term.app hK (w 0))))))
    have hK' : Real N K' := STerm.real (.setOf (ex_coded (.and
      (Term.finMem (w 1) (Term.app hJ (w 0))) (Term.finMem (w 1) (Term.app hK (w 0))))))
    have h1 := hZ.cut_ground (lev_mem (Y := Y) hJ hl hb) (L := L) hL hK' fun k ⟨j, hj, hO⟩ ↦ by
      ext ω
      rw [mem_lev hd hj, hO k hj _ (trace_mem_codes _ _ _)]
      exact ⟨fun h ↦ ⟨j, hj, h⟩, fun ⟨i, hi, h⟩ ↦ hd _ _ _ hi hj ▸ h⟩
    filter_upwards [h1.eventually hd hε] with j hj hO
    rw [differ_eq_of_cut (L := L) fun k hk ↦ ⟨j, hk, hO⟩] at hj
    refine le_of_eq_of_le (congrArg μ.real ?_) hj
    ext ω
    refine exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
    have : k ∈ K' ↔ k ∈ K j := ⟨fun ⟨i, hi, h⟩ ↦ hd _ _ _ hi hk ▸ h, fun h ↦ ⟨j, hk, h⟩⟩
    simp only [rConst, Set.mem_ofPred_eq, this]

/-- The map is local in the sense of `IsLocal`. -/
theorem isLocal (hJ : RealFun N J) (hl : RealFun N l)
    (hd : ∀ i j k, k ∈ J i → k ∈ J j → i = j) : IsLocal N μ J (fun b ↦ Z (lev Y J l b)) := by
  intro b b' hb hb' ε hε
  let L : Set ℕ := {k | ∃ j, k ∈ J j ∧ b j = b' j}
  have w (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ i)) := .ofDef (.var i)
  have hL : Real N L := STerm.real (.setOf (ex_coded (.and
    (Term.finMem (w 1) (Term.app hJ (w 0))) (Term.eq (Term.app hb (w 0)) (Term.app hb' (w 0))))))
  have h1 := hZ.cut (lev_mem (Y := Y) hJ hl hb) (lev_mem hJ hl hb') (L := L) hL
    fun k ⟨j, hj, h⟩ ↦ by
    ext ω
    rw [mem_lev hd hj, mem_lev hd hj, h]
  filter_upwards [h1.eventually hd hε] with j hj h
  rwa [differ_eq_of_cut (L := L) fun k hk ↦ ⟨j, hk, h⟩] at hj

/-- **Random strings.** For disjoint finite sets `J j` and lengths `l k` there are random strings
`θ k` of length `l k` which describe the map `Z`, with a constant error. -/
theorem exists_points (hJ : RealFun N J) (hl : RealFun N l)
    (hd : ∀ i j k, k ∈ J i → k ∈ J j → i = j) {q : ℕ}
    (hcov : Covered E J (fun b ↦ Z (lev Y J l b)) q)
    (hsel : Selects E J (fun b ↦ Z (lev Y J l b)) q) :
    ∃ θ : ℕ → Ω → ℕ, (∀ k ω, θ k ω ∈ codes (l k)) ∧ E.Fam (fun a : ℕ × ℕ ↦ {ω | θ a.1 ω = a.2}) ∧
      ∀ b, RealFun N b → ∀ᶠ j in atTop, q * μ.real (differ (J j)
        (fun k ↦ {ω | Nat.pair k (θ k ω) ∈ b j}) (Z (lev Y J l b))) ≤ 702 := by
  obtain ⟨F, hF, h⟩ := exists_lifting hcov hsel (hZ.isLocal hJ hl hd)
  exact RandomAutomorphisms.exists_points (blocks_codes hJ hl hd) (hZ.isHom hJ hl hd) hF h

end NameAut

end TopologyByExample.RandomAutomorphisms
