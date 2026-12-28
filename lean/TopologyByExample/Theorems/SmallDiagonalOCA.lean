/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalTight
public import TopologyByExample.Theorems.PfaCharacter.Balogh
public import TopologyByExample.Axioms.PFAConsequences
public import TopologyByExample.Theorems.SmallDiagonalCH
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
public import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
public import TopologyByExample.Theorems.SparseTwin009
import Mathlib.Topology.Metrizable.Basic

/-!
# The Open Coloring Axiom and small diagonals

Use the colouring of Dow and Pavlov, *More about spaces with a small
diagonal*, Lemma 12, on all pairs of disjoint sequences from a fixed
countable dense set which converge to different limits. A countable
cover by independent sets gives a countable network at sequence limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter Function
open Cardinal hiding univ

namespace TopologyByExample.SmallDiagonal

variable {X : Type*} [TopologicalSpace X] {d : ℕ → X}

private abbrev Pair := (ℕ → ℕ) × (ℕ → ℕ)

private def Good (d : ℕ → X) (p : Pair) : Prop :=
  (∀ i j, p.1 i ≠ p.2 j) ∧
  ∃ z : X × X, z.1 ≠ z.2 ∧
    Tendsto (d ∘ p.1) atTop (𝓝 z.1) ∧ Tendsto (d ∘ p.2) atTop (𝓝 z.2)

private def Cross (p q : Pair) : Prop := ∃ i j, p.1 i = q.2 j

private theorem open_cross : IsOpen {x : Pair × Pair | Cross x.1 x.2} := by
  have eq : {x : Pair × Pair | Cross x.1 x.2} =
      ⋃ i : ℕ, ⋃ j : ℕ, {x : Pair × Pair | x.1.1 i = x.2.2 j} := by
    ext
    simp [Cross]
  rw [eq]
  refine isOpen_iUnion fun i ↦ isOpen_iUnion fun j ↦ ?_
  have hf : Continuous (fun x : Pair × Pair ↦ (x.1.1 i, x.2.2 j)) :=
    ((continuous_apply i).comp continuous_fst.fst).prodMk
      ((continuous_apply j).comp continuous_snd.snd)
  exact (isOpen_discrete (diagonal ℕ)).preimage hf

variable [CompactSpace X] [T2Space X]

