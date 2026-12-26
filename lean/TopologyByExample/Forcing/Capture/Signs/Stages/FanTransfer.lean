/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Images
public import TopologyByExample.Forcing.Capture.Signs.Letters.GuidedProjection
public import TopologyByExample.Forcing.Capture.Signs.Stages.FanEstimate
public import TopologyByExample.Forcing.Capture.Signs.Models.ExpandedCodes
import TopologyByExample.Forcing.Examples.CohenGaps

/-!
# Projections of exams at a stem respect the signs

At a stem of a fan, a projection of an exam of an elementary submodel is compared with
the limit of the same exam after an arithmetic permutation of its variables. The two series
have the same value at any signs of the labels. Bounds on the variables needed for
the permuted exam are names of natural numbers in the submodel, so the upper bounds on
the values pass to the projection.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan.Labelling.Inside

open TransitiveModel Elementary CaptureFrame CaptureTraces CaptureIteration CaptureEvents
open Capture.Trace CaptureSmall CaptureSmall.Germ CaptureSmall.Walsh Filter ForcingPoset Topology
open Program Language

variable {M : CTM.{u}} {F : System M.carrier}
  {S X T A B E D f s t x y z θ N δ T' L Z : ZFSet.{u}}
  {p : Labelling F S X (tests M.carrier X S) T} (h : p.Inside θ N T' L)
  (hst : Stored M.carrier S (tests M.carrier X S)) (hT : PartitionTight.primSet ∈ N)

include h

/-- The array listing the natural numbers belongs to the submodel. -/
theorem exists_numerals : ∃ W ∈ N, Germ.Array S (tests M.carrier X S) W ∧
    ∀ t ∈ S, ∀ j, seq W t j = zfNat j := by
  have hk := h.forcing.toElemModel
  have fr := h.base.frame h.sections
  have hw : ∃ W ∈ HThetaSpace M.carrier θ, W ∈ tests M.carrier X S ∧
      ZFSet.IsFunc (ZFSet.prod S ZFSet.omega) S W ∧
      ∀ t ∈ S, ∀ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair t j) j ∈ W := by
    obtain ⟨W, hW, hh⟩ := array_of_listing fr.alg fr.naturals (G := fun _ l y ↦ l = y)
      ⟨by trace_def fr.alg, fun x hx l hl ↦ ⟨l, ⟨fr.alg.nat hl, rfl⟩, fun y hy ↦ hy.2.symm⟩⟩
    exact ⟨W, hk.down (hk.member h.algebra) hW.mem, hW.mem, hW.func, fun t ht j hj ↦
      (hW.at_iff ht hj).mpr (hh t ht j hj).symm⟩
  obtain ⟨W, hWN, hWB, hfun, hh⟩ : ∃ W ∈ N, W ∈ tests M.carrier X S ∧
      ZFSet.IsFunc (ZFSet.prod S ZFSet.omega) S W ∧
      ∀ t ∈ S, ∀ j ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair t j) j ∈ W := by
    have h₁ := h.space
    have h₂ := h.algebra
    have h₃ := hk.omega_in
    have h₄ := hk.prod_mem h₁ h₃
    generalize ZFSet.prod S ZFSet.omega = D at h₄ hw ⊢
    generalize ZFSet.omega = O at h₃ hw ⊢
    generalize tests M.carrier X S = B at h₂ hw ⊢
    elem_witness [rnd_pureDelta0_pairPairMem]
    exact hw
  have hW : Germ.Array S (tests M.carrier X S) W := ⟨hWB, hfun⟩
  exact ⟨W, hWN, hW, fun t ht j ↦ (hW.at_iff ht (zfNat_mem_omega j)).mp (hh t ht _
    (zfNat_mem_omega j))⟩

include hst hT

