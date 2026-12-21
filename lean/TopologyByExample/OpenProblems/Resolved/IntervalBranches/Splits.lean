/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.IntervalBranches.Colour
public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Support

/-!
# Splitting the values at a node off a countable subtree

A branch diverging from a node `t` at an ancestor `s` has its gap at `t` determined
by its choice at the level of `s`, continuously off the value prescribed by `t`.
Rational intervals around that choice therefore determine, up to an error less than
one, the reciprocal of the gap. This gives a countable relation between the codes of
such rational observations and natural numbers, computed from the labels strictly
below `t`.

Suppose a countable set `C` of branches, a downward closed set `K` of nodes and a set of
codes are given such that distinct members of `C` first differ at a node of `K`, every
observation of a member of `C` at a node of `K` is coded, and every coded observation is
realised in `C`. If for each `t` outside `K` the labels at `t` contain arbitrarily
good approximations of every value on three consecutive places of the image of the
relation, then accumulation of `C` along the path through `t` survives every prescribed
value of the coordinate at `t`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Function TopologicalSpace Topology

namespace TopologyByExample.IntervalSplitting

open BinarySplitting (Code numbers)

/-- A rational observation: a node and an open interval for the next choice. -/
abbrev Obs := Node × ℚ × ℚ

/-- Real codes for the observations. -/
abbrev Label := Obs ↪ Code

/-- The branch passes through the node and chooses a value inside the interval. -/
def Realises (y : Branch) (q : Obs) : Prop :=
  path y q.1.1 = q.1 ∧ (q.2.1 : ℝ) < y.val q.1.1 ∧ (y.val q.1.1 : ℝ) < q.2.2

namespace Colouring

variable (D : Colouring)

/-- Codes of the rational observations at the ancestors of `t` that avoid the value
prescribed by `t`, each related to the natural numbers within distance one of the
reciprocal gap at `t` of every branch realising it. -/
def relation (e : Label) (t : Node) : Set (Code × ℕ) :=
  {p | ∃ (j : Iio t.1) (a b : ℚ), p.1 = e (ancestor t j, a, b) ∧
    ((t.2 j : ℝ) < a ∨ (b : ℝ) < t.2 j) ∧
    ∀ z, Realises z (ancestor t j, a, b) → |(D.gap z t)⁻¹ - p.2| < 1}

theorem countable_relation (e : Label) (t : Node) : (D.relation e t).Countable := by
  have : Countable (Iio t.1) := (OmegaOne.countable_Iio _).to_subtype
  apply (countable_range (fun p : Iio t.1 × ℚ × ℚ × ℕ ↦
    (e (ancestor t p.1, p.2.1, p.2.2.1), p.2.2.2))).mono
  rintro ⟨c, n⟩ ⟨j, a, b, hc, _⟩
  exact ⟨(j, a, b, n), Prod.ext hc.symm rfl⟩

