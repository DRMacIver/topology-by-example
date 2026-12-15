/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Rat
public import Mathlib.Topology.Instances.Rat
public import TopologyByExample.Theorems.BernsteinRecursion
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A rigid linearly ordered space that is not countable dense homogeneous (TBE-OP-8986)

We build a set `B` of reals containing the rationals such that, with the order topology (which is
the subspace topology, `B` being dense), the only autohomeomorphism of `B` is the identity.

An autohomeomorphism `h` of `B` is determined by its restriction `g : ℚ → ℝ` to the rationals,
and at each point `x ∈ B` the value `h x` is the limit of `g` at `x` along the rationals. There
are continuum many maps `ℚ → ℝ`; we list them in a recursion of length continuum, and at the stage
of a map `g` other than the inclusion we choose fresh points `x₁, x₂` to put into `B` and a fresh
point `y` to keep out of `B` so that no autohomeomorphism restricts to `g`:

* if `g` has no limit at some fresh `x`, put `x` into `B`;
* if `g` has a limit `v ≠ x` at a fresh `x` with `v` fresh, put `x` in and keep `v` out;
* if `g` has the same limit at two fresh points, put both in;
* otherwise all but fewer than continuum many fresh points `x` are limits of `g` at themselves.
  Near a rational `q` with `g q ≠ q`, continuity at `q` forces `g` close to `g q`, and a fresh
  point `x` close to `q` with limit `x` gives a contradiction, so no autohomeomorphism restricts
  to `g` at all.

Every inclusion-only restriction comes from the identity, so `B` is rigid. Then the rationals
and the rationals with one more point of `B` are countable dense sets that no autohomeomorphism
matches, so `B` is not countable dense homogeneous.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal
open TopologyByExample.BernsteinRecursion (Index cardinal_index cardinal_initial exists_outside)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8986

namespace RigidReal

/-- The map `g` has limit `v` at `x` along the rationals different from `x`. -/
def HasLim (g : ℚ → ℝ) (x v : ℝ) : Prop :=
  Tendsto g (comap ((↑) : ℚ → ℝ) (𝓝[≠] x)) (𝓝 v)

/-- Rationals accumulate at every real. -/
theorem neBot (x : ℝ) : NeBot (comap ((↑) : ℚ → ℝ) (𝓝[≠] x)) := by
  refine comap_neBot fun t ht ↦ ?_
  obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhdsWithin_iff.mp ht
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show x < x + ε by linarith)
  refine ⟨r, hsub ⟨?_, hr1.ne'⟩⟩
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  constructor <;> linarith

/-- Limits along the rationals are unique. -/
theorem HasLim.eq {g : ℚ → ℝ} {x v w : ℝ} (h₁ : HasLim g x v) (h₂ : HasLim g x w) : v = w := by
  have := neBot x
  exact tendsto_nhds_unique h₁ h₂

/-- At a point of `B`, an autohomeomorphism of `B` is the limit of its values at rationals. -/
theorem hasLim_of_homeomorph {B : Set ℝ} (hQ : ∀ r : ℚ, (r : ℝ) ∈ B) (h : B ≃ₜ B)
    {g : ℚ → ℝ} (hg : ∀ r : ℚ, (h ⟨r, hQ r⟩ : ℝ) = g r) {x : ℝ} (hx : x ∈ B) :
    HasLim g x (h ⟨x, hx⟩) := by
  have hι : Tendsto (fun r : ℚ ↦ (⟨r, hQ r⟩ : B)) (comap ((↑) : ℚ → ℝ) (𝓝[≠] x))
      (𝓝 ⟨x, hx⟩) := by
    rw [nhds_subtype, tendsto_comap_iff]
    exact tendsto_comap.mono_right nhdsWithin_le_nhds
  have ht := (continuous_subtypeVal.tendsto _).comp ((h.continuous.tendsto _).comp hι)
  have he : (Subtype.val ∘ h ∘ fun r : ℚ ↦ (⟨r, hQ r⟩ : B)) = g := funext hg
  rw [he] at ht
  exact ht

