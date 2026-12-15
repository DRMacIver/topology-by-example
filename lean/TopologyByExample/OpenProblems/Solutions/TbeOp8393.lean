/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.UltrafilterCardinalities
public import TopologyByExample.Theorems.CompactnessVariants
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.NatEmbedding
public import Mathlib.Topology.Baire.Lemmas

/-!
# A countably compact totally separated space that is not Baire (TBE-OP-8393)

Let `ω*` be the space of free ultrafilters on `ℕ`. Every infinite subset of `ω*` has more than
continuum many accumulation points: it contains a sequence with pairwise disjoint traces on `ℕ`,
and binding a free ultrafilter of indices along the sequence gives injectively many
accumulation points. Choose distinct points `x(n, E)`, one in each basic clopen set `E*` at each
level `n`; there are only continuum many of them. Refine the topology of `ω*` by declaring open
the tails `T k`, the chosen points of level greater than `k`. Each tail is dense, the tails have
empty intersection, so the refinement is not Baire. Clopen sets of `ω*` stay clopen, so it is
totally separated. Every infinite set has an accumulation point in `ω*` which was not chosen,
whose neighbourhoods are unchanged, so it is countably compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal Ordinal Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8393

namespace LayeredRemainder

/-- The free ultrafilters on `ℕ`: the remainder of the Stone–Čech compactification. -/
abbrev Rem : Type := {u : Ultrafilter ℕ // (u : Filter ℕ) ≤ cofinite}

/-- Membership in a bound ultrafilter. -/
theorem mem_bind {v : Ultrafilter ℕ} {a : ℕ → Ultrafilter ℕ} {E : Set ℕ} :
    E ∈ v.bind a ↔ {n | E ∈ a n} ∈ v :=
  Filter.mem_bind'

/-- A set in a free ultrafilter is infinite. -/
theorem infinite_of_mem {v : Ultrafilter ℕ} (hv : (v : Filter ℕ) ≤ cofinite) {E : Set ℕ}
    (hE : E ∈ v) : E.Infinite := by
  intro h
  exact Ultrafilter.compl_notMem_iff.mpr hE (hv h.compl_mem_cofinite)

section Bind

variable {a : ℕ → Ultrafilter ℕ} {B : ℕ → Set ℕ}

/-- Binding along ultrafilters with disjoint traces detects unions of traces. -/
theorem mem_bind_iUnion (hB : Pairwise (Disjoint on B)) (hBa : ∀ n, B n ∈ a n)
    (v : Ultrafilter ℕ) (S : Set ℕ) : (⋃ n ∈ S, B n) ∈ v.bind a ↔ S ∈ v := by
  rw [mem_bind]
  have : {n | (⋃ m ∈ S, B m) ∈ a n} = S := by
    ext n
    constructor
    · intro h
      by_contra hn
      have hdisj : Disjoint (B n) (⋃ m ∈ S, B m) := by
        refine Set.disjoint_iUnion₂_right.mpr fun m hm ↦ hB fun e ↦ hn (e ▸ hm)
      have := inter_mem (hBa n) h
      rw [hdisj.inter_eq] at this
      exact Ultrafilter.empty_notMem this
    · intro hn
      exact mem_of_superset (hBa n) (subset_biUnion_of_mem (u := B) hn)
  rw [this]

/-- Binding along ultrafilters with disjoint traces is injective. -/
theorem bind_injective (hB : Pairwise (Disjoint on B)) (hBa : ∀ n, B n ∈ a n) :
    Function.Injective fun v : Ultrafilter ℕ ↦ v.bind a := by
  intro v w h
  refine Ultrafilter.ext fun S ↦ ?_
  rw [← mem_bind_iUnion hB hBa v S, ← mem_bind_iUnion hB hBa w S]
  simp only at h
  rw [h]

/-- Binding a free ultrafilter along ultrafilters with disjoint traces is free. -/
theorem bind_le_cofinite (hB : Pairwise (Disjoint on B)) (hBa : ∀ n, B n ∈ a n)
    {v : Ultrafilter ℕ} (hv : (v : Filter ℕ) ≤ cofinite) :
    ((v.bind a : Ultrafilter ℕ) : Filter ℕ) ≤ cofinite := by
  intro E hE
  change E ∈ v.bind a
  rw [mem_bind]
  apply hv
  rw [mem_cofinite] at hE ⊢
  refine (hE.biUnion fun k _ ↦ (?_ : {n | k ∈ B n}.Finite)).subset ?_
  · refine Set.Subsingleton.finite fun n hn m hm ↦ ?_
    by_contra h
    exact Set.disjoint_left.mp (hB h) hn hm
  · intro n hn
    simp only [mem_compl_iff, mem_ofPred_eq] at hn
    by_contra h
    simp only [mem_iUnion, mem_ofPred_eq, exists_prop, not_exists, not_and] at h
    exact hn (mem_of_superset (hBa n) fun k hk ↦ by_contra fun hkE ↦ h k hkE hk)

end Bind

/-- There are more than continuum many free ultrafilters on `ℕ`. -/
theorem continuum_lt_mk_rem : 𝔠 < #Rem := by
  by_contra h
  push Not at h
  have hs := UltrafilterCardinalities.strong
  change #(ℕ ⊕ Rem) = 2 ^ 𝔠 at hs
  rw [mk_sum, Cardinal.lift_id, Cardinal.lift_id, mk_nat] at hs
  have : 2 ^ 𝔠 ≤ 𝔠 := by
    rw [← hs]
    exact (add_le_add aleph0_le_continuum h).trans (add_eq_self aleph0_le_continuum).le
  exact (cantor 𝔠).not_ge this

/-- The basic clopen set of free ultrafilters containing `E`. -/
def basic (E : Set ℕ) : Set Rem := {x | E ∈ x.val}

/-- Basic sets are open. -/
theorem isOpen_basic (E : Set ℕ) : IsOpen (basic E) :=
  (ultrafilter_isOpen_basic E).preimage continuous_subtypeVal

/-- The complement of a basic set is basic. -/
theorem compl_basic (E : Set ℕ) : (basic E)ᶜ = basic Eᶜ := by
  ext x
  simp [basic, Ultrafilter.compl_mem_iff_notMem]

/-- Every neighbourhood of a point of the remainder contains a basic neighbourhood. -/
theorem exists_basic_subset {x : Rem} {U : Set Rem} (hU : U ∈ 𝓝 x) :
    ∃ E ∈ x.val, basic E ⊆ U := by
  obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.mp hU
  obtain ⟨t, ht, rfl⟩ := isOpen_induced_iff.mp hV
  obtain ⟨_, ⟨E, rfl⟩, hxE, hEt⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hxV ht
  exact ⟨E, hxE, fun y hy ↦ hVU (hEt hy)⟩

/-- An infinite subset of the remainder contains a sequence with pairwise disjoint traces. -/
theorem exists_seq (s : Set Rem) (hs : s.Infinite) :
    ∃ (a : ℕ → Rem) (B : ℕ → Set ℕ), (∀ n, a n ∈ s) ∧ Pairwise (Disjoint on B) ∧
      ∀ n, B n ∈ (a n).val := by
  have : Infinite s := hs.to_subtype
  obtain ⟨U, hUi, hUo, hUd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint s
  choose b hb using fun n ↦ (hUi n).nonempty
  choose O hO hOU using fun n ↦ isOpen_induced_iff.mp (hUo n)
  have hbO : ∀ n, (b n).val ∈ O n := fun n ↦ by
    have := hb n
    rw [← hOU n] at this
    exact this
  choose E hE hEO using fun n ↦ exists_basic_subset ((hO n).mem_nhds (hbO n))
  have hEn : ∀ n m, m ≠ n → E n ∉ (b m).val.val := by
    intro n m hmn h
    have hm : b m ∈ U n := by
      rw [← hOU n]
      exact hEO n h
    exact Set.disjoint_left.mp (hUd hmn) (hb m) hm
  let B : ℕ → Set ℕ := fun n ↦ E n ∩ ⋂ k ∈ {k | k < n}, (E k)ᶜ
  refine ⟨fun n ↦ (b n).val, B, fun n ↦ (b n).property, ?_, fun n ↦ ?_⟩
  · intro n m hnm
    rcases lt_or_gt_of_ne hnm with h | h
    · exact Set.disjoint_left.mpr fun x hx hx' ↦
        (mem_iInter₂.mp hx'.right n h) hx.left
    · exact Set.disjoint_left.mpr fun x hx hx' ↦
        (mem_iInter₂.mp hx.right m h) hx'.left
  · refine inter_mem (hE n) ((biInter_mem (Set.finite_lt_nat n)).mpr fun k hk ↦ ?_)
    exact Ultrafilter.compl_mem_iff_notMem.mpr (hEn k n (Nat.ne_of_gt hk))

/-- Every infinite subset of the remainder has more than continuum many accumulation points. -/
theorem continuum_lt_mk_accPt (s : Set Rem) (hs : s.Infinite) :
    𝔠 < #{x : Rem | AccPt x (𝓟 s)} := by
  obtain ⟨a, B, has, hB, hBa⟩ := exists_seq s hs
  have hne : ∀ n m, n ≠ m → a n ≠ a m := by
    intro n m h e
    have h1 := hBa n
    rw [e] at h1
    have := inter_mem h1 (hBa m)
    rw [(hB h).inter_eq] at this
    exact Ultrafilter.empty_notMem this
  let F : Rem → Rem := fun v ↦
    ⟨v.val.bind (fun n ↦ (a n).val), bind_le_cofinite hB hBa v.property⟩
  have hF : Function.Injective F := fun v w h ↦
    Subtype.ext (bind_injective hB hBa (congrArg Subtype.val h))
  have hacc : ∀ v, AccPt (F v) (𝓟 s) := by
    intro v
    rw [accPt_iff_nhds]
    intro U hU
    obtain ⟨E, hE, hEU⟩ := exists_basic_subset hU
    have hN : {n | E ∈ (a n).val} ∈ v.val := mem_bind.mp hE
    obtain ⟨n, hn, m, hm, hnm⟩ := (infinite_of_mem v.property hN).nontrivial
    by_cases hx : a n = F v
    · exact ⟨a m, ⟨hEU hm, has m⟩, fun e ↦ hne n m hnm (hx.trans e.symm)⟩
    · exact ⟨a n, ⟨hEU hn, has n⟩, hx⟩
  exact continuum_lt_mk_rem.trans_le
    (mk_le_of_injective (f := fun v ↦ (⟨F v, hacc v⟩ : {x : Rem | AccPt x (𝓟 s)}))
      fun v w h ↦ hF (congrArg Subtype.val h))

/-- Each basic set of an infinite set contains at least continuum many free ultrafilters. -/
theorem continuum_le_mk_basic {E : Set ℕ} (hE : E.Infinite) : 𝔠 ≤ #(basic E) := by
  let e := hE.natEmbedding
  let a : ℕ → Ultrafilter ℕ := fun n ↦ pure (e n : ℕ)
  let B : ℕ → Set ℕ := fun n ↦ {(e n : ℕ)}
  have hB : Pairwise (Disjoint on B) := fun n m h ↦
    disjoint_singleton.mpr fun h' ↦ h (e.injective (Subtype.ext h'))
  have hBa : ∀ n, B n ∈ a n := fun n ↦ Ultrafilter.mem_pure.mpr rfl
  have hmem : ∀ v : Ultrafilter ℕ, E ∈ v.bind a := by
    intro v
    rw [mem_bind]
    have : {n | E ∈ a n} = Set.univ := by
      ext n
      simp only [mem_ofPred_eq, mem_univ, iff_true, a]
      exact Ultrafilter.mem_pure.mpr (e n).property
    rw [this]
    exact univ_mem
  let F : Rem → basic E := fun v ↦ ⟨⟨v.val.bind a, bind_le_cofinite hB hBa v.property⟩, hmem _⟩
  have hF : Function.Injective F := fun v w h ↦
    Subtype.ext (bind_injective hB hBa (congrArg (fun z ↦ z.val.val) h))
  exact continuum_lt_mk_rem.le.trans (mk_le_of_injective hF)

