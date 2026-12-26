/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.TkachukCpVol4
import TopologyByExample.OpenProblems.Resolved.PointwiseExtender
import TopologyByExample.OpenProblems.Resolved.ShrinkingCopies

/-!
# Compact metrizable spaces which embed in each other are `l`-equivalent

Let `X` and `Y` be compact metrizable spaces, each homeomorphic to a closed subspace of the other.
Then `C_p(X)` and `C_p(Y)` are linearly homeomorphic. We may assume that `Y ⊆ X`, and there is an
embedding `φ` of `X` into itself with range in `Y`. Let `E` be the space of continuous functions on
`X` that vanish on `Y`, and let `E∞` be the space of sequences in `E` which converge uniformly
to zero. By Dugundji's extension theorem `C_p(X)` is the product of `E` and `C_p(Y)`. The space `E∞`
is a retract of `C_p(Y)` by continuous linear maps: a sequence in `E` is cut into pieces which
live on compact shells of `X`, and these are placed on pairwise disjoint copies of the shells in
`Y`, which converge to the intersection of the ranges of the iterates of `φ`. Since `E × E∞` and
`E∞` are linearly homeomorphic, so are `E × C_p(Y)` and `C_p(Y)`. This is the decomposition
method of Pełczyński.

This answers a question of Arhangel'skii in the compact case.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Function

namespace TopologyByExample.OpenProblems.Resolved.WeakEquivalence

open PointwiseExtender ShrinkingCopies

section Retraction

variable {X : Type*} [MetricSpace X]

/-- Sequences of continuous functions which vanish on `Y` and converge uniformly to zero. -/
private def IsNullSeq (Y : Set X) (h : ℕ × X → ℝ) : Prop :=
  (∀ k, Continuous fun x ↦ h (k, x)) ∧ (∀ k, ∀ x ∈ Y, h (k, x) = 0) ∧
    ∀ ε > 0, ∃ K, ∀ k ≥ K, ∀ x, |h (k, x)| ≤ ε

/-- Functions which are continuous on `Y` and vanish outside of `Y`. -/
private def IsFun (Y : Set X) (m : X → ℝ) : Prop := ContinuousOn m Y ∧ ∀ x ∉ Y, m x = 0

open Classical in
/-- Replaces the values outside of `Y` by zero. -/
private noncomputable def cut (Y : Set X) : (X → ℝ) →L[ℝ] (X → ℝ) :=
  ContinuousLinearMap.pi fun x ↦ if x ∈ Y then ContinuousLinearMap.proj x else 0

