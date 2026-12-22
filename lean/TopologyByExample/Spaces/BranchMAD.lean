/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Theorems.PrefixEscape

/-!
# A countable sequential Noetherian space that is not Fréchet–Urysohn

Attach to each member of a maximal almost disjoint family a distinct binary branch.
An infinite family of whole blocks now supplies a sequence escaping every block.
The compact remainder argument follows the one for the Noetherian MAD space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BranchMAD

/-- Naturals, nodes, and an additional point. -/
def Space := Option (ℕ ⊕ Node)

/-- The natural numbers in the space. -/
def nat (n : ℕ) : Space := some (.inl n)

/-- The tree coordinates in the space. -/
def node (p : Node) : Space := some (.inr p)

/-- The point outside all blocks. -/
def tip : Space := none

instance : Countable Space := inferInstanceAs (Countable (Option (ℕ ⊕ Node)))

private theorem inj_nat : Function.Injective nat := (Option.some_injective _).comp Sum.inl_injective
private theorem inj_node : Function.Injective node :=
  (Option.some_injective _).comp Sum.inr_injective

/-- The natural part of a block. -/
def core (A : Set ℕ) := {n | n ∈ A ∧ A ∈ infiniteMADFamily}

/-- A branch together with the naturals in its block, if any. -/
def block (A : Set ℕ) : Set Space := nat '' core A ∪ node '' branch A

private theorem mem_nat {n : ℕ} {A : Set ℕ} : nat n ∈ block A ↔ n ∈ core A := by
  constructor
  · rintro (⟨m, hm, he⟩ | ⟨p, hp, he⟩)
    · exact inj_nat he ▸ hm
    cases he
  exact fun h ↦ Or.inl (mem_image_of_mem nat h)

private theorem mem_node {p : Node} {A : Set ℕ} : node p ∈ block A ↔ p ∈ branch A := by
  constructor
  · rintro (⟨m, hm, he⟩ | ⟨q, hq, he⟩)
    · cases he
    exact inj_node he ▸ hq
  exact fun h ↦ Or.inr (mem_image_of_mem node h)

private theorem almost_disjoint {A B : Set ℕ} (h : A ≠ B) : (block A ∩ block B).Finite := by
  have hf : (core A ∩ core B).Finite := by
    by_cases ha : A ∈ infiniteMADFamily
    · by_cases hb : B ∈ infiniteMADFamily
      · exact (maximal_infiniteMADFamily.finite_inter ha hb h).subset fun _ hx ↦
          ⟨hx.1.1, hx.2.1⟩
      simp [core, hb]
    simp [core, ha]
  apply ((hf.image nat).union ((finite_branch_inter h).image node)).subset
  rintro _ ⟨(⟨n, hn, rfl⟩ | ⟨p, hp, rfl⟩), hb⟩
  · exact Or.inl (mem_image_of_mem nat ⟨hn, mem_nat.mp hb⟩)
  exact Or.inr (mem_image_of_mem node ⟨hp, mem_node.mp hb⟩)

/-- What remains after removing the blocks indexed by a family. -/
def rest (S : Set Space) (F : Set (Set ℕ)) := S \ ⋃ A ∈ F, block A

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ F : Set (Set ℕ), F.Finite ∧ (∀ A ∈ F, x ∉ block A) ∧
    (rest Uᶜ F).Finite
  isOpen_univ _ _ := ⟨∅, finite_empty, by simp, by simp [rest]⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨F, hf, hxf, huf⟩ := hu x hx.1
    obtain ⟨G, hg, hxg, hvg⟩ := hv x hx.2
    refine ⟨F ∪ G, hf.union hg, fun A ha ↦ ha.elim (hxf A) (hxg A), (huf.union hvg).subset ?_⟩
    unfold rest
    rw [compl_inter, biUnion_union]
    exact fun _ h ↦ h.1.imp (fun hy ↦ ⟨hy, fun he ↦ h.2 (.inl he)⟩)
      (fun hy ↦ ⟨hy, fun he ↦ h.2 (.inr he)⟩)
  isOpen_sUnion S hs x hx := by
    obtain ⟨U, hu, h⟩ := mem_sUnion.mp hx
    obtain ⟨F, hf, hxF, hr⟩ := hs U hu x h
    exact ⟨F, hf, hxF, hr.subset (sdiff_subset_sdiff_left
      (compl_subset_compl.mpr (subset_sUnion_of_mem hu)))⟩

