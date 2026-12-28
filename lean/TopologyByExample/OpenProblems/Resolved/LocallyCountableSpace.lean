/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ConLargeSets
public import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic

/-!
# A space with a σ-locally countable base

We use the codes of `ConLargeSets`. A patch is a sequence of codes with weights. For different
members `M`, `N` of a patch, the weights are bounded by a number that depends only on `M` and `N`.
The points of the space are of two kinds. The upper points are the sequences `(β, q₀, q₁, …)` of a
code and patches such that `β` is seen by the members of `q₀` and `q n` is seen by the members of
`q (n + 1)`. The lower points are the sequences of codes in which every term is seen by the next
term. The basic neighbourhoods of an upper point consist of the upper points with the same initial
segment. The basic neighbourhood of index `m` of a lower point `y` consists of the lower points with
the same initial segment of length `m` and of the upper points such that `y i` is in the patch
`q i` with weight at least `m` for `i < m`, and `β` has a number at least `m` in `y 0`.

The basic sets are clopen and form a `σ`-locally countable base. The space has the cardinality of
the continuum.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LocallyCountableBase

/-! ### Patches -/

open Classical in
/-- A symmetric number which bounds the numbers of `M` in `N` and of `N` in `M`. -/
noncomputable def rho (M N : Obj) : ℕ :=
  max (if M ∈ seen N then idx N M else 0) (if N ∈ seen M then idx M N else 0)

theorem rho_comm (M N : Obj) : rho M N = rho N M := max_comm _ _

theorem idx_le_rho {M N : Obj} (h : M ∈ seen N) : idx N M ≤ rho M N := by
  rw [rho, ite_eq_left h]
  exact le_max_left _ _

