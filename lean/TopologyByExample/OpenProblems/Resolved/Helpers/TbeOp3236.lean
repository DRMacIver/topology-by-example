/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Maps.OpenQuotient
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer006
public import Mathlib.Order.CompletePartialOrder
import Mathlib.Algebra.Order.Ring.Star
public import TopologyByExample.Theorems.Consolidated.TbeOp3236

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp3236`

Consolidated from 5 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp3236/MetricBase.lean
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TbeOp3236/Stabilizer.lean
section _Consolidated_002

/-!
# The right stabilizer of a compact set

For a nonempty compact set in a Hausdorff paratopological group, translations taking
the set into itself form a compact topological group.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3236

/-- The elements preserving a nonempty compact set on the right form a compact subgroup. -/
theorem exists_compact_stabilizer {G : Type*} [Group G] [TopologicalSpace G] [T2Space G]
    (K : Set G) (hK : IsCompact K) (hne : K.Nonempty) (hG : IsParatopologicalGroup G) :
    ∃ H : Subgroup G, IsCompact (H : Set G) ∧ IsTopologicalGroup H ∧
      ∀ g : G, g ∈ H ↔ ∀ k ∈ K, k * g ∈ K := by
  let : ContinuousMul G := ⟨hG⟩
  let P : Set G := {g | ∀ k ∈ K, k * g ∈ K}
  have hclosed : IsClosed P := by
    have he : P = ⋂ k ∈ K, (fun g : G => k * g) ⁻¹' K := by
      ext g
      simp [P]
    rw [he]
    exact isClosed_biInter (s := K) fun k _ => hK.isClosed.preimage (continuous_const_mul k)
  obtain ⟨a, ha⟩ := hne
  have hcomp : IsCompact P := by
    apply (hK.image (continuous_const_mul a⁻¹)).of_isClosed_subset hclosed
    exact fun g hg => ⟨a * g, hg a ha, inv_mul_cancel_left a g⟩
  have hmul (x : G) (hx : x ∈ P) (y : G) (hy : y ∈ P) : x * y ∈ P := by
    intro k hk
    simpa only [mul_assoc] using hy (k * x) (hx k hk)
  let H : Subgroup G :=
    { carrier := P
      one_mem' := fun k hk => by simpa using hk
      mul_mem' := fun hx hy => hmul _ hx _ hy
      inv_mem' := fun hx => Moscow.inv_mem_of_isCompact_subsemigroup hG hcomp hmul hx }
  have hi := Moscow.continuousOn_inv_of_isCompact_subsemigroup hG hcomp hmul
  refine ⟨H, hcomp, ?_, fun _ => Iff.rfl⟩
  exact
    { continuous_mul := (hG.comp (continuous_subtypeVal.prodMap
        continuous_subtypeVal)).subtype_mk _
      continuous_inv := (hi.comp_continuous continuous_subtypeVal
        (fun x : H => x.property)).subtype_mk _ }

end TopologyByExample.OpenProblems.Solutions.TbeOp3236

end
end _Consolidated_002

-- Source: TbeOp3236/OrbitQuotient.lean
section _Consolidated_003

/-!
# Quotients by compact groups preserving a subset on the right

The orbit space of a compact set under right translation by a compact subgroup that maps it into
itself is compact Hausdorff, and the orbit map is open.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3236

variable {G : Type} [Group G] {K : Set G}

/-- Equality modulo right multiplication by a subgroup, restricted to a subset. -/
@[expose] def rightRelation (K : Set G) (N : Subgroup G) : Setoid K where
  r x y := ∃ h ∈ N, (x : G) * h = (y : G)
  iseqv := {
    refl := fun x => ⟨1, N.one_mem, mul_one _⟩
    symm := by
      rintro x y ⟨g, hg, he⟩
      exact ⟨g⁻¹, N.inv_mem hg, by rw [← he, mul_inv_cancel_right]⟩
    trans := by
      rintro x y z ⟨g, hg, he⟩ ⟨h, hh, he'⟩
      exact ⟨g*h, N.mul_mem hg hh, by rwa [← mul_assoc, he]⟩ }

/-- The space of right cosets of a subgroup meeting the specified set. -/
abbrev OrbitSpace (K : Set G) (N : Subgroup G) := Quotient (rightRelation K N)

/-- The projection to the space of right cosets meeting the set. -/
@[expose] def orbitMap (N : Subgroup G) : K → OrbitSpace K N := Quotient.mk _

/-- Two elements have the same image precisely when they differ by a subgroup element. -/
theorem orbitMap_eq (N : Subgroup G) (x y : K) :
    orbitMap N x = orbitMap N y ↔ ∃ h ∈ N, (x : G) * h = (y : G) := Quotient.eq

variable [TopologicalSpace G] [ContinuousMul G]

/-- Restrictions of translations to an invariant subset are homeomorphisms. -/
@[expose] def rightTranslate (N : Subgroup G) (hN : ∀ h ∈ N, ∀ k ∈ K, k * h ∈ K) (g : N) :
    K ≃ₜ K where
  toFun x := ⟨x.val * g.val, hN _ g.property _ x.property⟩
  invFun y := ⟨y.val * g.val⁻¹, hN _ (N.inv_mem g.property) _ y.property⟩
  left_inv _ :=  Subtype.ext (mul_inv_cancel_right _ _)
  right_inv _ :=  Subtype.ext (inv_mul_cancel_right _ _)
  continuous_toFun := (continuous_subtypeVal.mul continuous_const).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.mul continuous_const).subtype_mk _

/-- The orbit projection from an invariant subset is open, continuous and surjective. -/
theorem orbitMap_openQuotient (N : Subgroup G) (hN : ∀ h ∈ N, ∀ k ∈ K, k * h ∈ K) :
    IsOpenQuotientMap (orbitMap (K := K) N) := by
  have hq : IsQuotientMap (orbitMap (K := K) N) := isQuotientMap_quotient_mk'
  apply IsOpenQuotientMap.of_isOpenMap_isQuotientMap _ hq
  intro V hV
  apply hq.isOpen_preimage.mp
  have eq : orbitMap N ⁻¹' (orbitMap N '' V) = ⋃ g : N, (rightTranslate N hN g) '' V := by
    ext x
    constructor
    · rintro ⟨y, hy, he⟩
      obtain ⟨g, hg, hyx⟩ := (orbitMap_eq N y x).mp he
      exact mem_iUnion.mpr ⟨⟨g, hg⟩, y, hy, Subtype.ext hyx⟩
    · intro h
      obtain ⟨g, y, hy, rfl⟩ := mem_iUnion.mp h
      exact ⟨y, hy, (orbitMap_eq N _ _).mpr ⟨g.val, g.property, rfl⟩⟩
  rw [eq]
  exact isOpen_iUnion fun g => (rightTranslate N hN g).isOpenMap V hV

/-- A compact group acting on a compact Hausdorff subset has Hausdorff orbit space. -/
theorem orbitSpace_t2 [T2Space G] (hK : IsCompact K) (N : Subgroup G)
    (hc : IsCompact (N : Set G)) (hN : ∀ h ∈ N, ∀ k ∈ K, k * h ∈ K) :
    T2Space (OrbitSpace K N) := by
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let _ : CompactSpace N := isCompact_iff_compactSpace.mp hc
  let F : K × N → K × K := fun p => (p.1, rightTranslate N hN p.2 p.1)
  have hF : Continuous F := continuous_fst.prodMk
    (((continuous_subtypeVal.comp continuous_fst).mul
      (continuous_subtypeVal.comp continuous_snd)).subtype_mk _)
  apply (t2Space_iff_of_isOpenQuotientMap (orbitMap_openQuotient N hN)).mpr
  convert (isCompact_range hF).isClosed using 1
  ext ⟨x,y⟩
  change orbitMap N x = orbitMap N y ↔ _
  rw [orbitMap_eq]
  constructor
  · rintro ⟨h, hh, he⟩
    exact ⟨(x, ⟨h,hh⟩), Prod.ext rfl (Subtype.ext he)⟩
  · rintro ⟨⟨z,h⟩, he⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
    exact ⟨h.val, h.property, rfl⟩

/-- The right stabilizer of a compact Gδ in a Hausdorff paratopological group has metrizable
orbit space on the given set. -/
theorem stabilizer_orbit_metrizable [T2Space G] (hK : IsCompact K) (hg : IsGδ K)
    (H : Subgroup G) (hc : IsCompact (H : Set G))
    (hH : ∀ h : G, h ∈ H ↔ ∀ k ∈ K, k * h ∈ K) : MetrizableSpace (OrbitSpace K H) := by
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let _ := orbitSpace_t2 hK H hc fun h => (hH h).mp
  have hq := orbitMap_openQuotient H fun h => (hH h).mp
  exact metrizable_orbit_base hK hg H hc hH _ hq.isOpenMap hq.surjective (orbitMap_eq H)

end TopologyByExample.OpenProblems.Solutions.TbeOp3236

end
end _Consolidated_003

-- Source: TbeOp3236/FactorQuotient.lean
section _Consolidated_004

/-!
# Metrizable factors of the action of a compact stabilizer

A subgroup given as the zero set of a continuous gauge defines a metrizable orbit space
above the metrizable quotient by the full stabilizer.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3236

/-- For a compact acting group with metrizable orbit space, a closed subgroup detected by
a single continuous nonnegative gauge has metrizable orbit space. -/
theorem factor_metrizable {G : Type} [Group G] [TopologicalSpace G] [ContinuousMul G] [T2Space G]
    {K : Set G} (hK : IsCompact K) (H : Subgroup G) (hc : IsCompact (H : Set G))
    (hH : ∀ h ∈ H, ∀ k ∈ K, k * h ∈ K) [MetrizableSpace (OrbitSpace K H)]
    (N : Subgroup H) (d : H → ℝ) (hd : Continuous d) (hpos : ∀ h, 0 ≤ d h)
    (hz : ∀ h, d h = 0 ↔ h ∈ N) : MetrizableSpace (OrbitSpace K (N.map H.subtype)) := by
  let J := N.map H.subtype
  have hJH : J ≤ H := by
    rintro _ ⟨g, -, rfl⟩
    exact g.property
  have hJ : ∀ h ∈ J, ∀ k ∈ K, k * h ∈ K := fun h hh => hH h (hJH hh)
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let _ : CompactSpace H := isCompact_iff_compactSpace.mp hc
  have hclosed : IsClosed (N : Set H) := by
    have he : (N : Set H) = d ⁻¹' {0} := by ext h; exact (hz h).symm
    rw [he]
    exact isClosed_singleton.preimage hd
  have hcomp : IsCompact (J : Set G) := hclosed.isCompact.image continuous_subtypeVal
  let _ := orbitSpace_t2 hK J hcomp hJ
  have hp := orbitMap_openQuotient J hJ
  let b : OrbitSpace K J → OrbitSpace K H := Quotient.lift (orbitMap H) (by
    rintro x y ⟨g, hg, he⟩
    exact (orbitMap_eq H x y).mpr ⟨g, hJH hg, he⟩)
  have hb : Continuous b :=
    hp.isQuotientMap.continuous_iff.mpr (orbitMap_openQuotient H hH).continuous
  let act (p : K × H) : K := ⟨p.1.val * p.2.val, hH _ p.2.property _ p.1.property⟩
  have ha : Continuous act :=
    ((continuous_subtypeVal.comp continuous_fst).mul
      (continuous_subtypeVal.comp continuous_snd)).subtype_mk _
  apply metrizable_orbit_factor (orbitMap J) hp.continuous hp.surjective b hb act ha d hd
  · intro x y he
    obtain ⟨h, hh, hxy⟩ := (orbitMap_eq H x y).mp he
    exact ⟨⟨h, hh⟩, congrArg (orbitMap J) (Subtype.ext hxy)⟩
  · intro x h
    have he : orbitMap J x = orbitMap J (act (x, h)) ↔ h ∈ N := by
      rw [orbitMap_eq]
      constructor
      · rintro ⟨_, ⟨v, hv, rfl⟩, ht⟩
        exact (show v = h from Subtype.ext (mul_left_cancel ht)) ▸ hv
      · exact fun hh => ⟨h.val, ⟨h, hh, rfl⟩, rfl⟩
    rw [ne_eq, he, ← hz]
    exact ⟨fun hp => hp.ne', fun hne => (hpos h).lt_of_ne (Ne.symm hne)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3236

end
end _Consolidated_004

-- Source: TbeOp3236/OrbitCoordinates.lean
section _Consolidated_005

/-!
# Simultaneous orbit coordinates of the compact stabilizer

The right coset maps for all two-sided test kernels separate the points. Partial
coordinate projections have open saturations because intersections of test kernels act
by homeomorphisms.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3236

variable {G : Type} [Group G] {K : Set G}

/-- The kernel of a two-sided test on a subgroup, viewed in the ambient group. -/
abbrev testSubgroup (H : Subgroup G) [TopologicalSpace H] (f : C(H, ℝ)) :=
  (gaugeKernel f).map H.subtype

/-- Orbit-coordinate equality is membership of the right displacement in the subgroup. -/
theorem orbitMap_eq_iff (N : Subgroup G) (x y : K) :
    orbitMap N x = orbitMap N y ↔ (x : G)⁻¹ * (y : G) ∈ N := by
  rw [orbitMap_eq]
  constructor
  · rintro ⟨g,hg,he⟩
    simpa [← he] using hg
  · exact fun hm => ⟨_, hm, mul_inv_cancel_left _ _⟩

/-- All two-sided test quotients together separate the points of the compact set. -/
theorem orbitCoordinates_separate (H : Subgroup G) [TopologicalSpace H]
    [IsTopologicalGroup H] [CompactSpace H] [T2Space H] (x y : K)
    (h : ∀ f : C(H, ℝ), orbitMap (testSubgroup H f) x = orbitMap (testSubgroup H f) y) :
    x = y := by
  let g := (x : G)⁻¹ * (y : G)
  have hm (f : C(H, ℝ)) : g ∈ testSubgroup H f := (orbitMap_eq_iff _ x y).mp (h f)
  obtain ⟨a, -, ha⟩ := (hm 0)
  have hall (f : C(H, ℝ)) : a ∈ gaugeKernel f := by
    apply (Subgroup.mem_map_iff_mem H.subtype_injective).mp
    rw [ha]
    exact hm f
  have hg : g = 1 := ha ▸ congrArg H.subtype (eq_one_of_mem_gaugeKernel hall)
  exact Subtype.ext (inv_mul_eq_one.mp hg)

variable [TopologicalSpace G]

/-- The group elements in a test subgroup preserve the original compact set. -/
theorem testSubgroup_invariant (H : Subgroup G) (hH : ∀ h ∈ H, ∀ k ∈ K, k * h ∈ K)
    (f : C(H, ℝ)) : ∀ h ∈ testSubgroup H f, ∀ k ∈ K, k * h ∈ K := by
  rintro _ ⟨g, -, rfl⟩
  exact hH _ g.property

variable [ContinuousMul G]

/-- Saturation under the common fibers of any set of orbit coordinates is open. -/
theorem orbitCoordinates_open {I : Type} (N : I → Subgroup G)
    (hN : ∀ i h, h ∈ N i → ∀ k ∈ K, k * h ∈ K)
    (s : Set I) (V : Set K) (hV : IsOpen V) :
    IsOpen {x : K | ∃ y ∈ V, ∀ i ∈ s, orbitMap (N i) x = orbitMap (N i) y} := by
  classical
  rcases s.eq_empty_or_nonempty with rfl | ⟨i, hi⟩
  · simp
  let L : Subgroup G := ⨅ j : s, N j.val
  have hinv (h : G) (hh : h ∈ L) : ∀ k ∈ K, k * h ∈ K :=
    hN i h (Subgroup.mem_iInf.mp hh ⟨i,hi⟩)
  have eq : {x : K | ∃ y ∈ V, ∀ i ∈ s, orbitMap (N i) x = orbitMap (N i) y} =
      ⋃ g : L, (rightTranslate L hinv g) ⁻¹' V := by
    ext x
    constructor
    · rintro ⟨y,hy,hxy⟩
      let d := (x : G)⁻¹ * (y : G)
      have hd : d ∈ L :=
        Subgroup.mem_iInf.mpr fun j => (orbitMap_eq_iff _ x y).mp (hxy _ j.property)
      refine mem_iUnion.mpr ⟨⟨d,hd⟩, ?_⟩
      change (rightTranslate L hinv ⟨d,hd⟩ x) ∈ V
      convert hy using 1
      exact Subtype.ext (mul_inv_cancel_left _ _)
    · intro hx
      obtain ⟨g,hg⟩ := mem_iUnion.mp hx
      refine ⟨(rightTranslate L hinv g) x, hg, fun j hj => ?_⟩
      exact (orbitMap_eq _ _ _).mpr ⟨g.val, Subgroup.mem_iInf.mp g.property ⟨j,hj⟩, rfl⟩
  rw [eq]
  exact isOpen_iUnion fun g => hV.preimage (rightTranslate L hinv g).continuous

end TopologyByExample.OpenProblems.Solutions.TbeOp3236

end
end _Consolidated_005
