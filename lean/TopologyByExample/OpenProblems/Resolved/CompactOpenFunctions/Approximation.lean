/-
Copyright (c) 2026 Yoshito Ishiki. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Yoshito Ishiki
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Tactic.Choose
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Positivity
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UniformSpace.CompactConvergence
public import TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions.Parameters

/-!
# Scattered closure witnesses and hereditary weak approximation

Use a continuous injection into a compact metric space to retain countably many
colours. The resulting scattered closure permits isolating a single new point.

This file was written by Codex (OpenAI’s GPT-6) working under the direction of Yoshito Ishiki.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions

namespace M1M3.SequentialColorCapture

open Set Filter Topology

variable {Z M : Type*} [TopologicalSpace Z] [MetricSpace M]

/-- The positive radii tending to zero used to capture a limit point. -/
noncomputable def radius (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

theorem radius_pos (n : ℕ) : 0 < radius n := by
  unfold radius
  positivity

theorem narrow_union_closure {c : ℕ → M} {m : M} (hc : Tendsto c atTop (𝓝 m))
    (F : ℕ → Set M) (hf : ∀ n, F n ⊆ Metric.ball (c n) (radius n)) :
    closure (⋃ n, F n) ⊆ insert m (⋃ n, closure (F n)) := by
  intro y hy
  by_cases eq : y = m
  · exact Or.inl eq
  · right
    let r := dist y m / 3
    have hr : 0 < r := div_pos (dist_pos.mpr eq) (by norm_num)
    have hc' : ∀ᶠ n : ℕ in atTop, c n ∈ Metric.ball m r := hc (Metric.ball_mem_nhds m hr)
    have hrad : ∀ᶠ n : ℕ in atTop, radius n < r :=
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually (gt_mem_nhds hr)
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hc'.and hrad)
    let early := ⋃ i : Fin N, closure (F i.val)
    have closed : IsClosed (Metric.closedBall m (2*r) ∪ early) :=
      Metric.isClosed_closedBall.union (isClosed_iUnion_of_finite (fun _ => isClosed_closure))
    have bound : (⋃ n, F n) ⊆ Metric.closedBall m (2*r) ∪ early := by
      intro x hx
      obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      by_cases hne : n < N
      · exact Or.inr (mem_iUnion.mpr ⟨⟨n, hne⟩, subset_closure hn⟩)
      · obtain ⟨cn, rn⟩ := hN n (not_lt.mp hne)
        have h1 := Metric.mem_ball.mp (hf n hn)
        have h2 : dist (c n) m < r := Metric.mem_ball.mp cn
        have h3 := dist_triangle x (c n) m
        exact Or.inl (Metric.mem_closedBall.mpr (by linarith))
    rcases closure_minimal bound closed hy with bad | he
    · have hbad := Metric.mem_closedBall.mp bad
      dsimp [r] at hbad
      exfalso
      linarith [dist_pos.mpr eq]
    · obtain ⟨i, hi⟩ := mem_iUnion.mp he
      exact mem_iUnion.mpr ⟨i.val, hi⟩

/-- Points obtained by closing a subset whose second projection has countable closure. -/
def captured (R : Set (Z × M)) : Set (Z × M) :=
  {p | ∃ S ⊆ R, p ∈ closure S ∧ (closure (Prod.snd '' S)).Countable}

theorem subset_captured (R : Set (Z × M)) : R ⊆ captured R := by
  intro p hp
  refine ⟨{p}, singleton_subset_iff.mpr hp, subset_closure (mem_singleton p), ?_⟩
  simp

theorem captured_seqClosed (R : Set (Z × M)) : IsSeqClosed (captured R) := by
  classical
  intro p a hp ht
  choose S hR hs hcount using hp
  let V (n : ℕ) := (Prod.snd : Z × M → M) ⁻¹' Metric.ball (p n).2 (radius n)
  let T (n : ℕ) := S n ∩ V n
  have ht' (n : ℕ) : p n ∈ closure (T n) :=
    (Metric.isOpen_ball.preimage continuous_snd).closure_inter
      ⟨hs n, Metric.mem_ball_self (radius_pos n)⟩
  have part (n : ℕ) : T n ⊆ S n := inter_subset_left
  have un : (⋃ n, T n) ⊆ R := iUnion_subset fun n => (part n).trans (hR n)
  have limit' : a ∈ closure (⋃ n, T n) :=
    isClosed_closure.mem_of_tendsto ht (Eventually.of_forall fun n =>
      closure_mono (subset_iUnion T n) (ht' n))
  have small (n : ℕ) : Prod.snd '' T n ⊆ Metric.ball (p n).2 (radius n) := by
    rintro _ ⟨q, hq, rfl⟩
    exact hq.2
  have hcnt (n : ℕ) : (closure (Prod.snd '' T n)).Countable :=
    (hcount n).mono (closure_mono (image_mono (part n)))
  refine ⟨⋃ n, T n, un, limit', ?_⟩
  rw [image_iUnion]
  exact ((countable_iUnion hcnt).insert a.2).mono
    (narrow_union_closure (continuous_snd.continuousAt.tendsto.comp ht)
      (fun n => Prod.snd '' T n) small)

theorem projection_closed [SequentialSpace Z] [CompactSpace M] (R : Set (Z × M)) :
    IsClosed (Prod.fst '' captured R) := by
  apply IsSeqClosed.isClosed
  intro z x hz hx
  choose q hq he using hz
  obtain ⟨m, φ, inc, hm⟩ := SeqCompactSpace.tendsto_subseq (fun n => (q n).2)
  have h1 : Tendsto (fun n => (q (φ n)).1) atTop (𝓝 x) := by
    simpa only [he, Function.comp_def] using hx.comp inc.tendsto_atTop
  have h2 : Tendsto (fun n => q (φ n)) atTop (𝓝 (x, m)) :=
    h1.prodMk_nhds hm
  exact ⟨(x, m), captured_seqClosed R (fun n => hq (φ n)) h2, rfl⟩

theorem capture_at_projection [SequentialSpace Z] [CompactSpace M]
    (R : Set (Z × M)) {x : Z} (hx : x ∈ closure (Prod.fst '' R)) :
    ∃ m, ∃ S ⊆ R, (x, m) ∈ closure S ∧ (closure (Prod.snd '' S)).Countable := by
  obtain ⟨⟨z, m⟩, hc, eq⟩ :=
    closure_minimal (image_mono (subset_captured R)) (projection_closed R) hx
  change z = x at eq
  subst z
  exact ⟨m, hc⟩

end M1M3.SequentialColorCapture

namespace M1M3.ScatteredTraceWitness

open Set Filter Topology M1M3.SequentialBoxModel M1M3.OpenParameterTrace
open M1M3.SequentialColorCapture

variable {X M : Type*} [TopologicalSpace X] [MetricSpace M]

/-- Every nonempty subset of the given set has an isolated point. -/
def ScatteredOn (K : Set X) : Prop :=
  ∀ D ⊆ K, D.Nonempty → ∃ x ∈ D, ∃ U ∈ 𝓝 x, ∀ y ∈ D, y ∈ U → y = x

private theorem cantor_not_countable : ¬Countable (ℕ → Bool) := by
  intro h
  let := h
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hf (fun i => !(f i i))
  have bad := congrFun hn n
  cases hval : f n n <;> simp [hval] at bad

theorem countable_closed_scattered [CompleteSpace M] {K : Set M}
    (hk : IsClosed K) (hc : K.Countable) : ScatteredOn K := by
  classical
  intro D hd hne
  have np : ¬Preperfect D := by
    intro hp
    obtain ⟨f, ff, _, inj⟩ := hp.perfect_closure.exists_nat_bool_injection
      (hne.mono subset_closure)
    let g (b : ℕ → Bool) : K := ⟨f b, closure_minimal hd hk (ff (mem_range_self b))⟩
    have gi : Function.Injective g := fun _ _ eq => inj (congrArg Subtype.val eq)
    let : Countable K := hc
    exact cantor_not_countable gi.countable
  rw [preperfect_iff_nhds] at np
  push Not at np
  obtain ⟨x, hx, U, hu, iso⟩ := np
  exact ⟨x, hx, U, hu, fun y hy yu => iso y ⟨yu, hy⟩⟩

theorem scattered_pullback {K : Set M} {S : Set X} (e : X → M)
    (ce : Continuous e) (ie : Function.Injective e)
    (hs : S ⊆ e ⁻¹' K) (hk : ScatteredOn K) : ScatteredOn S := by
  intro D dd dne
  obtain ⟨_, ⟨x, dx, rfl⟩, U, hu, iso⟩ := hk (e '' D)
    (fun _ ⟨y, hy, h⟩ => h ▸ hs (dd hy)) (dne.image e)
  exact ⟨x, dx, e ⁻¹' U, ce.continuousAt hu, fun y dy uy => ie (iso (e y) ⟨y, dy, rfl⟩ uy)⟩

theorem closed_scattered_witness [CompactSpace M] (e : X → M) (ce : Continuous e)
    (ie : Function.Injective e) {U : Param → Set X} {x : X} {A : Set X}
    (anti : Antitone U) (sections : ∀ y, IsOpen {a | y ∈ U a})
    (hit : ∀ a, (A ∩ U a).Nonempty)
    (refineU : ∀ O ∈ 𝓝 x, ∃ a, U a ⊆ O) :
    ∃ S ⊆ A, x ∈ closure S ∧ (closure S).Countable ∧ ScatteredOn (closure S) := by
  classical
  let R : Set (Code × M) := {p | ∃ y, (p.1, y) ∈ labels U A ∧ e y = p.2}
  have support : Prod.fst '' labels U A ⊆ Prod.fst '' R := by
    rintro _ ⟨⟨z, y⟩, hl, rfl⟩
    exact ⟨(z, e y), ⟨y, hl, rfl⟩, rfl⟩
  have hz := closure_mono support (origin_in_label_closure anti sections hit)
  obtain ⟨c, Q, qr, hq, hc⟩ := capture_at_projection R hz
  let S : Set X := {y | ∃ z, (z, e y) ∈ Q ∧ (z, y) ∈ labels U A}
  have sa : S ⊆ A := by
    rintro y ⟨z, _, hl⟩
    exact hl.1
  have hxs : x ∈ closure S := by
    apply mem_closure_iff.mpr
    intro O ho hx
    obtain ⟨h, sub⟩ := refineU O (ho.mem_nhds hx)
    obtain ⟨⟨z, m⟩, hb, memQ⟩ := mem_closure_iff.mp hq
      (box h ×ˢ (univ : Set M)) ((box_open h).prod isOpen_univ) ⟨origin_mem h, mem_univ c⟩
    obtain ⟨y, hl, hy⟩ := qr memQ
    change e y = m at hy
    subst m
    exact ⟨y, sub (box_forces_label hl hb.1).2, z, memQ, hl⟩
  have sc : S ⊆ e ⁻¹' closure (Prod.snd '' Q) := by
    rintro y ⟨z, hz', _⟩
    exact subset_closure ⟨(z, e y), hz', rfl⟩
  have cs := closure_minimal sc (isClosed_closure.preimage ce)
  exact ⟨S, sa, hxs, (hc.preimage ie).mono cs,
    scattered_pullback e ce ie cs (countable_closed_scattered isClosed_closure hc)⟩

theorem weak_approximation [RegularSpace X] {S A : Set X} {x : X}
    (sa : S ⊆ A) (xs : x ∈ closure S) (xa : x ∉ A) (sc : ScatteredOn (closure S)) :
    ∃ B ⊆ A, ∃ q, closure B \ A = {q} := by
  obtain ⟨q, hq, U, hu, iso⟩ := sc (closure S \ A) sdiff_subset ⟨x, xs, xa⟩
  obtain ⟨V, hv, hvc, vu⟩ := exists_mem_nhds_isClosed_subset hu
  let B := S ∩ V
  have qb : q ∈ closure B := by
    obtain ⟨O, ov, ho, qo⟩ := mem_nhds_iff.mp hv
    exact closure_mono (inter_subset_inter_right _ ov) (ho.closure_inter ⟨hq.1, qo⟩)
  have bv : closure B ⊆ V := closure_minimal inter_subset_right hvc
  refine ⟨B, (inter_subset_left.trans sa), q, ?_⟩
  ext y
  constructor
  · rintro ⟨yb, ya⟩
    exact iso y ⟨closure_mono inter_subset_left yb, ya⟩ (vu (bv yb))
  · rintro rfl
    exact ⟨qb, hq.2⟩

end M1M3.ScatteredTraceWitness

namespace M1M3.CompactOpenScattered

open Set Filter Topology TopologicalSpace M1M3.OpenParameterTrace
open M1M3.PolishCompactResolution M1M3.ScatteredTraceWitness

variable {Y E : Type*} [TopologicalSpace Y] [MetricSpace E]

/-- Drop the coordinate that encodes the precision. -/
def tail (a : Param) : Param := fun i => a (i+1)

/-- A uniform proximity condition on one compact test set. -/
noncomputable def near (R : Resolution Y) (f : C(Y, E)) (a : Param) : Set C(Y, E) :=
  {u | ∀ t ∈ R.K (tail a), dist (u t) (f t) < (1/2 : ℝ)^(a 0)}

theorem near_antitone (R : Resolution Y) (f : C(Y, E)) : Antitone (near R f) := by
  intro a b hab u hu t ht
  have hs : tail a ≤ tail b := fun i => hab (i+1)
  exact (hu t (R.monotone hs ht)).trans_le
    (pow_le_pow_of_le_one (by norm_num) (by norm_num) (hab 0))

theorem near_sections (R : Resolution Y) (f u : C(Y, E)) :
    IsOpen {a | u ∈ near R f a} := by
  apply isOpen_iff_mem_nhds.mpr
  intro a ha
  let V : Set Y := {t | dist (u t) (f t) < (1/2 : ℝ)^(a 0)}
  have vo : IsOpen V := isOpen_lt (u.continuous.dist f.continuous) continuous_const
  have ct : Continuous tail := continuous_pi (fun i => continuous_apply (i+1))
  have hk : {b | R.K (tail b) ⊆ V} ∈ 𝓝 a :=
    ((R.upper V vo).preimage ct).mem_nhds ha
  have hh : {b : Param | b 0 = a 0} ∈ 𝓝 a :=
    ((isOpen_discrete {n : ℕ | n = a 0}).preimage
      (continuous_apply 0 : Continuous (fun b : Param => b 0))).mem_nhds (x := a) rfl
  filter_upwards [hh, hk] with b hb hk'
  intro t ht
  change dist (u t) (f t) < (1/2 : ℝ)^(b 0)
  rw [show b 0 = a 0 from hb]
  exact hk' ht

theorem near_basis (R : Resolution Y) (f : C(Y, E)) :
    (𝓝 f).HasBasis (fun _ : Param => True) (near R f) := by
  have raw : (𝓝 f).HasBasis (fun p : Set Y × ℕ => IsCompact p.1 ∧ True)
      (fun p => {u : C(Y, E) | ∀ t ∈ p.1, dist (u t) (f t) < (1/2 : ℝ)^p.2}) :=
    nhds_basis_uniformity ((Metric.uniformity_basis_dist_pow
      (α := E) (r := (1/2 : ℝ)) (by norm_num) (by norm_num)).compactConvergenceUniformity)
  apply raw.to_hasBasis
  · rintro ⟨K, n⟩ ⟨hc, _⟩
    obtain ⟨h, kh⟩ := R.cofinal K hc
    let a : Param := Nat.rec n (fun i _ => h i)
    refine ⟨a, trivial, ?_⟩
    intro u hu t ht
    exact hu t (kh ht)
  · intro a _
    exact ⟨(R.K (tail a), a 0), ⟨R.compact _, trivial⟩, Subset.rfl⟩

theorem subspace_closure_witness [PolishSpace Y] [SeparableSpace E]
    (H : Set C(Y, E)) (A : Set H) (f : H) (hf : f ∈ closure A) :
    ∃ S ⊆ A, f ∈ closure S ∧ (closure S).Countable ∧ ScatteredOn (closure S) := by
  classical
  cases isEmpty_or_nonempty Y with
  | inl hy =>
    have : Subsingleton C(Y, E) := ⟨fun a b => ContinuousMap.ext (fun y => isEmptyElim y)⟩
    have hsc : ScatteredOn (closure A) := by
      intro D _ dne
      obtain ⟨x, hx⟩ := dne
      exact ⟨x, hx, univ, univ_mem, fun _ _ _ => Subsingleton.elim _ _⟩
    exact ⟨A, Subset.rfl, hf, to_countable _, hsc⟩
  | inr hy =>
    obtain ⟨R⟩ := (exists_resolution (Y := Y))
    let d := denseSeq Y
    obtain ⟨j, hj⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := E)
    let M := ℕ → ℕ → Set.Icc (0 : ℝ) 1
    let : MetricSpace M := metrizableSpaceMetric M
    let c : H → M := fun u n => j (u.val (d n))
    have cc : Continuous c := continuous_pi fun n => hj.continuous.comp
      ((continuous_eval_const (d n) : Continuous (fun g : C(Y, E) => g (d n))).comp
        continuous_subtypeVal)
    have ci : Function.Injective c := by
      intro a b eq
      apply Subtype.ext
      apply DFunLike.coe_injective
      apply (denseRange_denseSeq Y).equalizer a.val.continuous b.val.continuous
      exact funext (fun n => hj.injective (congrFun eq n))
    let U : Param → Set H := fun a => Subtype.val ⁻¹' near R f.val a
    have basi : (𝓝 f).HasBasis (fun _ : Param => True) U := by
      rw [nhds_subtype_eq_comap]
      exact (near_basis R f.val).comap Subtype.val
    apply closed_scattered_witness c cc ci (U := U)
    · exact fun _ _ hab => preimage_mono (near_antitone R f.val hab)
    · exact fun u => near_sections R f.val u.val
    · intro a
      obtain ⟨y, yu, ya⟩ := mem_closure_iff_nhds.mp hf (U a) (basi.mem_of_mem trivial)
      exact ⟨y, ya, yu⟩
    · intro O ho
      obtain ⟨a, _, ha⟩ := basi.mem_iff.mp ho
      exact ⟨a, ha⟩

theorem hereditary_weak_approximation [PolishSpace Y] [SeparableSpace E]
    (H : Set C(Y, E)) (A : Set H) (hA : ¬IsClosed A) :
    ∃ B ⊆ A, ∃ q : H, closure B \ A = {q} := by
  have failure : ¬closure A ⊆ A := fun h => hA (closure_subset_iff_isClosed.mp h)
  obtain ⟨f, hf, fa⟩ := not_subset.mp failure
  obtain ⟨S, sa, hs, _, sc⟩ := subspace_closure_witness H A f hf
  exact weak_approximation sa hs fa sc

end M1M3.CompactOpenScattered

end TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions
