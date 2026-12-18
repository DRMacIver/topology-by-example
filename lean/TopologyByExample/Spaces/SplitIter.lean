/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.GatedBeta
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.LeafBundle033
public import TopologyByExample.Theorems.SineResolutionSelectedSets
public import TopologyByExample.Theorems.TinyBundle006
public import TopologyByExample.Theorems.TinyBundle012
public import TopologyByExample.Theorems.TinyBundle033
public import TopologyByExample.Theorems.TinyBundle043
public import TopologyByExample.Theorems.TinyBundle045
public import TopologyByExample.Theorems.TinyBundle047
public import TopologyByExample.Theorems.LeafBundle021
public import TopologyByExample.Theorems.LeafBundle028
public import TopologyByExample.Theorems.OrdinalCardinalities
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Maps.Proper.Basic

/-!
# Transfinite zero-dimensional sequence splitting over a metrizable base

Given a second-countable regular Hausdorff space `B` with no countable nonempty open sets and a
finite-to-one continuous map `f : B → C` into a second-countable zero-dimensional Hausdorff
space `C`, this module constructs a closed subspace `SplitIter.Space B ℬ f` of
`B × (OmegaOne → (ℝ → Bool))` whose projection to `B` is proper and surjective, and which is
Lindelöf, separable, paracompact Hausdorff (hence fully normal), sequentially discrete,
contains a copy of `βℕ`, and has cardinality at most `2^𝔠`.

Every clopen subset of `SplitIter.Space B ℬ f` depends on countably many coordinates and hence
pulls back from a clopen subset of `B \ f⁻¹(T)` for a countable set `T ⊆ C`, while
`proj⁻¹(B \ f⁻¹(T))` remains dense. Consequently, `SplitIter` preserves meagreness, the Baire
property, non-zero-dimensionality (over Erdős spaces), and non-total-separatedness (over the
Erdős norm-graph extension).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal
open scoped unitInterval

namespace TopologyByExample.SplitIter

/-- One stage block of continuum-many binary coordinates. -/
abbrev BitBlock : Type := ℝ → Bool

/-- Ambient product space for the transfinite splitting construction. -/
abbrev Ambient (B : Type) : Type := B × (OmegaOne → BitBlock)

private theorem continuous_coord (α : OmegaOne) (t : ℝ) :
    Continuous (fun z : OmegaOne → BitBlock ↦ z α t) := by
  fun_prop

/-- Finite-intersection-property compactness lemma. -/
theorem nonempty_iInter_of_fip {X ι : Type*} [TopologicalSpace X] [CompactSpace X]
    {F : ι → Set X} (hc : ∀ i, IsClosed (F i))
    (hfip : ∀ s : Finset ι, (⋂ i ∈ s, F i).Nonempty) :
    (⋂ i, F i).Nonempty := by
  by_contra hempty
  rw [not_nonempty_iff_eq_empty] at hempty
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subfamily_closed F hc
    (disjoint_left.mpr fun _ _ h ↦ by rw [hempty] at h; exact h)
  obtain ⟨x, hx⟩ := hfip s
  exact disjoint_left.mp hs trivial hx

