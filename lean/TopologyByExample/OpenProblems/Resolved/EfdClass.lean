/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.Resolved.NbhdExtensor
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.Enlarge
import TopologyByExample.OpenProblems.Resolved.JoinSplit
import TopologyByExample.OpenProblems.Resolved.JoinSpace
import TopologyByExample.OpenProblems.Resolved.TrLDim
import all TopologyByExample.OpenProblems.Resolved.IPolyhedra
import TopologyByExample.OpenProblems.Resolved.Polyhedron
import TopologyByExample.OpenProblems.Resolved.PolyhedronExtensor
import TopologyByExample.OpenProblems.Resolved.Helpers.DimensionGap
import TopologyByExample.Theorems.PolishSpacesExclusionsV3
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Tactic

/-!
# The class efd-C is closed under joins

An ANR-compactum `L` is in the class efd-C if each compact metrizable space of finite dimension
modulo `L` has finite covering dimension. We show that the join of two members is a member. Let the
join of `K` and `L` be an absolute extensor for the compact metrizable space `X`. Countably many
partial maps to `K` extend to the complements of closed sets for which `L` is an absolute extensor.
The dimensions of these sets are bounded, and `K` is an absolute extensor for the closed sets in the
complement of their union, so `X` is finite-dimensional. In particular the class is closed under
suspensions.

The circle is the join of two two-point spaces, so it is in the class. As it is connected, it is not
an `I`-polyhedron.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.EfdClass

open QagtPartQ1 JoinCoord NbhdExtensor

/-- Compact metrizable spaces for which `K` is an absolute extensor are finite-dimensional. -/
def FinExt (K : Type) [TopologicalSpace K] : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X → IsAbsExtensor X K →
    ∃ n, OpenProblems.CoveringDimLe n X

/-- The compact metrizable neighbourhood extensors with the above property. -/
structure Nice (K : Type) [TopologicalSpace K] : Prop where
  /-- The space is not empty. -/
  nonempty : Nonempty K
  /-- The space is compact. -/
  compact : CompactSpace K
  /-- The space is metrizable. -/
  metrizable : MetrizableSpace K
  /-- The space is a neighbourhood extensor. -/
  nbhdExt : NbhdExt K
  /-- The space detects finite dimension. -/
  finExt : FinExt K

/-! ### Uniform bounds -/

section Sum

variable {Y : ℕ → Type} [∀ n, TopologicalSpace (Y n)]

instance [∀ n, CompactSpace (Y n)] : WeaklyLocallyCompactSpace (Σ n, Y n) :=
  ⟨fun p ↦ ⟨range (Sigma.mk p.1), isCompact_range continuous_sigmaMk,
    isOpen_range_sigmaMk.mem_nhds ⟨p.2, rfl⟩⟩⟩

theorem isClosedEmbedding_summand [∀ n, CompactSpace (Y n)] [∀ n, T2Space (Y n)] (n : ℕ) :
    IsClosedEmbedding fun x : Y n ↦ ((⟨n, x⟩ : Σ n, Y n) : OnePoint (Σ n, Y n)) :=
  (OnePoint.continuous_coe.comp continuous_sigmaMk).isClosedEmbedding
    (OnePoint.coe_injective.comp sigma_mk_injective)

theorem metrizableSpace_onePoint [∀ n, CompactSpace (Y n)] [∀ n, MetrizableSpace (Y n)] :
    MetrizableSpace (OnePoint (Σ n, Y n)) := by
  have := PolishSpaces.secondCountableTopology_onePoint_of_locallyCompact (X := Σ n, Y n)
  exact metrizableSpace_of_t3_secondCountable _

