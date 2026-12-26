/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.SampleArithmetic
public import TopologyByExample.Forcing.Capture.Signs.Letters.RationalLimit
public import TopologyByExample.Forcing.Capture.Signs.Stages.NameArithmetic
public import TopologyByExample.Forcing.Capture.Signs.Small.Selecting
public import TopologyByExample.Forcing.Capture.Signs.Models.SelectedExam

/-!
# Permutations of positions and finite parts of a series

The positions of the variables of an exam can be permuted, by an arithmetic
choice, so that in each series of bounded weight the coefficients above a
threshold use the variables from a fixed finite set. A second arithmetic choice
bounds the variables needed for all but a small part of the weight of a series.
The value at a limit of series whose small parts have a common bound is
controlled by the values of the series.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open Filter Topology Program Language Walsh

namespace Walsh

/-- A permutation of the variables which puts those of large coefficients first. -/
def order (e : Exam ℕ) (r : ℕ) : ℕ → ℕ :=
  selectVar id (matrix e r) ∘ retain (selectVar id (matrix e r))

variable {e : Exam ℕ} {r n d : ℕ} {C ε : ℝ}

private theorem select_infinite : (Set.range (selectVar id (matrix e r))).Infinite :=
  Set.infinite_univ.mono fun i _ ↦ ⟨Nat.pair 0 i, selectVar_basic ..⟩

/-- The order of the variables has no repetitions and omits none. -/
theorem order_bijective : Function.Bijective (order e r) := by
  refine ⟨(retain_spec select_infinite).1, fun i ↦ ?_⟩
  obtain ⟨j, hj⟩ := (retain_spec (select_infinite (e := e) (r := r))).2 (Nat.pair 0 i)
  exact ⟨j, hj.trans (selectVar_basic ..)⟩

