/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Solutions.TbeOp0898.Completion
import TopologyByExample.OpenProblems.Solutions.TbeOp3236
import TopologyByExample.OpenProblems.Solutions.CompactAbelian.SeparableQuotientDense
import Mathlib.GroupTheory.FreeGroup.Reduce

/-!
# A free ultrafilter guaranteeing convergent sequences in infinite p-compact groups

We answer Tomita's Problem S24, Pearl (ed.), *Problems from Topology Proceedings*
(2003), p. 56.

Suppose each free ultrafilter p has an infinite p-compact group Gₚ with no
nontrivial convergent sequence. In the product of their compact completions
choose a countable sequence injective in every coordinate. Closing the subgroup
it generates gives a separable compact group B. This group is dyadic.

Inside B choose a dense set D of size at most continuum such that each sequence
in D has a convergent subsequence in B. For this take images of finite-support
points of a Cantor cube, as in the dyadic sequence proof in the project's
CompactHausdorffTransfers. Adjoin one such subsequential limit per sequence.

The Hewitt–Marczewski–Pondiczery theorem gives one free ultrafilter p such
that all the chosen points and limits are p-limits of words in our generators.
Consequently their projections to the compact completion of Gₚ lie in Gₚ.
The projection of D is infinite by density, giving the desired contradiction.

This proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section
open Set Filter Cardinal Topology TopologicalSpace Function
namespace TopologyByExample.OpenProblems.Solutions.Tomita
open TopologyByExample.SetTheory PearlTopologyProceedings1

section Cube

/-- Points supported on finite sets suffice to meet every open set. -/
private theorem finite_point {ι : Type} {U : Set (ι → Bool)} (ho : IsOpen U) (h : U.Nonempty) :
    ∃ z ∈ U, {i | z i = true}.Finite := by
  classical
  obtain ⟨x, hx⟩ := h
  obtain ⟨S, V, hV, hS⟩ := isOpen_pi_iff.mp ho x hx
  let z (i : ι) := if i ∈ S then x i else false
  refine ⟨z, hS ?_, S.finite_toSet.subset ?_⟩
  · intro i hi
    simpa only [z, Finset.mem_coe.mp hi, ite_true] using (hV i hi).2
  · intro i hi
    by_contra hn
    change i ∉ S at hn
    exact Bool.false_ne_true (by simpa only [z, hn, ite_false, mem_ofPred_eq] using hi)

/-- The supports of a sequence together use only countably many coordinates. -/
private theorem finite_subseq {ι : Type} (d : ℕ → ι → Bool)
    (hd : ∀ n, {i | d n i = true}.Finite) :
    ∃ z : ι → Bool, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (d ∘ φ) atTop (𝓝 z) := by
  classical
  let J := ⋃ n, {i | d n i = true}
  have : Countable J := (countable_iUnion fun n ↦ (hd n).countable).to_subtype
  let g : ℕ → J → Bool := fun n i ↦ d n i.val
  obtain ⟨z, _, φ, hφ, ht⟩ := isSeqCompact_univ (x := g) fun _ ↦ trivial
  refine ⟨fun i ↦ if hi : i ∈ J then z ⟨i, hi⟩ else false, φ, hφ, tendsto_pi_nhds.mpr ?_⟩
  intro i
  by_cases hi : i ∈ J
  · rw [dite_eq_left hi]
    exact tendsto_pi_nhds.mp ht ⟨i, hi⟩
  · rw [dite_eq_right hi]
    have hz (n : ℕ) : d n i = false := Bool.eq_false_iff.mpr fun h ↦
      hi (mem_iUnion.mpr ⟨n, h⟩)
    simp only [comp_apply, hz]
    exact tendsto_const_nhds

