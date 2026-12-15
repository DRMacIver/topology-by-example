/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.OpenProblems.Solutions.TbeOp0898.Completion
import Mathlib.Topology.Algebra.Group.Quotient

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
    simpa using hc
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
      (show k * (k⁻¹ * f d) ∈ O by simpa)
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
        simp [hi]
      · simp [hji]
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
      simp
    · simp [Pi.mulSingle_eq_of_ne h]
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
        · simp [y, hi]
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
    map_one' := Subtype.ext (by ext; simp [D])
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
  simpa using hi U hU

end
end TopologyByExample.OpenProblems.Solutions.ClosedEmbedding
