/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseLayers
public import TopologyByExample.Theorems.LayerOrders
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Spaces.FranklinRajagopalan
public import Mathlib.Topology.Compactification.OnePoint.Basic
import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Theorems.WedgeOfCopies

/-!
# Sequences with at most one infinite term

Let `Y` be a sequentially compact space that is not compact. No sequence in `Y` converges to the
point at infinity of the one-point compactification. We consider the sequences in the one-point
compactification in which at most one term is the point at infinity. This is a sequentially compact
subspace of the countable power, and the position of the infinite term is locally constant along
convergent sequences. We label the sequences by a function of this position and pass to the layered
topology. If `Y` is the Franklin–Rajagopalan space, then this gives separable sequentially compact
spaces that are meagre in themselves.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.SingleInfinity

/-! ### The one-point compactification -/

section OnePoint

variable {Y : Type*} [TopologicalSpace Y]

/-- The one-point compactification of a sequentially compact space is sequentially compact. -/
theorem seqCompactSpace_onePoint [SeqCompactSpace Y] : SeqCompactSpace (OnePoint Y) := by
  refine ⟨fun x _ ↦ ?_⟩
  by_cases h : ∃ᶠ n in atTop, x n = OnePoint.infty
  · obtain ⟨φ, hφ, h⟩ := extraction_of_frequently_atTop h
    exact ⟨OnePoint.infty, trivial, φ, hφ, tendsto_const_nhds.congr fun n ↦ (h n).symm⟩
  · rw [not_frequently] at h
    obtain ⟨N, hN⟩ := eventually_atTop.1 h
    choose y hy using fun n ↦ OnePoint.ne_infty_iff_exists.1 (hN (N + n) (Nat.le_add_right _ _))
    obtain ⟨a, -, φ, hφ, ha⟩ := isSeqCompact_univ (x := y) fun _ ↦ trivial
    refine ⟨a, trivial, fun n ↦ N + φ n, fun m n h ↦ Nat.add_lt_add_left (hφ h) N, ?_⟩
    exact ((OnePoint.continuous_coe.tendsto a).comp ha).congr fun n ↦ hy (φ n)

/-- A sequence that converges to the point at infinity is eventually constant. -/
theorem eventually_eq_infty [SeqCompactSpace Y] [T2Space (OnePoint Y)] {x : ℕ → OnePoint Y}
    (h : Tendsto x atTop (𝓝 OnePoint.infty)) : ∀ᶠ n in atTop, x n = OnePoint.infty := by
  by_contra hn
  obtain ⟨φ, hφ, hx⟩ := extraction_of_frequently_atTop (not_eventually.1 hn)
  choose y hy using fun n ↦ OnePoint.ne_infty_iff_exists.1 (hx n)
  obtain ⟨a, -, ψ, hψ, ha⟩ := isSeqCompact_univ (x := y) fun _ ↦ trivial
  refine OnePoint.coe_ne_infty a (tendsto_nhds_unique ?_
    (h.comp (hφ.comp hψ).tendsto_atTop))
  exact ((OnePoint.continuous_coe.tendsto a).comp ha).congr fun n ↦ hy (ψ n)

/-- The one-point compactification of a locally compact zero-dimensional Hausdorff space is totally
separated. -/
theorem totallySeparatedSpace_onePoint [T2Space Y] [LocallyCompactSpace Y]
    [TotallyDisconnectedSpace Y] : TotallySeparatedSpace (OnePoint Y) := by
  have key (a : Y) (b : OnePoint Y) (h : ↑a ≠ b) :
      ∃ U : Set (OnePoint Y), IsClopen U ∧ ↑a ∈ U ∧ b ∉ U := by
    obtain ⟨K, hK, haK⟩ := exists_compact_mem_nhds a
    have hb : IsOpen {y : Y | (y : OnePoint Y) ≠ b} :=
      isClosed_singleton.isOpen_compl.preimage OnePoint.continuous_coe
    obtain ⟨V, hV, haV, hVK⟩ := (isTopologicalBasis_isClopen (X := Y)).mem_nhds_iff.1
      (inter_mem haK (hb.mem_nhds h))
    have hVc : IsCompact V := hK.of_isClosed_subset hV.isClosed fun y hy ↦ (hVK hy).1
    refine ⟨(↑) '' V, ⟨(hVc.image OnePoint.continuous_coe).isClosed,
      OnePoint.isOpenEmbedding_coe.isOpenMap _ hV.isOpen⟩, mem_image_of_mem _ haV, ?_⟩
    rintro ⟨y, hy, rfl⟩
    exact (hVK hy).2 rfl
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun a b h ↦ ?_
  induction a using OnePoint.rec with
  | coe a => exact key a b h
  | infty =>
    obtain ⟨b, rfl⟩ := OnePoint.ne_infty_iff_exists.1 h.symm
    obtain ⟨U, hU, h1, h2⟩ := key b _ h.symm
    exact ⟨Uᶜ, hU.compl, h2, not_not.2 h1⟩