/-- Putting `x₁, x₂` into `B` and keeping `y` out rules out every autohomeomorphism of `B`
that restricts to `g` on the rationals. -/
def Kills (g : ℚ → ℝ) (x₁ x₂ y : ℝ) : Prop :=
  ∀ B : Set ℝ, ∀ hQ : ∀ r : ℚ, (r : ℝ) ∈ B, x₁ ∈ B → x₂ ∈ B → y ∉ B →
    ∀ h : B ≃ₜ B, (∀ r : ℚ, (h ⟨r, hQ r⟩ : ℝ) = g r) → False

/-- Adding a point keeps a set of reals smaller than the continuum. -/
theorem small_insert {S : Set ℝ} (hS : #S < 𝔠) (a : ℝ) : #(insert a S : Set ℝ) < 𝔠 :=
  mk_insert_le.trans_lt (add_one_lt_of_lt aleph0_lt_continuum.le hS)

/-- There is a real outside any set smaller than the continuum. -/
theorem exists_notMem {S : Set ℝ} (hS : #S < 𝔠) : ∃ x, x ∉ S := by
  obtain ⟨x, -, hx⟩ := exists_outside mk_univ_real hS
  exact ⟨x, hx⟩

/-- Fresh distinct points completing a given fresh point. -/
theorem exists_two {S : Set ℝ} (hS : #S < 𝔠) (a : ℝ) :
    ∃ b c : ℝ, b ∉ S ∧ c ∉ S ∧ b ≠ a ∧ c ≠ a ∧ b ≠ c := by
  obtain ⟨b, hb⟩ := exists_notMem (small_insert hS a)
  obtain ⟨c, hc⟩ := exists_notMem (small_insert (small_insert hS a) b)
  simp only [mem_insert_iff, not_or] at hb hc
  exact ⟨b, c, hb.2, hc.2.2, hb.1, hc.2.1, Ne.symm hc.1⟩

/-- The good choices at one stage. -/
def Good (S : Set ℝ) (g : ℚ → ℝ) (t : ℝ × ℝ × ℝ) : Prop :=
  t.1 ∉ S ∧ t.2.1 ∉ S ∧ t.2.2 ∉ S ∧ t.1 ≠ t.2.1 ∧ t.1 ≠ t.2.2 ∧ t.2.1 ≠ t.2.2 ∧
    ((∀ r : ℚ, g r = r) ∨ Kills g t.1 t.2.1 t.2.2)

/-- In the last case no autohomeomorphism restricts to `g` at all. -/
theorem no_ext {g : ℚ → ℝ} {q : ℚ} (hq : g q ≠ q) {S : Set ℝ} (hS : #S < 𝔠)
    (hA : ∀ x ∉ S, ∃ v, HasLim g x v)
    (hB : ∀ x ∉ S, ∀ v, HasLim g x v → v ∉ S → v = x)
    (hC : ∀ x₁ ∉ S, ∀ x₂ ∉ S, ∀ v, HasLim g x₁ v → HasLim g x₂ v → x₁ = x₂)
    {B : Set ℝ} (hQ : ∀ r : ℚ, (r : ℝ) ∈ B) (h : B ≃ₜ B)
    (hg : ∀ r : ℚ, (h ⟨r, hQ r⟩ : ℝ) = g r) : False := by
  classical
  let M : Set ℝ := {x | x ∉ S ∧ ¬ HasLim g x x}
  have hM : #M ≤ #S := by
    choose v hv using hA
    refine mk_le_of_injective (f := fun x : M ↦ (⟨v x x.property.1, ?_⟩ : S)) ?_
    · by_contra hn
      have he := hB x x.property.1 _ (hv x x.property.1) hn
      have hx := hv x x.property.1
      rw [he] at hx
      exact x.property.2 hx
    · intro a b hab
      have hab' : v a a.property.1 = v b b.property.1 := congrArg Subtype.val hab
      have hb := hv b b.property.1
      rw [← hab'] at hb
      exact Subtype.ext (hC a a.property.1 b b.property.1 _ (hv a a.property.1) hb)
  have hlim : HasLim g q (g q) := by
    have := hasLim_of_homeomorph hQ h hg (hQ q)
    rwa [hg q] at this
  set ε := dist (g q) q / 3 with hεdef
  have hε : 0 < ε := by have := dist_pos.mpr hq; positivity
  have hev := Metric.tendsto_nhds.mp hlim ε hε
  rw [eventually_comap] at hev
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhdsWithin_iff.mp hev
  set η := min δ ε with hηdef
  have hη : 0 < η := lt_min hδ hε
  have hsmall : #(S ∪ M : Set ℝ) < 𝔠 :=
    (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_continuum.le hS (hM.trans_lt hS))
  obtain ⟨x, hxI, hxSM⟩ := exists_outside (mk_Ioo_real (show (q : ℝ) < q + η by linarith))
    hsmall
  simp only [mem_union, not_or, M, mem_ofPred_eq, not_and, not_not] at hxSM
  have hxx : HasLim g x x := hxSM.2 hxSM.1
  have hnear : ∀ᶠ r in comap ((↑) : ℚ → ℝ) (𝓝[≠] x), dist (g r) (g q) ≤ ε := by
    have hI : Ioo (q : ℝ) (q + η) ∈ 𝓝[≠] x := mem_nhdsWithin_of_mem_nhds (isOpen_Ioo.mem_nhds hxI)
    filter_upwards [preimage_mem_comap hI] with r hr
    refine (hball ⟨?_, ?_⟩ r rfl).le
    · rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      have := min_le_left δ ε
      constructor <;> linarith [hr.1, hr.2]
    · exact hr.1.ne'
  have := neBot x
  have hxq : dist x (g q) ≤ ε := le_of_tendsto (hxx.dist tendsto_const_nhds) hnear
  have hdx : dist x q < η := by
    rw [Real.dist_eq, abs_lt]
    constructor <;> linarith [hxI.1, hxI.2]
  have htri := dist_triangle (g q) x q
  rw [dist_comm (g q) x] at htri
  have := min_le_right δ ε
  have hpos := dist_pos.mpr hq
  linarith

/-- Every stage has a good choice. -/
theorem exists_good (g : ℚ → ℝ) {S : Set ℝ} (hS : #S < 𝔠) : ∃ t, Good S g t := by
  classical
  by_cases hid : ∀ r : ℚ, g r = r
  · obtain ⟨a, ha⟩ := exists_notMem hS
    obtain ⟨b, c, hb, hc, hba, hca, hbc⟩ := exists_two hS a
    exact ⟨(a, b, c), ha, hb, hc, Ne.symm hba, Ne.symm hca, hbc, Or.inl hid⟩
  push Not at hid
  obtain ⟨q, hq⟩ := hid
  by_cases hA : ∃ x ∉ S, ∀ v, ¬ HasLim g x v
  · obtain ⟨x, hxS, hx⟩ := hA
    obtain ⟨b, c, hb, hc, hba, hca, hbc⟩ := exists_two hS x
    refine ⟨(x, b, c), hxS, hb, hc, Ne.symm hba, Ne.symm hca, hbc, Or.inr ?_⟩
    intro B hQ hxB _ _ h hg
    exact hx _ (hasLim_of_homeomorph hQ h hg hxB)
  push Not at hA
  by_cases hB : ∃ x ∉ S, ∃ v, HasLim g x v ∧ v ∉ S ∧ v ≠ x
  · obtain ⟨x, hxS, v, hv, hvS, hvx⟩ := hB
    obtain ⟨b, hb⟩ := exists_notMem (small_insert (small_insert hS x) v)
    simp only [mem_insert_iff, not_or] at hb
    refine ⟨(x, b, v), hxS, hb.2.2, hvS, Ne.symm hb.2.1, Ne.symm hvx, hb.1, Or.inr ?_⟩
    intro B hQ hxB _ hvB h hg
    have he := (hasLim_of_homeomorph hQ h hg hxB).eq hv
    exact hvB (he ▸ (h ⟨x, hxB⟩).property)
  push Not at hB
  by_cases hC : ∃ x₁ ∉ S, ∃ x₂ ∉ S, x₁ ≠ x₂ ∧ ∃ v, HasLim g x₁ v ∧ HasLim g x₂ v
  · obtain ⟨x₁, h₁, x₂, h₂, h12, v, hv₁, hv₂⟩ := hC
    obtain ⟨c, hc⟩ := exists_notMem (small_insert (small_insert hS x₁) x₂)
    simp only [mem_insert_iff, not_or] at hc
    refine ⟨(x₁, x₂, c), h₁, h₂, hc.2.2, h12, Ne.symm hc.2.1, Ne.symm hc.1, Or.inr ?_⟩
    intro B hQ hx₁ hx₂ _ h hg
    have e₁ := (hasLim_of_homeomorph hQ h hg hx₁).eq hv₁
    have e₂ := (hasLim_of_homeomorph hQ h hg hx₂).eq hv₂
    exact h12 (congrArg Subtype.val (h.injective (Subtype.ext (e₁.trans e₂.symm))))
  push Not at hC
  obtain ⟨a, ha⟩ := exists_notMem hS
  obtain ⟨b, c, hb, hc, hba, hca, hbc⟩ := exists_two hS a
  refine ⟨(a, b, c), ha, hb, hc, Ne.symm hba, Ne.symm hca, hbc, Or.inr ?_⟩
  intro B hQ _ _ _ h hg
  refine no_ext hq hS hA (fun x hx v hv hvS ↦ ?_) (fun x₁ h₁ x₂ h₂ v hv₁ hv₂ ↦ ?_) hQ h hg
  · exact hB x hx v hv hvS
  · by_contra hne
    exact hC x₁ h₁ x₂ h₂ hne v hv₁ hv₂

/-- There are continuum many maps from the rationals to the reals. -/
theorem mk_rat_arrow : #(ℚ → ℝ) = 𝔠 := by
  rw [← power_def, mk_real, Cardinal.mkRat, continuum_power_aleph0]

/-- An enumeration of the maps from the rationals to the reals by the stages. -/
def enum : Index ≃ (ℚ → ℝ) := Classical.choice (Cardinal.eq.mp (cardinal_index.trans
  mk_rat_arrow.symm))

/-- The points already used before a stage, together with the rationals. -/
def used (a : Index) (old : ∀ b, b < a → ℝ × ℝ × ℝ) : Set ℝ :=
  range ((↑) : ℚ → ℝ) ∪ range (fun b : Iio a ↦ (old b b.property).1) ∪
    range (fun b : Iio a ↦ (old b b.property).2.1) ∪ range (fun b : Iio a ↦ (old b b.property).2.2)

/-- Fewer than continuum many points are used before each stage. -/
theorem mk_used (a : Index) (old : ∀ b, b < a → ℝ × ℝ × ℝ) : #(used a old) < 𝔠 := by
  have hr : #(range ((↑) : ℚ → ℝ)) < 𝔠 :=
    mk_range_le.trans_lt (by rw [Cardinal.mkRat]; exact aleph0_lt_continuum)
  have hi := cardinal_initial a
  have hc := aleph0_lt_continuum.le
  exact (mk_union_le _ _).trans_lt (add_lt_of_lt hc ((mk_union_le _ _).trans_lt
    (add_lt_of_lt hc ((mk_union_le _ _).trans_lt (add_lt_of_lt hc hr
      (mk_range_le.trans_lt hi))) (mk_range_le.trans_lt hi))) (mk_range_le.trans_lt hi))

/-- The triples chosen by the recursion. -/
def triples : Index → ℝ × ℝ × ℝ :=
  wellFounded_lt.fix fun a old ↦ (exists_good (enum a) (mk_used a old)).choose

/-- Each chosen triple is good for the points used before it. -/
theorem triples_spec (a : Index) :
    Good (used a fun b _ ↦ triples b) (enum a) (triples a) := by
  rw [triples, WellFounded.fix_eq]
  exact (exists_good (enum a) (mk_used a fun b _ ↦ triples b)).choose_spec

/-- Earlier chosen points are used before later stages. -/
theorem mem_used {a b : Index} (h : b < a) :
    (triples b).1 ∈ used a (fun c _ ↦ triples c) ∧
      (triples b).2.1 ∈ used a (fun c _ ↦ triples c) ∧
      (triples b).2.2 ∈ used a (fun c _ ↦ triples c) :=
  ⟨Or.inl (Or.inl (Or.inr ⟨⟨b, h⟩, rfl⟩)), Or.inl (Or.inr ⟨⟨b, h⟩, rfl⟩), Or.inr ⟨⟨b, h⟩, rfl⟩⟩

/-- The rationals are used before every stage. -/
theorem rat_mem_used (a : Index) (r : ℚ) : (r : ℝ) ∈ used a (fun c _ ↦ triples c) :=
  Or.inl (Or.inl (Or.inl ⟨r, rfl⟩))

/-- The rigid set of reals. -/
def B : Set ℝ :=
  range ((↑) : ℚ → ℝ) ∪ range (fun a ↦ (triples a).1) ∪ range (fun a ↦ (triples a).2.1)

/-- The rationals lie in `B`. -/
theorem rat_mem (r : ℚ) : (r : ℝ) ∈ B := Or.inl (Or.inl ⟨r, rfl⟩)

/-- The first chosen points lie in `B`. -/
theorem fst_mem (a : Index) : (triples a).1 ∈ B := Or.inl (Or.inr ⟨a, rfl⟩)

/-- The second chosen points lie in `B`. -/
theorem snd_mem (a : Index) : (triples a).2.1 ∈ B := Or.inr ⟨a, rfl⟩

/-- The excluded points stay out of `B`. -/
theorem thd_notMem (a : Index) : (triples a).2.2 ∉ B := by
  have hs := triples_spec a
  rintro ((⟨r, hr⟩ | ⟨b, hb⟩) | ⟨b, hb⟩)
  · exact hs.2.2.1 (hr ▸ rat_mem_used a r)
  · have hb' : (triples b).1 = (triples a).2.2 := hb
    rcases lt_trichotomy b a with h | rfl | h
    · exact hs.2.2.1 (hb' ▸ (mem_used h).1)
    · exact hs.2.2.2.2.1 hb'
    · exact (triples_spec b).1 (hb' ▸ (mem_used h).2.2)
  · have hb' : (triples b).2.1 = (triples a).2.2 := hb
    rcases lt_trichotomy b a with h | rfl | h
    · exact hs.2.2.1 (hb' ▸ (mem_used h).2.1)
    · exact hs.2.2.2.2.2.1 hb'
    · exact (triples_spec b).2.1 (hb' ▸ (mem_used h).2.2)

/-- The rationals, as points of `B`. -/
def rat (r : ℚ) : B := ⟨r, rat_mem r⟩

/-- The rationals are dense in `B`. -/
theorem dense_range_rat : Dense (range rat) := by
  refine dense_iff_inter_open.mpr fun U hU ⟨z, hz⟩ ↦ ?_
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hW z hz
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show (z : ℝ) < z + ε by linarith)
  refine ⟨rat r, hball ?_, r, rfl⟩
  change (r : ℝ) ∈ Metric.ball (z : ℝ) ε
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  constructor <;> linarith

/-- `B` carries the order topology. -/
theorem orderTopology : OrderTopology B := by
  refine ⟨le_antisymm ?_ ?_⟩
  · change _ ≤ TopologicalSpace.generateFrom _
    rw [TopologicalSpace.le_generateFrom_iff_subset_isOpen]
    rintro _ ⟨a, rfl | rfl⟩
    · exact isOpen_Ioi.preimage continuous_subtypeVal
    · exact isOpen_Iio.preimage continuous_subtypeVal
  · let tOrd : TopologicalSpace B :=
      TopologicalSpace.generateFrom {s : Set B | ∃ a, s = Ioi a ∨ s = Iio a}
    intro U hUo
    change IsOpen[tOrd] U
    rw [@isOpen_iff_forall_mem_open B tOrd]
    intro x hxU
    obtain ⟨W, hWo, hWU⟩ := isOpen_induced_iff.mp hUo
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (hWo.mem_nhds (by
      have : x ∈ Subtype.val ⁻¹' W := hWU.symm ▸ hxU
      exact this))
    obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn (show (x : ℝ) - ε < x by linarith)
    obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn (show (x : ℝ) < x + ε by linarith)
    refine ⟨Ioi (rat a) ∩ Iio (rat b), fun y ⟨hya, hyb⟩ ↦ ?_,
      @IsOpen.inter B tOrd _ _
        (TopologicalSpace.isOpen_generateFrom_of_mem ⟨rat a, Or.inl rfl⟩)
        (TopologicalSpace.isOpen_generateFrom_of_mem ⟨rat b, Or.inr rfl⟩),
      ⟨ha2, hb1⟩⟩
    have hyW : y ∈ Subtype.val ⁻¹' W := hball (by
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      have h1 : (a : ℝ) < y := hya
      have h2 : (y : ℝ) < b := hyb
      constructor <;> linarith)
    rwa [hWU] at hyW

/-- The only autohomeomorphism of `B` is the identity. -/
theorem rigidSpace : RigidSpace B := by
  refine ⟨fun h ↦ ?_⟩
  let g : ℚ → ℝ := fun r ↦ (h (rat r) : ℝ)
  have hs := (triples_spec (enum.symm g)).2.2.2.2.2.2
  rw [Equiv.apply_symm_apply] at hs
  rcases hs with hid | hk
  · have he : (h : B → B) = id := Continuous.ext_on dense_range_rat h.continuous continuous_id
      (by rintro _ ⟨r, rfl⟩; exact Subtype.ext (hid r))
    exact Homeomorph.ext fun z ↦ congrFun he z
  · exact (hk B rat_mem (fst_mem _) (snd_mem _) (thd_notMem _) h fun _ ↦ rfl).elim

/-- `B` is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace : ¬ CountableDenseHomogeneousSpace B := by
  intro hcdh
  let a : Index := enum.symm fun _ ↦ 0
  let p : B := ⟨(triples a).1, fst_mem a⟩
  have hd₁ := dense_range_rat
  obtain ⟨h, hh⟩ := hcdh.out (range rat) (insert p (range rat)) (countable_range _) hd₁
    ((countable_range _).insert p) (hd₁.mono (subset_insert _ _))
  rw [rigidSpace.out h] at hh
  have hp : p ∈ range rat := by
    have : p ∈ (Homeomorph.refl B) '' range rat := hh ▸ mem_insert p _
    simpa using this
  obtain ⟨r, hr⟩ := hp
  have hr' : (r : ℝ) = (triples a).1 := congrArg Subtype.val hr
  exact (triples_spec a).1 (hr' ▸ rat_mem_used a r)

end RigidReal

/-- TBE-OP-8986 has a positive answer: a dense set of reals built by recursion is a rigid
linearly ordered space that is not countable dense homogeneous. -/
theorem curated100Frontier8986 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8986 :=
  ⟨RigidReal.B, inferInstance,
    ⟨inferInstance, RigidReal.orderTopology⟩,
    RigidReal.rigidSpace,
    RigidReal.not_countableDenseHomogeneousSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8986