/-- Choose distinct points, one from each set of a family of at most continuum many sets of
size at least continuum. -/
theorem exists_injective_mem {I Y : Type} (hI : #I ≤ 𝔠) (C : I → Set Y)
    (hC : ∀ i, 𝔠 ≤ #(C i)) : ∃ g : I → Y, Function.Injective g ∧ ∀ i, g i ∈ C i := by
  rcases isEmpty_or_nonempty I with hI0 | hI0
  · exact ⟨isEmptyElim, fun a ↦ isEmptyElim a, fun a ↦ isEmptyElim a⟩
  let Idx : Type := (𝔠).ord.ToType
  have hIdx_card : #Idx = 𝔠 := mk_ord_toType _
  have hIdx_init : ∀ a : Idx, #(Iio a) < 𝔠 := fun a ↦ by
    have h : Cardinal.ord #Idx = typeLT Idx := by
      rw [hIdx_card, Ordinal.type_toType]
    simpa only [hIdx_card] using mk_Iio_lt a h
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
    exact ((hC (e a)).trans (mk_le_mk_of_subset hsub)).not_gt
      (mk_range_le.trans_lt (hIdx_init a))
  let q : Idx → Y := wellFounded_lt.fix fun a old ↦ (step a old).choose
  have hq : ∀ a, q a ∈ C (e a) ∧ ∀ b < a, q a ≠ q b := fun a ↦ by
    have hfix : q a = (step a (fun b _ ↦ q b)).choose := by
      dsimp only [q]
      rw [WellFounded.fix_eq]
    rw [hfix]
    exact (step a (fun b _ ↦ q b)).choose_spec
  refine ⟨fun i ↦ q (f i), fun i j h ↦ f.injective ?_, fun i ↦ ?_⟩
  · rcases lt_trichotomy (f i) (f j) with hl | he' | hl
    · exact ((hq (f j)).right _ hl h.symm).elim
    · exact he'
    · exact ((hq (f i)).right _ hl h).elim
  · have := (hq (f i)).left
    rwa [he i] at this

/-- Indices for the chosen points: a level and an infinite set of naturals. -/
abbrev Index : Type := ℕ × {E : Set ℕ // E.Infinite}

/-- There are at most continuum many indices. -/
theorem mk_index_le : #Index ≤ 𝔠 := by
  rw [mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_nat]
  calc ℵ₀ * #{E : Set ℕ // E.Infinite} ≤ ℵ₀ * 𝔠 := by
        gcongr
        exact (mk_subtype_le _).trans (by rw [mk_set, mk_nat, two_power_aleph0])
    _ = 𝔠 := aleph0_mul_continuum

/-- Distinct points can be chosen in the basic sets, one for each index. -/
theorem exists_choice :
    ∃ g : Index → Rem, Function.Injective g ∧ ∀ i, g i ∈ basic i.2.val :=
  exists_injective_mem mk_index_le (fun i ↦ basic i.2.val)
    fun i ↦ continuum_le_mk_basic i.2.property

/-- The chosen points. -/
noncomputable def choice : Index → Rem := exists_choice.choose

/-- The chosen points are distinct. -/
theorem choice_injective : Function.Injective choice := exists_choice.choose_spec.left

/-- Each chosen point lies in its basic set. -/
theorem choice_mem (i : Index) : choice i ∈ basic i.2.val := exists_choice.choose_spec.right i

/-- The chosen points of level greater than `k`. -/
noncomputable def tail (k : ℕ) : Set Rem := choice '' {i | k < i.1}

/-- The tails decrease. -/
theorem tail_antitone {j k : ℕ} (h : j ≤ k) : tail k ⊆ tail j := by
  rintro _ ⟨i, hi, rfl⟩
  exact ⟨i, lt_of_le_of_lt h hi, rfl⟩

/-- The tails have empty intersection. -/
theorem iInter_tail : (⋂ k, tail k) = ∅ := by
  ext x
  simp only [mem_iInter, mem_empty_iff_false, iff_false, not_forall]
  by_cases h : x ∈ tail 0
  · obtain ⟨i, -, rfl⟩ := h
    refine ⟨i.1, ?_⟩
    rintro ⟨j, hj, e⟩
    obtain rfl := choice_injective e
    exact absurd (show j.1 < j.1 from hj) (lt_irrefl _)
  · exact ⟨0, h⟩

/-- The topology generated by the tails. -/
noncomputable abbrev tailTopology : TopologicalSpace Rem := generateFrom (range tail)

/-- A point outside every tail lies in no open set of the tail topology except the whole space. -/
theorem tailTopology_open_eq_univ {U : Set Rem} (hU : IsOpen[tailTopology] U) {x : Rem}
    (hx : x ∉ tail 0) (hxU : x ∈ U) : U = Set.univ := by
  change GenerateOpen (range tail) U at hU
  induction hU with
  | basic s hs =>
    obtain ⟨k, rfl⟩ := hs
    exact (hx (tail_antitone (Nat.zero_le k) hxU)).elim
  | univ => rfl
  | inter s t _ _ ihs iht => rw [ihs hxU.left, iht hxU.right, univ_inter]
  | sUnion S _ ih =>
    obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp hxU
    exact eq_univ_of_univ_subset ((ih s hs hxs).symm ▸ subset_sUnion_of_mem hs)

/-- A nonempty open set of the tail topology contains a tail. -/
theorem tailTopology_open_superset {U : Set Rem} (hU : IsOpen[tailTopology] U)
    (hne : U.Nonempty) : ∃ j, tail j ⊆ U := by
  change GenerateOpen (range tail) U at hU
  induction hU with
  | basic s hs =>
    obtain ⟨k, rfl⟩ := hs
    exact ⟨k, subset_rfl⟩
  | univ => exact ⟨0, subset_univ _⟩
  | inter s t _ _ ihs iht =>
    obtain ⟨j, hj⟩ := ihs (hne.mono inter_subset_left)
    obtain ⟨j', hj'⟩ := iht (hne.mono inter_subset_right)
    exact ⟨max j j', subset_inter ((tail_antitone (le_max_left j j')).trans hj)
      ((tail_antitone (le_max_right j j')).trans hj')⟩
  | sUnion S _ ih =>
    obtain ⟨x, s, hs, hxs⟩ := hne
    obtain ⟨j, hj⟩ := ih s hs ⟨x, hxs⟩
    exact ⟨j, hj.trans (subset_sUnion_of_mem hs)⟩

/-- The topology of the remainder refined by the tails. -/
noncomputable abbrev layered : TopologicalSpace Rem :=
  (inferInstance : TopologicalSpace Rem) ⊓ tailTopology

/-- Open sets of the remainder stay open. -/
theorem isOpen_of_rem {U : Set Rem} (h : IsOpen U) : IsOpen[layered] U :=
  h.mono inf_le_left

/-- The tails are open in the refined topology. -/
theorem isOpen_tail (k : ℕ) : IsOpen[layered] (tail k) :=
  (isOpen_generateFrom_of_mem ⟨k, rfl⟩ : IsOpen[tailTopology] (tail k)).mono inf_le_right

/-- Neighbourhoods in the refined topology. -/
theorem nhds_layered (x : Rem) :
    @nhds Rem layered x = 𝓝 x ⊓ @nhds Rem tailTopology x :=
  nhds_inf

/-- The refined topology is `T₁`. -/
theorem t1Space : @T1Space Rem layered :=
  @T1Space.mk Rem layered fun _ ↦ @IsClosed.mk Rem layered _ (isOpen_of_rem isOpen_compl_singleton)

/-- The refined topology is totally separated. -/
theorem totallySeparatedSpace : @TotallySeparatedSpace Rem layered := by
  let _ : TopologicalSpace Rem := layered
  rw [totallySeparatedSpace_iff_exists_isClopen]
  intro x y hxy
  have hval : x.val ≠ y.val := fun h ↦ hxy (Subtype.ext h)
  obtain ⟨E, hEx, hEy⟩ : ∃ E, E ∈ x.val ∧ E ∉ y.val := by
    by_contra hn
    push Not at hn
    refine hval (Ultrafilter.ext fun E ↦ ⟨hn E, fun hy ↦ ?_⟩)
    by_contra hx
    exact Ultrafilter.compl_mem_iff_notMem.mp (hn Eᶜ (Ultrafilter.compl_mem_iff_notMem.mpr hx))
      hy
  refine ⟨basic E, ⟨⟨?_⟩, isOpen_of_rem (isOpen_basic E)⟩, hEx, hEy⟩
  rw [compl_basic]
  exact isOpen_of_rem (isOpen_basic Eᶜ)

/-- At a point outside the tails, accumulation points are unchanged by the refinement. -/
theorem accPt_layered {x : Rem} (hx : x ∉ tail 0) {s : Set Rem} (h : AccPt x (𝓟 s)) :
    @AccPt Rem layered x (𝓟 s) := by
  have htop : @nhds Rem tailTopology x = ⊤ := by
    refine top_unique fun U hU ↦ ?_
    obtain ⟨V, hVU, hV, hxV⟩ := (@mem_nhds_iff Rem tailTopology x U).mp hU
    rw [mem_top, ← univ_subset_iff]
    exact (tailTopology_open_eq_univ hV hx hxV) ▸ hVU
  change NeBot (@nhds Rem layered x ⊓ 𝓟 {x}ᶜ ⊓ 𝓟 s)
  rw [nhds_layered, htop, inf_top_eq]
  exact h

/-- The refined topology is countably compact. -/
theorem countablyCompactSpace : @CountablyCompactSpace Rem layered := by
  refine @countablyCompactSpace_of_limitPointCompact Rem layered t1Space fun s hs ↦ ?_
  have h := continuum_lt_mk_accPt s hs
  have hrange : #(range choice) ≤ 𝔠 := mk_range_le.trans mk_index_le
  obtain ⟨x, hx, hxr⟩ : ∃ x ∈ {x : Rem | AccPt x (𝓟 s)}, x ∉ range choice := by
    by_contra hn
    push Not at hn
    exact h.not_ge ((mk_le_mk_of_subset hn).trans hrange)
  have hx0 : x ∉ tail 0 := fun ⟨i, _, e⟩ ↦ hxr ⟨i, e⟩
  exact ⟨x, accPt_layered hx0 hx⟩

/-- Each tail is dense in the refined topology. -/
theorem dense_tail (k : ℕ) : @Dense Rem layered (tail k) := by
  refine (@dense_iff_inter_open Rem layered (tail k)).mpr ?_
  rintro U hU ⟨x, hxU⟩
  have hU' : U ∈ @nhds Rem layered x := (@mem_nhds_iff Rem layered x U).mpr ⟨U, subset_rfl, hU, hxU⟩
  rw [nhds_layered, mem_inf_iff] at hU'
  obtain ⟨t₁, ht₁, t₂, ht₂, hU⟩ := hU'
  obtain ⟨V, hVt, hV, hxV⟩ := (@mem_nhds_iff Rem tailTopology x t₂).mp ht₂
  obtain ⟨j, hj⟩ := tailTopology_open_superset hV ⟨x, hxV⟩
  obtain ⟨E, hE, hEt⟩ := exists_basic_subset ht₁
  let i : Index := (max j k + 1, ⟨E, infinite_of_mem x.property hE⟩)
  have hi : choice i ∈ tail (max j k) := ⟨i, Nat.lt_succ_self _, rfl⟩
  refine ⟨choice i, ?_, tail_antitone (le_max_right j k) hi⟩
  rw [hU]
  exact ⟨hEt (choice_mem i), hVt (hj (tail_antitone (le_max_left j k) hi))⟩

/-- The refined topology is not Baire. -/
theorem not_baireSpace : ¬ @BaireSpace Rem layered := by
  let _ : TopologicalSpace Rem := layered
  intro hb
  have hd := dense_iInter_of_isOpen (f := fun k ↦ tail k) isOpen_tail dense_tail
  have : Nonempty Rem := ⟨choice (0, ⟨Set.univ, infinite_univ⟩)⟩
  obtain ⟨x, hx⟩ := hd.nonempty
  rw [iInter_tail] at hx
  exact hx

end LayeredRemainder

open LayeredRemainder in
/-- A countably compact, totally separated space that is not Baire. -/
theorem curated100Frontier8393 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8393 :=
  ⟨Rem, layered, countablyCompactSpace, totallySeparatedSpace, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8393
