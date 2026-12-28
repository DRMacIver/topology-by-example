/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.Consolidated.Lefschetz
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.LefschetzPart02`

Consolidated from 4 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
Codex (OpenAI's AI model) separated the chain obstruction from its application to
self-maps under the direction of David R. MacIver.
-/

-- Source: Lefschetz/Split.lean
section _Consolidated_001

/-!
# Splitting the singular chain complex over the rationals

A section of the boundary map on its range gives a projection onto cycles by
subtracting a chosen lift of the boundary. Choosing representatives of homology
then splits each cycle into a representative and a boundary. Lifting this last
boundary gives a chain homotopy from the identity to the projection onto the
chosen representatives. The projection to homology is natural on cycles.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open CategoryTheory

namespace TopologyByExample.Lefschetz

variable {X : Type*} [TopologicalSpace X]

private abbrev K (X : Type*) [TopologicalSpace X] := concreteSingularChainComplex ℚ X
private abbrev Z (X : Type*) [TopologicalSpace X] (n : ℕ) := (K X).cycles n

private def cls (n : ℕ) : Z X n →ₗ[ℚ] SingularHomology ℚ X n :=
  ((K X).homologyπ n ≫ (singularHomologyIsoConcrete ℚ X n).inv).hom

private theorem cls_surjective (n : ℕ) : Function.Surjective (cls (X := X) n) :=
  (ModuleCat.epi_iff_surjective ((K X).homologyπ n ≫
    (singularHomologyIsoConcrete ℚ X n).inv)).mp inferInstance

private theorem cls_zero (n : ℕ) (z : Z X n) :
    cls n z = 0 ↔ ∃ w : Ch X (n + 1), (K X).toCycles (n + 1) n w = z := by
  let S := ShortComplex.mk ((K X).toCycles (n + 1) n) ((K X).homologyπ n)
    ((K X).toCycles_comp_homologyπ (n + 1) n)
  have hS := S.exact_of_g_is_cokernel ((K X).homologyIsCokernel (n + 1) n (ChainComplex.prev ℕ n))
  change (singularHomologyIsoConcrete ℚ X n).symm.toLinearEquiv ((K X).homologyπ n z) = 0 ↔ _
  rw [LinearEquiv.map_eq_zero_iff]
  change z ∈ LinearMap.ker S.g.hom ↔ z ∈ LinearMap.range S.f.hom
  rw [(ShortComplex.moduleCat_exact_iff_range_eq_ker S).mp hS]

private theorem cls_naturality (f : C(X, X)) (n : ℕ) (z : Z X n) :
    cls n (HomologicalComplex.cyclesMap (concreteSingularChainMap ℚ f) n z) =
      singularHomologyMap ℚ f n (cls n z) := by
  let e := singularHomologyIsoConcrete ℚ X n
  let g := concreteSingularChainMap ℚ f
  have he := congrArg (fun φ ↦ HomologicalComplex.homologyMap φ n)
    (singularChainComplexIsoConcrete_naturality ℚ f)
  rw [HomologicalComplex.homologyMap_comp, HomologicalComplex.homologyMap_comp] at he
  have hh : singularHomologyMap ℚ f n ≫ e.hom =
      e.hom ≫ HomologicalComplex.homologyMap g n := he
  have hi : e.inv ≫ singularHomologyMap ℚ f n =
      HomologicalComplex.homologyMap g n ≫ e.inv := by
    apply (cancel_epi e.hom).mp
    rw [Iso.hom_inv_id_assoc, ← Category.assoc, ← hh, Category.assoc, Iso.hom_inv_id,
      Category.comp_id]
  have h :
      (K X).homologyπ n ≫ e.inv ≫ singularHomologyMap ℚ f n =
        HomologicalComplex.cyclesMap g n ≫ (K X).homologyπ n ≫ e.inv := by
    rw [hi, HomologicalComplex.homologyπ_naturality_assoc]
  exact congrArg (fun m : Z X n ⟶ SingularHomology ℚ X n ↦ m z) h.symm

private theorem d_succ (n : ℕ) (c : Ch X (n + 1)) :
    (K X).d (n + 1) n c = bd X n c :=
  congrArg (fun g : (K X).X (n + 1) ⟶ (K X).X n ↦ g c)
    (concreteSingularChainComplex_d_succ ℚ X n)

private theorem cycles_bd (n : ℕ) (c : Ch X (n + 1)) :
    (K X).iCycles n ((K X).toCycles (n + 1) n c) = bd X n c := by
  have he := congrArg (fun g : (K X).X (n + 1) ⟶ (K X).X n ↦ g c)
    ((K X).toCycles_i (n + 1) n)
  exact he.trans (d_succ n c)

private theorem closed_cycle (n : ℕ) (z : Z X n) : ClosedChain ((K X).iCycles n z) := by
  cases n with
  | zero => trivial
  | succ n =>
    change bd X n ((K X).iCycles (n + 1) z) = 0
    rw [← d_succ]
    exact congrArg (fun g : Z X (n + 1) ⟶ (K X).X n ↦ g z)
      ((K X).iCycles_d (n + 1) n)

private theorem lift_closed {n : ℕ} (c : Ch X n) (hc : ClosedChain c) :
    ∃ z : Z X n, (K X).iCycles n z = c := by
  let j := (ComplexShape.down ℕ).next n
  let S := ShortComplex.mk ((K X).iCycles n) ((K X).d n j) ((K X).iCycles_d n j)
  have hS := S.exact_of_f_is_kernel ((K X).cyclesIsKernel n j rfl)
  change c ∈ LinearMap.range S.f.hom
  rw [(ShortComplex.moduleCat_exact_iff_range_eq_ker S).mp hS]
  change (K X).d n ((ComplexShape.down ℕ).next n) c = 0
  cases n with
  | zero => simp
  | succ n =>
    rw [ChainComplex.next_nat_succ, d_succ]
    exact hc

/-- Choose preimages linearly on the subspace of boundaries and extend to all chains. -/
private theorem boundary_section (X : Type*) [TopologicalSpace X] (n : ℕ) :
    ∃ s : Ch X n →ₗ[ℚ] Ch X (n + 1), ∀ c, bd X n (s (bd X n c)) = bd X n c := by
  let d := bd X n
  obtain ⟨S, hS⟩ := d.rangeRestrict.exists_rightInverse_of_surjective d.range_rangeRestrict
  refine ⟨S.comp d.range.subtype.leftInverse, fun c ↦ ?_⟩
  let v := d.rangeRestrict c
  change d (S (d.range.subtype.leftInverse (d.range.subtype v))) = v.val
  rw [LinearMap.leftInverse_apply_of_inj (LinearMap.ker_eq_bot.mpr d.range.subtype_injective)]
  exact congrArg Subtype.val (LinearMap.congr_fun hS v)

private def part (s : ∀ n, Ch X n →ₗ[ℚ] Ch X (n + 1)) : ∀ n, Ch X n →ₗ[ℚ] Ch X n
  | 0 => LinearMap.id
  | n + 1 => LinearMap.id - (s n).comp (bd X n)

private theorem part_closed (s : ∀ n, Ch X n →ₗ[ℚ] Ch X (n + 1))
    (hs : ∀ n c, bd X n (s n (bd X n c)) = bd X n c) (n : ℕ) (c : Ch X n) :
    ClosedChain (part s n c) := by
  cases n with
  | zero => trivial
  | succ n =>
    change bd X n (c - s n (bd X n c)) = 0
    rw [map_sub, hs, sub_self]

private theorem part_eq (s : ∀ n, Ch X n →ₗ[ℚ] Ch X (n + 1))
    (n : ℕ) (c : Ch X n) (hc : ClosedChain c) : part s n c = c := by
  cases n with
  | zero => rfl
  | succ n =>
    change c - s n (bd X n c) = c
    change bd X n c = 0 at hc
    rw [hc, map_zero, sub_zero]

/-- Retract the rational singular complex of an arbitrary space onto its homology,
with the induced map on cycles given by singular homology functoriality. -/
theorem exists_retraction (X : Type*) [TopologicalSpace X] : Nonempty (Retraction X) := by
  choose s hs using boundary_section X
  choose r hr using fun n ↦ (cls (X := X) n).exists_rightInverse_of_surjective
    (LinearMap.range_eq_top.mpr (cls_surjective n))
  let R (n : ℕ) : SingularHomology ℚ X n →ₗ[ℚ] Ch X n :=
    ((K X).iCycles n).hom.comp (r n)
  let P (n : ℕ) : Ch X n →ₗ[ℚ] SingularHomology ℚ X n :=
    (cls n).comp (((K X).iCycles n).hom.leftInverse.comp (part s n))
  let H (n : ℕ) : Ch X n →ₗ[ℚ] Ch X (n + 1) :=
    (s n).comp (part s n - (R n).comp (P n))
  have hp (n : ℕ) (c : Ch X n) (z : Z X n) (hz : (K X).iCycles n z = part s n c) :
      P n c = cls n z := by
    change cls n (((K X).iCycles n).hom.leftInverse (part s n c)) = cls n z
    rw [← hz]
    exact congrArg (cls n) (LinearMap.leftInverse_apply_of_inj
      (LinearMap.ker_eq_bot.mpr ((ModuleCat.mono_iff_injective _).mp inferInstance)) z)
  have hpz (n : ℕ) (z : Z X n) : P n ((K X).iCycles n z) = cls n z :=
    hp n _ z (part_eq s n _ (closed_cycle n z)).symm
  have hpb (n : ℕ) (c : Ch X (n + 1)) : P n (bd X n c) = 0 := by
    rw [← cycles_bd, hpz]
    exact (cls_zero n _).mpr ⟨c, rfl⟩
  have hhom (n : ℕ) (c : Ch X n) : bd X n (H n c) = part s n c - R n (P n c) := by
    obtain ⟨z, hz⟩ := lift_closed _ (part_closed s hs n c)
    have hcls : cls n (z - r n (P n c)) = 0 := by
      rw [map_sub, ← hp n c z hz, sub_eq_zero]
      exact (LinearMap.congr_fun (hr n) (P n c)).symm
    obtain ⟨w, hw⟩ := (cls_zero n _).mp hcls
    have hw' : bd X n w = part s n c - R n (P n c) := by
      rw [← cycles_bd, hw, map_sub, hz]
      rfl
    change bd X n (s n (part s n c - R n (P n c))) = _
    rw [← hw', hs]
  refine ⟨⟨P, R, H, ?_, ?_, hpb, ?_, ?_, ?_⟩⟩
  · intro n z
    exact (hpz n (r n z)).trans (LinearMap.congr_fun (hr n) z)
  · intro n z
    exact closed_cycle n (r n z)
  · intro c
    rw [hhom, sub_add_cancel]
    rfl
  · intro n c
    have h : H n (bd X n c) = s n (bd X n c) := by
      have hcl : ClosedChain (bd X n c) := by
        rw [← cycles_bd]
        exact closed_cycle n _
      change s n (part s n (bd X n c) - R n (P n (bd X n c))) = _
      rw [hpb, map_zero, sub_zero, part_eq s n _ hcl]
    rw [hhom, h]
    change c - s n (bd X n c) - _ + _ + _ = _
    abel
  · intro f n c hc
    obtain ⟨z, rfl⟩ := lift_closed c hc
    let g := concreteSingularChainMap ℚ f
    have he : (K X).iCycles n (HomologicalComplex.cyclesMap g n z) =
        concreteMapChain ℚ f n ((K X).iCycles n z) :=
      congrArg (fun m : Z X n ⟶ (K X).X n ↦ m z) (HomologicalComplex.cyclesMap_i g n)
    rw [← he, hpz, hpz]
    exact cls_naturality f n z

end TopologyByExample.Lefschetz

end
end _Consolidated_001

-- Source: Lefschetz/Finite.lean
section _Consolidated_002

/-!
# Rational homology and covering dimension

Apply the approximation to the identity map. Arbitrary representatives
can be subdivided until they are small, so the approximating operator
surjects onto homology after projection. It uses finitely many simplices
in each degree and is zero on small chains above the dimension bound.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

open Metric

variable {X : Type*} [MetricSpace X] [CompactSpace X] {d : ℕ}

omit [CompactSpace X] in
theorem empty_homology [IsEmpty X] (n : ℕ) :
    Subsingleton (SingularHomology ℚ X n) := by
  obtain ⟨A⟩ := exists_retraction X
  constructor
  intro a b
  have h : A.rep n a = A.rep n b := by
    ext s
    exact isEmptyElim (s (.single 0))
  exact Function.LeftInverse.injective (A.proj_rep n) h

/-- For a compact locally contractible metric space of covering dimension at most d,
rational homology is finite-dimensional and vanishes in degrees greater than d. -/
theorem finite_homology (lc : LocallyContractibleSpace X) (hd : CoveringDimLe X d) (n : ℕ) :
    Module.Finite ℚ (SingularHomology ℚ X n) ∧
      (d < n → Subsingleton (SingularHomology ℚ X n)) := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he =>
    have := empty_homology (X := X) n
    exact ⟨inferInstance, fun _ ↦ this⟩
  | inr hne =>
    obtain ⟨A⟩ := exists_retraction X
    obtain ⟨m, P, r, δ, hδ, _, h, ho, hf⟩ :=
      choose_scheme lc (.id X) hd (le_max_left d (n + 1)) zero_lt_one
    have surj (z : SingularHomology ℚ X n) :
        ∃ c : Ch X n, (∀ s ∈ c.support, ∃ x, range s ⊆ ball x δ) ∧
          A.proj n (P.approx n c) = z := by
      obtain ⟨k, hk⟩ := (eventually_small_on hδ (A.rep n z).support).exists
      have hs := hk (A.rep n z) Finset.Subset.rfl
      refine ⟨_, hs, ?_⟩
      have hz := A.approx_class h hf n (by omega) k z hs
      rw [singularHomologyMap_id] at hz
      exact hz
    constructor
    · obtain ⟨t, ht⟩ := P.finite_approx n
      apply Module.Finite.of_fg_top
      refine Submodule.fg_def.mpr ⟨_, t.finite_toSet.image (fun s ↦ A.proj n (vec s)), ?_⟩
      apply Submodule.eq_top_iff'.mpr
      intro z
      obtain ⟨c, _, hc⟩ := surj z
      rw [← hc, expand (P.approx n c), map_sum]
      apply Submodule.sum_mem
      intro s hs
      rw [map_smul]
      exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨s, ht c hs, rfl⟩)
    · intro hn
      cases n with
      | zero => omega
      | succ j =>
        have hz (z : SingularHomology ℚ X (j + 1)) : z = 0 := by
          obtain ⟨c, hs, hc⟩ := surj z
          have hzero : P.approx (j + 1) c = 0 := by
            apply eq_on_support (P.approx (j + 1)) 0 (c := c)
            intro s hsc
            obtain ⟨x, hx⟩ := hs s hsc
            rw [P.approx_succ, P.boundary_zero j s, map_zero, LinearMap.zero_apply]
            rw [← ncard_coe_finset]
            exact (ncard_le_ncard (Control.nearby hx)).trans ((ho x).trans hn)
          rw [← hc, hzero, map_zero]
        exact ⟨fun a b ↦ (hz a).trans (hz b).symm⟩

end TopologyByExample.Lefschetz

end
end _Consolidated_002

-- Source: Lefschetz/Obstruction.lean
section _Consolidated_003

/-!
# The chain trace obstruction on small simplices

Compose the approximation with the homotopy to homology representatives.
Subdivide the resulting chains and the representatives to one common
depth so that they are small. On small simplices the homotopy identity
recovers the subdivided approximation, which misses its input. On large
simplices every term is small. In both cases the diagonal is zero, so
the alternating trace of the induced maps vanishes.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

variable {X : Type*} [MetricSpace X]

private theorem bd_sd (n k : ℕ) (c : Ch X (n + 1)) :
    bd X n (((sdSingular ℚ X (n + 1)) ^ k) c) =
      ((sdSingular ℚ X n) ^ k) (bd X n c) :=
  LinearMap.congr_fun (concreteBoundary_comp_sdSingular_pow ℚ X n k) c

private theorem separated_diagonal {n : ℕ} (k : ℕ) (s : Simplex X n) (c : Ch X n)
    (h : ∀ t ∈ c.support, Disjoint (range s) (range t)) :
    ((sdSingular ℚ X n) ^ k) c s = 0 := by
  by_contra hne
  obtain ⟨t, ht, hs⟩ := mem_image_support ((sdSingular ℚ X n) ^ k)
    (Finsupp.mem_support_iff.mpr hne)
  have hx : s (.single 0) ∈ range s := mem_range_self _
  exact disjoint_left.mp (h t ht) hx (sd_range t k s hs hx)

/-- A chain approximation missing its small input simplices has zero alternating trace.
Only the boundary identity on small simplices and the homology classes of sufficiently
subdivided representatives are needed. In particular the operator may be a difference
of approximations. -/
theorem chain_obstruction [CompactSpace X] {d : ℕ} {δ : ℝ} (hd : 0 < δ)
    (T : ∀ n, Ch X n →ₗ[ℚ] Ch X n)
    (D : ∀ n, Module.End ℚ (SingularHomology ℚ X n))
    (ht : ∀ n, FiniteOutput (T n)) (hz : ∀ n, d + 2 ≤ n → T n = 0)
    (hb : ∀ n (s : Simplex X (n + 1)), (∃ x, range s ⊆ Metric.ball x δ) →
      bd X n (T (n + 1) (vec s)) = T n (bd X n (vec s)))
    (hm : ∀ n (s : Simplex X n), (∃ x, range s ⊆ Metric.ball x δ) →
      ∀ t ∈ (T n (vec s)).support, Disjoint (range s) (range t))
    (hc : ∀ (A : Retraction X) (n : ℕ), n ≤ d → ∀ k (z : SingularHomology ℚ X n),
      (∀ s ∈ (((sdSingular ℚ X n) ^ k) (A.rep n z)).support,
        ∃ x, range s ⊆ Metric.ball x δ) →
      A.proj n (T n (((sdSingular ℚ X n) ^ k) (A.rep n z))) = D n z)
    (hfin : ∀ n, Module.Finite ℚ (SingularHomology ℚ X n))
    (hv : ∀ n, d < n → Subsingleton (SingularHomology ℚ X n)) :
    ∑ n ∈ Finset.range (d + 3), (-1 : ℚ) ^ n *
      LinearMap.trace ℚ (SingularHomology ℚ X n) (D n) = 0 := by
  obtain ⟨A⟩ := exists_retraction X
  let L (n : ℕ) := (A.hom n).comp (T n)
  have hl (n : ℕ) : FiniteOutput (L n) := (ht n).post _
  have hL (n : ℕ) (hn : d + 2 ≤ n) : L n = 0 := by
    simp only [L, hz n hn, LinearMap.comp_zero]
  obtain ⟨k, hk, hj⟩ := ((uniform_small hd L hl ⟨d + 2, hL⟩).and
    (uniform_rep A hd hfin hv)).exists
  let R (n : ℕ) := ((sdSingular ℚ X (n + 1)) ^ k).comp (L n)
  let p (n : ℕ) := (A.proj n).comp (T n)
  let j (n : ℕ) := ((sdSingular ℚ X n) ^ k).comp (A.rep n)
  have hp (n : ℕ) : D n = (p n).comp (j n) := by
    apply LinearMap.ext
    intro z
    by_cases hn : d < n
    · have := hv n hn
      exact Subsingleton.elim _ _
    · exact (hc A n (le_of_not_gt hn) k z (hj n z)).symm
  simp only [hp]
  refine supertrace (Simplex X) (bd X) R (fun n ↦ (hl n).post _)
    (fun n ↦ ↥(SingularHomology ℚ X n)) p j ?_ ?_ (d + 3)
    (fun n hn ↦ by simp [R, hL n (by omega)])
  · intro s
    have hs : ∃ x, range s ⊆ Metric.ball x δ := by
      refine ⟨s (.single 0), ?_⟩
      rintro _ ⟨t, rfl⟩
      rw [Subsingleton.elim t (.single 0)]
      exact Metric.mem_ball_self hd
    change (bd X 0 (((sdSingular ℚ X 1) ^ k) (A.hom 0 (T 0 (vec s)))) +
      ((sdSingular ℚ X 0) ^ k) (A.rep 0 (A.proj 0 (T 0 (vec s))))) s = 0
    rw [bd_sd, ← map_add, A.zero]
    exact separated_diagonal k s _ (hm 0 s hs)
  · intro n s
    by_cases hs : ∃ x, range s ⊆ Metric.ball x δ
    · change (bd X (n + 1) (((sdSingular ℚ X (n + 2)) ^ k)
          (A.hom (n + 1) (T (n + 1) (vec s)))) +
        ((sdSingular ℚ X (n + 1)) ^ k) (A.hom n (T n (bd X n (vec s)))) +
        ((sdSingular ℚ X (n + 1)) ^ k)
          (A.rep (n + 1) (A.proj (n + 1) (T (n + 1) (vec s))))) s = 0
      rw [bd_sd, ← hb n s hs, ← map_add, ← map_add, A.succ]
      exact separated_diagonal k s _ (hm _ _ hs)
    · have hsum {a b c : ℚ} (ha : a = 0) (hb : b = 0) (hc : c = 0) : a + b + c = 0 := by
        simp [ha, hb, hc]
      rw [Finsupp.add_apply, Finsupp.add_apply]
      refine hsum ?_ ?_ ?_
      · apply Finsupp.notMem_support_iff.mp
        intro ht
        obtain ⟨t, ht', i, he⟩ := mem_boundary ht
        obtain ⟨x, hx⟩ := hk _ _ t ht'
        apply hs
        rw [← he]
        refine ⟨x, ?_⟩
        rintro _ ⟨v, rfl⟩
        exact hx ⟨stdFaceMap i v, rfl⟩
      · exact Finsupp.notMem_support_iff.mp (fun ht ↦ hs (hk _ _ s ht))
      · exact Finsupp.notMem_support_iff.mp (fun ht ↦ hs (hj _ _ s ht))

/-- An approximation missing all its small input simplices forces zero Lefschetz number. -/
theorem obstruction [CompactSpace X] {d m : ℕ} {δ : ℝ} {r : ℕ → ℝ}
    {P : Scheme X m} {f : C(X, X)} (hd : 0 < δ)
    (h : Control P f (d + 1) r δ)
    (hf : ∀ x z, z ∈ Metric.ball x δ → dist (f z) (f x) < r 0)
    (hm : ∀ x, r (d + 1) + δ ≤ dist (f x) x)
    (hfin : ∀ n, Module.Finite ℚ (SingularHomology ℚ X n))
    (hv : ∀ n, d < n → Subsingleton (SingularHomology ℚ X n)) :
    number f = 0 := by
  rw [number_eq_sum f (d + 2) (fun n hn ↦ hv n (by omega))]
  refine chain_obstruction hd (Control.truncate P (d + 1))
    (fun n ↦ (singularHomologyMap ℚ f n).hom) ?_ ?_ h.chain (h.separate hm) ?_ hfin hv
  · intro n
    unfold Control.truncate
    split
    · exact P.finite_approx n
    · exact ⟨∅, fun _ ↦ by simp only [LinearMap.zero_apply, Finsupp.support_zero,
        Finset.empty_subset]⟩
  · exact fun n hn ↦ ite_eq_right (by omega)
  · intro A n hn k z hs
    rw [Control.truncate, ite_eq_left (show n ≤ d + 1 by omega)]
    exact A.approx_class h hf n (by omega) k z hs

end TopologyByExample.Lefschetz

end
end _Consolidated_003

-- Source: Lefschetz/FixedPoint.lean
section _Consolidated_004

/-!
# The Lefschetz fixed-point theorem

A fixed-point-free map of a compact metric space has a positive minimum
displacement. Use this as a bound on the approximation error to force
vanishing of the Lefschetz number. Compact CW complexes satisfy the
required dimension and local contractibility hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

variable {X : Type*} [MetricSpace X] [CompactSpace X] [hdim : FiniteDimensionalSpace X]

/-- Lefschetz fixed-point theorem for finite-dimensional locally contractible
compact metric spaces. -/
theorem lefschetz_of_locallyContractible (lc : LocallyContractibleSpace X)
    (f : C(X, X)) (hn : number f ≠ 0) : ∃ x, f x = x := by
  obtain ⟨d, hD⟩ := hdim.out
  have h := finite_homology lc hD
  cases isEmpty_or_nonempty X with
  | inl he =>
    have hz : (singularHomologyMap ℚ f 0).hom = 0 := by
      have := empty_homology (X := X) 0
      exact LinearMap.ext fun _ ↦ Subsingleton.elim _ _
    apply (hn _).elim
    rw [number_eq_sum f 0 (fun n _ ↦ empty_homology n)]
    simp [hz]
  | inr hne =>
    obtain ⟨x, _, hmin⟩ := isCompact_univ.exists_isMinOn univ_nonempty
      (f.continuous.dist continuous_id).continuousOn
    by_contra! hfree
    have hε : 0 < dist (f x) x := dist_pos.mpr (hfree x)
    obtain ⟨m, P, r, δ, hd, he, hc, _, hf⟩ :=
      choose_scheme lc f hD (Nat.le_succ d) hε
    exact hn (obstruction hd hc hf (fun y ↦ he.trans (hmin (mem_univ y)))
      (fun n ↦ (h n).1) (fun n ↦ (h n).2))

/-- A rationally acyclic compact metric space of finite covering dimension
has the fixed-point property if it is locally contractible. -/
theorem fixedPoint_of_locallyContractible [RationallyAcyclicSpace X]
    (lc : LocallyContractibleSpace X) : FixedPointProperty X := by
  refine ⟨fun f hf ↦ lefschetz_of_locallyContractible lc ⟨f, hf⟩ ?_⟩
  rw [number_acyclic]
  exact one_ne_zero

variable {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [CWComplexSpace Y]

/-- Compact CW complexes have finite-dimensional rational homology, zero
above some common bound. -/
theorem cw_finite_homology (Y : Type*) [TopologicalSpace Y] [CompactSpace Y] [CWComplexSpace Y] :
    ∃ d : ℕ, ∀ n, Module.Finite ℚ (SingularHomology ℚ Y n) ∧
      (d < n → Subsingleton (SingularHomology ℚ Y n)) := by
  have := CWComplexes.cw_compact_metrizable (X := Y)
  let := TopologicalSpace.metrizableSpaceMetric Y
  obtain ⟨d, hd⟩ := (CWComplexes.cw_compact_finiteDimensional (X := Y)).out
  exact ⟨d, finite_homology (cw_locallyContractibleSpace Y) hd⟩

/-- Lefschetz fixed-point theorem for compact CW complexes. -/
theorem lefschetz (f : C(Y, Y)) (hn : number f ≠ 0) : ∃ x, f x = x := by
  have := CWComplexes.cw_compact_metrizable (X := Y)
  let := TopologicalSpace.metrizableSpaceMetric Y
  have := CWComplexes.cw_compact_finiteDimensional (X := Y)
  exact lefschetz_of_locallyContractible (cw_locallyContractibleSpace Y) f hn

/-- Rationally acyclic compact CW complexes have the fixed-point property. -/
theorem fixedPoint (Y : Type*) [TopologicalSpace Y] [CompactSpace Y] [CWComplexSpace Y]
    [RationallyAcyclicSpace Y] : FixedPointProperty Y := by
  refine ⟨fun f hf ↦ lefschetz ⟨f, hf⟩ ?_⟩
  rw [number_acyclic]
  exact one_ne_zero

end TopologyByExample.Lefschetz

end
end _Consolidated_004