/-- A sequence of codes with weights. -/
def Patch : Type := {q : ℕ → Obj × ℕ // ∀ i j, (q i).1 ≠ (q j).1 → (q i).2 ≤ rho (q i).1 (q j).1}

/-- The code of a patch. -/
def Patch.code (q : Patch) : Obj :=
  LocallyCountableBase.code fun n ↦ pair (q.val n).1 fun _ ↦ (q.val n).2

theorem Patch.code_injective : Injective Patch.code := fun q r h ↦ by
  refine Subtype.ext (funext fun n ↦ ?_)
  have h1 := LocallyCountableBase.code_injective
    (congrFun (LocallyCountableBase.code_injective h) n)
  refine Prod.ext ?_ ?_
  · simpa using congrFun h1 0
  · simpa using congrFun (congrFun h1 1) 0

theorem Patch.mem_seen {q : Patch} {N : Obj} (h : q.code ∈ seen N) (n : ℕ) :
    (q.val n).1 ∈ seen N := (mem_seen_of_pair (mem_seen_of_code h n)).1

/-! ### The points -/

/-- The upper points. -/
def Upper : Type := {p : Obj × (ℕ → Patch) // (∀ i, p.1 ∈ seen ((p.2 0).val i).1) ∧
  ∀ n i, (p.2 n).code ∈ seen ((p.2 (n + 1)).val i).1}

/-- The points of the space. -/
def Space : Type := Upper ⊕ Lower

/-- The basic neighbourhoods of upper points. -/
def cone (p : Upper) (n : ℕ) : Set Space :=
  {x | Sum.elim (fun p' : Upper ↦ p'.val.1 = p.val.1 ∧ ∀ i < n, p'.val.2 i = p.val.2 i)
    (fun _ ↦ False) x}

/-- The upper points in the basic neighbourhood of a lower point. -/
def shade (y : ℕ → Obj) (m : ℕ) : Set Upper :=
  {p | (∀ i < m, ∃ j, ((p.val.2 i).val j).1 = y i ∧ m ≤ ((p.val.2 i).val j).2) ∧
    m ≤ idx (y 0) p.val.1}

/-- The basic neighbourhoods of lower points. -/
def tube (y : ℕ → Obj) (m : ℕ) : Set Space :=
  {x | Sum.elim (fun p : Upper ↦ p ∈ shade y m) (fun y' : Lower ↦ ∀ i < m, y'.val i = y i) x}

theorem inl_mem_cone {p p' : Upper} {n : ℕ} : (Sum.inl p' : Space) ∈ cone p n ↔
    p'.val.1 = p.val.1 ∧ ∀ i < n, p'.val.2 i = p.val.2 i := Iff.rfl

theorem inr_notMem_cone {p : Upper} {y : Lower} {n : ℕ} : (Sum.inr y : Space) ∉ cone p n := id

theorem inl_mem_tube {p : Upper} {y : ℕ → Obj} {m : ℕ} :
    (Sum.inl p : Space) ∈ tube y m ↔ p ∈ shade y m := Iff.rfl

theorem inr_mem_tube {y' : Lower} {y : ℕ → Obj} {m : ℕ} :
    (Sum.inr y' : Space) ∈ tube y m ↔ ∀ i < m, y'.val i = y i := Iff.rfl

theorem mem_cone_self (p : Upper) (n : ℕ) : (Sum.inl p : Space) ∈ cone p n := ⟨rfl, fun _ _ ↦ rfl⟩

theorem mem_tube_self (y : Lower) (m : ℕ) : (Sum.inr y : Space) ∈ tube y.val m := fun _ _ ↦ rfl

theorem cone_congr {p p' : Upper} {n : ℕ} (h : (Sum.inl p' : Space) ∈ cone p n) :
    cone p' n = cone p n := by
  obtain ⟨h1, h2⟩ := h
  ext (x | y)
  · refine and_congr (by rw [h1]) (forall₂_congr fun i hi ↦ by rw [h2 i hi])
  · exact Iff.rfl

theorem tube_congr {y y' : ℕ → Obj} {m : ℕ} (h : ∀ i < m, y i = y' i) : tube y m = tube y' m := by
  ext (x | z)
  · refine and_congr (forall₂_congr fun i hi ↦ by rw [h i hi]) ?_
    rcases m.eq_zero_or_pos with rfl | hm
    · simp
    · rw [h 0 hm]
  · exact forall₂_congr fun i hi ↦ by rw [h i hi]

theorem cone_anti (p : Upper) : Antitone (cone p) := fun m n h ↦ by
  rintro (x | y) hx
  · exact ⟨hx.1, fun i hi ↦ hx.2 i (hi.trans_le h)⟩
  · exact hx

theorem tube_anti (y : ℕ → Obj) : Antitone (tube y) := fun m n h ↦ by
  rintro (x | z) hx
  · refine ⟨fun i hi ↦ ?_, h.trans hx.2⟩
    obtain ⟨j, hj, hj'⟩ := hx.1 i (hi.trans_le h)
    exact ⟨j, hj, h.trans hj'⟩
  · exact fun i hi ↦ hx i (hi.trans_le h)

/-- The topology given by the basic neighbourhoods. -/
instance : TopologicalSpace Space where
  IsOpen W := (∀ p : Upper, (Sum.inl p : Space) ∈ W → ∃ n, cone p n ⊆ W) ∧
    ∀ y : Lower, (Sum.inr y : Space) ∈ W → ∃ m, tube y.val m ⊆ W
  isOpen_univ := ⟨fun _ _ ↦ ⟨0, subset_univ _⟩, fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun p hp ↦ ?_, fun y hy ↦ ?_⟩
    · obtain ⟨m, hm⟩ := hU.1 p hp.1
      obtain ⟨n, hn⟩ := hV.1 p hp.2
      exact ⟨max m n, subset_inter ((cone_anti p (le_max_left _ _)).trans hm)
        ((cone_anti p (le_max_right _ _)).trans hn)⟩
    · obtain ⟨m, hm⟩ := hU.2 y hy.1
      obtain ⟨n, hn⟩ := hV.2 y hy.2
      exact ⟨max m n, subset_inter ((tube_anti _ (le_max_left _ _)).trans hm)
        ((tube_anti _ (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion 𝒰 h := by
    refine ⟨fun p ⟨U, hU, hp⟩ ↦ ?_, fun y ⟨U, hU, hy⟩ ↦ ?_⟩
    · exact ((h U hU).1 p hp).imp fun n hn ↦ hn.trans (subset_sUnion_of_mem hU)
    · exact ((h U hU).2 y hy).imp fun n hn ↦ hn.trans (subset_sUnion_of_mem hU)

theorem isOpen_iff {W : Set Space} : IsOpen W ↔
    (∀ p : Upper, (Sum.inl p : Space) ∈ W → ∃ n, cone p n ⊆ W) ∧
      ∀ y : Lower, (Sum.inr y : Space) ∈ W → ∃ m, tube y.val m ⊆ W := Iff.rfl

theorem isOpen_cone (p : Upper) (n : ℕ) : IsOpen (cone p n) :=
  isOpen_iff.2 ⟨fun _ hp ↦ ⟨n, (cone_congr hp).subset⟩, fun _ hy ↦ hy.elim⟩

theorem isOpen_tube (y : ℕ → Obj) (m : ℕ) : IsOpen (tube y m) := by
  refine isOpen_iff.2 ⟨fun p hp ↦ ⟨m, ?_⟩, fun z hz ↦ ⟨m, (tube_congr hz).subset⟩⟩
  rintro (x | z) hx
  · refine ⟨fun i hi ↦ ?_, ?_⟩
    · rw [hx.2 i hi]
      exact hp.1 i hi
    · rw [hx.1]
      exact hp.2
  · exact hx.elim

theorem isClosed_cone (p : Upper) (n : ℕ) : IsClosed (cone p n) := by
  refine isOpen_compl_iff.1 (isOpen_iff.2 ⟨fun p' hp' ↦ ⟨n, fun x hx hx' ↦ hp' ?_⟩, fun y _ ↦
    ⟨idx (y.val 0) p.val.1 + 1, fun x hx hx' ↦ ?_⟩⟩)
  · rcases x with x | z
    · have h := mem_cone_self p' n
      rwa [← cone_congr hx, cone_congr hx'] at h
    · exact hx.elim
  · rcases x with x | z
    · have h := hx.2
      rw [hx'.1] at h
      omega
    · exact hx'

theorem isClosed_tube (y : ℕ → Obj) (m : ℕ) : IsClosed (tube y m) := by
  refine isOpen_compl_iff.1 (isOpen_iff.2 ⟨fun p hp ↦ ⟨m, fun x hx hx' ↦ hp ?_⟩, fun z hz ↦ ?_⟩)
  · rcases x with x | z
    · refine ⟨fun i hi ↦ ?_, ?_⟩
      · rw [← hx.2 i hi]
        exact hx'.1 i hi
      · rw [← hx.1]
        exact hx'.2
    · exact hx.elim
  · have hz' : ¬ ∀ i < m, z.val i = y i := hz
    push Not at hz'
    obtain ⟨i, hi, hne⟩ := hz'
    refine ⟨max m (rho (z.val i) (y i) + 1), fun x hx hx' ↦ ?_⟩
    have him : i < max m (rho (z.val i) (y i) + 1) := hi.trans_le (le_max_left _ _)
    rcases x with x | w
    · obtain ⟨j, hj, hjm⟩ := hx.1 i him
      obtain ⟨j', hj', -⟩ := hx'.1 i hi
      have h := (x.val.2 i).property j j' (by rwa [hj, hj'])
      rw [hj, hj'] at h
      have := (le_max_right _ _).trans (hjm.trans h)
      omega
    · exact hne ((hx i him).symm.trans (hx' i hi))

/-! ### Separation -/

theorem exists_clopen {W : Set Space} (hW : IsOpen W) {x : Space} (hx : x ∈ W) :
    ∃ V, IsClopen V ∧ x ∈ V ∧ V ⊆ W := by
  rcases x with p | y
  · obtain ⟨n, hn⟩ := (isOpen_iff.1 hW).1 p hx
    exact ⟨_, ⟨isClosed_cone p n, isOpen_cone p n⟩, mem_cone_self p n, hn⟩
  · obtain ⟨n, hn⟩ := (isOpen_iff.1 hW).2 y hx
    exact ⟨_, ⟨isClosed_tube y.val n, isOpen_tube y.val n⟩, mem_tube_self y n, hn⟩

instance : T1Space Space := by
  refine t1Space_iff_exists_open.2 fun x z hne ↦ ?_
  rcases x with p | y <;> rcases z with q | z
  · by_cases h : p.val.1 = q.val.1
    · obtain ⟨i, hi⟩ : ∃ i, p.val.2 i ≠ q.val.2 i := by
        by_contra! hcon
        exact hne (congrArg Sum.inl (Subtype.ext (Prod.ext h (funext hcon))))
      exact ⟨cone p (i + 1), isOpen_cone _ _, mem_cone_self _ _,
        fun hq ↦ hi (hq.2 i i.lt_succ_self).symm⟩
    · exact ⟨cone p 0, isOpen_cone _ _, mem_cone_self _ _, fun hq ↦ h hq.1.symm⟩
  · exact ⟨cone p 0, isOpen_cone _ _, mem_cone_self _ _, inr_notMem_cone⟩
  · refine ⟨tube y.val (idx (y.val 0) q.val.1 + 1), isOpen_tube _ _, mem_tube_self _ _, fun hq ↦ ?_⟩
    have := hq.2
    omega
  · obtain ⟨i, hi⟩ : ∃ i, y.val i ≠ z.val i := by
      by_contra! hcon
      exact hne (congrArg Sum.inr (Subtype.ext (funext hcon)))
    exact ⟨tube y.val (i + 1), isOpen_tube _ _, mem_tube_self _ _,
      fun hq ↦ hi (hq i i.lt_succ_self).symm⟩

instance : CompletelyRegularSpace Space := by
  classical
  refine ⟨fun x K hK hx ↦ ?_⟩
  obtain ⟨V, hV, hxV, hVK⟩ := exists_clopen hK.isOpen_compl hx
  refine ⟨fun z ↦ if z ∈ V then 0 else 1, ?_, ite_eq_left hxV, fun z hz ↦
    ite_eq_right fun h ↦ hVK h hz⟩
  refine continuous_const.if (fun z hz ↦ ?_) continuous_const
  rw [show {z | z ∈ V} = V from rfl, hV.frontier_eq] at hz
  exact hz.elim

instance : T35Space Space where

/-! ### The base -/

/-- The basic sets of index `n`. -/
def base (n : ℕ) : Set (Set Space) :=
  {W | (∃ p, W = cone p n) ∨ ∃ y : Lower, W = tube y.val n}

theorem isTopologicalBasis_base : IsTopologicalBasis (⋃ n, base n) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · intro W hW
    obtain ⟨n, ⟨p, rfl⟩ | ⟨y, rfl⟩⟩ := mem_iUnion.1 hW
    · exact isOpen_cone p n
    · exact isOpen_tube _ _
  · rintro (p | y) W hx hW
    · obtain ⟨n, hn⟩ := (isOpen_iff.1 hW).1 p hx
      exact ⟨_, mem_iUnion.2 ⟨n, Or.inl ⟨p, rfl⟩⟩, mem_cone_self p n, hn⟩
    · obtain ⟨n, hn⟩ := (isOpen_iff.1 hW).2 y hx
      exact ⟨_, mem_iUnion.2 ⟨n, Or.inr ⟨y, rfl⟩⟩, mem_tube_self y n, hn⟩

theorem countable_cones {C : Set Obj} (hC : C.Countable) (n : ℕ) :
    {W : Set Space | ∃ p : Upper, p.val.1 ∈ C ∧ (∀ i < n, (p.val.2 i).code ∈ C) ∧
      W = cone p n}.Countable := by
  have h : (C ×ˢ Set.pi univ fun _ : Fin n ↦ C).Countable :=
    hC.prod (Set.countable_univ_pi fun _ ↦ hC)
  refine (h.biUnion (t := fun c _ ↦ {W : Set Space | ∃ p : Upper, p.val.1 = c.1 ∧
    (∀ i : Fin n, (p.val.2 i).code = c.2 i) ∧ W = cone p n}) fun c _ ↦ ?_).mono ?_
  · refine Set.Subsingleton.countable ?_
    rintro _ ⟨p, hp, hp', rfl⟩ _ ⟨q, hq, hq', rfl⟩
    exact cone_congr ⟨hp.trans hq.symm, fun i hi ↦ Patch.code_injective
      ((hp' ⟨i, hi⟩).trans (hq' ⟨i, hi⟩).symm)⟩
  · rintro _ ⟨p, hp, hp', rfl⟩
    exact mem_biUnion (x := (p.val.1, fun i : Fin n ↦ (p.val.2 i).code))
      ⟨hp, fun i _ ↦ hp' i i.isLt⟩ ⟨p, rfl, fun _ ↦ rfl, rfl⟩

theorem countable_tubes {C : Set Obj} (hC : C.Countable) (n : ℕ) :
    {W : Set Space | ∃ y : ℕ → Obj, (∀ i < n, y i ∈ C) ∧ W = tube y n}.Countable := by
  have h : (Set.pi univ fun _ : Fin n ↦ C).Countable := Set.countable_univ_pi fun _ ↦ hC
  refine (h.biUnion (t := fun c _ ↦ {W : Set Space | ∃ y : ℕ → Obj,
    (∀ i : Fin n, y i = c i) ∧ W = tube y n}) fun c _ ↦ ?_).mono ?_
  · refine Set.Subsingleton.countable ?_
    rintro _ ⟨y, hy, rfl⟩ _ ⟨z, hz, rfl⟩
    exact tube_congr fun i hi ↦ (hy ⟨i, hi⟩).trans (hz ⟨i, hi⟩).symm
  · rintro _ ⟨y, hy, rfl⟩
    exact mem_biUnion (x := fun i : Fin n ↦ y i) (fun i _ ↦ hy i i.isLt) ⟨y, fun _ ↦ rfl, rfl⟩

/-- Every point has a neighbourhood which meets only countably many basic sets of index `n`. -/
theorem base_locallyCountable (n : ℕ) (x : Space) :
    ∃ V, IsOpen V ∧ x ∈ V ∧ {W ∈ base n | (V ∩ W).Nonempty}.Countable := by
  rcases x with p | y
  · have hC : (insert p.val.1 (range fun i ↦ (p.val.2 i).code) ∪
        ⋃ i, range fun j ↦ ((p.val.2 i).val j).1).Countable :=
      ((countable_range _).insert _).union (countable_iUnion fun i ↦ countable_range _)
    refine ⟨cone p n, isOpen_cone p n, mem_cone_self p n,
      ((countable_cones hC n).union (countable_tubes hC n)).mono ?_⟩
    rintro W ⟨⟨q, rfl⟩ | ⟨y, rfl⟩, x | z, hx, hx'⟩
    · refine Or.inl ⟨p, Or.inl (mem_insert _ _), fun i _ ↦ Or.inl (Or.inr ⟨i, rfl⟩), ?_⟩
      rw [← cone_congr hx, ← cone_congr hx']
    · exact hx.elim
    · refine Or.inr ⟨y.val, fun i hi ↦ ?_, rfl⟩
      obtain ⟨j, hj, -⟩ := hx'.1 i hi
      rw [hx.2 i hi] at hj
      exact Or.inr (mem_iUnion.2 ⟨i, j, hj⟩)
    · exact hx.elim
  · have hC := countable_seen (y.val n)
    refine ⟨tube y.val (n + 1), isOpen_tube _ _, mem_tube_self _ _,
      ((countable_cones hC n).union (countable_tubes hC n)).mono ?_⟩
    have hmono : Monotone fun i ↦ seen (y.val i) :=
      monotone_nat_of_le_succ fun i ↦ seen_subset (y.property i)
    -- the patches of index less than `n` are seen by `y n`
    have hq : ∀ x : Upper, x ∈ shade y.val (n + 1) → ∀ i < n, (x.val.2 i).code ∈ seen (y.val n) :=
      fun x hx i hi ↦ by
        obtain ⟨j, hj, -⟩ := hx.1 (i + 1) (by omega)
        have h := x.property.2 i j
        rw [hj] at h
        exact hmono (Nat.succ_le_of_lt hi) h
    rintro W ⟨⟨q, rfl⟩ | ⟨z, rfl⟩, x | w, hx, hx'⟩
    · refine Or.inl ⟨x, ?_, hq x hx, (cone_congr hx').symm⟩
      obtain ⟨j, hj, -⟩ := hx.1 0 (by omega)
      have h := x.property.1 j
      rw [hj] at h
      exact hmono (Nat.zero_le n) h
    · exact hx'.elim
    · refine Or.inr ⟨z.val, fun i hi ↦ ?_, rfl⟩
      obtain ⟨j, hj, -⟩ := hx'.1 i hi
      rw [← hj]
      exact Patch.mem_seen (hq x hx i hi) j
    · refine Or.inr ⟨z.val, fun i hi ↦ ?_, rfl⟩
      rw [← hx' i hi, hx i (by omega)]
      exact hmono hi.le (mem_seen_self _)

/-! ### Cardinality -/

theorem mk_space : #Space = 𝔠 := by
  have hO : #Obj = 𝔠 := by simp [Obj]
  have hQ : #Patch ≤ 𝔠 := (mk_subtype_le _).trans (by
    simp [mk_prod, hO, Cardinal.continuum_mul_aleph0])
  have hU : #Upper ≤ 𝔠 := (mk_subtype_le _).trans (by
    rw [mk_prod, lift_id, lift_id, hO]
    have : #(ℕ → Patch) ≤ 𝔠 := by
      rw [mk_arrow, lift_id, lift_id, mk_nat]
      exact (power_le_power_right hQ).trans_eq continuum_power_aleph0
    exact (mul_le_mul_right this _).trans_eq continuum_mul_self)
  have hL : #Lower ≤ 𝔠 := (mk_subtype_le _).trans_eq (by simp)
  refine le_antisymm ?_ ?_
  · change #(Upper ⊕ Lower) ≤ 𝔠
    rw [mk_sum, lift_id, lift_id]
    exact (add_le_add hU hL).trans_eq continuum_add_self
  · rw [← hO]
    refine mk_le_of_injective (f := fun N : Obj ↦
      (Sum.inr ⟨fun _ ↦ N, fun _ ↦ mem_seen_self N⟩ : Space)) fun M N h ↦ ?_
    exact congrFun (congrArg Subtype.val (Sum.inr_injective h)) 0

/-! ### Points in many tubes -/

/-- Let the empty sequence have a type for each of the sets `S j`. Then there are lower points `y j`
with different first terms and initial segments in `S j`, and an upper point in all corresponding
basic neighbourhoods. -/
theorem exists_common {S : ℕ → Set (List Obj)} {n : ℕ → ℕ} (hn : ∀ j, Typ (S j) (n j) [])
    (ξ : Obj) : ∃ (y : ℕ → Lower) (p : Upper),
      (∀ j, res (y j).val (n j) ∈ S j ∧ p ∈ shade (y j).val (n j)) ∧
      (Injective fun j ↦ (y j).val 0) ∧ ∀ i, ξ ∈ seen ((p.val.2 0).val i).1 := by
  let Inv (r : ℕ) (s : ℕ → List Obj) : Prop := ∀ j, r ≤ n j → Typ (S j) (n j - r) (s j)
  have hstep : ∀ (r : ℕ) (st : {st : Obj × (ℕ → List Obj) // Inv r st.2}),
      ∃ (β : Obj) (N : ℕ → Obj), Injective N ∧
        (∀ j, st.val.1 ∈ seen (N j) ∧ β ∈ seen (N j) ∧ n j ≤ idx (N j) β) ∧
        (∀ i j, i < j → N i ∈ seen (N j) ∧ n i ≤ idx (N j) (N i) ∧ n j ≤ idx (N j) (N i)) ∧
        Inv (r + 1) fun j ↦ st.val.2 j ++ [N j] := fun r st ↦ by
    classical
    obtain ⟨β, N, h1, h2, h3⟩ := exists_family
      (A := fun j ↦ if r < n j then {N | Typ (S j) (n j - (r + 1)) (st.val.2 j ++ [N])} else univ)
      (fun j ↦ by
        by_cases hj : r < n j
        · have h := st.property j hj.le
          rw [show n j - r = n j - (r + 1) + 1 by omega] at h
          simp only [hj, ite_true]
          exact h
        · simpa only [hj, ite_false] using large_univ) n st.val.1
    refine ⟨β, N, h1, fun j ↦ (h2 j).2, h3, fun j hj ↦ ?_⟩
    have h := (h2 j).1
    simp only [show r < n j from hj, ite_true] at h
    exact h
  choose β N hinj hN hlt hinv using hstep
  have hrho : ∀ r st i j, N r st i ≠ N r st j → n i ≤ rho (N r st i) (N r st j) :=
    fun r st i j hij ↦ by
      rcases lt_trichotomy i j with h | rfl | h
      · exact (hlt r st i j h).2.1.trans (idx_le_rho (hlt r st i j h).1)
      · exact (hij rfl).elim
      · rw [rho_comm]
        exact (hlt r st j i h).2.2.trans (idx_le_rho (hlt r st j i h).1)
  let q (r : ℕ) (st : {st : Obj × (ℕ → List Obj) // Inv r st.2}) : Patch :=
    ⟨fun j ↦ (N r st j, n j), hrho r st⟩
  let st : ∀ r, {st : Obj × (ℕ → List Obj) // Inv r st.2} := fun r ↦
    Nat.rec (motive := fun r ↦ {st : Obj × (ℕ → List Obj) // Inv r st.2})
      ⟨(ξ, fun _ ↦ []), fun j _ ↦ hn j⟩
      (fun r st ↦ ⟨((q r st).code, fun j ↦ st.val.2 j ++ [N r st j]), hinv r st⟩) r
  let p : Upper := ⟨(β 0 (st 0), fun r ↦ q r (st r)), fun i ↦ (hN 0 (st 0) i).2.1,
    fun r i ↦ (hN (r + 1) (st (r + 1)) i).1⟩
  let y (j : ℕ) : Lower := ⟨fun r ↦ N r (st r) j, fun r ↦
    Patch.mem_seen (q := q r (st r)) (hN (r + 1) (st (r + 1)) j).1 j⟩
  have hy : ∀ j r, res (y j).val r = (st r).val.2 j := fun j r ↦ by
    induction r with
    | zero => rfl
    | succ r ih => rw [res_succ, ih]
  refine ⟨y, p, fun j ↦ ⟨?_, fun i _ ↦ ⟨j, rfl, le_rfl⟩, (hN 0 (st 0) j).2.2⟩,
    hinj 0 (st 0), fun i ↦ (hN 0 (st 0) i).1⟩
  have h := (st (n j)).property j le_rfl
  rw [Nat.sub_self] at h
  rw [hy]
  exact h

/-- Choose basic neighbourhoods of the lower points in the sets `C j`. If the empty sequence has a
type for the set of the corresponding initial segments, then there are lower points `y j` in `C j`
with different first terms such that the chosen neighbourhoods have a common upper point. -/
theorem exists_common_of_typ {C : ℕ → Set Lower} {m : ℕ → Lower → ℕ} (hm : ∀ j y, 0 < m j y)
    (h : ∀ j, ∃ n, Typ {s | ∃ y ∈ C j, s = res y.val (m j y)} n []) (ξ : Obj) :
    ∃ (y : ℕ → Lower) (p : Upper), (∀ j, y j ∈ C j ∧ p ∈ shade (y j).val (m j (y j))) ∧
      (Injective fun j ↦ (y j).val 0) ∧ ∀ i, ξ ∈ seen ((p.val.2 0).val i).1 := by
  choose n hn using h
  obtain ⟨y, p, h1, h2, h3⟩ := exists_common hn ξ
  choose z hzC hz using fun j ↦ (h1 j).1
  have hnz : ∀ j, n j = m j (z j) := fun j ↦ by
    have := congrArg List.length (hz j)
    rwa [length_res, length_res] at this
  have hyz : ∀ j, ∀ i < m j (z j), (y j).val i = (z j).val i := fun j ↦ by
    have := hz j
    rw [hnz j] at this
    exact res_eq_iff.1 this
  refine ⟨z, p, fun j ↦ ⟨hzC j, ?_⟩, ?_, h3⟩
  · have h := inl_mem_tube.2 (h1 j).2
    rw [hnz j, tube_congr (hyz j)] at h
    exact h
  · have : (fun j ↦ (z j).val 0) = fun j ↦ (y j).val 0 :=
      funext fun j ↦ (hyz j 0 (hm j _)).symm
    rwa [this]

/-- Choose a basic neighbourhood of each lower point for each `j`. Then there are lower points `y j`
with different first terms such that the chosen neighbourhoods have a common upper point. -/
theorem exists_common_of_choice (m : ℕ → Lower → ℕ) (hm : ∀ j y, 0 < m j y) (ξ : Obj) :
    ∃ (y : ℕ → Lower) (p : Upper), (∀ j, p ∈ shade (y j).val (m j (y j))) ∧
      (Injective fun j ↦ (y j).val 0) ∧ ∀ i, ξ ∈ seen ((p.val.2 0).val i).1 := by
  obtain ⟨y, p, h1, h2, h3⟩ := exists_common_of_typ (C := fun _ ↦ univ) hm (fun j ↦ by
    obtain ⟨-, n, hn⟩ := exists_type
      (S := fun _ ↦ {s | ∃ y ∈ (univ : Set Lower), s = res y.val (m j y)})
      fun y ↦ ⟨0, m j y, y, mem_univ y, rfl⟩
    exact ⟨n, hn⟩) ξ
  exact ⟨y, p, fun j ↦ (h1 j).2, h2, h3⟩

/-- Choose a basic neighbourhood of each lower point and colour the lower points with countably many
colours. Then there are lower points of the same colour with different first terms such that the
chosen neighbourhoods have a common upper point. -/
theorem exists_common_of_colour (m : Lower → ℕ) (hm : ∀ y, 0 < m y) (c : Lower → ℕ) :
    ∃ (y : ℕ → Lower) (p : Upper), (∀ j, p ∈ shade (y j).val (m (y j))) ∧
      (Injective fun j ↦ (y j).val 0) ∧ ∀ i j, c (y i) = c (y j) := by
  obtain ⟨i, n, hn⟩ := exists_type (S := fun i ↦ {s | ∃ y ∈ {y | c y = i}, s = res y.val (m y)})
    fun y ↦ ⟨c y, m y, y, rfl, rfl⟩
  obtain ⟨y, p, h1, h2, -⟩ := exists_common_of_typ (C := fun _ ↦ {y | c y = i}) (m := fun _ ↦ m)
    (fun _ ↦ hm) (fun _ ↦ ⟨n, hn⟩) (fun _ ↦ 0)
  exact ⟨y, p, fun j ↦ (h1 j).2, h2, fun i j ↦ (h1 i).1.trans (h1 j).1.symm⟩

end TopologyByExample.OpenProblems.Resolved.LocallyCountableBase
