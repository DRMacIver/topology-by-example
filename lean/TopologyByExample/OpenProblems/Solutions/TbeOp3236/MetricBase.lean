/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Moscow.CompactSubgroup
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
public import Mathlib.Topology.Metrizable.Basic

/-!
# A metrizable base for a compact Gδ acted on by its stabilizer

Finite covers by forward translates at successive scales distinguish orbits. A countable
T1-separating family of open sets on a compact Hausdorff space yields a countable closed network.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Filter Function Topology TopologicalSpace
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3236

/-- A compact Hausdorff space with countably many open sets separating every ordered pair
of distinct points is metrizable. -/
theorem metrizable_of_countable_open {X ι : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [Countable ι] (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hs : ∀ x y : X, x ≠ y → ∃ i, x ∈ U i ∧ y ∉ U i) : MetrizableSpace X := by
  classical
  let F (s : Finset ι) : Set X := (⋃ i ∈ s, U i)ᶜ
  have hc s : IsClosed (F s) := (isOpen_biUnion fun i _ => ho i).isClosed_compl
  have hnet (x : X) (O : Set X) (hO : IsOpen O) (hx : x ∈ O) :
      ∃ s, x ∈ F s ∧ F s ⊆ O := by
    let J := {i : ι // x ∉ U i}
    obtain ⟨s, h⟩ := hO.isClosed_compl.isCompact.elim_finite_subcover
      (fun i : J => U i) (fun i => ho i) (by
        intro y hy
        obtain ⟨i, hi, hi'⟩ := hs y x (fun he => hy (he ▸ hx))
        exact mem_iUnion.mpr ⟨⟨i, hi'⟩, hi⟩)
    refine ⟨s.image Subtype.val, ?_, ?_⟩
    · intro hm
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hm
      obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hi
      exact j.property hxi
    · intro y hy
      by_contra hyo
      obtain ⟨i, hi, hiy⟩ := mem_iUnion₂.mp (h hyo)
      exact hy (mem_iUnion₂.mpr ⟨_, Finset.mem_image_of_mem _ hi, hiy⟩)
  let I := {p : Finset ι × Finset ι // Disjoint (F p.1) (F p.2)}
  choose f hf0 hf1 _ using fun p : I =>
    exists_continuous_zero_one_of_isClosed (hc p.val.1) (hc p.val.2) p.property
  let g (x : X) (i : I) := f i x
  have hg : Continuous g := continuous_pi fun i => (f i).continuous
  apply (hg.isClosedEmbedding ?_).isEmbedding.metrizableSpace
  intro x y h
  by_contra hxy
  obtain ⟨O, P, hO, hP, hx, hy, hd⟩ := t2_separation hxy
  obtain ⟨s, hsx, hsO⟩ := hnet x O hO hx
  obtain ⟨t, hty, htP⟩ := hnet y P hP hy
  let i : I := ⟨(s,t), hd.mono hsO htP⟩
  have he := congrFun h i
  change f i x = f i y at he
  rw [hf0 i hsx, hf1 i hty] at he
  exact zero_ne_one he

variable {G : Type} [Group G] [TopologicalSpace G] [ContinuousMul G]

private theorem tube {K L O : Set G} (hk : IsCompact K) (hl : IsCompact L) (ho : IsOpen O)
    (h : K * L ⊆ O) : ∃ U : Set G, IsOpen U ∧ L ⊆ U ∧ K * U ⊆ O := by
  obtain ⟨A, B, -, hB, hA, hL, hAB⟩ := generalized_tube_lemma hk hl
    (ho.preimage continuous_mul) (fun p hp => h (mul_mem_mul hp.1 hp.2))
  refine ⟨B, hB, hL, ?_⟩
  rintro _ ⟨a, ha, b, hb, rfl⟩
  exact hAB (show (a,b) ∈ A ×ˢ B from ⟨hA ha, hb⟩)

private theorem smaller {H : Subgroup G} (hc : IsCompact (H : Set G)) {O : Set G}
    (ho : IsOpen O) (h : (H : Set G) ⊆ O) :
    ∃ V : Set G, IsOpen V ∧ (H : Set G) ⊆ V ∧ V * V ⊆ O := by
  obtain ⟨A, B, hA, hB, hHA, hHB, hAB⟩ := generalized_tube_lemma hc hc
    (ho.preimage continuous_mul) (fun p hp => h (H.mul_mem hp.1 hp.2))
  refine ⟨A ∩ B, hA.inter hB, subset_inter hHA hHB, ?_⟩
  rintro _ ⟨a, ha, b, hb, rfl⟩
  exact hAB (show (a,b) ∈ A ×ˢ B from ⟨ha.1, hb.2⟩)

/-- A compact stabilizer of a compact Gδ set has a countable sequence of open
neighborhoods with multiplicative square roots and intersection exactly the stabilizer. -/
theorem stabilizer_sequence {K : Set G} (hk : IsCompact K) (hg : IsGδ K)
    (H : Subgroup G) (hc : IsCompact (H : Set G))
    (hH : ∀ g : G, g ∈ H ↔ ∀ k ∈ K, k * g ∈ K) :
    ∃ U : ℕ → Set G, (∀ n, IsOpen (U n) ∧ (H : Set G) ⊆ U n) ∧
      (∀ n, U (n+1) * U (n+1) ⊆ U n) ∧ Antitone U ∧ (⋂ n, U n) = H := by
  classical
  obtain ⟨O, ho, he⟩ := hg.eq_iInter_nat
  have hko (n : ℕ) : K * (H : Set G) ⊆ O n := by
    rintro _ ⟨k, hk', h, hh, rfl⟩
    exact iInter_subset O n (he ▸ (hH h).mp hh k hk')
  choose T ht hht hkt using fun n => tube hk hc (ho n) (hko n)
  choose! S hS using fun (V : Set G) (hv : IsOpen V) (hh : (H : Set G) ⊆ V) =>
    smaller hc hv hh
  let U (n : ℕ) : Set G := Nat.rec (T 0) (fun m V => S (V ∩ T (m+1))) n
  have hu (n : ℕ) : IsOpen (U n) ∧ (H : Set G) ⊆ U n := by
    induction n with
    | zero => exact ⟨ht 0, hht 0⟩
    | succ n ih =>
      have h := hS _ (ih.1.inter (ht (n+1))) (subset_inter ih.2 (hht (n+1)))
      exact ⟨h.1, h.2.1⟩
  have hsq (n : ℕ) : U (n+1) * U (n+1) ⊆ U n ∩ T (n+1) :=
    (hS _ ((hu n).1.inter (ht _)) (subset_inter (hu n).2 (hht _))).2.2
  have hnext (n : ℕ) : U (n+1) ⊆ U n ∩ T (n+1) := fun x hx =>
    hsq n (by simpa using mul_mem_mul hx ((hu (n+1)).2 H.one_mem))
  refine ⟨U, hu, fun n => (hsq n).trans inter_subset_left,
    antitone_nat_of_succ_le fun n => (hnext n).trans inter_subset_left, ?_⟩
  ext g
  constructor
  · intro h
    apply (hH g).mpr
    intro k hk'
    rw [he]
    refine mem_iInter.mpr fun n => hkt n (mul_mem_mul hk' ?_)
    cases n with
    | zero => exact mem_iInter.mp h 0
    | succ n => exact (hnext n (mem_iInter.mp h (n+1))).2
  · exact fun h => mem_iInter.mpr fun n => (hu n).2 h

/-- The compact Hausdorff orbit space of the stabilizer action on a compact Gδ
is metrizable. The hypothesis on the orbit map records the stabilizer orbits. -/
theorem metrizable_orbit_base {K : Set G} (hk : IsCompact K) (hg : IsGδ K)
    (H : Subgroup G) (hc : IsCompact (H : Set G))
    (hH : ∀ g : G, g ∈ H ↔ ∀ k ∈ K, k * g ∈ K)
    {B : Type} [TopologicalSpace B] [CompactSpace B] [T2Space B]
    (q : K → B) (qo : IsOpenMap q) (qs : Surjective q)
    (qr : ∀ x y : K, q x = q y ↔ ∃ h ∈ H, (x : G) * h = (y : G)) :
    MetrizableSpace B := by
  classical
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp hk
  obtain ⟨U, hu, hsq, hanti, he⟩ := stabilizer_sequence hk hg H hc hH
  let W (c : K) (n : ℕ) : Set K := {k | (c : G)⁻¹ * (k : G) ∈ U n}
  have hW (c : K) (n : ℕ) : IsOpen (W c n) :=
    (hu n).1.preimage (continuous_const.mul continuous_subtypeVal)
  have hWc (c : K) (n : ℕ) : c ∈ W c n := by
    change (c : G)⁻¹ * (c : G) ∈ U n
    simpa using (hu n).2 H.one_mem
  choose C hC using fun n => CompactSpace.elim_nhds_subcover (fun c : K => W c n)
    (fun c => (hW c n).mem_nhds (hWc c n))
  let I := (n : ℕ) × ↥(C n)
  apply metrizable_of_countable_open (ι := I) (fun i => q '' W i.2.val i.1)
    (fun i => qo _ (hW _ _))
  intro x y hxy
  obtain ⟨x', rfl⟩ := qs x
  obtain ⟨y', rfl⟩ := qs y
  by_contra! hno
  have hchoose (n : ℕ) : ∃ c ∈ C n, x' ∈ W c n := by
    have : x' ∈ ⋃ c ∈ C n, W c n := hC n ▸ mem_univ x'
    obtain ⟨c, hc, hw⟩ := mem_iUnion₂.mp this
    exact ⟨c, hc, hw⟩
  choose c hcC hcx using hchoose
  obtain ⟨p, -, hp⟩ := isCompact_univ.exists_mapClusterPt (u := c) (f := atTop) (by simp)
  have hcy (n : ℕ) : q y' ∈ q '' W (c n) n :=
    hno (⟨n, c n, hcC n⟩ : I) (mem_image_of_mem q (hcx n))
  have step (z : K) (hz : ∀ n, q z ∈ q '' W (c n) n) : q p = q z := by
    apply (qr p z).mpr
    refine ⟨(p : G)⁻¹ * z, ?_, by simp⟩
    rw [← SetLike.mem_coe, ← he]
    apply mem_iInter.mpr
    intro n
    have hm := mapClusterPt_iff_frequently.mp hp _ ((hW p (n+1)).mem_nhds (hWc p (n+1)))
    obtain ⟨j, hj, hpj⟩ := (hm.and_eventually (eventually_ge_atTop (n+2))).exists
    obtain ⟨w, hw, hq⟩ := hz j
    obtain ⟨g, hg', hwg⟩ := (qr w z).mp hq
    have hcw : (c j : G)⁻¹ * (w : G) ∈ U (n+2) := hanti hpj hw
    have hcz : (c j : G)⁻¹ * (z : G) ∈ U (n+1) := by
      rw [← hwg, ← mul_assoc]
      exact hsq (n+1) (mul_mem_mul hcw ((hu (n+2)).2 hg'))
    have h := hsq n (mul_mem_mul hj hcz)
    simpa only [mul_assoc, mul_inv_cancel_left] using h
  exact hxy ((step x' (fun n => mem_image_of_mem q (hcx n))).symm.trans (step y' hcy))

end TopologyByExample.OpenProblems.Solutions.TbeOp3236
