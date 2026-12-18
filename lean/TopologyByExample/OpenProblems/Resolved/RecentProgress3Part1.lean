/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov, Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Normed.Algebra.Spectrum
public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.Normed.Operator.Banach
public import Mathlib.Analysis.Normed.Operator.NormedSpace
public import Mathlib.Data.ZMod.Basic
public import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.Topology.Algebra.Group.ClosedSubgroup
public import Mathlib.Topology.Algebra.Group.Compact
public import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Algebra.Group.Units
public import Mathlib.Topology.Algebra.Order.Field
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.ShrinkingLemma
import Mathlib.Analysis.CStarAlgebra.Classes
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
public import TopologyByExample.Spaces.SparseTwin017
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.Consolidated.TbeOp0149
import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.Consolidated.GeneralLayer035
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer006
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer017
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.GroupTheory.SemidirectProduct
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer010

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1`

Consolidated from 25 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: ClosedEmbedding/Extension.lean
section _Consolidated_014

/-!
# Closed embeddings into countably compact totally minimal groups

We give the topological part of the answer to Dikranjan and Megrelishvili,
*Minimality Conditions in Topological Groups*, Question 8.22(3), p. 311.
The companion unitary group argument supplies the compact ambient group
required in `closed_embedding_of_lifts`.

Write K for the compact completion of G. Suppose K embeds in a compact W, and
a closed subgroup H of W centralizes K, intersects K trivially, and meets every
central coset of every closed normal subgroup. The last property is preserved
under products. Indeed, take commutators supported on just one coordinate,
then use the closedness of the normal subgroup to assemble the corrections.

In a power of W indexed by the reals take the subgroup M of tuples that
agree outside some countable set with a point of the H-power times a constant
from G. The constant copy of G in M is closed since it is the intersection of
M with the constant copy of K. Countable compactness follows by taking a
cluster point of the sequence of constants in G, then taking limits along
the same ultrafilter in the compact power. The exceptional coordinates of a
sequence have countable union, so the limit remains in M.

For any closed normal subgroup N of this power we may adjust any element of
N to lie in H outside a prescribed finite set of coordinates while remaining
in N. This proves total density. The final step is the following version of
the closed graph argument, adapting the proof for abelian groups in
`CriticalPowers.TotalDense (PR #744)` and the normality argument in `TbeOp0898.Criterion`.

For a continuous surjection q from a subgroup D of a compact group K, close
the graph of q in the product. Above the identity in the target this closed
graph defines a closed subgroup M of K, intersecting D in the kernel of q.
By total density this kernel is dense in M. Thus if the closure of the graph
restricted to the complement of the saturation of U met a fibre over q(U),
we could translate back into U using a kernel element. Projecting off the
compact factor now shows that q(U) is open.

This proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public section
namespace TopologyByExample.OpenProblems.Solutions.ClosedEmbedding
open Set Function Filter Topology TopologicalSpace
noncomputable section

/-- A totally dense subgroup of a compact Hausdorff group is totally minimal. -/
theorem total_of_dense {D K : Type} [Group D] [Group K]
    [TopologicalSpace D] [TopologicalSpace K] [IsTopologicalGroup K]
    [CompactSpace K] [T2Space K] (f : D →* K) (hf : IsEmbedding f)
    (dense : DenseRange f)
    (hd : ∀ H : Subgroup K, H.Normal → IsClosed (H : Set K) → ∀ x ∈ H,
      x ∈ closure ((H : Set K) ∩ Set.range f)) : IsTotallyMinimalGroup D := by
  have : IsTopologicalGroup D := hf.toIsInducing.isTopologicalGroup f
  refine ⟨this, hf.t2Space, ?_⟩
  intro H _ _ q hH hT hq hs U hU
  let g := f.prod q
  let M := g.range.topologicalClosure.comap (MonoidHom.inl K H)
  have hMc : IsClosed (M : Set K) :=
    g.range.isClosed_topologicalClosure.preimage
      (show Continuous (MonoidHom.inl K H) from continuous_id.prodMk continuous_const)
  have hnM : M.Normal := by
    constructor
    intro n hn k
    let S := {a : K | a * n * a⁻¹ ∈ M}
    have hs' : IsClosed S :=
      hMc.preimage ((continuous_id.mul continuous_const).mul continuous_id.inv)
    apply closure_minimal (s := range f) (t := S) _ hs' (dense k)
    rintro _ ⟨a, rfl⟩
    let R := g.range.topologicalClosure
    have hmem := g.range.le_topologicalClosure (show g a ∈ g.range from ⟨a, rfl⟩)
    have hc := R.mul_mem (R.mul_mem hmem hn) (R.inv_mem hmem)
    change (f a * n * (f a)⁻¹, q a * 1 * (q a)⁻¹) ∈ R at hc
    change (f a * n * (f a)⁻¹, (1 : H)) ∈ R
    simpa only [mul_one, mul_inv_cancel] using hc
  have hker (d : D) (h : f d ∈ M) : q d = 1 := by
    by_contra hne
    obtain ⟨V, W, hv, hw, hvd, hw1, hvw⟩ := t2_separation hne
    obtain ⟨O, ho, he⟩ := hf.toIsInducing.isOpen_iff.mp (hv.preimage hq)
    have hfd : f d ∈ O := show d ∈ f ⁻¹' O by rw [he]; exact hvd
    change (f d, (1 : H)) ∈ closure (Set.range g) at h
    obtain ⟨_, ⟨hx, hy⟩, a, rfl⟩ :=
      mem_closure_iff.mp h (O ×ˢ W) (ho.prod hw) ⟨hfd, hw1⟩
    have ha : a ∈ f ⁻¹' O := hx
    rw [he] at ha
    exact hvw.ne_of_mem ha hy rfl
  let C := closure (g '' (q ⁻¹' (q '' U)ᶜ))
  have he : (q '' U)ᶜ = Prod.snd '' C := by
    ext y
    constructor
    · intro hy
      obtain ⟨d, rfl⟩ := hs y
      exact ⟨g d, subset_closure ⟨d, hy, rfl⟩, rfl⟩
    rintro ⟨⟨k, y⟩, hk, rfl⟩ ⟨d, hdU, rfl⟩
    have hk' : (k, q d) ∈ g.range.topologicalClosure :=
      closure_mono (image_subset_range _ _) hk
    have hm : k⁻¹ * f d ∈ M := by
      have ht := g.range.topologicalClosure.mul_mem
        (g.range.topologicalClosure.inv_mem hk')
        (show (f d, q d) ∈ g.range.topologicalClosure from
          g.range.le_topologicalClosure ⟨d, rfl⟩)
      change (k⁻¹ * f d, (1 : H)) ∈ g.range.topologicalClosure
      change (k⁻¹ * f d, (q d)⁻¹ * q d) ∈ g.range.topologicalClosure at ht
      rwa [inv_mul_cancel] at ht
    obtain ⟨O, ho, hu⟩ := hf.toIsInducing.isOpen_iff.mp hU
    have hfd : f d ∈ O := show d ∈ f ⁻¹' O by rw [hu]; exact hdU
    obtain ⟨_, ha, hm', a, rfl⟩ := mem_closure_iff.mp (hd M hnM hMc _ hm)
      ((k * ·) ⁻¹' O) (ho.preimage (continuous_const.mul continuous_id))
      (show k * (k⁻¹ * f d) ∈ O by simpa only [mul_inv_cancel_left])
    obtain ⟨_, hb, b, hbad, rfl⟩ := mem_closure_iff.mp hk
      ((fun z : K × H ↦ z.1 * f a) ⁻¹' O)
      (ho.preimage (continuous_fst.mul continuous_const)) ha
    have hb' : b * a ∈ f ⁻¹' O := by
      rw [mem_preimage, map_mul]
      exact hb
    rw [hu] at hb'
    exact hbad ⟨b * a, hb', by rw [map_mul, hker a hm', mul_one]⟩
  rw [← isClosed_compl_iff, he]
  exact isClosedMap_snd_of_compactSpace C isClosed_closure

/-- Every central coset of a closed normal subgroup meets H. -/
@[expose] def Lifts {W : Type} [Group W] [TopologicalSpace W] (H : Subgroup W) : Prop :=
  ∀ (N : Subgroup W), N.Normal → IsClosed (N : Set W) →
    ∀ x : W, (∀ y, y * x * y⁻¹ * x⁻¹ ∈ N) → ∃ z ∈ H, z * x⁻¹ ∈ N

section Products

variable {ι : Type} {A : ι → Type} [∀ i, Group (A i)] [∀ i, TopologicalSpace (A i)]

private theorem from_single [DecidableEq ι] (N : Subgroup ((i : ι) → A i))
    (hc : IsClosed (N : Set ((i : ι) → A i))) (x : (i : ι) → A i)
    (hx : ∀ i, Pi.mulSingle i (x i) ∈ N) : x ∈ N := by
  rw [← SetLike.mem_coe, ← hc.closure_eq]
  apply mem_closure_iff.mpr
  intro U hu hU
  obtain ⟨_, ⟨V, J, _, rfl⟩, hxJ, hJU⟩ :=
    (isTopologicalBasis_pi fun i : ι =>
      isTopologicalBasis_opens (α := A i)).mem_nhds_iff.mp (hu.mem_nhds hU)
  have hmem (F : Finset ι) : (fun i => if i ∈ F then x i else 1) ∈ N := by
    induction F using Finset.induction_on with
    | empty => simp only [Finset.notMem_empty, ite_false]; exact N.one_mem
    | @insert i F hi ih =>
      have h := N.mul_mem (hx i) ih
      convert h using 1
      funext j
      by_cases hji : j = i
      · subst j
        simp only [Finset.mem_insert, hi, or_false, ↓reduceIte, Pi.mul_apply, Pi.mulSingle_eq_same,
            mul_one]
      · simp only [Finset.mem_insert, hji, false_or, Pi.mul_apply, ne_eq, not_false_eq_true,
          Pi.mulSingle_eq_of_ne, mul_ite, one_mul, mul_one]
  refine ⟨_, hJU ?_, hmem J⟩
  intro i hi
  simpa only [ite_eq_left (show i ∈ J from hi)] using hxJ i hi

private theorem lift_each (H : (i : ι) → Subgroup (A i)) (hl : ∀ i, Lifts (H i))
    [DecidableEq ι] (N : Subgroup ((i : ι) → A i)) (hn : N.Normal)
    (hc : IsClosed (N : Set ((i : ι) → A i))) (x : (i : ι) → A i)
    (hx : ∀ y, y * x * y⁻¹ * x⁻¹ ∈ N) :
    ∀ i, ∃ z ∈ H i, Pi.mulSingle i (z * (x i)⁻¹) ∈ N := by
  have aux (i : ι) : ∃ z ∈ H i, Pi.mulSingle i (z * (x i)⁻¹) ∈ N := by
    let m := MonoidHom.mulSingle A i
    have cm : Continuous m := continuous_mulSingle i
    apply hl i (N.comap m) inferInstance (hc.preimage cm) (x i)
    intro y
    change Pi.mulSingle i _ ∈ N
    convert hx (Pi.mulSingle i y) using 1
    funext j
    by_cases h : j = i
    · subst j
      simp only [Pi.mulSingle_eq_same, Pi.mul_apply, Pi.inv_apply]
    · simp only [Pi.mulSingle_eq_of_ne h, Pi.mul_apply, one_mul, Pi.inv_apply, inv_one, mul_one,
        mul_inv_cancel]
  exact aux

/-- The lifting condition is preserved under arbitrary products. -/
theorem lifts_pi (H : (i : ι) → Subgroup (A i)) (hl : ∀ i, Lifts (H i)) :
    Lifts (Subgroup.pi univ H) := by
  classical
  intro N hn hc x hx
  choose z hz hz' using lift_each H hl N hn hc x hx
  exact ⟨z, (Subgroup.mem_pi univ).mpr (fun i _ => hz i), from_single N hc _ hz'⟩

end Products

section Extension

variable {G W : Type} [Group G] [Group W] (f : G →* W) (H : Subgroup W)
    (comm : ∀ g h, h ∈ H → Commute (f g) h)

private def extension : Subgroup (ℝ → W) where
  carrier := {x | ∃ g : G, {r | x r * (f g)⁻¹ ∉ H}.Countable}
  one_mem' := ⟨1, by simp⟩
  mul_mem' := by
    rintro x y ⟨g, hg⟩ ⟨k, hk⟩
    refine ⟨g * k, (hg.union hk).mono ?_⟩
    intro r
    contrapose
    simp only [mem_union, mem_ofPred_eq, not_or, not_not, Pi.mul_apply, map_mul, mul_inv_rev]
    rintro ⟨hx, hy⟩
    convert H.mul_mem hx hy using 1
    rw [mul_assoc (x r) ((f g)⁻¹), (comm g _ hy).inv_left.eq]
    group
  inv_mem' := by
    rintro x ⟨g, hg⟩
    refine ⟨g⁻¹, hg.mono ?_⟩
    intro r
    contrapose
    simp only [mem_ofPred_eq, not_not, Pi.inv_apply, map_inv, inv_inv]
    intro hx
    have h := comm g _ (H.inv_mem hx)
    simp only [mul_inv_rev, inv_inv] at h
    have ht : (x r)⁻¹ * f g = f g * (x r)⁻¹ :=
      mul_left_cancel (by rw [← mul_assoc]; exact h.eq.symm : f g * ((x r)⁻¹ * f g) = _)
    simpa only [ht, mul_inv_rev, inv_inv] using H.inv_mem hx

variable [TopologicalSpace G] [TopologicalSpace W] [CompactSpace W]
    [IsTopologicalGroup W] [T2Space W]

omit [T2Space W] in
private theorem extension_countablyCompact [CountablyCompactSpace G] (cf : Continuous f)
    (hc : IsClosed (H : Set W)) : CountablyCompactSpace (extension f H comm) := by
  refine isCountablyCompact_univ_iff.mp (.of_seq_clusterPt fun x _ => ?_)
  have hx (n : ℕ) : ∃ g, {r | (x n).val r * (f g)⁻¹ ∉ H}.Countable := (x n).property
  choose g hg using hx
  obtain ⟨b, _, hb⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt g (by simp)
  obtain ⟨p, hp, ht⟩ := mapClusterPt_iff_ultrafilter.mp hb
  let q := p.map (Subtype.val ∘ x)
  have hl : Tendsto (Subtype.val ∘ x) p (𝓝 q.lim) := q.le_nhds_lim
  have hq : q.lim ∈ extension f H comm := by
    refine ⟨b, (countable_iUnion hg).mono ?_⟩
    intro r
    contrapose
    simp only [mem_iUnion, mem_ofPred_eq, not_exists, not_not]
    intro h
    exact hc.mem_of_tendsto ((tendsto_pi_nhds.mp hl r).mul
      (cf.continuousAt.tendsto.comp ht).inv) (Eventually.of_forall h)
  refine ⟨⟨q.lim, hq⟩, mem_univ _, mapClusterPt_iff_ultrafilter.mpr ⟨p, hp, ?_⟩⟩
  exact IsEmbedding.subtypeVal.toIsInducing.tendsto_nhds_iff.mpr hl

omit [TopologicalSpace G] in
private theorem extension_total (hl : Lifts H) : IsTotallyMinimalGroup (extension f H comm) := by
  let M := extension f H comm
  have aux (N : Subgroup (ℝ → W)) (hn : N.Normal) (hc : IsClosed (N : Set (ℝ → W)))
      (x : ℝ → W) (hx : x ∈ N) : x ∈ closure ((N : Set (ℝ → W)) ∩ range M.subtype) := by
    have hcomm (y : ℝ → W) : y * x * y⁻¹ * x⁻¹ ∈ N :=
      N.mul_mem (hn.conj_mem x hx y) (N.inv_mem hx)
    choose z hz hz' using lift_each (fun _ : ℝ => H) (fun _ => hl) N hn hc x hcomm
    apply mem_closure_iff.mpr
    intro U hu hU
    obtain ⟨_, ⟨V, J, _, rfl⟩, hxJ, hJU⟩ :=
      (isTopologicalBasis_pi fun _ : ℝ =>
        isTopologicalBasis_opens (α := W)).mem_nhds_iff.mp (hu.mem_nhds hU)
    let y := fun r => if r ∈ J then x r else z r
    have hy : y ∈ M := by
      refine ⟨1, J.countable_toSet.mono ?_⟩
      intro r
      contrapose
      simp only [Finset.mem_coe, mem_ofPred_eq, map_one, inv_one, mul_one, not_not]
      intro h
      simpa [y, h] using hz r
    refine ⟨y, hJU ?_, ?_, ⟨⟨y, hy⟩, rfl⟩⟩
    · intro i hi
      simpa [y, show i ∈ J from hi] using hxJ i hi
    · have hy' : y * x⁻¹ ∈ N := by
        apply from_single N hc
        intro i
        by_cases hi : i ∈ J
        · simp only [Pi.mul_apply, hi, ↓reduceIte, Pi.inv_apply, mul_inv_cancel, Pi.mulSingle_one,
            one_mem, y]
        · simpa [y, hi] using hz' i
      simpa using N.mul_mem hy' hx
  refine total_of_dense M.subtype IsEmbedding.subtypeVal ?_ aux
  intro x
  simpa using aux ⊤ inferInstance (by simp) x (by simp)

end Extension

/-- The extension argument only requires a compact overgroup and a closed subgroup
meeting central cosets, centralizing and disjoint from the compact group. -/
theorem closed_embedding_of_lifts
    (ambient : ∀ (K : Type) [Group K] [TopologicalSpace K] [IsTopologicalGroup K]
      [CompactSpace K] [T2Space K], ∃ (W : Type) (_ : Group W) (_ : TopologicalSpace W)
      (_ : IsTopologicalGroup W) (_ : CompactSpace W) (_ : T2Space W) (j : K →* W)
      (H : Subgroup W), Continuous j ∧ IsClosed (H : Set W) ∧ Lifts H ∧
      (∀ k h, h ∈ H → Commute (j k) h) ∧ (∀ k, j k ∈ H → k = 1)) :
    RecentProgress3Part1.CountablyCompactGroupClosedSubgroupOfCountablyCompactTotallyMinimal := by
  intro G _ _ _ _ _
  obtain ⟨K, _, _, _, _, _, i, hi, _⟩ := TbeOp0898.exists_compact_completion G
  obtain ⟨W, _, _, _, _, _, j, H, cj, hc, hl, comm, sep⟩ := ambient K
  let f := j.comp i
  let c := fun g => comm (i g)
  let M := extension f H c
  let D : K → ℝ → W := fun k _ => j k
  have hD : IsClosedEmbedding D := by
    apply (show Continuous D from continuous_pi fun _ => cj).isClosedEmbedding
    intro a b h
    apply mul_inv_eq_one.mp
    apply sep
    rw [map_mul, map_inv, show j a = j b from congrFun h 0, mul_inv_cancel]
    exact H.one_mem
  let φ : G →* M := {
    toFun g := ⟨D (i g), g, by simp [D, f]⟩
    map_one' := Subtype.ext (by ext; simp only [map_one, OneMemClass.coe_one, Pi.one_apply, D])
    map_mul' := fun a b => Subtype.ext (by ext; simp [D]) }
  have cf := cj.comp hi.continuous
  refine ⟨M, _, _, φ, extension_countablyCompact f H c cf hc,
    extension_total f H c hl, ?_, ?_⟩
  · exact IsEmbedding.of_comp ((hD.continuous.comp hi.continuous).subtype_mk _)
      continuous_subtypeVal (hD.isEmbedding.comp hi)
  · have he : range φ = Subtype.val ⁻¹' range D := by
      ext x
      constructor
      · rintro ⟨g, rfl⟩
        exact ⟨i g, rfl⟩
      rintro ⟨k, hk⟩
      obtain ⟨g, hg⟩ := x.property
      have he : j k * (j (i g))⁻¹ ∈ H := by
        by_contra h
        apply Cardinal.not_countable_real
        exact hg.mono fun r _ => by change x.val r * _ ∉ H; rw [← hk]; exact h
      have hkg := sep (k * (i g)⁻¹) (by rwa [map_mul, map_inv])
      exact ⟨g, Subtype.ext (by rw [← hk, mul_inv_eq_one.mp hkg]; rfl)⟩
    rw [he]
    exact hD.isClosed_range.preimage continuous_subtypeVal


/-- The totally minimal version implies the minimal version. -/
theorem minimal_version
    (h : RecentProgress3Part1.CountablyCompactGroupClosedSubgroupOfCountablyCompactTotallyMinimal) :
    RecentProgress3Part1.CountablyCompactGroupClosedSubgroupOfCountablyCompactMinimal := by
  intro G _ _ hG hT hC
  obtain ⟨M, g, t, φ, hc, ⟨hm, ht, ho⟩, he⟩ := h G hG hT hC
  refine ⟨M, g, t, φ, hc, ⟨hm, ht, ?_⟩, he⟩
  intro t' hle htop hsep
  have hi := @ho M g t' (MonoidHom.id M) htop hsep (continuous_id_iff_le.mpr hle)
    surjective_id
  refine le_antisymm ?_ hle
  intro U hU
  simpa only [MonoidHom.id_apply, image_id'] using hi U hU

end
end TopologyByExample.OpenProblems.Solutions.ClosedEmbedding

end
end _Consolidated_014

-- Source: ClosedEmbedding/Component.lean
section _Consolidated_001


/-!
# Components and compact subgroups of countably compact minimal groups

We answer the component part of Dikranjan and Megrelishvili,
*Minimality Conditions in Topological Groups*, Question 8.17(i), p. 309.
Lucas Wiman's TbeOp3974 gives a finite group example for the derived
subgroup question. We replace the finite normal subgroup with a torus
and choose an action that detects all torus elements by commutators.

On the two-dimensional torus A take the rotation r sending (a,b) to
(−b,a+b), in additive notation. It satisfies r² = r − 1 and r³ = −1.
Let B be the cyclic group generated by r and form W = A ⋊ B. If x = (a,b)
is central modulo a normal subgroup N, its commutator with r gives r²a
in N. Conjugate twice by the inverse rotation to recover a. Consequently
the coset of x meets B.

Take the subgroup M of W to the power ℝ whose torus coordinates have
countable support. By the extension lemma with trivial input group, M is
countably compact and totally minimal. Its projection onto the power of B
has totally disconnected target. Every point of the kernel belongs to a
connected subproduct through the identity on a countable set of coordinates.
Thus this kernel is the identity component of M. It is dense in the power
of A and meets the closed diagonal subgroup trivially, so it is nonminimal.

We also answer Questions 8.22(1) and (2) negatively. Take a power of the same W
indexed by subsets of the naturals. Start with all single-coordinate elements
and a path in the power of A through the identity. Closing under division and
limits along one free ultrafilter gives a countably compact subgroup of size
at most continuum. Adjoin the centre of the ambient group. The result G
is minimal because it is dense and meets every nontrivial closed normal
subgroup. Indeed, any noncentral element has a nontrivial commutator
supported on a single coordinate.

The identity component still lies in the power of A and is therefore abelian.
Projection to the first circle in each coordinate gives only continuum many
values on G because central elements have trivial torus coordinates. But
the path encodes subsets by base-five expansions, so the successive fifth
powers of its endpoint distinguish all ultrafilters on the naturals. A compact
subgroup containing the endpoint would have to realize all these limits.

The semidirect product topology adapts TbeOp0244.Wreath.
The proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Function Set Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.ClosedEmbedding.Component
noncomputable section

private abbrev A := Circle × Circle
private def rot : MulAut A where
  toFun x := (x.2⁻¹, x.1 * x.2)
  invFun x := (x.1 * x.2, x.1⁻¹)
  left_inv x := by ext <;> simp [mul_comm]
  right_inv x := by ext <;> simp
  map_mul' x y := by ext <;> simp [mul_left_comm, mul_comm]

private theorem rot_sq (x : A) : rot (rot x) = rot x * x⁻¹ := by
  apply Prod.ext
  · exact mul_inv_rev x.1 x.2
  · change x.2⁻¹ * (x.1 * x.2) = x.1 * x.2 * x.2⁻¹
    simp only [mul_comm, mul_inv_cancel_right]

private theorem finite_rot : IsOfFinOrder rot := by
  refine isOfFinOrder_iff_pow_eq_one.mpr ⟨6, by decide, ?_⟩
  have h (x : A) : (rot ^ 3) x = x⁻¹ := by
    change rot (rot (rot x)) = x⁻¹
    rw [rot_sq (rot x), rot_sq x, mul_comm (rot x), mul_assoc, mul_inv_cancel, mul_one]
  apply MulEquiv.ext
  intro x
  rw [show 6 = 3 + 3 by rfl, pow_add, MulAut.mul_apply, h, h, inv_inv, MulAut.one_apply]

private abbrev B := Subgroup.zpowers rot
private abbrev shift : B →* MulAut A := B.subtype

private abbrev disc : TopologicalSpace B := ⊥
attribute [local instance] disc
private instance : DiscreteTopology B := ⟨rfl⟩
private instance : Finite B := finite_rot.finite_zpowers
private instance : IsTopologicalGroup B := by
  exact { continuous_mul := continuous_of_discreteTopology
          continuous_inv := continuous_of_discreteTopology }

private theorem shift_cont : Continuous (fun p : B × A => shift p.1 p.2) := by
  have hc : Continuous rot := continuous_snd.inv.prodMk (continuous_fst.mul continuous_snd)
  apply continuous_prod_of_discrete_left.mpr
  intro b
  obtain ⟨n, hn⟩ := finite_rot.mem_powers_iff_mem_zpowers.mpr b.property
  change Continuous (fun a => b.val a)
  rw [← hn]
  clear hn
  change Continuous (fun a => (rot ^ n) a)
  induction n with
  | zero => rw [pow_zero]; exact continuous_id
  | succ n ih =>
    rw [pow_succ']
    exact hc.comp ih

private abbrev W := SemidirectProduct A B shift

private abbrev coords : W ≃ A × B := SemidirectProduct.equivProd
private abbrev space : TopologicalSpace W := TopologicalSpace.induced coords inferInstance
attribute [local instance] space

private theorem inducing : IsInducing coords := ⟨rfl⟩

private theorem t2 : T2Space W := coords.injective.isEmbedding_induced.t2Space
attribute [local instance] t2

private theorem left_cont : Continuous (SemidirectProduct.left : W → A) :=
  continuous_fst.comp inducing.continuous

private theorem right_cont : Continuous (SemidirectProduct.right : W → B) :=
  continuous_snd.comp inducing.continuous

private theorem topGroup : IsTopologicalGroup W where
  continuous_mul := by
    apply inducing.continuous_iff.mpr
    exact ((left_cont.comp continuous_fst).mul
      (shift_cont.comp ((right_cont.comp continuous_fst).prodMk
        (left_cont.comp continuous_snd)))).prodMk
      ((right_cont.comp continuous_fst).mul (right_cont.comp continuous_snd))
  continuous_inv := by
    apply inducing.continuous_iff.mpr
    exact (shift_cont.comp (right_cont.inv.prodMk left_cont.inv)).prodMk right_cont.inv

attribute [local instance] topGroup

private abbrev inl : A →* W := SemidirectProduct.inl
private abbrev inr : B →* W := SemidirectProduct.inr

private theorem cont_inl : Continuous inl :=
  inducing.continuous_iff.mpr (continuous_id.prodMk continuous_const)

private theorem cont_inr : Continuous inr :=
  inducing.continuous_iff.mpr (continuous_const.prodMk continuous_id)


private instance : CompactSpace W := by
  let e : W ≃ₜ A × B := ⟨coords, inducing.continuous,
    inducing.continuous_iff.mpr (by simpa using (continuous_id : Continuous (id : A × B → A × B)))⟩
  exact e.symm.compactSpace

private theorem lifts : Lifts inr.range := by
  intro N hn _ x hx
  let b : B := ⟨rot, Subgroup.mem_zpowers rot⟩
  let u := inr b
  let m := inr x.right
  let a := inl x.left
  have he : a * m = x := SemidirectProduct.inl_left_mul_inr_right x
  have hcomm : Commute m u := by
    apply Commute.map
    apply Subtype.ext
    change x.right.val * rot = rot * x.right.val
    obtain ⟨n, h⟩ := Subgroup.mem_zpowers_iff.mp x.right.property
    rw [← h]
    exact (Commute.refl rot).zpow_left n
  have hconj (y : A) : u * inl y * u⁻¹ = inl (rot y) := by
    unfold u
    rw [← map_inv]
    exact (SemidirectProduct.inl_aut (φ := shift) b y).symm
  have h : u * (u * a * u⁻¹) * u⁻¹ ∈ N := by
    have hh := hx u
    rw [← he, mul_inv_rev, ← mul_assoc u a, mul_assoc (u * a) m u⁻¹,
      hcomm.inv_right.eq] at hh
    have h' : u * a * u⁻¹ * a⁻¹ ∈ N := by
      convert hh using 1
      group
    unfold a at *
    rw [hconj, hconj, rot_sq, map_mul, map_inv]
    rwa [hconj] at h'
  have hm : a ∈ N := by
    simpa only [mul_assoc, inv_mul_cancel_left, inv_inv, inv_mul_cancel,
        mul_one] using hn.conj_mem _ (hn.conj_mem _ h u⁻¹) u⁻¹
  refine ⟨m, ⟨_, rfl⟩, ?_⟩
  rw [← he, mul_inv_rev, ← mul_assoc, mul_inv_cancel, one_mul]
  exact N.inv_mem hm

private abbrev f : PUnit →* W := 1
private theorem comm (x : PUnit) (w : W) (_ : w ∈ inr.range) : Commute (f x) w :=
  Commute.one_left _
private abbrev M := extension f inr.range comm

private theorem mem_M (x : ℝ → W) : x ∈ M ↔ {i | (x i).left ≠ 1}.Countable := by
  have h (i : ℝ) : x i ∈ inr.range ↔ (x i).left = 1 := by
    constructor
    · rintro ⟨u, hu⟩
      rw [← hu]
      rfl
    · intro hl
      exact ⟨(x i).right, SemidirectProduct.ext hl.symm rfl⟩
  change (∃ y : PUnit, {i | x i * (f y)⁻¹ ∉ inr.range}.Countable) ↔ _
  simp only [f, MonoidHom.one_apply, inv_one, mul_one, h, exists_const, ne_eq]


private def q : M →* (ℝ → B) := MonoidHom.pi fun i =>
  SemidirectProduct.rightHom.comp ((Pi.evalMonoidHom _ i).comp M.subtype)
private abbrev C := q.ker
private theorem right_one (x : C) (i : ℝ) : (x.val.val i).right = 1 :=
  congrFun (MonoidHom.mem_ker.mp x.property) i

private def left : C →* (ℝ → A) where
  toFun x i := (x.val.val i).left
  map_one' := rfl
  map_mul' x y := by
    funext i
    change (x.val.val i * y.val.val i).left = (x.val.val i).left * (y.val.val i).left
    rw [SemidirectProduct.mul_left, right_one, map_one, MulAut.one_apply]

private theorem small (x : C) : (mulSupport (left x)).Countable :=
  (mem_M _).mp x.val.property

private theorem left_inj : Injective left := by
  intro x y h
  apply Subtype.ext
  apply Subtype.ext
  funext i
  exact SemidirectProduct.ext (congrFun h i) ((right_one x i).trans (right_one y i).symm)

private def box {s : Set ℝ} (hs : s.Countable) (a : ℝ → A) : C :=
  ⟨⟨fun i => inl (s.mulIndicator a i), (mem_M _).mpr (hs.mono mulSupport_mulIndicator_subset)⟩, rfl⟩

private theorem box_cont {s : Set ℝ} (hs : s.Countable) : Continuous (box hs) := by
  apply Continuous.subtype_mk
  apply Continuous.subtype_mk
  refine continuous_pi fun i => cont_inl.comp ?_
  by_cases hi : i ∈ s
  · simpa only [mulIndicator_of_mem hi] using (continuous_apply (A := fun _ : ℝ => A) i)
  · simp only [mulIndicator_of_notMem hi]
    exact continuous_const


private theorem component_eq : (C : Set M) = connectedComponent (1 : M) := by
  ext x
  constructor
  · intro hx
    let y : C := ⟨x, hx⟩
    let g := Subtype.val ∘ box (small y)
    have hg : Continuous g := continuous_subtypeVal.comp (box_cont _)
    have h1 : (1 : M) ∈ range g := by
      refine ⟨1, ?_⟩
      change (box _ 1).val = (1 : C).val
      exact congrArg Subtype.val (left_inj (by
        rw [map_one]
        exact mulIndicator_one (M := A) (mulSupport (left y))))
    refine (isPreconnected_range hg).subset_connectedComponent h1 ?_
    refine ⟨left y, ?_⟩
    exact congrArg Subtype.val (left_inj (show left (box _ (left y)) = left y from
      mulIndicator_eq_self.mpr (Subset.rfl)))
  · intro hx
    have hq : Continuous q := continuous_pi fun i => right_cont.comp
      ((continuous_apply i).comp continuous_subtypeVal)
    have hp : (q '' connectedComponent (1 : M)).Subsingleton :=
      (isPreconnected_connectedComponent.image q hq.continuousOn).subsingleton
    exact (hp (mem_image_of_mem q hx) (mem_image_of_mem q mem_connectedComponent)).trans
      (map_one q)

private theorem left_dense : DenseRange left := by
  intro a
  apply mem_closure_iff.mpr
  intro U hu ha
  obtain ⟨_, ⟨V, J, _, rfl⟩, haJ, hJU⟩ :=
    (isTopologicalBasis_pi fun _ : ℝ =>
      isTopologicalBasis_opens (α := A)).mem_nhds_iff.mp (hu.mem_nhds ha)
  refine ⟨(J : Set ℝ).mulIndicator a, hJU ?_, box J.countable_toSet a, rfl⟩
  intro i hi
  rw [mulIndicator_of_mem hi]
  exact haJ i hi

private theorem not_minimal : ¬ IsMinimalGroup C := by
  let diag : A →* (ℝ → A) := MonoidHom.pi (fun _ => MonoidHom.id A)
  have hc : Continuous diag := continuous_pi fun _ => continuous_id
  have hn : diag.range ≠ ⊥ := by
    intro he
    let a : A := (-1, 1)
    have ha : a ≠ 1 := by
      intro e
      have h : (-1 : Circle) = 1 := congrArg Prod.fst e
      have h' : (-1 : ℂ) = 1 := congrArg (fun z : Circle => (z : ℂ)) h
      norm_num at h'
    have hh : diag a ∈ diag.range := ⟨a, rfl⟩
    rw [he, Subgroup.mem_bot] at hh
    exact ha (congrFun hh 0)
  have hl : Continuous left := continuous_pi fun i => left_cont.comp
    ((continuous_apply i).comp (continuous_subtypeVal.comp continuous_subtypeVal))
  apply TbeOp1153.not_isMinimalGroup_of_closedSubgroup left hl
    left_dense diag.range (isCompact_range hc).isClosed hn
  rintro d ⟨a, he⟩
  by_cases ha : a = 1
  · exact left_inj (he.symm.trans (by rw [ha, map_one, map_one]))
  have hh : (univ : Set ℝ).Countable :=
    (small d).mono fun i _ => show left d i ≠ 1 from fun h => ha ((congrFun he i).trans h)
  exact (not_countable (α := ℝ) (countable_univ_iff.mp hh)).elim

/-- A countably compact totally minimal group can have a nonminimal identity component. -/
public theorem op3973 :
    ¬ RecentProgress3Part1.CountablyCompactTotallyMinimalComponentTotallyMinimal := by
  intro h
  have hc := (isCompact_range cont_inr).isClosed
  have hM := extension_countablyCompact f inr.range comm continuous_const hc
  have ht := extension_total f inr.range comm lifts
  obtain ⟨hg, hs, ho⟩ := h M C hM ht component_eq
  apply not_minimal
  refine ⟨hg, hs, ?_⟩
  intro t hle htop hsep
  have hi := @ho C _ t (MonoidHom.id C) htop hsep (continuous_id_iff_le.mpr hle)
    surjective_id
  refine le_antisymm ?_ hle
  intro U hU
  simpa only [MonoidHom.id_apply, image_id'] using hi U hU

namespace Powers

open Cardinal Filter CompactCover

private abbrev I := Set ℕ
private abbrev K := I → W
private abbrev L := ℝ ⊕ (I × W)

private def path (t : ℝ) (i : I) : W := inl (Circle.exp (t * angle i), 1)

private theorem path_cont : Continuous path :=
  continuous_pi fun _ ↦ cont_inl.comp
    ((Circle.exp.continuous.comp (continuous_id.mul continuous_const)).prodMk continuous_const)

private def seed : L → K := by
  classical
  exact Sum.elim path (fun p ↦ Pi.mulSingle p.1 p.2)

private theorem small_seed : #L ≤ 𝔠 := by
  have hI : #I = 𝔠 := by simp only [I, mk_set, mk_eq_aleph0, two_power_aleph0]
  have hc : #Circle ≤ 𝔠 := (mk_le_of_surjective Circle.exp_surjective).trans_eq mk_real
  have hb : #B ≤ 𝔠 := mk_le_aleph0.trans aleph0_le_continuum
  have ha : #A ≤ 𝔠 := by
    simp only [mk_prod, lift_id]
    exact (mul_le_mul' hc hc).trans_eq (by simp only [continuum_mul_self])
  have hw : #W ≤ 𝔠 := by
    rw [mk_congr coords]
    simp only [mk_prod, lift_id]
    exact (mul_le_mul' ha hb).trans_eq (by simp only [continuum_mul_self])
  simp only [mk_sum, mk_real, mk_prod, hI, lift_id]
  exact (add_le_add le_rfl (mul_le_mul' le_rfl hw)).trans_eq (by simp)

private theorem minimal (G : Subgroup K) (hg : ∀ l, seed l ∈ G)
    (hz : Subgroup.center K ≤ G) : IsMinimalGroup G := by
  classical
  have hs (i : I) (w : W) : Pi.mulSingle i w ∈ G := hg (.inr (i,w))
  apply TbeOp0898.minimal_of_essential
  · intro x
    exact from_single G.topologicalClosure G.isClosed_topologicalClosure x
      (fun i ↦ G.le_topologicalClosure (hs i (x i)))
  intro N hn _ hne
  obtain ⟨x,hx,h1⟩ := exists_mem_notMem_of_lt (bot_lt_iff_ne_bot.mpr hne)
  by_contra h
  apply h
  refine ⟨x, hx, hz ?_, h1⟩
  apply Subgroup.mem_center_iff.mpr
  intro y
  funext i
  let a : K := Pi.mulSingle i (y i)
  have he : a * x * a⁻¹ * x⁻¹ = Pi.mulSingle i (y i * x i * (y i)⁻¹ * (x i)⁻¹) := by
    funext j
    by_cases e : j = i
    · subst j
      simp only [Pi.mul_apply, Pi.mulSingle_eq_same, Pi.inv_apply, a]
    · simp only [Pi.mul_apply, Pi.mulSingle_eq_of_ne e, one_mul, Pi.inv_apply, inv_one, mul_one,
        mul_inv_cancel, a]
  have hone : a * x * a⁻¹ * x⁻¹ = 1 := by
    by_contra hh
    exact h ⟨_, N.mul_mem (hn.conj_mem x hx a) (N.inv_mem hx), by rw [he]; exact hs i _, hh⟩
  have eq := congrFun (mul_inv_eq_iff_eq_mul.mp (mul_inv_eq_one.mp hone)) i
  simpa [a] using eq

private theorem central_left (z : K) (hz : z ∈ Subgroup.center K) (i : I) :
    (z i).left = 1 := by
  classical
  have h (y : W) : y * z i * y⁻¹ * (z i)⁻¹ ∈ (⊥ : Subgroup W) := by
    have he : y * z i = z i * y := by
      simpa only [Pi.mul_apply,
          Pi.mulSingle_eq_same] using congrFun (Subgroup.mem_center_iff.mp hz (Pi.mulSingle i y)) i
    simp only [he, mul_inv_cancel_right, mul_inv_cancel, one_mem]
  obtain ⟨w, ⟨b, rfl⟩, hw⟩ := lifts ⊥ inferInstance (by simp) (z i) h
  rw [← mul_inv_eq_one.mp (Subgroup.mem_bot.mp hw)]
  rfl

private def obs (x : K) (i : I) : Circle := (x i).left.1

private theorem obs_mul (s z : K) (hz : z ∈ Subgroup.center K) : obs (s*z) = obs s := by
  funext i
  change ((s i).left * shift (s i).right (z i).left).1 = (s i).left.1
  rw [central_left z hz, map_one, mul_one]

private theorem huge (G : Subgroup K) (g : G) (hg : g.val = path 1)
    (D : Subgroup G) (hd : g ∈ D) (hc : IsCompact (D : Set G)) :
    𝔠 < #(obs '' (G : Set K)) := by
  have : CompactSpace D := isCompact_iff_compactSpace.mp hc
  let u : ℕ → D := fun n ↦ ⟨g ^ (5^n : ℕ), D.pow_mem hd _⟩
  apply many_limits
  intro p
  let x := (p.map u).lim
  have ht : Tendsto u p (𝓝 x) := (p.map u).le_nhds_lim
  refine ⟨obs x.val.val, mem_image_of_mem obs x.val.property, fun i ↦ ?_⟩
  have ho : Continuous (fun y : D ↦ obs y.val.val i) :=
    continuous_fst.comp (left_cont.comp ((continuous_apply i).comp
      (continuous_subtypeVal.comp continuous_subtypeVal)))
  apply ((ho.tendsto x).comp ht).congr'
  filter_upwards with n
  change obs (g.val ^ (5^n : ℕ)) i = _
  rw [hg]
  unfold obs path
  rw [Pi.pow_apply, ← map_pow, one_mul]
  rfl

private theorem seq_complete (H : Type) [Group H] [TopologicalSpace H] [T2Space H]
    [IsTopologicalGroup H] [CountablyCompactSpace H] :
    RecentProgress3Part1.IsSequentiallyCompleteGroup H := by
  refine ⟨inferInstance, inferInstance, fun s hs ↦ ?_⟩
  obtain ⟨x, _, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt s (by simp)
  refine ⟨x, tendsto_def.mpr fun U hu ↦ ?_⟩
  have h : {p : H × H | p.1 * p.2 ∈ U} ∈ 𝓝 (x,1) :=
    continuous_mul.continuousAt.preimage_mem_nhds (by simpa only [mul_one] using hu)
  obtain ⟨V,hv,T,ht,hvt⟩ := mem_nhds_prod_iff.mp h
  obtain ⟨W,hw,ho,h1⟩ := mem_nhds_iff.mp ht
  obtain ⟨N,hN⟩ := hs W ho h1
  obtain ⟨m,hm,hms⟩ := frequently_atTop.mp (hx.frequently hv) N
  refine mem_atTop_sets.mpr ⟨N, fun n hn ↦ ?_⟩
  have hm' : s m * ((s m)⁻¹ * s n) ∈ U :=
    @hvt (s m, (s m)⁻¹ * s n) ⟨hms, hw (hN m hm n hn).1⟩
  simpa only [mem_preimage, mul_inv_cancel_left] using hm'

private theorem example_group :
    ∃ (G : Subgroup K) (g : G), CountablyCompactSpace G ∧ IsMinimalGroup G ∧
    g ∈ connectedComponent (1 : G) ∧
    (∀ x ∈ connectedComponent (1 : G), g * x = x * g) ∧
    ¬ ∃ D : Subgroup G, g ∈ D ∧ IsCompact (D : Set G) := by
  obtain ⟨G,S,hc,hs,hg,hz,hr⟩ := small_hull small_seed seed
  let f : ℝ → G := fun t ↦ ⟨path t, hg (.inl t)⟩
  refine ⟨G, f 1, hc, minimal G hg hz, ?_, ?_, ?_⟩
  · have hf : Continuous f := path_cont.subtype_mk _
    apply (isPreconnected_range hf).subset_connectedComponent _ (mem_range_self _)
    refine ⟨0, Subtype.ext ?_⟩
    funext i
    change inl (Circle.exp (0 * angle i), 1) = 1
    simp only [zero_mul, Circle.exp_zero]
    exact map_one inl
  · intro x hx
    apply Subtype.ext
    funext i
    let q : G → B := fun y ↦ (y.val i).right
    have hq : Continuous q := right_cont.comp ((continuous_apply i).comp continuous_subtypeVal)
    have hp : (q '' connectedComponent (1 : G)).Subsingleton :=
      (isPreconnected_connectedComponent.image q hq.continuousOn).subsingleton
    have he : (x.val i).right = 1 :=
      hp (mem_image_of_mem q hx) (mem_image_of_mem q mem_connectedComponent)
    have hi : x.val i = inl (x.val i).left := SemidirectProduct.ext rfl he
    change path 1 i * x.val i = x.val i * path 1 i
    rw [hi]
    exact (Commute.all _ _).map inl
  · rintro ⟨D,hd,hk⟩
    have hsub : obs '' (G : Set K) ⊆ obs '' S := by
      rintro _ ⟨g,hg',rfl⟩
      obtain ⟨s,h,z,hz',rfl⟩ := hr g hg'
      exact ⟨s,h,(obs_mul s z hz').symm⟩
    exact (huge G (f 1) rfl D hd hk).not_ge
      ((mk_le_mk_of_subset hsub).trans (mk_image_le.trans hs))

/-- A countably compact minimal group need not be covered by compact subgroups. -/
public theorem op2002 :
    ¬ RecentProgress3Part1.CountablyCompactMinimalGroupCoveredByCompactSubgroups := by
  intro h
  obtain ⟨G,g,hc,hm,_,_,hn⟩ := example_group
  exact hn (h G hc hm g)

/-- Even a central element of the identity component can escape all compact subgroups. -/
public theorem op4195 :
    ¬ RecentProgress3Part1.SequentiallyCompleteMinimalComponentCenterCoveredByCompactSubgroups := by
  intro h
  obtain ⟨G,g,hc,hm,hg,hz,hn⟩ := example_group
  exact hn (h G (seq_complete G) hm g hg hz)

end Powers

end
end TopologyByExample.OpenProblems.Solutions.ClosedEmbedding.Component

end _Consolidated_001

-- Source: TbeOp0322/Escape.lean
section _Consolidated_002

/-!
# Escape and first-order estimates for locally compact groups

This file states the intermediate properties used in our version of the escape argument
of Yamabe and Gleason. See Tao, *Hilbert's Fifth Problem and Related Topics*, §1.5.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped Pointwise

/-- Weighted variant of the finite trapping estimate. -/
def Weighted (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∀ (U : Set G), IsCompact U → U ∈ 𝓝 (1 : G) → U⁻¹ = U →
    ∀ m : ℕ, 0 < m → ∃ (k : ℕ) (V : Set G), 0 < k ∧ V ∈ 𝓝 (1 : G) ∧
      ∀ c : G → ℝ, (∀ x, 0 < c x) → (∀ x, c x⁻¹ = c x) →
        (∀ l : List G, (l.map c).sum < 1 → l.prod ∈ U) →
        (∀ x (j : ℕ), j * c x ≤ k → x ^ j ∈ V) →
        ∀ l : List G, (l.map c).sum ≤ m → l.prod ∈ U ^ 5

/-- A continuous bounded length with the escape property. -/
structure EscapeLength (G : Type) [Group G] [TopologicalSpace G] where
  /-- Length function. -/
  val : G → ℝ
  /-- Length is nonnegative. -/
  nonneg : ∀ x, 0 ≤ val x
  /-- Length is bounded by one. -/
  le_one : ∀ x, val x ≤ 1
  /-- The identity has zero length. -/
  one : val 1 = 0
  /-- Nonidentity elements have positive length. -/
  pos : ∀ x, x ≠ 1 → 0 < val x
  /-- Symmetry. -/
  inv : ∀ x, val x⁻¹ = val x
  /-- Subadditivity. -/
  mul : ∀ x y, val (x * y) ≤ val x + val y
  /-- Continuity of the length. -/
  continuous : Continuous val
  /-- Length balls form a neighborhood basis. -/
  small : ∀ U ∈ 𝓝 (1 : G), ∃ δ : ℝ, 0 < δ ∧ ∀ x, val x < δ → x ∈ U
  /-- A lower bound on the escape time gives an upper bound on the length. -/
  escape : ∃ U ∈ 𝓝 (1 : G), ∀ x (n : ℕ), (∀ j ≤ n, x ^ j ∈ U) → n * val x ≤ 1
  /-- Conjugation is Lipschitz uniformly on compact sets. -/
  conj : ∀ K : Set G, IsCompact K → ∃ C : ℝ, 0 < C ∧
    ∀ g ∈ K, ∀ x, val (g * x * g⁻¹) ≤ C * val x

instance {G : Type} [Group G] [TopologicalSpace G] : CoeFun (EscapeLength G) (fun _ => G → ℝ) :=
  ⟨EscapeLength.val⟩

variable {G : Type} [Group G] [TopologicalSpace G]

/-- Local quadratic control of commutators. -/
def CommBound (L : EscapeLength G) : Prop :=
  ∃ C r : ℝ, 0 < C ∧ 0 < r ∧ ∀ x y : G, L x < r → L y < r →
    L (x * y * x⁻¹ * y⁻¹) ≤ C * L x * L y

/-- Test functions detecting each displacement with uniform control on the additive defect. -/
def HasTests (L : EscapeLength G) : Prop :=
  ∃ C c : ℝ, 0 < C ∧ 0 < c ∧ ∀ x : G, ∃ f : G → ℂ,
    c * L x ≤ ‖f x‖ ∧ (∀ y, ‖f y‖ ≤ C * L y) ∧
      ∀ y z, ‖f (y * z) - f y - f z‖ ≤ C * L y * L z

/-- Conjugation by `z` agrees with the identity to first order. -/
def FlatAt (L : EscapeLength G) (z : G) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ᶠ x in 𝓝 (1 : G), L (z * x * z⁻¹ * x⁻¹) ≤ ε * L x

/-- An element undetected by homomorphisms into complex Banach algebras. -/
def Invisible (z : G) : Prop :=
  ∀ (D : Type) [NormedRing D] [NormedAlgebra ℂ D] [CompleteSpace D]
    (ρ : G →* D), Continuous ρ → ρ z = 1

variable [IsTopologicalGroup G]

/-- Pointwise set powers of compact sets in a topological group are compact. -/
theorem compact_set_pow {U : Set G} (h : IsCompact U) (n : ℕ) : IsCompact (U ^ n) := by
  induction n with
  | zero => simp only [pow_zero, finite_one, Finite.isCompact]
  | succ n ih => rw [pow_succ]; exact ih.mul h

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_002

-- Source: TbeOp1090/DowHart.lean
section _Consolidated_003

/-!
# Compact spaces with a `ℙ`-diagonal: the final recursion of Dow and Hart

A space `X` has a *`ℙ`-diagonal* if the complement of the diagonal in `X × X` is covered by
compact sets `A f`, indexed by `f : ℕ → ℕ`, with `A f ⊆ A g` whenever `f ≤ g` pointwise. The
catalogue problem `RecentProgress3Part1.CompactOffDiagonalDominatedByIrrationalsMetrizable` asks
whether every compact Hausdorff space with a `ℙ`-diagonal is metrizable. Dow and Hart (2016)
proved that it is. Their proof has three parts:

1. a reduction, due to Dow and Guerrero Sánchez (2015), of a non-metrizable compact space with a
   `ℙ`-diagonal to a closed subspace mapping continuously onto the Cantor cube `2^{ω₁}`;
2. a Baire-category type lemma: every monotone compact cover of a "big" closed subset of such a
   space has a big member (`BigCoverProperty`);
3. a recursion over finite sequences of naturals and a cluster-point argument showing that a
   compact space mapping onto `2^{ω₁}` has no `ℙ`-diagonal, given the lemma.

This file formalizes part 3 in full, and assembles the three parts: the catalogue statement
follows from parts 1 and 2, which are stated here as propositions (`ReductionToCantorCube`,
`BigCoverProperty`). They are proved in `FreeSequenceCube.lean` and (from `TodorcevicLemma`,
proved in `TodDensity.lean` and `TodJump.lean`) in `Cases.lean`. The catalogue statement itself is
proved more directly in `NoFreeSequence.lean`.

## Main results

* `not_hasPDiagonal_of_bigFamily`: the recursion, for an abstract family of big closed sets that
  is closed under decreasing countable intersections, can avoid any given point, and satisfies
  the covering lemma.
* `not_hasPDiagonal_of_surjective_cantorCube`: given `BigCoverProperty Ω`, no compact Hausdorff
  space maps continuously onto `Ω → Bool` and has a `ℙ`-diagonal (Ω a linear order without a
  largest element in which every countable set is bounded, such as `ω₁`).
* `proved_of_reduction_of_bigCover`: the reduction and the covering lemma for `ω₁` together imply
  the catalogue statement.

## References

* A. Dow and K. P. Hart, *Compact spaces with a ℙ-diagonal*, Indag. Math. 27 (2016) 721–726.
* A. Dow and D. Guerrero Sánchez, *Domination conditions under which a compact space is
  metrisable*, Bull. Aust. Math. Soc. 91 (2015) 502–507.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

/-- A space has a *`ℙ`-diagonal* if the complement of its diagonal is covered by compact sets
`A f`, `f : ℕ → ℕ`, monotone for the pointwise order. This is literally the hypothesis of
`RecentProgress3Part1.CompactOffDiagonalDominatedByIrrationalsMetrizable`. -/
def HasPDiagonal (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ A : (ℕ → ℕ) → Set (X × X),
    (∀ α, IsCompact (A α) ∧ ∀ p ∈ A α, p.1 ≠ p.2) ∧
    (∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β) ∧
    ⋃ α, A α = {p : X × X | p.1 ≠ p.2}

/-- A closed subspace of a space with a `ℙ`-diagonal has a `ℙ`-diagonal. -/
theorem hasPDiagonal_subtype {X : Type*} [TopologicalSpace X] {Y : Set X} (hY : IsClosed Y)
    (h : HasPDiagonal X) : HasPDiagonal Y := by
  obtain ⟨A, hA, hmono, hcov⟩ := h
  have he : Topology.IsClosedEmbedding (Prod.map ((↑) : Y → X) ((↑) : Y → X)) :=
    hY.isClosedEmbedding_subtypeVal.prodMap hY.isClosedEmbedding_subtypeVal
  refine ⟨fun α ↦ Prod.map (↑) (↑) ⁻¹' A α, fun α ↦ ⟨he.isCompact_preimage (hA α).1, ?_⟩,
    fun α β hαβ ↦ preimage_mono (hmono α β hαβ), ?_⟩
  · intro p hp hpe
    exact (hA α).2 _ hp (congrArg Subtype.val hpe)
  · ext p
    simp only [mem_iUnion, mem_preimage, mem_ofPred_eq]
    constructor
    · rintro ⟨α, hα⟩ hpe
      exact (hA α).2 _ hα (congrArg Subtype.val hpe)
    · intro hp
      have : (Prod.map ((↑) : Y → X) ((↑) : Y → X) p) ∈ ⋃ α, A α := by
        rw [hcov]
        exact fun h ↦ hp (Subtype.ext h)
      simpa only [mem_iUnion] using this

/-! ## The abstract recursion -/

section Abstract

variable {X : Type*} [TopologicalSpace X]

/-- `f` extends the finite sequence `t`. -/
def Extends (f : ℕ → ℕ) (t : List ℕ) : Prop :=
  ∀ i (h : i < t.length), f i = t[i]

/-- Splice the finite sequence `t` in front of the tail of `f`. -/
def splice (t : List ℕ) (f : ℕ → ℕ) : ℕ → ℕ :=
  fun i ↦ if h : i < t.length then t[i] else f i

theorem extends_splice (t : List ℕ) (f : ℕ → ℕ) : Extends (splice t f) t := by
  intro i h
  simp only [splice, h, ↓reduceDIte]

theorem le_splice {t : List ℕ} {f : ℕ → ℕ} (ht : ∀ i (h : i < t.length), f i ≤ t[i]) (i : ℕ) :
    f i ≤ splice t f i := by
  unfold splice
  split_ifs with h
  · exact ht i h
  · exact le_rfl

/-- **The final recursion of Dow and Hart.** Let `𝔅` be a nonempty family of nonempty subsets of
a compact Hausdorff space `X` such that

* the intersection of a decreasing sequence of members is a member;
* every member has a member inside it avoiding any given point;
* for every member `Y` and every monotone family of closed sets `C f`, `f : ℕ → ℕ`, covering
  `Y`, some `Y ∩ C f` contains a member.

Then `X` has no `ℙ`-diagonal. -/
theorem not_hasPDiagonal_of_bigFamily [CompactSpace X] [T2Space X] (𝔅 : Set (Set X))
    (hne : 𝔅.Nonempty) (hnonempty : ∀ Y ∈ 𝔅, Y.Nonempty)
    (hinter : ∀ Z : ℕ → Set X, Antitone Z → (∀ n, Z n ∈ 𝔅) → ⋂ n, Z n ∈ 𝔅)
    (hsep : ∀ Y ∈ 𝔅, ∀ y, ∃ Y' ∈ 𝔅, Y' ⊆ Y ∧ y ∉ Y')
    (hcov : ∀ Y ∈ 𝔅, ∀ C : (ℕ → ℕ) → Set X, (∀ f, IsClosed (C f)) →
      (∀ f g : ℕ → ℕ, (∀ n, f n ≤ g n) → C f ⊆ C g) → Y ⊆ ⋃ f, C f →
      ∃ f, ∃ Y' ∈ 𝔅, Y' ⊆ Y ∩ C f) :
    ¬ HasPDiagonal X := by
  classical
  rintro ⟨A, hA, hmono, hcovA⟩
  have hAcl : ∀ f, IsClosed (A f) := fun f ↦ (hA f).1.isClosed
  -- `W` is bad for `t`: no point of `W` and member inside `W` fit in some `A f` with `f ⊒ t`.
  let Bad : List ℕ → Set X → Prop := fun t W ↦
    ∀ z ∈ W, ∀ V ∈ 𝔅, V ⊆ W → ∀ f, Extends f t → ¬ ∀ v ∈ V, (z, v) ∈ A f
  let tt : ℕ → List ℕ := fun n ↦ Denumerable.ofNat (List ℕ) n
  -- The preparatory decreasing sequence.
  let next : ℕ → Set X → Set X := fun n W ↦
    if h : ∃ V ∈ 𝔅, V ⊆ W ∧ Bad (tt n) V then h.choose else W
  let Z : ℕ → Set X := fun n ↦ Nat.rec hne.some (fun n W ↦ next n W) n
  have hZsucc : ∀ n, Z (n + 1) = next n (Z n) := fun _ ↦ rfl
  have hnext : ∀ n W, W ∈ 𝔅 → next n W ∈ 𝔅 ∧ next n W ⊆ W := by
    intro n W hW
    simp only [next]
    split_ifs with h
    · exact ⟨h.choose_spec.1, h.choose_spec.2.1⟩
    · exact ⟨hW, subset_rfl⟩
  have hZmem : ∀ n, Z n ∈ 𝔅 := by
    intro n
    induction n with
    | zero => exact hne.some_mem
    | succ n ih => rw [hZsucc]; exact (hnext n _ ih).1
  have hZanti : Antitone Z := antitone_nat_of_succ_le fun n ↦ by
    rw [hZsucc]; exact (hnext n _ (hZmem n)).2
  have hZbad : ∀ n, (∃ V ∈ 𝔅, V ⊆ Z n ∧ Bad (tt n) V) → Bad (tt n) (Z (n + 1)) := by
    intro n h
    rw [hZsucc]
    simp only [next, dite_eq_left_of_eq_true (eq_true h)]
    exact h.choose_spec.2.2
  set Y := ⋂ n, Z n with hYdef
  have hY : Y ∈ 𝔅 := hinter Z hZanti hZmem
  -- The first point and the first member.
  obtain ⟨y₀, hy₀⟩ := hnonempty Y hY
  obtain ⟨Y₀, hY₀, hY₀Y, hy₀Y₀⟩ := hsep Y hY y₀
  obtain ⟨f₀, Y₁, hY₁, hY₁sub⟩ := hcov Y₀ hY₀ (fun f ↦ Prod.mk y₀ ⁻¹' A f)
    (fun f ↦ (hAcl f).preimage (Continuous.prodMk_right y₀))
    (fun f g hfg ↦ preimage_mono (hmono f g hfg)) (by
      intro z hz
      have : (y₀, z) ∈ ⋃ f, A f := by
        rw [hcovA]
        intro h
        simp only at h
        exact hy₀Y₀ (h ▸ hz)
      simpa only [mem_iUnion, mem_preimage] using this)
  -- The key claim.
  have claim : ∀ t : List ℕ, (∀ i (h : i < t.length), f₀ i ≤ t[i]) → ∀ W ∈ 𝔅, W ⊆ Y →
      ∃ z ∈ W, ∃ W' ∈ 𝔅, W' ⊆ W ∧ ∃ f, Extends f t ∧ ∀ w ∈ W', (z, w) ∈ A f := by
    intro t ht W hW hWY
    by_contra hcon
    have hbad : Bad t W := by
      intro z hz V hV hVW f hf hzV
      exact hcon ⟨z, hz, V, hV, hVW, f, hf, hzV⟩
    set n := Encodable.encode t
    have htn : tt n = t := by simp only [Denumerable.ofNat_encode, tt, n]
    have hZn : Bad (tt n) (Z (n + 1)) :=
      hZbad n ⟨W, hW, hWY.trans (iInter_subset _ n), htn ▸ hbad⟩
    rw [htn] at hZn
    have hYsub : Y ⊆ Z (n + 1) := fun x hx ↦ by rw [hYdef] at hx; exact mem_iInter.1 hx (n + 1)
    refine hZn y₀ (hYsub hy₀) Y₁ hY₁ ((hY₁sub.trans inter_subset_left).trans
      (hY₀Y.trans hYsub)) (splice t f₀) (extends_splice t f₀) ?_
    intro v hv
    exact hmono f₀ _ (le_splice ht) (hY₁sub hv).2
  -- The recursion.
  let Good : X × Set X × (ℕ → ℕ) → Prop := fun s ↦
    s.2.1 ∈ 𝔅 ∧ s.2.1 ⊆ Y ∧ f₀ ≤ s.2.2 ∧ ∀ w ∈ s.2.1, (s.1, w) ∈ A s.2.2
  have hstep : ∀ n (s : X × Set X × (ℕ → ℕ)), Good s → ∃ s' : X × Set X × (ℕ → ℕ),
      Good s' ∧ s'.1 ∈ s.2.1 ∧ s'.2.1 ⊆ s.2.1 ∧ s.2.2 ≤ s'.2.2 ∧
        ∀ i ≤ n, s'.2.2 i = s.2.2 i := by
    rintro n ⟨y, W, F⟩ ⟨hW, hWY, hF0, -⟩
    let t := List.ofFn fun i : Fin (n + 1) ↦ F i
    have ht : ∀ i (h : i < t.length), f₀ i ≤ t[i] := by
      intro i h
      rw [List.getElem_ofFn]
      exact hF0 i
    obtain ⟨z, hz, W', hW', hW'W, g, hg, hzW'⟩ := claim t ht W hW hWY
    refine ⟨(z, W', g ⊔ F), ⟨hW', hW'W.trans hWY, hF0.trans le_sup_right, ?_⟩, hz, hW'W,
      le_sup_right, ?_⟩
    · intro w hw
      exact hmono g _ (fun i ↦ le_sup_left) (hzW' w hw)
    · intro i hi
      have hlen : i < t.length := by simp [t]; omega
      have := hg i hlen
      simp only [t, List.getElem_ofFn] at this
      simp only [Pi.sup_apply, this, max_self]
  let s₀ : X × Set X × (ℕ → ℕ) := (y₀, Y₁, f₀)
  have hs₀ : Good s₀ := ⟨hY₁, (hY₁sub.trans inter_subset_left).trans hY₀Y, le_rfl,
    fun w hw ↦ (hY₁sub hw).2⟩
  let stepFn : ℕ → X × Set X × (ℕ → ℕ) → X × Set X × (ℕ → ℕ) := fun n s ↦
    if h : Good s then (hstep n s h).choose else s
  let S : ℕ → X × Set X × (ℕ → ℕ) := fun n ↦ Nat.rec s₀ (fun n s ↦ stepFn n s) n
  have hSsucc : ∀ n, S (n + 1) = stepFn n (S n) := fun _ ↦ rfl
  have hSgood : ∀ n, Good (S n) := by
    intro n
    induction n with
    | zero => exact hs₀
    | succ n ih =>
      rw [hSsucc]
      simp only [stepFn, dite_eq_left_of_eq_true (eq_true ih)]
      exact (hstep n _ ih).choose_spec.1
  have hSrel : ∀ n, (S (n + 1)).1 ∈ (S n).2.1 ∧ (S (n + 1)).2.1 ⊆ (S n).2.1 ∧
      (S n).2.2 ≤ (S (n + 1)).2.2 ∧ ∀ i ≤ n, (S (n + 1)).2.2 i = (S n).2.2 i := by
    intro n
    rw [hSsucc]; simp only [stepFn, dite_eq_left_of_eq_true (eq_true (hSgood n))]
    exact (hstep n _ (hSgood n)).choose_spec.2
  let y : ℕ → X := fun n ↦ (S n).1
  let W : ℕ → Set X := fun n ↦ (S n).2.1
  let F : ℕ → ℕ → ℕ := fun n ↦ (S n).2.2
  have hWanti : Antitone W := antitone_nat_of_succ_le fun n ↦ (hSrel n).2.1
  have hFmono : Monotone F := monotone_nat_of_le_succ fun n ↦ (hSrel n).2.2.1
  have hFstab : ∀ i m, i ≤ m → F m i = F i i := by
    intro i m him
    induction m, him using Nat.le_induction with
    | base => rfl
    | succ m hm ih => exact ((hSrel m).2.2.2 i hm).trans ih
  let g : ℕ → ℕ := fun i ↦ F i i
  have hFg : ∀ m, ∀ i, F m i ≤ g i := by
    intro m i
    rcases le_total m i with h | h
    · exact hFmono h i
    · exact (hFstab i m h).le
  have hpair : ∀ m n, m < n → (y m, y n) ∈ A g := by
    intro m n hmn
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hmn
    have hyn : y (m + k + 1) ∈ W m :=
      hWanti (by omega : m ≤ m + k) (hSrel (m + k)).1
    exact hmono (F m) g (hFg m) ((hSgood m).2.2.2 _ hyn)
  -- A cluster point gives a point of the diagonal in `A g`.
  obtain ⟨x, -, hx⟩ := isCompact_univ.exists_clusterPt (f := map y atTop)
    (le_principal_iff.2 univ_mem)
  have hmx : ∀ m, (y m, x) ∈ A g := by
    intro m
    have hcl : IsClosed (Prod.mk (y m) ⁻¹' A g) :=
      (hAcl g).preimage (Continuous.prodMk_right (y m))
    have hmem : Prod.mk (y m) ⁻¹' A g ∈ map y atTop :=
      mem_map.2 (mem_atTop_sets.2 ⟨m + 1, fun n hn ↦ hpair m n (by omega)⟩)
    exact hcl.closure_subset (hx.mem_closure_of_mem _ hmem)
  have hxx : (x, x) ∈ A g := by
    have hcl : IsClosed ((fun z ↦ (z, x)) ⁻¹' A g) :=
      (hAcl g).preimage (Continuous.prodMk_left x)
    have hmem : (fun z ↦ (z, x)) ⁻¹' A g ∈ map y atTop :=
      mem_map.2 (Filter.Eventually.of_forall hmx)
    exact hcl.closure_subset (hx.mem_closure_of_mem _ hmem)
  exact (hA g).2 _ hxx rfl

end Abstract

/-! ## Big closed sets for a map onto a Cantor cube -/

section Cube

variable {X : Type*} [TopologicalSpace X] {Ω : Type*} [LinearOrder Ω]

/-- A subset `Y` of `X` is *big* for `φ : X → (Ω → Bool)` if it is closed and its image meets
every basic open set of the cube whose support lies above some fixed `δ`. -/
def IsBig (φ : X → Ω → Bool) (Y : Set X) : Prop :=
  IsClosed Y ∧ ∃ δ : Ω, ∀ (s : Finset Ω) (v : Ω → Bool), (∀ α ∈ s, δ ≤ α) →
    ∃ y ∈ Y, ∀ α ∈ s, φ y α = v α

/-- The Baire-category type lemma of Dow and Hart (their Lemma on order-preserving covers, in
the form of their remarks): for every continuous `φ` from a compact Hausdorff space to `Ω → Bool`
and every big set `Y`, every monotone family of closed sets covering `Y` has a member `C f` with
`Y ∩ C f` big. -/
def BigCoverProperty (Ω : Type*) [LinearOrder Ω] : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    ∀ φ : X → Ω → Bool, Continuous φ → ∀ Y : Set X, IsBig φ Y →
      ∀ C : (ℕ → ℕ) → Set X, (∀ f, IsClosed (C f)) →
        (∀ f g : ℕ → ℕ, (∀ n, f n ≤ g n) → C f ⊆ C g) → Y ⊆ ⋃ f, C f →
          ∃ f, IsBig φ (Y ∩ C f)

omit [LinearOrder Ω] in
/-- A coordinate condition `φ x α = b` defines a closed set. -/
theorem isClosed_coord_eq {φ : X → Ω → Bool} (hφ : Continuous φ) (α : Ω) (b : Bool) :
    IsClosed {x | φ x α = b} :=
  isClosed_eq ((continuous_apply α).comp hφ) continuous_const

theorem IsBig.nonempty {φ : X → Ω → Bool} {Y : Set X} (h : IsBig φ Y) : Y.Nonempty := by
  obtain ⟨-, δ, hδ⟩ := h
  obtain ⟨y, hy, -⟩ := hδ ∅ (fun _ ↦ true) (by simp)
  exact ⟨y, hy⟩

theorem isBig_univ {φ : X → Ω → Bool} (hφ : Function.Surjective φ) [Nonempty Ω] :
    IsBig φ univ := by
  refine ⟨isClosed_univ, Classical.arbitrary Ω, fun s v _ ↦ ?_⟩
  obtain ⟨x, hx⟩ := hφ v
  exact ⟨x, mem_univ _, fun α _ ↦ by rw [hx]⟩

theorem isBig_iInter [CompactSpace X] {φ : X → Ω → Bool} (hφ : Continuous φ)
    (hbdd : ∀ s : Set Ω, s.Countable → BddAbove s) (Z : ℕ → Set X) (hZ : Antitone Z)
    (hZb : ∀ n, IsBig φ (Z n)) : IsBig φ (⋂ n, Z n) := by
  choose hcl δ hδ using hZb
  obtain ⟨d, hd⟩ := hbdd (range δ) (countable_range δ)
  refine ⟨isClosed_iInter hcl, d, fun s v hs ↦ ?_⟩
  let T : ℕ → Set X := fun n ↦ Z n ∩ ⋂ α ∈ s, {x | φ x α = v α}
  have hTcl : ∀ n, IsClosed (T n) := fun n ↦
    (hcl n).inter (isClosed_biInter fun α _ ↦ isClosed_coord_eq hφ α (v α))
  have hTne : ∀ n, (T n).Nonempty := by
    intro n
    obtain ⟨x, hx, hxv⟩ := hδ n s v fun α hα ↦ (hd (mem_range_self n)).trans (hs α hα)
    exact ⟨x, hx, mem_iInter₂.2 hxv⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed T
    (fun n ↦ inter_subset_inter_left _ (hZ (Nat.le_succ n))) hTne
    (hTcl 0).isCompact hTcl
  simp only [mem_iInter, T, mem_inter_iff] at hx
  exact ⟨x, mem_iInter.2 fun n ↦ (hx n).1, fun α hα ↦ (hx 0).2 α hα⟩

theorem IsBig.exists_avoid [NoMaxOrder Ω] {φ : X → Ω → Bool} (hφ : Continuous φ) {Y : Set X}
    (hY : IsBig φ Y) (y : X) : ∃ Y', IsBig φ Y' ∧ Y' ⊆ Y ∧ y ∉ Y' := by
  classical
  obtain ⟨hcl, δ, hδ⟩ := hY
  obtain ⟨δ', hδ'⟩ := exists_gt δ
  obtain ⟨γ, hγ⟩ := exists_gt δ'
  refine ⟨Y ∩ {x | φ x δ' = !φ y δ'}, ⟨hcl.inter (isClosed_coord_eq hφ _ _), γ, ?_⟩,
    inter_subset_left, fun h ↦ by simpa only [mem_ofPred_eq, Bool.eq_not_self] using h.2⟩
  intro s v hs
  obtain ⟨x, hx, hxv⟩ := hδ (insert δ' s) (Function.update v δ' (!φ y δ')) (by
    intro α hα
    rcases Finset.mem_insert.1 hα with rfl | hα
    · exact hδ'.le
    · exact hδ'.le.trans (hγ.le.trans (hs α hα)))
  refine ⟨x, ⟨hx, ?_⟩, fun α hα ↦ ?_⟩
  · simpa only [mem_ofPred_eq, Function.update_self] using hxv δ' (Finset.mem_insert_self _ _)
  · have hne : α ≠ δ' := (hγ.trans_le (hs α hα)).ne'
    simpa only [Function.update_of_ne hne] using hxv α (Finset.mem_insert_of_mem hα)

/-- **Dow and Hart's theorem, given the covering lemma.** Let `Ω` be a linear order with no
largest element in which every countable set is bounded above. If `BigCoverProperty Ω` holds,
then no compact Hausdorff space that maps continuously onto `Ω → Bool` has a `ℙ`-diagonal. -/
theorem not_hasPDiagonal_of_surjective_cantorCube [NoMaxOrder Ω] [Nonempty Ω]
    (hbdd : ∀ s : Set Ω, s.Countable → BddAbove s) (hB : BigCoverProperty Ω)
    {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] {φ : X → Ω → Bool}
    (hφ : Continuous φ) (hsurj : Function.Surjective φ) : ¬ HasPDiagonal X := by
  refine not_hasPDiagonal_of_bigFamily {Y | IsBig φ Y} ⟨univ, isBig_univ hsurj⟩
    (fun Y hY ↦ IsBig.nonempty hY) (fun Z hZ hZb ↦ isBig_iInter hφ hbdd Z hZ hZb)
    (fun Y hY y ↦ by
      obtain ⟨Y', h1, h2, h3⟩ := IsBig.exists_avoid hφ hY y
      exact ⟨Y', h1, h2, h3⟩) ?_
  intro Y hY C hC hmono hcov
  obtain ⟨f, hf⟩ := hB X ‹_› ‹_› φ hφ Y hY C hC hmono hcov
  exact ⟨f, Y ∩ C f, hf, subset_rfl⟩

end Cube

/-! ## Assembly -/

/-- The reduction of Dow and Guerrero Sánchez: every non-metrizable compact Hausdorff space with
a `ℙ`-diagonal has a closed subset that maps continuously onto the Cantor cube `2^{ω₁}`. -/
def ReductionToCantorCube : Prop :=
  ∀ (K : Type) [TopologicalSpace K], CompactSpace K → T2Space K → HasPDiagonal K →
    ¬ TopologicalSpace.MetrizableSpace K →
      ∃ Y : Set K, IsClosed Y ∧ ∃ φ : Y → OmegaOne → Bool, Continuous φ ∧ Function.Surjective φ

/-- The catalogue statement follows from the reduction of Dow and Guerrero Sánchez and the
covering lemma of Dow and Hart for `ω₁`. -/
theorem proved_of_reduction_of_bigCover (hR : ReductionToCantorCube)
    (hB : BigCoverProperty OmegaOne) :
    OpenProblems.RecentProgress3Part1.CompactOffDiagonalDominatedByIrrationalsMetrizable := by
  intro K _ hK hT hP
  by_contra hM
  obtain ⟨Y, hY, φ, hφ, hsurj⟩ := hR K hK hT hP hM
  have : CompactSpace Y := isCompact_iff_compactSpace.1 hY.isCompact
  exact not_hasPDiagonal_of_surjective_cantorCube (fun s hs ↦ OmegaOne.bddAbove_of_countable hs)
    hB hφ hsurj (hasPDiagonal_subtype hY hP)

end TopologyByExample.OpenProblems.Solutions.TbeOp1090

end
end _Consolidated_003

-- Source: TbeOp3049.lean
section _Consolidated_004

/-!
# Homogeneous spaces as quotients of left-topological groups

We answer the left-topological part of Arhangel'skii and van Mill's Problem 13.13
in *Topological Homogeneity* (TBE-OP-3049). The argument works under the Hausdorff
separation axiom. Take a free group acting transitively by homeomorphisms, and
give it a topology using the orbit map and the first letters of translated words.
This makes the generators a continuous section of the open orbit map.

For a related representation with a discrete stabilizer, see the introduction
to T. Banakh, *A homogeneous first-countable zero-dimensional compactum failing
to be a left-topological group*, citing Protasov and Vasil'eva. The construction
here is independent and uses a free group.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Topology TopologicalSpace
open TopologyByExample.OpenProblems.RecentProgress3Part1

namespace TopologyByExample.OpenProblems.LeftCosetRepresentation

variable {X : Type}

section Words

open FreeGroup

variable [DecidableEq X]

/-- Read the label if the first letter is positive. The empty word and words
starting with an inverse receive the same extra value. -/
private def firstLabel : List (X × Bool) → X ⊕ Unit
  | a :: _ => if a.2 then .inl a.1 else .inr ()
  | [] => .inr ()

/-- The first-letter observable on reduced words. -/
private def readWord (g : FreeGroup X) : X ⊕ Unit :=
  firstLabel g.toWord

/-- Appending one generator can cancel the entire word only if it consists of
a single negative letter. In that case both values are the extra point. -/
private theorem readWord_mul_of {g : FreeGroup X} (hg : g ≠ 1) (x : X) :
    readWord (g * of x) = readWord g := by
  unfold readWord
  rw [of, toWord_mul_mk_eq]
  cases hw : g.toWord with
  | nil => exact (hg (toWord_eq_nil_iff.mp hw)).elim
  | cons a w =>
    split_ifs with h
    · cases w with
      | nil =>
        rw [List.getLast?_singleton, Option.some.injEq] at h
        subst a
        rfl
      | cons b w =>
        rw [List.dropLast_cons_cons]
        rfl
    · rw [List.concat_eq_append, List.cons_append]
      rfl

/-- Multiplying by the inverse of the first letter detects a negative start. -/
private theorem separate_one {g : FreeGroup X} (hg : g ≠ 1) :
    ∃ k : FreeGroup X, readWord k ≠ readWord (k * g) := by
  cases hw : g.toWord with
  | nil => exact (hg (toWord_eq_nil_iff.mp hw)).elim
  | cons a w =>
    rcases a with ⟨x, _ | _⟩
    · refine ⟨of x, ?_⟩
      have hr := isReduced_toWord (x := g)
      rw [hw] at hr
      unfold readWord
      rw [toWord_of, of, toWord_mk_mul_eq, hw, ite_eq_left (by rfl), List.tail_cons]
      cases w with
      | nil => simp only [firstLabel, ↓reduceIte, ne_eq, reduceCtorEq, not_false_eq_true]
      | cons b w =>
        rcases b with ⟨y, _ | _⟩
        · simp only [firstLabel, ↓reduceIte, Bool.false_eq_true, ne_eq, reduceCtorEq,
            not_false_eq_true]
        · have hxy : x ≠ y := fun h => Bool.false_ne_true ((List.isChain_cons_cons.mp hr).1 h)
          simp only [firstLabel, ↓reduceIte, ne_eq, Sum.inl.injEq, hxy, not_false_eq_true]
    · refine ⟨1, ?_⟩
      simp only [readWord, firstLabel, toWord_one, one_mul, hw, ↓reduceIte, ne_eq, reduceCtorEq,
          not_false_eq_true]

/-- All left translates of the observable together distinguish group elements. -/
private theorem reads_injective :
    Function.Injective (fun g : FreeGroup X => fun k => readWord (k * g)) := by
  intro a b h
  by_contra hab
  obtain ⟨k, hk⟩ := separate_one (g := a⁻¹ * b) (mt inv_mul_eq_one.mp hab)
  exact hk (by simpa only [mul_assoc, inv_mul_cancel, mul_one] using congrFun h (k * a⁻¹))

end Words

variable [TopologicalSpace X]

/-- A continuous section of an orbit map moves by left translations to give
a section through every group element. In particular the orbit map is open. -/
private theorem orbit_isOpenMap {G : Type} [Group G] [TopologicalSpace G]
    (hl : IsLeftTopologicalGroup G) (o : X) (ρ : G →* (X ≃ₜ X))
    (s : X → G) (hs : Continuous s) (hso : ∀ x, ρ (s x) o = x) :
    IsOpenMap (fun g => ρ g o) := by
  intro U hU
  rw [isOpen_iff_forall_mem_open]
  rintro _ ⟨u, hu, rfl⟩
  let g := u * (s o)⁻¹
  let V := (fun x => g * s x) ⁻¹' U
  have hv : IsOpen V := hU.preimage ((hl g).comp hs)
  have hgo : g * s o = u := inv_mul_cancel_right _ _
  refine ⟨ρ g '' V, ?_, (ρ g).isOpenMap _ hv, ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨g * s x, hx, by simp only [map_mul, Homeomorph.mul_apply, hso]⟩
  · refine ⟨o, show g * s o ∈ U from hgo.symm ▸ hu, ?_⟩
    simpa only [map_mul, Homeomorph.mul_apply, hso] using congrArg (fun a => ρ a o) hgo

/-- A nonempty homogeneous Hausdorff space is an open coset quotient of a
Hausdorff left-topological free group. The generator map is a continuous section. -/
public theorem exists_open_presentation [Nonempty X] [T2Space X] (h : IsHomogeneousSpace X) :
    ∃ _ : TopologicalSpace (FreeGroup X), T2Space (FreeGroup X) ∧
      IsLeftTopologicalGroup (FreeGroup X) ∧
      ∃ (H : Subgroup (FreeGroup X)) (q : FreeGroup X → X),
        IsClosed (H : Set (FreeGroup X)) ∧ IsOpenMap q ∧ IsQuotientMap q ∧
        Continuous (FreeGroup.of : X → FreeGroup X) ∧ Function.RightInverse FreeGroup.of q ∧
        ∀ a b, q a = q b ↔ a⁻¹ * b ∈ H := by
  classical
  obtain ⟨o⟩ := ‹Nonempty X›
  choose f hf using h o
  let ρ := FreeGroup.lift f
  let q : FreeGroup X → X := fun g => ρ g o
  have hq (x) : q (FreeGroup.of x) = x := by
    simp only [q, ρ, FreeGroup.lift_apply_of, hf]
  let e : FreeGroup X → X × (FreeGroup X → X ⊕ Unit) :=
    fun g => (q g, fun k => readWord (k * g))
  have he : Function.Injective e := fun _ _ hab => reads_injective (congrArg Prod.snd hab)
  let _ : TopologicalSpace (FreeGroup X) := induced e inferInstance
  have hem : IsEmbedding e := .induced he
  have hc : Continuous q := hem.continuous.fst
  have hl : IsLeftTopologicalGroup (FreeGroup X) := by
    intro g
    apply hem.continuous_iff.mpr
    change Continuous (fun u => (ρ (g * u) o, fun k => readWord (k * (g * u))))
    simp only [map_mul, Homeomorph.mul_apply, ← mul_assoc]
    exact ((ρ g).continuous.comp hc).prodMk
      (continuous_pi fun k => (continuous_apply (k * g)).comp hem.continuous.snd)
  have hs : Continuous (FreeGroup.of : X → FreeGroup X) := by
    apply hem.continuous_iff.mpr
    change Continuous (fun x => (q (FreeGroup.of x), fun k => readWord (k * FreeGroup.of x)))
    simp only [hq]
    refine continuous_id.prodMk (continuous_pi fun k => ?_)
    by_cases hk : k = 1
    · subst k
      simp only [one_mul]
      exact continuous_inl
    · simp only [readWord_mul_of hk]
      exact continuous_const
  have ho : IsOpenMap q := orbit_isOpenMap hl o ρ _ hs hq
  have hcos (a b) : q a = q b ↔ q (a⁻¹ * b) = o := by
    simp only [q, map_mul, map_inv, Homeomorph.mul_apply, Homeomorph.inv_apply,
      Homeomorph.symm_apply_eq]
    exact eq_comm
  let H : Subgroup (FreeGroup X) :=
    { carrier := q ⁻¹' {o}
      mul_mem' := by
        intro a b ha hb
        change q b = o at hb
        change ρ (a * b) o = o
        rw [map_mul, Homeomorph.mul_apply, show ρ b o = o from hb]
        exact ha
      one_mem' := by simp only [Set.mem_preimage, map_one, Homeomorph.one_apply,
          Set.mem_singleton_iff, q]
      inv_mem' := by
        intro a ha
        change ρ a⁻¹ o = o
        rw [map_inv, Homeomorph.inv_apply, Homeomorph.symm_apply_eq]
        exact Eq.symm ha }
  exact ⟨_, hem.t2Space, hl, H, q, isClosed_singleton.preimage hc, ho,
    ho.isQuotientMap hc (fun x => ⟨_, hq x⟩), hs, hq, hcos⟩

/-- The left-topological part of Arhangel'skii and van Mill's Problem 13.13. -/
public theorem homogeneousTychonoffCosetOfLeftTopologicalGroup :
    HomogeneousTychonoffCosetOfLeftTopologicalGroup := by
  intro X _ _ _ h
  obtain ⟨t, h₂, hl, H, q, hH, _, hq, _, _, hf⟩ := exists_open_presentation h
  exact ⟨FreeGroup X, inferInstance, t, h₂, hl, H, q, hH, hq, hf⟩

end TopologyByExample.OpenProblems.LeftCosetRepresentation

end _Consolidated_004

-- Source: TbeOp3585.lean
section _Consolidated_005

/-!
# Resolution of TBE-OP-3585 (countably compact groups as retracts of totally minimal ones)

Disproves `CountablyCompactGroupRetractOfCountablyCompactTotallyMinimal` (Dikranjan–Megrelishvili,
Question 8.22(3)d in *Recent Progress in General Topology III*, 2014, p. 311) in ZFC:

1. Every topological group retract of a totally minimal Hausdorff topological group is itself
   totally minimal: if `r : M →* G` is a continuous surjective retraction and `φ : G →* H` is a
   continuous surjective homomorphism to a Hausdorff topological group, then `φ ∘ r` is open, so
   `φ '' U = (φ ∘ r) '' (r ⁻¹' U)` is open for every open `U ⊆ G`.
2. The `Σ`-product `G = {f : ℝ → Bit | {x | f x ≠ 1}.Countable}` (where `Bit ≅ ℤ/2ℤ` is discrete),
   `sigmaProduct ℝ Bit`, is a countably compact Hausdorff topological group (in fact sequentially
   compact), yet it is not totally minimal: quotienting the compact group `K = ℝ → Bit` by the
   two-element subgroup `{1, c}` generated by the constant nontrivial function `c` induces a
   continuous bijective homomorphism `G →* H ⊆ K ⧸ {1, c}` that is not an open map.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Function
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.RecentProgress3Part1

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3585

/-- Every topological group retract of a totally minimal group is totally minimal. -/
theorem isTotallyMinimalGroup_of_retract {G M : Type} [Group G] [TopologicalSpace G]
    [Group M] [TopologicalSpace M] [IsTopologicalGroup G] [T2Space G]
    (hM : IsTotallyMinimalGroup M) (hret : IsGroupRetractOf G M) :
    IsTotallyMinimalGroup G := by
  obtain ⟨i, r, _, hr_cont, hri⟩ := hret
  have hr_surj : Surjective r := fun g ↦ ⟨i g, hri g⟩
  refine ⟨inferInstance, inferInstance, fun H _ _ φ hHgrp hHt2 hφ_cont hφ_surj ↦ ?_⟩
  have hcomp_open : IsOpenMap (φ.comp r) :=
    hM.2.2 H (φ.comp r) hHgrp hHt2 (hφ_cont.comp hr_cont) (hφ_surj.comp hr_surj)
  intro U hUo
  have heq : φ '' U = (φ.comp r) '' (r ⁻¹' U) := by
    ext y
    constructor
    · rintro ⟨g, hgU, rfl⟩
      exact ⟨i g, by simpa [hri g] using hgU, by simp [hri g]⟩
    · rintro ⟨m, hmU, rfl⟩
      exact ⟨r m, hmU, rfl⟩
  rw [heq]
  exact hcomp_open (r ⁻¹' U) (hUo.preimage hr_cont)

/-- Two-element discrete multiplicative group `ℤ/2ℤ`. -/
def Bit : Type := Multiplicative (ZMod 2)

instance : CommGroup Bit := inferInstanceAs (CommGroup (Multiplicative (ZMod 2)))
instance : Finite Bit := inferInstanceAs (Finite (Multiplicative (ZMod 2)))
instance : TopologicalSpace Bit := ⊥
instance : DiscreteTopology Bit := ⟨rfl⟩
instance : CompactSpace Bit := Finite.compactSpace
instance : ContinuousMul Bit := ⟨continuous_of_discreteTopology⟩
instance : ContinuousInv Bit := ⟨continuous_of_discreteTopology⟩
instance : IsTopologicalGroup Bit := ⟨⟩

/-- The compact ambient group `ℝ → Bit` with the product of discrete topologies. -/
abbrev Ambient : Type := ℝ → Bit

/-- The `Σ`-product of countably supported functions in `ℝ → Bit`. -/
abbrev sigmaSubgroup : Subgroup Ambient := sigmaProduct ℝ Bit

/-- The `Σ`-product `sigmaSubgroup` is countably compact (in fact sequentially compact). -/
theorem countablyCompactSpace_sigmaSubgroup : CountablyCompactSpace sigmaSubgroup :=
  inferInstance

/-- The constant nontrivial element of `Ambient`. -/
def constOne : Ambient := fun _ ↦ Multiplicative.ofAdd (1 : ZMod 2)

private theorem constOne_apply_ne_one (x : ℝ) : constOne x ≠ 1 := by
  intro h
  have h0 : (1 : ZMod 2) = 0 := Multiplicative.ofAdd.injective h
  exact one_ne_zero h0

private theorem constOne_notMem_sigmaSubgroup : constOne ∉ sigmaSubgroup := by
  intro h
  have hc : {x : ℝ | constOne x ≠ 1}.Countable := h
  have heq : {x : ℝ | constOne x ≠ 1} = univ := eq_univ_of_forall constOne_apply_ne_one
  rw [heq] at hc
  exact not_countable_univ (α := ℝ) hc

/-- The two-element normal subgroup `{1, constOne}` of `Ambient`. -/
def kernelSubgroup : Subgroup Ambient := Subgroup.zpowers constOne

private theorem kernelSubgroup_eq_pair :
    (kernelSubgroup : Set Ambient) = {1, constOne} := by
  ext f
  simp only [kernelSubgroup, SetLike.mem_coe, Subgroup.mem_zpowers_iff, mem_insert_iff,
    mem_singleton_iff]
  have h2 : constOne ^ (2 : ℤ) = 1 := by
    ext y
    change Multiplicative.ofAdd ((2 : ℤ) • (1 : ZMod 2)) = 1
    decide
  constructor
  · rintro ⟨k, rfl⟩
    rcases Int.even_or_odd k with ⟨m, rfl⟩ | ⟨m, rfl⟩
    · left
      ext x
      calc
        (constOne ^ (m + m)) x = ((constOne ^ (2 : ℤ)) ^ m) x := by
          rw [← zpow_mul, two_mul]
        _ = 1 := by simp only [h2, Pi.pow_apply, Pi.one_apply, one_zpow]
    · right
      ext x
      calc
        (constOne ^ (2 * m + 1)) x = (((constOne ^ (2 : ℤ)) ^ m) * constOne) x := by
          rw [← zpow_mul, zpow_add_one]
        _ = constOne x := by simp only [h2, one_zpow, Pi.mul_apply, Pi.one_apply, one_mul]
  · rintro (rfl | rfl)
    · exact ⟨0, zpow_zero _⟩
    · exact ⟨1, zpow_one _⟩

private theorem isClosed_kernelSubgroup : IsClosed (kernelSubgroup : Set Ambient) := by
  rw [kernelSubgroup_eq_pair]
  exact isClosed_singleton.union isClosed_singleton

private theorem t2Space_quotient : T2Space (Ambient ⧸ kernelSubgroup) := by
  have hclosed1 : IsClosed ({(1 : Ambient ⧸ kernelSubgroup)} : Set (Ambient ⧸ kernelSubgroup)) := by
    change IsClosed[TopologicalSpace.coinduced QuotientGroup.mk _] _
    rw [isClosed_coinduced]
    have hpre : ((QuotientGroup.mk : Ambient → Ambient ⧸ kernelSubgroup) ⁻¹' {1}) =
        (kernelSubgroup : Set Ambient) := by
      ext x
      simp only [mem_preimage, mem_singleton_iff, QuotientGroup.eq_one_iff, SetLike.mem_coe]
    rw [hpre]
    exact isClosed_kernelSubgroup
  have _ : T1Space (Ambient ⧸ kernelSubgroup) := by
    refine ⟨fun y ↦ ?_⟩
    have heq : ({y} : Set (Ambient ⧸ kernelSubgroup)) =
        (fun z ↦ y⁻¹ * z) ⁻¹' {1} := by
      ext z
      simp only [mem_singleton_iff, eq_comm, preimage_mul_left_singleton, inv_inv, mul_one]
    rw [heq]
    exact hclosed1.preimage (continuous_const.mul continuous_id)
  exact inferInstance

/-- `sigmaSubgroup` is not totally minimal. -/
theorem not_isTotallyMinimalGroup_sigmaSubgroup : ¬IsTotallyMinimalGroup sigmaSubgroup := by
  classical
  intro htm
  have _ : T2Space (Ambient ⧸ kernelSubgroup) := t2Space_quotient
  let q : Ambient →* Ambient ⧸ kernelSubgroup := QuotientGroup.mk' kernelSubgroup
  let ψ : sigmaSubgroup →* Ambient ⧸ kernelSubgroup := q.comp sigmaSubgroup.subtype
  let H : Subgroup (Ambient ⧸ kernelSubgroup) := ψ.range
  let φ : sigmaSubgroup →* H := ψ.rangeRestrict
  have hq_cont : Continuous q := QuotientGroup.continuous_mk
  have hφ_cont : Continuous φ := (hq_cont.comp continuous_subtypeVal).subtype_mk _
  have hφ_surj : Surjective φ := ψ.rangeRestrict_surjective
  have hφ_inj : Injective φ := by
    intro a b hab
    have hqeq : q a.val = q b.val := congrArg Subtype.val hab
    have hmem : a.val⁻¹ * b.val ∈ (kernelSubgroup : Set Ambient) :=
      (QuotientGroup.eq).mp hqeq
    rw [kernelSubgroup_eq_pair] at hmem
    rcases hmem with h1 | hc
    · exact Subtype.ext (eq_of_inv_mul_eq_one h1)
    · exfalso
      have hmemG : a.val⁻¹ * b.val ∈ sigmaSubgroup :=
        sigmaSubgroup.mul_mem (sigmaSubgroup.inv_mem a.property) b.property
      exact constOne_notMem_sigmaSubgroup (hc ▸ hmemG)
  have hφ_open : IsOpenMap φ :=
    htm.2.2 H φ inferInstance inferInstance hφ_cont hφ_surj
  let U : Set sigmaSubgroup := {f | f.val 0 = 1}
  have hUo : IsOpen U := by
    have h1 : IsOpen ((fun f : Ambient ↦ f 0) ⁻¹' ({1} : Set Bit)) :=
      (isOpen_discrete ({1} : Set Bit)).preimage (continuous_apply 0)
    exact h1.preimage continuous_subtypeVal
  have hφUo : IsOpen (φ '' U) := hφ_open U hUo
  obtain ⟨W, hWo, hW_eq⟩ := isOpen_induced_iff.mp hφUo
  have h1_mem : (1 : Ambient ⧸ kernelSubgroup) ∈ W := by
    have h1U : (1 : sigmaSubgroup) ∈ U := rfl
    have h1im : (1 : H) ∈ φ '' U := ⟨1, h1U, map_one φ⟩
    rw [← hW_eq] at h1im
    exact h1im
  have hc_pre : constOne ∈ q ⁻¹' W := by
    change q constOne ∈ W
    have hqc : q constOne = 1 :=
      (QuotientGroup.eq_one_iff constOne).mpr (Subgroup.mem_zpowers constOne)
    rw [hqc]
    exact h1_mem
  have hpre_open : IsOpen (q ⁻¹' W) := hWo.preimage hq_cont
  obtain ⟨I, u, hcu, hIu_sub⟩ := isOpen_pi_iff.mp hpre_open constOne hc_pre
  let g : Ambient := fun x ↦ if x ∈ I ∨ x = 0 then constOne x else 1
  have hg_mem : g ∈ sigmaSubgroup := by
    refine ((I.finite_toSet.union (finite_singleton (0 : ℝ))).countable).mono fun x hx ↦ ?_
    by_contra hnot
    simp only [mem_union, Finset.mem_coe, mem_singleton_iff, not_or] at hnot
    exact hx (by simp only [hnot.1, hnot.2, or_self, ↓reduceIte, g])
  have hg_pre : g ∈ q ⁻¹' W := by
    apply hIu_sub
    intro x hxI
    have hgx : g x = constOne x := by simp only [Finset.mem_coe.mp hxI, true_or, ↓reduceIte, g]
    rw [hgx]
    exact (hcu x hxI).2
  have hg_im : φ ⟨g, hg_mem⟩ ∈ φ '' U := by
    rw [← hW_eq]
    exact hg_pre
  obtain ⟨a, haU, haeq⟩ := hg_im
  have hga : ⟨g, hg_mem⟩ = a := hφ_inj haeq.symm
  have hg0 : g 0 = 1 := by
    rw [show g 0 = (⟨g, hg_mem⟩ : sigmaSubgroup).val 0 from rfl, hga]
    exact haU
  have hg0' : g 0 = constOne 0 := by simp only [or_true, ↓reduceIte, g]
  exact constOne_apply_ne_one 0 (hg0'.symm.trans hg0)

/-- Disproof of `TBE-OP-3585`: not every countably compact Hausdorff topological group is a
topological group retract of a countably compact totally minimal topological group. -/
theorem disproved : ¬CountablyCompactGroupRetractOfCountablyCompactTotallyMinimal := by
  intro h
  obtain ⟨M, _, _, _, hMtm, hret⟩ :=
    h sigmaSubgroup inferInstance inferInstance countablyCompactSpace_sigmaSubgroup
  exact not_isTotallyMinimalGroup_sigmaSubgroup (isTotallyMinimalGroup_of_retract hMtm hret)

end TopologyByExample.OpenProblems.Solutions.TbeOp3585

end
end _Consolidated_005

-- Source: TbeOp3974/Group.lean
section _Consolidated_006

/-!
# A countably compact group of dihedral-valued functions

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology DihedralGroup

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3974

/-- The order-six dihedral group, with its finite discrete topology. -/
abbrev D := DihedralGroup 3

/-- Give the finite dihedral group the discrete topology. -/
instance : TopologicalSpace D := ⊥
/-- Every subset of the coordinate group is open. -/
instance : DiscreteTopology D := ⟨rfl⟩
/-- The finite discrete dihedral group is a topological group. -/
instance : IsTopologicalGroup D where

/-- The fixed reflection. -/
abbrev t : D := sr 0

/-- The subgroup fixing one vertex. -/
def vertex : Subgroup D where
  carrier := {x | x = 1 ∨ x = t}
  one_mem' := Or.inl rfl
  mul_mem' := by decide
  inv_mem' := by decide

/-- The subgroup of rotations. -/
def rotations : Subgroup D where
  carrier := {x | ∃ i : ZMod 3, x = r i}
  one_mem' := ⟨0, rfl⟩
  mul_mem' := by decide
  inv_mem' := by decide

/-- A dihedral-valued function is in the group when at most countably many coordinates
lie outside the chosen reflection subgroup. -/
def group : Subgroup (ℝ → D) where
  carrier := {x | {i | x i ∉ vertex}.Countable}
  one_mem' := by simp only [vertex, Subgroup.mem_mk, Submonoid.mem_mk, Subsemigroup.mem_mk,
      mem_ofPred_eq, not_or, Pi.one_apply, not_true_eq_false, false_and, ofPred_false,
      countable_empty]
  mul_mem' {x y} hx hy := (hx.union hy).mono (by
    intro i hi
    by_contra h
    exact hi (vertex.mul_mem (not_not.mp (fun a ↦ h (Or.inl a)))
      (not_not.mp (fun a ↦ h (Or.inr a)))))
  inv_mem' {x} hx := by
    change {i | x i ∉ vertex}.Countable at hx
    apply hx.mono
    intro i hi h
    exact hi (vertex.inv_mem h)

/-- The points in the group with exceptions only in the set s form a compact subspace
when s is countable. -/
theorem compact_box {s : Set ℝ} (hs : s.Countable) :
    IsCompact {x : group | ∀ i ∉ s, x.val i ∈ vertex} := by
  let K := {x : ℝ → D | ∀ i ∉ s, x i ∈ vertex}
  have hk : IsClosed K := by
    simpa only [K, ofPred_forall, preimage, SetLike.mem_coe] using
      isClosed_iInter fun i : ℝ ↦ isClosed_iInter
      fun _ : i ∉ s ↦ (isClosed_discrete (vertex : Set D)).preimage (continuous_apply i)
  have hsub (x : K) : x.val ∈ group :=
    hs.mono (fun i hi ↦ by_contra fun h ↦ hi (x.property i h))
  let f (x : K) : group := ⟨x.val, hsub x⟩
  have hf : Continuous f := continuous_subtypeVal.subtype_mk _
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk.isCompact
  convert isCompact_range hf using 1
  ext x
  exact ⟨fun h ↦ ⟨⟨x.val, h⟩, rfl⟩, by rintro ⟨a, rfl⟩; exact a.property⟩

/-- Every sequence is contained in a single compact box. -/
theorem group_countablyCompact : CountablyCompactSpace group := by
  constructor
  apply IsCountablyCompact.of_seq_clusterPt
  intro x _
  let s := ⋃ n : ℕ, {i | (x n).val i ∉ vertex}
  have hs : s.Countable := countable_iUnion (fun n ↦ (x n).property)
  obtain ⟨a, _, ha⟩ := (compact_box hs).isCountablyCompact.seq_clusterPt x
    (.of_forall fun n i hi ↦ by_contra fun h ↦ hi (mem_iUnion_of_mem n h))
  exact ⟨a, mem_univ _, ha⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3974

end
end _Consolidated_006

-- Source: TbeOp4194.lean
section _Consolidated_007

/-!
# TBE-OP-4194: the affine group over a strictly minimal field is minimal

Dikranjan and Megrelishvili (*Minimality conditions in topological groups*, in *Recent Progress in
General Topology III*, Question 4.38) ask for which topological fields `K` the groups `K^n ⋊ H` are
minimal, and in particular when `K ⋊ K*` is minimal. The catalogue statement
`NonDiscreteMinimalFieldAffineGroupIsMinimal` asks this for every non-discrete Hausdorff field that
is strictly minimal in Nachbin's sense (no strictly coarser Hausdorff topological vector space
topology on `K` over itself). For such fields the answer is yes, by a short argument.

In a coarser Hausdorff group topology, conjugation by dilations acts on the translation subgroup by
scalar multiplication; continuity at the scalar `0` follows from `T(a x) = T((1 + a) x) T(x)⁻¹`. So
the induced topology on translations is a Hausdorff vector space topology, hence the original one
by strict minimality. Conjugating translation by `1` recovers the multiplier, and removing the
dilation recovers the translation part, so the coarser topology is the original one. This settles
only the strictly minimal case singled out by the catalogue statement; the source's general
question (which fields `K`) is not addressed.

The proof was found and formalized by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by
Claude agents and by Lean. No published source recording this answer was found; the result is not
claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.RecentProgress3Part1

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4194

private abbrev Scalars (K : Type) [Field K] := {a : K // a ≠ 0}

private theorem continuous_scalar {K G Z : Type} [Field K] [TopologicalSpace K] [T2Space K]
    [ContinuousAdd K] [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [TopologicalSpace Z]
    (i : K → G) (d : Scalars K → G) (hd : Continuous d)
    (hadd : ∀ x y, i (x + y) = i x * i y)
    (hact : ∀ a : Scalars K, ∀ y, d a * i y * (d a)⁻¹ = i (a.val * y))
    (f v : Z → K) (hf : Continuous f) (hv : Continuous (fun z ↦ i (v z))) :
    Continuous (fun z ↦ i (f z * v z)) := by
  have away (a : Z → K) (ha : Continuous a) (z : Z) (hz : a z ≠ 0) :
      ContinuousAt (fun w ↦ i (a w * v w)) z := by
    let U := {w : Z | a w ≠ 0}
    have hu : IsOpen U := isClosed_singleton.isOpen_compl.preimage ha
    have h₁ : Continuous (fun w : U ↦ (⟨a w, w.property⟩ : Scalars K)) :=
      (ha.comp continuous_subtypeVal).subtype_mk _
    have h₂ := hd.comp h₁
    apply ContinuousOn.continuousAt (s := U) _ (hu.mem_nhds hz)
    apply continuousOn_iff_continuous_domRestrict.mpr
    exact (h₂.mul (hv.comp continuous_subtypeVal) |>.mul h₂.inv).congr
      (fun w ↦ hact ⟨a w, w.property⟩ _)
  apply continuous_iff_continuousAt.mpr
  intro z
  by_cases hz : f z = 0
  · have hc := away (fun w ↦ 1 + f w) (continuous_const.add hf) z (by simp [hz])
    have he (w : Z) : i ((1 + f w) * v w) * (i (v w))⁻¹ = i (f w * v w) := by
      rw [add_mul, one_mul, add_comm, hadd, mul_inv_cancel_right]
    exact (hc.mul hv.continuousAt.inv).congr (Filter.Eventually.of_forall he)
  · exact away f hf z hz

private theorem recover_coordinates {K G : Type} [Field K] [t : TopologicalSpace K]
    [T2Space K] [ContinuousAdd K] [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    (e : G ≃ K × Scalars K) (i : K → G) (d : Scalars K → G)
    (hi : Continuous i) (hinj : Function.Injective i) (hd : Continuous d)
    (hadd : ∀ x y, i (x + y) = i x * i y) (hneg : ∀ x, i (-x) = (i x)⁻¹)
    (hact : ∀ a : Scalars K, ∀ y, d a * i y * (d a)⁻¹ = i (a.val * y))
    (hmult : ∀ g, g * i 1 * g⁻¹ = i (e g).2.val)
    (htrans : ∀ g, g * (d (e g).2)⁻¹ = i (e g).1)
    (strict : ∀ t' : TopologicalSpace K, t ≤ t' → @T2Space K t' →
      @Continuous (K × K) K (@instTopologicalSpaceProd K K t' t') t' (fun p ↦ p.1 + p.2) →
      @Continuous K K t' t' (fun x ↦ -x) →
      @Continuous (K × K) K (@instTopologicalSpaceProd K K t t') t' (fun p ↦ p.1 * p.2) →
      t' = t) : Continuous e := by
  let t' := TopologicalSpace.induced i inferInstance
  let : TopologicalSpace K := t
  have hj : @Continuous K G t' _ i := continuous_induced_dom
  have emb : @IsEmbedding K G t' _ i := IsEmbedding.induced hinj
  have ht : t' = t := by
    apply strict t' (continuous_iff_le_induced.mp hi) (@IsEmbedding.t2Space K G t' _ _ i emb)
    · let : TopologicalSpace K := t'
      apply continuous_induced_rng.mpr
      exact ((hj.comp continuous_fst).mul (hj.comp continuous_snd)).congr fun z ↦ (hadd ..).symm
    · let : TopologicalSpace K := t'
      apply continuous_induced_rng.mpr
      exact hj.inv.congr fun z ↦ (hneg z).symm
    · let : TopologicalSpace (K × K) := @instTopologicalSpaceProd K K t t'
      apply continuous_induced_rng.mpr
      exact continuous_scalar i d hd hadd hact Prod.fst Prod.snd (@continuous_fst K K t t')
        (@Continuous.comp _ _ _ _ t' _ _ _ hj (@continuous_snd K K t t'))
  have ind : IsInducing i := ⟨ht.symm⟩
  have h₂ : Continuous (fun g ↦ (e g).2.val) := ind.continuous_iff.mpr
    (((continuous_id.mul continuous_const).mul continuous_id.inv).congr hmult)
  have hd' : Continuous (fun g ↦ (e g).2) := h₂.subtype_mk _
  have h₁ : Continuous (fun g ↦ (e g).1) := ind.continuous_iff.mpr
    ((continuous_id.mul (hd.comp hd').inv).congr htrans)
  exact h₁.prodMk hd'

/-- The affine group of a strictly minimal nondiscrete Hausdorff field is minimal. -/
theorem proved : NonDiscreteMinimalFieldAffineGroupIsMinimal := by
  intro K _ t _ _ hadd _ _ _ strict G _ orig e hgroup law
  let : ContinuousAdd K := ⟨hadd⟩
  let i (x : K) := e.symm (x, ⟨1, one_ne_zero⟩)
  let d (a : Scalars K) := e.symm (0, a)
  have ei x : e (i x) = (x, ⟨1, one_ne_zero⟩) := e.apply_symm_apply _
  have ed a : e (d a) = (0, a) := e.apply_symm_apply _
  have hi : @Continuous K G t orig i :=
    e.symm.continuous.comp (continuous_id.prodMk continuous_const)
  have hd : @Continuous (Scalars K) G _ orig d :=
    e.symm.continuous.comp (continuous_const.prodMk continuous_id)
  have ij : Function.Injective i := fun _ _ h ↦ by
    have he := congrArg (fun g ↦ (e g).1) h
    simpa only [ei] using he
  have ia x y : i (x + y) = i x * i y := by
    apply e.injective
    apply Prod.ext
    · simp only [ne_eq, ei, law, one_mul]
    · exact Subtype.ext (by simp only [ne_eq, ei, law, mul_one])
  have i0 : i 0 = 1 := by simpa only [add_zero, mul_eq_left] using (ia 0 0).symm
  have iNeg x : i (-x) = (i x)⁻¹ := by
    apply eq_inv_of_mul_eq_one_left
    rw [← ia, neg_add_cancel, i0]
  have conj (g : G) (y : K) : g * i y * g⁻¹ = i ((e g).2.val * y) := by
    apply (mul_inv_eq_iff_eq_mul).mpr
    apply e.injective
    apply Prod.ext
    · simp only [ne_eq, law, ei, one_mul, add_comm]
    · exact Subtype.ext (by simp only [ne_eq, law, ei, mul_one, one_mul])
  have splitcoord (g : G) : g * (d (e g).2)⁻¹ = i (e g).1 := by
    apply (mul_inv_eq_iff_eq_mul).mpr
    apply e.injective
    apply Prod.ext
    · simp only [ne_eq, law, ei, ed, mul_zero, add_zero]
    · exact Subtype.ext (by simp only [ne_eq, law, ei, ed, one_mul])
  let E := e.toEquiv
  have hinv : Continuous E.symm := e.symm.continuous
  have mone (g : G) : g * i 1 * g⁻¹ = i (E g).2.val := by simpa [E] using conj g 1
  refine ⟨hgroup, e.isEmbedding.t2Space, fun coarse hle hg ht ↦ ?_⟩
  have coarserId : @Continuous G G orig coarse id := continuous_id_iff_le.mpr hle
  have coord : @Continuous G (K × Scalars K) coarse _ E := by
    let : TopologicalSpace G := coarse
    apply recover_coordinates E i d (@Continuous.comp _ _ _ t orig coarse _ _ coarserId hi) ij
      (@Continuous.comp _ _ _ _ orig coarse _ _ coarserId hd) ia iNeg
      (fun a y ↦ by simpa only [ne_eq, ed] using conj (d a) y)
      mone splitcoord strict
  have hback := @Continuous.comp _ _ _ coarse _ orig _ _ hinv coord
  have heq : E.symm ∘ E = id := funext E.symm_apply_apply
  rw [heq] at hback
  exact le_antisymm (continuous_id_iff_le.mp hback) hle

end TopologyByExample.OpenProblems.Solutions.TbeOp4194

end
end _Consolidated_007

-- Source: TbeOp4308.lean
section _Consolidated_008

/-!
# TBE-OP-4308: `A(κ)`, `#κ > 𝔠`, closed in a countably tight compactum homogeneous at its points

We prove `RecentProgress3Part1.AlexandroffAboveContinuumClosedHomogeneousAtPointsCountablyTight`,
answering Problem 6.6 of A. V. Arhangel'skii and J. van Mill, *Topological homogeneity*, in
*Recent Progress in General Topology III* (2014), as printed there: for `τ > 𝔠`, the one-point
compactification `A(τ)` of a discrete space of size `τ` is a closed subspace of a compact
Hausdorff space `X` of countable tightness that is homogeneous at the points of `A(τ)` (any two
of them are exchanged by some homeomorphism of `X`; nothing is required of the homeomorphism on
the rest of `A(τ)`).

Take `X = A(D)^ℤ` for a discrete `D` with `#D = 2^𝔠`, and send `a ∈ A(D)` to the sequence with
`∞` at the negative indices, `a` at `0` and a fixed `c ∈ D` at the positive indices. This is a
closed embedding; the shift sends the image of `∞` to the image of `c`, and a transposition of
`D` acting at coordinate `0` sends the image of `c` to the image of any other `d ∈ D`. The space
`X` is a countable power of a Corson compactum, hence Corson compact, hence countably tight.

For the question as printed the answer is elementary. The construction was proposed by OpenAI's
Codex; no published source recording this answer was found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

open Set Topology Cardinal OnePoint
open TopologyByExample.CompactHausdorff

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4308

private theorem tight_power {Y : Type} [TopologicalSpace Y]
    [h : CorsonCompactSpace Y] : CountablyTightSpace (ℤ → Y) := by
  obtain ⟨_, _, Γ, f, hf, hSupp⟩ := h.out
  let g (x : ℤ → Y) (p : ℤ × Γ) := f (x p.1) p.2
  have hg : Continuous g := continuous_pi fun p ↦
    (continuous_apply p.2).comp (hf.continuous.comp (continuous_apply p.1))
  have inj : Function.Injective g := by
    intro x y hxy
    funext n
    apply hf.injective
    funext γ
    exact congrFun hxy (n, γ)
  have : CorsonCompactSpace (ℤ → Y) := by
    refine ⟨inferInstance, inferInstance, ℤ × Γ, g, (hg.isClosedEmbedding inj).isEmbedding, ?_⟩
    intro x
    have hc := countable_iUnion fun n : ℤ ↦ (hSupp (x n)).image (Prod.mk n)
    apply hc.mono
    rintro ⟨n, γ⟩ hp
    apply mem_iUnion.2
    exact ⟨n, γ, hp, rfl⟩
  have : FrechetUrysohnSpace (ℤ → Y) := corsonCompact_frechetUrysohn
  exact sequential_countablyTight

variable {κ : Type} [TopologicalSpace κ] [DiscreteTopology κ]

private def slice (c : κ) (a : OnePoint κ) (n : ℤ) : OnePoint κ :=
  if n = 0 then a else if 0 < n then (c : OnePoint κ) else ∞

private theorem embedding_slice (c : κ) : IsClosedEmbedding (slice c) := by
  apply Continuous.isClosedEmbedding
  · apply continuous_pi
    intro n
    by_cases hn : n = 0
    · simp only [slice, hn, ite_true]
      exact continuous_id
    · simpa [slice, hn] using
        (continuous_const (y := if 0 < n then (c : OnePoint κ) else ∞))
  · intro a b hab
    simpa only [slice, ↓reduceIte] using congrFun hab 0

private noncomputable def relabel (a b : κ) : OnePoint κ ≃ₜ OnePoint κ := by
  classical
  let h : κ ≃ₜ κ := ⟨Equiv.swap a b, continuous_of_discreteTopology, continuous_of_discreteTopology⟩
  exact h.onePointCongr

private theorem relabel_apply (a b : κ) : relabel a b (a : OnePoint κ) = (b : OnePoint κ) := by
  classical
  change ((Equiv.swap a b a : κ) : OnePoint κ) = _
  rw [Equiv.swap_apply_left]

private theorem move_infty (c : κ) (a : OnePoint κ) :
    ∃ h : (ℤ → OnePoint κ) ≃ₜ (ℤ → OnePoint κ), h (slice c ∞) = slice c a := by
  cases a using OnePoint.rec with
  | infty => exact ⟨Homeomorph.refl _, rfl⟩
  | coe a =>
    let shift : (ℤ → OnePoint κ) ≃ₜ (ℤ → OnePoint κ) :=
      (Homeomorph.piCongrLeft (Y := fun _ : ℤ ↦ OnePoint κ) (Equiv.addRight 1)).symm
    let perm (n : ℤ) := if n = 0 then relabel c a else Homeomorph.refl (OnePoint κ)
    refine ⟨shift.trans (Homeomorph.piCongrRight perm), ?_⟩
    funext n
    change perm n (slice c ∞ (n + 1)) = slice c (a : OnePoint κ) n
    rcases lt_trichotomy n 0 with hn | rfl | hn
    · have hle : ¬ 0 < n + 1 := by omega
      simp only [hn.ne, ↓reduceIte, slice, hle, ite_self, Homeomorph.refl_apply, id_eq, hn.not_gt,
          perm]
    · simp only [↓reduceIte, slice, zero_add, one_ne_zero, zero_lt_one, relabel_apply, perm]
    · have hpos : 0 < n + 1 := by omega
      simp only [hn.ne', ↓reduceIte, slice, hpos.ne', hpos, Homeomorph.refl_apply, id_eq, hn, perm]

/-- A discrete set of size strictly above the continuum has a one-point compactification
embedded as a closed subspace of a countably tight compactum in a single ambient orbit. -/
public theorem proved :
    RecentProgress3Part1.AlexandroffAboveContinuumClosedHomogeneousAtPointsCountablyTight := by
  let κ := Set ℝ
  let : TopologicalSpace κ := ⊥
  let : DiscreteTopology κ := ⟨rfl⟩
  let c : κ := ∅
  have : EberleinCompactSpace (OnePoint κ) := fort_eberleinCompact
  have : CorsonCompactSpace (OnePoint κ) := eberleinCompact_corsonCompact
  refine ⟨κ, inferInstance, ℤ → OnePoint κ, inferInstance, slice c, inferInstance, ?_,
    inferInstance, inferInstance, tight_power, embedding_slice c, ?_⟩
  · change 𝔠 < #(Set ℝ)
    rw [Cardinal.mk_set, Cardinal.mk_real]
    exact Cardinal.cantor 𝔠
  · intro a b
    obtain ⟨h, ha⟩ := move_infty c a
    obtain ⟨k, hb⟩ := move_infty c b
    exact ⟨h.symm.trans k, by simp [← ha, hb]⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4308

end _Consolidated_008

-- Source: WeakDimension/Covers.lean
section _Consolidated_009

/-!
# Finite selections in sequences of open covers

A selection assigns one open set to each cover member. Sets assigned in the same
row must be disjoint, and the sets in a finite number of rows must cover the space.

On compact Hausdorff spaces the binary tests characterize weak infinite-dimensionality.
To characterize property C one allows the number of members in each row to be any
finite number. In both tests the number of rows used may depend on the whole sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

universe u

variable {X : Type u} [TopologicalSpace X] {ι : ℕ → Type}

/-- Each row is an indexed open cover of the same space. -/
def Covers (U : ∀ n, ι n → Set X) : Prop :=
  ∀ n, (∀ i, IsOpen (U n i)) ∧ ∀ x, ∃ i, x ∈ U n i

/-- Disjoint open selections subordinate to the rows cover the space by a finite stage. -/
def Selects (U : ∀ n, ι n → Set X) : Prop :=
  ∃ (V : ∀ n, ι n → Set X) (N : ℕ),
    (∀ n i, IsOpen (V n i) ∧ V n i ⊆ U n i) ∧
    (∀ n, Pairwise (fun i j ↦ Disjoint (V n i) (V n j))) ∧
    ∀ x, ∃ n < N, ∃ i, x ∈ V n i

/-- The test of all sequences of two-member covers. -/
def BinaryTest (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Bool → Set X, Covers U → Selects U

/-- The test allowing the finite arity of a cover to vary with its index. -/
def FiniteTest (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (m : ℕ → ℕ) (U : ∀ n, Fin (m n) → Set X), Covers U → Selects U

private theorem finite_stage [CompactSpace X] (V : ∀ n, ι n → Set X)
    (ho : ∀ n i, IsOpen (V n i)) (hc : ∀ x, ∃ n i, x ∈ V n i) :
    ∃ N : ℕ, ∀ x, ∃ n < N, ∃ i, x ∈ V n i := by
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun n ↦ ⋃ i, V n i)
    (fun n ↦ isOpen_iUnion (ho n)) (fun x _ ↦ by simpa only [mem_iUnion] using hc x)
  obtain ⟨b, hb⟩ := s.finite_toSet.bddAbove
  refine ⟨b + 1, fun x ↦ ?_⟩
  obtain ⟨n, hn, h⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  exact ⟨n, Nat.lt_succ_of_le (hb hn), mem_iUnion.mp h⟩

/-- A disjoint refinement can be grouped by the cover members it refines. -/
theorem selects_of_propertyC [CompactSpace X] (hc : IsCSpace X)
    {U : ∀ n, ι n → Set X} (hu : Covers U) : Selects U := by
  obtain ⟨W, hw, hcov⟩ := hc (fun n ↦ range (U n)) (fun n ↦ by
    refine ⟨?_, eq_univ_of_forall fun x ↦ ?_⟩
    · rintro _ ⟨i, rfl⟩
      exact (hu n).1 i
    · obtain ⟨i, hi⟩ := (hu n).2 x
      exact mem_sUnion.mpr ⟨_, mem_range_self i, hi⟩)
  have key (n : ℕ) (w : W n) : ∃ i, w.val ⊆ U n i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := ((hw n).1 _ w.property).2
    exact ⟨i, hi⟩
  choose label hl using key
  let V (n : ℕ) (i : ι n) := ⋃ w : W n, ⋃ _ : label n w = i, w.val
  have ho (n : ℕ) (i : ι n) : IsOpen (V n i) :=
    isOpen_iUnion fun w ↦ isOpen_iUnion fun _ ↦ ((hw n).1 _ w.property).1
  have hfull (x : X) : ∃ n i, x ∈ V n i := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ x : x ∈ ⋃ n, ⋃₀ W n)
    obtain ⟨w, hwm, hxw⟩ := mem_sUnion.mp hn
    exact ⟨n, label n ⟨w, hwm⟩, mem_iUnion₂.mpr ⟨⟨w, hwm⟩, rfl, hxw⟩⟩
  obtain ⟨N, hN⟩ := finite_stage V ho hfull
  refine ⟨V, N, fun n i ↦ ⟨ho n i, ?_⟩, ?_, hN⟩
  · intro x hx
    obtain ⟨w, rfl, hwx⟩ := mem_iUnion₂.mp hx
    exact hl n w hwx
  · intro n i j hij
    apply Set.disjoint_left.mpr
    intro x hxi hxj
    obtain ⟨v, rfl, hv⟩ := mem_iUnion₂.mp hxi
    obtain ⟨w, rfl, hw'⟩ := mem_iUnion₂.mp hxj
    exact Set.disjoint_left.mp ((hw n).2 v.property w.property
      (fun he ↦ hij (congrArg (label n) (Subtype.ext he)))) hv hw'

private theorem finite_cover [CompactSpace X] (W : Set (Set X))
    (ho : ∀ w ∈ W, IsOpen w) (hc : ⋃₀ W = univ) :
    ∃ (m : ℕ) (U : Fin m → Set X), (∀ i, U i ∈ W) ∧ ∀ x, ∃ i, x ∈ U i := by
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun w : W ↦ w.val)
    (fun w ↦ ho _ w.property) (by simpa [sUnion_eq_iUnion] using hc.ge)
  refine ⟨s.card, fun i ↦ (s.equivFin.symm i).val.val,
    fun i ↦ (s.equivFin.symm i).val.property, fun x ↦ ?_⟩
  obtain ⟨w, hw, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
  exact ⟨s.equivFin ⟨w, hw⟩, by simpa only [Equiv.symm_apply_apply] using hx⟩

/-- On compact spaces a sequence of finite covers suffices to test property C. -/
theorem propertyC_iff_finiteTest [CompactSpace X] : IsCSpace X ↔ FiniteTest X := by
  refine ⟨fun h _ _ hu ↦ selects_of_propertyC h hu, ?_⟩
  intro h W hw
  choose m U hU hcov using fun n ↦ finite_cover (W n) (hw n).1 (hw n).2
  obtain ⟨V, N, hv, hd, hc⟩ := h m U fun n ↦
    ⟨fun i ↦ (hw n).1 _ (hU n i), hcov n⟩
  refine ⟨fun n ↦ range (V n), fun n ↦ ⟨?_, ?_⟩, eq_univ_of_forall fun x ↦ ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨(hv n i).1, U n i, hU n i, (hv n i).2⟩
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
    exact hd n (fun he ↦ hij (congrArg (V n) he))
  · obtain ⟨n, _, i, hi⟩ := hc x
    exact mem_iUnion.mpr ⟨n, mem_sUnion.mpr ⟨_, mem_range_self i, hi⟩⟩

/-- For binary covers the two disjoint neighborhoods of the opposite complements
supply the two selections in each row. -/
theorem binaryTest_of_weak [CompactSpace X] (hw : IsWeaklyInfiniteDimensional X) :
    BinaryTest X := by
  intro U hu
  obtain ⟨A, B, h, hc⟩ := hw (fun n ↦ (U n true)ᶜ) (fun n ↦ (U n false)ᶜ) (fun n ↦ by
    refine ⟨((hu n).1 true).isClosed_compl, ((hu n).1 false).isClosed_compl,
      Set.disjoint_left.mpr fun x ha hb ↦ ?_⟩
    obtain ⟨b, hxb⟩ := (hu n).2 x
    cases b
    · exact hb hxb
    · exact ha hxb)
  let V (n : ℕ) (b : Bool) := if b then B n else A n
  have ho (n : ℕ) (b : Bool) : IsOpen (V n b) ∧ V n b ⊆ U n b := by
    obtain ⟨ha, hb, hd, hta, hfb⟩ := h n
    cases b
    · exact ⟨ha, disjoint_compl_right_iff_subset.mp (hd.mono_right hfb)⟩
    · exact ⟨hb, disjoint_compl_right_iff_subset.mp (hd.symm.mono_right hta)⟩
  have hfull (x : X) : ∃ n b, x ∈ V n b := by
    by_contra! hn
    apply Set.eq_empty_iff_forall_notMem.mp hc x
    exact mem_iInter.mpr fun n hx ↦ hx.elim (hn n false) (hn n true)
  obtain ⟨N, hN⟩ := finite_stage V (fun n i ↦ (ho n i).1) hfull
  refine ⟨V, N, ho, ?_, hN⟩
  intro n i j hij
  cases i <;> cases j
  · exact (hij rfl).elim
  · exact (h n).2.2.1
  · exact (h n).2.2.1.symm
  · exact (hij rfl).elim

/-- Shrink the selected open sets to a closed cover. In each row adjoin the original
closed pair to the two shrunk sets, then separate by normality. -/
theorem weak_of_binaryTest [NormalSpace X] (h : BinaryTest X) :
    IsWeaklyInfiniteDimensional X := by
  intro A B hab
  let U (n : ℕ) (b : Bool) := if b then (A n)ᶜ else (B n)ᶜ
  have hu : Covers U := by
    intro n
    obtain ⟨ha, hb, hd⟩ := hab n
    constructor
    · rintro (_ | _)
      · exact hb.isOpen_compl
      · exact ha.isOpen_compl
    · intro x
      by_cases hx : x ∈ A n
      · exact ⟨false, Set.disjoint_left.mp hd hx⟩
      · exact ⟨true, hx⟩
  obtain ⟨V, N, hv, hd, hc⟩ := h U hu
  let W (p : Fin N × Bool) := V p.1 p.2
  have hfull : ⋃ p, W p = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, hn, b, hb⟩ := hc x
    exact mem_iUnion.mpr ⟨(⟨n, hn⟩, b), hb⟩
  obtain ⟨C, hcU, hcl, hsub⟩ := exists_iUnion_eq_closed_subset (u := W)
    (fun p ↦ (hv p.1 p.2).1) (fun _ ↦ toFinite _) hfull
  have sep (n : ℕ) : ∃ S T : Set X,
      (IsOpen S ∧ IsOpen T ∧ Disjoint S T ∧ A n ⊆ S ∧ B n ⊆ T) ∧
      ∀ h : n < N, ∀ b, C (⟨n, h⟩, b) ⊆ S ∪ T := by
    obtain ⟨ha, hb, hd'⟩ := hab n
    by_cases hn : n < N
    · let i : Fin N := ⟨n, hn⟩
      have hdis : Disjoint (A n ∪ C (i, false)) (B n ∪ C (i, true)) := by
        rw [Set.disjoint_union_left, Set.disjoint_union_right, Set.disjoint_union_right]
        refine ⟨⟨hd', ?_⟩, ?_, ?_⟩
        · exact Set.disjoint_left.mpr fun _ hx hy ↦ (hv n true).2 (hsub (i, true) hy) hx
        · exact Set.disjoint_left.mpr fun _ hx hy ↦ (hv n false).2 (hsub (i, false) hx) hy
        · exact (hd n (show false ≠ true by decide)).mono (hsub _) (hsub _)
      obtain ⟨S, T, hs, ht, has, hbt, hst⟩ :=
        normal_separation (ha.union (hcl _)) (hb.union (hcl _)) hdis
      refine ⟨S, T, ⟨hs, ht, hst, subset_union_left.trans has, subset_union_left.trans hbt⟩, ?_⟩
      rintro _ (_ | _) x hx
      · exact Or.inl (has (Or.inr hx))
      · exact Or.inr (hbt (Or.inr hx))
    · obtain ⟨S, T, hs, ht, has, hbt, hst⟩ := normal_separation ha hb hd'
      exact ⟨S, T, ⟨hs, ht, hst, has, hbt⟩, fun h ↦ (hn h).elim⟩
  choose S T hst hcover using sep
  refine ⟨S, T, hst, Set.eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  obtain ⟨⟨i, b⟩, hb⟩ := mem_iUnion.mp (hcU.symm ▸ mem_univ x : x ∈ ⋃ p, C p)
  exact mem_iInter.mp hx i (hcover i i.isLt b hb)

/-- Weak infinite-dimensionality is the binary version of the finite-cover test. -/
theorem weak_iff_binaryTest [CompactSpace X] [NormalSpace X] :
    IsWeaklyInfiniteDimensional X ↔ BinaryTest X :=
  ⟨binaryTest_of_weak, weak_of_binaryTest⟩

/-- Property C implies weak infinite-dimensionality for compact normal spaces. -/
theorem weak_of_propertyC [CompactSpace X] [NormalSpace X] (h : IsCSpace X) :
    IsWeaklyInfiniteDimensional X :=
  weak_of_binaryTest fun _ hu ↦ selects_of_propertyC h hu

end TopologyByExample.OpenProblems.CoverTests

end
end _Consolidated_009

-- Source: LocallyMinimal/DirectSum.lean
section _Consolidated_010

/-!
# Locally minimal topologies on `⨁_{n : ℕ} ℤ/pℤ`

`IsCountableCyclicDirectSum m G` (the catalogue's rendering of "`G` is isomorphic to
`⨁_{n : ℕ} ℤ/mℤ`") forces `G` to be countable with `g ^ m = 1` for all `g`
(`countable_of_isCountableCyclicDirectSum`, `pow_eq_one_of_isCountableCyclicDirectSum`).
Combined with `discreteTopology_of_isLocallyMinimalGroup`, this shows that for every prime `p`
the group `⨁_{n : ℕ} ℤ/pℤ` admits no non-discrete locally minimal group topology
(`not_exists_nondiscrete`, and `forall_prime_not_exists_nondiscrete` in the catalogue's divisor
formulation of primality). This is the prime-exponent case of Theorem 1 of D. Peng
(arXiv:1912.12764, preprint); the proof is the agents' own (see
`TopologyByExample.OpenProblems.Solutions.LocallyMinimal.Bounded`). Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.LocallyMinimal

open Set Function TopologyByExample.OpenProblems RecentProgress3Part1

/-- In `IsCountableCyclicDirectSum m G`, every element has `g ^ m = 1`. -/
theorem pow_eq_one_of_isCountableCyclicDirectSum {m : ℕ} {G : Type} [CommGroup G]
    (h : IsCountableCyclicDirectSum m G) (g : G) : g ^ m = 1 := by
  obtain ⟨φ, hφ, hrange⟩ := h
  have hg : φ g ∈ range φ := mem_range_self g
  rw [hrange] at hg
  apply hφ
  rw [map_pow, map_one]
  funext i
  exact hg.1 i

/-- The `m`-th roots of unity in the circle form a finite set (`0 < m`). -/
theorem finite_rootsOfUnity_circle {m : ℕ} (hm : 0 < m) :
    {z : Circle | z ^ m = 1}.Finite := by
  refine ((Polynomial.nthRootsFinset m (1 : ℂ)).finite_toSet.preimage
    Circle.coe_injective.injOn).subset ?_
  intro z hz
  simp only [mem_preimage, Finset.mem_coe, Polynomial.mem_nthRootsFinset hm]
  exact (congrArg ((↑) : Circle → ℂ) (show z ^ m = 1 from hz)).trans Circle.coe_one

/-- In `IsCountableCyclicDirectSum m G` with `0 < m`, the group `G` is countable. -/
theorem countable_of_isCountableCyclicDirectSum {m : ℕ} (hm : 0 < m) {G : Type} [CommGroup G]
    (h : IsCountableCyclicDirectSum m G) : Countable G := by
  obtain ⟨φ, hφ, hrange⟩ := h
  set R := {z : Circle | z ^ m = 1}
  have : Finite R := (finite_rootsOfUnity_circle hm).to_subtype
  let F : (Σ n : ℕ, Fin n → R) → (ℕ → Circle) :=
    fun x i => if h : i < x.1 then (x.2 ⟨i, h⟩ : Circle) else 1
  have hsub : range φ ⊆ range F := by
    rw [hrange]
    rintro f ⟨hpow, hfin⟩
    obtain ⟨N, hN⟩ := hfin.bddAbove
    refine ⟨⟨N + 1, fun i => ⟨f i, hpow i⟩⟩, ?_⟩
    funext i
    by_cases hi : i < N + 1
    · simp only [hi, ↓reduceDIte, F]
    · simp only [F, hi, dite_false]
      by_contra hne
      exact hi (Nat.lt_succ_of_le (hN (Ne.symm hne)))
  have hc : (φ ⁻¹' range φ).Countable := ((countable_range F).mono hsub).preimage hφ
  rw [preimage_range] at hc
  exact countable_univ_iff.mp hc

/-- For every prime `p`, the group `⨁_{n : ℕ} ℤ/pℤ` admits no non-discrete locally minimal
group topology. -/
theorem not_exists_nondiscrete {p : ℕ} (hp : p.Prime) :
    ¬ ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
      IsCountableCyclicDirectSum p G ∧ IsLocallyMinimalGroup G ∧ ¬ DiscreteTopology G := by
  rintro ⟨G, _, _, hG, hlm, hnd⟩
  have := countable_of_isCountableCyclicDirectSum hp.pos hG
  exact hnd (discreteTopology_of_isLocallyMinimalGroup hp
    (pow_eq_one_of_isCountableCyclicDirectSum hG) hlm)

/-- No prime `p` (in the catalogue's divisor formulation) admits a non-discrete locally minimal
group topology on `⨁_{n : ℕ} ℤ/pℤ`. -/
theorem forall_prime_not_exists_nondiscrete (p : ℕ) (h2 : 2 ≤ p)
    (hd : ∀ d : ℕ, d ∣ p → d = 1 ∨ d = p) :
    ¬ ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
      IsCountableCyclicDirectSum p G ∧ IsLocallyMinimalGroup G ∧ ¬ DiscreteTopology G :=
  not_exists_nondiscrete (Nat.prime_def.2 ⟨h2, hd⟩)

end TopologyByExample.OpenProblems.Solutions.LocallyMinimal

end
end _Consolidated_010

-- Source: TbeOp0322/LengthBasic.lean
section _Consolidated_011

/-!
# The length of a product with prescribed letter costs

Take the infimum of the costs of all words representing a given element.
This is subadditive by concatenation and symmetric when the costs are symmetric.
We impose no uniform lower bound or regularity assumption on the costs.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped Pointwise

variable {G : Type} [Group G]

/-- All attainable costs of a word representing one element. -/
def wordCosts (c : G → ℝ) (x : G) : Set ℝ :=
  {r | ∃ l : List G, l.prod = x ∧ (l.map c).sum = r}

/-- The infimal total cost of a word representing the given group element. -/
noncomputable def wordNorm (c : G → ℝ) (x : G) : ℝ := sInf (wordCosts c x)

variable {c : G → ℝ}

private theorem costs_nonempty (c : G → ℝ) (x : G) : (wordCosts c x).Nonempty :=
  ⟨_, [x], by simp only [List.prod_cons, List.prod_nil, mul_one], rfl⟩

/-- Lower bounds for word length can be checked on each word. -/
theorem le_wordNorm {x : G} {r : ℝ}
    (h : ∀ l : List G, l.prod = x → r ≤ (l.map c).sum) : r ≤ wordNorm c x := by
  apply le_csInf (costs_nonempty c x)
  rintro _ ⟨l, he, rfl⟩
  exact h l he

variable (h : ∀ x, 0 ≤ c x)

include h

private theorem costs_nonneg (x : G) : 0 ∈ lowerBounds (wordCosts c x) := by
  rintro _ ⟨l, _, rfl⟩
  apply List.sum_nonneg
  intro t ht
  obtain ⟨y, _, rfl⟩ := List.mem_map.mp ht
  exact h y

/-- Word length is nonnegative for nonnegative costs. -/
theorem wordNorm_nonneg (x : G) : 0 ≤ wordNorm c x :=
  le_csInf (costs_nonempty c x) (fun _ ha ↦ costs_nonneg h x ha)

/-- Length does not exceed the cost of a representative word. -/
theorem wordNorm_le_list (l : List G) : wordNorm c l.prod ≤ (l.map c).sum :=
  csInf_le (show BddBelow (wordCosts c l.prod) from ⟨0, costs_nonneg h _⟩) ⟨l, rfl, rfl⟩

/-- Length does not exceed the cost of a single letter. -/
theorem wordNorm_le (x : G) : wordNorm c x ≤ c x := by
  simpa only [List.prod_cons, List.prod_nil, mul_one, List.map_cons, List.map_nil, List.sum_cons,
      List.sum_nil, add_zero] using wordNorm_le_list h [x]

/-- The empty word has zero cost. -/
theorem wordNorm_one : wordNorm c 1 = 0 :=
  le_antisymm (by simpa using wordNorm_le_list h []) (wordNorm_nonneg h 1)

/-- Invert the letters of a word and reverse their order. -/
theorem wordNorm_inv (hs : ∀ x, c x⁻¹ = c x) (x : G) :
    wordNorm c x⁻¹ = wordNorm c x := by
  have hi (y : G) : wordNorm c y⁻¹ ≤ wordNorm c y := by
    apply le_wordNorm
    rintro l rfl
    rw [List.prod_inv_reverse]
    apply (wordNorm_le_list h _).trans
    simp only [List.map_reverse, List.map_map, comp_def, hs, List.sum_reverse, Std.le_refl]
  exact le_antisymm (hi x) (by simpa only [inv_inv] using hi x⁻¹)

/-- Concatenation gives subadditivity. -/
theorem wordNorm_mul (x y : G) : wordNorm c (x * y) ≤ wordNorm c x + wordNorm c y := by
  rw [← sub_le_iff_le_add]
  apply le_wordNorm
  rintro l rfl
  rw [sub_le_iff_le_add, add_comm, ← sub_le_iff_le_add]
  apply le_wordNorm
  rintro k rfl
  rw [sub_le_iff_le_add, add_comm, ← List.prod_append]
  simpa only [List.prod_append, List.map_append, List.sum_append] using wordNorm_le_list h (l ++ k)

omit h in
/-- Any strict upper bound can be attained by a representative word. -/
theorem exists_list_of_wordNorm_lt {x : G} {r : ℝ} (he : wordNorm c x < r) :
    ∃ l : List G, l.prod = x ∧ (l.map c).sum < r := by
  obtain ⟨_, ⟨l, hl, rfl⟩, hlt⟩ := exists_lt_of_csInf_lt (costs_nonempty c x) he
  exact ⟨l, hl, hlt⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_011

-- Source: TbeOp0322/Tangent/Dual.lean
section _Consolidated_012

/-!
# Bounded additive functionals on infinitesimal paths

Along a filter at the identity, use the length of the index as unit of length. A path
has length at most a fixed multiple of this unit, eventually. Keep the bound as part of
the data. This lets us work in a sup norm space without constructing a quotient by
paths of vanishing relative length. Additivity forces the value of a functional to be
independent of the choice of bound, and the norm automatically controls every valid bound.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322.Tangent

open Filter Set Topology
open scoped ENNReal

noncomputable section

variable {G : Type} [Group G] [TopologicalSpace G] (L : EscapeLength G) (u : Filter G)

/-- A path and a positive bound on its length relative to the length of its argument. -/
structure Path where
  /-- Path values. -/
  val : G → G
  /-- An upper bound on the relative length. -/
  radius : ℝ
  /-- The bound is strictly positive. -/
  pos : 0 < radius
  /-- The bound holds eventually along the given filter. -/
  bound : ∀ᶠ i in u, L (val i) ≤ radius * L i

/-- Bounded coordinates, normalized by the radius. -/
abbrev Coordinates := ↥(lp (fun _ : Path L u => ℂ) ∞)

variable {L u}

/-- Evaluate a coordinate after restoring its scale. -/
def read (p : Path L u) : Coordinates L u →L[ℂ] ℂ :=
  (p.radius : ℂ) • lp.evalCLM ℂ (fun _ : Path L u => ℂ) ∞ p

theorem read_apply (p : Path L u) (F : Coordinates L u) :
    read p F = (p.radius : ℂ) * F p := rfl

theorem norm_read (p : Path L u) (F : Coordinates L u) :
    ‖read p F‖ = p.radius * ‖F p‖ := by
  rw [read_apply, norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos p.pos]

variable (L u)

/-- The relations on coordinates express additivity on germs of paths. -/
def dual : Submodule ℂ (Coordinates L u) where
  carrier := { F | ∀ p q r : Path L u, (∀ᶠ i in u, r.val i = p.val i * q.val i) →
    read r F = read p F + read q F }
  zero_mem' := by simp only [mem_ofPred_eq, map_zero, add_zero, implies_true]
  add_mem' := by
    intro F F' h k p q r e
    rw [map_add, h p q r e, k p q r e, map_add, map_add, add_add_add_comm]
  smul_mem' := by
    intro c F h p q r e
    rw [map_smul, h p q r e, map_smul, map_smul, smul_add]

instance : CompleteSpace (dual L u) := by
  have hc : IsClosed (dual L u : Set (Coordinates L u)) := by
    change IsClosed { F : Coordinates L u | ∀ p q r : Path L u,
      (∀ᶠ i in u, r.val i = p.val i * q.val i) → read r F = read p F + read q F }
    simp only [ofPred_forall]
    exact isClosed_iInter fun p => isClosed_iInter fun q => isClosed_iInter fun r =>
      isClosed_iInter fun _ => isClosed_eq (read r).continuous
        ((read p).continuous.add (read q).continuous)
  exact hc.isComplete.completeSpace_coe

variable {L u}

/-- Value of an additive functional on a path. -/
def value (F : dual L u) (p : Path L u) : ℂ := read p F.val

theorem value_mul (F : dual L u) (p q r : Path L u)
    (e : ∀ᶠ i in u, r.val i = p.val i * q.val i) :
    value F r = value F p + value F q := F.property p q r e

theorem value_congr (F : dual L u) {p q : Path L u} (e : p.val =ᶠ[u] q.val) :
    value F p = value F q := by
  let o : Path L u := ⟨fun _ => 1, 1, one_pos, Eventually.of_forall fun i => by
    simpa only [L.one, one_mul] using L.nonneg i⟩
  have h := value_mul F o o o (Eventually.of_forall fun i => (one_mul _).symm)
  have ho : value F o = 0 := by simpa only [add_eq_left] using h.symm
  rw [value_mul F q o p (e.mono fun i hi => hi.trans (mul_one _).symm), ho, add_zero]

theorem value_bound (F : dual L u) (p : Path L u) : ‖value F p‖ ≤ p.radius * ‖F‖ := by
  rw [value, norm_read]
  exact mul_le_mul_of_nonneg_left (lp.norm_apply_le_norm ENNReal.top_ne_zero F.val p) p.pos.le

theorem dual_norm_le {F : dual L u} {C : ℝ} (hC : 0 ≤ C)
    (h : ∀ p, ‖value F p‖ ≤ p.radius * C) : ‖F‖ ≤ C := by
  refine lp.norm_le_of_forall_le (f := F.val) hC fun p => ?_
  apply le_of_mul_le_mul_left _ p.pos
  rw [← norm_read]
  exact h p

@[ext]
theorem dual_ext {F F' : dual L u} (h : ∀ p, value F p = value F' p) : F = F' := by
  apply Subtype.ext
  ext p
  exact mul_left_cancel₀ (show (p.radius : ℂ) ≠ 0 by exact_mod_cast p.pos.ne') (h p)

theorem value_add (F F' : dual L u) (p : Path L u) :
    value (F + F') p = value F p + value F' p := map_add (read p) F.val F'.val

theorem value_sub (F F' : dual L u) (p : Path L u) :
    value (F - F') p = value F p - value F' p := map_sub (read p) F.val F'.val

theorem value_smul (c : ℂ) (F : dual L u) (p : Path L u) :
    value (c • F) p = c • value F p := map_smul (read p) c F.val

/-- A linearly bounded additive function determines an element of the dual. -/
theorem exists_value (f : Path L u → ℂ) (C : ℝ)
    (hf : ∀ p, ‖f p‖ ≤ p.radius * C)
    (ha : ∀ p q r : Path L u, (∀ᶠ i in u, r.val i = p.val i * q.val i) →
      f r = f p + f q) :
    ∃ F : dual L u, ∀ p, value F p = f p := by
  let F : Coordinates L u := ⟨fun p => f p / p.radius, memℓp_infty_iff.mpr (by
    refine ⟨C, ?_⟩
    rintro _ ⟨p, rfl⟩
    dsimp only
    rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos p.pos, div_le_iff₀ p.pos,
      mul_comm]
    exact hf p)⟩
  have e (p : Path L u) : read p F = f p :=
    mul_div_cancel₀ _ (show (p.radius : ℂ) ≠ 0 by exact_mod_cast p.pos.ne')
  refine ⟨⟨F, ?_⟩, e⟩
  intro p q r he
  rw [e, e, e, ha p q r he]

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0322.Tangent

end
end _Consolidated_012

-- Source: TbeOp0322/Trapping/Basic.lean
section _Consolidated_013

/-!
# Finite trapping for unions of small subgroups

The word estimate in the first step of subgroup trapping follows from the
weighted estimate by charging a constant small cost on the union of the
subgroups. This follows Tao, *Hilbert's Fifth Problem and Related Topics*,
§1.5, especially Proposition 1.5.14.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Function Filter
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

namespace Trapping

variable {G : Type} [Group G]

/-- Union of all subgroups contained in a given set. -/
def pieces (V : Set G) : Set G := {x | ∃ K : Subgroup G, (K : Set G) ⊆ V ∧ x ∈ K}

/-- The trivial subgroup contributes the identity. -/
theorem one_mem_pieces {V : Set G} (h : (1 : G) ∈ V) : 1 ∈ pieces V := by
  refine ⟨⊥, ?_, (⊥ : Subgroup G).one_mem⟩
  simpa only [Subgroup.coe_bot, singleton_subset_iff] using h

/-- Inversion preserves the union of the subgroups inside the chosen set. -/
theorem inv_mem_pieces {V : Set G} {x : G} : x⁻¹ ∈ pieces V ↔ x ∈ pieces V := by
  constructor
  · rintro ⟨K, hk, hx⟩
    exact ⟨K, hk, K.inv_mem_iff.mp hx⟩
  · rintro ⟨K, hk, hx⟩
    exact ⟨K, hk, K.inv_mem hx⟩

/-- The inverse word has the same length. -/
theorem inv_mem_words {V : Set G} {n : ℕ} {x : G} (hx : x ∈ pieces V ^ n) :
    x⁻¹ ∈ pieces V ^ n := by
  induction n generalizing x with
  | zero => simpa only [pow_zero, Set.mem_one, inv_eq_one] using hx
  | succ n ih =>
    rw [pow_succ] at hx
    obtain ⟨a, ha, b, hb, rfl⟩ := mem_mul.mp hx
    rw [mul_inv_rev, pow_succ']
    exact mul_mem_mul (inv_mem_pieces.mpr hb) (ih ha)

/-- Words of arbitrary finite length in the small subgroups. -/
def words (V : Set G) : Subgroup G where
  carrier := {x | ∃ n : ℕ, x ∈ pieces V ^ n}
  one_mem' := ⟨0, by simp only [pow_zero, Set.mem_one]⟩
  mul_mem' := by
    rintro x y ⟨m, hx⟩ ⟨n, hy⟩
    exact ⟨m + n, by rw [pow_add]; exact mul_mem_mul hx hy⟩
  inv_mem' := by
    rintro x ⟨n, hx⟩
    exact ⟨n, inv_mem_words hx⟩

/-- Each element of a small subgroup gives a word of length one. -/
theorem pieces_subset_words (V : Set G) : pieces V ⊆ (words V : Set G) :=
  fun _ hx => ⟨1, by simpa only [pow_one] using hx⟩

private theorem prod_mem_power {S : Set G} {l : List G} (hl : ∀ x ∈ l, x ∈ S) :
    l.prod ∈ S ^ l.length := by
  induction l with
  | nil => simp only [List.length_nil, pow_zero, List.prod_nil, Set.mem_one]
  | cons x l ih =>
    rw [List.length_cons, List.prod_cons, pow_succ']
    exact mul_mem_mul (hl x (by simp)) (ih (fun y hy => hl y (List.mem_cons_of_mem _ hy)))

private theorem list_of_power {S : Set G} {n : ℕ} {x : G} (hx : x ∈ S ^ n) :
    ∃ l : List G, l.length = n ∧ (∀ y ∈ l, y ∈ S) ∧ l.prod = x := by
  induction n generalizing x with
  | zero =>
    simp only [pow_zero, Set.mem_one] at hx
    exact ⟨[], rfl, by simp only [List.not_mem_nil, IsEmpty.forall_iff, implies_true], hx.symm⟩
  | succ n ih =>
    rw [pow_succ'] at hx
    obtain ⟨a, ha, b, hb, rfl⟩ := mem_mul.mp hx
    obtain ⟨l, hl, hm, rfl⟩ := ih hb
    exact ⟨a :: l, by simp [hl], by simpa using And.intro ha hm, rfl⟩

omit [Group G] in
private theorem cost_sum {S : Set G} {l : List G} (hl : ∀ y ∈ l, y ∈ S)
    {c : G → ℝ} {a : ℝ} (hc : ∀ y ∈ S, c y = a) :
    (l.map c).sum = l.length * a := by
  rw [List.map_congr_left (g := fun _ => a) (fun y hy => hc y (hl y hy)),
    List.map_const', List.sum_replicate, nsmul_eq_mul]

variable [TopologicalSpace G]

/-- An initial bound up to length n−1 gives a bound up to any fixed multiple
of n, after reducing the neighbourhood used to choose the subgroups. -/
theorem finite_trapping (hw : Weighted G) {U : Set G} (hc : IsCompact U)
    (hu : U ∈ 𝓝 (1 : G)) (hs : U⁻¹ = U) {m : ℕ} (hm : 0 < m) :
    ∃ W ∈ 𝓝 (1 : G), ∀ V ⊆ W, ∀ n : ℕ, 0 < n →
      (∀ j < n, pieces V ^ j ⊆ U) → pieces V ^ (m * n) ⊆ U ^ 5 := by
  classical
  obtain ⟨k, W, hk, hW, h⟩ := hw U hc hu hs m hm
  refine ⟨W, hW, ?_⟩
  intro V hv n hn hsmall
  let c (x : G) : ℝ := if x ∈ pieces V then (n : ℝ)⁻¹ else k + 1
  have hp (x : G) : 0 < c x := by unfold c; split <;> positivity
  have he (x : G) (hx : x ∈ pieces V) : c x = (n : ℝ)⁻¹ := by simp only [hx, ↓reduceIte, c]
  have hsym (x : G) : c x⁻¹ = c x := by simp only [c, inv_mem_pieces]
  have hshort (l : List G) (hl : (l.map c).sum < 1) : l.prod ∈ U := by
    have hmem (x : G) (hx : x ∈ l) : x ∈ pieces V := by
      by_contra h'
      have hn' : ∀ y ∈ l.map c, 0 ≤ y := by
        intro y hy
        obtain ⟨z, _, rfl⟩ := List.mem_map.mp hy
        exact (hp z).le
      have ht := lt_of_le_of_lt (List.single_le_sum hn' _ (List.mem_map_of_mem hx)) hl
      rw [show c x = k + 1 by simp only [h', ↓reduceIte, c]] at ht
      linarith
    rw [cost_sum hmem he, ← div_eq_mul_inv, div_lt_one (by positivity)] at hl
    exact hsmall l.length (by exact_mod_cast hl) (prod_mem_power hmem)
  have hpow (x : G) (j : ℕ) (hj : j * c x ≤ k) : x ^ j ∈ W := by
    by_cases h' : x ∈ pieces V
    · obtain ⟨K, hK, hx⟩ := h'
      exact hv (hK (K.pow_mem hx j))
    · by_cases hj' : j = 0
      · rw [hj', pow_zero]
        exact mem_of_mem_nhds hW
      have h₁ : (1 : ℝ) ≤ j := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr hj'
      rw [show c x = k + 1 by simp only [h', ↓reduceIte, c]] at hj
      nlinarith
  intro x hx
  obtain ⟨l, hl, hl', rfl⟩ := list_of_power hx
  apply h c hp hsym hshort hpow
  rw [cost_sum hl' he, hl, Nat.cast_mul, mul_assoc, mul_inv_cancel₀ (by positivity), mul_one]

omit [TopologicalSpace G] in
/-- The first length of a word leaving U, with zero as the default. -/
noncomputable def firstExit (U V : Set G) : ℕ :=
  sInf {n : ℕ | ¬ pieces V ^ n ⊆ U}

omit [TopologicalSpace G] in
/-- If some word leaves the set, a word of the first exit length does so. -/
theorem exit_spec {U V : Set G} (h : ¬ (words V : Set G) ⊆ U) :
    ¬ pieces V ^ firstExit U V ⊆ U := by
  obtain ⟨x, ⟨n, hx⟩, hx'⟩ := not_subset.mp h
  exact Nat.sInf_mem (s := {n : ℕ | ¬ pieces V ^ n ⊆ U})
    ⟨n, fun h' => hx' (h' hx)⟩

omit [TopologicalSpace G] in
/-- An escaping word has positive length when the identity lies inside. -/
theorem exit_pos {U V : Set G} (hu : 1 ∈ U) (h : ¬ (words V : Set G) ⊆ U) :
    0 < firstExit U V := by
  apply Nat.pos_of_ne_zero
  intro he
  have h' := exit_spec h
  rw [he, pow_zero] at h'
  exact h' (by simpa only [one_subset] using hu)

omit [TopologicalSpace G] in
/-- Enlarging the target cannot shorten the first exit time when exit is possible. -/
theorem exit_mono {L U V : Set G} (hle : L ⊆ U) (h : ¬ (words V : Set G) ⊆ U) :
    firstExit L V ≤ firstExit U V :=
  Nat.sInf_le (s := {n : ℕ | ¬ pieces V ^ n ⊆ L}) (fun h' => exit_spec h (h'.trans hle))

omit [TopologicalSpace G] in
/-- Every shorter word stays inside. -/
theorem before_exit (U V : Set G) (j : ℕ) (hj : j < firstExit U V) : pieces V ^ j ⊆ U :=
  not_not.mp (Nat.notMem_of_lt_sInf (s := {n : ℕ | ¬ pieces V ^ n ⊆ U}) hj)

/-- An ultrafilter of identity neighbourhoods tending to the identity filter. -/
theorem exists_shrinking_ultrafilter (G : Type) [Group G] [TopologicalSpace G] :
    ∃ f : Ultrafilter (Set G), (∀ᶠ V in f, V ∈ 𝓝 (1 : G)) ∧
      ∀ U ∈ 𝓝 (1 : G), ∀ᶠ V in f, V ⊆ U := by
  let l := (𝓝 (1 : G)).smallSets ⊓ 𝓟 {V | V ∈ 𝓝 (1 : G)}
  have : l.NeBot := frequently_iff_neBot.mp
    (frequently_smallSets.mpr (fun U hu => ⟨U, Subset.rfl, hu⟩))
  refine ⟨Ultrafilter.of l, ?_, ?_⟩
  · exact Eventually.filter_mono (Ultrafilter.of_le l)
      (eventually_inf_principal.mpr (Eventually.of_forall fun _ h => h))
  · intro U hu
    exact Eventually.filter_mono ((Ultrafilter.of_le l).trans inf_le_left)
      (eventually_smallSets.mpr ⟨U, hu, fun _ h => h⟩)

end Trapping

end TopologyByExample.OpenProblems.Solutions.TbeOp0322

end
end _Consolidated_013

-- Source: TbeOp1090/CountablyTight.lean
section _Consolidated_015

/-!
# Countably tight compact spaces with a `ℙ`-diagonal are metrizable

Cascales, Orihuela and Tkachuk proved in ZFC that a countably tight compact Hausdorff space whose
off-diagonal is covered by a monotone family of compact sets indexed by `ℕ → ℕ` is metrizable.
We follow the proof given by Dow and Guerrero Sánchez: for a finite sequence `t` let `K t` be the
union of the sets `A f` with `f` extending `t`, and for `h : ℕ → ℕ` let `C h` be the intersection
of the sets `K (h ↾ n)`. Countable tightness of `X × X` shows that the closure of `C h` misses the
diagonal, and a fusion argument then shows that some `K (h ↾ n)` has closure missing the diagonal.
The closures of the countably many sets `K t` that miss the diagonal therefore exhibit the
diagonal as a `G_δ` set, and Šneider's theorem applies.

## Main results

* `exists_forall_of_fusion`: a fusion lemma for sequences of functions `ℕ → ℕ`.
* `isGδ_diagonal_of_hasPDiagonal`: a countably tight compact Hausdorff space with a
  `ℙ`-diagonal has a `G_δ` diagonal.
* `metrizableSpace_of_hasPDiagonal_of_countablyTight`: such a space is metrizable.

## References

* B. Cascales, J. Orihuela and V. V. Tkachuk, *Domination by second countable spaces and
  Lindelöf Σ-property*, Topology Appl. 158 (2011) 204–214.
* A. Dow and D. Guerrero Sánchez, *Domination conditions under which a compact space is
  metrisable*, Bull. Aust. Math. Soc. 91 (2015) 502–507, Proposition 2.3.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

/-! ## A fusion lemma -/

/-- **Fusion.** Let `Q n` be upward closed properties of functions `ℕ → ℕ`. If every `g ≥ h` can
be enlarged, without changing its values at `i ≤ n`, to a function satisfying `Q n`, then a single
`g ≥ h` satisfies every `Q n`. -/
theorem exists_forall_of_fusion (h : ℕ → ℕ) (Q : ℕ → (ℕ → ℕ) → Prop)
    (hQ : ∀ n f f', Q n f → f ≤ f' → Q n f')
    (hstep : ∀ n g, h ≤ g → ∃ f, g ≤ f ∧ (∀ i ≤ n, f i = g i) ∧ Q n f) :
    ∃ g, h ≤ g ∧ ∀ n, Q n g := by
  classical
  let next : ℕ → (ℕ → ℕ) → (ℕ → ℕ) := fun n g ↦
    if hg : h ≤ g then (hstep n g hg).choose else g
  let H : ℕ → ℕ → ℕ := fun n ↦ Nat.rec h (fun n g ↦ next n g) n
  have hHsucc : ∀ n, H (n + 1) = next n (H n) := fun _ ↦ rfl
  have hHge : ∀ n, h ≤ H n := by
    intro n
    induction n with
    | zero => exact le_rfl
    | succ n ih =>
      rw [hHsucc]
      simp only [next, dite_eq_left_of_eq_true (eq_true ih)]
      exact ih.trans (hstep n _ ih).choose_spec.1
  have hHspec : ∀ n, H n ≤ H (n + 1) ∧ (∀ i ≤ n, H (n + 1) i = H n i) ∧ Q n (H (n + 1)) := by
    intro n
    rw [hHsucc]
    simp only [next, dite_eq_left_of_eq_true (eq_true (hHge n))]
    exact (hstep n _ (hHge n)).choose_spec
  have hHmono : Monotone H := monotone_nat_of_le_succ fun n ↦ (hHspec n).1
  have hHstab : ∀ i m, i ≤ m → H m i = H i i := by
    intro i m him
    induction m, him using Nat.le_induction with
    | base => rfl
    | succ m hm ih => exact ((hHspec m).2.1 i hm).trans ih
  let g : ℕ → ℕ := fun i ↦ H i i
  have hHg : ∀ m, H m ≤ g := by
    intro m i
    rcases le_total m i with hmi | hmi
    · exact hHmono hmi i
    · exact (hHstab i m hmi).le
  exact ⟨g, (hHge 0).trans (hHg 0), fun n ↦ hQ n _ _ (hHspec n).2.2 (hHg (n + 1))⟩

/-! ## The sets `K t` and `C h` -/

section Sets

variable {X : Type*}

/-- The first `n` values of `h`, as a list. -/
def pre (h : ℕ → ℕ) (n : ℕ) : List ℕ := List.ofFn fun i : Fin n ↦ h i

theorem extends_pre_iff {f h : ℕ → ℕ} {n : ℕ} : Extends f (pre h n) ↔ ∀ i < n, f i = h i := by
  simp only [Extends, pre, List.length_ofFn, List.getElem_ofFn]

theorem extends_pre_self (h : ℕ → ℕ) (n : ℕ) : Extends h (pre h n) :=
  extends_pre_iff.2 fun _ _ ↦ rfl

/-- The union of the sets `A f` over the functions `f` extending the finite sequence `t`. -/
def bigK (A : (ℕ → ℕ) → Set (X × X)) (t : List ℕ) : Set (X × X) :=
  ⋃ f, ⋃ (_ : Extends f t), A f

/-- The intersection of the sets `bigK A (pre h n)`. -/
def bigC (A : (ℕ → ℕ) → Set (X × X)) (h : ℕ → ℕ) : Set (X × X) :=
  ⋂ n, bigK A (pre h n)

theorem subset_bigK {A : (ℕ → ℕ) → Set (X × X)} {f : ℕ → ℕ} {t : List ℕ} (hf : Extends f t) :
    A f ⊆ bigK A t :=
  fun _ hp ↦ mem_iUnion₂.2 ⟨f, hf, hp⟩

theorem subset_bigC {A : (ℕ → ℕ) → Set (X × X)} (h : ℕ → ℕ) : A h ⊆ bigC A h :=
  fun _ hp ↦ mem_iInter.2 fun n ↦ subset_bigK (extends_pre_self h n) hp

/-- Raising the values of a prefix enlarges `bigK`. -/
theorem bigK_pre_mono {A : (ℕ → ℕ) → Set (X × X)}
    (hmono : ∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β) {h g : ℕ → ℕ} (hhg : h ≤ g)
    (n : ℕ) : bigK A (pre h n) ⊆ bigK A (pre g n) := by
  intro p hp
  obtain ⟨f, hf, hpf⟩ := mem_iUnion₂.1 hp
  rw [extends_pre_iff] at hf
  let f' : ℕ → ℕ := fun i ↦ if i < n then g i else f i
  have hff' : ∀ i, f i ≤ f' i := by
    intro i
    simp only [f']
    split_ifs with hi
    · rw [hf i hi]; exact hhg i
    · exact le_rfl
  refine mem_iUnion₂.2 ⟨f', extends_pre_iff.2 fun i hi ↦ by simp [f', hi], hmono f f' hff' hpf⟩

end Sets

/-! ## The countably tight case -/

section Main

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  {A : (ℕ → ℕ) → Set (X × X)} (hA : ∀ α, IsCompact (A α) ∧ ∀ p ∈ A α, p.1 ≠ p.2)
  (hmono : ∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β)
include hA hmono

omit [TopologicalSpace X] [CompactSpace X] [T2Space X] hA in
/-- A sequence of points of `bigC A h` lies in a single `A g`. -/
theorem exists_forall_mem_of_mem_bigC {h : ℕ → ℕ} (y : ℕ → X × X) (hy : ∀ n, y n ∈ bigC A h) :
    ∃ g, ∀ n, y n ∈ A g := by
  suffices hstep : ∀ n g, h ≤ g → ∃ f, g ≤ f ∧ (∀ i ≤ n, f i = g i) ∧ y n ∈ A f by
    obtain ⟨g, -, hg⟩ := exists_forall_of_fusion h (fun n f ↦ y n ∈ A f)
      (fun n f f' hf hff' ↦ hmono f f' hff' hf) hstep
    exact ⟨g, hg⟩
  intro n g hhg
  have hyn : y n ∈ bigK A (pre g (n + 1)) :=
    bigK_pre_mono hmono hhg (n + 1) (mem_iInter.1 (hy n) (n + 1))
  obtain ⟨f, hf, hyf⟩ := mem_iUnion₂.1 hyn
  rw [extends_pre_iff] at hf
  refine ⟨f ⊔ g, le_sup_right, fun i hi ↦ ?_, hmono f _ (fun i ↦ le_sup_left) hyf⟩
  simp only [Pi.sup_apply, hf i (Nat.lt_succ_of_le hi), max_self]

/-- In a countably tight space, the closure of `bigC A h` misses the diagonal. -/
theorem disjoint_closure_bigC [CountablyTightSpace X] (h : ℕ → ℕ) :
    Disjoint (closure (bigC A h)) (diagonal X) := by
  have : CountablyTightSpace (X × X) := CompactHausdorff.product_countablyTight_of_compact_t2
  rw [Set.disjoint_right]
  rintro ⟨x, x'⟩ hxx hcl
  simp only [mem_diagonal_iff] at hxx
  subst hxx
  obtain ⟨D, hDC, hDc, hxD⟩ := CountablyTightSpace.out _ _ hcl
  rcases D.eq_empty_or_nonempty with rfl | hDne
  · simp only [finite_empty, Finite.isClosed, IsClosed.closure_eq, mem_empty_iff_false] at hxD
  obtain ⟨y, rfl⟩ := hDc.exists_eq_range hDne
  obtain ⟨g, hg⟩ := exists_forall_mem_of_mem_bigC hmono y fun n ↦ hDC (mem_range_self n)
  have hsub : closure (range y) ⊆ A g :=
    (hA g).1.isClosed.closure_subset_iff.2 (range_subset_iff.2 hg)
  exact (hA g).2 _ (hsub hxD) rfl

/-- If an open set `V` contains `bigC A h`, then some `bigK A (h ↾ n)` lies in `V`. -/
theorem exists_bigK_subset {h : ℕ → ℕ} {V : Set (X × X)} (hV : IsOpen V)
    (hCV : bigC A h ⊆ V) : ∃ n, bigK A (pre h n) ⊆ V := by
  classical
  by_contra hcon
  push Not at hcon
  have hex : ∀ n, ∃ f : ℕ → ℕ, (∀ i < n, f i = h i) ∧ ∃ x ∈ A f, x ∉ V := by
    intro n
    obtain ⟨x, hxK, hxV⟩ := not_subset.1 (hcon n)
    obtain ⟨f, hf, hxf⟩ := mem_iUnion₂.1 hxK
    exact ⟨f, extends_pre_iff.1 hf, x, hxf, hxV⟩
  choose f hf x hxf hxV using hex
  let g : ℕ → ℕ := fun i ↦ max (h i) ((Finset.range (i + 1)).sup fun k ↦ f k i)
  have hfg : ∀ k, f k ≤ g := by
    intro k i
    rcases le_or_gt k i with hki | hki
    · exact le_max_of_le_right (Finset.le_sup (f := fun k ↦ f k i)
        (Finset.mem_range.2 (Nat.lt_succ_of_le hki)))
    · rw [hf k i hki]; exact le_max_left _ _
  let gn : ℕ → ℕ → ℕ := fun n i ↦ if i < n then h i else g i
  have hfgn : ∀ n k, n ≤ k → f k ≤ gn n := by
    intro n k hnk i
    simp only [gn]
    split_ifs with hi
    · exact (hf k i (lt_of_lt_of_le hi hnk)).le
    · exact hfg k i
  have hgnK : ∀ n, A (gn n) ⊆ bigK A (pre h n) := fun n ↦
    subset_bigK (extends_pre_iff.2 fun i hi ↦ by simp only [hi, ↓reduceIte, gn])
  obtain ⟨p, -, hp⟩ := isCompact_univ.exists_clusterPt (f := map x atTop)
    (le_principal_iff.2 univ_mem)
  have hpA : ∀ n, p ∈ A (gn n) := by
    intro n
    have hmem : A (gn n) ∈ map x atTop :=
      mem_map.2 (mem_atTop_sets.2 ⟨n, fun k hk ↦ hmono _ _ (hfgn n k hk) (hxf k)⟩)
    exact (hA (gn n)).1.isClosed.closure_subset (hp.mem_closure_of_mem _ hmem)
  have hpV : p ∈ V := hCV (mem_iInter.2 fun n ↦ hgnK n (hpA n))
  have hpVc : p ∈ Vᶜ := by
    have hmem : Vᶜ ∈ map x atTop := mem_map.2 (Filter.Eventually.of_forall hxV)
    exact hV.isClosed_compl.closure_subset (hp.mem_closure_of_mem _ hmem)
  exact hpVc hpV

/-- In a countably tight space, some `bigK A (h ↾ n)` has closure missing the diagonal. -/
theorem exists_disjoint_closure_bigK [CountablyTightSpace X] (h : ℕ → ℕ) :
    ∃ n, Disjoint (closure (bigK A (pre h n))) (diagonal X) := by
  obtain ⟨V, hVo, hCV, hVcl⟩ := normal_exists_closure_subset isClosed_closure
    isClosed_diagonal.isOpen_compl (disjoint_closure_bigC hA hmono h).subset_compl_right
  obtain ⟨n, hn⟩ := exists_bigK_subset hA hmono hVo (subset_closure.trans hCV)
  exact ⟨n, Set.subset_compl_iff_disjoint_right.1 ((closure_mono hn).trans hVcl)⟩

end Main

/-- A countably tight compact Hausdorff space with a `ℙ`-diagonal has a `G_δ` diagonal. -/
theorem isGδ_diagonal_of_hasPDiagonal {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [CountablyTightSpace X] (hP : HasPDiagonal X) : IsGδ (diagonal X) := by
  obtain ⟨A, hA, hmono, hcov⟩ := hP
  let T : Set (List ℕ) := {t | Disjoint (closure (bigK A t)) (diagonal X)}
  have heq : diagonal X = ⋂ t : T, (closure (bigK A t.val))ᶜ := by
    ext p
    simp only [mem_iInter]
    constructor
    · intro hp t
      exact Set.disjoint_right.1 t.property hp
    · intro hp
      by_contra hpd
      have hp' : p ∈ ⋃ α, A α := by rw [hcov]; exact hpd
      obtain ⟨h, hph⟩ := mem_iUnion.1 hp'
      obtain ⟨n, hn⟩ := exists_disjoint_closure_bigK hA hmono h
      exact hp ⟨pre h n, hn⟩ (subset_closure (subset_bigK (extends_pre_self h n) hph))
  rw [heq]
  exact IsGδ.iInter_of_isOpen fun t ↦ isClosed_closure.isOpen_compl

/-- **Cascales, Orihuela and Tkachuk.** A countably tight compact Hausdorff space with a
`ℙ`-diagonal is metrizable. -/
theorem metrizableSpace_of_hasPDiagonal_of_countablyTight {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [CountablyTightSpace X] (hP : HasPDiagonal X) :
    TopologicalSpace.MetrizableSpace X :=
  CompactHausdorff.compact_t2_gDelta_diagonal_metrizable (isGδ_diagonal_of_hasPDiagonal hP)

end TopologyByExample.OpenProblems.Solutions.TbeOp1090

end
end _Consolidated_015

-- Source: TbeOp1090/Cube.lean
section _Consolidated_016

/-!
# Cylinders over countable sets in the Cantor cube `2^{ω₁}`

For a countable set `D ⊆ ω₁` and `r : ω₁ → Bool`, the *cylinder* `cyl D r` is the set of points of
the Cantor cube `ω₁ → Bool` that agree with `r` on `D`; these sets form a base of the
`G_δ`-topology of the cube. This file proves the lemma of Dow and Hart that a "big" closed set
contains such a cylinder, in the form needed for maps onto the cube: if `φ : X → (ω₁ → Bool)` is
continuous on a compact space and `Y` is big for `φ`, then `φ '' Y` contains a cylinder over a
countable set. Dow and Hart work with cylinders over initial segments of `ω₁`; allowing arbitrary
countable sets removes their bookkeeping and is all that the later arguments need.

## Main results

* `exists_disjoint_box`: a point outside a closed set has a basic neighbourhood missing it.
* `exists_cyl_subset_image`: the cylinder lemma for big sets.

## References

* A. Dow and K. P. Hart, *Compact spaces with a ℙ-diagonal*, Indag. Math. 27 (2016) 721–726,
  lemma on BIG sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

/-- The basic open set of points agreeing with `v` on the finite set `s`. -/
def box (s : Finset OmegaOne) (v : OmegaOne → Bool) : Set (OmegaOne → Bool) :=
  {x | ∀ α ∈ s, x α = v α}

/-- The cylinder of points agreeing with `r` on `D`. -/
def cyl (D : Set OmegaOne) (r : OmegaOne → Bool) : Set (OmegaOne → Bool) :=
  {x | ∀ α ∈ D, x α = r α}

/-- `S` meets every basic open set whose support lies above some fixed `δ`. -/
def BigAbove (S : Set (OmegaOne → Bool)) : Prop :=
  ∃ δ : OmegaOne, ∀ (s : Finset OmegaOne) (v : OmegaOne → Bool), (∀ α ∈ s, δ ≤ α) →
    (S ∩ box s v).Nonempty

theorem BigAbove.mono {S T : Set (OmegaOne → Bool)} (h : BigAbove S) (hST : S ⊆ T) :
    BigAbove T := by
  obtain ⟨δ, hδ⟩ := h
  exact ⟨δ, fun s v hs ↦ (hδ s v hs).mono (inter_subset_inter_left _ hST)⟩

theorem mem_cyl_self (D : Set OmegaOne) (r : OmegaOne → Bool) : r ∈ cyl D r :=
  fun _ _ ↦ rfl

theorem mem_box_self (s : Finset OmegaOne) (v : OmegaOne → Bool) : v ∈ box s v :=
  fun _ _ ↦ rfl

/-- A countable set lies below some point of `ω₁`. -/
theorem exists_forall_lt_of_countable {D : Set OmegaOne} (hD : D.Countable) :
    ∃ δ : OmegaOne, ∀ α ∈ D, α < δ := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hD
  obtain ⟨δ, hδ⟩ := exists_gt b
  exact ⟨δ, fun α hα ↦ (hb hα).trans_lt hδ⟩

/-- A cylinder over a countable set is big. -/
theorem bigAbove_cyl {D : Set OmegaOne} (hD : D.Countable) (r : OmegaOne → Bool) :
    BigAbove (cyl D r) := by
  classical
  obtain ⟨δ, hδ⟩ := exists_forall_lt_of_countable hD
  refine ⟨δ, fun s v hs ↦ ⟨fun α ↦ if α ∈ D then r α else v α, fun α hα ↦ by simp [hα], ?_⟩⟩
  intro α hα
  have : α ∉ D := fun h ↦ absurd (hs α hα) (not_le.2 (hδ α h))
  simp only [this, ↓reduceIte]

/-- A point outside a closed set has a basic neighbourhood missing the set. -/
theorem exists_disjoint_box {K : Set (OmegaOne → Bool)} (hK : IsClosed K) {x : OmegaOne → Bool}
    (hx : x ∉ K) : ∃ I : Finset OmegaOne, Disjoint (box I x) K := by
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 hK.isOpen_compl x hx
  refine ⟨I, Set.disjoint_left.2 fun z hz ↦ hIu fun α hα ↦ ?_⟩
  rw [hz α hα]
  exact (hu α hα).2

/-- If a cylinder is not contained in a closed set `K`, a cylinder over a larger countable set
inside it misses `K`. -/
theorem exists_cyl_disjoint {K : Set (OmegaOne → Bool)} (hK : IsClosed K) {D : Set OmegaOne}
    {r : OmegaOne → Bool} (h : ¬ cyl D r ⊆ K) :
    ∃ x ∈ cyl D r, ∃ I : Finset OmegaOne, Disjoint (cyl (D ∪ I) x) K := by
  obtain ⟨x, hxc, hxK⟩ := not_subset.1 h
  obtain ⟨I, hI⟩ := exists_disjoint_box hK hxK
  exact ⟨x, hxc, I, hI.mono_left
    (show cyl (D ∪ I) x ⊆ box I x from fun z hz α hα ↦ hz α (Or.inr hα))⟩

/-- Cylinders shrink when the set grows and the function is extended. -/
theorem cyl_subset_cyl {D D' : Set OmegaOne} {r r' : OmegaOne → Bool} (hD : D ⊆ D')
    (hr : ∀ α ∈ D, r' α = r α) : cyl D' r' ⊆ cyl D r :=
  fun _ hx α hα ↦ (hx α (hD hα)).trans (hr α hα)

/-! ## Big closed sets contain cylinders -/

section BigIsBig

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] {φ : X → OmegaOne → Bool}

/-- The cube points whose tail above `δ` is the tail of `φ y` for some `y ∈ Z`. -/
def tailImage (φ : X → OmegaOne → Bool) (δ : OmegaOne) (Z : Set X) : Set (OmegaOne → Bool) :=
  {x | ∃ y ∈ Z, ∀ γ, δ ≤ γ → φ y γ = x γ}

/-- The truncation of a point to its tail above `δ`. -/
def truncate (δ : OmegaOne) (x : OmegaOne → Bool) : OmegaOne → Bool :=
  fun γ ↦ if δ ≤ γ then x γ else false

theorem continuous_truncate (δ : OmegaOne) : Continuous (truncate δ) := by
  refine continuous_pi fun γ ↦ ?_
  simp only [truncate]
  split_ifs
  · exact continuous_apply γ
  · exact continuous_const

theorem truncate_eq_iff {δ : OmegaOne} {x y : OmegaOne → Bool} :
    truncate δ x = truncate δ y ↔ ∀ γ, δ ≤ γ → x γ = y γ := by
  constructor
  · intro h γ hγ
    have := congrFun h γ
    simpa only [truncate, hγ, ↓reduceIte] using this
  · intro h
    funext γ
    by_cases hγ : δ ≤ γ <;> simp [truncate, hγ, h]

theorem isClosed_tailImage (hφ : Continuous φ) (δ : OmegaOne) {Z : Set X} (hZ : IsClosed Z) :
    IsClosed (tailImage φ δ Z) := by
  have heq : tailImage φ δ Z = truncate δ ⁻¹' (truncate δ '' (φ '' Z)) := by
    ext x
    simp only [tailImage, mem_preimage, mem_image]
    constructor
    · rintro ⟨y, hy, hyx⟩
      exact ⟨φ y, ⟨y, hy, rfl⟩, truncate_eq_iff.2 hyx⟩
    · rintro ⟨_, ⟨y, hy, rfl⟩, h⟩
      exact ⟨y, hy, truncate_eq_iff.1 h⟩
  rw [heq]
  exact ((hZ.isCompact.image hφ).image (continuous_truncate δ)).isClosed.preimage
    (continuous_truncate δ)

omit [TopologicalSpace X] [CompactSpace X] in
theorem tailImage_of_tail_eq {δ : OmegaOne} {Z : Set X} {x x' : OmegaOne → Bool}
    (hx : x ∈ tailImage φ δ Z) (h : ∀ γ, δ ≤ γ → x γ = x' γ) : x' ∈ tailImage φ δ Z := by
  obtain ⟨y, hy, hyx⟩ := hx
  exact ⟨y, hy, fun γ hγ ↦ (hyx γ hγ).trans (h γ hγ)⟩

omit [TopologicalSpace X] [CompactSpace X] in
theorem tailImage_mono {δ : OmegaOne} {Z Z' : Set X} (h : Z ⊆ Z') :
    tailImage φ δ Z ⊆ tailImage φ δ Z' := by
  rintro x ⟨y, hy, hyx⟩
  exact ⟨y, h hy, hyx⟩

/-- If `Z` is closed and meets every basic set supported above `δ` (through `φ`), then every point
of the cube has the tail of some `φ y`, `y ∈ Z`. -/
theorem tailImage_eq_univ (hφ : Continuous φ) {δ : OmegaOne} {Z : Set X} (hZ : IsClosed Z)
    (hbig : ∀ (s : Finset OmegaOne) (v : OmegaOne → Bool), (∀ α ∈ s, δ ≤ α) →
      ∃ y ∈ Z, ∀ α ∈ s, φ y α = v α) :
    tailImage φ δ Z = univ := by
  classical
  refine eq_univ_of_forall fun x ↦ (isClosed_tailImage hφ δ hZ).closure_subset ?_
  rw [mem_closure_iff]
  intro o ho hxo
  obtain ⟨I, hI⟩ := exists_disjoint_box ho.isClosed_compl (not_not.2 hxo)
  obtain ⟨y, hy, hyx⟩ := hbig (I.filter (δ ≤ ·)) x (fun α hα ↦ (Finset.mem_filter.1 hα).2)
  let z : OmegaOne → Bool := fun γ ↦ if δ ≤ γ then φ y γ else x γ
  have hz : z ∈ box I x := by
    intro α hα
    by_cases h : δ ≤ α
    · simp only [z, h, ite_true]
      exact hyx α (Finset.mem_filter.2 ⟨hα, h⟩)
    · simp only [h, ↓reduceIte, z]
  refine ⟨z, ?_, y, hy, fun γ hγ ↦ by simp only [hγ, ↓reduceIte, z]⟩
  by_contra hzo
  exact Set.disjoint_left.1 hI hz hzo

/-- The splitting step of the cylinder lemma. -/
theorem exists_split_step (hφ : Continuous φ) {δ : OmegaOne} {Z : Set X} (hZ : IsClosed Z)
    (β : OmegaOne) {S : Finset OmegaOne} {w : OmegaOne → Bool} (hS : ∀ α ∈ S, δ ≤ α)
    (hSZ : box S w ⊆ tailImage φ δ Z) :
    ∃ c : Bool, ∃ S' : Finset OmegaOne, ∃ w' : OmegaOne → Bool, S ⊆ S' ∧
      (∀ α ∈ S, w' α = w α) ∧ (∀ α ∈ S', δ ≤ α) ∧
      box S' w' ⊆ tailImage φ δ (Z ∩ {y | φ y β = c}) := by
  classical
  have hcl : ∀ c : Bool, IsClosed (Z ∩ {y | φ y β = c}) := fun c ↦
    hZ.inter (isClosed_eq ((continuous_apply β).comp hφ) continuous_const)
  have hunion : tailImage φ δ Z ⊆
      tailImage φ δ (Z ∩ {y | φ y β = false}) ∪ tailImage φ δ (Z ∩ {y | φ y β = true}) := by
    rintro x ⟨y, hy, hyx⟩
    cases hb : φ y β
    · exact Or.inl ⟨y, ⟨hy, hb⟩, hyx⟩
    · exact Or.inr ⟨y, ⟨hy, hb⟩, hyx⟩
  by_cases h0 : box S w ⊆ tailImage φ δ (Z ∩ {y | φ y β = false})
  · exact ⟨false, S, w, subset_rfl, fun _ _ ↦ rfl, hS, h0⟩
  obtain ⟨x, hxS, hx0⟩ := not_subset.1 h0
  obtain ⟨I, hI⟩ := exists_disjoint_box (isClosed_tailImage hφ δ (hcl false)) hx0
  refine ⟨true, S ∪ I.filter (δ ≤ ·), x, Finset.subset_union_left, fun α hα ↦ hxS α hα,
    ?_, ?_⟩
  · intro α hα
    rcases Finset.mem_union.1 hα with h | h
    · exact hS α h
    · exact (Finset.mem_filter.1 h).2
  intro z hz
  have hzS : z ∈ box S w := fun α hα ↦ (hz α (Finset.mem_union_left _ hα)).trans (hxS α hα)
  rcases hunion (hSZ hzS) with h | h
  · exfalso
    let z' : OmegaOne → Bool := fun γ ↦ if δ ≤ γ then z γ else x γ
    have hz'I : z' ∈ box I x := by
      intro α hα
      by_cases hδ : δ ≤ α
      · simp only [z', hδ, ite_true]
        exact hz α (Finset.mem_union_right _ (Finset.mem_filter.2 ⟨hα, hδ⟩))
      · simp only [hδ, ↓reduceIte, z']
    exact Set.disjoint_left.1 hI hz'I (tailImage_of_tail_eq h fun γ hγ ↦ by simp [z', hγ])
  · exact h

/-- **Dow and Hart's lemma "BIG is big"**, for maps onto the cube: if `Y` is big for a continuous
`φ` on a compact space, then `φ '' Y` contains a cylinder over a countable set. -/
theorem exists_cyl_subset_image (hφ : Continuous φ) {Y : Set X} (hY : IsBig φ Y) :
    ∃ D : Set OmegaOne, D.Countable ∧ ∃ r, cyl D r ⊆ φ '' Y := by
  classical
  obtain ⟨hYc, δ, hδ⟩ := hY
  -- An enumeration of the coordinates below `δ`.
  obtain ⟨e, he⟩ : ∃ e : ℕ → OmegaOne, ∀ γ < δ, ∃ j, e j = γ := by
    rcases (Iio δ).eq_empty_or_nonempty with h | h
    · exact ⟨fun _ ↦ δ, fun γ hγ ↦ absurd (show γ ∈ Iio δ from hγ) (by simp [h])⟩
    · obtain ⟨e, he⟩ := (OmegaOne.countable_Iio δ).exists_eq_range h
      exact ⟨e, fun γ hγ ↦ by
        have : γ ∈ range e := he ▸ (show γ ∈ Iio δ from hγ)
        exact this⟩
  -- The recursion.
  let State := Set X × Finset OmegaOne × (OmegaOne → Bool)
  let Inv : State → Prop := fun st ↦ IsClosed st.1 ∧ st.1 ⊆ Y ∧ (∀ α ∈ st.2.1, δ ≤ α) ∧
    box st.2.1 st.2.2 ⊆ tailImage φ δ st.1
  have hstep : ∀ (n : ℕ) (st : State), Inv st → ∃ st' : State, Inv st' ∧ st'.1 ⊆ st.1 ∧
      (∀ y ∈ st'.1, ∀ y' ∈ st'.1, φ y (e n) = φ y' (e n)) ∧ st.2.1 ⊆ st'.2.1 ∧
      ∀ α ∈ st.2.1, st'.2.2 α = st.2.2 α := by
    rintro n ⟨Z, S, w⟩ ⟨hZ, hZY, hS, hSZ⟩
    obtain ⟨c, S', w', hSS', hww', hS', hS'Z⟩ := exists_split_step hφ hZ (e n) hS hSZ
    refine ⟨(Z ∩ {y | φ y (e n) = c}, S', w'), ⟨hZ.inter (isClosed_eq
      ((continuous_apply _).comp hφ) continuous_const), inter_subset_left.trans hZY, hS', hS'Z⟩,
      inter_subset_left, fun y hy y' hy' ↦ hy.2.trans hy'.2.symm, hSS', hww'⟩
  let st₀ : State := (Y, ∅, fun _ ↦ false)
  have hst₀ : Inv st₀ := ⟨hYc, subset_rfl, by simp [st₀], by
    rw [tailImage_eq_univ hφ hYc hδ]; exact subset_univ _⟩
  let stepFn : ℕ → State → State := fun n st ↦ if h : Inv st then (hstep n st h).choose else st
  let st : ℕ → State := fun n ↦ Nat.rec st₀ (fun n s ↦ stepFn n s) n
  have hsucc : ∀ n, st (n + 1) = stepFn n (st n) := fun _ ↦ rfl
  have hinv : ∀ n, Inv (st n) := by
    intro n
    induction n with
    | zero => exact hst₀
    | succ n ih =>
      rw [hsucc]; simp only [stepFn, dite_eq_left_of_eq_true (eq_true ih)]
      exact (hstep n _ ih).choose_spec.1
  have hrel : ∀ n, (st (n + 1)).1 ⊆ (st n).1 ∧
      (∀ y ∈ (st (n + 1)).1, ∀ y' ∈ (st (n + 1)).1, φ y (e n) = φ y' (e n)) ∧
      (st n).2.1 ⊆ (st (n + 1)).2.1 ∧ ∀ α ∈ (st n).2.1, (st (n + 1)).2.2 α = (st n).2.2 α := by
    intro n
    rw [hsucc]; simp only [stepFn, dite_eq_left_of_eq_true (eq_true (hinv n))]
    exact (hstep n _ (hinv n)).choose_spec.2
  let Z : ℕ → Set X := fun n ↦ (st n).1
  let S : ℕ → Finset OmegaOne := fun n ↦ (st n).2.1
  let w : ℕ → OmegaOne → Bool := fun n ↦ (st n).2.2
  have hZanti : Antitone Z := antitone_nat_of_succ_le fun n ↦ (hrel n).1
  have hSmono : Monotone S := monotone_nat_of_le_succ fun n ↦ (hrel n).2.2.1
  have hwstab : ∀ n m, n ≤ m → ∀ α ∈ S n, w m α = w n α := by
    intro n m hnm
    induction m, hnm using Nat.le_induction with
    | base => exact fun _ _ ↦ rfl
    | succ m hm ih => exact fun α hα ↦ ((hrel m).2.2.2 α (hSmono hm hα)).trans (ih α hα)
  -- Each `Z n` is nonempty, since its tail image contains a basic set.
  have hZne : ∀ n, (Z n).Nonempty := by
    intro n
    obtain ⟨y, hy, -⟩ := (hinv n).2.2.2 (mem_box_self _ _)
    exact ⟨y, hy⟩
  let pt : ℕ → X := fun n ↦ (hZne n).some
  -- The cylinder.
  let D : Set OmegaOne := Iio δ ∪ ⋃ n, (S n : Set OmegaOne)
  have hD : D.Countable :=
    (OmegaOne.countable_Iio δ).union (countable_iUnion fun n ↦ (S n).countable_toSet)
  let r : OmegaOne → Bool := fun γ ↦
    if h : γ < δ then φ (pt ((he γ h).choose + 1)) (e (he γ h).choose)
    else if h' : ∃ n, γ ∈ S n then w (Nat.find h') γ else false
  refine ⟨D, hD, r, fun x hx ↦ ?_⟩
  -- The point `x` agrees with each `w n` on `S n`.
  have hxS : ∀ n, x ∈ box (S n) (w n) := by
    intro n α hα
    have hαδ : ¬ α < δ := not_lt.2 ((hinv n).2.2.1 α hα)
    have hex : ∃ n, α ∈ S n := ⟨n, hα⟩
    rw [hx α (Or.inr (mem_iUnion.2 ⟨n, hα⟩))]
    have hr : r α = w (Nat.find hex) α := by simp only [r, hαδ, hex, ↓reduceDIte]
    have h1 := hwstab (Nat.find hex) (max n (Nat.find hex)) (le_max_right _ _) α
      (Nat.find_spec hex)
    have h2 := hwstab n (max n (Nat.find hex)) (le_max_left _ _) α hα
    exact hr.trans (h1.symm.trans h2)
  choose y hyZ hyx using fun n ↦ (hinv n).2.2.2 (hxS n)
  have hlim : Tendsto (fun n ↦ φ (y n)) atTop (𝓝 x) := by
    refine tendsto_pi_nhds.2 fun γ ↦ ?_
    by_cases hγ : δ ≤ γ
    · exact tendsto_const_nhds.congr fun n ↦ (hyx n γ hγ).symm
    · have hγ' : γ < δ := not_le.1 hγ
      set j := (he γ hγ').choose with hj
      have hej : e j = γ := (he γ hγ').choose_spec
      refine tendsto_const_nhds.congr' (eventually_atTop.2 ⟨j + 1, fun n hn ↦ ?_⟩)
      rw [hx γ (Or.inl hγ')]
      simp only [r, hγ', ↓reduceDIte]
      rw [← hj, ← hej]
      exact (hrel j).2.1 _ (hZne (j + 1)).some_mem _ (hZanti hn (hyZ n))
  have hcl : IsClosed (φ '' Y) := (hYc.isCompact.image hφ).isClosed
  exact hcl.mem_of_tendsto hlim (Eventually.of_forall fun n ↦
    ⟨y n, (hinv n).2.1 (hyZ n), rfl⟩)

end BigIsBig

end TopologyByExample.OpenProblems.Solutions.TbeOp1090

end
end _Consolidated_016

-- Source: TbeOp2203/Application.lean
section _Consolidated_017

/-!
# The local factor obstruction to homogeneity

Farah’s local dependence theorem, applied to the first projection after a
homeomorphism, rules out moving a point whose first coordinate is a weak P-point
to one whose first coordinate is not. Dependence only on the other factor is
impossible because that factor has countable cellularity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2203

open Set Topology Filter Cardinal StoneCechRemainder TbeOp2653

variable {Y : Type} [TopologicalSpace Y]

private theorem small_image (hY : topCellularity Y ≤ ℵ₀)
    {g : Y → StoneCechRemainder} (hg : Continuous g) {p : StoneCechRemainder}
    (hp : range g ∈ 𝓝 p) : False := by
  classical
  obtain ⟨_, ⟨A, rfl⟩, hpA, hA⟩ := isTopologicalBasis_basic.mem_nhds_iff.mp hp
  have hA' := (basicSet_nonempty_iff A).mp ⟨p, hpA⟩
  let q : ℕ → ℕ := fun n ↦ hA'.natEmbedding A n
  have hq : Function.Injective q := Subtype.val_injective.comp (hA'.natEmbedding A).injective
  obtain ⟨r, hr⟩ := hq.hasLeftInverse
  have ht (u : StoneCechRemainder) : mapInjection q hr.injective u ∈ range g := by
    apply hA
    change q ⁻¹' A ∈ u.val
    exact univ_mem' fun n ↦ (hA'.natEmbedding A n).property
  have he : IsOpenEmbedding (fun u ↦ (⟨_, ht u⟩ : range g)) := by
    have h := isOpenEmbedding_mapInjection q r hr
    refine .of_continuous_injective_isOpenMap (h.continuous.subtype_mk ht) ?_
      (h.isOpenMap.subtype_mk ht)
    exact fun _ _ eq ↦ h.injective (congrArg Subtype.val eq)
  apply not_countableChainCondition
  refine ccc_of_isOpenEmbedding he
    (ccc_of_continuous_surjective hg.rangeFactorization rangeFactorization_surjective ?_)
  intro S hS hd
  apply Set.countable_coe_iff.mp
  apply mk_le_aleph0_iff.mp
  refine le_trans ?_ hY
  unfold topCellularity
  refine le_csSup ⟨#(Set Y), ?_⟩ ⟨S, hS, hd, rfl⟩
  rintro _ ⟨s, _, _, rfl⟩
  exact mk_set_le s

/-- Local dependence of the first coordinate of a homeomorphism on just one factor
forces preservation of the weak P-point property in that coordinate. -/
theorem weak_image (hY : topCellularity Y ≤ ℵ₀)
    (h : (StoneCechRemainder × Y) ≃ₜ (StoneCechRemainder × Y))
    {p : StoneCechRemainder} {y : Y} (hp : IsWeakPPoint p)
    (hdep : (∀ᶠ z in 𝓝 (p, y), (h z).1 = (h (z.1, y)).1) ∨
      (∀ᶠ z in 𝓝 (p, y), (h z).1 = (h (p, z.2)).1)) :
    IsWeakPPoint (h (p, y)).1 := by
  rcases hdep with hfst | hsnd
  · intro C hC hx hcl
    let e := h (p, y)
    let k (v : StoneCechRemainder) := h.symm (v, e.2)
    have hk : Continuous k := h.symm.continuous.comp (continuous_id.prodMk continuous_const)
    have he : k e.1 = (p, y) := h.symm_apply_apply _
    have ht : Tendsto k (𝓝 e.1) (𝓝 (p, y)) := he ▸ hk.tendsto e.1
    let D := {v | (h (k v)).1 = (h ((k v).1, y)).1}
    have hd : D ∈ 𝓝 e.1 := ht.eventually hfst
    have hc : e.1 ∈ closure (C ∩ D) := by
      apply mem_closure_iff_nhds.mpr
      intro s hs
      obtain ⟨z, ⟨hz, hzD⟩, hzC⟩ := mem_closure_iff_nhds.mp hcl _ (inter_mem hs hd)
      exact ⟨z, hz, hzC, hzD⟩
    have hmem := image_closure_subset_closure_image hk.fst (mem_image_of_mem _ hc)
    rw [show (k e.1).1 = p from congrArg Prod.fst he] at hmem
    refine hp _ ((hC.mono inter_subset_left).image _) ?_ hmem
    rintro ⟨v, ⟨hv, hv'⟩, heq⟩
    change (k v).1 = p at heq
    change (h (k v)).1 = (h ((k v).1, y)).1 at hv'
    rw [heq, show h (k v) = (v, e.2) from h.apply_symm_apply _] at hv'
    exact hx ((show v = (h (p, y)).1 from hv') ▸ hv)
  · exfalso
    let g (b : Y) := (h (p, b)).1
    have hg : Continuous g := (h.continuous.comp (continuous_const.prodMk continuous_id)).fst
    refine small_image hY hg (p := (h (p, y)).1) ?_
    have hopen : IsOpenMap (Prod.fst ∘ h) := isOpenMap_fst.comp h.isOpenMap
    refine mem_of_superset (hopen.image_mem_nhds hsnd) ?_
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨z.2, (show (h z).1 = (h (p, z.2)).1 from hz).symm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2203

end
end _Consolidated_017

-- Source: TbeOp2653.lean
section _Consolidated_018

/-!
# An open copy of ℕ* obstructs power homogeneity

We answer Problem 9.9 of A. V. Arhangel'skii and J. van Mill, *Topological homogeneity*.
The argument uses Kunen's weak P-point theorem and the absence of nontrivial convergent
sequences in ℕ*. A continuous map on a product takes its value at a given point on
an entire fibre specified by finitely many coordinates if every sequence converging
to that value is eventually constant. Applied to a coordinate of a homeomorphism
of the power, this distinguishes two constant tuples.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2653

variable {ι X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If sequences converging to the value at `y` are eventually constant, finitely many
coordinates of `y` force that value. -/
theorem finite_coordinates [T1Space Y] {f : (ι → X) → Y} (hf : Continuous f) (y : ι → X)
    (hs : ∀ u : ℕ → Y, Tendsto u atTop (𝓝 (f y)) → ∀ᶠ n in atTop, u n = f y) :
    ∃ F : Finset ι, ∀ z : ι → X, (∀ i ∈ F, z i = y i) → f z = f y := by
  classical
  by_contra! h
  -- Restrict a witness to a finite cylinder, resetting all other coordinates to y.
  have step (F : Finset ι) : ∃ (G : Finset ι) (z : ι → X), F ⊆ G ∧ f z ≠ f y ∧
      ∀ i, z i ≠ y i → i ∈ G ∧ i ∉ F := by
    obtain ⟨w, hw, hne⟩ := h F
    have ho : IsOpen {z | f z ≠ f y} := isOpen_ne.preimage hf
    obtain ⟨I, V, hV, hsub⟩ := isOpen_pi_iff.mp ho w hne
    refine ⟨F ∪ I, fun i ↦ if i ∈ I then w i else y i, Finset.subset_union_left, hsub ?_, ?_⟩
    · intro i hi
      simpa only [ite_eq_left (show i ∈ I from hi)] using (hV i hi).2
    · intro i hi
      dsimp only at hi
      split_ifs at hi with hiI
      · exact ⟨Finset.mem_union_right _ hiI, fun hiF ↦ hi (hw i hiF)⟩
      · exact (hi rfl).elim
  choose G z hG hne hz using step
  let F : ℕ → Finset ι := Nat.rec ∅ (fun _ A ↦ G A)
  have hF : Monotone F := monotone_nat_of_le_succ fun n ↦ hG (F n)
  -- Each coordinate can differ from y at most once.
  have ht : Tendsto (z ∘ F) atTop (𝓝 y) := by
    apply tendsto_pi_nhds.mpr
    intro i
    refine (tendsto_const_nhds (x := y i)).congr' ?_
    rcases Classical.em (∃ n : ℕ, i ∈ F n) with hi | hi
    · obtain ⟨n, hn⟩ := hi
      filter_upwards [eventually_ge_atTop n] with m hm
      exact Eq.symm (by_contra fun h ↦ (hz (F m) i h).2 (hF hm hn))
    · exact Eventually.of_forall fun n ↦
        Eq.symm (by_contra fun h ↦ hi ⟨n + 1, (hz (F n) i h).1⟩)
  obtain ⟨n, hn⟩ := (hs _ (hf.continuousAt.tendsto.comp ht)).exists
  exact hne (F n) hn

/-- Sequences converging to a point in an open sequentially discrete subspace
are eventually equal to that point. -/
theorem eventually_eq_of_openEmbedding [SequentiallyDiscreteSpace Y]
    {e : Y → X} (he : IsOpenEmbedding e) (q : Y)
    (u : ℕ → X) (hu : Tendsto u atTop (𝓝 (e q))) : ∀ᶠ n in atTop, u n = e q := by
  let : Nonempty Y := ⟨q⟩
  have hmem : ∀ᶠ n in atTop, u n ∈ range e :=
    hu.eventually (he.isOpen_range.eventually_mem (mem_range_self q))
  have hi : Tendsto (invFun e ∘ u) atTop (𝓝 q) := by
    refine he.tendsto_nhds_iff.mpr (hu.congr' ?_)
    exact hmem.mono fun n hn ↦ (invFun_eq hn).symm
  filter_upwards [hmem, SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hi] with n hn h
  exact (invFun_eq hn).symm.trans (congrArg e h)

/-- On a countable set approaching `q`, a continuous map sending `q` to a weak P-point
must eventually take its value there. -/
theorem eventually_eq_of_weak {q : Y} {g : Y → X} (hg : Continuous g)
    (hp : IsWeakPPoint (g q)) {D : Set Y} (hD : D.Countable) :
    ∀ᶠ d in 𝓝 q, d ∈ D → g d = g q := by
  let A := (g '' D) \ {g q}
  have hA : g q ∉ closure A :=
    hp A ((hD.image g).mono sdiff_subset) fun h ↦ h.2 rfl
  have h : ∀ᶠ d in 𝓝 q, g d ∉ closure A :=
    hg.continuousAt.tendsto.eventually (isClosed_closure.compl_mem_nhds hA)
  exact h.mono fun d hd hdD ↦ by_contra fun hne ↦
    hd (subset_closure ⟨mem_image_of_mem g hdD, hne⟩)

/-- A sequentially discrete open subspace with both kinds of points rules out
homogeneity of every nonempty power. -/
theorem not_homogeneous_power [T1Space X] [SequentiallyDiscreteSpace Y]
    {e : Y → X} (he : IsOpenEmbedding e) {p q : Y} (hp : IsWeakPPoint p)
    (hq : ¬ IsWeakPPoint q) (j : ι) : ¬ IsHomogeneousSpace (ι → X) := by
  intro hom
  let δ : Y → ι → X := fun a _ ↦ e a
  have hδ : Continuous δ := continuous_pi fun _ ↦ he.continuous
  obtain ⟨h, hh⟩ := hom (δ p) (δ q)
  let f : (ι → X) → X := fun z ↦ h z j
  have hf : Continuous f := (continuous_apply j).comp h.continuous
  have heq : f (δ p) = e q := congrFun hh j
  obtain ⟨F, hF⟩ := finite_coordinates hf (δ p)
    (by rw [heq]; exact eventually_eq_of_openEmbedding he q)
  apply hq
  intro D hD hqD hcl
  let g := h.symm ∘ δ
  have hg : Continuous g := h.symm.continuous.comp hδ
  have hgq : g q = δ p := h.symm_apply_eq.mpr hh.symm
  have hfin : ∀ᶠ d in 𝓝 q, ∀ i ∈ F, d ∈ D → g d i = δ p i := by
    apply (eventually_all_finset F).mpr
    intro i _
    have hpi : IsWeakPPoint (g q i) := by rw [hgq]; exact weak_of_openEmbedding he hp
    simpa only [comp_apply, hgq] using
      eventually_eq_of_weak ((continuous_apply i).comp hg) hpi hD
  obtain ⟨d, hd, hfd⟩ := ((mem_closure_iff_frequently.mp hcl).and_eventually hfin).exists
  have hdq : e d = e q := calc
    e d = f (g d) := (congrFun (h.apply_symm_apply (δ d)) j).symm
    _ = f (δ p) := hF _ fun i hi ↦ hfd i hi hd
    _ = e q := heq
  exact hqD (he.injective hdq ▸ hd)

/-- TBE-OP-2653. Every Hausdorff space containing ℕ* as an open subspace
fails to be power homogeneous in ZFC. -/
theorem proved : RecentProgress3Part1.BetaNatRemainderOpenSubspaceNotPowerHomogeneousZfc := by
  rintro X _ hX ⟨U, hU, ⟨u⟩⟩ ⟨ι, ⟨j⟩, hom⟩
  obtain ⟨p, hp⟩ := exists_weak
  obtain ⟨q, hq⟩ := exists_not_weak
  have he := hU.isOpenEmbedding_subtypeVal.comp (u.trans remainderHomeomorph).symm.isOpenEmbedding
  exact not_homogeneous_power he hp hq j hom

end TopologyByExample.OpenProblems.Solutions.TbeOp2653

end
end _Consolidated_018

-- Source: TbeOp3296/Affine.lean
section _Consolidated_019

/-!
# Large commuting reflections in an affine group

Equicontinuity of conjugation by linear isometries follows from invariance of the operator
norm under the two isometric factors. A reflection in the centralizer of a finite family is
separated from the identity in operator norm.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3296

private abbrev EndOp (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V] := V →L[ℝ] V

private structure Aff (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V] where
  v : V
  T : (EndOp V)ˣ

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]

@[ext] private lemma aff_ext {x y : Aff V} (hv : x.v = y.v) (ht : x.T = y.T) : x = y := by
  cases x
  cases y
  simp_all only

private noncomputable instance : Group (Aff V) where
  one := ⟨0, 1⟩
  mul x y := ⟨x.v + x.T.val y.v, x.T * y.T⟩
  inv x := ⟨-x.T.inv x.v, x.T⁻¹⟩
  one_mul x := aff_ext (by change 0 + (1 : EndOp V) x.v = x.v; simp) (one_mul _)
  mul_one x := aff_ext (by change x.v + x.T.val 0 = x.v; simp only [map_zero, add_zero]) (mul_one _)
  mul_assoc x y z := aff_ext (by
    change x.v + x.T.val y.v + (x.T * y.T).val z.v = x.v + x.T.val (y.v + y.T.val z.v)
    simp only [Units.val_mul, mul_apply_eq_comp, add_assoc, map_add]) (mul_assoc ..)
  inv_mul_cancel x := aff_ext (by change -x.T.inv x.v + x.T.inv x.v = 0; simp) (inv_mul_cancel _)

@[simp] private lemma v_mul (x y : Aff V) : (x * y).v = x.v + x.T.val y.v := rfl
@[simp] private lemma T_mul (x y : Aff V) : (x * y).T = x.T * y.T := rfl
@[simp] private lemma v_one : (1 : Aff V).v = 0 := rfl
@[simp] private lemma T_one : (1 : Aff V).T = 1 := rfl
@[simp] private lemma v_inv (x : Aff V) : (x⁻¹).v = -x.T.inv x.v := rfl
@[simp] private lemma T_inv (x : Aff V) : (x⁻¹).T = x.T⁻¹ := rfl

private def coords : Aff V ≃ V × (EndOp V)ˣ where
  toFun x := (x.v, x.T)
  invFun x := ⟨x.1, x.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

private instance : TopologicalSpace (Aff V) := TopologicalSpace.induced coords inferInstance

private def coordsH : Aff V ≃ₜ V × (EndOp V)ˣ :=
  coords.toHomeomorphOfIsInducing ⟨rfl⟩

private lemma cont_v : Continuous (Aff.v (V := V)) := continuous_fst.comp coordsH.continuous

private lemma cont_T : Continuous (Aff.T (V := V)) := continuous_snd.comp coordsH.continuous

private instance : IsTopologicalGroup (Aff V) where
  continuous_mul := coordsH.isInducing.continuous_iff.mpr <|
    ((cont_v.comp continuous_fst).add
      (((Units.continuous_val.comp cont_T).comp continuous_fst).clm_apply
        (cont_v.comp continuous_snd))).prodMk
      ((cont_T.comp continuous_fst).mul (cont_T.comp continuous_snd))
  continuous_inv := coordsH.isInducing.continuous_iff.mpr <|
    (((Units.continuous_val.comp cont_T.inv).clm_apply cont_v).neg).prodMk cont_T.inv

private noncomputable def opHomeo [CompleteSpace V] :
    (EndOp V)ˣ ≃ₜ {A : EndOp V // Bijective A} :=
  Units.isOpenEmbedding_val.toIsEmbedding.toHomeomorph.trans (Homeomorph.setCongr
      (s := range (Units.val : (EndOp V)ˣ → EndOp V))
      (t := {A : EndOp V | Bijective A}) (by
    ext (A : EndOp V)
    exact A.isUnit_iff_bijective))

private noncomputable def affineHomeo [CompleteSpace V] :
    Aff V ≃ₜ V × {A : EndOp V // Bijective A} :=
  coordsH.trans ((Homeomorph.refl V).prodCongr opHomeo)

private noncomputable def opUnit (e : V ≃ₗᵢ[ℝ] V) : (EndOp V)ˣ :=
  (ContinuousLinearEquiv.unitsEquiv ℝ V).symm e.toContinuousLinearEquiv

private noncomputable def rot : (V ≃ₗᵢ[ℝ] V) →* Aff V where
  toFun e := ⟨0, opUnit e⟩
  map_one' := by apply aff_ext rfl; exact Units.ext rfl
  map_mul' e d := by apply aff_ext (by simp); exact Units.ext rfl

@[simp] private lemma rot_v (e : V ≃ₗᵢ[ℝ] V) : (rot e).v = 0 := rfl

@[simp] private lemma rot_T (e : V ≃ₗᵢ[ℝ] V) :
    (rot e).T.val = (e : EndOp V) := rfl

@[simp] private lemma rot_T_inv (e : V ≃ₗᵢ[ℝ] V) :
    ((rot e).T⁻¹ : (EndOp V)ˣ).val = (e.symm : EndOp V) := rfl

private lemma conj_v (e : V ≃ₗᵢ[ℝ] V) (a : Aff V) : (rot e * a * (rot e)⁻¹).v = e a.v := by
  simp

private lemma conj_norm (e : V ≃ₗᵢ[ℝ] V) (a : Aff V) :
    ‖(rot e * a * (rot e)⁻¹).T.val - 1‖ = ‖a.T.val - 1‖ := by
  have he : (e : EndOp V) * (e.symm : EndOp V) = 1 := ContinuousLinearMap.ext fun x => by simp
  calc
    _ = ‖(e : EndOp V) * (a.T.val - 1) * (e.symm : EndOp V)‖ := by
      change ‖(e : EndOp V) * a.T.val * (e.symm : EndOp V) - 1‖ = _
      rw [mul_sub, mul_one, sub_mul, he]
    _ = _ := by rw [ContinuousLinearMap.opNorm_mul_linearIsometryEquiv,
      ContinuousLinearMap.opNorm_linearIsometryEquiv_mul]

private def raw (a : Aff V) : V × EndOp V := (a.v, a.T.val)

private lemma inducing_raw [CompleteSpace V] : IsInducing (raw (V := V)) :=
  (IsInducing.id.prodMap Units.isOpenEmbedding_val.isInducing).comp coordsH.isInducing

private lemma affine_equi [CompleteSpace V] (U : Set (Aff V)) (hu : U ∈ 𝓝 1) :
    ∃ D ∈ 𝓝 (1 : Aff V), ∀ k ∈ (rot (V := V)).range, ∀ v ∈ D, k * v * k⁻¹ ∈ U := by
  rw [inducing_raw.nhds_eq_comap] at hu
  obtain ⟨W, hW, hWU⟩ := hu
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hW
  let D := raw ⁻¹' Metric.ball (raw (1 : Aff V)) ε
  have hD : D ∈ 𝓝 (1 : Aff V) :=
    inducing_raw.continuous.continuousAt (Metric.ball_mem_nhds _ hε)
  refine ⟨D, hD, ?_⟩
  rintro _ ⟨e, rfl⟩ v hv
  apply hWU
  apply hball
  have heq : dist (raw (rot e * v * (rot e)⁻¹)) (raw 1) = dist (raw v) (raw 1) := by
    change max (dist _ (0 : V)) (dist _ (1 : EndOp V)) =
      max (dist v.v 0) (dist v.T.val 1)
    rw [dist_zero_right, dist_zero_right, dist_eq_norm_sub, dist_eq_norm_sub]
    dsimp only [raw]
    rw [conj_v,
      e.norm_map, conj_norm]
  change dist _ _ < ε
  rw [heq]
  exact hv

private lemma affine_center (x : Aff V) (hc : ∀ g, g * x = x * g) : x = 1 := by
  have hfix (v : V) : x.T.val v = v := by
    have h := congrArg Aff.v (hc ⟨v, 1⟩)
    apply add_left_cancel (a := x.v)
    simpa only [v_mul, Units.val_one, one_apply_eq_self, add_comm v x.v] using h.symm
  have hx := congrArg Aff.v (hc ⟨0, -1⟩)
  apply aff_ext
  · have h : -x.v = x.v := by simpa only [v_mul, Units.val_neg, Units.val_one, neg_apply,
      one_apply_eq_self, zero_add, map_zero, add_zero] using hx
    apply (smul_eq_zero_iff_right (by norm_num : (2 : ℝ) ≠ 0)).mp
    rw [two_smul]
    exact (congrArg (· + x.v) h.symm).trans (neg_add_cancel _)
  · exact Units.ext (ContinuousLinearMap.ext hfix)

private lemma bad_rotations
    (hr : ∀ (S : Finset V) (T : Finset (EndOp V)), ∃ e : V ≃ₗᵢ[ℝ] V,
      (∀ v ∈ S, e v = v) ∧ (∀ t ∈ T, ∀ v, e (t v) = t (e v)) ∧
      ∃ z, ‖z‖ = 1 ∧ e z = -z) :
    ∃ U ∈ 𝓝 (1 : Aff V), ∀ F : Finset (Aff V), ∃ k ∈ (rot (V := V)).range,
      (∀ g ∈ F, g * k = k * g) ∧ k ∉ U := by
  classical
  let U := {g : Aff V | ‖g.T.val - 1‖ < 1}
  have ho : IsOpen U := isOpen_lt
    ((Units.continuous_val.comp cont_T).sub continuous_const).norm continuous_const
  refine ⟨U, ho.mem_nhds (by simp [U]), ?_⟩
  intro F
  obtain ⟨e, hs, ht, z, hz, hez⟩ := hr (F.image Aff.v) (F.image fun g => g.T.val)
  refine ⟨rot e, ⟨e, rfl⟩, ?_, ?_⟩
  · intro g hg
    apply aff_ext
    · simp only [v_mul, rot_v, map_zero, add_zero, rot_T, ContinuousLinearEquiv.coe_coe,
        LinearIsometryEquiv.coe_toContinuousLinearEquiv, hs g.v (Finset.mem_image_of_mem _ hg),
        zero_add]
    · apply Units.ext
      ext v
      exact (ht g.T.val (Finset.mem_image_of_mem _ hg) v).symm
  · intro hmem
    have hp := ((rot e).T.val - 1).le_opNorm z
    have hn : ‖(e z - z)‖ = 2 := by
      have hez' : e z - z = -((2 : ℝ) • z) := by rw [hez, two_smul]; abel
      rw [hez', norm_neg, norm_smul, hz, mul_one]
      norm_num
    change ‖e z - z‖ ≤ ‖(rot e).T.val - 1‖ * ‖z‖ at hp
    rw [hn, hz, mul_one] at hp
    exact (show ‖(rot e).T.val - 1‖ < 1 from hmem).not_ge (by linarith)

/-- A Banach space with large isometric reflections in the simultaneous centralizers of finite
families of vectors and operators refutes the universal affine minimality assertion. -/
theorem disprove_of_reflections [CompleteSpace V]
    (hr : ∀ (S : Finset V) (T : Finset (V →L[ℝ] V)), ∃ e : V ≃ₗᵢ[ℝ] V,
      (∀ v ∈ S, e v = v) ∧ (∀ t ∈ T, ∀ v, e (t v) = t (e v)) ∧
      ∃ z, ‖z‖ = 1 ∧ e z = -z) : ¬ RecentProgress3Part1.AffineGroupBanachSpaceIsMinimal := by
  intro h
  have hmin := h V inferInstance (Aff V) affineHomeo inferInstance (fun a b => ⟨rfl, fun _ => rfl⟩)
  have : T2Space (Aff V) := hmin.2.1
  exact not_minimal_of_large_centralizers rot.range affine_equi affine_center
    (bad_rotations hr) hmin

end TopologyByExample.OpenProblems.Solutions.TbeOp3296

end
end _Consolidated_019

-- Source: TbeOp3974/Minimal.lean
section _Consolidated_020

/-!
# Total minimality via a group word that truncates the rotation coordinates

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology DihedralGroup

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3974

private def restrictHom (F : Finset ℝ) : group →* (F → D) where
  toFun x i := x.val i.val
  map_one' := rfl
  map_mul' _ _ := rfl

private abbrev tail (F : Finset ℝ) := (restrictHom F).ker

private theorem mem_tail {F : Finset ℝ} {x : group} :
    x ∈ tail F ↔ ∀ i ∈ F, x.val i = 1 :=
  ⟨fun h i hi ↦ congrFun (show restrictHom F x = 1 from h) ⟨i, hi⟩,
    fun h ↦ funext fun i ↦ h i i.property⟩

private def switch (F : Finset ℝ) : group := by
  classical
  refine ⟨fun i ↦ if i ∈ F then 1 else t, ?_⟩
  have h (i : ℝ) : (if i ∈ F then (1 : D) else t) ∈ vertex := by
    split
    · exact vertex.one_mem
    · exact Or.inr rfl
  change {i | _}.Countable
  simp only [h, not_true_eq_false, ofPred_false, countable_empty]

private def word {H : Type*} [Group H] (k x : H) : H := (k * x * k⁻¹ * x⁻¹)⁻¹ * x

private theorem word_map {G H : Type*} [Group G] [Group H] (f : G →* H) (k x : G) :
    word (f k) (f x) = f (word k x) := by simp only [word, mul_inv_rev, inv_inv, map_mul, map_inv]

private theorem cut_inside (F : Finset ℝ) (x : group) {i : ℝ} (hi : i ∈ F) :
    (word (switch F) x).val i = x.val i := by
  change word (if i ∈ F then 1 else t) (x.val i) = x.val i
  simp only [word, hi, ↓reduceIte, one_mul, inv_one, mul_one, mul_inv_cancel]

private theorem cut_outside (F : Finset ℝ) (x : group) {i : ℝ} (hi : i ∉ F) :
    (word (switch F) x).val i ∈ vertex := by
  change word (if i ∈ F then 1 else t) (x.val i) ∈ vertex
  rw [ite_eq_right hi]
  exact (by decide : ∀ d : D, word t d = 1 ∨ word t d = t) _

private theorem open_tail {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    [T2Space H] (f : group →* H) (hf : Continuous f) (hs : Surjective f) (F : Finset ℝ) :
    IsOpen ((tail F).map f : Set H) := by
  let C := {x : group | ∀ i ∉ (∅ : Set ℝ), x.val i ∈ vertex} ∩ (tail F : Set group)
  have hct : Continuous (restrictHom F) := continuous_pi fun i ↦
    (continuous_apply i.val).comp continuous_subtypeVal
  have hclosed : IsClosed (tail F : Set group) :=
    (isClosed_singleton (x := (1 : F → D))).preimage hct
  have compactC : IsCompact C := (compact_box countable_empty).inter_right hclosed
  let W := word (f (switch F))
  have cont : Continuous W := by
    unfold W word
    fun_prop
  have eqn : ((tail F).map f : Set H) = W ⁻¹' (f '' C) := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      refine ⟨word (switch F) x, ⟨?_, ?_⟩, (word_map ..).symm⟩
      · intro i _
        by_cases hi : i ∈ F
        · rw [cut_inside _ _ hi, mem_tail.mp hx _ hi]
          exact vertex.one_mem
        · exact cut_outside _ _ hi
      · exact mem_tail.mpr fun i hi ↦ (cut_inside _ _ hi).trans (mem_tail.mp hx _ hi)
    · obtain ⟨x, rfl⟩ := hs y
      rintro ⟨c, hc, he⟩
      change f c = word (f (switch F)) (f x) at he
      rw [word_map] at he
      let z := x * (word (switch F) x)⁻¹
      have hz : z ∈ tail F := mem_tail.mpr fun i hi ↦ by
        change x.val i * ((word (switch F) x).val i)⁻¹ = 1
        simp only [cut_inside _ _ hi, mul_inv_cancel]
      refine ⟨z * c, (tail F).mul_mem hz hc.2, ?_⟩
      simp only [map_mul, map_inv, he, inv_mul_cancel_right, z]
  have := Subgroup.FiniteIndex.map_of_surjective (tail F) hs
  apply Subgroup.isOpen_of_isClosed_of_finiteIndex
  rw [eqn]
  exact (compactC.image hf).isClosed.preimage cont

/-- Every continuous surjective homomorphism from the group onto a Hausdorff topological
group is open. -/
theorem group_totallyMinimal : IsTotallyMinimalGroup group := by
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro H _ _ f hH hT hf hs
  apply IsTopologicalGroup.isOpenMap_iff_nhds_one.mpr
  intro U hU
  obtain ⟨V, hV, hVU⟩ := mem_map_iff_exists_image.mp hU
  obtain ⟨O, hO, hOV⟩ := (mem_nhds_subtype _ _ _).mp hV
  simp only [nhds_pi, Filter.mem_pi'] at hO
  obtain ⟨F, B, hB, hBO⟩ := hO
  apply mem_of_superset ((open_tail f hf hs F).mem_nhds ((tail F).map f).one_mem)
  rintro _ ⟨x, hx, rfl⟩
  apply hVU
  refine ⟨x, hOV (hBO ?_), rfl⟩
  intro i hi
  rw [mem_tail.mp hx i hi]
  exact mem_of_mem_nhds (hB i)

end TopologyByExample.OpenProblems.Solutions.TbeOp3974

end
end _Consolidated_020

-- Source: TbeOp3974/Properties.lean
section _Consolidated_021

/-!
# The dihedral-valued function group is metabelian and not compact

For the group `group` of functions `ℝ → D` (with `D` the dihedral group of order six) taking
values outside `{1, t}` at only countably many points, we show that it is metabelian in the sense
of `RecentProgress3Part1.IsMetabelianGroup` (every commutator has rotation coordinates, and
rotations commute), hence solvable, and that it is not compact: it is dense in the compact
product `ℝ → D` (a function is the limit of its truncations to finite sets) but does not contain
the constant function with value a nontrivial rotation.

The group was constructed by OpenAI's Codex (GPT-6.2 Astra) for `TBE-OP-3974`; the lemmas in
this file were written by Claude and checked by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology DihedralGroup

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3974

open RecentProgress3Part1

/-- The subgroup of functions in `group` all of whose values are rotations. -/
def rotationValued : Subgroup group where
  carrier := {x | ∀ i, x.val i ∈ rotations}
  one_mem' _ := rotations.one_mem
  mul_mem' hx hy i := rotations.mul_mem (hx i) (hy i)
  inv_mem' hx i := rotations.inv_mem (hx i)

private theorem coord_commutator (a b : group) (i : ℝ) :
    (a * b * a⁻¹ * b⁻¹).val i = a.val i * b.val i * (a.val i)⁻¹ * (b.val i)⁻¹ := rfl

/-- Every element of the first derived subgroup has rotation values. -/
theorem derivedSeriesSet_one_subset :
    derivedSeriesSet 1 group ⊆ (rotationValued : Set group) := by
  change ((Subgroup.closure _ : Subgroup group) : Set group) ⊆ _
  refine (Subgroup.closure_le rotationValued).mpr ?_
  rintro _ ⟨a, -, b, -, rfl⟩ i
  rw [coord_commutator]
  exact (by decide : ∀ u v : D, ∃ j, u * v * u⁻¹ * v⁻¹ = r j) (a.val i) (b.val i)

/-- The group is metabelian: its second derived subgroup is trivial. -/
theorem group_isMetabelianGroup : IsMetabelianGroup group := by
  change ((Subgroup.closure _ : Subgroup group) : Set group) = _
  refine Subset.antisymm ?_ (singleton_subset_iff.mpr (Subgroup.one_mem _))
  have h : Subgroup.closure {g : group | ∃ a ∈ derivedSeriesSet 1 group,
      ∃ b ∈ derivedSeriesSet 1 group, g = a * b * a⁻¹ * b⁻¹} ≤ ⊥ := by
    refine (Subgroup.closure_le ⊥).mpr ?_
    rintro _ ⟨a, ha, b, hb, rfl⟩
    rw [SetLike.mem_coe, Subgroup.mem_bot]
    apply Subtype.ext
    funext i
    rw [coord_commutator]
    obtain ⟨j, hj⟩ := derivedSeriesSet_one_subset ha i
    obtain ⟨k, hk⟩ := derivedSeriesSet_one_subset hb i
    rw [hj, hk]
    exact (by decide : ∀ j k : ZMod 3, r j * r k * (r j)⁻¹ * (r k)⁻¹ = 1) j k
  intro x hx
  exact (Subgroup.mem_bot.mp (h hx) : x = 1)

/-- The group is solvable. -/
theorem group_isSolvableGroup : IsSolvableGroup group := ⟨2, group_isMetabelianGroup⟩

/-- The group is not compact. -/
theorem group_not_compactSpace : ¬ CompactSpace group := by
  classical
  intro hc
  have hk := (isCompact_univ (X := group)).image continuous_subtypeVal
  rw [image_univ, Subtype.range_coe] at hk
  have hcl : IsClosed (group : Set (ℝ → D)) := hk.isClosed
  let f : ℝ → D := fun _ ↦ r 1
  let trunc (F : Finset ℝ) : ℝ → D := fun i ↦ if i ∈ F then f i else 1
  have hmem (F : Finset ℝ) : trunc F ∈ group := by
    apply F.finite_toSet.countable.mono
    intro i hi
    by_contra h
    exact hi (by simp only [show i ∉ F from h, ↓reduceIte, one_mem, trunc])
  have hlim : Tendsto trunc atTop (𝓝 f) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop {i}] with F hF
    simp only [Finset.singleton_subset_iff.mp hF, ↓reduceIte, trunc]
  have hf : f ∈ group := hcl.mem_of_tendsto hlim (Eventually.of_forall hmem)
  have hu : {i : ℝ | f i ∉ vertex} = univ := eq_univ_of_forall fun i h ↦ by
    change r 1 = 1 ∨ r 1 = t at h
    rcases h with h | h <;> exact absurd h (by decide)
  have hf' : {i : ℝ | f i ∉ vertex}.Countable := hf
  rw [hu] at hf'
  exact not_countable_univ hf'

end TopologyByExample.OpenProblems.Solutions.TbeOp3974

end
end _Consolidated_021

-- Source: TbeOp3286/Strict.lean
section _Consolidated_022

/-!
# Strict minimality of an ordered field as a one-dimensional vector space

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3286

private theorem zero_basis (K : Type*) [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    [TopologicalSpace K] [OrderTopology K] :
    (𝓝 (0 : K)).HasBasis (fun r : K ↦ 0 < r) (fun r ↦ {x : K | |x| < r}) := by
  simpa only [sub_zero] using nhds_basis_abs_sub_lt (0 : K)

private theorem continuous_coordinates {K V : Type} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] [TopologicalSpace K] [OrderTopology K] [AddCommGroup V]
    [TopologicalSpace V] [IsTopologicalAddGroup V] [T2Space V] (e : V ≃+ K)
    (hm : Continuous (fun p : K × V ↦ e.symm (p.1 * e p.2))) : Continuous e := by
  have h1 : e.symm 1 ≠ 0 := fun h ↦ (one_ne_zero (α := K)) (by simpa using congrArg e h)
  have hU : {e.symm 1}ᶜ ∈ 𝓝 (e.symm ((0 : K) * e 0)) := by
    simp only [zero_mul, map_zero]
    exact isClosed_singleton.isOpen_compl.mem_nhds (fun h ↦ h1 h.symm)
  have hp := hm.continuousAt (x := (0, 0)) hU
  obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.mp hp
  obtain ⟨r, hr, hrA⟩ := (zero_basis K).mem_iff.mp hA
  have bound (v : V) (hv : v ∈ B) : |e v| ≤ r⁻¹ := by
    by_contra! h
    have hpos := (inv_pos.mpr hr).trans h
    have hn : e v ≠ 0 := abs_pos.mp hpos
    have small : |(e v)⁻¹| < r := by
      rw [abs_inv]
      exact (inv_lt_comm₀ hpos hr).mpr h
    have ex := hAB (Set.mk_mem_prod (hrA small) hv)
    exact ex (by simp only [ne_eq, hn, not_false_eq_true, inv_mul_cancel₀, mem_singleton_iff])
  apply continuous_of_tendsto_nhds_zero e
  apply (zero_basis K).tendsto_right_iff.mpr
  intro δ hδ
  obtain ⟨c, hc, hcδ⟩ := exists_pos_mul_lt hδ r⁻¹
  have m : Continuous (fun v : V ↦ e.symm (c⁻¹ * e v)) :=
    hm.comp (continuous_const.prodMk continuous_id)
  have pre := m.continuousAt (x := 0) (by simpa only [map_zero, mul_zero] using hB)
  filter_upwards [pre] with v hv
  have h := bound _ hv
  simp only [AddEquiv.apply_symm_apply, abs_mul, abs_inv, abs_of_pos hc] at h
  have he : |e v| ≤ c * r⁻¹ := by
    calc |e v| = c * (c⁻¹ * |e v|) := by field_simp
         _ ≤ c * r⁻¹ := mul_le_mul_of_nonneg_left h hc.le
  exact he.trans_lt (by rwa [mul_comm])

/-- Scalar multiplication by an order-topologized field detects its usual topology on
any Hausdorff one-dimensional topological vector space. -/
theorem ordered_strict (K : Type) [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    [t : TopologicalSpace K] [OrderTopology K]
    (t' : TopologicalSpace K) (hle : t ≤ t') (ht : @T2Space K t')
    (ha : @Continuous (K × K) K (@instTopologicalSpaceProd K K t' t') t' (fun p ↦ p.1 + p.2))
    (hn : @Continuous K K t' t' (fun x ↦ -x))
    (hm : @Continuous (K × K) K (@instTopologicalSpaceProd K K t t') t' (fun p ↦ p.1 * p.2)) :
    t' = t := by
  let top : @IsTopologicalAddGroup K t' _ :=
    { toContinuousAdd := ⟨ha⟩, toContinuousNeg := ⟨hn⟩ }
  have back := @continuous_coordinates K K _ _ _ t _ _ t' top ht (AddEquiv.refl K) hm
  exact le_antisymm (continuous_id_iff_le.mp back) hle

end TopologyByExample.OpenProblems.Solutions.TbeOp3286

end
end _Consolidated_022

-- Source: WeakDimension/Screening.lean
section _Consolidated_023

/-!
# Disjoint selections without compactness

An open selection assigns pairwise disjoint open subsets to the members of each cover.
The union over all covers must be the whole space. In a metrizable space the selections
on a subspace can be enlarged to disjoint open sets of the ambient space within each row.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

universe u v

variable {X : Type u} [TopologicalSpace X] {ι : ℕ → Type v}

/-- Each row covers the space, with no bound on the size of the index type. -/
def Rows (U : ∀ n, ι n → Set X) : Prop :=
  ∀ n, (∀ i, IsOpen (U n i)) ∧ ∀ x, ∃ i, x ∈ U n i

/-- An open refinement in which selections in the same row are disjoint. -/
def Screens (U : ∀ n, ι n → Set X) : Prop :=
  ∃ V : ∀ n, ι n → Set X, (∀ n i, IsOpen (V n i) ∧ V n i ⊆ U n i) ∧
    (∀ n, Pairwise (fun i j ↦ Disjoint (V n i) (V n j))) ∧ ∀ x, ∃ n i, x ∈ V n i

/-- Group the disjoint sets in each refinement according to a chosen parent. -/
theorem screens_of_propertyC (h : IsCSpace X) {U : ∀ n, ι n → Set X}
    (ho : Rows U) : Screens U := by
  obtain ⟨W, hw, hc⟩ := h (fun n ↦ range (U n)) fun n ↦ by
    refine ⟨?_, eq_univ_of_forall fun x ↦ ?_⟩
    · rintro _ ⟨i, rfl⟩
      exact (ho n).1 i
    · obtain ⟨i, hi⟩ := (ho n).2 x
      exact mem_sUnion.mpr ⟨_, mem_range_self i, hi⟩
  have parent (n : ℕ) (w : W n) : ∃ i, w.val ⊆ U n i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := ((hw n).1 _ w.property).2
    exact ⟨i, hi⟩
  choose p hp using parent
  refine ⟨fun n i ↦ ⋃ w : W n, ⋃ _ : p n w = i, w.val, ?_, ?_, ?_⟩
  · intro n i
    refine ⟨isOpen_iUnion fun w ↦ isOpen_iUnion fun _ ↦ ((hw n).1 _ w.property).1, ?_⟩
    exact iUnion₂_subset fun w e ↦ e ▸ hp n w
  · intro n i j hne
    refine disjoint_left.mpr fun x hi hj ↦ ?_
    obtain ⟨v, rfl, hx⟩ := mem_iUnion₂.mp hi
    obtain ⟨w, rfl, hy⟩ := mem_iUnion₂.mp hj
    exact disjoint_left.mp ((hw n).2 v.property w.property
      (fun e ↦ hne (congrArg (p n) (Subtype.ext e)))) hx hy
  · intro x
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ n, ⋃₀ W n)
    obtain ⟨w, hw, hx⟩ := mem_sUnion.mp hn
    exact ⟨n, p n ⟨w, hw⟩, mem_iUnion₂.mpr ⟨⟨w, hw⟩, rfl, hx⟩⟩

/-- To prove property C, it suffices to handle open covers indexed in the universe
of the space. -/
theorem propertyC_of_screens
    (h : ∀ {κ : ℕ → Type u} (U : ∀ n, κ n → Set X), Rows U → Screens U) :
    IsCSpace X := by
  intro U hu
  have ho : Rows (fun n (i : U n) ↦ i.val) := by
    intro n
    refine ⟨fun i ↦ (hu n).1 _ i.property, fun x ↦ ?_⟩
    obtain ⟨v, hv, hx⟩ := mem_sUnion.mp ((hu n).2.symm ▸ mem_univ x : x ∈ ⋃₀ U n)
    exact ⟨⟨v, hv⟩, hx⟩
  obtain ⟨V, hv, hd, hc⟩ := h _ ho
  refine ⟨fun n ↦ range (V n), fun n ↦ ⟨?_, ?_⟩, eq_univ_of_forall fun x ↦ ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨(hv n i).1, _, i.property, (hv n i).2⟩
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
    exact hd n (fun e ↦ hne (congrArg (V n) e))
  · obtain ⟨n, i, hi⟩ := hc x
    exact mem_iUnion.mpr ⟨n, mem_sUnion.mpr ⟨_, mem_range_self i, hi⟩⟩

/-- Thicken a disjoint family in a subspace by assigning a point to a member only
when it is closer to that member than to the rest of the subspace. -/
theorem extend_row [MetrizableSpace X] {I : Type v} {S : Set X}
    {U : I → Set X} (hu : ∀ i, IsOpen (U i)) (V : I → Set S)
    (hv : ∀ i, IsOpen (V i) ∧ V i ⊆ Subtype.val ⁻¹' U i)
    (hd : Pairwise fun i j ↦ Disjoint (V i) (V j)) :
    ∃ W : I → Set X, (∀ i, IsOpen (W i) ∧ W i ⊆ U i ∧ V i ⊆ Subtype.val ⁻¹' W i) ∧
      Pairwise fun i j ↦ Disjoint (W i) (W j) := by
  let := metrizableSpaceMetric X
  let A (i : I) := Subtype.val '' V i
  let B (i : I) := Subtype.val '' (V i)ᶜ
  let W (i : I) := U i ∩ {x | Metric.infEDist x (A i) < Metric.infEDist x (B i)}
  refine ⟨W, fun i ↦ ⟨(hu i).inter (isOpen_lt Metric.continuous_infEDist
    Metric.continuous_infEDist), inter_subset_left, ?_⟩, ?_⟩
  · intro x hx
    refine ⟨(hv i).2 hx, ?_⟩
    have ha := Metric.mem_closure_iff_infEDist_zero.mp
      (subset_closure (show x.val ∈ A i from ⟨x, hx, rfl⟩))
    change Metric.infEDist x.val (A i) < Metric.infEDist x.val (B i)
    rw [ha, Metric.infEDist_pos_iff_notMem_closure]
    obtain ⟨O, ho, he⟩ := isOpen_induced_iff.mp (hv i).1
    intro h
    obtain ⟨_, hO, y, hy, rfl⟩ := mem_closure_iff.mp h O ho
      (show x ∈ Subtype.val ⁻¹' O by rwa [he])
    exact hy (he ▸ (show y ∈ Subtype.val ⁻¹' O from hO))
  · have sub {i j : I} (hne : i ≠ j) : A i ⊆ B j :=
      image_mono fun _ hx ↦ disjoint_left.mp (hd hne) hx
    intro i j hne
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    exact (not_lt_of_ge (Metric.infEDist_anti (x := x) (sub hne)))
      (hx.2.trans_le ((Metric.infEDist_anti (sub hne.symm)).trans hy.2.le))

end TopologyByExample.OpenProblems.CoverTests

end
end _Consolidated_023

-- Source: TbeOp2432.lean
section _Consolidated_024

/-!
# TBE-OP-2432: no non-discrete locally minimal topology on the countable Boolean group

Problem TBE-OP-2432 (Question 7.35(a) of Dikranjan and Megrelishvili, *Minimality conditions in
topological groups*, in *Recent Progress in General Topology III*, Ch. 6, p. 301, recording a
question of Außenhofer, Chasco, Dikranjan and Domínguez) asks whether the countably infinite
Boolean group `⨁_{n : ℕ} ℤ/2ℤ` admits a non-discrete Hausdorff locally minimal group topology.
The answer is no:

* D. Peng, *Countably infinite bounded abelian groups admit no non-discrete locally minimal
  group topologies*, arXiv:1912.12764 (2019), preprint, Theorem 1 (read in full).

The Lean proof is not Peng's: it is the agents' own elementary argument for countable groups of
prime exponent, `LocallyMinimal.discreteTopology_of_isLocallyMinimalGroup` (see the module
docstring of `TopologyByExample.OpenProblems.Solutions.LocallyMinimal.Bounded`).
Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2432

open TopologyByExample.OpenProblems

/-- The countably infinite Boolean group admits no non-discrete locally minimal group
topology. -/
theorem disproved :
    ¬ RecentProgress3Part1.CountableBooleanGroupAdmitsNondiscreteLocallyMinimalTopology :=
  LocallyMinimal.not_exists_nondiscrete Nat.prime_two

end TopologyByExample.OpenProblems.Solutions.TbeOp2432

end
end _Consolidated_024

-- Source: TbeOp0149.lean
section _Consolidated_025

/-!
# A compact Hausdorff countable dense homogeneous space that is not metrizable

The double arrow space over an uncountable tail-saturated `λ′`-set of binary sequences without
eventually constant members is compact, Hausdorff, separable and countable dense homogeneous,
and not metrizable. The construction follows Hernández-Gutiérrez, Hrušák and van Mill; the
`λ′`-set comes from a Hausdorff gap.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0149

open TopologyByExample.OpenProblems

/-- In ZFC there is a compact Hausdorff countable dense homogeneous space that is not
metrizable. -/
theorem proved : RecentProgress3Part1.ZfcCompactCdhNonMetrizable := by
  obtain ⟨Y, hs, hY, hL, hc⟩ := exists_good_set
  refine ⟨Space Y, inferInstance, inferInstance, inferInstance,
    ⟨separableSpace hY, fun D₁ D₂ h₁ hd₁ h₂ hd₂ ↦ ?_⟩, not_metrizableSpace hc⟩
  exact match_dense hs hY hL hd₁ h₁ hd₂ h₂

end TopologyByExample.OpenProblems.Solutions.TbeOp0149

end
end _Consolidated_025
