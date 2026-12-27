/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwoSidedGap
public import TopologyByExample.Spaces.FranklinRajagopalanInitial
import all TopologyByExample.Theorems.Consolidated.TbeOp0149

/-!
# A Hausdorff gap partitioning the complements of a tower

We prescribe the unions of the paired layers in the Hausdorff gap construction.
The existing extension lemma for gaps applies after restricting the old right
layers to an almost upper bound. A fresh infinite part on each side restores
strictness. Taking the first ω₁ levels of a tower of minimal length gives a
two-sided gap space whose countable compactness is equivalent to 𝔱 = ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Order Cardinal
open TopologyByExample.FranklinRajagopalan
open TopologyByExample.OpenProblems.Solutions.TbeOp0149

namespace TopologyByExample.TwoSidedGap

variable {A B : OmegaOne → Set ℕ} {α : OmegaOne}

/-- Intersecting every right layer with a common almost upper bound of the two
families preserves the Hausdorff condition. -/
private theorem cut_right (h : Good A B α) {O : Set ℕ}
    (hO : ∀ β < α, ((A β ∪ B β) \ O).Finite) :
    Good A (fun β ↦ B β ∩ O) α := by
  intro γ hγ
  have g := h γ hγ
  have hf := hO γ hγ
  refine ⟨g.sub_a, ?_, g.strict_a, ?_, g.inf_a, ?_, g.disj.mono_right inter_subset_left,
    g.reserve.mono (compl_subset_compl.mpr (union_subset_union_right _ inter_subset_left)), ?_⟩
  · intro β hβ
    exact (g.sub_b β hβ).subset fun n hn ↦ ⟨hn.1.1, fun hx ↦ hn.2 ⟨hx, hn.1.2⟩⟩
  · intro β hβ
    apply ((g.strict_b β hβ).sdiff hf).mono
    exact fun _ hn ↦ ⟨⟨hn.1.1, by_contra fun hx ↦ hn.2 ⟨.inr hn.1.1, hx⟩⟩, fun hx ↦
      hn.1.2 hx.1⟩
  · apply (g.inf_b.sdiff hf).mono
    exact fun _ hn ↦ ⟨hn.1, by_contra fun hx ↦ hn.2 ⟨.inr hn.1, hx⟩⟩
  · intro n
    obtain ⟨m, hm⟩ := exists_bound hf
    apply (g.gap (max m n)).subset
    rintro β ⟨hβ, hb⟩
    refine ⟨hβ, ?_⟩
    intro k hk
    by_cases hko : k ∈ O
    · exact mem_Iio.mpr (lt_max_of_lt_right (mem_Iio.mp (hb ⟨hk.1, hk.2, hko⟩)))
    exact mem_Iio.mpr (lt_max_of_lt_left (hm k ⟨.inl hk.1, hko⟩))

