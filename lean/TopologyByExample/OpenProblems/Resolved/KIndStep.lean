/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.KCut
public import TopologyByExample.OpenProblems.Resolved.JoinRaise
public import TopologyByExample.OpenProblems.Resolved.Resolution
import TopologyByExample.OpenProblems.Resolved.Thresholds
import TopologyByExample.OpenProblems.Resolved.PeanoHull
import TopologyByExample.OpenProblems.Resolved.Oscillation
import TopologyByExample.OpenProblems.Resolved.ResolutionDim
import TopologyByExample.OpenProblems.Resolved.ResolutionExtensor
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Instances.Irrational
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Tactic

/-!
# Raising the inductive dimension modulo a complex

Let `X` be a compact metrizable space with a finite system of closed sets whose nerve is in `K`,
for which there is no open covering system of neighbourhoods with nerve in `K`. Let `Y` be a
compact space. We embed `X` in a continuous image `B` of the interval, and replace points of the
product of `B` and the interval by copies of `Y`, at most one on each irrational level and none on
the rational levels. The points are chosen such that every closed set whose projection meets all
levels, and which misses one fixed vertical line, contains one of the copies. A system of open
neighbourhoods does not cover a rational level, so the rest contains a copy of `Y`. So the
inductive dimension modulo `K` is raised.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace unitInterval
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ComplexInd

open QagtPartQ1 ClosedUnions Resolution JoinRaise

