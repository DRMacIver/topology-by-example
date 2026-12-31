/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import all TopologyByExample.OpenProblems.Resolved.TbeOp2724
import all TopologyByExample.OpenProblems.Resolved.ProfileAntipodes
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.Consolidated.DoubleMidset
import Mathlib.Topology.TietzeExtension

/-!
# Continuum many topological types of σ-compact pre-Hilbert spaces

For each real number we build a continuum using two circular motions, with that number as
their frequency ratio. A given metric continuum admits nonconstant maps to only countably
many of these spaces. Taking countable powers, embedding with linearly independent images,
and forming linear spans gives the required pre-Hilbert spaces.

The parametrization of finite sums adapts the proof in `TbeOp2724`, written by Claude Sonnet
5.6 (Anthropic's AI model) under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Function Filter Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp

noncomputable section
namespace TopologyByExample.OpenProblems.Resolved.TbeOp1421

open TbeOp2724 Solutions.CantorOrbit

private abbrev Node := List (ℚ × Bool × Bool)
private abbrev Tree := Node → unitInterval

private def freq (r : ℝ) (b : Bool) := if b then r else 1

private def trig (j : Bool) (x : ℝ) := if j then Real.sin x else Real.cos x

private theorem trig_cont (j : Bool) : Continuous (trig j) := by
  cases j
  · exact Real.continuous_cos
  · exact Real.continuous_sin

private def phase (j : Bool) (x : ℝ) : unitInterval :=
  ⟨(trig j x + 1) / 2, by
    have h : |trig j x| ≤ 1 := by
      cases j
      · exact Real.abs_cos_le_one x
      · exact Real.abs_sin_le_one x
    constructor <;> linarith [abs_le.mp h]⟩

private theorem phase_cont (j : Bool) : Continuous (phase j) :=
  (((trig_cont j).add continuous_const).div_const _).subtype_mk _

private def readPhase (x : unitInterval) := 2 * (x : ℝ) - 1

private theorem read_phase (j : Bool) (x : ℝ) : readPhase (phase j x) = trig j x := by
  unfold readPhase phase
  dsimp
  ring

private def δ (a : ℝ) := 1 / (|a| + 1)

private def approx (r : ℝ) (p : ℝ × unitInterval) : Tree
  | [] => p.2
  | (q, b, j) :: v => phase j
      (freq r b / max (δ p.1) |(approx r p v : ℝ) - q|)

private theorem approx_cont (r : ℝ) : Continuous (approx r) := by
  apply continuous_pi
  intro v
  induction v with
  | nil => exact continuous_snd
  | cons a v ih =>
    rcases a with ⟨q,b,j⟩
    simp only [approx]
    refine (phase_cont j).comp (continuous_const.div
      (Continuous.max ?_ ((continuous_subtypeVal.comp ih).sub continuous_const).abs) ?_)
    · unfold δ
      exact continuous_const.div (continuous_fst.abs.add continuous_const) (by intro; positivity)
    · intro p
      exact (lt_max_of_lt_left (by unfold δ; positivity)).ne'

private def stage (r : ℝ) (n : ℕ) :=
  closure (approx r '' (Ici (n : ℝ) ×ˢ univ))

private def core (r : ℝ) : Set Tree := ⋂ n, stage r n

private theorem connected_core (r : ℝ) : IsConnected (core r) := by
  refine CompactLimits.isConnected_iInter _ (fun i j hij ↦ closure_mono
    (image_mono (prod_mono (Ici_subset_Ici.mpr (Nat.cast_le.mpr hij)) Subset.rfl)))
      (fun _ ↦ isClosed_closure.isCompact) (fun _ ↦ isClosed_closure) (fun n ↦ ?_)
  exact (((isConnected_Ici (a := (n : ℝ))).prod isConnected_univ).image _
    (approx_cont r).continuousOn).closure

private abbrev K (r : ℝ) := ↥(core r)
private abbrev P (r : ℝ) := ℕ → K r

private instance (r : ℝ) : CompactSpace (K r) :=
  isCompact_iff_compactSpace.mp (isClosed_iInter (fun _ ↦ isClosed_closure)).isCompact

private instance (r : ℝ) : ConnectedSpace (K r) :=
  isConnected_iff_connectedSpace.mp (connected_core r)

private theorem constraint {r : ℝ} (x : K r) (v : Node) (q : ℚ) (b j : Bool)
    (h : (x.val v : ℝ) ≠ q) :
    readPhase (x.val ((q,b,j) :: v)) =
      trig j (freq r b / |(x.val v : ℝ) - q|) := by
  have hp : 0 < |(x.val v : ℝ) - q| := abs_pos.mpr (sub_ne_zero.mpr h)
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / |(x.val v : ℝ) - q|)
  let f (y : Tree) := |(y v : ℝ) - q|
  have hf : Continuous f := ((continuous_subtypeVal.comp (continuous_apply v)).sub
    continuous_const).abs
  have hδ : δ n < f x.val := by
    unfold δ f
    exact (div_lt_iff₀ (by positivity)).2 (by
      rw [abs_of_nonneg (Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
      nlinarith [(div_lt_iff₀ hp).1 hn])
  let A := approx r '' (Ici (n : ℝ) ×ˢ univ)
  have hx : x.val ∈ closure (A ∩ {y | δ n < f y}) := by
    rw [mem_closure_iff]
    intro W hW hxW
    obtain ⟨y, ⟨hyW, hy⟩, hyA⟩ := mem_closure_iff.mp (show x.val ∈ closure A from
      mem_iInter.mp x.property n) _ (hW.inter (isOpen_lt continuous_const hf)) ⟨hxW, hδ⟩
    exact ⟨y, hyW, hyA, hy⟩
  have hc : IsClosed {y : Tree | readPhase (y ((q,b,j) :: v)) =
      trig j (freq r b / max (δ n) (f y))} := by
    refine isClosed_eq (by unfold readPhase; fun_prop)
      ((trig_cont j).comp (continuous_const.div (continuous_const.max hf) ?_))
    intro y
    exact (lt_max_of_lt_left (by unfold δ; positivity)).ne'
  have hsub : A ∩ {y | δ n < f y} ⊆
      {y : Tree | readPhase (y ((q,b,j) :: v)) =
        trig j (freq r b / max (δ n) (f y))} := by
    rintro _ ⟨⟨p, ⟨hp', -⟩, rfl⟩, hy⟩
    have hδ' : δ p.1 ≤ δ n := by
      unfold δ
      rw [abs_of_nonneg (Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
      exact one_div_le_one_div_of_le (by positivity)
        (add_le_add_left (le_trans hp' (le_abs_self _)) _)
    change readPhase _ = _
    rw [approx, read_phase, max_eq_right (le_trans hδ' (le_of_lt hy)), max_eq_right (le_of_lt hy)]
  have he := closure_minimal hsub hc hx
  change readPhase _ = trig j (freq r b / max (δ n) (f x.val)) at he
  rwa [max_eq_right hδ.le] at he

open Real

private theorem no_half_turn (u v : ℝ)
    (h : ∀ j, dist (trig j u) (trig j v) < 1) (n : ℕ) :
    u - v ≠ π + (n : ℝ) * (2 * π) := by
  intro he
  have h1 : u = v + π + n * (2 * π) := by linarith
  have hs : |sin u - sin v| < 1 := by rw [← Real.dist_eq]; exact h true
  have hc : |cos u - cos v| < 1 := by rw [← Real.dist_eq]; exact h false
  rw [h1, sin_add_nat_mul_two_pi, sin_add_pi] at hs
  rw [h1, cos_add_nat_mul_two_pi, cos_add_pi] at hc
  obtain ⟨hs₁, hs₂⟩ := abs_lt.mp hs
  obtain ⟨hc₁, hc₂⟩ := abs_lt.mp hc
  nlinarith [mul_pos (sub_pos.mpr hs₁) (sub_pos.mpr hs₂),
    mul_pos (sub_pos.mpr hc₁) (sub_pos.mpr hc₂), sin_sq_add_cos_sq v]

private theorem bounded_lifts {A : Type} [TopologicalSpace A] {D : Set A} (hD : IsConnected D)
    {u v : A → ℝ} (hu : ContinuousOn u D) (hv : ContinuousOn v D)
    (h : ∀ x ∈ D, ∀ j, dist (trig j (u x)) (trig j (v x)) < 1) :
    ∃ C : ℝ, ∀ y ∈ D, |u y - v y| ≤ C := by
  obtain ⟨x, hx⟩ := hD.nonempty
  obtain ⟨n, hn⟩ := exists_nat_gt (|u x - v x| / (2 * π))
  let C := π + n * (2 * π)
  have hC : |u x - v x| < C := by
    unfold C
    linarith [(div_lt_iff₀ (by positivity : 0 < 2 * π)).mp hn, pi_pos]
  refine ⟨C, fun y hy ↦ abs_le.2 ⟨?_, ?_⟩⟩
  · by_contra! hy'
    obtain ⟨z, hz, he⟩ := hD.isPreconnected.intermediate_value hx hy (hv.sub hu)
      (show C ∈ Icc (v x - u x) (v y - u y) from
        ⟨by linarith [(abs_lt.mp hC).1], by linarith⟩)
    exact no_half_turn _ _ (fun j ↦ by rw [dist_comm]; exact h z hz j) n he
  · by_contra! hy'
    obtain ⟨z, hz, he⟩ := hD.isPreconnected.intermediate_value hx hy (hu.sub hv)
      (show C ∈ Icc (u x - v x) (u y - v y) from ⟨(abs_lt.mp hC).2.le, hy'.le⟩)
    exact no_half_turn _ _ (h z hz) n he

private theorem slope_bound {r s u v a b : ℝ} (hu : 0 < u)
    (h : |1 / u - 1 / v| ≤ a) (h' : |r / u - s / v| ≤ b) :
    |r - s| ≤ (b + |s| * a) * u := by
  rw [← div_le_iff₀ hu, ← abs_of_pos hu, ← abs_div]
  rw [show (r - s) / u = r / u - s / v - s * (1 / u - 1 / v) by ring]
  exact (abs_sub _ _).trans (add_le_add h' (by
    rw [abs_mul]; exact mul_le_mul_of_nonneg_left h (abs_nonneg _)))

private theorem same_slope {A : Type} [MetricSpace A] [CompactSpace A] [ConnectedSpace A]
    {u v : A → ℝ} (hu : Continuous u) (hv : Continuous v) {r s : ℝ}
    (hz : ∃ z, u z = 0) (hp : ∃ x, 0 < u x ∧ 0 < v x)
    (h : ∀ x, 0 < u x → 0 < v x → ∀ b j,
      dist (trig j (freq r b / u x)) (trig j (freq s b / v x)) < 1) :
    r = s := by
  let U := {x | 0 < u x ∧ 0 < v x}
  have ho : IsOpen U :=
    (isOpen_lt continuous_const hu).inter (isOpen_lt continuous_const hv)
  obtain ⟨x, hx⟩ := hp
  obtain ⟨z, hz⟩ := hz
  have hn : U ≠ univ := fun he ↦ (lt_irrefl (0 : ℝ)) (hz ▸
    (show z ∈ U from he.symm ▸ mem_univ z).1)
  let D := connectedComponentIn U x
  have hD : IsConnected D := ⟨⟨x, mem_connectedComponentIn hx⟩,
    isPreconnected_connectedComponentIn⟩
  have hpos (y : A) (hy : y ∈ D) : 0 < u y ∧ 0 < v y := connectedComponentIn_subset _ _ hy
  have hb (b : Bool) : ∃ C : ℝ, ∀ y ∈ D, |freq r b / u y - freq s b / v y| ≤ C :=
    bounded_lifts hD (continuousOn_const.div hu.continuousOn fun y hy ↦ (hpos y hy).1.ne')
      (continuousOn_const.div hv.continuousOn fun y hy ↦ (hpos y hy).2.ne')
      (fun y hy ↦ h y (hpos y hy).1 (hpos y hy).2 b)
  obtain ⟨a, ha⟩ := hb false
  obtain ⟨b, hb'⟩ := hb true
  obtain ⟨w, hw, hw'⟩ := DoubleMidset.boundary_bumping_open ho hn hx
  have ha' (y) (hy : y ∈ D) :
      |r - s| ≤ (b + |s| * a) * u y ∧ |s - r| ≤ (b + |r| * a) * v y :=
    ⟨slope_bound (hpos y hy).1 (ha y hy) (hb' y hy),
      slope_bound (hpos y hy).2 (by rw [abs_sub_comm]; exact ha y hy)
        (by rw [abs_sub_comm]; exact hb' y hy)⟩
  by_contra hne
  apply hw'
  have hbound : ∀ f : A → ℝ, Continuous f → ∀ c : ℝ,
      (∀ y ∈ D, |r - s| ≤ c * f y) → (∀ y ∈ D, 0 < f y) → 0 < f w := by
    intro f hf c hcf hf'
    have h₁ : |r - s| ≤ c * f w :=
      closure_minimal (fun y hy ↦ hcf y hy) (isClosed_le continuous_const
        (continuous_const.mul hf)) hw
    have h₂ : 0 ≤ f w := closure_minimal (fun y hy ↦ (hf' y hy).le)
      (isClosed_le continuous_const hf) hw
    exact h₂.lt_of_ne fun he ↦ (abs_pos.mpr (sub_ne_zero.mpr hne)).not_ge
      (by simpa [← he] using h₁)
  exact ⟨hbound u hu _ (fun y hy ↦ (ha' y hy).1) (fun y hy ↦ (hpos y hy).1),
    hbound v hv (b + |r| * a) (fun y hy ↦ by rw [abs_sub_comm]; exact (ha' y hy).2)
      (fun y hy ↦ (hpos y hy).2)⟩

private def Detects (A : Type) [TopologicalSpace A] (r : ℝ) : Prop :=
  ∃ f : A → K r, Continuous f ∧ ∃ x y, f x ≠ f y

private abbrev Code := ℕ × (Bool → Bool → ℕ)

private def Traces (A : Type) [TopologicalSpace A] [CompactSpace A] [Nonempty A]
    [SecondCountableTopology A] [T2Space A] (r : ℝ) (p : Code) : Prop :=
  ∃ u : A → ℝ, Continuous u ∧ (∃ z, u z = 0) ∧ 0 < u (denseSeq A p.1) ∧
    ∀ x, 0 < u x → ∀ b j,
      dist (trig j (freq r b / u x)) (denseSeq C(A, ℝ) (p.2 b j) x) < 1 / 2

private theorem trace_of_detects {A : Type} [TopologicalSpace A] [CompactSpace A]
    [SecondCountableTopology A] [T2Space A] [ConnectedSpace A] {r : ℝ} (h : Detects A r) :
    ∃ p, Traces A r p := by
  obtain ⟨f, hf, x, y, hxy⟩ := h
  obtain ⟨v, hv⟩ := Function.ne_iff.mp (mt Subtype.ext hxy)
  let g (z : A) := ((f z).val v : ℝ)
  have hg : Continuous g := continuous_subtypeVal.comp ((continuous_apply v).comp
    (continuous_subtypeVal.comp hf))
  have hne : g x ≠ g y := mt Subtype.ext hv
  obtain ⟨a, b, hab⟩ : ∃ a b, g a < g b := hne.lt_or_gt.elim
    (fun he ↦ ⟨x, y, he⟩) (fun he ↦ ⟨y, x, he⟩)
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hab
  obtain ⟨z, -, hz⟩ := isPreconnected_univ.intermediate_value (mem_univ a) (mem_univ b)
    hg.continuousOn (show (q : ℝ) ∈ Icc (g a) (g b) from ⟨hq.le, hq'.le⟩)
  let u (z : A) := |g z - q|
  have hu : Continuous u := (hg.sub continuous_const).abs
  obtain ⟨n, hn⟩ := (denseRange_denseSeq A).exists_mem_open (isOpen_lt continuous_const hu)
    ⟨a, abs_pos.mpr (sub_ne_zero.mpr hq.ne)⟩
  let F (b j : Bool) : C(A, ℝ) :=
    ⟨fun z ↦ readPhase ((f z).val ((q,b,j) :: v)), (continuous_const.mul (continuous_subtypeVal.comp
      ((continuous_apply _).comp (continuous_subtypeVal.comp hf)))).sub continuous_const⟩
  choose c hc using fun b j ↦ (denseRange_denseSeq C(A, ℝ)).exists_dist_lt (F b j)
    (show (0 : ℝ) < 1 / 2 by norm_num)
  refine ⟨(n, c), u, hu, ⟨z, by simp [u, hz]⟩, hn, fun w hw b j ↦ ?_⟩
  have he : F b j w = trig j (freq r b / u w) :=
    constraint (f w) v q b j (sub_ne_zero.mp (abs_pos.mp hw))
  rw [← he]
  exact (ContinuousMap.dist_apply_le_dist w).trans_lt (hc b j)

private theorem countable_detects (A : Type) [TopologicalSpace A] [CompactSpace A]
    [SecondCountableTopology A] [T2Space A] [ConnectedSpace A] :
    Countable {r : ℝ // Detects A r} := by
  let _ := metrizableSpaceMetric A
  choose p hp using fun r : {r : ℝ // Detects A r} ↦ trace_of_detects r.property
  refine Injective.countable (f := p) ?_
  intro r s he
  obtain ⟨u, hu, hz, hpu, htu⟩ := hp r
  obtain ⟨v, hv, -, hpv, htv⟩ := hp s
  rw [he] at hpu htu
  apply Subtype.ext
  refine same_slope hu hv hz ⟨_, hpu, hpv⟩ (fun x hx hx' b j ↦ ?_)
  exact (dist_triangle_right _ _ _).trans_lt
    ((add_lt_add (htu x hx b j) (htv x hx' b j)).trans_eq (by norm_num))

/-! ### Finite-dimensional obstruction -/

private abbrev Ambient := ℕ → Tree

private def into (r : ℝ) : P r → Ambient := fun x i ↦ x i

private theorem into_closed (r : ℝ) : IsClosedEmbedding (into r) := by
  refine IsClosedEmbedding.piMap (A := fun _ : ℕ ↦ K r) (B := fun _ ↦ Tree)
    (f := fun _ ↦ Subtype.val) (fun _ ↦ ?_)
  exact (show IsClosed (core r) from
    isClosed_iInter fun _ ↦ isClosed_closure).isClosedEmbedding_subtypeVal

private def root (x : Ambient) : Q := fun i ↦ x i []

private theorem root_cont : Continuous root :=
  continuous_pi fun i ↦ (continuous_apply _).comp (continuous_apply i)

private def approxP (r : ℝ) (n : ℕ) (u : Q) : Ambient :=
  fun i ↦ approx r (n, u i)

private theorem approxP_cont (r : ℝ) (n : ℕ) : Continuous (approxP r n) :=
  continuous_pi fun i ↦ (approx_cont r).comp (continuous_const.prodMk (continuous_apply i))

private theorem approxP_limit {r : ℝ} {u : ℕ → Q} {φ : ℕ → ℕ} {x : Ambient}
    (hφ : Tendsto φ atTop atTop)
    (ht : Tendsto (fun k ↦ approxP r (φ k) (u k)) atTop (𝓝 x)) :
    x ∈ range (into r) := by
  have hx (i : ℕ) : x i ∈ core r := by
    refine mem_iInter.mpr (fun m ↦ ?_)
    apply isClosed_closure.mem_of_tendsto (tendsto_pi_nhds.mp ht i)
    filter_upwards [hφ.eventually (eventually_ge_atTop m)] with k hk
    exact subset_closure ⟨((φ k : ℝ), u k i), ⟨Nat.cast_le.mpr hk, mem_univ _⟩, rfl⟩
  exact ⟨fun i ↦ ⟨x i, hx i⟩, rfl⟩

private theorem sphere_cube (d : ℕ) :
    ∃ f : Sphere d → Q, Continuous f ∧ ∀ x, f x ≠ f (antipode x) := by
  let σ (s : ℝ) : unitInterval :=
    ⟨(arctan s + π / 2) / π, div_nonneg (by linarith [neg_pi_div_two_lt_arctan s]) pi_pos.le,
      (div_le_one pi_pos).2 (by linarith [arctan_lt_pi_div_two s])⟩
  have hc : Continuous σ :=
    ((continuous_arctan.add continuous_const).div_const _).subtype_mk _
  have hi : Injective σ := by
    intro a b he
    have h := congrArg Subtype.val he
    change (arctan a + π / 2) / π = (arctan b + π / 2) / π at h
    rw [div_left_inj₀ pi_ne_zero] at h
    exact arctan_injective (by linarith)
  refine ⟨fun x j ↦ if h : j < d + 1 then σ (x.val ⟨j, h⟩) else 0, ?_, ?_⟩
  · apply continuous_pi
    intro j
    by_cases hj : j < d + 1
    · simp only [dite_eq_left hj]
      exact hc.comp ((continuous_apply _).comp continuous_subtypeVal)
    · simp only [dite_eq_right hj]
      exact continuous_const
  · intro x he
    have hx (i : Fin (d + 1)) : x.val i = 0 := by
      have h := congrFun he i.val
      simp only [dite_eq_left i.isLt] at h
      have h' : x.val i = -x.val i := hi h
      linarith
    have ht := x.property
    simp [hx] at ht

private theorem no_fin (r : ℝ) {n : ℕ} (f : P r → Fin n → ℝ) (hf : Continuous f)
    (hi : Injective f) : False := by
  obtain ⟨F, hF⟩ := ContinuousMap.exists_extension' (into_closed r)
    (⟨f, hf⟩ : C(P r, Fin n → ℝ))
  obtain ⟨h, hc, hh⟩ := sphere_cube (2 ^ n)
  let T (m : ℕ) := approxP r m ∘ h
  have ht (m : ℕ) : Continuous (T m) := (approxP_cont r m).comp hc
  have hc' : Continuous (antipode : Sphere (2 ^ n) → Sphere (2 ^ n)) :=
    continuous_subtypeVal.neg.subtype_mk _
  have hp (m : ℕ) : ∃ z, F (T m z) = F (T m (antipode z)) := by
    let g (i : Fin n) (z : Sphere (2^n)) :=
      F (T m z) i - F (T m (antipode z)) i
    have hgc (i : Fin n) : Continuous (g i) :=
      ((continuous_apply i).comp (F.continuous.comp (ht m))).sub
        ((continuous_apply i).comp (F.continuous.comp ((ht m).comp hc')))
    obtain ⟨z, hz⟩ := CompactGraph.common (Fintype.card_fin n) g hgc
      (by intro i z; simp [g])
    exact ⟨z, funext fun i ↦ sub_eq_zero.mp (hz i)⟩
  choose z hz using hp
  obtain ⟨⟨a, x, y⟩, φ, hφ, hlim⟩ := CompactSpace.tendsto_subseq
    (fun m ↦ (z m, T m (z m), T m (antipode (z m))))
  have ha : Tendsto (z ∘ φ) atTop (𝓝 a) := continuous_fst.continuousAt.tendsto.comp hlim
  have hx : Tendsto (fun k ↦ T (φ k) (z (φ k))) atTop (𝓝 x) :=
    (continuous_fst.comp continuous_snd).continuousAt.tendsto.comp hlim
  have hy : Tendsto (fun k ↦ T (φ k) (antipode (z (φ k)))) atTop (𝓝 y) :=
    (continuous_snd.comp continuous_snd).continuousAt.tendsto.comp hlim
  obtain ⟨s, rfl⟩ := approxP_limit (r := r) (u := h ∘ z ∘ φ) hφ.tendsto_atTop hx
  obtain ⟨t, rfl⟩ := approxP_limit (r := r) (u := h ∘ antipode ∘ z ∘ φ) hφ.tendsto_atTop hy
  have he : F (into r s) = F (into r t) := tendsto_nhds_unique
    (F.continuous.continuousAt.tendsto.comp hx)
    ((F.continuous.continuousAt.tendsto.comp hy).congr'
      (Eventually.of_forall fun k ↦ (hz (φ k)).symm))
  change (F ∘ into r) s = (F ∘ into r) t at he
  rw [hF] at he
  have hr : h a = root (into r s) :=
    tendsto_nhds_unique (hc.continuousAt.tendsto.comp ha)
      (root_cont.continuousAt.tendsto.comp hx)
  have hr' : h (antipode a) = root (into r t) :=
    tendsto_nhds_unique ((hc.comp hc').continuousAt.tendsto.comp ha)
      (root_cont.continuousAt.tendsto.comp hy)
  exact hh a (by rw [hr, hr', hi he])

/-! ### Independent generators and local parametrizations -/

private def encode (s : ℝ) : P s → Q :=
  let e := (exists_surjective_nat (ℕ × Node)).choose
  fun x j ↦ (x (e j).1).val (e j).2

private theorem encode_cont (s : ℝ) : Continuous (encode s) :=
  continuous_pi fun _ ↦ (continuous_apply _).comp (continuous_subtypeVal.comp
    (continuous_apply _))

private theorem encode_inj (s : ℝ) : Injective (encode s) := by
  intro x y h
  funext i
  apply Subtype.ext
  funext v
  obtain ⟨k, hk⟩ := (exists_surjective_nat (ℕ × Node)).choose_spec (i, v)
  simpa only [encode, hk] using congrFun h k

private def Mdl (s : ℝ) : Set Q := range (encode s)

private theorem closed_Mdl (s : ℝ) : IsClosed (Mdl s) :=
  (isCompact_range (encode_cont s)).isClosed

private theorem subcopy {r : ℝ} {W : Set (P r)} (ho : IsOpen W) (hne : W.Nonempty) :
    ∃ b : P r → P r, Continuous b ∧ Injective b ∧ ∀ t, b t ∈ W := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 ho x hx
  obtain ⟨n, hn⟩ := I.finite_toSet.bddAbove
  let b (t : P r) (i : ℕ) := if i ≤ n then x i else t (i - (n + 1))
  refine ⟨b, continuous_pi (fun i ↦ ?_), ?_, fun t ↦ hsub (fun i hi ↦ ?_)⟩
  · by_cases h : i ≤ n
    · simp only [b, ite_eq_left h]
      exact continuous_const
    · simp only [b, ite_eq_right h]
      exact continuous_apply _
  · intro t w he
    funext i
    simpa [b, show ¬ i + (n + 1) ≤ n by omega] using congrFun he (i + (n + 1))
  · simp only [b, ite_eq_left (hn hi)]
    exact (hu i hi).2

/-- On a nonempty open set we can insist on a fixed number of terms, each essential. -/
private theorem reduced {r s : ℝ} (h : P r → H) (hh : Continuous h)
    (hmem : ∀ x, h x ∈ V (Mdl s)) :
    ∃ n R : ℕ, ∃ W : Set (P r), IsOpen W ∧ W.Nonempty ∧
      (∀ x ∈ W, h x ∈ Φ '' params (Mdl s) n R) ∧
      ∀ x ∈ W, ∀ p ∈ params (Mdl s) n R, Φ p = h x → Injective p.2 ∧ ∀ j, p.1 j ≠ 0 := by
  classical
  have hex : ∃ n, ∃ R : ℕ, (interior (h ⁻¹' (Φ '' params (Mdl s) n R))).Nonempty := by
    obtain ⟨q, hq⟩ := nonempty_interior_of_iUnion_of_closed
      (f := fun q : ℕ × ℕ ↦ h ⁻¹' (Φ '' params (Mdl s) q.1 q.2))
      (fun q ↦ (isCompact_piece (closed_Mdl s) _ _).isClosed.preimage hh)
      (eq_univ_of_forall fun x ↦ by
        have := hmem x
        rw [V_eq (Mdl s)] at this
        obtain ⟨q, hq⟩ := mem_iUnion.1 this
        exact mem_iUnion.2 ⟨q, hq⟩)
    exact ⟨q.1, q.2, hq⟩
  obtain ⟨n, ⟨R, hR⟩, hmin⟩ :
      ∃ n, (∃ R : ℕ, (interior (h ⁻¹' (Φ '' params (Mdl s) n R))).Nonempty) ∧
      ∀ m < n, ¬∃ R : ℕ, (interior (h ⁻¹' (Φ '' params (Mdl s) m R))).Nonempty :=
    ⟨Nat.find hex, Nat.find_spec hex, fun m hm ↦ Nat.find_min hex hm⟩
  -- an open set where every representation is reduced
  refine ⟨n, R, ?_⟩
  cases n with
  | zero =>
    refine ⟨_, isOpen_interior, hR, fun x hx ↦ (interior_subset (s := h ⁻¹' _) hx),
      fun x _ p _ _ ↦ ⟨fun a ↦ a.elim0, fun j ↦ j.elim0⟩⟩
  | succ m =>
    set Z : Set (P r) := h ⁻¹' (Φ '' params (Mdl s) m (R + R)) with hZ
    have hZc : IsClosed Z := (isCompact_piece (closed_Mdl s) _ _).isClosed.preimage hh
    have hZi : ¬(interior Z).Nonempty := fun hZ' ↦ hmin m (Nat.lt_succ_self m) ⟨_, hZ'⟩
    refine ⟨interior (h ⁻¹' (Φ '' params (Mdl s) (m + 1) R)) \ Z, isOpen_interior.sdiff hZc, ?_,
      fun x hx ↦ (interior_subset (s := h ⁻¹' _) hx.1), ?_⟩
    · by_contra hcon
      refine hZi (hR.mono (interior_maximal (fun x hx ↦ ?_) isOpen_interior))
      by_contra hxZ
      exact hcon ⟨x, hx, hxZ⟩
    intro x hx p hp hpx
    -- a representation with a removable term would give a shorter one
    have short : ∀ (j : Fin (m + 1)) (a : Fin m → ℝ),
        (∀ k, |a k| ≤ (R : ℝ) + R) → ∑ k, a k • ι (p.2 (j.succAbove k)) = h x → False := by
      intro j a ha hsum
      refine hx.2 ⟨(a, fun k ↦ p.2 (j.succAbove k)),
        ⟨fun k _ ↦ ?_, fun k _ ↦ hp.2 _ (mem_univ _)⟩, hsum⟩
      push_cast
      exact abs_le.1 (ha k)
    have hbound : ∀ k, |p.1 k| ≤ (R : ℝ) := fun k ↦ abs_le.2 (hp.1 k (mem_univ _))
    have hR0 : (0 : ℝ) ≤ R := Nat.cast_nonneg R
    have hsplit : ∀ j : Fin (m + 1), h x = p.1 j • ι (p.2 j) +
        ∑ k, p.1 (j.succAbove k) • ι (p.2 (j.succAbove k)) := fun j ↦ by
      rw [← hpx, Φ, Fin.sum_univ_succAbove _ j]
    refine ⟨fun k l hkl ↦ ?_, fun j hj ↦ ?_⟩
    · by_contra hne'
      obtain ⟨i, hi⟩ := Fin.exists_succAbove_eq (Ne.symm hne')
      refine short k (fun t ↦ p.1 (k.succAbove t) + if t = i then p.1 k else 0) (fun t ↦ ?_) ?_
      · refine (abs_add_le _ _).trans (add_le_add (hbound _) ?_)
        split_ifs
        · exact hbound _
        · simp
      · simp only [add_smul, Finset.sum_add_distrib, ite_smul, zero_smul,
          Finset.sum_ite_eq', Finset.mem_univ, ite_true]
        rw [hsplit k, add_comm, hi, hkl]
    · refine short j (fun t ↦ p.1 (j.succAbove t)) (fun t ↦ ?_) ?_
      · exact (hbound _).trans (by linarith)
      · rw [hsplit j, hj, zero_smul, zero_add]

/-- An injection of the power into the span induces a nonconstant map to the continuum. -/
private theorem detects_of_span {r s : ℝ} (h : P r → H) (hh : Continuous h) (hinj : Injective h)
    (hmem : ∀ x, h x ∈ V (Mdl s)) : Detects (P r) s := by
  classical
  obtain ⟨n, R, W, hWo, hWne, hWsub, hred⟩ := reduced h hh hmem
  obtain ⟨x₀, hx₀⟩ := hWne
  obtain ⟨p₀, hp₀, hpx₀⟩ := hWsub x₀ hx₀
  have hp₀i : Injective p₀.2 := (hred x₀ hx₀ p₀ hp₀ hpx₀).1
  obtain ⟨N, hN, hNd⟩ := (finite_range p₀.2).t2_separation
  -- neighbourhoods of the points with disjoint closures
  have hL : ∀ j : Fin n, ∃ L : Set Q, IsOpen L ∧ p₀.2 j ∈ L ∧ closure L ⊆ N (p₀.2 j) :=
    fun j ↦ by
      obtain ⟨L, hLo, hxL, hLN⟩ := normal_exists_closure_subset (isClosed_singleton (x := p₀.2 j))
        (hN (p₀.2 j)).2 (singleton_subset_iff.2 (hN (p₀.2 j)).1)
      exact ⟨L, hLo, singleton_subset_iff.1 hxL, hLN⟩
  choose L hLo hpL hLN using hL
  have hdisj : ∀ j k : Fin n, ∀ y, y ∈ closure (L j) → y ∈ closure (L k) → j = k := by
    intro j k y hj hk
    by_contra hjk
    exact disjoint_left.1
      (hNd (mem_range_self j) (mem_range_self k) (hp₀i.ne hjk)) (hLN j hj) (hLN k hk)
  -- representations of nearby points lie near a permutation of the given one
  set B : Set ((Fin n → ℝ) × (Fin n → Q)) :=
    params (Mdl s) n R ∩ ⋂ e : Equiv.Perm (Fin n), ⋃ j, {p | p.2 (e j) ∉ L j} with hB
  have hBc : IsCompact B := by
    refine (isCompact_params (closed_Mdl s) n R).inter_right (isClosed_iInter fun e ↦ ?_)
    refine isClosed_iUnion_of_finite fun j ↦ ?_
    have hev : Continuous fun p : (Fin n → ℝ) × (Fin n → Q) ↦ p.2 (e j) := by fun_prop
    exact (hLo j).isClosed_compl.preimage hev
  have hx₀B : h x₀ ∉ Φ '' B := by
    rintro ⟨q, hq, hqx⟩
    have hqi := (hred x₀ hx₀ q hq.1 hqx).1
    -- independence identifies the points of the two representations
    have hsub : ∀ k, ∃ j, q.2 j = p₀.2 k := fun k ↦
      (TbeOp2724.compare hp₀i (hred x₀ hx₀ p₀ hp₀ hpx₀).2 hqi (hpx₀.trans hqx.symm) k).imp
        fun _ h ↦ h.1
    choose e he using hsub
    have hei : Injective e := fun a b hab ↦ hp₀i (by rw [← he a, ← he b, hab])
    let e' : Equiv.Perm (Fin n) := Equiv.ofBijective e (Finite.injective_iff_bijective.1 hei)
    obtain ⟨j, hj⟩ := mem_iUnion.1 (mem_iInter.1 hq.2 e')
    exact hj (by
      change q.2 (e j) ∈ L j
      rw [he j]
      exact hpL j)
  obtain ⟨b, hb, hbi, hbW⟩ := subcopy
    (W := W \ h ⁻¹' (Φ '' B))
    (hWo.sdiff ((hBc.image (continuous_Φ n)).isClosed.preimage hh)) ⟨x₀, hx₀, hx₀B⟩
  -- the representation, ordered by the neighbourhoods, depends continuously on the point
  set Param : Set ((Fin n → ℝ) × (Fin n → Q)) :=
    (params (Mdl s) n R ∩ {p | ∀ j, p.2 j ∈ closure (L j)}) ∩ Φ ⁻¹' (h '' range b) with hP
  have hPc : IsCompact Param := by
    refine ((isCompact_params (closed_Mdl s) n R).inter_right ?_).inter_right
      (((isCompact_range hb).image hh).isClosed.preimage (continuous_Φ n))
    rw [ofPred_forall]
    exact isClosed_iInter fun j ↦
      isClosed_closure.preimage ((continuous_apply j).comp continuous_snd)
  have hex' : ∀ t : P r, ∃ p ∈ Param, Φ p = h (b t) := by
    intro t
    obtain ⟨p, hp, hpx⟩ := hWsub _ (hbW t).1
    have hpB : p ∉ B := fun hpB ↦ (hbW t).2 ⟨p, hpB, hpx⟩
    obtain ⟨e, he⟩ : ∃ e : Equiv.Perm (Fin n), ∀ j, p.2 (e j) ∈ L j := by
      by_contra hcon
      refine hpB ⟨hp, mem_iInter.2 fun e ↦ mem_iUnion.2 ?_⟩
      exact not_forall.1 fun h' ↦ hcon ⟨e, h'⟩
    have hΦ : Φ (p.1 ∘ e, p.2 ∘ e) = h (b t) := by
      rw [← hpx]
      exact Equiv.sum_comp e (fun j ↦ p.1 j • ι (p.2 j))
    refine ⟨(p.1 ∘ e, p.2 ∘ e), ⟨⟨⟨fun j _ ↦ hp.1 _ (mem_univ _),
      fun j _ ↦ hp.2 _ (mem_univ _)⟩, fun j ↦ subset_closure (he j)⟩, ?_⟩, hΦ⟩
    exact ⟨b t, mem_range_self t, hΦ.symm⟩
  have hPinj : ∀ p ∈ Param, ∀ q ∈ Param, Φ p = Φ q → p = q := by
    intro p hp q hq hpq
    obtain ⟨_, ⟨t, rfl⟩, hpx⟩ := hp.2
    have hpr := hred _ (hbW t).1 p hp.1.1 hpx.symm
    have hqr := hred _ (hbW t).1 q hq.1.1 (hpq.symm.trans hpx.symm)
    have hpoints : ∀ k, q.2 k = p.2 k ∧ q.1 k = p.1 k := by
      intro k
      obtain ⟨j, hj, hj'⟩ := TbeOp2724.compare hpr.1 hpr.2 hqr.1 hpq k
      have hjk : j = k := hdisj j k (p.2 k) (hj ▸ hq.1.2 j) (hp.1.2 k)
      subst hjk
      exact ⟨hj, hj'⟩
    exact Prod.ext (funext fun k ↦ (hpoints k).2.symm) (funext fun k ↦ (hpoints k).1.symm)
  -- the inverse of the representation
  have : CompactSpace Param := isCompact_iff_compactSpace.1 hPc
  have hemb : IsClosedEmbedding fun p : Param ↦ Φ p.val :=
    ((continuous_Φ n).comp continuous_subtypeVal).isClosedEmbedding fun p q hpq ↦
      Subtype.ext (hPinj _ p.property _ q.property hpq)
  choose rep hrP hr using hex'
  let ρ : P r → Param := fun t ↦ ⟨rep t, hrP t⟩
  have hρ : Continuous ρ := by
    refine hemb.isInducing.continuous_iff.2 ?_
    have : (fun p : Param ↦ Φ p.val) ∘ ρ = h ∘ b := funext hr
    rw [this]
    exact hh.comp hb
  by_contra hn
  have hconst (u v : P r) : (rep u).2 = (rep v).2 := by
    funext j
    have hmem' (t : P r) : ∃ z, encode s z = (rep t).2 j :=
      (hrP t).1.1.2 j (mem_univ _)
    choose g hg using hmem'
    have hgc : Continuous g := by
      refine ((encode_cont s).isClosedEmbedding (encode_inj s)).isInducing.continuous_iff.2 ?_
      rw [show encode s ∘ g = fun t ↦ (rep t).2 j from funext hg]
      exact (continuous_apply j).comp (continuous_snd.comp (continuous_subtypeVal.comp hρ))
    rw [← hg, ← hg]
    apply congrArg (encode s)
    funext i
    by_contra hne
    exact hn ⟨fun t ↦ g t i, (continuous_apply i).comp hgc, u, v, hne⟩
  refine no_fin r (fun t ↦ (rep t).1)
    (continuous_fst.comp (continuous_subtypeVal.comp hρ)) (fun u v huv ↦ ?_)
  have he : rep u = rep v := Prod.ext huv (hconst u v)
  exact hbi (hinj (by rw [← hr, ← hr, he]))

private def spaces (r : ℝ) : Set H := V (Mdl r)

private def types (r : ℝ) : Set ℝ :=
  {s | Nonempty (↥(spaces r) ≃ₜ ↥(spaces s))}

private theorem types_countable (r : ℝ) : (types r).Countable := by
  have : {s | Detects (P r) s}.Countable := countable_detects _
  refine this.mono ?_
  rintro s ⟨e⟩
  let i : P r → ↥(spaces r) := fun t ↦ ⟨ι (encode r t),
    Submodule.subset_span (mem_image_of_mem ι (mem_range_self t))⟩
  have hc : Continuous i := (continuous_ι.comp (encode_cont r)).subtype_mk _
  have hi : Injective i := fun _ _ he ↦ encode_inj r (injective_ι (congrArg Subtype.val he))
  exact detects_of_span (fun t ↦ (e (i t)).val)
    (continuous_subtypeVal.comp (e.continuous.comp hc))
    (Subtype.val_injective.comp (e.injective.comp hi)) (fun t ↦ (e (i t)).property)

open Cardinal

private theorem plentiful : Nonempty (ℝ ↪ ↥(range types)) := by
  let I := ↥(range types)
  have hc (a : I) : Countable a.val := by
    obtain ⟨r, hr⟩ := a.property
    rw [← hr]
    exact types_countable r
  have hc' (a : I) : ∃ g : ℝ → ℕ, InjOn g a.val := by
    have := hc a
    obtain ⟨j⟩ := nonempty_embedding_nat a.val
    classical
    refine ⟨fun x ↦ if h : x ∈ a.val then j ⟨x, h⟩ else 0, fun x hx y hy h ↦ ?_⟩
    simp only [dite_eq_left hx, dite_eq_left hy] at h
    exact congrArg Subtype.val (j.injective h)
  choose g hg using hc'
  let f (r : ℝ) : I := ⟨types r, mem_range_self r⟩
  have hf (r : ℝ) : r ∈ (f r).val := ⟨Homeomorph.refl _⟩
  have hi : Injective (fun r ↦ (f r, g (f r) r)) := by
    intro r s h
    obtain ⟨h₁, h₂⟩ := Prod.mk.inj h
    rw [h₁] at h₂
    exact hg (f s) (by rw [← h₁]; exact hf r) (hf s) h₂
  change #ℝ ≤ #I
  have h := mk_le_of_injective hi
  rw [mk_real, mk_prod, lift_id, lift_id, mk_nat] at h
  rw [mk_real]
  exact le_of_not_gt fun hlt ↦ (mul_lt_of_lt aleph0_lt_continuum.le hlt
    aleph0_lt_continuum).not_ge h

/-- The σ-compact real linear subspaces of the separable Hilbert space realize continuum many
distinct homeomorphism types. -/
public theorem proved : DobrowolskiMogilskiContinuumManySigmaCompactPreHilbert := by
  obtain ⟨j⟩ := plentiful
  choose r hr using fun t ↦ (j t).property
  refine ⟨fun t ↦ spaces (r t), fun t ↦ ⟨isPreHilbert_V _, sigmaCompact_V (closed_Mdl _)⟩,
    fun t u htu ⟨e⟩ ↦ htu (j.injective (Subtype.ext ?_))⟩
  rw [← hr t, ← hr u]
  ext s
  exact ⟨fun ⟨d⟩ ↦ ⟨e.symm.trans d⟩, fun ⟨d⟩ ↦ ⟨e.trans d⟩⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp1421