instance : T1Space Space where
  t1 x := isOpen_compl_iff.mp fun _ _ ↦ ⟨∅, finite_empty, by simp, by simp [rest]⟩

/-- The blocks are closed. -/
theorem closed_block (A : Set ℕ) : IsClosed (block A) :=
  isOpen_compl_iff.mp fun _ h ↦ ⟨{A}, finite_singleton _, by simpa using h, by simp [rest]⟩

private theorem small_inter {A : Set ℕ} {F : Set (Set ℕ)} (hf : F.Finite) (ha : A ∉ F) :
    (block A ∩ ⋃ B ∈ F, block B).Finite := by
  rw [inter_iUnion₂]
  exact hf.biUnion fun B hb ↦ almost_disjoint fun he ↦ ha (he.symm ▸ hb)

private theorem finite_missed {U : Set Space} (hu : IsOpen U) {A : Set ℕ}
    {x : Space} (hx : x ∈ U) (ha : x ∈ block A) : (block A \ U).Finite := by
  obtain ⟨F, hf, hxf, hr⟩ := hu x hx
  apply ((small_inter hf (show A ∉ F from fun h ↦ hxf A h ha)).union hr).subset
  intro y hy
  exact or_iff_not_imp_left.mpr fun hn ↦ ⟨hy.2, fun h ↦ hn ⟨hy.1, h⟩⟩