/-- An entry of a list occurs among the first occurrences no later than in the list. -/
theorem retain_le {L : Type*} (p : ℕ → L) (j : ℕ) : ∃ i ≤ j, p (retain p i) = p j := by
  classical
  have h : ∃ k, p k = p j := ⟨j, rfl⟩
  have hf : ∀ m < Nat.find h, p m ≠ p (Nat.find h) := fun m hm he ↦
    Nat.find_min h hm (he.trans (Nat.find_spec h))
  refine ⟨_, (Nat.count_le (p := fun n ↦ ∀ m < n, p m ≠ p n)).trans (Nat.find_min' h rfl), ?_⟩
  unfold retain
  rw [Nat.nth_count (p := fun n ↦ ∀ m < n, p m ≠ p n) hf]
  exact Nat.find_spec h

/-- The large coefficients use a bounded set of positions, uniformly for all exams. -/
theorem order_bounded (n d : ℕ) (C : ℝ) (hε : 0 < ε) :
    ∃ L : ℕ, ∀ (e : Exam ℕ) (r : ℕ), Weight (matrix e r n) d C →
      ∀ s : Finset ℕ, ε ≤ |matrix e r n (s.image (order e r))| → s ⊆ Finset.range L := by
  obtain ⟨t, ht⟩ := selectVar_finite (D := 𝓟 {x : Exam ℕ × ℕ | Weight (matrix x.1 x.2 n) d C})
    (F := fun x ↦ matrix x.1 x.2) (n := n) (d := d) (C := C) (eventually_principal.mpr fun _ h ↦ h)
    (fun _ ↦ id) ε hε
  rw [eventually_principal] at ht
  refine ⟨t.sup id + 1, fun e r hw s hs i hi ↦ ?_⟩
  obtain ⟨j, hj, he⟩ := Finset.mem_image.mp (ht (e, r) hw _ hs (Finset.mem_image_of_mem _ hi))
  obtain ⟨k, hk, he'⟩ := retain_le (selectVar id (matrix e r)) j
  obtain rfl : k = i := order_bijective.injective (he'.trans he)
  exact Finset.mem_range.mpr (Nat.lt_succ_of_le (hk.trans (Finset.le_sup (f := id) hj)))

variable {w : ℕ → ℕ} {f : Series ℕ}

/-- Every finite set is the image of a finite set under a permutation. -/
theorem exists_image_eq (hw : Function.Surjective w) (m : Finset ℕ) :
    ∃ m' : Finset ℕ, m'.image w = m := by
  refine ⟨m.image (Function.surjInv hw), ?_⟩
  rw [Finset.image_image, (Function.rightInverse_surjInv hw).comp_eq_id, Finset.image_id]

/-- A permutation of the positions preserves the weight. -/
theorem Weight.reorder (hf : Weight f d C) (hw : Function.Injective w) :
    Weight (fun m ↦ f (m.image w)) d C := by
  have h := hf.pull ⟨w, hw⟩
  simp only [Finset.map_eq_image] at h
  exact h

/-- A permutation of the positions does not change bounds on the weight. -/
theorem weight_reorder (hw : Function.Bijective w) :
    Weight (fun m ↦ f (m.image w)) d C ↔ Weight f d C := by
  refine ⟨fun h ↦ ?_, fun h ↦ h.reorder hw.injective⟩
  let e := Equiv.ofBijective w hw
  have := h.reorder (w := e.symm) e.symm.injective
  convert this using 2 with m
  rw [Finset.image_image]
  have : w ∘ e.symm = id := funext e.apply_symm_apply
  rw [this, Finset.image_id]

/-- A permutation of the positions preserves the value. -/
theorem value_reorder (hw : Function.Bijective w) (f : Series ℕ) (z : ℕ → Bool) :
    value (fun m ↦ f (m.image w)) (z ∘ w) = value f z := by
  let p : ℕ ↪ ℕ := ⟨w, hw.injective⟩
  have h : carry p (fun m ↦ f (m.image w)) = f := by
    funext a
    obtain ⟨b, rfl⟩ := exists_image_eq hw.surjective a
    have h := carry_map p (fun m ↦ f (m.image w)) b
    rw [Finset.map_eq_image] at h
    exact h
  exact (value_carry p _ z).symm.trans (congrArg (value · z) h)

/-- The part of a series in the first variables. -/
def below (K : ℕ) (f : Series ℕ) : Series ℕ :=
  fun m ↦ if m ⊆ Finset.range K then f m else 0

/-- The value of the part in the first variables is a finite sum. -/
theorem value_below (K : ℕ) (f : Series ℕ) (z : ℕ → Bool) :
    value (below K f) z = ∑ m ∈ (Finset.range K).powerset, f m * char m z := by
  unfold value below
  rw [tsum_eq_sum (s := (Finset.range K).powerset) fun m hm ↦ by
    rw [ite_eq_right (mt Finset.mem_powerset.mpr hm), zero_mul]]
  exact Finset.sum_congr rfl fun m hm ↦ by rw [ite_eq_left (Finset.mem_powerset.mp hm)]

/-- The first variables carry almost all of the weight. -/
theorem Weight.exists_below (hf : Weight f d C) (hε : 0 < ε) : ∃ K, Trims f (below K f) ε := by
  obtain ⟨P, hP⟩ := hf.exists_trim hε
  refine ⟨(P.sup Prod.fst).sup id + 1, fun m ↦ ?_, fun s ↦ ?_⟩
  · unfold below
    split
    · exact le_rfl
    simp
  refine (Finset.sum_le_sum fun m _ ↦ ?_).trans (hP.error s)
  unfold below
  split
  · simp
  next h =>
  have h₀ : coefficients P m = 0 := Finset.sum_eq_zero fun a ha ↦ ite_eq_right fun he ↦ h fun i hi ↦
    Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.le_sup (f := id)
      ((Finset.le_sup (f := Prod.fst) ha) (he.symm.subset hi))))
  rw [h₀]

section Limit

variable {α : Type*} {D : Filter α} [D.NeBot] {F : α → Series ℕ} {G : Series ℕ}

