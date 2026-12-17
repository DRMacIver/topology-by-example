/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SlalomChain
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Data.Set.Card
public import Mathlib.Topology.InductiveDimension.Functions
public import TopologyByExample.Theorems.LeafBundle008
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin011
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin038
public import TopologyByExample.Theorems.SparseTwin042
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.TinyBundle014
public import TopologyByExample.Theorems.TinyBundle020

/-!
# A slalom compactum

Take the closure of the membership bits and inclusion tests of small slaloms, adapting
Todorčević's construction as presented by Borodulin-Nadzieja and Inamdar, *Measures and
slaloms*, §3. Small slaloms agreeing on sufficiently long heads can be united, giving
the countable chain condition. A countable dense set would bound the test chain. Over
fixed membership bits, the true tests form an initial segment of the eligible tests,
so the fibers are scattered and have cardinality at most the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace

namespace TopologyByExample.SlalomChain

/-- The ambient binary cube records countably many memberships and all inclusion tests. -/
abbrev Cube := ((ℕ × ℕ) ⊕ Index) → Bool

open Classical in
/-- Membership and inclusion bits for a small slalom. -/
def bits (A : SmallSlalom) : Cube
  | .inl (n, i) => decide (i ∈ A.val n)
  | .inr a => decide ((chain a).val ≤ A.val)

/-- The closure of the slalom codes. -/
def Space : Set Cube := closure (range bits)

instance : CompactSpace Space := isCompact_iff_compactSpace.mp isClosed_closure.isCompact

private theorem stable (x : Space) (i : (ℕ × ℕ) ⊕ Index) :
    ∀ᶠ y : Cube in 𝓝 x.val, y i = x.val i :=
  (continuous_apply i).continuousAt.eventually
    ((isOpen_discrete {x.val i}).mem_nhds (mem_singleton _))

private def row (x : Space) (n : ℕ) := {i | x.val (.inl (n, i)) = true}

private theorem row_bound (x : Space) (n : ℕ) (s : Finset ℕ) (h : ∀ i ∈ s, i ∈ row x n) :
    s.card ≤ n := by
  have he : ∀ᶠ y : Cube in 𝓝 x.val, ∀ i ∈ s, y (.inl (n, i)) = true :=
    (eventually_all_finset s).mpr fun i hi ↦ (stable x _).mono fun _ hy ↦ hy.trans (h i hi)
  obtain ⟨_, ⟨A, rfl⟩, ha⟩ := ((mem_closure_iff_frequently.mp x.property).and_eventually he).exists
  exact (Finset.card_le_card (show s ⊆ A.val n from
    fun i hi ↦ by simpa [bits] using ha i hi)).trans (A.property.1 n)

private theorem finite_row (x : Space) (n : ℕ) : (row x n).Finite := by
  by_contra h
  obtain ⟨s, hs, hf, hn⟩ := Set.Infinite.exists_subset_ncard_eq h (n + 1)
  have he := row_bound x n hf.toFinset fun i hi ↦ hs (hf.mem_toFinset.mp hi)
  rw [← ncard_eq_toFinset_card _ hf, hn] at he
  exact Nat.not_succ_le_self _ he

private theorem included (x : Space) {a : Index} (h : x.val (.inr a) = true)
    (n i : ℕ) (hi : i ∈ (chain a).val n) : i ∈ row x n := by
  have he := (stable x (.inr a)).and (stable x (.inl (n, i)))
  obtain ⟨_, ⟨B, rfl⟩, h1, h2⟩ :=
    ((mem_closure_iff_frequently.mp x.property).and_eventually he).exists
  have hsub : (chain a).val ≤ B.val := by simpa [bits] using h1.trans h
  exact h2.symm.trans (by simpa [bits] using hsub n hi)

/-- Every countable family misses a nonempty open inclusion test. -/
theorem not_separable : ¬SeparableSpace Space := by
  intro _
  obtain ⟨S, hs, hd⟩ := exists_countable_dense Space
  have : Countable S := hs.to_subtype
  let B (x : S) (n : ℕ) := (finite_row x.val n).toFinset
  obtain ⟨a, ha⟩ := escape B fun x n ↦ row_bound _ _ _ fun i hi ↦
    (finite_row x.val n).mem_toFinset.mp hi
  let V : Set Space := {x | x.val (.inr a) = true}
  have hc : Continuous (fun x : Space ↦ x.val (.inr a)) :=
    (continuous_apply _).comp continuous_subtypeVal
  have hv : IsOpen V := (isOpen_discrete {true}).preimage hc
  obtain ⟨x, hx, hxs⟩ := hd.inter_open_nonempty V hv
    ⟨⟨bits (chain a), subset_closure (mem_range_self _)⟩, by simp [V, bits]⟩
  exact ha ⟨x, hxs⟩ fun n i hi ↦ (finite_row x n).mem_toFinset.mpr (included x hx n i hi)