private theorem compact_of_compact_remainders {K : Set Space}
    (h : ∀ U : Set Space, IsOpen U → ∀ x ∈ K, x ∈ U → IsCompact (K \ U)) :
    IsCompact K := by
  classical
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  refine isCompact_iff_finite_subcover.mpr fun U hU hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  obtain ⟨t, ht⟩ := (h _ (hU i) x hx hi).elim_finite_subcover U hU
    (sdiff_subset.trans hcov)
  refine ⟨insert i t, fun y hy ↦ ?_⟩
  by_cases hiy : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hiy⟩
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (ht ⟨hy, hiy⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hyj⟩

instance : NoetherianSpace Space := by
  refine noetherianSpace_iff_isCompact.mpr fun K ↦ compact_of_compact_remainders
    fun U hu x _ hx ↦ ?_
  obtain ⟨F, hf, _, hr⟩ := hu x hx
  have he : K \ U = rest (K \ U) F ∪ ⋃ A ∈ F, (K \ U) ∩ block A := by
    rw [← inter_iUnion₂]
    exact (sdiff_union_inter _ _).symm
  rw [he]
  have hr' : (rest (K \ U) F).Finite :=
    hr.subset (sdiff_subset_sdiff_left (show K \ U ⊆ Uᶜ from fun _ h ↦ h.2))
  refine hr'.isCompact.union
    (hf.isCompact_biUnion fun A _ ↦ compact_of_compact_remainders fun V hv y hy hyV ↦ ?_)
  exact ((finite_missed hv hyV hy.2).subset (sdiff_subset_sdiff_left inter_subset_right)).isCompact

private theorem forced {S T : Set Space} (hs : IsSeqClosed S) (ht : T ⊆ S) (hi : T.Infinite)
    {x : Space} (h : ∀ A, x ∉ block A → (T ∩ block A).Finite) : x ∈ S := by
  let e := hi.natEmbedding
  let u : ℕ → Space := fun n ↦ e n
  have hu : Function.Injective u := Subtype.val_injective.comp e.injective
  refine hs (x := u) (fun n ↦ ht (e n).property) (tendsto_nhds.mpr fun U ho hx ↦ ?_)
  obtain ⟨F, hf, hxf, hr⟩ := ho x hx
  have hm : (T \ U).Finite := by
    apply (hr.union (hf.biUnion fun A ha ↦ h A (hxf A ha))).subset
    intro y hy
    by_cases hyF : y ∈ ⋃ A ∈ F, block A
    · obtain ⟨A, ha, hb⟩ := mem_iUnion₂.mp hyF
      exact Or.inr (mem_iUnion₂.mpr ⟨A, ha, hy.1, hb⟩)
    exact Or.inl ⟨hy.2, hyF⟩
  filter_upwards [(hu.tendsto_cofinite.mono_left atTop_le_cofinite).eventually
    hm.eventually_cofinite_notMem] with n hn
  exact Classical.byContradiction fun hnu ↦ hn ⟨(e n).property, hnu⟩

private theorem whole_block {S : Set Space} (hs : IsSeqClosed S) {A : Set ℕ}
    (hi : (S ∩ block A).Infinite) : block A ⊆ S := by
  intro x hx
  refine forced hs inter_subset_left hi fun B hb ↦ ?_
  exact (almost_disjoint (show A ≠ B from fun he ↦ hb (he ▸ hx))).subset fun _ h ↦
    ⟨h.1.2, h.2⟩

private theorem finite_cover {S : Set Space} (hs : IsSeqClosed S) {x : Space} (hx : x ∉ S) :
    ∃ F : Set (Set ℕ), F.Finite ∧ (rest S F).Finite := by
  obtain ⟨F, hf, hr⟩ : ∃ F : Set (Set ℕ), F.Finite ∧
      (node ⁻¹' S \ ⋃ A ∈ F, branch A).Finite := by
    by_contra! h
    obtain ⟨T, ht, hi, he⟩ := escape h
    apply hx
    refine forced hs (image_subset_iff.mpr ht) (hi.image inj_node.injOn) fun A _ ↦ ?_
    apply ((he A).image node).subset
    rintro _ ⟨⟨p, hp, rfl⟩, hb⟩
    exact mem_image_of_mem _ ⟨hp, mem_node.mp hb⟩
  have hnode : (node ⁻¹' rest S F).Finite := by
    refine hr.subset fun p hp ↦ ⟨hp.1, ?_⟩
    intro h
    obtain ⟨A, ha, hb⟩ := mem_iUnion₂.mp h
    exact hp.2 (mem_iUnion₂.mpr ⟨A, ha, mem_node.mpr hb⟩)
  have hnat : (nat ⁻¹' rest S F).Finite := by
    by_contra hi
    obtain ⟨A, ha, hin⟩ := maximal_infiniteMADFamily.meets_infinite _ hi
    have hn : A ∉ F := by
      obtain ⟨n, hn, hns⟩ := hin.nonempty
      exact fun h ↦ hns.2 (mem_iUnion₂.mpr ⟨A, h, mem_nat.mpr ⟨hn, ha⟩⟩)
    have hb : block A ⊆ S := by
      apply whole_block hs
      apply (hin.image inj_nat.injOn).mono
      rintro _ ⟨n, ⟨hn, hns⟩, rfl⟩
      exact ⟨hns.1, mem_nat.mpr ⟨hn, ha⟩⟩
    apply infinite_branch A
    refine (hnode.union ((small_inter hf hn).preimage inj_node.injOn)).subset fun p hp ↦ ?_
    have hpa := mem_node.mpr hp
    by_cases h : node p ∈ ⋃ B ∈ F, block B
    · exact Or.inr ⟨hpa, h⟩
    exact Or.inl ⟨hb hpa, h⟩
  refine ⟨F, hf, (((hnat.image nat).union (hnode.image node)).insert tip).subset ?_⟩
  rintro (_ | (n | p)) h
  · exact Or.inl rfl
  · exact Or.inr (Or.inl ⟨n, h, rfl⟩)
  exact Or.inr (Or.inr ⟨p, h, rfl⟩)

instance : SequentialSpace Space := by
  refine ⟨fun S hs ↦ isOpen_compl_iff.mp ?_⟩
  intro x hx
  obtain ⟨F, hf, hr⟩ := finite_cover hs hx
  let G := {A ∈ F | x ∉ block A}
  have hm : ∀ A ∈ F \ G, (S ∩ block A).Finite := by
    intro A ha
    by_contra hi
    exact ha.2 ⟨ha.1, fun h ↦ hx (whole_block hs hi h)⟩
  refine ⟨G, hf.subset (sep_subset _ _), fun A ha ↦ ha.2, ?_⟩
  rw [compl_compl]
  apply (hr.union ((hf.subset sdiff_subset).biUnion hm)).subset
  intro y hy
  by_cases h : y ∈ ⋃ A ∈ F, block A
  · obtain ⟨A, ha, hb⟩ := mem_iUnion₂.mp h
    exact Or.inr (mem_iUnion₂.mpr
      ⟨A, ⟨ha, fun hg ↦ hy.2 (mem_iUnion₂.mpr ⟨A, hg, hb⟩)⟩, hy.1, hb⟩)
  exact Or.inl ⟨hy.1, h⟩

private theorem common_nat {U V : Set Space} (hu : IsOpen U) (hv : IsOpen V)
    {x y : Space} (hx : x ∈ U) (hy : y ∈ V) : ∃ n, nat n ∈ U ∧ nat n ∈ V := by
  obtain ⟨F, hf, _, hr⟩ := hu x hx
  obtain ⟨G, hg, _, hs⟩ := hv y hy
  obtain ⟨A, ha, hn⟩ := infinite_infiniteMADFamily.exists_notMem_finite (hf.union hg)
  have hi := (maximal_infiniteMADFamily.infinite_members A ha).image inj_nat.injOn
  obtain ⟨_, ⟨n, hna, rfl⟩, h⟩ :=
    hi.exists_notMem_finite ((small_inter (hf.union hg) hn).union (hr.union hs))
  have hout : nat n ∉ ⋃ B ∈ F ∪ G, block B :=
    fun he ↦ h (Or.inl ⟨mem_nat.mpr ⟨hna, ha⟩, he⟩)
  rw [biUnion_union] at hout
  refine ⟨n, ?_, ?_⟩
  · by_contra he
    exact h (Or.inr (Or.inl ⟨he, fun ht ↦ hout (Or.inl ht)⟩))
  by_contra he
  exact h (Or.inr (Or.inr ⟨he, fun ht ↦ hout (Or.inr ht)⟩))

instance : PreirreducibleSpace Space := by
  refine ⟨fun U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩ ↦ ?_⟩
  obtain ⟨n, hn, hn'⟩ := common_nat hu hv hx hy
  exact ⟨nat n, mem_univ _, hn, hn'⟩

/-- Every neighbourhood of the extra point contains a natural number. -/
theorem tip_mem_closure : tip ∈ closure (range nat) := by
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨n, hn, _⟩ := common_nat hu hu hx hx
  exact ⟨_, hn, mem_range_self n⟩

/-- Maximality prevents any sequence of naturals from approaching the extra point. -/
theorem tip_notMem_seqClosure : tip ∉ seqClosure (range nat) := by
  rintro ⟨u, hu, ht⟩
  have hi : (range u).Infinite := by
    intro hf
    obtain ⟨n, hn⟩ := range_subset_iff.mpr hu (hf.isClosed.mem_of_tendsto ht
      (.of_forall fun n ↦ mem_range_self n))
    cases hn
  have hpre : (nat ⁻¹' range u).Infinite :=
    fun hf ↦ hi (finite_of_finite_preimage hf (range_subset_iff.mpr hu))
  obtain ⟨A, ha, hin⟩ := maximal_infiniteMADFamily.meets_infinite _ hpre
  have htip : tip ∉ block A := by
    rintro (⟨n, _, h⟩ | ⟨p, _, h⟩) <;> cases h
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (ht.eventually ((closed_block A).isOpen_compl.mem_nhds htip))
  apply hin
  apply (((finite_lt_nat N).image u).preimage inj_nat.injOn).subset
  rintro n ⟨hn, hnu⟩
  obtain ⟨m, hm⟩ := hnu
  refine ⟨m, lt_of_not_ge (fun he ↦ hN m he ?_), hm⟩
  rw [hm]
  exact mem_nat.mpr ⟨hn, ha⟩

/-- Sequentiality does not suffice even in this countable Noetherian space. -/
theorem not_frechetUrysohn : ¬ FrechetUrysohnSpace Space := by
  intro _
  exact tip_notMem_seqClosure (FrechetUrysohnSpace.closure_subset_seqClosure _ tip_mem_closure)

end TopologyByExample.BranchMAD