/-- A bound on the variables of one series of an exam of the submodel is a name. -/
theorem exists_support (hE : E ∈ N) (hEn : Named F.poset S (tests M.carrier X S) E)
    (ht : t ∈ S) (q : Fraction) (r n : ℕ) : ∃ (a : F.poset.ElementName T) (D : ZFSet.{u}),
      a.Realizes D ∧ ∀ x : F.poset.Generics,
        a.eval x = zfNat (support q (exam (eval S E x.val) t) r n) := by
  have hk := h.forcing.toElemModel
  obtain ⟨W, hWN, hW, hWj⟩ := h.exists_numerals
  have hWS := (h.base.algebra h.sections).sub hW.mem
  have he (x : F.poset.Generics) : eval S (ZFSet.prod F.poset.P W) x.val = W := by
    ext z
    rw [(const_code F.poset (hk.inside hWN) hWS).eval_iff, happens_const x.property.toIsFilter]
  have hc : ExamCodes F.poset X S T (ZFSet.prod F.poset.P W) E := by
    refine ⟨⟨const_code F.poset (hk.inside hWN) hWS, fun x ↦ ?_, fun x t ht j ↦ ?_⟩,
      fun x t ht i j hij ↦ ?_, hEn⟩
    · rw [he x]
      exact ⟨h.base.tests_mono (W := (M.extend _ x.property).carrier)
        (subset_genericExtension _ x.property.one_mem) hW.mem, hW.func⟩
    · rw [he x, hWj t ht]
      exact h.naturals (zfNat_mem_omega j)
    rw [he x, hWj t ht, hWj t ht] at hij
    exact zfNat_injective hij
  obtain ⟨U, hU, V, -, hch⟩ := hc.expand_mem h.forcing (h.base.frame h.sections) h.algebra hst
    h.space hT (hk.prod_mem h.forcing.points hWN) hE (positioned_support q) r
  have hUc := hch.array h.base h.sections h.later hc.labels hc.table
  obtain ⟨v, -, -, -, hv⟩ := h.exists_parameters hUc
  refine ⟨_, _, (hv t ht n).1, fun x ↦ ?_⟩
  rw [(hv t ht n).2, (hch.result h.base h.sections h.later hc.labels hc.table x).index t ht n,
    he x, hWj t ht]

