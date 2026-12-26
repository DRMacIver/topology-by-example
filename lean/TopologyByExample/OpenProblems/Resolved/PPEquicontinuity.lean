/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PPTower
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Equicontinuity of translations by H for continuous pseudometrics

If equicontinuity fails, choose perturbations tₙ in shrinking
neighborhoods Wₙ of 1 and open sets Oₙ near the offending translators.
For y in Oₙ, the change at x is large under perturbation by tₙ but
small under all perturbations in Wₙ₊₁. At a cluster point z of the Oₙ
the change is therefore small for every t in the intersection K of
the Wₙ. Clustering the perturbed points in zxK contradicts this.

Using both multiplication orders gives the same conclusion for both
left and right translations.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Filter Set Topology

namespace TopologyByExample.OpenProblems.Resolved.PPCompletion

@[expose] public section

/-- Multiplication in either order. -/
structure Shift (G : Type) [Group G] [TopologicalSpace G] where
  /-- The operation used for translation. -/
  op : G → G → G
  cont : Continuous (fun p : G × G ↦ op p.1 p.2)
  assoc : ∀ a b c, op (op a b) c = op a (op b c)
  unit : ∀ x, op x 1 = x
  left : ∀ a, IsOpenMap (op a)
  right : ∀ b, IsOpenMap (fun a ↦ op a b)

/-- A bounded continuous pseudometric. -/
structure Gauge (G : Type) [TopologicalSpace G] where
  /-- Distance in the pseudometric. -/
  d : G → G → ℝ
  cont : Continuous (fun p : G × G ↦ d p.1 p.2)
  zero : ∀ a, d a a = 0
  symm : ∀ a b, d a b = d b a
  tri : ∀ a b c, d a c ≤ d a b + d b c
  bound : ∀ a b, d a b ≤ 1

variable {G : Type} [Group G] [TopologicalSpace G]

/-- Ordinary multiplication. -/
def forward [ContinuousMul G] : Shift G :=
  ⟨(· * ·), continuous_mul, mul_assoc, mul_one, isOpenMap_mul_left, isOpenMap_mul_right⟩

/-- Multiplication with arguments interchanged. -/
def backward [ContinuousMul G] : Shift G :=
  ⟨fun x y ↦ y * x, continuous_snd.mul continuous_fst,
    fun _ _ _ ↦ (mul_assoc _ _ _).symm, one_mul, isOpenMap_mul_right, isOpenMap_mul_left⟩

variable (A : Tower G) (S : Shift G) (D : Gauge G) (x : G) {ε : ℝ}

