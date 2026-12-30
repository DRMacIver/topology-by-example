/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.Theorems.UnknotExtension
public import TopologyByExample.Theorems.Banach.Shrinking.Bing
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import Mathlib.Tactic
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Analysis.Convex.Topology

/-!
# The hedgehog of arcs and the triod as smooth fans

The hedgehog with countably many arcs (in the topology where the arcs shrink to the centre) and the
simple triod are smooth fans, the first has infinitely many end points, and they are not
homeomorphic. Consequently any homeomorphism between their hyperspaces of nonempty closed sets
refutes `IllanesSmoothFansInfiniteEndpointsVietorisDetermined` (TBE-OP-4241).

The reduction `refutation_of_peano_hyperspace` uses the theorem of D. W. Curtis
and R. M. Schori, *Hyperspaces of Peano continua are Hilbert cubes*, Fund. Math. 101 (1978).
We prove the needed special case of Toruńczyk's
characterization of the Hilbert cube by a cylinder and resolution argument inspired by
Dijkstra, Levin and van Mill, *A short proof of Toruńczyk’s characterization theorems*,
Proc. Amer. Math. Soc. 145 (2017), §§2–4. The scaling action on each star gives a
contraction of its hyperspace and makes it possible to use finite strings of cylinders.

For disjoint approximation we enlarge each closed set along every occupied arm by a point
beyond its outermost point, then compare the gaps left by two such operations. We obtain the
absolute extensor property by retracting a space of continuous functions onto the distance
functions of closed sets. Finally a Baire category argument gives density of embeddings with
Z-set image.

For the recognition step, `controlled_homotopy` approximates a family of paths by a
Z-embedding and unknots the resulting cylinder. In `nice_near` we apply Bing shrinking
to a cylinder, first collapsing the fibres above a Z-embedded approximation of the
projection. Once these fibres have been matched with the bottom face, a change of
height followed by shrinking at the top face makes all fibres small. We apply this
argument twice, first with an extra cube factor and then to remove that factor.

It remains to construct the map with small homotopy tracks required in `recognize`.
Embed the compactum as a Z-set in a cube and take a retraction. In a single block
the bottom face projects by this retraction and the top face by the identity. We
arrange by unknotting that the projection is a product projection in suitable
coordinates. This supplies a deformation onto the top along fibres. The retraction
after projection agrees along successive seams. Each block can be replaced by two
with arbitrarily small error there and throughout the block, after changing
coordinates relative to the ends. Two successive forward motions carry a point to
the embedded compactum or the top face. We multiply by the complementary height
to collapse the top face, so these motions have small image tracks for fine meshes.
The limit over successive dyadic refinements gives the required resolution.