private def point (A : SmallSlalom) : Space := ⟨bits A, subset_closure (mem_range_self A)⟩

instance : Nonempty Space :=
  ⟨point ⟨fun _ ↦ ∅, fun _ ↦ by simp, fun _ ↦ Eventually.of_forall fun _ ↦ by simp⟩⟩

private def Agrees (A B : SmallSlalom) (N : ℕ) :=
  ∀ n < N, A.val n = B.val n

private theorem good_head (A : SmallSlalom) (U : Set Space) (ho : IsOpen U) (ha : point A ∈ U) :
    ∃ N : ℕ, (∀ n ≥ N, 2 * (A.val n).card ≤ n) ∧
      ∀ B : SmallSlalom, A.val ≤ B.val → Agrees A B N → point B ∈ U := by
  obtain ⟨N, hn⟩ := eventually_atTop.mp (A.property.2 2)
  by_contra! h
  choose B hB he hnU using fun k ↦ h (max k N)
    (fun n hn' ↦ hn n ((le_max_right k N).trans hn'))
  have ht : Tendsto (fun k ↦ point (B k)) atTop (𝓝 (point A)) := by
    rw [tendsto_subtype_rng, tendsto_pi_nhds]
    rintro (⟨n, i⟩ | a)
    · apply tendsto_nhds_of_eventually_eq
      filter_upwards [eventually_gt_atTop n] with k hk
      simp [point, bits, he k n (lt_of_lt_of_le hk (le_max_left k N))]
    · apply tendsto_nhds_of_eventually_eq
      by_cases hsub : (chain a).val ≤ A.val
      · exact Eventually.of_forall fun k ↦ by simp [point, bits, hsub, hsub.trans (hB k)]
      obtain ⟨n, hn⟩ := not_forall.mp (show ¬∀ n, (chain a).val n ≤ A.val n from hsub)
      filter_upwards [eventually_gt_atTop n] with k hk
      have hb : ¬(chain a).val ≤ (B k).val := fun hh ↦
        hn ((he k n (lt_of_lt_of_le hk (le_max_left k N))).symm ▸ hh n)
      simp [point, bits, hsub, hb]
  obtain ⟨k, hk⟩ := (ht.eventually (ho.mem_nhds ha)).exists
  exact hnU k hk

private theorem merge (A B : SmallSlalom) {N : ℕ} (ha : ∀ n ≥ N, 2 * (A.val n).card ≤ n)
    (hb : ∀ n ≥ N, 2 * (B.val n).card ≤ n) (he : Agrees A B N) :
    ∃ C : SmallSlalom, A.val ≤ C.val ∧ B.val ≤ C.val ∧ Agrees A C N ∧ Agrees B C N := by
  let C (n : ℕ) := A.val n ∪ B.val n
  have hc : Narrow C := by
    intro n
    by_cases hn : n < N
    · simpa [C, he n hn] using B.property.1 n
    apply (Finset.card_union_le _ _).trans
    have := ha n (not_lt.mp hn)
    have := hb n (not_lt.mp hn)
    omega
  have ht : Thin C := by
    intro k
    filter_upwards [A.property.2 (2 * k), B.property.2 (2 * k)] with n hA hB
    apply (Nat.mul_le_mul_left k (Finset.card_union_le _ _)).trans
    rw [mul_add]
    rw [mul_assoc] at hA hB
    omega
  refine ⟨⟨C, hc, ht⟩, fun _ ↦ Finset.subset_union_left, fun _ ↦ Finset.subset_union_right,
    fun n hn ↦ ?_, fun n hn ↦ ?_⟩ <;> simp [C, he n hn]