/-- The irrational numbers of the interval enumerate the closed subsets of a separable metrizable
space. -/
theorem exists_enumeration (B : Type) [TopologicalSpace B] [SecondCountableTopology B] :
    ∃ φ : I → Set B, ∀ C : Set B, IsClosed C → ∃ t : I, Irrational t ∧ φ t = C := by
  classical
  have h1 : #{C : Set B // IsClosed C} ≤ 𝔠 := by
    let b := countableBasis B
    have hb : IsTopologicalBasis b := isBasis_countableBasis B
    let f : {C : Set B // IsClosed C} → Set b := fun C ↦ {U | Disjoint U.val C.val}
    have hf : Function.Injective f := by
      intro C D h
      have key : ∀ C D : {C : Set B // IsClosed C}, f C = f D → C.val ⊆ D.val := by
        intro C D h x hx
        by_contra hxD
        obtain ⟨U, hU, hxU, hUD⟩ := hb.exists_subset_of_mem_open (mem_compl hxD)
          D.property.isOpen_compl
        have h2 : (⟨U, hU⟩ : b) ∈ f D := disjoint_left.2 fun y hy hy' ↦ hUD hy hy'
        rw [← h] at h2
        exact disjoint_left.1 h2 hxU hx
      exact Subtype.ext ((key C D h).antisymm (key D C h.symm))
    refine (Cardinal.mk_le_of_injective hf).trans ?_
    rw [Cardinal.mk_set, ← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left two_ne_zero
      (Cardinal.le_aleph0_iff_set_countable.2 (countable_countableBasis B))
  have h2 : #{t : I | Irrational (t : ℝ)} = 𝔠 := by
    have hc : {t : I | ¬ Irrational (t : ℝ)}.Countable := by
      have h3 : {t : I | ¬ Irrational (t : ℝ)} = Subtype.val ⁻¹' range ((↑) : ℚ → ℝ) := by
        ext t
        simp [Irrational]
      rw [h3]
      exact (countable_range _).preimage Subtype.val_injective
    have h4 : {t : I | Irrational (t : ℝ)} = {t : I | ¬ Irrational (t : ℝ)}ᶜ := by
      ext t
      simp
    have : Infinite I := Cardinal.infinite_iff.2 (by
      rw [Cardinal.mk_unitInterval]
      exact Cardinal.aleph0_le_continuum)
    rw [h4, Cardinal.mk_compl_of_infinite, Cardinal.mk_unitInterval]
    rw [Cardinal.mk_unitInterval]
    exact (Cardinal.le_aleph0_iff_set_countable.2 hc).trans_lt Cardinal.aleph0_lt_continuum
  obtain ⟨g⟩ := h1.trans h2.ge
  refine ⟨fun t ↦ if h : ∃ C, (g C).val = t then h.choose.val else ∅, fun C hC ↦
    ⟨(g ⟨C, hC⟩).val, (g ⟨C, hC⟩).property, ?_⟩⟩
  have h : ∃ D, (g D).val = (g ⟨C, hC⟩).val := ⟨_, rfl⟩
  have h5 : h.choose = ⟨C, hC⟩ := g.injective (Subtype.ext h.choose_spec)
  exact (dite_eq_left h).trans (congrArg Subtype.val h5)

/-- A closed subset of a product with the interval which meets all levels contains a sequence which
converges to a point of a given level and misses this level. -/
theorem exists_sequence {B : Type} [TopologicalSpace B] [CompactSpace B] [MetrizableSpace B]
    {C : Set (B × I)} (hC : IsClosed C) (hCI : ∀ s, ∃ b, (b, s) ∈ C) (t : I) :
    ∃ (x : B × I) (c : ℕ → B × I), x ∈ C ∧ x.2 = t ∧ Tendsto c atTop (𝓝 x) ∧ (∀ i, c i ∈ C) ∧
      ∀ i, c i ≠ x := by
  let _ := metrizableSpaceMetric B
  choose b hb using hCI
  obtain ⟨s, hs, hst⟩ : ∃ s : ℕ → I, (∀ i, s i ≠ t) ∧ Tendsto s atTop (𝓝 t) := by
    have h1 : t ∈ closure ({t}ᶜ : Set I) := by
      rw [dense_compl_singleton t |>.closure_eq]
      exact mem_univ t
    obtain ⟨s, hs, hst⟩ := mem_closure_iff_seq_limit.1 h1
    exact ⟨s, hs, hst⟩
  obtain ⟨a, -, n, hn, ha⟩ := isCompact_univ.tendsto_subseq (x := fun i ↦ b (s i))
    fun _ ↦ mem_univ _
  have hc : Tendsto (fun i ↦ (b (s (n i)), s (n i))) atTop (𝓝 (a, t)) :=
    ha.prodMk_nhds (hst.comp hn.tendsto_atTop)
  exact ⟨(a, t), _, hC.mem_of_tendsto hc (Eventually.of_forall fun i ↦ hb _), rfl, hc,
    fun i ↦ hb _, fun i h ↦ hs (n i) (congrArg Prod.snd h)⟩

variable {m : ℕ}

/-- The spaces constructed in finitely many steps. -/
structure Tower (K : Set (Finset (Fin m))) (L : Type) [TopologicalSpace L] (j : ℕ) (Y : Type)
    [TopologicalSpace Y] : Prop where
  compact : CompactSpace Y
  t2 : T2Space Y
  dense : ∃ d : ℕ → Y, DenseRange d ∧ ∀ i j, Joined (d i) (d j)
  extensor : IsAbsExtensor Y L
  finite : ∃ N, Cut N (univ : Set Y)
  large : ¬ KCut K j (univ : Set Y)

/-- The data of the construction: a compact space `X` with a system of closed sets in a continuous
image `B` of the interval, points `x t` of irrational levels, and maps which oscillate near these
points. -/
structure Data (X B Y T : Type) [TopologicalSpace X] [TopologicalSpace B] [TopologicalSpace Y] where
  /-- The embedding of the given space. -/
  e : X → B
  /-- The surjection of the interval. -/
  p : I → B
  /-- The distinguished point. -/
  o : X
  /-- The points which are replaced. -/
  x : T → B × I
  /-- The maps to the replacing space. -/
  h : T → B × I → Y
  continuous_e : IsClosedEmbedding e
  continuous_p : Continuous p
  surjective_p : Function.Surjective p
  injective_x : Function.Injective x
  irrational : ∀ t, Irrational (x t).2
  ne_o : ∀ t, (x t).1 ≠ e o
  continuousOn_h : ∀ t, ContinuousOn (h t) {x t}ᶜ
  /-- The sequences converging to the replaced points. -/
  c : T → ℕ → B × I
  tendsto_c : ∀ t, Tendsto (c t) atTop (𝓝 (x t))
  c_ne : ∀ t i, c t i ≠ x t
  oscillation : ∀ t y, ∀ V ∈ 𝓝 y, ∃ᶠ i in atTop, h t (c t i) ∈ V
  force : ∀ C : Set (B × I), IsClosed C → (∀ s, ∃ b, (b, s) ∈ C) → (∀ s, (e o, s) ∉ C) →
    ∃ t, ∀ i, c t i ∈ C

theorem exists_data {X B Y : Type} [TopologicalSpace X] [TopologicalSpace B] [CompactSpace B]
    [MetrizableSpace B] [TopologicalSpace Y] {e : X → B} {p : I → B} (he : IsClosedEmbedding e)
    (hp : Continuous p) (hps : Function.Surjective p) (o : X) {d : ℕ → Y} (hd : DenseRange d)
    (hdj : ∀ i j, Joined (d i) (d j)) :
    ∃ (T : Type) (D : Data X B Y T), D.e = e ∧ D.o = o := by
  obtain ⟨φ, hφ⟩ := exists_enumeration (B × I)
  let T : Type := {t : I // Irrational (t : ℝ) ∧ IsClosed (φ t) ∧ (∀ s, ∃ b, (b, s) ∈ φ t) ∧
    ∀ s, (e o, s) ∉ φ t}
  choose x c h1 h2 h3 h4 h5 using fun t : T ↦
    exists_sequence t.property.2.1 t.property.2.2.1 t.val
  choose h h6 h7 using fun t : T ↦
    exists_oscillating hd hdj (h3 t) (h5 t)
  refine ⟨T, ⟨e, p, o, x, h, he, hp, hps, fun s t hst ↦ ?_, fun t ↦ ?_, fun t ht ↦ ?_, h6, c, h3,
    h5, h7, fun C hC hCI hCo ↦ ?_⟩, rfl, rfl⟩
  · exact Subtype.ext ((h2 s).symm.trans ((congrArg Prod.snd hst).trans (h2 t)))
  · rw [h2 t]
    exact t.property.1
  · have h8 : (e o, (x t).2) = x t := Prod.ext ht.symm rfl
    exact t.property.2.2.2 (x t).2 (h8 ▸ h1 t)
  · obtain ⟨t, ht, rfl⟩ := hφ C hC
    exact ⟨⟨t, ht, hC, hCI, hCo⟩, h4 ⟨t, ht, hC, hCI, hCo⟩⟩

namespace Data

variable {X B Y T : Type} [TopologicalSpace X] [TopologicalSpace B] [TopologicalSpace Y]
  (D : Data X B Y T)

/-- The points of the rational levels and of the distinguished line. -/
def clean : Set (B × I) := {q | ¬ Irrational (q.2 : ℝ) ∨ q.1 = D.e D.o}

theorem continuousOn_sec : ContinuousOn (sec D.x D.h) D.clean :=
  Resolution.continuousOn_sec fun t ↦ (D.continuousOn_h t).mono fun q hq hqt ↦ by
    obtain rfl : q = D.x t := hqt
    exact hq.elim (fun h ↦ h (D.irrational t)) (D.ne_o t)

theorem dense_rational : Dense {s : I | ¬ Irrational (s : ℝ)} := by
  intro s
  rw [mem_closure_iff_nhds]
  intro V hV
  obtain ⟨ε, hε, hεV⟩ := Metric.mem_nhds_iff.1 hV
  obtain ⟨q, hq0, hq1, hqs⟩ : ∃ q : ℚ, (0 : ℝ) ≤ q ∧ (q : ℝ) ≤ 1 ∧ |(q : ℝ) - s| < ε := by
    rcases lt_or_ge (s : ℝ) 1 with h | h
    · obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (lt_min h (lt_add_of_pos_right (s : ℝ) hε))
      have h1 := hq'.trans_le (min_le_left _ _)
      have h2 := hq'.trans_le (min_le_right _ _)
      exact ⟨q, s.property.1.trans hq.le, h1.le, by rw [abs_lt]; constructor <;> linarith⟩
    · refine ⟨1, by norm_num, by norm_num, ?_⟩
      have : (s : ℝ) = 1 := le_antisymm s.property.2 h
      simpa [this] using hε
  exact ⟨⟨q, hq0, hq1⟩, hεV hqs, fun h ↦ h ⟨q, rfl⟩⟩

theorem joined_clean {u u' s s' : I} (hs : ¬ Irrational (s : ℝ)) (hs' : ¬ Irrational (s' : ℝ)) :
    Joined (sec D.x D.h (D.p u, s)) (sec D.x D.h (D.p u', s')) := by
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.1
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, by simp⟩)
  obtain ⟨u₀, hu₀⟩ := D.surjective_p (D.e D.o)
  have h1 : ∀ (u u' s : I), ¬ Irrational (s : ℝ) →
      Joined (sec D.x D.h (D.p u, s)) (sec D.x D.h (D.p u', s)) := by
    intro u u' s hs
    obtain ⟨γ⟩ := PathConnectedSpace.joined u u'
    have h2 : Continuous fun t ↦ sec D.x D.h (D.p (γ t), s) := D.continuousOn_sec.comp_continuous
      ((D.continuous_p.comp γ.continuous).prodMk continuous_const) fun t ↦ Or.inl hs
    exact ⟨⟨⟨_, h2⟩, by simp, by simp⟩⟩
  have h3 : Joined (sec D.x D.h (D.p u₀, s)) (sec D.x D.h (D.p u₀, s')) := by
    obtain ⟨γ⟩ := PathConnectedSpace.joined s s'
    have h2 : Continuous fun t ↦ sec D.x D.h (D.p u₀, γ t) := D.continuousOn_sec.comp_continuous
      (continuous_const.prodMk γ.continuous) fun t ↦ Or.inr hu₀
    exact ⟨⟨⟨_, h2⟩, by simp, by simp⟩⟩
  exact ((h1 u u₀ s hs).trans h3).trans (h1 u₀ u' s' hs')

variable [CompactSpace B] [MetrizableSpace B] [CompactSpace Y] [T2Space Y]

/-- Closed sets which contain a whole fibre. -/
theorem fib_mem {S : Set (Res D.x D.h)} (hS : IsClosed S) (t : T) (hc : ∀ i, D.c t i ∈ proj '' S)
    (y : Y) : fib D.x D.h t y ∈ S :=
  Resolution.fib_mem D.injective_x D.continuousOn_h hS (D.tendsto_c t) (D.c_ne t) hc
    (D.oscillation t y)

/-- The rational levels are dense. -/
theorem dense_clean : Dense (sec D.x D.h '' {q | ¬ Irrational (q.2 : ℝ)}) := by
  have := compactSpace D.continuousOn_h
  let S := closure (sec D.x D.h '' {q | ¬ Irrational (q.2 : ℝ)})
  have hS : IsClosed S := isClosed_closure
  have hB : ∀ b, b ∈ proj '' S := by
    have h1 : IsClosed (proj '' S) := (hS.isCompact.image continuous_proj).isClosed
    have h2 : Dense {q : B × I | ¬ Irrational (q.2 : ℝ)} :=
      dense_rational.preimage isOpenMap_snd
    intro b
    refine h1.closure_subset_iff.2 (fun q hq ↦ ?_) (h2 b)
    exact ⟨_, subset_closure (mem_image_of_mem _ hq), rfl⟩
  intro z
  change z ∈ S
  by_cases hz : ∃ t, proj z = D.x t
  · obtain ⟨t, ht⟩ := hz
    rw [eq_fib D.injective_x ht]
    exact D.fib_mem hS t (fun i ↦ hB _) _
  · push Not at hz
    obtain ⟨z', hz', h1⟩ := hB (proj z)
    rw [eq_sec hz, ← h1, ← eq_sec fun t ↦ h1 ▸ hz t]
    exact hz'

/-- A dense sequence in one path component. -/
theorem exists_dense_sequence :
    ∃ d : ℕ → Res D.x D.h, DenseRange d ∧ ∀ i j, Joined (d i) (d j) := by
  let G : Type := {q : I × I // ¬ Irrational (q.2 : ℝ)}
  have : Nonempty G := ⟨⟨(0, 0), fun h ↦ h ⟨0, by simp⟩⟩⟩
  let g : G → Res D.x D.h := fun q ↦ sec D.x D.h (D.p q.val.1, q.val.2)
  have hg : Continuous g := D.continuousOn_sec.comp_continuous
    ((D.continuous_p.comp (continuous_fst.comp continuous_subtypeVal)).prodMk
      (continuous_snd.comp continuous_subtypeVal)) fun q ↦ Or.inl q.property
  have hgd : DenseRange g := by
    refine D.dense_clean.mono ?_
    rintro _ ⟨⟨b, s⟩, hs, rfl⟩
    obtain ⟨u, rfl⟩ := D.surjective_p b
    exact ⟨⟨(u, s), hs⟩, rfl⟩
  exact ⟨g ∘ denseSeq G, hgd.comp (denseRange_denseSeq G) hg,
    fun i j ↦ D.joined_clean (denseSeq G i).property (denseSeq G j).property⟩

/-- The inductive dimension modulo the complex is raised. -/
theorem not_kCut {K : Set (Finset (Fin m))} {F : Fin m → Set X}
    (hF : ∀ i, IsClosed (F i)) (hFK : ∀ s : Finset (Fin m), ∀ y, (∀ i ∈ s, y ∈ F i) → s ∈ K)
    (hK : ∅ ∈ K) (hno : ¬ ∃ U : Fin m → Set X, (∀ i, IsOpen (U i) ∧ F i ⊆ U i) ∧
      (∀ s : Finset (Fin m), ∀ y, (∀ i ∈ s, y ∈ U i) → s ∈ K) ∧ ⋃ i, U i = univ)
    (ho : ∃ i, D.o ∈ F i) {j : ℕ} (hY : ¬ KCut K j (univ : Set Y)) :
    ¬ KCut K (j + 1) (univ : Set (Res D.x D.h)) := by
  have := compactSpace D.continuousOn_h
  intro hZ
  let G : Fin m → Set (Res D.x D.h) := fun i ↦ (fun z ↦ (proj z).1) ⁻¹' (D.e '' F i)
  have hG : ∀ i, IsClosed (G i) := fun i ↦ (D.continuous_e.isClosedMap _ (hF i)).preimage
    (continuous_fst.comp continuous_proj)
  obtain ⟨U, hU, hUK, hd⟩ := hZ G hG fun s z _ hz ↦ by
    rcases s.eq_empty_or_nonempty with rfl | ⟨i, hi⟩
    · exact hK
    · obtain ⟨y, -, hy⟩ := hz i hi
      refine hFK s y fun i hi ↦ ?_
      obtain ⟨y', hy', h'⟩ := hz i hi
      rwa [← D.continuous_e.injective (h'.trans hy.symm)]
  let S : Set (Res D.x D.h) := univ \ ⋃ i, U i
  have hS : IsClosed S := isClosed_univ.sdiff (isOpen_iUnion fun i ↦ (hU i).1)
  have hC : IsClosed (proj '' S) := (hS.isCompact.image continuous_proj).isClosed
  -- the rest meets all rational levels
  have h1 : ∀ s : I, ¬ Irrational (s : ℝ) → ∃ b, (b, s) ∈ proj '' S := by
    intro s hs
    by_contra! hcon
    have hcont : Continuous fun y : X ↦ sec D.x D.h (D.e y, s) :=
      D.continuousOn_sec.comp_continuous (D.continuous_e.continuous.prodMk continuous_const)
        fun y ↦ Or.inl hs
    refine hno ⟨fun i ↦ (fun y : X ↦ sec D.x D.h (D.e y, s)) ⁻¹' U i,
      fun i ↦ ⟨(hU i).1.preimage hcont, fun y hy ↦ (hU i).2 ⟨mem_univ _, y, hy, rfl⟩⟩,
      fun s y hy ↦ hUK s _ (mem_univ _) hy, eq_univ_of_forall fun y ↦ ?_⟩
    have h2 : sec D.x D.h (D.e y, s) ∉ S := fun h ↦ hcon (D.e y) ⟨_, h, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.1 (not_not.1 fun h ↦ h2 ⟨mem_univ _, h⟩)
    exact mem_iUnion.2 ⟨i, hi⟩
  have h3 : ∀ s : I, ∃ b, (b, s) ∈ proj '' S := by
    have h4 : IsClosed (Prod.snd '' (proj '' S)) := (hC.isCompact.image continuous_snd).isClosed
    intro s
    obtain ⟨⟨b, s'⟩, hb, rfl⟩ := h4.closure_subset_iff.2 (fun s hs ↦ by
      obtain ⟨b, hb⟩ := h1 s hs
      exact ⟨_, hb, rfl⟩) (dense_rational s)
    exact ⟨b, hb⟩
  have h5 : ∀ s : I, (D.e D.o, s) ∉ proj '' S := by
    rintro s ⟨z, hz, hzs⟩
    obtain ⟨i, hi⟩ := ho
    exact hz.2 (mem_iUnion.2 ⟨i, (hU i).2 ⟨mem_univ _, D.o, hi, (congrArg Prod.fst hzs).symm⟩⟩)
  obtain ⟨t, ht⟩ := D.force _ hC h3 h5
  have h6 := isClosedEmbedding_fib (x := D.x) (h := D.h) t
  refine hY (KCut.of_image h6 (hd.mono (h6.isClosedMap _ isClosed_univ) ?_))
  rintro _ ⟨y, -, rfl⟩
  exact D.fib_mem hS t ht y

end Data

/-- The next space. -/
theorem Tower.next {K : Set (Finset (Fin m))} (hK : IsSimplicialComplex m K) {l : ℕ}
    {P : Set (Finset (Fin l))} (hP : IsSimplicialComplex l P) {d : ℕ}
    (hE : Ext (d + 3) (GeomRealization P)) {X : Type} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] (hX : Cut (d + 2) (univ : Set X)) {F : Fin m → Set X}
    (hF : ∀ i, IsClosed (F i)) (hFK : ∀ s : Finset (Fin m), ∀ y, (∀ i ∈ s, y ∈ F i) → s ∈ K)
    (hno : ¬ ∃ U : Fin m → Set X, (∀ i, IsOpen (U i) ∧ F i ⊆ U i) ∧
      (∀ s : Finset (Fin m), ∀ y, (∀ i ∈ s, y ∈ U i) → s ∈ K) ∧ ⋃ i, U i = univ)
    {j : ℕ} {Y : Type} [TopologicalSpace Y] (hY : Tower K (GeomRealization P) j Y) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), Tower K (GeomRealization P) (j + 1) Z := by
  classical
  have := hY.compact
  have := hY.t2
  obtain ⟨o, ho⟩ : ∃ o, ∃ i, o ∈ F i := by
    by_contra! hcon
    refine hno ⟨fun i ↦ if i = ⟨0, hK.1⟩ then univ else ∅, fun i ↦ ⟨?_, fun y hy ↦
      (hcon y i hy).elim⟩, fun s y hy ↦ hK.2.2 {⟨0, hK.1⟩} (hK.2.1 _) s fun i hi ↦ ?_,
      eq_univ_of_forall fun y ↦ mem_iUnion.2 ⟨⟨0, hK.1⟩, by simp⟩⟩
    · beta_reduce
      split_ifs
      exacts [isOpen_univ, isOpen_empty]
    · by_contra h
      have h1 : y ∈ if i = ⟨0, hK.1⟩ then univ else ∅ := hy i hi
      rw [ite_eq_right fun h2 ↦ h (Finset.mem_singleton.2 h2)] at h1
      exact h1
  have : Nonempty X := ⟨o⟩
  obtain ⟨B, _, _, _, e, p, he, hp, hps, hB⟩ := PeanoHull.exists_hull hX
  obtain ⟨d', hd, hdj⟩ := hY.dense
  obtain ⟨T, D, rfl, rfl⟩ := exists_data he hp hps o hd hdj
  have hB' : Cut (d + 2 + 1) (univ : Set (B × I)) := cut_prod_interval hB
  obtain ⟨N, hN⟩ := hY.finite
  have hc := compactSpace D.continuousOn_h
  refine ⟨Res D.x D.h, inferInstance, hc, inferInstance, D.exists_dense_sequence,
    isAbsExtensor_res hP D.injective_x D.continuousOn_h (hE _ hB') hY.extensor,
    ⟨_, cut_of_proj D.injective_x D.continuousOn_h (GeneralPosition.cut_succ hN) (d + 2)
      isClosed_univ (hB'.mono (subset_univ _))⟩, ?_⟩
  exact D.not_kCut hF hFK (hK.2.2 {⟨0, hK.1⟩} (hK.2.1 _) _ (Finset.empty_subset _)) hno ho hY.large

end TopologyByExample.OpenProblems.Resolved.ComplexInd
