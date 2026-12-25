/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Spaces.BranchLimits
import TopologyByExample.OpenProblems.Resolved.SigmaDiscrete

/-!
# A strongly `σ`-discrete group that is not strongly zero-dimensional

Let `S` be a countable set with a map to the plane, such that infinitely many points of `S` are
near every point of the plane. The space `X` is the union of the plane and `S`. The points of
`S` are isolated, and a neighbourhood of a point `p` of the plane contains almost all members of a
sequence `a p` in `S` that converges to `p`.

For a subset `P` of `S` let `B P` be the set of points of the plane near which there are infinitely
many points of `P` and of its complement. There are only continuum many sets `P`. So one can choose
the sequences such that for each `P` for which `B P` meets every horizontal line there is a point
`p` in `B P` such that `a p` is infinitely often in `P` and infinitely often in its complement.
Hence no
clopen set of `X` separates the half planes given by `x ≤ 1/3` and `x ≥ 2/3`.

The space `X` has a continuous injection into a metric space and is a union of countably many closed
discrete sets. So the free abelian topological group on `X` is a countable union of closed discrete
subspaces. It is not strongly zero-dimensional. This refutes TBE-OP-2382 and TBE-OP-2819, Open
Problem 8.8.6 of *Topological Groups and Related Structures* by Arhangel'skii and Tkachenko.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology TopologicalSpace Filter
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Resolved.SigmaDiscreteDim

/-- The plane. -/
private abbrev Pl : Type := ℝ × ℝ

/-- The countable set of isolated points. -/
private abbrev S : Type := ℕ × ℕ

/-- The position of an isolated point in the plane. -/
private noncomputable def pos (s : S) : Pl := denseSeq Pl s.2

/-- The point `p` is a limit of points of `P`. -/
private def Lim (P : Set S) (p : Pl) : Prop :=
  ∀ i : ℕ, ∃ s ∈ P, i ≤ s.1 ∧ dist (pos s) p < 1 / ((i : ℝ) + 1)

