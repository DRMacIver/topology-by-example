/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Questions
import TopologyByExample.Theorems.SparseTwin006

/-!
# A separable first-countable countably compact nonnormal space under CH

For the gap construction see P. J. Nyikos and J. E. Vaughan, *On first countable, countably
compact spaces. I. (ω₁,ω₁*)-gaps*, Trans. Amer. Math. Soc. 279 (1983),
doi:10.1090/S0002-9947-1983-0709563-4. See also Problem C33 in
*Problems from Topology Proceedings* (2003).

Use the Franklin–Rajagopalan space and assign a Boolean coordinate to each level of its
cotower. The coordinates agree modulo finite sets on earlier levels. A fresh infinite
part of each level defeats one proposed separation on the naturals.

Take the closure of the graph of the resulting map on the natural numbers in the product
with a compact cube. The projection is closed and each fiber is distinguished by at most
one coordinate. Above the ordinal remainder the two possible colors form disjoint closed
sets which cannot be separated by open neighborhoods.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Order Cardinal Function
open TopologyByExample.FranklinRajagopalan

namespace TopologyByExample.VaughanGap

private abbrev FR := FranklinRajagopalan
private abbrev I := FranklinRajagopalan.Index

private def fresh (i : I) : Set ℕ := tower i \ tower (succ i)

private theorem fresh_infinite (i : I) : (fresh i).Infinite :=
  isTower_tower.infinite_sdiff_of_lt (lt_succ i)

private theorem miss {i j : I} (h : i < j) :
    ∀ᶠ n in atTop, n ∈ tower j → n ∉ cotower i := by
  rw [← Nat.cofinite_eq_atTop]
  exact (almostSubset_iff_eventuallyLE.mp
    (isTower_tower.almostSubset_of_le (succ_le_of_lt h))).mono fun _ hn ht ↦
      fun h' ↦ h' (hn ht)

private def Agrees (i : I) (f g : ℕ → Bool) : Prop :=
  ∀ᶠ n in atTop, n ∈ cotower i → f n = g n

private structure Stage (X : Set ℕ) (i : I) (a : ∀ j, j < i → ℕ → Bool)
    (f : ℕ → Bool) : Prop where
  outside : ∀ n, n ∉ cotower i → f n = false
  diagonal : ∀ n ∈ fresh i, f n = true ↔ n ∈ X
  agrees : (∀ j (hj : j < i) k (hk : k < i), j < k → Agrees j (a j hj) (a k hk)) →
    ∀ j (hj : j < i), Agrees j (a j hj) f