omit [MetricSpace X] in
private theorem cut_of_mem {Y : Set X} (f : X → ℝ) {x : X} (hx : x ∈ Y) : cut Y f x = f x := by
  simp only [cut, ContinuousLinearMap.coe_pi', ite_eq_left hx, ContinuousLinearMap.proj_apply]

omit [MetricSpace X] in
private theorem cut_of_notMem {Y : Set X} (f : X → ℝ) {x : X} (hx : x ∉ Y) : cut Y f x = 0 := by
  simp only [cut, ContinuousLinearMap.coe_pi', ite_eq_right hx, zero_apply]

private theorem isFun_cut {Y : Set X} {f : X → ℝ} (hf : ContinuousOn f Y) : IsFun Y (cut Y f) :=
  ⟨hf.congr fun _ hx ↦ cut_of_mem f hx, fun _ hx ↦ cut_of_notMem f hx⟩

/-- Null sequences form a retract of the functions on `Y`. -/
private theorem exists_retraction [CompactSpace X] [Nonempty X] {Y : Set X} (hY : IsClosed Y)
    {φ : X → X} (hφ : Continuous φ) (hi : Injective φ) (hφY : range φ ⊆ Y) :
    ∃ (R : (ℕ × X → ℝ) →L[ℝ] (X → ℝ)) (L : (X → ℝ) →L[ℝ] (ℕ × X → ℝ)),
      (∀ h, IsNullSeq Y h → IsFun Y (R h)) ∧ (∀ m, IsFun Y m → IsNullSeq Y (L m)) ∧
        ∀ h, IsNullSeq Y h → L (R h) = h := by
  obtain ⟨s, h1, hs, hd⟩ := exists_exponents hφ hi
  have hT : IsClosed (packed φ s) := isClosed_packed hφ hs
  have hTY : packed φ s ⊆ Y := (packed_subset h1).trans hφY
  have hZ : IsClosed (core φ) := isClosed_core hφ
  have hZT : core φ ⊆ packed φ s := subset_union_left
  have hZY : core φ ⊆ Y := hZT.trans hTY
  obtain ⟨eT, heT, heTc, -⟩ := exists_extender hT
  obtain ⟨eZ, heZ, heZc, heZb⟩ := exists_extender hZ
  obtain ⟨eY, heY, heYc, heYb⟩ := exists_extender hY
  let R : (ℕ × X → ℝ) →L[ℝ] (X → ℝ) := (cut Y).comp (eT.comp (pack φ s))
  let G : (X → ℝ) →L[ℝ] (ℕ × X → ℝ) := (unpack φ s).comp (.id ℝ _ - eZ)
  let slice (k : ℕ) : (ℕ × X → ℝ) →L[ℝ] (X → ℝ) :=
    ContinuousLinearMap.pi fun x ↦ ContinuousLinearMap.proj (k, x)
  let L : (X → ℝ) →L[ℝ] (ℕ × X → ℝ) := ContinuousLinearMap.pi fun p ↦
    ContinuousLinearMap.proj p.2 ∘L ((.id ℝ _ - eY).comp ((slice p.1).comp G))
  have hG (m : X → ℝ) : G m = unpack φ s (m - eZ m) := rfl
  have hL (m : X → ℝ) (k : ℕ) (x : X) :
      L m (k, x) = G m (k, x) - eY (fun x ↦ G m (k, x)) x := rfl
  have hR (h : ℕ × X → ℝ) {x : X} (hx : x ∈ packed φ s) : R h x = pack φ s h x :=
    (cut_of_mem _ (hTY hx)).trans (heT _ x hx)
  refine ⟨R, L, fun h hh ↦ isFun_cut (heTc _ ?_).continuousOn, fun m hm ↦ ?_, fun h hh ↦ ?_⟩
  · exact continuousOn_pack hφ hi hs hd hh.1 (fun k x hx ↦ hh.2.1 k x (hZY hx)) hh.2.2
  · have hc : ContinuousOn (m - eZ m) Y :=
      hm.1.sub (heZc m (hm.1.mono hZY)).continuousOn
    have h0 : ∀ x ∈ core φ, (m - eZ m) x = 0 := fun x hx ↦ by
      rw [Pi.sub_apply, heZ m x hx, sub_self]
    have hGc (k : ℕ) : Continuous fun x ↦ G m (k, x) := continuous_unpack hφ hφY h1 hs hc h0 k
    refine ⟨fun k ↦ ?_, fun k x hx ↦ ?_, fun ε hε ↦ ?_⟩
    · exact (hGc k).sub (heYc _ (hGc k).continuousOn)
    · rw [hL, heY _ x hx, sub_self]
    · obtain ⟨K, hK⟩ := exists_unpack_small hφ hφY hs hc h0 (half_pos hε)
      refine ⟨K, fun k hk x ↦ ?_⟩
      have h2 : |G m (k, x)| ≤ ε / 2 := hK k hk x
      have h3 : |eY (fun x ↦ G m (k, x)) x| ≤ ε / 2 :=
        heYb _ _ (half_pos hε).le (fun x _ ↦ hK k hk x) x
      rw [hL]
      have h2 := abs_le.1 h2
      have h3 := abs_le.1 h3
      exact abs_le.2 ⟨by linarith, by linarith⟩
  · have h0 : ∀ k, ∀ x ∈ core φ, h (k, x) = 0 := fun k x hx ↦ hh.2.1 k x (hZY hx)
    have h2 : ∀ x ∈ core φ, R h x = 0 := fun x hx ↦ by
      have hcont := continuousOn_pack hφ hi hs hd hh.1 h0 hh.2.2
      rw [hR h (hZT hx)]
      exact pack_eq_zero_of_mem_core hi hs h hx
    have h3 : eZ (R h) = 0 := funext fun x ↦ abs_nonpos_iff.1
      (heZb _ 0 le_rfl (fun x hx ↦ by rw [h2 x hx, abs_zero]) x)
    have h4 : G (R h) = h := by
      rw [hG, h3, sub_zero]
      refine unpack_eq hφ h0 fun j k x hx ↦ ?_
      have hx' : x ∈ shell φ (Nat.pair j k).unpair.1 := by rwa [Nat.unpair_pair]
      rw [hR h (.inr (mem_iUnion.2 ⟨Nat.pair j k, x, hx', rfl⟩)), pack_apply hi hs hd h hx',
        Nat.unpair_pair]
    ext ⟨k, x⟩
    have h5 : eY (fun x ↦ h (k, x)) = 0 := funext fun x ↦ abs_nonpos_iff.1
      (heYb _ 0 le_rfl (fun x hx ↦ by rw [hh.2.1 k x hx, abs_zero]) x)
    rw [hL, h4, h5, Pi.zero_apply, sub_zero]

private theorem IsFun.add {Y : Set X} {m m' : X → ℝ} (h : IsFun Y m) (h' : IsFun Y m') :
    IsFun Y (m + m') :=
  ⟨h.1.add h'.1, fun x hx ↦ by rw [Pi.add_apply, h.2 x hx, h'.2 x hx, add_zero]⟩

private theorem IsFun.sub {Y : Set X} {m m' : X → ℝ} (h : IsFun Y m) (h' : IsFun Y m') :
    IsFun Y (m - m') :=
  ⟨h.1.sub h'.1, fun x hx ↦ by rw [Pi.sub_apply, h.2 x hx, h'.2 x hx, sub_zero]⟩

/-- Puts a function in front of a sequence. -/
private def cons (h : X → ℝ) (a : ℕ × X → ℝ) : ℕ × X → ℝ :=
  fun p ↦ Nat.casesOn p.1 (h p.2) fun k ↦ a (k, p.2)

private def tail (a : ℕ × X → ℝ) : ℕ × X → ℝ := fun p ↦ a (p.1 + 1, p.2)

private def head (a : ℕ × X → ℝ) : X → ℝ := fun x ↦ a (0, x)

omit [MetricSpace X] in
private theorem cons_head_tail (a : ℕ × X → ℝ) : cons (head a) (tail a) = a := by
  ext ⟨k, x⟩
  cases k <;> rfl

private theorem isNullSeq_cons {Y : Set X} {h : X → ℝ} {a : ℕ × X → ℝ} (hc : Continuous h)
    (h0 : ∀ x ∈ Y, h x = 0) (ha : IsNullSeq Y a) : IsNullSeq Y (cons h a) := by
  refine ⟨fun k ↦ ?_, fun k ↦ ?_, fun ε hε ↦ ?_⟩
  · cases k with
    | zero => exact hc
    | succ k => exact ha.1 k
  · cases k with
    | zero => exact h0
    | succ k => exact ha.2.1 k
  · obtain ⟨K, hK⟩ := ha.2.2 ε hε
    refine ⟨K + 1, fun k hk x ↦ ?_⟩
    cases k with
    | zero => omega
    | succ k => exact hK k (by omega) x

private theorem isNullSeq_tail {Y : Set X} {a : ℕ × X → ℝ} (ha : IsNullSeq Y a) :
    IsNullSeq Y (tail a) := by
  refine ⟨fun k ↦ ha.1 (k + 1), fun k ↦ ha.2.1 (k + 1), fun ε hε ↦ ?_⟩
  obtain ⟨K, hK⟩ := ha.2.2 ε hε
  exact ⟨K, fun k hk x ↦ hK (k + 1) (by omega) x⟩

/-- Linear maps, continuous for pointwise convergence, which exchange the continuous functions
on `X` and the functions on `Y`. -/
private theorem exists_maps [CompactSpace X] [Nonempty X] {Y : Set X} (hY : IsClosed Y)
    {φ : X → X} (hφ : Continuous φ) (hi : Injective φ) (hφY : range φ ⊆ Y) :
    ∃ (T S : (X → ℝ) → (X → ℝ)), Continuous T ∧ Continuous S ∧
      (∀ f g, T (f + g) = T f + T g) ∧ (∀ (c : ℝ) f, T (c • f) = c • T f) ∧
      (∀ f, Continuous f → IsFun Y (T f)) ∧ (∀ m, IsFun Y m → Continuous (S m)) ∧
      (∀ f, Continuous f → S (T f) = f) ∧ ∀ m, IsFun Y m → T (S m) = m := by
  obtain ⟨R, L, hR, hL, hLR⟩ := exists_retraction hY hφ hi hφY
  obtain ⟨e, he, hec, -⟩ := exists_extender hY
  let T : (X → ℝ) → (X → ℝ) := fun f ↦ cut Y f - R (L (cut Y f)) +
    R (cons (f - e (cut Y f)) (L (cut Y f)))
  let S : (X → ℝ) → (X → ℝ) := fun m ↦ head (L m) + e (m - R (L m) + R (tail (L m)))
  have hrest (f : X → ℝ) (hf : Continuous f) : IsNullSeq Y
      (cons (f - e (cut Y f)) (L (cut Y f))) := by
    have hm : IsFun Y (cut Y f) := isFun_cut hf.continuousOn
    refine isNullSeq_cons (hf.sub (hec _ hm.1)) (fun x hx ↦ ?_) (hL _ hm)
    rw [Pi.sub_apply, he _ x hx, cut_of_mem f hx, sub_self]
  refine ⟨T, S, ?_, ?_, fun f g ↦ ?_, fun c f ↦ ?_, fun f hf ↦ ?_, fun m hm ↦ ?_, fun f hf ↦ ?_,
    fun m hm ↦ ?_⟩
  · refine ((cut Y).continuous.sub (R.continuous.comp (L.continuous.comp (cut Y).continuous))).add
      (R.continuous.comp (continuous_pi fun p ↦ ?_))
    obtain ⟨k, x⟩ := p
    cases k with
    | zero =>
      exact (continuous_apply x).comp (continuous_id.sub (e.continuous.comp (cut Y).continuous))
    | succ k => exact (continuous_apply (k, x)).comp (L.continuous.comp (cut Y).continuous)
  · refine (continuous_pi fun x ↦ (continuous_apply (0, x)).comp L.continuous).add
      (e.continuous.comp ((continuous_id.sub (R.continuous.comp L.continuous)).add
        (R.continuous.comp (continuous_pi fun p ↦
          (continuous_apply (p.1 + 1, p.2)).comp L.continuous))))
  · have h (u v : X → ℝ) (a b : ℕ × X → ℝ) : cons (u + v) (a + b) = cons u a + cons v b := by
      ext ⟨k, x⟩
      cases k <;> rfl
    have h1 : f + g - (e (cut Y f) + e (cut Y g)) =
        (f - e (cut Y f)) + (g - e (cut Y g)) := by abel
    simp only [T, map_add, h1, h]
    abel
  · have h (u : X → ℝ) (a : ℕ × X → ℝ) : cons (c • u) (c • a) = c • cons u a := by
      ext ⟨k, x⟩
      cases k <;> rfl
    simp only [T, map_smul, ← smul_sub, h, ← smul_add]
  · have hm : IsFun Y (cut Y f) := isFun_cut hf.continuousOn
    exact (hm.sub (hR _ (hL _ hm))).add (hR _ (hrest f hf))
  · have ha := hL m hm
    exact (ha.1 0).add (hec _ ((hm.sub (hR _ ha)).add (hR _ (isNullSeq_tail ha))).1)
  · have hm : IsFun Y (cut Y f) := isFun_cut hf.continuousOn
    have h1 : L (T f) = cons (f - e (cut Y f)) (L (cut Y f)) := by
      simp only [T, map_add, map_sub, hLR _ (hL _ hm), hLR _ (hrest f hf), sub_self, zero_add]
    have h2 : head (L (T f)) = f - e (cut Y f) := by rw [h1]; rfl
    have h3 : tail (L (T f)) = L (cut Y f) := by rw [h1]; rfl
    have h4 : T f - R (L (T f)) + R (tail (L (T f))) = cut Y f := by
      rw [h3, h1]
      simp only [T]
      abel
    change head (L (T f)) + e (T f - R (L (T f)) + R (tail (L (T f)))) = f
    rw [h2, h4, sub_add_cancel]
  · have ha := hL m hm
    have hm' := (hm.sub (hR _ ha)).add (hR _ (isNullSeq_tail ha))
    set m' := m - R (L m) + R (tail (L m)) with hm'def
    have h1 : cut Y (S m) = m' := by
      ext x
      by_cases hx : x ∈ Y
      · rw [cut_of_mem _ hx]
        change L m (0, x) + e m' x = m' x
        rw [ha.2.1 0 x hx, he _ x hx, zero_add]
      · rw [cut_of_notMem _ hx, hm'.2 x hx]
    have h2 : S m - e m' = head (L m) := add_sub_cancel_right _ _
    have h3 : L m' = tail (L m) := by
      rw [hm'def, map_add, map_sub, hLR _ ha, hLR _ (isNullSeq_tail ha), sub_self, zero_add]
    change cut Y (S m) - R (L (cut Y (S m))) + R (cons (S m - e (cut Y (S m)))
      (L (cut Y (S m)))) = m
    rw [h1, h2, h3, cons_head_tail, hm'def]
    abel

end Retraction

/-- Linear maps which are inverse to each other on continuous functions give an `l`-equivalence. -/
private theorem lEquivalent_of_maps {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (T : (X → ℝ) → (Y → ℝ)) (S : (Y → ℝ) → (X → ℝ)) (hT : Continuous T) (hS : Continuous S)
    (hadd : ∀ f g, T (f + g) = T f + T g) (hsmul : ∀ (c : ℝ) f, T (c • f) = c • T f)
    (hTc : ∀ f, Continuous f → Continuous (T f)) (hSc : ∀ g, Continuous g → Continuous (S g))
    (hST : ∀ f, Continuous f → S (T f) = f) (hTS : ∀ g, Continuous g → T (S g) = g) :
    LEquivalent X Y :=
  ⟨{ toFun := fun f ↦ ⟨T f.val, hTc _ f.property⟩
     invFun := fun g ↦ ⟨S g.val, hSc _ g.property⟩
     left_inv := fun f ↦ Subtype.ext (hST _ f.property)
     right_inv := fun g ↦ Subtype.ext (hTS _ g.property)
     continuous_toFun := (hT.comp continuous_subtypeVal).subtype_mk _
     continuous_invFun := (hS.comp continuous_subtypeVal).subtype_mk _ },
    fun f g x ↦ congrFun (hadd f.val g.val) x, fun c f x ↦ congrFun (hsmul c f.val) x⟩

/-- Compact metrizable spaces which embed in each other have linearly homeomorphic function
spaces. -/
theorem lEquivalent_of_embeddings {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [TopologicalSpace.MetrizableSpace X]
    {f : X → Y} (hf : IsClosedEmbedding f) {g : Y → X} (hg : IsClosedEmbedding g) :
    LEquivalent X Y := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · have hY : IsEmpty Y := ⟨fun y ↦ hX.false (g y)⟩
    exact lEquivalent_of_maps (fun _ ↦ 0) (fun _ ↦ 0) continuous_const continuous_const
      (fun _ _ ↦ (add_zero _).symm) (fun _ _ ↦ (smul_zero _).symm) (fun _ _ ↦ continuous_const)
      (fun _ _ ↦ continuous_const) (fun _ _ ↦ Subsingleton.elim _ _)
      fun _ _ ↦ Subsingleton.elim _ _
  let := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨T, S, hT, hS, hadd, hsmul, hTc, hSc, hST, hTS⟩ := exists_maps hg.isClosed_range
    (φ := g ∘ f) (hg.continuous.comp hf.continuous) (hg.injective.comp hf.injective)
    (range_comp_subset_range _ _)
  let ext : (Y → ℝ) → (X → ℝ) := fun u x ↦ if h : ∃ y, g y = x then u h.choose else 0
  have hext (u : Y → ℝ) (y : Y) : ext u (g y) = u y := by
    have h : ∃ y', g y' = g y := ⟨y, rfl⟩
    simp only [ext, dite_eq_left h]
    rw [hg.injective h.choose_spec]
  have hext0 (u : Y → ℝ) (x : X) (hx : x ∉ range g) : ext u x = 0 := dite_eq_right hx
  have hextc (u : Y → ℝ) (hu : Continuous u) : IsFun (range g) (ext u) := by
    refine ⟨?_, hext0 u⟩
    rintro _ ⟨y, rfl⟩
    have h1 : 𝓝[range g] (g y) = Filter.map g (𝓝 y) := (hg.isInducing.map_nhds_eq y).symm
    rw [ContinuousWithinAt, h1, Filter.tendsto_map'_iff, hext]
    exact (hu.tendsto y).congr fun z ↦ (hext u z).symm
  have hextcont : Continuous ext := continuous_pi fun x ↦ by
    by_cases h : ∃ y, g y = x
    · simp only [ext, dite_eq_left h]
      exact continuous_apply _
    · simp only [ext, dite_eq_right h]
      exact continuous_const
  have hback (m : X → ℝ) (hm : IsFun (range g) m) : ext (m ∘ g) = m := funext fun x ↦ by
    by_cases hx : x ∈ range g
    · obtain ⟨y, rfl⟩ := hx
      exact hext _ y
    · rw [hext0 _ x hx, hm.2 x hx]
  refine lEquivalent_of_maps (fun u ↦ T u ∘ g) (fun u ↦ S (ext u))
    (continuous_pi fun y ↦ (continuous_apply (g y)).comp hT) (hS.comp hextcont)
    (fun u v ↦ by rw [hadd]; rfl) (fun c u ↦ by rw [hsmul]; rfl)
    (fun u hu ↦ (hTc u hu).1.comp_continuous hg.continuous mem_range_self)
    (fun u hu ↦ hSc _ (hextc u hu)) (fun u hu ↦ ?_) fun u hu ↦ ?_
  · rw [hback _ (hTc u hu), hST u hu]
  · rw [hTS _ (hextc u hu)]
    exact funext fun y ↦ hext u y

/-- **TBE-OP-0822**, positive answer. -/
theorem op0822 : Opit1MobiOrderedCpMauldin.WeaklyTopEquivCompactMetrizableLEquiv :=
  fun _ _ _ _ _ _ _ _ ⟨⟨_, hf⟩, _, hg⟩ ↦ lEquivalent_of_embeddings hf hg

/-- **TBE-OP-0307**, positive answer. -/
theorem op0307 : TkachukCpVol4.CompactMetrizableMutualLEmbeddingImpliesLEquiv :=
  fun _ _ _ _ _ _ _ _ _ _ ⟨_, _, hf, _⟩ ⟨_, _, hg, _⟩ ↦ lEquivalent_of_embeddings hf hg

/-- **TBE-OP-1871**, positive answer. -/
theorem op1871 : Opit1MobiOrderedCpMauldin.WeaklyTopEquivCompactMetrizableTEquiv :=
  fun _ _ _ _ _ _ _ _ ⟨⟨_, hf⟩, _, hg⟩ ↦
    let ⟨h, _⟩ := lEquivalent_of_embeddings hf hg
    ⟨h⟩

end TopologyByExample.OpenProblems.Resolved.WeakEquivalence

end