The initial smooth fan construction was written by Claude Sonnet 5.6 (Anthropic's AI model)
working under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Function Filter Topology TopologicalSpace unitInterval TopologyByExample
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ1

namespace TopologyByExample.OpenProblems.Resolved.TbeOp4241

open Unknot Metric

variable {K X Y : Type} [TopologicalSpace K] [CompactSpace K] [MetrizableSpace K]

noncomputable section

private def cyl : Cube × I ≃ₜ Cube where
  toFun z := fun n ↦ Nat.casesOn n z.2 z.1
  invFun x := (fun n ↦ x (n + 1), x 0)
  left_inv z := rfl
  right_inv x := funext fun n ↦ by cases n <;> rfl
  continuous_toFun := continuous_pi fun n ↦ by
    cases n
    · exact continuous_snd
    · exact (continuous_apply _).comp continuous_fst
  continuous_invFun := (continuous_pi fun n ↦ continuous_apply (n + 1)).prodMk (continuous_apply 0)

private lemma transportZ {P R : Type} [TopologicalSpace P] [TopologicalSpace R]
    (e : P ≃ₜ R) {A : Set P} (hA : IsZSet A) : IsZSet (e '' A) := by
  refine ⟨e.isClosedMap _ hA.1, fun 𝒰 ho hc ↦ ?_⟩
  have hv : ⋃₀ ((fun U ↦ e ⁻¹' U) '' 𝒰) = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (show e x ∈ ⋃₀ 𝒰 by rw [hc]; trivial)
    exact mem_sUnion.mpr ⟨_, ⟨U, hu, rfl⟩, hx⟩
  obtain ⟨F, hF, ha, hm⟩ := hA.2 _ (by
    rintro _ ⟨U, hU, rfl⟩
    exact (ho U hU).preimage e.continuous) hv
  refine ⟨e ∘ F ∘ e.symm, e.continuous.comp (hF.comp e.symm.continuous), ?_, fun x ↦ ?_⟩
  · rintro x ⟨y, hy, he⟩
    exact ha (e.symm x) ((show y = F (e.symm x) from e.injective he) ▸ hy)
  obtain ⟨_, ⟨U, hu, rfl⟩, hx, hy⟩ := hm (e.symm x)
  exact ⟨U, hu, by simpa using hx, hy⟩

private lemma subZ {P : Type} [TopologicalSpace P] {A B : Set P} (hB : IsZSet B)
    (ha : IsClosed A) (hs : A ⊆ B) : IsZSet A := by
  refine ⟨ha, fun 𝒰 ho hc ↦ ?_⟩
  obtain ⟨F, hf, ha, hm⟩ := hB.2 𝒰 ho hc
  exact ⟨F, hf, fun x hx ↦ ha x (hs hx), hm⟩

private lemma tailZ {A : Set Cube} (ha : IsClosed A) (k : ℕ)
    (hk : ∀ x ∈ A, x k = 0) : IsZSet A := by
  rw [isZSet_iff]
  refine ⟨ha, fun D ε hε ↦ ?_⟩
  let r := min 1 (ε / 2)
  have hr : 0 < r := lt_min zero_lt_one (half_pos hε)
  let t : I := ⟨r, hr.le, min_le_left _ _⟩
  refine ⟨fun x ↦ update x k (max t (x k)),
    continuous_id.update k (continuous_const.max (continuous_apply k)), fun x hx ↦ ?_,
    fun x i _ ↦ ?_⟩
  · have h := hk _ hx
    simp only [update_self] at h
    exact (show (0 : I) < t from hr).not_ge ((le_max_left _ _).trans_eq h)
  by_cases hi : i = k
  · subst i
    simp only [update_self]
    rcases le_total t (x k) with h | h
    · simpa [max_eq_right h]
    rw [max_eq_left h, abs_of_nonneg (sub_nonneg.mpr (show (x k : ℝ) ≤ t from h))]
    exact (sub_le_self _ (x k).property.1).trans_lt ((min_le_right _ _).trans_lt (half_lt_self hε))
  simpa [update_of_ne hi]

private lemma approximate_cube (f : K → Cube) (hf : Continuous f)
    (D : Finset ℕ) : ∃ g : C(K, Cube), IsZEmbedding g ∧ ∀ x i, i ∈ D → g x i = f x i := by
  let _ := metrizableSpaceMetric K
  obtain ⟨e, he⟩ := PiNatEmbed.exists_embedding_to_hilbert_cube (X := K)
  obtain ⟨k, hk⟩ := D.exists_nat_subset_range
  let g (x : K) (n : ℕ) : I := if n < k then f x n else if n = k then 0 else e x (n-k-1)
  have cg : Continuous g := by
    apply continuous_pi
    intro n
    unfold g
    split_ifs
    · exact (continuous_apply n).comp hf
    · exact continuous_const
    · exact (continuous_apply _).comp he.continuous
  have ig : Injective g := by
    intro x y h
    apply he.injective
    funext n
    simpa [g, show ¬ k + 1 + n < k by omega, show k + 1 + n ≠ k by omega,
      show k + 1 + n - k - 1 = n by omega] using congrFun h (k + 1 + n)
  refine ⟨⟨g, cg⟩, ⟨cg.isClosedEmbedding ig, tailZ (isCompact_range cg).isClosed k ?_⟩,
    fun x i hi ↦ ite_eq_left (Finset.mem_range.mp (hk hi))⟩
  rintro _ ⟨x, rfl⟩
  simp [g]

private def slide (a t : I) : I :=
  ⟨t + (a : ℝ) * t * (1 - t), add_nonneg t.property.1
    (mul_nonneg (mul_nonneg a.property.1 t.property.1) (sub_nonneg.mpr t.property.2)), by
    have ht := (mul_le_of_le_one_left t.property.1 a.property.2).trans t.property.2
    nlinarith [mul_nonneg (sub_nonneg.mpr ht) (sub_nonneg.mpr t.property.2)]⟩

private lemma continuous_slide : Continuous fun z : I × I ↦ slide z.1 z.2 := by
  unfold slide
  fun_prop

private lemma liftHomeo {P : Type} [TopologicalSpace P] [T2Space P] [CompactSpace P]
    (f : P × I → I) (hf : Continuous f) (hm : ∀ x, StrictMono fun t ↦ f (x, t))
    (h0 : ∀ x, f (x, 0) = 0) (h1 : ∀ x, f (x, 1) = 1) :
    ∃ g : P × I ≃ₜ P × I, ∀ z, g z = (z.1, f z) := by
  let F (z : P × I) := (z.1, f z)
  have hb : Bijective F := by
    constructor
    · rintro ⟨x,t⟩ ⟨y,u⟩ h
      obtain rfl : x = y := congrArg Prod.fst h
      exact Prod.ext rfl ((hm x).injective (congrArg Prod.snd h))
    rintro ⟨x,t⟩
    have h := intermediate_value_Icc (f := fun t ↦ f (x, t)) (show (0 : I) ≤ 1 by simp)
      (hf.comp (continuous_const.prodMk continuous_id)).continuousOn
    rw [h0,h1] at h
    obtain ⟨u, -, hu⟩ := h (show t ∈ Icc (0 : I) 1 from ⟨t.property.1,t.property.2⟩)
    exact ⟨(x, u), Prod.ext rfl hu⟩
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective F hb)
    (continuous_fst.prodMk hf), fun _ ↦ rfl⟩

private lemma strict_slide (a : I) : StrictMono (slide a) := by
  intro x y h
  have hxy : (x : ℝ) < y := h
  have h₁ : 0 < 1 + (a : ℝ) * (1 - x - y) := by
    by_cases ha : 0 < (a : ℝ)
    · nlinarith [mul_pos ha (sub_pos.mpr (hxy.trans_le y.property.2)),
        mul_nonneg ha.le (sub_nonneg.mpr y.property.2), a.property.2]
    have := le_antisymm (not_lt.mp ha) a.property.1
    simp [this]
  change (x : ℝ) + _ < (y : ℝ) + _
  nlinarith [mul_pos (sub_pos.mpr hxy) h₁]


private def mid : I := ⟨1 / 2, by constructor <;> norm_num⟩

private lemma move_arc [MetricSpace Y] (p : Cube → Y) (hp : Continuous p)
    (J : C(K × I, Cube)) (hj : IsZEmbedding J) {ε : ℝ} (hε : 0 < ε)
    (ht : ∀ x t u, dist (p (J (x, t))) (p (J (x, u))) < ε) :
    ∃ h : Cube ≃ₜ Cube, (∀ x, h (J (x, mid)) = J (x, slide 1 mid)) ∧
      ∀ z, dist (p (h z)) (p z) < ε := by
  let _ := metrizableSpaceMetric K
  obtain ⟨e, he⟩ := PiNatEmbed.exists_embedding_to_hilbert_cube (X := K)
  let i (x : K) := cyl (e x, 0)
  have ci : Continuous i := cyl.continuous.comp (he.continuous.prodMk continuous_const)
  have ii : Injective i := fun _ _ h ↦ he.injective (congrArg Prod.fst (cyl.injective h))
  let F : C(K × I, Cube) :=
    ⟨fun z ↦ cyl (i z.1, z.2), cyl.continuous.comp (ci.prodMap continuous_id)⟩
  have hF : IsZEmbedding F :=
    ⟨F.continuous.isClosedEmbedding (fun _ _ h ↦ Prod.ext
      (ii (congrArg Prod.fst (cyl.injective h)))
        (congrArg (Prod.snd (α := Cube)) (cyl.injective h))),
      tailZ (isCompact_range F.continuous).isClosed 1 (by rintro _ ⟨x, rfl⟩; rfl)⟩
  obtain ⟨g, hg⟩ := unknotting hF hj
  let G := cyl.trans g
  let q := p ∘ G
  have hq : Continuous q := hp.comp G.continuous
  let S := {z : Cube × I × I | dist (q (z.1, z.2.1)) (q (z.1, z.2.2)) < ε}
  have ho : IsOpen S := isOpen_lt ((hq.comp (continuous_fst.prodMk
    (continuous_fst.comp continuous_snd))).dist (hq.comp
      (continuous_fst.prodMk (continuous_snd.comp continuous_snd)))) continuous_const
  have heq (x : K) (t : I) : G (i x, t) = J (x, t) := hg (x, t)
  have hd : Disjoint (Prod.fst '' Sᶜ) (range i) := by
    rw [disjoint_left]
    rintro _ ⟨⟨a, t, u⟩, hs, rfl⟩ ⟨x, he'⟩
    change i x = a at he'
    subst a
    apply hs
    change dist (p (G (i x, t))) (p (G (i x, u))) < ε
    rw [heq, heq]; exact ht x t u
  obtain ⟨a, ha, ha', haI⟩ := exists_continuous_zero_one_of_isClosed
    (ho.isClosed_compl.isCompact.image continuous_fst).isClosed (isCompact_range ci).isClosed hd
  let b : Cube → I := fun x ↦ ⟨a x, haI x⟩
  have hb : Continuous b := a.continuous.subtype_mk _
  obtain ⟨l, hl⟩ := liftHomeo (fun z : Cube × I ↦ slide (b z.1) z.2)
    (continuous_slide.comp (hb.prodMap continuous_id)) (fun x ↦ strict_slide (b x))
    (by intro x; apply Subtype.ext; simp [slide]) (by intro x; apply Subtype.ext; simp [slide])
  refine ⟨G.symm.trans (l.trans G), fun x ↦ ?_, fun z ↦ ?_⟩
  · have hx : b (i x) = 1 := Subtype.ext (ha' (mem_range_self x))
    rw [← heq, ← heq]
    simp only [Homeomorph.trans_apply, G.symm_apply_apply, hl, hx]
  obtain ⟨⟨x, t⟩, rfl⟩ := G.surjective z
  simp only [Homeomorph.trans_apply, G.symm_apply_apply, hl]
  by_cases hx : x ∈ Prod.fst '' Sᶜ
  · have hz : b x = 0 := Subtype.ext (ha hx)
    rw [hz, show slide 0 t = t by apply Subtype.ext; simp [slide], dist_self]
    exact hε
  exact by_contra fun hn ↦ hx ⟨(x, slide (b x) t, t), hn, rfl⟩

omit [MetrizableSpace K] in
private lemma small_adjust [MetricSpace Y] (p : Cube → Y) (hp : Continuous p)
    {ε : ℝ} (hε : 0 < ε) : ∃ D : Finset ℕ, ∃ δ : ℝ, 0 < δ ∧
      ∀ f g : C(K, Cube), IsZEmbedding f → IsZEmbedding g →
        (∀ x, Close D δ (g x) (f x)) →
        ∃ h : Cube ≃ₜ Cube, (∀ x, h (f x) = g x) ∧ ∀ z, dist (p (h z)) (p z) < ε := by
  let F : C(Cube, Y) := ⟨p, hp⟩
  let W := fun h : Cube ≃ₜ Cube ↦ F.comp h.toContinuousMap
  have hw : Continuous W := (ContinuousMap.continuous_postcomp F).comp continuous_forward
  have hU : W ⁻¹' ball F ε ∈ 𝓝 (Homeomorph.refl Cube) :=
    hw.continuousAt.preimage_mem_nhds (ball_mem_nhds F hε)
  obtain ⟨D, δ, hδ, hh⟩ := controlled_unknotting (K := K) hU
  refine ⟨D, δ, hδ, fun f g hf hg hfg ↦ ?_⟩
  obtain ⟨h, hu, he⟩ := hh f g hf hg hfg
  exact ⟨h, he, (ContinuousMap.dist_lt_iff hε).mp (show dist (W h) F < ε from hu)⟩

/-- A homotopy between Z-embeddings with small tracks over an arbitrary control
map gives an ambient homeomorphism with comparably small displacement over that map. -/
theorem controlled_homotopy [MetricSpace Y] (p : Cube → Y) (hp : Continuous p)
    (f g : C(K, Cube)) (hf : IsZEmbedding f) (hg : IsZEmbedding g)
    (H : K × I → Cube) (hc : Continuous H) (h0 : ∀ x, H (x, 0) = f x)
    (h1 : ∀ x, H (x, 1) = g x) {ε : ℝ} (hε : 0 < ε)
    (ht : ∀ x t u, dist (p (H (x, t))) (p (H (x, u))) < ε) :
    ∃ h : Cube ≃ₜ Cube, (∀ x, h (f x) = g x) ∧
      ∀ z, dist (p (h z)) (p z) < 5 * ε := by
  let t : I → I := fun u ↦ projIcc 0 1 zero_le_one (4 * (u : ℝ) - 2)
  have ct : Continuous t := continuous_projIcc.comp (by fun_prop)
  have t0 : t mid = 0 := by
    exact projIcc_of_le_left _ (by norm_num [mid])
  have t1 : t (slide 1 mid) = 1 := by
    exact projIcc_of_right_le _ (by norm_num [mid, slide])
  obtain ⟨D, δ, hδ, hh⟩ := small_adjust (K := K) p hp hε
  obtain ⟨E, η, hη, he⟩ := close_of_diagonal
    (isOpen_lt ((hp.comp continuous_fst).dist (hp.comp continuous_snd)) continuous_const)
    (fun x ↦ show dist (p x) (p x) < ε by simpa)
  obtain ⟨J, hj, hJ⟩ := approximate_cube (fun z : K × I ↦ H (z.1, t z.2))
    (hc.comp (continuous_id.prodMap ct)) (D ∪ E)
  let J' (u : I) : C(K, Cube) := ⟨fun x ↦ J (x, u),
    J.continuous.comp (continuous_id.prodMk continuous_const)⟩
  have hj' (u) : IsZEmbedding (J' u) := by
    refine ⟨(J' u).continuous.isClosedEmbedding (fun x y h ↦ ?_), subZ hj.2
      (isCompact_range (J' u).continuous).isClosed (by rintro _ ⟨x, rfl⟩; exact ⟨(x, u), rfl⟩)⟩
    exact congrArg Prod.fst (hj.1.isEmbedding.injective h)
  have hd (x u) : Close D δ (J' u x) (H (x, t u)) := by
    intro i hi
    change |(J (x, u) i : ℝ) - _| < δ
    rw [hJ _ _ (Finset.mem_union_left _ hi)]
    simpa
  have hE (x u) : dist (p (J (x, u))) (p (H (x, t u))) < ε := by
    apply he
    intro i hi
    rw [hJ _ _ (Finset.mem_union_right _ hi)]
    simp only [sub_self, abs_zero]
    exact hη
  obtain ⟨a, ha, hA⟩ := hh f _ hf (hj' mid) (fun x ↦ by simpa only [t0, h0] using hd x mid)
  obtain ⟨b, hb, hB⟩ := hh g _ hg (hj' (slide 1 mid))
    (fun x ↦ by simpa only [t1, h1] using hd x (slide 1 mid))
  obtain ⟨c, hcc, hC⟩ := move_arc p hp J hj (show 0 < 3 * ε by positivity) (by
    intro x u v
    refine (dist_triangle4 _ (p (H (x, t u))) (p (H (x, t v))) _).trans_lt ?_
    linarith only [hE x u, ht x (t u) (t v), (dist_comm _ _).trans_lt (hE x v)])
  refine ⟨a.trans (c.trans b.symm), fun x ↦ ?_, fun z ↦ ?_⟩
  · simp only [Homeomorph.trans_apply, ha]
    exact b.symm_apply_eq.mpr ((hcc x).trans (hb x).symm)
  simp only [Homeomorph.trans_apply]
  have h := hB (b.symm (c (a z)))
  rw [b.apply_symm_apply, dist_comm] at h
  exact (dist_triangle4 _ (p (c (a z))) (p (a z)) _).trans_lt
    (by linarith only [h, hC (a z), hA z])


section Compact

open Banach Banach.Shrinking

variable [MetricSpace X] [CompactSpace X] [MetricSpace Y] [CompactSpace Y]

private lemma bound_bad {P : Type} [TopologicalSpace P] [CompactSpace P] (B : Set P)
    (hb : IsClosed B) (f : P → ℝ) (hf : Continuous f) (h : ∀ x ∈ B, 0 < f x) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ x, f x < ε → x ∉ B := by
  rcases B.eq_empty_or_nonempty with he | hn
  · exact ⟨1, zero_lt_one, by simp [he]⟩
  obtain ⟨x, hx, hmin⟩ := hb.isCompact.exists_isMinOn hn hf.continuousOn
  exact ⟨_, h x hx, fun _ hl hm ↦ hl.not_ge (hmin hm)⟩

private lemma compact_control {V : Set (X × X)} (ho : IsOpen V) (hd : ∀ x, (x, x) ∈ V) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ x y, dist x y < ε → (x, y) ∈ V := by
  obtain ⟨ε, he, h⟩ := bound_bad _ ho.isClosed_compl _ (continuous_fst.dist continuous_snd)
    (by
      rintro ⟨x, y⟩ hm
      change 0 < dist x y
      exact dist_pos.mpr (by rintro rfl; exact hm (hd x)))
  exact ⟨ε, he, fun x y hl ↦ notMem_compl_iff.mp (h (x,y) hl)⟩

private lemma compact_bing (p : X → Y) (hp : Continuous p) (hs : Surjective p)
    (h : ∀ ε : ℝ, 0 < ε → ∀ δ : ℝ, 0 < δ → ∃ g : X ≃ₜ X,
      (∀ x, dist (p (g x)) (p x) < ε) ∧ ∀ a b, p a = p b → dist (g a) (g b) < δ) :
    IsNearHomeomorphism p := by
  refine CanShrink.isNearHomeomorphism ?_ hp hs.denseRange
  intro U hu hdu V hv hdv
  obtain ⟨ε, he, hU⟩ := compact_control hu hdu
  obtain ⟨δ, hd, hV⟩ := compact_control hv hdv
  obtain ⟨g, h1, h2⟩ := h ε he δ hd
  refine ⟨g, fun _ _ hdiag ↦ ⟨g, fun x ↦ hdiag _⟩, fun x ↦ hU _ _
    ((dist_comm _ _).trans_lt (h1 x)), fun y ↦ ?_⟩
  obtain ⟨r, hr, hm⟩ := bound_bad _ (hv.preimage (g.prodCongr g).continuous).isClosed_compl _
    ((hp.comp continuous_fst).dist (hp.comp continuous_snd)) (by
      rintro ⟨x,z⟩ hn
      exact dist_pos.mpr fun hx ↦ hn (hV _ _ (h2 x z hx)))
  refine ⟨ball y (r/2), ball_mem_nhds _ (half_pos hr), fun a b ha hb ↦ ?_⟩
  exact notMem_compl_iff.mp (hm (a,b) (by
    change dist (p a) (p b) < r
    exact (dist_triangle_right _ _ y).trans_lt
      ((add_lt_add (mem_ball.mp ha) (mem_ball.mp hb)).trans_eq (add_halves r))))

omit [CompactSpace X] in
private lemma approx_Z {f : K → X} (e : X ≃ₜ Cube) (hf : Continuous f)
    {δ : ℝ} (hd : 0 < δ) : ∃ g : K → X, Continuous g ∧ Injective g ∧
      IsZSet (range g) ∧ ∀ x, dist (g x) (f x) < δ := by
  obtain ⟨D, ε, he, hh⟩ := close_of_diagonal
    (isOpen_lt ((e.symm.continuous.comp continuous_fst).dist
      (e.symm.continuous.comp continuous_snd)) continuous_const)
    fun x ↦ show dist (e.symm x) (e.symm x) < δ by simpa
  obtain ⟨g, hg, hm⟩ := approximate_cube _ (e.continuous.comp hf) D
  refine ⟨e.symm ∘ g, e.symm.continuous.comp g.continuous,
    e.symm.injective.comp hg.1.isEmbedding.injective, ?_, fun x ↦ ?_⟩
  · rw [range_comp]
    exact transportZ _ hg.2
  have hi : dist (e.symm (g x)) (e.symm (e (f x))) < δ := hh _ _ (by
    intro i hi
    rw [hm x i hi]
    simpa)
  simpa using hi

omit [CompactSpace X] [MetrizableSpace K] in
private lemma toZ (e : X ≃ₜ Cube) {f : K → X} (hc : Continuous f) (hi : Injective f)
    (hz : IsZSet (range f)) :
    IsZEmbedding (⟨e ∘ f, e.continuous.comp hc⟩ : C(K, Cube)) := by
  refine ⟨(e.continuous.comp hc).isClosedEmbedding (e.injective.comp hi), ?_⟩
  change IsZSet (range (e ∘ f))
  rw [range_comp]
  exact transportZ _ hz

omit [CompactSpace X] in
private lemma move_controlled {Z : Type} [MetricSpace Z] (e : X ≃ₜ Cube)
    {p : X → Z} (hp : Continuous p) (f g : K → X) (hf : Continuous f) (hg : Continuous g)
    (hfi : Injective f) (hgi : Injective g) (hfz : IsZSet (range f)) (hgz : IsZSet (range g))
    (H : K × I → X) (hc : Continuous H) (h0 : ∀ x, H (x, 0) = f x)
    (h1 : ∀ x, H (x, 1) = g x) {ε : ℝ} (hε : 0 < ε)
    (ht : ∀ x t u, dist (p (H (x, t))) (p (H (x, u))) < ε) :
    ∃ h : X ≃ₜ X, (∀ x, h (f x) = g x) ∧ ∀ z, dist (p (h z)) (p z) < 5 * ε := by
  obtain ⟨h, hh, h'⟩ := controlled_homotopy _ (hp.comp e.symm.continuous) _ _
    (toZ e hf hfi hfz) (toZ e hg hgi hgz) _ (e.continuous.comp hc)
    (fun x ↦ congrArg e (h0 x)) (fun x ↦ congrArg e (h1 x)) hε
    (fun x t u ↦ by simpa using ht x t u)
  refine ⟨e.trans (h.trans e.symm), fun x ↦ e.symm_apply_eq.mpr (hh x), fun z ↦ ?_⟩
  simpa using h' (e z)

private def mix (a b t : I) : I :=
  ⟨(1 - (t : ℝ)) * a + t * b,
    add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) a.property.1)
      (mul_nonneg t.property.1 b.property.1), by
      nlinarith [mul_nonneg (sub_nonneg.mpr t.property.2) (sub_nonneg.mpr a.property.2),
        mul_nonneg t.property.1 (sub_nonneg.mpr b.property.2)]⟩

private lemma mix0 (a b : I) : mix a b 0 = a := by apply Subtype.ext; simp [mix]
private lemma mix1 (a b : I) : mix a b 1 = b := by apply Subtype.ext; simp [mix]
private lemma mix_self (a t : I) : mix a a t = a := by
  apply Subtype.ext
  dsimp [mix]
  ring

private def lineX (e : X ≃ₜ Cube) (z : X × X × I) : X :=
  e.symm fun i ↦ mix (e z.1 i) (e z.2.1 i) z.2.2

omit [CompactSpace X] in
private lemma continuous_line (e : X ≃ₜ Cube) : Continuous (lineX e) :=
  e.symm.continuous.comp (continuous_pi fun i ↦ by unfold mix; fun_prop)

omit [CompactSpace X] in
private lemma line0 (e : X ≃ₜ Cube) (x y) : lineX e (x, y, 0) = x := by
  simp [lineX, mix0]
omit [CompactSpace X] in
private lemma line1 (e : X ≃ₜ Cube) (x y) : lineX e (x, y, 1) = y := by
  simp [lineX, mix1]

private lemma line_small {Z : Type} [MetricSpace Z] (e : X ≃ₜ Cube) {p : X → Z}
    (hp : Continuous p) {ε : ℝ} (he : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x y, dist x y < δ →
      ∀ t, dist (p (lineX e (x, y, t))) (p x) < ε := by
  obtain ⟨δ, hd, hm⟩ := bound_bad _
    (isClosed_le continuous_const (((hp.comp (continuous_line e)).dist (hp.comp continuous_fst))))
    _ (continuous_fst.dist (continuous_fst.comp continuous_snd)) (by
      rintro ⟨x, y, t⟩ hn
      change ε ≤ dist (p (lineX e (x, y, t))) (p x) at hn
      have : x ≠ y := by
        rintro rfl
        simp [lineX, mix_self, he.not_ge] at hn
      exact dist_pos.mpr this)
  exact ⟨δ, hd, fun x y h t ↦ lt_of_not_ge (hm (x, y, t) h)⟩

omit [CompactSpace X] [MetrizableSpace K] [CompactSpace K] in
private lemma concat {f g : K × I → X} (hf : Continuous f) (hg : Continuous g)
    (hm : ∀ x, f (x, 1) = g (x, 0)) :
    ∃ H : K × I → X, Continuous H ∧ (∀ x, H (x, 0) = f (x, 0)) ∧
      (∀ x, H (x, 1) = g (x, 1)) ∧ ∀ x t, (∃ u, H (x, t) = f (x, u)) ∨
        (∃ u, H (x, t) = g (x, u)) := by
  let F : C(K, X) := ⟨fun x ↦ f (x, 0), hf.comp (continuous_id.prodMk continuous_const)⟩
  let M : C(K, X) := ⟨fun x ↦ f (x, 1), hf.comp (continuous_id.prodMk continuous_const)⟩
  let G : C(K, X) := ⟨fun x ↦ g (x, 1), hg.comp (continuous_id.prodMk continuous_const)⟩
  let U : F.Homotopy M := ⟨⟨f ∘ Prod.swap, hf.comp continuous_swap⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  let V : M.Homotopy G := ⟨⟨g ∘ Prod.swap, hg.comp continuous_swap⟩,
    fun x ↦ (hm x).symm, fun _ ↦ rfl⟩
  refine ⟨(U.trans V) ∘ Prod.swap, (U.trans V).continuous.comp continuous_swap,
    (U.trans V).map_zero_left, (U.trans V).map_one_left, fun x t ↦ ?_⟩
  rw [comp_apply, ContinuousMap.Homotopy.trans_apply]
  split
  · exact Or.inl ⟨_, rfl⟩
  · exact Or.inr ⟨_, rfl⟩

/-- Arbitrarily fine deformations onto an approximate section of a surjection. -/
def Fine (p : X → Y) : Prop :=
  Continuous p ∧ Surjective p ∧
  ∀ ε : ℝ, 0 < ε → ∃ s : Y → X, Continuous s ∧
    ∃ H : X × I → X, Continuous H ∧ (∀ x, H (x, 0) = x) ∧
      (∀ x, H (x, 1) = s (p x)) ∧ ∀ x t, dist (p (H (x, t))) (p x) < ε

omit [CompactSpace Y] in
private lemma shrink_Z {Z : Type} [MetricSpace Z] (e : X ≃ₜ Cube) {p : X → Y}
    (hp : Fine p) (A : Set Y) (ha : IsClosed A) (hz : IsZSet (p ⁻¹' A))
    (q : X → Z) (hq : Continuous q)
    (hq' : ∀ x y, p x = p y → p x ∈ A → q x = q y)
    {ε δ : ℝ} (he : 0 < ε) (hd : 0 < δ) :
    ∃ g : X ≃ₜ X, (∀ x, dist (q (g x)) (q x) < 20 * ε) ∧
      ∀ a b, p a = p b → p a ∈ A → dist (g a) (g b) < δ := by
  let B := p ⁻¹' A
  have hb : IsClosed B := ha.preimage hp.1
  have : CompactSpace B := isCompact_iff_compactSpace.mp hb.isCompact
  obtain ⟨r, hr, hr'⟩ := bound_bad _
    ((hb.preimage continuous_fst).inter (isClosed_le continuous_const
      ((hq.comp continuous_snd).dist (hq.comp continuous_fst)))) _
    ((hp.1.comp continuous_snd).dist (hp.1.comp continuous_fst)) (by
      rintro ⟨x, y⟩ ⟨hx, hy⟩
      change ε ≤ dist (q y) (q x) at hy
      change 0 < dist (p y) (p x)
      exact dist_pos.mpr fun h ↦ he.not_ge (by simpa only [hq' x y h.symm hx, dist_self] using hy))
  obtain ⟨s, cs, H, hc, h0, h1, ht⟩ := hp.2.2 r hr
  have hsmall (x : B) t : dist (q (H (x, t))) (q x) < ε :=
    lt_of_not_ge fun h ↦ hr' (x.val, H (x, t)) (ht _ _) ⟨x.property, h⟩
  obtain ⟨μ, hm, hm'⟩ := line_small e hq he
  let S (x : B) := s (p x)
  obtain ⟨G, cg, ig, zg, mg⟩ := approx_Z (f := S) e (cs.comp (hp.1.comp continuous_subtypeVal))
    (lt_min hm (half_pos hd))
  obtain ⟨F, cf, hF, hG, hfg⟩ := concat
    (hc.comp (continuous_subtypeVal.prodMap continuous_id))
    ((continuous_line e).comp (((cs.comp (hp.1.comp continuous_subtypeVal)).comp
      continuous_fst).prodMk ((cg.comp continuous_fst).prodMk continuous_snd)))
    (fun x : B ↦ by simpa only [comp_apply, Prod.map_apply, id_eq, line0] using h1 x.val)
  have hF' (x : B) t : dist (q (F (x, t))) (q x) < 2 * ε := by
    rcases hfg x t with ⟨u, hu⟩ | ⟨u, hu⟩
    · rw [hu]
      exact (hsmall x u).trans (by linarith)
    have h := hsmall x 1
    rw [h1] at h
    rw [hu]
    exact (dist_triangle _ (q (S x)) _).trans_lt
      ((add_lt_add (hm' _ _ ((dist_comm _ _).trans_lt (lt_min_iff.mp (mg x)).1) u) h).trans_eq
        (by ring))
  have hZ : IsZSet (range (Subtype.val : B → X)) := by rw [Subtype.range_coe]; exact hz
  obtain ⟨g, hg, hg'⟩ := move_controlled e hq _ _ continuous_subtypeVal cg
    Subtype.val_injective ig hZ zg F cf (fun x ↦ (hF x).trans (h0 x.val))
    (fun x ↦ (hG x).trans (line1 e _ _)) (show 0 < 4 * ε by positivity)
    (fun x t u ↦ (dist_triangle_right _ _ (q x)).trans_lt
      ((add_lt_add (hF' x t) (hF' x u)).trans_eq (by ring)))
  refine ⟨g, fun x ↦ (hg' x).trans_eq (by ring), fun a b hab ha' ↦ ?_⟩
  let x : B := ⟨a, ha'⟩
  let y : B := ⟨b, show p b ∈ A from hab ▸ ha'⟩
  have heq : S x = S y := congrArg s hab
  change dist (g x) (g y) < δ
  rw [hg, hg]
  exact (dist_triangle_right _ _ (S y)).trans_lt ((add_lt_add
    (heq ▸ (lt_min_iff.mp (mg x)).2 : dist (G x) (S y) < δ / 2)
    (lt_min_iff.mp (mg y)).2).trans_eq (add_halves δ))


omit [CompactSpace X] in
private lemma z_approx {A : Set X} (ha : IsZSet A) {ε : ℝ} (he : 0 < ε) :
    ∃ f : X → X, Continuous f ∧ (∀ x, f x ∉ A) ∧ ∀ x, dist (f x) x < ε := by
  obtain ⟨f, hf, hn, hm⟩ := ha.2 (range fun x ↦ ball x (ε / 2))
    (by rintro _ ⟨x, rfl⟩; exact isOpen_ball)
    (eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, mem_ball_self (half_pos he)⟩)
  refine ⟨f, hf, hn, fun x ↦ ?_⟩
  obtain ⟨_, ⟨z, rfl⟩, hx, hy⟩ := hm x
  exact (dist_triangle_right _ _ z).trans_lt
    ((add_lt_add (mem_ball.mp hy) (mem_ball.mp hx)).trans_eq (add_halves ε))

private lemma z_of_approx {A : Set X} (ha : IsClosed A)
    (h : ∀ ε : ℝ, 0 < ε → ∃ f : X → X, Continuous f ∧ (∀ x, f x ∉ A) ∧
      ∀ x, dist (f x) x < ε) : IsZSet A := by
  refine ⟨ha, fun 𝒰 ho hc ↦ ?_⟩
  obtain ⟨ε, he, hm⟩ := compact_control
    (V := ⋃ U ∈ 𝒰, U ×ˢ U) (isOpen_biUnion fun _ hu ↦ (ho _ hu).prod (ho _ hu))
    (fun x ↦ by
      obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ 𝒰 by rw [hc]; trivial)
      exact mem_biUnion hu ⟨hx, hx⟩)
  obtain ⟨f, hf, hn, hh⟩ := h ε he
  exact ⟨f, hf, hn, fun x ↦ by
    simpa only [mem_iUnion, mem_prod, exists_prop] using
      hm x (f x) ((dist_comm _ _).trans_lt (hh x))⟩

private lemma quotient_Z {A : Set X} (ha : IsZSet A)
    {q : X → Y} (hc : Continuous q) (hn : IsNearHomeomorphism q)
    (hs : ∀ x y, q x = q y → x ∈ A → y ∈ A) : IsZSet (q '' A) := by
  apply z_of_approx (ha.1.isCompact.image hc).isClosed
  intro ε he
  obtain ⟨δ, hd, hm⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hc) _ (half_pos he)
  obtain ⟨f, hf, hfa, hf'⟩ := z_approx ha hd
  obtain ⟨e, he'⟩ := hn _ (isOpen_lt (continuous_fst.dist continuous_snd)
    (continuous_const (y := ε / 2))) (fun y ↦ show dist y y < ε / 2 by simpa using half_pos he)
  refine ⟨q ∘ f ∘ e.symm, hc.comp (hf.comp e.symm.continuous), ?_, fun y ↦ ?_⟩
  · rintro y ⟨x, hx, hxy⟩
    exact hfa _ (hs _ _ hxy hx)
  obtain ⟨x, rfl⟩ := e.surjective y
  simp only [comp_apply, Homeomorph.symm_apply_apply]
  exact (dist_triangle _ (q x) _).trans_lt
    ((add_lt_add (hm (hf' x)) (he' x)).trans_eq (add_halves ε))

omit [CompactSpace Y] in
private lemma partial_collapse (e : X ≃ₜ Cube) {p : X → Y} (hp : Fine p)
    (A : Set Y) (ha : IsClosed A) (hz : IsZSet (p ⁻¹' A)) {ε : ℝ} (he : 0 < ε) :
    ∃ q : X → X, Continuous q ∧ IsNearHomeomorphism q ∧ IsZSet (q '' (p ⁻¹' A)) ∧
      (∀ x, dist (p (q x)) (p x) < ε) ∧
      ∀ x y, q x = q y ↔ x = y ∨ p x = p y ∧ p x ∈ A := by
  classical
  let _ := metrizableSpaceMetric (ℝ × (ℕ → ℝ))
  let B := p ⁻¹' A
  have hb : IsClosed B := ha.preimage hp.1
  let w (x : X) := if B.Nonempty then infDist x B else (1 : ℝ)
  have cw : Continuous w := by
    unfold w
    split_ifs
    · exact continuous_infDist_pt _
    · exact continuous_const
  have hw (x) : w x = 0 ↔ x ∈ B := by
    unfold w
    split_ifs with h
    · exact (hb.mem_iff_infDist_zero h).symm
    · simp [not_nonempty_iff_eq_empty.mp h]
  let F (x : X) := (p x, w x, fun i ↦ w x * (e x i : ℝ))
  have cF : Continuous F := hp.1.prodMk (cw.prodMk (continuous_pi fun i ↦
    cw.mul ((continuous_apply i).comp e.continuous).subtypeVal))
  let Z := range F
  have : CompactSpace Z := isCompact_iff_compactSpace.mp (isCompact_range cF)
  let Q : X → Z := rangeFactorization F
  have cQ : Continuous Q := cF.subtype_mk _
  have hQ (x y) : Q x = Q y ↔ x = y ∨ p x = p y ∧ p x ∈ A := by
    constructor
    · intro h
      have heq : F x = F y := congrArg Subtype.val h
      by_cases hx : x ∈ B
      · exact Or.inr ⟨congrArg Prod.fst heq, hx⟩
      left
      apply e.injective
      funext i
      apply Subtype.ext
      apply mul_left_cancel₀ (mt (hw x).mp hx)
      have hw' : w x = w y := congrArg (fun z ↦ z.2.1) heq
      have h' : w x * (e x i : ℝ) = w y * (e y i : ℝ) := congrArg (fun z ↦ z.2.2 i) heq
      rwa [← hw'] at h'
    rintro (rfl | ⟨h, hx⟩)
    · rfl
    apply Subtype.ext
    change F x = F y
    simp only [F, h, (hw x).mpr hx, (hw y).mpr (show p y ∈ A from h ▸ hx), zero_mul]
  have hn : IsNearHomeomorphism Q := by
    apply compact_bing Q cQ rangeFactorization_surjective
    intro r hr δ hd
    obtain ⟨g, hg, hm⟩ := shrink_Z e hp A ha hz Q cQ
      (fun _ _ h h' ↦ (hQ _ _).mpr (.inr ⟨h, h'⟩)) (show 0 < r / 20 by positivity) hd
    refine ⟨g, fun x ↦ (hg x).trans_eq (by ring), fun x y h ↦ ?_⟩
    rcases (hQ x y).mp h with rfl | ⟨h1, h2⟩
    · simpa
    exact hm x y h1 h2
  have hz' := quotient_Z hz cQ hn (by
    intro x y h hx
    rcases (hQ x y).mp h with rfl | ⟨h1, -⟩
    · exact hx
    exact show p y ∈ A from h1 ▸ (show p x ∈ A from hx))
  let r : Z → Y := fun z ↦ z.val.1
  have cr : Continuous r := continuous_subtypeVal.fst
  obtain ⟨d, hm⟩ := hn _ (isOpen_lt ((cr.comp continuous_fst).dist (cr.comp continuous_snd))
    (continuous_const (y := ε))) fun z ↦ show dist (r z) (r z) < ε by simpa
  refine ⟨d.symm ∘ Q, d.symm.continuous.comp cQ, near_postcomp hn d.symm, ?_, ?_, ?_⟩
  · rw [image_comp]
    exact transportZ d.symm hz'
  · intro x
    have h : dist (p (d.symm (Q x))) (r (d (d.symm (Q x)))) < ε := hm _
    rwa [d.apply_symm_apply] at h
  intro x y
  simpa only [comp_apply, d.symm.injective.eq_iff] using hQ x y


/-- Local control by a continuous interpolation. -/
def Blends (Y : Type) [MetricSpace Y] : Prop :=
  ∃ l : Y × Y × I → Y, Continuous l ∧ (∀ a b, l (a, b, 0) = a) ∧
    (∀ a b, l (a, b, 1) = b) ∧ ∀ a t, l (a, a, t) = a

private lemma blend_small (hy : Blends Y) {ε : ℝ} (he : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∃ l : Y × Y × I → Y, Continuous l ∧
      (∀ a b, l (a, b, 0) = a) ∧ (∀ a b, l (a, b, 1) = b) ∧
      ∀ a b, dist a b < δ → ∀ t, dist (l (a, b, t)) a < ε := by
  obtain ⟨l, cl, h0, h1, hl⟩ := hy
  obtain ⟨δ, hd, hm⟩ := bound_bad _ (isClosed_le continuous_const (cl.dist continuous_fst))
    _ (continuous_fst.dist (continuous_fst.comp continuous_snd)) (by
      rintro ⟨x, y, t⟩ hn
      change ε ≤ dist (l (x, y, t)) x at hn
      change 0 < dist x y
      exact dist_pos.mpr (by rintro rfl; rw [hl, dist_self] at hn; exact he.not_ge hn))
  exact ⟨δ, hd, l, cl, h0, h1, fun a b h t ↦ lt_of_not_ge (hm (a, b, t) h)⟩

omit [CompactSpace X] in
private lemma move_fine (e : X ≃ₜ Cube) {p : X → Y} (hp : Fine p) (hy : Blends Y)
    {ε : ℝ} (he : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ f g : K → X, Continuous f → Continuous g →
      Injective f → Injective g → IsZSet (range f) → IsZSet (range g) →
      (∀ x, dist (p (f x)) (p (g x)) < δ) →
      ∃ h : X ≃ₜ X, (∀ x, h (f x) = g x) ∧ ∀ z, dist (p (h z)) (p z) < 20 * ε := by
  obtain ⟨δ, hd, l, cl, l0, l1, hl⟩ := blend_small hy he
  refine ⟨min δ ε, lt_min hd he, fun f g cf cg fi gi fz gz hfg ↦ ?_⟩
  obtain ⟨s, cs, H, hc, h0, h1, ht⟩ := hp.2.2 ε he
  let M (x : K) t := l (p (f x), p (g x), t)
  have cm : Continuous fun z : K × I ↦ s (M z.1 z.2) := cs.comp (cl.comp
    (((hp.1.comp cf).comp continuous_fst).prodMk
      (((hp.1.comp cg).comp continuous_fst).prodMk continuous_snd)))
  have hm (x : K) t : dist (p (s (M x t))) (p (f x)) < 2 * ε := by
    obtain ⟨z, hz⟩ := hp.2.1 (M x t)
    have h := ht z 1
    rw [h1, hz] at h
    exact (dist_triangle _ (M x t) _).trans_lt
      ((add_lt_add h (hl _ _ (lt_min_iff.mp (hfg x)).1 t)).trans_eq (by ring))
  obtain ⟨L, cL, L0, L1, hL⟩ := concat (hc.comp (cf.prodMap continuous_id)) cm
    (fun x ↦ by simpa only [M, comp_apply, Prod.map_apply, id_eq, l0] using h1 (f x))
  obtain ⟨U, cU, U0, U1, hU⟩ := concat cL
    (hc.comp (cg.prodMap (show Continuous (unitInterval.symm : I → I) by fun_prop)))
    (fun x ↦ by
      simpa only [M, comp_apply, Prod.map_apply, unitInterval.symm_zero, l1, h1] using L1 x)
  have hu (x t) : dist (p (U (x, t))) (p (f x)) < 2 * ε := by
    rcases hU x t with ⟨v, hv⟩ | ⟨u, hu⟩
    · rw [hv]
      rcases hL x v with ⟨u, hu⟩ | ⟨u, hu⟩
      · rw [hu]
        exact (ht _ _).trans (by linarith)
      rw [hu]
      exact hm _ _
    rw [hu]
    exact (dist_triangle_right _ _ (p (g x))).trans_lt
      ((add_lt_add (ht _ _) (lt_min_iff.mp (hfg x)).2).trans_eq (by ring))
  obtain ⟨h, hh, h'⟩ := move_controlled e hp.1 f g cf cg fi gi fz gz U cU
    (fun x ↦ (U0 x).trans ((L0 x).trans (h0 (f x))))
    (fun x ↦ by simp only [U1, comp_apply, Prod.map_apply, unitInterval.symm_one, h0])
    (show 0 < 4 * ε by positivity) (fun x t u ↦ (dist_triangle_right _ _ (p (f x))).trans_lt
      ((add_lt_add (hu x t) (hu x u)).trans_eq (by ring)))
  exact ⟨h, hh, fun z ↦ (h' z).trans_eq (by ring)⟩

omit [CompactSpace Y] in
private lemma factor_collapse {p : X → Y} (hp : Fine p)
    {q : X → X} (cq : Continuous q) {g : K → Y} (cg : Continuous g) (ig : Injective g)
    (hq : ∀ x y, q x = q y ↔ x = y ∨ p x = p y ∧ p x ∈ range g) :
    ∃ j : K → X, Continuous j ∧ Injective j ∧ range j = q '' (p ⁻¹' range g) ∧
      ∀ k x, p x = g k → q x = j k := by
  choose f hf using fun k ↦ hp.2.1 (g k)
  have hj (k x) (h : p x = g k) : q x = q (f k) :=
    (hq _ _).mpr (Or.inr ⟨h.trans (hf k).symm, k, h.symm⟩)
  refine ⟨q ∘ f, ?_, fun k l h ↦ ?_, ?_, hj⟩
  · let D := {z : K × X | p z.2 = g z.1}
    have : CompactSpace D := isCompact_iff_compactSpace.mp
      (isClosed_eq (hp.1.comp continuous_snd) (cg.comp continuous_fst)).isCompact
    have hπ : IsQuotientMap (fun z : D ↦ z.val.1) := .of_surjective_continuous
      (fun k ↦ ⟨⟨(k, f k), hf k⟩, rfl⟩) continuous_subtypeVal.fst
    rw [hπ.continuous_iff]
    exact (cq.comp continuous_subtypeVal.snd).congr (fun z ↦ hj _ _ z.property)
  · have h' : p (f k) = p (f l) :=
      ((hq _ _).mp h).elim (congrArg p) And.left
    exact ig ((hf k).symm.trans (h'.trans (hf l)))
  ext x
  constructor
  · rintro ⟨k, rfl⟩
    exact ⟨f k, ⟨k, (hf k).symm⟩, rfl⟩
  rintro ⟨u, ⟨k, hk⟩, rfl⟩
  exact ⟨k, (hj _ _ hk.symm).symm⟩


omit [CompactSpace Y] in
private lemma ladder {p : X → Y} (hp : Continuous p) {v : X → I} (hv : Continuous v)
    (h0 : ∀ x y, p x = p y → v x = 0 → v y = 0)
    {a : ℝ} (ha : 0 < a) (n : ℕ) :
    ∃ f : I → ℝ, Continuous f ∧ StrictMono f ∧ f 0 = 0 ∧ f 1 = n + (1 : ℝ) ∧
      (∀ t : I, a ≤ (t : ℝ) → (n : ℝ) ≤ f t) ∧
      ∀ x y, p x = p y → f (v y) - f (v x) ≤ 2 := by
  induction n with
  | zero =>
    refine ⟨Subtype.val, continuous_subtypeVal, fun _ _ h ↦ h, rfl, by simp, ?_, ?_⟩
    · intro t _
      simpa using t.property.1
    intro x y _
    exact (sub_le_self _ (v x).property.1).trans ((v y).property.2.trans (by norm_num))
  | succ n ih =>
    obtain ⟨f, cf, mf, f0, f1, hf, hf'⟩ := ih
    obtain ⟨r, hr, hm⟩ := bound_bad _
      ((isClosed_eq (hp.comp continuous_fst) (hp.comp continuous_snd)).inter
        (isClosed_le continuous_const (cf.comp (hv.comp continuous_snd)))) _
      (hv.comp continuous_fst).subtypeVal (by
        rintro ⟨x, y⟩ ⟨hxy, hy⟩
        change (1 : ℝ) ≤ f (v y) at hy
        exact lt_of_le_of_ne (v x).property.1 (fun h ↦ by
          rw [h0 x y hxy (Subtype.ext h.symm), f0] at hy
          norm_num at hy))
    let d := min (min a r) 1
    have hd : 0 < d := lt_min (lt_min ha hr) zero_lt_one
    let g (t : I) := min ((t : ℝ) / d) 1
    have cg : Continuous g := by unfold g; fun_prop
    have mg : Monotone g := fun _ _ h ↦ min_le_min_right _ (div_le_div_of_nonneg_right h hd.le)
    have g0 : g 0 = 0 := by simp [g]
    have gs (t : I) (h : d ≤ t) : g t = 1 :=
      min_eq_right ((one_le_div hd).mpr h)
    refine ⟨fun t ↦ f t + g t, cf.add cg, fun _ _ h ↦ add_lt_add_of_lt_of_le (mf h) (mg h.le),
      by simp [f0, g0], by simp only [f1, gs 1 (min_le_right _ _), Nat.cast_succ], ?_, ?_⟩
    · intro t ht
      simp only [gs t ((min_le_of_left_le (min_le_left _ _)).trans ht), Nat.cast_succ]
      exact add_le_add_left (hf t ht) _
    intro x y hxy
    by_cases hx : d ≤ (v x : ℝ)
    · simp only [gs _ hx]
      linarith only [hf' x y hxy, show g (v y) ≤ 1 from min_le_right _ _]
    have hvy : f (v y) < 1 :=
      lt_of_not_ge fun hy ↦ hm (x,y) ((lt_of_not_ge hx).trans_le
        (min_le_of_left_le (min_le_right _ _))) ⟨hxy, hy⟩
    have hfx : 0 ≤ f (v x) := f0 ▸ mf.monotone (show (0 : I) ≤ v x from (v x).property.1)
    have hgx : 0 ≤ g (v x) := g0 ▸ mg (show (0 : I) ≤ v x from (v x).property.1)
    linarith only [hvy, hfx, hgx, show g (v y) ≤ 1 from min_le_right _ _]

omit [CompactSpace Y] in
private lemma reparametrize {p : X → Y} (hp : Continuous p) {v : X → I} (hv : Continuous v)
    (h0 : ∀ x y, p x = p y → v x = 0 → v y = 0)
    {a ε : ℝ} (ha : 0 < a) (he : 0 < ε) :
    ∃ f : I → I, Continuous f ∧ StrictMono f ∧ f 0 = 0 ∧ f 1 = 1 ∧
      (∀ t : I, a ≤ (t : ℝ) → dist (f t) 1 < ε) ∧
      ∀ x y, p x = p y → dist (f (v y)) (f (v x)) < ε := by
  obtain ⟨n, hn⟩ := exists_nat_gt (2 / ε)
  obtain ⟨f, cf, mf, f0, f1, hf, hf'⟩ := ladder hp hv h0 ha n
  have hs : 2 < ε * (n + (1 : ℝ)) := by
    nlinarith only [he, (div_lt_iff₀ he).mp hn]
  have hd : 0 < n + (1 : ℝ) := by positivity
  let F (t : I) : I := ⟨f t / (n + (1 : ℝ)), div_nonneg
    (f0 ▸ mf.monotone (show (0 : I) ≤ t from t.property.1)) hd.le,
    (div_le_one hd).mpr ((mf.monotone (show t ≤ 1 from t.property.2)).trans_eq f1)⟩
  have mF : StrictMono F := fun _ _ h ↦ div_lt_div_of_pos_right (mf h) hd
  have hl (x y : I) (h : f x - f y ≤ 2) (h' : f y - f x ≤ 2) : dist (F x) (F y) < ε := by
    change dist (f x / _) (f y / _) < ε
    rw [Real.dist_eq, ← sub_div, abs_div, abs_of_pos hd, div_lt_iff₀ hd, abs_lt]
    constructor <;> linarith
  have h1 : F 1 = 1 := Subtype.ext (by simpa [F, f1] using div_self hd.ne')
  refine ⟨F, (cf.div_const _).subtype_mk _, mF, Subtype.ext (by simp [F, f0]),
    h1, fun t ht ↦ ?_, fun x y hxy ↦ hl _ _ (hf' x y hxy) (hf' y x hxy.symm)⟩
  rw [← h1]
  exact hl t 1 (by linarith [mf.monotone (show t ≤ 1 from t.property.2)])
    (by linarith [hf t ht])


private lemma faceZ (X : Type) [MetricSpace X] [CompactSpace X] (t : I) (ht : t = 0 ∨ t = 1) :
    IsZSet (range (fun x : X ↦ (x, t))) := by
  apply z_of_approx (isCompact_range (continuous_id.prodMk continuous_const)).isClosed
  intro ε he
  let d := min (ε / 2) 1
  have hd : 0 < d := lt_min (half_pos he) zero_lt_one
  have hd' : d < ε := (min_le_left _ _).trans_lt (half_lt_self he)
  let r : I := ⟨d, hd.le, min_le_right _ _⟩
  let u : I := unitInterval.symm r
  have hu : (u : ℝ) = 1 - d := rfl
  rcases ht with rfl | rfl
  · refine ⟨fun z ↦ (z.1, max z.2 r), continuous_fst.prodMk
      (continuous_snd.max continuous_const), ?_, ?_⟩
    · rintro z ⟨x, h⟩
      have h' : 0 = max z.2 r := congrArg Prod.snd h
      exact (show (0 : I) < r from hd).not_ge ((le_max_right _ _).trans_eq h'.symm)
    rintro ⟨x, t⟩
    change max (dist x x) (dist (max t r) t) < ε
    rw [dist_self, max_lt_iff]
    refine ⟨he, ?_⟩
    rcases le_total t r with h | h
    · rw [max_eq_right h]
      change dist d (t : ℝ) < ε
      rw [Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr (show (t : ℝ) ≤ d from h))]
      exact (sub_le_self _ t.property.1).trans_lt hd'
    simpa [max_eq_left h]
  refine ⟨fun z ↦ (z.1, min z.2 u), continuous_fst.prodMk
    (continuous_snd.min continuous_const), ?_, ?_⟩
  · rintro z ⟨x, h⟩
    have h' : 1 = min z.2 u := congrArg Prod.snd h
    exact (show u < (1 : I) from show (u : ℝ) < 1 by linarith).not_ge
      (h'.trans_le (min_le_right _ _))
  rintro ⟨x, t⟩
  change max (dist x x) (dist (min t u) t) < ε
  rw [dist_self, max_lt_iff]
  refine ⟨he, ?_⟩
  rcases le_total t u with h | h
  · simpa [min_eq_left h]
  rw [min_eq_right h]
  change dist (u : ℝ) (t : ℝ) < ε
  rw [Real.dist_eq, abs_lt]
  constructor <;> linarith [t.property.2, show (u : ℝ) ≤ t from h]

omit [CompactSpace X] [CompactSpace Y] in
private lemma fine_prod {T : Type} [MetricSpace T] {p : X → Y} (hp : Fine p) :
    Fine (fun z : X × T ↦ (p z.1, z.2)) := by
  refine ⟨hp.1.prodMap continuous_id, ?_, fun ε he ↦ ?_⟩
  · rintro ⟨y, t⟩
    obtain ⟨x, rfl⟩ := hp.2.1 y
    exact ⟨(x, t), rfl⟩
  obtain ⟨s, cs, H, ch, h0, h1, ht⟩ := hp.2.2 _ he
  refine ⟨fun z ↦ (s z.1, z.2), cs.prodMap continuous_id,
    fun z ↦ (H (z.1.1, z.2), z.1.2), by fun_prop,
    fun x ↦ Prod.ext (h0 _) rfl, fun x ↦ Prod.ext (h1 _) rfl, fun x t ↦ ?_⟩
  simpa only [Prod.dist_eq, max_lt_iff, dist_self] using And.intro (ht x.1 t) he

omit [CompactSpace X] [CompactSpace Y] in
private lemma fine_cyl {p : X → Y} (hp : Fine p) :
    Fine (fun z : X × I ↦ p z.1) := by
  refine ⟨hp.1.comp continuous_fst, ?_, fun ε he ↦ ?_⟩
  · intro y
    obtain ⟨x, rfl⟩ := hp.2.1 y
    exact ⟨(x, 0), rfl⟩
  obtain ⟨s, cs, H, ch, h0, h1, ht⟩ := hp.2.2 _ he
  exact ⟨fun y ↦ (s y, 0), cs.prodMk continuous_const,
    fun z ↦ (H (z.1.1, z.2), mix z.1.2 0 z.2), by unfold mix; fun_prop,
    fun x ↦ Prod.ext (h0 _) (mix0 _ _), fun x ↦ Prod.ext (h1 _) (mix1 _ _), fun x t ↦ ht _ _⟩

private lemma align_bottom (e : X × I ≃ₜ Cube) {p : X → Y} (hp : Fine p) (hy : Blends Y)
    (hn : ∀ ε : ℝ, 0 < ε → ∃ g : X → Y, Continuous g ∧ Injective g ∧
      IsZSet ((fun z : X × I ↦ p z.1) ⁻¹' range g) ∧ ∀ x, dist (g x) (p x) < ε)
    {ε : ℝ} (he : 0 < ε) :
    ∃ q : X × I → X × I, Continuous q ∧ IsNearHomeomorphism q ∧
      (∀ x, dist (p (q x).1) (p x.1) < 21 * ε) ∧
      ∀ x y, p x.1 = p y.1 → (q x).2 = 0 → q x = q y := by
  let P (z : X × I) := p z.1
  have hp' : Fine P := fine_cyl hp
  obtain ⟨δ, hd, hm⟩ := move_fine (K := X) e hp' hy he
  obtain ⟨g, cg, ig, zg, hg⟩ := hn _ (half_pos hd)
  obtain ⟨q, cq, nq, zq, hq, eq⟩ := partial_collapse e hp' _ (isCompact_range cg).isClosed zg
    (lt_min (half_pos hd) he)
  obtain ⟨j, cj, ij, rj, hj⟩ := factor_collapse hp' cq cg ig eq
  rw [← rj] at zq
  obtain ⟨h, hh, ht⟩ := hm j (fun x ↦ (x, 0)) cj (continuous_id.prodMk continuous_const) ij
    (fun _ _ h ↦ congrArg Prod.fst h) zq (faceZ X _ (Or.inl rfl)) (by
      intro x
      obtain ⟨z, hz⟩ := hp'.2.1 (g x)
      rw [← hj x z hz]
      exact (dist_triangle _ (P z) _).trans_lt ((add_lt_add
        (lt_min_iff.mp (hq z)).1 (by rw [hz]; exact hg x)).trans_eq (add_halves δ)))
  refine ⟨h ∘ q, h.continuous.comp cq, near_postcomp nq h,
    fun x ↦ (dist_triangle _ (P (q x)) _).trans_lt
      ((add_lt_add (ht (q x)) (lt_min_iff.mp (hq x)).2).trans_eq (by ring)), ?_⟩
  intro x y hxy h0
  have hx : q x = j (h (q x)).1 := h.injective
    ((Prod.ext rfl h0 : h (q x) = ((h (q x)).1, 0)).trans (hh _).symm)
  obtain ⟨z, hz, hz'⟩ := (show q x ∈ q '' (P ⁻¹' range g) by
    rw [← rj, hx]; exact mem_range_self _)
  have hpz : P z = P x := ((eq z x).mp hz').elim (congrArg P) And.left
  exact congrArg h ((eq x y).mpr (Or.inr ⟨hxy, hpz ▸ (show P z ∈ range g from hz)⟩))


omit [CompactSpace Y] in
private lemma edwards {p : X → Y} (hp : Continuous p)
    {q : X × I → X × I} (cq : Continuous q)
    (hq : ∀ x y : X × I, p x.1 = p y.1 → (q x).2 = 0 → q x = q y)
    {k : X × I → X × I} (ck : Continuous k)
    {ε δ : ℝ} (hd : 0 < δ)
    (hk : ∀ x y, dist (p x) (p y) < 2 * ε → dist (k (x, 1)) (k (y, 1)) < δ)
    (hq' : ∀ x, dist (p (q x).1) (p x.1) < ε) :
    ∃ m : X × I ≃ₜ X × I, (∀ z, (m z).1 = z.1) ∧
      ∀ x y : X × I, p x.1 = p y.1 → dist (k (m (q x))) (k (m (q y))) < 3 * δ := by
  let P (z : X × I) := p z.1
  have cp : Continuous P := hp.comp continuous_fst
  let V (z : X × I) := (q z).2
  have cv : Continuous V := cq.snd
  let H (z : X × I) := (q z).1
  have ch : Continuous H := cq.fst
  obtain ⟨r, hr, hm⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous ck) _ hd
  obtain ⟨a, ha, hl⟩ := bound_bad _
    ((isClosed_eq (cp.comp continuous_fst) (cp.comp continuous_snd)).inter
      (isClosed_le continuous_const
        ((ch.comp continuous_fst).dist (ch.comp continuous_snd)))) _
    (cv.comp continuous_fst).subtypeVal (by
      rintro ⟨x, y⟩ ⟨hxy, hy⟩
      change r ≤ dist (q x).1 (q y).1 at hy
      exact lt_of_le_of_ne (V x).property.1 (fun h ↦ by
        rw [hq x y hxy (Subtype.ext h.symm), dist_self] at hy
        exact hr.not_ge hy))
  obtain ⟨f, cf, mf, f0, f1, hft, hf⟩ := reparametrize cp cv
    (fun x y hxy h ↦ (congrArg Prod.snd (hq x y hxy h)).symm.trans h) ha hr
  obtain ⟨m, hm'⟩ := liftHomeo (fun z : X × I ↦ f z.2) (cf.comp continuous_snd)
    (fun _ ↦ mf) (fun _ ↦ f0) (fun _ ↦ f1)
  refine ⟨m, fun z ↦ by rw [hm'], fun x y hxy ↦ ?_⟩
  rw [hm', hm']
  by_cases h : dist (H x) (H y) < r
  · exact (hm (show dist (H x, f (V x)) (H y, f (V y)) < r from
      max_lt h (hf y x hxy.symm))).trans (by linarith)
  have hx : a ≤ (V x : ℝ) :=
    le_of_not_gt fun hx ↦ hl (x, y) hx ⟨hxy, le_of_not_gt h⟩
  have hy : a ≤ (V y : ℝ) :=
    le_of_not_gt fun hy ↦ hl (y, x) hy ⟨hxy.symm, (le_of_not_gt h).trans_eq (dist_comm _ _)⟩
  have hh (z) (hz : a ≤ (V z : ℝ)) : dist (k (H z, f (V z))) (k (H z, 1)) < δ :=
    hm (max_lt (by simpa using hr : dist (H z) (H z) < r) (hft _ hz))
  refine (dist_triangle4 _ (k (H x, 1)) (k (H y, 1)) _).trans_lt ?_
  have hmid := hk (H x) (H y)
  have hxp := hq' x
  have hyp := hq' y
  have hclose : dist (p (H x)) (p (H y)) < 2 * ε := by
    rw [← hxy] at hyp
    exact (dist_triangle_right _ _ (p x.1)).trans_lt
      ((add_lt_add hxp hyp).trans_eq (by ring))
  linarith only [hh x hx, hmid hclose, (dist_comm _ _).trans_lt (hh y hy)]


/-- A version of the Edwards argument for the product cylinder, using
partial collapse over the image of an approximating embedding. -/
theorem nice_near (e : X ≃ₜ Cube) {p : X → Y} (hp : Fine p) (hy : Blends Y)
    (hn : ∀ ε : ℝ, 0 < ε → ∃ g : X → Y, Continuous g ∧ Injective g ∧
      IsZSet ((fun z : X × I ↦ p z.1) ⁻¹' range g) ∧ ∀ x, dist (g x) (p x) < ε) :
    IsNearHomeomorphism (fun z : X × I ↦ p z.1) := by
  let P (z : X × I) := p z.1
  have cp : Continuous P := hp.1.comp continuous_fst
  let E := (e.prodCongr (Homeomorph.refl I)).trans cyl
  apply compact_bing P cp (fine_cyl hp).2.1
  intro u hu v hv
  let A : Set (Y × I) := range (fun y : Y ↦ (y, (1 : I)))
  have ha : IsClosed A := (faceZ Y _ (Or.inr rfl)).1
  let R (z : X × I) := (P z, z.2)
  have hr : Fine R := fine_prod hp
  have hz : IsZSet (R ⁻¹' A) := by
    apply subZ (faceZ X _ (Or.inr rfl)) (ha.preimage hr.1)
    rintro ⟨x, t⟩ ⟨y, h⟩
    exact ⟨x, Prod.ext rfl (congrArg (Prod.snd (α := Y)) h)⟩
  obtain ⟨k, hk, hsmall⟩ := shrink_Z E hr _ ha hz P cp
    (fun x y h _ ↦ congrArg Prod.fst h)
    (show 0 < u / 100 by positivity) (show 0 < v / 4 by positivity)
  let T (x : X) := k (x, 1)
  have ct : Continuous T := k.continuous.comp (continuous_id.prodMk continuous_const)
  obtain ⟨r, hr', hm⟩ := bound_bad _
    (isClosed_le continuous_const ((ct.comp continuous_fst).dist (ct.comp continuous_snd)))
      _ ((hp.1.comp continuous_fst).dist (hp.1.comp continuous_snd)) (by
        rintro ⟨x, y⟩ h
        change 0 < dist (p x) (p y)
        exact dist_pos.mpr fun hx ↦ (hsmall (x, 1) (y, 1) (Prod.ext hx rfl)
          ⟨p x, rfl⟩).not_ge h)
  obtain ⟨q, cq, nq, hq, heq⟩ := align_bottom E hp hy
    hn (lt_min (show 0 < u / 100 by positivity) (show 0 < r / 100 by positivity))
  have hq' (x) : dist (P (q x)) (P x) < r / 2 := (hq x).trans_le (by
    linarith only [min_le_right (u / 100) (r / 100), hr'])
  obtain ⟨m, hm', hsh⟩ := edwards hp.1 cq heq k.continuous
    (show 0 < v / 4 by positivity) (fun x y h ↦ lt_of_not_ge
      (hm (x, y) (by simpa only [comp_apply, mul_div_cancel₀ _ (two_ne_zero' ℝ)] using h))) hq'
  let G := m.trans k
  have ht (x : X × I) : dist (P (G (q x))) (P x) < u / 2 := by
    refine (dist_triangle _ (P (m (q x))) _).trans_lt ?_
    have h : P (m (q x)) = P (q x) := congrArg p (hm' _)
    have ha' : dist (P (m (q x))) (P x) < 21 * min (u / 100) (r / 100) :=
      h.symm ▸ hq x
    dsimp only [G, Homeomorph.trans_apply]
    linarith only [hk (m (q x)), ha', min_le_left (u / 100) (r / 100), hu]
  obtain ⟨a, ha'⟩ := near_postcomp nq G _
    ((isOpen_lt (continuous_fst.dist continuous_snd) (continuous_const (y := v / 8))).inter
      (isOpen_lt ((cp.comp continuous_fst).dist (cp.comp continuous_snd))
        (continuous_const (y := u / 2))))
    (fun x ↦ show dist x x < v / 8 ∧ dist (P x) (P x) < u / 2 by
      rw [dist_self, dist_self]; constructor <;> positivity)
  have h1 (x) : dist (G (q x)) (a x) < v / 8 := (ha' x).1
  have h2 (x) : dist (P (G (q x))) (P (a x)) < u / 2 := (ha' x).2
  refine ⟨a, fun x ↦ (dist_triangle_left _ _ (P (G (q x)))).trans_lt
    ((add_lt_add (h2 x) (ht x)).trans_eq (add_halves u)), fun x y h ↦ ?_⟩
  have hh : dist (G (q x)) (G (q y)) < 3 * (v / 4) := hsh x y h
  exact (dist_triangle4 _ (G (q x)) (G (q y)) _).trans_lt
    (by linarith only [hh, (dist_comm _ _).trans_lt (h1 x), h1 y])


private def square : Cube × Cube ≃ₜ Cube :=
  Homeomorph.sumArrowHomeomorphProdArrow.symm.trans
    (Homeomorph.piCongrLeft (Y := fun _ : ℕ ↦ I) (Denumerable.eqv _))

private lemma z_fst {A : Set X} (ha : IsZSet A) (Y : Type) [MetricSpace Y] [CompactSpace Y] :
    IsZSet ((Prod.fst : X × Y → X) ⁻¹' A) := by
  apply z_of_approx (ha.1.preimage continuous_fst)
  intro ε he
  obtain ⟨f, hf, hn, hm⟩ := z_approx ha he
  exact ⟨Prod.map f id, hf.prodMap continuous_id, fun x ↦ hn x.1,
    fun x ↦ max_lt (hm _) (by simpa using he : dist x.2 x.2 < ε)⟩

omit [CompactSpace X] [CompactSpace Y] in
private lemma product_blends (hy : Blends Y) (e : X ≃ₜ Cube) : Blends (Y × X) := by
  obtain ⟨l, cl, l0, l1, hl⟩ := hy
  refine ⟨fun z ↦ (l (z.1.1, z.2.1.1, z.2.2), lineX e (z.1.2, z.2.1.2, z.2.2)),
    cl.comp (by fun_prop) |>.prodMk ((continuous_line e).comp (by fun_prop)),
    fun a b ↦ Prod.ext (l0 _ _) (line0 _ _ _), fun a b ↦ Prod.ext (l1 _ _) (line1 _ _ _),
    fun a t ↦ Prod.ext (hl _ _) ?_⟩
  simp [lineX, mix_self]

omit [CompactSpace X] [CompactSpace Y] in
private lemma near_cube (e : X ≃ₜ Cube) {p : X → Y}
    (hn : IsNearHomeomorphism (fun z : X × I ↦ p z.1)) : Nonempty (Y ≃ₜ Cube) := by
  obtain ⟨h, -⟩ := hn univ isOpen_univ (fun _ ↦ trivial)
  exact ⟨h.symm.trans ((e.prodCongr (Homeomorph.refl _)).trans cyl)⟩

/-- A compactum admitting fine deformations from a cube becomes a cube after
taking a product with the Hilbert cube. -/
theorem stabilized (e : X ≃ₜ Cube) {p : X → Y} (hp : Fine p) (hy : Blends Y) :
    Nonempty (Y × X ≃ₜ Cube) := by
  let E := (e.prodCongr e).trans square
  refine near_cube E (nice_near E (fine_prod hp) (product_blends hy e) ?_)
  intro ε he
  obtain ⟨g, cg, ig, zg, hg⟩ := approx_Z e
    (show Continuous (Prod.snd : X × X → X) from continuous_snd) he
  let F (z : X × X) := (p z.1, g z)
  have cF : Continuous F := (hp.1.comp continuous_fst).prodMk cg
  refine ⟨F, cF, fun _ _ h ↦ ig (congrArg Prod.snd h), ?_,
    fun x ↦ max_lt (by simpa using he : dist (p x.1) (p x.1) < ε) (hg x)⟩
  refine z_fst (A := Prod.map p (id : X → X) ⁻¹' range F) ?_ I
  have hs : IsZSet ((Prod.snd : X × X → X) ⁻¹' range g) := by
    convert transportZ (Homeomorph.prodComm X X) (z_fst zg X) using 1
    ext z
    rcases z with ⟨x, y⟩
    simp
  apply subZ hs ((isCompact_range cF).isClosed.preimage (hp.1.prodMap continuous_id))
  rintro z ⟨x, hx⟩
  exact ⟨x, congrArg Prod.snd hx⟩

omit [CompactSpace X] [CompactSpace Y] in
private lemma fine_proj (e : X ≃ₜ Cube) : Fine (Prod.fst : Y × X → Y) := by
  let x := e.symm (fun _ ↦ 0)
  exact ⟨continuous_fst, fun y ↦ ⟨(y, x), rfl⟩, fun ε he ↦ ⟨fun y ↦ (y, x),
    continuous_id.prodMk continuous_const,
    fun z ↦ (z.1.1, lineX e (z.1.2, x, z.2)),
    continuous_fst.fst.prodMk ((continuous_line e).comp (by fun_prop)),
    fun z ↦ Prod.ext rfl (line0 e _ _), fun z ↦ Prod.ext rfl (line1 e _ _),
    fun z _ ↦ by simpa using he⟩⟩

/-- Compact recognition from fine resolution and density of Z-embeddings. -/
theorem recognize (e : X ≃ₜ Cube) {p : X → Y} (hp : Fine p) (hy : Blends Y)
    (hd : Dense {f : C(Y × X, Y) | IsClosedEmbedding f ∧ IsZSet (range f)}) :
    Nonempty (Y ≃ₜ Cube) := by
  obtain ⟨E⟩ := stabilized e hp hy
  refine near_cube E (nice_near E (fine_proj e) hy ?_)
  intro ε he
  let F : C(Y × X, Y) := ⟨Prod.fst, continuous_fst⟩
  obtain ⟨g, hm, ⟨hg, hz⟩⟩ := Metric.dense_iff.mp hd F ε he
  exact ⟨g, g.continuous, hg.isEmbedding.injective, z_fst (z_fst hz X) I,
    (ContinuousMap.dist_lt_iff he).mp hm⟩



omit [CompactSpace X] in
private lemma z_union (e : X ≃ₜ Cube) {A B : Set X} (ha : IsZSet A) (hb : IsZSet B) :
    IsZSet (A ∪ B) := by
  simpa only [← image_union, image_image, Homeomorph.symm_apply_apply, image_id'] using
    transportZ e.symm ((transportZ e ha).union (transportZ e hb))

omit [MetrizableSpace K] [CompactSpace Y] [CompactSpace X] in
private lemma unknot (e : X ≃ₜ Cube) (d : Y ≃ₜ Cube)
    (f : K → X) (g : K → Y) (hf : Continuous f) (hg : Continuous g)
    (hfi : Injective f) (hgi : Injective g) (hfz : IsZSet (range f)) (hgz : IsZSet (range g)) :
    ∃ h : X ≃ₜ Y, ∀ x, h (f x) = g x := by
  obtain ⟨h, hh⟩ := unknotting (toZ e hf hfi hfz) (toZ d hg hgi hgz)
  exact ⟨e.trans (h.trans d.symm), fun x ↦ d.symm_apply_eq.mpr (hh x)⟩

private def cylE (e : X ≃ₜ Cube) := (e.prodCongr (Homeomorph.refl I)).trans cyl

private def spec (e : X ≃ₜ Cube) (r : X → X) (x : X × I) : X × ((X × I) × I) :=
  (lineX e (r x.1, x.1, x.2), x, 0)

private lemma block_exists (e : X ≃ₜ Cube) (r : X → X) (cr : Continuous r)
    (hz : IsZSet (range r)) :
    ∃ h : X × I ≃ₜ X × ((X × I) × I), (∀ x, h (x, 0) = (r x, (x, 0), 0)) ∧
      (∀ x, h (x, 1) = (x, (x, 1), 0)) ∧ (∀ x t, h (r x, t) = (lineX e
        (r (r x), r x, t), (r x, t), 0)) := by
  let A := range (fun x : X ↦ (x, (0 : I))) ∪ range (fun x : X ↦ (x, (1 : I))) ∪
    ((Prod.fst : X × I → X) ⁻¹' range r)
  have hA : IsZSet A := z_union (cylE e)
    (z_union (cylE e) (faceZ X _ (Or.inl rfl)) (faceZ X _ (Or.inr rfl))) (z_fst hz I)
  have : CompactSpace A := isCompact_iff_compactSpace.mp hA.1.isCompact
  let g : A → X × ((X × I) × I) := spec e r ∘ Subtype.val
  have cg : Continuous g :=
    ((continuous_line e).comp ((cr.comp continuous_subtypeVal.fst).prodMk
      continuous_subtypeVal)).prodMk (continuous_subtypeVal.prodMk continuous_const)
  have ig : Injective g := fun x y h ↦ Subtype.ext (congrArg (fun z ↦ z.2.1) h)
  have zg : IsZSet (range g) := by
    let d := Homeomorph.prodAssoc X (X × I) I
    refine subZ (transportZ d (faceZ _ 0 (Or.inl rfl))) (isCompact_range cg).isClosed ?_
    rintro _ ⟨x, rfl⟩
    exact ⟨(((g x).1, x.val), 0), ⟨_, rfl⟩, rfl⟩
  obtain ⟨h, hh⟩ := unknot (cylE e)
    ((e.prodCongr (cylE (cylE e))).trans square) (Subtype.val : A → X × I) g
    continuous_subtypeVal cg Subtype.val_injective ig (by rw [Subtype.range_coe]; exact hA) zg
  refine ⟨h, fun x ↦ ?_, fun x ↦ ?_, fun x t ↦ hh ⟨(r x, t), Or.inr (mem_range_self _)⟩⟩
  · have h0 := hh ⟨(x, 0), Or.inl (Or.inl (mem_range_self x))⟩
    simpa [g, spec, line0] using h0
  have h1 := hh ⟨(x, 1), Or.inl (Or.inr (mem_range_self x))⟩
  simpa [g, spec, line1] using h1

private def pad : ℕ → Cube × Cube ≃ₜ Cube
  | 0 => square
  | n+1 =>
    let d : Cube × Cube ≃ₜ (Cube × Cube) × I :=
      ((cyl.symm.prodCongr (Homeomorph.refl Cube)).trans
        (Homeomorph.prodAssoc ..)).trans
          (((Homeomorph.refl Cube).prodCongr (Homeomorph.prodComm ..)).trans
            (Homeomorph.prodAssoc ..).symm)
    d.trans (((pad n).prodCongr (Homeomorph.refl I)).trans cyl)

private lemma pad_eq (n : ℕ) (x y : Cube) (i : ℕ) (hi : i < n) :
    pad n (x, y) i = x i := by
  induction n generalizing x y i with
  | zero => omega
  | succ n ih =>
    cases i with
    | zero => rfl
    | succ i =>
      exact ih (fun k ↦ x (k+1)) y i (by omega)

omit [CompactSpace X] [CompactSpace Y] in
private lemma proj_near (e : X ≃ₜ Cube) (d : Y ≃ₜ Cube) :
    IsNearHomeomorphism (Prod.fst : X × Y → X) := by
  intro U ho hd
  obtain ⟨D, ε, he, hh⟩ := close_of_diagonal
    (ho.preimage (e.symm.prodCongr e.symm).continuous) (fun x ↦ hd _)
  obtain ⟨n, hn⟩ := D.exists_nat_subset_range
  refine ⟨(e.prodCongr d).trans ((pad n).trans e.symm), fun z ↦ ?_⟩
  have h : (e.symm (e z.1), e.symm (pad n (e z.1, d z.2))) ∈ U :=
    hh _ _ (by intro i hi; rw [pad_eq _ _ _ i (Finset.mem_range.mp (hn hi))]; simpa)
  rwa [e.symm_apply_apply] at h

omit [CompactSpace Y] [CompactSpace X] in
private lemma pre_near {T : Type} [TopologicalSpace T] {p : X → T}
    (e : Y ≃ₜ X) (hp : IsNearHomeomorphism p) : IsNearHomeomorphism (p ∘ e) := by
  intro U ho hd
  obtain ⟨h, hh⟩ := hp U ho hd
  exact ⟨e.trans h, fun x ↦ hh _⟩

omit [CompactSpace Y] in
private lemma compare_near (e : Y ≃ₜ Cube) {p q : X → Y}
    (hp : IsNearHomeomorphism p) (hq : IsNearHomeomorphism q)
    {A : Set X} (ha : IsZSet A) (he : EqOn p q A) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : X ≃ₜ X, EqOn g id A ∧ ∀ x, dist (q (g x)) (p x) < ε := by
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha.1.isCompact
  obtain ⟨D, δ, hd, h⟩ := small_adjust (K := A) _ e.symm.continuous (show 0 < ε / 3 by positivity)
  let U := {z : Y × Y | Close D (δ / 2) (e z.1) (e z.2) ∧ dist z.1 z.2 < ε / 3}
  have hu : IsOpen U := (isOpen_close (e.continuous.comp continuous_fst)
    (e.continuous.comp continuous_snd) _ _).inter
      (isOpen_lt (continuous_fst.dist continuous_snd) continuous_const)
  have hdiag (y : Y) : (y, y) ∈ U := ⟨Close.refl _ (half_pos hd) _,
    by rw [dist_self]; positivity⟩
  obtain ⟨a, ha'⟩ := hp _ hu hdiag
  obtain ⟨b, hb'⟩ := hq _ hu hdiag
  have H (g : X ≃ₜ Y) : IsZEmbedding (⟨(g.trans e) ∘ Subtype.val,
      (g.trans e).continuous.comp continuous_subtypeVal⟩ : C(A, Cube)) :=
    ⟨(g.trans e).isClosedEmbedding.comp ha.1.isClosedEmbedding_subtypeVal, by
      change IsZSet (range ((g.trans e) ∘ (Subtype.val : A → X)))
      rw [range_comp, Subtype.range_coe]; exact transportZ _ ha⟩
  obtain ⟨l, hl, hl'⟩ := h _ _ (H a) (H b) (fun x ↦ by
    have h1 := (ha' x).1
    rw [he x.property] at h1
    exact (add_halves δ) ▸ ((hb' x).1.symm.trans h1))
  let k := (a.trans e).trans (l.trans (b.trans e).symm)
  refine ⟨k, fun x hx ↦ (b.trans e).symm_apply_eq.mpr (hl ⟨x, hx⟩), fun x ↦ ?_⟩
  have h1 : dist (b (k x)) (a x) < ε / 3 := by
    have h2 : b (k x) = e.symm (l (e (a x))) := by simp [k]
    rw [h2]
    simpa using hl' (e (a x))
  exact (dist_triangle4 _ (b (k x)) (a x) _).trans_lt
    ((add_lt_add (add_lt_add (hb' _).2 h1) ((dist_comm _ _).trans_lt (ha' x).2)).trans_eq
      (by ring))


end Compact

section Tiling
variable [MetricSpace X] [CompactSpace X] [TopologicalSpace Y]

private def slot (n i : ℕ) (z : X × I) : X × I :=
  (z.1, projIcc 0 1 zero_le_one (((i : ℝ) + z.2) / n))

omit [CompactSpace X] in
private lemma cslot (n i : ℕ) : Continuous (slot (X := X) n i) :=
  continuous_fst.prodMk (continuous_projIcc.comp (by fun_prop))

omit [CompactSpace X] [MetricSpace X] in
private lemma slot_val {n i : ℕ} (hi : i < n) (z : X × I) :
    ((slot n i z).2 : ℝ) = ((i : ℝ) + z.2) / n := by
  have hn : 0 < (n : ℝ) := by exact_mod_cast (Nat.zero_le i).trans_lt hi
  have h : (i : ℝ) + 1 ≤ n := by exact_mod_cast hi
  have hm : ((i : ℝ) + z.2) / n ∈ Icc (0 : ℝ) 1 :=
    ⟨div_nonneg (add_nonneg (by positivity) z.2.property.1) hn.le,
      (div_le_one hn).mpr ((add_le_add_right z.2.property.2 _).trans h)⟩
  exact congrArg Subtype.val (projIcc_of_mem zero_le_one hm)

omit [CompactSpace X] [MetricSpace X] in
private lemma slot_top (n i : ℕ) (x : X) : slot n i (x, 1) = slot n (i + 1) (x, 0) := by
  simp [slot]

omit [CompactSpace X] [MetricSpace X] in
private lemma slot_last {n i : ℕ} (hi : n ≤ i) (hn : 0 < n) (z : X × I) :
    slot n i z = (z.1, 1) := by
  refine Prod.ext rfl ?_
  exact projIcc_of_right_le zero_le_one ((one_le_div (show 0 < (n : ℝ) by exact_mod_cast hn)).mpr
    ((show (n : ℝ) ≤ i by exact_mod_cast hi).trans (le_add_of_nonneg_right z.2.property.1)))

omit [CompactSpace X] [MetricSpace X] in
private lemma slots_cover {n : ℕ} (hn : 0 < n) (z : X × I) :
    ∃ i : ℕ, i < n ∧ ∃ u, z = slot n i u := by
  have hp : 0 < (n : ℝ) := by exact_mod_cast hn
  rcases lt_or_eq_of_le z.2.property.2 with ht | ht
  · let t := (n : ℝ) * z.2
    have ht0 : 0 ≤ t := mul_nonneg hp.le z.2.property.1
    have hi := (Nat.floor_lt ht0).mpr (mul_lt_of_lt_one_right hp ht)
    let u : I := ⟨t - ⌊t⌋₊, sub_nonneg.mpr (Nat.floor_le ht0),
      by linarith only [Nat.lt_floor_add_one t]⟩
    refine ⟨_, hi, (z.1, u), Prod.ext rfl (Subtype.ext ?_)⟩
    rw [slot_val hi]
    change (z.2 : ℝ) = (↑⌊t⌋₊ + (t - ↑⌊t⌋₊)) / n
    rw [eq_div_iff hp.ne']
    unfold t
    ring
  refine ⟨n-1, by omega, (z.1, 1), ?_⟩
  rw [slot_top, Nat.sub_add_cancel hn, slot_last le_rfl hn]
  exact Prod.ext rfl (Subtype.ext ht)

omit [CompactSpace X] [MetricSpace X] in
private lemma slot_equal {Z : Type} {n : ℕ} (F : ℕ → X × I → Z)
    (hm : ∀ i, i + 1 < n → ∀ x, F i (x, 1) = F (i + 1) (x, 0))
    {i j : ℕ} (hi : i < n) (hj : j < n)
    {x y : X × I} (h : slot n i x = slot n j y) : F i x = F j y := by
  have ht := congrArg (fun z ↦ (z.2 : ℝ)) h
  rw [slot_val hi, slot_val hj] at ht
  have hn : (n : ℝ) ≠ 0 := by exact_mod_cast (Nat.zero_le i).trans_lt hi |>.ne'
  have hv := (div_left_inj₀ hn).mp ht
  have hx := x.2.property
  have hy := y.2.property
  obtain ⟨a, t⟩ := x
  obtain ⟨b, u⟩ := y
  obtain rfl : a = b := congrArg Prod.fst h
  dsimp only at hv hx hy
  rcases lt_trichotomy i j with h' | rfl | h'
  · have h1 : (i : ℝ) + 1 ≤ j := by exact_mod_cast h'
    have he : i + 1 = j := by exact_mod_cast (show (i : ℝ) + 1 = j by linarith [hx.2, hy.1])
    subst j
    rw [show t = 1 from Subtype.ext (by dsimp; linarith [hx.2, hy.1]),
      show u = 0 from Subtype.ext (by dsimp; linarith [hx.2, hy.1])]
    exact hm _ hj a
  · rw [show t = u from Subtype.ext (add_left_cancel hv)]
  have h1 : (j : ℝ) + 1 ≤ i := by exact_mod_cast h'
  have he : j + 1 = i := by exact_mod_cast (show (j : ℝ) + 1 = i by linarith [hy.2, hx.1])
  subst i
  rw [show u = 1 from Subtype.ext (by dsimp; linarith [hy.2, hx.1]),
    show t = 0 from Subtype.ext (by dsimp; linarith [hy.2, hx.1])]
  exact (hm _ hi a).symm

private lemma tile {n : ℕ} (hn : 0 < n) (F : ℕ → X × I → Y)
    (hc : ∀ i, i < n → Continuous (F i))
    (hm : ∀ i, i + 1 < n → ∀ x, F i (x, 1) = F (i + 1) (x, 0)) :
    ∃ g : X × I → Y, Continuous g ∧ ∀ i, i < n → ∀ z, g (slot n i z) = F i z := by
  let π : Fin n × (X × I) → X × I := fun z ↦ slot n z.1.val z.2
  have cp : Continuous π := by
    rw [continuous_prod_of_discrete_left]
    exact fun i ↦ cslot (X := X) n i.val
  have hs : Surjective π := by
    intro z
    obtain ⟨i, hi, u, rfl⟩ := slots_cover hn z
    exact ⟨(⟨i, hi⟩, u), rfl⟩
  let G : Fin n × (X × I) → Y := fun z ↦ F z.1.val z.2
  have cg : Continuous G := by
    rw [continuous_prod_of_discrete_left]
    exact fun i ↦ hc i i.isLt
  choose b hb using hs
  have he (x : Fin n × (X × I)) : G (b (π x)) = G x :=
    slot_equal F hm (b (π x)).1.isLt x.1.isLt
      (x := (b (π x)).2) (y := x.2) (hb (π x))
  refine ⟨G ∘ b, ?_, fun i hi z ↦ he (⟨i, hi⟩, z)⟩
  exact (IsQuotientMap.of_surjective_continuous (fun z ↦ ⟨_, hb z⟩) cp).continuous_iff.mpr
    (cg.congr (fun x ↦ (he x).symm))


private lemma tile_homeo {n : ℕ} (hn : 0 < n) (F : ℕ → X × I ≃ₜ X × I)
    (h0 : ∀ i x, F (i + 1) (x, 0) = (x, 0)) (h1 : ∀ i x, F i (x, 1) = (x, 1)) :
    ∃ g : X × I ≃ₜ X × I, ∀ i, i < n → ∀ z, g (slot n i z) = slot n i (F i z) := by
  obtain ⟨g, cg, hg⟩ := tile hn (fun i ↦ slot n i ∘ F i)
    (fun i _ ↦ (cslot _ _).comp (F i).continuous)
    (fun i _ x ↦ by simp only [comp_apply, h1, h0, slot_top])
  have hb : Bijective g := by
    constructor
    · intro x y h
      obtain ⟨i, hi, a, rfl⟩ := slots_cover hn x
      obtain ⟨j, hj, b, rfl⟩ := slots_cover hn y
      rw [hg i hi, hg j hj] at h
      have hu := slot_equal (fun k ↦ slot n k ∘ (F k).symm) (fun k _ t ↦ by
        rw [comp_apply, comp_apply, (F k).symm_apply_eq.mpr (h1 k t).symm,
          (F (k + 1)).symm_apply_eq.mpr (h0 k t).symm, slot_top])
        hi hj (x := F i a) (y := F j b) h
      simpa only [comp_apply, Homeomorph.symm_apply_apply] using hu
    intro x
    obtain ⟨i, hi, a, rfl⟩ := slots_cover hn x
    exact ⟨slot n i ((F i).symm a), by rw [hg i hi, comp_apply, Homeomorph.apply_symm_apply]⟩
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective g hb) cg, hg⟩

omit [MetricSpace X] [CompactSpace X] in
private lemma slot_nested {n i j : ℕ} (hi : i < n) (hj : j < 2) (x : X × I) :
    slot n i (slot 2 j x) = slot (2 * n) (2 * i + j) x := by
  refine Prod.ext rfl (Subtype.ext ?_)
  rw [slot_val hi, slot_val hj, slot_val (show 2 * i + j < 2 * n by omega)]
  push_cast
  ring

omit [MetricSpace X] [CompactSpace X] in
private lemma slot_width {n i : ℕ} (hi : i < n) (x y : X × I) :
    dist (slot n i x).2 (slot n i y).2 ≤ 1 / (n : ℝ) := by
  change dist ((slot n i x).2 : ℝ) ((slot n i y).2 : ℝ) ≤ _
  rw [slot_val hi, slot_val hi, Real.dist_eq, ← sub_div, abs_div,
    abs_of_nonneg (Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg n)
  rw [abs_le]
  constructor <;> linarith [x.2.property.1, x.2.property.2, y.2.property.1, y.2.property.2]

omit [MetricSpace X] [CompactSpace X] in
private lemma slot_adjacent {n i : ℕ} (hi : i < n) (x y : X × I) :
    dist (slot n i x).2 (slot n (i + 1) y).2 ≤ 2 / (n : ℝ) := by
  refine (dist_triangle _ (slot n i (x.1, 1)).2 _).trans ?_
  have h := slot_width hi x (x.1, 1)
  rw [slot_top] at h ⊢
  by_cases hj : i + 1 < n
  · exact (add_le_add h (slot_width hj _ _)).trans_eq (by ring)
  have hn := (Nat.zero_le i).trans_lt hi
  rw [slot_last (le_of_not_gt hj) hn, slot_last (le_of_not_gt hj) hn]
  rw [slot_last (le_of_not_gt hj) hn] at h
  dsimp only
  rw [dist_self, add_zero]
  exact h.trans (div_le_div_of_nonneg_right (by norm_num) (by positivity))


open Banach

omit [MetricSpace X] [CompactSpace X] in
private lemma slot_zero {n : ℕ} (x : X) : slot n 0 (x, 0) = (x, 0) := by
  refine Prod.ext rfl ?_
  exact projIcc_of_le_left zero_le_one (by simp)

private def lower (t : I) : I := projIcc 0 1 zero_le_one (2 * (t : ℝ) - 1)

private lemma lower_near : IsNearHomeomorphism (fun z : X × I ↦ (z.1, lower z.2)) := by
  intro U ho hd
  obtain ⟨δ, hδ, hm⟩ := compact_control ho hd
  let r := min (δ / 2) 1
  have hr : 0 < r := lt_min (half_pos hδ) zero_lt_one
  let f (t : I) := mix (lower t) t ⟨r, hr.le, min_le_right _ _⟩
  have cf : Continuous f := by unfold f mix lower; fun_prop
  have mf : StrictMono f := by
    intro x y h
    have hl : (lower x : ℝ) ≤ lower y :=
      monotone_projIcc zero_le_one (show (2 * (x : ℝ) - 1) ≤ 2 * (y : ℝ) - 1 by
        linarith [show (x : ℝ) < y from h])
    exact add_lt_add_of_le_of_lt
      (mul_le_mul_of_nonneg_left hl (sub_nonneg.mpr (min_le_right _ _)))
      (mul_lt_mul_of_pos_left (show (x : ℝ) < y from h) hr)
  obtain ⟨h, hh⟩ := liftHomeo (fun z : X × I ↦ f z.2)
    (cf.comp continuous_snd) (fun _ ↦ mf)
    (fun _ ↦ by
      have hl : lower 0 = 0 := projIcc_of_le_left zero_le_one (by norm_num)
      simp only [f, hl, mix_self])
    (fun _ ↦ by
      have hl : lower 1 = 1 := projIcc_of_right_le zero_le_one (by norm_num)
      simp only [f, hl, mix_self])
  refine ⟨h, fun z ↦ hm _ _ ?_⟩
  rw [hh, Prod.dist_eq]
  refine max_lt (by simpa) ?_
  change dist (lower z.2 : ℝ) ((1-r) * (lower z.2 : ℝ) + r * z.2) < δ
  rw [Real.dist_eq, abs_lt]
  constructor <;> nlinarith [z.2.property.1, z.2.property.2,
    (lower z.2).property.1, (lower z.2).property.2, show r ≤ δ / 2 from min_le_left _ _]


private lemma near_iff {Z : Type} [MetricSpace Z] [CompactSpace Z] (p : Y → Z) :
    IsNearHomeomorphism p ↔
      ∀ ε : ℝ, 0 < ε → ∃ h : Y ≃ₜ Z, ∀ y, dist (p y) (h y) < ε := by
  constructor
  · intro h ε he
    exact h _ (isOpen_lt (continuous_fst.dist continuous_snd) continuous_const)
      (fun z ↦ show dist z z < ε by simpa)
  intro h U ho hd
  obtain ⟨ε, he, hh⟩ := compact_control ho hd
  obtain ⟨g, hg⟩ := h ε he
  exact ⟨g, fun x ↦ hh _ _ (hg x)⟩

private lemma near_comp {Z : Type} [MetricSpace Z] [CompactSpace Z] {f : Y → X} {g : X → Z}
    (hf : IsNearHomeomorphism f) (hg : IsNearHomeomorphism g) (cg : Continuous g) :
    IsNearHomeomorphism (g ∘ f) := by
  rw [near_iff]
  intro ε he
  obtain ⟨δ, hd, h⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous cg) _ (half_pos he)
  obtain ⟨a, ha⟩ := (near_iff _).mp hf δ hd
  obtain ⟨b, hb⟩ := (near_iff _).mp hg _ (half_pos he)
  exact ⟨a.trans b, fun x ↦ (dist_triangle _ (g (a x)) _).trans_lt
    ((add_lt_add (h (ha x)) (hb _)).trans_eq (add_halves ε))⟩

omit [MetricSpace X] [CompactSpace X] in
private lemma lower_left (x : X × I) : lower (slot 2 0 x).2 = 0 := by
  apply projIcc_of_le_left
  rw [slot_val (show 0 < 2 from by decide)]
  norm_num
  linarith [x.2.property.2]

omit [MetricSpace X] [CompactSpace X] in
private lemma lower_right (x : X × I) : lower (slot 2 1 x).2 = x.2 := by
  unfold lower
  rw [slot_val (by decide : 1 < 2)]
  push_cast
  rw [show 2 * ((1 + (x.2 : ℝ)) / 2) - 1 = x.2 by ring]
  exact projIcc_of_mem _ x.2.property

set_option maxHeartbeats 900000 in
-- This step composes two relative approximations on the cylinder.
private lemma refine_block (e : X ≃ₜ Cube) {r : X → X}
    (P : X × I → X) (cp : Continuous P) (np : IsNearHomeomorphism P)
    (p0 : ∀ x, P (x, 0) = r x) (p1 : ∀ x, P (x, 1) = x) (rr : ∀ x, r (r x) = r x)
    {ε : ℝ} (he : 0 < ε) :
    ∃ g : X × I ≃ₜ X × I, (∀ x, g (x, 0) = (x, 0)) ∧ (∀ x, g (x, 1) = (x, 1)) ∧
      ∀ j, j < 2 → ∀ z, dist (P (g (slot 2 j z))) (if j = 0 then r (P z) else P z) < ε := by
  let a (i : ℕ) (z : X × I) := if i = 0 then (P z, (0 : I)) else z
  obtain ⟨L, cL, hL⟩ := tile (X := X) (by decide : 0 < 2) a
    (fun i _ ↦ by
      unfold a
      split_ifs
      · exact cp.prodMk continuous_const
      · exact continuous_id)
    (fun i hi x ↦ by obtain rfl : i = 0 := (by omega); simp [a, p1])
  have h0 (z) : L (slot 2 0 z) = (P z, 0) := hL 0 (by decide) z
  have h1 (z) : L (slot 2 1 z) = z := hL 1 (by decide) z
  have nL : IsNearHomeomorphism L := by
    rw [near_iff]
    intro δ hd
    have nf : IsNearHomeomorphism (Prod.fst : X × I → X) := by
      intro U ho hdiag
      obtain ⟨D, η, hη, hh⟩ := close_of_diagonal
        (ho.preimage (e.symm.prodCongr e.symm).continuous) (fun x ↦ hdiag _)
      obtain ⟨n, hn⟩ := D.exists_nat_subset_range
      let padI : ℕ → Cube × I ≃ₜ Cube := fun n ↦ Nat.rec cyl (fun _ k ↦
        (((cyl.symm.prodCongr (Homeomorph.refl I)).trans
          ((Homeomorph.prodAssoc ..).trans
            (((Homeomorph.refl Cube).prodCongr (Homeomorph.prodComm ..)).trans
              (Homeomorph.prodAssoc ..).symm))).trans
                ((k.prodCongr (Homeomorph.refl I)).trans cyl))) n
      have heq (m) (x : Cube) (t : I) (i) (hi : i < m) : padI m (x, t) i = x i := by
        induction m generalizing i x with
        | zero => omega
        | succ m ih =>
          cases i with
          | zero => rfl
          | succ i => exact ih (fun k ↦ x (k+1)) i (by omega)
      refine ⟨(e.prodCongr (Homeomorph.refl I)).trans ((padI n).trans e.symm), fun z ↦ ?_⟩
      have h : (e.symm (e z.1), e.symm (padI n (e z.1, z.2))) ∈ U :=
        hh _ _ (by intro i hi; rw [heq _ _ _ i (Finset.mem_range.mp (hn hi))]; simpa)
      rwa [e.symm_apply_apply] at h
    obtain ⟨d, hd', md⟩ := compare_near e np nf (faceZ X 1 (Or.inr rfl))
      (by rintro _ ⟨x, rfl⟩; exact p1 x) (half_pos hd)
    let F (i : ℕ) := if i = 0 then d else Homeomorph.refl (X × I)
    obtain ⟨k, hk⟩ := tile_homeo (by decide : 0 < 2) F (by simp [F]) (by
      intro i x
      unfold F
      split
      · exact hd' (mem_range_self x)
      · rfl)
    let B (z : X × I) := (z.1, lower z.2)
    obtain ⟨g, hg⟩ := (near_iff B).mp lower_near _ (half_pos hd)
    refine ⟨k.trans g, fun z ↦ (dist_triangle _ (B (k z)) _).trans_lt
      ((add_lt_add ?_ (hg _)).trans_eq (add_halves δ))⟩
    obtain ⟨i, hi, z, rfl⟩ := slots_cover (by decide : 0 < 2) z
    rw [hk i hi]
    interval_cases i
    · rw [h0]
      unfold B
      rw [lower_left]
      exact max_lt ((dist_comm _ _).trans_lt (md z)) (by simpa using half_pos hd)
    rw [h1]
    unfold B
    rw [lower_right]
    exact show dist z z < δ / 2 by simpa using half_pos hd
  have nq := near_comp nL np cp
  have hE : EqOn (P ∘ L) P
      (range (fun x : X ↦ (x, (0 : I))) ∪ range (fun x : X ↦ (x, (1 : I)))) := by
    rintro _ (⟨x, rfl⟩ | ⟨x, rfl⟩)
    · have h := h0 (x, 0)
      rw [slot_zero] at h
      rw [comp_apply, h, p0, p0, rr]
    have h := h1 (x, 1)
    rw [slot_top, slot_last (by decide) (by decide)] at h
    rw [comp_apply, h]
  obtain ⟨g, hg, mg⟩ := compare_near e nq np
    (z_union (cylE e) (faceZ X _ (.inl rfl)) (faceZ X _ (.inr rfl))) hE he
  refine ⟨g, fun x ↦ hg (.inl (mem_range_self x)), fun x ↦ hg (.inr (mem_range_self x)),
    fun j hj z ↦ ?_⟩
  interval_cases j
  · simpa only [comp_apply, h0, p0, ite_true] using mg (slot 2 0 z)
  simpa [h1] using mg (slot 2 1 z)
end Tiling

open Banach

private structure Block (X Y : Type) [MetricSpace X] [MetricSpace Y] where
  e : X ≃ₜ Cube
  s : Y → X
  r : X → Y
  cs : Continuous s
  cr : Continuous r
  rs : ∀ y, r (s y) = y
  P : X × I → X
  cp : Continuous P
  np : IsNearHomeomorphism P
  p0 : ∀ x, P (x, 0) = s (r x)
  p1 : ∀ x, P (x, 1) = x
  ps : ∀ y t, P (s y, t) = s y
  D : (X × I) × I → X × I
  cd : Continuous D
  d0 : ∀ z, D (z, 0) = z
  d1 : ∀ z, D (z, 1) = (P z, 1)
  dp : ∀ z t, P (D (z, t)) = P z
  dt : ∀ x t, D ((x, 1), t) = (x, 1)
  ds : ∀ y t, D ((s y, 0), t) = (s y, t)

variable [MetricSpace X] [CompactSpace X] [MetricSpace Y] [CompactSpace Y]

omit [CompactSpace Y] in
private lemma make_block (e : X ≃ₜ Cube) {s : Y → X} {r : X → Y} (cs : Continuous s)
    (cr : Continuous r) (rs : ∀ y, r (s y) = y) (hz : IsZSet (range s)) :
    Nonempty (Block X Y) := by
  obtain ⟨h, h0, h1, hs⟩ := block_exists e (s ∘ r) (cs.comp cr)
    (subZ hz (isCompact_range (cs.comp cr)).isClosed (range_comp_subset_range _ _))
  have he (y : Y) (t) : h (s y, t) = (s y, (s y, t), 0) := by
    simpa [rs, lineX, mix_self] using hs (s y) t
  let P (z) := (h z).1
  have cp : Continuous P := h.continuous.fst
  have ps (y) t : P (s y, t) = s y := congrArg Prod.fst (he y t)
  let d := cylE (cylE e)
  let D (z : (X × I) × I) :=
    h.symm (P z.1, lineX d ((h z.1).2, ((P z.1, 1), 0), z.2))
  have hp : IsNearHomeomorphism P := pre_near h (proj_near e d)
  refine ⟨⟨e, s, r, cs, cr, rs, P, cp, hp, fun x ↦ congrArg Prod.fst (h0 x),
    fun x ↦ congrArg Prod.fst (h1 x), ps, D, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · exact h.symm.continuous.comp ((cp.comp continuous_fst).prodMk
      ((continuous_line d).comp (((h.continuous.comp continuous_fst).snd).prodMk
        ((((cp.comp continuous_fst).prodMk continuous_const).prodMk continuous_const).prodMk
          continuous_snd))))
  · intro z
    simp [D, line0, P]
  · intro z
    simp only [D, line1]
    exact h.symm_apply_eq.mpr (h1 _).symm
  · intro z t
    simp [P, D]
  · intro x t
    apply h.symm_apply_eq.mpr
    simp [P, h1, lineX, mix_self]
  intro y t
  apply h.symm_apply_eq.mpr
  rw [ps, he, he]
  refine Prod.ext rfl ?_
  change lineX d (((s y, 0), 0), ((s y, 1), 0), t) = ((s y, t), 0)
  apply d.symm_apply_eq.mpr
  funext i
  cases i with
  | zero => exact mix_self 0 t
  | succ i =>
    cases i with
    | zero => exact Subtype.ext (by change (1 - (t : ℝ)) * 0 + (t : ℝ) * 1 = t; ring)
    | succ i => exact mix_self _ _


omit [CompactSpace Y] in
private lemma labels (B : Block X Y) {n : ℕ} (hn : 0 < n) : ∃ L : X × I → Y,
    Continuous L ∧ ∀ i, i < n → ∀ z, L (slot n i z) = B.r (B.P z) :=
  tile hn (fun _ ↦ B.r ∘ B.P) (fun _ _ ↦ B.cr.comp B.cp)
    (by intro i hi x; simp [B.p0, B.p1, B.rs])

omit [CompactSpace Y] in
private lemma refine_labels (B : Block X Y) {n : ℕ} (hn : 0 < n)
    {L M : X × I → Y}
    (hl : ∀ i, i < n → ∀ z, L (slot n i z) = B.r (B.P z))
    (hm : ∀ i, i < 2 * n → ∀ z, M (slot (2 * n) i z) = B.r (B.P z)) :
    ∃ g : X × I ≃ₜ X × I,
      ∀ z, dist (M (g z), (g z).2) (L z, z.2) ≤ 1 / (n : ℝ) := by
  obtain ⟨δ, hd, hh⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous B.cr) _
    (show 0 < 1 / (n : ℝ) by positivity)
  obtain ⟨g, g0, g1, mg⟩ := refine_block B.e (r := B.s ∘ B.r) B.P B.cp B.np B.p0 B.p1
    (fun x ↦ by simp [B.rs]) hd
  obtain ⟨k, hk⟩ := tile_homeo hn (fun _ ↦ g) (fun _ ↦ g0) (fun _ ↦ g1)
  refine ⟨k.symm, fun z ↦ ?_⟩
  obtain ⟨z, rfl⟩ := k.surjective z
  rw [k.symm_apply_apply]
  obtain ⟨i, hi, u, rfl⟩ := slots_cover hn z
  rw [hk i hi, hl i hi]
  refine max_le ?_ (slot_width hi u (g u))
  obtain ⟨j, hj, v, rfl⟩ := slots_cover (by decide : 0 < 2) u
  rw [slot_nested hi hj, hm _ (by omega)]
  have h := hh (mg j hj v)
  split_ifs at h
  · simp only [comp_apply, B.rs] at h
    exact (dist_comm _ _).trans_le h.le
  exact (dist_comm _ _).trans_le h.le


private def phase (i : Bool) (u t : I) :=
  if i then unitInterval.symm (u * unitInterval.symm t) else (unitInterval.symm u) * t

private lemma phases_cover (u v : I) : ∃ i t, phase i u t = v := by
  have cp (i) : Continuous (phase i u) := by
    unfold phase
    cases i <;> simp only [Bool.false_eq_true, ite_false, ite_true] <;> fun_prop
  rcases le_total v (unitInterval.symm u) with h | h
  · obtain ⟨t, -, ht⟩ := intermediate_value_Icc (show (0 : I) ≤ 1 by simp)
      (cp false).continuousOn (show v ∈ Icc (phase false u 0) (phase false u 1) by
        simp [phase, h])
    exact ⟨false, t, ht⟩
  obtain ⟨t, -, ht⟩ := intermediate_value_Icc (show (0 : I) ≤ 1 by simp)
    (cp true).continuousOn (show v ∈ Icc (phase true u 0) (phase true u 1) by
      simp [phase, h, show v ≤ 1 from v.property.2])
  exact ⟨true, t, ht⟩

omit [CompactSpace Y] in
private lemma pass (B : Block X Y) (n i : ℕ) :
    ∃ U : (X × I) × I → X × I, Continuous U ∧
      (∀ z t, U (z, phase false z.2 t) = slot n i (B.D (z, t))) ∧
      ∀ z t, U (z, phase true z.2 t) = slot n (i + 1) (B.D ((B.P z, 0), z.2 * t)) := by
  let T := Bool × ((X × I) × I)
  let π (z : T) := (z.2.1, phase z.1 z.2.1.2 z.2.2)
  have cp : Continuous π := by
    apply continuous_prod_of_discrete_left.mpr
    intro j
    cases j <;> simp only [π, phase, Bool.false_eq_true, ite_false, ite_true] <;> fun_prop
  have hs : Surjective π := by
    rintro ⟨z, v⟩
    obtain ⟨j, t, ht⟩ := phases_cover z.2 v
    exact ⟨(j, z, t), Prod.ext rfl ht⟩
  let F (z : T) := if z.1 then
      slot n (i + 1) (B.D ((B.P z.2.1, 0), z.2.1.2 * z.2.2)) else
      slot n i (B.D z.2)
  have cf : Continuous F := by
    apply continuous_prod_of_discrete_left.mpr
    intro j
    cases j <;> simp only [F, Bool.false_eq_true, ite_false, ite_true]
    · exact (cslot _ _).comp B.cd
    exact (cslot _ _).comp (B.cd.comp
      (((B.cp.comp continuous_fst).prodMk continuous_const).prodMk (by fun_prop)))
  have left (x : X) (u t w : I) (h : phase false u t = phase false u w) :
      F (false, (x, u), t) = F (false, (x, u), w) := by
    by_cases hu : u = 1
    · subst u
      simp [F, B.dt]
    have hn : 1 - (u : ℝ) ≠ 0 := sub_ne_zero.mpr fun h ↦ hu (Subtype.ext h.symm)
    have h' : t = w := Subtype.ext (mul_left_cancel₀ hn (congrArg Subtype.val h))
    rw [h']
  have right (x : X) (u t w : I) (h : phase true u t = phase true u w) :
      F (true, (x, u), t) = F (true, (x, u), w) := by
    have h' : 1 - u * (1 - (t : ℝ)) = 1 - u * (1 - (w : ℝ)) := congrArg Subtype.val h
    have hw : u * t = u * w := Subtype.ext (show (u : ℝ) * t = u * w by linarith)
    simp [F, hw]
  have cross (x : X) (u t w : I) (h : phase false u t = phase true u w) :
      F (false, (x, u), t) = F (true, (x, u), w) := by
    have h' : (1 - (u : ℝ)) * t = 1 - u * (1 - (w : ℝ)) := congrArg Subtype.val h
    have ht : phase false u t = phase false u 1 := by
      apply Subtype.ext
      change (1 - (u : ℝ)) * t = (1 - (u : ℝ)) * 1
      nlinarith [mul_nonneg u.property.1 w.property.1,
        mul_nonneg (sub_nonneg.mpr u.property.2) (sub_nonneg.mpr t.property.2)]
    have hw : phase true u w = phase true u 0 := by rw [← h, ht]; simp [phase]
    rw [left _ _ _ _ ht, right _ _ _ _ hw]
    simp [F, B.d1, B.d0, slot_top]
  have hF : FactorsThrough F π := by
    rintro ⟨j, ⟨x,u⟩, t⟩ ⟨k, ⟨y,v⟩, w⟩ h
    obtain rfl : x = y := congrArg (fun z ↦ z.1.1) h
    obtain rfl : u = v := congrArg (fun z ↦ z.1.2) h
    have hh := congrArg Prod.snd h
    cases j <;> cases k
    · exact left _ _ _ _ hh
    · exact cross _ _ _ _ hh
    · exact (cross _ _ _ _ hh.symm).symm
    exact right _ _ _ _ hh
  let p := (⟨π, cp⟩ : C(T, (X × I) × I))
  have hq : IsQuotientMap p := .of_surjective_continuous hs cp
  let f : C(T, X × I) := ⟨F, cf⟩
  exact ⟨_, (hq.lift f hF).continuous, fun z t ↦ DFunLike.congr_fun
    (hq.lift_comp f hF) (false, z, t), fun z t ↦
      DFunLike.congr_fun (hq.lift_comp f hF) (true, z, t)⟩


omit [CompactSpace Y] in
private lemma shift (B : Block X Y) {n : ℕ} (hn : 0 < n) {L : X × I → Y}
    (hl : ∀ i, i < n → ∀ z, L (slot n i z) = B.r (B.P z)) :
    ∃ W : (X × I) × I → X × I, Continuous W ∧ (∀ z, W (z, 0) = z) ∧
      (∀ z t, dist z.2 (W (z, t)).2 ≤ 2 / (n : ℝ) ∧
        (L (W (z, t)) = L z ∨ (W (z, t)).2 = 1)) ∧
      ∀ z, (W (W (z, 1), 1)).2 = 1 ∨ (W (W (z, 1), 1)).1 ∈ range B.s := by
  choose U cu u0 u1 using pass B n
  let flip (z : (X × I) × I) := ((z.1.1, z.2), z.1.2)
  have cf : Continuous flip := by unfold flip; fun_prop
  obtain ⟨G, cg, hg⟩ := tile hn (fun i ↦ U i ∘ flip) (fun i _ ↦ (cu i).comp cf) (by
    rintro i hi ⟨x, t⟩
    have h := u1 i (x, 1) t
    have h' := u0 (i + 1) (x, 0) t
    simp [phase, B.p1] at h h'
    exact h.trans h'.symm)
  let W := G ∘ flip
  have hw (i) (hi : i < n) (z : X × I) (t) : W (slot n i z, t) = U i (z, t) :=
    hg i hi ((z.1, t), z.2)
  have endW (i) (hi : i < n) (z : X × I) :
      W (slot n i z, 1) = slot n (i + 1) (B.D ((B.P z, 0), z.2)) := by
    rw [hw i hi]
    simpa [phase] using u1 i z 1
  refine ⟨W, cg.comp cf, fun z ↦ ?_, fun z t ↦ ?_, fun z ↦ ?_⟩
  · obtain ⟨i, hi, x, rfl⟩ := slots_cover hn z
    rw [hw i hi]
    simpa [phase, B.d0] using u0 i x 0
  · obtain ⟨i, hi, x, rfl⟩ := slots_cover hn z
    obtain ⟨j, s, rfl⟩ := phases_cover x.2 t
    rw [hw i hi, hl i hi]
    cases j
    · rw [u0, hl i hi, B.dp]
      exact ⟨(slot_width hi _ _).trans
        (div_le_div_of_nonneg_right (by norm_num) (by positivity)), Or.inl rfl⟩
    rw [u1]
    refine ⟨slot_adjacent hi _ _, ?_⟩
    by_cases hj : i + 1 < n
    · rw [hl _ hj, B.dp, B.p0, B.rs]
      exact Or.inl rfl
    rw [slot_last (le_of_not_gt hj) hn]
    exact Or.inr rfl
  obtain ⟨i, hi, x, rfl⟩ := slots_cover hn z
  rw [endW i hi]
  by_cases hj : i + 1 < n
  · rw [endW _ hj, B.dp, B.p0, B.ds]
    exact Or.inr ⟨_, rfl⟩
  rw [slot_last (le_of_not_gt hj) hn]
  have he (y : X) : (W ((y, 1), 1)).2 = 1 := by
    have h : slot n i (y, 1) = (y, 1) := by rw [slot_top, slot_last (le_of_not_gt hj) hn]
    rw [← h, endW _ hi, slot_last (le_of_not_gt hj) hn]
  exact Or.inl (he _)


private def Cap {Y : Type} [MetricSpace Y] (c : Y × I → Y) : Prop :=
  Continuous c ∧ (∀ y, c (y, 0) = y) ∧ (∀ y z, c (y, 1) = c (z, 1)) ∧
    ∀ ε : ℝ, 0 < ε → ∃ H : (Y × I) × I → Y × I, Continuous H ∧
      (∀ z, H (z, 0) = z) ∧ (∀ z, H (z, 1) = (c z, 0)) ∧
      ∀ z t, dist (c (H (z, t))) (c z) < ε

private lemma cap_of_action (a : Y × I → Y) (ca : Continuous a)
    (a1 : ∀ y, a (y, 1) = y) (a0 : ∀ y z, a (y, 0) = a (z, 0))
    (am : ∀ y t u, a (a (y, t), u) = a (y, t * u)) :
    Cap (fun z ↦ a (z.1, unitInterval.symm z.2)) := by
  refine ⟨ca.comp (by fun_prop), by simp [a1], by simpa using a0, fun ε he ↦ ?_⟩
  obtain ⟨δ, hd, hh⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous ca) _ he
  let r := δ / 2
  have hr := half_pos hd
  let d (x t : I) := (1 - (x : ℝ) * (1 - t)) + r * (1 - (t : ℝ))
  let b (x t : I) := (1 - (x : ℝ)) + r * (1 - (t : ℝ))
  have hd' (x t) : 0 < d x t := by
    have hu := sub_nonneg.mpr (show (t : ℝ) ≤ 1 from t.property.2)
    unfold d
    rcases lt_or_eq_of_le (show (t : ℝ) ≤ 1 from t.property.2) with h | h
    · exact add_pos_of_nonneg_of_pos (by
        nlinarith [mul_nonneg (sub_nonneg.mpr x.property.2) hu, t.property.1])
        (mul_pos hr (sub_pos.mpr h))
    rw [h]
    norm_num
  let R (x t : I) : I := ⟨b x t / d x t,
    div_nonneg (add_nonneg (sub_nonneg.mpr x.property.2)
      (mul_nonneg hr.le (sub_nonneg.mpr t.property.2))) (hd' _ _).le,
    (div_le_one (hd' x t)).mpr (by unfold d b; nlinarith [mul_nonneg x.property.1 t.property.1])⟩
  let H (z : (Y × I) × I) := (a (z.1.1, R z.1.2 z.2), z.1.2 * unitInterval.symm z.2)
  refine ⟨H, ?_, ?_, ?_, ?_⟩
  · have cr : Continuous (fun p : I × I ↦ R p.1 p.2) := by
      apply Continuous.subtype_mk
      exact Continuous.div (by unfold b; fun_prop) (by unfold d; fun_prop)
        (fun p ↦ (hd' p.1 p.2).ne')
    exact (ca.comp (continuous_fst.fst.prodMk (cr.comp
      (continuous_fst.snd.prodMk continuous_snd)))).prodMk (by fun_prop)
  · rintro ⟨y, x⟩
    have hr' : R x 0 = 1 := by
      apply Subtype.ext
      change b x 0 / d x 0 = 1
      rw [show b x 0 = d x 0 by simp [b,d]]
      exact div_self (hd' _ _).ne'
    simp [H, hr', a1]
  · rintro ⟨y, x⟩
    have hr' : R x 1 = unitInterval.symm x := by
      apply Subtype.ext
      simp [R, b, d]
    simp [H, hr']
  rintro ⟨y, x⟩ t
  simp only [H, am]
  apply hh
  rw [Prod.dist_eq]
  refine max_lt (by simpa) ?_
  let u := unitInterval.symm (x * unitInterval.symm t)
  have hi : (R x t : ℝ) * d x t = b x t := div_mul_cancel₀ _ (hd' _ _).ne'
  have ht : 0 ≤ r * (1 - (t : ℝ)) := mul_nonneg hr.le (sub_nonneg.mpr t.property.2)
  have ht' : r * (1 - (t : ℝ)) ≤ r := by nlinarith [t.property.1, show 0 < r from hr]
  change dist ((R x t : ℝ) * (1 - (x : ℝ) * (1 - t))) (1 - (x : ℝ)) < δ
  unfold d b at hi
  rw [Real.dist_eq, abs_lt]
  have hr' : r < δ := half_lt_self hd
  constructor <;> nlinarith only [hi, ht, ht', hr', hd,
    mul_nonneg (R x t).property.1 ht, mul_nonneg (sub_nonneg.mpr (R x t).property.2) ht]

omit [CompactSpace X] [CompactSpace Y] in
private lemma label_section (B : Block X Y) {n : ℕ} (hn : 0 < n) {L : X × I → Y}
    (hl : ∀ i, i < n → ∀ z, L (slot n i z) = B.r (B.P z)) (y : Y) (t : I) :
    L (B.s y, t) = y := by
  obtain ⟨i, hi, ⟨x, u⟩, h⟩ := slots_cover hn (B.s y, t)
  obtain rfl : B.s y = x := congrArg Prod.fst h
  rw [h, hl _ hi, B.ps, B.rs]

private lemma cap_bound {c : Y × I → Y} (hc : Cap c) {ε : ℝ} (he : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ a b : Y × I, dist a.2 b.2 < δ →
      (a.1 = b.1 ∨ dist a.2 1 < δ) → dist (c a) (c b) < ε := by
  obtain ⟨r, hr, hm⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hc.1) _ (half_pos he)
  refine ⟨r/2, half_pos hr, fun a b h h' ↦ ?_⟩
  rcases h' with h' | h'
  · exact (hm (show dist a b < r from max_lt (by rw [h', dist_self]; exact hr)
      (h.trans (half_lt_self hr)))).trans (half_lt_self he)
  have hu (z : Y × I) (hz : dist z.2 1 < r) : dist (c z) (c (z.1, 1)) < ε / 2 :=
    hm (max_lt (by simpa using hr : dist z.1 z.1 < r) hz)
  have hb := hu b ((dist_triangle_left b.2 1 a.2).trans_lt
    ((add_lt_add h h').trans_eq (add_halves r)))
  rw [hc.2.2.1 b.1 a.1] at hb
  exact (dist_triangle_right _ _ _).trans_lt
    ((add_lt_add (hu a (h'.trans (half_lt_self hr))) hb).trans_eq (add_halves ε))

private lemma mix_dist (a b t : I) : dist a (mix b a t) ≤ dist a b := by
  change dist (a : ℝ) ((1 - (t : ℝ)) * b + t * a) ≤ dist (a : ℝ) (b : ℝ)
  rw [Real.dist_eq, Real.dist_eq, show (a : ℝ) - _ = (1 - (t : ℝ)) * (a - b) by ring,
    abs_mul, abs_of_nonneg (sub_nonneg.mpr t.property.2)]
  exact mul_le_of_le_one_left (abs_nonneg _) (sub_le_self _ t.property.1)

private lemma approx_fine (B : Block X Y) {c : Y × I → Y} (hc : Cap c)
    {ε : ℝ} (he : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ n : ℕ, 0 < n → 4 / (n : ℝ) < δ →
      ∀ L : X × I → Y, Continuous L → (∀ i, i < n → ∀ z, L (slot n i z) = B.r (B.P z)) →
      ∃ H : (X × I) × I → X × I, Continuous H ∧ (∀ z, H (z, 0) = z) ∧
        (∀ z, H (z, 1) = (B.s (c (L z, z.2)), 0)) ∧
        ∀ z t, dist (c (L z, z.2)) (c (L (H (z, t)), (H (z, t)).2)) < ε := by
  obtain ⟨δ, hd, hm⟩ := cap_bound hc he
  refine ⟨δ, hd, fun n hn hn' L cl hl ↦ ?_⟩
  obtain ⟨W, cw, w0, wt, we⟩ := shift B hn hl
  let A z := W (z, 1)
  let F z := A (A z)
  have ca : Continuous A := cw.comp (continuous_id.prodMk continuous_const)
  have cf : Continuous F := ca.comp ca
  let p (z : X × I) := (L z, z.2)
  have cp : Continuous p := cl.prodMk continuous_snd
  have h2 : 2 / (n : ℝ) < δ := (div_le_div_of_nonneg_right (by norm_num)
    (Nat.cast_nonneg n)).trans_lt hn'
  have ht (z) t : dist z.2 (W (A z, t)).2 < δ :=
    (dist_triangle _ (A z).2 _).trans_lt ((add_le_add (wt z 1).1 (wt (A z) t).1).trans_lt
      (by rw [← add_div, show (2:ℝ) + 2 = 4 by norm_num]; exact hn'))
  have hw (z) t (h : δ ≤ dist z.2 1) : L (W (A z, t)) = L z := by
    have h' : (A z).2 ≠ 1 := fun h' ↦ h.not_gt (h' ▸
      ((wt z 1).1.trans_lt h2 : dist z.2 (A z).2 < δ))
    have h'' : (W (A z, t)).2 ≠ 1 := fun h'' ↦ h.not_gt (h'' ▸ ht z t)
    exact ((wt (A z) t).2.resolve_right h'').trans ((wt z 1).2.resolve_right h')
  let R (z : (X × I) × I) := (lineX B.e ((F z.1).1, B.s (L z.1), z.2),
    mix (F z.1).2 z.1.2 z.2)
  have cr : Continuous R := ((continuous_line B.e).comp
    ((cf.fst.comp continuous_fst).prodMk (((B.cs.comp cl).comp continuous_fst).prodMk
      continuous_snd))).prodMk (by unfold mix; fun_prop)
  have hr (z t) : dist (c (p z)) (c (p (R (z,t)))) < ε := by
    apply hm
    · exact (mix_dist _ _ _).trans_lt (ht z 1)
    by_cases h : dist z.2 1 < δ
    · exact Or.inr h
    have hne : (F z).2 ≠ 1 := fun h' ↦ h (h' ▸ ht z 1)
    obtain ⟨y, hy⟩ := (we z).resolve_left hne
    have hy' : B.s y = (F z).1 := hy
    have hly : L z = y := by
      rw [← hw z 1 (le_of_not_gt h)]
      change L (F z) = y
      convert label_section B hn hl y (F z).2 using 2
      rw [hy']
    left
    change L z = L (R (z, t))
    rw [hly]
    simp only [R, ← hy', hly, lineX, mix_self, Homeomorph.symm_apply_apply]
    exact (label_section B hn hl y _).symm
  obtain ⟨H, ch, h0, h1, hh⟩ := concat cw
    (cw.comp (ca.prodMap continuous_id)) (fun z ↦ (w0 (A z)).symm)
  obtain ⟨G, cg, g0, g1, hg⟩ := concat ch cr (fun z ↦ by
    rw [h1]
    exact Prod.ext (line0 _ _ _).symm (mix0 _ _).symm)
  obtain ⟨S, cs, s0, s1, hs⟩ := hc.2.2.2 ε he
  let j (z : Y × I) := (B.s z.1, z.2)
  have cj : Continuous j := B.cs.prodMap continuous_id
  obtain ⟨U, cu, u0, u1, hu⟩ := concat cg
    (cj.comp (cs.comp (cp.prodMap continuous_id))) (fun z ↦ by
      simp only [g1, R, line1, mix1, comp_apply, Prod.map_apply, id_eq, s0]; rfl)
  refine ⟨U, cu, fun z ↦ (u0 z).trans ((g0 z).trans ((h0 z).trans (w0 z))),
    fun z ↦ by rw [u1, comp_apply, comp_apply, Prod.map_apply, id_eq, s1], ?_⟩
  intro z t
  change dist (c (p z)) (c (p (U (z, t)))) < ε
  rcases hu z t with ⟨u, hu⟩ | ⟨u, hu⟩ <;> rw [hu]
  · rcases hg z u with ⟨v, hv⟩ | ⟨v, hv⟩ <;> rw [hv]
    · rcases hh z v with ⟨w, h⟩ | ⟨w, h⟩ <;> rw [h]
      · apply hm _ _ ((wt z w).1.trans_lt h2)
        rcases (wt z w).2 with h' | h'
        · exact Or.inl h'.symm
        exact Or.inr (show dist z.2 1 < δ from h' ▸ ((wt z w).1.trans_lt h2))
      apply hm _ _ (ht z w)
      exact or_iff_not_imp_right.mpr fun h' ↦ (hw z w (le_of_not_gt h')).symm
    exact hr _ _
  have pj (a : Y × I) : p (j a) = a := Prod.ext (label_section B hn hl _ _) rfl
  rw [comp_apply, comp_apply, pj, dist_comm]
  exact hs _ _


private lemma limit_fine {p : X → Y} (cp : Continuous p) (hy : Blends Y)
    (h : ∀ ε : ℝ, 0 < ε → ∃ q : X → Y, Continuous q ∧ (∀ x, dist (q x) (p x) < ε) ∧
      ∃ j : Y → X, Continuous j ∧ (∀ y, q (j y) = y) ∧
      ∃ H : X × I → X, Continuous H ∧ (∀ x, H (x, 0) = x) ∧
        (∀ x, H (x, 1) = j (q x)) ∧ ∀ x t, dist (q x) (q (H (x, t))) < ε) :
    Fine p := by
  have hs : Surjective p := by
    intro y
    apply (isCompact_range cp).isClosed.closure_subset
    rw [Metric.mem_closure_iff]
    intro ε he
    obtain ⟨q, -, hq, j, -, hj, -⟩ := h _ he
    exact ⟨_, mem_range_self (j y), by simpa only [hj] using hq (j y)⟩
  refine ⟨cp, hs, fun ε he ↦ ?_⟩
  have he' : 0 < ε / 4 := by positivity
  obtain ⟨δ, hd, l, cl, l0, l1, hl⟩ := blend_small hy he'
  obtain ⟨q, cq, hq, j, cj, hj, H, ch, h0, h1, ht⟩ := h _ (lt_min hd he')
  obtain ⟨U, cu, u0, u1, hu⟩ := concat ch (cj.comp
    (cl.comp ((cq.comp continuous_fst).prodMk
      ((cp.comp continuous_fst).prodMk continuous_snd)))) (fun x ↦ by
        simp only [comp_apply, l0]; exact h1 x)
  refine ⟨j, cj, U, cu, fun x ↦ (u0 x).trans (h0 x), fun x ↦ ?_, fun x t ↦ ?_⟩
  · simp only [u1, comp_apply, l1]
  have hdist (x) : dist (q x) (p x) < ε / 4 := (lt_min_iff.mp (hq x)).2
  have hu' (z : X) (m : dist (q z) (q x) < ε/4) : dist (p z) (p x) < ε :=
    (dist_triangle4 _ (q z) (q x) _).trans_lt
      (by linarith only [(dist_comm _ _).trans_lt (hdist z), m, hdist x, he])
  apply hu'
  rcases hu x t with ⟨s, hs'⟩ | ⟨s, hs'⟩ <;> rw [hs']
  · exact (dist_comm _ _).trans_lt (lt_min_iff.mp (ht x s)).2
  rw [comp_apply, hj]
  exact hl _ _ (lt_min_iff.mp (hq x)).1 s

private lemma resolve (B : Block X Y) {c : Y × I → Y} (hc : Cap c) (hy : Blends Y) :
    ∃ p : X × I → Y, Fine p := by
  let N (k : ℕ) := 2 ^ k
  have hn (k : ℕ) : 0 < N k := by unfold N; positivity
  choose L cl hl using fun k ↦ labels B (hn k)
  have hstep (k : ℕ) : ∃ g : X × I ≃ₜ X × I,
      ∀ z, dist (L (k+1) (g z), (g z).2) (L k z, z.2) ≤ 1 / (N k : ℝ) := by
    apply refine_labels B (hn k) (hl k)
    rw [show 2 * N k = N (k+1) by simp [N, pow_succ']]
    exact hl _
  choose g hg using hstep
  let d : ℕ → X × I ≃ₜ X × I := Nat.rec (Homeomorph.refl _) (fun k a ↦ a.trans (g k))
  let Q : ℕ → C(X × I, Y × I) := fun k ↦
    ⟨fun z ↦ (L k (d k z), (d k z).2), ((cl k).comp (d k).continuous).prodMk
      (d k).continuous.snd⟩
  have hq : CauchySeq Q := by
    refine cauchySeq_of_le_geometric_two (C := 2) fun k ↦ (ContinuousMap.dist_le
      (by positivity)).mpr fun z ↦ ?_
    rw [dist_comm]
    have h : dist (Q (k+1) z) (Q k z) ≤ 1 / (N k : ℝ) := hg k (d k z)
    simpa [N] using h
  obtain ⟨F, hF⟩ := cauchySeq_tendsto_of_complete hq
  refine ⟨c ∘ F, limit_fine (hc.1.comp F.continuous) hy (fun ε he ↦ ?_)⟩
  obtain ⟨δ, hd, hh⟩ := approx_fine B hc he
  obtain ⟨μ, hμ, hm⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hc.1) _ he
  have ht : Tendsto (fun k ↦ 4 / (N k : ℝ)) atTop (𝓝 0) := by
    simp only [N, Nat.cast_pow, Nat.cast_ofNat]
    exact tendsto_const_nhds.div_atTop (tendsto_pow_atTop_atTop_of_one_lt (by norm_num))
  obtain ⟨k, hk, hk'⟩ := ((ht.eventually (gt_mem_nhds hd)).and
    (hF.eventually (ball_mem_nhds _ hμ))).exists
  obtain ⟨H, ch, h0, h1, hH⟩ := hh _ (hn k) hk _ (cl k) (hl k)
  let j (y : Y) := (d k).symm (B.s y, 0)
  have cj : Continuous j := (d k).symm.continuous.comp (B.cs.prodMk continuous_const)
  refine ⟨c ∘ Q k, hc.1.comp (Q k).continuous,
    fun z ↦ hm ((ContinuousMap.dist_lt_iff hμ).mp hk' z), j, cj, fun y ↦ ?_,
    fun z ↦ (d k).symm (H (d k z.1, z.2)),
    (d k).symm.continuous.comp (ch.comp ((d k).continuous.prodMap continuous_id)), ?_, ?_, ?_⟩
  · change c (L k (d k (j y)), (d k (j y)).2) = y
    rw [show d k (j y) = (B.s y, 0) from (d k).apply_symm_apply _, hc.2.1]
    exact label_section B (hn k) (hl k) _ _
  · intro z
    simp [h0]
  · intro z
    exact congrArg (d k).symm (h1 (d k z))
  intro z t
  simp only [comp_apply, Q, ContinuousMap.coe_mk, Homeomorph.apply_symm_apply]
  exact hH _ _


/-- A compact metric absolute extensor with dense Z-embeddings and a contracting
multiplicative interval action is homeomorphic to the Hilbert cube. -/
theorem recognize_action
    (extn : ∀ i : Y → Cube, IsClosedEmbedding i →
      ∃ r : Cube → Y, Continuous r ∧ ∀ y, r (i y) = y)
    (hd : ∀ T : Type, ∀ [TopologicalSpace T] [CompactSpace T] [MetrizableSpace T],
      Dense {f : C(T, Y) | IsClosedEmbedding f ∧ IsZSet (range f)})
    (a : Y × I → Y) (ca : Continuous a) (a1 : ∀ y, a (y, 1) = y)
    (a0 : ∀ y z, a (y, 0) = a (z, 0))
    (am : ∀ y t u, a (a (y, t), u) = a (y, t * u)) :
    Nonempty (Y ≃ₜ Cube) := by
  let _ := metrizableSpaceMetric Cube
  let e := Homeomorph.refl Cube
  obtain ⟨i, ci, hi, zi, -⟩ := approx_Z (K := Y) e
    (continuous_const (y := (fun _ ↦ (0 : I) : Cube))) zero_lt_one
  obtain ⟨r, cr, rs⟩ := extn i (ci.isClosedEmbedding hi)
  obtain ⟨B⟩ := make_block e ci cr rs zi
  have hy : Blends Y := by
    refine ⟨fun z ↦ r (lineX e (i z.1, i z.2.1, z.2.2)),
      cr.comp ((continuous_line e).comp (by fun_prop)), fun x y ↦ ?_, fun x y ↦ ?_, fun x t ↦ ?_⟩
    · simp [line0, rs]
    · simp [line1, rs]
    simp [lineX, mix_self, rs]
  obtain ⟨p, hp⟩ := resolve B (cap_of_action a ca a1 a0 am) hy
  exact recognize (cylE e) hp hy (hd _)

end

/-- The star with arms indexed by `ι`: the points of the cube with at most one nonzero
coordinate. -/
def star (ι : Type) : Set (ι → I) := {p | ∀ i j, p i ≠ 0 → p j ≠ 0 → i = j}

variable {ι : Type}

private lemma isClosed_star : IsClosed (star ι) := by
  have h : star ι = ⋂ i, ⋂ j, ⋂ (_ : i ≠ j), ({p : ι → I | p i = 0} ∪ {p | p j = 0}) := by
    ext p
    simp only [star, mem_ofPred_eq, mem_iInter, mem_union]
    refine forall₂_congr fun i j ↦ ?_
    by_cases h1 : p i = 0 <;> by_cases h2 : p j = 0 <;> simp [h1, h2]
  rw [h]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    (isClosed_eq (continuous_apply i) continuous_const).union
      (isClosed_eq (continuous_apply j) continuous_const)

private instance : CompactSpace (star ι) :=
  isCompact_iff_compactSpace.mp isClosed_star.isCompact

private def zero : star ι := ⟨fun _ ↦ 0, fun _ _ h ↦ (h rfl).elim⟩

private lemma continuous_coord (i : ι) : Continuous fun p : star ι ↦ p.val i :=
  (continuous_apply i).comp continuous_subtypeVal

private lemma eq_zero_of_ne (p : star ι) {i j : ι} (hi : p.val i ≠ 0) (hij : j ≠ i) :
    p.val j = 0 := by
  by_contra hj
  exact hij (p.property j i hj hi)

section Arms

variable [DecidableEq ι]


private def pt (i : ι) (a : I) : star ι :=
  ⟨Pi.single i a, fun j k hj hk ↦ by
    have key : ∀ l, (Pi.single i a : ι → I) l ≠ 0 → l = i := fun l hl ↦ by
      by_contra h
      exact hl (by simp [h])
    rw [key j hj, key k hk]⟩

private lemma pt_same (i : ι) (a : I) : (pt i a).val i = a := by simp [pt]

private lemma pt_other {i j : ι} (h : j ≠ i) (a : I) : (pt i a).val j = 0 := by simp [pt, h]

private lemma pt_zero (i : ι) : pt i 0 = (zero : star ι) := by
  apply Subtype.ext
  funext j
  by_cases h : j = i
  · subst h; exact pt_same j 0
  · exact pt_other h 0

private lemma continuous_pt (i : ι) : Continuous (pt i) := by
  refine Continuous.subtype_mk (continuous_pi fun j ↦ ?_) _
  by_cases h : j = i
  · subst h
    simp only [Pi.single_eq_same]
    exact continuous_id
  · simp only [Pi.single_eq_of_ne h]
    exact continuous_const

private lemma pt_injective (i : ι) : Injective (pt i) := fun a b h ↦ by
  have := congrArg (fun p : star ι ↦ p.val i) h
  simpa [pt_same] using this

private lemma isEmbedding_pt (i : ι) : IsEmbedding (pt i) :=
  ((continuous_pt i).isClosedEmbedding (pt_injective i)).isEmbedding

private lemma eq_pt {p : star ι} {i : ι} (h : ∀ j, j ≠ i → p.val j = 0) : p = pt i (p.val i) := by
  apply Subtype.ext
  funext j
  by_cases hj : j = i
  · subst hj; exact (pt_same _ _).symm
  · rw [pt_other hj, h j hj]

private lemma exists_eq_pt [Nonempty ι] (p : star ι) : ∃ i a, p = pt i a := by
  by_cases h : ∃ i, p.val i ≠ 0
  · obtain ⟨i, hi⟩ := h
    exact ⟨i, p.val i, eq_pt fun j hj ↦ eq_zero_of_ne p hi hj⟩
  · push Not at h
    obtain ⟨i⟩ := ‹Nonempty ι›
    exact ⟨i, p.val i, eq_pt fun j _ ↦ h j⟩

/-- A connected set meeting both sides of a point of an arm contains that point. -/
private lemma pt_mem_of_preconnected {A : Set (star ι)} (hA : IsPreconnected A) {p q : star ι}
    (hp : p ∈ A) (hq : q ∈ A) (i : ι) {s : I} (hps : p.val i < s) (hsq : s < q.val i) :
    pt i s ∈ A := by
  by_contra hs
  have hs0 : s ≠ 0 := by
    rintro rfl
    exact not_lt_bot hps
  have cover : A ⊆
      {r : star ι | r.val i < s} ∪ {r | s < r.val i} ∪ {r | ∃ j, j ≠ i ∧ r.val j ≠ 0} := by
    intro r hr
    rcases lt_trichotomy (r.val i) s with h | h | h
    · exact .inl (.inl h)
    · refine (hs ?_).elim
      have hr0 : r.val i ≠ 0 := h ▸ hs0
      have : r = pt i s := h ▸ eq_pt fun j hj ↦ eq_zero_of_ne r hr0 hj
      exact this ▸ hr
    · exact .inl (.inr h)
  have hlo : IsOpen ({r : star ι | r.val i < s} ∪ {r | ∃ j, j ≠ i ∧ r.val j ≠ 0}) := by
    refine (isOpen_lt (continuous_coord i) continuous_const).union ?_
    have : {r : star ι | ∃ j, j ≠ i ∧ r.val j ≠ 0} = ⋃ j, ⋃ (_ : j ≠ i), {r | r.val j ≠ 0} := by
      ext r; simp
    rw [this]
    exact isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦
      isOpen_ne_fun (continuous_coord j) continuous_const
  have hhi : IsOpen {r : star ι | s < r.val i} := isOpen_lt continuous_const (continuous_coord i)
  obtain ⟨r, _, hr1, hr2⟩ := hA _ _ hlo hhi
    (fun r hr ↦ by
      rcases cover hr with (h | h) | h
      exacts [.inl (.inl h), .inr h, .inl (.inr h)])
    ⟨p, hp, .inl hps⟩ ⟨q, hq, hsq⟩
  rcases hr1 with h | ⟨j, hj, h⟩
  · have h2 : s < r.val i := hr2
    exact lt_asymm h h2
  · have : r.val i ≠ 0 := fun h0 ↦ by
      rw [mem_ofPred_eq, h0] at hr2
      exact not_lt_bot hr2
    exact h (eq_zero_of_ne r this hj)

/-- A connected set meeting two different arms contains the centre. -/
private lemma zero_mem_of_preconnected {A : Set (star ι)} (hA : IsPreconnected A) {i j : ι}
    (hij : i ≠ j) {a b : I} (ha : a ≠ 0) (hb : b ≠ 0) (hp : pt i a ∈ A) (hq : pt j b ∈ A) :
    (zero : star ι) ∈ A := by
  by_contra h0
  have hU : IsOpen {r : star ι | r.val i ≠ 0} := isOpen_ne_fun (continuous_coord i) continuous_const
  have hV : IsOpen {r : star ι | ∃ k, k ≠ i ∧ r.val k ≠ 0} := by
    have : {r : star ι | ∃ k, k ≠ i ∧ r.val k ≠ 0} = ⋃ k, ⋃ (_ : k ≠ i), {r | r.val k ≠ 0} := by
      ext r; simp
    rw [this]
    exact isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦
      isOpen_ne_fun (continuous_coord k) continuous_const
  obtain ⟨r, _, hr1, k, hk, hr2⟩ := hA _ _ hU hV
    (fun r hr ↦ by
      by_cases h : r.val i ≠ 0
      · exact .inl h
      · push Not at h
        refine .inr ?_
        by_contra hc
        have hc' : ∀ k, k ≠ i → r.val k = 0 := fun k hk ↦ by_contra fun h' ↦ hc ⟨k, hk, h'⟩
        have : r = zero := by
          apply Subtype.ext
          funext k
          by_cases hk : k = i
          · exact hk ▸ h
          · exact hc' k hk
        exact h0 (this ▸ hr))
    ⟨pt i a, hp, by simpa [pt_same] using ha⟩
    ⟨pt j b, hq, j, hij.symm, by simpa [pt_same] using hb⟩
  exact hr2 (eq_zero_of_ne r hr1 hk)

private lemma segment_subset {A : Set (star ι)} (hA : IsPreconnected A) (i : ι) {a b : I}
    (ha : pt i a ∈ A) (hb : pt i b ∈ A) : pt i '' uIcc a b ⊆ A := by
  rintro _ ⟨s, hs, rfl⟩
  by_cases h1 : s = a
  · exact h1 ▸ ha
  by_cases h2 : s = b
  · exact h2 ▸ hb
  rcases le_total a b with h | h
  · rw [uIcc_of_le h] at hs
    exact pt_mem_of_preconnected hA ha hb i
      (by rw [pt_same]; exact lt_of_le_of_ne hs.1 (Ne.symm h1))
      (by rw [pt_same]; exact lt_of_le_of_ne hs.2 h2)
  · rw [uIcc_of_ge h] at hs
    exact pt_mem_of_preconnected hA hb ha i
      (by rw [pt_same]; exact lt_of_le_of_ne hs.1 (Ne.symm h2))
      (by rw [pt_same]; exact lt_of_le_of_ne hs.2 h1)

private lemma isPreconnected_segment (i : ι) (a b : I) : IsPreconnected (pt i '' uIcc a b) :=
  isPreconnected_uIcc.image _ (continuous_pt i).continuousOn

omit [DecidableEq ι] in
private lemma isPreconnected_inter [Nonempty ι] {A B : Set (star ι)} (hA : IsPreconnected A)
    (hB : IsPreconnected B) : IsPreconnected (A ∩ B) := by
  classical
  have same : ∀ (i : ι) (a b : I), pt i a ∈ A ∩ B → pt i b ∈ A ∩ B →
      ∃ t ⊆ A ∩ B, pt i a ∈ t ∧ pt i b ∈ t ∧ IsPreconnected t := fun i a b ha hb ↦
    ⟨pt i '' uIcc a b,
      subset_inter (segment_subset hA i ha.1 hb.1) (segment_subset hB i ha.2 hb.2),
      mem_image_of_mem _ left_mem_uIcc, mem_image_of_mem _ right_mem_uIcc,
      isPreconnected_segment i a b⟩
  refine isPreconnected_of_forall_pair fun p hp q hq ↦ ?_
  obtain ⟨i, a, rfl⟩ := exists_eq_pt p
  obtain ⟨j, b, rfl⟩ := exists_eq_pt q
  by_cases hij : i = j
  · subst hij; exact same i a b hp hq
  by_cases ha : a = 0
  · subst ha
    rw [pt_zero i, ← pt_zero j] at hp ⊢
    exact same j 0 b hp hq
  by_cases hb : b = 0
  · subst hb
    rw [pt_zero j, ← pt_zero i] at hq ⊢
    exact same i a 0 hp hq
  have h0 : (zero : star ι) ∈ A ∩ B :=
    ⟨zero_mem_of_preconnected hA hij ha hb hp.1 hq.1,
      zero_mem_of_preconnected hB hij ha hb hp.2 hq.2⟩
  obtain ⟨s, hs, hsp, hs0, hsc⟩ := same i a 0 hp (by rw [pt_zero]; exact h0)
  obtain ⟨t, ht, ht0, htq, htc⟩ := same j 0 b (by rw [pt_zero]; exact h0) hq
  rw [pt_zero] at hs0 ht0
  exact ⟨s ∪ t, union_subset hs ht, .inl hsp, .inr htq, hsc.union zero hs0 ht0 htc⟩

omit [DecidableEq ι] in
private lemma exists_arc [Nonempty ι] (x y : star ι) (hxy : x ≠ y) :
    ∃ p : Path x y, IsEmbedding p := by
  classical
  suffices h : ∃ p : Path x y, Injective p by
    obtain ⟨p, hp⟩ := h
    exact ⟨p, (p.continuous.isClosedEmbedding hp).isEmbedding⟩
  by_cases hsame : ∃ i a b, x = pt i a ∧ y = pt i b
  · obtain ⟨i, a, b, rfl, rfl⟩ := hsame
    have hab : (a : ℝ) ≠ b := fun h ↦ hxy (by rw [Subtype.ext h])
    have mem : ∀ t : I, (1 - (t : ℝ)) * a + t * b ∈ I := fun t ↦
      (convex_Icc (0 : ℝ) 1) a.property b.property (sub_nonneg.2 t.property.2)
        t.property.1 (by ring)
    refine ⟨⟨⟨fun t ↦ pt i ⟨_, mem t⟩,
        (continuous_pt i).comp (Continuous.subtype_mk (by fun_prop) _)⟩, ?_, ?_⟩, ?_⟩
    · exact congrArg (pt i) (Subtype.ext (by simp))
    · exact congrArg (pt i) (Subtype.ext (by simp))
    · intro s t h
      have h' := congrArg Subtype.val (pt_injective i h)
      have : ((s : ℝ) - t) * ((b : ℝ) - a) = 0 := by
        simp only at h'
        linear_combination h'
      rcases mul_eq_zero.1 this with h | h
      · exact Subtype.ext (sub_eq_zero.1 h)
      · exact (hab (sub_eq_zero.1 h).symm).elim
  obtain ⟨i, a, rfl⟩ := exists_eq_pt x
  obtain ⟨j, b, rfl⟩ := exists_eq_pt y
  have hij : i ≠ j := fun h ↦ hsame ⟨i, a, b, rfl, by rw [h]⟩
  have ha : a ≠ 0 := by
    rintro rfl
    exact hsame ⟨j, 0, b, by rw [pt_zero, pt_zero], rfl⟩
  have hb : b ≠ 0 := by
    rintro rfl
    exact hsame ⟨i, a, 0, rfl, by rw [pt_zero, pt_zero]⟩
  have ha0 : (0 : ℝ) < a := unitInterval.pos_iff_ne_zero.2 ha
  have hb0 : (0 : ℝ) < b := unitInterval.pos_iff_ne_zero.2 hb
  have mem1 : ∀ t : I, max 0 ((a : ℝ) - t * (a + b)) ∈ I := fun t ↦
    ⟨le_max_left _ _, max_le zero_le_one (by nlinarith [t.property.1, a.property.2])⟩
  have mem2 : ∀ t : I, max 0 ((t : ℝ) * (a + b) - a) ∈ I := fun t ↦
    ⟨le_max_left _ _, max_le zero_le_one (by nlinarith [t.property.2, b.property.2])⟩
  let f : I → ι → I := fun t k ↦
    if k = i then ⟨_, mem1 t⟩ else if k = j then ⟨_, mem2 t⟩ else 0
  have fi : ∀ t, (f t i : ℝ) = max 0 ((a : ℝ) - t * (a + b)) := fun t ↦ by
    simp only [f, ite_true]
  have fj : ∀ t, (f t j : ℝ) = max 0 ((t : ℝ) * (a + b) - a) := fun t ↦ by
    simp only [f, ite_eq_right hij.symm, ite_true]
  have fmem : ∀ t, f t ∈ star ι := by
    intro t k l hk hl
    have key : ∀ m, f t m ≠ 0 → (m = i ∧ (t : ℝ) * (a + b) < a) ∨
        (m = j ∧ (a : ℝ) < t * (a + b)) := by
      intro m hm
      by_cases h1 : m = i
      · refine .inl ⟨h1, ?_⟩
        by_contra hc
        push Not at hc
        refine hm (Subtype.ext ?_)
        simp only [f, ite_eq_left h1]
        exact max_eq_left (by linarith)
      by_cases h2 : m = j
      · refine .inr ⟨h2, ?_⟩
        by_contra hc
        push Not at hc
        refine hm (Subtype.ext ?_)
        simp only [f, ite_eq_right h1, ite_eq_left h2]
        exact max_eq_left (by linarith)
      exact (hm (by simp only [f, ite_eq_right h1, ite_eq_right h2])).elim
    rcases key k hk with ⟨rfl, h1⟩ | ⟨rfl, h1⟩ <;>
      rcases key l hl with ⟨rfl, h2⟩ | ⟨rfl, h2⟩ <;> first | rfl | exact (lt_asymm h1 h2).elim
  have fcont : Continuous f := by
    refine continuous_pi fun k ↦ ?_
    by_cases h1 : k = i
    · simp only [f, ite_eq_left h1]
      exact Continuous.subtype_mk (by fun_prop) _
    by_cases h2 : k = j
    · simp only [f, ite_eq_right h1, ite_eq_left h2]
      exact Continuous.subtype_mk (by fun_prop) _
    · simp only [f, ite_eq_right h1, ite_eq_right h2]
      exact continuous_const
  refine ⟨⟨⟨fun t ↦ ⟨f t, fmem t⟩, fcont.subtype_mk _⟩, ?_, ?_⟩, ?_⟩
  · apply Subtype.ext
    funext k
    apply Subtype.ext
    by_cases h1 : k = i
    · subst h1
      change (f 0 k : ℝ) = ((pt k a).val k : ℝ)
      rw [fi, pt_same, Icc.coe_zero, zero_mul, sub_zero, max_eq_right ha0.le]
    change (f 0 k : ℝ) = ((pt i a).val k : ℝ)
    rw [pt_other h1, Icc.coe_zero]
    by_cases h2 : k = j
    · subst h2
      rw [fj, Icc.coe_zero, zero_mul, zero_sub, max_eq_left (by linarith)]
    simp only [f, ite_eq_right h1, ite_eq_right h2, Icc.coe_zero]
  · apply Subtype.ext
    funext k
    apply Subtype.ext
    by_cases h2 : k = j
    · subst h2
      change (f 1 k : ℝ) = ((pt k b).val k : ℝ)
      rw [fj, pt_same, Icc.coe_one, one_mul, add_sub_cancel_left, max_eq_right hb0.le]
    change (f 1 k : ℝ) = ((pt j b).val k : ℝ)
    rw [pt_other h2, Icc.coe_zero]
    by_cases h1 : k = i
    · subst h1
      rw [fi, Icc.coe_one, one_mul, max_eq_left (by linarith)]
    simp only [f, ite_eq_right h1, ite_eq_right h2, Icc.coe_zero]
  · intro s t h
    have h' : f s = f t := congrArg Subtype.val h
    have e1 := congrArg (fun g : ι → I ↦ (g i : ℝ)) h'
    have e2 := congrArg (fun g : ι → I ↦ (g j : ℝ)) h'
    simp only [fi, fj] at e1 e2
    have diff : ∀ u : ℝ, max 0 ((a : ℝ) - u * (a + b)) - max 0 (u * (a + b) - a) =
        a - u * (a + b) := fun u ↦ by
      rcases le_total (u * (a + b)) (a : ℝ) with h | h
      · rw [max_eq_right (by linarith), max_eq_left (by linarith), sub_zero]
      · rw [max_eq_left (by linarith), max_eq_right (by linarith)]
        ring
    have : ((s : ℝ) - t) * ((a : ℝ) + b) = 0 := by
      linear_combination (diff s) - (diff t) - e1 + e2
    rcases mul_eq_zero.1 this with h | h
    · exact Subtype.ext (sub_eq_zero.1 h)
    · linarith

omit [DecidableEq ι] in
private lemma isDendroid_star [Countable ι] [Nonempty ι] : IsDendroid (star ι) := by
  classical
  have arcs : TopologyByExample.ArcConnectedSpace (star ι) := ⟨exists_arc⟩
  have : PathConnectedSpace (star ι) :=
    { nonempty := ⟨zero⟩
      joined := fun x y ↦ by
        by_cases h : x = y
        · exact h ▸ Joined.refl x
        · obtain ⟨p, _⟩ := exists_arc x y h
          exact ⟨p⟩ }
  have nt : Nontrivial (star ι) := by
    obtain ⟨i⟩ := ‹Nonempty ι›
    exact ⟨pt i 0, pt i 1, fun h ↦ zero_ne_one (pt_injective i h)⟩
  have cont : IsContinuum (star ι) := ⟨nt, inferInstance, inferInstance, inferInstance⟩
  exact ⟨⟨cont, inferInstance⟩, arcs, cont, fun A B hA hB ↦
    isPreconnected_inter hA.2.isPreconnected hB.2.isPreconnected⟩

omit [DecidableEq ι] in
/-- The centre is the only ramification point, provided there are at least three arms. -/
private lemma isFan_star [Countable ι] {i₁ i₂ i₃ : ι} (h12 : i₁ ≠ i₂) (h13 : i₁ ≠ i₃)
    (h23 : i₂ ≠ i₃) : IsFan (star ι) := by
  classical
  have : Nonempty ι := ⟨i₁⟩
  refine ⟨isDendroid_star, zero, ?_, ?_⟩
  · have arc : ∀ i : ι, Nonempty (range (pt i) ≃ₜ I) := fun i ↦
      ⟨(isEmbedding_pt i).toHomeomorph.symm⟩
    have meet : ∀ i j : ι, i ≠ j → range (pt i) ∩ range (pt j) = {zero} := by
      intro i j hij
      refine Subset.antisymm ?_ (singleton_subset_iff.2 ⟨⟨0, pt_zero i⟩, ⟨0, pt_zero j⟩⟩)
      rintro _ ⟨⟨a, rfl⟩, ⟨b, hb⟩⟩
      have := congrArg (fun p : star ι ↦ p.val i) hb
      simp only [pt_same, pt_other hij] at this
      rw [mem_singleton_iff, ← this, pt_zero]
    exact ⟨range (pt i₁), range (pt i₂), range (pt i₃), arc _, arc _, arc _,
      meet _ _ h12, meet _ _ h13, meet _ _ h23⟩
  · rintro v ⟨A₁, A₂, A₃, ⟨e₁⟩, ⟨e₂⟩, ⟨e₃⟩, m12, m13, m23⟩
    by_contra hv
    obtain ⟨i, a, rfl⟩ := exists_eq_pt v
    have ha : a ≠ 0 := by
      rintro rfl
      exact hv (pt_zero i)
    have pre : ∀ A : Set (star ι), (A ≃ₜ I) → IsPreconnected A := fun A e ↦ by
      have : ConnectedSpace A := e.symm.surjective.connectedSpace e.symm.continuous
      exact (isConnected_iff_connectedSpace.2 this).isPreconnected
    have other : ∀ A : Set (star ι), (A ≃ₜ I) → ∃ x ∈ A, x ≠ pt i a := fun A e ↦ by
      by_contra h
      push Not at h
      have : e.symm 0 = e.symm 1 := Subtype.ext
        ((h _ (e.symm 0).property).trans (h _ (e.symm 1).property).symm)
      exact zero_ne_one (e.symm.injective this)
    have side : ∀ x : star ι, x ≠ pt i a → x.val i < a ∨ a < x.val i := by
      intro x hx
      refine lt_or_gt_of_ne fun h ↦ hx ?_
      have hx0 : x.val i ≠ 0 := h ▸ ha
      exact h ▸ eq_pt fun j hj ↦ eq_zero_of_ne x hx0 hj
    have clash : ∀ A B : Set (star ι), IsPreconnected A → IsPreconnected B →
        A ∩ B = {pt i a} → ∀ x ∈ A, ∀ y ∈ B,
        (x.val i < a ∧ y.val i < a) ∨ (a < x.val i ∧ a < y.val i) → False := by
      intro A B hA hB hAB x hx y hy h
      have hvA : pt i a ∈ A := (hAB.symm.subset (mem_singleton _)).1
      have hvB : pt i a ∈ B := (hAB.symm.subset (mem_singleton _)).2
      have key : ∀ c d : I, c < d → (∀ s, c < s → s < d → pt i s ∈ A ∩ B) →
          (d = a ∨ c = a) → False := by
        intro c d hcd hs had
        obtain ⟨s, hcs, hsd⟩ := exists_between hcd
        have := hAB.subset (hs s hcs hsd)
        have hsa : s = a := pt_injective i this
        rcases had with h | h
        · exact hsd.ne (hsa.trans h.symm)
        · exact hcs.ne' (hsa.trans h.symm)
      rcases h with ⟨hxa, hya⟩ | ⟨hxa, hya⟩
      · refine key (max (x.val i) (y.val i)) a (max_lt hxa hya) (fun s h1 h2 ↦ ⟨?_, ?_⟩) (.inl rfl)
        · exact pt_mem_of_preconnected hA hx hvA i ((le_max_left _ _).trans_lt h1)
            (by rwa [pt_same])
        · exact pt_mem_of_preconnected hB hy hvB i ((le_max_right _ _).trans_lt h1)
            (by rwa [pt_same])
      · refine key a (min (x.val i) (y.val i)) (lt_min hxa hya) (fun s h1 h2 ↦ ⟨?_, ?_⟩) (.inr rfl)
        · exact pt_mem_of_preconnected hA hvA hx i (by rwa [pt_same])
            (h2.trans_le (min_le_left _ _))
        · exact pt_mem_of_preconnected hB hvB hy i (by rwa [pt_same])
            (h2.trans_le (min_le_right _ _))
    obtain ⟨x₁, hx₁, n₁⟩ := other A₁ e₁
    obtain ⟨x₂, hx₂, n₂⟩ := other A₂ e₂
    obtain ⟨x₃, hx₃, n₃⟩ := other A₃ e₃
    have p₁ := pre A₁ e₁
    have p₂ := pre A₂ e₂
    have p₃ := pre A₃ e₃
    rcases side x₁ n₁ with s₁ | s₁ <;> rcases side x₂ n₂ with s₂ | s₂ <;>
      rcases side x₃ n₃ with s₃ | s₃
    all_goals first
      | exact clash _ _ p₁ p₂ m12 x₁ hx₁ x₂ hx₂ (.inl ⟨s₁, s₂⟩)
      | exact clash _ _ p₁ p₂ m12 x₁ hx₁ x₂ hx₂ (.inr ⟨s₁, s₂⟩)
      | exact clash _ _ p₁ p₃ m13 x₁ hx₁ x₃ hx₃ (.inl ⟨s₁, s₃⟩)
      | exact clash _ _ p₁ p₃ m13 x₁ hx₁ x₃ hx₃ (.inr ⟨s₁, s₃⟩)
      | exact clash _ _ p₂ p₃ m23 x₂ hx₂ x₃ hx₃ (.inl ⟨s₂, s₃⟩)
      | exact clash _ _ p₂ p₃ m23 x₂ hx₂ x₃ hx₃ (.inr ⟨s₂, s₃⟩)

private lemma isEndpoint_tip (k : ι) : IsEndpoint (pt k 1 : star ι) := by
  rintro f hf ⟨t, ht⟩
  by_contra h
  push Not at h
  have ht0 : 0 < t := unitInterval.pos_iff_ne_zero.2 fun h0 ↦ h.1 (h0 ▸ ht)
  have ht1 : t < 1 := lt_of_le_of_ne le_one' fun h1 ↦ h.2 (h1 ▸ ht)
  have low : ∀ u, f u ≠ pt k 1 → (f u).val k < 1 := by
    intro u hu
    refine lt_of_le_of_ne le_one' fun h1 ↦ hu ?_
    have h0 : (f u).val k ≠ 0 := by
      rw [h1]
      exact one_ne_zero
    rw [← h1]
    exact eq_pt fun j hj ↦ eq_zero_of_ne (f u) h0 hj
  have l0 := low 0 h.1
  have l1 := low 1 h.2
  obtain ⟨s, hs, hs1⟩ := exists_between (max_lt l0 l1)
  have hA : IsPreconnected (f '' Icc 0 t) := isPreconnected_Icc.image _ hf.continuous.continuousOn
  have hB : IsPreconnected (f '' Icc t 1) := isPreconnected_Icc.image _ hf.continuous.continuousOn
  have mA : pt k s ∈ f '' Icc 0 t :=
    pt_mem_of_preconnected hA (mem_image_of_mem f (left_mem_Icc.2 ht0.le))
      ⟨t, right_mem_Icc.2 ht0.le, ht⟩ k ((le_max_left _ _).trans_lt hs) (by rwa [pt_same])
  have mB : pt k s ∈ f '' Icc t 1 :=
    pt_mem_of_preconnected hB (mem_image_of_mem f (right_mem_Icc.2 ht1.le))
      ⟨t, left_mem_Icc.2 ht1.le, ht⟩ k ((le_max_right _ _).trans_lt hs) (by rwa [pt_same])
  obtain ⟨u, hu, eu⟩ := mA
  obtain ⟨w, hw, ew⟩ := mB
  have huw : u = w := hf.injective (eu.trans ew.symm)
  have hut : u = t := le_antisymm hu.2 (huw ▸ hw.1)
  rw [hut, ht] at eu
  exact hs1.ne (pt_injective k eu).symm

omit [DecidableEq ι] in
private lemma finite_endpoints [Finite ι] [Nontrivial ι] :
    {e : star ι | IsEndpoint e}.Finite := by
  classical
  refine ((finite_range fun i : ι ↦ (pt i 1 : star ι)).insert zero).subset fun e he ↦ ?_
  obtain ⟨i, a, rfl⟩ := exists_eq_pt e
  by_cases ha0 : a = 0
  · exact .inl (ha0 ▸ pt_zero i)
  refine .inr ⟨i, ?_⟩
  rcases he (pt i) (isEmbedding_pt i) ⟨a, rfl⟩ with h | h
  · exact (ha0 (pt_injective i h).symm).elim
  · exact h

end Arms

section Cone

private noncomputable def height (p : star ℕ) : ℝ := ∑' n, (p.val n : ℝ) * (1 / 2) ^ (n + 1)

private lemma summable_weights : Summable fun n : ℕ ↦ (1 / 2 : ℝ) ^ (n + 1) :=
  (summable_nat_add_iff 1).2 summable_geometric_two

private lemma continuous_height : Continuous height := by
  refine continuous_tsum (fun n ↦ ?_) summable_weights fun n p ↦ ?_
  · exact (continuous_subtypeVal.comp (continuous_coord n)).mul continuous_const
  · rw [Real.norm_of_nonneg (mul_nonneg (p.val n).property.1 (by positivity))]
    exact mul_le_of_le_one_left (by positivity) (p.val n).property.2

private lemma height_eq {p : star ℕ} {k : ℕ} (h : p.val k ≠ 0) :
    height p = (p.val k : ℝ) * (1 / 2) ^ (k + 1) :=
  tsum_eq_single k fun n hn ↦ by rw [eq_zero_of_ne p h hn, Icc.coe_zero, zero_mul]

private lemma height_zero : height zero = 0 := by
  simp [height, zero]

private lemma height_pos {p : star ℕ} (hp : p ≠ zero) : 0 < height p ∧ height p < 1 := by
  obtain ⟨k, a, rfl⟩ := exists_eq_pt p
  have ha : a ≠ 0 := by
    rintro rfl
    exact hp (pt_zero k)
  have hk : (pt k a : star ℕ).val k ≠ 0 := by rwa [pt_same]
  rw [height_eq hk, pt_same]
  have ha0 : (0 : ℝ) < a := unitInterval.pos_iff_ne_zero.2 ha
  refine ⟨by positivity, ?_⟩
  calc (a : ℝ) * (1 / 2) ^ (k + 1) ≤ 1 * (1 / 2) ^ (k + 1) := by
        exact mul_le_mul_of_nonneg_right a.property.2 (by positivity)
    _ < 1 := by
        rw [one_mul]
        exact pow_lt_one₀ (by norm_num) (by norm_num) (Nat.succ_ne_zero k)

private abbrev Base := (ℕ → Bool) × ↥(Ico (0 : ℝ) 1)

private noncomputable def code (p : star ℕ) : ℕ → Bool := fun n ↦ decide (p.val n ≠ 0)

private lemma code_eq {p : star ℕ} {k : ℕ} (h : p.val k ≠ 0) : code p = fun n ↦ decide (n = k) := by
  funext n
  by_cases hn : n = k
  · simp [code, hn, h]
  · simp [code, hn, eq_zero_of_ne p h hn]

open Classical in
private noncomputable def toCone (p : star ℕ) : OnePoint Base :=
  if h : p = zero then OnePoint.infty
  else ((code p, ⟨1 - height p, by
    have := height_pos h
    constructor <;> linarith [this.1, this.2]⟩) : Base)

private lemma continuous_toCone : Continuous toCone := by
  rw [continuous_iff_continuousAt]
  intro p
  by_cases hp : p = zero
  · subst hp
    have h0 : toCone zero = OnePoint.infty := dite_eq_left rfl
    rw [ContinuousAt, h0, _root_.tendsto_nhds]
    intro s hs hinf
    obtain ⟨hclosed, hcompact⟩ := (OnePoint.isOpen_iff_of_mem hinf).1 hs
    have himage : IsCompact
        ((fun x : Base ↦ (x.snd : ℝ)) '' (((↑) : Base → OnePoint Base) ⁻¹' s)ᶜ) :=
      hcompact.image (by fun_prop)
    have h1 : (1 : ℝ) ∉ (fun x : Base ↦ (x.snd : ℝ)) '' (((↑) : Base → OnePoint Base) ⁻¹' s)ᶜ := by
      rintro ⟨x, _, hx⟩
      exact x.snd.property.2.ne hx
    have hlim : Tendsto (fun q : star ℕ ↦ 1 - height q) (𝓝 zero) (𝓝 1) := by
      have := (continuous_const.sub continuous_height).tendsto (zero : star ℕ) (f := fun q ↦
        1 - height q)
      simpa [height_zero] using this
    filter_upwards [hlim.eventually (himage.isClosed.isOpen_compl.mem_nhds h1)] with q hq
    by_cases hq0 : q = zero
    · rw [mem_preimage, hq0, h0]
      exact hinf
    · rw [mem_preimage, toCone, dite_eq_right hq0]
      by_contra hc
      exact hq ⟨_, hc, rfl⟩
  · obtain ⟨k, hk⟩ : ∃ k, p.val k ≠ 0 := by
      by_contra h
      push Not at h
      exact hp (Subtype.ext (funext h))
    let W : Set (star ℕ) := {q | q.val k ≠ 0}
    have hW : IsOpen W := isOpen_ne_fun (continuous_coord k) continuous_const
    refine ContinuousOn.continuousAt ?_ (hW.mem_nhds hk)
    rw [continuousOn_iff_continuous_domRestrict]
    have hne : ∀ q : W, q.val ≠ zero := fun q h ↦ q.property (by rw [h]; rfl)
    have mem : ∀ q : W, 1 - height q.val ∈ Ico (0 : ℝ) 1 := fun q ↦ by
      have := height_pos (hne q)
      constructor <;> linarith [this.1, this.2]
    have eq : W.domRestrict toCone = fun q : W ↦
        (((fun n ↦ decide (n = k), ⟨1 - height q.val, mem q⟩) : Base) : OnePoint Base) := by
      funext q
      rw [domRestrict_apply, toCone, dite_eq_right (hne q), code_eq q.property]
    rw [eq]
    exact OnePoint.continuous_coe.comp (continuous_const.prodMk
      (Continuous.subtype_mk (continuous_const.sub
        (continuous_height.comp continuous_subtypeVal)) _))

private lemma injective_toCone : Injective toCone := by
  intro p q h
  by_cases hp : p = zero
  · by_cases hq : q = zero
    · rw [hp, hq]
    · rw [toCone, toCone, dite_eq_left hp, dite_eq_right hq] at h
      exact (OnePoint.infty_ne_coe _ h).elim
  by_cases hq : q = zero
  · rw [toCone, toCone, dite_eq_right hp, dite_eq_left hq] at h
    exact (OnePoint.coe_ne_infty _ h).elim
  rw [toCone, toCone, dite_eq_right hp, dite_eq_right hq, OnePoint.coe_eq_coe, Prod.mk.injEq] at h
  obtain ⟨hcode, hheight⟩ := h
  have hh : height p = height q := by
    have := congrArg Subtype.val hheight
    simp only at this
    linarith
  obtain ⟨k, hk⟩ : ∃ k, p.val k ≠ 0 := by
    by_contra h
    push Not at h
    exact hp (Subtype.ext (funext h))
  have hk' : q.val k ≠ 0 := by
    have := congrFun hcode k
    simp only [code, decide_eq_decide] at this
    exact this.1 hk
  rw [height_eq hk, height_eq hk'] at hh
  have hval : p.val k = q.val k :=
    Subtype.ext (mul_right_cancel₀ (pow_ne_zero _ (by norm_num)) hh)
  rw [eq_pt fun j hj ↦ eq_zero_of_ne p hk hj, eq_pt fun j hj ↦ eq_zero_of_ne q hk' hj, hval]

private lemma isEmbedding_toCone : IsEmbedding toCone := by
  have : LocallyCompactSpace (Ico (0 : ℝ) 1) := isLocallyClosed_Ico.locallyCompactSpace
  exact (continuous_toCone.isClosedEmbedding injective_toCone).isEmbedding

/-- Extension by zero of a point of the triod to the star with countably many arms. -/
private def extend (p : star (Fin 3)) : star ℕ :=
  ⟨fun n ↦ if h : n < 3 then p.val ⟨n, h⟩ else 0, fun i j hi hj ↦ by
    by_cases h1 : i < 3
    · by_cases h2 : j < 3
      · dsimp only at hi hj
        rw [dite_eq_left h1] at hi
        rw [dite_eq_left h2] at hj
        exact congrArg Fin.val (p.property _ _ hi hj)
      · exact (hj (dite_eq_right h2)).elim
    · exact (hi (dite_eq_right h1)).elim⟩

private lemma isEmbedding_extend : IsEmbedding extend := by
  have cont : Continuous extend := by
    refine Continuous.subtype_mk (continuous_pi fun n ↦ ?_) _
    by_cases h : n < 3
    · simp only [dite_eq_left h]
      exact continuous_coord _
    · simp only [dite_eq_right h]
      exact continuous_const
  refine (cont.isClosedEmbedding fun p q h ↦ ?_).isEmbedding
  apply Subtype.ext
  funext i
  have := congrArg (fun r : star ℕ ↦ r.val i) h
  simpa [extend, i.isLt] using this

end Cone

/-- The star with countably many arms is a smooth fan. -/
theorem isSmoothFan_omegaStar : IsSmoothFan (star ℕ) :=
  ⟨isFan_star (i₁ := 0) (i₂ := 1) (i₃ := 2) (by decide) (by decide) (by decide),
    toCone, isEmbedding_toCone⟩

/-- The simple triod is a smooth fan. -/
theorem isSmoothFan_triod : IsSmoothFan (star (Fin 3)) :=
  ⟨isFan_star (i₁ := 0) (i₂ := 1) (i₃ := 2) (by decide) (by decide) (by decide),
    toCone ∘ extend, isEmbedding_toCone.comp isEmbedding_extend⟩

/-- The star with countably many arms has infinitely many end points. -/
theorem infinite_endpoints_omegaStar : {e : star ℕ | IsEndpoint e}.Infinite := by
  refine (infinite_range_of_injective (f := fun k : ℕ ↦ (pt k 1 : star ℕ)) fun i j h ↦ ?_).mono ?_
  · by_contra hij
    have := congrArg (fun p : star ℕ ↦ p.val i) h
    simp only [pt_same, pt_other hij] at this
    exact one_ne_zero this
  · rintro _ ⟨k, rfl⟩
    exact isEndpoint_tip k

/-- The star with countably many arms is not homeomorphic to the simple triod. -/
theorem not_homeomorph : ¬ Nonempty (star ℕ ≃ₜ star (Fin 3)) := by
  rintro ⟨h⟩
  have maps : MapsTo h {e | IsEndpoint e} {e | IsEndpoint e} := by
    intro e he f hf hmem
    have hmem' : e ∈ range (h.symm ∘ f) := by
      obtain ⟨t, ht⟩ := hmem
      exact ⟨t, by rw [comp_apply, ht, h.symm_apply_apply]⟩
    rcases he (h.symm ∘ f) (h.symm.isEmbedding.comp hf) hmem' with h0 | h0
    · exact .inl (by simpa using congrArg h h0)
    · exact .inr (by simpa using congrArg h h0)
  exact infinite_endpoints_omegaStar
    (Finite.of_injOn maps h.injective.injOn finite_endpoints)

/-- **Partial result for TBE-OP-4241.** A homeomorphism between the hyperspaces of the star with
countably many arms and of the simple triod refutes the catalogue statement. -/
theorem refutation_of_hyperspace_homeomorph
    (h : Nonempty (VietorisHyperspace (star ℕ) ≃ₜ VietorisHyperspace (star (Fin 3)))) :
    ¬ IllanesSmoothFansInfiniteEndpointsVietorisDetermined :=
  fun H ↦ not_homeomorph
    (H (star ℕ) (star (Fin 3)) isSmoothFan_omegaStar isSmoothFan_triod
      infinite_endpoints_omegaStar h)


section Retraction

variable [Countable ι]

/-- Each countable star is a retract of its ambient cube. -/
theorem retract_star :
    ∃ r : (ι → I) → star ι, Continuous r ∧ ∀ p : star ι, r p.val = p := by
  classical
  let := Encodable.ofCountable ι
  let w : ι → ℝ := fun i ↦ (1 / 2 : ℝ) ^ (Encodable.encode i + 1)
  have hw (i : ι) : 0 < w i := by unfold w; positivity
  have hs : Summable w := summable_weights.comp_injective Encodable.encode_injective
  let S (p : ι → I) := ∑' i, (p i : ℝ) * w i
  have sn (p : ι → I) (i : ι) : 0 ≤ (p i : ℝ) * w i :=
    mul_nonneg (p i).property.1 (hw i).le
  have sb (p : ι → I) (i : ι) : ‖(p i : ℝ) * w i‖ ≤ w i := by
    rw [Real.norm_of_nonneg (sn _ _)]
    exact mul_le_of_le_one_left (hw i).le (p i).property.2
  have ss (p : ι → I) : Summable fun i ↦ (p i : ℝ) * w i :=
    .of_norm_bounded hs (sb p)
  have sc : Continuous S := continuous_tsum
    (fun i ↦ (continuous_subtypeVal.comp (continuous_apply i)).mul continuous_const)
    hs (fun i p ↦ sb p i)
  let f (p : ι → I) (i : ι) : I :=
    ⟨max 0 (2 * (p i : ℝ) - S p / w i), le_max_left _ _, by
      have h : (p i : ℝ) ≤ S p / w i :=
        (le_div_iff₀ (hw i)).2 ((ss p).le_tsum i (fun j _ ↦ sn p j))
      exact max_le zero_le_one (by linarith [(p i).property.2])⟩
  have pos (p : ι → I) (i : ι) (h : f p i ≠ 0) : S p < 2 * (p i : ℝ) * w i := by
    apply (div_lt_iff₀ (hw i)).1
    by_contra! hn
    apply h
    exact Subtype.ext (max_eq_left (sub_nonpos.mpr hn))
  have hstar (p : ι → I) : f p ∈ star ι := by
    intro i j hi hj
    by_contra h
    have h' : (p i : ℝ) * w i + (p j : ℝ) * w j ≤ S p := by
      simpa [h] using (ss p).sum_le_tsum {i, j} (fun i _ ↦ sn p i)
    linarith [pos p i hi, pos p j hj]
  refine ⟨fun p ↦ ⟨f p, hstar p⟩, Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _, ?_⟩
  · exact Continuous.subtype_mk (continuous_const.max ((continuous_const.mul
      (continuous_subtypeVal.comp (continuous_apply i))).sub (sc.div_const _))) _
  intro p
  apply Subtype.ext
  funext i
  apply Subtype.ext
  change max 0 (2 * (p.val i : ℝ) - S p.val / w i) = (p.val i : ℝ)
  by_cases h : p.val i = 0
  · have h' : 0 ≤ S p.val := tsum_nonneg (sn p.val)
    rw [h, Icc.coe_zero, mul_zero, zero_sub, max_eq_left (neg_nonpos.mpr
      (div_nonneg h' (hw i).le))]
  have he : S p.val = (p.val i : ℝ) * w i := tsum_eq_single i fun j hj ↦ by
    rw [eq_zero_of_ne p h hj, Icc.coe_zero, zero_mul]
  rw [he, mul_div_cancel_right₀ _ (hw i).ne', two_mul, add_sub_cancel_right,
    max_eq_right (p.val i).property.1]

/-- Stars with nonempty countable arm sets are Peano continua. -/
theorem peano_star [Nonempty ι] : IsPeanoContinuum (star ι) := by
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  obtain ⟨r, hr, he⟩ := retract_star (ι := ι)
  exact ⟨isDendroid_star.1, (hr.isClosedMap.isQuotientMap hr
    (fun x ↦ ⟨x.val, he x⟩)).isCoinducing.locallyConnectedSpace⟩

/-- Curtis and Schori's theorem for Peano continua suffices. -/
theorem refutation_of_peano_hyperspace
    (h : ∀ X : Type, ∀ [TopologicalSpace X], IsPeanoContinuum X →
      Nonempty (VietorisHyperspace X ≃ₜ (ℕ → I))) :
    ¬ IllanesSmoothFansInfiniteEndpointsVietorisDetermined := by
  obtain ⟨x⟩ := h (star ℕ) peano_star
  obtain ⟨y⟩ := h (star (Fin 3)) peano_star
  exact refutation_of_hyperspace_homeomorph ⟨x.trans y.symm⟩

end Retraction

section Approximation

open Hyperspaces

private abbrev ClosedSets (ι : Type) := VietorisHyperspace (star ι)

private theorem max_exists (K : ClosedSets ι) (i : ι) :
    ∃ p ∈ K.val, ∀ q ∈ K.val, q.val i ≤ p.val i :=
  K.property.1.isCompact.exists_isMaxOn K.property.2
    (continuous_subtypeVal.comp (continuous_coord i)).continuousOn

private noncomputable def m (K : ClosedSets ι) (i : ι) := (max_exists K i).choose.val i

private lemma le_m {K : ClosedSets ι} {p : star ι} (hp : p ∈ K.val) (i : ι) :
    p.val i ≤ m K i := (max_exists K i).choose_spec.2 p hp

private lemma m_mem (K : ClosedSets ι) (i : ι) : ∃ p ∈ K.val, p.val i = m K i :=
  ⟨_, (max_exists K i).choose_spec.1, rfl⟩

private lemma continuous_m (i : ι) : Continuous fun K : ClosedSets ι ↦ m K i := by
  refine continuous_iff_continuousAt.mpr fun K ↦ tendsto_order.mpr ⟨?_, ?_⟩
  · intro x hx
    obtain ⟨p, hp, he⟩ := m_mem K i
    have ho := isOpen_meets (isOpen_Ioi (a := x) |>.preimage (continuous_coord i))
    filter_upwards [ho.mem_nhds (x := K) ⟨p, hp, show x < p.val i by rwa [he]⟩]
      with L hL
    obtain ⟨q, hq, h⟩ := hL
    exact lt_of_lt_of_le h (le_m hq i)
  · intro x hx
    have ho := isOpen_subset (isOpen_Iio (a := x) |>.preimage (continuous_coord i))
    filter_upwards [ho.mem_nhds (x := K) (fun p hp ↦ (le_m hp i).trans_lt hx)]
      with L hL
    obtain ⟨p, hp, he⟩ := m_mem L i
    exact he ▸ (show p.val i < x from hL hp)

private def tips (K : ClosedSets ι) : Set (star ι) :=
  {p | p ∈ K.val ∧ ∀ i, p.val i = 0 ∨ p.val i = m K i}

private lemma closed_tips : IsClosed {z : ClosedSets ι × star ι | z.2 ∈ tips z.1} := by
  change IsClosed ({z : ClosedSets ι × star ι | z.2 ∈ z.1.val} ∩
    {z | ∀ i, z.2.val i = 0 ∨ z.2.val i = m z.1 i})
  apply (isClosed_mem.preimage continuous_swap).inter
  rw [ofPred_forall]
  exact isClosed_iInter fun i ↦ (isClosed_eq ((continuous_coord i).comp continuous_snd)
    continuous_const).union (isClosed_eq ((continuous_coord i).comp continuous_snd)
      ((continuous_m i).comp continuous_fst))

private lemma mem_tips {K : ClosedSets ι} {p : star ι} {i : ι}
    (hp : p ∈ K.val) (hi : p.val i ≠ 0) (he : p.val i = m K i) : p ∈ tips K := by
  refine ⟨hp, fun j ↦ ?_⟩
  by_cases h : j = i
  · subst j; exact .inr he
  · exact .inl (eq_zero_of_ne p hi h)

private def scale (a : I) (p : star ι) : star ι :=
  ⟨fun i ↦ a * p.val i, fun i j hi hj ↦ p.property i j
    (fun h ↦ hi (by simp [h])) (fun h ↦ hj (by simp [h]))⟩

private lemma continuous_scale :
    Continuous fun z : I × star ι ↦ scale z.1 z.2 :=
  Continuous.subtype_mk (continuous_pi fun i ↦
    continuous_fst.mul ((continuous_coord i).comp continuous_snd)) _

private def tagged (a b : I) (K : ClosedSets ι) : ClosedSets ι :=
  ⟨scale a '' K.val ∪ scale b '' tips K, by
    have hc (c : I) : Continuous (scale c : star ι → star ι) :=
      continuous_scale.comp (continuous_const.prodMk continuous_id)
    have ht : IsClosed (tips K) := closed_tips.preimage (continuous_const.prodMk continuous_id)
    exact (hc a |>.isClosedMap K.val K.property.1).union (hc b |>.isClosedMap _ ht),
    (K.property.2.image _).mono subset_union_left⟩

private lemma continuous_tagged :
    Continuous fun z : (I × I) × ClosedSets ι ↦ tagged z.1.1 z.1.2 z.2 := by
  classical
  let P := (I × I) × ClosedSets ι
  refine continuous_generateFrom_iff.2 ?_
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · let A : Set (P × star ι) := {z | z.2 ∈ z.1.2.val ∧ scale z.1.1.1 z.2 ∉ U}
    let B : Set (P × star ι) := {z | z.2 ∈ tips z.1.2 ∧ scale z.1.1.2 z.2 ∉ U}
    have hA : IsClosed A := (isClosed_mem.preimage
      (continuous_snd.prodMk continuous_fst.snd)).inter (hU.isClosed_compl.preimage
        (continuous_scale.comp (continuous_fst.fst.fst.prodMk continuous_snd)))
    have hB : IsClosed B := (closed_tips.preimage
      (continuous_fst.snd.prodMk continuous_snd)).inter (hU.isClosed_compl.preimage
        (continuous_scale.comp (continuous_fst.fst.snd.prodMk continuous_snd)))
    convert! (continuous_fst.isClosedMap _ (hA.union hB)).isOpen_compl using 1
    ext z
    change scale z.1.1 '' z.2.val ∪ scale z.1.2 '' tips z.2 ⊆ U ↔ _
    rw [union_subset_iff, image_subset_iff, image_subset_iff]
    simp [subset_def, A, B, not_or, forall_and]
  · refine isOpen_iff_forall_mem_open.2 ?_
    intro z hz
    have left {p : star ι} (hp : p ∈ z.2.val) (hu : scale z.1.1 p ∈ U) :
        ∃ T, T ⊆ {w : P | ((tagged w.1.1 w.1.2 w.2).val ∩ U).Nonempty} ∧
          IsOpen T ∧ z ∈ T := by
      obtain ⟨N, O, hn, ho, hz', hp', hno⟩ :=
        isOpen_prod_iff.mp (hU.preimage continuous_scale) z.1.1 p hu
      refine ⟨{w | w.1.1 ∈ N} ∩ {w | (w.2.val ∩ O).Nonempty}, ?_,
        (hn.preimage continuous_fst.fst).inter
          ((isOpen_meets ho).preimage continuous_snd), hz', p, hp, hp'⟩
      rintro w ⟨hn', q, hq, hq'⟩
      exact ⟨_, .inl ⟨q, hq, rfl⟩, hno (mk_mem_prod hn' hq')⟩
    obtain ⟨x, hx, hu⟩ := hz
    rcases hx with ⟨p, hp, rfl⟩ | ⟨p, hp, rfl⟩
    · exact left hp hu
    by_cases h : p = zero
    · subst p
      have hs (c : I) : scale c (zero : star ι) = zero :=
        Subtype.ext (funext fun i ↦ mul_zero c)
      rw [hs] at hu
      exact left hp.1 (by rwa [hs])
    obtain ⟨i, hi⟩ : ∃ i, p.val i ≠ 0 := by
      by_contra! he
      exact h (Subtype.ext (funext he))
    have he := (hp.2 i).resolve_left hi
    let f (w : P) := scale w.1.2 (pt i (m w.2 i))
    have hc : Continuous f := continuous_scale.comp
      (continuous_fst.snd.prodMk ((continuous_pt i).comp ((continuous_m i).comp continuous_snd)))
    have ho : IsOpen {w : P | m w.2 i ≠ 0} :=
      isOpen_ne_fun ((continuous_m i).comp continuous_snd) continuous_const
    refine ⟨{w | m w.2 i ≠ 0} ∩ f ⁻¹' U, ?_, ho.inter (hU.preimage hc),
      show m z.2 i ≠ 0 by rwa [← he], ?_⟩
    · rintro w ⟨hw, hw'⟩
      obtain ⟨q, hq, heq⟩ := m_mem w.2 i
      have hq' : q.val i ≠ 0 := heq.symm ▸ hw
      have eq : q = pt i (m w.2 i) := by
        rw [← heq]
        exact eq_pt fun j hj ↦ eq_zero_of_ne q hq' hj
      exact ⟨_, .inr ⟨q, mem_tips hq hq' heq, congrArg (scale w.1.2) eq⟩, hw'⟩
    · have eq : p = pt i (m z.2 i) := by
        rw [← he]
        exact eq_pt fun j hj ↦ eq_zero_of_ne p hi hj
      change scale z.1.2 (pt i (m z.2 i)) ∈ U
      rwa [← eq]


private lemma m_tagged {a b : I} (hab : (a : ℝ) ≤ b) (K : ClosedSets ι) (i : ι) :
    (m (tagged a b K) i : ℝ) = (b : ℝ) * m K i := by
  apply le_antisymm
  · obtain ⟨p, hp, he⟩ := m_mem (tagged a b K) i
    rw [← he]
    rcases hp with ⟨q, hq, rfl⟩ | ⟨q, hq, rfl⟩
    · exact mul_le_mul hab (le_m hq i) (q.val i).property.1 b.property.1
    · exact mul_le_mul_of_nonneg_left (le_m hq.1 i) b.property.1
  obtain ⟨p, hp, he⟩ := m_mem K i
  rw [← he]
  by_cases h : p.val i = 0
  · rw [h, Icc.coe_zero, mul_zero]
    exact (m _ _).property.1
  exact le_m (K := tagged a b K) (p := scale b p) (.inr ⟨_, mem_tips hp h he, rfl⟩) i

private lemma tags_differ {t : I} (ht : 0 < (t : ℝ)) (ht' : (t : ℝ) < 1)
    {K L : ClosedSets ι} {i : ι} (hi : 0 < (m K i : ℝ)) :
    tagged (t * t * t) t K ≠ tagged (t * t) t L := by
  intro e
  have h2 : (t : ℝ) * t < t := mul_lt_of_lt_one_right ht ht'
  have h3 : (t : ℝ) * t * t < t * t := mul_lt_of_lt_one_right (mul_pos ht ht) ht'
  have he : (m K i : ℝ) = m L i := by
    apply mul_left_cancel₀ ht.ne'
    rw [← m_tagged (a := t * t * t) (b := t) (h3.trans h2).le,
      ← m_tagged (a := t * t) (b := t) h2.le, e]
  obtain ⟨p, hp, hp'⟩ := m_mem L i
  have hmem : scale (t * t) p ∈ (tagged (t * t * t) t K).val := by
    rw [e]
    exact .inl ⟨p, hp, rfl⟩
  have hp'' : (p.val i : ℝ) = m K i := by rw [hp', he]
  rcases hmem with ⟨q, hq, eq⟩ | ⟨q, hq, eq⟩
  · have he' : (t : ℝ) * t * t * q.val i = (t : ℝ) * t * p.val i :=
      congrArg (fun x : star ι ↦ (x.val i : ℝ)) eq
    rw [hp''] at he'
    exact (mul_lt_mul_of_pos_right h3 hi).not_ge (he' ▸
      mul_le_mul_of_nonneg_left (show (q.val i : ℝ) ≤ m K i from le_m hq i)
        (show 0 ≤ (t : ℝ) * t * t by positivity))
  · have he' : (t : ℝ) * q.val i = (t : ℝ) * t * p.val i :=
      congrArg (fun x : star ι ↦ (x.val i : ℝ)) eq
    rw [hp''] at he'
    rcases hq.2 i with h | h
    · rw [h, Icc.coe_zero, mul_zero] at he'
      exact (mul_pos (mul_pos ht ht) hi).ne he'
    · rw [h] at he'
      exact (mul_lt_mul_of_pos_right h2 hi).ne he'.symm

private lemma tagged_one (K : ClosedSets ι) : tagged 1 1 K = K := by
  have h : scale 1 = (id : star ι → star ι) :=
    funext fun p ↦ Subtype.ext (funext fun _ ↦ one_mul _)
  apply Subtype.ext
  change scale 1 '' K.val ∪ scale 1 '' tips K = K.val
  rw [h, image_id, image_id, union_eq_left.mpr (show tips K ⊆ K.val from fun _ h ↦ h.1)]

private lemma add_copy (H : I × star ι → star ι) (hc : Continuous H)
    (h1 : ∀ p, H (1, p) = p) (h0 : ∀ t : I, (t : ℝ) < 1 → H (t, zero) ≠ zero) :
    ∃ f : I × ClosedSets ι → ClosedSets ι, Continuous f ∧
      (∀ K, f (1, K) = K) ∧ ∀ (t : I), (t : ℝ) < 1 → ∀ K, ∃ i, 0 < (m (f (t, K)) i : ℝ) := by
  let g (t : I) (p : star ι) := H (t, p)
  have hg (t : I) : Continuous (g t) := hc.comp (continuous_const.prodMk continuous_id)
  let F (z : I × ClosedSets ι) : ClosedSets ι :=
    ⟨g z.1 '' z.2.val, (hg z.1).isClosedMap _ z.2.property.1, z.2.property.2.image _⟩
  have hf : Continuous F := continuous_image_param (κ := Prod.snd) continuous_snd
    (hc.comp (continuous_fst.fst.prodMk continuous_snd)) (fun _ ↦ rfl)
  let f (z : I × ClosedSets ι) : ClosedSets ι :=
    ⟨z.2.val ∪ (F z).val, z.2.property.1.union (F z).property.1,
      z.2.property.2.mono subset_union_left⟩
  refine ⟨f, continuous_generateFrom_iff.2 ?_, ?_, ?_⟩
  · rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · convert! ((isOpen_subset hU).preimage continuous_snd).inter
        ((isOpen_subset hU).preimage hf) using 1
      exact Set.ext fun z ↦ union_subset_iff
    · convert! ((isOpen_meets hU).preimage continuous_snd).union
        ((isOpen_meets hU).preimage hf) using 1
      ext z
      change ((z.2.val ∪ (F z).val) ∩ U).Nonempty ↔ _
      rw [union_inter_distrib_right, union_nonempty]
      rfl
  · intro K
    apply Subtype.ext
    change K.val ∪ g 1 '' K.val = K.val
    rw [show g 1 = id by exact funext h1, image_id, union_self]
  intro t ht K
  obtain ⟨p, hp⟩ := K.property.2
  have hn : ∃ q ∈ (f (t, K)).val, q ≠ zero := by
    by_cases h : p = zero
    · subst p
      exact ⟨_, .inr ⟨_, hp, rfl⟩, h0 t ht⟩
    exact ⟨p, .inl hp, h⟩
  obtain ⟨q, hq, hq'⟩ := hn
  obtain ⟨i, hi⟩ : ∃ i, q.val i ≠ 0 := by
    by_contra! he
    exact hq' (Subtype.ext (funext he))
  exact ⟨i, (unitInterval.pos_iff_ne_zero.mpr hi).trans_le (le_m hq i)⟩


/-- The identity on the hyperspace of a countable star admits two homotopies ending
at the identity whose images are disjoint at every intermediate time. -/
theorem disjoint_homotopies [Countable ι] [Nonempty ι] :
    ∃ F G : I × VietorisHyperspace (star ι) → VietorisHyperspace (star ι),
      Continuous F ∧ Continuous G ∧ (∀ K, F (1, K) = K ∧ G (1, K) = K) ∧
      ∀ t : I, 0 < (t : ℝ) → (t : ℝ) < 1 → ∀ K L, F (t, K) ≠ G (t, L) := by
  classical
  obtain ⟨r, hr, he⟩ := retract_star (ι := ι)
  obtain ⟨j⟩ := ‹Nonempty ι›
  let H (z : I × star ι) := r fun i ↦ max (z.2.val i) ((pt j (σ z.1)).val i)
  have hc : Continuous H := hr.comp (continuous_pi fun i ↦
    ((continuous_coord i).comp continuous_snd).max ((continuous_coord i).comp
      ((continuous_pt j).comp (continuous_symm.comp continuous_fst))))
  have h1 (p : star ι) : H (1, p) = p := by
    refine (congrArg r (show (fun i ↦ max (p.val i) ((pt j (σ 1)).val i)) = p.val by
      funext i
      rw [unitInterval.symm_one, pt_zero]
      exact max_eq_left (p.val i).property.1)).trans (he p)
  have h0 (t : I) (ht : (t : ℝ) < 1) : H (t, zero) ≠ zero := by
    have h : H (t, zero) = pt j (σ t) := by
      refine (congrArg r (show (fun i ↦ max ((zero : star ι).val i)
        ((pt j (σ t)).val i)) = (pt j (σ t)).val by
        funext i
        exact max_eq_right ((pt j (σ t)).val i).property.1)).trans (he _)
    rw [h, ← pt_zero j]
    intro e
    have hz : 1 - (t : ℝ) = 0 := congrArg Subtype.val (pt_injective j e)
    linarith
  obtain ⟨f, hf, hf1, hf0⟩ := add_copy H hc h1 h0
  refine ⟨fun z ↦ tagged (z.1 * z.1 * z.1) z.1 (f z),
    fun z ↦ tagged (z.1 * z.1) z.1 z.2, continuous_tagged.comp
      ((((continuous_fst.mul continuous_fst).mul continuous_fst).prodMk
        continuous_fst).prodMk hf), continuous_tagged.comp
      (((continuous_fst.mul continuous_fst).prodMk continuous_fst).prodMk continuous_snd),
    fun K ↦ by simp [hf1, tagged_one], ?_⟩
  intro t ht ht' K L
  obtain ⟨i, hi⟩ := hf0 t ht' K
  exact tags_differ ht ht' hi

end Approximation

section AbsoluteRetract

open Metric Hyperspaces

variable {X : Type} [MetricSpace X] [CompactSpace X] [Nonempty X]

private noncomputable def profile (K : VietorisHyperspace X) : C(X, ℝ) :=
  ⟨fun x ↦ infDist x K.val, continuous_infDist_pt _⟩

omit [CompactSpace X] [Nonempty X] in
private lemma continuous_profile :
    Continuous (profile : VietorisHyperspace X → C(X, ℝ)) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous fun z : VietorisHyperspace X × X ↦ infDist z.2 z.1.val
  refine continuous_iff_continuousAt.mpr fun ⟨K, x⟩ ↦ tendsto_order.mpr ⟨?_, ?_⟩
  · intro a ha
    change a < infDist x K.val at ha
    obtain ⟨b, hab, hb⟩ := exists_between ha
    have hx : K.val ⊆ {y | b < dist x y} :=
      fun _ hy ↦ hb.trans_le (infDist_le_dist_of_mem hy)
    filter_upwards [((isOpen_subset (isOpen_lt (continuous_const (y := b))
      ((continuous_const (y := x)).dist continuous_id))).preimage continuous_fst).mem_nhds
        (x := (K, x)) hx, (isOpen_ball (x := x) (ε := b - a) |>.preimage
          continuous_snd).mem_nhds (x := (K, x)) (mem_ball_self (sub_pos.mpr hab))] with z hz hw
    have h : b ≤ infDist x z.1.val :=
      (le_infDist z.1.property.2).mpr fun _ hy ↦ (hz hy).le
    change dist z.2 x < b - a at hw
    change a < infDist z.2 z.1.val
    linarith [infDist_le_infDist_add_dist (x := x) (y := z.2) (s := z.1.val), dist_comm x z.2]
  · intro a ha
    change infDist x K.val < a at ha
    obtain ⟨y, hy, hd⟩ := (infDist_lt_iff K.property.2).mp ha
    obtain ⟨U, V, hu, hv, hx, hy', h⟩ := isOpen_prod_iff.mp
      (isOpen_lt (continuous_fst.dist continuous_snd) continuous_const) x y hd
    filter_upwards [((isOpen_meets hv).prod hu).mem_nhds (x := (K, x))
      (mk_mem_prod ⟨y, hy, hy'⟩ hx)] with z hz
    obtain ⟨p, hp, hp'⟩ := hz.1
    exact (infDist_le_dist_of_mem hp).trans_lt (h (mk_mem_prod hz.2 hp'))

private noncomputable def defect (f : C(X, ℝ)) := infDist f (range profile)

omit [Nonempty X] in
private lemma continuous_defect : Continuous (defect : C(X, ℝ) → ℝ) := continuous_infDist_pt _

private lemma approx_zero (f : C(X, ℝ)) (p : X) :
    ∃ q, f q ≤ defect f ∧ dist p q ≤ f p + defect f := by
  let A : VietorisHyperspace X := ⟨univ, isClosed_univ, univ_nonempty⟩
  obtain ⟨_, ⟨K, rfl⟩, hd⟩ := (isCompact_range (continuous_profile (X := X))).exists_infDist_eq_dist
    (show (range profile).Nonempty from ⟨profile A, A, rfl⟩) f
  obtain ⟨q, hq, he⟩ := K.property.1.isCompact.exists_infDist_eq_dist K.property.2 p
  have h (x : X) : |f x - infDist x K.val| ≤ defect f := by
    rw [defect, hd, ← Real.dist_eq]
    exact ContinuousMap.dist_apply_le_dist (f := f) (g := profile K) x
  have hq' := h q
  rw [infDist_zero_of_mem hq, sub_zero] at hq'
  exact ⟨q, (le_abs_self _).trans hq', he ▸ by linarith [(abs_le.mp (h p)).1]⟩

private lemma admissible_center (f : C(X, ℝ)) {p : X} (hp : f p ≤ 2 * defect f)
    (hd : 0 < defect f) :
    ∃ q, 4 * f q + dist q p < 8 * defect f := by
  obtain ⟨q, hq, he⟩ := approx_zero f p
  exact ⟨q, by linarith [dist_comm q p]⟩

private def admissible (f : C(X, ℝ)) : Set (X × X × I) :=
  {z | 4 * f z.1 + (z.2.2 : ℝ) * dist z.1 z.2.1 ≤ 8 * defect f}

omit [Nonempty X] in
private lemma admissible_closed :
    IsClosed {z : C(X, ℝ) × (X × X × I) | z.2 ∈ admissible z.1} :=
  isClosed_le ((continuous_const.mul (continuous_eval.comp
    (continuous_fst.prodMk continuous_snd.fst))).add
      ((continuous_subtypeVal.comp continuous_snd.snd.snd).mul
        (continuous_snd.fst.dist continuous_snd.snd.fst)))
    (continuous_const.mul (continuous_defect.comp continuous_fst))

private lemma admissible_nonempty (f : C(X, ℝ)) : (admissible f).Nonempty := by
  obtain ⟨p⟩ := ‹Nonempty X›
  obtain ⟨q, hq, -⟩ := approx_zero f p
  refine ⟨(q, q, 0), ?_⟩
  change 4 * f q + ((0 : I) : ℝ) * dist q q ≤ 8 * defect f
  rw [dist_self, mul_zero]
  linarith [show 0 ≤ defect f from infDist_nonneg]

private lemma admissible_at_zero {f : C(X, ℝ)} (hd : defect f = 0) {p q : X} {t : I}
    (ha : (p, q, t) ∈ admissible f) : f p = 0 ∧ (t = 0 ∨ p = q) := by
  change 4 * f p + (t : ℝ) * dist p q ≤ 8 * defect f at ha
  have hn := mul_nonneg t.property.1 (dist_nonneg (x := p) (y := q))
  obtain ⟨y, -, hy⟩ := approx_zero f p
  have hp : f p = 0 := by linarith [dist_nonneg (x := p) (y := y)]
  have he : (t : ℝ) * dist p q = 0 := by linarith
  exact ⟨hp, (mul_eq_zero.mp he).imp (fun h ↦ Subtype.ext h) dist_eq_zero.mp⟩

private lemma strict_witness (S : X × X × I → X) (hc : Continuous S)
    (h0 : ∀ p q, S (p, q, 0) = p) (h1 : ∀ p q, S (p, q, 1) = q)
    (he : ∀ p t, S (p, p, t) = p) (f : C(X, ℝ)) (hd : 0 < defect f)
    {U : Set X} (hu : IsOpen U) (hm : (S '' admissible f ∩ U).Nonempty) :
    ∃ p q : X, ∃ t : I, S (p, q, t) ∈ U ∧
      4 * f p + (t : ℝ) * dist p q < 8 * defect f := by
  obtain ⟨_, ⟨⟨p, q, t⟩, ha, rfl⟩, hm⟩ := hm
  change 4 * f p + (t : ℝ) * dist p q ≤ 8 * defect f at ha
  by_cases hp : p ∈ U
  · obtain ⟨y, hy⟩ := admissible_center f
      (show f p ≤ 2 * defect f by
        linarith [mul_nonneg t.property.1 (dist_nonneg (x := p) (y := q))]) hd
    exact ⟨y, p, 1, by rwa [h1], by simpa using hy⟩
  have ht : t ≠ 0 := fun h ↦ hp (by simpa [h, h0] using hm)
  have hq : p ≠ q := fun h ↦ hp (by simpa [← h, he] using hm)
  have hall : Continuous fun s : I ↦ S (p, q, s) :=
    hc.comp (continuous_const.prodMk (continuous_const.prodMk continuous_id))
  have hcl : t ∈ closure (Iio t) := by
    rw [closure_Iio' (show ∃ s, s < t from ⟨0, unitInterval.pos_iff_ne_zero.mpr ht⟩)]
    exact le_rfl
  obtain ⟨s, hs, hs'⟩ := (_root_.mem_closure_iff.mp hcl) _ (hu.preimage hall) hm
  exact ⟨p, q, s, hs, (add_lt_add_right
    (mul_lt_mul_of_pos_right (show (s : ℝ) < t from hs') (dist_pos.mpr hq)) _).trans_le ha⟩

private lemma hyperspace_retraction (S : X × X × I → X) (hc : Continuous S)
    (h0 : ∀ p q, S (p, q, 0) = p) (h1 : ∀ p q, S (p, q, 1) = q)
    (he : ∀ p t, S (p, p, t) = p) :
    ∃ R : C(X, ℝ) → VietorisHyperspace X, Continuous R ∧ ∀ K, R (profile K) = K := by
  have had (f : C(X, ℝ)) : IsClosed (admissible f) :=
    admissible_closed.preimage (continuous_const.prodMk continuous_id)
  let R (f : C(X, ℝ)) : VietorisHyperspace X :=
    ⟨S '' admissible f, hc.isClosedMap _ (had f), (admissible_nonempty f).image S⟩
  have hi (f : C(X, ℝ)) (hd : defect f = 0) {x} (hx : x ∈ (R f).val) : f x = 0 := by
    obtain ⟨⟨p, q, t⟩, ha, rfl⟩ := hx
    obtain ⟨hp, ht | hq⟩ := admissible_at_zero hd ha
    · rwa [ht, h0]
    · rwa [← hq, he]
  have hm (f : C(X, ℝ)) {p} (h : f p ≤ defect f) : p ∈ (R f).val := by
    refine ⟨(p, p, 0), ?_, h0 _ _⟩
    change 4 * f p + ((0 : I) : ℝ) * dist p p ≤ 8 * defect f
    rw [dist_self, mul_zero]
    linarith [show 0 ≤ defect f from infDist_nonneg]
  refine ⟨R, continuous_generateFrom_iff.mpr ?_, ?_⟩
  · rintro _ (⟨U, hu, rfl⟩ | ⟨U, hu, rfl⟩)
    · let A := {z : C(X, ℝ) × (X × X × I) | z.2 ∈ admissible z.1 ∧ S z.2 ∉ U}
      have hA : IsClosed A := admissible_closed.inter
        (hu.isClosed_compl.preimage (hc.comp continuous_snd))
      convert! (isClosedMap_fst_of_compactSpace A hA).isOpen_compl using 1
      ext f
      change S '' admissible f ⊆ U ↔ _
      rw [image_subset_iff]
      simp [subset_def, A]
    · refine isOpen_iff_forall_mem_open.mpr fun f hf ↦ ?_
      rcases (show 0 ≤ defect f from infDist_nonneg).eq_or_lt with hd | hd
      · obtain ⟨x, hx, hxu⟩ := hf
        obtain ⟨ε, hε, sub⟩ := Metric.isOpen_iff.mp hu x hxu
        have hx' := hi f hd.symm hx
        refine ⟨{g | g x + defect g < ε}, ?_,
          isOpen_lt ((continuous_eval_const x).add continuous_defect) continuous_const,
          show f x + defect f < ε by rwa [hx', ← hd, zero_add]⟩
        intro g hg
        obtain ⟨p, hp, hd'⟩ := approx_zero g x
        exact ⟨_, hm g hp, sub (by rw [mem_ball, dist_comm]; exact hd'.trans_lt hg)⟩
      obtain ⟨p, q, t, ht, hs⟩ := strict_witness S hc h0 h1 he f hd hu hf
      refine ⟨{g | 4 * g p + (t : ℝ) * dist p q < 8 * defect g}, ?_,
        isOpen_lt ((continuous_const.mul (continuous_eval_const p)).add continuous_const)
          (continuous_const.mul continuous_defect), hs⟩
      intro g hg
      exact ⟨_, ⟨(p, q, t), (show 4 * g p + (t : ℝ) * dist p q < 8 * defect g from hg).le, rfl⟩, ht⟩
  intro K
  have hd : defect (profile K) = 0 := infDist_zero_of_mem (mem_range_self K)
  apply Subtype.ext
  ext x
  rw [K.property.1.mem_iff_infDist_zero K.property.2]
  exact ⟨hi _ hd, fun h ↦ hm _ (le_of_eq (h.trans hd.symm))⟩

/-- The full hyperspace of every countable star with a nonempty set of arms
is an absolute extensor for metrizable spaces. -/
theorem extend_hyperspace [Countable ι] [Nonempty ι]
    {P : Type} [TopologicalSpace P] [MetrizableSpace P]
    {A : Type} [TopologicalSpace A] {e : A → P} (he : IsClosedEmbedding e)
    (f : A → VietorisHyperspace (star ι)) (hf : Continuous f) :
    ∃ g : P → VietorisHyperspace (star ι), Continuous g ∧ g ∘ e = f := by
  have : MetrizableSpace (star ι) := (peano_star (ι := ι)).1.2
  let _ := metrizableSpaceMetric (star ι)
  have : Nonempty (star ι) := ⟨zero⟩
  obtain ⟨r, hr, h⟩ := retract_star (ι := ι)
  let S (z : star ι × star ι × I) :=
    r fun i ↦ Icc.convexComb (z.1.val i) (z.2.1.val i) z.2.2
  have hs : Continuous S := hr.comp (continuous_pi fun i ↦
    Icc.continuous_convexComb_prod.comp (((continuous_coord i).comp continuous_fst).prodMk
      (((continuous_coord i).comp continuous_snd.fst).prodMk continuous_snd.snd)))
  obtain ⟨R, hR, hfix⟩ := hyperspace_retraction S hs
    (fun p q ↦ by simp [S, h]) (fun p q ↦ by simp [S, h]) (fun p t ↦ by simp [S, h])
  let F : C(A × star ι, ℝ) := ⟨fun z ↦ profile (f z.1) z.2,
    continuous_eval.comp (((continuous_profile.comp hf).comp continuous_fst).prodMk
      continuous_snd)⟩
  obtain ⟨G, hG⟩ := ContinuousMap.exists_extension' (he.prodMap IsClosedEmbedding.id) F
  refine ⟨R ∘ G.curry, hR.comp G.curry.continuous, ?_⟩
  funext a
  have h' : G.curry (e a) = profile (f a) := by
    ext x
    exact congrFun hG (a, x)
  simp only [Function.comp_apply, h', hfix]

end AbsoluteRetract

section Universality

variable {X T : Type} [TopologicalSpace X] [TopologicalSpace T] [CompactSpace X]
  [T2Space X] [CompactSpace T] [T2Space T] [SecondCountableTopology T]

private lemma before_one {U : Set I} (ho : IsOpen U) (hu : 1 ∈ U) :
    ∃ t ∈ U, 0 < (t : ℝ) ∧ (t : ℝ) < 1 := by
  have hcl : (1 : I) ∈ closure (Iio 1) := by
    rw [closure_Iio' (show (Iio (1 : I)).Nonempty from ⟨0, zero_lt_one⟩)]
    exact le_rfl
  obtain ⟨t, ⟨ht, ht'⟩, h⟩ := (_root_.mem_closure_iff.mp hcl) _
    (ho.inter (isOpen_Ioi (a := (0 : I)))) ⟨hu, zero_lt_one⟩
  exact ⟨t, ht, ht', h⟩

omit [T2Space T] [SecondCountableTopology T] in
private lemma separates_open {A B : Set T} (ha : IsClosed A) (hb : IsClosed B) :
    IsOpen {f : C(T, X) | Disjoint (f '' A) (f '' B)} := by
  refine isOpen_iff_forall_mem_open.mpr fun f hf ↦ ?_
  obtain ⟨U, V, hu, hv, hU, hV, hd⟩ := normal_separation
    (f.continuous.isClosedMap _ ha) (f.continuous.isClosedMap _ hb) hf
  refine ⟨_, ?_, (ContinuousMap.isOpen_setOfPred_mapsTo ha.isCompact hu).inter
    (ContinuousMap.isOpen_setOfPred_mapsTo hb.isCompact hv),
    mapsTo_iff_image_subset.mpr hU, mapsTo_iff_image_subset.mpr hV⟩
  exact fun g hg ↦ hd.mono (mapsTo_iff_image_subset.mp hg.1) (mapsTo_iff_image_subset.mp hg.2)

private lemma dense_embeddings [BaireSpace C(T, X)] (F G : I × X → X)
    (hf : Continuous F) (hg : Continuous G) (h1 : ∀ x, F (1, x) = x ∧ G (1, x) = x)
    (hd : ∀ t : I, 0 < (t : ℝ) → (t : ℝ) < 1 → ∀ x y, F (t, x) ≠ G (t, y)) :
    Dense {f : C(T, X) | IsClosedEmbedding f ∧ Unknot.IsZSet (range f)} := by
  have hF (x) := (h1 x).1
  have hG (x) := (h1 x).2
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis T
  obtain ⟨w, hwc, -, hw⟩ := exists_countable_basis I
  let J := {z : b × b // Disjoint (closure z.1.val) (closure z.2.val)}
  let L := {z : w // (1 : I) ∈ z.val}
  have : Countable b := hbc.to_subtype
  have : Countable w := hwc.to_subtype
  let D : J ⊕ L → Set C(T, X) := Sum.elim
    (fun j ↦ {f | Disjoint (f '' closure j.val.1.val) (f '' closure j.val.2.val)})
    (fun l ↦ {f | ∃ t ∈ l.val.val, ∀ x, G (t, x) ∉ range f})
  have hD (i) : IsOpen (D i) := by
    cases i with
    | inl j => exact separates_open isClosed_closure isClosed_closure
    | inr l =>
      refine isOpen_iff_forall_mem_open.mpr fun f hf ↦ ?_
      obtain ⟨t, ht, ha⟩ := hf
      let g (x : X) := G (t, x)
      have hc : Continuous g := hg.comp (continuous_const.prodMk continuous_id)
      refine ⟨_, ?_, ContinuousMap.isOpen_setOfPred_mapsTo isCompact_univ
        (isCompact_range hc).isClosed.isOpen_compl, ?_⟩
      · exact fun f' h ↦ ⟨t, ht, fun x ⟨p, hp⟩ ↦ h (mem_univ p) ⟨x, hp.symm⟩⟩
      · exact fun p _ ⟨x, hx⟩ ↦ ha x ⟨p, hx.symm⟩
  have hdD (i) : Dense (D i) := by
    refine dense_iff_inter_open.mpr ?_
    rintro U hu ⟨f, hu'⟩
    cases i with
    | inl j =>
      obtain ⟨v, hv0, hv1, hv⟩ := exists_continuous_zero_one_of_isClosed isClosed_closure
        isClosed_closure j.property
      let u : T → I := fun x ↦ ⟨v x, hv x⟩
      have hc : Continuous u := v.continuous.subtype_mk _
      let a (t : I) : C(T, X) :=
        ⟨fun x ↦ G (max t (σ (u x)), F (max t (u x), f x)),
          hg.comp ((continuous_const.max (continuous_symm.comp hc)).prodMk
            (hf.comp ((continuous_const.max hc).prodMk f.continuous)))⟩
      have ha : Continuous a := ContinuousMap.continuous_of_continuous_uncurry _ <|
        hg.comp ((continuous_fst.max ((continuous_symm.comp hc).comp continuous_snd)).prodMk
          (hf.comp ((continuous_fst.max (hc.comp continuous_snd)).prodMk
            (f.continuous.comp continuous_snd))))
      have he : a 1 = f := by
        ext x
        have hmax (t : I) : max 1 t = 1 := max_eq_left t.property.2
        simp [a, hmax, hF, hG]
      obtain ⟨t, ht, ht0, ht1⟩ := before_one (hu.preimage ha) (by rwa [mem_preimage, he])
      refine ⟨a t, ht, disjoint_left.mpr ?_⟩
      rintro _ ⟨p, hp, rfl⟩ ⟨q, hq, heq⟩
      have up : u p = 0 := Subtype.ext (hv0 hp)
      have uq : u q = 1 := Subtype.ext (hv1 hq)
      apply hd t ht0 ht1 (f p) (f q)
      have hmin : (0 : I) ≤ t := t.property.1
      have hmax : t ≤ 1 := t.property.2
      simpa [a, up, uq, max_eq_right hmax, max_eq_left hmin, hF, hG] using heq.symm
    | inr l =>
      let a (t : I) : C(T, X) := ⟨fun x ↦ F (t, f x),
        hf.comp (continuous_const.prodMk f.continuous)⟩
      have ha : Continuous a := ContinuousMap.continuous_of_continuous_uncurry _ <|
        hf.comp (continuous_fst.prodMk (f.continuous.comp continuous_snd))
      have he : a 1 = f := ContinuousMap.ext fun x ↦ hF _
      obtain ⟨t, ⟨ht, ht'⟩, ht0, ht1⟩ := before_one
        ((hu.preimage ha).inter (hw.isOpen l.val.property))
        ⟨by rwa [mem_preimage, he], l.property⟩
      exact ⟨a t, ht, t, ht', fun x ⟨p, hp⟩ ↦ hd t ht0 ht1 _ _ hp⟩
  refine (dense_iInter_of_isOpen hD hdD).mono ?_
  intro f h
  replace h := mem_iInter.mp h
  refine ⟨f.continuous.isClosedEmbedding ?_, (isCompact_range f.continuous).isClosed, ?_⟩
  · intro x y hxy
    by_contra hn
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hn
    obtain ⟨A, ha, hca, hua⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds hx)
    obtain ⟨B, hB, hcb, hvb⟩ := exists_mem_nhds_isClosed_subset (hv.mem_nhds hy)
    obtain ⟨P, hp, hxp, hpa⟩ := hb.mem_nhds_iff.mp ha
    obtain ⟨Q, hq, hyq, hqb⟩ := hb.mem_nhds_iff.mp hB
    have hdis := hd.mono ((closure_minimal hpa hca).trans hua)
      ((closure_minimal hqb hcb).trans hvb)
    have hf : Disjoint (f '' closure P) (f '' closure Q) :=
      h (.inl ⟨(⟨P, hp⟩, ⟨Q, hq⟩), hdis⟩)
    exact disjoint_left.mp hf ⟨x, subset_closure hxp, hxy⟩ ⟨y, subset_closure hyq, rfl⟩
  intro 𝒰 ho hu
  let V : Set (I × X) := {z | ∃ U ∈ 𝒰, z.2 ∈ U ∧ G z ∈ U}
  have hv : IsOpen V := by
    simp only [V, ofPred_exists]
    refine isOpen_iUnion fun U ↦ ?_
    by_cases hU : U ∈ 𝒰
    · simp only [hU, true_and]
      exact ((ho U hU).preimage continuous_snd).inter ((ho U hU).preimage hg)
    · simp [hU]
  have sub : ({1} : Set I) ×ˢ (univ : Set X) ⊆ V := by
    rintro ⟨t, x⟩ ⟨ht, -⟩
    obtain rfl : t = 1 := ht
    obtain ⟨U, hU, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ 𝒰 by simp [hu])
    exact ⟨U, hU, hx, by rwa [hG]⟩
  obtain ⟨N, O, hn, -, hn', ho', hs⟩ := generalized_tube_lemma isCompact_singleton
    isCompact_univ hv sub
  obtain ⟨B, hb, h1b, hbn⟩ := hw.mem_nhds_iff.mp (hn.mem_nhds (hn' rfl))
  obtain ⟨t, ht, ht'⟩ := h (.inr ⟨⟨B, hb⟩, h1b⟩)
  exact ⟨_, hg.comp (continuous_const.prodMk continuous_id), ht',
    fun x ↦ hs (mk_mem_prod (hbn ht) (ho' (mem_univ x)))⟩


/-- Every map of a compact metric space into the full hyperspace of a countable
star can be approximated by embeddings with Z-set image. -/
theorem dense_hyperspace_embeddings [Countable ι] [Nonempty ι]
    (A : Type) [TopologicalSpace A] [CompactSpace A] [MetrizableSpace A] :
    Dense {f : C(A, VietorisHyperspace (star ι)) |
      IsClosedEmbedding f ∧ Unknot.IsZSet (range f)} := by
  let _ := metrizableSpaceMetric A
  have : SecondCountableTopology (VietorisHyperspace (star ι)) := inferInstance
  have : MetrizableSpace (VietorisHyperspace (star ι)) := inferInstance
  let _ := metrizableSpaceMetric (VietorisHyperspace (star ι))
  obtain ⟨F, G, hf, hg, h1, hd⟩ := disjoint_homotopies (ι := ι)
  exact dense_embeddings F G hf hg h1 hd

end Universality

open Hyperspaces

/-- The hyperspace of nonempty closed subsets of the shrinking star is a
Hilbert cube, for finitely or countably many arms. -/
theorem cube_of_star [Countable ι] [Nonempty ι] :
    Nonempty (VietorisHyperspace (star ι) ≃ₜ Cube) := by
  have : MetrizableSpace (VietorisHyperspace (star ι)) := inferInstance
  let _ := metrizableSpaceMetric (VietorisHyperspace (star ι))
  have cs (t : I) : Continuous (scale t : star ι → star ι) :=
    continuous_scale.comp (continuous_const.prodMk continuous_id)
  let a (z : ClosedSets ι × I) : ClosedSets ι :=
    ⟨scale z.2 '' z.1.val, (cs _).isClosedMap _ z.1.property.1, z.1.property.2.image _⟩
  have ca : Continuous a := continuous_image_param (κ := Prod.fst) continuous_fst
    (continuous_scale.comp (continuous_fst.snd.prodMk continuous_snd)) (fun _ ↦ rfl)
  refine recognize_action ?_ (dense_hyperspace_embeddings (ι := ι)) a ca ?_ ?_ ?_
  · intro i hi
    obtain ⟨r, cr, hr⟩ := extend_hyperspace hi id continuous_id
    exact ⟨r, cr, fun y ↦ congrFun hr y⟩
  · intro K
    have h : scale 1 = (id : star ι → star ι) :=
      funext fun p ↦ Subtype.ext (funext fun _ ↦ one_mul _)
    exact Subtype.ext (show scale 1 '' K.val = K.val by rw [h, image_id])
  · intro K L
    have h (F : ClosedSets ι) : scale 0 '' F.val = {zero} := by
      have he : scale 0 = (fun _ : star ι ↦ zero) :=
        funext fun p ↦ Subtype.ext (funext fun _ ↦ zero_mul _)
      rw [he]
      exact F.property.2.image_const _
    exact Subtype.ext ((h K).trans (h L).symm)
  intro K t u
  apply Subtype.ext
  change scale u '' (scale t '' K.val) = scale (t * u) '' K.val
  have he : (fun p : star ι ↦ scale u (scale t p)) = scale (t * u) := by
    funext p
    apply Subtype.ext
    funext j
    exact (mul_left_comm u t (p.val j)).trans (mul_assoc t u _).symm
  rw [image_image, he]

/-- The shrinking countable star and the simple triod have homeomorphic full
hyperspaces. Only the first fan is required to have infinitely many endpoints. -/
theorem disproved : ¬ IllanesSmoothFansInfiniteEndpointsVietorisDetermined := by
  obtain ⟨x⟩ := cube_of_star (ι := ℕ)
  obtain ⟨y⟩ := cube_of_star (ι := Fin 3)
  exact refutation_of_hyperspace_homeomorph ⟨x.trans y.symm⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp4241