/-- If `K` is an absolute extensor for all summands, then it is one for the one-point
compactification of the sum. -/
theorem isAbsExtensor_onePoint [∀ n, CompactSpace (Y n)] [∀ n, MetrizableSpace (Y n)] {K : Type}
    [TopologicalSpace K] [Nonempty K] (hK : NbhdExt K) (hY : ∀ n, IsAbsExtensor (Y n) K) :
    IsAbsExtensor (OnePoint (Σ n, Y n)) K := by
  classical
  have := metrizableSpace_onePoint (Y := Y)
  intro F hF f hf
  have k₀ := Classical.arbitrary K
  let f' : OnePoint (Σ n, Y n) → K := fun z ↦ if hz : z ∈ F then f ⟨z, hz⟩ else k₀
  have hf'e : ∀ z (hz : z ∈ F), f' z = f ⟨z, hz⟩ := fun z hz ↦ dite_eq_left hz
  have hf'F : ContinuousOn f' F := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact hf.congr fun z ↦ (hf'e z.val z.property).symm
  have hf' : ContinuousOn f' (F ∪ {OnePoint.infty}) :=
    hf'F.union_of_isClosed (continuousOn_singleton _ _) hF isClosed_singleton
  obtain ⟨U, g, hU, hFU, hg, hgf⟩ := hK _ _ f' (hF.union isClosed_singleton) hf'
  have hinf : OnePoint.infty ∈ U := hFU (Or.inr rfl)
  have hgF : ∀ z (hz : z ∈ F), g z = f ⟨z, hz⟩ := fun z hz ↦ (hgf (Or.inl hz)).trans (hf'e z hz)
  let i : ∀ n, Y n → OnePoint (Σ n, Y n) := fun n x ↦ ((⟨n, x⟩ : Σ n, Y n) : OnePoint _)
  have hi : ∀ n, Continuous (i n) := fun n ↦ (isClosedEmbedding_summand n).continuous
  -- extensions over the summands
  have hex : ∀ n, ∃ h : Y n → K, Continuous h ∧ (∀ x (hx : i n x ∈ F), h x = f ⟨_, hx⟩) ∧
      ((∀ x, i n x ∈ U) → ∀ x, h x = g (i n x)) := fun n ↦ by
    by_cases hn : ∀ x, i n x ∈ U
    · exact ⟨fun x ↦ g (i n x), hg.comp_continuous (hi n) hn, fun x hx ↦ hgF _ hx,
        fun _ _ ↦ rfl⟩
    · obtain ⟨h, hh, hhf⟩ := hY n (i n ⁻¹' F) (hF.preimage (hi n)) (fun x ↦ f ⟨i n x, x.property⟩)
        (hf.comp (((hi n).comp continuous_subtypeVal).subtype_mk _))
      exact ⟨h, hh, fun x hx ↦ hhf ⟨x, hx⟩, fun h ↦ absurd h hn⟩
  choose h hh hhf hhg using hex
  let G : OnePoint (Σ n, Y n) → K := fun z ↦
    OnePoint.elim z (g OnePoint.infty) fun p : Σ n, Y n ↦ h p.1 p.2
  have hfst : Continuous (Sigma.fst : (Σ n, Y n) → ℕ) := continuous_sigma fun _ ↦ continuous_const
  -- all but finitely many summands are contained in the neighbourhood
  have hUc : IsCompact (((↑) : (Σ n, Y n) → OnePoint (Σ n, Y n)) ⁻¹' U)ᶜ :=
    ((OnePoint.isOpen_iff_of_mem hinf).1 hU).2
  let B : Set ℕ := Sigma.fst '' (((↑) : (Σ n, Y n) → OnePoint (Σ n, Y n)) ⁻¹' U)ᶜ
  have hBf : B.Finite := isCompact_iff_finite.1 (hUc.image hfst)
  have hB : ∀ n, n ∉ B → ∀ x, i n x ∈ U := fun n hn x ↦ by
    by_contra hx
    exact hn ⟨⟨n, x⟩, hx, rfl⟩
  have hBc : IsCompact (Sigma.fst ⁻¹' B : Set (Σ n, Y n)) := by
    have : (Sigma.fst ⁻¹' B : Set (Σ n, Y n)) = ⋃ n ∈ B, range (Sigma.mk n) := by
      ext ⟨n, x⟩
      simp only [mem_preimage, mem_iUnion]
      constructor
      · intro hn
        exact ⟨n, hn, x, rfl⟩
      · rintro ⟨m, hm, y, hy⟩
        obtain rfl : m = n := congrArg Sigma.fst hy
        exact hm
    rw [this]
    exact hBf.isCompact_biUnion fun n _ ↦ isCompact_range continuous_sigmaMk
  refine ⟨G, continuous_iff_continuousAt.2 fun z ↦ ?_, fun z ↦ ?_⟩
  · induction z using OnePoint.rec with
    | infty =>
      have hO : IsOpen (((↑) : (Σ n, Y n) → OnePoint (Σ n, Y n)) '' (Sigma.fst ⁻¹' B))ᶜ :=
        OnePoint.isOpen_compl_image_coe.2
          ⟨(isClosed_discrete B).preimage hfst, hBc⟩
      refine (hg.continuousAt (hU.mem_nhds hinf)).congr ?_
      filter_upwards [hO.mem_nhds OnePoint.infty_notMem_image_coe] with z hz
      induction z using OnePoint.rec with
      | infty => rfl
      | coe p =>
        obtain ⟨n, x⟩ := p
        exact (hhg n (hB n fun hn ↦ hz ⟨⟨n, x⟩, hn, rfl⟩) x).symm
    | coe p =>
      refine OnePoint.continuousAt_coe.2 ?_
      have : Continuous fun p : Σ n, Y n ↦ h p.1 p.2 := continuous_sigma fun n ↦ hh n
      exact this.continuousAt
  · obtain ⟨z, hz⟩ := z
    induction z using OnePoint.rec with
    | infty => exact hgF _ hz
    | coe p => exact hhf p.1 p.2 hz

end Sum

/-- The dimensions are bounded. -/
theorem exists_bound {K : Type} [TopologicalSpace K] [Nonempty K] (hK : NbhdExt K)
    (hf : FinExt K) : ∃ n, ∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X →
      IsAbsExtensor X K → OpenProblems.CoveringDimLe n X := by
  by_contra! hcon
  choose Y tY hc hm ha hd using hcon
  obtain ⟨n, hn⟩ := hf (OnePoint (Σ n, Y n)) inferInstance metrizableSpace_onePoint
    (isAbsExtensor_onePoint hK ha)
  exact hd n (DimBasic.coveringDimLe_of_isClosedEmbedding (isClosedEmbedding_summand n) hn)

/-! ### Joins -/

/-- The join of two members is a member. -/
theorem Nice.join {K L : Type} [tK : TopologicalSpace K] [tL : TopologicalSpace L] (hK : Nice K)
    (hL : Nice L) : Nice (TopJoin K L) := by
  have := hK.nonempty
  have := hL.nonempty
  have := hK.compact
  have := hL.compact
  have := hK.metrizable
  have := hL.metrizable
  have hne : Nonempty (TopJoin K L) :=
    ⟨JoinCoord.mk (Classical.arbitrary K) (Classical.arbitrary L) 0⟩
  refine ⟨hne, inferInstance, metrizableSpace, nbhdExt_join hK.nbhdExt hL.nbhdExt,
    fun X _ _ _ hX ↦ ?_⟩
  obtain ⟨m, hm⟩ := exists_bound hK.nbhdExt hK.finExt
  obtain ⟨n, hn⟩ := exists_bound hL.nbhdExt hL.finExt
  obtain ⟨D, V, ψ, hD, hV, hDV, hψ, hfam⟩ := exists_test_family hK.nbhdExt X
  choose E φ hE hDE hφ hφψ hEL using fun i ↦
    JoinSplit.exists_split hL.nbhdExt hX (hD i) (hV i) (hDV i) (hψ i)
  obtain ⟨d, hd⟩ := Enlarge.exists_coveringDimLe hE (n := n) (m := m)
    (fun i ↦ DimBasic.coveringDimLe_iff.1 (hn (E i)
      (isCompact_iff_compactSpace.1 (hE i).isCompact) inferInstance (hEL i)))
    fun F hF hFE ↦ DimBasic.coveringDimLe_iff.1 (hm F
      (isCompact_iff_compactSpace.1 hF.isCompact) inferInstance (hfam F hF fun i ↦
        ⟨φ i, (hφ i).mono (Set.disjoint_left.1 (hFE i)), (hφψ i).mono inter_subset_left⟩))
  exact ⟨d, DimBasic.coveringDimLe_iff.2 hd⟩

theorem Nice.iterated {K : Type} [tK : TopologicalSpace K] (hK : Nice K) (n : ℕ) :
    @Nice (IteratedJoin n K) (iteratedJoinTop K tK n) := by
  induction n with
  | zero => exact hK
  | succ n ih => exact Nice.join (tK := tK) (tL := iteratedJoinTop K tK n) hK ih

theorem Nice.isEfdC {K : Type} [tK : TopologicalSpace K] (hK : Nice K) : IsEfdC K :=
  fun X _ hc hm ⟨n, hn⟩ ↦
    @Nice.finExt (IteratedJoin n K) (iteratedJoinTop K tK n) (hK.iterated n) X _ hc hm hn

theorem nice_of_isEfdC {K : Type} [TopologicalSpace K] (hK : IsANRCompact K) (h : IsEfdC K) :
    Nice K :=
  ⟨hK.1, hK.2.1, hK.2.2.1, nbhdExt_of_isANRCompact hK, fun X _ hc hm hX ↦ h X hc hm ⟨0, hX⟩⟩

/-- TBE-OP-4490: the class efd-C is closed under joins. -/
theorem op4490 : FedorchukJoinPreservesEfdC := by
  intro L₁ L₂ _ _ h₁ h₂ hL₁ hL₂
  exact ((nice_of_isEfdC h₁ hL₁).join (nice_of_isEfdC h₂ hL₂)).isEfdC

/-! ### The circle -/

theorem nice_bool : Nice Bool := by
  classical
  refine ⟨inferInstance, inferInstance, inferInstance, fun Z _ _ A f hA hf ↦ ?_,
    fun X _ _ _ hX ↦ ⟨0, ?_⟩⟩
  · have hc : ∀ b, IsClosed (A ∩ f ⁻¹' {b}) := fun b ↦
      hf.preimage_isClosed_of_isClosed hA (isClosed_discrete _)
    obtain ⟨U, V, hU, hV, hAU, hAV, hUV⟩ := normal_separation (hc true) (hc false)
      (Set.disjoint_left.2 fun x hx hx' ↦ by simp [show f x = true from hx.2] at hx')
    refine ⟨U ∪ V, fun x ↦ decide (x ∈ U), hU.union hV, fun x hx ↦ ?_, ?_, fun x hx ↦ ?_⟩
    · cases h : f x
      · exact Or.inr (hAV ⟨hx, h⟩)
      · exact Or.inl (hAU ⟨hx, h⟩)
    · rintro x (hx | hx)
      · refine ContinuousAt.continuousWithinAt ((continuousAt_const (y := true)).congr ?_)
        filter_upwards [hU.mem_nhds hx] with y hy
        exact (decide_eq_true hy).symm
      · refine ContinuousAt.continuousWithinAt ((continuousAt_const (y := false)).congr ?_)
        filter_upwards [hV.mem_nhds hx] with y hy
        exact (decide_eq_false (Set.disjoint_right.1 hUV hy)).symm
    · change decide (x ∈ U) = f x
      cases h : f x
      · exact decide_eq_false (Set.disjoint_right.1 hUV (hAV ⟨hx, h⟩))
      · exact decide_eq_true (hAU ⟨hx, h⟩)
  · refine DimBasic.coveringDimLe_iff.2 (DimBasic.coveringDimLe_iff.1
      (DimensionGap.coveringDimLe_of_largeInductiveDimLe (n := 0) fun F U hF hU hFU ↦ ?_))
    let v : X → Bool := fun x ↦ decide (x ∈ F)
    have hv₀ : EqOn v (fun _ ↦ true) F := fun x hx ↦ decide_eq_true hx
    have hv₁ : EqOn v (fun _ ↦ false) Uᶜ := fun x hx ↦ decide_eq_false fun h ↦ hx (hFU h)
    obtain ⟨g, hg, hgv⟩ := hX (F ∪ Uᶜ) (hF.union hU.isClosed_compl) _
      ((continuousOn_const.congr hv₀).union_of_isClosed (continuousOn_const.congr hv₁) hF
        hU.isClosed_compl).domRestrict
    have ho : IsClopen (g ⁻¹' {true}) := (isClopen_discrete _).preimage hg
    refine ⟨g ⁻¹' {true}, ho.isOpen, fun x hx ↦ (hgv ⟨x, Or.inl hx⟩).trans (hv₀ hx), fun x hx ↦ ?_,
      ho.frontier_eq⟩
    by_contra hxU
    have h : g x = false := (hgv ⟨x, Or.inr hxU⟩).trans (hv₁ hxU)
    exact Bool.false_ne_true (h.symm.trans hx)

/-- TBE-OP-4237: the class efd-C is closed under suspensions. -/
theorem op4237 : FedorchukSuspensionPreservesEfdC := by
  intro L _ h hL
  exact (nice_bool.join (nice_of_isEfdC h hL)).isEfdC

theorem isCompactPolyhedron_join : IsCompactPolyhedron (TopJoin Bool Bool) := by
  obtain ⟨m, K, hK, ⟨e⟩⟩ := CircleExtensor.isCompactPolyhedron_bool
  obtain ⟨e'⟩ := JoinDim.nonempty_homeomorph_join hK hK e e
  exact ⟨_, _, JoinDim.isSimplicialComplex_joinC hK hK, ⟨e'⟩⟩

theorem joinedIn_join (k k' l l' : Bool) (t t' : unitInterval) :
    Joined (mk k l t) (mk k' l' t') := by
  have h : ∀ (k l : Bool) (s t : unitInterval), Joined (mk k l s) (mk k l t) := fun k l s t ↦ by
    have hc : Continuous fun t : unitInterval ↦ mk k l t :=
      continuous_mk.comp (f := fun t : unitInterval ↦ (k, l, t)) (by fun_prop)
    have : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.1
      ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, by simp⟩)
    exact (PathConnectedSpace.joined s t).map hc
  have h1 : Joined (mk k l t) (mk k' l 1) := mk_one k k' l ▸ h k l t 1
  have h2 : Joined (mk k' l 1) (mk k' l' 0) := mk_zero k' l l' ▸ h k' l 1 0
  exact h1.trans (h2.trans (h k' l' 0 t'))

instance : PreconnectedSpace (TopJoin Bool Bool) := by
  have : PathConnectedSpace (TopJoin Bool Bool) := ⟨⟨mk true true 0⟩, fun z z' ↦ by
    obtain ⟨k, l, t, rfl⟩ := exists_mk z
    obtain ⟨k', l', t', rfl⟩ := exists_mk z'
    exact joinedIn_join k k' l l' t t'⟩
  infer_instance

/-- TBE-OP-4606: the circle is a compact polyhedron in the class efd-C, but it is not an
`I`-polyhedron. -/
theorem op4606 : ¬ FedorchukIPolyhedronEqualsEfdC := by
  classical
  intro h
  refine Polyhedron.not_isIPolyhedron (L := TopJoin Bool Bool) ?_
    (h _ isCompactPolyhedron_join (nice_bool.join nice_bool).isEfdC)
  obtain ⟨m, K, hK, ⟨e⟩⟩ := isCompactPolyhedron_join
  rcases Polyhedron.joined_or_split hK with hj | ⟨V, ⟨v, hv⟩, ⟨w, hw⟩, hVK⟩
  · intro X _ _ hX F hF f hf
    obtain ⟨g, hg, hgf⟩ := Polyhedron.isAbsExtensor_of_joined hK hj hX F hF (e ∘ f)
      (e.continuous.comp hf)
    exact ⟨e.symm ∘ g, e.symm.continuous.comp hg, fun x ↦ by simp [hgf]⟩
  -- the sum of the coordinates in `V` is zero or one
  let σ : GeomRealization K → ℝ := fun x ↦ ∑ i, if i ∈ V then x.val i else 0
  have hσ : Continuous σ := continuous_finsetSum _ fun i _ ↦ by
    by_cases hi : i ∈ V
    · simp only [hi, ite_true]
      exact (continuous_apply i).comp continuous_subtypeVal
    · simp only [hi, ite_false]
      exact continuous_const
  have h01 : ∀ x, σ x = 0 ∨ σ x = 1 := fun x ↦ by
    obtain ⟨-, h1, s, hs, hxs⟩ := x.property
    rcases hVK s hs with hsV | hsV
    · right
      rw [← h1]
      refine Finset.sum_congr rfl fun i _ ↦ ?_
      by_cases hi : i ∈ V
      · exact ite_eq_left hi
      · rw [ite_eq_right hi]
        by_contra hne
        exact hi (hsV (hxs i (Ne.symm hne)))
    · left
      refine Finset.sum_eq_zero fun i _ ↦ ?_
      by_cases hi : i ∈ V
      · rw [ite_eq_left hi]
        by_contra hne
        exact hsV (hxs i hne) hi
      · exact ite_eq_right hi
  have hσv : σ (Polyhedron.vert hK v) = 1 := by
    simp only [σ, Polyhedron.vert_apply]
    rw [Finset.sum_eq_single v (fun i _ hi ↦ by simp [hi]) (by simp)]
    simp [hv]
  have hσw : σ (Polyhedron.vert hK w) = 0 := by
    simp only [σ, Polyhedron.vert_apply]
    refine Finset.sum_eq_zero fun i _ ↦ ?_
    by_cases hi : i ∈ V
    · have : i ≠ w := fun h ↦ hw (h ▸ hi)
      simp [this]
    · exact ite_eq_right hi
  have : PreconnectedSpace (GeomRealization K) :=
    e.surjective.denseRange.preconnectedSpace e.continuous
  obtain ⟨x, hx⟩ := mem_range_of_exists_le_of_exists_ge (c := (1 / 2 : ℝ)) hσ
    ⟨_, hσw.le.trans (by norm_num)⟩ ⟨_, (by norm_num : (1 / 2 : ℝ) ≤ 1).trans hσv.ge⟩
  rcases h01 x with h0 | h1
  · rw [hx] at h0
    norm_num at h0
  · rw [hx] at h1
    norm_num at h1

end TopologyByExample.OpenProblems.Resolved.EfdClass