variable (hW : ∀ s hs, (p.node s hs).Within θ N δ T' Z) (hZ : Z ∈ M.carrier)

include hW hZ

/-- A projection of an exam of the submodel at a stem respects the signs. -/
theorem respects {k U : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega)
    (hU : ∀ q, q ∈ U ↔ q ∈ F.poset.P ∧ F.Stem q s) (hlaw : LabelLaw F.poset T T' U L k)
    (hread : ∀ E ∈ M.carrier, E ⊆ ZFSet.prod F.poset.P T → ∀ y ∈ T',
      LabelAt L k E y ↔ p.Computes E s y)
    (hA : A ∈ N) (hB : B ∈ N) (hAB : ExamCodes F.poset X S T A B) (ht : t ∈ S) {r : ℕ}
    {u : ℕ ↪ ZFSet.{u}} {G : ℕ → Series ℕ} {D : F.poset.ConeBasis U.toSet}
    (g : GuidedProjection D.filter T T' L k (hAB.list ht) (examRow F.poset S B t r) u G)
    {n d : ℕ} {C b : ℝ} (hw : ∀ᶠ x in D.filter, Weight (examRow F.poset S B t r x n) d C)
    (hv : ∀ᶠ x in D.filter,
      value (examRow F.poset S B t r x n) (assignment Z ∘ hAB.list ht x) ≤ b) :
    value (G n) (assignment Z ∘ u) ≤ b := by
  have hDf : D.filter = (F.basis hs).filter := by
    ext R
    change (∀ᶠ x in _, x ∈ R) ↔ ∀ᶠ x in _, x ∈ R
    rw [D.eventually_iff, (F.basis hs).eventually_iff]
    exact exists_congr fun q ↦ and_congr_left fun _ ↦ hU q
  have hsec := h.later
  obtain ⟨A', hA', E, hE, hch⟩ := hAB.expand_mem h.forcing (h.base.frame h.sections) h.algebra hst
    h.space hT hA hB positioned_order r
  have hAc := hch.array h.base h.sections hsec hAB.labels hAB.table
  have hEn := hch.named h.base h.sections hsec hAB.labels hAB.table
  have hres x := hch.result h.base h.sections hsec hAB.labels hAB.table x
  let w (x : F.poset.Generics) := order (exam (eval S B x.val) t) r
  have hwb x : Function.Bijective (w x) := order_bijective
  let c (x : F.poset.Generics) : Series ℕ := fun m ↦ examRow F.poset S B t r x n (m.image (w x))
  have hseq (x : F.poset.Generics) j : seq (eval S A' x.val) t j = hAB.list ht x (w x j) :=
    (hres x).index t ht j
  have hcE (x : F.poset.Generics) : c x = matrix (exam (eval S E x.val) t) r n :=
    funext fun m ↦ ((hres x).coeff ht r n m).symm
  have hc (x : F.poset.Generics) m q :
      Happens E x.val (ZFSet.pair t (entry (r, n, m) q)) ↔ fraction q < c x m :=
    hEn.toCode.eval_iff.symm.trans ((hres x).compare t ht r n m q)
  have hinj (x : F.poset.Generics) : Function.Injective (seq (eval S A' x.val) t) := fun i j he ↦ by
    rw [hseq, hseq] at he
    exact (hwb x).injective ((hAB.list ht x).injective he)
  have hcw x : Weight (c x) d C ↔ Weight (examRow F.poset S B t r x n) d C :=
    weight_reorder (hwb x)
  have hL : ∀ ε > 0, ∃ K : ℕ, ∀ x, Weight (c x) d C → ∀ m, ε ≤ |c x m| → m ⊆ Finset.range K := by
    intro ε hε
    obtain ⟨K, hK⟩ := order_bounded n d C hε
    exact ⟨K, fun x hx ↦ hK _ r ((hcw x).mp hx)⟩
  have hat : F.AtStem s fun x ↦ Weight (c x) d C ∧
      value (c x) (assignment Z ∘ seq (eval S A' x.val) t) ≤ b := by
    refine (System.atStem_iff hs).mpr (hDf ▸ (hw.and hv).mono fun x hx ↦ ⟨(hcw x).mpr hx.1, ?_⟩)
    have : assignment Z ∘ seq (eval S A' x.val) t =
        (assignment Z ∘ hAB.list ht x) ∘ w x := funext fun j ↦ congrArg _ (hseq x j)
    rw [this, value_reorder (hwb x)]
    exact hx.2
  have hatw : F.AtStem s fun x ↦ Weight (c x) d C := by
    obtain ⟨q, hq, hqs, hh⟩ := hat
    exact ⟨q, hq, hqs, fun x hx ↦ (hh x hx).1⟩
  obtain ⟨v, -, -, -, hv'⟩ := h.exists_parameters hAc
  choose l hl hl' using fun j ↦ p.total (hv' t ht j).1 hs
  have hlim := coefficient_tendsto hs hEn.toCode h.base.mem_S
    (e := fun m q ↦ ZFSet.pair t (entry (r, n, m) q)) (fun m q ↦ h.base.domain.pair ht
      ((language (h.base.frame h.sections)).arg ((r, n, m), q))) hc hatw
  set H : Series ℕ := fun m ↦ amount fun q ↦ F.AtStem s fun x ↦
    Happens E x.val (ZFSet.pair t (entry (r, n, m) q))
  have hbound : value H (assignment Z ∘ l) ≤ b := by
    refine le_of_forall_pos_le_add fun ε hε ↦ ?_
    obtain ⟨q, hq, hq'⟩ := between.mp (half_pos hε)
    obtain ⟨a, D', ha, hK⟩ := h.exists_support hst hT hE hEn ht q r n
    have := h.bound_add hW hZ hA' hAc ht hinj hE hEn hc hL ha (ε := fraction q) (b := b)
      (fun x hx ↦ ⟨_, hK x, by rw [hcE] at hx ⊢; exact support_spec hq hx⟩) hs hl' hlim hat
    linarith
  have hli : Function.Injective l := fun i j he ↦ by
    obtain ⟨x, hx⟩ := ((System.atStem_iff hs).mp
      ((p.eq_iff (hv' t ht i).1 (hv' t ht j).1 (hl' i) (hl' j)).mp he)).exists
    rw [(hv' t ht i).2, (hv' t ht j).2] at hx
    exact hinj x hx
  have hcan : carry u (G n) = carry ⟨l, hli⟩ H := by
    refine Projects.canonical (D := D.filter) (F := fun x ↦ examRow F.poset S B t r x n)
      (g.projects n) (τ := imageVar w) (fun m ↦ hDf ▸ hlim m) (g.tight n) (fun ε hε ↦ ?_)
      fun m n ↦ eventually_image_eq fun i _ j _ ↦ ?_
    · obtain ⟨K, hK⟩ := order_bounded n d C hε
      refine ⟨(Finset.range K).powerset, hw.mono fun x hx m hm ↦ ?_⟩
      obtain ⟨m, rfl⟩ := exists_image_eq (hwb x).surjective m
      exact ⟨m, Finset.mem_powerset.mpr (hK _ r hx m hm), rfl⟩
    have hR := (hv' t ht j).1
    have hy := h.range _ hR.code.mem _ _ (hl' j)
    have hd : D.Decides := fun a ↦ hDf ▸ F.decides hs a
    refine (g.compare_name hd hlaw _ hR hy ((hread _ hR.code.mem hR.code.sub _ hy).mpr (hl' j))
      i).mono fun x hx ↦ ?_
    rw [(hv' t ht j).2, hseq, (hAB.list ht x).injective.eq_iff] at hx
    exact eq_comm.trans (hx.trans eq_comm)
  rw [← value_carry, hcan, value_carry]
  exact hbound

end TopologyByExample.Forcing.CaptureFan.Labelling.Inside
