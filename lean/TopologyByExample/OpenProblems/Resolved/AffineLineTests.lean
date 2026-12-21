/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.RationalAffinePlaneHomeomorphisms
import all TopologyByExample.Spaces.SparseTwin025
import all TopologyByExample.Theorems.Consolidated.Sweep30

/-!
# Homeomorphisms and dense sets in three affine planes

In the real co-line plane every infinite subset of the parabola is dense. Adjoining
infinitely many points of the horizontal axis to a countably infinite subset changes
its orbit under homeomorphisms.

We also refine the rational and real co-line planes by testing openness on each line,
using the cofinite and cocountable topologies respectively. The refinements retain
all affine automorphisms, and every homeomorphism still preserves lines.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.AffineLineTests

/-- A line meets the parabola in at most two points, so the intersection is finite. -/
public theorem finite_parabola {K : Type} [Field K] (a b : K × K) :
    ({p : K × K | p.2 = p.1 ^ 2} ∩ (line[K, a, b] : Set (K × K))).Finite := by
  let D := {p : K × K | p.2 = p.1 ^ 2} ∩ (line[K, a, b] : Set (K × K))
  by_cases hs : D.Subsingleton
  · exact hs.finite
  obtain ⟨x, hx, y, hy, hxy⟩ := not_subsingleton_iff.mp hs
  have hl := affineSpan_pair_eq_of_mem_of_mem_of_ne hx.2 hy.2 hxy
  refine ((finite_singleton y).insert x).subset fun z hz ↦ ?_
  have hz' : z ∈ line[K, x, y] := hl.symm ▸ hz.2
  obtain ⟨t, ht⟩ := mem_affineSpan_pair_iff_exists_lineMap_eq.mp hz'
  have hx' : x.2 = x.1 ^ 2 := hx.1
  have hy' : y.2 = y.1 ^ 2 := hy.1
  have hz'' : z.2 = z.1 ^ 2 := hz.1
  have hm : (z.1 - x.1) * (z.1 - y.1) = 0 := by
    rw [← ht, AffineMap.lineMap_apply_module'] at hz'' ⊢
    change t * (y.2 - x.2) + x.2 = (t * (y.1 - x.1) + x.1) ^ 2 at hz''
    rw [hx', hy'] at hz''
    change (t * (y.1 - x.1) + x.1 - x.1) * (t * (y.1 - x.1) + x.1 - y.1) = 0
    linear_combination -hz''
  rcases mul_eq_zero.mp hm with h | h
  · exact Or.inl (Prod.ext (sub_eq_zero.mp h) (by rw [hz'', hx', sub_eq_zero.mp h]))
  · exact Or.inr (Prod.ext (sub_eq_zero.mp h) (by rw [hz'', hy', sub_eq_zero.mp h]))

open Solutions.Sweep30DConstructions.RealCoLine

attribute [local instance] planeTopology

private def D : Set Plane := range fun n : ℕ ↦ ((n : ℝ), (n : ℝ) ^ 2)

private theorem meets {L : Set Plane} (h : IsLine L) : (D ∩ L).Finite := by
  obtain ⟨a, b, rfl⟩ := h
  refine (finite_parabola a b).subset (inter_subset_inter ?_ (Subset.refl _))
  rintro _ ⟨n, rfl⟩
  rfl

private theorem dense : Dense D := by
  intro x
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨F, hf, hl, hc⟩ := finite_lines_at hu hx
  have hi : D.Infinite := infinite_range_of_injective fun m n h ↦ by
    exact_mod_cast (show (m : ℝ) = n from congrArg Prod.fst h)
  obtain ⟨p, hp, hp'⟩ := hi.exists_notMem_finite
    (hf.biUnion (fun L h ↦ meets (hl L h).1))
  refine ⟨p, ?_, hp⟩
  by_contra hn
  obtain ⟨L, hL, hpL⟩ := mem_sUnion.mp (hc hn)
  exact hp' (mem_iUnion₂.mpr ⟨L, hL, hp, hpL⟩)

private theorem not_cdh : ¬ CountableDenseHomogeneousSpace Plane := by
  intro h
  let A : Set Plane := range fun n : ℕ ↦ ((n : ℝ), (0 : ℝ))
  have hi : A.Infinite := infinite_range_of_injective fun m n h ↦ by
    exact_mod_cast (show (m : ℝ) = n from congrArg Prod.fst h)
  have ha : A ⊆ horizontal := range_subset_iff.mpr fun n ↦ ⟨n, rfl⟩
  obtain ⟨e, he⟩ := h.out (A ∪ D) D ((countable_range _).union (countable_range _))
    (dense.mono subset_union_right) (countable_range _) dense
  have ho : ((0, 1) : Plane) ∉ horizontal := by simp [horizontal]
  obtain ⟨L, hl, hL⟩ := image_line_subset e ⟨_, _, horizontal_line⟩ (hi.mono ha) ho
  exact hi.image e.injective.injOn ((meets hl).subset
    (subset_inter (he ▸ image_mono (subset_union_left (s := A) (t := D)))
      ((image_mono ha).trans hL)))

/-- TBE-OP-11647 holds for the real co-line plane. -/
public theorem op11647 : FrontierMined.HomeomorphismObstructionRowMUA11647 :=
  ⟨Plane, planeTopology, inferInstance,
    fun h ↦ not_countableHomeo ((Homeomorph.countableHomeomorphismGroup_iff equivPlane).mpr h),
    fun h ↦ not_torsion ((Homeomorph.torsionHomeomorphismGroup_iff equivPlane).mpr h),
    double_transitive, not_stronglyLocallyHomogeneous, not_cdh⟩

end TopologyByExample.OpenProblems.Resolved.AffineLineTests

namespace TopologyByExample.OpenProblems.Resolved.AffineLineTests.Refined

open TopologicalSpace

variable {K : Type}

private def Thin (s : Set (K × K)) : Prop :=
  s.Finite ∨ Uncountable K ∧ s.Countable

private theorem Thin.subset {s t : Set (K × K)} (h : Thin s) (hs : t ⊆ s) : Thin t :=
  h.imp (fun hf ↦ hf.subset hs) (fun ⟨hu, hc⟩ ↦ ⟨hu, hc.mono hs⟩)

private theorem Thin.union {s t : Set (K × K)} (h : Thin s) (g : Thin t) : Thin (s ∪ t) := by
  rcases h with hf | ⟨hu, hc⟩ <;> rcases g with gf | ⟨gu, gc⟩
  · exact .inl (hf.union gf)
  · exact .inr ⟨gu, hf.countable.union gc⟩
  · exact .inr ⟨hu, hc.union gf.countable⟩
  · exact .inr ⟨hu, hc.union gc⟩

private theorem Thin.preimage {s : Set (K × K)} (h : Thin s) {f : K × K → K × K}
    (hf : Function.Injective f) : Thin (f ⁻¹' s) :=
  h.imp (fun ht ↦ ht.preimage hf.injOn) fun ⟨hu, ht⟩ ↦ ⟨hu, ht.preimage hf⟩

variable [Field K]

private abbrev L (a b : K × K) : Set (K × K) := line[K, a, b]

@[instance_reducible] private def top (K : Type) [Field K] : TopologicalSpace (K × K) where
  IsOpen U := ∀ a b, ∀ x ∈ L a b, x ∈ U → Thin (L a b \ U)
  isOpen_univ := fun _ _ _ _ _ ↦ .inl (by simp)
  isOpen_inter := by
    intro U V hu hv a b x hx h
    exact ((hu a b x hx h.1).union (hv a b x hx h.2)).subset (by grind)
  isOpen_sUnion := by
    intro S hs a b x hx h
    obtain ⟨U, hu, hU⟩ := mem_sUnion.mp h
    exact (hs U hu a b x hx hU).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

attribute [local instance high] top

private theorem closed_of_thin {s : Set (K × K)} (hs : ∀ a b, Thin (L a b ∩ s)) :
    IsClosed s := by
  apply isOpen_compl_iff.mp
  intro a b _ _ _
  simpa only [_root_.sdiff_compl] using hs a b

private instance instT1 : T1Space (K × K) where
  t1 _ := closed_of_thin fun _ _ ↦ .inl ((finite_singleton _).subset inter_subset_right)

private theorem closed_line (a b : K × K) : IsClosed (L a b) := by
  apply isOpen_compl_iff.mp
  intro c d z hz h
  rw [_root_.sdiff_compl]
  refine .inl (Set.Subsingleton.finite ?_)
  intro x hx y hy
  by_contra hn
  have h₁ := affineSpan_pair_eq_of_mem_of_mem_of_ne hx.1 hy.1 hn
  have h₂ := affineSpan_pair_eq_of_mem_of_mem_of_ne hx.2 hy.2 hn
  apply h
  simpa only [L, h₁.symm.trans h₂] using hz

private theorem continuous_affine (e : (K × K) ≃ᵃ[K] (K × K)) : Continuous e := by
  rw [continuous_def]
  intro U hu a b x hx h
  have hm (y) (hy : y ∈ L a b) : e y ∈ L (e a) (e b) := by
    change y ∈ ((line[K, e a, e b]).comap (e : (K × K) →ᵃ[K] (K × K)) : Set _)
    rw [AffineSubspace.comap_span]
    simpa [← e.image_symm] using hy
  exact ((hu _ _ (e x) (hm _ hx) h).preimage e.injective).subset fun _ hy ↦
    ⟨hm _ hy.1, hy.2⟩

private def act (e : (K × K) ≃ᵃ[K] (K × K)) : (K × K) ≃ₜ (K × K) where
  toEquiv := e.toEquiv
  continuous_toFun := continuous_affine e
  continuous_invFun := continuous_affine e.symm

private theorem two : StronglyTwoHomogeneousSpace (K × K) where
  out a b c d hab hcd := by
    let u := LinearEquiv.toSpanNonzeroSingleton K (K × K) (b - a) (sub_ne_zero.mpr hab.symm)
    let v := LinearEquiv.toSpanNonzeroSingleton K (K × K) (d - c) (sub_ne_zero.mpr hcd.symm)
    obtain ⟨g, hg⟩ := Submodule.exists_linearEquiv_restrict_eq (u.symm.trans v)
    have hdiff : g (b - a) = d - c := by
      have h := hg (u 1)
      rw [LinearEquiv.trans_apply, u.symm_apply_apply] at h
      simpa [u, v] using h.symm
    refine ⟨act (AffineEquiv.ofLinearEquiv g a c), ?_, ?_⟩
    · change g (a - a) + c = c
      simp
    · change g (b - a) + c = d
      rw [hdiff, sub_add_cancel]

private theorem large [Infinite K] {a b : K × K} (hne : a ≠ b) : ¬ Thin (L a b) := by
  let f : K → L a b := fun t ↦ ⟨_, AffineMap.lineMap_mem_affineSpan_pair t a b⟩
  have hi : Function.Injective f := fun _ _ h ↦
    AffineMap.lineMap_injective K hne (congrArg Subtype.val h)
  rintro (hf | ⟨hu, hc⟩)
  · have := hf.to_subtype
    have := Finite.of_injective f hi
    exact _root_.not_finite K
  · have := hc.to_subtype
    exact not_countable hi.countable

private theorem image_line [Infinite K] (e : (K × K) ≃ₜ (K × K)) {a b : K × K}
    (hne : a ≠ b) : e '' L a b = L (e a) (e b) := by
  have step (g : (K × K) ≃ₜ (K × K)) {p q : K × K} (hpq : p ≠ q) :
      g '' L p q ⊆ L (g p) (g q) := by
    have hex : ∃ c d, ¬Thin (L c d ∩ g '' L p q) := by
      by_contra! hn
      have hc : IsClosed (g '' (L p q \ {p})) :=
        closed_of_thin fun c d ↦ (hn c d).subset
          (inter_subset_inter (Subset.refl _) (image_mono sdiff_subset))
      have hu := (hc.preimage g.continuous).isOpen_compl
      rw [Set.preimage_image_eq _ g.injective] at hu
      have hp : p ∈ L p q := left_mem_affineSpan_pair K p q
      have ht := hu p q p hp (by simp)
      exact large hpq ((ht.union (show Thin {p} from .inl (finite_singleton p))).subset
        (by grind))
    obtain ⟨c, d, hcd⟩ := hex
    have hs : g '' L p q ⊆ L c d := by
      by_contra hn
      obtain ⟨_, ⟨x, hx, rfl⟩, hh⟩ := not_subset.mp hn
      have hu := ((closed_line c d).preimage g.continuous).isOpen_compl
      have ht := hu p q x hx hh
      apply hcd
      refine (ht.preimage g.symm.injective).subset ?_
      rintro _ ⟨hy, y, hy', rfl⟩
      simpa using And.intro hy' hy
    have he := affineSpan_pair_eq_of_mem_of_mem_of_ne
      (hs (mem_image_of_mem g (left_mem_affineSpan_pair K p q)))
      (hs (mem_image_of_mem g (right_mem_affineSpan_pair K p q))) (g.injective.ne hpq)
    simpa only [L, he] using hs
  refine subset_antisymm (step e hne) ?_
  have hs := step e.symm (e.injective.ne hne)
  rw [e.symm_apply_apply, e.symm_apply_apply] at hs
  exact fun y hy ↦ ⟨_, hs (mem_image_of_mem _ hy), e.apply_symm_apply y⟩


private theorem connected [Infinite K] : PreconnectedSpace (K × K) := by
  constructor
  rintro U V hu hv _ ⟨x, _, hx⟩ ⟨y, _, hy⟩
  by_cases he : x = y
  · exact ⟨x, trivial, hx, he.symm ▸ hy⟩
  have h₁ := hu x y x (left_mem_affineSpan_pair K x y) hx
  have h₂ := hv x y y (right_mem_affineSpan_pair K x y) hy
  by_contra hn
  apply large he ((h₁.union h₂).subset ?_)
  intro z hz
  by_cases h : z ∈ U
  · exact .inr ⟨hz, fun h' ↦ hn ⟨z, trivial, h, h'⟩⟩
  exact .inl ⟨hz, h⟩

private theorem not_compact [Infinite K] : ¬CompactSpace (K × K) := by
  intro _
  let P : Set (K × K) := {p | p.2 = p.1 ^ 2}
  have hc (s : Set (K × K)) (h : s ⊆ P) : IsClosed s := by
    refine closed_of_thin fun a b ↦ .inl ((finite_parabola a b).subset ?_)
    exact fun _ hx ↦ ⟨h hx.2, hx.1⟩
  have hi : P.Infinite := (infinite_range_of_injective
    (f := fun x : K ↦ (x, x ^ 2)) (fun _ _ h ↦ congrArg Prod.fst h)).mono
      (range_subset_iff.mpr fun _ ↦ rfl)
  apply hi ((hc P Subset.rfl).isCompact.finite ?_)
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  exact ⟨_, (hc (P \ {x}) sdiff_subset).isOpen_compl, by ext; grind⟩

private noncomputable def shift : (K × K) ≃ₜ (K × K) :=
  act (AffineEquiv.constVAdd K (K × K) (1, 0))

private theorem step (x : K × K) : (shift x).1 = 1 + x.1 := rfl

private theorem not_torsion [CharZero K] : ¬TorsionHomeomorphismGroup (K × K) := by
  intro h
  obtain ⟨n, hn, he⟩ := h.out shift
  have hf (m : ℕ) : ((shift : K × K → K × K)^[m] 0).1 = m := by
    induction m with
    | zero => exact (Nat.cast_zero (R := K)).symm
    | succ m ih => rw [Function.iterate_succ_apply', step, ih, Nat.cast_succ, add_comm]
  have hz := hf n
  rw [he] at hz
  exact hn.ne' (Nat.cast_eq_zero.mp (show (n : K) = 0 from hz.symm))

open Spaces.RationalAffinePlaneCoLineSpace in
private theorem descend (e : Plane ≃ₜ Plane) :
    @Continuous Plane Plane planeTopology planeTopology e := by
  apply continuous_generateFrom_iff.mpr
  intro U hu
  obtain ⟨a, b, hab⟩ := hu
  apply GenerateOpen.basic
  change IsLine (e ⁻¹' U)ᶜ
  rw [← preimage_compl, hab, ← e.image_symm]
  by_cases h : a = b
  · subst b
    exact ⟨e.symm a, e.symm a, by simp [spanLine]⟩
  exact ⟨_, _, image_line e.symm h⟩

open Spaces.RationalAffinePlaneCoLineSpace in
private theorem countable : CountableHomeomorphismGroup (ℚ × ℚ) := by
  let Y := @Homeomorph Plane Plane planeTopology planeTopology
  have h : Countable Y := by
    let : TopologicalSpace Plane := planeTopology
    exact ((Homeomorph.countableHomeomorphismGroup_iff equivPlane).mp
      Solutions.TbeOp5701.countableHomeomorphismGroup).out
  let f (e : Plane ≃ₜ Plane) : Y :=
    @Homeomorph.mk Plane Plane planeTopology planeTopology e.toEquiv (descend e) (descend e.symm)
  have hi : Function.Injective f := fun e g he ↦
    Homeomorph.ext fun x ↦ congrArg (fun k : Y ↦ k x) he
  exact ⟨hi.countable⟩

/-- TBE-OP-11552 holds in the rational plane with cofinite tests on all affine lines. -/
public theorem op11552 : FrontierMined.HomeomorphismObstructionRowMUA11552 :=
  ⟨ℚ × ℚ, top ℚ, inferInstance, countable, not_torsion, two, not_compact⟩

private theorem not_slh : ¬ StronglyLocallyHomogeneousSpace (ℝ × ℝ) := by
  intro h
  let p : ℝ × ℝ := (1, 0)
  let q : ℝ × ℝ := (2, 0)
  have hpq : p ≠ q := by norm_num [p, q]
  have hz : (0 : ℝ × ℝ) ∈ L p q := by
    apply mem_affineSpan_pair_iff_exists_lineMap_eq.mpr
    exact ⟨-1, by ext <;> norm_num [AffineMap.lineMap_apply_module', p, q]⟩
  have hW := ((finite_singleton q).insert p).isClosed.isOpen_compl
  obtain ⟨U, hu, hx, hs, ht⟩ := h.out 0 _ hW (by norm_num [p, q, Prod.ext_iff])
  have hsub : U ⊆ L p q := by
    intro y hy
    obtain ⟨e, he, hf⟩ := ht 0 hx y hy
    have h₁ := hf p (fun hp ↦ hs hp (by simp))
    have h₂ := hf q (fun hq ↦ hs hq (by simp))
    have heq := image_line e hpq
    rw [h₁, h₂] at heq
    rw [← heq]
    exact ⟨_, hz, he⟩
  let v : ℝ × ℝ := (0, 1)
  have ht' := hu 0 v 0 (left_mem_affineSpan_pair ℝ 0 v) hx
  apply large (show (0 : ℝ × ℝ) ≠ v by simp [v, Prod.ext_iff])
  refine (ht'.union (show Thin {0} from .inl (finite_singleton _))).subset ?_
  intro y hy
  by_cases hU : y ∈ U
  · right
    obtain ⟨t, ht⟩ := mem_affineSpan_pair_iff_exists_lineMap_eq.mp hy
    obtain ⟨s, hq⟩ := mem_affineSpan_pair_iff_exists_lineMap_eq.mp (hsub hU)
    apply Prod.ext
    · rw [← ht]
      simp [v, AffineMap.lineMap_apply_module']
    · rw [← hq]
      simp [p, q, AffineMap.lineMap_apply_module']
  exact Or.inl ⟨hy, hU⟩

/-- TBE-OP-11529 holds in the real plane with cocountable tests on all affine lines. -/
public theorem op11529 : FrontierMined.HomeomorphismObstructionRowMUA11529 := by
  refine ⟨ℝ × ℝ, top ℝ, inferInstance, two, ?_, not_slh, ?_, connected⟩
  · intro h
    obtain ⟨x, hx⟩ := h.out shift
    have he := step x
    rw [hx] at he
    exact one_ne_zero (add_right_cancel (he.symm.trans (zero_add _).symm))
  · constructor
    intro D E hc hd _ _
    have h : IsClosed D := closed_of_thin fun _ _ ↦
      .inr ⟨inferInstance, hc.mono inter_subset_right⟩
    have he : D = univ := h.closure_eq.symm.trans hd.closure_eq
    exact (not_countable_univ (he ▸ hc)).elim

end TopologyByExample.OpenProblems.Resolved.AffineLineTests.Refined