private theorem no_clique (h : SmallDiagonal X) (p : OmegaOne → Pair)
    (hp : ∀ a, Good d (p a))
    (he : ∀ a b, a ≠ b → Cross (p a) (p b) ∨ Cross (p b) (p a)) : False := by
  choose z hz hx hy using fun a ↦ (hp a).2
  obtain ⟨V, ho, hu⟩ := uncountable_rectangle h z hz
  let S := {a | (z a).1 ∈ V ∧ (z a).2 ∉ closure V}
  have hs (a : S) : ∃ n, ∀ m ≥ n, d ((p a).1 m) ∈ V ∧ d ((p a).2 m) ∉ closure V :=
    eventually_atTop.mp (((hx a).eventually (ho.mem_nhds a.property.1)).and
      ((hy a).eventually (isClosed_closure.isOpen_compl.mem_nhds a.property.2)))
  choose n hn using hs
  let code (a : S) : ℕ × (ℕ → ℕ) × (ℕ → ℕ) :=
    (n a, fun i ↦ if i < n a then (p a).1 i else 0, fun i ↦ if i < n a then (p a).2 i else 0)
  have nc (a b : S) (h : code a = code b) : ¬ Cross (p a) (p b) := by
    rintro ⟨i, j, hij⟩
    have e : n a = n b := congrArg Prod.fst h
    by_cases hi : i < n a
    · have hh := congrFun (congrArg (fun c ↦ c.2.1) h) i
      have hi' : i < n b := e ▸ hi
      simp only [code, ite_eq_left hi, ite_eq_left hi'] at hh
      exact (hp b).1 i j (hh.symm.trans hij)
    by_cases hj : j < n b
    · have hh := congrFun (congrArg (fun c ↦ c.2.2) h) j
      have hj' : j < n a := e.symm ▸ hj
      simp only [code, ite_eq_left hj, ite_eq_left hj'] at hh
      exact (hp a).1 i j (hij.trans hh.symm)
    exact (hn b j (le_of_not_gt hj)).2 (subset_closure (hij ▸ (hn a i (le_of_not_gt hi)).1))
  let key (a : S) : Σ n : ℕ, (Fin n → ℕ) × (Fin n → ℕ) :=
    ⟨n a, fun i ↦ (p a).1 i, fun i ↦ (p a).2 i⟩
  let expand (c : Σ n : ℕ, (Fin n → ℕ) × (Fin n → ℕ)) :=
    (c.1, fun i ↦ if h : i < c.1 then c.2.1 ⟨i, h⟩ else 0,
      fun i ↦ if h : i < c.1 then c.2.2 ⟨i, h⟩ else 0)
  have eq (a : S) : code a = expand (key a) := by
    simp only [code, expand, key, dite_eq_ite]
  apply hu
  apply countable_coe_iff.mp
  apply Injective.countable (f := key)
  intro a b h
  have heq : code a = code b := by rw [eq, eq, h]
  exact Subtype.ext (by_contra fun hne ↦ (he a b hne).elim (nc a b heq) (nc b a heq.symm))

private def Separates (d : ℕ → X) (A : ℕ → Set ℕ) : Prop :=
  ∀ p : Pair, Good d p → ∃ n, (∀ i, p.1 i ∈ A n) ∧ ∀ j, p.2 j ∉ A n

private theorem separators (ho : SetTheory.OCA) (h : SmallDiagonal X) (d : ℕ → X) :
    ∃ A : ℕ → Set ℕ, Separates d A := by
  let S := {p : Pair // Good d p}
  let K := {x : S × S | Cross x.1.val x.2.val ∨ Cross x.2.val x.1.val}
  have hk : IsOpen K := by
    have hl : Continuous (fun x : S × S ↦ (x.1.val, x.2.val)) :=
      (continuous_subtypeVal.comp continuous_fst).prodMk (continuous_subtypeVal.comp continuous_snd)
    exact (open_cross.preimage hl).union (open_cross.preimage (hl.comp continuous_swap))
  let := metrizableSpaceMetric Pair
  rcases ho S K hk (fun _ _ h ↦ Or.symm h) with ⟨H, hu, hc⟩ | ⟨C, hc, hi⟩
  · obtain ⟨e⟩ : Nonempty (OmegaOne ↪ H) := (Cardinal.le_def _ _).mp (by
      rw [OrdinalCardinalities.omegaOne, ← not_lt, lt_aleph_one_iff, le_aleph0_iff_set_countable]
      exact hu)
    exact (no_clique h (fun a ↦ (e a).val.val) (fun a ↦ (e a).val.property)
      (fun a b hab ↦ hc _ (e a).property _ (e b).property
        (fun he ↦ hab (e.injective (Subtype.ext he))))).elim
  · let A (n : ℕ) := {i | ∃ p ∈ C n, ∃ j, p.val.1 j = i}
    refine ⟨A, fun p hp ↦ ?_⟩
    let s : S := ⟨p, hp⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (show s ∈ ⋃ n, C n from hc ▸ mem_univ s)
    refine ⟨n, fun i ↦ ⟨s, hn, i, rfl⟩, ?_⟩
    rintro j ⟨q, hq, i, hij⟩
    by_cases he : q = s
    · subst q
      exact hp.1 i j hij
    exact hi n q hq s hn he (.inl ⟨i, j, hij⟩)

private def test (A : ℕ → Set ℕ) (F : Finset ℕ) : Set ℕ :=
  {i | ∀ n ∈ F, i ∈ A n}

omit [CompactSpace X] [T2Space X] in
private theorem finite_test [SeqCompactSpace X] {A : ℕ → Set ℕ} (h : Separates d A)
    {x : X} {a : ℕ → ℕ} (ha : Tendsto (d ∘ a) atTop (𝓝 x))
    {V : Set X} (ho : IsOpen V) (hx : x ∈ V) (hv : ∀ i, d (a i) ∈ V) :
    ∃ F : Finset ℕ, (∀ i, a i ∈ test A F) ∧ d '' test A F ⊆ V := by
  classical
  by_contra! he
  let F (m : ℕ) := (Finset.range (m + 1)).filter fun n ↦ ∀ i, a i ∈ A n
  have hb (m : ℕ) : ∃ j ∈ test A (F m), d j ∉ V := by
    obtain ⟨_, ⟨j, hj, rfl⟩, hne⟩ := not_subset.mp (he (F m) fun i n hn ↦
      (Finset.mem_filter.mp hn).2 i)
    exact ⟨j, hj, hne⟩
  choose b hmem hnot using hb
  obtain ⟨y, φ, hm, ht⟩ := SeqCompactSpace.tendsto_subseq (d ∘ b)
  have hy : y ∉ V := ho.isClosed_compl.mem_of_tendsto ht (.of_forall fun n ↦ hnot (φ n))
  have hg : Good d (a, b ∘ φ) := by
    refine ⟨fun i j he ↦ ?_, (x, y), fun e ↦ hy ((show x = y from e) ▸ hx), ha, ht⟩
    exact hnot (φ j) ((show a i = b (φ j) from he) ▸ hv i)
  obtain ⟨n, hn, hn'⟩ := h _ hg
  exact hn' n (hmem (φ n) n (Finset.mem_filter.mpr
    ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (hm.id_le n)), hn⟩))