private theorem isClosed_lim (P : Set S) : IsClosed {p | Lim P p} := by
  refine isOpen_compl_iff.1 (Metric.isOpen_iff.2 fun p hp ↦ ?_)
  have hp' : ¬ Lim P p := hp
  rw [Lim] at hp'
  push Not at hp'
  obtain ⟨i, hi⟩ := hp'
  -- a smaller radius with the same index
  obtain ⟨j, hj⟩ := exists_nat_one_div_lt (show (0 : ℝ) < 1 / ((i : ℝ) + 1) / 2 by positivity)
  refine ⟨1 / ((i : ℝ) + 1) / 2, by positivity, fun q hq h ↦ ?_⟩
  obtain ⟨s, hs, hsi, hsq⟩ := h (max i j)
  have h1 : 1 / (((max i j : ℕ) : ℝ) + 1) ≤ 1 / ((j : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) (by gcongr; exact le_max_right i j)
  have h2 := hi s hs ((le_max_left _ _).trans hsi)
  have h3 := dist_triangle (pos s) q p
  have h4 : dist q p < _ := hq
  linarith

private theorem lim_or (P : Set S) (p : Pl) : Lim P p ∨ Lim Pᶜ p := by
  by_contra! h
  obtain ⟨h1, h2⟩ := h
  rw [Lim] at h1 h2
  push Not at h1 h2
  obtain ⟨i, hi⟩ := h1
  obtain ⟨j, hj⟩ := h2
  let k := max i j
  obtain ⟨m, hm⟩ := (denseRange_denseSeq Pl).exists_dist_lt p
    (show (0 : ℝ) < 1 / ((k : ℝ) + 1) by positivity)
  have hd : dist (pos (k, m)) p < 1 / ((k : ℝ) + 1) := by rwa [dist_comm]
  have hki : 1 / ((k : ℝ) + 1) ≤ 1 / ((i : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) (by gcongr; exact le_max_left i j)
  have hkj : 1 / ((k : ℝ) + 1) ≤ 1 / ((j : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) (by gcongr; exact le_max_right i j)
  by_cases h : (k, m) ∈ P
  · exact absurd (hd.trans_le hki) (not_lt.2 (hi _ h (le_max_left i j)))
  · exact absurd (hd.trans_le hkj) (not_lt.2 (hj _ h (le_max_right i j)))

/-- The sets for which the set of common limits meets every horizontal line. -/
private abbrev Bad : Type := {P : Set S // ∀ t : ℝ, ∃ x : ℝ, Lim P (x, t) ∧ Lim Pᶜ (x, t)}

private theorem exists_choice : ∃ r : Bad → Pl, Injective r ∧
    ∀ P, Lim P.val (r P) ∧ Lim P.valᶜ (r P) := by
  refine exists_injective_mem_of_continuum (A := fun P : Bad ↦ {p | Lim P.val p ∧ Lim P.valᶜ p})
    ?_ ?_
  · refine (Cardinal.mk_subtype_le _).trans ?_
    rw [Cardinal.mk_set, Cardinal.mk_eq_aleph0]
    exact Cardinal.two_power_aleph0.le
  · intro P
    choose x hx using P.property
    rw [← Cardinal.mk_real]
    exact Cardinal.mk_le_of_injective (f := fun t : ℝ ↦ (⟨(x t, t), hx t⟩ :
      {p | Lim P.val p ∧ Lim P.valᶜ p})) fun s t h ↦ congrArg (fun p ↦ p.val.2) h

private theorem exists_sequences : ∃ a : Pl → ℕ → S,
    (∀ p i, i ≤ (a p i).1 ∧ dist (pos (a p i)) p < 1 / ((i : ℝ) + 1)) ∧
      ∀ P : Bad, ∃ p, (∃ᶠ i in atTop, a p i ∈ P.val) ∧ ∃ᶠ i in atTop, a p i ∉ P.val := by
  obtain ⟨r, hr, hr'⟩ := exists_choice
  have h (p : Pl) : ∃ a : ℕ → S, (∀ i, i ≤ (a i).1 ∧ dist (pos (a i)) p < 1 / ((i : ℝ) + 1)) ∧
      ∀ P, r P = p → (∃ᶠ i in atTop, a i ∈ P.val) ∧ ∃ᶠ i in atTop, a i ∉ P.val := by
    by_cases hp : ∃ P, r P = p
    · obtain ⟨P, rfl⟩ := hp
      choose b hb hb' using (hr' P).1
      choose c hc hc' using (hr' P).2
      refine ⟨fun i ↦ if Even i then b i else c i, fun i ↦ ?_, fun Q hQ ↦ ?_⟩
      · by_cases h : Even i
        · simpa only [h, ite_true] using hb' i
        · simpa only [h, ite_false] using hc' i
      · obtain rfl := hr hQ
        refine ⟨frequently_atTop.2 fun n ↦ ⟨2 * n, by omega, ?_⟩,
          frequently_atTop.2 fun n ↦ ⟨2 * n + 1, by omega, ?_⟩⟩
        · simpa using hb (2 * n)
        · simpa using hc (2 * n + 1)
    · have h1 : Lim univ p := (lim_or univ p).resolve_right fun h ↦ by
        obtain ⟨s, hs, -⟩ := h 0
        exact hs (mem_univ s)
      choose a _ ha using h1
      exact ⟨a, ha, fun P hP ↦ absurd ⟨P, hP⟩ hp⟩
  choose a ha ha' using h
  exact ⟨a, ha, fun P ↦ ⟨r P, ha' _ P rfl⟩⟩

/-- The chosen sequences. -/
private noncomputable def a : Pl → ℕ → S := exists_sequences.choose

private theorem le_a (p : Pl) (i : ℕ) : i ≤ (a p i).1 := (exists_sequences.choose_spec.1 p i).1

private theorem dist_a (p : Pl) (i : ℕ) : dist (pos (a p i)) p < 1 / ((i : ℝ) + 1) :=
  (exists_sequences.choose_spec.1 p i).2

private theorem exists_frequently (P : Bad) :
    ∃ p, (∃ᶠ i in atTop, a p i ∈ P.val) ∧ ∃ᶠ i in atTop, a p i ∉ P.val :=
  exists_sequences.choose_spec.2 P

/-- The union of the plane and the set of isolated points. -/
private inductive X : Type
  /-- A point of the plane. -/
  | pt : Pl → X
  /-- An isolated point. -/
  | iso : S → X

open X

private instance : TopologicalSpace X where
  IsOpen U := ∀ p, pt p ∈ U → ∀ᶠ i in atTop, iso (a p i) ∈ U
  isOpen_univ _ _ := .of_forall fun _ ↦ mem_univ _
  isOpen_inter U V hU hV p hp := (hU p hp.1).and (hV p hp.2)
  isOpen_sUnion T hT p := by
    rintro ⟨U, hU, hp⟩
    exact (hT U hU p hp).mono fun i hi ↦ ⟨U, hU, hi⟩

private theorem isOpen_iff {U : Set X} :
    IsOpen U ↔ ∀ p, pt p ∈ U → ∀ᶠ i in atTop, iso (a p i) ∈ U := Iff.rfl

private theorem tendsto_a (p : Pl) : Tendsto (fun i ↦ iso (a p i)) atTop (𝓝 (pt p)) :=
  tendsto_nhds.2 fun _ hU hp ↦ isOpen_iff.1 hU p hp

private theorem continuous_of_tendsto {Y : Type} [TopologicalSpace Y] {g : X → Y}
    (h : ∀ p, Tendsto (fun i ↦ g (iso (a p i))) atTop (𝓝 (g (pt p)))) : Continuous g :=
  continuous_def.2 fun _ hU ↦ isOpen_iff.2 fun p hp ↦ (h p).eventually_mem (hU.mem_nhds hp)

private theorem isOpen_iso (s : S) : IsOpen ({iso s} : Set X) :=
  isOpen_iff.2 fun p hp ↦ by simp at hp

/-- The number of an isolated point. -/
private def num (s : S) : ℕ := Nat.pair s.1 s.2

private theorem le_num (p : Pl) (i : ℕ) : i ≤ num (a p i) :=
  (le_a p i).trans (Nat.left_le_pair _ _)

/-- The projection to the plane. -/
private noncomputable def proj : X → Pl
  | pt p => p
  | iso s => pos s

private theorem continuous_proj : Continuous proj := continuous_of_tendsto fun p ↦
  tendsto_iff_dist_tendsto_zero.2 (squeeze_zero (fun _ ↦ dist_nonneg) (fun i ↦ (dist_a p i).le)
    tendsto_one_div_add_atTop_nhds_zero_nat)

/-- The height is zero on the plane. -/
private noncomputable def height : X → ℝ
  | pt _ => 0
  | iso s => 1 / ((num s : ℝ) + 1)

private theorem continuous_height : Continuous height := continuous_of_tendsto fun p ↦
  squeeze_zero (fun _ ↦ by simp only [height]; positivity)
    (fun i ↦ one_div_le_one_div_of_le (by positivity) (by gcongr; exact le_num p i))
    tendsto_one_div_add_atTop_nhds_zero_nat

/-- The continuous injection into a metric space. -/
private noncomputable def emb (x : X) : Pl × ℝ := (proj x, height x)

private theorem continuous_emb : Continuous emb := continuous_proj.prodMk continuous_height

private theorem emb_injective : Injective emb := by
  have hpos (s : S) : height (iso s) ≠ 0 := by simp only [height]; positivity
  intro x y h
  have h1 : proj x = proj y := congrArg Prod.fst h
  have h2 : height x = height y := congrArg Prod.snd h
  cases x with
  | pt p =>
    cases y with
    | pt q => exact congrArg pt h1
    | iso t => exact absurd h2.symm (hpos t)
  | iso s =>
    cases y with
    | pt q => exact absurd h2 (hpos s)
    | iso t =>
      simp only [height, one_div, inv_inj, add_left_inj, Nat.cast_inj, num, Nat.pair_eq_pair] at h2
      exact congrArg iso (Prod.ext h2.1 h2.2)

private instance : T2Space X := .of_injective_continuous emb_injective continuous_emb

private theorem isClopen_basic (p : Pl) (k : ℕ) :
    IsClopen (insert (pt p) (range fun i ↦ iso (a p (i + k)))) := by
  constructor
  · exact (((tendsto_a p).comp (tendsto_add_atTop_nat k)).isCompact_insert_range).isClosed
  · refine isOpen_iff.2 fun q hq ↦ ?_
    have hqp : q = p := by simpa using hq
    subst hqp
    filter_upwards [eventually_ge_atTop k] with i hi
    exact .inr ⟨i - k, by simp only [Nat.sub_add_cancel hi]⟩

private instance : ZeroDimensionalSpace X := by
  refine .of_isTopologicalBasis (fun _ h ↦ h) (isTopologicalBasis_of_isOpen_of_nhds
    (s := {s : Set X | IsClopen s}) (fun U hU ↦ IsClopen.isOpen hU) ?_)
  intro x U hx hU
  cases x with
  | pt p =>
    obtain ⟨k, hk⟩ := eventually_atTop.1 (isOpen_iff.1 hU p hx)
    refine ⟨_, isClopen_basic p k, mem_insert _ _, insert_subset hx ?_⟩
    rintro _ ⟨i, rfl⟩
    exact hk _ (by omega)
  | iso s =>
    exact ⟨_, ⟨isClosed_singleton, isOpen_iso s⟩, mem_singleton _, singleton_subset_iff.2 hx⟩

private instance : T35Space X where

/-- No clopen set separates the two half planes. -/
private theorem not_exists_isClopen : ¬ ∃ C : Set X, IsClopen C ∧ (∀ x,
    (proj x).1 ≤ 1 / 3 → x ∈ C) ∧
    ∀ x ∈ C, (proj x).1 < 2 / 3 := by
  rintro ⟨C, hC, h1, h2⟩
  let P : Set S := {s | iso s ∈ C}
  have hdist {s : S} {p : Pl} {ε : ℝ} (h : dist (pos s) p < ε) : |(pos s).1 - p.1| < ε :=
    (le_max_left _ _).trans_lt h
  have hP (t : ℝ) : ∃ x : ℝ, Lim P (x, t) ∧ Lim Pᶜ (x, t) := by
    have h3 : ¬ Lim Pᶜ (0, t) := fun h ↦ by
      obtain ⟨s, hs, -, hd⟩ := h 2
      refine hs (h1 (iso s) ?_)
      have := (abs_lt.1 (hdist hd)).2
      norm_num at this
      exact (this.trans_eq (by norm_num)).le
    have h4 : ¬ Lim P (1, t) := fun h ↦ by
      obtain ⟨s, hs, -, hd⟩ := h 2
      have h5 : (pos s).1 < 2 / 3 := h2 (iso s) hs
      have := (abs_lt.1 (hdist hd)).1
      norm_num at this
      linarith
    have hl : Continuous fun x : ℝ ↦ ((x, t) : Pl) := by fun_prop
    obtain ⟨x, -, hx⟩ := isPreconnected_closed_iff.1 (isPreconnected_univ (α := ℝ))
      {x | Lim P (x, t)} {x | Lim Pᶜ (x, t)} ((isClosed_lim P).preimage hl)
      ((isClosed_lim Pᶜ).preimage hl) (fun x _ ↦ lim_or P (x, t))
      ⟨0, mem_univ _, (lim_or P (0, t)).resolve_right h3⟩
      ⟨1, mem_univ _, (lim_or P (1, t)).resolve_left h4⟩
    exact ⟨x, hx⟩
  obtain ⟨p, hp1, hp2⟩ := exists_frequently ⟨P, hP⟩
  by_cases hp : pt p ∈ C
  · obtain ⟨i, hi1, hi2⟩ := (hp2.and_eventually (isOpen_iff.1 hC.isOpen p hp)).exists
    exact hi1 hi2
  · obtain ⟨i, hi1, hi2⟩ := (hp1.and_eventually (isOpen_iff.1 hC.compl.isOpen p hp)).exists
    exact hi2 hi1

private theorem isStronglySigmaDiscreteSpace :
    IsStronglySigmaDiscreteSpace (FreeAbelianTopGroup X) := by
  refine SigmaDiscrete.isStronglySigmaDiscreteSpace continuous_emb emb_injective
    (D := fun n ↦ {x | ∀ s, x = iso s → num s < n}) (fun m n h x hx s hs ↦ (hx s hs).trans_le h)
    (eq_univ_of_forall fun x ↦ mem_iUnion.2 ?_) fun n y ↦ ?_
  · cases x with
    | pt p => exact ⟨0, fun s hs ↦ by simp at hs⟩
    | iso s => exact ⟨num s + 1, fun t ht ↦ by
        obtain rfl := X.iso.inj ht
        exact Nat.lt_succ_self _⟩
  · cases y with
    | pt p =>
      refine ⟨{x | x = pt p ∨ ∃ s, x = iso s ∧ n ≤ num s}, isOpen_iff.2 fun q _ ↦ ?_, .inl rfl, ?_⟩
      · filter_upwards [eventually_ge_atTop n] with i hi
        exact .inr ⟨_, rfl, hi.trans (le_num q i)⟩
      · rintro x ⟨hx | ⟨s, hs, hns⟩, hx'⟩
        · exact hx
        · exact absurd (hx' s hs) (not_lt.2 hns)
    | iso s => exact ⟨{iso s}, isOpen_iso s, rfl, inter_subset_left⟩

private theorem not_stronglyZeroDimensional :
    ¬ StronglyZeroDimensional (FreeAbelianTopGroup X) := by
  intro h
  obtain ⟨φ, ⟨hφ, hφι⟩, -⟩ := (FreeAbelianTopGroup.markov (X := X)).2.2.2 (Multiplicative ℝ)
    (fun x ↦ .ofAdd (proj x).1) (continuous_ofAdd.comp (continuous_fst.comp continuous_proj))
  have hφ' : Continuous fun z ↦ (φ z).toAdd := continuous_toAdd.comp hφ
  have hval (x : X) : (φ (FreeAbelianTopGroup.ι x)).toAdd = (proj x).1 := by rw [hφι]; rfl
  let f₀ : C(FreeAbelianTopGroup X, ℝ) := ⟨fun z ↦ max 0 (2 / 3 - (φ z).toAdd), by fun_prop⟩
  let f₁ : C(FreeAbelianTopGroup X, ℝ) := ⟨fun z ↦ max 0 ((φ z).toAdd - 1 / 3), by fun_prop⟩
  have h₀ (z) (hz : f₀ z ≠ 0) : (φ z).toAdd < 2 / 3 := by
    by_contra h
    exact hz (max_eq_left (by linarith))
  have h₁ (z) (hz : f₁ z ≠ 0) : 1 / 3 < (φ z).toAdd := by
    by_contra h
    exact hz (max_eq_left (by linarith))
  obtain ⟨m, V, hV, hcov⟩ := h 2 ![f₀, f₁] (eq_univ_of_forall fun z ↦ mem_iUnion.2 (by
    by_cases hz : (φ z).toAdd < 2 / 3
    · exact ⟨0, ((sub_pos.2 hz).trans_le (le_max_right _ _)).ne'⟩
    · refine ⟨1, (lt_of_lt_of_le ?_ (le_max_right _ _)).ne'⟩
      linarith [not_lt.1 hz]))
  let C : Set (FreeAbelianTopGroup X) := ⋃ j : {j // V j ⊆ {z | f₀ z ≠ 0}}, V j
  refine not_exists_isClopen ⟨FreeAbelianTopGroup.ι ⁻¹' C, (isClopen_iUnion_of_finite
    fun j : {j // V j ⊆ {z | f₀ z ≠ 0}} ↦ (hV j).1).preimage FreeAbelianTopGroup.continuous_ι,
      fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨j, hj⟩ := mem_iUnion.1 (hcov ▸ mem_univ (FreeAbelianTopGroup.ι x))
    obtain ⟨i, hi⟩ := (hV j).2
    fin_cases i
    · exact mem_iUnion.2 ⟨⟨j, hi⟩, hj⟩
    · have := h₁ _ (hi hj)
      rw [hval] at this
      exact absurd this (not_lt.2 hx)
  · obtain ⟨j, hj⟩ := mem_iUnion.1 hx
    have := h₀ _ (j.property hj)
    rwa [hval] at this

/-- TBE-OP-2819 is false: there is a Hausdorff topological group that is a countable union of closed
discrete subspaces and is not strongly zero-dimensional. -/
public theorem op2819 : ¬ StronglySigmaDiscreteGroupStronglyZeroDim := fun h ↦
  not_stronglyZeroDimensional (h _ inferInstance inferInstance isStronglySigmaDiscreteSpace)

/-- TBE-OP-2382 is false: there is a Hausdorff topological group that is a countable union of
discrete subspaces and is not strongly zero-dimensional. -/
public theorem op2382 : ¬ SigmaDiscreteGroupStronglyZeroDim := fun h ↦ by
  obtain ⟨D, hD, hD'⟩ := isStronglySigmaDiscreteSpace
  exact not_stronglyZeroDimensional (h _ inferInstance inferInstance
    ⟨D, hD, fun n ↦ (hD' n).2⟩)

end TopologyByExample.OpenProblems.Resolved.SigmaDiscreteDim
