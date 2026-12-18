/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import Mathlib.LinearAlgebra.Countable
public import TopologyByExample.Spaces.BiconnectedGroups.DiscreteMark
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PolishSpacesExamples
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.BiconnectedGroups.Example`

Sparse DAG bundle of 15 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.BiconnectedGroups.Wall
section _Consolidated_001

/-!
# Meeting affine parabolas and projecting their arcs

Translation by a group element and multiplication by a nonzero rational let us transfer the
prescribed generator density to any affine copy of the wall. A projection along a fixed
direction is locally injective on each such wall away from one possible critical value.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Function

namespace TopologyByExample.BiconnectedGroups

/-- Pull the open restrictions back along the inverse of the affine change of coordinates
and apply the density supplied by the original generators. -/
theorem wall_hits (d : ℕ → Coordinate → ℝ × ℝ) (m : Coordinate → ℕ)
    (hw : WallDense parabola d m) (H : Space (ℝ × ℝ)) (hd : ∀ n, d n ∈ H)
    (i : Coordinate) (J : Set Coordinate) (hi : i ∉ J) (hm : ∀ j ∈ J, m i ≤ m j)
    (y : H) (q : ℚ) (hq : q ≠ 0) (U : Set (ℝ × ℝ)) (ho : IsOpen U)
    (hu : ∃ p ∈ U, parabola (q • p + y.val i) = 0)
    (V : Set (J → ℝ × ℝ)) (hv : IsOpen V) (hn : V.Nonempty) :
    ∃ x ∈ H, x i ∈ U ∧ parabola (q • x i + y.val i) = 0 ∧ (fun j : J ↦ x j.val) ∈ V := by
  let g (k : Coordinate) (z : ℝ × ℝ) := q⁻¹ • (z - y.val k)
  have hg (k) : Continuous (g k) := by
    have hc : Continuous (fun z : ℝ × ℝ ↦ z - y.val k) := continuous_id.sub continuous_const
    exact hc.const_smul q⁻¹
  have hinv (k) (p) : g k (q • p + y.val k) = p := by
    simp only [g, add_sub_cancel_right, inv_smul_smul₀ hq]
  let G (w : J → ℝ × ℝ) (j : J) := g j.val (w j)
  have hc : Continuous G := continuous_pi fun j ↦ (hg _).comp (continuous_apply j)
  obtain ⟨p, hp, hp'⟩ := hu
  obtain ⟨w, hwV⟩ := hn
  have he : G (fun j ↦ q • w j + y.val j.val) = w := funext fun j ↦ hinv _ _
  obtain ⟨n, hU, hz, hV⟩ := hw i J hi hm _ (ho.preimage (hg i))
    ⟨q • p + y.val i, by rwa [mem_preimage, hinv], hp'⟩ _ (hv.preimage hc)
    ⟨fun j ↦ q • w j + y.val j.val, by rwa [mem_preimage, he]⟩
  refine ⟨q⁻¹ • (d n - y.val), H.smul_mem _ (H.sub_mem (hd n) y.property), hU, ?_, hV⟩
  change parabola (q • (q⁻¹ • (d n i - y.val i)) + y.val i) = 0
  rwa [smul_inv_smul₀ hq, sub_add_cancel]

/-- The projection onto the first coordinate minus a multiple of the second is locally
injective on the wall, except possibly over one value of the projection. -/
theorem local_inj_wall (q : ℚ) (hq : q ≠ 0) (h : ℝ × ℝ) (s : ℝ) :
    ∃ a : ℝ, ∀ p : ℝ × ℝ, p.1 - s * p.2 ≠ a → ∃ U ∈ 𝓝 p,
      Set.InjOn (fun x : ℝ × ℝ ↦ x.1 - s * x.2) (U ∩ {x | parabola (q • x + h) = 0}) := by
  let f (t : ℝ) := (q : ℝ) * t ^ 2 + 2 * h.1 * t + (h.1 ^ 2 + 1 - h.2) / (q : ℝ)
  let c := (1 - 2 * s * h.1) / (2 * s * (q : ℝ))
  refine ⟨c - s * f c, fun p hp ↦ ?_⟩
  by_cases hw : parabola (q • p + h) = 0
  · have hfg : p.2 = f p.1 := (parabola_eq_zero_iff_graph q hq h p).mp hw
    have hcrit : p.1 ≠ c := fun he ↦ hp (by rw [hfg, he])
    obtain ⟨U, hu, hab⟩ : ∃ U ∈ 𝓝 p, ∀ x ∈ U, ∀ y ∈ U, x.1 + y.1 ≠ 2 * c := by
      rcases lt_or_gt_of_ne hcrit with hlt | hgt
      · refine ⟨{x | x.1 < c}, (isOpen_lt continuous_fst continuous_const).mem_nhds hlt,
          fun x hx y hy ↦ ?_⟩
        exact ne_of_lt (by linarith only [show x.1 < c from hx, show y.1 < c from hy])
      · refine ⟨{x | c < x.1}, (isOpen_lt continuous_const continuous_fst).mem_nhds hgt,
          fun x hx y hy ↦ ?_⟩
        exact ne_of_gt (by linarith only [show c < x.1 from hx, show c < y.1 from hy])
    refine ⟨U, hu, ?_⟩
    rintro x ⟨hx, hxw⟩ y ⟨hy, hyw⟩ he
    have hxg := (parabola_eq_zero_iff_graph q hq h x).mp hxw
    have hyg := (parabola_eq_zero_iff_graph q hq h y).mp hyw
    change x.1 - s * x.2 = y.1 - s * y.2 at he
    rw [hxg, hyg] at he
    have hf : (x.1 - y.1) * (1 - s * ((q : ℝ) * (x.1 + y.1) + 2 * h.1)) = 0 := by
      linarith only [he]
    rcases mul_eq_zero.mp hf with heq | hsum
    · have hxy := sub_eq_zero.mp heq
      exact Prod.ext hxy (by rw [hxg, hyg, hxy])
    · by_cases hs : s = 0
      · simp only [hs, zero_mul, sub_zero, one_ne_zero] at hsum
      have hqr : (q : ℝ) ≠ 0 := by exact_mod_cast hq
      apply (hab x hx y hy).elim
      unfold c
      rw [← mul_div_assoc, eq_div_iff (by positivity : 2 * s * (q : ℝ) ≠ 0)]
      linarith only [hsum]
  · have hc : Continuous (fun x : ℝ × ℝ ↦ parabola (q • x + h)) :=
      continuous_parabola.comp ((continuous_id.const_smul q).add (continuous_const (y := h)))
    exact ⟨_, (isOpen_ne_fun hc continuous_const).mem_nhds hw,
      fun _ hx ↦ (hx.1 hx.2).elim⟩

end TopologyByExample.BiconnectedGroups

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.BiconnectedGroups.TraceWall
section _Consolidated_002

/-!
# Avoiding affine parabolas in the trace

A nonempty open piece of a trace with large projected image cannot lie in an affine copy
of the parabola. On a smaller piece the projection distinguishes points of this wall.
Wall density then gives a group element realizing a point of the trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.BiconnectedGroups

/-- If the trace avoids the subgroup and its projection has interior on every nonempty
open set, then each nonempty open set contains a point off the prescribed wall. -/
theorem trace_wall {M : Type} [TopologicalSpace M] (d : ℕ → Coordinate → ℝ × ℝ)
    (m : Coordinate → ℕ) (hw : WallDense parabola d m) (H : Space (ℝ × ℝ))
    (hd : ∀ n, d n ∈ H) (i : Coordinate) (J : Set Coordinate) (hi : i ∉ J)
    (hm : ∀ j ∈ J, m i ≤ m j) (s : ℝ) (u : M → ℝ × ℝ) (v : M → J → ℝ × ℝ)
    (hu : Continuous u)
    (hbig : ∀ U : Set M, IsOpen U → U.Nonempty →
      (interior ((fun x ↦ ((u x).1 - s * (u x).2, v x)) '' U)).Nonempty)
    (hmiss : ∀ x : M, ∀ y ∈ H, y i = u x → (∀ j : J, y j.val = v x j) → False)
    (y : H) (q : ℚ) (hq : q ≠ 0) (U : Set M) (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ x ∈ U, parabola (q • u x + y.val i) ≠ 0 := by
  by_contra! hall
  let L (p : ℝ × ℝ) := p.1 - s * p.2
  have hL : Continuous L := continuous_fst.sub (continuous_const.mul continuous_snd)
  let g (x : M) := (L (u x), v x)
  obtain ⟨a, ha⟩ := local_inj_wall q hq (y.val i) s
  have hW : (Prod.fst '' interior (g '' U)).Nonempty := (hbig U ho hn).image _
  obtain ⟨_, hta, w, hw', rfl⟩ :=
    (dense_compl_singleton a).exists_mem_open (isOpenMap_fst _ isOpen_interior) hW
  obtain ⟨x, hx, rfl⟩ := interior_subset hw'
  obtain ⟨N, hN, hinj⟩ := ha (u x) hta
  obtain ⟨R, hRN, hR, hxR⟩ := mem_nhds_iff.mp hN
  let U' := U ∩ u ⁻¹' R
  obtain ⟨⟨b, z⟩, hz⟩ := hbig U' (ho.inter (hR.preimage hu)) ⟨x, hx, hxR⟩
  change (b, z) ∈ interior (g '' U') at hz
  obtain ⟨A, B, hA, hbA, hB, hzB, hAB⟩ :=
    mem_nhds_prod_iff'.mp (mem_interior_iff_mem_nhds.mp hz)
  obtain ⟨w, hw', hwz⟩ := interior_subset hz
  have hhit : ∃ p ∈ R ∩ L ⁻¹' A, parabola (q • p + y.val i) = 0 := by
    refine ⟨u w, ⟨hw'.2, ?_⟩, hall w hw'.1⟩
    rwa [mem_preimage, show L (u w) = b from congrArg Prod.fst hwz]
  obtain ⟨r, hr, ⟨hrR, hrA⟩, hrzero, hrB⟩ := wall_hits d m hw H hd i J hi hm y q hq _
    (hR.inter (hA.preimage hL)) hhit _ hB ⟨_, hzB⟩
  obtain ⟨x', hx', he⟩ := hAB (show (L (r i), fun j : J ↦ r j.val) ∈ A ×ˢ B from ⟨hrA, hrB⟩)
  exact hmiss x' r hr (hinj ⟨hRN hrR, hrzero⟩ ⟨hRN hx'.2, hall x' hx'.1⟩
    (congrArg Prod.fst he).symm) (fun j ↦ congrFun (congrArg Prod.snd he).symm j)

end TopologyByExample.BiconnectedGroups

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.BiconnectedGroups.Tight
section _Consolidated_003

/-!
# Uncountable tightness from a family of generators

Each marker is close to zero on a designated finite set of coordinates and lies
above the parabola elsewhere, subject to the sign requests for its stage.
Repeated choices let the markers approach zero on any finite set. A single
coordinate keeps every member of a given countable subfamily above the parabola.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal Filter Metric

namespace TopologyByExample.BiconnectedGroups

open Classical in
/-- Each marker is near zero on the indicated finite set and otherwise lies
above the parabola, except where a sign request takes priority. -/
def tightOpen (a : Finset Coordinate × ℕ × ℝ) (i : Coordinate) : Set (ℝ × ℝ) :=
  if i ∈ a.1 then ball 0 (1 / ((a.2.1 : ℝ) + 1)) else {x | 0 < parabola x}

/-- Marker conditions specify open sets. -/
theorem tightOpen_open (a : Finset Coordinate × ℕ × ℝ) (i : Coordinate) :
    IsOpen (tightOpen a i) := by
  unfold tightOpen
  split
  · exact isOpen_ball
  exact isOpen_lt continuous_const continuous_parabola

/-- Each of the two marker conditions can be satisfied. -/
theorem tightOpen_nonempty (a : Finset Coordinate × ℕ × ℝ) (i : Coordinate) :
    (tightOpen a i).Nonempty := by
  unfold tightOpen
  split
  · exact ⟨0, mem_ball_self (by positivity)⟩
  exact parabola_sign true

variable (G : Space (ℝ × ℝ)) (s : (Finset Coordinate × ℕ × ℝ) ↪ Stage)
    (p : (Finset Coordinate × ℕ × ℝ) → G)
    (h : ∀ a i, wish i (s a) = none → (p a).val i ∈ tightOpen a i)

private theorem free_repetition (F : Finset Coordinate) (n : ℕ) :
    ∃ r : ℝ, ∀ i ∈ F, wish i (s (F, n, r)) = none := by
  let requested (i : Coordinate) : Set Stage := {b | wish i b ≠ none}
  have hc : (⋃ i ∈ F, requested i).Countable :=
    F.finite_toSet.countable.biUnion fun i _ ↦ (finite_wish i).countable
  let f (r : ℝ) := s (F, n, r)
  have hf : Injective f := fun _ _ he ↦ congrArg (fun a ↦ a.2.2) (s.injective he)
  obtain ⟨r, -, hr⟩ := not_subset.mp (show ¬ (univ : Set ℝ) ⊆ f ⁻¹' (⋃ i ∈ F, requested i)
    from fun h' ↦ not_countable_univ ((hc.preimage hf).mono h'))
  refine ⟨r, fun i hi ↦ ?_⟩
  have hn : s (F, n, r) ∉ requested i := fun hm ↦ hr (mem_iUnion₂.mpr ⟨i, hi, hm⟩)
  exact not_not.mp hn

include h in
private theorem zero_mem_closure_markers : (0 : G) ∈ closure (range p) := by
  apply closure_subtype.mpr
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨F, V, hV, hsub⟩ := isOpen_pi_iff.mp ho 0 hu
  have he (i : F) : ∀ᶠ n : ℕ in atTop, ball (0 : ℝ × ℝ) (1 / ((n : ℝ) + 1)) ⊆ V i := by
    obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.mp (hV i i.property).1 0 (hV i i.property).2
    filter_upwards [(tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually
      (gt_mem_nhds hε)] with n hn
    exact (ball_subset_ball (le_of_lt hn)).trans hb
  obtain ⟨n, hn⟩ := (eventually_all.mpr he).exists
  obtain ⟨r, hr⟩ := free_repetition s F n
  refine ⟨(p (F, n, r)).val, hsub ?_, _, mem_range_self _, rfl⟩
  intro i hi
  apply hn ⟨i, hi⟩
  have hm := h (F, n, r) i (hr i hi)
  simpa only [one_div, mem_ball, dist_zero_right, gt_iff_lt, tightOpen, show i ∈ F from hi,
      ↓reduceIte] using hm

include h in
/-- No countable subfamily of the markers can witness their accumulation at zero. -/
theorem marker_not_countablyTight : ¬ CountablyTightSpace G := by
  intro ht
  obtain ⟨C, hC, hc, hz⟩ := ht.out (range p) 0 (zero_mem_closure_markers G s p h)
  have : Countable C := hc.to_subtype
  choose a ha using fun z : C ↦ hC z.property
  have : Uncountable Stage := by
    rw [← aleph0_lt_mk_iff, BernsteinRecursion.cardinal_index]
    exact aleph0_lt_continuum
  obtain ⟨b, -, hb⟩ := not_subset.mp (show ¬ (univ : Set Stage) ⊆ range (s ∘ a)
    from fun h' ↦ not_countable_univ ((countable_range _).mono h'))
  let req : Request := (b, 0, false)
  let idx (r : ℝ) : Coordinate := (∅, req, req, req, req, r)
  have hi : Injective idx := fun _ _ he ↦ congrArg (fun i : Coordinate ↦ i.2.2.2.2.2) he
  let F : Set Coordinate := ⋃ z : C, ((a z).1 : Set Coordinate)
  have hF : F.Countable := countable_iUnion fun z ↦ (a z).1.finite_toSet.countable
  obtain ⟨r, -, hr⟩ := not_subset.mp (show ¬ (univ : Set ℝ) ⊆ idx ⁻¹' F from
    fun h' ↦ not_countable_univ ((hF.preimage hi).mono h'))
  let f (x : G) := parabola (x.val (idx r))
  have hf : Continuous f :=
    continuous_parabola.comp ((continuous_apply (idx r)).comp continuous_subtypeVal)
  have hzero : f 0 < 0 := by norm_num [f, parabola]
  obtain ⟨x, hx, hxC⟩ := mem_closure_iff.mp hz _ (isOpen_lt hf continuous_const) hzero
  let z : C := ⟨x, hxC⟩
  have hn : s (a z) ≠ b := fun he ↦ hb ⟨z, he⟩
  have hn' : idx r ∉ (a z).1 := fun hm ↦ hr (mem_iUnion.mpr ⟨z, hm⟩)
  have hw : wish (idx r) (s (a z)) = none := by simp only [wish, hn, ↓reduceIte, req, idx]
  have hm := h (a z) (idx r) hw
  rw [tightOpen, ite_eq_right hn', ha z] at hm
  exact (show f x < 0 from hx).not_ge (le_of_lt hm)

end TopologyByExample.BiconnectedGroups

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.BiconnectedGroups.Mycielski
section _Consolidated_004

/-!
# Mycielski's theorem for closed nowhere dense relations

A countable family of finite-arity relations on a perfect completely metrizable space
can simultaneously be avoided on distinct tuples from a set of size continuum.
At each level of a binary tree, choose all centres together in a finite product, then
shrink their neighbourhoods so that every choice in them avoids the first finitely
many relations. Completeness gives a point along each branch.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Function Filter Metric

namespace TopologyByExample.BiconnectedGroups

namespace Mycielski

variable {X ι σ : Type} {A : ι → Type}

section Tuples

variable [TopologicalSpace X]

/-- Finite conjunctions of open dense conditions are open dense. -/
private theorem finite_conditions [BaireSpace X] [Finite σ] (P : σ → X → Prop)
    (h : ∀ i, IsOpen {x | P i x} ∧ Dense {x | P i x}) :
    IsOpen {x | ∀ i, P i x} ∧ Dense {x | ∀ i, P i x} := by
  rw [ofPred_forall]
  exact ⟨isOpen_iInter_of_finite fun i ↦ (h i).1,
    dense_iInter_of_isOpen (fun i ↦ (h i).1) fun i ↦ (h i).2⟩

/-- Restricting a tuple to distinct positions pulls dense subsets back to dense subsets. -/
private theorem dense_precomp [Finite σ] {τ : Type} [Finite τ] (e : τ ↪ σ)
    {S : Set (τ → X)} (h : Dense S) : Dense {z : σ → X | z ∘ e ∈ S} := by
  classical
  refine dense_iff_inter_open.mpr ?_
  rintro U ho ⟨x, hx⟩
  obtain ⟨V, hV, hVU⟩ := isOpen_pi_iff'.mp ho x hx
  have hvo : IsOpen (univ.pi fun a ↦ V (e a)) :=
    isOpen_set_pi finite_univ fun a _ ↦ (hV (e a)).1
  obtain ⟨w, hw, hwS⟩ := h.inter_open_nonempty _ hvo ⟨x ∘ e, fun a _ ↦ (hV (e a)).2⟩
  refine ⟨extend e w x, hVU ?_, ?_⟩
  · intro i _
    by_cases hi : ∃ a, e a = i
    · obtain ⟨a, rfl⟩ := hi
      rw [e.injective.extend_apply]
      exact hw a trivial
    rw [extend_apply' _ _ _ hi]
    exact (hV i).2
  change extend e w x ∘ e ∈ S
  rwa [extend_comp e.injective]

/-- In a perfect space one can force two different positions to take different values. -/
private theorem dense_unequal [PerfectSpace X] [Finite σ] (i j : σ) (hij : i ≠ j) :
    Dense {z : σ → X | z i ≠ z j} := by
  classical
  refine dense_iff_inter_open.mpr ?_
  rintro U ho ⟨x, hx⟩
  by_cases he : x i = x j
  · obtain ⟨V, hV, hVU⟩ := isOpen_pi_iff'.mp ho x hx
    obtain ⟨y, hy, hne⟩ := (preperfect_iff_nhds.mp (PerfectSpace.univ_preperfect (α := X)))
      (x i) trivial _ ((hV i).1.mem_nhds (hV i).2)
    refine ⟨update x i y, hVU ?_, ?_⟩
    · intro k _
      by_cases hk : k = i
      · subst k; simpa only [update_self] using hy.1
      simpa only [update_of_ne hk] using (hV k).2
    change update x i y i ≠ update x i y j
    rw [update_self, update_of_ne hij.symm, ← he]
    exact hne
  exact ⟨x, hx, he⟩

variable (R : ∀ i, Set (A i → X))

/-- The assignments of centres separating every pair and avoiding all specified relations. -/
private def Good (z : σ → X) : Prop :=
  Injective z ∧ ∀ i (e : A i ↪ σ), z ∘ e ∉ R i

private theorem good_open_dense [T2Space X] [PerfectSpace X] [Finite ι] [∀ i, Finite (A i)]
    [Finite σ] [BaireSpace (σ → X)] (hc : ∀ i, IsClosed (R i))
    (hn : ∀ i, IsNowhereDense (R i)) :
    IsOpen {z : σ → X | Good R z} ∧ Dense {z : σ → X | Good R z} := by
  have hinj : IsOpen {z : σ → X | Injective z} ∧ Dense {z : σ → X | Injective z} := by
    have he : {z : σ → X | Injective z} =
        {z : σ → X | ∀ i : σ, ∀ j : {j : σ // i ≠ j}, z i ≠ z j} := by
      ext z
      exact ⟨fun h i j ↦ (show Injective z from h).ne j.property,
        fun h i j hij ↦ by_contra fun hne ↦ h i ⟨j, hne⟩ hij⟩
    rw [he]
    refine finite_conditions _ fun i ↦ finite_conditions _ fun j ↦ ?_
    exact ⟨isOpen_ne_fun (continuous_apply i) (continuous_apply j.val),
      dense_unequal _ _ j.property⟩
  have hr : IsOpen {z : σ → X | ∀ i (e : A i ↪ σ), z ∘ e ∉ R i} ∧
      Dense {z : σ → X | ∀ i (e : A i ↪ σ), z ∘ e ∉ R i} := by
    refine finite_conditions _ fun i ↦ finite_conditions _ fun e ↦ ?_
    have h := isClosed_isNowhereDense_iff_compl.mp ⟨hc i, hn i⟩
    exact ⟨h.1.preimage (show Continuous (fun z : σ → X ↦ z ∘ e) from
      continuous_pi fun a ↦ continuous_apply (e a)), dense_precomp e h.2⟩
  exact ⟨hinj.1.inter hr.1, hinj.2.inter_of_isOpen_left hr.2 hinj.1⟩

end Tuples

private abbrev Word (n : ℕ) := Fin n → Bool

private def parent {n : ℕ} (s : Word (n + 1)) : Word n := s ∘ Fin.castSucc

private def initial (a : ℕ → Bool) (n : ℕ) : Word n := fun i ↦ a i

private abbrev Level (X : Type) [TopologicalSpace X] (n : ℕ) :=
  Word n → {U : Set X // IsOpen U ∧ U.Nonempty}

section Construction

variable [MetricSpace X] (R : ∀ i, Set (A i → X)) (c : ι → ℕ)

private def Step (n : ℕ) (p : Level X n) (q : Level X (n + 1)) : Prop :=
  (∀ s, closure (q s).val ⊆ (p (parent s)).val) ∧
  (∀ s, ∀ x ∈ (q s).val, ∀ y ∈ (q s).val, dist x y < 1 / ((n : ℝ) + 1)) ∧
  ∀ z : Word (n + 1) → X, (∀ s, z s ∈ (q s).val) →
    Injective z ∧ ∀ i, c i ≤ n → ∀ e : A i ↪ Word (n + 1), z ∘ e ∉ R i

variable [CompleteSpace X] [PerfectSpace X] [∀ i, Finite (A i)]

private theorem step_exists (hc : ∀ i, IsClosed (R i)) (hn : ∀ i, IsNowhereDense (R i))
    (hi : Injective c) (n : ℕ) (p : Level X n) :
    ∃ q : Level X (n + 1), Step R c n p q := by
  classical
  let I := {i : ι // c i ≤ n}
  have : Finite I := Finite.of_injective (fun i : I ↦ (⟨c i.val, Nat.lt_succ_of_le i.property⟩ :
    Fin (n + 1))) fun _ _ he ↦ Subtype.ext (hi (congrArg Fin.val he))
  let T (i : I) := R i.val
  obtain ⟨ho, hd⟩ := good_open_dense (σ := Word (n + 1)) T (fun i ↦ hc i.val)
    (fun i ↦ hn i.val)
  let P (s : Word (n + 1)) := (p (parent s)).val
  have hpo (s) : IsOpen (P s) := (p (parent s)).property.1
  have hne : (univ.pi P).Nonempty :=
    ⟨fun s ↦ (p (parent s)).property.2.some, fun s _ ↦ (p (parent s)).property.2.some_mem⟩
  obtain ⟨x, hx, hg⟩ := hd.inter_open_nonempty _ (isOpen_set_pi finite_univ fun s _ ↦ hpo s) hne
  obtain ⟨W, hW, hw⟩ := isOpen_pi_iff'.mp ho x hg
  choose r hr hrsub using fun s ↦ Metric.isOpen_iff.mp ((hW s).1.inter (hpo s)) (x s)
    ⟨(hW s).2, hx s trivial⟩
  let δ (s : Word (n + 1)) := min (r s / 2) (1 / ((n : ℝ) + 1) / 2)
  have hδ (s) : 0 < δ s := lt_min (half_pos (hr s)) (by positivity)
  let q : Level X (n + 1) := fun s ↦ ⟨ball (x s) (δ s), isOpen_ball, x s, mem_ball_self (hδ s)⟩
  have hsub (s) : closure (q s).val ⊆ W s ∩ P s := by
    refine closure_ball_subset_closedBall.trans ((closedBall_subset_ball ?_).trans (hrsub s))
    exact (min_le_left _ _).trans_lt (half_lt_self (hr s))
  refine ⟨q, fun s ↦ (hsub s).trans inter_subset_right, ?_, ?_⟩
  · intro s a ha b hb
    have h := dist_triangle a (x s) b
    have h₁ : dist a (x s) < 1 / ((n : ℝ) + 1) / 2 :=
      (mem_ball.mp ha).trans_le (min_le_right _ _)
    have h₂ : dist b (x s) < 1 / ((n : ℝ) + 1) / 2 :=
      (mem_ball.mp hb).trans_le (min_le_right _ _)
    rw [dist_comm b] at h₂
    linarith
  intro z hz
  have hg' : Good T z := hw fun s _ ↦ (hsub s (subset_closure (hz s))).1
  exact ⟨hg'.1, fun i h ↦ hg'.2 ⟨i, h⟩⟩

private theorem levels_exist (hc : ∀ i, IsClosed (R i)) (hn : ∀ i, IsNowhereDense (R i))
    (hi : Injective c) (p : Level X 0) :
    ∃ L : ∀ n, Level X n, L 0 = p ∧ ∀ n, Step R c n (L n) (L (n + 1)) := by
  choose next hnext using step_exists R c hc hn hi
  exact ⟨Nat.rec (motive := Level X) p next, rfl, fun n ↦ hnext n _⟩

omit [PerfectSpace X] [∀ i, Finite (A i)] in
private theorem branch_point (L : ∀ n, Level X n)
    (hs : ∀ n, Step R c n (L n) (L (n + 1))) (a : ℕ → Bool) :
    ∃ x, ∀ n, x ∈ (L n (initial a n)).val := by
  let V (n : ℕ) := (L n (initial a n)).val
  have hsub (n : ℕ) : closure (V (n + 1)) ⊆ V n := (hs n).1 _
  have hv : Antitone V := antitone_nat_of_succ_le fun n ↦ subset_closure.trans (hsub n)
  choose u hu using fun n ↦ (L n (initial a n)).property.2
  have hm (n m : ℕ) (h : n ≤ m) : u m ∈ V n := hv h (hu m)
  have hcu : CauchySeq u := by
    refine Metric.cauchySeq_iff.mpr fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)
      |>.eventually (gt_mem_nhds hε)).exists
    refine ⟨n + 1, fun k hk l hl ↦ ?_⟩
    exact ((hs n).2.1 (initial a (n + 1)) _ (hm _ _ hk) _ (hm _ _ hl)).trans hn
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete hcu
  exact ⟨x, fun n ↦ hsub n (mem_closure_of_tendsto hx (eventually_atTop.mpr ⟨n + 1, hm _⟩))⟩

end Construction

private theorem separated {τ : Type} [Finite τ] {t : τ → ℕ → Bool}
    (ht : Injective t) (k : ℕ) :
    ∃ n ≥ k, Injective (fun a ↦ initial (t a) (n + 1)) := by
  have h (a b : τ) : ∀ᶠ n : ℕ in atTop, initial (t a) (n + 1) = initial (t b) (n + 1) →
      a = b := by
    by_cases he : a = b
    · exact Eventually.of_forall fun _ _ ↦ he
    obtain ⟨m, hm⟩ := Function.ne_iff.mp (ht.ne he)
    filter_upwards [eventually_ge_atTop m] with n hn hab
    exact (hm (congrFun hab ⟨m, Nat.lt_succ_of_le hn⟩)).elim
  have hall := eventually_all.mpr fun a ↦ eventually_all.mpr (h a)
  obtain ⟨n, hn, h'⟩ := ((eventually_ge_atTop k).and hall).exists
  exact ⟨n, hn, fun {a b} ↦ h' a b⟩

variable [TopologicalSpace X] [IsCompletelyMetrizableSpace X] [PerfectSpace X]
    [Countable ι] [∀ i, Finite (A i)]

/-- Mycielski's conclusion in a prescribed nonempty open set. -/
private theorem select {U : Set X} (ho : IsOpen U) (hne : U.Nonempty)
    (R : ∀ i, Set (A i → X)) (hc : ∀ i, IsClosed (R i))
    (hn : ∀ i, IsNowhereDense (R i)) :
    ∃ f : (ℕ → Bool) → X, range f ⊆ U ∧ Injective f ∧
      ∀ i (t : A i → ℕ → Bool), Injective t → f ∘ t ∉ R i := by
  classical
  let := upgradeIsCompletelyMetrizable X
  obtain ⟨c, hi⟩ := Countable.exists_injective_nat ι
  obtain ⟨L, hL, hs⟩ := levels_exist R c hc hn hi (fun _ ↦ ⟨U, ho, hne⟩)
  choose f hf using branch_point R c L hs
  have sample {τ : Type} [Finite τ] (t : τ → ℕ → Bool) (ht : Injective t) (k : ℕ) :
      Injective (f ∘ t) ∧
      ∀ i, c i ≤ k → ∀ e : A i ↪ τ, (f ∘ t) ∘ e ∉ R i := by
    obtain ⟨n, hnk, he⟩ := separated ht k
    let g : τ ↪ Word (n + 1) := ⟨_, he⟩
    let u (s) := (L (n + 1) s).property.2.some
    let z := extend g (f ∘ t) u
    have hz (s) : z s ∈ (L (n + 1) s).val := by
      by_cases h : ∃ a, g a = s
      · obtain ⟨a, rfl⟩ := h
        unfold z
        rw [g.injective.extend_apply]
        exact hf (t a) (n + 1)
      unfold z
      rw [extend_apply' _ _ _ h]
      exact (L (n + 1) s).property.2.some_mem
    obtain ⟨hzi, hzr⟩ := (hs n).2.2 z hz
    rw [← show z ∘ g = f ∘ t from extend_comp g.injective _ _]
    exact ⟨hzi.comp g.injective, fun i hki e ↦ hzr i (hki.trans hnk) (e.trans g)⟩
  refine ⟨f, ?_, ?_, fun i t ht ↦ (sample t ht (c i)).2 i le_rfl (Embedding.refl _)⟩
  · rintro _ ⟨a, rfl⟩
    have h := hf a 0
    rw [hL] at h
    exact h
  intro a b he
  let S : Set (ℕ → Bool) := {a, b}
  have : Finite S := ((finite_singleton b).insert a).to_subtype
  have h := (sample (Subtype.val : S → _) Subtype.val_injective 0).1
  exact congrArg Subtype.val (h (a₁ := ⟨a, by simp [S]⟩) (a₂ := ⟨b, by simp [S]⟩) he)

end Mycielski

variable {X ι : Type} {A : ι → Type}

variable [TopologicalSpace X] [IsCompletelyMetrizableSpace X] [PerfectSpace X]
    [Countable ι] [∀ i, Finite (A i)]

/-- Mycielski's theorem with the independent family inside any nonempty open set. -/
theorem mycielski_in {U : Set X} (ho : IsOpen U) (hne : U.Nonempty)
    (R : ∀ i, Set (A i → X)) (hc : ∀ i, IsClosed (R i))
    (hn : ∀ i, IsNowhereDense (R i)) :
    ∃ f : (ℕ → Bool) → X, range f ⊆ U ∧ Injective f ∧
      ∀ i (t : A i → ℕ → Bool), Injective t → f ∘ t ∉ R i :=
  Mycielski.select ho hne R hc hn

/-- Mycielski's theorem for a countable family of closed nowhere dense relations. -/
theorem mycielski [Nonempty X] (R : ∀ i, Set (A i → X)) (hc : ∀ i, IsClosed (R i))
    (hn : ∀ i, IsNowhereDense (R i)) :
    ∃ f : (ℕ → Bool) → X, Injective f ∧
      ∀ i (t : A i → ℕ → Bool), Injective t → f ∘ t ∉ R i := by
  obtain ⟨f, -, hf⟩ := mycielski_in isOpen_univ univ_nonempty R hc hn
  exact ⟨f, hf⟩

end TopologyByExample.BiconnectedGroups

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.BiconnectedGroups.SparseFamily
section _Consolidated_005

/-!
# Sparse families for plane parabolas

Subtracting a fixed quadratic from the vertical coordinate turns all graphs with
that leading coefficient into lines. Avoid collinear triples for countably many
such changes of coordinates. If a ternary relation has interior, there is an open
set whose image already lies on one line after the change of coordinates. Each
forbidden parabola then meets that image in a finite set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.BiconnectedGroups

namespace Sparse

private def height (q : ℚ) (x : ℝ × ℝ) : ℝ := x.2 - (q : ℝ) * x.1 ^ 2

private def line (q : ℚ) (a b c : ℝ) : Set (ℝ × ℝ) :=
  {x | a * height q x + b * x.1 + c = 0}

/-- No line after the quadratic change of coordinates contains an open rectangle. -/
private theorem line_empty_interior (q : ℚ) (a b c : ℝ) (hab : a ≠ 0 ∨ b ≠ 0) :
    interior (line q a b c) = ∅ := by
  apply eq_empty_of_forall_notMem
  rintro ⟨x, y⟩ h
  obtain ⟨U, V, hu, hv, hx, hy, hsub⟩ := isOpen_prod_iff.mp isOpen_interior x y h
  have he (r s : ℝ) (hr : r ∈ U) (hs : s ∈ V) :
      a * (s - (q : ℝ) * r ^ 2) + b * r + c = 0 :=
    interior_subset (hsub (show (r, s) ∈ U ×ˢ V from ⟨hr, hs⟩))
  obtain ⟨t, ht, hty⟩ := (preperfect_iff_nhds.mp (PerfectSpace.univ_preperfect (α := ℝ)))
    y trivial _ (hv.mem_nhds hy)
  have ha : a = 0 := (mul_eq_zero.mp (show a * (t - y) = 0 by
    linarith only [he x y hx hy, he x t hx ht.1])).resolve_right (sub_ne_zero.mpr hty)
  obtain ⟨r, hr, hrx⟩ := (preperfect_iff_nhds.mp (PerfectSpace.univ_preperfect (α := ℝ)))
    x trivial _ (hu.mem_nhds hx)
  subst a
  exact (mul_ne_zero (hab.resolve_left (not_not.mpr rfl)) (sub_ne_zero.mpr hrx))
    (by linarith only [he r y hr.1 hy, he x y hx hy])

private theorem line_finite (q : ℚ) (a b c : ℝ) (hab : a ≠ 0 ∨ b ≠ 0)
    (p : ℚ) (hp : p ≠ 0) (h : ℝ × ℝ) {w : ℝ × ℝ} (hw : w ∈ line q a b c)
    (hw' : parabola (p • w + h) ≠ 0) :
    {x ∈ line q a b c | parabola (p • x + h) = 0}.Finite := by
  let A := a * ((p : ℝ) - q)
  let B := 2 * a * h.1 + b
  let C := a * ((h.1 ^ 2 + 1 - h.2) / (p : ℝ)) + c
  have hid (x : ℝ × ℝ) (hx : x ∈ line q a b c) :
      A * x.1 ^ 2 + B * x.1 + C =
        a * ((p : ℝ) * x.1 ^ 2 + 2 * h.1 * x.1 + (h.1 ^ 2 + 1 - h.2) / (p : ℝ) - x.2) := by
    change a * (x.2 - (q : ℝ) * x.1 ^ 2) + b * x.1 + c = 0 at hx
    dsimp only [A, B, C]
    linarith only [hx]
  have hABC : A ≠ 0 ∨ B ≠ 0 ∨ C ≠ 0 := by
    by_contra! hz
    obtain ⟨hA, hB, hC⟩ := hz
    have ha : a ≠ 0 := by
      intro ha
      exact (hab.resolve_left (not_not.mpr ha)) (by simpa [B, ha] using hB)
    have he := hid w hw
    rw [hA, hB, hC, zero_mul, zero_mul, add_zero, add_zero] at he
    exact hw' ((parabola_eq_zero_iff_graph p hp h w).mpr
      (sub_eq_zero.mp ((mul_eq_zero.mp he.symm).resolve_left ha)).symm)
  refine Set.Finite.of_injOn (f := Prod.fst) ?_ ?_ (finite_quadratic A B C hABC)
  · rintro x ⟨hx, hx'⟩
    change A * x.1 ^ 2 + B * x.1 + C = 0
    rw [hid x hx, (parabola_eq_zero_iff_graph p hp h x).mp hx', sub_self, mul_zero]
  rintro x ⟨_, hx⟩ y ⟨_, hy⟩ he
  refine Prod.ext he ?_
  rw [(parabola_eq_zero_iff_graph p hp h x).mp hx, (parabola_eq_zero_iff_graph p hp h y).mp hy,
    he]

variable {M : Type} [TopologicalSpace M] {v : M → ℝ × ℝ}

private def collisions (v : M → ℝ × ℝ) : Set (Bool → M) :=
  {t | v (t false) = v (t true)}

private def triples (v : M → ℝ × ℝ) (q : ℚ) : Set (Fin 3 → M) :=
  {t | ((v (t 1)).1 - (v (t 0)).1) * (height q (v (t 2)) - height q (v (t 0))) =
    (height q (v (t 1)) - height q (v (t 0))) * ((v (t 2)).1 - (v (t 0)).1)}

private theorem collisions_closed (hc : Continuous v) : IsClosed (collisions v) :=
  isClosed_eq (hc.comp (continuous_apply false)) (hc.comp (continuous_apply true))

private theorem triples_closed (hc : Continuous v) (q : ℚ) : IsClosed (triples v q) := by
  unfold triples height
  apply isClosed_eq <;> fun_prop

private theorem collisions_thin (hc : Continuous v)
    (hne : ∀ U : Set M, IsOpen U → U.Nonempty → (v '' U).Nontrivial) :
    IsNowhereDense (collisions v) := by
  rw [(collisions_closed hc).isNowhereDense_iff]
  refine eq_empty_of_forall_notMem fun t ht ↦ ?_
  obtain ⟨U, hU, hsub⟩ := isOpen_pi_iff'.mp isOpen_interior t ht
  obtain ⟨_, ⟨x, hx, rfl⟩, hne'⟩ := (hne _ (hU false).1 ⟨_, (hU false).2⟩).exists_ne (v (t true))
  have hm : (fun b : Bool ↦ if b then t true else x) ∈ univ.pi U := by
    rintro (_ | _) _
    · exact hx
    · exact (hU true).2
  exact hne' (interior_subset (hsub hm))

private theorem triples_line (hc : Continuous v)
    (hne : ∀ U : Set M, IsOpen U → U.Nonempty → (v '' U).Nontrivial) {q : ℚ}
    (h : ¬ IsNowhereDense (triples v q)) :
    ∃ (U : Set M) (a b c : ℝ), IsOpen U ∧ U.Nonempty ∧ (a ≠ 0 ∨ b ≠ 0) ∧
      v '' U ⊆ line q a b c := by
  rw [(triples_closed hc q).isNowhereDense_iff] at h
  obtain ⟨t, ht⟩ := ne_empty_iff_nonempty.mp h
  obtain ⟨U, hU, hsub⟩ := isOpen_pi_iff'.mp isOpen_interior t ht
  obtain ⟨_, ⟨x, hx, rfl⟩, hne'⟩ := (hne _ (hU 1).1 ⟨_, (hU 1).2⟩).exists_ne (v (t 0))
  let a := (v x).1 - (v (t 0)).1
  let b := height q (v (t 0)) - height q (v x)
  refine ⟨U 2, a, b, -(a * height q (v (t 0)) + b * (v (t 0)).1),
    (hU 2).1, ⟨_, (hU 2).2⟩, ?_, ?_⟩
  · by_contra! hz
    have he := sub_eq_zero.mp hz.1
    have he' := sub_eq_zero.mp hz.2
    unfold height at he'
    rw [he] at he'
    exact hne' (Prod.ext he (sub_left_inj.mp he').symm)
  rintro _ ⟨y, hy, rfl⟩
  have hm : ![t 0, x, y] ∈ univ.pi U := by
    intro i _
    fin_cases i
    · exact (hU 0).2
    · exact hx
    · exact hy
  have he : a * (height q (v y) - height q (v (t 0))) =
      (height q (v x) - height q (v (t 0))) * ((v y).1 - (v (t 0)).1) :=
    interior_subset (hsub hm)
  change a * height q (v y) + b * (v y).1 + -(a * height q (v (t 0)) + b * (v (t 0)).1) = 0
  dsimp only [Fin.isValue, b]
  linarith only [he]

private theorem finite_of_avoids_triples {S : Type} (w : S → ℝ × ℝ)
    (q : ℚ) (hq : q ≠ 0) (h : ℝ × ℝ)
    (ht : ∀ t : Fin 3 → S, Injective t → t ∉ triples w q) :
    {s | parabola (q • w s + h) = 0}.Finite := by
  by_contra hi
  let e := Set.Infinite.natEmbedding _ hi
  let t (i : Fin 3) : S := (e i.val).val
  have he : Injective t := Subtype.val_injective.comp (e.injective.comp Fin.val_injective)
  have hgraph (i : Fin 3) :
      height q (w (t i)) = 2 * h.1 * (w (t i)).1 + (h.1 ^ 2 + 1 - h.2) / (q : ℝ) := by
    have hz : parabola (q • w (t i) + h) = 0 := (e i.val).property
    rw [height, (parabola_eq_zero_iff_graph q hq h _).mp hz]
    ring
  apply ht t he
  simp only [triples, mem_ofPred_eq, hgraph]
  ring

variable {J : Type} [Countable J] [IsCompletelyMetrizableSpace M] [PerfectSpace M]

private theorem avoid_thin (u : J → M → ℝ × ℝ) (hc : ∀ j, Continuous (u j))
    (hne : ∀ j, ∀ U : Set M, IsOpen U → U.Nonempty → (u j '' U).Nontrivial)
    {U : Set M} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ f : (ℕ → Bool) → M, range f ⊆ U ∧ Injective f ∧ (∀ j, Injective (u j ∘ f)) ∧
      ∀ j q, IsNowhereDense (triples (u j) q) → ∀ t : Fin 3 → ℕ → Bool,
        Injective t → t ∉ triples (u j ∘ f) q := by
  let T := {p : J × ℚ // IsNowhereDense (triples (u p.1) p.2)}
  let A : J ⊕ T → Type := Sum.elim (fun _ ↦ Bool) (fun _ ↦ Fin 3)
  have hA : ∀ i, Finite (A i) := by
    rintro (j | p)
    · exact inferInstanceAs (Finite Bool)
    · exact inferInstanceAs (Finite (Fin 3))
  let R : ∀ i, Set (A i → M) := fun
    | .inl j => collisions (u j)
    | .inr p => triples (u p.val.1) p.val.2
  have hclosed : ∀ i, IsClosed (R i) := by
    rintro (j | p)
    · exact collisions_closed (hc j)
    · exact triples_closed (hc _) _
  have hthin : ∀ i, IsNowhereDense (R i) := by
    rintro (j | p)
    · exact collisions_thin (hc j) (hne j)
    · exact p.property
  obtain ⟨f, hf, hfi, hgood⟩ := mycielski_in (A := A) ho hu R hclosed hthin
  refine ⟨f, hf, hfi, ?_, ?_⟩
  · intro j x y hxy
    by_contra h
    let t (b : Bool) := if b then y else x
    have ht : Injective t := by
      rintro (_ | _) (_ | _) <;> simp [t, h, Ne.symm h]
    exact hgood (.inl j) t ht hxy
  intro j q hq t ht
  exact hgood (.inr ⟨(j, q), hq⟩) t ht

end Sparse

open Sparse

/-- Choose a continuum-sized family on which each forbidden affine parabola in each
coordinate can meet only finitely many members. Only the distinguished coordinate `i`
may have open sets whose images have empty interior. -/
theorem exists_sparse_family {M J : Type} [TopologicalSpace M] [IsCompletelyMetrizableSpace M]
    [PerfectSpace M] [Nonempty M] [Countable J] (i : J) (u : J → M → ℝ × ℝ)
    (D : J → Set (ℚ × (ℝ × ℝ))) (hc : ∀ j, Continuous (u j))
    (hne : ∀ j, ∀ U : Set M, IsOpen U → U.Nonempty → (u j '' U).Nontrivial)
    (hint : ∀ j, j ≠ i → ∀ U : Set M, IsOpen U → U.Nonempty → (interior (u j '' U)).Nonempty)
    (hq : ∀ j, ∀ d ∈ D j, d.1 ≠ 0)
    (havoid : ∀ j, ∀ d ∈ D j, ∀ U : Set M, IsOpen U → U.Nonempty →
      ∃ x ∈ U, parabola (d.1 • u j x + d.2) ≠ 0) :
    ∃ f : (ℕ → Bool) → M, Injective f ∧
      ∀ j, ∀ d ∈ D j, {s | parabola (d.1 • u j (f s) + d.2) = 0}.Finite := by
  have thin (j : J) (hji : j ≠ i) (q : ℚ) : IsNowhereDense (triples (u j) q) := by
    by_contra h
    obtain ⟨U, a, b, c, ho, hu, hab, hs⟩ := triples_line (hc j) (hne j) h
    have hn := (hint j hji U ho hu).mono (interior_mono hs)
    rw [line_empty_interior q a b c hab] at hn
    exact not_nonempty_empty hn
  have aux : ∃ U : Set M, IsOpen U ∧ U.Nonempty ∧
      ((∀ q, IsNowhereDense (triples (u i) q)) ∨
      ∃ (q : ℚ) (a b c : ℝ), (a ≠ 0 ∨ b ≠ 0) ∧ u i '' U ⊆ line q a b c) := by
    by_cases h : ∀ q, IsNowhereDense (triples (u i) q)
    · exact ⟨univ, isOpen_univ, univ_nonempty, Or.inl h⟩
    obtain ⟨q, hq'⟩ := not_forall.mp h
    obtain ⟨U, a, b, c, ho, hu, hab, hs⟩ := triples_line (hc i) (hne i) hq'
    exact ⟨U, ho, hu, Or.inr ⟨q, a, b, c, hab, hs⟩⟩
  obtain ⟨U, ho, hu, hcase⟩ := aux
  obtain ⟨f, hf, hfi, hinj, ht⟩ := avoid_thin u hc hne ho hu
  refine ⟨f, hfi, fun j d hd ↦ ?_⟩
  by_cases h : IsNowhereDense (triples (u j) d.1)
  · exact finite_of_avoids_triples (u j ∘ f) d.1 (hq j d hd) d.2 (ht j d.1 h)
  have he : j = i := by_contra fun hji ↦ h (thin j hji d.1)
  subst j
  rcases hcase with hthin | ⟨q, a, b, c, hab, hs⟩
  · exact (h (hthin d.1)).elim
  obtain ⟨x, hx, hbad⟩ := havoid i d hd U ho hu
  have hfin := line_finite q a b c hab d.1 (hq i d hd) d.2 (hs ⟨x, hx, rfl⟩) hbad
  refine Set.Finite.of_injOn (f := u i ∘ f) ?_ (hinj i).injOn hfin
  exact fun s h ↦ ⟨hs ⟨_, hf (mem_range_self s), rfl⟩, h⟩

end TopologyByExample.BiconnectedGroups

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.BiconnectedGroups.Seed
section _Consolidated_006

/-!
# A countable family with monochromatic dense traces

Give each coordinate countably many independent indices. If one colour
misses a finite pattern, the other colour still realises arbitrary patterns
above the finite set of levels involved. This allows a choice of levels
using natural numbers, independently for each colouring.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BiconnectedGroups

private theorem independent_rows :
    ∃ rows : ℕ → ℕ × Coordinate → ℕ,
      ∀ F : Finset (ℕ × Coordinate), ∀ t : ℕ × Coordinate → ℕ,
      ∃ n, ∀ j ∈ F, rows n j = t j := by
  classical
  have hc : #(ℕ × Coordinate) ≤ #(ℕ → Bool) := by
    rw [mk_prod, lift_id, lift_id, mk_nat, cardinal_coordinate]
    simp only [aleph0_mul_continuum, mk_pi, mk_fintype, Fintype.card_bool, Nat.cast_ofNat,
        prod_const, lift_eq_id, id_eq, mk_eq_aleph0, two_power_aleph0, Std.le_refl]
  obtain ⟨e⟩ := hc
  have : SeparableSpace (ℕ × Coordinate → ℕ) :=
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨rows, hd⟩ := exists_dense_seq (ℕ × Coordinate → ℕ)
  refine ⟨rows, fun F t ↦ ?_⟩
  let U (i : ℕ × Coordinate) : Set ℕ := {t i}
  obtain ⟨n, hn⟩ := hd.exists_mem_open
    (isOpen_set_pi (s := U) F.finite_toSet fun _ _ ↦ isOpen_discrete _)
    ⟨t, fun _ _ ↦ rfl⟩
  exact ⟨n, hn⟩

private theorem colour_tail (rows : ℕ → ℕ × Coordinate → ℕ)
    (hi : ∀ F : Finset (ℕ × Coordinate), ∀ t : ℕ × Coordinate → ℕ,
      ∃ n, ∀ j ∈ F, rows n j = t j)
    (A : Set ℕ) :
    ∃ (m : ℕ) (c : Prop), ∀ F : Finset (ℕ × Coordinate),
      (∀ j ∈ F, m ≤ j.1) → ∀ t : ℕ × Coordinate → ℕ,
      ∃ n, (n ∈ A ↔ c) ∧ ∀ j ∈ F, rows n j = t j := by
  classical
  by_cases h : ∀ F : Finset (ℕ × Coordinate), ∀ t : ℕ × Coordinate → ℕ,
      ∃ n ∈ A, ∀ j ∈ F, rows n j = t j
  · refine ⟨0, True, fun F _ t ↦ ?_⟩
    obtain ⟨n, hn, hn'⟩ := h F t
    exact ⟨n, iff_true_intro hn, hn'⟩
  push Not at h
  obtain ⟨E, s, h⟩ := h
  refine ⟨E.sup Prod.fst + 1, False, fun F hF t ↦ ?_⟩
  obtain ⟨n, hn⟩ := hi (E ∪ F) (fun j ↦ if j ∈ E then s j else t j)
  refine ⟨n, iff_false_intro ?_, ?_⟩
  · intro hA
    obtain ⟨j, hj, hne⟩ := h n hA
    exact hne ((hn j (Finset.mem_union_left _ hj)).trans (ite_eq_left hj))
  · intro j hj
    have hnE : j ∉ E := fun hmem ↦
      (Nat.not_succ_le_self _) ((hF j hj).trans (Finset.le_sup (f := Prod.fst) hmem))
    exact (hn j (Finset.mem_union_right _ hj)).trans (ite_eq_right hnE)

/-- Each colouring constrains one coordinate and leaves the higher levels free. -/
theorem choose_levels :
    ∃ (m : Coordinate → ℕ) (c : Coordinate → Prop) (tag : ℕ → Coordinate → ℕ),
      (∀ F : Finset Coordinate, ∀ t : Coordinate → ℕ, ∃ n, ∀ j ∈ F, tag n j = t j) ∧
      ∀ i, ∀ F : Finset Coordinate, (∀ j ∈ F, m i ≤ m j) → ∀ t : Coordinate → ℕ,
        ∃ n, (n ∈ i.1 ↔ c i) ∧ ∀ j ∈ F, tag n j = t j := by
  classical
  obtain ⟨rows, hr⟩ := independent_rows
  choose m c hs using fun i : Coordinate ↦ colour_tail rows hr i.1
  let g (i : Coordinate) := (m i, i)
  refine ⟨m, c, fun n i ↦ rows n (g i), ?_, ?_⟩
  · intro F t
    obtain ⟨n, hn⟩ := hr (F.image g) (t ∘ Prod.snd)
    exact ⟨n, fun _ hj ↦ hn _ (Finset.mem_image_of_mem g hj)⟩
  · intro i F hF t
    have h : ∀ j ∈ F.image g, m i ≤ j.1 := by
      intro j hj
      obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp hj
      exact hF k hk
    obtain ⟨n, hc, hn⟩ := hs i _ h (t ∘ Prod.snd)
    exact ⟨n, hc, fun _ hj ↦ hn _ (Finset.mem_image_of_mem g hj)⟩

variable {X : Type} [TopologicalSpace X] [AddCommGroup X] [Module ℚ X]

/-- In one coordinate we can prescribe the trace even when lifting generators
to the full product. -/
def SeedLaw (f : X → ℝ) : Prop :=
  ∀ (E : Set ℕ) (U : ℕ → Set X), (∀ n, IsOpen (U n)) →
    (∀ n, ∃ p ∈ U n, n ∈ E → f p = 0) →
    ∃ v : ℕ → X, (∀ n, v n ∈ U n) ∧ (∀ n ∈ E, f (v n) = 0) ∧
      ∀ (x : ℕ → Coordinate → X) (p : (Coordinate → X) →ₗ[ℚ] X),
        (∀ n, p (x n) = v n) → ∀ y ∈ Submodule.span ℚ (range x), f (p y) = 0 →
        ∃ n ∈ E, x n = y

/-- A seed fulfilling all monochromatic trace and density conditions. -/
theorem SeedLaw.exists_dense [SecondCountableTopology X] {f : X → ℝ} (h : SeedLaw f) :
    ∃ (d : ℕ → Coordinate → X) (m : Coordinate → ℕ), DenseRange d ∧
      Trace f d (Submodule.span ℚ (range d)) ∧ WallDense f d m := by
  classical
  obtain ⟨m, c, tag, htag, hcol⟩ := choose_levels
  obtain ⟨B, hc, he, hb⟩ := exists_countable_basis X
  obtain ⟨W, hw, -⟩ := hb.exists_subset_of_mem_open (mem_univ (0 : X)) isOpen_univ
  obtain ⟨b, rfl⟩ := hc.exists_eq_range ⟨W, hw⟩
  have hsmall {x : X} {U : Set X} (hx : x ∈ U) (ho : IsOpen U) :
      ∃ j, x ∈ b j ∧ b j ⊆ U := by
    obtain ⟨_, ⟨j, rfl⟩, hj⟩ := hb.exists_subset_of_mem_open hx ho
    exact ⟨j, hj⟩
  let U (i : Coordinate) (n : ℕ) := b (tag n i)
  let E (i : Coordinate) := {n | (n ∈ i.1 ↔ c i) ∧ ∃ p ∈ U i n, f p = 0}
  have ho (i : Coordinate) (n : ℕ) : IsOpen (U i n) := hb.isOpen (mem_range_self _)
  have hp (i : Coordinate) (n : ℕ) : ∃ p ∈ U i n, n ∈ E i → f p = 0 := by
    by_cases hn : n ∈ E i
    · obtain ⟨p, hu, hz⟩ := hn.2
      exact ⟨p, hu, fun _ ↦ hz⟩
    · have hne : (U i n).Nonempty := ne_empty_iff_nonempty.mp fun h' ↦ he ⟨_, h'⟩
      obtain ⟨p, hu⟩ := hne
      exact ⟨p, hu, fun h' ↦ (hn h').elim⟩
  choose v hv hvz hspan using fun i ↦ h (E i) (U i) (ho i) (hp i)
  let d (n : ℕ) (i : Coordinate) := v i n
  have hd (n : ℕ) (i : Coordinate) {j : ℕ} (hj : tag n i = j) : d n i ∈ b j :=
    hj ▸ (show d n i ∈ b (tag n i) from hv i n)
  refine ⟨d, m, ?_, ?_, ?_⟩
  · rw [DenseRange, dense_iff_inter_open]
    rintro V hV ⟨x, hx⟩
    obtain ⟨F, R, hR, hsub⟩ := isOpen_pi_iff.mp hV x hx
    choose! t ht using fun j hj ↦ hsmall (hR j hj).2 (hR j hj).1
    obtain ⟨n, hn⟩ := htag F t
    exact ⟨d n, hsub fun j hj ↦ (ht j hj).2 (hd _ _ (hn j hj)), mem_range_self _⟩
  · intro i
    refine ⟨c i, fun x hx hx' ↦ ?_⟩
    obtain ⟨n, hn, heq⟩ := hspan i d (LinearMap.proj i) (fun _ ↦ rfl) x hx hx'
    exact ⟨n, heq, hn.1⟩
  · rintro i J hi hJ O hO ⟨p, hp, hp'⟩ V hV ⟨z, hz⟩
    obtain ⟨k, hk, hk'⟩ := hsmall hp hO
    obtain ⟨F, R, hR, hsub⟩ := isOpen_pi_iff.mp hV z hz
    choose! t ht using fun j hj ↦ hsmall (hR j hj).2 (hR j hj).1
    let s (j : Coordinate) := if hj : j ∈ J then t ⟨j, hj⟩ else k
    let A := insert i (F.image Subtype.val)
    have hA : ∀ j ∈ A, m i ≤ m j := by
      intro j hj
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact le_rfl
      obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hj
      exact hJ _ x.prop
    obtain ⟨n, hn, hn'⟩ := hcol i A hA s
    have hni : tag n i = k := by simpa [s, hi] using hn' i (Finset.mem_insert_self _ _)
    have hE : n ∈ E i :=
      ⟨hn, p, show p ∈ b (tag n i) from hni.symm ▸ hk, hp'⟩
    refine ⟨n, hk' (hd n i hni), hvz i n hE, hsub fun j hj ↦ ?_⟩
    refine (ht j hj).2 (hd n j.val ?_)
    simpa [s, j.prop] using
      hn' j.val (Finset.mem_insert_of_mem (Finset.mem_image_of_mem Subtype.val hj))

end TopologyByExample.BiconnectedGroups

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.BiconnectedGroups.ParabolaSeed
section _Consolidated_007

/-!
# Choosing the generators on a single plane coordinate

For a designated generator we choose a point on the separating parabola. For any other
generator we use a horizontal line. Each forbidden translate and rational dilate meets
the chosen graph in finitely many points, except for the identity on the designated
curve. Discarding countably many parameters at each step gives a sequence with the
required trace in its rational span.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample.BiconnectedGroups

private theorem finite_bad_parameters {P : Prop} {e c : ℝ}
    (he : e ≠ 0 → e = 1 ∧ c = 1 ∧ P) {q : ℚ} (hq : q ≠ 0) {h : ℝ × ℝ}
    (hex : ¬(q = 1 ∧ h = 0 ∧ P)) :
    {t : ℝ | parabola (q • (t, e * t ^ 2 + c) + h) = 0}.Finite := by
  let A := e - (q : ℝ)
  let B := -2 * h.1
  let C := c - (h.1 ^ 2 + 1 - h.2) / (q : ℝ)
  have hne : A ≠ 0 ∨ B ≠ 0 ∨ C ≠ 0 := by
    by_contra! hzero
    have heq : e = (q : ℝ) := sub_eq_zero.mp hzero.1
    obtain ⟨he1, hc1, hP⟩ := he (by rw [heq]; exact_mod_cast hq)
    have hq1 : q = 1 := by exact_mod_cast heq.symm.trans he1
    have hx : h.1 = 0 := by simpa [B] using hzero.2.1
    have hy : h.2 = 0 := by simpa [C, hx, hq1, hc1] using hzero.2.2
    exact hex ⟨hq1, Prod.ext hx hy, hP⟩
  refine (finite_quadratic A B C hne).subset ?_
  intro t ht
  have hgraph := (parabola_eq_zero_iff_graph q hq h (t, e * t ^ 2 + c)).mp ht
  change A * t ^ 2 + B * t + C = 0
  dsimp only [A, B, C] at *
  linarith only [hgraph]

private theorem exists_avoiding_countable {V A : Set ℝ} (ho : IsOpen V)
    (hne : V.Nonempty) (hc : A.Countable) : ∃ t ∈ V, t ∉ A := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨a, b, ⟨ha, hb⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ho.mem_nhds hx)
  by_contra! hall
  exact (ha.trans hb).not_ge (Cardinal.Real.Ioo_countable_iff.mp (hc.mono (hs.trans hall)))

/-- The generator is independent of the old span. Any genuinely new combination on the
curve has to be precisely this generator, at a designated index. -/
private def Good (P : Prop) (U : Set (ℝ × ℝ)) (H : Submodule ℚ (ℝ × ℝ)) (x : ℝ × ℝ) : Prop :=
  x ∈ U ∧ (P → parabola x = 0) ∧ x ∉ H ∧
    ∀ q : ℚ, q ≠ 0 → ∀ h ∈ H, parabola (q • x + h) = 0 → q = 1 ∧ h = 0 ∧ P

private theorem choose_point {P : Prop} {U : Set (ℝ × ℝ)} (ho : IsOpen U)
    (hne : ∃ p ∈ U, P → parabola p = 0) (H : Submodule ℚ (ℝ × ℝ)) [Countable H] :
    ∃ x, Good P U H x := by
  classical
  obtain ⟨⟨a, b⟩, hab, hP⟩ := hne
  let e : ℝ := if P then 1 else 0
  let c : ℝ := if P then 1 else b
  let g (t : ℝ) := (t, e * t ^ 2 + c)
  have he : e ≠ 0 → e = 1 ∧ c = 1 ∧ P := by
    by_cases hp : P <;> simp [e, c, hp]
  have hg : Continuous g := continuous_id.prodMk
    ((continuous_const.mul (continuous_id.pow 2)).add continuous_const)
  have hga : g a = (a, b) := by
    by_cases hp : P
    · have hf : b - a ^ 2 - 1 = 0 := hP hp
      simp only [hp, ↓reduceIte, one_mul, Prod.mk.injEq, true_and, g, e, c]
      linarith
    · simp only [hp, ↓reduceIte, zero_mul, zero_add, g, e, c]
  let bad := ⋃ q : ℚ, ⋃ (_ : q ≠ 0), ⋃ h : H, ⋃ (_ : ¬(q = 1 ∧ h.val = 0 ∧ P)),
    {t : ℝ | parabola (q • g t + h.val) = 0}
  have hc : bad.Countable := by
    refine countable_iUnion fun q ↦ countable_iUnion fun hq ↦ countable_iUnion fun h ↦
      countable_iUnion fun hex ↦ ?_
    exact (finite_bad_parameters he hq hex).countable
  have hV : (g ⁻¹' U).Nonempty := ⟨a, by rwa [mem_preimage, hga]⟩
  obtain ⟨t, ht, ht'⟩ := exists_avoiding_countable (ho.preimage hg) hV
    (hc.union (countable_range (fun h : H ↦ h.val.1)))
  refine ⟨g t, ht, ?_, ?_, ?_⟩
  · intro hp
    simpa [g, e, c, hp] using parabola_param t
  · exact fun h ↦ ht' (Or.inr ⟨⟨g t, h⟩, rfl⟩)
  · intro q hq h hh hzero
    by_contra hex
    exact ht' (Or.inl (mem_iUnion₂.mpr ⟨q, hq, mem_iUnion₂.mpr ⟨⟨h, hh⟩, hex, hzero⟩⟩))

private def seedSeq (E : Set ℕ) (U : ℕ → Set (ℝ × ℝ)) (ho : ∀ n, IsOpen (U n))
    (hne : ∀ n, ∃ p ∈ U n, n ∈ E → parabola p = 0) : ℕ → ℝ × ℝ :=
  wellFounded_lt.fix fun n rec ↦
    (choose_point (ho n) (hne n)
      (Submodule.span ℚ (range fun j : Iio n ↦ rec j j.property))).choose

private theorem seedSeq_good (E : Set ℕ) (U : ℕ → Set (ℝ × ℝ)) (ho : ∀ n, IsOpen (U n))
    (hne : ∀ n, ∃ p ∈ U n, n ∈ E → parabola p = 0) (n : ℕ) :
    Good (n ∈ E) (U n) (Submodule.span ℚ (seedSeq E U ho hne '' Iio n))
      (seedSeq E U ho hne n) := by
  conv_rhs => rw [seedSeq, WellFounded.fix_eq]
  rw [image_eq_range]
  exact (choose_point (ho n) (hne n)
    (Submodule.span ℚ (range fun j : Iio n ↦ seedSeq E U ho hne j))).choose_spec

variable {Y : Type*} [AddCommGroup Y] [Module ℚ Y]

private theorem stage {E : Set ℕ} {U : ℕ → Set (ℝ × ℝ)} {d : ℕ → ℝ × ℝ}
    (hg : ∀ n, Good (n ∈ E) (U n) (Submodule.span ℚ (d '' Iio n)) (d n))
    (x : ℕ → Y) (p : Y →ₗ[ℚ] (ℝ × ℝ)) (hx : ∀ n, p (x n) = d n)
    (n : ℕ) {y : Y} (hy : y ∈ Submodule.span ℚ (x '' Iio n)) :
    (p y = 0 → y = 0) ∧ (parabola (p y) = 0 → ∃ m ∈ E, x m = y) := by
  induction n generalizing y with
  | zero =>
    have he : y = 0 := by simpa only [isMin_iff_eq_bot, Nat.bot_eq_zero, IsMin.Iio_eq, image_empty,
        Submodule.span_empty, Submodule.mem_bot] using hy
    subst y
    simp only [map_zero, imp_self, parabola, Prod.snd_zero, Prod.fst_zero, ne_eq,
        OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, sub_self, zero_sub, neg_eq_zero,
        one_ne_zero, IsEmpty.forall_iff, and_self]
  | succ n ih =>
    have he : Iio (n + 1) = insert n (Iio n) := Order.Iio_succ_eq_insert n
    rw [he, image_insert_eq, Submodule.mem_span_insert] at hy
    obtain ⟨q, z, hz, rfl⟩ := hy
    by_cases hq : q = 0
    · subst q
      simpa only [zero_smul, zero_add] using ih hz
    let H := Submodule.span ℚ (d '' Iio n)
    have hpz : p z ∈ H := by
      have hm : MapsTo p (x '' Iio n) (d '' Iio n) := by
        rintro _ ⟨m, hm, rfl⟩
        exact ⟨m, hm, (hx m).symm⟩
      exact hm.submoduleSpan hz
    rw [map_add, map_smul, hx]
    constructor
    · intro h
      have hd : q • d n = -p z := eq_neg_of_add_eq_zero_left h
      exact ((hg n).2.2.1 ((H.smul_mem_iff hq).mp (hd.symm ▸ H.neg_mem hpz))).elim
    · intro h
      obtain ⟨rfl, hp0, hE⟩ := (hg n).2.2.2 q hq (p z) hpz h
      exact ⟨n, hE, by rw [one_smul, (ih hz).1 hp0, add_zero]⟩

private theorem finite_stage (x : ℕ → Y) {y : Y} (hy : y ∈ Submodule.span ℚ (range x)) :
    ∃ n, y ∈ Submodule.span ℚ (x '' Iio n) := by
  induction hy using Submodule.span_induction with
  | mem z hz =>
    obtain ⟨n, rfl⟩ := hz
    exact ⟨n + 1, Submodule.subset_span ⟨n, Nat.lt_succ_self _, rfl⟩⟩
  | zero => exact ⟨0, Submodule.zero_mem _⟩
  | add a b _ _ ha hb =>
    obtain ⟨n, hn⟩ := ha
    obtain ⟨m, hm⟩ := hb
    refine ⟨max n m, Submodule.add_mem _ ?_ ?_⟩
    · exact Submodule.span_mono (image_mono (Iio_subset_Iio (le_max_left n m))) hn
    · exact Submodule.span_mono (image_mono (Iio_subset_Iio (le_max_right n m))) hm
  | smul q z _ h =>
    obtain ⟨n, hn⟩ := h
    exact ⟨n, Submodule.smul_mem _ _ hn⟩

/-- Choose the plane coordinates of countably many generators in prescribed open sets.
For any lifts of those coordinates through a rational linear map, the elements of their
span projecting onto the parabola are precisely the designated generators. -/
theorem parabola_seed (E : Set ℕ) (U : ℕ → Set (ℝ × ℝ)) (ho : ∀ n, IsOpen (U n))
    (hne : ∀ n, ∃ p ∈ U n, n ∈ E → parabola p = 0) :
    ∃ d : ℕ → ℝ × ℝ, (∀ n, d n ∈ U n) ∧ (∀ n ∈ E, parabola (d n) = 0) ∧
    ∀ (x : ℕ → Y) (p : Y →ₗ[ℚ] (ℝ × ℝ)), (∀ n, p (x n) = d n) →
    ∀ y ∈ Submodule.span ℚ (range x), parabola (p y) = 0 → ∃ n ∈ E, x n = y := by
  have hg := seedSeq_good E U ho hne
  refine ⟨seedSeq E U ho hne, fun n ↦ (hg n).1, fun n ↦ (hg n).2.1, ?_⟩
  intro x p hx y hy h
  obtain ⟨n, hn⟩ := finite_stage x hy
  exact (stage hg x p hx n hn).2 h

end TopologyByExample.BiconnectedGroups

end
end _Consolidated_007

-- Source: TopologyByExample.Spaces.BiconnectedGroups.Minimal
section _Consolidated_008

/-!
# A minimal closed subspace projecting onto the second factor

Compactness of the first factor keeps the projection surjective when taking intersections
of decreasing chains of closed sets. On a minimal such set, every nonempty relatively
open set projects onto a set with nonempty interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.BiconnectedGroups

/-- In a closed subset of a product surjecting onto the second factor, compactness of the
first factor gives a closed subspace projecting irreducibly onto the second factor. -/
theorem minimal_closed_projection {A B : Type} [TopologicalSpace A] [CompactSpace A]
    [TopologicalSpace B] (F : Set (A × B)) (hc : IsClosed F)
    (hs : ∀ b, ∃ a, (a, b) ∈ F) :
    ∃ M : Set (A × B), IsClosed M ∧ M ⊆ F ∧ (∀ b, ∃ a, (a, b) ∈ M) ∧
      ∀ U : Set M, IsOpen U → U.Nonempty → (interior ((fun x : M ↦ x.val.2) '' U)).Nonempty := by
  let P := {K : Set (A × B) | IsClosed K ∧ ∀ b, ∃ a, (a, b) ∈ K}
  have bound : ∀ C ⊆ P, IsChain (· ⊆ ·) C → C.Nonempty →
      ∃ K ∈ P, ∀ L ∈ C, K ⊆ L := by
    intro C hC hchain hn
    have : Nonempty C := hn.to_subtype
    refine ⟨⋂₀ C, ⟨isClosed_sInter fun _ h ↦ (hC h).1, ?_⟩, fun _ ↦ sInter_subset_of_mem⟩
    intro b
    let fiber (K : C) := {a : A | (a, b) ∈ K.val}
    have hcl (K : C) : IsClosed (fiber K) :=
      (hC K.property).1.preimage (continuous_id.prodMk continuous_const)
    have hd : Directed (· ⊇ ·) fiber := by
      intro K L
      rcases hchain.total K.property L.property with h | h
      · exact ⟨K, Subset.rfl, fun _ ha ↦ h ha⟩
      · exact ⟨L, fun _ ha ↦ h ha, Subset.rfl⟩
    obtain ⟨a, ha⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      fiber hd (fun K ↦ (hC K.property).2 b) (fun K ↦ (hcl K).isCompact) hcl
    exact ⟨a, fun K hK ↦ mem_iInter.mp ha ⟨K, hK⟩⟩
  obtain ⟨M, hMF, ⟨hM, hm⟩, hmin⟩ := zorn_superset_nonempty P bound F ⟨hc, hs⟩
  refine ⟨M, hM, hMF, hm, ?_⟩
  rintro U hU ⟨x, hx⟩
  let L := Subtype.val '' Uᶜ
  have hL : IsClosed L := hM.isClosedMap_subtypeVal _ hU.isClosed_compl
  have hns : ¬∀ b, ∃ a, (a, b) ∈ L := by
    intro h
    have hsub : L ⊆ M := image_subset_iff.mpr fun y _ ↦ y.property
    obtain ⟨y, hy, he⟩ := hmin ⟨hL, h⟩ hsub x.property
    exact hy (Subtype.val_injective he ▸ hx)
  push Not at hns
  obtain ⟨b, hb⟩ := hns
  have ho := (isClosedMap_snd_of_compactSpace L hL).isOpen_compl
  have hsub : (Prod.snd '' L)ᶜ ⊆ (fun x : M ↦ x.val.2) '' U := by
    intro y hy
    obtain ⟨a, ha⟩ := hm y
    refine ⟨⟨(a, y), ha⟩, ?_, rfl⟩
    by_contra he
    exact hy ⟨(a, y), ⟨⟨_, ha⟩, he, rfl⟩, rfl⟩
  refine ⟨b, interior_maximal hsub ho ?_⟩
  rintro ⟨⟨a, b⟩, ha, rfl⟩
  exact hb a ha

end TopologyByExample.BiconnectedGroups

end
end _Consolidated_008

-- Source: TopologyByExample.Spaces.BiconnectedGroups.Exclusion
section _Consolidated_009

/-!
# Avoiding fewer than continuum many countable sets

The estimate uses a uniform countable bound on the fibres and requires no
regularity hypothesis on the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.BiconnectedGroups

/-- Each of fewer than continuum many forbidden sets costs at most countably
many candidates, so a family of size continuum contains a surviving point. -/
theorem cardinal_exclusion {α β : Type} (bad : β → Set α) (hc : 𝔠 ≤ #α) (hb : #β < 𝔠)
    (hbad : ∀ b, (bad b).Countable) : ∃ x, ∀ b, x ∉ bad b := by
  have hu : #(⋃ b, bad b) < 𝔠 := by
    refine (mk_iUnion_le bad).trans_lt <| mul_lt_of_lt aleph0_lt_continuum.le hb ?_
    refine lt_of_le_of_lt ?_ aleph0_lt_continuum
    exact ciSup_le' fun b ↦ mk_le_aleph0_iff.mpr (hbad b).to_subtype
  by_contra! hn
  rw [eq_univ_of_forall (fun x ↦ mem_iUnion.mpr (hn x)), mk_univ] at hu
  exact hu.not_ge hc

end TopologyByExample.BiconnectedGroups

end
end _Consolidated_009

-- Source: TopologyByExample.Spaces.BiconnectedGroups.Crossing
section _Consolidated_010

/-!
# Parallel segments through a cut in a power of the plane

For each essential coordinate an open family of parallel nonhorizontal segments
passes from one side of the cut to the other in that coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BiconnectedGroups

private theorem tilted (C : Cut Coordinate (ℝ × ℝ)) (i : Coordinate)
    (hi : i ∈ C.essential) :
    ∃ x ∈ C.left, ∃ y ∈ C.right, (x i).2 ≠ (y i).2 ∧ ∀ j, j ≠ i → x j = y j := by
  classical
  obtain ⟨x, hx, y, hy, he⟩ := hi
  by_cases hn : (x i).2 = (y i).2
  · let g (t : ℝ) (j : Coordinate) := if j = i then ((x i).1, t) else x j
    have hgc : Continuous g := by
      apply continuous_pi
      intro j
      by_cases hji : j = i
      · simp only [g, hji, ↓reduceIte]
        exact continuous_const.prodMk continuous_id
      · simp only [hji, ↓reduceIte, continuous_const, g]
    have hg : g (x i).2 = x := by
      ext j <;> by_cases hji : j = i <;> simp [g, hji]
    obtain ⟨a, b, ⟨ha, hb⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp
      (hgc.continuousAt.preimage_mem_nhds (C.left_open.mem_nhds (hg.symm ▸ hx)))
    obtain ⟨c, hc, hc'⟩ := exists_between ha
    exact ⟨g c, hsub ⟨hc, hc'.trans hb⟩, y, hy, by simp [g, ← hn, hc'.ne],
      fun j hj ↦ (show g c j = x j from ite_eq_right hj).trans (he j hj)⟩
  exact ⟨x, hx, y, hy, hn, he⟩

private theorem swap_essential {C : Cut Coordinate (ℝ × ℝ)} :
    C.swap.essential ⊆ C.essential := by
  rintro i ⟨x, hx, y, hy, he⟩
  exact ⟨y, hy, x, hx, fun j hj ↦ (he j hj).symm⟩

/-- An essential plane coordinate admits a family of nonhorizontal segments
crossing the cut, open in the transverse parameter and the other essential coordinates. -/
theorem crossing (C : Cut Coordinate (ℝ × ℝ)) (i : Coordinate) (hi : i ∈ C.essential) :
    ∃ (s a b : ℝ) (V : Set (ℝ × (↥(C.essential \ {i}) → ℝ × ℝ))),
      IsOpen V ∧ V.Nonempty ∧ ∀ z ∈ V, ∃ t ∈ Set.uIcc a b, ∀ x : Coordinate → ℝ × ℝ,
        x i = (z.1 + s * t, t) → (∀ j : ↥(C.essential \ {i}), x j.val = z.2 j) →
        x ∉ C.left ∧ x ∉ C.right := by
  classical
  obtain ⟨x, hx, y, hy, hne, hxy⟩ := tilted C i hi
  let J := C.essential \ {i}
  let a := (x i).2
  let b := (y i).2
  let s := ((x i).1 - (y i).1) / (a - b)
  let k := (x i).1 - s * a
  let z₀ : ℝ × (J → ℝ × ℝ) := (k, fun j ↦ x j)
  let g (v : (ℝ × ℝ) × (J → ℝ × ℝ)) (j : Coordinate) :=
    if j = i then v.1 else if h : j ∈ J then v.2 ⟨j, h⟩ else x j
  have hgc : Continuous g := by
    apply continuous_pi
    intro j
    by_cases hj : j = i
    · simp only [g, hj, ↓reduceIte]
      exact continuous_fst
    by_cases h : j ∈ J
    · simp only [g, hj, h, ↓reduceIte]
      exact (continuous_apply (⟨j, h⟩ : J)).comp continuous_snd
    simp only [hj, ↓reduceIte, h, ↓reduceDIte, continuous_const, g]
  let line (t : ℝ) (z : ℝ × (J → ℝ × ℝ)) := g ((z.1 + s * t, t), z.2)
  have hc (t : ℝ) : Continuous (line t) :=
    hgc.comp (((continuous_fst.add continuous_const).prodMk continuous_const).prodMk
      continuous_snd)
  have hca : line a z₀ = x := by
    ext j <;> by_cases hji : j = i <;> by_cases hj : j ∈ J <;>
      simp [line, z₀, g, hji, hj, k, a]
  have hkb : k + s * b = (y i).1 := by
    have h : s * (a - b) = (x i).1 - (y i).1 :=
      div_mul_cancel₀ _ (sub_ne_zero.mpr hne)
    dsimp only [k]
    rw [mul_sub] at h
    linarith only [h]
  have hcb : line b z₀ = y := by
    funext j
    by_cases hji : j = i
    · simp only [hji, ↓reduceIte, hkb, Prod.mk.eta, line, g, b, z₀]
    by_cases hj : j ∈ J <;> simp [line, z₀, g, hji, hj, hxy j hji]
  refine ⟨s, a, b, line a ⁻¹' C.left ∩ line b ⁻¹' C.right,
    (C.left_open.preimage (hc a)).inter (C.right_open.preimage (hc b)),
    ⟨z₀, show line a z₀ ∈ C.left from hca.symm ▸ hx,
      show line b z₀ ∈ C.right from hcb.symm ▸ hy⟩, ?_⟩
  rintro z ⟨ha, hb⟩
  have hline : Continuous fun t ↦ line t z :=
    hgc.comp (((continuous_const.add (continuous_const.mul continuous_id)).prodMk
      continuous_id).prodMk continuous_const)
  have hex : ∃ t ∈ Set.uIcc a b, line t z ∉ C.left ∧ line t z ∉ C.right := by
    by_contra! hn
    obtain ⟨t, _, h₁, h₂⟩ := isPreconnected_uIcc _
      _ (C.left_open.preimage hline) (C.right_open.preimage hline)
      (fun t ht ↦ or_iff_not_imp_left.mpr (hn t ht))
      ⟨a, left_mem_uIcc, ha⟩ ⟨b, right_mem_uIcc, hb⟩
    exact disjoint_left.mp C.disjoint h₁ h₂
  obtain ⟨t, ht, hl, hr⟩ := hex
  refine ⟨t, ht, fun w hwi hw ↦ ?_⟩
  have he : EqOn w (line t z) C.essential := by
    intro j hj
    by_cases hji : j = i
    · subst j
      simpa [line, g] using hwi
    have hJ : j ∈ J := ⟨hj, hji⟩
    simpa [line, g, hji, hJ] using hw ⟨j, hJ⟩
  exact ⟨fun h ↦ hl (C.left_mem h he), fun h ↦ hr (C.swap.left_mem h (he.mono swap_essential))⟩

end TopologyByExample.BiconnectedGroups

end
end _Consolidated_010

-- Source: TopologyByExample.Spaces.BiconnectedGroups.Boundary
section _Consolidated_011

/-!
# A complete metric parameter space on the boundary of a cut

Sweep a family of segments across the cut, varying the transverse parameter and all
other essential coordinates. Take a closed set of boundary points minimal among those
meeting every segment. The parameter projection of each nonempty open part of this
set has nonempty interior.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BiconnectedGroups

/-- The projection onto the other essential coordinates and a transverse parameter. -/
@[expose] def transverse (C : Cut Coordinate (ℝ × ℝ)) (i : Coordinate) (s : ℝ)
    (x : Coordinate → ℝ × ℝ) : ℝ × (↥(C.essential \ {i}) → ℝ × ℝ) :=
  ((x i).1 - s * (x i).2, fun j ↦ x j.val)

/-- Parameterize a sufficiently large part of the boundary of a cut. -/
theorem boundary_chart (C : Cut Coordinate (ℝ × ℝ)) (i : Coordinate) (hi : i ∈ C.essential)
    (hc : C.essential.Countable) :
    ∃ (M : Type) (_ : TopologicalSpace M) (_ : IsCompletelyMetrizableSpace M)
      (_ : Nonempty M) (s : ℝ) (p : M → Coordinate → ℝ × ℝ),
      Continuous p ∧ (∀ x, p x ∉ C.left ∧ p x ∉ C.right) ∧
        ∀ U : Set M, IsOpen U → U.Nonempty →
          (interior ((transverse C i s ∘ p) '' U)).Nonempty := by
  classical
  obtain ⟨s, a, b, V, ho, hv, hcross⟩ := crossing C i hi
  let J := C.essential \ {i}
  have hJ : Countable J := (hc.mono sdiff_subset).to_subtype
  have hV : IsCompletelyMetrizableSpace V := ho.isGδ.isCompletelyMetrizableSpace
  have : CompactSpace ↥(uIcc a b) := isCompact_iff_compactSpace.mp isCompact_uIcc
  have : IsCompletelyMetrizableSpace ↥(uIcc a b) := isClosed_uIcc.isCompletelyMetrizableSpace
  let Z := ↥(uIcc a b) × V
  let g (z : Z) (j : Coordinate) : ℝ × ℝ :=
    if j = i then (z.2.val.1 + s * z.1.val, z.1.val)
    else if hj : j ∈ J then z.2.val.2 ⟨j,hj⟩ else 0
  have hg : Continuous g := by
    apply continuous_pi
    intro j
    by_cases hj : j = i
    · simp only [g, hj, ↓reduceIte]
      unfold Z
      fun_prop
    by_cases h : j ∈ J
    · simp only [g, hj, h, ↓reduceIte]
      exact (continuous_apply (⟨j,h⟩ : J)).comp
        (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd))
    · simp only [hj, ↓reduceIte, h, ↓reduceDIte, continuous_const, g]
  have gj (z : Z) (j : J) : g z j.val = z.2.val.2 j := by
    have hn : j.val ≠ i := j.prop.2
    simp only [hn, ↓reduceIte, j.prop, ↓reduceDIte, Subtype.coe_eta, g]
  let F := g ⁻¹' (C.left ∪ C.right)ᶜ
  have hf : IsClosed F := (C.left_open.union C.right_open).isClosed_compl.preimage hg
  have hs : ∀ v : V, ∃ t, (t,v) ∈ F := by
    intro v
    obtain ⟨t, ht, ht'⟩ := hcross v v.prop
    let z : Z := (⟨t, ht⟩, v)
    have hh := ht' (g z) (by simp only [↓reduceIte, g, z]) (gj z)
    exact ⟨z.1, fun hz ↦ hz.elim hh.1 hh.2⟩
  obtain ⟨M, hcl, hMF, hsur, hproj⟩ := minimal_closed_projection F hf hs
  obtain ⟨v, hv'⟩ := hv
  obtain ⟨t, ht⟩ := hsur ⟨v,hv'⟩
  refine ⟨M, inferInstance, hcl.isCompletelyMetrizableSpace, ⟨⟨_,ht⟩⟩,
    s, g ∘ Subtype.val, hg.comp continuous_subtypeVal, ?_, ?_⟩
  · intro z
    have hz := hMF z.prop
    exact ⟨fun h ↦ hz (.inl h), fun h ↦ hz (.inr h)⟩
  · intro U hU hn
    have hmap : transverse C i s ∘ g ∘ (Subtype.val : M → Z) =
        Subtype.val ∘ (fun z : M ↦ z.val.2) := by
      funext z
      apply Prod.ext
      · simp only [comp_apply, transverse, ↓reduceIte, add_sub_cancel_right, Subtype.coe_prop,
          ↓reduceDIte, Subtype.coe_eta, g]
      · funext j
        exact gj z.val j
    rw [hmap, image_comp]
    exact ((hproj U hU hn).image _).mono (ho.isOpenMap_subtypeVal.image_interior_subset _)

private theorem nontrivial_open {α : Type} [TopologicalSpace α] [PerfectSpace α]
    {U : Set α} (hU : (interior U).Nonempty) : U.Nontrivial := by
  obtain ⟨x,hx⟩ := hU
  obtain ⟨y, hy, hne⟩ := preperfect_iff_nhds.mp (PerfectSpace.univ_preperfect (α := α))
    x trivial _ (mem_interior_iff_mem_nhds.mp hx)
  exact ⟨y, hy.1, x, interior_subset hx, hne⟩

variable {M : Type} [TopologicalSpace M] {C : Cut Coordinate (ℝ × ℝ)}
    {i : Coordinate} {s : ℝ} {p : M → Coordinate → ℝ × ℝ}

/-- The transverse parameter varies on every nonempty open subset. -/
theorem range_open_off (hb : ∀ U : Set M, IsOpen U → U.Nonempty →
    (interior ((transverse C i s ∘ p) '' U)).Nonempty)
    (j : C.essential) (hn : j.val ≠ i) (U : Set M) (ho : IsOpen U) (hu : U.Nonempty) :
    (interior ((fun z ↦ p z j.val) '' U)).Nonempty := by
  let k : ↥(C.essential \ {i}) := ⟨j.val,j.prop,hn⟩
  have hmap : IsOpenMap (fun z : ℝ × (↥(C.essential \ {i}) → ℝ × ℝ) ↦ z.2 k) :=
    (isOpenMap_eval k).comp isOpenMap_snd
  have h := ((hb U ho hu).image _).mono (hmap.image_interior_subset _)
  rw [← image_comp] at h
  exact h

/-- Every essential coordinate takes at least two values on each nonempty open part. -/
theorem range_nontrivial (hb : ∀ U : Set M, IsOpen U → U.Nonempty →
    (interior ((transverse C i s ∘ p) '' U)).Nonempty)
    (j : C.essential) (U : Set M) (ho : IsOpen U) (hu : U.Nonempty) :
    ((fun z ↦ p z j.val) '' U).Nontrivial := by
  by_cases h : j.val = i
  · have h' := ((hb U ho hu).image _).mono (isOpenMap_fst.image_interior_subset _)
    obtain ⟨_, ⟨_, ⟨x,hx,rfl⟩,rfl⟩, _, ⟨_, ⟨y,hy,rfl⟩,rfl⟩, hne⟩ := nontrivial_open h'
    refine ⟨_, ⟨x,hx,rfl⟩, _, ⟨y,hy,rfl⟩, fun he ↦ hne ?_⟩
    change p x j.val = p y j.val at he
    rw [h] at he
    simp only [comp_apply, transverse, he]
  · exact nontrivial_open (range_open_off hb j h U ho hu)

/-- The variation of an essential coordinate rules out isolated points. -/
theorem perfect_chart (hi : i ∈ C.essential) (hb : ∀ U : Set M, IsOpen U → U.Nonempty →
    (interior ((transverse C i s ∘ p) '' U)).Nonempty) : PerfectSpace M := by
  refine ⟨preperfect_iff_nhds.mpr ?_⟩
  intro x _ V hv
  obtain ⟨U,hUV,ho,hx⟩ := mem_nhds_iff.mp hv
  obtain ⟨_, ⟨y,hy,rfl⟩,hne⟩ :=
    (range_nontrivial hb ⟨i,hi⟩ U ho ⟨x,hx⟩).exists_ne (p x i)
  exact ⟨y, ⟨hUV hy,trivial⟩, fun he ↦ hne (by rw [he])⟩

end TopologyByExample.BiconnectedGroups

end
end _Consolidated_011

-- Source: TopologyByExample.Spaces.BiconnectedGroups.Extension
section _Consolidated_012

/-!
# Extending a subgroup across a cut

Suppose the group misses the boundary. An affine copy of the separating parabola
cannot contain the projection of any open part of the boundary chart. At its distinguished
coordinate this follows from density along the wall. Elsewhere the projection has interior.
We can therefore choose continuum many candidates, each forbidden parabola ruling out
only finitely many. The size of the group leaves a candidate for the next generator.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BiconnectedGroups

private theorem miss_chart {C : Cut Coordinate (ℝ × ℝ)}
    {H : Space (ℝ × ℝ)} (hsep : ∀ x ∈ H, x ∈ C.left ∨ x ∈ C.right)
    {i : Coordinate} {p : Coordinate → ℝ × ℝ} (hp : p ∉ C.left ∧ p ∉ C.right)
    (x : Coordinate → ℝ × ℝ) (hx : x ∈ H) (hxi : x i = p i)
    (he : ∀ j : ↥(C.essential \ {i}), x j.val = p j.val) : False := by
  have ha : EqOn x p C.essential := by
    intro j hj
    by_cases h : j = i
    · subst j; exact hxi
    · exact he ⟨j, hj, h⟩
  rcases hsep x hx with h | h
  · exact hp.1 (C.left_mem h ha)
  · apply hp.2
    apply C.swap.left_mem h
    rintro j ⟨v, hv, w, hw, hvw⟩
    exact ha (show j ∈ C.essential from ⟨w, hw, v, hv, fun k hk ↦ (hvw k hk).symm⟩)

private theorem sparse_choice {J : Type} [Countable J] {M : Type}
    (H : Space (ℝ × ℝ)) (hH : #H < 𝔠) (j : J → Coordinate) (p : M → Coordinate → ℝ × ℝ)
    (f : (ℕ → Bool) → M)
    (hf : ∀ k, ∀ y : H, ∀ q : ℚ, q ≠ 0 →
      {s | parabola (q • p (f s) (j k) + y.val (j k)) = 0}.Finite) :
    ∃ x, ∀ k, Fresh parabola H (j k) (p x (j k)) := by
  let bad (b : J × H × {q : ℚ // q ≠ 0}) :=
    {s | parabola (b.2.2.val • p (f s) (j b.1) + b.2.1.val (j b.1)) = 0}
  have hsmall : #(J × H × {q : ℚ // q ≠ 0}) < 𝔠 := by
    rw [mk_prod, mk_prod, lift_id, lift_id, lift_id, lift_id]
    exact mul_lt_of_lt aleph0_lt_continuum.le (mk_le_aleph0.trans_lt aleph0_lt_continuum)
      (mul_lt_of_lt aleph0_lt_continuum.le hH (mk_le_aleph0.trans_lt aleph0_lt_continuum))
  have hbig : 𝔠 ≤ #(ℕ → Bool) := by
    rw [mk_arrow, lift_id, lift_id, mk_bool, mk_nat]
    exact le_rfl
  obtain ⟨s, hs⟩ := cardinal_exclusion bad hbig hsmall
    fun b ↦ (hf b.1 b.2.1 _ b.2.2.prop).countable
  exact ⟨f s, fun k y hy q hq ↦ hs (k, ⟨y, hy⟩, ⟨q,hq⟩)⟩

/-- A cut missing a small subgroup containing the seed can be met without changing
the prescribed traces on the parabola in any essential coordinate. -/
theorem parabola_cut (d : ℕ → Coordinate → ℝ × ℝ) (m : Coordinate → ℕ)
    (hd : DenseRange d) (hw : WallDense parabola d m) :
    ∀ H : Space (ℝ × ℝ), #H < 𝔠 → (∀ n, d n ∈ H) →
      ∀ C : Cut Coordinate (ℝ × ℝ), (∀ x ∈ H, x ∈ C.left ∨ x ∈ C.right) →
        ∃ x, x ∉ C.left ∧ x ∉ C.right ∧ ∀ i ∈ C.essential, Fresh parabola H i (x i) := by
  intro H hH hseed C hsep
  obtain ⟨i, hi, hmin⟩ := C.minimal m
  have hc := C.essential_countable hd
  have : Countable C.essential := hc.to_subtype
  obtain ⟨M, _, hmet, hm, s, p, hp, hmiss, hb⟩ := boundary_chart C i hi hc
  have : PerfectSpace M := perfect_chart hi hb
  let u (j : C.essential) (x : M) := p x j.val
  let D (j : C.essential) : Set (ℚ × (ℝ × ℝ)) :=
    {b | b.1 ≠ 0 ∧ ∃ y : H, b.2 = y.val j.val}
  have hcont (j : C.essential) : Continuous (u j) := (continuous_apply _).comp hp
  have havoid (j : C.essential) : ∀ b ∈ D j, ∀ U : Set M, IsOpen U → U.Nonempty →
      ∃ x ∈ U, parabola (b.1 • u j x + b.2) ≠ 0 := by
    rintro ⟨q,z⟩ ⟨hq,y,hy⟩ U ho hn
    change z = y.val j.val at hy
    subst z
    by_cases h : j.val = i
    · obtain rfl : j = ⟨i, hi⟩ := Subtype.ext h
      apply trace_wall d m hw H hseed i (C.essential \ {i}) (by simp)
        (fun k hk ↦ hmin k hk.1) s (u ⟨i, hi⟩) (fun x k ↦ p x k.val)
        (hcont _) hb (fun x ↦ miss_chart hsep (hmiss x)) y q hq U ho hn
    · obtain ⟨w, hw', hfree⟩ :=
        parabola_free H hH j.val _ isOpen_interior (range_open_off hb j h U ho hn)
      obtain ⟨x, hx, rfl⟩ := interior_subset hw'
      exact ⟨x, hx, hfree _ y.prop _ hq⟩
  obtain ⟨f, _, hf⟩ := exists_sparse_family ⟨i,hi⟩ u D hcont (range_nontrivial hb)
    (fun j hj ↦ range_open_off hb j (fun he ↦ hj (Subtype.ext he)))
    (fun _ _ h ↦ h.1) havoid
  obtain ⟨x, hx⟩ := sparse_choice H hH (Subtype.val : C.essential → Coordinate) p f
    (fun j y q hq ↦ hf j (q, y.val j.val) ⟨hq, y, rfl⟩)
  exact ⟨p x, (hmiss x).1, (hmiss x).2, fun j hj ↦ hx ⟨j,hj⟩⟩

end TopologyByExample.BiconnectedGroups

end
end _Consolidated_012

-- Source: TopologyByExample.Spaces.BiconnectedGroups.Construction
section _Consolidated_013

/-!
# A biconnected rational subgroup from a dense trace and extension conditions

Every element introduced in the transfinite recursion has a last generator in
an expression for it. Its stage supplies the requested signs, and the avoidance
condition at that stage preserves the trace on every coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BiconnectedGroups

variable {X : Type} [AddCommGroup X] [Module ℚ X]

/-- The span of the seed and the selected generators indexed by a set of stages. -/
def generated (d : ℕ → Coordinate → X) (p : Stage → Coordinate → X) (J : Set Stage) :
    Space X := Submodule.span ℚ (range d ∪ p '' J)

private theorem generated_mono (d : ℕ → Coordinate → X) (p : Stage → Coordinate → X)
    {J K : Set Stage} (h : J ⊆ K) : generated d p J ≤ generated d p K :=
  Submodule.span_mono (union_subset_union_right _ (image_mono h))

private theorem prior_eq (d : ℕ → Coordinate → X) (p : Stage → Coordinate → X)
    (a : Stage) : prior d a (fun b _ ↦ p b) = generated d p (Iio a) := by
  unfold prior generated
  rw [← image_eq_range]

private theorem generated_bound {d : ℕ → Coordinate → X} {p : Stage → Coordinate → X}
    {J : Set Stage} {x : Coordinate → X} (hx : x ∈ generated d p J) :
    x ∈ Submodule.span ℚ (range d) ∨ ∃ a ∈ J, x ∈ generated d p (Iic a) := by
  have hs (a : Stage) : Submodule.span ℚ (range d) ≤ generated d p (Iic a) :=
    Submodule.span_mono subset_union_left
  induction hx using Submodule.span_induction with
  | mem x h =>
    rcases h with h | ⟨a, ha, rfl⟩
    · exact Or.inl (Submodule.subset_span h)
    exact Or.inr ⟨a, ha, Submodule.subset_span (Or.inr ⟨a, by simp, rfl⟩)⟩
  | zero => exact Or.inl (Submodule.zero_mem _)
  | add x y _ _ hx hy =>
    rcases hx with hx | ⟨a, ha, hx⟩ <;> rcases hy with hy | ⟨b, hb, hy⟩
    · exact Or.inl (Submodule.add_mem _ hx hy)
    · exact Or.inr ⟨b, hb, Submodule.add_mem _ (hs b hx) hy⟩
    · exact Or.inr ⟨a, ha, Submodule.add_mem _ hx (hs a hy)⟩
    rcases le_total a b with h | h
    · exact Or.inr ⟨b, hb, Submodule.add_mem _
        (generated_mono _ _ (Iic_subset_Iic.mpr h) hx) hy⟩
    · exact Or.inr ⟨a, ha, Submodule.add_mem _ hx
        (generated_mono _ _ (Iic_subset_Iic.mpr h) hy)⟩
  | smul r x _ hx =>
    rcases hx with hx | ⟨a, ha, hx⟩
    · exact Or.inl (Submodule.smul_mem _ r hx)
    exact Or.inr ⟨a, ha, Submodule.smul_mem _ r hx⟩

private theorem generated_last {d : ℕ → Coordinate → X} {p : Stage → Coordinate → X}
    {x : Coordinate → X} (hx : x ∈ generated d p univ)
    (hn : x ∉ Submodule.span ℚ (range d)) :
    ∃ a, ∃ q : ℚ, q ≠ 0 ∧ ∃ y ∈ generated d p (Iio a), x = q • p a + y := by
  let J := {a | x ∈ generated d p (Iic a)}
  obtain ⟨a', _, ha'⟩ := (generated_bound hx).resolve_left hn
  obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min J ⟨a', ha'⟩
  have hprior : x ∉ generated d p (Iio a) := by
    intro h
    obtain ⟨b, hb, hxb⟩ := (generated_bound h).resolve_left hn
    exact hmin _ hxb hb
  have he : range d ∪ p '' Iic a = insert (p a) (range d ∪ p '' Iio a) := by
    rw [show Iic a = insert a (Iio a) by ext; simp only [mem_Iic, le_iff_eq_or_lt, insert_Iio],
      image_insert_eq, union_insert]
  change x ∈ Submodule.span ℚ (range d ∪ p '' Iic a) at ha
  rw [he, Submodule.mem_span_insert] at ha
  obtain ⟨q, y, hy, heq⟩ := ha
  refine ⟨a, q, ?_, y, hy, heq⟩
  rintro rfl
  exact hprior (by simpa [heq] using (show y ∈ generated d p (Iio a) from hy))

private theorem small_through (d : ℕ → Coordinate → X) (p : Stage → Coordinate → X)
    (a : Stage) : #(generated d p (Iic a)) < 𝔠 := by
  have hc : #(Iic a) < 𝔠 := by
    rw [show Iic a = insert a (Iio a) by ext; simp only [mem_Iic, le_iff_eq_or_lt, insert_Iio]]
    exact mk_insert_le.trans_lt <| add_one_lt_of_lt aleph0_lt_continuum.le
      (BernsteinRecursion.cardinal_initial a)
  let u := Sum.elim d (fun b : Iic a ↦ p b)
  have he : generated d p (Iic a) = LinearMap.range (Finsupp.linearCombination ℚ u) := by
    rw [Finsupp.range_linearCombination, generated, image_eq_range]
    simp only [Submodule.span_union, Sum.elim_range, u]
  rw [he]
  change #(range (Finsupp.linearCombination ℚ u)) < 𝔠
  refine mk_range_le.trans_lt ?_
  rw [mk_finsupp_lift_of_infinite, lift_id, lift_id, mk_sum, lift_id, lift_id]
  exact max_lt (add_lt_of_lt aleph0_lt_continuum.le (by simpa using aleph0_lt_continuum) hc)
    (mk_le_aleph0.trans_lt aleph0_lt_continuum)

variable [TopologicalSpace X] [IsTopologicalAddGroup X] [ContinuousConstSMul ℚ X]
  {f : X → ℝ} {d : ℕ → Coordinate → X}

omit [AddCommGroup X] [Module ℚ X] [IsTopologicalAddGroup X] [ContinuousConstSMul ℚ X] in
private theorem dense_nontrivial (hd : DenseRange d) (hf : Continuous f)
    (hs : ∀ b, ∃ x, Sign b (f x)) : ¬(range d).Subsingleton := by
  have : Nonempty Coordinate := mk_ne_zero_iff.mp (cardinal_coordinate.symm ▸ continuum_pos.ne')
  obtain ⟨i⟩ := this
  have h (b : Bool) : ∃ n, Sign b (f (d n i)) := by
    obtain ⟨z, hz⟩ := hs b
    refine hd.exists_mem_open (s := {x | Sign b (f (x i))}) ?_ ⟨fun _ ↦ z, hz⟩
    cases b
    · exact isOpen_lt (hf.comp (continuous_apply _)) continuous_const
    · exact isOpen_lt continuous_const (hf.comp (continuous_apply _))
  intro hn
  obtain ⟨n, hn'⟩ := h false
  obtain ⟨m, hm⟩ := h true
  rw [hn (mem_range_self n) (mem_range_self m)] at hn'
  exact (show f (d m i) < 0 from hn').not_ge (le_of_lt (show 0 < f (d m i) from hm))

omit [IsTopologicalAddGroup X] [ContinuousConstSMul ℚ X] [AddCommGroup X] [Module ℚ X] in
private theorem cuts_surjection (hd : DenseRange d) (hf : Continuous f)
    (hs : ∀ b, ∃ x, Sign b (f x))
    (hsep : ∀ x y : X, x ≠ y → ∃ g : X → ℝ, Continuous g ∧ g x ≠ g y) :
    ∃ F : Stage → Cut Coordinate X, Surjective F := by
  classical
  have hne : Nonempty (Cut Coordinate X) := by
    by_contra hn
    have hp := preconnected_of_cuts (G := range d) hd
      (fun C ↦ (hn ⟨C⟩).elim)
    have hle := continuum_le_of_connected hsep hp (dense_nontrivial hd hf hs)
    exact aleph0_lt_continuum.not_ge (hle.trans <| mk_range_le.trans_eq mk_nat)
  have hc : #(Cut Coordinate X) ≤ #Stage :=
    (Cut.cardinal_bound hd).trans_eq BernsteinRecursion.cardinal_index.symm
  obtain ⟨e⟩ := hc
  exact ⟨invFun e, invFun_surjective e.injective⟩

variable {A : Type}

private structure Step (f : X → ℝ) (U : A → Coordinate → Set X)
    (T : Cut Coordinate X ⊕ A) (a : Stage) (H : Space X) (x : Coordinate → X) : Prop where
  fresh : ∀ i, Fresh f H i (x i)
  signs : ∀ y ∈ H, ∀ q : ℚ, q ≠ 0 → ∃ r, Honours f (q • x + y) a r
  cut : ∀ C, T = Sum.inl C →
    (∃ z ∈ H, z ∉ C.left ∧ z ∉ C.right) ∨ (x ∉ C.left ∧ x ∉ C.right)
  free : ∀ b, T = Sum.inr b → ∀ i, wish i a = none → x i ∈ U b i

private theorem step_exists (h : Supply f d) (hd : DenseRange d)
    (hf : Continuous f) (hs : ∀ b, ∃ x, Sign b (f x)) (C₀ : Cut Coordinate X)
    (U : A → Coordinate → Set X) (ho : ∀ t i, IsOpen (U t i)) (hn : ∀ t i, (U t i).Nonempty)
    (T : Cut Coordinate X ⊕ A) (a : Stage) (H : Space X) (hH : #H < 𝔠) (hdH : ∀ n, d n ∈ H) :
    ∃ x, Step f U T a H x := by
  classical
  cases T with
  | inl C =>
    obtain ⟨x, hx, hhon, hcut⟩ := h.extend hd hf hs H hH hdH a C
    exact ⟨x, hx, hhon, fun _ he ↦ (Sum.inl.inj he) ▸ hcut, fun _ he ↦ nomatch he⟩
  | inr b =>
    obtain ⟨x, hx, hhon, -⟩ := h.extend hd hf hs H hH hdH a C₀
    choose y hy hyf using fun i ↦ h.free H hH i _ (ho b i) (hn b i)
    let z (i : Coordinate) := if wish i a = none then y i else x i
    refine ⟨z, ?_, ?_, (fun _ he ↦ nomatch he), ?_⟩
    · intro i
      unfold z
      split
      · exact hyf i
      exact hx i
    · intro u hu q hq
      obtain ⟨r, E, he, hsign⟩ := hhon u hu q hq
      refine ⟨r, E, he, fun i hi c hc ↦ ?_⟩
      simpa [z, hc] using hsign i hi c hc
    · intro b' he i hi
      obtain rfl := Sum.inr.inj he
      simpa [z, hi] using hy i

private theorem stage_points (h : Supply f d) (hd : DenseRange d)
    (hf : Continuous f) (hs : ∀ b, ∃ x, Sign b (f x)) (C₀ : Cut Coordinate X)
    (U : A → Coordinate → Set X) (ho : ∀ t i, IsOpen (U t i)) (hn : ∀ t i, (U t i).Nonempty)
    (T : Stage → Cut Coordinate X ⊕ A) :
    ∃ p : Stage → Coordinate → X, ∀ a, Step f U (T a) a (generated d p (Iio a)) (p a) := by
  let next (a : Stage) (old : ∀ b, b < a → Coordinate → X) :=
    step_exists h hd hf hs C₀ U ho hn (T a) a (prior d a old) (prior_small d a old)
      (fun n ↦ Submodule.subset_span (Or.inl (mem_range_self n)))
  let p : Stage → Coordinate → X :=
    wellFounded_lt.fix (C := fun _ : Stage ↦ Coordinate → X) fun a old ↦ (next a old).choose
  refine ⟨p, fun a ↦ ?_⟩
  have hh := (next a (fun b _ ↦ p b)).choose_spec
  have he : p a = (next a (fun b _ ↦ p b)).choose := by
    unfold p
    rw [WellFounded.fix_eq]
  rw [← he, prior_eq] at hh
  exact hh

/-- The geometric extension hypotheses and a seed with the trace property yield
a dense biconnected subgroup of size continuum. Additional stages can prescribe
open constraints wherever no sign request is made. -/
theorem Supply.exists_group (h : Supply f d) (hd : DenseRange d)
    (hf : Continuous f) (hs : ∀ b, ∃ x, Sign b (f x))
    (hsep : ∀ x y : X, x ≠ y → ∃ g : X → ℝ, Continuous g ∧ g x ≠ g y)
    (ht : Trace f d (Submodule.span ℚ (range d))) (hA : #A ≤ 𝔠)
    (U : A → Coordinate → Set X) (ho : ∀ t i, IsOpen (U t i)) (hn : ∀ t i, (U t i).Nonempty) :
    ∃ G : Space X, BiconnectedSpace G ∧ #G = 𝔠 ∧ range d ⊆ (G : Set (Coordinate → X)) ∧
      Trace f d G ∧ (∀ x : G, x.val ∈ Submodule.span ℚ (range d) ∨ ∃ a r, Honours f x.val a r) ∧
      ∃ (s : A ↪ Stage) (v : A → G), (∀ b, ∃ r, Honours f (v b).val (s b) r) ∧
        ∀ b i, wish i (s b) = none → (v b).val i ∈ U b i := by
  classical
  obtain ⟨C, -⟩ := cuts_surjection hd hf hs hsep
  obtain ⟨a₀⟩ := exists_stage
  have : Nonempty (Cut Coordinate X ⊕ A) := ⟨Sum.inl (C a₀)⟩
  have htcard : #(Cut Coordinate X ⊕ A) ≤ #Stage := by
    rw [mk_sum, lift_id, lift_id, BernsteinRecursion.cardinal_index]
    exact (add_le_add (Cut.cardinal_bound hd) hA).trans_eq continuum_add_self
  obtain ⟨e⟩ := htcard
  obtain ⟨p, hp⟩ := stage_points h hd hf hs (C a₀) U ho hn (invFun e)
  let G := generated d p univ
  have hseed : range d ⊆ (G : Set (Coordinate → X)) :=
    fun _ hmem ↦ Submodule.subset_span (Or.inl hmem)
  have hpre : IsPreconnected (G : Set (Coordinate → X)) := by
    apply preconnected_of_cuts ((show Dense (range d) from hd).mono hseed)
    intro D
    let a := e (Sum.inl D)
    rcases (hp a).cut D (leftInverse_invFun e.injective _) with ⟨z, hz, hzl, hzr⟩ | ⟨hl, hr⟩
    · exact ⟨z, generated_mono d p (subset_univ _) hz, hzl, hzr⟩
    · exact ⟨p a, Submodule.subset_span (Or.inr ⟨a, trivial, rfl⟩), hl, hr⟩
  have htrace : Trace f d G := by
    intro i
    obtain ⟨P, hP⟩ := ht i
    refine ⟨P, fun x hx hx' ↦ ?_⟩
    by_cases hseed' : x ∈ Submodule.span ℚ (range d)
    · exact hP x hseed' hx'
    obtain ⟨a, q, hq, y, hy, rfl⟩ := generated_last hx hseed'
    exact ((hp a).fresh i _ hy q hq hx').elim
  have hr : Rich f G := by
    intro a
    refine ⟨generated d p (Iic a), small_through _ _ _, fun x hx hx' ↦ ?_⟩
    have hn : x ∉ Submodule.span ℚ (range d) :=
      fun he ↦ hx' (Submodule.span_mono subset_union_left he)
    obtain ⟨b, q, hq, y, hy, rfl⟩ := generated_last hx hn
    refine ⟨b, ?_, (hp b).signs y hy q hq⟩
    by_contra! hba
    apply hx'
    refine Submodule.add_mem _ (Submodule.smul_mem _ _
      (Submodule.subset_span (Or.inr ⟨b, hba, rfl⟩))) ?_
    exact generated_mono d p (Iio_subset_Iic_self.trans (Iic_subset_Iic.mpr hba)) hy
  have hle : #G ≤ 𝔠 := by
    let u := Sum.elim d p
    have he : G = LinearMap.range (Finsupp.linearCombination ℚ u) := by
      rw [Finsupp.range_linearCombination]
      simp only [generated, image_univ, Submodule.span_union, Sum.elim_range, G, u]
    rw [he]
    change #(range (Finsupp.linearCombination ℚ u)) ≤ 𝔠
    refine mk_range_le.trans ?_
    rw [mk_finsupp_lift_of_infinite, lift_id, lift_id, mk_sum, lift_id, lift_id,
      BernsteinRecursion.cardinal_index, mk_nat]
    exact max_le ((add_le_add_left aleph0_lt_continuum.le _).trans_eq continuum_add_self)
      (mk_le_aleph0.trans aleph0_lt_continuum.le)
  refine ⟨G, biconnected_of_trace hf hsep htrace hr hpre, le_antisymm hle ?_, hseed, htrace, ?_, ?_⟩
  · exact continuum_le_of_connected hsep hpre (by
      intro ht'
      exact dense_nontrivial hd hf hs fun _ hx _ hy ↦ ht' (hseed hx) (hseed hy))
  · intro x
    refine or_iff_not_imp_left.mpr fun hx ↦ ?_
    obtain ⟨a, q, hq, y, hy, he⟩ := generated_last (show x.val ∈ generated d p univ from x.prop) hx
    rw [he]
    exact ⟨a, (hp a).signs y hy q hq⟩
  · let s : A ↪ Stage := ⟨fun b ↦ e (Sum.inr b), fun _ _ he ↦ Sum.inr.inj (e.injective he)⟩
    let v (b : A) : G := ⟨p (s b), Submodule.subset_span (Or.inr ⟨_, trivial, rfl⟩)⟩
    refine ⟨s, v, ?_, fun b ↦ (hp (s b)).free b (leftInverse_invFun e.injective _)⟩
    intro b
    simpa only [one_smul, add_zero] using (hp (s b)).signs 0 (Submodule.zero_mem _) 1 one_ne_zero

end TopologyByExample.BiconnectedGroups

end
end _Consolidated_013

-- Source: TopologyByExample.Spaces.BiconnectedGroups.DenseSubgroup
section _Consolidated_014

/-!
# Dense rational subgroups of an uncountable product of planes

The rational multiples of a nonzero point give a nontrivial convergent
sequence. An unbounded projection witnesses failure of pseudocompactness,
and countably many neighbourhoods can constrain only countably many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BiconnectedGroups

open Filter

/-- A seed in the plane product. -/
theorem parabola_seed_exists :
    ∃ (d : ℕ → Coordinate → ℝ × ℝ) (m : Coordinate → ℕ), DenseRange d ∧
      Trace parabola d (Submodule.span ℚ (range d)) ∧ WallDense parabola d m := by
  have h : SeedLaw parabola := fun E U ho hne ↦
    parabola_seed (Y := Coordinate → ℝ × ℝ) E U ho hne
  exact h.exists_dense

/-- Real coordinates separate points of the plane. -/
theorem plane_separates (x y : ℝ × ℝ) (hne : x ≠ y) :
    ∃ g : ℝ × ℝ → ℝ, Continuous g ∧ g x ≠ g y := by
  by_cases h : x.1 = y.1
  · exact ⟨Prod.snd, continuous_snd, fun e ↦ hne (Prod.ext h e)⟩
  exact ⟨Prod.fst, continuous_fst, h⟩

variable (G : Space (ℝ × ℝ))

/-- The seed remains dense in the subgroup. -/
theorem subgroup_separable {d : ℕ → Coordinate → ℝ × ℝ}
    (hd : DenseRange d) (hs : range d ⊆ (G : Set (Coordinate → ℝ × ℝ))) :
    SeparableSpace G := by
  let g : ℕ → G := fun n ↦ ⟨d n, hs (mem_range_self _)⟩
  have hg : DenseRange g := by
    rw [DenseRange, dense_iff_inter_open]
    rintro U hu ⟨x, hx⟩
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
    obtain ⟨n, hn⟩ := hd.exists_mem_open hv ⟨x.val, hx⟩
    exact ⟨g n, hn, mem_range_self _⟩
  exact hg.separableSpace continuous_of_discreteTopology

/-- An unbounded projection witnesses failure of pseudocompactness. -/
theorem subgroup_not_pseudocompact (hd : Dense (G : Set (Coordinate → ℝ × ℝ))) :
    ¬PseudocompactSpace G := by
  intro hp
  obtain ⟨i⟩ : Nonempty Coordinate :=
    mk_ne_zero_iff.mp (cardinal_coordinate.symm ▸ continuum_pos.ne')
  let f : (Coordinate → ℝ × ℝ) → ℝ := fun x ↦ (x i).1
  have hf : Continuous f := continuous_fst.comp (continuous_apply i)
  let g : C(G, ℝ) := ⟨fun x ↦ f x.val, hf.comp continuous_subtypeVal⟩
  obtain ⟨b, hb⟩ := (hp.bddAbove_and_bddBelow_range g).1
  obtain ⟨x, hx, hx'⟩ := hd.exists_mem_open (isOpen_lt (continuous_const (y := b)) hf)
    ⟨fun _ ↦ (b+1, 0), show b < b+1 by simp only [lt_add_iff_pos_right, zero_lt_one]⟩
  exact (show b < f x from hx').not_ge (hb (mem_range_self (⟨x, hx⟩ : G)))

/-- Rational multiples of a nonzero point give a nontrivial sequence. -/
theorem subgroup_convergent (hd : Dense (G : Set (Coordinate → ℝ × ℝ))) :
    HasNontrivialConvergentSequence G := by
  obtain ⟨i⟩ : Nonempty Coordinate :=
    mk_ne_zero_iff.mp (cardinal_coordinate.symm ▸ continuum_pos.ne')
  obtain ⟨x, hx, hx'⟩ := hd.exists_mem_open
    (isOpen_ne_fun (continuous_apply i) (continuous_const (y := (0 : ℝ × ℝ))))
    ⟨fun _ ↦ (1, 1), by simp⟩
  let y : G := ⟨x, hx⟩
  have hy : y ≠ 0 := fun he ↦ hx' (congrArg (fun z : G ↦ z.val i) he)
  let r (n : ℕ) : ℚ := 1 / (n + 1 : ℚ)
  have hr : Injective r := by
    intro n m h
    simpa [r] using h
  refine ⟨fun n ↦ r n • y, 0, (smul_left_injective ℚ hy).comp hr, ?_⟩
  apply tendsto_subtype_rng.mpr
  have ht : Tendsto r atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  change Tendsto (fun n ↦ r n • x) atTop (𝓝 0)
  simpa only [zero_smul] using ht.smul_const x

/-- Countably many local neighbourhoods miss some coordinate. -/
theorem subgroup_not_firstCountable (hd : Dense (G : Set (Coordinate → ℝ × ℝ))) :
    ¬FirstCountableTopology G := by
  classical
  intro h
  obtain ⟨U, hU, hb⟩ := (nhds_basis_opens (0 : G)).exists_antitone_subbasis
  choose V hv he using fun n ↦ isOpen_induced_iff.mp (hU n).2
  choose F W hw hsub using fun n ↦ isOpen_pi_iff.mp (hv n) (0 : G).val
    (show (0 : G) ∈ Subtype.val ⁻¹' V n from (he n).symm ▸ (hU n).1)
  have hc := countable_iUnion fun n ↦ (F n).finite_toSet.countable
  have hn : ¬(univ : Set Coordinate).Countable := by
    intro hs
    have hle := mk_le_aleph0_iff.mpr hs.to_subtype
    rw [mk_univ, cardinal_coordinate] at hle
    exact aleph0_lt_continuum.not_ge hle
  obtain ⟨i, _, hi⟩ := not_subset.mp (show ¬(univ : Set Coordinate) ⊆ ⋃ n, ↑(F n)
    from fun he' ↦ hn (hc.mono he'))
  let f : (Coordinate → ℝ × ℝ) → ℝ := fun x ↦ (x i).1
  have hf : Continuous f := continuous_fst.comp (continuous_apply i)
  have hm : {x : G | f x.val < 1} ∈ 𝓝 (0 : G) :=
    ((isOpen_lt hf continuous_const).preimage continuous_subtypeVal).mem_nhds
      (show (0 : ℝ) < 1 from zero_lt_one)
  obtain ⟨n, _, hu⟩ := hb.toHasBasis.mem_iff.mp hm
  have ho : IsOpen ((↑(F n) : Set Coordinate).pi (W n)) :=
    isOpen_set_pi (F n).finite_toSet fun j hj ↦ (hw n j hj).1
  obtain ⟨x, hx, hxW, hx'⟩ := hd.exists_mem_open
    (ho.inter (isOpen_lt (continuous_const (y := (1 : ℝ))) hf)) (by
      refine ⟨fun j ↦ if j = i then (2, 0) else 0, fun j hj ↦ ?_, by simp [f]⟩
      have hji : j ≠ i := by rintro rfl; exact hi (mem_iUnion.mpr ⟨n, hj⟩)
      simpa only [hji, ↓reduceIte, ZeroMemClass.coe_zero, Pi.zero_apply] using (hw n j hj).2)
  have hxU : (⟨x, hx⟩ : G) ∈ U n := by rw [← he]; exact hsub n hxW
  exact (show 1 < f x from hx').not_ge (le_of_lt (hu hxU))

end TopologyByExample.BiconnectedGroups

end
end _Consolidated_014

-- Source: TopologyByExample.Spaces.BiconnectedGroups.Example
section _Consolidated_015

/-!
# A biconnected Hausdorff abelian group of cardinality continuum

Choose a countable seed with monochromatic traces on parabolas and extend its
rational span to meet all cuts. The resulting subgroup is dense and separable
in a product of continuum many planes. Two families of extra generators witness
uncountable tightness and the presence of a closed discrete set of cardinality
continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BiconnectedGroups

private theorem cover_seed (d : ℕ → Coordinate → ℝ × ℝ) :
    ∃ u : Coordinate → Coordinate → ℝ × ℝ, ∀ x ∈ Submodule.span ℚ (range d), x ∈ range u := by
  have hcard : #(Submodule.span ℚ (range d)) ≤ #Coordinate := by
    rw [cardinal_coordinate, ← Finsupp.range_linearCombination]
    change #(range (Finsupp.linearCombination ℚ d)) ≤ 𝔠
    refine mk_range_le.trans ?_
    rw [mk_finsupp_lift_of_infinite, lift_id, lift_id, mk_nat]
    exact max_le aleph0_lt_continuum.le (mk_le_aleph0.trans aleph0_lt_continuum.le)
  obtain ⟨e⟩ := hcard
  refine ⟨fun i ↦ (invFun e i).val, fun x hx ↦ ⟨e ⟨x, hx⟩, ?_⟩⟩
  exact congrArg Subtype.val (leftInverse_invFun e.injective ⟨x, hx⟩)

/-- The subgroup and its basic properties. -/
theorem group_exists : ∃ G : Space (ℝ × ℝ), BiconnectedSpace G ∧ #G = 𝔠 ∧
    Dense (G : Set (Coordinate → ℝ × ℝ)) ∧ SeparableSpace G ∧ ¬CountablyTightSpace G ∧
    (∃ d m, Trace parabola d G ∧ WallDense parabola d m ∧
      range d ⊆ (G : Set (Coordinate → ℝ × ℝ))) ∧
    ∃ p : ℝ → G, Injective p ∧ IsClosed (range p) ∧ DiscreteTopology (range p) := by
  obtain ⟨d, m, hd, ht, hw⟩ := parabola_seed_exists
  have h : Supply parabola d := ⟨parabola_free, parabola_cut d m hd hw⟩
  obtain ⟨u, hu⟩ := cover_seed d
  let A := ℝ ⊕ (Finset Coordinate × ℕ × ℝ)
  let U : A → Coordinate → Set (ℝ × ℝ) := Sum.elim (fun _ ↦ discreteOpen u) tightOpen
  have ho : ∀ b i, IsOpen (U b i) := by
    rintro (a|a) i
    · exact discreteOpen_open u i
    exact tightOpen_open a i
  have hn : ∀ b i, (U b i).Nonempty := by
    rintro (a|a) i
    · exact discreteOpen_nonempty u i
    exact tightOpen_nonempty a i
  have hA : #A ≤ 𝔠 := by
    have : Infinite Coordinate := by
      rw [← aleph0_le_mk_iff, cardinal_coordinate]
      exact aleph0_lt_continuum.le
    unfold A
    rw [mk_sum, lift_id, lift_id, mk_prod, lift_id, lift_id, mk_prod, lift_id, lift_id,
      mk_finset_of_infinite, cardinal_coordinate, mk_real, mk_nat, aleph0_mul_continuum,
      continuum_mul_self, continuum_add_self]
  obtain ⟨G, hb, hc, hs, htG, hg, s, p, hph, hp⟩ :=
    h.exists_group hd continuous_parabola parabola_sign plane_separates ht hA U ho hn
  let s₁ : ℝ ↪ Stage := ⟨fun r ↦ s (Sum.inl r), fun _ _ he ↦ Sum.inl.inj (s.injective he)⟩
  let s₂ : (Finset Coordinate × ℕ × ℝ) ↪ Stage :=
    ⟨fun a ↦ s (Sum.inr a), fun _ _ he ↦ Sum.inr.inj (s.injective he)⟩
  let v (r : ℝ) : G := p (Sum.inl r)
  have hdis := marker_closed_discrete G s₁ v u (fun r ↦ hp (Sum.inl r))
    (fun r ↦ hph (Sum.inl r)) (fun x ↦ (hg x).imp_left (hu x.val))
  have htight := marker_not_countablyTight G s₂ (fun a ↦ p (Sum.inr a)) (fun a ↦ hp (Sum.inr a))
  exact ⟨G, hb, hc, (show Dense (range d) from hd).mono hs, subgroup_separable G hd hs,
    htight, ⟨d, m, htG, hw, hs⟩, v, hdis⟩

/-- The chosen rational subspace of the product of planes. -/
def exampleGroup : Space (ℝ × ℝ) := group_exists.choose

/-- The underlying topological group. -/
abbrev Example := ↥exampleGroup

instance : BiconnectedSpace Example := group_exists.choose_spec.1
instance : SeparableSpace Example := group_exists.choose_spec.2.2.2.1
instance : AdmitsTopologicalGroupStructure Example :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

/-- The group has cardinality exactly the continuum. -/
theorem cardinal_example : #Example = 𝔠 := group_exists.choose_spec.2.1

/-- The group is dense in the full product. -/
theorem dense_example : Dense (exampleGroup : Set (Coordinate → ℝ × ℝ)) :=
  group_exists.choose_spec.2.2.1

/-- The group has uncountable tightness. -/
theorem not_countablyTight_example : ¬CountablyTightSpace Example :=
  group_exists.choose_spec.2.2.2.2.1

/-- A closed discrete subset of cardinality continuum. -/
theorem closed_discrete_example :
    ∃ p : ℝ → Example, Injective p ∧ IsClosed (range p) ∧ DiscreteTopology (range p) :=
  group_exists.choose_spec.2.2.2.2.2.2

/-- In each coordinate the entire trace is contained in the countable seed. -/
theorem trace_example :
    ∃ d m, Trace parabola d exampleGroup ∧ WallDense parabola d m ∧
      range d ⊆ (exampleGroup : Set (Coordinate → ℝ × ℝ)) :=
  group_exists.choose_spec.2.2.2.2.2.1

/-- The group is not first countable. -/
theorem not_firstCountable_example : ¬FirstCountableTopology Example :=
  subgroup_not_firstCountable exampleGroup dense_example

/-- The group is not pseudocompact. -/
theorem not_pseudocompact_example : ¬PseudocompactSpace Example :=
  subgroup_not_pseudocompact exampleGroup dense_example

/-- The group contains a nontrivial convergent sequence. -/
theorem convergent_example : HasNontrivialConvergentSequence Example :=
  subgroup_convergent exampleGroup dense_example

end TopologyByExample.BiconnectedGroups

end
end _Consolidated_015