/-- Use the first available earlier color in a countable enumeration. For any fixed
earlier level only finitely many earlier entries of the enumeration can interfere. -/
private theorem step (ht : 𝔱 = ℵ₁) (X : Set ℕ) (i : I) (a : ∀ j, j < i → ℕ → Bool) :
    ∃ f, Stage X i a f := by
  classical
  have h : ∃ g : ℕ → Bool,
      (∀ j (hj : j < i) k (hk : k < i), j < k → Agrees j (a j hj) (a k hk)) →
      ∀ j (hj : j < i), Agrees j (a j hj) g := by
    rcases (Iio i).eq_empty_or_nonempty with hem | hne
    · exact ⟨fun _ ↦ false, fun _ j hj ↦ (hem ▸ (show j ∈ Iio i from hj) :
        j ∈ (∅ : Set I)).elim⟩
    obtain ⟨e, he⟩ := (countable_Iio_of_towerNumber_eq ht i).exists_surjective hne
    let P (n k : ℕ) := n ∈ cotower (e k).val
    let r (n : ℕ) := if h : ∃ k, P n k then Nat.find h else 0
    refine ⟨fun n ↦ a (e (r n)).val (e (r n)).property n, fun ha j hj ↦ ?_⟩
    obtain ⟨l, hl⟩ := he ⟨j, hj⟩
    have hf : ∀ᶠ n in atTop, ∀ k ∈ Iic l, n ∈ cotower j → P n k →
        a j hj n = a (e k).val (e k).property n := by
      refine (eventually_all_finite (finite_Iic l)).mpr fun k _ ↦ ?_
      rcases lt_trichotomy j (e k).val with h | rfl | h
      · exact (ha _ hj _ (e k).property h).mono fun _ hn h' _ ↦ hn h'
      · exact Eventually.of_forall fun _ _ _ ↦ rfl
      · exact (ha _ (e k).property _ hj h).mono fun _ hn _ h' ↦ (hn h').symm
    filter_upwards [hf] with n hn hnj
    have hm : P n l := by simpa [P, hl] using hnj
    have hex : ∃ k, P n k := ⟨l, hm⟩
    have hr : r n = Nat.find hex := dite_eq_left hex
    exact hn (r n) (hr.symm ▸ Nat.find_min' hex hm) hnj (hr.symm ▸ Nat.find_spec hex)
  obtain ⟨g, hg⟩ := h
  let f (n : ℕ) := if n ∈ cotower i then
    (if n ∈ tower i then decide (n ∈ X) else g n) else false
  refine ⟨f, ⟨fun n hn ↦ ite_eq_right hn, fun n hn ↦ ?_, fun ha j hj ↦ ?_⟩⟩
  · have hi : n ∈ cotower i := hn.2
    simp [f, hi, hn.1]
  · have hi : ∀ᶠ n in atTop, n ∈ cotower j → n ∈ cotower i := by
      rw [← Nat.cofinite_eq_atTop]
      exact almostSubset_iff_eventuallyLE.mp (cotower_almostSubset hj.le)
    filter_upwards [hg ha _ hj, hi, miss hj] with n hn hni hmiss hnj
    simpa [f, hni hnj, show n ∉ tower i from fun h ↦ hmiss h hnj] using hn hnj

private def color (ht : 𝔱 = ℵ₁) (X : I → Set ℕ) : I → ℕ → Bool :=
  wellFounded_lt.fix fun i a ↦ (step ht (X i) i a).choose

private theorem stage (ht : 𝔱 = ℵ₁) (X : I → Set ℕ) (i : I) :
    Stage (X i) i (fun j _ ↦ color ht X j) (color ht X i) := by
  unfold color
  rw [WellFounded.fix_eq]
  exact (step ht _ _ _).choose_spec

private theorem agrees (ht : 𝔱 = ℵ₁) (X : I → Set ℕ) {i j : I} (h : i < j) :
    Agrees i (color ht X i) (color ht X j) := by
  suffices ∀ j, ∀ i < j, Agrees i (color ht X i) (color ht X j) from this _ _ h
  intro j
  refine wellFounded_lt.induction (C := fun j ↦ ∀ i < j,
    Agrees i (color ht X i) (color ht X j)) j ?_
  exact fun j ih ↦ (stage ht X j).agrees fun i _ k hk ↦ ih k hk i

private def graph (ht : 𝔱 = ℵ₁) (X : I → Set ℕ) (n : ℕ) : FR × (I → Bool) :=
  (nat n, fun i ↦ color ht X i n)

private abbrev Space (ht : 𝔱 = ℵ₁) (X : I → Set ℕ) := ↥(closure (range (graph ht X)))

variable {ht : 𝔱 = ℵ₁} {X : I → Set ℕ}

private def point (ht : 𝔱 = ℵ₁) (X : I → Set ℕ) (n : ℕ) : Space ht X :=
  ⟨graph ht X n, subset_closure (mem_range_self n)⟩

private theorem dense (ht : 𝔱 = ℵ₁) (X : I → Set ℕ) : DenseRange (point ht X) := by
  intro y
  rw [closure_subtype, ← Set.range_comp]
  exact y.property

private def proj (y : Space ht X) : FR := y.val.1

private theorem continuous_proj : Continuous (proj (ht := ht) (X := X)) :=
  continuous_fst.comp continuous_subtypeVal

private theorem closed_proj : IsClosedMap (proj (ht := ht) (X := X)) :=
  isClosedMap_fst_of_compactSpace.comp isClosed_closure.isClosedMap_subtypeVal

private def bit (i : I) (y : Space ht X) : Bool := y.val.2 i

private theorem continuous_bit (i : I) : Continuous (bit (ht := ht) (X := X) i) :=
  (continuous_apply i).comp (continuous_snd.comp continuous_subtypeVal)

private theorem constant_bit (y : Space ht X) (i : I) :
    ∀ᶠ z in 𝓝 y, bit i z = bit i y :=
  ((continuous_bit i).tendsto y).eventually (show ∀ᶠ x in 𝓝 (bit i y), x = bit i y by
    rw [nhds_discrete]
    exact eventually_pure.mpr rfl)

/-- The only point over an isolated natural number is its graph point. -/
private theorem over_nat (y : Space ht X) (n : ℕ) (hy : proj y = nat n) :
    y = point ht X n := by
  have he : ∀ᶠ z in 𝓝 y, proj z = nat n :=
    (continuous_proj.tendsto y).eventually (show ∀ᶠ x in 𝓝 (proj y), x = nat n by
      rw [hy, nhds_nat]
      exact eventually_pure.mpr rfl)
  by_contra h
  have hn : ∀ᶠ z in 𝓝 y, z ≠ point ht X n := isClosed_singleton.isOpen_compl.mem_nhds h
  obtain ⟨_, ⟨m, rfl⟩, hm, hn'⟩ :=
    ((mem_closure_iff_frequently.mp (dense ht X y)).and_eventually (he.and hn)).exists
  exact hn' (congrArg (point ht X) (nat_inj.mp hm))

/-- Above a remainder point, the coordinates form a constant tail preceded by zeros. -/
private theorem over_index (y : Space ht X) (i : I) (hy : proj y = index i) (j : I) :
    bit j y = if i ≤ j then bit i y else false := by
  have hf := (mem_closure_iff_frequently.mp (dense ht X y)).and_eventually (constant_bit y j)
  split
  next hij =>
    rcases hij.eq_or_lt with rfl | hij
    · rfl
    have he := agrees ht X hij
    rw [Agrees, ← Nat.cofinite_eq_atTop, eventually_cofinite] at he
    have hb : ∀ᶠ z in 𝓝 y, proj z ∈ basic ⊥ i he.toFinset :=
      (continuous_proj.tendsto y).eventually (by
        rw [hy]
        exact basic_mem_nhds (WithBot.bot_lt_coe i) _)
    obtain ⟨_, ⟨⟨n, rfl⟩, hnj⟩, hni, hn⟩ :=
      (hf.and_eventually ((constant_bit y i).and hb)).exists
    have hn' := nat_mem_basic.mp hn
    have hgood : color ht X i n = color ht X j n := by
      by_contra h
      exact hn'.2.2 (he.mem_toFinset.mpr (fun hh ↦ h (hh hn'.1)))
    exact hnj.symm.trans (hgood.symm.trans hni)
  next hij =>
    have hb : ∀ᶠ z in 𝓝 y, proj z ∉ downSet j :=
      (continuous_proj.tendsto y).eventually
        ((isCompact_downSet j).isClosed.isOpen_compl.mem_nhds (by simpa [hy] using hij))
    obtain ⟨_, ⟨⟨n, rfl⟩, hnj⟩, hn⟩ := (hf.and_eventually hb).exists
    exact hnj.symm.trans ((stage ht X j).outside n fun h ↦ hn (nat_mem_downSet.mpr h))