/-- Prescribe the union of the next pair of layers. An almost upper bound O
of the earlier unions must leave infinitely many fresh points of C. -/
private theorem extend_cover (h : Good A B α) {O C : Set ℕ}
    (hO : ∀ β < α, ((A β ∪ B β) \ O).Finite) (hos : O ⊆ C) (hf : (C \ O).Infinite)
    (hr : Cᶜ.Infinite) : ∃ p : Set ℕ × Set ℕ, Ext A B α p.1 p.2 ∧ p.1 ∪ p.2 = C := by
  obtain ⟨⟨l, r⟩, g⟩ := exists_ext (cut_right h hO)
  obtain ⟨X, Y, _, hx, hy, _, hX, hY, _, hd, _, _⟩ := exists_split hf
  let a := (l ∩ O) ∪ X
  let b := C \ a
  have ha : a ⊆ C := union_subset (inter_subset_right.trans hos) (hx.trans sdiff_subset)
  have hb : r ∩ O ⊆ b := by
    rintro _ ⟨hk, ho⟩
    refine ⟨hos ho, ?_⟩
    rintro (hl | h')
    · exact disjoint_left.mp g.disj hl.1 hk
    exact (hx h').2 ho
  have hyb : Y ⊆ b := by
    intro k hk
    refine ⟨(hy hk).1, ?_⟩
    rintro (hl | h')
    · exact (hy hk).2 hl.2
    exact disjoint_left.mp hd h' hk
  have he : a ∪ b = C := Subset.antisymm (union_subset ha sdiff_subset) fun _ hk ↦
    or_iff_not_imp_left.mpr fun h' ↦ ⟨hk, h'⟩
  refine ⟨(a, b), ⟨?_, ?_, ?_, ?_, hX.mono subset_union_right, hY.mono hyb,
    disjoint_sdiff_self_right, by change (a ∪ b)ᶜ.Infinite; rwa [he], ?_⟩, he⟩
  · intro β hβ
    apply ((g.sub_a β hβ).union (hO β hβ)).subset
    rintro k ⟨hk, ha'⟩
    by_cases ho : k ∈ O
    · exact .inl ⟨hk, fun hl ↦ ha' (.inl ⟨hl, ho⟩)⟩
    exact .inr ⟨.inl hk, ho⟩
  · intro β hβ
    apply ((g.sub_b β hβ).union (hO β hβ)).subset
    rintro k ⟨hk, hb'⟩
    by_cases ho : k ∈ O
    · exact .inl ⟨⟨hk, ho⟩, fun h' ↦ hb' (hb ⟨h', ho⟩)⟩
    exact .inr ⟨.inr hk, ho⟩
  · intro β hβ
    apply (hX.sdiff (hO β hβ)).mono
    exact fun _ hk ↦ ⟨.inr hk.1, fun h' ↦ hk.2 ⟨.inl h', (hx hk.1).2⟩⟩
  · intro β hβ
    apply (hY.sdiff (hO β hβ)).mono
    exact fun _ hk ↦ ⟨hyb hk.1, fun h' ↦ hk.2 ⟨.inr h', (hy hk.1).2⟩⟩
  · intro n
    apply (g.gap n).subset
    exact fun _ hβ ↦ ⟨hβ.1, fun _ hk ↦ hβ.2 ⟨.inl ⟨hk.1, hk.2.2⟩, hk.2.1⟩⟩


private abbrev Pair := Set ℕ × Set ℕ

private def Valid (H : OmegaOne → Set ℕ) (f : OmegaOne → Pair) (i : OmegaOne) (p : Pair) : Prop :=
  Ext (fun j ↦ (f j).1) (fun j ↦ (f j).2) i p.1 p.2 ∧
    p.1 ∪ p.2 = H i

private theorem Valid.congr {H : OmegaOne → Set ℕ} {f g : OmegaOne → Pair} {i : OmegaOne}
    {p : Pair} (h : Valid H f i p) (he : ∀ j < i, g j = f j) : Valid H g i p :=
  ⟨h.1.congr (fun _ hj ↦ congrArg Prod.fst (he _ hj))
    (fun _ hj ↦ congrArg Prod.snd (he _ hj)), h.2⟩

private theorem choose_extension (H : OmegaOne → Set ℕ) (hr : ∀ i, (H i)ᶜ.Infinite)
    (ho : ∀ i, ∃ O ⊆ H i, (H i \ O).Infinite ∧ ∀ j < i, (H j \ O).Finite)
    (i : OmegaOne) (f : OmegaOne → Pair) :
    ∃ p, (∀ j < i, Valid H f j (f j)) → Valid H f i p := by
  by_cases h : ∀ j < i, Valid H f j (f j)
  · obtain ⟨O, hs, hf, he⟩ := ho i
    have hO (j) (hj : j < i) : (((f j).1 ∪ (f j).2) \ O).Finite := by
      rw [(h j hj).2]
      exact he j hj
    obtain ⟨p, hp⟩ := extend_cover
      (A := fun j ↦ (f j).1) (B := fun j ↦ (f j).2) (fun j hj ↦ (h j hj).1)
      hO hs hf (hr i)
    exact ⟨p, fun _ ↦ hp⟩
  exact ⟨(∅, ∅), fun h' ↦ (h h').elim⟩

private theorem exists_partition (H : OmegaOne → Set ℕ) (hr : ∀ i, (H i)ᶜ.Infinite)
    (ho : ∀ i, ∃ O ⊆ H i, (H i \ O).Infinite ∧ ∀ j < i, (H j \ O).Finite) :
    ∃ f, ∀ i, Valid H f i (f i) := by
  choose nextPair hnext using choose_extension H hr ho
  let step (i : OmegaOne) (prev : ∀ j, j < i → Pair) :=
    nextPair i (fun j ↦ if h : j < i then prev j h else (∅, ∅))
  let f : OmegaOne → Pair := wellFounded_lt.fix step
  refine ⟨f, ?_⟩
  intro i
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    let g (j) := if j < i then f j else (∅, ∅)
    have he (j) (hj : j < i) : g j = f j := ite_eq_left hj
    have hg : ∀ j < i, Valid H g j (g j) := by
      intro j hj
      rw [he j hj]
      exact (ih j hj).congr fun k hk ↦ he k (hk.trans hj)
    have hi : f i = nextPair i g := by
      have h : f i = step i (fun j _ ↦ f j) := WellFounded.fix_eq _ _ _
      rw [h]
      apply congrArg (nextPair i)
      funext j
      by_cases hj : j < i
      · exact (dite_eq_left hj).trans (he j hj).symm
      exact (dite_eq_right hj).trans (ite_eq_right hj).symm
    rw [hi]
    exact (hnext i g hg).congr fun j hj ↦ (he j hj).symm


/-- A separator with a fixed bound on both errors can work on only countably
many indices. At each such index only finitely many earlier ones can work. -/
private theorem inseparable (h : ∀ i, Ext A B i (A i) (B i)) (L : Set ℕ) :
    ¬∀ i, (A i \ L).Finite ∧ (L ∩ B i).Finite := by
  intro hs
  let U (n : ℕ) := {i | ((A i \ L) ∪ (L ∩ B i)) ⊆ Iio n}
  have hc (n : ℕ) : (U n).Countable := by
    have hf (i) (hi : i ∈ U n) : (U n ∩ Iio i).Finite := by
      apply ((h i).gap n).subset
      rintro j ⟨hj, hji⟩
      refine ⟨hji, ?_⟩
      intro k hk
      by_cases hl : k ∈ L
      · exact hj (.inr ⟨hl, hk.2⟩)
      exact hi (.inl ⟨hk.1, hl⟩)
    have hm : StrictMonoOn (fun i ↦ (U n ∩ Iio i).ncard) (U n) := by
      intro i hi j hj hij
      apply ncard_lt_ncard _ (hf j hj)
      exact ⟨inter_subset_inter_right _ (Iio_subset_Iio hij.le), fun h' ↦
        (lt_irrefl i) (h' ⟨hi, hij⟩).2⟩
    exact (mapsTo_univ _ _).countable_of_injOn hm.injOn countable_univ
  apply not_countable (α := OmegaOne)
  apply countable_univ_iff.mp
  apply (countable_iUnion hc).mono
  intro i _
  obtain ⟨n, hn⟩ := exists_bound ((hs i).1.union (hs i).2)
  exact mem_iUnion.mpr ⟨n, fun k hk ↦ hn k hk⟩

@[expose] public section

/-- Partition a prescribed family into two sides of a Hausdorff gap. At each
stage the complement must be infinite and there must be an infinite set
of fresh points meeting each earlier layer only finitely. -/
theorem exists_prescribed_partition (H : OmegaOne → Set ℕ) (hr : ∀ i, (H i)ᶜ.Infinite)
    (ho : ∀ i, ∃ O ⊆ H i, (H i \ O).Infinite ∧ ∀ j < i, (H j \ O).Finite) :
    ∃ G : Data, (G.layer false ⊥).Infinite ∧ ∀ i, G.layer false i ∪ G.layer true i = H i := by
  obtain ⟨f, hf⟩ := exists_partition H hr ho
  let A (i) := (f i).1
  let B (i) := (f i).2
  have h (i) : Ext A B i (A i) (B i) := (hf i).1
  refine ⟨⟨(fun s ↦ if s then B else A), ?_, ?_, fun i ↦ (h i).disj, inseparable h⟩,
    (h ⊥).inf_a, fun i ↦ (hf i).2⟩
  · intro s i j hij
    rcases hij.eq_or_lt with rfl | hlt
    · rw [sdiff_self]
      exact finite_empty
    cases s
    · exact (h j).sub_a i hlt
    exact (h j).sub_b i hlt
  · intro s i j hij
    cases s
    · exact (h j).strict_a i hij
    exact (h j).strict_b i hij

/-- Each of the first ω₁ shifted tower complements can be partitioned into
two layers so that the resulting data form a Hausdorff gap. -/
theorem exists_tower_partition : ∃ G : Data, (G.layer false ⊥).Infinite ∧
    ∀ i, G.layer false i ∪ G.layer true i = cotower (initialIndex i) := by
  apply exists_prescribed_partition (fun i ↦ cotower (initialIndex i))
  · intro i
    rw [cotower, compl_compl]
    exact isTower_shiftedTower.infinite _
  intro i
  let t := initialIndex i
  refine ⟨cotower t \ tower t, sdiff_subset, ?_, ?_⟩
  · apply (isTower_tower.infinite_sdiff_of_lt (lt_succ t)).mono
    exact fun _ hk ↦ ⟨hk.2, fun ho ↦ ho.2 hk.1⟩
  intro j hj
  have hji : initialIndex j < t := initialIndex_strictMono hj
  have h₁ := almostSubset_iff.mp (cotower_almostSubset hji.le)
  have h₂ := almostSubset_iff.mp (isTower_tower.almostSubset_of_le (succ_le_of_lt hji))
  apply (h₁.union h₂).subset
  rintro k ⟨hk, ho⟩
  by_cases ht : k ∈ tower t
  · exact .inr ⟨ht, hk⟩
  exact .inl ⟨hk, fun hx ↦ ho ⟨hx, ht⟩⟩

/-- One choice of partition of the initial shifted tower complements. -/
def towerPartition : Data := exists_tower_partition.choose

/-- Its first left layer is infinite. -/
theorem infinite_bottom : (towerPartition.layer false ⊥).Infinite :=
  exists_tower_partition.choose_spec.1

/-- The paired layers cover precisely the corresponding tower complement. -/
theorem layer_union (i) :
    towerPartition.layer false i ∪ towerPartition.layer true i = cotower (initialIndex i) :=
  exists_tower_partition.choose_spec.2 i


namespace Data

variable (G : Data)

/-- Replacing just the bottom layers by empty sets preserves the gap. -/
def cleared : Data where
  layer s i := if i = ⊥ then ∅ else G.layer s i
  mono s i j hij := by
    by_cases hi : i = ⊥
    · rw [ite_eq_left hi]
      exact finite_empty.subset sdiff_subset
    have hj : j ≠ ⊥ := fun e ↦ hi (bot_unique (hij.trans_eq e))
    rw [ite_eq_right hi, ite_eq_right hj]
    exact G.mono s hij
  strict s i j hij := by
    rw [ite_eq_right (bot_le.trans_lt hij).ne']
    apply (G.strict s hij).mono
    by_cases hi : i = ⊥
    · rw [ite_eq_left hi]
      exact fun _ hx ↦ ⟨hx.1, notMem_empty _⟩
    rw [ite_eq_right hi]
  disjoint i := by
    by_cases hi : i = ⊥
    · rw [ite_eq_left hi, ite_eq_left hi]
      exact disjoint_empty _
    rw [ite_eq_right hi, ite_eq_right hi]
    exact G.disjoint i
  gap L h := by
    apply G.gap L
    intro i
    obtain ⟨j, hj⟩ := exists_gt i
    have hj' := h j
    rw [ite_eq_right (bot_le.trans_lt hj).ne', ite_eq_right (bot_le.trans_lt hj).ne'] at hj'
    constructor
    · apply ((G.mono false hj.le).union hj'.1).subset
      rintro k ⟨hk, hl⟩
      by_cases h' : k ∈ G.layer false j
      · exact .inr ⟨h', hl⟩
      exact .inl ⟨hk, h'⟩
    apply ((G.mono true hj.le).union hj'.2).subset
    rintro k ⟨hl, hk⟩
    by_cases h' : k ∈ G.layer true j
    · exact .inr ⟨hl, h'⟩
    exact .inl ⟨hk, h'⟩

/-- A gap with empty initial layers whose positive paired layers partition the
corresponding shifted tower complements. -/
def Partitions : Prop :=
  (∀ s, G.layer s ⊥ = ∅) ∧
    ∀ i, ⊥ < i → G.layer false i ∪ G.layer true i = cotower (initialIndex i)

/-- The complements of the paired layers of a capturing gap form a tower indexed by ω₁, so the
tower number is ℵ₁. -/
theorem towerNumber_of_captures (hcap : G.Captures) : 𝔱 = ℵ₁ := by
  let R (i) := (G.layer false i ∪ G.layer true i)ᶜ
  have hs (i j) (hij : i < j) : (R i \ R j).Infinite := by
    apply ((G.strict false hij).sdiff (G.cross Bool.false_ne_true j i)).mono
    rintro k ⟨⟨hk, hi⟩, hc⟩
    refine ⟨?_, fun h ↦ h (.inl hk)⟩
    rintro (h | h)
    · exact hi h
    exact hc ⟨hk, h⟩
  have ht : IsTower R := by
    refine ⟨fun i ↦ (hs _ _ (lt_succ i)).mono sdiff_subset, ?_, (fun i j ↦ hs i j), ?_⟩
    · intro i j hij
      rw [almostSubset_iff]
      apply ((G.mono false hij).union (G.mono true hij)).subset
      rintro k ⟨h, hi⟩
      rcases not_not.mp hi with h' | h'
      · exact .inl ⟨h', fun h'' ↦ h (.inl h'')⟩
      exact .inr ⟨h', fun h'' ↦ h (.inr h'')⟩
    intro D hD
    obtain ⟨s, i, hi⟩ := hcap D hD
    refine ⟨i, not_almostSubset_iff.mpr (hi.mono ?_)⟩
    rintro k ⟨hk, h, _⟩
    refine ⟨hk, fun hn ↦ ?_⟩
    cases s
    · exact hn (.inl h)
    exact hn (.inr h)
  have h := towerNumber_le_mk ht
  rw [OmegaOne, mk_toType, Ordinal.card_omega] at h
  exact le_antisymm h aleph_one_le_towerNumber

/-- The first ω₁ shifted complements suffice for capture when 𝔱 = ℵ₁. -/
theorem captures_of_partitions (hp : G.Partitions) (ht : 𝔱 = ℵ₁) : G.Captures := by
  intro D hD
  obtain ⟨i, hi⟩ := exists_infinite_inter_cotower hD
  obtain ⟨j, hj⟩ := exists_initialIndex_eq
    ((towerNumber_eq_aleph_one_iff_towerLength_eq.mp ht) ▸ towerOrd_lt_towerLength i)
  obtain ⟨k, hk⟩ := exists_gt j
  have hle : i ≤ initialIndex k := hj ▸ (initialIndex_strictMono hk).le
  have h : (D ∩ cotower (initialIndex k)).Infinite := by
    apply (hi.sdiff (almostSubset_iff.mp (cotower_almostSubset hle))).mono
    exact fun _ hx ↦ ⟨hx.1.1, by_contra fun h' ↦ hx.2 ⟨hx.1.2, h'⟩⟩
  rw [← hp.2 k (bot_le.trans_lt hk), inter_union_distrib_left, infinite_union] at h
  rcases h with h | h
  · exact ⟨false, k, by rwa [hp.1, sdiff_empty]⟩
  exact ⟨true, k, by rwa [hp.1, sdiff_empty]⟩

end Data

/-- Clearing the initial pair gives a gap partitioning the shifted complements
at every positive level. -/
theorem partitions_cleared : towerPartition.cleared.Partitions := by
  refine ⟨fun _ ↦ ite_eq_left rfl, fun i hi ↦ ?_⟩
  change (if i = ⊥ then ∅ else towerPartition.layer false i) ∪
    (if i = ⊥ then ∅ else towerPartition.layer true i) = _
  rw [ite_eq_right hi.ne', ite_eq_right hi.ne', layer_union]

/-- A capturing two-sided gap exists exactly when the tower number is ℵ₁. -/
theorem exists_captures_iff : (∃ G : Data, G.Captures) ↔ 𝔱 = ℵ₁ := by
  constructor
  · rintro ⟨G, hG⟩
    exact G.towerNumber_of_captures hG
  exact fun h ↦ ⟨_, towerPartition.cleared.captures_of_partitions partitions_cleared h⟩

end

end TopologyByExample.TwoSidedGap
