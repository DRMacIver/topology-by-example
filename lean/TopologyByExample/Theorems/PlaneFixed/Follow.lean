/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneFixed.Comparison
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith

/-!
# Path approximation on a finite slit plane

Use the argument criterion in disks to join points on the same side of a slit.
This permits the approximation of two disjoint connected sets on the graph by
paths with disjoint images.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PlaneFixed

/-! ## Principal differences outside a disk

For two nearby punctures the principal difference of their arguments
lifts continuously outside a fixed disk around their common limit. On a
simple arc, the portions outside the disk can be reached from the endpoints
without coming too close to that limit.
-/

section

open Set Function Filter Topology unitInterval

open Metric

/-- Difference of arguments about two punctures. -/
def phase (p q x : ℂ) := bearing p x - bearing q x

/-- Principal lift of a difference of arguments. -/
def shortPhase (p q x : ℂ) := principal (phase p q x)

@[simp] theorem shortPhase_coe (p q x : ℂ) : (shortPhase p q x : Turn) = phase p q x :=
  principal_coe _

theorem phase_at {p q z : ℂ} (hp : z ≠ p) (hq : z ≠ q) :
    ContinuousAt (phase p q) z := (bearing_at hp).sub (bearing_at hq)

theorem phase_flip {p q z : ℂ} (hp : z ≠ p) (hq : z ≠ q) :
    phase p q z = bearing z p - bearing z q := by
  rw [phase, bearing_flip hp, bearing_flip hq, add_sub_add_right_eq_sub]

theorem shortPhase_far {x p q : ℂ} {r : ℝ} (hp : p ∈ ball x (r / 3))
    (hq : q ∈ ball x (r / 3)) :
    ContinuousOn (shortPhase p q) (ball x r)ᶜ := by
  intro z hz
  have h := le_of_not_gt (show ¬ dist z x < r from hz)
  rw [mem_ball] at hp hq
  have hp' : z ≠ p := by rintro rfl; linarith [show 0 ≤ dist z x from dist_nonneg]
  have hq' : z ≠ q := by rintro rfl; linarith [show 0 ≤ dist z x from dist_nonneg]
  have he : ‖(z - p) - (z - q)‖ ≤ ‖z - p‖ := by
    rw [sub_sub_sub_cancel_left, ← dist_eq_norm, ← dist_eq_norm]
    linarith [dist_triangle_right q p x, dist_triangle z p x]
  have hv : |principal (phase p q z)| < 1 / 4 :=
    acute (sub_ne_zero.mpr hp') (sub_ne_zero.mpr hq') (.inl he)
  exact ((principal_continuousAt (turn_ne_half hv)).comp
    (phase_at hp' hq')).continuousWithinAt

theorem controls_at_ends {a : I → ℂ} (ha : Continuous a) (hi : Injective a)
    {x : ℂ} (h₀ : x ≠ a 0) (h₁ : x ≠ a 1) {r : ℝ} (hr : 0 < r) :
    ∃ L R : Set ℂ, L ⊆ range a ∧ R ⊆ range a ∧
      IsCompact L ∧ IsCompact R ∧ IsPreconnected L ∧ IsPreconnected R ∧ a 0 ∈ L ∧ a 1 ∈ R ∧
      x ∉ L ∪ R ∧ range a \ ball x r ⊆ L ∪ R := by
  by_cases h : x ∈ range a
  · obtain ⟨t, rfl⟩ := h
    have ht : 0 < t := lt_of_le_of_ne t.property.1 (fun e ↦ h₀ (congrArg a e.symm))
    have ht' : t < 1 := lt_of_le_of_ne t.property.2 (fun e ↦ h₁ (congrArg a e))
    obtain ⟨s, u, ⟨hs, hu⟩, e⟩ := (mem_nhds_iff_exists_Ioo_subset' ⟨_, ht⟩ ⟨_, ht'⟩).mp
      (ha.continuousAt (ball_mem_nhds _ hr))
    refine ⟨a '' Iic s, a '' Ici u, image_subset_range _ _, image_subset_range _ _,
      isClosed_Iic.isCompact.image ha, isClosed_Ici.isCompact.image ha,
      isPreconnected_Iic.image _ ha.continuousOn, isPreconnected_Ici.image _ ha.continuousOn,
      mem_image_of_mem _ s.property.1, mem_image_of_mem _ u.property.2, ?_, ?_⟩
    · rintro (⟨_, h, he⟩ | ⟨_, h, he⟩)
      · exact hs.not_ge (hi he ▸ h)
      exact hu.not_ge (hi he ▸ h)
    rintro _ ⟨⟨v, rfl⟩, hv⟩
    rcases le_or_gt v s with h | h
    · exact .inl (mem_image_of_mem _ h)
    exact .inr (mem_image_of_mem _ (le_of_not_gt fun h' ↦ hv (e ⟨h, h'⟩)))
  exact ⟨range a, range a, Subset.rfl, Subset.rfl, isCompact_range ha, isCompact_range ha,
    isPreconnected_range ha, isPreconnected_range ha, mem_range_self _, mem_range_self _,
    fun h' ↦ h (h'.elim id id), fun _ h' ↦ .inl h'.1⟩