private theorem tendsto_atTop_of_injective {g : ℕ → ℕ} (hg : Function.Injective g) :
    Tendsto g atTop atTop := by
  rw [Filter.tendsto_atTop_atTop]
  intro N
  have hfin : (g ⁻¹' (Finset.range N : Set ℕ)).Finite :=
    (Finset.finite_toSet (Finset.range N)).preimage hg.injOn
  obtain ⟨M, hM⟩ := hfin.bddAbove
  refine ⟨M + 1, fun j hj ↦ ?_⟩
  by_contra hlt
  push Not at hlt
  have hmem : j ∈ g ⁻¹' (Finset.range N : Set ℕ) := Finset.mem_range.mpr hlt
  have : j ≤ M := hM hmem
  omega

/-- A countable clopen basis for the zero-dimensional target `C`. -/
structure Basis (C : Type) [TopologicalSpace C] where
  /-- Indexed clopen basic open sets. -/
  sets : ℕ → Set C
  /-- Every basic set is clopen. -/
  clopen : ∀ n, IsClopen (sets n)
  /-- The range forms a topological basis of `C`. -/
  isBasis : IsTopologicalBasis (range sets)

/-- Every second-countable zero-dimensional space admits a countable clopen basis. -/
theorem Basis.exists_of_zeroDim (C : Type) [TopologicalSpace C]
    [SecondCountableTopology C] [ZeroDimensionalSpace C] : Nonempty (Basis C) := by
  classical
  obtain ⟨b, hb_cnt, _, hb_bas⟩ := exists_countable_basis C
  let pairs : Set (Set C × Set C) :=
    {p | p.1 ∈ b ∧ p.2 ∈ b ∧ ∃ W, IsClopen W ∧ p.1 ⊆ W ∧ W ⊆ p.2}
  have hp_cnt : pairs.Countable :=
    (hb_cnt.prod hb_cnt).mono (show pairs ⊆ b ×ˢ b from fun _ h ↦ ⟨h.1, h.2.1⟩)
  have : Countable pairs := hp_cnt.to_subtype
  let pick (p : pairs) : Set C := p.property.2.2.choose
  have hpick_cl (p : pairs) : IsClopen (pick p) := p.property.2.2.choose_spec.1
  have hpick_sub1 (p : pairs) : p.val.1 ⊆ pick p := p.property.2.2.choose_spec.2.1
  have hpick_sub2 (p : pairs) : pick p ⊆ p.val.2 := p.property.2.2.choose_spec.2.2
  have hcl_cnt : (insert (Set.univ : Set C) (range pick)).Countable :=
    (countable_range pick).insert Set.univ
  obtain ⟨g, hg⟩ := hcl_cnt.exists_eq_range (insert_nonempty _ _)
  have hg_cl : ∀ n, IsClopen (g n) := fun n ↦ by
    have hn : g n ∈ insert (univ : Set C) (range pick) := hg ▸ mem_range_self n
    rcases hn with h | ⟨p, hp⟩
    · rw [h]; exact isClopen_univ
    · rw [← hp]; exact hpick_cl p
  refine ⟨⟨g, hg_cl, ?_⟩⟩
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨n, rfl⟩
    exact (hg_cl n).isOpen
  · intro x U hx hU
    obtain ⟨V₂, hV₂b, hxV₂, hV₂U⟩ := hb_bas.mem_nhds_iff.mp (hU.mem_nhds hx)
    obtain ⟨W, hWcl, hxW, hWV₂⟩ := exists_isClopen_mem_of_isOpen (hb_bas.isOpen hV₂b) hxV₂
    obtain ⟨V₁, hV₁b, hxV₁, hV₁W⟩ := hb_bas.mem_nhds_iff.mp (hWcl.isOpen.mem_nhds hxW)
    let p : pairs := ⟨(V₁, V₂), hV₁b, hV₂b, W, hWcl, hV₁W, hWV₂⟩
    have hmem : pick p ∈ range g := by
      rw [← hg]
      exact Or.inr (mem_range_self p)
    exact ⟨pick p, hmem, hpick_sub1 p hxV₁, (hpick_sub2 p).trans hV₂U⟩

/-- A raw splitting recipe at stage `α`: a sequence of basis indices in `C`, a sequence of finite
coordinate constraints strictly below `α`, and a binary colouring of `ℕ`. -/
structure RawRecipe (α : OmegaOne) where
  /-- Indices of clopen sets in the basis of `C`. -/
  wIdx : ℕ → ℕ
  /-- Finite coordinate constraints in stages `< α`. -/
  zCyl : ℕ → Finset ((Iio α × ℝ) × Bool)
  /-- Colouring subset of `ℕ`. -/
  M : Set ℕ

/-- The type of raw splitting recipes at stage `α` has cardinality at most `𝔠`. -/
theorem mk_rawRecipe_le (α : OmegaOne) : #(RawRecipe α) ≤ 𝔠 := by
  have hα : #(Iio α) ≤ ℵ₀ := mk_le_aleph0_iff.mpr (OmegaOne.countable_Iio α)
  have h2c : (2 : Cardinal) ≤ 𝔠 := le_trans (by norm_num) aleph0_le_continuum
  have hpair : #((Iio α × ℝ) × Bool) ≤ 𝔠 := by
    simp only [mk_prod, lift_id, mk_real, mk_bool]
    have h1 : #(Iio α) * 𝔠 ≤ 𝔠 :=
      (mul_le_mul' hα le_rfl).trans aleph0_mul_continuum.le
    exact (mul_le_mul' h1 le_rfl).trans
      ((mul_le_mul' le_rfl h2c).trans continuum_mul_self.le)
  have hfin : #(Finset ((Iio α × ℝ) × Bool)) ≤ 𝔠 := by
    by_cases hne : Nonempty (Iio α)
    · have : Nonempty (Iio α) := hne
      have : Infinite (Iio α × ℝ) := Infinite.of_surjective Prod.snd Prod.snd_surjective
      have : Infinite ((Iio α × ℝ) × Bool) := Infinite.of_surjective Prod.fst Prod.fst_surjective
      rw [mk_finset_of_infinite]
      exact hpair
    · have : IsEmpty ((Iio α × ℝ) × Bool) := by
        refine ⟨fun x ↦ hne ⟨x.1.1⟩⟩
      have : Unique (Finset ((Iio α × ℝ) × Bool)) := inferInstance
      rw [mk_eq_one]
      exact le_trans (by norm_num) aleph0_le_continuum
  have hseq1 : #(ℕ → ℕ) ≤ 𝔠 := by
    rw [mk_arrow, mk_nat, lift_id, aleph0_power_aleph0]
  have hseq2 : #(ℕ → Finset ((Iio α × ℝ) × Bool)) ≤ 𝔠 := by
    rw [mk_arrow, mk_nat, lift_id, lift_id]
    calc #(Finset ((Iio α × ℝ) × Bool)) ^ ℵ₀ ≤ 𝔠 ^ ℵ₀ := power_le_power_right hfin
      _ = (2 ^ ℵ₀) ^ ℵ₀ := by rw [two_power_aleph0]
      _ = 2 ^ (ℵ₀ * ℵ₀) := power_mul.symm
      _ = 𝔠 := by rw [aleph0_mul_aleph0, two_power_aleph0]
  have hset : #(Set ℕ) ≤ 𝔠 := by
    rw [mk_set, mk_nat, two_power_aleph0]
  let embed : RawRecipe α → (ℕ → ℕ) × (ℕ → Finset ((Iio α × ℝ) × Bool)) × Set ℕ :=
    fun r ↦ (r.wIdx, r.zCyl, r.M)
  have hinj : Function.Injective embed := by
    intro r₁ r₂ h
    cases r₁; cases r₂
    simp only [embed, Prod.mk.injEq] at h
    rcases h with ⟨rfl, rfl, rfl⟩
    rfl
  calc #(RawRecipe α) ≤ #((ℕ → ℕ) × (ℕ → Finset ((Iio α × ℝ) × Bool)) × Set ℕ) :=
        mk_le_of_injective hinj
    _ = #(ℕ → ℕ) * (#(ℕ → Finset ((Iio α × ℝ) × Bool)) * #(Set ℕ)) := by
        simp only [mk_prod, lift_eq_id, mk_pi, mk_eq_aleph0, prod_const, id_eq,
            aleph0_power_aleph0, mk_set, two_power_aleph0]
    _ ≤ 𝔠 * (𝔠 * 𝔠) := mul_le_mul' hseq1 (mul_le_mul' hseq2 hset)
    _ = 𝔠 := by rw [continuum_mul_self, continuum_mul_self]

instance (α : OmegaOne) : Nonempty (RawRecipe α) :=
  ⟨⟨fun _ ↦ 0, fun _ ↦ ∅, ∅⟩⟩

/-- Fixed surjection enumerating all raw recipes at stage `α` by real parameters. -/
def enc (α : OmegaOne) : ℝ → RawRecipe α := by
  have h : #(RawRecipe α) ≤ #ℝ := by rw [mk_real]; exact mk_rawRecipe_le α
  exact (Cardinal.le_def _ _).mp h |>.some |> Function.invFun

theorem enc_surjective (α : OmegaOne) : Function.Surjective (enc α) := by
  have h : #(RawRecipe α) ≤ #ℝ := by rw [mk_real]; exact mk_rawRecipe_le α
  exact Function.invFun_surjective ((Cardinal.le_def _ _).mp h).some.injective

/-- Direct coordinate dependencies of a single coordinate `(α, t)` strictly below `α`. -/
def directDeps (p : OmegaOne × ℝ) : Set (OmegaOne × ℝ) :=
  ⋃ n : ℕ, {q : OmegaOne × ℝ | ∃ b : Bool, ∃ h : q.1 < p.1,
    ((⟨q.1, h⟩, q.2), b) ∈ (enc p.1 p.2).zCyl n}

theorem directDeps_countable (p : OmegaOne × ℝ) : (directDeps p).Countable := by
  refine countable_iUnion fun n ↦ ?_
  let f : ((Iio p.1 × ℝ) × Bool) → OmegaOne × ℝ := fun x ↦ (x.1.1.val, x.1.2)
  refine (((enc p.1 p.2).zCyl n).countable_toSet.image f).mono ?_
  rintro ⟨β, s⟩ ⟨b, h, hm⟩
  exact ⟨((⟨β, h⟩, s), b), hm, rfl⟩

/-- One step of downward dependency expansion. -/
def depStep (S : Set (OmegaOne × ℝ)) : Set (OmegaOne × ℝ) :=
  S ∪ ⋃ p ∈ S, directDeps p

theorem depStep_countable {S : Set (OmegaOne × ℝ)} (hS : S.Countable) :
    (depStep S).Countable :=
  hS.union (hS.biUnion fun p _ ↦ directDeps_countable p)

/-- Countable downward dependency closure of a finite coordinate set `F`. -/
def dep (F : Finset (OmegaOne × ℝ)) : Set (OmegaOne × ℝ) :=
  ⋃ k : ℕ, depStep^[k] (F : Set (OmegaOne × ℝ))

theorem dep_countable (F : Finset (OmegaOne × ℝ)) : (dep F).Countable := by
  refine countable_iUnion fun k ↦ ?_
  induction k with
  | zero => exact F.countable_toSet
  | succ k ih => simpa only [Function.iterate_succ_apply'] using depStep_countable ih

theorem subset_dep (F : Finset (OmegaOne × ℝ)) : (F : Set (OmegaOne × ℝ)) ⊆ dep F :=
  subset_iUnion_of_subset 0 Subset.rfl

theorem dep_closed {F : Finset (OmegaOne × ℝ)} {p : OmegaOne × ℝ} (hp : p ∈ dep F) :
    directDeps p ⊆ dep F := by
  obtain ⟨k, hk⟩ := mem_iUnion.mp hp
  intro q hq
  refine mem_iUnion.mpr ⟨k + 1, ?_⟩
  rw [Function.iterate_succ_apply']
  exact Or.inr (mem_biUnion hk hq)

theorem dep_mono {F₁ F₂ : Finset (OmegaOne × ℝ)} (h : F₁ ⊆ F₂) : dep F₁ ⊆ dep F₂ := by
  have step_mono : ∀ k, depStep^[k] (F₁ : Set _) ⊆ depStep^[k] (F₂ : Set _) := by
    intro k
    induction k with
    | zero => exact Finset.coe_subset.mpr h
    | succ k ih =>
      simp only [Function.iterate_succ_apply']
      intro x hx
      rcases hx with hx | hx
      · exact Or.inl (ih hx)
      · obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.mp hx
        exact Or.inr (mem_biUnion (ih hp) hxp)
  exact iUnion_mono step_mono

section Construction

variable {B C : Type} [TopologicalSpace B] [TopologicalSpace C]
variable (ℬ : Basis C) (f : C(B, C))

/-- The `n`-th decreasing clopen neighbourhood defined by recipe `r`. -/
def recipeSet {α : OmegaOne} (r : RawRecipe α) (n : ℕ) (x : Ambient B) : Prop :=
  ∀ k ≤ n, f x.1 ∈ ℬ.sets (r.wIdx k) ∧
    ∀ q ∈ r.zCyl k, x.2 q.1.1.val q.1.2 = q.2

/-- A raw recipe is valid if the intersection of its `C`-basis sets is a singleton. -/
def Valid {α : OmegaOne} (r : RawRecipe α) : Prop :=
  ∃ c : C, (⋂ n, ℬ.sets (r.wIdx n)) = {c}

/-- The countable set of split points in `C` associated with a finite coordinate set `F`. -/
def splitSet (F : Finset (OmegaOne × ℝ)) : Set C :=
  {c : C | ∃ p ∈ dep F, (⋂ n, ℬ.sets ((enc p.1 p.2).wIdx n)) = {c}}

theorem splitSet_countable (F : Finset (OmegaOne × ℝ)) : (splitSet ℬ F).Countable := by
  classical
  let g (p : OmegaOne × ℝ) : Set C :=
    if h : ∃ c : C, (⋂ n, ℬ.sets ((enc p.1 p.2).wIdx n)) = {c} then {h.choose} else ∅
  have hg (p : OmegaOne × ℝ) : (g p).Countable := by
    dsimp [g]; split_ifs
    · exact countable_singleton _
    · exact countable_empty
  refine ((dep_countable F).biUnion fun p _ ↦ hg p).mono ?_
  intro c ⟨p, hp, heq⟩
  refine mem_biUnion hp ?_
  have h : ∃ c' : C, (⋂ n, ℬ.sets ((enc p.1 p.2).wIdx n)) = {c'} := ⟨c, heq⟩
  simp only [g, dite_eq_left h, mem_singleton_iff]
  exact singleton_eq_singleton_iff.mp (heq.symm.trans h.choose_spec)

theorem splitSet_mono {F₁ F₂ : Finset (OmegaOne × ℝ)} (h : F₁ ⊆ F₂) :
    splitSet ℬ F₁ ⊆ splitSet ℬ F₂ :=
  fun _ ⟨p, hp, he⟩ ↦ ⟨p, dep_mono h hp, he⟩

/-- Evaluate a single recipe at an ambient point. -/
def evalRecipe {α : OmegaOne} (r : RawRecipe α) (x : Ambient B) : Bool := by
  classical
  exact if _ : Valid ℬ r then
    if h : ∃ n, ¬ recipeSet ℬ f r n x then
      decide (Nat.find h ∈ r.M)
    else false
  else false

/-- Transfinite recursion defining the binary coordinates `Φ α b t` on `B`. -/
def Φ : OmegaOne → B → BitBlock :=
  wellFounded_lt.fix (C := fun _ : OmegaOne ↦ B → BitBlock) fun α prev b t ↦
    evalRecipe ℬ f (enc α t)
      (b, fun β ↦ if h : β < α then prev β h b else fun _ ↦ false)

theorem Φ_eq (α : OmegaOne) (b : B) (t : ℝ) :
    Φ ℬ f α b t = evalRecipe ℬ f (enc α t)
      (b, fun β ↦ if β < α then Φ ℬ f β b else fun _ ↦ false) := by
  have h := wellFounded_lt.fix_eq (C := fun _ : OmegaOne ↦ B → BitBlock) (fun α prev b t ↦
    evalRecipe ℬ f (enc α t)
      (b, fun β ↦ if h : β < α then prev β h b else fun _ ↦ false)) α
  exact congrFun (congrFun h b) t

/-- The ambient lift of `b ∈ B` truncated below `α`. -/
def liftBelow (α : OmegaOne) (b : B) : Ambient B :=
  (b, fun β ↦ if β < α then Φ ℬ f β b else fun _ ↦ false)

/-- Local constancy of `Φ` on `C \ splitSet ℬ F`: every coordinate in `dep F` is locally
constant in `f b` outside `splitSet ℬ F`. -/
theorem Φ_local_const_dep (F : Finset (OmegaOne × ℝ)) :
    ∀ (α : OmegaOne) (t : ℝ), (α, t) ∈ dep F →
      ∀ b : B, f b ∉ splitSet ℬ F →
        ∃ W : Set C, IsClopen W ∧ f b ∈ W ∧
          ∀ b' : B, f b' ∈ W → f b' ∉ splitSet ℬ F → Φ ℬ f α b' t = Φ ℬ f α b t := by
  intro α
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro t hmem b hb
    classical
    let r := enc α t
    by_cases hv : Valid ℬ r
    · obtain ⟨c, hc⟩ := hv
      have hne : f b ≠ c := fun h ↦ hb ⟨(α, t), hmem, h ▸ hc⟩
      have hex : ∃ n, ¬ recipeSet ℬ f r n (liftBelow ℬ f α b) := by
        have hnot : f b ∉ ⋂ n, ℬ.sets (r.wIdx n) := by rw [hc]; exact hne
        obtain ⟨k, hk⟩ := not_forall.mp (mt mem_iInter.mpr hnot)
        exact ⟨k, fun h ↦ hk (h k le_rfl).1⟩
      set n₀ := Nat.find hex
      have hn₀_lt : ∀ m < n₀, recipeSet ℬ f r m (liftBelow ℬ f α b) :=
        fun m hm ↦ not_not.mp (Nat.find_min hex hm)
      let Q : Finset ((Iio α × ℝ) × Bool) := (Finset.range (n₀ + 1)).biUnion r.zCyl
      have hQ : ∀ q ∈ Q, ∃ W : Set C, IsClopen W ∧ f b ∈ W ∧
          ∀ b' : B, f b' ∈ W → f b' ∉ splitSet ℬ F →
            Φ ℬ f q.1.1.val b' q.1.2 = Φ ℬ f q.1.1.val b q.1.2 := by
        intro q hq
        obtain ⟨k, _, hkq⟩ := Finset.mem_biUnion.mp hq
        have hdep : (q.1.1.val, q.1.2) ∈ dep F :=
          dep_closed hmem (mem_iUnion.mpr ⟨k, q.2, q.1.1.property, hkq⟩)
        exact ih q.1.1.val q.1.1.property q.1.2 hdep b hb
      choose Wq hWq_cl hWq_mem hWq_eq using hQ
      let W₁ : Set C := ⋂ k ∈ Finset.range (n₀ + 1),
        if f b ∈ ℬ.sets (r.wIdx k) then ℬ.sets (r.wIdx k) else (ℬ.sets (r.wIdx k))ᶜ
      let W₂ : Set C := ⋂ (q : Q), Wq q.val q.property
      refine ⟨W₁ ∩ W₂, ?_, ?_, ?_⟩
      · refine IsClopen.inter ?_ ?_
        · exact (Finset.finite_toSet _).isClopen_biInter fun k _ ↦ by
            split_ifs
            · exact ℬ.clopen (r.wIdx k)
            · exact (ℬ.clopen (r.wIdx k)).compl
        · exact isClopen_iInter_of_finite fun q ↦ hWq_cl q.val q.property
      · refine ⟨?_, ?_⟩
        · simp only [W₁, mem_iInter]
          intro k _
          split_ifs with h <;> exact h
        · exact mem_iInter.mpr fun q ↦ hWq_mem q.val q.property
      · intro b' hb'W hb'S
        have hiff : ∀ m ≤ n₀, recipeSet ℬ f r m (liftBelow ℬ f α b') ↔
            recipeSet ℬ f r m (liftBelow ℬ f α b) := by
          intro m hm
          simp only [recipeSet]
          refine forall₂_congr fun k hk ↦ ?_
          have hk' : k ∈ Finset.range (n₀ + 1) := Finset.mem_range.mpr (by omega)
          have hW1 : f b' ∈ if f b ∈ ℬ.sets (r.wIdx k) then ℬ.sets (r.wIdx k)
              else (ℬ.sets (r.wIdx k))ᶜ := by
            have := mem_iInter.mp hb'W.1 k
            exact mem_iInter.mp this hk'
          have hCiff : f b' ∈ ℬ.sets (r.wIdx k) ↔ f b ∈ ℬ.sets (r.wIdx k) := by
            by_cases h : f b ∈ ℬ.sets (r.wIdx k)
            · rw [ite_eq_left h] at hW1; exact ⟨fun _ ↦ h, fun _ ↦ hW1⟩
            · rw [ite_eq_right h] at hW1; exact ⟨fun h' ↦ (hW1 h').elim, fun h' ↦ (h h').elim⟩
          refine and_congr hCiff (forall₂_congr fun q hq ↦ ?_)
          have hqQ : q ∈ Q := Finset.mem_biUnion.mpr ⟨k, hk', hq⟩
          have hqW : f b' ∈ Wq q hqQ := mem_iInter.mp hb'W.2 ⟨q, hqQ⟩
          have heq := hWq_eq q hqQ b' hqW hb'S
          have hlt : q.1.1.val < α := q.1.1.property
          simp only [liftBelow, hlt, ↓reduceIte, heq]
        have hex' : ∃ n, ¬ recipeSet ℬ f r n (liftBelow ℬ f α b') :=
          ⟨n₀, by rw [hiff n₀ le_rfl]; exact Nat.find_spec hex⟩
        have hfind : Nat.find hex' = n₀ := by
          apply le_antisymm
          · exact Nat.find_le (by rw [hiff n₀ le_rfl]; exact Nat.find_spec hex)
          · by_contra hlt
            push Not at hlt
            exact (Nat.find_spec hex') ((hiff _ hlt.le).mpr (hn₀_lt _ hlt))
        rw [Φ_eq, Φ_eq]
        change evalRecipe ℬ f r (liftBelow ℬ f α b') = evalRecipe ℬ f r (liftBelow ℬ f α b)
        simp [evalRecipe, show Valid ℬ r from ⟨c, hc⟩, hex', hex, hfind, n₀]
    · refine ⟨univ, isClopen_univ, trivial, fun b' _ _ ↦ ?_⟩
      rw [Φ_eq, Φ_eq]
      change evalRecipe ℬ f r (liftBelow ℬ f α b') = evalRecipe ℬ f r (liftBelow ℬ f α b)
      simp only [evalRecipe, hv, ↓reduceDIte]

/-- Simultaneous local constancy of all coordinates in a finite set `F` outside `splitSet ℬ F`. -/
theorem Φ_local_const_finset (F : Finset (OmegaOne × ℝ)) (b : B) (hb : f b ∉ splitSet ℬ F) :
    ∃ W : Set C, IsClopen W ∧ f b ∈ W ∧
      ∀ b' : B, f b' ∈ W → f b' ∉ splitSet ℬ F →
        ∀ p ∈ F, Φ ℬ f p.1 b' p.2 = Φ ℬ f p.1 b p.2 := by
  have h : ∀ p ∈ F, ∃ W : Set C, IsClopen W ∧ f b ∈ W ∧
      ∀ b' : B, f b' ∈ W → f b' ∉ splitSet ℬ F →
        Φ ℬ f p.1 b' p.2 = Φ ℬ f p.1 b p.2 :=
    fun p hp ↦ Φ_local_const_dep ℬ f F p.1 p.2 (subset_dep F hp) b hb
  choose W hW_cl hW_mem hW_eq using h
  refine ⟨⋂ p : F, W p.val p.property, isClopen_iInter_of_finite fun p ↦ hW_cl p.val p.property,
    mem_iInter.mpr fun p ↦ hW_mem p.val p.property, fun b' hb'W hb'S p hp ↦
      hW_eq p hp b' (mem_iInter.mp hb'W ⟨p, hp⟩) hb'S⟩

/-- Carrier set of the transfinite splitting space inside `Ambient B`. -/
def carrier : Set (Ambient B) :=
  {x | ∀ (F : Finset (OmegaOne × ℝ)) (U : Set B), IsOpen U → x.1 ∈ U →
    ∃ b ∈ U, f b ∉ splitSet ℬ F ∧ ∀ p ∈ F, Φ ℬ f p.1 b p.2 = x.2 p.1 p.2}

theorem isClosed_carrier : IsClosed (carrier ℬ f) := by
  rw [← closure_subset_iff_isClosed]
  intro x hx F U hU hxU
  let V : Set (Ambient B) :=
    {y : Ambient B | y.1 ∈ U ∧ ∀ p ∈ F, y.2 p.1 p.2 = x.2 p.1 p.2}
  have hV_open : IsOpen V := by
    have h1 : IsOpen {y : Ambient B | y.1 ∈ U} := hU.preimage continuous_fst
    have h2 : IsOpen (⋂ p ∈ F, {y : Ambient B | y.2 p.1 p.2 = x.2 p.1 p.2}) :=
      (Finset.finite_toSet F).isOpen_biInter fun p _ ↦
        (isOpen_discrete {x.2 p.1 p.2}).preimage
          ((continuous_coord p.1 p.2).comp continuous_snd)
    convert h1.inter h2 using 1
    ext y; simp only [Prod.forall, mem_ofPred_eq, mem_inter_iff, mem_iInter, V]
  have hxV : x ∈ V := ⟨hxU, fun _ _ ↦ rfl⟩
  obtain ⟨y, hyV, hyX⟩ := mem_closure_iff.mp hx V hV_open hxV
  obtain ⟨b, hbU, hbS, hbeq⟩ := hyX F U hU hyV.1
  exact ⟨b, hbU, hbS, fun p hp ↦ (hbeq p hp).trans (hyV.2 p hp)⟩

/-- The transfinite splitting space `SplitIter.Space B ℬ f`. -/
def Space (B : Type) [TopologicalSpace B] {C : Type} [TopologicalSpace C]
    (ℬ : Basis C) (f : C(B, C)) : Type :=
  carrier ℬ f

instance : TopologicalSpace (Space B ℬ f) :=
  inferInstanceAs (TopologicalSpace (Subtype _))

instance [T2Space B] : T2Space (Space B ℬ f) :=
  inferInstanceAs (T2Space (Subtype _))

instance [RegularSpace B] : RegularSpace (Space B ℬ f) :=
  inferInstanceAs (RegularSpace (Subtype _))

instance [TotallyDisconnectedSpace B] : TotallyDisconnectedSpace (Space B ℬ f) :=
  inferInstanceAs (TotallyDisconnectedSpace (Subtype _))

instance [TotallySeparatedSpace B] : TotallySeparatedSpace (Space B ℬ f) := by
  refine ⟨fun x _ y _ hxy ↦ ?_⟩
  by_cases h1 : x.val.1 = y.val.1
  · have h2 : x.val.2 ≠ y.val.2 := fun h2 ↦ hxy (Subtype.ext (Prod.ext h1 h2))
    obtain ⟨α, hα⟩ := Function.ne_iff.mp h2
    obtain ⟨t, ht⟩ := Function.ne_iff.mp hα
    let g : Space B ℬ f → Bool := fun z ↦ z.val.2 α t
    have hg : Continuous g :=
      (continuous_coord α t).comp (continuous_snd.comp continuous_subtypeVal)
    refine ⟨g ⁻¹' {x.val.2 α t}, g ⁻¹' {x.val.2 α t}ᶜ,
      (isOpen_discrete _).preimage hg, (isOpen_discrete _).preimage hg,
      rfl, ht.symm, ?_, disjoint_compl_right.preimage g⟩
    intro z _
    by_cases hz : g z = x.val.2 α t
    · exact Or.inl hz
    · exact Or.inr hz
  · obtain ⟨U, V, hU, hV, hxU, hyV, hcov, hdisj⟩ :=
      TotallySeparatedSpace.isTotallySeparated_univ (x := x.val.1) trivial (y := y.val.1) trivial h1
    let p : Space B ℬ f → B := fun z ↦ z.val.1
    have hp : Continuous p := continuous_fst.comp continuous_subtypeVal
    exact ⟨p ⁻¹' U, p ⁻¹' V, hU.preimage hp, hV.preimage hp, hxU, hyV,
      fun z _ ↦ hcov (mem_univ (p z)), hdisj.preimage p⟩

/-- Projection from `SplitIter.Space B ℬ f` back to the base `B`. -/
def proj : C(Space B ℬ f, B) :=
  ⟨fun x ↦ x.val.1, continuous_fst.comp continuous_subtypeVal⟩

theorem isProperMap_proj : IsProperMap (proj ℬ f) := by
  have h1 : IsProperMap (Prod.fst : Ambient B → B) := isProperMap_fst_of_compactSpace
  have h2 : IsProperMap (Subtype.val : Space B ℬ f → Ambient B) :=
    (isClosed_carrier ℬ f).isClosedEmbedding_subtypeVal.isProperMap
  exact h1.comp h2

instance [SecondCountableTopology B] : LindelofSpace (Space B ℬ f) := by
  have : LindelofSpace (Ambient B) := inferInstance
  exact isLindelof_iff_lindelofSpace.mp (isClosed_carrier ℬ f).isLindelof

instance [RegularSpace B] [SecondCountableTopology B] :
    ParacompactSpace (Space B ℬ f) :=
  paracompactSpace_of_regularSpace_of_lindelofSpace

instance [T2Space B] [RegularSpace B] [SecondCountableTopology B] :
    NormalSpace (Space B ℬ f) :=
  normalSpace_of_paracompactSpace_of_t2Space

theorem card_le_two_power_continuum [T2Space B] [SecondCountableTopology B] :
    #(Space B ℬ f) ≤ 2 ^ 𝔠 := by
  have hB : #B ≤ 𝔠 := cardinal_mk_le_continuum_of_secondCountable_t0
  have hOm : #OmegaOne ≤ 𝔠 :=
    OrdinalCardinalities.omegaOne.trans_le aleph_one_le_continuum
  have hBit : #(OmegaOne → BitBlock) ≤ 2 ^ 𝔠 := by
    rw [mk_arrow, mk_arrow, mk_bool, mk_real, lift_id, lift_id, lift_id, lift_id]
    calc (2 ^ 𝔠) ^ #OmegaOne = 2 ^ (𝔠 * #OmegaOne) := power_mul.symm
      _ ≤ 2 ^ (𝔠 * 𝔠) := power_le_power_left (by norm_num) (mul_le_mul' le_rfl hOm)
      _ = 2 ^ 𝔠 := by rw [continuum_mul_self]
  calc #(Space B ℬ f) ≤ #(Ambient B) := mk_subtype_le _
    _ = #B * #(OmegaOne → BitBlock) := by simp only [Ambient, mk_prod, lift_eq_id, id_eq, mk_pi,
        mk_fintype, Fintype.card_bool, Nat.cast_ofNat, prod_const]
    _ ≤ 𝔠 * 2 ^ 𝔠 := mul_le_mul' hB hBit
    _ ≤ 2 ^ 𝔠 * 2 ^ 𝔠 := mul_le_mul' (cantor 𝔠).le le_rfl
    _ = 2 ^ 𝔠 := by
        rw [← power_add, add_eq_self aleph0_le_continuum]

/-- Key agreement property: if `f x.1 ∉ splitSet ℬ F`, then `x.2` agrees with `Φ` on `F`. -/
theorem coord_eq_Φ_of_notMem_splitSet {x : Space B ℬ f} {F : Finset (OmegaOne × ℝ)}
    (hx : f (proj ℬ f x) ∉ splitSet ℬ F) :
    ∀ p ∈ F, x.val.2 p.1 p.2 = Φ ℬ f p.1 (proj ℬ f x) p.2 := by
  obtain ⟨W, hWcl, hmem, heq⟩ := Φ_local_const_finset ℬ f F (proj ℬ f x) hx
  obtain ⟨b, hbW, hbS, hbx⟩ := x.property F (f ⁻¹' W) (hWcl.isOpen.preimage f.continuous) hmem
  intro p hp
  exact (hbx p hp).symm.trans (heq b hbW hbS p hp)

/-- Every basic open neighbourhood of a point in `Space B ℬ f` inside an open set `A` can be
written as `{y | proj y ∈ U ∧ ∀ p ∈ F, y.2 p.1 p.2 = x.2 p.1 p.2}`. -/
theorem exists_basic_nhds {A : Set (Space B ℬ f)} (hA : IsOpen A) {x : Space B ℬ f}
    (hxA : x ∈ A) :
    ∃ (U : Set B) (F : Finset (OmegaOne × ℝ)), IsOpen U ∧ proj ℬ f x ∈ U ∧
      {y : Space B ℬ f | proj ℬ f y ∈ U ∧ ∀ p ∈ F, y.val.2 p.1 p.2 = x.val.2 p.1 p.2} ⊆ A := by
  classical
  obtain ⟨O, hO, hOeq⟩ := isOpen_induced_iff.mp hA
  have hxO : x.val ∈ O := show x ∈ Subtype.val ⁻¹' O from hOeq.symm ▸ hxA
  rw [isOpen_prod_iff] at hO
  obtain ⟨U, W, hU, hW, hxU, hxW, hUW⟩ := hO x.val.1 x.val.2 hxO
  rw [isOpen_pi_iff] at hW
  obtain ⟨S_I, u, hu, hIu⟩ := hW x.val.2 hxW
  have hI : ∀ α ∈ S_I, ∃ J : Finset ℝ,
      {g : BitBlock | ∀ t ∈ J, g t = x.val.2 α t} ⊆ u α := by
    intro α hα
    obtain ⟨J, v, hv, hJv⟩ := (isOpen_pi_iff.mp (hu α hα).1) (x.val.2 α) (hu α hα).2
    refine ⟨J, fun g hg ↦ hJv fun t ht ↦ ?_⟩
    rw [hg t ht]
    exact (hv t ht).2
  choose J hJ using hI
  let F : Finset (OmegaOne × ℝ) := S_I.attach.biUnion fun α ↦ (J α.val α.property).map
    ⟨fun t ↦ (α.val, t), fun _ _ h ↦ (Prod.mk.inj h).2⟩
  refine ⟨U, F, hU, hxU, fun y hy ↦ ?_⟩
  rw [← hOeq]
  apply hUW
  refine ⟨hy.1, hIu fun α hα ↦ hJ α hα fun t ht ↦ ?_⟩
  have hpF : (α, t) ∈ F := by
    refine Finset.mem_biUnion.mpr ⟨⟨α, hα⟩, Finset.mem_attach _ _, ?_⟩
    exact Finset.mem_map.mpr ⟨t, ht, rfl⟩
  exact hy.2 (α, t) hpF

/-- Lifting a point `b₀ ∈ B` into `Space B ℬ f` matching `Φ` on `F₀` whenever
`f b₀ ∉ splitSet ℬ F₀`. -/
theorem exists_lift_matching
    (hfin : ∀ c : C, (f ⁻¹' {c}).Finite)
    (hunc : ∀ U : Set B, IsOpen U → U.Nonempty → ¬ U.Countable)
    (b₀ : B) (F₀ : Finset (OmegaOne × ℝ)) (hF₀ : f b₀ ∉ splitSet ℬ F₀) :
    ∃ x : Space B ℬ f, proj ℬ f x = b₀ ∧
      ∀ p ∈ F₀, x.val.2 p.1 p.2 = Φ ℬ f p.1 b₀ p.2 := by
  let K (p : Finset (OmegaOne × ℝ) × {U : Set B // IsOpen U ∧ b₀ ∈ U}) :
      Set (OmegaOne → BitBlock) :=
    {z | ∃ b ∈ p.2.val, f b ∉ splitSet ℬ (F₀ ∪ p.1) ∧
      (∀ q ∈ F₀, Φ ℬ f q.1 b q.2 = Φ ℬ f q.1 b₀ q.2) ∧
      (∀ q ∈ p.1, Φ ℬ f q.1 b q.2 = z q.1 q.2)}
  obtain ⟨W₀, hW₀cl, hW₀mem, hW₀eq⟩ := Φ_local_const_finset ℬ f F₀ b₀ hF₀
  have hK_closed : ∀ p, IsClosed (K p) := by
    intro ⟨F, U, hU, hbU⟩
    let res : (OmegaOne → BitBlock) → (F → Bool) := fun z q ↦ z q.val.1 q.val.2
    have hres_cont : Continuous res :=
      continuous_pi fun q ↦ continuous_coord q.val.1 q.val.2
    let S : Set (F → Bool) :=
      {v | ∃ b ∈ U, f b ∉ splitSet ℬ (F₀ ∪ F) ∧
        (∀ q ∈ F₀, Φ ℬ f q.1 b q.2 = Φ ℬ f q.1 b₀ q.2) ∧
        ∀ q : F, Φ ℬ f q.val.1 b q.val.2 = v q}
    have hK_eq : K (F, ⟨U, hU, hbU⟩) = res ⁻¹' S := by
      ext z; constructor
      · rintro ⟨b, hb, hbS, h1, h2⟩
        exact ⟨b, hb, hbS, h1, fun q ↦ h2 q.val q.property⟩
      · rintro ⟨b, hb, hbS, h1, h2⟩
        exact ⟨b, hb, hbS, h1, fun q hq ↦ h2 ⟨q, hq⟩⟩
    rw [hK_eq]
    exact (isClosed_discrete S).preimage hres_cont
  have hfip : ∀ s : Finset (Finset (OmegaOne × ℝ) × {U : Set B // IsOpen U ∧ b₀ ∈ U}),
      (⋂ p ∈ s, K p).Nonempty := by
    intro s
    let F_all : Finset (OmegaOne × ℝ) := F₀ ∪ s.biUnion Prod.fst
    let U_all : Set B := (f ⁻¹' W₀) ∩ ⋂ p ∈ s, p.2.val
    have hU_open : IsOpen U_all :=
      (hW₀cl.isOpen.preimage f.continuous).inter
        ((Finset.finite_toSet s).isOpen_biInter fun p _ ↦ p.2.property.1)
    have hb_mem : b₀ ∈ U_all := ⟨hW₀mem, mem_iInter₂.mpr fun p _ ↦ p.2.property.2⟩
    have hS_cnt : (f ⁻¹' splitSet ℬ F_all).Countable := by
      have : f ⁻¹' splitSet ℬ F_all = ⋃ c ∈ splitSet ℬ F_all, f ⁻¹' {c} := by
        ext b; simp only [mem_preimage, biUnion_preimage_singleton]
      rw [this]
      exact (splitSet_countable ℬ F_all).biUnion fun c _ ↦ (hfin c).countable
    have hdiff : (U_all \ f ⁻¹' splitSet ℬ F_all).Nonempty := by
      by_contra hempty
      have hsub : U_all ⊆ f ⁻¹' splitSet ℬ F_all := fun b hb ↦ by
        by_contra hn; exact hempty ⟨b, hb, hn⟩
      exact hunc U_all hU_open ⟨b₀, hb_mem⟩ (hS_cnt.mono hsub)
    obtain ⟨b, hbU, hbS⟩ := hdiff
    refine ⟨fun α t ↦ Φ ℬ f α b t, mem_iInter₂.mpr fun p hp ↦ ?_⟩
    have hsub : F₀ ∪ p.1 ⊆ F_all := by
      intro q hq
      rcases Finset.mem_union.mp hq with hq | hq
      · exact Finset.mem_union_left _ hq
      · exact Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨p, hp, hq⟩)
    refine ⟨b, mem_iInter₂.mp hbU.2 p hp, fun h ↦ hbS (splitSet_mono ℬ hsub h), ?_, fun _ _ ↦ rfl⟩
    intro q hq
    exact hW₀eq b hbU.1 (fun h ↦ hbS (splitSet_mono ℬ Finset.subset_union_left h)) q hq
  obtain ⟨z, hz⟩ := nonempty_iInter_of_fip hK_closed hfip
  have hmemX : (b₀, z) ∈ carrier ℬ f := by
    intro F U hU hbU
    obtain ⟨b, hb, hbS, _, h2⟩ := mem_iInter.mp hz (F, ⟨U, hU, hbU⟩)
    exact ⟨b, hb, fun h ↦ hbS (splitSet_mono ℬ Finset.subset_union_right h), h2⟩
  refine ⟨⟨(b₀, z), hmemX⟩, rfl, ?_⟩
  exact coord_eq_Φ_of_notMem_splitSet ℬ f hF₀

/-- `proj : Space B ℬ f → B` is surjective. -/
theorem proj_surjective
    (hfin : ∀ c : C, (f ⁻¹' {c}).Finite)
    (hunc : ∀ U : Set B, IsOpen U → U.Nonempty → ¬ U.Countable) :
    Function.Surjective (proj ℬ f) := by
  intro b₀
  have h0 : f b₀ ∉ splitSet ℬ ∅ := by
    have hdep_empty : ∀ k : ℕ, depStep^[k] (∅ : Set (OmegaOne × ℝ)) = ∅ := fun k ↦ by
      induction k with
      | zero => rfl
      | succ k ih =>
        rw [Function.iterate_succ_apply', ih]
        simp only [depStep, mem_empty_iff_false, iUnion_of_empty, iUnion_empty, Std.le_refl,
            sup_of_le_left]
    rintro ⟨p, hp, _⟩
    obtain ⟨k, hk⟩ := mem_iUnion.mp hp
    rw [Finset.coe_empty, hdep_empty k] at hk
    exact hk
  obtain ⟨x, hx, _⟩ := exists_lift_matching ℬ f hfin hunc b₀ ∅ h0
  exact ⟨x, hx⟩

/-- Lifting any countable dense subset of `B` yields a countable dense subset of `Space B ℬ f`. -/
theorem separableSpace [SeparableSpace B]
    (hfin : ∀ c : C, (f ⁻¹' {c}).Finite)
    (hunc : ∀ U : Set B, IsOpen U → U.Nonempty → ¬ U.Countable) :
    SeparableSpace (Space B ℬ f) := by
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense B
  choose sec hsec using proj_surjective ℬ f hfin hunc
  refine ⟨sec '' D, hDcnt.image sec, fun x ↦ mem_closure_iff.mpr fun V hV hxV ↦ ?_⟩
  obtain ⟨U, F, hU, hxU, hsub⟩ := exists_basic_nhds ℬ f hV hxV
  obtain ⟨b, hbU, hbS, hbeq⟩ := x.property F U hU hxU
  obtain ⟨W_c, hWc_cl, hWc_mem, hWc_eq⟩ := Φ_local_const_finset ℬ f F b hbS
  let U' : Set B := U ∩ f ⁻¹' W_c
  have hU'_open : IsOpen U' := hU.inter (hWc_cl.isOpen.preimage f.continuous)
  obtain ⟨d, hdU', hdD⟩ := hDdense.inter_open_nonempty U' hU'_open ⟨b, hbU, hWc_mem⟩
  refine ⟨sec d, hsub ⟨by rw [hsec d]; exact hdU'.1, fun p hp ↦ ?_⟩, mem_image_of_mem sec hdD⟩
  obtain ⟨b', hb'U', hb'S, hb'eq⟩ :=
    (sec d).property F U' hU'_open (by rw [show (sec d).val.1 = d from hsec d]; exact hdU')
  exact (hb'eq p hp).symm.trans ((hWc_eq b' hb'U'.2 hb'S p hp).trans (hbeq p hp))

/-- For every countable `T ⊆ C`, the preimage `proj⁻¹(f⁻¹(Tᶜ))` is dense in `Space B ℬ f`. -/
theorem dense_preimage_compl_countable
    (hfin : ∀ c : C, (f ⁻¹' {c}).Finite)
    (hunc : ∀ U : Set B, IsOpen U → U.Nonempty → ¬ U.Countable)
    {T : Set C} (hT : T.Countable) :
    Dense {x : Space B ℬ f | f (proj ℬ f x) ∉ T} := by
  intro x
  refine mem_closure_iff.mpr fun V hV hxV ↦ ?_
  obtain ⟨U, F, hU, hxU, hsub⟩ := exists_basic_nhds ℬ f hV hxV
  obtain ⟨b, hbU, hbS, hbeq⟩ := x.property F U hU hxU
  obtain ⟨W_c, hWc_cl, hWc_mem, hWc_eq⟩ := Φ_local_const_finset ℬ f F b hbS
  let U' : Set B := U ∩ f ⁻¹' W_c
  have hU'_open : IsOpen U' := hU.inter (hWc_cl.isOpen.preimage f.continuous)
  have hcnt : (f ⁻¹' (splitSet ℬ F ∪ T)).Countable := by
    have : f ⁻¹' (splitSet ℬ F ∪ T) = ⋃ c ∈ splitSet ℬ F ∪ T, f ⁻¹' {c} := by ext z; simp only [
        preimage_union, mem_union, mem_preimage, mem_iUnion, mem_singleton_iff, exists_prop,
        exists_eq_right']
    rw [this]
    exact ((splitSet_countable ℬ F).union hT).biUnion fun c _ ↦ (hfin c).countable
  have hne : (U' \ f ⁻¹' (splitSet ℬ F ∪ T)).Nonempty := by
    by_contra hempty
    have hsub : U' ⊆ f ⁻¹' (splitSet ℬ F ∪ T) := fun z hz ↦ by
      by_contra hn; exact hempty ⟨z, hz, hn⟩
    exact hunc U' hU'_open ⟨b, hbU, hWc_mem⟩ (hcnt.mono hsub)
  obtain ⟨b', hb'U', hb'not⟩ := hne
  have hb'S : f b' ∉ splitSet ℬ F := fun h ↦ hb'not (Or.inl h)
  have hb'T : f b' ∉ T := fun h ↦ hb'not (Or.inr h)
  obtain ⟨y, hyproj, hyeq⟩ := exists_lift_matching ℬ f hfin hunc b' F hb'S
  refine ⟨y, hsub ⟨by rw [hyproj]; exact hb'U'.1, fun p hp ↦ ?_⟩, ?_⟩
  · exact (hyeq p hp).trans ((hWc_eq b' hb'U'.2 hb'S p hp).trans (hbeq p hp))
  · change f (proj ℬ f y) ∉ T
    rwa [hyproj]

/-- Preimage of a nowhere dense set in `B` is nowhere dense in `Space B ℬ f`. -/
theorem isNowhereDense_preimage
    (hfin : ∀ c : C, (f ⁻¹' {c}).Finite)
    (hunc : ∀ U : Set B, IsOpen U → U.Nonempty → ¬ U.Countable)
    {E : Set B} (hE : IsNowhereDense E) :
    IsNowhereDense (proj ℬ f ⁻¹' E) := by
  change interior (closure (proj ℬ f ⁻¹' E)) = ∅
  by_contra hne
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.mp hne
  obtain ⟨U, F, hU, hxU, hsub⟩ := exists_basic_nhds ℬ f isOpen_interior hx
  obtain ⟨b, hbU, hbS, hbeq⟩ := x.property F U hU hxU
  obtain ⟨W_c, hWc_cl, hWc_mem, hWc_eq⟩ := Φ_local_const_finset ℬ f F b hbS
  let U' : Set B := U ∩ f ⁻¹' W_c
  have hU'_open : IsOpen U' := hU.inter (hWc_cl.isOpen.preimage f.continuous)
  have hU''_ne : (U' \ closure E).Nonempty := by
    by_contra hempty
    have hsub' : U' ⊆ closure E := fun z hz ↦ by
      by_contra hn; exact hempty ⟨z, hz, hn⟩
    have : U' ⊆ interior (closure E) := interior_maximal hsub' hU'_open
    have hem : interior (closure E) = ∅ := hE
    rw [hem] at this
    exact this ⟨hbU, hWc_mem⟩
  let U'' : Set B := U' ∩ (closure E)ᶜ
  have hU''_open : IsOpen U'' := hU'_open.inter isClosed_closure.isOpen_compl
  have hcnt : (f ⁻¹' splitSet ℬ F).Countable := by
    have : f ⁻¹' splitSet ℬ F = ⋃ c ∈ splitSet ℬ F, f ⁻¹' {c} := by ext z; simp only [mem_preimage,
        biUnion_preimage_singleton]
    rw [this]
    exact (splitSet_countable ℬ F).biUnion fun c _ ↦ (hfin c).countable
  have hne' : (U'' \ f ⁻¹' splitSet ℬ F).Nonempty := by
    by_contra hempty
    have hsub' : U'' ⊆ f ⁻¹' splitSet ℬ F := fun z hz ↦ by
      by_contra hn; exact hempty ⟨z, hz, hn⟩
    exact hunc U'' hU''_open hU''_ne (hcnt.mono hsub')
  obtain ⟨b', hb'U'', hb'S⟩ := hne'
  obtain ⟨y, hyproj, hyeq⟩ := exists_lift_matching ℬ f hfin hunc b' F hb'S
  have hy_mem : y ∈ interior (closure (proj ℬ f ⁻¹' E)) :=
    hsub ⟨by rw [hyproj]; exact hb'U''.1.1, fun p hp ↦
      (hyeq p hp).trans ((hWc_eq b' hb'U''.1.2 hb'S p hp).trans (hbeq p hp))⟩
  have hb'_cl : b' ∈ closure E := by
    rw [← hyproj]
    have hcl := image_closure_subset_closure_image (proj ℬ f).continuous
      (mem_image_of_mem (proj ℬ f) (interior_subset hy_mem))
    exact closure_mono (image_preimage_subset _ _) hcl
  exact hb'U''.2 hb'_cl

/-- Meagreness of the base `B` transfers to `Space B ℬ f`. -/
theorem isMeagre_univ
    (hfin : ∀ c : C, (f ⁻¹' {c}).Finite)
    (hunc : ∀ U : Set B, IsOpen U → U.Nonempty → ¬ U.Countable)
    (hm : IsMeagre (univ : Set B)) :
    IsMeagre (univ : Set (Space B ℬ f)) := by
  obtain ⟨S, hSnd, hScnt, hScov⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
  rw [isMeagre_iff_countable_union_isNowhereDense]
  refine ⟨(fun E ↦ proj ℬ f ⁻¹' E) '' S, ?_, hScnt.image _, ?_⟩
  · rintro _ ⟨E, hES, rfl⟩
    exact isNowhereDense_preimage ℬ f hfin hunc (hSnd E hES)
  · intro x _
    obtain ⟨E, hES, hxE⟩ := mem_sUnion.mp (hScov (mem_univ (proj ℬ f x)))
    exact mem_sUnion.mpr ⟨proj ℬ f ⁻¹' E, mem_image_of_mem _ hES, hxE⟩

/-- Helper: every closed-and-open set `A` in `Space B ℬ f` has an open set `W ⊆ B` and countable
`T ⊆ C` such that `x ∈ A ↔ proj x ∈ W` whenever `f (proj x) ∉ T`. -/
private theorem isOpen_isLindelof_factor
    {A : Set (Space B ℬ f)} (hA_open : IsOpen A) (hA_lind : IsLindelof A) :
    ∃ (T : Set C), T.Countable ∧ ∃ (W : Set B), IsOpen W ∧
      ∀ x : Space B ℬ f, f (proj ℬ f x) ∉ T → (x ∈ A → proj ℬ f x ∈ W) ∧
        (proj ℬ f x ∈ W → x ∈ A) := by
  classical
  have hbas : ∀ x : A, ∃ (U : Set B) (F : Finset (OmegaOne × ℝ)), IsOpen U ∧ proj ℬ f x.val ∈ U ∧
      {y : Space B ℬ f | proj ℬ f y ∈ U ∧
        ∀ p ∈ F, y.val.2 p.1 p.2 = x.val.val.2 p.1 p.2} ⊆ A :=
    fun x ↦ exists_basic_nhds ℬ f hA_open x.property
  choose U F hU hxU hsub using hbas
  let V (x : A) : Set (Space B ℬ f) :=
    {y | proj ℬ f y ∈ U x ∧ ∀ p ∈ F x, y.val.2 p.1 p.2 = x.val.val.2 p.1 p.2}
  have hV_open : ∀ x : A, IsOpen (V x) := by
    intro x
    have h1 : IsOpen {y : Space B ℬ f | proj ℬ f y ∈ U x} :=
      (hU x).preimage (proj ℬ f).continuous
    have h2 : IsOpen (⋂ p ∈ F x, {y : Space B ℬ f | y.val.2 p.1 p.2 = x.val.val.2 p.1 p.2}) :=
      (Finset.finite_toSet (F x)).isOpen_biInter fun p _ ↦
        (isOpen_discrete {x.val.val.2 p.1 p.2}).preimage
          ((continuous_coord p.1 p.2).comp (continuous_snd.comp continuous_subtypeVal))
    convert h1.inter h2 using 1
    ext y; simp only [Prod.forall, mem_ofPred_eq, mem_inter_iff, mem_iInter, V]
  have hcov : A ⊆ ⋃ x : A, V x := fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hxU ⟨y, hy⟩, fun _ _ ↦ rfl⟩
  obtain ⟨S, hScnt, hScov⟩ := hA_lind.elim_countable_subcover V hV_open hcov
  let T : Set C := ⋃ x ∈ S, splitSet ℬ (F x)
  have hTcnt : T.Countable := hScnt.biUnion fun x _ ↦ splitSet_countable ℬ (F x)
  let W : Set B := ⋃ x ∈ S, {b : B | b ∈ U x ∧
    ∃ Wc : Set C, IsClopen Wc ∧ f b ∈ Wc ∧
      ∀ b' : B, f b' ∈ Wc → f b' ∉ splitSet ℬ (F x) →
        ∀ p ∈ F x, Φ ℬ f p.1 b' p.2 = x.val.val.2 p.1 p.2}
  have hW_open : IsOpen W := by
    refine isOpen_biUnion fun x _ ↦ ?_
    rw [isOpen_iff_mem_nhds]
    rintro b ⟨hbU, Wc, hWc_cl, hfbWc, hWc_eq⟩
    refine Filter.mem_of_superset
      (((hU x).inter (hWc_cl.isOpen.preimage f.continuous)).mem_nhds ⟨hbU, hfbWc⟩) ?_
    rintro b' ⟨hb'U, hfb'Wc⟩
    exact ⟨hb'U, Wc, hWc_cl, hfb'Wc, hWc_eq⟩
  refine ⟨T, hTcnt, W, hW_open, fun y hyT ↦ ⟨?_, ?_⟩⟩
  · intro hyA
    obtain ⟨x, hxS, hyVx⟩ := mem_iUnion₂.mp (hScov hyA)
    have hySF : f (proj ℬ f y) ∉ splitSet ℬ (F x) := fun h ↦ hyT (mem_biUnion hxS h)
    obtain ⟨Wc, hWc_cl, hfbWc, hWc_eq⟩ := Φ_local_const_finset ℬ f (F x) (proj ℬ f y) hySF
    refine mem_biUnion hxS ⟨hyVx.1, Wc, hWc_cl, hfbWc, fun b' hb'Wc hb'SF p hp ↦ ?_⟩
    exact (hWc_eq b' hb'Wc hb'SF p hp).trans
      ((coord_eq_Φ_of_notMem_splitSet ℬ f hySF p hp).symm.trans (hyVx.2 p hp))
  · intro hyW
    obtain ⟨x, hxS, hyU, Wc, _, hfbWc, hWc_eq⟩ := mem_iUnion₂.mp hyW
    have hySF : f (proj ℬ f y) ∉ splitSet ℬ (F x) := fun h ↦ hyT (mem_biUnion hxS h)
    refine hsub x ⟨hyU, fun p hp ↦ ?_⟩
    exact (coord_eq_Φ_of_notMem_splitSet ℬ f hySF p hp).trans
      (hWc_eq (proj ℬ f y) hfbWc hySF p hp)

/-- Every clopen subset of `Space B ℬ f` pulls back from a clopen subset of `B \ f⁻¹(T)` for a
countable set `T ⊆ C`. -/
theorem clopen_factors_off_countable [SecondCountableTopology B]
    (hfin : ∀ c : C, (f ⁻¹' {c}).Finite)
    (hunc : ∀ U : Set B, IsOpen U → U.Nonempty → ¬ U.Countable)
    {A : Set (Space B ℬ f)} (hA : IsClopen A) :
    ∃ (T : Set C), T.Countable ∧
      ∃ (W : Set {b : B // f b ∉ T}), IsClopen W ∧
        ∀ (x : Space B ℬ f) (hx : f (proj ℬ f x) ∉ T),
          x ∈ A ↔ (⟨proj ℬ f x, hx⟩ : {b : B // f b ∉ T}) ∈ W := by
  obtain ⟨T₁, hT₁, W₁, hW₁, h1⟩ := isOpen_isLindelof_factor ℬ f hA.isOpen hA.isClosed.isLindelof
  obtain ⟨T₂, hT₂, W₂, hW₂, h2⟩ :=
    isOpen_isLindelof_factor ℬ f hA.compl.isOpen hA.compl.isClosed.isLindelof
  let T : Set C := T₁ ∪ T₂
  have hT : T.Countable := hT₁.union hT₂
  let W : Set {b : B // f b ∉ T} := {b | b.val ∈ W₁}
  have hW_open : IsOpen W := hW₁.preimage continuous_subtypeVal
  have hW_compl : Wᶜ = {b : {b : B // f b ∉ T} | b.val ∈ W₂} := by
    ext ⟨b, hb⟩
    have hb1 : f b ∉ T₁ := fun h ↦ hb (Or.inl h)
    have hb2 : f b ∉ T₂ := fun h ↦ hb (Or.inr h)
    simp only [W, mem_compl_iff]
    obtain ⟨x, rfl⟩ := proj_surjective ℬ f hfin hunc b
    have hiff1 := h1 x hb1
    have hiff2 := h2 x hb2
    constructor
    · intro hnot
      have hx : x ∉ A := fun h ↦ hnot (hiff1.1 h)
      exact hiff2.1 hx
    · intro hw2 hw1
      exact (hiff2.2 hw2) (hiff1.2 hw1)
  have hW_closed : IsClosed W := by
    rw [← isOpen_compl_iff, hW_compl]
    exact hW₂.preimage continuous_subtypeVal
  refine ⟨T, hT, W, ⟨hW_closed, hW_open⟩, fun x hx ↦ ?_⟩
  have hx1 : f (proj ℬ f x) ∉ T₁ := fun h ↦ hx (Or.inl h)
  exact ⟨(h1 x hx1).1, (h1 x hx1).2⟩

/-- Every relatively clopen subset of a Lindelöf open preimage `(proj ℬ f) ⁻¹' O` pulls back from
a clopen subset of `{b : B // b ∈ O ∧ f b ∉ T}` for a countable set `T ⊆ C`. -/
theorem relClopen_factors_off_countable
    (hfin : ∀ c : C, (f ⁻¹' {c}).Finite)
    (hunc : ∀ U : Set B, IsOpen U → U.Nonempty → ¬ U.Countable)
    {O : Set B} (hO_lind : IsLindelof (proj ℬ f ⁻¹' O))
    {A : Set (Space B ℬ f)} (hA_sub : A ⊆ proj ℬ f ⁻¹' O)
    (hA_open : IsOpen A) (hA_compl_open : IsOpen (proj ℬ f ⁻¹' O \ A)) :
    ∃ (T : Set C), T.Countable ∧
      ∃ (W : Set {b : B // b ∈ O ∧ f b ∉ T}), IsClopen W ∧
        ∀ (x : Space B ℬ f) (hxO : proj ℬ f x ∈ O) (hxT : f (proj ℬ f x) ∉ T),
          x ∈ A ↔ (⟨proj ℬ f x, hxO, hxT⟩ : {b : B // b ∈ O ∧ f b ∉ T}) ∈ W := by
  have hA_eq : A = proj ℬ f ⁻¹' O \ (proj ℬ f ⁻¹' O \ A) := by
    ext x; constructor
    · intro hx; exact ⟨hA_sub hx, fun h ↦ h.2 hx⟩
    · rintro ⟨hxO, hnot⟩; by_contra hxA; exact hnot ⟨hxO, hxA⟩
  have hA_lind : IsLindelof A := hA_eq ▸ hO_lind.diff hA_compl_open
  have hB_lind : IsLindelof (proj ℬ f ⁻¹' O \ A) := hO_lind.diff hA_open
  obtain ⟨T₁, hT₁, W₁, hW₁, h1⟩ := isOpen_isLindelof_factor ℬ f hA_open hA_lind
  obtain ⟨T₂, hT₂, W₂, hW₂, h2⟩ := isOpen_isLindelof_factor ℬ f hA_compl_open hB_lind
  let T : Set C := T₁ ∪ T₂
  have hT : T.Countable := hT₁.union hT₂
  let W : Set {b : B // b ∈ O ∧ f b ∉ T} := {b | b.val ∈ W₁}
  have hW_open : IsOpen W := hW₁.preimage continuous_subtypeVal
  have hW_compl : Wᶜ = {b : {b : B // b ∈ O ∧ f b ∉ T} | b.val ∈ W₂} := by
    ext ⟨b, hbO, hbT⟩
    have hb1 : f b ∉ T₁ := fun h ↦ hbT (Or.inl h)
    have hb2 : f b ∉ T₂ := fun h ↦ hbT (Or.inr h)
    simp only [W, mem_compl_iff]
    obtain ⟨x, rfl⟩ := proj_surjective ℬ f hfin hunc b
    have hiff1 := h1 x hb1
    have hiff2 := h2 x hb2
    constructor
    · intro hnot
      have hx : x ∉ A := fun h ↦ hnot (hiff1.1 h)
      exact hiff2.1 ⟨hbO, hx⟩
    · intro hw2 hw1
      exact (hiff2.2 hw2).2 (hiff1.2 hw1)
  have hW_closed : IsClosed W := by
    rw [← isOpen_compl_iff, hW_compl]
    exact hW₂.preimage continuous_subtypeVal
  refine ⟨T, hT, W, ⟨hW_closed, hW_open⟩, fun x _ hxT ↦ ?_⟩
  have hx1 : f (proj ℬ f x) ∉ T₁ := fun h ↦ hxT (Or.inl h)
  exact ⟨(h1 x hx1).1, (h1 x hx1).2⟩

open Classical in
/-- Helper: if an ambient point `x ∈ Space B ℬ f` satisfies `recipeSet r k` for `k < n` and fails
`recipeSet r n` for a valid recipe `r = enc α t`, then `x.2 α t = decide (n ∈ r.M)`. -/
theorem coord_eq_of_recipeSet {α : OmegaOne} {t : ℝ} {x : Space B ℬ f} {n : ℕ}
    (hv : Valid ℬ (enc α t))
    (hprev : ∀ m < n, recipeSet ℬ f (enc α t) m x.val)
    (hfail : ¬ recipeSet ℬ f (enc α t) n x.val) :
    x.val.2 α t = decide (n ∈ (enc α t).M) := by
  let r := enc α t
  let Q : Finset ((Iio α × ℝ) × Bool) := (Finset.range (n + 1)).biUnion r.zCyl
  let G : Finset (OmegaOne × ℝ) := Q.image fun q ↦ (q.1.1.val, q.1.2)
  let F : Finset (OmegaOne × ℝ) := insert (α, t) G
  let Wc : Set C := ⋂ k ∈ Finset.range (n + 1),
    if f x.val.1 ∈ ℬ.sets (r.wIdx k) then ℬ.sets (r.wIdx k) else (ℬ.sets (r.wIdx k))ᶜ
  have hWc_open : IsOpen Wc :=
    (Finset.finite_toSet _).isOpen_biInter fun k _ ↦ by
      split_ifs
      · exact (ℬ.clopen (r.wIdx k)).isOpen
      · exact (ℬ.clopen (r.wIdx k)).compl.isOpen
  have hfxWc : f x.val.1 ∈ Wc := by
    simp only [Wc, mem_iInter]
    intro k _
    split_ifs with h <;> exact h
  obtain ⟨b, hbWc, _, hbeq⟩ := x.property F (f ⁻¹' Wc) (hWc_open.preimage f.continuous) hfxWc
  have hiff : ∀ m ≤ n, recipeSet ℬ f r m (liftBelow ℬ f α b) ↔ recipeSet ℬ f r m x.val := by
    intro m hm
    simp only [recipeSet]
    refine forall₂_congr fun k hk ↦ ?_
    have hk' : k ∈ Finset.range (n + 1) := Finset.mem_range.mpr (by omega)
    have hW1 : f b ∈ if f x.val.1 ∈ ℬ.sets (r.wIdx k) then ℬ.sets (r.wIdx k)
        else (ℬ.sets (r.wIdx k))ᶜ := by
      have := mem_iInter.mp hbWc k
      exact mem_iInter.mp this hk'
    have hCiff : f b ∈ ℬ.sets (r.wIdx k) ↔ f x.val.1 ∈ ℬ.sets (r.wIdx k) := by
      by_cases h : f x.val.1 ∈ ℬ.sets (r.wIdx k)
      · rw [ite_eq_left h] at hW1; exact ⟨fun _ ↦ h, fun _ ↦ hW1⟩
      · rw [ite_eq_right h] at hW1; exact ⟨fun h' ↦ (hW1 h').elim, fun h' ↦ (h h').elim⟩
    refine and_congr hCiff (forall₂_congr fun q hq ↦ ?_)
    have hqF : (q.1.1.val, q.1.2) ∈ F := Finset.mem_insert_of_mem <|
      Finset.mem_image.mpr ⟨q, Finset.mem_biUnion.mpr ⟨k, hk', hq⟩, rfl⟩
    have hlt : q.1.1.val < α := q.1.1.property
    simp only [liftBelow, hlt, ↓reduceIte, hbeq (q.1.1.val, q.1.2) hqF]
  have hex : ∃ m, ¬ recipeSet ℬ f r m (liftBelow ℬ f α b) := ⟨n, by rwa [hiff n le_rfl]⟩
  have hfind : Nat.find hex = n := by
    apply le_antisymm
    · exact Nat.find_le (by rwa [hiff n le_rfl])
    · by_contra hlt
      push Not at hlt
      exact (Nat.find_spec hex) ((hiff _ hlt.le).mpr (hprev _ hlt))
  have hΦ : Φ ℬ f α b t = decide (n ∈ r.M) := by
    rw [Φ_eq]
    change evalRecipe ℬ f r (liftBelow ℬ f α b) = decide (n ∈ r.M)
    have hvr : Valid ℬ r := hv
    simp only [evalRecipe, hvr, ↓reduceDIte, hex, hfind]
  exact (hbeq (α, t) (Finset.mem_insert_self _ _)).symm.trans hΦ

/-- Enumerate all clopen basis elements of `C` containing `c`. -/
private theorem exists_basis_enum [T2Space C] (c : C) :
    ∃ bn : ℕ → ℕ, (∀ k, c ∈ ℬ.sets (bn k)) ∧ (⋂ k, ℬ.sets (bn k)) = {c} := by
  let baseMem : Set ℕ := {m : ℕ | c ∈ ℬ.sets m}
  have hbase_ne : baseMem.Nonempty := by
    obtain ⟨U, ⟨m, rfl⟩, hxU, _⟩ :=
      ℬ.isBasis.mem_nhds_iff.mp (isOpen_univ.mem_nhds (mem_univ c))
    exact ⟨m, hxU⟩
  obtain ⟨bn, hbn⟩ := (Set.to_countable baseMem).exists_eq_range hbase_ne
  have hbn_mem : ∀ k, c ∈ ℬ.sets (bn k) := fun k ↦ by
    have : bn k ∈ baseMem := hbn ▸ mem_range_self k
    exact this
  refine ⟨bn, hbn_mem, ?_⟩
  ext y; constructor
  · intro hy
    by_contra hne
    obtain ⟨U, hU, hcU, hynot⟩ := t1Space_iff_exists_open.mp inferInstance (Ne.symm hne)
    obtain ⟨V, ⟨m, rfl⟩, hcV, hVU⟩ := ℬ.isBasis.mem_nhds_iff.mp (hU.mem_nhds hcU)
    obtain ⟨k, rfl⟩ := (hbn ▸ hcV : m ∈ range bn)
    exact hynot (hVU (mem_iInter.mp hy k))
  · rintro rfl; exact mem_iInter.mpr hbn_mem

/-- Single step of `exists_oscillating_recipe`. -/
private def oscillatingStep [T2Space C]
    {x : Space B ℬ f} {w : ℕ → Space B ℬ f} (hw_lim : Tendsto w atTop (𝓝 x))
    {α : OmegaOne} (hsep : ∀ n, f (w n).val.1 ≠ f x.val.1 ∨
      ∃ (β : OmegaOne) (_ : β < α) (t : ℝ), (w n).val.2 β t ≠ x.val.2 β t)
    (bn : ℕ → ℕ) (hbn_mem : ∀ k, f x.val.1 ∈ ℬ.sets (bn k))
    (j : ℕ) (wPrev : ∀ m < 2 * j, ℕ)
    (zPrev : ∀ m < 2 * j, Finset ((Iio α × ℝ) × Bool))
    (hxPrev : ∀ m (hm : m < 2 * j), f x.val.1 ∈ ℬ.sets (wPrev m hm) ∧
      ∀ q ∈ zPrev m hm, x.val.2 q.1.1.val q.1.2 = q.2) :
    {d : ℕ × ℕ × Finset ((Iio α × ℝ) × Bool) //
      (∀ m (hm : m < 2 * j), f (w d.1).val.1 ∈ ℬ.sets (wPrev m hm) ∧
        ∀ q ∈ zPrev m hm, (w d.1).val.2 q.1.1.val q.1.2 = q.2) ∧
      f (w d.1).val.1 ∈ ℬ.sets (bn j) ∧
      (f x.val.1 ∈ ℬ.sets d.2.1 ∧ ∀ q ∈ d.2.2, x.val.2 q.1.1.val q.1.2 = q.2) ∧
      ¬ (f (w d.1).val.1 ∈ ℬ.sets d.2.1 ∧
          ∀ q ∈ d.2.2, (w d.1).val.2 q.1.1.val q.1.2 = q.2)} := by
  classical
  let O : Set (Space B ℬ f) :=
    {y | f y.val.1 ∈ ℬ.sets (bn j) ∧
      ∀ m (hm : m < 2 * j), f y.val.1 ∈ ℬ.sets (wPrev m hm) ∧
        ∀ q ∈ zPrev m hm, y.val.2 q.1.1.val q.1.2 = q.2}
  have hO_open : IsOpen O := by
    have h0 : IsOpen {y : Space B ℬ f | f y.val.1 ∈ ℬ.sets (bn j)} :=
      (ℬ.clopen (bn j)).isOpen.preimage (f.continuous.comp (proj ℬ f).continuous)
    have h1 : IsOpen (⋂ m : Fin (2 * j),
        {y : Space B ℬ f | f y.val.1 ∈ ℬ.sets (wPrev m.val m.isLt) ∧
          ∀ q ∈ zPrev m.val m.isLt, y.val.2 q.1.1.val q.1.2 = q.2}) := by
      refine isOpen_iInter_of_finite fun m ↦ ?_
      have ha : IsOpen {y : Space B ℬ f | f y.val.1 ∈ ℬ.sets (wPrev m.val m.isLt)} :=
        (ℬ.clopen _).isOpen.preimage (f.continuous.comp (proj ℬ f).continuous)
      have hb : IsOpen (⋂ q ∈ zPrev m.val m.isLt,
          {y : Space B ℬ f | y.val.2 q.1.1.val q.1.2 = q.2}) :=
        (Finset.finite_toSet _).isOpen_biInter fun q _ ↦
          (isOpen_discrete {q.2}).preimage
            ((continuous_coord q.1.1.val q.1.2).comp (continuous_snd.comp continuous_subtypeVal))
      convert ha.inter hb using 1
      ext y; simp only [Prod.forall, Bool.forall_bool, Subtype.forall, mem_Iio, mem_ofPred_eq,
          mem_inter_iff, mem_iInter]
    convert h0.inter h1 using 1
    ext y; simp only [Prod.forall, Bool.forall_bool, Subtype.forall, mem_Iio, mem_ofPred_eq,
        mem_inter_iff, mem_iInter, Fin.forall_iff, O]
  have hxO : x ∈ O := ⟨hbn_mem j, hxPrev⟩
  have hex : ∃ k, w k ∈ O := Filter.Eventually.exists (hw_lim (hO_open.mem_nhds hxO))
  let k := hex.choose
  have hkO : w k ∈ O := hex.choose_spec
  by_cases hfk : f (w k).val.1 = f x.val.1
  · have hex2 : ∃ (β : OmegaOne) (_ : β < α) (t : ℝ), (w k).val.2 β t ≠ x.val.2 β t :=
      (hsep k).resolve_left (not_not.mpr hfk)
    let β := hex2.choose
    have hβ : β < α := hex2.choose_spec.choose
    let t := hex2.choose_spec.choose_spec.choose
    have ht : (w k).val.2 β t ≠ x.val.2 β t := hex2.choose_spec.choose_spec.choose_spec
    refine ⟨(k, bn 0, {((⟨β, hβ⟩, t), x.val.2 β t)}),
      hkO.2, hkO.1, ⟨hbn_mem 0, fun q hq ↦ by rw [Finset.mem_singleton.mp hq]⟩,
      fun h ↦ ht (h.2 _ (Finset.mem_singleton_self _))⟩
  · have hsepC : ∃ m, f x.val.1 ∈ ℬ.sets m ∧ f (w k).val.1 ∉ ℬ.sets m := by
      obtain ⟨U, hU, hfxU, hnotU⟩ := t1Space_iff_exists_open.mp inferInstance (Ne.symm hfk)
      obtain ⟨V, ⟨m, rfl⟩, hfxV, hVU⟩ := ℬ.isBasis.mem_nhds_iff.mp (hU.mem_nhds hfxU)
      exact ⟨m, hfxV, fun hm ↦ hnotU (hVU hm)⟩
    refine ⟨(k, hsepC.choose, ∅), hkO.2, hkO.1,
      ⟨hsepC.choose_spec.1, fun _ hq ↦ (Finset.notMem_empty _ hq).elim⟩,
      fun h ↦ hsepC.choose_spec.2 h.1⟩

/-- Helper for `sequentiallyDiscreteSpace`: construct a separating recipe and subsequence for a
convergent sequence `w → x` already separated from `x` below ordinal `α`. -/
private theorem exists_oscillating_recipe [T2Space C]
    {x : Space B ℬ f} {w : ℕ → Space B ℬ f} (hw_lim : Tendsto w atTop (𝓝 x))
    {α : OmegaOne} (hsep : ∀ n, f (w n).val.1 ≠ f x.val.1 ∨
      ∃ (β : OmegaOne) (_ : β < α) (t : ℝ), (w n).val.2 β t ≠ x.val.2 β t) :
    ∃ (r : RawRecipe α) (kn : ℕ → ℕ), Valid ℬ r ∧ Function.Injective kn ∧
      r.M = {m : ℕ | ∃ j : ℕ, m = 4 * j + 1} ∧
      ∀ j, (∀ m < 2 * j + 1, recipeSet ℬ f r m (w (kn j)).val) ∧
        ¬ recipeSet ℬ f r (2 * j + 1) (w (kn j)).val := by
  classical
  obtain ⟨bn, hbn_mem, hbn_inter⟩ := exists_basis_enum ℬ (f x.val.1)
  let stepData := oscillatingStep ℬ f hw_lim hsep bn hbn_mem
  let State (j : ℕ) :=
    {s : (∀ m < 2 * j, ℕ) × (∀ m < 2 * j, Finset ((Iio α × ℝ) × Bool)) × (∀ i < j, ℕ) //
      (∀ m (hm : m < 2 * j), f x.val.1 ∈ ℬ.sets (s.1 m hm) ∧
        ∀ q ∈ s.2.1 m hm, x.val.2 q.1.1.val q.1.2 = q.2) ∧
      (∀ i (hi : i < j), s.1 (2 * i) (by omega) = bn i ∧ s.2.1 (2 * i) (by omega) = ∅) ∧
      (∀ i (hi : i < j),
        (∀ m (hm : m ≤ 2 * i), f (w (s.2.2 i hi)).val.1 ∈ ℬ.sets (s.1 m (by omega)) ∧
          ∀ q ∈ s.2.1 m (by omega), (w (s.2.2 i hi)).val.2 q.1.1.val q.1.2 = q.2) ∧
        ¬ (f (w (s.2.2 i hi)).val.1 ∈ ℬ.sets (s.1 (2 * i + 1) (by omega)) ∧
          ∀ q ∈ s.2.1 (2 * i + 1) (by omega),
            (w (s.2.2 i hi)).val.2 q.1.1.val q.1.2 = q.2))}
  let build : ∀ j : ℕ, State j := fun j ↦
    Nat.rec
      ⟨(fun _ h ↦ (Nat.not_lt_zero _ h).elim, fun _ h ↦ (Nat.not_lt_zero _ h).elim,
        fun _ h ↦ (Nat.not_lt_zero _ h).elim),
        fun _ h ↦ (Nat.not_lt_zero _ h).elim,
        fun _ h ↦ (Nat.not_lt_zero _ h).elim,
        fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
      (fun j prev ↦
        let d := stepData j prev.val.1 prev.val.2.1 prev.property.1
        let wNext (m : ℕ) (hm : m < 2 * (j + 1)) : ℕ :=
          if h1 : m < 2 * j then prev.val.1 m h1
          else if m = 2 * j then bn j else d.val.2.1
        let zNext (m : ℕ) (hm : m < 2 * (j + 1)) : Finset ((Iio α × ℝ) × Bool) :=
          if h1 : m < 2 * j then prev.val.2.1 m h1
          else if m = 2 * j then ∅ else d.val.2.2
        let kNext (i : ℕ) (hi : i < j + 1) : ℕ :=
          if h1 : i < j then prev.val.2.2 i h1 else d.val.1
        ⟨(wNext, zNext, kNext),
          fun m hm ↦ by
            dsimp only [wNext, zNext]
            split_ifs with h1 h2
            · exact prev.property.1 m h1
            · exact ⟨hbn_mem j, fun _ hq ↦ (Finset.notMem_empty _ hq).elim⟩
            · exact d.property.2.2.1,
          fun i hi ↦ by
            dsimp only [wNext, zNext]
            by_cases h1 : i < j
            · have h2 : 2 * i < 2 * j := by omega
              simp only [dite_eq_left h2]
              exact prev.property.2.1 i h1
            · have hij : i = j := by omega
              subst hij
              simp,
          fun i hi ↦ by
            dsimp only [wNext, zNext, kNext]
            by_cases h1 : i < j
            · simp only [dite_eq_left h1]
              refine ⟨fun m hm ↦ ?_, ?_⟩
              · have h2 : m < 2 * j := by omega
                simp only [dite_eq_left h2]
                exact (prev.property.2.2 i h1).1 m hm
              · have h2 : 2 * i + 1 < 2 * j := by omega
                simp only [dite_eq_left h2]
                exact (prev.property.2.2 i h1).2
            · have hij : i = j := by omega
              subst hij
              have hni : ¬ i < i := lt_irrefl _
              simp only [dite_eq_right hni]
              refine ⟨fun m hm ↦ ?_, ?_⟩
              · by_cases h2 : m < 2 * i
                · simp only [dite_eq_left h2]
                  exact d.property.1 m h2
                · have hmeq : m = 2 * i := by omega
                  subst hmeq
                  simp only [dite_eq_right h2, ↓reduceIte]
                  exact ⟨d.property.2.1, fun _ hq ↦ (Finset.notMem_empty _ hq).elim⟩
              · have h2 : ¬ 2 * i + 1 < 2 * i := by omega
                have h3 : 2 * i + 1 ≠ 2 * i := by omega
                simp only [dite_eq_right h2, ite_eq_right h3]
                exact d.property.2.2.2⟩) j
  have hcoh_w : ∀ j₁ j₂ (h : j₁ ≤ j₂) m (hm : m < 2 * j₁),
      (build j₂).val.1 m (Nat.lt_of_lt_of_le hm (Nat.mul_le_mul_left 2 h)) =
        (build j₁).val.1 m hm := by
    intro j₁ j₂ h
    induction h with
    | refl => intro m hm; rfl
    | @step j₂ hle ih =>
      intro m hm
      have hm' : m < 2 * j₂ := Nat.lt_of_lt_of_le hm (Nat.mul_le_mul_left 2 hle)
      change (if h1 : m < 2 * j₂ then (build j₂).val.1 m h1 else _) = _
      rw [dite_eq_left hm']
      exact ih m hm
  have hcoh_z : ∀ j₁ j₂ (h : j₁ ≤ j₂) m (hm : m < 2 * j₁),
      (build j₂).val.2.1 m (Nat.lt_of_lt_of_le hm (Nat.mul_le_mul_left 2 h)) =
        (build j₁).val.2.1 m hm := by
    intro j₁ j₂ h
    induction h with
    | refl => intro m hm; rfl
    | @step j₂ hle ih =>
      intro m hm
      have hm' : m < 2 * j₂ := Nat.lt_of_lt_of_le hm (Nat.mul_le_mul_left 2 hle)
      change (if h1 : m < 2 * j₂ then (build j₂).val.2.1 m h1 else _) = _
      rw [dite_eq_left hm']
      exact ih m hm
  let r : RawRecipe α :=
    { wIdx := fun m ↦ (build (m + 1)).val.1 m (by omega)
      zCyl := fun m ↦ (build (m + 1)).val.2.1 m (by omega)
      M := {m : ℕ | ∃ j : ℕ, m = 4 * j + 1} }
  let kn (j : ℕ) : ℕ := (build (j + 1)).val.2.2 j (by omega)
  refine ⟨r, kn, ?_, ?_, rfl, ?_⟩
  · refine ⟨f x.val.1, Subset.antisymm ?_ ?_⟩
    · rw [← hbn_inter]
      intro c hc
      refine mem_iInter.mpr fun j ↦ ?_
      have h1 := mem_iInter.mp hc (2 * j)
      have h2 : r.wIdx (2 * j) = bn j := by
        dsimp only [r]
        rw [hcoh_w (j + 1) (2 * j + 1) (by omega) (2 * j) (by omega)]
        exact ((build (j + 1)).property.2.1 j (by omega)).1
      rwa [h2] at h1
    · rintro c rfl
      exact mem_iInter.mpr fun m ↦ ((build (m + 1)).property.1 m (by omega)).1
  · intro j₁ j₂ hjeq
    by_contra hne
    wlog hlt : j₁ < j₂ generalizing j₁ j₂
    · exact this hjeq.symm (Ne.symm hne) (lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hne))
    have h1 := ((build (j₁ + 1)).property.2.2 j₁ (by omega)).2
    have h2 := ((build (j₂ + 1)).property.2.2 j₂ (by omega)).1 (2 * j₁ + 1) (by omega)
    rw [hcoh_w (j₁ + 1) (j₂ + 1) (by omega) (2 * j₁ + 1) (by omega),
        hcoh_z (j₁ + 1) (j₂ + 1) (by omega) (2 * j₁ + 1) (by omega)] at h2
    have hjeq' : (build (j₁ + 1)).val.2.2 j₁ (by omega) =
        (build (j₂ + 1)).val.2.2 j₂ (by omega) := hjeq
    rw [hjeq'] at h1
    exact h1 h2
  · intro j
    refine ⟨fun m hm m' hm' ↦ ?_, fun h ↦ ?_⟩
    · have hle : m' ≤ 2 * j := by omega
      have hspec := ((build (j + 1)).property.2.2 j (by omega)).1 m' hle
      have hw_eq : r.wIdx m' = (build (j + 1)).val.1 m' (by omega) := by
        dsimp only [r]
        by_cases hcmp : m' + 1 ≤ j + 1
        · exact (hcoh_w (m' + 1) (j + 1) hcmp m' (by omega)).symm
        · exact hcoh_w (j + 1) (m' + 1) (by omega) m' (by omega)
      have hz_eq : r.zCyl m' = (build (j + 1)).val.2.1 m' (by omega) := by
        dsimp only [r]
        by_cases hcmp : m' + 1 ≤ j + 1
        · exact (hcoh_z (m' + 1) (j + 1) hcmp m' (by omega)).symm
        · exact hcoh_z (j + 1) (m' + 1) (by omega) m' (by omega)
      rw [hw_eq, hz_eq]
      exact hspec
    · have hspec := ((build (j + 1)).property.2.2 j (by omega)).2
      have hlast := h (2 * j + 1) le_rfl
      have hw_eq : r.wIdx (2 * j + 1) = (build (j + 1)).val.1 (2 * j + 1) (by omega) := by
        dsimp only [r]
        exact hcoh_w (j + 1) (2 * j + 1 + 1) (by omega) (2 * j + 1) (by omega)
      have hz_eq : r.zCyl (2 * j + 1) = (build (j + 1)).val.2.1 (2 * j + 1) (by omega) := by
        dsimp only [r]
        exact hcoh_z (j + 1) (2 * j + 1 + 1) (by omega) (2 * j + 1) (by omega)
      rw [hw_eq, hz_eq] at hlast
      exact hspec hlast

/-- `Space B ℬ f` is sequentially discrete whenever `f` has finite fibers and `C` is `T2`. -/
theorem sequentiallyDiscreteSpace [T2Space B] [T2Space C]
    (hfin : ∀ c : C, (f ⁻¹' {c}).Finite) :
    SequentiallyDiscreteSpace (Space B ℬ f) := by
  classical
  refine ⟨fun u x hu ↦ ?_⟩
  by_contra hnot
  rw [Filter.not_eventually] at hnot
  have hex_step : ∀ N : ℕ, ∃ k ≥ N, u k ≠ x := fun N ↦ (Filter.frequently_atTop.mp hnot) N
  let idx : ℕ → ℕ := Nat.rec (hex_step 0).choose fun _ prev ↦ (hex_step (prev + 1)).choose
  have hidx_mono : StrictMono idx := strictMono_nat_of_lt_succ fun n ↦
    Nat.lt_of_succ_le (hex_step (idx n + 1)).choose_spec.1
  let v : ℕ → Space B ℬ f := u ∘ idx
  have hv_tendsto : Tendsto v atTop (𝓝 x) := hu.comp hidx_mono.tendsto_atTop
  have hv_ne : ∀ n, v n ≠ x := fun n ↦ by
    cases n with
    | zero => exact (hex_step 0).choose_spec.2
    | succ n => exact (hex_step (idx n + 1)).choose_spec.2
  let bad : Set B := (f ⁻¹' {f x.val.1}) \ {x.val.1}
  have hbad_closed : IsClosed bad := ((hfin (f x.val.1)).sdiff).isClosed
  have hev_good : ∀ᶠ n in atTop, (v n).val.1 ∉ bad :=
    ((proj ℬ f).continuous.tendsto x |>.comp hv_tendsto)
      (hbad_closed.isOpen_compl.mem_nhds fun h ↦ h.2 rfl)
  obtain ⟨N₀, hN₀⟩ := eventually_atTop.mp hev_good
  let w : ℕ → Space B ℬ f := fun n ↦ v (n + N₀)
  have hw_tendsto : Tendsto w atTop (𝓝 x) := hv_tendsto.comp (tendsto_add_atTop_nat N₀)
  have hchoose_ord : ∀ n : ℕ, ∃ β : OmegaOne,
      f (w n).val.1 = f x.val.1 → ∃ t : ℝ, (w n).val.2 β t ≠ x.val.2 β t := by
    intro n
    by_cases hf : f (w n).val.1 = f x.val.1
    · have h1 : (w n).val.1 = x.val.1 := by
        by_contra hne
        exact hN₀ (n + N₀) (Nat.le_add_left _ _) ⟨hf, hne⟩
      have h2 : (w n).val.2 ≠ x.val.2 := fun h2 ↦
        hv_ne (n + N₀) (Subtype.ext (Prod.ext h1 h2))
      obtain ⟨β, hβ⟩ := Function.ne_iff.mp h2
      obtain ⟨t, ht⟩ := Function.ne_iff.mp hβ
      exact ⟨β, fun _ ↦ ⟨t, ht⟩⟩
    · exact ⟨⊥, fun h ↦ (hf h).elim⟩
  choose βs hβs using hchoose_ord
  obtain ⟨α₀, hα₀⟩ := OmegaOne.bddAbove_of_countable (countable_range βs)
  obtain ⟨α, hα⟩ := exists_gt α₀
  have hw_sep : ∀ n, f (w n).val.1 ≠ f x.val.1 ∨
      ∃ (β : OmegaOne) (_ : β < α) (t : ℝ), (w n).val.2 β t ≠ x.val.2 β t := fun n ↦ by
    by_cases hf : f (w n).val.1 = f x.val.1
    · obtain ⟨t, ht⟩ := hβs n hf
      exact Or.inr ⟨βs n, lt_of_le_of_lt (hα₀ (mem_range_self n)) hα, t, ht⟩
    · exact Or.inl hf
  obtain ⟨r, kn, hr_valid, hkn_inj, hM, hspec⟩ := exists_oscillating_recipe ℬ f hw_tendsto hw_sep
  obtain ⟨t, ht⟩ := enc_surjective α r
  have hval : ∀ j : ℕ, (w (kn j)).val.2 α t = decide (Even j) := fun j ↦ by
    have hcoord := coord_eq_of_recipeSet ℬ f (ht.symm ▸ hr_valid)
      (by rw [ht]; exact (hspec j).1) (by rw [ht]; exact (hspec j).2)
    rw [hcoord, ht, hM]
    refine decide_eq_decide.mpr ?_
    simp only [mem_ofPred_eq, even_iff_two_dvd]
    constructor
    · rintro ⟨q, hq⟩; exact ⟨q, by omega⟩
    · rintro ⟨q, hq⟩; exact ⟨q, by omega⟩
  have hlim : Tendsto (fun j ↦ (w (kn j)).val.2 α t) atTop (𝓝 (x.val.2 α t)) := by
    have hcont : Continuous (fun y : Space B ℬ f ↦ y.val.2 α t) :=
      (continuous_coord α t).comp (continuous_snd.comp continuous_subtypeVal)
    exact (hcont.tendsto x).comp (hw_tendsto.comp (tendsto_atTop_of_injective hkn_inj))
  have hev : ∀ᶠ j in atTop, (w (kn j)).val.2 α t = x.val.2 α t :=
    hlim ((isOpen_discrete {x.val.2 α t}).mem_nhds rfl)
  obtain ⟨J, hJ⟩ := eventually_atTop.mp hev
  have h2J := hJ (2 * J) (by omega)
  have h2J1 := hJ (2 * J + 1) (by omega)
  rw [hval (2 * J)] at h2J
  rw [hval (2 * J + 1)] at h2J1
  have hne_bool : decide (Even (2 * J)) ≠ decide (Even (2 * J + 1)) := by
    simp only [even_two, Even.mul_right, decide_true, Nat.not_even_bit1, decide_false, ne_eq,
        Bool.true_eq_false, not_false_eq_true]
  exact hne_bool (h2J.trans h2J1.symm)

/-- Helper for `containsBetaNat`: build decreasing `C`-clopen sets separating a convergent
sequence `f (seq n) → f b₀`. -/
private theorem exists_beta_shells [T2Space C]
    (seq : ℕ → B) (b₀ : B) (hlim : Tendsto seq atTop (𝓝 b₀))
    (hne : ∀ n, f (seq n) ≠ f b₀) :
    ∃ (wIdx : ℕ → ℕ) (kn : ℕ → ℕ), (⋂ m, ℬ.sets (wIdx m)) = {f b₀} ∧
      ∀ j, (∀ m ≤ 2 * j, f (seq (kn j)) ∈ ℬ.sets (wIdx m)) ∧
        f (seq (kn j)) ∉ ℬ.sets (wIdx (2 * j + 1)) := by
  classical
  obtain ⟨bn, hbn_mem, hbn_inter⟩ := exists_basis_enum ℬ (f b₀)
  have hf_lim : Tendsto (fun n ↦ f (seq n)) atTop (𝓝 (f b₀)) :=
    (f.continuous.tendsto b₀).comp hlim
  let State (j : ℕ) :=
    {s : (∀ m < 2 * j, ℕ) × (∀ i < j, ℕ) //
      (∀ m (hm : m < 2 * j), f b₀ ∈ ℬ.sets (s.1 m hm)) ∧
      (∀ i (hi : i < j), s.1 (2 * i) (by omega) = bn i) ∧
      (∀ i (hi : i < j),
        (∀ m (hm : m ≤ 2 * i), f (seq (s.2 i hi)) ∈ ℬ.sets (s.1 m (by omega))) ∧
        f (seq (s.2 i hi)) ∉ ℬ.sets (s.1 (2 * i + 1) (by omega)))}
  let build : ∀ j : ℕ, State j := fun j ↦
    Nat.rec
      ⟨(fun _ h ↦ (Nat.not_lt_zero _ h).elim, fun _ h ↦ (Nat.not_lt_zero _ h).elim),
        fun _ h ↦ (Nat.not_lt_zero _ h).elim,
        fun _ h ↦ (Nat.not_lt_zero _ h).elim,
        fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
      (fun j prev ↦
        let O : Set C := ℬ.sets (bn j) ∩ ⋂ m : Fin (2 * j), ℬ.sets (prev.val.1 m.val m.isLt)
        have hO_open : IsOpen O :=
          (ℬ.clopen (bn j)).isOpen.inter (isOpen_iInter_of_finite fun m ↦ (ℬ.clopen _).isOpen)
        have hO_mem : f b₀ ∈ O := ⟨hbn_mem j, mem_iInter.mpr fun m ↦ prev.property.1 m.val m.isLt⟩
        have hex : ∃ k, f (seq k) ∈ O := Filter.Eventually.exists (hf_lim (hO_open.mem_nhds hO_mem))
        let k := hex.choose
        have hkO : f (seq k) ∈ O := hex.choose_spec
        have hsep : ∃ m : ℕ, f b₀ ∈ ℬ.sets m ∧ f (seq k) ∉ ℬ.sets m := by
          obtain ⟨U, hU, hfbU, hnotU⟩ :=
            t1Space_iff_exists_open.mp inferInstance (Ne.symm (hne k))
          obtain ⟨V, ⟨m, rfl⟩, hfbV, hVU⟩ := ℬ.isBasis.mem_nhds_iff.mp (hU.mem_nhds hfbU)
          exact ⟨m, hfbV, fun hm ↦ hnotU (hVU hm)⟩
        let wNext (m : ℕ) (hm : m < 2 * (j + 1)) : ℕ :=
          if h1 : m < 2 * j then prev.val.1 m h1
          else if m = 2 * j then bn j else hsep.choose
        let kNext (i : ℕ) (hi : i < j + 1) : ℕ :=
          if h1 : i < j then prev.val.2 i h1 else k
        ⟨(wNext, kNext),
          fun m hm ↦ by
            dsimp only [wNext]
            split_ifs with h1 h2
            · exact prev.property.1 m h1
            · exact hbn_mem j
            · exact hsep.choose_spec.1,
          fun i hi ↦ by
            dsimp only [wNext]
            by_cases h1 : i < j
            · have h2 : 2 * i < 2 * j := by omega
              simp only [dite_eq_left h2]
              exact prev.property.2.1 i h1
            · have hij : i = j := by omega
              subst hij
              have h2 : ¬ 2 * i < 2 * i := lt_irrefl _
              simp only [dite_eq_right h2, ↓reduceIte],
          fun i hi ↦ by
            dsimp only [wNext, kNext]
            by_cases h1 : i < j
            · simp only [dite_eq_left h1]
              refine ⟨fun m hm ↦ ?_, ?_⟩
              · have h2 : m < 2 * j := by omega
                simp only [dite_eq_left h2]
                exact (prev.property.2.2 i h1).1 m hm
              · have h2 : 2 * i + 1 < 2 * j := by omega
                simp only [dite_eq_left h2]
                exact (prev.property.2.2 i h1).2
            · have hij : i = j := by omega
              subst hij
              have hni : ¬ i < i := lt_irrefl _
              simp only [dite_eq_right hni]
              refine ⟨fun m hm ↦ ?_, ?_⟩
              · by_cases h2 : m < 2 * i
                · simp only [dite_eq_left h2]
                  exact mem_iInter.mp hkO.2 ⟨m, h2⟩
                · have hmeq : m = 2 * i := by omega
                  subst hmeq
                  simp only [dite_eq_right h2, ↓reduceIte]
                  exact hkO.1
              · have h2 : ¬ 2 * i + 1 < 2 * i := by omega
                have h3 : 2 * i + 1 ≠ 2 * i := by omega
                simp only [dite_eq_right h2, ite_eq_right h3]
                exact hsep.choose_spec.2⟩) j
  have hcoh_w : ∀ j₁ j₂ (h : j₁ ≤ j₂) m (hm : m < 2 * j₁),
      (build j₂).val.1 m (Nat.lt_of_lt_of_le hm (Nat.mul_le_mul_left 2 h)) =
        (build j₁).val.1 m hm := by
    intro j₁ j₂ h
    induction h with
    | refl => intro m hm; rfl
    | @step j₂ hle ih =>
      intro m hm
      have hm' : m < 2 * j₂ := Nat.lt_of_lt_of_le hm (Nat.mul_le_mul_left 2 hle)
      change (if h1 : m < 2 * j₂ then (build j₂).val.1 m h1 else _) = _
      rw [dite_eq_left hm']
      exact ih m hm
  let wIdx (m : ℕ) : ℕ := (build (m + 1)).val.1 m (by omega)
  let kn (j : ℕ) : ℕ := (build (j + 1)).val.2 j (by omega)
  refine ⟨wIdx, kn, Subset.antisymm ?_ ?_, fun j ↦ ⟨fun m hm ↦ ?_, ?_⟩⟩
  · rw [← hbn_inter]
    intro c hc
    refine mem_iInter.mpr fun j ↦ ?_
    have h1 := mem_iInter.mp hc (2 * j)
    have h2 : wIdx (2 * j) = bn j := by
      dsimp only [wIdx]
      rw [hcoh_w (j + 1) (2 * j + 1) (by omega) (2 * j) (by omega)]
      exact (build (j + 1)).property.2.1 j (by omega)
    rwa [h2] at h1
  · rintro c rfl
    exact mem_iInter.mpr fun m ↦ (build (m + 1)).property.1 m (by omega)
  · have hw_eq : wIdx m = (build (j + 1)).val.1 m (by omega) := by
      dsimp only [wIdx]
      by_cases hcmp : m + 1 ≤ j + 1
      · exact (hcoh_w (m + 1) (j + 1) hcmp m (by omega)).symm
      · exact hcoh_w (j + 1) (m + 1) (by omega) m (by omega)
    rw [hw_eq]
    exact ((build (j + 1)).property.2.2 j (by omega)).1 m hm
  · have hw_eq : wIdx (2 * j + 1) = (build (j + 1)).val.1 (2 * j + 1) (by omega) := by
      dsimp only [wIdx]
      exact hcoh_w (j + 1) (2 * j + 1 + 1) (by omega) (2 * j + 1) (by omega)
    rw [hw_eq]
    exact ((build (j + 1)).property.2.2 j (by omega)).2

/-- If `B` has a nontrivial convergent sequence whose `f`-images are distinct from the limit,
then `Space B ℬ f` contains a copy of `βℕ`. -/
theorem containsBetaNat [T2Space B] [T2Space C]
    (hfin : ∀ c : C, (f ⁻¹' {c}).Finite)
    (hunc : ∀ U : Set B, IsOpen U → U.Nonempty → ¬ U.Countable)
    (seq : ℕ → B) (b₀ : B) (hlim : Tendsto seq atTop (𝓝 b₀))
    (hne : ∀ n, f (seq n) ≠ f b₀) :
    ContainsBetaNat (Space B ℬ f) := by
  classical
  have hKbase : IsCompact (insert b₀ (range seq)) := hlim.isCompact_insert_range
  let K : Set (Space B ℬ f) := proj ℬ f ⁻¹' (insert b₀ (range seq))
  have : CompactSpace K := isCompact_iff_compactSpace.mp
    ((isProperMap_proj ℬ f).isCompact_preimage hKbase)
  obtain ⟨wIdx, kn, hinter, hshells⟩ := exists_beta_shells ℬ f seq b₀ hlim hne
  choose lift hlift using proj_surjective ℬ f hfin hunc
  let u : ℕ → K := fun j ↦ ⟨lift (seq (kn j)), by
    change proj ℬ f (lift (seq (kn j))) ∈ insert b₀ (range seq)
    rw [hlift]
    exact Or.inr (mem_range_self _)⟩
  have hKbeta : ContainsBetaNat K := by
    refine Gated.containsBetaNat_of_colourings u fun S ↦ ?_
    let r : RawRecipe ⊥ :=
      { wIdx := wIdx
        zCyl := fun _ ↦ ∅
        M := {m : ℕ | ∃ j ∈ S, m = 2 * j + 1} }
    have hr_valid : Valid ℬ r := ⟨f b₀, hinter⟩
    obtain ⟨t, ht⟩ := enc_surjective ⊥ r
    refine ⟨⟨fun y ↦ if y.val.val.2 ⊥ t then (1 : I) else 0, ?_⟩, fun j ↦ ?_⟩
    · have hcont : Continuous (fun y : K ↦ y.val.val.2 ⊥ t) :=
        (continuous_coord ⊥ t).comp
          (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal))
      exact (continuous_of_discreteTopology (f := fun b : Bool ↦ if b then (1 : I) else 0)).comp
        hcont
    · have hprev : ∀ m < 2 * j + 1, recipeSet ℬ f (enc ⊥ t) m (u j).val.val := by
        intro m hm m' hm'
        rw [ht]
        refine ⟨?_, fun _ hq ↦ (Finset.notMem_empty _ hq).elim⟩
        change f (proj ℬ f (lift (seq (kn j)))) ∈ ℬ.sets (wIdx m')
        rw [hlift]
        exact (hshells j).1 m' (by omega)
      have hfail : ¬ recipeSet ℬ f (enc ⊥ t) (2 * j + 1) (u j).val.val := by
        intro h
        rw [ht] at h
        have hlast := (h (2 * j + 1) le_rfl).1
        change f (proj ℬ f (lift (seq (kn j)))) ∈ ℬ.sets (wIdx (2 * j + 1)) at hlast
        rw [hlift] at hlast
        exact (hshells j).2 hlast
      have hcoord := coord_eq_of_recipeSet ℬ f (ht.symm ▸ hr_valid) hprev hfail
      rw [ht] at hcoord
      have hmem : (2 * j + 1 ∈ r.M) ↔ j ∈ S := by
        simp only [r, mem_ofPred_eq]
        constructor
        · rintro ⟨j', hj', heq⟩
          have : j' = j := by omega
          rwa [← this]
        · intro hj; exact ⟨j, hj, rfl⟩
      have hbool : (u j).val.val.2 ⊥ t = decide (j ∈ S) :=
        hcoord.trans (decide_eq_decide.mpr hmem)
      constructor
      · intro hj; simp only [ContinuousMap.coe_mk, hbool, hj, decide_true, ↓reduceIte]
      · intro hj; simp only [ContinuousMap.coe_mk, hbool, hj, decide_false, Bool.false_eq_true,
          ↓reduceIte]
  obtain ⟨e, he⟩ := hKbeta.out
  exact ⟨⟨Subtype.val ∘ e, IsEmbedding.subtypeVal.comp he⟩⟩

/-- Helper step for `baireSpace`: shrink a basic open set inside a dense open set `G`. -/
private theorem baire_step {B : Type} [MetricSpace B]
    {C : Type} [TopologicalSpace C] (ℬ : Basis C) (f : C(B, C))
    (hfin : ∀ c : C, (f ⁻¹' {c}).Finite)
    (hunc : ∀ U : Set B, IsOpen U → U.Nonempty → ¬ U.Countable)
    (O : Set B) (F : Finset (OmegaOne × ℝ)) (v : OmegaOne → BitBlock)
    (b₀ : B) (hb₀O : b₀ ∈ O) (hO_open : IsOpen O) (hb₀S : f b₀ ∉ splitSet ℬ F)
    (hconst : ∀ b ∈ O, f b ∉ splitSet ℬ F → ∀ p ∈ F, Φ ℬ f p.1 b p.2 = v p.1 p.2)
    (G : Set (Space B ℬ f)) (hG_open : IsOpen G) (hG_dense : Dense G) (n : ℕ) :
    ∃ (c : B) (r : ℝ) (F' : Finset (OmegaOne × ℝ)) (v' : OmegaOne → BitBlock),
      0 < r ∧ r < 1 / ((n : ℝ) + 1) ∧ Metric.closedBall c r ⊆ O ∧
      F ⊆ F' ∧ (∀ p ∈ F, v' p.1 p.2 = v p.1 p.2) ∧
      f c ∉ splitSet ℬ F' ∧
      (∀ b ∈ Metric.ball c r, f b ∉ splitSet ℬ F' →
        ∀ p ∈ F', Φ ℬ f p.1 b p.2 = v' p.1 p.2) ∧
      {y : Space B ℬ f | proj ℬ f y ∈ Metric.ball c r ∧
        ∀ p ∈ F', y.val.2 p.1 p.2 = v' p.1 p.2} ⊆ G := by
  obtain ⟨y₀, hy₀_proj, hy₀_eq⟩ := exists_lift_matching ℬ f hfin hunc b₀ F hb₀S
  let W₀ : Set (Space B ℬ f) :=
    {y | proj ℬ f y ∈ O ∧ ∀ p ∈ F, y.val.2 p.1 p.2 = v p.1 p.2}
  have hW₀_open : IsOpen W₀ := by
    have h1 : IsOpen {y : Space B ℬ f | proj ℬ f y ∈ O} :=
      hO_open.preimage (proj ℬ f).continuous
    have h2 : IsOpen (⋂ p ∈ F, {y : Space B ℬ f | y.val.2 p.1 p.2 = v p.1 p.2}) :=
      (Finset.finite_toSet F).isOpen_biInter fun p _ ↦
        (isOpen_discrete {v p.1 p.2}).preimage
          ((continuous_coord p.1 p.2).comp (continuous_snd.comp continuous_subtypeVal))
    convert h1.inter h2 using 1
    ext y; simp only [Prod.forall, mem_ofPred_eq, mem_inter_iff, mem_iInter, W₀]
  have hy₀W₀ : y₀ ∈ W₀ :=
    ⟨hy₀_proj.symm ▸ hb₀O, fun p hp ↦ (hy₀_eq p hp).trans (hconst b₀ hb₀O hb₀S p hp)⟩
  obtain ⟨y₁, hy₁W₀, hy₁G⟩ := hG_dense.inter_open_nonempty W₀ hW₀_open ⟨y₀, hy₀W₀⟩
  obtain ⟨U₁, F₁, hU₁_open, hy₁U₁, hU₁G⟩ := exists_basic_nhds ℬ f hG_open hy₁G
  let F' : Finset (OmegaOne × ℝ) := F ∪ F₁
  let U₂ : Set B := O ∩ U₁
  have hU₂_open : IsOpen U₂ := hO_open.inter hU₁_open
  obtain ⟨c, hcU₂, hcS, hceq⟩ := y₁.property F' U₂ hU₂_open ⟨hy₁W₀.1, hy₁U₁⟩
  obtain ⟨Wc, hWc_cl, hfcWc, hWc_eq⟩ := Φ_local_const_finset ℬ f F' c hcS
  let U₃ : Set B := U₂ ∩ f ⁻¹' Wc
  have hU₃_open : IsOpen U₃ := hU₂_open.inter (hWc_cl.isOpen.preimage f.continuous)
  obtain ⟨ε, hε_pos, hball⟩ := Metric.isOpen_iff.mp hU₃_open c ⟨hcU₂, hfcWc⟩
  let r : ℝ := min (ε / 2) (1 / (2 * ((n : ℝ) + 1)))
  have hr_pos : 0 < r := lt_min (half_pos hε_pos) (by positivity)
  have hr_lt : r < 1 / ((n : ℝ) + 1) := by
    have h1 : r ≤ 1 / (2 * ((n : ℝ) + 1)) := min_le_right _ _
    have h2 : (1 : ℝ) / (2 * ((n : ℝ) + 1)) < 1 / ((n : ℝ) + 1) := by
      rw [div_lt_div_iff₀ (by positivity) (by positivity)]
      linarith
    exact lt_of_le_of_lt h1 h2
  have hcb_sub : Metric.closedBall c r ⊆ U₃ := by
    intro z hz
    apply hball
    have hdist : dist z c ≤ r := Metric.mem_closedBall.mp hz
    have hr_eps : r < ε := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε_pos)
    exact Metric.mem_ball.mpr (lt_of_le_of_lt hdist hr_eps)
  refine ⟨c, r, F', y₁.val.2, hr_pos, hr_lt,
    fun z hz ↦ (hcb_sub hz).1.1, Finset.subset_union_left,
    fun p hp ↦ hy₁W₀.2 p hp, hcS, ?_, ?_⟩
  · intro b hb_ball hbS p hp
    have hbU₃ := hcb_sub (Metric.ball_subset_closedBall hb_ball)
    exact (hWc_eq b hbU₃.2 hbS p hp).trans (hceq p hp)
  · intro y ⟨hy_ball, hy_eq⟩
    have hyU₃ := hcb_sub (Metric.ball_subset_closedBall hy_ball)
    exact hU₁G ⟨hyU₃.1.2, fun p hp ↦ hy_eq p (Finset.mem_union_right _ hp)⟩

/-- If `B` is a complete metric space, then `Space B ℬ f` is a Baire space. -/
theorem baireSpace {B : Type} [MetricSpace B] [CompleteSpace B]
    {C : Type} [TopologicalSpace C] (ℬ : Basis C) (f : C(B, C))
    (hfin : ∀ c : C, (f ⁻¹' {c}).Finite)
    (hunc : ∀ U : Set B, IsOpen U → U.Nonempty → ¬ U.Countable) :
    BaireSpace (Space B ℬ f) := by
  classical
  refine ⟨fun D hD_open hD_dense ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro V hV_open ⟨x₀, hx₀V⟩
  obtain ⟨U₀, F₀, hU₀_open, hx₀U₀, hU₀V⟩ := exists_basic_nhds ℬ f hV_open hx₀V
  obtain ⟨b₀, hb₀U₀, hb₀S, hb₀eq⟩ := x₀.property F₀ U₀ hU₀_open hx₀U₀
  obtain ⟨W₀, hW₀_cl, hfb₀W₀, hW₀_eq⟩ := Φ_local_const_finset ℬ f F₀ b₀ hb₀S
  let O₀ : Set B := U₀ ∩ f ⁻¹' W₀
  have hO₀_open : IsOpen O₀ := hU₀_open.inter (hW₀_cl.isOpen.preimage f.continuous)
  have hO₀_const : ∀ b ∈ O₀, f b ∉ splitSet ℬ F₀ → ∀ p ∈ F₀, Φ ℬ f p.1 b p.2 = x₀.val.2 p.1 p.2 :=
    fun b hb hbS p hp ↦ (hW₀_eq b hb.2 hbS p hp).trans (hb₀eq p hp)
  let StepTy (n : ℕ) :=
    {t : B × ℝ × Finset (OmegaOne × ℝ) × (OmegaOne → BitBlock) //
      0 < t.2.1 ∧ t.2.1 < 1 / ((n : ℝ) + 1) ∧
      f t.1 ∉ splitSet ℬ t.2.2.1 ∧
      (∀ b ∈ Metric.ball t.1 t.2.1, f b ∉ splitSet ℬ t.2.2.1 →
        ∀ p ∈ t.2.2.1, Φ ℬ f p.1 b p.2 = t.2.2.2 p.1 p.2) ∧
      Metric.closedBall t.1 t.2.1 ⊆ O₀ ∧
      F₀ ⊆ t.2.2.1 ∧ (∀ p ∈ F₀, t.2.2.2 p.1 p.2 = x₀.val.2 p.1 p.2) ∧
      {y : Space B ℬ f | proj ℬ f y ∈ Metric.ball t.1 t.2.1 ∧
        ∀ p ∈ t.2.2.1, y.val.2 p.1 p.2 = t.2.2.2 p.1 p.2} ⊆ D n}
  let s0Ex := baire_step ℬ f hfin hunc O₀ F₀ x₀.val.2 b₀ ⟨hb₀U₀, hfb₀W₀⟩ hO₀_open hb₀S hO₀_const
    (D 0) (hD_open 0) (hD_dense 0) 0
  let nextStep (n : ℕ) (prev : StepTy n) : StepTy (n + 1) := by
    let ex := baire_step ℬ f hfin hunc (Metric.ball prev.val.1 prev.val.2.1) prev.val.2.2.1
      prev.val.2.2.2 prev.val.1 (Metric.mem_ball_self prev.property.1) Metric.isOpen_ball
      prev.property.2.2.1 prev.property.2.2.2.1
      (D (n + 1)) (hD_open (n + 1)) (hD_dense (n + 1)) (n + 1)
    let c := ex.choose
    let r := ex.choose_spec.choose
    let F' := ex.choose_spec.choose_spec.choose
    let v' := ex.choose_spec.choose_spec.choose_spec.choose
    have hsp := ex.choose_spec.choose_spec.choose_spec.choose_spec
    exact ⟨(c, r, F', v'), hsp.1, hsp.2.1, hsp.2.2.2.2.2.1, hsp.2.2.2.2.2.2.1,
      hsp.2.2.1.trans (Metric.ball_subset_closedBall.trans prev.property.2.2.2.2.1),
      prev.property.2.2.2.2.2.1.trans hsp.2.2.2.1,
      fun p hp ↦ (hsp.2.2.2.2.1 p (prev.property.2.2.2.2.2.1 hp)).trans
        (prev.property.2.2.2.2.2.2.1 p hp),
      hsp.2.2.2.2.2.2.2⟩
  let seq : ∀ n : ℕ, StepTy n := fun n ↦
    Nat.rec
      (let c := s0Ex.choose
       let r := s0Ex.choose_spec.choose
       let F' := s0Ex.choose_spec.choose_spec.choose
       let v' := s0Ex.choose_spec.choose_spec.choose_spec.choose
       have hsp := s0Ex.choose_spec.choose_spec.choose_spec.choose_spec
       ⟨(c, r, F', v'), hsp.1, hsp.2.1, hsp.2.2.2.2.2.1, hsp.2.2.2.2.2.2.1,
         hsp.2.2.1, hsp.2.2.2.1, hsp.2.2.2.2.1, hsp.2.2.2.2.2.2.2⟩)
      nextStep n
  have hnest : ∀ n, Metric.closedBall (seq (n + 1)).val.1 (seq (n + 1)).val.2.1 ⊆
      Metric.ball (seq n).val.1 (seq n).val.2.1 := fun n ↦ by
    dsimp only [seq, nextStep]
    exact (baire_step ℬ f hfin hunc (Metric.ball (seq n).val.1 (seq n).val.2.1) (seq n).val.2.2.1
      (seq n).val.2.2.2 (seq n).val.1 (Metric.mem_ball_self (seq n).property.1) Metric.isOpen_ball
      (seq n).property.2.2.1 (seq n).property.2.2.2.1 (D (n + 1)) (hD_open (n + 1))
      (hD_dense (n + 1)) (n + 1)).choose_spec.choose_spec.choose_spec.choose_spec.2.2.1
  have hF_mono : ∀ n, (seq n).val.2.2.1 ⊆ (seq (n + 1)).val.2.2.1 := fun n ↦ by
    dsimp only [seq, nextStep]
    exact (baire_step ℬ f hfin hunc (Metric.ball (seq n).val.1 (seq n).val.2.1) (seq n).val.2.2.1
      (seq n).val.2.2.2 (seq n).val.1 (Metric.mem_ball_self (seq n).property.1) Metric.isOpen_ball
      (seq n).property.2.2.1 (seq n).property.2.2.2.1 (D (n + 1)) (hD_open (n + 1))
      (hD_dense (n + 1)) (n + 1)).choose_spec.choose_spec.choose_spec.choose_spec.2.2.2.1
  have hv_agree : ∀ n, ∀ p ∈ (seq n).val.2.2.1,
      (seq (n + 1)).val.2.2.2 p.1 p.2 = (seq n).val.2.2.2 p.1 p.2 := fun n ↦ by
    dsimp only [seq, nextStep]
    exact (baire_step ℬ f hfin hunc (Metric.ball (seq n).val.1 (seq n).val.2.1) (seq n).val.2.2.1
      (seq n).val.2.2.2 (seq n).val.1 (Metric.mem_ball_self (seq n).property.1) Metric.isOpen_ball
      (seq n).property.2.2.1 (seq n).property.2.2.2.1 (D (n + 1)) (hD_open (n + 1))
      (hD_dense (n + 1)) (n + 1)).choose_spec.choose_spec.choose_spec.choose_spec.2.2.2.2.1
  have hnest_le : ∀ {m n}, m ≤ n →
      Metric.closedBall (seq n).val.1 (seq n).val.2.1 ⊆
        Metric.closedBall (seq m).val.1 (seq m).val.2.1 := by
    intro m n hmn
    induction hmn with
    | refl => exact Subset.rfl
    | @step n _ ih => exact ((hnest n).trans Metric.ball_subset_closedBall).trans ih
  have hF_le : ∀ {m n}, m ≤ n → (seq m).val.2.2.1 ⊆ (seq n).val.2.2.1 := by
    intro m n hmn
    induction hmn with
    | refl => exact Subset.rfl
    | @step n _ ih => exact ih.trans (hF_mono n)
  have hv_le : ∀ {m n}, m ≤ n → ∀ p ∈ (seq m).val.2.2.1,
      (seq n).val.2.2.2 p.1 p.2 = (seq m).val.2.2.2 p.1 p.2 := by
    intro m n hmn
    induction hmn with
    | refl => intro _ _; rfl
    | @step n hle ih => intro p hp; exact (hv_agree n p (hF_le hle hp)).trans (ih p hp)
  have hcauchy : CauchySeq (fun n ↦ (seq n).val.1) := by
    rw [Metric.cauchySeq_iff]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hε)
    refine ⟨N, fun m hm n hn ↦ ?_⟩
    have hm_mem : (seq m).val.1 ∈ Metric.closedBall (seq N).val.1 (seq N).val.2.1 :=
      hnest_le hm (Metric.mem_closedBall_self (seq m).property.1.le)
    have hn_mem : (seq n).val.1 ∈ Metric.closedBall (seq N).val.1 (seq N).val.2.1 :=
      hnest_le hn (Metric.mem_closedBall_self (seq n).property.1.le)
    calc dist (seq m).val.1 (seq n).val.1
        ≤ dist (seq m).val.1 (seq N).val.1 + dist (seq N).val.1 (seq n).val.1 := dist_triangle _ _ _
      _ ≤ (seq N).val.2.1 + (seq N).val.2.1 := by
          rw [dist_comm (seq N).val.1]
          exact add_le_add (Metric.mem_closedBall.mp hm_mem) (Metric.mem_closedBall.mp hn_mem)
      _ < 1 / ((N : ℝ) + 1) + 1 / ((N : ℝ) + 1) :=
          add_lt_add (seq N).property.2.1 (seq N).property.2.1
      _ < ε / 2 + ε / 2 := add_lt_add hN hN
      _ = ε := add_halves ε
  obtain ⟨b_inf, hb_lim⟩ := cauchySeq_tendsto_of_complete hcauchy
  have hb_in_cb : ∀ n, b_inf ∈ Metric.closedBall (seq n).val.1 (seq n).val.2.1 := fun n ↦
    Metric.isClosed_closedBall.mem_of_tendsto hb_lim
      (eventually_atTop.mpr ⟨n, fun m hm ↦
        hnest_le hm (Metric.mem_closedBall_self (seq m).property.1.le)⟩)
  have hb_in_ball : ∀ n, b_inf ∈ Metric.ball (seq n).val.1 (seq n).val.2.1 := fun n ↦
    hnest n (hb_in_cb (n + 1))
  let K (p : ℕ × Finset (OmegaOne × ℝ) × {U : Set B // IsOpen U ∧ b_inf ∈ U}) :
      Set (OmegaOne → BitBlock) :=
    {z | (∀ q ∈ (seq p.1).val.2.2.1, z q.1 q.2 = (seq p.1).val.2.2.2 q.1 q.2) ∧
      ∃ b ∈ p.2.2.val, f b ∉ splitSet ℬ p.2.1 ∧ ∀ q ∈ p.2.1, Φ ℬ f q.1 b q.2 = z q.1 q.2}
  have hK_closed : ∀ p, IsClosed (K p) := by
    intro ⟨n, F, U, hU, hbU⟩
    let Ftot : Finset (OmegaOne × ℝ) := (seq n).val.2.2.1 ∪ F
    let res : (OmegaOne → BitBlock) → (Ftot → Bool) := fun z q ↦ z q.val.1 q.val.2
    have hres_cont : Continuous res :=
      continuous_pi fun q ↦ continuous_coord q.val.1 q.val.2
    let S : Set (Ftot → Bool) :=
      {w | (∀ q (hq : q ∈ (seq n).val.2.2.1),
          w ⟨q, Finset.mem_union_left _ hq⟩ = (seq n).val.2.2.2 q.1 q.2) ∧
        ∃ b ∈ U, f b ∉ splitSet ℬ F ∧
          ∀ q (hq : q ∈ F), Φ ℬ f q.1 b q.2 = w ⟨q, Finset.mem_union_right _ hq⟩}
    have hKeq : K (n, F, ⟨U, hU, hbU⟩) = res ⁻¹' S := by
      ext z; simp only [Prod.forall, mem_ofPred_eq, preimage_ofPred_eq, K, res, S]
    rw [hKeq]
    exact (isClosed_discrete S).preimage hres_cont
  have hfip : ∀ s : Finset (ℕ × Finset (OmegaOne × ℝ) × {U : Set B // IsOpen U ∧ b_inf ∈ U}),
      (⋂ p ∈ s, K p).Nonempty := by
    intro s
    let N : ℕ := s.sup Prod.fst
    let F_all : Finset (OmegaOne × ℝ) := (seq N).val.2.2.1 ∪ s.biUnion (fun p ↦ p.2.1)
    let U_all : Set B := Metric.ball (seq N).val.1 (seq N).val.2.1 ∩ ⋂ p ∈ s, p.2.2.val
    have hU_open : IsOpen U_all :=
      Metric.isOpen_ball.inter ((Finset.finite_toSet s).isOpen_biInter fun p _ ↦ p.2.2.property.1)
    have hb_mem : b_inf ∈ U_all := ⟨hb_in_ball N, mem_iInter₂.mpr fun p _ ↦ p.2.2.property.2⟩
    have hS_cnt : (f ⁻¹' splitSet ℬ F_all).Countable := by
      have : f ⁻¹' splitSet ℬ F_all = ⋃ c ∈ splitSet ℬ F_all, f ⁻¹' {c} := by ext z; simp only [
          mem_preimage, biUnion_preimage_singleton]
      rw [this]
      exact (splitSet_countable ℬ F_all).biUnion fun c _ ↦ (hfin c).countable
    have hne : (U_all \ f ⁻¹' splitSet ℬ F_all).Nonempty := by
      by_contra hempty
      have hsub' : U_all ⊆ f ⁻¹' splitSet ℬ F_all := fun z hz ↦ by
        by_contra hn; exact hempty ⟨z, hz, hn⟩
      exact hunc U_all hU_open ⟨b_inf, hb_mem⟩ (hS_cnt.mono hsub')
    obtain ⟨b, hbU, hbS⟩ := hne
    refine ⟨fun α t ↦ Φ ℬ f α b t, mem_iInter₂.mpr fun p hp ↦ ?_⟩
    have hpN : p.1 ≤ N := Finset.le_sup (f := Prod.fst) hp
    have hbS_N : f b ∉ splitSet ℬ (seq N).val.2.2.1 :=
      fun h ↦ hbS (splitSet_mono ℬ Finset.subset_union_left h)
    have hbS_p : f b ∉ splitSet ℬ p.2.1 :=
      fun h ↦ hbS (splitSet_mono ℬ (Finset.subset_union_right.trans'
        (Finset.subset_biUnion_of_mem _ hp)) h)
    refine ⟨fun q hq ↦ ?_, b, mem_iInter₂.mp hbU.2 p hp, hbS_p, fun _ _ ↦ rfl⟩
    exact ((seq N).property.2.2.2.1 b hbU.1 hbS_N q (hF_le hpN hq)).trans (hv_le hpN q hq)
  obtain ⟨z_inf, hz_inf⟩ := nonempty_iInter_of_fip hK_closed hfip
  have hmemX : (b_inf, z_inf) ∈ carrier ℬ f := by
    intro F U hU hbU
    exact (mem_iInter.mp hz_inf (0, F, ⟨U, hU, hbU⟩)).2
  let y_inf : Space B ℬ f := ⟨(b_inf, z_inf), hmemX⟩
  refine ⟨y_inf, ?_, ?_⟩
  · exact hU₀V ⟨show proj ℬ f y_inf ∈ U₀ from ((seq 0).property.2.2.2.2.1 (hb_in_cb 0)).1,
      fun q hq ↦
        let hq0 := (seq 0).property.2.2.2.2.2.1 hq
        (mem_iInter.mp hz_inf (0, ∅, ⟨Set.univ, isOpen_univ, trivial⟩)).1 q hq0 |>.trans
          ((seq 0).property.2.2.2.2.2.2.1 q hq)⟩
  · exact mem_iInter.mpr fun n ↦ (seq n).property.2.2.2.2.2.2.2
      ⟨show proj ℬ f y_inf ∈ Metric.ball (seq n).val.1 (seq n).val.2.1 from hb_in_ball n,
        fun q hq ↦ (mem_iInter.mp hz_inf (n, ∅, ⟨Set.univ, isOpen_univ, trivial⟩)).1 q hq⟩

end Construction

end TopologyByExample.SplitIter