private theorem shrink [RegularSpace G] (hp : 0 < ε)
    (bad : ∀ W : Set G, IsOpen W → 1 ∈ W →
      ∃ h ∈ A.H, ∃ t ∈ W, ε ≤ D.d (S.op h x) (S.op (S.op h x) t)) :
    ∃ (W O : ℕ → Set G) (t : ℕ → G),
      (∀ n, IsOpen (W n) ∧ (1 : G) ∈ W n ∧ W n ⊆ A.V n) ∧
      (∀ n, closure (W (n + 1)) ⊆ W n) ∧
      (∀ n, ∀ a ∈ W (n + 1), ∀ b ∈ W (n + 1), S.op a b ∈ W n) ∧
      (∀ n, t n ∈ W n) ∧
      (∀ n, IsOpen (O n) ∧ (O n).Nonempty ∧ O n ⊆ A.V n) ∧
      (∀ n, ∀ y ∈ O n, ε / 2 < D.d (S.op y x) (S.op (S.op y x) (t n))) ∧
      (∀ n, ∀ y ∈ O n, ∀ b ∈ W (n + 1), D.d (S.op y x) (S.op (S.op y x) b) < ε / 8) := by
  let N := {U : Set G // IsOpen U ∧ (1 : G) ∈ U}
  let F (y b : G) := D.d (S.op y x) (S.op (S.op y x) b)
  have hx : Continuous (fun p : G × G ↦ S.op p.1 x) :=
    S.cont.comp (continuous_fst.prodMk continuous_const)
  have hc : Continuous (fun p : G × G ↦ F p.1 p.2) :=
    D.cont.comp (hx.prodMk (S.cont.comp (hx.prodMk continuous_snd)))
  have step (n : ℕ) (U : N) : ∃ (L : N) (O : Set G) (t : G),
      L.val ⊆ A.V (n + 1) ∧ closure L.val ⊆ U.val ∧
      (∀ a ∈ L.val, ∀ b ∈ L.val, S.op a b ∈ U.val) ∧ t ∈ U.val ∧
      (IsOpen O ∧ O.Nonempty ∧ O ⊆ A.V n) ∧
      (∀ y ∈ O, ε / 2 < F y t) ∧ (∀ y ∈ O, ∀ b ∈ L.val, F y b < ε / 8) := by
    obtain ⟨h, hh, t, ht, hl⟩ := bad U.val U.property.1 U.property.2
    obtain ⟨R, hR, hRc, hRU⟩ := exists_mem_nhds_isClosed_subset
      (U.property.1.mem_nhds U.property.2)
    obtain ⟨P, T, hP, h1, hT, h2, hPT⟩ := mem_nhds_prod_iff'.mp
      (S.cont.continuousAt (x := ((1 : G), (1 : G)))
        (by change R ∈ 𝓝 (S.op 1 1); rwa [S.unit]))
    have h0 : F h 1 < ε / 8 := by rw [show F h 1 = 0 by simp [F, S.unit, D.zero]]; positivity
    obtain ⟨Y, B, hY, hy, hB, hb, hYB⟩ := mem_nhds_prod_iff'.mp
      (hc.continuousAt (x := (h, (1 : G))) (gt_mem_nhds h0))
    let W := A.V (n + 1) ∩ interior R ∩ (P ∩ T ∩ B)
    have hw : IsOpen W :=
      ((A.opened _).inter isOpen_interior).inter ((hP.inter hT).inter hB)
    have he : (1 : G) ∈ W := ⟨⟨A.one _, mem_interior_iff_mem_nhds.mpr hR⟩, ⟨h1, h2⟩, hb⟩
    let O := A.V n ∩ Y ∩ {y | ε / 2 < F y t}
    have ho : IsOpen O := ((A.opened _).inter hY).inter
      (isOpen_lt continuous_const (hc.comp (continuous_id.prodMk continuous_const)))
    have hh' : h ∈ O := ⟨⟨(A.mem h).mp hh _, hy⟩, lt_of_lt_of_le (by linarith) hl⟩
    exact ⟨⟨W, hw, he⟩, O, t, fun _ h ↦ h.1.1,
      (closure_minimal (s := W) (fun _ h ↦ interior_subset h.1.2) hRc).trans hRU,
      fun a ha b h ↦ hRU (hPT (a := (a, b)) ⟨ha.2.1.1, h.2.1.2⟩), ht,
      ⟨ho, ⟨h, hh'⟩, fun _ h ↦ h.1.1⟩, fun _ h ↦ h.2,
      fun y h b h' ↦ hYB (a := (y, b)) ⟨h.1.2, h'.2.2⟩⟩
  choose L O t hs hcl hm ht ho hu hd using step
  let W : ℕ → N := Nat.rec ⟨A.V 0, A.opened 0, A.one 0⟩ L
  refine ⟨fun n ↦ (W n).val, fun n ↦ O n (W n), fun n ↦ t n (W n),
    fun n ↦ ⟨(W n).property.1, (W n).property.2, ?_⟩, fun n ↦ hcl n (W n),
    fun n ↦ hm n (W n), fun n ↦ ht n (W n), fun n ↦ ho n (W n),
    fun n ↦ hu n (W n), fun n ↦ hd n (W n)⟩
  cases n with
  | zero => exact Subset.rfl
  | succ n => exact hs n (W n)

theorem equicont [RegularSpace G] (hp : 0 < ε) :
    ∀ᶠ y in 𝓝 x, ∀ h ∈ A.H, D.d (S.op h x) (S.op h y) < ε := by
  have good : ∃ W : Set G, IsOpen W ∧ 1 ∈ W ∧
      ∀ h ∈ A.H, ∀ t ∈ W, D.d (S.op h x) (S.op (S.op h x) t) < ε := by
    by_contra! bad
    obtain ⟨W, O, t, hw, hcl, hm, ht, ho, hu, hd⟩ := shrink A S D x hp bad
    have anti : Antitone W := antitone_nat_of_succ_le fun n ↦ subset_closure.trans (hcl n)
    obtain ⟨z, -, hz⟩ := A.cluster O ho
    let c := S.op z x
    let r (y : G) := S.op y x
    have hr : Continuous r := S.cont.comp (continuous_id.prodMk continuous_const)
    let g (a : G) := D.d c (S.op c a)
    have hg : Continuous g := D.cont.comp
      (continuous_const.prodMk (S.cont.comp (continuous_const.prodMk continuous_id)))
    have bound (a : G) (ha : ∀ n, a ∈ W n) : g a ≤ ε / 8 := by
      let f (y : G) := D.d (r y) (S.op (r y) a)
      have hf : Continuous f := D.cont.comp
        (hr.prodMk (S.cont.comp (hr.prodMk continuous_const)))
      by_contra! h
      obtain ⟨n, y, hy, hy'⟩ := (hz {y | ε / 8 < f y}
        (isOpen_lt continuous_const hf) h).nonempty
      exact (not_lt_of_ge (hd n y hy' a (ha _)).le) hy
    have piece (j : ℕ) :
        ∃ B : Set G, IsOpen B ∧ B.Nonempty ∧ B ⊆ W j ∧ ∀ b ∈ B, ε / 4 < g b := by
      let P := r ⁻¹' (S.op c '' W (j + 1)) ∩ {y | D.d c (r y) < ε / 8}
      have hP : IsOpen P := ((S.left _ _ (hw _).1).preimage hr).inter
        (isOpen_lt (D.cont.comp (continuous_const.prodMk hr)) continuous_const)
      have he : z ∈ P := ⟨⟨1, (hw _).2.1, S.unit c⟩,
        show D.d c c < ε / 8 by rw [D.zero]; positivity⟩
      obtain ⟨n, ⟨y, hy, hy'⟩, hn⟩ := (hz P hP he).exists_gt j
      let R := (fun a ↦ S.op a (t n)) '' (r '' (P ∩ O n))
      have hR : IsOpen R := S.right _ _ (S.right _ _ (hP.inter (ho n).1))
      have hc : Continuous (S.op c) := S.cont.comp (continuous_const.prodMk continuous_id)
      refine ⟨W j ∩ S.op c ⁻¹' R, (hw _).1.inter (hR.preimage hc), ?_,
        inter_subset_left, ?_⟩
      · obtain ⟨a, ha, hey⟩ := hy.1
        refine ⟨S.op a (t n), hm _ _ ha _ (anti hn (ht n)), ?_⟩
        exact ⟨r y, ⟨y, ⟨hy, hy'⟩, rfl⟩, by rw [← hey]; exact S.assoc c a (t n)⟩
      · rintro b ⟨-, _, ⟨u, ⟨hu', hmem⟩, rfl⟩, eq⟩
        change ε / 4 < D.d c (S.op c b)
        rw [← eq]
        have hl : D.d (r u) (S.op (r u) (t n)) > ε / 2 := hu n _ hmem
        have hs : D.d c (r u) < ε / 8 := hu'.2
        have htri := D.tri (r u) c (S.op (r u) (t n))
        rw [D.symm (r u) c] at htri
        linarith
    choose B hb hb' hs hlarge using piece
    obtain ⟨a, -, ha⟩ := A.cluster B fun j ↦ ⟨hb j, hb' j, (hs j).trans (hw j).2.2⟩
    have small := bound a (cluster_mem hcl hs ha)
    obtain ⟨j, b, hl, hm'⟩ := (ha {b | g b < ε / 4} (isOpen_lt hg continuous_const)
      (show g a < ε / 4 by linarith)).nonempty
    exact (not_lt_of_ge (hlarge j b hm').le) hl
  obtain ⟨W, hw, he, hg⟩ := good
  have h : S.op x '' W ∈ 𝓝 x := (S.left _ _ hw).mem_nhds ⟨1, he, S.unit x⟩
  filter_upwards [h] with y hy
  obtain ⟨a, ha, rfl⟩ := hy
  exact fun b hb ↦ by rw [← S.assoc]; exact hg b hb a ha

end

end TopologyByExample.OpenProblems.Resolved.PPCompletion