/-- Open sets can be coloured by countably many finite heads so equal colours intersect. -/
theorem ccc : ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  intro S ho hd
  have dense : DenseRange point := by
    intro x
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    exact closure_mono (show range bits ⊆ Subtype.val '' range point by
      rintro _ ⟨A, rfl⟩
      exact ⟨_, mem_range_self A, rfl⟩) x.property
  choose A ha using fun s : S ↦ dense.exists_mem_open (ho s.val s.property).1
    (ho s.val s.property).2
  choose N hN hg using fun s : S ↦ good_head (A s) s.val (ho s.val s.property).1 (ha s)
  let color (s : S) : Σ n : ℕ, Fin n → Finset ℕ := ⟨N s, fun i ↦ (A s).val i⟩
  suffices Function.Injective color from
    countable_coe_iff.mp (Function.Injective.countable this)
  intro s t hst
  have hn : N s = N t := congrArg Sigma.fst hst
  have he : Agrees (A s) (A t) (N s) := by
    intro i hi
    let read (c : Σ n : ℕ, Fin n → Finset ℕ) := if h : i < c.1 then c.2 ⟨i, h⟩ else ∅
    simpa [read, color, hi, show i < N t from hn ▸ hi] using congrArg read hst
  obtain ⟨C, h1, h2, h3, h4⟩ := merge (A s) (A t) (hN s) (hn.symm ▸ hN t) he
  apply Subtype.ext
  by_contra h
  exact disjoint_left.mp (hd s.property t.property h) (hg s C h1 h3) (hg t C h2 (hn ▸ h4))


private def base (x : Space) (p : ℕ × ℕ) := x.val (.inl p)

private def Miss (x : Space) : Set Index :=
  {a | (∀ n, ∀ i ∈ (chain a).val n, i ∈ row x n) ∧ x.val (.inr a) ≠ true}

private theorem misses_later {x : Space} {a b : Index} (ha : a ∈ Miss x) (hab : a ≤ b) :
    x.val (.inr b) ≠ true := by
  classical
  rcases hab.eq_or_lt with h | h
  · exact h ▸ ha.2
  intro hb
  obtain ⟨N, hn⟩ := eventually_atTop.mp (increasing h)
  have he : ∀ᶠ y : Cube in 𝓝 x.val, ∀ n ∈ Finset.range N,
      ∀ i ∈ (chain a).val n, y (.inl (n, i)) = true := by
    refine (eventually_all_finset _).mpr fun n _ ↦ (eventually_all_finset _).mpr fun i hi ↦ ?_
    exact (stable x _).mono fun _ hy ↦ hy.trans (ha.1 n i hi)
  have ht := he.and ((stable x (.inr a)).and (stable x (.inr b)))
  obtain ⟨_, ⟨B, rfl⟩, h1, h2, h3⟩ :=
    ((mem_closure_iff_frequently.mp x.property).and_eventually ht).exists
  have hB : (chain b).val ≤ B.val := by simpa [bits] using h3.trans hb
  apply ha.2
  rw [← h2, bits, decide_eq_true_eq]
  intro n
  rcases lt_or_ge n N with hl | hl
  · exact fun i hi ↦ by simpa [bits] using h1 n (Finset.mem_range.mpr hl) i hi
  exact (hn n hl).trans (hB n)

private theorem same {x y : Space} (h : base x = base y)
    (hx : ∀ a ∈ Miss x, y.val (.inr a) ≠ true)
    (hy : ∀ a ∈ Miss y, x.val (.inr a) ≠ true) : x = y := by
  apply Subtype.ext
  funext p
  rcases p with p | a
  · exact congrFun h p
  apply Bool.eq_iff_iff.mpr
  constructor
  · exact fun ht ↦ by_contra fun hn ↦ hy a
      ⟨fun n i hi ↦ (congrFun h (n, i)).symm.trans (included x ht n i hi), hn⟩ ht
  · exact fun ht ↦ by_contra fun hn ↦ hx a
      ⟨fun n i hi ↦ (congrFun h (n, i)).trans (included y ht n i hi), hn⟩ ht

open Classical in
private def cut (x : Space) : Option Index :=
  if h : (Miss x).Nonempty then some (wellFounded_lt.min _ h) else none

private theorem same_cut {x y : Space} (he : cut x = cut y) (a : Index) (ha : a ∈ Miss x) :
    y.val (.inr a) ≠ true := by
  unfold cut at he
  rw [dite_eq_left (show (Miss x).Nonempty from ⟨a, ha⟩)] at he
  split at he
  · rename_i h
    apply misses_later (wellFounded_lt.min_mem _ h)
    rw [← Option.some.inj he]
    exact WellFoundedLT.min_le ha
  · contradiction

/-- A point is specified by countably many membership bits and one cut in the chain. -/
theorem cardinal_bound : #Space ≤ 𝔠 := by
  have hf : Function.Injective (fun x : Space ↦ (base x, cut x)) := by
    intro x y h
    exact same (congrArg Prod.fst h) (same_cut (congrArg Prod.snd h))
      (same_cut (congrArg Prod.snd h.symm))
  have hb : #(ℕ × ℕ → Bool) = 𝔠 := by
    rw [← power_def, mk_bool, mk_denumerable]
    rfl
  have hi : #Index ≤ 𝔠 := by
    simpa only [← power_def, mk_nat, aleph0_power_aleph0] using index_le
  refine (Cardinal.mk_le_of_injective hf).trans ?_
  rw [mk_prod, hb, mk_option, lift_id, lift_id]
  have h : #Index + 1 ≤ 𝔠 := (add_le_add hi one_le_aleph0).trans continuum_add_aleph0.le
  exact (mul_le_mul_right h 𝔠).trans continuum_mul_self.le


