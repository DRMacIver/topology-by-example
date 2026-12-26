/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.MixingSystem
public import Mathlib.Topology.Instances.AddCircle.Defs
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Tactic

/-!
# The suspension of a minimal system

The suspension of a minimal system on an infinite zero-dimensional compact metrizable space is a
metric continuum, all of whose proper subcontinua are arcs of flow lines or points. So it is
indecomposable and hereditarily unicoherent. If the product of the system with its inverse is
transitive, the set of pairs of points whose phases have a sum in a given arc of the circle is a
continuum.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.MixingSuspension

open MixingSystem

section Def

variable {Ω : Type} [TopologicalSpace Ω] (S : System Ω)

/-- The orbit equivalence relation of the diagonal action on `Ω × ℝ`. -/
@[expose] public def orbit : Setoid (Ω × ℝ) where
  r a b := ∃ n : ℤ, b.1 = S.s n a.1 ∧ b.2 = a.2 - n
  iseqv :=
    { refl := fun a ↦ ⟨0, (S.s_zero _).symm, by simp⟩
      symm := by
        rintro a b ⟨n, h1, h2⟩
        refine ⟨-n, ?_, ?_⟩
        · rw [h1, ← S.s_add, neg_add_cancel, S.s_zero]
        · rw [h2]; push_cast; ring
      trans := by
        rintro a b c ⟨n, h1, h2⟩ ⟨m, h3, h4⟩
        refine ⟨m + n, ?_, ?_⟩
        · rw [h3, h1, S.s_add]
        · rw [h4, h2]; push_cast; ring }

/-- The suspension. -/
@[expose] public def Susp : Type := Quotient (orbit S)

public instance : TopologicalSpace (Susp S) :=
  inferInstanceAs (TopologicalSpace (Quotient (orbit S)))

/-- The point of the flow line of `ω` at time `t`. -/
@[expose] public def pt (ω : Ω) (t : ℝ) : Susp S := Quotient.mk (orbit S) (ω, t)

/-- The phase of a point. -/
@[expose] public def phase : Susp S → UnitAddCircle :=
  Quotient.lift (fun a : Ω × ℝ ↦ (a.2 : UnitAddCircle)) (by
    rintro a b ⟨n, -, h⟩
    rw [h, AddCircle.coe_sub]
    have : ((n : ℝ) : UnitAddCircle) = 0 := (AddCircle.coe_eq_zero_iff 1).2 ⟨n, by simp⟩
    rw [this, sub_zero])

end Def

variable {Ω : Type} [TopologicalSpace Ω] {S : System Ω}

public theorem pt_surjective (x : Susp S) : ∃ ω t, pt S ω t = x := by
  obtain ⟨a, rfl⟩ := Quotient.exists_rep x
  exact ⟨a.1, a.2, rfl⟩

public theorem pt_eq {ω ω' : Ω} {t t' : ℝ} :
    pt S ω t = pt S ω' t' ↔ ∃ n : ℤ, ω' = S.s n ω ∧ t' = t - n :=
  (Quotient.eq (r := orbit S)).trans Iff.rfl

public theorem pt_s (ω : Ω) (n : ℤ) (t : ℝ) : pt S (S.s n ω) t = pt S ω (t + n) :=
  (pt_eq.2 ⟨n, rfl, by ring⟩).symm

public theorem phase_pt (ω : Ω) (t : ℝ) : phase S (pt S ω t) = (t : UnitAddCircle) := rfl

private theorem intCast_circle (n : ℤ) : ((n : ℝ) : UnitAddCircle) = 0 :=
  (AddCircle.coe_eq_zero_iff 1).2 ⟨n, by simp⟩

public theorem coe_eq {s t : ℝ} (h : (s : UnitAddCircle) = t) : ∃ n : ℤ, s = t + n := by
  rw [← sub_eq_zero, ← AddCircle.coe_sub, AddCircle.coe_eq_zero_iff] at h
  obtain ⟨n, hn⟩ := h
  refine ⟨n, ?_⟩
  rw [zsmul_eq_mul, mul_one] at hn
  linarith