end OnePoint

/-! ### The space -/

/-- The sequences in the one-point compactification with at most one infinite term. -/
def Base (Y : Type) : Type :=
  {x : ℕ → OnePoint Y // ∀ i j, x i = OnePoint.infty → x j = OnePoint.infty → i = j}

variable {Y : Type}

/-- The subspace topology of the countable power. -/
instance [TopologicalSpace Y] : TopologicalSpace (Base Y) :=
  inferInstanceAs (TopologicalSpace {_x : ℕ → OnePoint Y // _})

variable {P : Type} (e : ℕ → P) (o : P)

open scoped Classical in
/-- The label is given by the position of the infinite term. The first member of a pair of numbers
determines the value. -/
noncomputable def label (x : Base Y) : P :=
  if h : ∃ i, x.val i = OnePoint.infty then e h.choose.unpair.1 else o

/-- The space with the layered topology. -/
abbrev Space (Y : Type) {P : Type} (e : ℕ → P) (o : P) : Type := Layered (label (Y := Y) e o)

variable {e o}

/-- The label of a sequence with an infinite term. -/
theorem label_eq {x : Base Y} {i : ℕ} (hi : x.val i = OnePoint.infty) :
    label e o x = e i.unpair.1 := by
  have h : ∃ i, x.val i = OnePoint.infty := ⟨i, hi⟩
  rw [label, dite_eq_left h, x.property _ _ h.choose_spec hi]

/-- The label of a sequence without infinite term. -/
theorem label_eq_bot {x : Base Y} (h : ∀ i, x.val i ≠ OnePoint.infty) : label e o x = o :=
  dite_eq_right fun ⟨i, hi⟩ ↦ h i hi

variable [TopologicalSpace Y]

/-- The terms are continuous functions. -/
theorem continuous_term (i : ℕ) : Continuous fun x : Base Y ↦ x.val i :=
  (continuous_apply i).comp continuous_subtypeVal

/-- A nonempty open set contains a sequence whose infinite term is at any given large position. -/
theorem exists_mem [NoncompactSpace Y] {U : Set (Base Y)} (hU : IsOpen U) (hn : U.Nonempty)
    (y : Y) {D : Set Y} (hD : Dense D) : ∃ (N : ℕ) (d : ℕ → D), ∀ z : Base Y,
      (∀ i < N, z.val i = ((d i : Y) : OnePoint Y)) → z ∈ U := by
  classical
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨x, hx⟩ := hn
  obtain ⟨F, A, hA, hF⟩ := isOpen_pi_iff.1 hV _ hx
  have hdD : Dense ((↑) '' D : Set (OnePoint Y)) :=
    OnePoint.denseRange_coe.dense_image OnePoint.continuous_coe hD
  obtain ⟨d₀, hd₀⟩ := hD.nonempty_iff.2 ⟨y⟩
  have h (i : ℕ) : ∃ d : D, i ∈ F → ((d : Y) : OnePoint Y) ∈ A i := by
    by_cases hi : i ∈ F
    · obtain ⟨_, hz, d, hd, rfl⟩ := hdD.inter_open_nonempty _ (hA i hi).1 ⟨_, (hA i hi).2⟩
      exact ⟨⟨d, hd⟩, fun _ ↦ hz⟩
    · exact ⟨⟨d₀, hd₀⟩, fun h ↦ (hi h).elim⟩
  choose d hd using h
  refine ⟨F.sup id + 1, d, fun x hx ↦ hF fun i hi ↦ ?_⟩
  rw [hx i (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi))]
  exact hd i hi

/-- The layers are dense. -/
theorem denseLayers [NoncompactSpace Y] (he : Function.Surjective e) :
    DenseLayers (label (Y := Y) e o) where
  exists_mem U hU hn p := by
    classical
    have hY : Nonempty Y := not_isEmpty_iff.1 fun _ ↦ noncompact_univ Y (by simp)
    obtain ⟨y⟩ := hY
    obtain ⟨N, d, h⟩ := exists_mem hU hn y dense_univ
    obtain ⟨n, rfl⟩ := he p
    let k := Nat.pair n N
    have hk : N ≤ k := Nat.right_le_pair n N
    let x : Base Y := ⟨fun i ↦ if i = k then OnePoint.infty else ((d i : Y) : OnePoint Y),
      fun i j hi hj ↦ by
        have hs (i) (hi : (if i = k then OnePoint.infty else ((d i : Y) : OnePoint Y)) =
            OnePoint.infty) : i = k := by_contra fun h ↦ by simp [h] at hi
        exact (hs i hi).trans (hs j hj).symm⟩
    have hx : x.val k = OnePoint.infty := ite_eq_left rfl
    refine ⟨x, h x fun i hi ↦ ite_eq_right (hi.trans_le hk).ne, (label_eq hx).trans ?_⟩
    simp [k]

/-- The space is sequentially compact. -/
theorem seqCompactSpace [SeqCompactSpace Y] [T2Space (OnePoint Y)] [Preorder P]
    (ho : ∀ p, o ≤ p) : SeqCompactSpace (Space Y e o) := by
  have := seqCompactSpace_onePoint (Y := Y)
  refine DenseLayers.seqCompactSpace fun x ↦ ?_
  obtain ⟨y, -, φ, hφ, h⟩ := isSeqCompact_univ (X := ℕ → OnePoint Y)
    (x := fun n ↦ (x n).val) fun _ ↦ trivial
  have hy (i : ℕ) (hi : y i = OnePoint.infty) : ∀ᶠ n in atTop, (x (φ n)).val i = OnePoint.infty :=
    eventually_eq_infty ((tendsto_pi_nhds.1 h i).mono_right (congrArg 𝓝 hi).le)
  have hp (i j) (hi : y i = OnePoint.infty) (hj : y j = OnePoint.infty) : i = j := by
    obtain ⟨n, h1, h2⟩ := ((hy i hi).and (hy j hj)).exists
    exact (x (φ n)).property i j h1 h2
  let z : Base Y := ⟨y, hp⟩
  refine ⟨z, φ, hφ, tendsto_subtype_rng.2 h, ?_⟩
  by_cases hi : ∃ i, y i = OnePoint.infty
  · obtain ⟨i, hi⟩ := hi
    filter_upwards [hy i hi] with n hn
    rw [label_eq (x := z) hi, label_eq hn]
  · refine .of_forall fun n ↦ ?_
    rw [label_eq_bot (x := z) fun i h ↦ hi ⟨i, h⟩]
    exact ho _

/-- The countable power has a countable `π`-base if `Y` has a countable dense set of isolated
points. -/
theorem countablePiWeight [NoncompactSpace Y] {D : Set Y} (hD : Dense D) (hc : D.Countable)
    (hi : ∀ d ∈ D, IsOpen {d}) : CountablePiWeight (Base Y) := by
  have := hc.to_subtype
  have hY : Nonempty Y := not_isEmpty_iff.1 fun _ ↦ noncompact_univ Y (by simp)
  obtain ⟨y⟩ := hY
  let B (l : List D) : Set (Base Y) :=
    {x | ∀ i : Fin l.length, x.val i = ((l.get i : Y) : OnePoint Y)}
  have hsing (d : D) : IsOpen {((d : Y) : OnePoint Y)} := by
    simpa using OnePoint.isOpenEmbedding_coe.isOpenMap _ (hi d d.property)
  refine ⟨range B, ⟨?_, fun U hU hn ↦ ?_⟩, countable_range B⟩
  · rintro _ ⟨l, rfl⟩
    constructor
    · simp only [B, ofPred_forall]
      exact isOpen_iInter_of_finite fun i ↦ (hsing _).preimage (continuous_term _)
    · obtain ⟨d, hd⟩ := hD.nonempty_iff.2 ⟨y⟩
      refine ⟨⟨fun i ↦ ((l.getD i ⟨d, hd⟩ : Y) : OnePoint Y),
        fun i j h ↦ (OnePoint.coe_ne_infty _ h).elim⟩, fun i ↦ ?_⟩
      simp
  · obtain ⟨N, d, h⟩ := exists_mem hU hn y hD
    refine ⟨_, ⟨List.ofFn fun i : Fin N ↦ d i, rfl⟩, fun x hx ↦ h x fun i hi ↦ ?_⟩
    simpa using hx ⟨i, by simpa using hi⟩

/-! ### The Franklin–Rajagopalan space -/

/-- The natural numbers form a countable dense set of isolated points. -/
instance : CountablePiWeight (Base FranklinRajagopalan) :=
  have : NoncompactSpace FranklinRajagopalan :=
    not_compactSpace_iff.1 FranklinRajagopalan.not_compactSpace
  countablePiWeight FranklinRajagopalan.dense_range_nat (countable_range _) (by
    rintro _ ⟨n, rfl⟩
    exact FranklinRajagopalan.isOpen_singleton_nat n)

/-- The Franklin–Rajagopalan space is not compact. -/
instance : NoncompactSpace FranklinRajagopalan :=
  not_compactSpace_iff.1 FranklinRajagopalan.not_compactSpace

/-- The space of sequences is totally separated. -/
instance : TotallySeparatedSpace (Base FranklinRajagopalan) := by
  have := totallySeparatedSpace_onePoint (Y := FranklinRajagopalan)
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y h ↦ ?_
  obtain ⟨i, hi⟩ := Function.ne_iff.1 fun h' ↦ h (Subtype.ext h')
  obtain ⟨U, hU, hx, hy⟩ := exists_isClopen_of_totally_separated hi
  exact ⟨_, hU.preimage (continuous_term i), hx, hy⟩

/-- The space of sequences is regular. -/
instance : RegularSpace (Base FranklinRajagopalan) :=
  inferInstanceAs (RegularSpace {_x : ℕ → OnePoint FranklinRajagopalan // _})

/-- The space over the Franklin–Rajagopalan space. -/
abbrev Rajagopalan (e : ℕ → P) (o : P) : Type := Space FranklinRajagopalan e o

/-- The space is separable. -/
theorem separableSpace [Preorder P] [Countable P] (he : Function.Surjective e) :
    SeparableSpace (Rajagopalan e o) :=
  have := denseLayers (Y := FranklinRajagopalan) (o := o) he
  DenseLayers.separableSpace

/-- The space is semiregular if the order is separative. -/
theorem semiregularSpace [Preorder P] (he : Function.Surjective e)
    (hP : ∀ p q : P, ¬p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬r ≤ s) :
    SemiregularSpace (Rajagopalan e o) :=
  have := denseLayers (Y := FranklinRajagopalan) (o := o) he
  DenseLayers.semiregularSpace hP

/-- The space is not countably tight. -/
theorem not_countablyTightSpace [Preorder P] (h0 : e 0 = o) :
    ¬CountablyTightSpace (Rajagopalan e o) := by
  classical
  let j (s : OnePoint FranklinRajagopalan) : Rajagopalan e o :=
    ⟨⟨fun i ↦ if i = 0 then s else ((.nat 0 : FranklinRajagopalan) : OnePoint _),
      fun i j hi hj ↦ by
        have hs (i) (hi : (if i = 0 then s else ((.nat 0 : FranklinRajagopalan) : OnePoint _)) =
            OnePoint.infty) : i = 0 := by_contra fun h ↦ by simp [h] at hi
        exact (hs i hi).trans (hs j hj).symm⟩⟩
  have hl (s) : label e o (j s).base = o := by
    by_cases h : ∃ i, (j s).base.val i = OnePoint.infty
    · obtain ⟨i, hi⟩ := h
      have h' : i = 0 := by_contra fun h ↦ by simp [j, h] at hi
      rw [label_eq hi, h', Nat.unpair_zero]
      exact h0
    · exact label_eq_bot fun i hi ↦ h ⟨i, hi⟩
  have hb : Continuous fun s ↦ (j s).base := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    by_cases h : i = 0
    · simp only [h, ite_true]
      exact continuous_id
    · simpa only [h, ite_false] using continuous_const
  have hj : Continuous j := by
    refine continuous_iff_continuousAt.2 fun s A hA ↦ ?_
    obtain ⟨V, hV, hsV, hVA⟩ := Layered.mem_nhds_iff'.1 hA
    refine mem_map.2 ?_
    filter_upwards [(hV.preimage hb).mem_nhds hsV] with r hr
    exact hVA _ hr ((hl s).trans (hl r).symm).le
  have hi : IsInducing j := by
    refine .of_comp hj ((continuous_term 0).comp Layered.continuous_base) ?_
    exact IsInducing.id
  exact fun _ ↦ onePoint_franklinRajagopalan_not_countableTightness
    (Copies.countablyTightSpace_of_isInducing hi)

/-- The number of points. -/
theorem mk_space : #(Rajagopalan e o) = 𝔠 := by
  have hω : #(ℕ → OnePoint FranklinRajagopalan) ≤ 𝔠 := by
    rw [← power_def, mk_nat]
    exact (power_le_power_right
      onePoint_franklinRajagopalan_cardinalityAtMostContinuum).trans
        continuum_power_aleph0.le
  refine (mk_congr (Layered.equiv _)).trans (le_antisymm ((mk_subtype_le _).trans hω) ?_)
  have hC : #(ℕ → Bool) = 𝔠 := by simp
  rw [← hC]
  refine mk_le_of_injective (f := fun u : ℕ → Bool ↦ (⟨fun i ↦
    ((.nat (u i).toNat : FranklinRajagopalan) : OnePoint _),
      fun i j h ↦ (OnePoint.coe_ne_infty _ h).elim⟩ : Base FranklinRajagopalan)) fun u w h ↦ ?_
  funext i
  have h' := congrFun (congrArg Subtype.val h) i
  have h2 := FranklinRajagopalan.nat_injective (OnePoint.coe_injective h')
  cases hu : u i <;> cases hw : w i <;> simp_all

end TopologyByExample.SingleInfinity