/-- Labels agreeing below a level give the same coordinates there. -/
theorem read_eq_of_lab {D' : Colouring} (hn : D.num = D'.num) {β : OmegaOne}
    (hl : ∀ u : Node, u.1 < β → D.lab u = D'.lab u) (x : Branch) :
    ∀ u : Node, u.1 < β → D.read x u = D'.read x u := by
  intro u
  rcases u with ⟨i, s⟩
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    intro hi
    let u : Node := ⟨i, s⟩
    change D.read x u = D'.read x u
    by_cases hp : path x i = u
    · rw [← hp, D.along, D'.along]
    rw [D.read_off (t := u) hp, D'.read_off (t := u) hp, hl u hi]
    congr 1
    unfold gap weight
    refine tsum_congr fun k ↦ ?_
    have h : D.read x (ancestor u k) = D'.read x (ancestor u k) :=
      ih k.val k.property (ancestor u k).2 (lt_trans k.property hi)
    rw [hn, h]

/-- The relation at a node only depends on the labels strictly below it. -/
theorem relation_eq {D' : Colouring} (e : Label) (t : Node) (hn : D.num = D'.num)
    (hl : ∀ u : Node, u.1 < t.1 → D.lab u = D'.lab u) :
    D.relation e t = D'.relation e t := by
  have hg (z : Branch) : D.gap z t = D'.gap z t := by
    unfold gap weight
    refine tsum_congr fun k ↦ ?_
    rw [hn, D.read_eq_of_lab hn hl z (ancestor t k) k.property]
  simp only [relation, hg]

/-- Finitely many tests along the path, at levels where it still follows the node,
control the gap. -/
theorem gap_cont (x : Branch) (t : Node) {η : ℝ} (hη : 0 < η) :
    ∃ (F : Finset OmegaOne) (δ : ℝ), 0 < δ ∧ (∀ i ∈ F, i ≤ t.1 ∧ Agrees x t i) ∧
      ∀ y, Tests D.read x F δ y → |D.gap y t - D.gap x t| < η := by
  classical
  obtain ⟨J, hJ⟩ := tsum_close (D.weight t.1) (D.summable_weight t.1)
    (fun j ↦ (D.weight_pos t.1 j).le) (D.tsum_weight_le t.1) hη
  have hih (j : Iio t.1) := D.read_cont x (ancestor t j) (half_pos hη)
  choose F δ hδ hF hFy using hih
  obtain ⟨δ₀, hδ₀, hle⟩ := exists_pos_le_finset J δ (fun j _ ↦ hδ j)
  refine ⟨J.biUnion F, δ₀, hδ₀, fun i' hi' ↦ ?_, fun y hy ↦ ?_⟩
  · obtain ⟨j, _, hj⟩ := Finset.mem_biUnion.mp hi'
    obtain ⟨h₁, h₂⟩ := hF j i' hj
    exact ⟨h₁.trans j.property.le, agrees_ancestor (t := t) (j := j) h₂ h₁⟩
  apply hJ _ _ (fun j ↦ dist_mem_Icc _ _) (fun j ↦ dist_mem_Icc _ _)
  intro j hj
  exact (abs_dist_sub_le _ _ _).trans_lt (hFy j y (hy.mono
    (Finset.subset_biUnion_of_mem F hj) (hle j hj)))

/-- The labels at `t` approximate every value on three consecutive places of `N`. -/
def Plateaus (t : Node) (N : Set ℕ) : Prop :=
  N.Infinite → ∀ (e : unitInterval) (ε : ℝ), 0 < ε →
    {n ∈ N | 1 ≤ n ∧ ∃ v : unitInterval, dist v e < ε ∧
      D.lab t (n - 1) = v ∧ D.lab t n = v ∧ D.lab t (n + 1) = v}.Infinite

/-- The data of a countable selection needed to split at nodes off `K`. -/
structure Splitter (e : Label) (C : Set Branch) (K : Set Node) (P : Set Code) : Prop where
  /-- The subtree is downward closed. -/
  down : ∀ x i j, path x i ∈ K → j < i → path x j ∈ K
  /-- Distinct selected branches first differ at a node of the subtree. -/
  meet : ∀ y ∈ C, ∀ y' ∈ C, y ≠ y' →
    ∃ γ, path y γ ∈ K ∧ path y γ = path y' γ ∧ y.val γ ≠ y'.val γ
  /-- Observations of selected branches at nodes of the subtree are coded. -/
  coded : ∀ s ∈ K, ∀ a b : ℚ, ∀ y ∈ C, Realises y (s, a, b) → e (s, a, b) ∈ P
  /-- Every coded observation is realised by a selected branch. -/
  witness : ∀ q : Obs, e q ∈ P → ∃ y ∈ C, Realises y q
  /-- The labels split the image of the relation at every node off the subtree. -/
  plateaus : ∀ t ∉ K, D.Plateaus t (numbers (D.relation e t) P)

variable {D} {e : Label} {C : Set Branch} {K : Set Node} {P : Set Code}

/-- The branch leaves the path of `x` below `i` at a node of `K`. -/
def Good (K : Set Node) (x : Branch) (i : OmegaOne) (y : Branch) : Prop :=
  ∃ j < i, (∀ k < j, y.val k = x.val k) ∧ y.val j ≠ x.val j ∧ path x j ∈ K

theorem path_eq_of_agree {x y : Branch} {j : OmegaOne} (h : ∀ k < j, y.val k = x.val k) :
    path y j = path x j :=
  congrArg (Sigma.mk j) (funext fun k ↦ h k.val k.property)

/-- Of two distinct selected branches, one leaves the path at a node of `K`. -/
theorem good_of_ne (hs : D.Splitter e C K P) {x : Branch} {i : OmegaOne} (hi : path x i ∉ K)
    {y₁ y₂ : Branch} (h₁ : y₁ ∈ C) (h₂ : y₂ ∈ C) (hne : y₁ ≠ y₂) :
    Good K x i y₁ ∨ Good K x i y₂ := by
  obtain ⟨γ, hγK, hγ, hγne⟩ := hs.meet y₁ h₁ y₂ h₂ hne
  have hagree : ∀ k < γ, y₂.val k = y₁.val k := fun k hk ↦
    (congrFun (eq_of_heq (Sigma.mk.inj hγ).2) ⟨k, hk⟩).symm
  have hK (j : OmegaOne) (hj : j ≤ γ) : path y₁ j ∈ K := by
    rcases lt_or_eq_of_le hj with hlt | rfl
    · exact hs.down y₁ γ j hγK hlt
    · exact hγK
  by_cases h : ∃ j, j < i ∧ j ≤ γ ∧ y₁.val j ≠ x.val j
  · let S := {j | j < i ∧ j ≤ γ ∧ y₁.val j ≠ x.val j}
    have hS : S.Nonempty := h
    let j := wellFounded_lt.min S hS
    obtain ⟨hji, hjγ, hjne⟩ : j ∈ S := wellFounded_lt.min_mem S hS
    have hbelow : ∀ k < j, y₁.val k = x.val k := fun k hk ↦ by_contra fun hn ↦
      wellFounded_lt.not_lt_min S
        (show k ∈ S from ⟨lt_trans hk hji, (lt_of_lt_of_le hk hjγ).le, hn⟩) hk
    refine Or.inl ⟨j, hji, hbelow, hjne, ?_⟩
    rw [← path_eq_of_agree hbelow]
    exact hK j hjγ
  push Not at h
  rcases lt_or_ge γ i with hγi | hiγ
  · have hx : ∀ k ≤ γ, y₁.val k = x.val k := fun k hk ↦ h k (lt_of_le_of_lt hk hγi) hk
    refine Or.inr ⟨γ, hγi, fun k hk ↦ (hagree k hk).trans (hx k hk.le), ?_, ?_⟩
    · rw [← hx γ le_rfl]
      exact fun he ↦ hγne he.symm
    · rw [← path_eq_of_agree fun k hk ↦ hx k hk.le]
      exact hγK
  · exfalso
    apply hi
    rw [← path_eq_of_agree fun k hk ↦ h k hk (lt_of_lt_of_le hk hiγ).le]
    exact hK i hiγ

theorem bad_subsingleton (hs : D.Splitter e C K P) {x : Branch} {i : OmegaOne}
    (hi : path x i ∉ K) : {y ∈ C | ¬ Good K x i y}.Subsingleton := by
  rintro y₁ ⟨h₁, hg₁⟩ y₂ ⟨h₂, hg₂⟩
  by_contra hne
  rcases good_of_ne hs hi h₁ h₂ hne with h | h
  · exact hg₁ h
  · exact hg₂ h

theorem gap_path_eq (x y : Branch) (i : OmegaOne) :
    D.gap y (path x i) =
      ∑' j : Iio i, D.weight i j * dist (D.read y (path x j.val)) (x.val j.val) := rfl

theorem dist_lt_of_gap {x y : Branch} {i : OmegaOne} (j : Iio i) {δ : ℝ}
    (h : D.gap y (path x i) < D.weight i j * δ) : dist (D.read y (path x j.val)) (x.val j) < δ := by
  have hle := D.term_le_gap y (path x i) j
  have hw := D.weight_pos i j
  by_contra hge
  have : D.weight i j * δ ≤ D.weight i j * dist (D.read y (path x j.val)) (x.val j) :=
    mul_le_mul_of_nonneg_left (le_of_not_gt hge) hw.le
  change D.weight i j * δ ≤ D.weight (path x i).1 j *
    dist (D.read y (ancestor (path x i) j)) ((path x i).2 j) at this
  linarith

/-- Accumulation along the path through a node off `K` makes the image of the relation
unbounded. -/
theorem unbounded (hs : D.Splitter e C K P) {x : Branch} {i : OmegaOne} (hi : path x i ∉ K)
    (hacc : ∀ (F : Finset OmegaOne) (δ : ℝ), (∀ j ∈ F, j < i) → 0 < δ →
      (D.chart.trace C x F δ).Infinite) (B : ℝ) :
    ∃ n ∈ numbers (D.relation e (path x i)) P, B < n := by
  classical
  let t := path x i
  set η : ℝ := 1 / (max B 0 + 2) with hηdef
  have hη : 0 < η := by positivity
  obtain ⟨J, hJ⟩ := tsum_close (D.weight i) (D.summable_weight i)
    (fun j ↦ (D.weight_pos i j).le) (D.tsum_weight_le i) hη
  let F := J.image Subtype.val
  have hF : ∀ j ∈ F, j < i := by
    intro j hj
    obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp hj
    exact k.property
  obtain ⟨y, ⟨hyC, hyT⟩, hyg⟩ : ∃ y, y ∈ D.chart.trace C x F (η / 2) ∧ Good K x i y := by
    obtain ⟨y, hy, hyb⟩ := ((hacc F (η / 2) hF (half_pos hη)).sdiff
      (bad_subsingleton hs hi).finite).nonempty
    exact ⟨y, hy, by_contra fun h ↦ hyb ⟨hy.1, h⟩⟩
  have hgap : D.gap y t < η := by
    have h := hJ (fun j ↦ dist (D.read y (path x j.val)) (x.val j))
      (fun j ↦ dist (D.read x (path x j.val)) (x.val j)) (fun j ↦ dist_mem_Icc _ _)
      (fun j ↦ dist_mem_Icc _ _) (fun j hj ↦ by
        rw [D.along, dist_self, sub_zero, abs_of_nonneg dist_nonneg]
        exact hyT j.val (Finset.mem_image_of_mem _ hj))
    have h0 : ∑' j : Iio i, D.weight i j * dist (D.read x (path x j.val)) (x.val j) = 0 := by
      refine (tsum_congr fun j ↦ ?_).trans tsum_zero
      rw [D.along, dist_self, mul_zero]
    rw [h0, sub_zero] at h
    exact lt_of_abs_lt h
  obtain ⟨j₀, hj₀i, hj₀agree, hj₀ne, hj₀K⟩ := hyg
  have hpy : path y i ≠ t := by
    intro he
    apply hj₀ne
    have := congrFun (eq_of_heq (Sigma.mk.inj he).2) ⟨j₀, hj₀i⟩
    exact this
  have hg := D.gap_pos (t := t) hpy
  set v := (D.gap y t)⁻¹ with hv
  let n := ⌊v⌋₊
  have hvn : |v - n| < 1 := by
    rw [abs_lt]
    constructor
    · linarith [Nat.floor_le (inv_nonneg.mpr hg.le) (a := v)]
    · linarith [Nat.lt_floor_add_one v]
  obtain ⟨η₁, hη₁, hinv⟩ := Metric.continuousAt_iff.mp (continuousAt_inv₀ hg.ne')
    (1 - |v - n|) (by linarith)
  obtain ⟨F₁, δ₁, hδ₁, hF₁, hcont⟩ := D.gap_cont y t hη₁
  obtain ⟨a, b, hay, hyb, ha, hb, hab⟩ : ∃ a b : ℚ, (a : ℝ) < y.val j₀ ∧ (y.val j₀ : ℝ) < b ∧
      (y.val j₀ : ℝ) - δ₁ < a ∧ (b : ℝ) < y.val j₀ + δ₁ ∧
      ((x.val j₀ : ℝ) < a ∨ (b : ℝ) < x.val j₀) := by
    rcases lt_or_gt_of_ne (fun h ↦ hj₀ne (Subtype.ext h) : (y.val j₀ : ℝ) ≠ x.val j₀)
      with hlt | hgt
    · obtain ⟨a, ha₁, ha₂⟩ := exists_rat_btwn (show (y.val j₀ : ℝ) - δ₁ < y.val j₀ by linarith)
      obtain ⟨b, hb₁, hb₂⟩ := exists_rat_btwn (lt_min hlt (show (y.val j₀ : ℝ) < y.val j₀ + δ₁
        by linarith))
      exact ⟨a, b, ha₂, hb₁, ha₁, lt_of_lt_of_le hb₂ (min_le_right _ _),
        Or.inr (lt_of_lt_of_le hb₂ (min_le_left _ _))⟩
    · obtain ⟨a, ha₁, ha₂⟩ := exists_rat_btwn (max_lt hgt (show (y.val j₀ : ℝ) - δ₁ < y.val j₀
        by linarith))
      obtain ⟨b, hb₁, hb₂⟩ := exists_rat_btwn (show (y.val j₀ : ℝ) < y.val j₀ + δ₁ by linarith)
      exact ⟨a, b, ha₂, hb₁, lt_of_le_of_lt (le_max_right _ _) ha₁, hb₂,
        Or.inl (lt_of_le_of_lt (le_max_left _ _) ha₁)⟩
  let j : Iio t.1 := ⟨j₀, hj₀i⟩
  have hanc : ancestor t j = path x j₀ := rfl
  refine ⟨n, ⟨e (ancestor t j, a, b), ?_, ⟨j, a, b, rfl, hab, fun z hz ↦ ?_⟩⟩, ?_⟩
  · apply hs.coded _ (hanc ▸ hj₀K) a b y hyC
    refine ⟨?_, hay, hyb⟩
    rw [hanc]
    exact path_eq_of_agree hj₀agree
  · obtain ⟨hzp, hza, hzb⟩ := hz
    have hza' : (a : ℝ) < z.val j₀ := hza
    have hzb' : (z.val j₀ : ℝ) < b := hzb
    rw [hanc] at hzp
    have hzx : ∀ k < j₀, z.val k = x.val k := fun k hk ↦
      congrFun (eq_of_heq (Sigma.mk.inj hzp).2) ⟨k, hk⟩
    have hT : Tests D.read y F₁ δ₁ z := by
      intro i' hi'
      obtain ⟨_, hag⟩ := hF₁ i' hi'
      have hij : i' ≤ j₀ := by
        by_contra hlt
        exact hj₀ne (hag ⟨j₀, hj₀i⟩ (lt_of_not_ge hlt))
      have hzy : ∀ k < i', z.val k = y.val k := fun k hk ↦
        (hzx k (lt_of_lt_of_le hk hij)).trans (hj₀agree k (lt_of_lt_of_le hk hij)).symm
      rw [← path_eq_of_agree hzy, D.along]
      rcases lt_or_eq_of_le hij with hlt | rfl
      · rw [hzx i' hlt, ← hj₀agree i' hlt, dist_self]
        exact hδ₁
      · rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
        exact ⟨by linarith, by linarith⟩
    have h₁ := hinv (hcont z hT)
    rw [Real.dist_eq] at h₁
    have h₂ := abs_sub_le ((D.gap z t)⁻¹) v n
    rw [← hv] at h₁
    linarith
  · have h₁ : v - 1 < n := by linarith [(abs_lt.mp hvn).2]
    have h₂ : 1 / η < v := by
      have := (one_div_lt_one_div hη hg).mpr hgap
      rw [one_div (D.gap y t)] at this
      exact this
    have h₃ : 1 / η = max B 0 + 2 := by rw [hηdef]; field_simp
    linarith [le_max_left B 0]

/-- A splitter for `C` and `K` makes every prescribed value at a node off `K` approximated
infinitely often by `C` within each trace. -/
theorem splits (hs : D.Splitter e C K P) : D.chart.Splits C K := by
  classical
  intro x i hi hacc F δ hF hδ e' ε hε
  let t := path x i
  intro hfin
  obtain ⟨B₀, hB₀⟩ := (hfin.image fun y ↦ (D.gap y t)⁻¹).bddAbove
  obtain ⟨μ, hμ, hμle⟩ := exists_pos_le_finset F
    (fun j ↦ if h : j < i then D.weight i ⟨j, h⟩ * δ else 1)
    (fun j _ ↦ by
      split_ifs with h
      · exact mul_pos (D.weight_pos i _) hδ
      · exact one_pos)
  have hN : (numbers (D.relation e t) P).Infinite := by
    refine Set.infinite_of_not_bddAbove fun ⟨M, hM⟩ ↦ ?_
    obtain ⟨n, hn, hlt⟩ := unbounded hs hi hacc (M : ℝ)
    exact absurd (hM hn) (by exact_mod_cast hlt.not_ge)
  obtain ⟨n, ⟨hnN, hn1, v, hve, h₁, h₂, h₃⟩, hnlt⟩ :=
    (hs.plateaus t hi hN e' ε hε).exists_gt (⌈max B₀ μ⁻¹⌉₊ + 1)
  obtain ⟨c, hcP, j, a, b, hc, hab, hrel⟩ := hnN
  subst hc
  obtain ⟨y, hyC, hy⟩ := hs.witness _ hcP
  have hyrel := hrel y hy
  obtain ⟨hyp, hya, hyb⟩ := hy
  have hya' : (a : ℝ) < y.val j := hya
  have hyb' : (y.val j : ℝ) < b := hyb
  have hoff : path y i ≠ t := by
    intro he
    have hyj : y.val j = t.2 j := congrFun (eq_of_heq (Sigma.mk.inj he).2) j
    rw [hyj] at hya' hyb'
    rcases hab with h | h <;> linarith
  have hg := D.gap_pos (t := t) hoff
  have hcast : (⌈max B₀ μ⁻¹⌉₊ : ℝ) + 1 < n := by exact_mod_cast hnlt
  have hceil := Nat.le_ceil (max B₀ μ⁻¹)
  have hinvgt : max B₀ μ⁻¹ < (D.gap y t)⁻¹ := by
    have := (abs_lt.mp hyrel).1
    linarith
  have hsmall : D.gap y t < μ := by
    have := (inv_lt_inv₀ hμ hg).mp ((le_max_right _ _).trans_lt hinvgt)
    exact this
  have hread : D.read y t = v := by
    rw [D.read_off (t := t) hoff]
    rw [← h₁] at h₂ h₃ ⊢
    exact shape_eq_of_plateau _ hn1 rfl h₂ h₃ hyrel
  have hyY : y ∈ {y ∈ D.chart.trace C x F δ | dist (D.chart.read y (path x i)) e' < ε} := by
    refine ⟨⟨hyC, fun j' hj' ↦ ?_⟩, ?_⟩
    · have hj'i := hF j' hj'
      apply dist_lt_of_gap ⟨j', hj'i⟩
      have := hμle j' hj'
      simp only [hj'i, ↓reduceDIte] at this
      exact hsmall.trans_le this
    · change dist (D.read y t) e' < ε
      rw [hread]
      exact hve
  have := hB₀ (mem_image_of_mem _ hyY)
  linarith [le_max_left B₀ μ⁻¹]

end Colouring

end TopologyByExample.IntervalSplitting
