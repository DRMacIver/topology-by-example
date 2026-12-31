/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenAlgebras
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.FunctionallyCountable
public import TopologyByExample.Theorems.UniqueSequentialLimits
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# A Cantor double with convergent branches

Each upper point is the limit of the finite prefixes of its branch. The lower
copy of the Cantor set controls compactness. A single additional sequence of
isolated points converges to every lower point, forcing continuous real maps
to agree there. The upper branches still give uncountably many clopen sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CantorBranchDouble

/-- An infinite binary sequence. -/
abbrev Branch := ℕ → Bool

/-- A finite binary word together with its length. -/
abbrev Word := Σ n : ℕ, Fin n → Bool

/-- Two copies of each branch, the finite words and a separate isolated sequence. -/
inductive Space
  | lower (b : Branch)
  | upper (b : Branch)
  | word (w : Word)
  | extra (n : ℕ)

open Space

instance : Nontrivial Space := ⟨extra 0, extra 1, by simp⟩

/-- The isolated point corresponding to the first `n` bits of `b`. -/
def node (b : Branch) (n : ℕ) : Space := word ⟨n, fun i ↦ b i⟩

/-- The cylinder in the Cantor set determined by the first `n` bits. -/
def cylinder (b : Branch) (n : ℕ) : Set Branch := {c | ∀ i < n, c i = b i}

private theorem mem_cylinder (b : Branch) (n : ℕ) : b ∈ cylinder b n := fun _ _ ↦ rfl

private theorem isOpen_cylinder (b : Branch) (n : ℕ) : IsOpen (cylinder b n) := by
  rw [show cylinder b n = ⋂ i ∈ Iio n, (fun c : Branch ↦ c i) ⁻¹' {b i} by
    ext; simp [cylinder]]
  exact (finite_Iio n).isOpen_biInter fun i _ ↦
    (isOpen_discrete _).preimage (continuous_apply i)

/-- A neighbourhood at an upper point consists of it and a tail of its branch. -/
def stem (b : Branch) (n : ℕ) : Set Space := insert (upper b) (node b '' Ici n)

/-- Include the lower points, upper tails and extra sequence over a cylinder,
before excluding the central branch. -/
def block (b : Branch) (n : ℕ) : Set Space :=
  extra '' Ici n ∪ ⋃ c ∈ cylinder b n, insert (lower c) (stem c n)

/-- The basic neighbourhoods. -/
def basic : Space → ℕ → Set Space
  | Space.lower b, n => block b n \ stem b 0
  | Space.upper b, n => stem b n
  | word w, _ => {word w}
  | extra k, _ => {extra k}

private theorem stem_mono (b : Branch) {n m : ℕ} (h : n ≤ m) : stem b m ⊆ stem b n :=
  insert_subset_insert (image_mono (Ici_subset_Ici.mpr h))