/-- A coordinate distinguishing a point from the rest of its fiber, together with
the inverse images of a countable basis below, generates its neighborhoods. -/
private theorem first_countable (ht : 𝔱 = ℵ₁) (X : I → Set ℕ) :
    FirstCountableTopology (Space ht X) := by
  have : FirstCountableTopology FR := firstCountableTopology_of_towerNumber_eq ht
  refine ⟨fun y ↦ ?_⟩
  have hs : ∃ i : I, ∀ z : Space ht X, proj z = proj y → bit i z = bit i y → z = y := by
    cases hy : proj y with
    | inl n =>
      exact ⟨Classical.arbitrary I, fun z hz _ ↦ (over_nat z n hz).trans (over_nat y n hy).symm⟩
    | inr i =>
      refine ⟨i, fun z hz hb ↦ Subtype.ext (Prod.ext (hz.trans hy.symm) (funext ?_))⟩
      intro j
      change bit j z = bit j y
      rw [over_index z i hz j, over_index y i hy j, hb]
  obtain ⟨i, hi⟩ := hs
  have h : 𝓝 y = comap proj (𝓝 (proj y)) ⊓ 𝓟 {z | bit i z = bit i y} := by
    refine le_antisymm (le_inf (continuous_proj.tendsto y).le_comap
      (le_principal_iff.mpr (constant_bit y i))) ?_
    intro U hu
    have hf := closed_proj.eventually_nhds_fiber (p := fun z ↦ bit i z = bit i y → z ∈ U)
      (proj y) (by
        intro z hz
        by_cases hb : bit i z = bit i y
        · obtain rfl := hi z hz hb
          exact (show ∀ᶠ x in 𝓝 z, x ∈ U from hu).mono fun _ hx _ ↦ hx
        · exact (constant_bit z i).mono fun _ hx he ↦ (hb (hx.symm.trans he)).elim)
    rw [Filter.mem_inf_principal]
    exact eventually_comap.mpr hf
  rw [h]
  infer_instance

