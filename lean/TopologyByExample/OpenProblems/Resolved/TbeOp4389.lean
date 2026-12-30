/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.SetTheory.Ordinal.Basic

/-!
# Uniform approximation by locally delta-convex functions

Every continuous real function on a convex subset of a real normed space is a uniform limit of
locally delta-convex functions. This answers both questions of Kashimoto's article affirmatively.

The key point is a covering lemma: for every `r > 0` there are countably many families of
nonnegative functions, each a difference of continuous convex functions on the whole space, such
that every family has discrete positivity sets, every positivity set lies in a ball of radius `r`,
and the positivity sets cover the `r`-neighbourhood of a given linear span. It is proved by
induction on the cardinality of a spanning set, using that the distance to a linear subspace is a
convex function. A standard disjointification then gives a locally finite partition of unity by
locally delta-convex functions.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology Metric Cardinal TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Resolved.TbeOp4389

variable {X : Type} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- A difference of two continuous convex functions on the whole space. -/
private def IsDC (g : X → ℝ) : Prop :=
  ∃ a b : X → ℝ, ConvexOn ℝ univ a ∧ ConvexOn ℝ univ b ∧ Continuous a ∧ Continuous b ∧
    ∀ x, g x = a x - b x

private theorem isDC_of_convex {a : X → ℝ} (ha : ConvexOn ℝ univ a) (hc : Continuous a) :
    IsDC a :=
  ⟨a, fun _ ↦ 0, ha, convexOn_const 0 convex_univ, hc, continuous_const, fun _ ↦ by simp⟩

private theorem isDC_const (c : ℝ) : IsDC (fun _ : X ↦ c) :=
  isDC_of_convex (convexOn_const c convex_univ) continuous_const

private theorem IsDC.continuous {g : X → ℝ} (hg : IsDC g) : Continuous g := by
  obtain ⟨a, b, -, -, ha, hb, h⟩ := hg
  rw [funext h]
  exact ha.sub hb