public theorem continuous_pt : Continuous fun a : Ω × ℝ ↦ pt S a.1 a.2 := continuous_quot_mk

public theorem continuous_phase : Continuous (phase S) :=
  Continuous.quotient_lift ((AddCircle.continuous_mk' 1).comp continuous_snd) _

public theorem isOpenQuotientMap : IsOpenQuotientMap fun a : Ω × ℝ ↦ pt S a.1 a.2 := by
  refine ⟨fun x ↦ ?_, continuous_pt, fun U hU ↦ ?_⟩
  · obtain ⟨ω, t, h⟩ := pt_surjective x
    exact ⟨(ω, t), h⟩
  · have h1 : IsOpen
        ((fun a : Ω × ℝ ↦ pt S a.1 a.2) ⁻¹' ((fun a : Ω × ℝ ↦ pt S a.1 a.2) '' U)) := by
      have : (fun a : Ω × ℝ ↦ pt S a.1 a.2) ⁻¹' ((fun a : Ω × ℝ ↦ pt S a.1 a.2) '' U) =
          ⋃ n : ℤ, (fun a : Ω × ℝ ↦ (S.s n a.1, a.2 - n)) ⁻¹' U := by
        ext a
        rw [mem_preimage, mem_iUnion]
        constructor
        · rintro ⟨b, hb, h⟩
          obtain ⟨n, h2, h3⟩ := pt_eq.1 h.symm
          refine ⟨n, ?_⟩
          rw [mem_preimage, ← h2, ← h3]; exact hb
        · rintro ⟨n, hn⟩
          exact ⟨_, hn, (pt_eq.2 ⟨n, rfl, rfl⟩).symm⟩
      rw [this]
      refine isOpen_iUnion fun n ↦ hU.preimage ?_
      exact ((S.continuous_s n).comp continuous_fst).prodMk (by fun_prop)
    exact h1

public theorem isOpenMap_pt : IsOpenMap fun a : Ω × ℝ ↦ pt S a.1 a.2 := isOpenQuotientMap.isOpenMap

private theorem image_univ : (fun a : Ω × ℝ ↦ pt S a.1 a.2) '' (univ ×ˢ Icc 0 1) = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨ω, t, rfl⟩ := pt_surjective x
  refine ⟨(S.s ⌊t⌋ ω, t - ⌊t⌋), ⟨mem_univ _, ?_, ?_⟩, ?_⟩
  · simp only; linarith [Int.floor_le t]
  · simp only; linarith [Int.lt_floor_add_one t]
  · simp only [pt_s, sub_add_cancel]

public instance [CompactSpace Ω] : CompactSpace (Susp S) :=
  ⟨image_univ (S := S) ▸ (isCompact_univ.prod isCompact_Icc).image continuous_pt⟩

public instance [T2Space Ω] : T2Space (Susp S) := by
  rw [t2Space_iff_of_isOpenQuotientMap (isOpenQuotientMap (S := S))]
  have h : {q : (Ω × ℝ) × Ω × ℝ | pt S q.1.1 q.1.2 = pt S q.2.1 q.2.2} =
      ⋃ n : ℤ, {q : (Ω × ℝ) × Ω × ℝ | q.2.1 = S.s n q.1.1 ∧ q.2.2 = q.1.2 - (n : ℝ)} := by
    ext q
    rw [mem_iUnion]
    exact pt_eq
  rw [h]
  refine LocallyFinite.isClosed_iUnion (fun q ↦ ?_) fun n ↦ ?_
  · let v (q : (Ω × ℝ) × Ω × ℝ) : ℝ := q.1.2 - q.2.2
    have hv : Continuous v := by fun_prop
    refine ⟨{w | v w ∈ Ioo (v q - 1) (v q + 1)}, (isOpen_Ioo.preimage hv).mem_nhds
      ⟨by linarith, by linarith⟩, (finite_Icc ⌊v q - 1⌋ ⌈v q + 1⌉).subset ?_⟩
    rintro n ⟨w, ⟨-, h1⟩, h2, h3⟩
    have h4 : v w = n := by simp only [v]; linarith
    rw [h4] at h2 h3
    exact ⟨Int.cast_le.1 ((Int.floor_le _).trans h2.le),
      Int.cast_le.1 (h3.le.trans (Int.le_ceil _))⟩
  · exact (isClosed_eq (by fun_prop) ((S.continuous_s n).comp (by fun_prop))).inter
      (isClosed_eq (by fun_prop) (by fun_prop))

public instance [SecondCountableTopology Ω] : SecondCountableTopology (Susp S) :=
  IsOpenQuotientMap.secondCountableTopology isOpenQuotientMap

private theorem continuous_transverse (t : ℝ) : Continuous fun ω ↦ pt S ω t :=
  continuous_pt.comp (by fun_prop : Continuous fun ω : Ω ↦ (ω, t))

private theorem mem_of_open {O : Set (Susp S)} (hO : IsOpen O) (hne : O.Nonempty) :
    ∃ (V : Set Ω) (t : ℝ), IsOpen V ∧ V.Nonempty ∧ ∀ ω, ω ∈ V ↔ pt S ω t ∈ O := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨ω, t, rfl⟩ := pt_surjective x
  exact ⟨{ω | pt S ω t ∈ O}, t, hO.preimage (continuous_transverse t), ⟨ω, hx⟩,
    fun _ ↦ Iff.rfl⟩

public theorem continuous_line (ω : Ω) : Continuous (pt S ω) :=
  continuous_pt.comp (by fun_prop : Continuous fun t : ℝ ↦ (ω, t))

public instance [Nonempty Ω] : ConnectedSpace (Susp S) := by
  obtain ⟨ω⟩ := ‹Nonempty Ω›
  have h1 : closure (range (pt S ω)) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_closure_iff.2 fun O hO hx ↦ ?_
    obtain ⟨V, t, hV, hVne, h⟩ := mem_of_open hO ⟨x, hx⟩
    obtain ⟨n, -, hn⟩ := S.forward ω V hV hVne 0
    exact ⟨pt S ω (t + n), pt_s ω n t ▸ (h _).1 hn, mem_range_self _⟩
  have h2 : IsConnected (univ : Set (Susp S)) :=
    h1 ▸ (isConnected_range (continuous_line ω)).closure
  exact connectedSpace_iff_univ.2 h2

public theorem isMetricContinuum [CompactSpace Ω] [T2Space Ω] [SecondCountableTopology Ω]
    [Nonempty Ω] (S : System Ω) : IsMetricContinuum (Susp S) := by
  obtain ⟨ω⟩ := ‹Nonempty Ω›
  refine ⟨⟨⟨pt S ω 0, pt S ω (1 / 2), fun h ↦ ?_⟩, inferInstance, inferInstance, inferInstance⟩,
    TopologicalSpace.metrizableSpace_of_t3_secondCountable _⟩
  obtain ⟨n, -, h1⟩ := pt_eq.1 h
  have h2 : ((-(2 * n) : ℤ) : ℝ) = (1 : ℤ) := by push_cast; linarith
  have h3 : -(2 * n) = 1 := by exact_mod_cast h2
  omega

section Infinite

variable [T2Space Ω]

omit [T2Space Ω] in
private theorem s_iterate {n : ℤ} {ω : Ω} (h : S.s n ω = ω) (k : ℤ) : S.s (k * n) ω = ω := by
  have h' : S.s (-n) ω = ω := by
    conv_lhs => rw [← h]
    rw [← S.s_add, neg_add_cancel, S.s_zero]
  induction k with
  | zero => rw [zero_mul, S.s_zero]
  | succ k ih => rw [add_mul, one_mul, S.s_add, h, ih]
  | pred k ih => rw [sub_mul, one_mul, sub_eq_add_neg, S.s_add, h', ih]

public theorem infinite [Nontrivial Ω] (S : System Ω) : Infinite Ω := by
  by_contra h
  rw [not_infinite_iff_finite] at h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne Ω
  obtain ⟨n, ⟨_, rfl, h1⟩, _, rfl, h2⟩ := S.transitive {x} {x} {x} {y} (isOpen_discrete _)
    (isOpen_discrete _) (isOpen_discrete _) (isOpen_discrete _) ⟨x, rfl⟩ ⟨x, rfl⟩ ⟨x, rfl⟩ ⟨y, rfl⟩
  have h3 := s_iterate h1 (-1)
  rw [neg_one_mul] at h3
  exact hxy (h3.symm.trans h2)

/-- There are no periodic points. -/
public theorem aperiodic [Nontrivial Ω] {n : ℤ} {ω : Ω} (h : S.s n ω = ω) : n = 0 := by
  by_contra hn
  have h1 : (range fun i : Ico 0 |n| ↦ S.s i ω).Finite := finite_range _
  have h2 : ∀ m, S.s m ω ∈ range fun i : Ico 0 |n| ↦ S.s i ω := by
    intro m
    refine ⟨⟨m % n, Int.emod_nonneg _ hn, Int.emod_lt_abs _ hn⟩, ?_⟩
    change S.s (m % n) ω = _
    conv_rhs => rw [← Int.emod_add_mul_ediv m n, S.s_add, mul_comm, s_iterate h]
  have h3 : (univ : Set Ω) ⊆ range fun i : Ico 0 |n| ↦ S.s i ω := by
    intro x _
    by_contra hx
    obtain ⟨m, -, hm⟩ := S.forward ω _ h1.isClosed.isOpen_compl ⟨x, hx⟩ 0
    exact hm (h2 m)
  have := infinite S
  exact infinite_univ (h1.subset h3)

public theorem line_injective [Nontrivial Ω] (ω : Ω) : Function.Injective (pt S ω) := by
  intro t t' h
  obtain ⟨n, h1, h2⟩ := pt_eq.1 h
  rw [aperiodic h1.symm] at h2
  simpa using h2.symm

end Infinite

variable [CompactSpace Ω] [T2Space Ω]

/-- A proper subcontinuum lies in an arc of the flow line of each of its points. -/
public theorem subset_arc [TotallyDisconnectedSpace Ω] {L : Set (Susp S)} (hL : IsCompact L)
    (hLc : IsPreconnected L) (hLu : L ≠ univ) {ω : Ω} {t : ℝ} (ht : pt S ω t ∈ L) :
    ∃ a b, L ⊆ pt S ω '' Icc a b := by
  obtain ⟨x, hx⟩ := (ne_univ_iff_exists_notMem L).1 hLu
  obtain ⟨V, t₀, hV, hVne, hVL⟩ := mem_of_open hL.isClosed.isOpen_compl ⟨x, hx⟩
  obtain ⟨n, hn, hnV⟩ := S.backward ω V hV hVne ⌊t - t₀ - 1⌋
  obtain ⟨m, hm, hmV⟩ := S.forward ω V hV hVne ⌈t - t₀ + 1⌉
  have ha : pt S ω (t₀ + n) ∉ L := pt_s ω n t₀ ▸ (hVL _).1 hnV
  have hb : pt S ω (t₀ + m) ∉ L := pt_s ω m t₀ ▸ (hVL _).1 hmV
  have hat : t₀ + n < t := by
    have : (n : ℝ) ≤ t - t₀ - 1 := Int.le_floor.1 hn
    linarith
  have hbt : t < t₀ + m := by
    have : t - t₀ + 1 ≤ (m : ℝ) := Int.ceil_le.1 hm
    linarith
  set a := t₀ + n
  set b := t₀ + m
  refine ⟨a, b, fun z hz ↦ ?_⟩
  by_contra hzJ
  have hclosed : IsClosed (Prod.fst '' {p : Ω × ℝ | p.2 ∈ Icc a b ∧ pt S p.1 p.2 = z}) := by
    refine IsCompact.isClosed (IsCompact.image ?_ continuous_fst)
    refine (isCompact_univ.prod (isCompact_Icc (a := a) (b := b))).of_isClosed_subset
      ((isClosed_Icc.preimage continuous_snd).inter (isClosed_eq continuous_pt continuous_const))
      fun p hp ↦ ⟨mem_univ _, hp.1⟩
  have hO : IsOpen ({ω' | pt S ω' a ∈ Lᶜ} ∩ {ω' | pt S ω' b ∈ Lᶜ} ∩
      (Prod.fst '' {p : Ω × ℝ | p.2 ∈ Icc a b ∧ pt S p.1 p.2 = z})ᶜ) :=
    ((hL.isClosed.isOpen_compl.preimage (continuous_transverse a)).inter
      (hL.isClosed.isOpen_compl.preimage (continuous_transverse b))).inter
      hclosed.isOpen_compl
  obtain ⟨U, hU, hωU, hUO⟩ := exists_isClopen_mem_of_isOpen hO (x := ω) ⟨⟨ha, hb⟩, by
    rintro ⟨⟨ω', s⟩, ⟨hs, hs'⟩, rfl⟩
    exact hzJ ⟨s, hs, hs'⟩⟩
  have h1 : IsClosed ((fun p : Ω × ℝ ↦ pt S p.1 p.2) '' (U ×ˢ Icc a b)) :=
    ((hU.isClosed.isCompact.prod isCompact_Icc).image continuous_pt).isClosed
  have h2 : IsOpen ((fun p : Ω × ℝ ↦ pt S p.1 p.2) '' (U ×ˢ Ioo a b)) :=
    isOpenMap_pt _ (hU.isOpen.prod isOpen_Ioo)
  obtain ⟨w, -, hw, hw'⟩ := hLc _ _ h2 h1.isOpen_compl (fun y hy ↦ by
    by_cases h : y ∈ (fun p : Ω × ℝ ↦ pt S p.1 p.2) '' (U ×ˢ Icc a b)
    · obtain ⟨⟨ω', s⟩, ⟨hω', hs⟩, rfl⟩ := h
      refine Or.inl ⟨(ω', s), ⟨hω', lt_of_le_of_ne hs.1 ?_, lt_of_le_of_ne hs.2 ?_⟩, rfl⟩
      · rintro h; simp only at h; exact (hUO hω').1.1 (h ▸ hy)
      · rintro h; simp only at h; exact (hUO hω').1.2 (h ▸ hy)
    · exact Or.inr h) ⟨_, ht, (ω, t), ⟨hωU, hat, hbt⟩, rfl⟩ ⟨z, hz, by
      rintro ⟨⟨ω', s⟩, ⟨hω', hs⟩, h⟩
      exact (hUO hω').2 ⟨(ω', s), ⟨hs, h⟩, rfl⟩⟩
  exact hw' (image_mono (prod_mono_right Ioo_subset_Icc_self) hw)

variable [TotallyDisconnectedSpace Ω] [Nontrivial Ω]

private theorem isIndecomposable [SecondCountableTopology Ω] (S : System Ω) :
    IsIndecomposableContinuum (Susp S) := by
  refine ⟨(isMetricContinuum S).1, fun ⟨_, A, B, hA, hAc, hAu, hB, hBc, hBu, hAB⟩ ↦ ?_⟩
  have fin {L : Set (Susp S)} (hL : IsCompact L) (hLc : IsConnected L) (hLu : L ≠ univ) :
      {ω | pt S ω 0 ∈ L}.Finite := by
    obtain ⟨x, hx⟩ := hLc.nonempty
    obtain ⟨ω, t, rfl⟩ := pt_surjective x
    obtain ⟨a, b, hab⟩ := subset_arc hL hLc.isPreconnected hLu hx
    refine ((finite_Icc ⌊a⌋ ⌈b⌉).image fun n ↦ S.s n ω).subset fun ω' hω' ↦ ?_
    obtain ⟨s, hs, h⟩ := hab hω'
    obtain ⟨n, h1, h2⟩ := pt_eq.1 h
    have h3 : s = n := by linarith
    rw [h3] at hs
    exact ⟨n, ⟨Int.cast_le.1 ((Int.floor_le a).trans hs.1),
      Int.cast_le.1 (hs.2.trans (Int.le_ceil b))⟩, h1.symm⟩
  have := infinite S
  refine infinite_univ (((fin hA hAc hAu).union (fin hB hBc hBu)).subset fun ω _ ↦ ?_)
  have : pt S ω 0 ∈ A ∪ B := hAB ▸ mem_univ _
  exact this

public theorem isIndecomposableContinuum [SecondCountableTopology Ω] (S : System Ω) :
    IsIndecomposableContinuum (Susp S) := isIndecomposable S

public theorem isHereditarilyUnicoherent [SecondCountableTopology Ω] (S : System Ω) :
    IsHereditarilyUnicoherent (Susp S) := by
  refine ⟨(isMetricContinuum S).1, fun A B ⟨hA, hAc⟩ ⟨hB, hBc⟩ ↦ ?_⟩
  by_cases hAu : A = univ
  · rw [hAu, univ_inter]; exact hBc.isPreconnected
  by_cases hBu : B = univ
  · rw [hBu, inter_univ]; exact hAc.isPreconnected
  rcases (A ∩ B).eq_empty_or_nonempty with h | ⟨x, hxA, hxB⟩
  · rw [h]; exact isPreconnected_empty
  obtain ⟨ω, t, rfl⟩ := pt_surjective x
  obtain ⟨a, b, hab⟩ := subset_arc hA hAc.isPreconnected hAu hxA
  obtain ⟨a', b', hab'⟩ := subset_arc hB hBc.isPreconnected hBu hxB
  let J := Icc (min a a') (max b b')
  let j : J → Susp S := fun s ↦ pt S ω s.val
  have hJ : CompactSpace J := isCompact_iff_compactSpace.1 isCompact_Icc
  have hj : IsClosedEmbedding j := Continuous.isClosedEmbedding
    ((continuous_line ω).comp continuous_subtypeVal)
    ((line_injective ω).comp Subtype.val_injective)
  have hAj : A ⊆ range j := fun y hy ↦ by
    obtain ⟨s, hs, rfl⟩ := hab hy
    exact ⟨⟨s, (min_le_left _ _).trans hs.1, hs.2.trans (le_max_left _ _)⟩, rfl⟩
  have hBj : B ⊆ range j := fun y hy ↦ by
    obtain ⟨s, hs, rfl⟩ := hab' hy
    exact ⟨⟨s, (min_le_right _ _).trans hs.1, hs.2.trans (le_max_right _ _)⟩, rfl⟩
  have pre {C : Set (Susp S)} (hC : IsPreconnected C) (hCj : C ⊆ range j) :
      OrdConnected (Subtype.val '' (j ⁻¹' C)) := by
    refine (IsPreconnected.image ?_ _ continuous_subtypeVal.continuousOn).ordConnected
    rw [← hj.isInducing.isPreconnected_image, image_preimage_eq_of_subset hCj]
    exact hC
  have h1 : A ∩ B = pt S ω '' (Subtype.val '' (j ⁻¹' A) ∩ Subtype.val '' (j ⁻¹' B)) := by
    ext y
    constructor
    · rintro ⟨hyA, hyB⟩
      obtain ⟨s, rfl⟩ := hAj hyA
      exact ⟨s.val, ⟨⟨s, hyA, rfl⟩, s, hyB, rfl⟩, rfl⟩
    · rintro ⟨_, ⟨⟨s, hs, rfl⟩, s', hs', h⟩, rfl⟩
      exact ⟨hs, (Subtype.ext h : s' = s) ▸ hs'⟩
  rw [h1]
  exact ((pre hAc.isPreconnected hAj).inter (pre hBc.isPreconnected hBj)).isPreconnected.image _
    (continuous_line ω).continuousOn

omit [CompactSpace Ω] [T2Space Ω] [TotallyDisconnectedSpace Ω] [Nontrivial Ω] in
/-- The pairs of points whose phases have a sum in an arc. -/
private theorem mem_iff {c d : ℝ} {z : Susp S × Susp S} :
    phase S z.1 + phase S z.2 ∈ ((↑) : ℝ → UnitAddCircle) '' Icc c d ↔
      ∃ α β t, ∃ u ∈ Icc c d, z = (pt S α t, pt S β (u - t)) := by
  constructor
  · rintro ⟨u, hu, h⟩
    obtain ⟨x, y⟩ := z
    obtain ⟨α, t, rfl⟩ := pt_surjective x
    obtain ⟨β, s, rfl⟩ := pt_surjective y
    rw [phase_pt, phase_pt, ← AddCircle.coe_add] at h
    obtain ⟨n, hn⟩ := coe_eq h
    refine ⟨α, S.s (-n) β, t, u, hu, ?_⟩
    rw [pt_s, show u - t + ((-n : ℤ) : ℝ) = s by push_cast; linarith]
  · rintro ⟨α, β, t, u, hu, rfl⟩
    refine ⟨u, hu, ?_⟩
    rw [phase_pt, phase_pt, ← AddCircle.coe_add, add_sub_cancel]

omit [T2Space Ω] [TotallyDisconnectedSpace Ω] in
/-- The set of pairs of points whose phases have a sum in a given arc is a continuum. -/
public theorem isContinuum_sum (S : System Ω) {c d : ℝ} (hcd : c ≤ d) :
    IsCompact {z : Susp S × Susp S |
      phase S z.1 + phase S z.2 ∈ ((↑) : ℝ → UnitAddCircle) '' Icc c d} ∧
    IsConnected {z : Susp S × Susp S |
      phase S z.1 + phase S z.2 ∈ ((↑) : ℝ → UnitAddCircle) '' Icc c d} := by
  set Z := {z : Susp S × Susp S |
    phase S z.1 + phase S z.2 ∈ ((↑) : ℝ → UnitAddCircle) '' Icc c d} with hZ
  have hcl : IsClosed Z := by
    refine (isCompact_Icc.image (AddCircle.continuous_mk' 1)).isClosed.preimage ?_
    exact (continuous_phase.comp continuous_fst).add (continuous_phase.comp continuous_snd)
  let F (α β : Ω) (p : ℝ × ℝ) : Susp S × Susp S := (pt S α p.2, pt S β (p.1 - p.2))
  have hF (α β) : Continuous (F α β) :=
    ((continuous_line α).comp continuous_snd).prodMk ((continuous_line β).comp (by fun_prop))
  have hFZ (α β) {p : ℝ × ℝ} (hp : p.1 ∈ Icc c d) : F α β p ∈ Z :=
    mem_iff.2 ⟨α, β, p.2, p.1, hp, rfl⟩
  obtain ⟨ω⟩ : Nonempty Ω := inferInstance
  refine ⟨hcl.isCompact, ⟨F ω ω (c, 0), hFZ _ _ ⟨le_rfl, hcd⟩⟩, ?_⟩
  rw [isPreconnected_iff_subset_of_disjoint]
  intro U V hU hV hUV hd
  have hpath (α β) : F α β '' (Icc c d ×ˢ univ) ⊆ U ∨ F α β '' (Icc c d ×ˢ univ) ⊆ V := by
    have hsub : F α β '' (Icc c d ×ˢ univ) ⊆ Z := image_subset_iff.2 fun p hp ↦ hFZ _ _ hp.1
    refine isPreconnected_iff_subset_of_disjoint.1 ((isPreconnected_Icc.prod
      isPreconnected_univ).image _ (hF α β).continuousOn) U V hU hV (hsub.trans hUV) ?_
    exact subset_empty_iff.1 fun y hy ↦ hd ▸ ⟨hsub hy.1, hy.2⟩
  have hc (α β) (t : ℝ) : F α β (c, t) ∈ F α β '' (Icc c d ×ˢ univ) :=
    ⟨_, ⟨⟨le_rfl, hcd⟩, mem_univ _⟩, rfl⟩
  have hnot (α β) (t t' : ℝ) (h : F α β (c, t) ∈ U) (h' : F α β (c, t') ∈ V) : False := by
    rcases hpath α β with h1 | h1
    · exact (hd ▸ ⟨hFZ α β ⟨le_rfl, hcd⟩, h1 (hc α β t'), h'⟩ : F α β (c, t') ∈ (∅ : Set _))
    · exact (hd ▸ ⟨hFZ α β ⟨le_rfl, hcd⟩, h, h1 (hc α β t)⟩ : F α β (c, t) ∈ (∅ : Set _))
  by_contra! hcon
  obtain ⟨z, hz, hzU⟩ := not_subset.1 hcon.1
  obtain ⟨w, hw, hwV⟩ := not_subset.1 hcon.2
  obtain ⟨α, β, t, u, hu, rfl⟩ := mem_iff.1 hz
  obtain ⟨α', β', t', u', hu', rfl⟩ := mem_iff.1 hw
  have h1 : F α β (c, 0) ∈ V := by
    rcases hpath α β with h | h
    · exact absurd (h ⟨(u, t), ⟨hu, mem_univ _⟩, rfl⟩) hzU
    · exact h (hc α β 0)
  have h2 : F α' β' (c, 0) ∈ U := by
    rcases hpath α' β' with h | h
    · exact h (hc α' β' 0)
    · exact absurd (h ⟨(u', t'), ⟨hu', mem_univ _⟩, rfl⟩) hwV
  have hF' : Continuous fun q : Ω × Ω ↦ F q.1 q.2 (c, 0) :=
    (continuous_pt.comp (continuous_fst.prodMk continuous_const)).prodMk
      (continuous_pt.comp (continuous_snd.prodMk continuous_const))
  obtain ⟨V₁, V₂, hV₁, hV₂, hαV, hβV, hVV⟩ := isOpen_prod_iff.1 (hV.preimage hF') α β h1
  obtain ⟨U₁, U₂, hU₁, hU₂, hαU, hβU, hUU⟩ := isOpen_prod_iff.1 (hU.preimage hF') α' β' h2
  obtain ⟨n, ⟨x, hx, hx'⟩, y, hy, hy'⟩ := S.transitive U₁ V₁ U₂ V₂ hU₁ hV₁ hU₂ hV₂ ⟨_, hαU⟩
    ⟨_, hαV⟩ ⟨_, hβU⟩ ⟨_, hβV⟩
  have h3 : F x y (c, 0) ∈ U := hUU (mk_mem_prod hx hy)
  have h4 : F (S.s n x) (S.s (-n) y) (c, 0) ∈ V := hVV (mk_mem_prod hx' hy')
  refine hnot x y 0 n h3 ?_
  have h5 : F (S.s n x) (S.s (-n) y) (c, 0) = F x y (c, n) := by
    simp only [F, pt_s, zero_add]
    congr 2
    push_cast; ring
  rwa [← h5]

end TopologyByExample.OpenProblems.Resolved.MixingSuspension