private def side (ht : 𝔱 = ℵ₁) (X : I → Set ℕ) (b : Bool) : Set (Space ht X) :=
  proj ⁻¹' range index ∩ ⋂ i, (proj ⁻¹' downSet i)ᶜ ∪ bit i ⁻¹' {b}

private theorem closed_side (b : Bool) : IsClosed (side ht X b) :=
  (isClosed_range_index.preimage continuous_proj).inter
    (isClosed_iInter fun i ↦ ((isOpen_downSet i).preimage continuous_proj).isClosed_compl.union
      (isClosed_singleton.preimage (continuous_bit i)))

private theorem mem_side {y : Space ht X} {i : I} (h : proj y = index i) :
    y ∈ side ht X (bit i y) := by
  refine ⟨⟨i, h.symm⟩, mem_iInter.mpr fun j ↦ ?_⟩
  by_cases hj : i ≤ j
  · exact Or.inr (show bit j y = bit i y by rw [over_index y i h j, ite_eq_left hj])
  · exact Or.inl fun h' ↦ hj (index_mem_downSet.mp (h ▸ (show proj y ∈ downSet j from h')))

private theorem disjoint_sides : Disjoint (side ht X false) (side ht X true) := by
  refine disjoint_left.mpr fun y hy hy' ↦ ?_
  obtain ⟨i, hi⟩ := hy.1
  have hm : y ∈ proj ⁻¹' downSet i := by
    rw [mem_preimage, ← hi]
    exact index_mem_downSet_self i
  have h : bit i y = false := (mem_iInter.mp hy.2 i).resolve_left fun h ↦ h hm
  have h' : bit i y = true := (mem_iInter.mp hy'.2 i).resolve_left fun h ↦ h hm
  exact Bool.false_ne_true (h.symm.trans h')

private theorem fresh_near (i : I) {p : FR → Prop} (hp : ∀ᶠ z in 𝓝 (index i), p z) :
    ∃ n ∈ fresh i, p (nat n) := by
  obtain ⟨⟨g, F⟩, hg, h⟩ := (hasBasis_nhds_index i).eventually_iff.mp hp
  have he : ∀ᶠ n in atTop, n ∈ tower i → n ∉ lowCotower g := by
    induction g with
    | bot => simp
    | coe j =>
      rw [lowCotower_coe]
      exact miss (WithBot.coe_lt_coe.mp hg)
  have hf : ∀ᶠ n in atTop, n ∉ F := by
    rw [← Nat.cofinite_eq_atTop]
    exact F.finite_toSet.compl_mem_cofinite
  obtain ⟨n, hn, hn', hnf⟩ := ((Nat.frequently_atTop_iff_infinite.mpr
    (fresh_infinite i)).and_eventually (he.and hf)).exists
  exact ⟨n, hn, h (nat_mem_basic.mpr ⟨hn.2, hn' hn.1, hnf⟩)⟩

/-- If U and V separate the two colors, the level coding the trace of U on the naturals
forces a fresh graph point to be labeled by precisely the wrong color. -/
private theorem nonnormal (ht : 𝔱 = ℵ₁) (X : I → Set ℕ) (hX : Surjective X) :
    ¬ NormalSpace (Space ht X) := by
  intro hN
  obtain ⟨U, V, hu, hv, hU, hV, hd⟩ :=
    normal_separation (closed_side (ht := ht) (X := X) false) (closed_side true) disjoint_sides
  obtain ⟨i, hi⟩ := hX (point ht X ⁻¹' U)
  have he : ∀ᶠ z in 𝓝 (index i), ∀ y : Space ht X, proj y = z →
      (bit i y = false → y ∈ U) ∧ (bit i y = true → y ∈ V) := by
    refine closed_proj.eventually_nhds_fiber (p := fun y : Space ht X ↦
      (bit i y = false → y ∈ U) ∧ (bit i y = true → y ∈ V)) _ ?_
    intro y hy
    have hs := mem_side (y := y) (i := i) hy
    cases hb : bit i y with
    | false =>
      rw [hb] at hs
      filter_upwards [constant_bit y i, hu.mem_nhds (hU hs)] with w hw hw'
      simp [hw, hb, hw']
    | true =>
      rw [hb] at hs
      filter_upwards [constant_bit y i, hv.mem_nhds (hV hs)] with w hw hw'
      simp [hw, hb, hw']
  obtain ⟨n, hn, h⟩ := fresh_near i he
  obtain ⟨hf, ht'⟩ := h (point ht X n) rfl
  have hc : bit i (point ht X n) = true ↔ point ht X n ∈ U := by
    rw [← Set.mem_preimage, ← hi]
    exact (stage ht X i).diagonal n hn
  cases hb : bit i (point ht X n) with
  | false => exact Bool.false_ne_true (hb.symm.trans (hc.mpr (hf hb)))
  | true => exact disjoint_left.mp hd (hc.mp hb) (ht' hb)

/-- Under CH the graph closure is a positive example for Vaughan's question. -/
public theorem example_of_ch (ch : Cardinal.continuum.{0} = ℵ₁) :
    OpenProblems.FrontierMined.VaughanSeparableCountablyCompactNonNormal := by
  have ht : 𝔱 = ℵ₁ := le_antisymm (towerNumber_le_continuum.trans ch.le) aleph_one_le_towerNumber
  have heq : #I = #(Set ℕ) := by rw [mk_toType_towerLength, ht, mk_set_nat, ch]
  obtain ⟨X⟩ := Cardinal.eq.mp heq
  have : CountablyCompactSpace (FR × (I → Bool)) := countablyCompactSpace_prod_of_compact_right
  exact ⟨Space ht X, inferInstance, inferInstance, (dense ht X).separableSpace
    continuous_of_discreteTopology, first_countable ht X,
    isCountablyCompact_iff_countablyCompactSpace.mp isClosed_closure.isCountablyCompact,
    nonnormal ht X X.surjective⟩

end TopologyByExample.VaughanGap