private theorem IsDC.add {f g : X → ℝ} (hf : IsDC f) (hg : IsDC g) :
    IsDC (fun x ↦ f x + g x) := by
  obtain ⟨a, b, ha, hb, ca, cb, h⟩ := hf
  obtain ⟨c, d, hc, hd, cc, cd, h'⟩ := hg
  exact ⟨fun x ↦ a x + c x, fun x ↦ b x + d x, ha.add hc, hb.add hd, ca.add cc, cb.add cd,
    fun x ↦ by simp only [h, h']; ring⟩

private theorem IsDC.neg {f : X → ℝ} (hf : IsDC f) : IsDC (fun x ↦ -f x) := by
  obtain ⟨a, b, ha, hb, ca, cb, h⟩ := hf
  exact ⟨b, a, hb, ha, cb, ca, fun x ↦ by simp only [h]; ring⟩

private theorem IsDC.sub {f g : X → ℝ} (hf : IsDC f) (hg : IsDC g) :
    IsDC (fun x ↦ f x - g x) := by
  simpa only [sub_eq_add_neg] using hf.add hg.neg

private theorem IsDC.const_mul {f : X → ℝ} (hf : IsDC f) (c : ℝ) :
    IsDC (fun x ↦ c * f x) := by
  have key : ∀ d : ℝ, 0 ≤ d → IsDC (fun x ↦ d * f x) := by
    intro d hd
    obtain ⟨a, b, ha, hb, ca, cb, h⟩ := hf
    exact ⟨fun x ↦ d * a x, fun x ↦ d * b x, ha.smul hd, hb.smul hd, continuous_const.mul ca,
      continuous_const.mul cb, fun x ↦ by simp only [h]; ring⟩
  rcases le_total 0 c with hc | hc
  · exact key c hc
  · simpa only [neg_mul, neg_neg] using (key (-c) (neg_nonneg.2 hc)).neg

private theorem IsDC.max {f g : X → ℝ} (hf : IsDC f) (hg : IsDC g) :
    IsDC (fun x ↦ max (f x) (g x)) := by
  obtain ⟨a, b, ha, hb, ca, cb, h⟩ := hf
  obtain ⟨c, d, hc, hd, cc, cd, h'⟩ := hg
  refine ⟨fun x ↦ Max.max (a x + d x) (c x + b x), fun x ↦ b x + d x, (ha.add hd).sup (hc.add hb),
    hb.add hd, (ca.add cd).max (cc.add cb), cb.add cd, fun x ↦ ?_⟩
  simp only [h, h']
  rw [← max_sub_sub_right]
  congr 1 <;> ring

private theorem IsDC.min {f g : X → ℝ} (hf : IsDC f) (hg : IsDC g) :
    IsDC (fun x ↦ min (f x) (g x)) := by
  simpa only [max_neg_neg, neg_neg] using (hf.neg.max hg.neg).neg

private theorem convexOn_infDist (W : Submodule ℝ X) :
    ConvexOn ℝ univ (fun x ↦ infDist x (W : Set X)) := by
  refine ⟨convex_univ, fun x _ y _ s t hs ht hst ↦ ?_⟩
  have hne : (W : Set X).Nonempty := ⟨0, W.zero_mem⟩
  refine le_of_forall_pos_le_add fun ε hε ↦ ?_
  obtain ⟨u, hu, hxu⟩ := (infDist_lt_iff hne).1 (lt_add_of_pos_right (infDist x (W : Set X)) hε)
  obtain ⟨v, hv, hyv⟩ := (infDist_lt_iff hne).1 (lt_add_of_pos_right (infDist y (W : Set X)) hε)
  have hmem : s • u + t • v ∈ (W : Set X) := W.add_mem (W.smul_mem s hu) (W.smul_mem t hv)
  refine (infDist_le_dist_of_mem hmem).trans ?_
  have h1 : dist (s • x + t • y) (s • u + t • v) ≤ s * dist x u + t * dist y v := by
    refine (dist_add_add_le _ _ _ _).trans ?_
    rw [dist_smul₀, dist_smul₀, Real.norm_of_nonneg hs, Real.norm_of_nonneg ht]
  refine h1.trans ?_
  have h2 := mul_le_mul_of_nonneg_left hxu.le hs
  have h3 := mul_le_mul_of_nonneg_left hyv.le ht
  have h4 : s * ε + t * ε = ε := by rw [← add_mul, hst, one_mul]
  simp only [smul_eq_mul]
  linarith

private theorem isDC_infDist (W : Submodule ℝ X) : IsDC (fun x ↦ infDist x (W : Set X)) :=
  isDC_of_convex (convexOn_infDist W) (continuous_infDist_pt _)

/-- The positivity sets of the members of `H` form a discrete family. -/
private def Discr (H : Set (X → ℝ)) : Prop :=
  ∀ x : X, ∃ δ > 0, ∀ h ∈ H, ∀ k ∈ H, (∃ y, dist y x < δ ∧ 0 < h y) →
    (∃ y, dist y x < δ ∧ 0 < k y) → h = k

/-- The covering lemma for the linear span of `A` at scale `r`. -/
private def Cover (A : Set X) (r : ℝ) : Prop :=
  ∃ H : ℕ → Set (X → ℝ),
    (∀ n, ∀ h ∈ H n, IsDC h ∧ (∀ x, 0 ≤ h x) ∧ ∃ z, ∀ x, 0 < h x → dist x z < r) ∧
    (∀ n, Discr (H n)) ∧
    ∀ x, infDist x (Submodule.span ℝ A : Set X) < r → ∃ n, ∃ h ∈ H n, 0 < h x

private def cone (r : ℝ) (z : X) : X → ℝ := fun x ↦ max (r - dist x z) 0

private theorem cone_spec (r : ℝ) (z : X) :
    IsDC (cone r z) ∧ (∀ x, 0 ≤ cone r z x) ∧ ∀ x, 0 < cone r z x → dist x z < r := by
  refine ⟨?_, fun x ↦ le_max_right _ _, fun x hx ↦ ?_⟩
  · exact ((isDC_const r).sub (isDC_of_convex (convexOn_univ_dist z)
      (continuous_id.dist continuous_const))).max (isDC_const 0)
  · rcases lt_max_iff.1 hx with h | h
    · exact sub_pos.1 h
    · exact absurd h (lt_irrefl 0)

omit [NormedSpace ℝ X] in
private theorem cone_pos {r : ℝ} {z x : X} (h : dist x z < r) : 0 < cone r z x :=
  lt_max_of_lt_left (sub_pos.2 h)

omit [NormedSpace ℝ X] in
private theorem discr_singleton (g : X → ℝ) : Discr ({g} : Set (X → ℝ)) :=
  fun _ ↦ ⟨1, one_pos, fun _ hh _ hk _ _ ↦
    (mem_singleton_iff.1 hh).trans (mem_singleton_iff.1 hk).symm⟩

private theorem cover_countable {A : Set X} (hA : A.Countable) {r : ℝ} : Cover A r := by
  obtain ⟨D, hD, hsub⟩ := (hA.isSeparable.span (R := ℝ))
  have hne : D.Nonempty := closure_nonempty_iff.1 ⟨0, hsub (Submodule.zero_mem _)⟩
  obtain ⟨z, rfl⟩ := hD.exists_eq_range hne
  refine ⟨fun n ↦ {cone r (z n)}, fun n h hh ↦ ?_, fun n ↦ discr_singleton _, fun x hx ↦ ?_⟩
  · rw [mem_singleton_iff] at hh
    subst hh
    exact ⟨(cone_spec r (z n)).1, (cone_spec r (z n)).2.1, z n, (cone_spec r (z n)).2.2⟩
  · have hne' : (Submodule.span ℝ A : Set X).Nonempty := ⟨0, Submodule.zero_mem _⟩
    obtain ⟨y, hy, hxy⟩ := (infDist_lt_iff hne').1 hx
    obtain ⟨d, ⟨n, rfl⟩, hyd⟩ := Metric.mem_closure_iff.1 (hsub hy) (r - dist x y) (sub_pos.2 hxy)
    refine ⟨n, _, rfl, cone_pos ?_⟩
    linarith [dist_triangle x y (z n)]

private theorem cover (A : Set X) (r : ℝ) : Cover A r := by
  induction hκ : #A using Cardinal.lt_wf.induction generalizing A with
  | ind κ ih =>
  by_cases hA : A.Countable
  · exact cover_countable hA
  have hinf : ℵ₀ ≤ #A := by
    by_contra h
    exact hA (le_aleph0_iff_set_countable.1 (le_of_lt (not_le.1 h)))
  obtain ⟨R, wo, hR⟩ := exists_ord_eq A
  let lo : A → Set X := fun a ↦ Subtype.val '' {b : A | R b a}
  let hi : A → Set X := fun a ↦ insert a.val (lo a)
  have hcard : ∀ a, #(hi a) < κ := by
    intro a
    have h1 : #(lo a) < #A := by
      refine lt_of_le_of_lt mk_image_le ?_
      exact card_typein_lt a hR
    have h2 : #(hi a) ≤ #(lo a) + 1 := mk_insert_le
    rw [← hκ]
    refine lt_of_le_of_lt h2 (add_lt_of_lt hinf h1 ?_)
    exact lt_of_lt_of_le one_lt_aleph0 hinf
  have hrec : ∀ a, Cover (hi a) r := fun a ↦ ih _ (hcard a) (hi a) rfl
  choose H hH hdis hcov using hrec
  let dlo : A → X → ℝ := fun a x ↦ infDist x (Submodule.span ℝ (lo a) : Set X)
  let dhi : A → X → ℝ := fun a x ↦ infDist x (Submodule.span ℝ (hi a) : Set X)
  let piece : (X → ℝ) → A → ℚ → ℚ → X → ℝ := fun h a p q x ↦
    max (min (h x) (min ((p : ℝ) - dhi a x) (dlo a x - (q : ℝ)))) 0
  have hpos : ∀ h a p q x, 0 < piece h a p q x →
      0 < h x ∧ dhi a x < (p : ℝ) ∧ (q : ℝ) < dlo a x := by
    intro h a p q x hx
    rcases lt_max_iff.1 hx with h' | h'
    · rw [lt_min_iff, lt_min_iff, sub_pos, sub_pos] at h'
      exact h'
    · exact absurd h' (lt_irrefl 0)
  let G : Option (ℕ × ℚ × ℚ) → Set (X → ℝ) := fun i ↦ match i with
    | none => {cone r 0}
    | some (j, p, q) => {g | p < q ∧ ∃ a : A, ∃ h ∈ H a j, g = piece h a p q}
  have hG : ∀ i, ∀ g ∈ G i,
      IsDC g ∧ (∀ x, 0 ≤ g x) ∧ ∃ z, ∀ x, 0 < g x → dist x z < r := by
    rintro (_ | ⟨j, p, q⟩) g hg
    · obtain rfl : g = cone r 0 := hg
      exact ⟨(cone_spec r 0).1, (cone_spec r 0).2.1, 0, (cone_spec r 0).2.2⟩
    · obtain ⟨-, a, h, hh, rfl⟩ := hg
      obtain ⟨hdc, -, z, hz⟩ := hH a j h hh
      refine ⟨?_, fun x ↦ le_max_right _ _, z, fun x hx ↦ hz x (hpos _ _ _ _ _ hx).1⟩
      exact (hdc.min (((isDC_const _).sub (isDC_infDist _)).min
        ((isDC_infDist _).sub (isDC_const _)))).max (isDC_const 0)
  have hGd : ∀ i, Discr (G i) := by
    rintro (_ | ⟨j, p, q⟩)
    · exact discr_singleton _
    intro x
    by_cases hpq : p < q
    swap
    · exact ⟨1, one_pos, fun g hg ↦ absurd hg.1 hpq⟩
    have hpq' : (p : ℝ) < q := by exact_mod_cast hpq
    let δ : ℝ := ((q : ℝ) - p) / 3
    have hδ : 0 < δ := by
      simp only [δ]
      linarith
    -- two pieces meeting the same small ball come from the same initial segment
    have hsep : ∀ a b : A, R a b → ∀ y y' : X, dist y x < δ → dist y' x < δ →
        dhi a y < p → (q : ℝ) < dlo b y' → False := by
      intro a b hab y y' hy hy' h1 h2
      have hsub : hi a ⊆ lo b := by
        rintro v (rfl | ⟨c, hc, rfl⟩)
        · exact ⟨a, hab, rfl⟩
        · exact ⟨c, _root_.trans hc hab, rfl⟩
      have h3 : dlo b y' ≤ dhi a y' :=
        infDist_le_infDist_of_subset (Submodule.span_mono hsub) ⟨0, Submodule.zero_mem _⟩
      have h4 : dhi a y' ≤ dhi a y + dist y' y := infDist_le_infDist_add_dist
      have h5 := dist_triangle_right y' y x
      simp only [δ] at hy hy'
      linarith
    have huniq : ∀ a b : A, ∀ y y' : X, dist y x < δ → dist y' x < δ →
        dhi a y < p → (q : ℝ) < dlo a y → dhi b y' < p → (q : ℝ) < dlo b y' → a = b := by
      intro a b y y' hy hy' h1 h2 h3 h4
      rcases trichotomous_of R a b with hab | hab | hab
      · exact (hsep a b hab y y' hy hy' h1 h4).elim
      · exact hab
      · exact (hsep b a hab y' y hy' hy h3 h2).elim
    by_cases hex : ∃ a : A, ∃ y, dist y x < δ ∧ dhi a y < p ∧ (q : ℝ) < dlo a y
    swap
    · refine ⟨δ, hδ, fun g hg k _ hy _ ↦ ?_⟩
      obtain ⟨-, a, h, -, rfl⟩ := hg
      obtain ⟨y, hyx, hgy⟩ := hy
      exact (hex ⟨a, y, hyx, (hpos _ _ _ _ _ hgy).2⟩).elim
    obtain ⟨a, y₀, hy₀, h₀p, h₀q⟩ := hex
    obtain ⟨δ', hδ', hd⟩ := hdis a j x
    refine ⟨min δ δ', lt_min hδ hδ', fun g hg k hk hgy hky ↦ ?_⟩
    obtain ⟨-, b, h, hh, rfl⟩ := hg
    obtain ⟨-, c, h', hh', rfl⟩ := hk
    obtain ⟨y, hyx, hgy⟩ := hgy
    obtain ⟨y', hyx', hky⟩ := hky
    obtain ⟨gy1, gy2, gy3⟩ := hpos _ _ _ _ _ hgy
    obtain ⟨ky1, ky2, ky3⟩ := hpos _ _ _ _ _ hky
    obtain rfl : a = b := huniq a b y₀ y hy₀ (hyx.trans_le (min_le_left _ _)) h₀p h₀q gy2 gy3
    obtain rfl : a = c := huniq a c y₀ y' hy₀ (hyx'.trans_le (min_le_left _ _)) h₀p h₀q ky2 ky3
    rw [hd h hh h' hh' ⟨y, hyx.trans_le (min_le_right _ _), gy1⟩
      ⟨y', hyx'.trans_le (min_le_right _ _), ky1⟩]
  have hGc : ∀ x, infDist x (Submodule.span ℝ A : Set X) < r → ∃ i, ∃ g ∈ G i, 0 < g x := by
    intro x hx
    by_cases h0 : dist x 0 < r
    · exact ⟨none, cone r 0, rfl, cone_pos h0⟩
    have hne : ∀ S : Set X, (Submodule.span ℝ S : Set X).Nonempty :=
      fun S ↦ ⟨0, Submodule.zero_mem _⟩
    -- every point of the span lies in the span of an initial segment
    have hstep : ∀ S : Set X, S ⊆ A → infDist x (Submodule.span ℝ S : Set X) < r →
        ∃ a : A, a.val ∈ S ∧ dhi a x < r := by
      intro S hS hxS
      obtain ⟨y, hy, hxy⟩ := (infDist_lt_iff (hne S)).1 hxS
      obtain ⟨T, hTS, hyT⟩ := Submodule.mem_span_finite_of_mem_span hy
      have hTne : T.Nonempty := by
        rw [← Finset.ne_empty_iff_nonempty]
        rintro rfl
        rw [Finset.coe_empty, Submodule.span_empty, Submodule.mem_bot] at hyT
        exact h0 (hyT ▸ hxy)
      have hmax : ∃ a : A, a.val ∈ T ∧ (T : Set X) ⊆ hi a := by
        have hTA : (T : Set X) ⊆ A := hTS.trans hS
        clear hyT hTS
        induction hTne using Finset.Nonempty.cons_induction with
        | singleton v =>
          refine ⟨⟨v, hTA (by simp)⟩, by simp, fun w hw ↦ Or.inl ?_⟩
          simpa using hw
        | cons v T hv _ ihT =>
          rw [Finset.coe_cons, insert_subset_iff] at hTA
          obtain ⟨a, haT, hTa⟩ := ihT hTA.2
          let b : A := ⟨v, hTA.1⟩
          rcases trichotomous_of R a b with hab | hab | hab
          · refine ⟨b, Finset.mem_cons_self _ _, ?_⟩
            rw [Finset.coe_cons]
            refine insert_subset (Or.inl rfl) fun w hw ↦ Or.inr ?_
            rcases hTa hw with rfl | ⟨c, hc, rfl⟩
            · exact ⟨a, hab, rfl⟩
            · exact ⟨c, _root_.trans hc hab, rfl⟩
          · have hav : a.val = v := congrArg Subtype.val hab
            exact absurd (show v ∈ T from hav ▸ haT) hv
          · refine ⟨a, Finset.mem_cons_of_mem haT, ?_⟩
            rw [Finset.coe_cons]
            exact insert_subset (Or.inr ⟨b, hab, rfl⟩) hTa
      obtain ⟨a, haT, hTa⟩ := hmax
      refine ⟨a, hTS haT, lt_of_le_of_lt ?_ hxy⟩
      exact infDist_le_dist_of_mem (Submodule.span_mono hTa hyT)
    obtain ⟨a₁, -, ha₁⟩ := hstep A Subset.rfl hx
    obtain ⟨a, ha, hmin⟩ := wo.wf.has_min {a : A | dhi a x < r} ⟨a₁, ha₁⟩
    have hlo : r ≤ dlo a x := by
      by_contra hlt
      have hsub : lo a ⊆ A := by
        rintro v ⟨c, -, rfl⟩
        exact c.property
      obtain ⟨b, ⟨c, hc, hcb⟩, hb⟩ := hstep (lo a) hsub (not_le.1 hlt)
      obtain rfl : c = b := Subtype.ext hcb
      exact hmin c hb hc
    obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn (show dhi a x < r from ha)
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hp2
    obtain ⟨j, h, hh, hhx⟩ := hcov a x ha
    have hpq : p < q := by exact_mod_cast hq1
    refine ⟨some (j, p, q), piece h a p q, ⟨hpq, a, h, hh, rfl⟩, lt_max_of_lt_left ?_⟩
    exact lt_min hhx (lt_min (sub_pos.2 hp1) (sub_pos.2 (hq2.trans_le hlo)))
  obtain ⟨e, he⟩ := exists_surjective_nat (Option (ℕ × ℚ × ℚ))
  refine ⟨fun n ↦ G (e n), fun n ↦ hG _, fun n ↦ hGd _, fun x hx ↦ ?_⟩
  obtain ⟨i, hi'⟩ := hGc x hx
  obtain ⟨n, rfl⟩ := he i
  exact ⟨n, hi'⟩

/-- `g` agrees near `x` with a difference of convex functions. -/
private def LocDC (g : X → ℝ) (x : X) : Prop :=
  ∃ G : X → ℝ, IsDC G ∧ g =ᶠ[𝓝 x] G

private theorem IsDC.locDC {g : X → ℝ} (hg : IsDC g) (x : X) : LocDC g x :=
  ⟨g, hg, EventuallyEq.rfl⟩

private theorem LocDC.add {f g : X → ℝ} {x : X} (hf : LocDC f x) (hg : LocDC g x) :
    LocDC (fun y ↦ f y + g y) x := by
  obtain ⟨F, hF, h⟩ := hf
  obtain ⟨G, hG, h'⟩ := hg
  exact ⟨_, hF.add hG, h.add h'⟩

private theorem LocDC.sub {f g : X → ℝ} {x : X} (hf : LocDC f x) (hg : LocDC g x) :
    LocDC (fun y ↦ f y - g y) x := by
  obtain ⟨F, hF, h⟩ := hf
  obtain ⟨G, hG, h'⟩ := hg
  exact ⟨_, hF.sub hG, h.sub h'⟩

private theorem LocDC.min {f g : X → ℝ} {x : X} (hf : LocDC f x) (hg : LocDC g x) :
    LocDC (fun y ↦ min (f y) (g y)) x := by
  obtain ⟨F, hF, h⟩ := hf
  obtain ⟨G, hG, h'⟩ := hg
  refine ⟨_, hF.min hG, ?_⟩
  filter_upwards [h, h'] with y hy hy'
  rw [hy, hy']

private theorem locDC_sum (g : ℕ → X → ℝ) (x : X) (hg : ∀ i, LocDC (g i) x) (n : ℕ) :
    LocDC (fun y ↦ ∑ i ∈ Finset.range n, g i y) x := by
  induction n with
  | zero => simpa using (isDC_const (X := X) 0).locDC x
  | succ n ih => simpa only [Finset.sum_range_succ] using ih.add (hg n)

private theorem main (C : Set X) (f : C → ℝ) (hf : Continuous f) (ε : ℝ) (hε : 0 < ε) :
    ∃ g : X → ℝ, (∀ x ∈ C, LocDC g x) ∧ ∀ x : C, |f x - g x.val| < ε := by
  classical
  have hcov : ∀ k : ℕ, Cover (univ : Set X) ((1 / 2 : ℝ) ^ k) :=
    fun k ↦ cover univ _
  choose H hH hdis hc using hcov
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ × ℕ × ℕ)
  let F : ℕ → Set (X → ℝ) := fun i ↦
    {h | h ∈ H (e i).1 (e i).2.1 ∧ ∀ c c' : C, 0 < h c → 0 < h c' → |f c - f c'| < ε}
  let M : ℕ → ℝ := fun i ↦ (e i).2.2 + 1
  let val : (X → ℝ) → ℝ := fun h ↦
    if hc : ∃ c : C, 0 < h c.val then f hc.choose else 0
  let b : ℕ → X → ℝ := fun i x ↦
    if hx : ∃ h ∈ F i, 0 < h x then min 1 (M i * hx.choose x) else 0
  let v : ℕ → X → ℝ := fun i x ↦
    if hx : ∃ h ∈ F i, 0 < h x then val hx.choose else 0
  let s : ℕ → X → ℝ := fun n ↦
    Nat.rec (motive := fun _ ↦ X → ℝ) (fun _ ↦ 1) (fun i t x ↦ t x - min (t x) (b i x)) n
  let w : ℕ → X → ℝ := fun i x ↦ min (s i x) (b i x)
  have hM : ∀ i, 0 ≤ M i := fun i ↦ by positivity
  have hFn (i h) (hh : h ∈ F i) : IsDC h ∧ ∀ x, 0 ≤ h x := ⟨(hH _ _ h hh.1).1, (hH _ _ h hh.1).2.1⟩
  have hb0 : ∀ i x, 0 ≤ b i x := by
    intro i x
    simp only [b]
    split
    · next hx => exact le_min zero_le_one (mul_nonneg (hM i) hx.choose_spec.2.le)
    · exact le_rfl
  have hs0 : ∀ i x, 0 ≤ s i x := by
    intro i x
    induction i with
    | zero => exact zero_le_one
    | succ i _ => exact sub_nonneg.2 (min_le_left _ _)
  have hw0 : ∀ i x, 0 ≤ w i x := fun i x ↦ le_min (hs0 i x) (hb0 i x)
  have hs1 : ∀ i x, s i x ≤ 1 := by
    intro i x
    induction i with
    | zero => exact le_rfl
    | succ i ih => exact (sub_le_self _ (hw0 i x)).trans ih
  have hsum : ∀ n x, ∑ i ∈ Finset.range n, w i x = 1 - s n x := by
    intro n x
    induction n with
    | zero => simp [s]
    | succ n ih =>
      rw [Finset.sum_range_succ, ih, show s (n + 1) x = s n x - w n x from rfl]
      ring
  -- local description of the `i`-th family
  have hloc : ∀ i x, ∃ h₀ : X → ℝ, IsDC h₀ ∧
      ∀ᶠ y in 𝓝 x, b i y = min 1 (M i * h₀ y) ∧ (b i y = 0 ∨ v i y = val h₀) := by
    intro i x
    obtain ⟨δ, hδ, hd⟩ := hdis (e i).1 (e i).2.1 x
    by_cases hex : ∃ h ∈ F i, ∃ y, dist y x < δ ∧ 0 < h y
    · obtain ⟨h₀, hh₀, hy₀⟩ := hex
      refine ⟨h₀, (hFn i h₀ hh₀).1, ?_⟩
      filter_upwards [ball_mem_nhds x hδ] with y hy
      have huniq : ∀ h ∈ F i, 0 < h y → h = h₀ := fun h hh hhy ↦
        hd h hh.1 h₀ hh₀.1 ⟨y, hy, hhy⟩ hy₀
      by_cases hpos : 0 < h₀ y
      · have hx : ∃ h ∈ F i, 0 < h y := ⟨h₀, hh₀, hpos⟩
        have hch : hx.choose = h₀ := huniq _ hx.choose_spec.1 hx.choose_spec.2
        simp only [b, v, dite_eq_left hx, hch, true_and]
        exact Or.inr trivial
      · have hx : ¬∃ h ∈ F i, 0 < h y := by
          rintro ⟨h, hh, hhy⟩
          exact hpos (huniq h hh hhy ▸ hhy)
        have h0 : h₀ y = 0 := le_antisymm (not_lt.1 hpos) ((hFn i h₀ hh₀).2 y)
        simp only [b, dite_eq_right hx, h0, mul_zero, true_or, and_true]
        exact (min_eq_right zero_le_one).symm
    · refine ⟨fun _ ↦ 0, isDC_const 0, ?_⟩
      filter_upwards [ball_mem_nhds x hδ] with y hy
      have hx : ¬∃ h ∈ F i, 0 < h y := by
        rintro ⟨h, hh, hhy⟩
        exact hex ⟨h, hh, y, hy, hhy⟩
      simp only [b, dite_eq_right hx, mul_zero, true_or, and_true]
      exact (min_eq_right zero_le_one).symm
  have hbL : ∀ i x, LocDC (b i) x := by
    intro i x
    obtain ⟨h₀, hdc, h⟩ := hloc i x
    exact ⟨_, (isDC_const 1).min (hdc.const_mul (M i)), h.mono fun _ hy ↦ hy.1⟩
  have hsL : ∀ i x, LocDC (s i) x := by
    intro i x
    induction i with
    | zero => exact (isDC_const 1).locDC x
    | succ i ih => exact ih.sub (ih.min (hbL i x))
  have hwL : ∀ i x, LocDC (w i) x := fun i x ↦ (hsL i x).min (hbL i x)
  have hgL : ∀ i x, LocDC (fun y ↦ w i y * v i y) x := by
    intro i x
    obtain ⟨h₀, -, h⟩ := hloc i x
    obtain ⟨W, hW, hWe⟩ := hwL i x
    refine ⟨_, hW.const_mul (val h₀), ?_⟩
    filter_upwards [h, hWe] with y hy hyW
    rw [← hyW]
    rcases hy.2 with h0 | h1
    · have : w i y = 0 := by simpa only [w, h0] using min_eq_right (hs0 i y)
      rw [this, zero_mul, mul_zero]
    · rw [h1, mul_comm]
  -- the partition of unity is locally finite on `C`
  have hfin : ∀ x ∈ C, ∃ n, ∀ᶠ y in 𝓝 x, s n y = 0 ∧ ∀ j, n ≤ j → w j y = 0 := by
    intro x hx
    obtain ⟨δ, hδ, hfδ⟩ := Metric.continuous_iff.1 hf ⟨x, hx⟩ (ε / 2) (half_pos hε)
    obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one (half_pos hδ) (show (1 / 2 : ℝ) < 1 by norm_num)
    have hx0 : infDist x (Submodule.span ℝ (univ : Set X) : Set X) < (1 / 2 : ℝ) ^ k := by
      rw [infDist_zero_of_mem (Submodule.subset_span (mem_univ x))]
      positivity
    obtain ⟨n, h, hh, hhx⟩ := hc k x hx0
    obtain ⟨hdc, -, z, hz⟩ := hH k n h hh
    have hnear : ∀ c : C, 0 < h c → |f c - f ⟨x, hx⟩| < ε / 2 := by
      intro c hcp
      refine hfδ c ?_
      rw [Subtype.dist_eq]
      have h1 := hz _ hcp
      have h2 := hz _ hhx
      have h3 := dist_triangle_right c.val x z
      change dist c.val x < δ
      linarith
    obtain ⟨m, hm⟩ := exists_nat_gt (1 / h x)
    obtain ⟨i, hi⟩ := he (k, n, m)
    have hhF : h ∈ F i := by
      refine ⟨by rw [hi]; exact hh, fun c c' h1 h2 ↦ ?_⟩
      have h3 := hnear c h1
      have h4 := hnear c' h2
      rw [abs_sub_comm] at h4
      have h5 := abs_sub_le (f c) (f ⟨x, hx⟩) (f c')
      linarith
    have hMi : 1 < M i * h x := by
      have h1 : 1 / h x < M i := by
        simp only [M, hi]
        linarith
      rwa [div_lt_iff₀ hhx] at h1
    have h1 : ∀ᶠ y in 𝓝 x, b i y = 1 := by
      obtain ⟨δ', hδ', hd⟩ := hdis (e i).1 (e i).2.1 x
      have hcont : ∀ᶠ y in 𝓝 x, 1 < M i * h y :=
        (continuous_const.mul hdc.continuous).continuousAt.eventually_const_lt hMi
      filter_upwards [hcont, ball_mem_nhds x hδ'] with y hy hyδ
      have hhy : 0 < h y :=
        pos_of_mul_pos_right (zero_lt_one.trans hy) (hM i)
      have hex : ∃ h ∈ F i, 0 < h y := ⟨h, hhF, hhy⟩
      have hch : hex.choose = h :=
        hd _ hex.choose_spec.1.1 _ hhF.1 ⟨y, hyδ, hex.choose_spec.2⟩ ⟨y, hyδ, hhy⟩
      simp only [b, dite_eq_left hex, hch]
      exact min_eq_left hy.le
    refine ⟨i + 1, h1.mono fun y hy ↦ ?_⟩
    have hsi : s (i + 1) y = 0 := by
      change s i y - min (s i y) (b i y) = 0
      rw [hy, min_eq_left (hs1 i y), sub_self]
    have hzero : ∀ j, i + 1 ≤ j → s j y = 0 := by
      intro j hj
      induction j, hj using Nat.le_induction with
      | base => exact hsi
      | succ j _ ih =>
        change s j y - min (s j y) (b j y) = 0
        rw [ih, min_eq_left (hb0 j y), sub_self]
    refine ⟨hsi, fun j hj ↦ ?_⟩
    simp only [w, hzero j hj]
    exact min_eq_left (hb0 j y)
  let g : X → ℝ := fun y ↦ ∑' i, w i y * v i y
  have hg : ∀ x ∈ C, ∃ n, g =ᶠ[𝓝 x] (fun y ↦ ∑ i ∈ Finset.range n, w i y * v i y) ∧
      s n x = 0 := by
    intro x hx
    obtain ⟨n, hn⟩ := hfin x hx
    refine ⟨n, hn.mono fun y hy ↦ ?_, hn.self_of_nhds.1⟩
    refine tsum_eq_sum fun j hj ↦ ?_
    rw [hy.2 j (by simpa using hj), zero_mul]
  refine ⟨g, fun x hx ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨n, hn, -⟩ := hg x hx
    obtain ⟨G, hG, hGe⟩ := locDC_sum (fun i y ↦ w i y * v i y) x (fun i ↦ hgL i x) n
    exact ⟨G, hG, hn.trans hGe⟩
  · obtain ⟨n, hn, hsn⟩ := hg x.val x.property
    have hone : ∑ i ∈ Finset.range n, w i x.val = 1 := by rw [hsum, hsn, sub_zero]
    have hgx : g x.val - f x = ∑ i ∈ Finset.range n, w i x.val * (v i x.val - f x) := by
      rw [hn.self_of_nhds]
      simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hone, one_mul]
    have hterm : ∀ i, 0 < w i x.val → |v i x.val - f x| < ε := by
      intro i hi
      have hbi : 0 < b i x.val := hi.trans_le (min_le_right _ _)
      have hex : ∃ h ∈ F i, 0 < h x.val := by_contra fun hex ↦ by
        simp only [b, dite_eq_right hex, lt_irrefl] at hbi
      obtain ⟨hmem, hpos⟩ := hex.choose_spec
      have hcx : ∃ c : C, 0 < hex.choose c.val := ⟨x, hpos⟩
      simp only [v, dite_eq_left hex, val, dite_eq_left hcx]
      exact hmem.2 _ _ hcx.choose_spec hpos
    have hle : ∀ i ∈ Finset.range n,
        |w i x.val * (v i x.val - f x)| ≤ w i x.val * ε := by
      intro i _
      rw [abs_mul, abs_of_nonneg (hw0 i x.val)]
      rcases (hw0 i x.val).eq_or_lt with h | h
      · rw [← h, zero_mul, zero_mul]
      · exact (mul_lt_mul_of_pos_left (hterm i h) h).le
    have hlt : ∃ i ∈ Finset.range n,
        |w i x.val * (v i x.val - f x)| < w i x.val * ε := by
      obtain ⟨i, hi, hpos⟩ : ∃ i ∈ Finset.range n, 0 < w i x.val := by
        refine Finset.exists_lt_of_sum_lt (f := fun _ ↦ 0) ?_
        rw [hone, Finset.sum_const_zero]
        exact one_pos
      refine ⟨i, hi, ?_⟩
      rw [abs_mul, abs_of_nonneg (hw0 i x.val)]
      exact mul_lt_mul_of_pos_left (hterm i hpos) hpos
    rw [abs_sub_comm, hgx]
    refine (Finset.abs_sum_le_sum_abs _ _).trans_lt ((Finset.sum_lt_sum hle hlt).trans_eq ?_)
    rw [← Finset.sum_mul, hone, one_mul]

/-- **Kashimoto, Question 2**: continuous functions on convex sets are uniformly approximable by
locally delta-convex functions. -/
theorem proved4389 : KashimotoConvexContinuousApproxLocallyDeltaConvex := by
  intro X _ _ C hC f hf ε hε
  obtain ⟨g, hg, happ⟩ := main C f hf ε hε
  refine ⟨fun c ↦ g c.val, fun x ↦ ?_, happ⟩
  obtain ⟨G, ⟨a, b, ha, hb, ca, cb, hab⟩, hGe⟩ := hg x.val x.property
  obtain ⟨δ, hδ, hball⟩ := Metric.eventually_nhds_iff_ball.1 hGe
  refine ⟨ball x.val δ, isOpen_ball, mem_ball_self hδ, ?_, a, b,
    ca.comp continuous_subtypeVal, cb.comp continuous_subtypeVal, ?_, ?_, ?_⟩
  · intro y hy z hz t ht ht1
    exact ⟨hC y hy.1 z hz.1 t ht ht1,
      convex_ball x.val δ hy.2 hz.2 ht (sub_nonneg.2 ht1) (add_sub_cancel _ _)⟩
  · intro y _ z _ t ht ht1
    exact ha.2 (mem_univ y) (mem_univ z) ht (sub_nonneg.2 ht1) (add_sub_cancel _ _)
  · intro y _ z _ t ht ht1
    exact hb.2 (mem_univ y) (mem_univ z) ht (sub_nonneg.2 ht1) (add_sub_cancel _ _)
  · intro p hp
    change g p.val = _
    rw [hball p.val hp, hab]

/-- **Kashimoto, Question 1**: locally Lipschitz functions on open convex sets are uniformly
approximable by locally delta-convex functions. -/
theorem proved4144 : KashimotoOpenConvexLocallyLipschitzApproxLocallyDeltaConvex := by
  intro X _ _ _ C _ hC f hf ε hε
  refine proved4389 X C hC f ?_ ε hε
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  obtain ⟨U, L, hU, hxU, hL, h⟩ := hf x
  refine tendsto_iff_dist_tendsto_zero.2 ?_
  have hlim : Tendsto (fun y ↦ L * dist y x) (𝓝 x) (𝓝 0) := by
    have := (tendsto_iff_dist_tendsto_zero.1 (tendsto_id (x := 𝓝 x))).const_mul L
    simpa using this
  refine squeeze_zero' (Eventually.of_forall fun _ ↦ dist_nonneg) ?_ hlim
  filter_upwards [hU.mem_nhds hxU] with y hy
  exact h y hy x hxU

end TopologyByExample.OpenProblems.Resolved.TbeOp4389