/-- The limit of series of bounded weight has the same bound. -/
theorem limit_weight (hw : ∀ᶠ x in D, Weight (F x) d C)
    (hG : ∀ m, Tendsto (fun x ↦ F x m) D (𝓝 (G m))) : Weight G d C := by
  refine ⟨fun m hm ↦ ?_, fun s ↦ ?_⟩
  · exact tendsto_nhds_unique (hG m)
      (tendsto_const_nhds.congr' (hw.mono fun x hx ↦ (hx.degree m hm).symm))
  exact le_of_tendsto (tendsto_finsetSum s fun m _ ↦ (hG m).abs) (hw.mono fun x hx ↦ hx.cost s)

/-- An upper bound on the values passes to the limit, up to the common error. -/
theorem limit_value {K : ℕ} {z : α → ℕ → Bool} {y : ℕ → Bool} {b : ℝ}
    (hw : ∀ᶠ x in D, Weight (F x) d C) (hG : ∀ m, Tendsto (fun x ↦ F x m) D (𝓝 (G m)))
    (hK : ∀ᶠ x in D, Trims (F x) (below K (F x)) ε) (hz : ∀ i, ∀ᶠ x in D, z x i = y i)
    (hb : ∀ᶠ x in D, value (F x) (z x) ≤ b) : value G y ≤ b + 2 * ε := by
  have hb' (m) : Tendsto (fun x ↦ below K (F x) m) D (𝓝 (below K G m)) := by
    unfold below
    split
    · exact hG m
    exact tendsto_const_nhds
  have hT : Trims G (below K G) ε := by
    refine ⟨fun m ↦ ?_, fun s ↦ ?_⟩
    · unfold below
      split
      · exact le_rfl
      simp
    exact le_of_tendsto (tendsto_finsetSum s fun m _ ↦ ((hG m).sub (hb' m)).abs)
      (hK.mono fun x hx ↦ hx.error s)
  have hv : Tendsto (fun x ↦ value (below K (F x)) (z x)) D (𝓝 (value (below K G) y)) := by
    simp only [value_below]
    refine tendsto_finsetSum _ fun m _ ↦ (hG m).mul (tendsto_const_nhds.congr' ?_)
    filter_upwards [m.finite_toSet.eventually_all.mpr fun i _ ↦ hz i] with x hx
    exact (Finset.prod_congr rfl fun i hi ↦ congrArg sign (hx i hi)).symm
  have h₁ := (abs_le.mp (hT.eval (limit_weight hw hG) y)).2
  have h₂ : value (below K G) y ≤ b + ε := by
    refine le_of_tendsto hv ?_
    filter_upwards [hw, hK, hb] with x h₁ h₂ h₃
    linarith [(abs_le.mp (h₂.eval h₁ (z x))).1]
  linarith

end Limit

/-- A bound on the variables needed up to the error `q`. -/
def support (q : Fraction) (e : Exam ℕ) (r n : ℕ) : ℕ :=
  Nat.nth (fun K ↦ Trims (matrix e r n) (below K (matrix e r n)) (fraction q)) 0

/-- The bound suffices for every series of bounded weight. -/
theorem support_spec {q : Fraction} (hq : 0 < fraction q) (hw : Weight (matrix e r n) d C) :
    Trims (matrix e r n) (below (support q e r n) (matrix e r n)) (fraction q) := by
  unfold support
  rw [Nat.nth_zero]
  exact Nat.sInf_mem (s := Set.ofPred _) (hw.exists_below hq)

end Walsh

/-- The permutation is arithmetic in the exam. -/
theorem positioned_order : Positioned.{u} order := by
  intro m _ A ha
  have hp := ha.positions
  have hn : m.Fn fun t f (p : ℕ × ℕ) ↦ retain (selectVar id (matrix (A t f) p.1)) p.2 := by
    apply Fn.nth (P := fun t f r n ↦ ∀ i < n, selectVar id (matrix (A t f) r) i ≠
      selectVar id (matrix (A t f) r) n)
    apply Arith.all
    apply Arith.imp (Arith.lt Simple.id.snd.fn Simple.id.fst.snd.fn)
    exact (Arith.eq (hp.pull (Simple.id.fst.fst.pair Simple.id.snd))
      (hp.pull Simple.id.fst)).not
  exact hp.comp (Simple.id.fst.fn.pair hn)

/-- The bound on the support is arithmetic in the exam. -/
theorem positioned_support (q : Fraction) : Positioned.{u} (support q) := by
  intro m _ A ha
  have hF : m.Expansion fun t f (p : (ℕ × ℕ) × ℕ) ↦ matrix (A t f) p.1.1 p.1.2 :=
    ha.matrix Simple.id.fst.fst.fn Simple.id.fst.snd.fn
  have hB : m.Expansion fun t f (p : (ℕ × ℕ) × ℕ) ↦ below p.2 (matrix (A t f) p.1.1 p.1.2) := by
    refine Scalar.ite ?_ hF Scalar.zero
    apply Arith.all
    exact (Arith.mem Simple.id.snd.fn Simple.id.fst.snd.fn).imp
      ((Arith.lt Simple.id.snd.fn Simple.id.fst.fst.snd.fn).of_iff fun _ _ _ _ _ ↦
        Finset.mem_range.symm)
  have hT := Fn.nth (P := fun t f (p : ℕ × ℕ) K ↦ Trims (matrix (A t f) p.1 p.2)
    (below K (matrix (A t f) p.1 p.2)) (fraction q))
    (hF.trims hB (Scalar.of_fraction (Fn.const q)))
  exact hT.comp (Fn.id.pair (Fn.const 0))

end TopologyByExample.Forcing.CaptureSmall