variable [SeqCompactSpace X]

private theorem limit_test {A : ℕ → Set ℕ} (h : Separates d A)
    {x : X} {a : ℕ → ℕ} (ha : Tendsto (d ∘ a) atTop (𝓝 x))
    {V : Set X} (ho : IsOpen V) (hx : x ∈ V) :
    ∃ F : Finset ℕ, x ∈ closure (d '' test A F) ∧ closure (d '' test A F) ⊆ V := by
  obtain ⟨W, hw, hc, hs⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hx)
  have hxw := mem_interior_iff_mem_nhds.mpr hw
  obtain ⟨n, hn⟩ := eventually_atTop.mp (ha.eventually (isOpen_interior.mem_nhds hxw))
  have ht : Tendsto (d ∘ fun i ↦ a (i + n)) atTop (𝓝 x) := ha.comp (tendsto_add_atTop_nat n)
  obtain ⟨F, hf, hsub⟩ :=
    finite_test h ht isOpen_interior hxw fun i ↦ hn _ (Nat.le_add_left n i)
  exact ⟨F, mem_closure_of_tendsto ht (.of_forall fun i ↦ mem_image_of_mem _ (hf i)),
    (closure_minimal (hsub.trans interior_subset) hc).trans hs⟩

private theorem network_diagonal {A : ℕ → Set ℕ} (h : Separates d A) (hd : DenseRange d) :
    IsGδ (diagonal X) := by
  let K (F : Finset ℕ) := closure (d '' test A F)
  let I := {p : Finset ℕ × Finset ℕ // Disjoint (K p.1) (K p.2)}
  have he (p : I) : ∃ U : Set (X × X), IsOpen U ∧ diagonal X ⊆ U ∧
      closure U ⊆ (K p.val.1 ×ˢ K p.val.2)ᶜ := by
    refine normal_exists_closure_subset isClosed_diagonal
      (isClosed_closure.prod isClosed_closure).isOpen_compl ?_
    rintro ⟨x, y⟩ he ⟨hx, hy⟩
    exact disjoint_left.mp p.property hx ((show x = y from he).symm ▸ hy)
  choose U hu hs hsub using he
  have hc : (insert univ (range U)).Countable := (countable_range U).insert _
  obtain ⟨V, hv⟩ := hc.exists_eq_range (insert_nonempty _ _)
  have hv' (n : ℕ) : IsOpen (V n) ∧ diagonal X ⊆ V n := by
    have hn : V n ∈ insert univ (range U) := hv.symm ▸ mem_range_self n
    rcases hn with h | ⟨p, hp⟩
    · rw [h]
      exact ⟨isOpen_univ, subset_univ _⟩
    rw [← hp]
    exact ⟨hu p, hs p⟩
  suffices eq : (⋂ n, V n) = diagonal X from
    eq ▸ IsGδ.iInter_of_isOpen fun n ↦ (hv' n).1
  refine Subset.antisymm ?_ (subset_iInter fun n ↦ (hv' n).2)
  rintro ⟨x, y⟩ hxy
  by_contra hne
  obtain ⟨W, hx, hw, Z, hy, hz, hdisj⟩ := exists_open_nhds_disjoint_closure
    (show x ≠ y from hne)
  have hh (n : ℕ) : ∃ p : ℕ × ℕ, Prod.map d d p ∈ W ×ˢ Z ∩ ⋂ i ≤ n, V i := by
    have ho := (hw.prod hz).inter ((finite_le_nat n).isOpen_biInter fun i _ ↦ (hv' i).1)
    obtain ⟨_, hh, p, rfl⟩ := dense_iff_inter_open.mp (hd.prodMap hd) _ ho
      ⟨(x, y), ⟨hx, hy⟩, mem_iInter₂.mpr fun i _ ↦ mem_iInter.mp hxy i⟩
    exact ⟨p, hh⟩
  choose p hp using hh
  obtain ⟨z, φ, hm, ht⟩ := SeqCompactSpace.tendsto_subseq (Prod.map d d ∘ p)
  have hzx : z.1 ∈ closure W :=
    mem_closure_of_tendsto ht.fst_nhds (.of_forall fun n ↦ (hp (φ n)).1.1)
  have hzy : z.2 ∈ closure Z :=
    mem_closure_of_tendsto ht.snd_nhds (.of_forall fun n ↦ (hp (φ n)).1.2)
  obtain ⟨P, Q, hP, hQ, hzP, hzQ, hPQ⟩ := t2_separation
    (show z.1 ≠ z.2 from fun h ↦ disjoint_left.mp hdisj hzx (h.symm ▸ hzy))
  obtain ⟨F, hF, hFP⟩ := limit_test h (a := fun i ↦ (p (φ i)).1) ht.fst_nhds hP hzP
  obtain ⟨G, hG, hGQ⟩ := limit_test h (a := fun i ↦ (p (φ i)).2) ht.snd_nhds hQ hzQ
  let t : I := ⟨(F, G), hPQ.mono hFP hGQ⟩
  obtain ⟨n, hn⟩ := show U t ∈ range V from hv ▸ mem_insert_of_mem _ (mem_range_self t)
  refine hsub t (mem_closure_of_tendsto ht ?_) ⟨hF, hG⟩
  rw [← hn]
  exact (hm.tendsto_atTop.eventually (eventually_ge_atTop n)).mono fun i hi ↦
    mem_iInter₂.mp (hp (φ i)).2 _ hi

/-- Under OCA, a separable compact Hausdorff space with a small diagonal
is metrizable if it is sequentially compact. -/
theorem metrizable_of_oca_separable [SeparableSpace X] (ho : SetTheory.OCA)
    (h : SmallDiagonal X) : MetrizableSpace X := by
  cases isEmpty_or_nonempty X
  · infer_instance
  obtain ⟨d, hd⟩ := exists_dense_seq X
  obtain ⟨A, ha⟩ := separators ho h d
  exact CompactHausdorff.compact_t2_gDelta_diagonal_metrizable (network_diagonal ha hd)

private theorem metrizable_of_oca_small {Y : Type} [TopologicalSpace Y] [CompactSpace Y]
    [T2Space Y] [SeqCompactSpace Y] (ho : SetTheory.OCA) (h : SmallDiagonal Y) :
    MetrizableSpace Y := by
  refine SmallDiagonalReflection.metrizable_of_separable_closures h fun S hc ↦ ?_
  have := hc.to_subtype
  have : CompactSpace (closure S) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : SeqCompactSpace (closure S) :=
    isClosed_closure.isClosedEmbedding_subtypeVal.seqCompactSpace
  have : SeparableSpace (closure S) :=
    (denseRange_inclusion_iff (subset_closure (s := S))).mpr Subset.rfl |>.separableSpace'
  exact metrizable_of_oca_separable ho (of_injective continuous_subtypeVal Subtype.val_injective h)

/-- Under OCA a compact Hausdorff space with a small diagonal is metrizable
if it is sequentially compact. -/
theorem metrizable_of_oca (ho : SetTheory.OCA) (h : SmallDiagonal X) : MetrizableSpace X := by
  have : SeparableSpace X := by
    by_contra hn
    obtain ⟨f, hf⟩ := Szentmiklossy.exists_leftSeparated hn
    let K := closure (range f)
    let p (a : OmegaOne) : K := ⟨f a, subset_closure (mem_range_self a)⟩
    have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
    have : SeqCompactSpace K := isClosed_closure.isClosedEmbedding_subtypeVal.seqCompactSpace
    have : Small.{0} K := small_closure f
    let e := (equivShrink.{0} K).symm
    let : TopologicalSpace (Shrink.{0} K) := TopologicalSpace.induced e inferInstance
    let q := e.toHomeomorphOfIsInducing ⟨rfl⟩
    have := q.symm.compactSpace
    have := q.isEmbedding.t2Space
    have := q.isClosedEmbedding.seqCompactSpace
    have := metrizable_of_oca_small ho ((invariant q).mpr
      (of_injective continuous_subtypeVal Subtype.val_injective h))
    have := q.symm.isEmbedding.metrizableSpace
    obtain ⟨D, hc, hs, hd⟩ := exists_countable_dense_subset (range p)
    have := hc.to_subtype
    choose a ha using fun z : D ↦ hs z.property
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
    obtain ⟨c, hbc⟩ := exists_gt b
    apply hf c
    have he : Subtype.val '' D ⊆ f '' Iio c := by
      rintro _ ⟨z, hz, rfl⟩
      exact ⟨a ⟨z, hz⟩, (hb (mem_range_self _)).trans_lt hbc,
        congrArg Subtype.val (ha ⟨z, hz⟩)⟩
    exact closure_mono he (image_closure_subset_closure_image continuous_subtypeVal
      ⟨p c, hd (mem_range_self c), rfl⟩)
  exact metrizable_of_oca_separable ho h

omit [SeqCompactSpace X] in
/-- Dow and Pavlov's theorem under the Proper Forcing Axiom. -/
theorem metrizable_of_pfa (hp : SetTheory.PFA) (h : SmallDiagonal X) : MetrizableSpace X := by
  have := countablyTight h
  have : SeqCompactSpace X := CompactHausdorff.seqCompact_of_pfa hp
  exact metrizable_of_oca (SetTheory.oca_of_pfa hp) h

end TopologyByExample.SmallDiagonal