private theorem isolate (S : Set Space) (hs : S.Nonempty)
    (he : ∀ x ∈ S, ∀ y ∈ S, base x = base y) :
    ∃ x ∈ S, ∃ V : Set Space, IsClopen V ∧ x ∈ V ∧ ∀ y ∈ S, y ∈ V → x = y := by
  let T := ⋃ x ∈ S, Miss x
  by_cases ht : T.Nonempty
  · let a := wellFounded_lt.min T ht
    obtain ⟨x, hx, ha⟩ := mem_iUnion₂.mp (show a ∈ T from wellFounded_lt.min_mem _ ht)
    let V := {y : Space | y.val (.inr a) ≠ true}
    have hc : Continuous (fun y : Space ↦ y.val (.inr a)) :=
      (continuous_apply _).comp continuous_subtypeVal
    have hv : IsClopen V := (show IsClopen ({true} : Set Bool) from
      ⟨isClosed_singleton, isOpen_discrete _⟩).compl.preimage hc
    refine ⟨x, hx, V, hv, ha.2, fun y hy hyv ↦ same (he x hx y hy) ?_ ?_⟩
    · have hya : a ∈ Miss y := ⟨fun n i hi ↦
        (congrFun (he x hx y hy) (n, i)).symm.trans (ha.1 n i hi), hyv⟩
      exact fun b hb ↦ misses_later hya
        (WellFoundedLT.min_le (show b ∈ T from mem_biUnion hx hb))
    · exact fun b hb ↦ misses_later ha
        (WellFoundedLT.min_le (show b ∈ T from mem_biUnion hy hb))
  obtain ⟨x, hx⟩ := hs
  refine ⟨x, hx, univ, isClopen_univ, mem_univ _, fun y hy _ ↦ same (he x hx y hy) ?_ ?_⟩
  · exact fun b hb ↦ (ht ⟨b, mem_biUnion hx hb⟩).elim
  · exact fun b hb ↦ (ht ⟨b, mem_biUnion hy hb⟩).elim

/-- Cluster points over the limit membership pattern form a scattered subspace. -/
theorem seqCompactSpace : SeqCompactSpace Space := by
  rw [seqCompactSpace_iff]
  intro u _
  obtain ⟨b, φ, hφ, ht⟩ := CompactSpace.tendsto_subseq (base ∘ u)
  let v := u ∘ φ
  let S := {x : Space | MapClusterPt x atTop v}
  have hc : Continuous base := continuous_pi fun _ ↦
    (continuous_apply _).comp continuous_subtypeVal
  have he (x) (hx : x ∈ S) : base x = b :=
    eq_of_nhds_neBot ((MapClusterPt.tendsto_comp (hc.tendsto x) hx).clusterPt.mono ht).neBot
  obtain ⟨z, hz⟩ := exists_clusterPt_of_compactSpace (map v atTop)
  obtain ⟨x, hx, V, hv, hxv, his⟩ := isolate S ⟨z, hz⟩
    fun s hs t ht ↦ (he s hs).trans (he t ht).symm
  obtain ⟨ψ, hψ, hmem⟩ := extraction_of_frequently_atTop
    (mapClusterPt_iff_frequently.mp hx V (hv.isOpen.mem_nhds hxv))
  refine ⟨x, mem_univ _, φ ∘ ψ, hφ.comp hψ, ?_⟩
  rw [tendsto_nhds]
  intro W hw hxw
  by_contra h
  obtain ⟨y, hy, hy'⟩ := hw.isClosed_compl.isCompact.exists_mapClusterPt_of_frequently
    (show ∃ᶠ n in atTop, (v ∘ ψ) n ∈ Wᶜ from not_eventually.mp h)
  have hyV := hv.isClosed.mem_of_mapClusterPt hy' (Eventually.of_forall hmem)
  exact hy (his y (hy'.of_comp hψ.tendsto_atTop) hyV ▸ hxw)

/-- The compactum is a subspace of a binary cube. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace Space := by
  have : ZeroDimensionalSpace Cube :=
    OpenProblems.Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  exact IsInducing.subtypeVal.hasSmallInductiveDimensionLT this

end TopologyByExample.SlalomChain