private theorem block_mono {b c : Branch} {n m : ℕ} (h : n ≤ m) (hc : c ∈ cylinder b n) :
    block c m ⊆ block b n := by
  refine union_subset_union (image_mono (Ici_subset_Ici.mpr h)) ?_
  refine iUnion₂_subset fun d hd ↦ ?_
  have hd' : d ∈ cylinder b n := fun i hi ↦ (hd i (hi.trans_le h)).trans (hc i hi)
  exact (insert_subset_insert (stem_mono d h)).trans (subset_iUnion₂_of_subset d hd' .rfl)

private theorem basic_mono (x : Space) {n m : ℕ} (h : n ≤ m) : basic x m ⊆ basic x n := by
  cases x with
  | lower b => exact sdiff_subset_sdiff_left (block_mono h (mem_cylinder b n))
  | upper b => exact stem_mono b h
  | word _ | extra _ => exact Subset.rfl

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ n, basic x n ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨n, hn⟩ := hu x hx.1
    obtain ⟨m, hm⟩ := hv x hx.2
    exact ⟨max n m, subset_inter ((basic_mono _ (le_max_left _ _)).trans hn)
      ((basic_mono _ (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion S hs x hx := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := hs U hu x hx
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

@[simp] private theorem upper_mem_stem {b c : Branch} {n : ℕ} :
    upper c ∈ stem b n ↔ c = b := by simp [stem, node]

@[simp] private theorem lower_notMem_stem {b c : Branch} {n : ℕ} :
    lower c ∉ stem b n := by simp [stem, node]

@[simp] private theorem extra_notMem_stem {b : Branch} {n k : ℕ} :
    extra k ∉ stem b n := by simp [stem, node]

@[simp] private theorem lower_mem_block {b c : Branch} {n : ℕ} :
    lower c ∈ block b n ↔ c ∈ cylinder b n := by simp [block]

@[simp] private theorem upper_mem_block {b c : Branch} {n : ℕ} :
    upper c ∈ block b n ↔ c ∈ cylinder b n := by simp [block]

@[simp] private theorem extra_mem_block {b : Branch} {n k : ℕ} :
    extra k ∈ block b n ↔ n ≤ k := by simp [block]

private theorem stem_subset_block {b c : Branch} {n : ℕ} (hc : c ∈ cylinder b n) :
    stem c n ⊆ block b n :=
  fun _ hx ↦ Or.inr (mem_iUnion₂.mpr ⟨c, hc, Or.inr hx⟩)

/-- Each prescribed neighbourhood contains its centre. -/
theorem mem_basic (x : Space) (n : ℕ) : x ∈ basic x n := by
  cases x <;> simp [basic, mem_cylinder]

private theorem isOpen_stem (b : Branch) (n : ℕ) : IsOpen (stem b n) := by
  rintro _ (rfl | ⟨k, hk, rfl⟩)
  · exact ⟨n, Subset.rfl⟩
  exact ⟨0, singleton_subset_iff.mpr (Or.inr ⟨k, hk, rfl⟩)⟩

private theorem isOpen_block (b : Branch) (n : ℕ) : IsOpen (block b n) := by
  rintro (c | c | w | k) hx
  · exact ⟨n, sdiff_subset.trans (block_mono le_rfl (lower_mem_block.mp hx))⟩
  · exact ⟨n, stem_subset_block (upper_mem_block.mp hx)⟩
  · exact ⟨0, singleton_subset_iff.mpr hx⟩
  exact ⟨0, singleton_subset_iff.mpr hx⟩

private theorem node_eq {b c : Branch} {k m : ℕ} (h : node b k = node c m) :
    c ∈ cylinder b k := by
  obtain ⟨rfl, he⟩ := Sigma.mk.inj (word.inj h)
  intro i hi
  exact (congrFun (eq_of_heq he) ⟨i, hi⟩).symm

private theorem disjoint_stems {a b : Branch} {n : ℕ} (h : b ∉ cylinder a n) :
    Disjoint (stem a n) (stem b 0) := by
  refine disjoint_left.mpr ?_
  rintro _ (rfl | ⟨k, hk, rfl⟩) hx
  · exact h ((upper_mem_stem.mp hx) ▸ mem_cylinder _ _)
  rcases hx with he | ⟨m, -, he⟩
  · cases he
  exact h fun i hi ↦ node_eq he.symm i (hi.trans_le hk)

private theorem disjoint_block_stem {a b : Branch} {n : ℕ} (h : b ∉ cylinder a n) :
    Disjoint (block a n) (stem b 0) := by
  refine disjoint_left.mpr ?_
  rintro x (⟨k, -, rfl⟩ | hx) hb
  · exact extra_notMem_stem hb
  obtain ⟨c, hc, rfl | hxc⟩ := mem_iUnion₂.mp hx
  · exact lower_notMem_stem hb
  have hbc : b ∉ cylinder c n := fun hbc ↦ h fun i hi ↦ (hbc i hi).trans (hc i hi)
  exact disjoint_left.mp (disjoint_stems hbc) hxc hb

private theorem outside_cylinder {b c : Branch} (h : b ≠ c) : ∃ n, b ∉ cylinder c n := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h
  exact ⟨i + 1, fun he ↦ hi (he i (Nat.lt_succ_self _))⟩

/-- The full upper branch and its limit form a clopen subset. -/
theorem isClopen_stem (b : Branch) : IsClopen (stem b 0) := by
  refine ⟨isOpen_compl_iff.mp ?_, isOpen_stem _ _⟩
  rintro (c | c | w | k) hx
  · by_cases he : b = c
    · subst c
      exact ⟨0, sdiff_subset_compl _ _⟩
    obtain ⟨n, hn⟩ := outside_cylinder he
    exact ⟨n, fun _ h ↦ disjoint_left.mp (disjoint_block_stem hn) h.1⟩
  · obtain ⟨n, hn⟩ := outside_cylinder (show b ≠ c from
      fun he ↦ hx (upper_mem_stem.mpr he.symm))
    exact ⟨n, fun _ h ↦ disjoint_left.mp (disjoint_stems hn) h⟩
  · exact ⟨0, singleton_subset_iff.mpr hx⟩
  exact ⟨0, singleton_subset_iff.mpr hx⟩

/-- The prescribed basic neighbourhoods are open. -/
theorem isOpen_basic (x : Space) (n : ℕ) : IsOpen (basic x n) := by
  cases x with
  | lower b => exact (isOpen_block b n).sdiff (isClopen_stem b).isClosed
  | upper b => exact isOpen_stem b n
  | word w => exact fun _ h ↦ by cases h; exact ⟨n, Subset.rfl⟩
  | extra k => exact fun _ h ↦ by cases h; exact ⟨n, Subset.rfl⟩

/-- Neighbourhoods have the specified countable bases. -/
theorem nhds_basis (x : Space) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basic x) := by
  refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
  · obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨n, hn⟩ := ho x hx
    exact ⟨n, trivial, hn.trans hv⟩
  rintro ⟨n, -, hs⟩
  exact mem_of_superset ((isOpen_basic x n).mem_nhds (mem_basic x n)) hs

instance : FirstCountableTopology Space where
  nhds_generated_countable x := (nhds_basis x).isCountablyGenerated

private theorem word_length {w : Word} {b : Branch} {n : ℕ} (h : word w ∈ block b n) :
    n ≤ w.1 := by
  rcases h with ⟨k, -, he⟩ | h
  · cases he
  obtain ⟨c, -, he | he | ⟨k, hk, he⟩⟩ := mem_iUnion₂.mp h
  · cases he
  · cases he
  cases word.inj he
  exact hk

private theorem all_blocks {x : Space} {b : Branch} (h : ∀ n, x ∈ block b n) :
    x = Space.lower b ∨ x = Space.upper b := by
  cases x with
  | lower c =>
    have he : c = b := funext fun i ↦ lower_mem_block.mp (h (i + 1)) i (Nat.lt_succ_self _)
    exact Or.inl (congrArg Space.lower he)
  | upper c =>
    have he : c = b := funext fun i ↦ upper_mem_block.mp (h (i + 1)) i (Nat.lt_succ_self _)
    exact Or.inr (congrArg Space.upper he)
  | word w => exact (Nat.not_succ_le_self _ (word_length (h (w.1 + 1)))).elim
  | extra k => exact (Nat.not_succ_le_self _ (extra_mem_block.mp (h (k + 1)))).elim

instance : T1Space Space := by
  refine t1Space_iff_specializes_imp_eq.mpr fun x y h ↦ ?_
  have hb (n : ℕ) : x ∈ basic y n :=
    h.pure_le_nhds ((isOpen_basic y n).mem_nhds (mem_basic y n))
  cases y with
  | lower b =>
    refine (all_blocks (fun n ↦ (hb n).1)).resolve_right ?_
    rintro rfl
    exact (hb 0).2 (upper_mem_stem.mpr rfl)
  | upper b =>
    refine (all_blocks (fun n ↦ stem_subset_block (mem_cylinder b n) (hb n))).resolve_left ?_
    rintro rfl
    exact lower_notMem_stem (hb 0)
  | word _ | extra _ => exact hb 0

/-- The upper centres distinguish uncountably many clopen branches. -/
theorem not_countablyManyClopenSets : ¬ CountablyManyClopenSets Space := by
  intro h
  let f : Branch → {U : Set Space | IsClopen U} := fun b ↦ ⟨stem b 0, isClopen_stem b⟩
  have hf : Injective f := by
    intro b c he
    have he' : stem b 0 = stem c 0 := congrArg Subtype.val he
    exact upper_mem_stem.mp (he' ▸ upper_mem_stem.mpr (rfl : b = b) : Space.upper b ∈ stem c 0)
  have : Uncountable Branch := by
    rw [← Cardinal.aleph0_lt_mk_iff]
    simpa [Branch] using Cardinal.aleph0_lt_continuum
  exact not_countable (α := Branch) hf.countable

/-- The finite words of each branch converge to its upper point. -/
theorem tendsto_node (b : Branch) : Tendsto (node b) atTop (𝓝 (Space.upper b)) := by
  refine tendsto_atTop_nhds.mpr fun U hx hu ↦ ?_
  obtain ⟨n, hn⟩ := hu _ hx
  exact ⟨n, fun k hk ↦ hn (Or.inr ⟨k, hk, rfl⟩)⟩

/-- The common extra sequence converges to every lower point. -/
theorem tendsto_extra (b : Branch) : Tendsto extra atTop (𝓝 (Space.lower b)) := by
  refine tendsto_atTop_nhds.mpr fun U hx hu ↦ ?_
  obtain ⟨n, hn⟩ := hu _ hx
  exact ⟨n, fun k hk ↦ hn ⟨extra_mem_block.mpr hk, extra_notMem_stem⟩⟩

/-- The extra sequence has distinct lower limits. -/
theorem not_uniqueSequentialLimits : ¬ UniqueSequentialLimitsSpace Space := by
  intro h
  have he := h.eq_of_tendsto (tendsto_extra fun _ ↦ true) (tendsto_extra fun _ ↦ false)
  exact Bool.noConfusion (congrFun (Space.lower.inj he) 0)

private theorem dense_words_extra : Dense (range word ∪ range extra) := by
  rintro (b | b | w | k)
  · exact mem_closure_of_tendsto (tendsto_extra b)
      (Eventually.of_forall fun n ↦ Or.inr (mem_range_self n))
  · exact mem_closure_of_tendsto (tendsto_node b)
      (Eventually.of_forall fun n ↦ Or.inl (mem_range_self _))
  · exact subset_closure (Or.inl (mem_range_self w))
  exact subset_closure (Or.inr (mem_range_self k))

/-- The finite words and the extra sequence are countable and dense. -/
theorem separable : SeparableSpace Space :=
  ⟨⟨_, (countable_range word).union (countable_range extra), dense_words_extra⟩⟩

/-- The finite words and the extra sequence consist of isolated points. -/
theorem denseIsolated : DenseIsolatedPoints Space := by
  refine dense_words_extra.mono ?_
  rintro _ (⟨w, rfl⟩ | ⟨k, rfl⟩)
  · exact isOpen_basic (word w) 0
  exact isOpen_basic (extra k) 0

/-- The lower copy of the Cantor set is a continuous image of it. -/
theorem continuous_lower : Continuous Space.lower := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_mem_open.mpr fun b hb ↦ ?_
  obtain ⟨n, hn⟩ := hu (Space.lower b) hb
  exact ⟨_, fun _ hc ↦ hn ⟨lower_mem_block.mpr hc, lower_notMem_stem⟩,
    isOpen_cylinder b n, mem_cylinder b n⟩

private theorem compact_stem (b : Branch) : IsCompact (stem b 0) := by
  simpa [stem] using (tendsto_node b).isCompact_insert_range

private theorem countable_stem (b : Branch) : (stem b 0).Countable :=
  ((Ici 0).to_countable.image (node b)).insert _

private theorem extends_word (w : Word) : ∃ b, node b w.1 = word w := by
  rcases w with ⟨n, v⟩
  refine ⟨fun i ↦ if h : i < n then v ⟨i, h⟩ else false, ?_⟩
  simp [node]

private def initial (n : ℕ) : Set Space :=
  extra '' Iio n ∪ ⋃ k ∈ Iio n, range fun v : Fin k → Bool ↦ word ⟨k, v⟩

private theorem initial_finite (n : ℕ) : (initial n).Finite :=
  ((finite_Iio _).image _).union ((finite_Iio _).biUnion fun _ _ ↦ finite_range _)

/-- The complement of an open set containing the lower copy is covered by
finitely many upper branches and finitely many extra isolated points. -/
theorem isCompact_countable_compl {U : Set Space} (hu : IsOpen U)
    (hl : ∀ b, Space.lower b ∈ U) :
    IsCompact Uᶜ ∧ Uᶜ.Countable := by
  classical
  choose n hn using fun b ↦ hu _ (hl b)
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover (fun b ↦ cylinder b (n b))
    (fun b ↦ isOpen_cylinder b (n b)) fun b _ ↦ mem_iUnion.mpr ⟨b, mem_cylinder _ _⟩
  let N := F.sup n
  let K := ⋃ b ∈ F, stem b 0
  have hK : IsCompact K := F.finite_toSet.isCompact_biUnion fun b _ ↦ compact_stem b
  have hc : K.Countable := F.countable_toSet.biUnion fun b _ ↦ countable_stem b
  have miss {y : Space} {c : Branch} (hy : y ∈ Uᶜ) (hm : y ∈ block c N) : y ∈ K := by
    obtain ⟨b, hb, hcb⟩ := mem_iUnion₂.mp (hF (mem_univ c))
    refine mem_iUnion₂.mpr ⟨b, hb, ?_⟩
    by_contra he
    exact hy (hn b ⟨block_mono (Finset.le_sup hb) hcb hm, he⟩)
  have hs : Uᶜ ⊆ initial N ∪ K := by
    rintro (b | b | w | k) hy
    · exact (hy (hl b)).elim
    · exact Or.inr (miss hy (upper_mem_block.mpr (mem_cylinder b N)))
    · rcases lt_or_ge w.1 N with hw | hw
      · exact Or.inl (Or.inr (mem_iUnion₂.mpr ⟨w.1, hw, w.2, rfl⟩))
      obtain ⟨b, he⟩ := extends_word w
      exact Or.inr (miss hy (stem_subset_block (mem_cylinder b N) (Or.inr ⟨_, hw, he⟩)))
    rcases lt_or_ge k N with hk | hk
    · exact Or.inl (Or.inl (mem_image_of_mem extra hk))
    exact Or.inr (miss (c := default) hy (extra_mem_block.mpr hk))
  exact ⟨((initial_finite N).isCompact.union hK).of_isClosed_subset hu.isClosed_compl hs,
    ((initial_finite N).countable.union hc).mono hs⟩

/-- First cover the lower Cantor image and then the remaining compact set. -/
theorem compact : CompactSpace Space := by
  classical
  refine isCompact_univ_iff.mp (isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_)
  obtain ⟨F, hF⟩ := (isCompact_range continuous_lower).elim_finite_subcover U ho
    ((subset_univ _).trans hc)
  have hk := (isCompact_countable_compl (isOpen_biUnion fun i _ ↦ ho i) fun b ↦
    hF (mem_range_self b)).1
  obtain ⟨G, hG⟩ := hk.elim_finite_subcover U ho ((subset_univ _).trans hc)
  refine ⟨F ∪ G, fun x _ ↦ ?_⟩
  by_cases hx : x ∈ ⋃ i ∈ F, U i
  · obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union.mpr (Or.inl hi), hm⟩
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (hG hx)
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_union.mpr (Or.inr hi), hm⟩

/-- A continuous real function is constant on the lower image, and each
neighbourhood of this value misses the images of at most countably many points. -/
theorem functionallyCountable : FunctionallyCountable Space := by
  intro f hf
  let a := f (Space.lower default)
  have he (b : Branch) : f (Space.lower b) = a :=
    tendsto_nhds_unique ((hf.tendsto _).comp (tendsto_extra b))
      ((hf.tendsto _).comp (tendsto_extra default))
  obtain ⟨V, hv, hV⟩ := isGδ_iff_eq_iInter_nat.mp (IsGδ.singleton a)
  have hc (n : ℕ) : (f ⁻¹' V n)ᶜ.Countable := by
    refine (isCompact_countable_compl ((hv n).preimage hf) fun b ↦ ?_).2
    change f (Space.lower b) ∈ V n
    rw [he]
    exact mem_iInter.mp (hV ▸ mem_singleton a : a ∈ ⋂ n, V n) n
  refine ((countable_iUnion fun n ↦ (hc n).image f).insert a).mono ?_
  rintro _ ⟨x, rfl⟩
  by_cases hx : f x = a
  · exact Or.inl hx
  have hn : f x ∉ ⋂ n, V n := by rwa [← hV]
  obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hn)
  exact Or.inr (mem_iUnion.mpr ⟨n, x, hn, rfl⟩)

end TopologyByExample.CantorBranchDouble
