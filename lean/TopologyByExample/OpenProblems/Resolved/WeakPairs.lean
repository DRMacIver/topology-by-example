/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.MetricSpace.Thickening

/-!
# The weak transfinite dimensions of a compactum agree

Fedorchuk's invariant `dim_{wm}` of a compact metrizable space is Borst's ordinal of the family of
finite essential sets of `m`-tuples of disjoint closed sets. All the values with `m ≥ 2` agree. A
pair becomes an `m`-tuple by adding empty members. In the other direction a tuple `f` with union
`P` is replaced by a pair `{d(·, P) ≤ s}`, `{d(·, P) ≥ t}` with small `s < t`: a disjoint open
expansion of this pair can be cut into a disjoint open expansion of `f` with the same union.
If `f` alone is essential, then different `s` give different pairs, so there are continuum many
pairs for each of the at most continuum many tuples, and the pairs can be chosen different for
different tuples.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Metric
open scoped Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Resolved.WeakPairs

open Opit2Ch57To70

/-- Comparison of Borst's ordinals along a map that is injective on the members of `M`. -/
private theorem borstOrdLe_of_map {L L' : Type} {M : Set (Set L)} {M' : Set (Set L')}
    {α : Ordinal.{0}} (φ : L → L') (h : ∀ σ ∈ M, InjOn φ σ ∧ φ '' σ ∈ M')
    (hM : BorstOrdLe M' α) : BorstOrdLe M α := by
  classical
  obtain ⟨r, h0, hpos, hlt⟩ := hM
  let E : Set L → Prop := fun σ ↦ ∃ τ : Set L, τ.Finite ∧ τ.Nonempty ∧ Disjoint σ τ ∧ σ ∪ τ ∈ M
  have key : ∀ σ : Set L, E σ → ∃ τ : Set L', τ.Finite ∧ τ.Nonempty ∧ Disjoint (φ '' σ) τ ∧
      φ '' σ ∪ τ ∈ M' := by
    rintro σ ⟨τ, hf, hn, hd, hm⟩
    obtain ⟨hi, hm'⟩ := h _ hm
    refine ⟨φ '' τ, hf.image φ, hn.image φ, ?_, by rwa [← image_union]⟩
    rintro A hA hB x hx
    obtain ⟨a, ha, rfl⟩ := hA hx
    obtain ⟨b, hb, hab⟩ := hB hx
    exact disjoint_left.1 hd ha (hi (Or.inr hb) (Or.inl ha) hab ▸ hb)
  refine ⟨fun σ ↦ if σ = ∅ ∨ E σ then r (φ '' σ) else 0, by simpa using h0, ?_, ?_⟩
  · intro σ hσ hE
    have hE' : E σ := hE
    simpa only [hE', or_true, ite_true] using hpos _ (hσ.image φ) (key σ hE')
  · intro σ a hσ ha hE
    have hE' : E (insert a σ) := hE
    obtain ⟨τ, hf, hn, hd, hm⟩ := hE
    have hEσ : E σ := by
      refine ⟨insert a τ, hf.insert a, insert_nonempty a τ, ?_, by
        rwa [union_insert, ← insert_union]⟩
      exact disjoint_insert_right.2 ⟨ha, hd.mono_left (subset_insert a σ)⟩
    simp only [hE', hEσ, or_true, ite_true, image_insert_eq]
    refine hlt _ _ (hσ.image φ) ?_ ?_
    · rintro ⟨b, hb, hba⟩
      have := (h _ hm).1 (Or.inl (mem_insert_of_mem a hb)) (Or.inl (mem_insert a σ)) hba
      exact ha (this ▸ hb)
    · simpa only [image_insert_eq] using key _ hE'

variable {X : Type} [TopologicalSpace X]

/-- The unions of the disjoint open expansions of a tuple. -/
private def Exp {k : ℕ} (f : Fin k → Set X) (W : Set X) : Prop :=
  ∃ V : Fin k → Set X, (∀ i, IsOpen (V i) ∧ f i ⊆ V i) ∧
    Pairwise (fun i j ↦ Disjoint (V i) (V j)) ∧ ⋃ i, V i = W

/-- The tuples of disjoint closed sets. -/
private def Good {k : ℕ} (f : Fin k → Set X) : Prop :=
  (∀ i, IsClosed (f i)) ∧ Pairwise (fun i j ↦ Disjoint (f i) (f j))

private theorem exp_of_family {k : ℕ} {f : Fin k → Set X} (hf : Good f) {O : Set X → Set X}
    (hO : ∀ F ∈ range f, IsOpen (O F) ∧ F ⊆ O F) (hd : (range f).PairwiseDisjoint O) :
    Exp f (⋃ F ∈ range f, O F) := by
  classical
  have hrep : ∀ F : range f, ∃ i, f i = F := fun F ↦ F.property
  choose c hc using hrep
  let V : Fin k → Set X := fun i ↦ if c ⟨f i, mem_range_self i⟩ = i then O (f i) else ∅
  refine ⟨V, fun i ↦ ?_, fun i j hij ↦ ?_, ?_⟩
  · by_cases h : c ⟨f i, mem_range_self i⟩ = i
    · simpa only [V, h, ite_true] using hO _ (mem_range_self i)
    · have h1 : f i = ∅ := by
        have h2 : Disjoint (f (c ⟨f i, mem_range_self i⟩)) (f i) := hf.2 h
        rw [hc] at h2
        exact disjoint_self.1 h2
      simp only [V, h, ite_false, isOpen_empty, true_and]
      exact h1.subset
  · by_cases hi : c ⟨f i, mem_range_self i⟩ = i
    · by_cases hj : c ⟨f j, mem_range_self j⟩ = j
      · simp only [V, hi, hj, ite_true]
        refine hd (mem_range_self i) (mem_range_self j) fun h ↦ hij ?_
        rw [← hi, ← hj]
        exact congrArg c (Subtype.ext h)
      · simp [V, hj]
    · simp [V, hi]
  · refine Subset.antisymm (iUnion_subset fun i ↦ ?_) (iUnion₂_subset fun F hF ↦ ?_)
    · by_cases h : c ⟨f i, mem_range_self i⟩ = i
      · simp only [V, h, ite_true]
        exact subset_biUnion_of_mem (u := O) (mem_range_self i)
      · simp [V, h]
    · have h1 : f (c ⟨F, hF⟩) = F := hc ⟨F, hF⟩
      have h2 : c ⟨f (c ⟨F, hF⟩), mem_range_self _⟩ = c ⟨F, hF⟩ := congrArg c (Subtype.ext h1)
      refine Subset.trans ?_ (subset_iUnion V (c ⟨F, hF⟩))
      simp only [V, ite_true, h1, Subset.rfl]

private theorem family_of_exp {k : ℕ} {f : Fin k → Set X} {W : Set X} (hW : Exp f W) :
    ∃ O : Set X → Set X, (∀ F ∈ range f, IsOpen (O F) ∧ F ⊆ O F) ∧
      (range f).PairwiseDisjoint O ∧ ⋃ F ∈ range f, O F = W := by
  obtain ⟨V, hV, hd, rfl⟩ := hW
  refine ⟨fun F ↦ ⋃ i ∈ {i | f i = F}, V i, ?_, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨isOpen_biUnion fun j _ ↦ (hV j).1,
      (hV i).2.trans (subset_biUnion_of_mem (u := V) (show i ∈ {j | f j = f i} from rfl))⟩
  · intro F _ G _ hFG
    refine disjoint_iUnion₂_left.2 fun i hi ↦ disjoint_iUnion₂_right.2 fun j hj ↦ hd ?_
    rintro rfl
    exact hFG (hi.symm.trans hj)
  · refine Subset.antisymm (iUnion₂_subset fun F _ ↦ iUnion₂_subset fun i _ ↦ subset_iUnion V i)
      (iUnion_subset fun i ↦ ?_)
    exact (subset_biUnion_of_mem (u := V) (show i ∈ {j | f j = f i} from rfl)).trans
      (subset_biUnion_of_mem (u := fun F ↦ ⋃ i ∈ {i | f i = F}, V i) (mem_range_self i))

private theorem essential_iff {k : ℕ} (hk : 0 < k) {σ : Set (Fin k → Set X)} (hσ : σ.Nonempty)
    (hg : ∀ f ∈ σ, Good f) :
    IsEssentialClosedSystems (fun f : σ ↦ range f.val) ↔
      ¬ ∃ W : (Fin k → Set X) → Set X, (∀ f ∈ σ, Exp f (W f)) ∧ ⋃ f ∈ σ, W f = univ := by
  classical
  have h1 : ∃ f : σ, (range f.val).Nonempty :=
    ⟨⟨hσ.some, hσ.some_mem⟩, _, mem_range_self (⟨0, hk⟩ : Fin k)⟩
  refine (and_iff_right h1).trans (not_congr ⟨?_, ?_⟩)
  · rintro ⟨O, hO, hU⟩
    refine ⟨fun f ↦ if h : f ∈ σ then ⋃ F ∈ range f, O ⟨f, h⟩ F else ∅, fun f hf ↦ ?_, ?_⟩
    · simp only [hf, dite_true]
      exact exp_of_family (hg f hf) (hO ⟨f, hf⟩).1 (hO ⟨f, hf⟩).2
    · refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨f, hx⟩ := mem_iUnion.1 (hU.symm.subset (mem_univ x))
      refine mem_iUnion₂.2 ⟨f, f.property, ?_⟩
      simpa only [Subtype.coe_prop, dite_true] using hx
  · rintro ⟨W, hW, hU⟩
    choose! O hO using fun (f : Fin k → Set X) (hf : f ∈ σ) ↦ family_of_exp (hW f hf)
    refine ⟨fun f ↦ O f, fun f ↦ ⟨(hO f f.property).1, (hO f f.property).2.1⟩, ?_⟩
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨f, hf, hx⟩ := mem_iUnion₂.1 (hU.symm.subset (mem_univ x))
    exact mem_iUnion.2 ⟨⟨f, hf⟩, (hO f hf).2.2.symm.subset hx⟩

/-- The finite essential sets of `k`-tuples. -/
private def Ess (X : Type) [TopologicalSpace X] (k : ℕ) : Set (Set (Fin k → Set X)) :=
  {σ : Set (Fin k → Set X) | σ.Finite ∧ σ.Nonempty ∧
      (∀ f ∈ σ, (∀ i, IsClosed (f i)) ∧ Pairwise (fun i j => Disjoint (f i) (f j))) ∧
      IsEssentialClosedSystems (fun f : σ => range f.val)}

/-- A map of tuples under which expansions can be pulled back preserves essential sets. -/
private theorem image_mem_ess {k m : ℕ} (hk : 0 < k) (hm : 0 < m)
    {φ : (Fin k → Set X) → Fin m → Set X} {σ : Set (Fin k → Set X)} (hσ : σ ∈ Ess X k)
    (hg : ∀ f ∈ σ, Good (φ f)) (hφ : ∀ f ∈ σ, ∀ W, Exp (φ f) W → Exp f W) :
    φ '' σ ∈ Ess X m := by
  obtain ⟨hf, hn, hgood, he⟩ := hσ
  have hg' : ∀ f ∈ φ '' σ, Good f := forall_mem_image.2 hg
  refine ⟨hf.image φ, hn.image φ, hg', (essential_iff hm (hn.image φ) hg').2 ?_⟩
  rintro ⟨W, hW, hU⟩
  refine (essential_iff hk hn hgood).1 he ⟨fun f ↦ W (φ f), fun f hf ↦
    hφ f hf _ (hW _ (mem_image_of_mem φ hf)), ?_⟩
  rwa [biUnion_image] at hU

/-- Add empty members to a pair. -/
private def pad (m : ℕ) (f : Fin 2 → Set X) (i : Fin m) : Set X :=
  if h : i.val < 2 then f ⟨i.val, h⟩ else ∅

omit [TopologicalSpace X] in
private theorem pad_castLE {m : ℕ} (hm : 2 ≤ m) (f : Fin 2 → Set X) (i : Fin 2) :
    pad m f (Fin.castLE hm i) = f i := by
  simp only [pad, Fin.val_castLE, i.isLt, dite_true]

omit [TopologicalSpace X] in
private theorem pad_injective {m : ℕ} (hm : 2 ≤ m) :
    Function.Injective (pad (X := X) m) := fun f g h ↦ funext fun i ↦ by
  rw [← pad_castLE hm f, h, pad_castLE hm g]

private theorem good_pad {m : ℕ} {f : Fin 2 → Set X} (hf : Good f) : Good (pad m f) := by
  refine ⟨fun i ↦ ?_, fun i j hij ↦ ?_⟩
  · by_cases h : i.val < 2
    · simpa only [pad, h, dite_true] using hf.1 _
    · simp only [pad, h, dite_false, isClosed_empty]
  · by_cases h : i.val < 2
    · by_cases h' : j.val < 2
      · simp only [pad, h, h', dite_true]
        exact hf.2 fun he ↦ hij (Fin.ext (Fin.mk.inj_iff.1 he))
      · simp [pad, h']
    · simp [pad, h]

private theorem exp_of_pad {m : ℕ} (hm : 2 ≤ m) {f : Fin 2 → Set X} {W : Set X}
    (hW : Exp (pad m f) W) : Exp f W := by
  obtain ⟨V, hV, hd, rfl⟩ := hW
  let a : Fin m := Fin.castLE hm 0
  let b : Fin m := Fin.castLE hm 1
  have hab : a ≠ b := fun h ↦ by simpa [a, b] using congrArg Fin.val h
  refine ⟨![⋃ i ∈ {i | i ≠ b}, V i, V b], ?_, ?_, ?_⟩
  · refine Fin.forall_fin_two.2 ⟨⟨isOpen_biUnion fun i _ ↦ (hV i).1, ?_⟩, (hV b).1, ?_⟩
    · refine Subset.trans ?_ (subset_biUnion_of_mem (u := V) (show a ∈ {i | i ≠ b} from hab))
      exact (pad_castLE hm f 0).symm.subset.trans (hV a).2
    · exact (pad_castLE hm f 1).symm.subset.trans (hV b).2
  · have h : Disjoint (⋃ i ∈ {i | i ≠ b}, V i) (V b) := disjoint_iUnion₂_left.2 fun i hi ↦ hd hi
    intro i j hij
    fin_cases i <;> fin_cases j
    · exact absurd rfl hij
    · exact h
    · exact h.symm
    · exact absurd rfl hij
  · refine Subset.antisymm (iUnion_subset (Fin.forall_fin_two.2
      ⟨iUnion₂_subset fun i _ ↦ subset_iUnion V i, subset_iUnion V b⟩)) (iUnion_subset fun i ↦ ?_)
    by_cases h : i = b
    · subst h
      exact subset_iUnion (fun i ↦ (![⋃ i ∈ {i | i ≠ b}, V i, V b] : Fin 2 → Set X) i) 1
    · exact (subset_biUnion_of_mem (u := V) (show i ∈ {i | i ≠ b} from h)).trans
        (subset_iUnion (fun i ↦ (![⋃ i ∈ {i | i ≠ b}, V i, V b] : Fin 2 → Set X) i) 0)

private theorem wmLe_two_of {m : ℕ} (hm : 2 ≤ m) {α : Ordinal.{0}}
    (h : TransfiniteDimWmLe m α X) : TransfiniteDimWmLe 2 α X :=
  borstOrdLe_of_map (M := Ess X 2) (M' := Ess X m) (pad m) (fun _ hσ ↦
    ⟨(pad_injective hm).injOn, image_mem_ess two_pos (two_pos.trans_le hm) hσ
      (fun f hf ↦ good_pad (hσ.2.2.1 f hf)) fun _ _ _ ↦ exp_of_pad hm⟩) h

/-- Choose distinct points, one from each of at most continuum many sets of size at least
continuum. -/
private theorem exists_injective_mem {I Y : Type} (hI : #I ≤ 𝔠) (C : I → Set Y)
    (hC : ∀ i, 𝔠 ≤ #(C i)) : ∃ g : I → Y, Function.Injective g ∧ ∀ i, g i ∈ C i := by
  rcases isEmpty_or_nonempty I with hI0 | hI0
  · exact ⟨isEmptyElim, fun a ↦ isEmptyElim a, fun a ↦ isEmptyElim a⟩
  let Idx : Type := (𝔠).ord.ToType
  have hIdx_card : #Idx = 𝔠 := Cardinal.mk_ord_toType _
  have hIdx_init : ∀ a : Idx, #(Iio a) < 𝔠 := fun a ↦ by
    have h : Cardinal.ord #Idx = typeLT Idx := by
      rw [hIdx_card, Ordinal.type_toType]
    simpa only [hIdx_card] using Cardinal.mk_Iio_lt a h
  obtain ⟨f⟩ := (Cardinal.le_def I Idx).mp (hI.trans_eq hIdx_card.symm)
  obtain ⟨e, he⟩ := f.injective.hasLeftInverse
  have step : ∀ (a : Idx) (old : ∀ b, b < a → Y),
      ∃ y ∈ C (e a), ∀ b (hb : b < a), y ≠ old b hb := by
    intro a old
    by_contra hn
    push Not at hn
    have hsub : C (e a) ⊆ range (fun b : Iio a ↦ old b b.property) := by
      intro y hy
      obtain ⟨b, hb, h⟩ := hn y hy
      exact ⟨⟨b, hb⟩, h.symm⟩
    exact ((hC (e a)).trans (Cardinal.mk_le_mk_of_subset hsub)).not_gt
      (Cardinal.mk_range_le.trans_lt (hIdx_init a))
  let q : Idx → Y := wellFounded_lt.fix fun a old ↦ (step a old).choose
  have hq : ∀ a, q a ∈ C (e a) ∧ ∀ b < a, q a ≠ q b := fun a ↦ by
    have h := (step a fun b _ ↦ q b).choose_spec
    rw [show q a = (step a fun b _ ↦ q b).choose from wellFounded_lt.fix_eq _ a]
    exact h
  refine ⟨fun i ↦ q (f i), fun i j hij ↦ ?_, fun i ↦ ?_⟩
  · rcases lt_trichotomy (f i) (f j) with h | h | h
    · exact absurd hij.symm ((hq _).2 _ h)
    · exact f.injective h
    · exact absurd hij ((hq _).2 _ h)
  · simpa only [he i] using (hq (f i)).1

private theorem mk_isClosed_le [SecondCountableTopology X] : #{Z : Set X // IsClosed Z} ≤ 𝔠 := by
  let B := TopologicalSpace.countableBasis X
  have hB := TopologicalSpace.isBasis_countableBasis X
  have hinj : Function.Injective
      (fun Z : {Z : Set X // IsClosed Z} ↦ {b : B | b.val ⊆ Z.valᶜ}) := by
    have key : ∀ Z : {Z : Set X // IsClosed Z}, ∀ x, x ∉ Z.val ↔
        ∃ b : B, x ∈ b.val ∧ b.val ⊆ Z.valᶜ := fun Z x ↦ by
      constructor
      · intro hx
        obtain ⟨b, hb, hxb, hs⟩ := hB.exists_subset_of_mem_open hx Z.property.isOpen_compl
        exact ⟨⟨b, hb⟩, hxb, hs⟩
      · rintro ⟨b, hxb, hs⟩
        exact hs hxb
    intro Z Z' h
    refine Subtype.ext (Set.ext fun x ↦ not_iff_not.1 ?_)
    rw [key, key]
    exact exists_congr fun b ↦ and_congr_right fun _ ↦ Set.ext_iff.1 h b
  refine (Cardinal.mk_le_of_injective hinj).trans ?_
  have : Countable B := (TopologicalSpace.countable_countableBasis X).to_subtype
  rw [Cardinal.mk_set, ← Cardinal.two_power_aleph0]
  exact Cardinal.power_le_power_left two_ne_zero Cardinal.mk_le_aleph0

/-- For a tuple `f` that is essential by itself there are continuum many pairs whose expansions
give expansions of `f`. -/
private theorem continuum_le_pairs [CompactSpace X] [TopologicalSpace.MetrizableSpace X] {m : ℕ}
    (hm : 0 < m) {f : Fin m → Set X} (hf : Good f) (he : ¬ Exp f univ) :
    𝔠 ≤ #{p : Fin 2 → Set X | Good p ∧ ∀ W, Exp p W → Exp f W} := by
  classical
  let _ := TopologicalSpace.metrizableSpaceMetric X
  have hδ : ∃ δ > 0, ∀ i j, i ≠ j → Disjoint (thickening δ (f i)) (thickening δ (f j)) := by
    have h1 : ∀ p : Fin m × Fin m, ∃ δ > 0, p.1 ≠ p.2 →
        Disjoint (thickening δ (f p.1)) (thickening δ (f p.2)) := by
      intro p
      by_cases hp : p.1 = p.2
      · exact ⟨1, one_pos, fun h ↦ absurd hp h⟩
      · obtain ⟨δ, h0, h⟩ := (hf.2 hp).exists_thickenings (hf.1 _).isCompact (hf.1 _)
        exact ⟨δ, h0, fun _ ↦ h⟩
    choose δ h0 h using h1
    have : Nonempty (Fin m × Fin m) := ⟨⟨0, hm⟩, ⟨0, hm⟩⟩
    obtain ⟨p, hp⟩ := Finite.exists_min δ
    refine ⟨δ p, h0 p, fun i j hij ↦ (h (i, j) hij).mono ?_ ?_⟩ <;>
    exact thickening_mono (hp (i, j)) _
  obtain ⟨t, ht, hd⟩ := hδ
  set P : Set X := ⋃ i, f i with hP
  let u : ℝ → Fin 2 → Set X := fun s ↦ ![cthickening s P, (thickening t P)ᶜ]
  have hgood : ∀ s ∈ Ioo 0 t, Good (u s) := by
    intro s hs
    have h : Disjoint (cthickening s P) (thickening t P)ᶜ :=
      disjoint_compl_right_iff_subset.2 (cthickening_subset_thickening' ht hs.2 P)
    refine ⟨Fin.forall_fin_two.2 ⟨isClosed_cthickening, isOpen_thickening.isClosed_compl⟩, ?_⟩
    intro i j hij
    fin_cases i <;> fin_cases j
    · exact absurd rfl hij
    · exact h
    · exact h.symm
    · exact absurd rfl hij
  have hexp : ∀ s ∈ Ioo 0 t, ∀ W, Exp (u s) W → Exp f W := by
    rintro s hs _ ⟨V, hV, hVd, rfl⟩
    have hV0 : V 0 ⊆ ⋃ i, thickening t (f i) := by
      rw [← thickening_iUnion]
      intro x hx
      by_contra h
      exact disjoint_left.1 (hVd (show (0 : Fin 2) ≠ 1 by decide)) hx ((hV 1).2 h)
    refine ⟨fun i ↦ V 0 ∩ thickening t (f i) ∪ if i = ⟨0, hm⟩ then V 1 else ∅,
      fun i ↦ ⟨?_, ?_⟩, fun i j hij ↦ ?_, ?_⟩
    · refine ((hV 0).1.inter isOpen_thickening).union ?_
      split_ifs
      exacts [(hV 1).1, isOpen_empty]
    · refine Subset.trans (subset_inter ?_ (self_subset_thickening ht _)) subset_union_left
      exact ((subset_iUnion f i).trans (self_subset_cthickening P)).trans (hV 0).2
    · have h01 : Disjoint (V 0) (V 1) := hVd (by decide)
      have h1 : Disjoint (V 0 ∩ thickening t (f i)) (V 0 ∩ thickening t (f j)) :=
        (hd i j hij).mono inter_subset_right inter_subset_right
      have h2 : ∀ l, Disjoint (V 0 ∩ thickening t (f l)) (V 1) := fun l ↦
        h01.mono_left inter_subset_left
      by_cases hi : i = ⟨0, hm⟩
      · have hj : j ≠ ⟨0, hm⟩ := fun h ↦ hij (hi.trans h.symm)
        simp only [hi, hj, ite_true, ite_false, union_empty]
        rw [hi] at h1
        exact disjoint_union_left.2 ⟨h1, (h2 j).symm⟩
      · by_cases hj : j = ⟨0, hm⟩
        · simp only [hi, hj, ite_true, ite_false, union_empty]
          rw [hj] at h1
          exact disjoint_union_right.2 ⟨h1, h2 i⟩
        · simpa only [hi, hj, ite_false, union_empty] using h1
    · refine Subset.antisymm (iUnion_subset fun i ↦ union_subset ?_ ?_)
        (iUnion_subset (Fin.forall_fin_two.2 ⟨fun x hx ↦ ?_, fun x hx ↦ ?_⟩))
      · exact inter_subset_left.trans (subset_iUnion V 0)
      · split_ifs
        exacts [subset_iUnion V 1, empty_subset _]
      · obtain ⟨i, hi⟩ := mem_iUnion.1 (hV0 hx)
        exact mem_iUnion.2 ⟨i, Or.inl ⟨hx, hi⟩⟩
      · exact mem_iUnion.2 ⟨⟨0, hm⟩, Or.inr (by simpa using hx)⟩
  have hinj : ∀ s ∈ Ioo 0 t, ∀ s' ∈ Ioo 0 t, s < s' → u s ≠ u s' := by
    intro s hs s' hs' hss h
    have h0 : cthickening s P = cthickening s' P := congrFun h 0
    have h1 : cthickening s P = thickening s' P :=
      (cthickening_subset_thickening' hs'.1 hss P).antisymm
        ((thickening_subset_cthickening s' P).trans h0.symm.subset)
    refine he (hexp s hs univ ⟨![cthickening s P, (cthickening s P)ᶜ],
      Fin.forall_fin_two.2 ⟨⟨?_, Subset.rfl⟩, isClosed_cthickening.isOpen_compl, ?_⟩, ?_, ?_⟩)
    · exact h1 ▸ isOpen_thickening
    · exact compl_subset_compl.2 (cthickening_subset_thickening' ht hs.2 P)
    · intro i j hij
      fin_cases i <;> fin_cases j
      · exact absurd rfl hij
      · exact disjoint_compl_right
      · exact disjoint_compl_left
      · exact absurd rfl hij
    · refine eq_univ_of_forall fun x ↦ mem_iUnion.2 ?_
      by_cases hx : x ∈ cthickening s P
      exacts [⟨0, hx⟩, ⟨1, hx⟩]
  rw [← Cardinal.mk_Ioo_real ht]
  refine Cardinal.mk_le_of_injective
    (f := fun s : Ioo 0 t ↦ ⟨u s, hgood s s.property, hexp s s.property⟩) ?_
  intro s s' h
  have h' : u s = u s' := congrArg Subtype.val h
  rcases lt_trichotomy s.val s'.val with hl | hl | hl
  · exact absurd h' (hinj s s.property s' s'.property hl)
  · exact Subtype.ext hl
  · exact absurd h'.symm (hinj s' s'.property s s.property hl)

/-- Every tuple of disjoint closed sets in a normal space has an expansion. -/
private theorem exists_exp [NormalSpace X] {k : ℕ} {f : Fin k → Set X} (hf : Good f) :
    ∃ W, Exp f W := by
  classical
  have h : ∀ p : Fin k × Fin k, ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧
      (p.1 ≠ p.2 → f p.1 ⊆ U ∧ f p.2 ⊆ V ∧ Disjoint U V) := by
    intro p
    by_cases hp : p.1 = p.2
    · exact ⟨∅, ∅, isOpen_empty, isOpen_empty, fun h ↦ absurd hp h⟩
    · obtain ⟨U, V, hU, hV, h1, h2, h3⟩ := normal_separation (hf.1 p.1) (hf.1 p.2) (hf.2 hp)
      exact ⟨U, V, hU, hV, fun _ ↦ ⟨h1, h2, h3⟩⟩
  choose U V hU hV hUV using h
  refine ⟨_, fun i ↦ ⋂ j ∈ {j | j ≠ i}, U (i, j) ∩ V (j, i), fun i ↦ ⟨?_, ?_⟩, ?_, rfl⟩
  · exact (toFinite _).isOpen_biInter fun j _ ↦ (hU _).inter (hV _)
  · exact subset_iInter₂ fun j hj ↦
      subset_inter (hUV (i, j) (Ne.symm hj)).1 (hUV (j, i) hj).2.1
  · intro i j hij
    refine (hUV (i, j) hij).2.2.mono ?_ ?_
    · exact (biInter_subset_of_mem (show j ∈ {j | j ≠ i} from hij.symm)).trans inter_subset_left
    · exact (biInter_subset_of_mem (show i ∈ {i | i ≠ j} from hij)).trans inter_subset_right

private theorem not_exp_univ [NormalSpace X] {k : ℕ} (hk : 0 < k) {σ : Set (Fin k → Set X)}
    (hσ : σ ∈ Ess X k) {f : Fin k → Set X} (hf : f ∈ σ) : ¬ Exp f univ := by
  classical
  intro h
  choose! W hW using fun (g : Fin k → Set X) (hg : g ∈ σ) ↦ exists_exp (hσ.2.2.1 g hg)
  refine (essential_iff hk hσ.2.1 hσ.2.2.1).1 hσ.2.2.2 ⟨Function.update W f univ, fun g hg ↦ ?_, ?_⟩
  · by_cases hgf : g = f
    · subst hgf
      simpa using h
    · simpa [hgf] using hW g hg
  · exact eq_univ_of_forall fun x ↦ mem_iUnion₂.2 ⟨f, hf, by simp⟩

private theorem wmLe_of_two [CompactSpace X] [TopologicalSpace.MetrizableSpace X] {m : ℕ}
    (hm : 0 < m) {α : Ordinal.{0}} (h : TransfiniteDimWmLe 2 α X) : TransfiniteDimWmLe m α X := by
  classical
  let I : Type := {f : Fin m → Set X // Good f ∧ ¬ Exp f univ}
  have hI : #I ≤ 𝔠 := by
    have h1 : Function.Injective
        (fun (f : I) (i : Fin m) ↦ (⟨f.val i, f.property.1.1 i⟩ : {Z : Set X // IsClosed Z})) :=
      fun f g h ↦ Subtype.ext (funext fun i ↦ congrArg Subtype.val (congrFun h i))
    refine (Cardinal.mk_le_of_injective h1).trans ?_
    let _ := TopologicalSpace.metrizableSpaceMetric X
    rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_fin]
    exact (Cardinal.power_le_power_right mk_isClosed_le).trans
      (Cardinal.power_nat_le Cardinal.aleph0_le_continuum)
  obtain ⟨g, hg, hgC⟩ := exists_injective_mem hI
    (fun f ↦ {p : Fin 2 → Set X | Good p ∧ ∀ W, Exp p W → Exp f.val W})
    fun f ↦ continuum_le_pairs hm f.property.1 f.property.2
  let φ : (Fin m → Set X) → Fin 2 → Set X := fun f ↦
    if h : Good f ∧ ¬ Exp f univ then g ⟨f, h⟩ else fun _ ↦ ∅
  have hφ : ∀ σ ∈ Ess X m, ∀ f ∈ σ, ∃ h : Good f ∧ ¬ Exp f univ, φ f = g ⟨f, h⟩ :=
    fun σ hσ f hf ↦ by
      have h : Good f ∧ ¬ Exp f univ := ⟨hσ.2.2.1 f hf, not_exp_univ hm hσ hf⟩
      exact ⟨h, dite_eq_left h⟩
  refine borstOrdLe_of_map (M := Ess X m) (M' := Ess X 2) φ (fun σ hσ ↦ ⟨?_, ?_⟩) h
  · intro f hf f' hf' hff
    obtain ⟨h1, h2⟩ := hφ σ hσ f hf
    obtain ⟨h1', h2'⟩ := hφ σ hσ f' hf'
    exact congrArg Subtype.val (hg (h2.symm.trans (hff.trans h2')))
  · refine image_mem_ess hm two_pos hσ (fun f hf ↦ ?_) fun f hf ↦ ?_
    · obtain ⟨h1, h2⟩ := hφ σ hσ f hf
      exact h2 ▸ (hgC ⟨f, h1⟩).1
    · obtain ⟨h1, h2⟩ := hφ σ hσ f hf
      exact h2 ▸ (hgC ⟨f, h1⟩).2

/-- For a compact metrizable space the weak transfinite dimensions `dim_{wm}`, `m ≥ 2`, all
agree. -/
public theorem op4597 : FedorchukTransfiniteDimWmStability := by
  intro m hm X _ _ _ α
  exact ⟨fun h ↦ wmLe_of_two (by omega) (wmLe_two_of hm h),
    fun h ↦ wmLe_of_two (by omega) (wmLe_two_of (by omega) h)⟩

end TopologyByExample.OpenProblems.Resolved.WeakPairs