theorem preserved_at_ends {a : I → ℂ} (ha : Continuous a) (hi : Injective a)
    {x : ℂ} (h₀ : x ≠ a 0) (h₁ : x ≠ a 1) {r : ℝ} (hr : 0 < r) :
    ∃ V ∈ 𝓝 x, ∀ p ∈ V, ∀ q ∈ V, ∀ u : ℂ → ℝ, ContinuousOn u (range a) →
      (∀ z ∈ range a, (u z : Turn) = phase p q z) →
      u (a 0) = shortPhase p q (a 0) → u (a 1) = shortPhase p q (a 1) →
      EqOn u (shortPhase p q) (range a \ ball x r) := by
  obtain ⟨L, R, hl, hR, hcl, hcr, hpl, hpr, hx, hy, hn, hs⟩ :=
    controls_at_ends ha hi h₀ h₁ hr
  obtain ⟨δ, hδ, hv⟩ := isOpen_iff.mp (hcl.union hcr).isClosed.isOpen_compl x hn
  refine ⟨ball x (δ / 3), ball_mem_nhds _ (by positivity), fun p hp q hq u hu he h h' z hz ↦ ?_⟩
  have hc := (shortPhase_far hp hq).mono
    (show L ∪ R ⊆ (ball x δ)ᶜ from fun _ hz hv' ↦ hv hv' hz)
  rcases hs hz with hj | hj
  · have e := turn_sub_const hpl (hu.mono hl) (hc.mono subset_union_left)
      (fun _ hz ↦ (he _ (hl hz)).trans (shortPhase_coe _ _ _).symm) hj hx
    rw [h, sub_self] at e
    exact sub_eq_zero.mp e
  have e := turn_sub_const hpr (hu.mono hR) (hc.mono subset_union_right)
    (fun _ hz ↦ (he _ (hR hz)).trans (shortPhase_coe _ _ _).symm) hj hy
  rw [h', sub_self] at e
  exact sub_eq_zero.mp e

end

/-! ## The finite graph over the slit plane

Off a finite tree of cuts we keep only the real increments belonging to
that family. The graph closure contains the finite projections of arrivals
and the prescribed banks at compatible points.
-/

section

open Set Function Filter Topology unitInterval

namespace Arms

variable {ι : Type} (A : Arms (Option ι))

/-- The finite projection of the raw increment graph. -/
def record (F : Finset ι) (x : ℂ) : Point ι := freeze F (x, A.raw x)

/-- The graph of increments off the finite tree. -/
def graph (F : Finset ι) := A.record F '' (A.cuts F)ᶜ

/-- Points in the graph closure over the truncated domain. -/
def arrivals (F : Finset ι) := Prod.fst ⁻¹' A.core ∩ closure (A.graph F)

/-- The point of the graph closure specified by an admissible bank. -/
def bank (F : Finset ι) (b : ι → ℝ) (x : ℂ) := freeze F (shift b (A.lift x))

variable {A} {x : ℂ} {F : Finset ι} {b c : ι → ℝ} {y z : Point ι}

theorem graph_mem (hx : x ∉ A.cuts F) : A.record F x ∈ A.graph F :=
  mem_image_of_mem _ hx

theorem graph_off (hy : y ∈ A.graph F) : y.1 ∉ A.cuts F := by
  obtain ⟨_, h, rfl⟩ := hy
  exact h

theorem graph_eq (hy : y ∈ A.graph F) : A.record F y.1 = y := by
  obtain ⟨_, _, rfl⟩ := hy
  rfl

theorem graph_injective (A : Arms (Option ι)) (F : Finset ι) : InjOn Prod.fst (A.graph F) := by
  intro y hy z hz he
  exact (graph_eq hy).symm.trans ((congrArg (A.record F) he).trans (graph_eq hz))

theorem record_value {i : ι} (hi : i ∈ F) (A : Arms (Option ι)) (x : ℂ) :
    (A.record F x).2 i = A.raw x i := freeze_of_mem hi _

theorem bank_value {i : ι} (hi : i ∈ F) (A : Arms (Option ι)) (b : ι → ℝ) (x : ℂ) :
    (A.bank F b x).2 i = A.canonical x i + b i := freeze_of_mem hi _

theorem bank_congr (h : ∀ i ∈ F, b i = c i) :
    A.bank F b x = A.bank F c x :=
  freeze_eq rfl fun i hi ↦ congrArg (A.canonical x i + ·) (h i hi)

theorem bank_inj {w : ℂ} (he : A.bank F b x = A.bank F c w) :
    ∀ i ∈ F, b i = c i := by
  have ht : x = w := congrArg Prod.fst he
  intro i hi
  have hv := congrArg (fun v : Point ι ↦ v.2 i) he
  rw [A.bank_value hi, A.bank_value hi, ht] at hv
  exact add_left_cancel hv

theorem record_continuous (A : Arms (Option ι)) (F : Finset ι) :
    ContinuousOn (A.record F) (A.cuts F)ᶜ := by
  refine continuousOn_id.prodMk (continuousOn_pi.mpr fun i ↦ ?_)
  by_cases hi : i ∈ F
  · refine ((change_continuousOn (A.cut none (some i)).continuous).mono
      (compl_subset_compl.mpr (A.trace_cuts hi))).congr ?_
    exact fun x _ ↦ A.record_value hi x
  refine (continuousOn_const (c := (0 : ℝ))).congr ?_
  intro x _
  exact ite_eq_right hi

theorem bank_along (A : Arms (Option ι)) (F : Finset ι) (b : ι → ℝ) :
    Along A.core (A.bank F b) :=
  fun p hp hs ↦ (continuous_freeze F).comp_continuousOn
    ((continuous_shift b).comp_continuousOn (A.lift_along p hp hs))

theorem freeze_graph (A : Arms (Option ι)) (F : Finset ι) :
    MapsTo (freeze F) ((fun z ↦ (z, A.raw z)) '' A.carrierᶜ) (A.graph F) := by
  rintro _ ⟨x, hx, rfl⟩
  exact graph_mem (fun h ↦ hx (A.cuts_le F h))

theorem Z_arrival (hy : y ∈ A.Z) (F : Finset ι) : freeze F y ∈ A.arrivals F :=
  ⟨A.base_core (A.proj_Z (y := y) hy), ((A.freeze_graph F).closure (continuous_freeze F)) hy.2⟩

theorem compatible_arrival (h : x ∈ A.compatible F b) : A.bank F b x ∈ A.arrivals F := by
  obtain ⟨hx, c, ⟨U, ⟨hs, hu⟩, ht⟩, he⟩ := h
  rw [← bank_congr he]
  exact ⟨hx, ((A.freeze_graph F).closure (continuous_freeze F))
    (mem_graph_closure.mpr ⟨U, hs, hu, tendsto_pi_nhds.mpr ht⟩)⟩

theorem piece_arrival (h : y ∈ A.piece F b) : freeze F (shift b y) ∈ A.arrivals F := by
  obtain ⟨a, _, he, hz⟩ := piece_shift h
  have hv : freeze F (shift a y) = freeze F (shift b y) :=
    freeze_eq rfl fun i hi ↦ congrArg (y.2 i + ·) (he i hi)
  exact hv ▸ Z_arrival hz F

end Arms

end

/-! ## Local connectivity on one side of a finite tree

Given two nearby points with nearby increment vectors, lift their difference
of arguments on the tree. Normalizing at the anchor gives the principal
difference at every tip. The lift therefore agrees with the principal
difference outside a prescribed disk, furnishing the angular test for joining
the two points inside the disk off the tree.
-/

section

open Set Function Filter Topology unitInterval

namespace Arms

open Metric

variable {ι : Type} {A : Arms (Option ι)} {F : Finset ι} {y z : Point ι} {x : ℂ}

theorem graph_value (hy : y ∈ A.graph F) {i : ι} (hi : i ∈ F) :
    y.2 i = A.raw y.1 i := by
  obtain ⟨_, _, rfl⟩ := hy
  exact A.record_value hi _

theorem anchor_cuts (A : Arms (Option ι)) (h : F.Nonempty) : A.tip none ∈ A.cuts F := by
  obtain ⟨i, hi⟩ := h
  exact A.trace_cuts hi A.cut_source

theorem tip_cuts (A : Arms (Option ι)) {i : ι} (hi : i ∈ F) :
    A.tip (some i) ∈ A.cuts F := A.trace_cuts hi A.cut_target

theorem angle_on_cuts (A : Arms (Option ι)) (hx : x ∉ A.cuts F) :
    LiftsOn (fun z ↦ bearing z x) (A.cuts F) :=
  (A.cuts_props F).2.2 (A.cuts_compact F).isClosed Subset.rfl
    (fun z hz ↦ (bearing_in (show x ≠ z from fun e ↦ hx (e ▸ hz))).continuousWithinAt)

/-- The normalized difference has prescribed endpoint values on each cut. -/
theorem normalized_phase (hf : F.Nonempty) (hy : y ∈ A.graph F) (hz : z ∈ A.graph F) :
    ∃ u : ℂ → ℝ, ContinuousOn u (A.cuts F) ∧
      (∀ t ∈ A.cuts F, (u t : Turn) = phase y.1 z.1 t) ∧
      u (A.tip none) = shortPhase y.1 z.1 (A.tip none) ∧
      ∀ i ∈ F, u (A.tip (some i)) = y.2 i - z.2 i + shortPhase y.1 z.1 (A.tip none) := by
  obtain ⟨f, hfc, he⟩ := A.angle_on_cuts (graph_off hy)
  obtain ⟨g, hgc, he'⟩ := A.angle_on_cuts (graph_off hz)
  let o := A.tip none
  let u (t : ℂ) := (f t - g t) - (f o - g o) + shortPhase y.1 z.1 o
  have hv (t) (ht : t ∈ A.cuts F) : ((f t - g t : ℝ) : Turn) = phase y.1 z.1 t := by
    rw [AddCircle.coe_sub, he _ ht, he' _ ht,
      phase_flip (z := t) (p := y.1) (q := z.1)
        (fun e ↦ graph_off hy (e ▸ ht)) (fun e ↦ graph_off hz (e ▸ ht))]
  refine ⟨u, ((hfc.sub hgc).sub continuousOn_const).add continuousOn_const, ?_,
    by simp [u, o], fun i hi ↦ ?_⟩
  · intro t ht
    dsimp only [u]
    rw [AddCircle.coe_add, AddCircle.coe_sub, hv t ht, hv o (A.anchor_cuts hf),
      shortPhase_coe, sub_add_cancel]
  rw [graph_value hy hi, graph_value hz hi, raw, raw,
    A.change_eq hfc he (A.trace_cuts hi), A.change_eq hgc he' (A.trace_cuts hi)]
  unfold u o
  abel

theorem near_phase {T : Type*} {l : Filter T} {p q : T → ℂ} {t : ℂ}
    (hp : Tendsto p l (𝓝 x)) (hq : Tendsto q l (𝓝 x)) (ht : t ≠ x) :
    Tendsto (fun w ↦ shortPhase (p w) (q w) t) l (𝓝 0) := by
  have h := ((bearing_in ht).tendsto.comp hp).sub ((bearing_in ht).tendsto.comp hq)
  rw [sub_self] at h
  simpa only [comp_def, shortPhase, phase, principal_zero] using
    principal_continuousAt_zero.tendsto.comp h

theorem tips_normalize (hy : y.1 ∈ A.core) (F : Finset ι) :
    ∀ᶠ w : Point ι × Point ι in 𝓝 (y, y), ∀ i ∈ F,
      let t := w.1.2 i - w.2.2 i + shortPhase w.1.1 w.2.1 (A.tip none)
      (t : Turn) = phase w.1.1 w.2.1 (A.tip (some i)) →
        t = shortPhase w.1.1 w.2.1 (A.tip (some i)) := by
  have h (i) := near_phase (continuous_fst.fst.tendsto (y, y))
    (continuous_snd.fst.tendsto (y, y)) (t := A.tip i)
    (fun e ↦ A.tip_not_core _ (e.symm ▸ hy))
  refine (eventually_all_finset F).mpr fun i _ ↦ ?_
  have hh := ((((continuous_apply i).comp continuous_fst.snd).tendsto (y, y)).sub
    (((continuous_apply i).comp continuous_snd.snd).tendsto (y, y))).add (h none)
  simp only [comp_apply, sub_self, add_zero] at hh
  filter_upwards [eventually_turn_eq hh (h (some i))] with w hw
  exact fun he ↦ hw (he.trans (shortPhase_coe _ _ _).symm)

theorem agree_outside (hy : y.1 ∈ A.core) (F : Finset ι) (hf : F.Nonempty)
    {r : ℝ} (hr : 0 < r) :
    ∀ᶠ w : Point ι × Point ι in 𝓝 (y, y), w.1 ∈ A.graph F → w.2 ∈ A.graph F →
      ∃ u : ℂ → ℝ, ContinuousOn u (A.cuts F) ∧
        (∀ t ∈ A.cuts F, (u t : Turn) = phase w.1.1 w.2.1 t) ∧
        EqOn u (shortPhase w.1.1 w.2.1) (A.cuts F \ ball y.1 r) := by
  have hh : ∀ᶠ w : Point ι × Point ι in 𝓝 (y, y), ∀ i ∈ F,
      ∀ u : ℂ → ℝ, ContinuousOn u (A.trace i) →
        (∀ t ∈ A.trace i, (u t : Turn) = phase w.1.1 w.2.1 t) →
        u (A.tip none) = shortPhase w.1.1 w.2.1 (A.tip none) →
        u (A.tip (some i)) = shortPhase w.1.1 w.2.1 (A.tip (some i)) →
        EqOn u (shortPhase w.1.1 w.2.1) (A.trace i \ ball y.1 r) := by
    refine (eventually_all_finset F).mpr fun i _ ↦ ?_
    obtain ⟨V, hv, he⟩ := preserved_at_ends (A.cut none (some i)).continuous
      (A.cut_inj anchor_ne) (x := y.1)
      (by rw [Path.source]; exact fun e ↦ A.tip_not_core _ (e ▸ hy))
      (by rw [Path.target]; exact fun e ↦ A.tip_not_core _ (e ▸ hy)) hr
    filter_upwards [(continuous_fst.fst.tendsto (y, y)) hv,
      (continuous_snd.fst.tendsto (y, y)) hv] with w hp hq
    simpa only [Path.source, Path.target, trace] using he _ hp _ hq
  filter_upwards [hh, tips_normalize hy F] with w hw hw' hp hq
  obtain ⟨u, hu, he, ho, hi⟩ := normalized_phase hf hp hq
  refine ⟨u, hu, he, ?_⟩
  intro t ht
  obtain ⟨i, hF, hi'⟩ : ∃ i ∈ F, t ∈ A.trace i := by
    rcases ht.1 with h | h
    · obtain ⟨i, hF⟩ := hf
      exact ⟨i, hF, h.symm ▸ A.root_trace _⟩
    obtain ⟨i, hF, hi⟩ := mem_iUnion₂.mp h
    exact ⟨i, hF, hi⟩
  have h' : u (A.tip (some i)) = shortPhase w.1.1 w.2.1 (A.tip (some i)) := by
    rw [hi _ hF]
    exact hw' i hF (by rw [← hi _ hF]; exact he _ (A.tip_cuts hF))
  exact hw i hF u (hu.mono (A.trace_cuts hF)) (fun _ hz ↦ he _ (A.trace_cuts hF hz))
    ho h' ⟨hi', ht.2⟩

/-- Sufficiently close projected points of the graph can be joined within
a prescribed disk while missing the cuts. -/
theorem joined_in_disk (hy : y.1 ∈ A.core) (hf : F.Nonempty) {r : ℝ} (hr : 0 < r) :
    ∀ᶠ w : Point ι × Point ι in 𝓝 (y, y), w.1 ∈ A.graph F → w.2 ∈ A.graph F →
      JoinedIn (ball y.1 r \ A.cuts F) w.1.1 w.2.1 := by
  have hr' : 0 < r / 3 := by positivity
  have hm : ball y.1 (r / 3) ⊆ ball y.1 r := ball_subset_ball (by linarith)
  filter_upwards [agree_outside hy F hf hr, (continuous_fst.fst.tendsto (y, y))
    (ball_mem_nhds _ hr'), (continuous_snd.fst.tendsto (y, y)) (ball_mem_nhds _ hr')]
    with w h hp hq hp' hq'
  obtain ⟨u, hu, he, hh⟩ := h hp' hq'
  have hc := (A.cuts_compact F).isClosed
  obtain ⟨v, hv, hv', hv''⟩ :=
    glue hc isOpen_ball.isClosed_compl hu (shortPhase_far hp hq) hh
  apply joined_of_lift (isOpen_ball.sdiff hc) ((isBounded_ball).subset sdiff_subset)
    ⟨hm hp, graph_off hp'⟩ ⟨hm hq, graph_off hq'⟩
  rw [show (ball y.1 r \ A.cuts F)ᶜ = A.cuts F ∪ (ball y.1 r)ᶜ by grind]
  refine ⟨v, hv, fun t ht ↦ ?_⟩
  rcases ht with ht | ht
  · rw [hv' ht]
    exact he _ ht
  rw [hv'' ht]
  exact shortPhase_coe _ _ _

end Arms

end

/-! ## Following arrivals by paths on the graph

A small path avoiding the cuts stays near the required graph value once
one of its endpoints has that value approximately. Along the path the change
in each increment is computed by a continuous local argument.
-/

section

open Set Function Filter Topology unitInterval

/-- Every neighborhood contains paths in the designated set joining all its
points in a sufficiently small neighborhood. -/
def ReachableAt {X : Type*} [TopologicalSpace X] (R : Set X) (x : X) : Prop :=
  x ∈ closure R ∧ ∀ U, IsOpen U → x ∈ U → ∃ V, IsOpen V ∧ x ∈ V ∧
    ∀ p ∈ R ∩ V, ∀ q ∈ R ∩ V, JoinedIn (R ∩ U) p q

namespace Arms

open Metric

variable {ι : Type} (A : Arms (Option ι))

/-- Local argument for the endpoints of a cut. -/
def localChange (x : ℂ) (i : ι) := stepAngle (A.tip none) (A.tip (some i)) x

/-- Transport a finite increment vector using the local arguments. -/
def adjust (F : Finset ι) (x : ℂ) (w : Point ι × ℂ) :=
  freeze F (w.2, fun i ↦ w.1.2 i - A.localChange x i w.1.1 + A.localChange x i w.2)

variable {A} {x p q : ℂ} {F : Finset ι} {y : Point ι} {U : Set (Point ι)}

theorem localChange_cont (hx : x ∈ A.core) (i : ι) :
    ∀ᶠ z in 𝓝 x, ContinuousAt (A.localChange x i) z :=
  stepAngle_eventually (fun e ↦ A.tip_not_core _ (e ▸ hx))
    (fun e ↦ A.tip_not_core _ (e ▸ hx))

theorem adjust_near (hy : y ∈ A.arrivals F) :
    Tendsto (A.adjust F y.1) (𝓝 (y, y.1)) (𝓝 y) := by
  have hx : y.1 ∈ A.core := hy.1
  have ht : ContinuousAt (A.adjust F y.1) (y, y.1) := by
    apply (continuous_freeze F).continuousAt.comp
      (f := fun w : Point ι × ℂ ↦ (w.2, fun i ↦ w.1.2 i - A.localChange y.1 i w.1.1 +
        A.localChange y.1 i w.2))
    refine continuousAt_snd.prodMk (continuousAt_pi.mpr fun i ↦ ?_)
    have hc := (localChange_cont hx i).self_of_nhds
    exact (((continuous_apply i).comp continuous_fst.snd).continuousAt.sub
      (hc.comp (f := fun w : Point ι × ℂ ↦ w.1.1) continuous_fst.fst.continuousAt)).add
      (hc.comp (f := Prod.snd) continuousAt_snd)
  have he : freeze F y = y := by
    refine closure_minimal (t := {z | freeze F z = id z}) ?_
      (isClosed_eq (continuous_freeze F) continuous_id) hy.2
    rintro _ ⟨z, _, rfl⟩
    exact freeze_eq rfl fun _ hi ↦ A.record_value hi z
  have e : A.adjust F y.1 (y, y.1) = y := by
    simp only [adjust, localChange, stepAngle_self, sub_zero, add_zero]
    exact he
  unfold ContinuousAt at ht
  rwa [e] at ht

theorem adjust_eq {D : Set ℂ} (hd : D ⊆ (A.cuts F)ᶜ) (hc : IsPreconnected D)
    (he : ∀ i ∈ F, ContinuousOn (A.localChange x i) D)
    (hp : p ∈ D) (hq : q ∈ D) : A.adjust F x (A.record F p, q) = A.record F q := by
  refine freeze_eq rfl (fun i hi ↦ ?_)
  let g := A.localChange x i
  let c := principal (phase (A.tip (some i)) (A.tip none) x)
  have hs : D ⊆ (A.trace i)ᶜ := hd.trans (compl_subset_compl.mpr (A.trace_cuts hi))
  have hh : ∀ z ∈ D, (A.raw z i : Turn) = ((g z + c : ℝ) : Turn) := by
    intro z hz
    rw [raw, change_coe (A.cut none (some i)).continuous (hs hz), Path.target, Path.source,
      AddCircle.coe_add]
    simp only [g, c, localChange, stepAngle_coe, principal_coe, phase, sub_add_cancel]
  have ht := turn_sub_const hc ((change_continuousOn (A.cut none (some i)).continuous).mono hs)
    ((he _ hi).add (continuousOn_const (c := c))) hh hp hq
  change (A.record F p).2 i - g p + g q = A.raw q i
  rw [A.record_value hi]
  change A.raw p i - (g p + c) = A.raw q i - (g q + c) at ht
  rw [← sub_sub, ← sub_sub] at ht
  exact eq_sub_iff_add_eq.mp (sub_left_inj.mp ht)

theorem graph_reachable (hy : y ∈ A.arrivals F) (hf : F.Nonempty) :
    ReachableAt (A.graph F) y := by
  refine ⟨hy.2, fun U ho hu ↦ ?_⟩
  obtain ⟨P, Q, hP, hp, hQ, hq, hm⟩ :=
    mem_nhds_prod_iff'.mp (adjust_near hy (ho.mem_nhds hu))
  have hv := (eventually_all_finset F).mpr (fun i _ ↦ localChange_cont
    (show y.1 ∈ A.core from hy.1) i)
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp (inter_mem (hQ.mem_nhds hq) hv)
  obtain ⟨V, W, hV, hyV, hW, hyW, hh⟩ := mem_nhds_prod_iff'.mp
    (joined_in_disk (show y.1 ∈ A.core from hy.1) hf hr)
  refine ⟨P ∩ V ∩ W, (hP.inter hV).inter hW, ⟨⟨hp, hyV⟩, hyW⟩, fun u hu v hv ↦ ?_⟩
  obtain ⟨p, h⟩ := hh (a := (u, v)) ⟨hu.2.1.2, hv.2.2⟩ hu.1 hv.1
  have hd : range p ⊆ (A.cuts F)ᶜ := range_subset_iff.mpr fun t ↦ (h t).2
  have he (i) (hi : i ∈ F) : ContinuousOn (A.localChange y.1 i) (range p) := by
    rintro _ ⟨t, rfl⟩
    exact ((hs (h t).1).2 i hi).continuousWithinAt
  have hm' : JoinedIn (range p) u.1 v.1 := ⟨p, fun t ↦ mem_range_self _⟩
  have hj := hm'.map ((A.record_continuous F).mono hd)
  rw [graph_eq hu.1, graph_eq hv.1] at hj
  apply hj.mono
  rintro _ ⟨z, hz, rfl⟩
  refine ⟨graph_mem (hd hz), ?_⟩
  rw [← adjust_eq hd (isPreconnected_range p.continuous) he ⟨0, p.source⟩ hz, graph_eq hu.1]
  obtain ⟨t, rfl⟩ := hz
  exact hm (a := (u, p t)) ⟨hu.2.1.1, (hs (h t).1).1⟩

end Arms

end

/-! ## Approximating connected sets by paths

At a point of a connected set near a path image, path accessibility relative
to a given open neighborhood is locally constant. This allows a path to be
drawn within that neighborhood between two prescribed open sets.
-/

section

open Set Function Filter Topology unitInterval

variable {X : Type*} [TopologicalSpace X] {R C P Q U : Set X}

/-- Existence of a path in the given set joining two target sets. -/
def Spans (R P Q : Set X) : Prop := ∃ x ∈ P, ∃ y ∈ Q, JoinedIn R x y

theorem Spans.mono {S : Set X} (h : Spans R P Q) (hs : R ⊆ S) : Spans S P Q := by
  obtain ⟨x, hx, y, hy, he⟩ := h
  exact ⟨x, hx, y, hy, he.mono hs⟩

theorem Spans.compact (h : Spans R P Q) : ∃ S ⊆ R, IsCompact S ∧ Spans S P Q := by
  obtain ⟨x, hx, y, hy, p, hp⟩ := h
  exact ⟨range p, range_subset_iff.mpr hp, isCompact_range p.continuous,
    x, hx, y, hy, p, fun _ ↦ mem_range_self _⟩

theorem Spans.image {Y : Type*} [TopologicalSpace Y] {S T : Set Y} {f : X → Y}
    (h : Spans R (f ⁻¹' S) (f ⁻¹' T)) (hf : Continuous f) : Spans (f '' R) S T := by
  obtain ⟨x, hx, y, hy, he⟩ := h
  exact ⟨_, hx, _, hy, he.map hf.continuousOn⟩

/-- A connected set approachable by paths in a specified set. -/
structure Traceable (R C : Set X) : Prop where
  /-- The set to be approximated is compact. -/
  compact : IsCompact C
  /-- The set to be approximated is preconnected. -/
  preconnected : IsPreconnected C
  /-- At each point sufficiently near approximations can be locally joined. -/
  reach : ∀ x ∈ C, ReachableAt R x

theorem Traceable.approx (h : Traceable R C) (hu : IsOpen U) (hs : C ⊆ U)
    (hp : IsOpen P) (hx : (C ∩ P).Nonempty) (hq : IsOpen Q) (hy : (C ∩ Q).Nonempty) :
    Spans (R ∩ U) P Q := by
  let B := {x | ∃ p ∈ P, JoinedIn (R ∩ U) p x}
  let V := (closure B)ᶜ
  let W := (closure (R \ B))ᶜ
  have hd (x) (hx : x ∈ C) (h' : x ∈ closure B) : x ∈ W := by
    obtain ⟨T, ht, hx', he⟩ := (h.reach x hx).2 U hu (hs hx)
    obtain ⟨z, hz, p, hp, hj⟩ := mem_closure_iff.mp h' T ht hx'
    intro hn
    obtain ⟨w, hw, hr, ho⟩ := mem_closure_iff.mp hn T ht hx'
    exact ho ⟨p, hp, hj.trans (he z ⟨hj.target_mem.1, hz⟩ w ⟨hr, hw⟩)⟩
  have hc : C ⊆ V ∪ W := fun x hx ↦ or_iff_not_imp_left.mpr fun hn ↦
    hd x hx (not_not.mp hn)
  obtain ⟨x, hx, hxp⟩ := hx
  have hw : x ∈ W := by
    intro hn
    obtain ⟨z, ⟨hz, hzu⟩, hzr, hzb⟩ :=
      mem_closure_iff.mp hn _ (hp.inter hu) ⟨hxp, hs hx⟩
    exact hzb ⟨z, hz, JoinedIn.refl ⟨hzr, hzu⟩⟩
  obtain ⟨y, hy, hyq⟩ := hy
  have hv : y ∈ closure B := by
    by_contra hn
    obtain ⟨z, hz, hv, hw⟩ := h.preconnected V W isClosed_closure.isOpen_compl
      isClosed_closure.isOpen_compl hc ⟨y, hy, hn⟩ ⟨x, hx, hw⟩
    have hs : R ⊆ closure B ∪ closure (R \ B) := fun a ha ↦ by
      by_cases e : a ∈ B
      · exact .inl (subset_closure e)
      exact .inr (subset_closure ⟨ha, e⟩)
    exact (closure_minimal hs (isClosed_closure.union isClosed_closure)
      (h.reach z hz).1).elim hv hw
  obtain ⟨z, hz, p, hp', he⟩ := mem_closure_iff.mp hv Q hq hyq
  exact ⟨p, hp', z, hz, he⟩

end

/-! ## Two disjoint path approximations

Start with disjoint central continua and two end continua attached to each.
The end continua on opposite sides are disjoint from one another, and avoid
the set in which the actual paths must lie. Approximate the central continua
first. Approximate the ends after removing the compact path already used
on the opposite side.
-/

section

open Set Function Filter Topology unitInterval

variable {X : Type*} [TopologicalSpace X]
  {R M L N P Q U W : Set X}

/-- A traceable end meeting a central continuum. -/
structure EndPiece (R M L P : Set X) : Prop where
  /-- The end can be traced in the desired set. -/
  good : Traceable R L
  /-- The end itself is outside that set. -/
  avoids : Disjoint L R
  /-- There is a common point. -/
  meets : (M ∩ L).Nonempty
  /-- The target is open. -/
  open_target : IsOpen P
  /-- The end meets its target. -/
  hits : (L ∩ P).Nonempty

/-- Two ends attached to one central continuum. -/
structure Frame (R M L N P Q : Set X) : Prop where
  /-- Central continuum. -/
  middle : Traceable R M
  /-- First end. -/
  left : EndPiece R M L P
  /-- Second end. -/
  right : EndPiece R M N Q

variable [T2Space X]

theorem EndPiece.prepare (h : EndPiece R M L P)
    (hu : IsOpen U) (hs : M ⊆ U) (hw : IsOpen W) (ht : L ⊆ W) :
    ∃ G, IsOpen G ∧ (M ∩ G).Nonempty ∧
      ∀ B ⊆ R, IsCompact B → Disjoint U B →
      ∀ x ∈ R ∩ G, ∃ y ∈ P, JoinedIn ((R ∩ W) \ B) x y := by
  obtain ⟨z, hm, hl⟩ := h.meets
  obtain ⟨G, hg, hz, he⟩ := (h.good.reach z hl).2 _ (hu.inter hw) ⟨hs hm, ht hl⟩
  refine ⟨G, hg, ⟨z, hm, hz⟩, fun B hb hc hd x hx ↦ ?_⟩
  have h' : L ⊆ W \ B := fun _ hy ↦
    ⟨ht hy, fun e ↦ disjoint_left.mp h.avoids hy (hb e)⟩
  obtain ⟨u, hgu, y, hy, hxy⟩ :=
    h.good.approx (hw.sdiff hc.isClosed) h' hg ⟨z, hl, hz⟩ h.open_target h.hits
  refine ⟨y, hy, (he _ hx u ⟨hxy.source_mem.1, hgu⟩).mono ?_ |>.trans (hxy.mono ?_)⟩
  · exact fun _ hv ↦ ⟨⟨hv.1, hv.2.2⟩, fun e ↦ disjoint_left.mp hd hv.2.1 e⟩
  exact fun _ hv ↦ ⟨⟨hv.1, hv.2.1⟩, hv.2.2⟩

theorem Frame.prepare (h : Frame R M L N P Q)
    (hu : IsOpen U) (hs : M ⊆ U) (hw : IsOpen W) (ht : L ∪ N ⊆ W) :
    ∃ C ⊆ R ∩ U, IsCompact C ∧ ∀ B ⊆ R, IsCompact B → Disjoint U B →
      Spans (C ∪ ((R ∩ W) \ B)) P Q := by
  obtain ⟨G, hg, hg', hG⟩ := h.left.prepare hu hs hw (subset_union_left.trans ht)
  obtain ⟨H, hh, hh', hH⟩ := h.right.prepare hu hs hw (subset_union_right.trans ht)
  obtain ⟨C, hc, hk, x, hx, y, hy, hxy⟩ := (h.middle.approx hu hs hg hg' hh hh').compact
  refine ⟨C, hc, hk, fun B hb hB hd ↦ ?_⟩
  obtain ⟨p, hp, he⟩ := hG _ hb hB hd x ⟨(hc hxy.source_mem).1, hx⟩
  obtain ⟨q, hq, he'⟩ := hH _ hb hB hd y ⟨(hc hxy.target_mem).1, hy⟩
  exact ⟨p, hp, q, hq, (he.symm.mono subset_union_right).trans
    ((hxy.mono subset_union_left).trans (he'.mono subset_union_right))⟩

variable {M' L' N' P' Q' O O' : Set X}

/-- Simultaneously trace the two frames, separating all points of one path
from all points of the other. -/
theorem Frame.pair [NormalSpace X] (h : Frame R M L N P Q) (h' : Frame R M' L' N' P' Q')
    (hd : Disjoint M M') (he : Disjoint (L ∪ N) (L' ∪ N')) (ho : IsOpen O)
    (hs : M ∪ (L ∪ N) ⊆ O) (ho' : IsOpen O') (hs' : M' ∪ (L' ∪ N') ⊆ O') :
    ∃ S T, S ⊆ R ∩ O ∧ T ⊆ R ∩ O' ∧ Disjoint S T ∧ Spans S P Q ∧ Spans T P' Q' := by
  obtain ⟨U, V, hu, hv, hm, hm', huv⟩ :=
    normal_separation h.middle.compact.isClosed h'.middle.compact.isClosed hd
  obtain ⟨W, Y, hw, hy, hl, hl', hwy⟩ :=
    normal_separation (h.left.good.compact.union h.right.good.compact).isClosed
      (h'.left.good.compact.union h'.right.good.compact).isClosed he
  obtain ⟨C, hc, hC, hc'⟩ := h.prepare (hu.inter ho) (subset_inter hm (subset_union_left.trans hs))
    (hw.inter ho) (subset_inter hl (subset_union_right.trans hs))
  obtain ⟨B, hb, hB, hb'⟩ := h'.prepare (hv.inter ho')
    (subset_inter hm' (subset_union_left.trans hs')) (hy.inter ho')
    (subset_inter hl' (subset_union_right.trans hs'))
  refine ⟨_, _, ?_, ?_, ?_, hc' B (hb.trans inter_subset_left) hB
    (huv.mono inter_subset_left (hb.trans (inter_subset_right.trans inter_subset_left))),
    hb' C (hc.trans inter_subset_left) hC
    (huv.symm.mono inter_subset_left (hc.trans (inter_subset_right.trans inter_subset_left)))⟩
  · rintro x (hx | hx)
    · exact ⟨(hc hx).1, (hc hx).2.2⟩
    exact ⟨hx.1.1, hx.1.2.2⟩
  · rintro x (hx | hx)
    · exact ⟨(hb hx).1, (hb hx).2.2⟩
    exact ⟨hx.1.1, hx.1.2.2⟩
  apply disjoint_left.mpr
  rintro x (hx | hx) (hx' | hx')
  · exact disjoint_left.mp huv (hc hx).2.1 (hb hx').2.1
  · exact hx'.2 hx
  · exact hx.2 hx'
  exact disjoint_left.mp hwy hx.1.2.1 hx'.1.2.1

end

end TopologyByExample.PlaneFixed