/-- The interiors of closures of subsets of the dense sequence form a base.
Choose a finite-support representative over each nonempty basic open set. -/
private theorem dense_points {B : Type} [TopologicalSpace B] [RegularSpace B]
    (d : ℕ → B) (hd : DenseRange d) {ι : Type} (f : (ι → Bool) → B)
    (hf : Continuous f) (hs : Surjective f) :
    ∃ a : Set ℕ → B, DenseRange a ∧ ∀ s : ℕ → Set ℕ, ∃ z : B, ∃ φ : ℕ → ℕ,
      StrictMono φ ∧ Tendsto (fun n ↦ a (s (φ n))) atTop (𝓝 z) := by
  classical
  let U (A : Set ℕ) := interior (closure (d '' A))
  have aux (A : Set ℕ) : ∃ z : ι → Bool, {i | z i = true}.Finite ∧
      ((U A).Nonempty → f z ∈ U A) := by
    by_cases h : (U A).Nonempty
    · obtain ⟨z, hz, hfin⟩ := finite_point (isOpen_interior.preimage hf)
        (h.preimage' (fun y _ ↦ hs y))
      exact ⟨z, hfin, fun _ ↦ hz⟩
    · exact ⟨fun _ ↦ false, by simp, fun ha ↦ (h ha).elim⟩
  choose w hw hmem using aux
  refine ⟨f ∘ w, ?_, ?_⟩
  · intro b
    apply mem_closure_iff.mpr
    intro V hV hb
    obtain ⟨F, hbF, hF, hfV⟩ := exists_mem_nhds_isClosed_subset (hV.mem_nhds hb)
    obtain ⟨W, hWF, hW, hbW⟩ := mem_nhds_iff.mp hbF
    have hwV := (closure_minimal hWF hF).trans hfV
    let A := d ⁻¹' W
    have hW' : W ⊆ U A := by
      apply interior_maximal _ hW
      unfold A
      rw [image_preimage_eq_inter_range]
      exact fun y hy ↦ hW.inter_closure ⟨hy, hd y⟩
    exact ⟨_, hwV (closure_mono (image_preimage_subset d W)
      (interior_subset (hmem A ⟨b, hW' hbW⟩))), mem_range_self A⟩
  · intro s
    obtain ⟨z, φ, hφ, ht⟩ := finite_subseq (w ∘ s) fun n ↦ hw _
    exact ⟨f z, φ, hφ, (hf.tendsto z).comp ht⟩

end Cube

/-- A single free ultrafilter suffices for the prescribed continuum many limits. -/
private theorem common_filter {B : Type} [TopologicalSpace B] (d : ℕ → B) (hd : DenseRange d)
    (L : (ℕ → Set ℕ) → B) :
    ∃ p : BetaNatRemainder, ∀ i, ∃ t : ℕ → ℕ, Tendsto (d ∘ t) (p.val : Filter ℕ) (𝓝 (L i)) := by
  classical
  let I := ℕ → Set ℕ
  have hI : #I ≤ #(ℕ → Bool) := by
    unfold I
    rw [mk_arrow, mk_arrow, mk_set, mk_bool, mk_nat, lift_id, lift_id, lift_id,
      ← power_mul, aleph0_mul_aleph0]
  obtain ⟨e⟩ := hI
  have : SeparableSpace (I → ℕ) := CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨g, hg⟩ := exists_dense_seq (I → ℕ)
  let a := fun n : ℕ ↦ Pi.map (fun _ : I ↦ d) (g n)
  have ha : DenseRange a :=
    (DenseRange.piMap (f := fun _ : I ↦ d) (fun _ ↦ hd)).comp hg
      (continuous_pi fun i ↦ continuous_of_discreteTopology.comp (continuous_apply i))
  let b (n : ℕ) := a (Nat.unpair n).1
  have hlim : MapClusterPt L cofinite b := by
    apply mapClusterPt_iff_frequently.mpr
    intro U hU
    obtain ⟨V, hVU, hV, hv⟩ := mem_nhds_iff.mp hU
    obtain ⟨m, hm⟩ := ha.exists_mem_open hV ⟨L, hv⟩
    apply frequently_cofinite_iff_infinite.mpr
    have hi : Injective (Nat.pair m) := by
      intro i j h
      simpa using congrArg (fun t ↦ (Nat.unpair t).2) h
    apply (infinite_range_of_injective hi).mono
    rintro _ ⟨n, rfl⟩
    simpa [b] using hVU hm
  obtain ⟨p, hp, ht⟩ := mapClusterPt_iff_ultrafilter.mp hlim
  exact ⟨⟨p, hp⟩, fun i ↦ ⟨fun n ↦ g (Nat.unpair n).1 i, tendsto_pi_nhds.mp ht i⟩⟩

private def Reach {B : Type} [TopologicalSpace B] (p : BetaNatRemainder)
    (d : FreeGroup ℕ → B) (x : B) : Prop :=
  ∃ t : ℕ → FreeGroup ℕ, Tendsto (d ∘ t) (p.val : Filter ℕ) (𝓝 x)

/-- The image of the free group gives a dense sequence. The same ultrafilter
reaches every selected point and every selected subsequential limit. -/
private theorem rich_filter {B : Type} [Group B] [TopologicalSpace B] [IsTopologicalGroup B]
    [CompactSpace B] [T2Space B] (d : FreeGroup ℕ → B) (hd : DenseRange d) :
    ∃ (p : BetaNatRemainder) (a : Set ℕ → B), DenseRange a ∧ (∀ i, Reach p d (a i)) ∧
      ∀ s : ℕ → Set ℕ, ∃ z : B, Reach p d z ∧
        ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (fun n ↦ a (s (φ n))) atTop (𝓝 z) := by
  have : Countable (FreeGroup ℕ) := FreeGroup.toWord_injective.countable
  obtain ⟨w, hw⟩ := exists_surjective_nat (FreeGroup ℕ)
  have hd' : DenseRange (d ∘ w) := by
    unfold DenseRange
    rw [range_comp, hw.range_eq, image_univ]
    exact hd
  have hdy := TbeOp3236.proved B univ continuous_mul inferInstance
    isCompact_univ univ_nonempty isOpen_univ.isGδ
  obtain ⟨ι, g, hg, hgs⟩ := hdy.out.2.2.resolve_left (fun h ↦ h.false ⟨1, mem_univ _⟩)
  obtain ⟨a, ha, hs⟩ := dense_points (d ∘ w) hd' (Subtype.val ∘ g)
    (continuous_subtypeVal.comp hg) (fun y ↦ by
      obtain ⟨x, hx⟩ := hgs ⟨y, mem_univ _⟩
      exact ⟨x, congrArg Subtype.val hx⟩)
  choose L φ hφ ht using hs
  obtain ⟨p, hp⟩ := common_filter (d ∘ w) hd' L
  have hL (s) : Reach p d (L s) := by
    obtain ⟨t, ht⟩ := hp s
    exact ⟨w ∘ t, ht⟩
  refine ⟨p, a, ha, fun i ↦ ?_, fun s ↦ ⟨_, hL s, _, hφ s, ht s⟩⟩
  have he : a i = L (fun _ ↦ i) := tendsto_nhds_unique tendsto_const_nhds (ht (fun _ ↦ i))
  exact he.symm ▸ hL (fun _ ↦ i)

/-- A counterexample group embeds in a compact group. All p-limits of sequences
of words still belong to the embedded copy of the original group. -/
private theorem counterexample (H : PearlS24EveryUltrafilterPCompactGroupNoConvSeq)
    (p : BetaNatRemainder) :
    ∃ (K : Type) (_ : Group K) (_ : TopologicalSpace K) (_ : IsTopologicalGroup K)
      (_ : CompactSpace K) (_ : T2Space K) (f : FreeGroup ℕ →* K),
      Injective (f ∘ FreeGroup.of) ∧
        ∀ (u : ℕ → K) (z : K), (∀ n, Reach p f (u n)) → Reach p f z →
          Tendsto u atTop (𝓝 z) → ¬ Injective u := by
  obtain ⟨G, _, _, _, _, _, hp, hn⟩ := H p.val p.property
  have hc : CountablyCompactSpace G := by
    refine isCountablyCompact_univ_iff.mp (IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_)
    obtain ⟨z, hz⟩ := hp u
    exact ⟨z, mem_univ _, mapClusterPt_iff_ultrafilter.mpr
      ⟨p.val, Nat.cofinite_eq_atTop ▸ p.property, hz⟩⟩
  obtain ⟨K, _, _, _, _, _, i, hi, _⟩ := TbeOp0898.exists_compact_completion G
  let g := Infinite.natEmbedding G
  let F : FreeGroup ℕ →* G := FreeGroup.lift g
  let f := i.comp F
  have hmem (x : K) (hx : Reach p f x) : ∃ y, i y = x := by
    obtain ⟨t, ht⟩ := hx
    obtain ⟨y, hy⟩ := hp (F ∘ t)
    exact ⟨y, tendsto_nhds_unique ((hi.continuous.tendsto y).comp hy) ht⟩
  refine ⟨K, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, f,
    ?_, fun u z hu hz ht hinj ↦ ?_⟩
  · intro n m he
    apply g.injective
    apply hi.injective
    simpa only [f, F, comp_apply, MonoidHom.comp_apply, FreeGroup.lift_apply_of] using he
  · choose v hv using fun n ↦ hmem _ (hu n)
    obtain ⟨y, rfl⟩ := hmem _ hz
    have he : i ∘ v = u := funext hv
    rw [← he] at ht hinj
    exact hn ⟨⟨v, y, Injective.of_comp hinj, hi.tendsto_nhds_iff.mpr ht⟩⟩

/-- A continuous map with infinite image takes infinitely many distinct values
on every dense set, provided the target is Hausdorff. -/
private theorem choose_distinct {B K : Type} [TopologicalSpace B] [TopologicalSpace K] [T2Space K]
    (a : Set ℕ → B) (ha : DenseRange a) (π : B → K) (hπ : Continuous π)
    (h : (range π).Infinite) :
    ∃ s : ℕ → Set ℕ, Injective (fun n ↦ π (a (s n))) := by
  have hinf : (range (π ∘ a)).Infinite := by
    intro hfin
    apply h
    refine hfin.subset ?_
    rw [← hfin.isClosed.closure_eq, range_comp]
    rintro _ ⟨b, rfl⟩
    exact image_closure_subset_closure_image hπ ⟨b, ha b, rfl⟩
  let e := hinf.natEmbedding
  choose s hs using fun n ↦ (e n).property
  exact ⟨s, fun i j hij ↦ e.injective (Subtype.ext ((hs i).symm.trans (hij.trans (hs j))))⟩

/-- TBE-OP-1159. Some free ultrafilter p forces a nontrivial convergent
sequence in every infinite Hausdorff p-compact group. -/
theorem op1159 : ¬ PearlS24EveryUltrafilterPCompactGroupNoConvSeq := by
  classical
  intro H
  choose K gK tK hK cK sK f hf using counterexample H
  let F : FreeGroup ℕ →* ∀ p, K p := MonoidHom.pi f
  let B := F.range.topologicalClosure
  have : CompactSpace B :=
    isCompact_iff_compactSpace.mp F.range.isClosed_topologicalClosure.isCompact
  let d : FreeGroup ℕ → B := inclusion subset_closure ∘ rangeFactorization F
  have hd : DenseRange d :=
    ((denseRange_inclusion_iff subset_closure).2 subset_rfl).comp
      rangeFactorization_surjective.denseRange (continuous_inclusion subset_closure)
  obtain ⟨p, a, ha, hra, hs⟩ := rich_filter d hd
  let π : B → K p := fun b ↦ b.val p
  have hπ : Continuous π := (continuous_apply p).comp continuous_subtypeVal
  have hinf : (range π).Infinite :=
    (infinite_range_of_injective (hf p).1).mono (by
      rintro _ ⟨n, rfl⟩
      exact ⟨d (FreeGroup.of n), rfl⟩)
  obtain ⟨s, hinj⟩ := choose_distinct a ha π hπ hinf
  obtain ⟨z, hz, φ, hφ, ht⟩ := hs s
  have hr (x : B) (hx : Reach p d x) : Reach p (f p) (π x) := by
    obtain ⟨t, ht⟩ := hx
    exact ⟨t, (hπ.tendsto x).comp ht⟩
  exact (hf p).2 (fun n ↦ π (a (s (φ n)))) (π z) (fun _ ↦ hr _ (hra _)) (hr z hz)
    ((hπ.tendsto z).comp ht) (hinj.comp hφ.injective)

end TopologyByExample.OpenProblems.Solutions.Tomita
