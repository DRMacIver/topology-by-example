/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IncidenceAxes
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.SparseTwin001
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin011
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.SparseTwin051
public import TopologyByExample.Theorems.SparseTwin062
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Sapirovskii.Basic
public import TopologyByExample.Theorems.Sapirovskii.Dyadic
public import TopologyByExample.Theorems.Sapirovskii.Mapping
public import TopologyByExample.Theorems.Sapirovskii.Splitting
public import TopologyByExample.Theorems.SparseTwin088
public import TopologyByExample.Theorems.CompactAbelian.DeterminedIffMetrizable
public import TopologyByExample.Theorems.CompactAbelian.L2ConvolutionCompact
public import TopologyByExample.Theorems.CompactAbelian.PeterWeyl
public import TopologyByExample.Theorems.CompactAbelian.SeparableQuotient
public import TopologyByExample.Theorems.CompactAbelian.SeparableQuotientOnto
public import TopologyByExample.Theorems.SparseTwin049
public import TopologyByExample.Theorems.Separation
public import Mathlib.Topology.Compactness.Lindelof

/-!
# A discrete family of ultrafilters converging with countably many exceptions

An irreducible map onto a separable cube lifts single-coordinate changes
while preserving convergence up to countably many exceptions. Ternary
coordinates allow the limit to avoid the closure of each countable subfamily.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function
open Cardinal hiding univ

namespace TopologyByExample.CofinalFlips

/-- The set of coordinates. -/
abbrev I := ℕ → Bool

/-- The ambient space of ultrafilters. -/
abbrev Z := Ultrafilter ℕ

private abbrev Cube := I → Fin 3

private def mark (i : I) (x : Cube) : Cube := by
  classical
  exact update x i 1

private theorem mark_tends (x : Cube) : Tendsto (fun i ↦ mark i x) cofinite (𝓝 x) := by
  classical
  apply tendsto_pi_nhds.mpr
  intro j
  apply tendsto_const_nhds.congr'
  filter_upwards [show {j}ᶜ ∈ (cofinite : Filter I) by simp] with i hi
  exact (update_of_ne (Ne.symm (show i ≠ j from hi)) 1 x).symm

private theorem mark_cont (i : I) : Continuous (mark i) := by
  classical
  exact continuous_id.update i continuous_const

private theorem lim_map {X Y : Type} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    (v : Ultrafilter X) (g : X → Y) :
    Tendsto g (v : Filter X) (𝓝 (Ultrafilter.extend g v)) :=
  ultrafilter_extend_eq_iff.mp rfl

private theorem map_exists :
    ∃ f : Z → Cube, Continuous f ∧ Surjective f ∧ SeparableSpace Cube := by
  have h : SeparableSpace Cube :=
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective id injective_id
  obtain ⟨d, hd⟩ := exists_dense_seq Cube
  refine ⟨Ultrafilter.extend d, continuous_ultrafilter_extend d, ?_, h⟩
  have hc := isCompact_range (continuous_ultrafilter_extend d)
  intro y
  apply closure_minimal _ hc.isClosed (hd y)
  exact range_subset_iff.mpr fun n ↦ ⟨pure n, ultrafilter_extend_pure d n⟩

private def sharp (f : Z → Cube) (K U : Set Z) : Set Cube := (f '' (K \ U))ᶜ

private theorem sharp_open {f : Z → Cube} (hf : Continuous f) {K : Set Z} (hk : IsClosed K)
    {U : Set Z} (ho : IsOpen U) : IsOpen (sharp f K U) :=
  (hf.isClosedMap _ (hk.sdiff ho)).isOpen_compl

private theorem sharp_nonempty {f : Z → Cube} {K : Set Z} (hk : IsClosed K)
    (hmin : ∀ L : Set Z, IsClosed L → L ⊆ K → f '' L = univ → L = K)
    {p : Z} (hp : p ∈ K) {U : Set Z} (ho : IsOpen U) (hu : p ∈ U) :
    (sharp f K U).Nonempty := by
  by_contra hn
  rw [sharp, not_nonempty_iff_eq_empty, compl_empty_iff] at hn
  have he := hmin _ (hk.sdiff ho) sdiff_subset hn
  exact (show p ∈ K \ U from he.symm ▸ hp).2 hu

private theorem exists_lift_limit {f : Z → Cube} (hf : Continuous f) {K : Set Z}
    (hk : IsClosed K) (hmin : ∀ L : Set Z, IsClosed L → L ⊆ K → f '' L = univ → L = K)
    {p : Z} (hp : p ∈ K) {d : ℕ → Cube} (hd : DenseRange d) :
    ∃ v : Ultrafilter ℕ, ∀ U : Set Z, IsOpen U → p ∈ U → ∀ᶠ n in (v : Filter ℕ),
      d n ∈ sharp f K U := by
  let L : Filter ℕ := {
    sets := {A | ∃ U : Set Z, IsOpen U ∧ p ∈ U ∧ d ⁻¹' sharp f K U ⊆ A}
    univ_sets := ⟨univ, isOpen_univ, trivial, subset_univ _⟩
    sets_of_superset := by
      rintro A B ⟨U, ho, hu, h⟩ hs
      exact ⟨U, ho, hu, h.trans hs⟩
    inter_sets := by
      rintro A B ⟨U, ho, hu, h⟩ ⟨V, hV, hv, g⟩
      refine ⟨U ∩ V, ho.inter hV, ⟨hu, hv⟩, fun n hn ↦ ⟨h ?_, g ?_⟩⟩
      · rintro ⟨x, ⟨hx, hx'⟩, he⟩
        exact hn ⟨x, ⟨hx, fun ht ↦ hx' ht.1⟩, he⟩
      · rintro ⟨x, ⟨hx, hx'⟩, he⟩
        exact hn ⟨x, ⟨hx, fun ht ↦ hx' ht.2⟩, he⟩ }
  have : L.NeBot := by
    rw [neBot_iff, ne_eq, ← empty_mem_iff_bot]
    rintro ⟨U, ho, hu, hs⟩
    obtain ⟨n, hn⟩ := hd.exists_mem_open (sharp_open hf hk ho) (sharp_nonempty hk hmin hp ho hu)
    exact hs hn
  exact ⟨Ultrafilter.of L, fun U ho hu ↦ Ultrafilter.of_le L ⟨U, ho, hu, Subset.rfl⟩⟩

private def e (s : Finset I) (i : I) : Fin 3 := by
  classical
  exact if i ∈ s then 0 else 2

private theorem e_tends : Tendsto e atTop (𝓝 (fun _ ↦ 0)) := by
  classical
  apply tendsto_pi_nhds.mpr
  intro i
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_ge_atTop ({i} : Finset I)] with s hs
  simp [e, show i ∈ s from hs (by simp)]

private theorem separated (A : Set I) (ha : A.Countable) :
    ∃ W : Set Cube, IsOpen W ∧ (∀ i ∈ A, mark i (fun _ ↦ 0) ∈ W) ∧
      ∀ᶠ s in atTop, e s ∈ interior Wᶜ := by
  classical
  let : Countable A := ha.to_subtype
  obtain ⟨j, hj⟩ := Countable.exists_injective_nat A
  let P (a : A) := j ⁻¹' Iio (j a)
  have hp (a : A) : (P a).Finite := (finite_Iio _).preimage hj.injOn
  let W := ⋃ a : A, {x : Cube | x a = 1} ∩ ⋂ b ∈ P a, {x : Cube | x b = 0}
  have ho (i : I) (b : Fin 3) : IsOpen {x : Cube | x i = b} :=
    (isOpen_discrete ({b} : Set (Fin 3))).preimage
      (show Continuous (fun x : Cube ↦ x i) from continuous_apply i)
  refine ⟨W, isOpen_iUnion fun a ↦ (ho _ _).inter
    ((hp a).isOpen_biInter fun _ _ ↦ ho _ _), fun i hi ↦ ?_, ?_⟩
  · refine mem_iUnion.mpr ⟨⟨i, hi⟩, by simp [mark], mem_iInter₂.mpr fun b hb ↦ ?_⟩
    have hn : b.val ≠ i := fun h ↦ (show j b < j ⟨i, hi⟩ from hb).ne
      (congrArg j (Subtype.ext h))
    simp [mark, hn]
  · refine Eventually.of_forall fun s ↦ ?_
    by_cases hs : A.Finite
    · apply mem_interior_iff_mem_nhds.mpr
      have hm : (⋂ a ∈ A, {x : Cube | x a ≠ 1}) ∈ 𝓝 (e s) :=
        (hs.isOpen_biInter fun a _ ↦ (isClosed_singleton.preimage
          (continuous_apply a)).isOpen_compl).mem_nhds
          (mem_iInter₂.mpr fun a _ ↦ by change e s a ≠ 1; unfold e; split <;> decide)
      filter_upwards [hm] with x hx
      intro h
      obtain ⟨a, h, _⟩ := mem_iUnion.mp h
      exact mem_iInter₂.mp hx a a.property h
    obtain ⟨i, hi, hn⟩ := not_subset.mp (show ¬A ⊆ s from fun h ↦ hs (s.finite_toSet.subset h))
    let a : A := ⟨i, hi⟩
    have hm : (⋂ b ∈ P a, {x : Cube | x b ≠ 1}) ∈ 𝓝 (e s) :=
      ((hp a).isOpen_biInter fun b _ ↦ (isClosed_singleton.preimage
        (continuous_apply b.val)).isOpen_compl).mem_nhds
        (mem_iInter₂.mpr fun b _ ↦ by change e s b.val ≠ 1; unfold e; split <;> decide)
    apply mem_interior_iff_mem_nhds.mpr
    change i ∉ s at hn
    filter_upwards [hm, (ho i 2).mem_nhds (show e s i = 2 by simp [e, hn])] with x hx he
    intro h
    obtain ⟨b, h1, h0⟩ := mem_iUnion.mp h
    rcases lt_trichotomy (j b) (j a) with h | h | h
    · exact mem_iInter₂.mp hx b h h1
    · obtain rfl := hj h
      exact (by decide : (1 : Fin 3) ≠ 2) (h1.symm.trans he)
    · exact (by decide : (0 : Fin 3) ≠ 2) ((mem_iInter₂.mp h0 a h).symm.trans he)

private theorem lift_points (f : Z → Cube) (hf : Continuous f) (K : Set Z) (hk : IsClosed K)
    (hmin : ∀ L : Set Z, IsClosed L → L ⊆ K → f '' L = univ → L = K)
    (r : Cube → Z) (hr : ∀ x, r x ∈ K) (he : ∀ x, f (r x) = x)
    (p : Z) (hp : p ∈ K) (d : ℕ → Cube) (hd : DenseRange d) :
    ∃ q : I → Z, (∀ i, f (q i) = mark i (f p)) ∧
      ∀ U ∈ 𝓝 p, {i | q i ∉ U}.Countable := by
  obtain ⟨v, hv⟩ := exists_lift_limit hf hk hmin hp hd
  let w (i : I) (n : ℕ) := r (mark i (d n))
  let q i := Ultrafilter.extend (w i) v
  have ht (i) : Tendsto (w i) (v : Filter ℕ) (𝓝 (q i)) := lim_map _ _
  have hlim : Tendsto (r ∘ d) (v : Filter ℕ) (𝓝 p) := by
    apply tendsto_def.mpr
    intro U hu
    obtain ⟨V, hs, ho, hm⟩ := mem_nhds_iff.mp hu
    filter_upwards [hv V ho hm] with n hn
    apply hs
    by_contra h
    exact hn ⟨_, ⟨hr _, h⟩, he _⟩
  have hlim' : Tendsto d (v : Filter ℕ) (𝓝 (f p)) :=
    ((hf.tendsto p).comp hlim).congr (fun n ↦ he _)
  refine ⟨q, fun i ↦ ?_, fun U hu ↦ ?_⟩
  · exact tendsto_nhds_unique ((hf.tendsto _).comp (ht i))
      (((mark_cont i).tendsto _).comp hlim' |>.congr fun n ↦ (he _).symm)
  obtain ⟨V, hvp, hc, hs⟩ := exists_mem_nhds_isClosed_subset hu
  obtain ⟨T, htv, ho, hm⟩ := mem_nhds_iff.mp hvp
  let B := d ⁻¹' sharp f K T
  let bad (n : B) := {i | mark i (d n.val) ∉ sharp f K T}
  have hbad (n : B) : (bad n).Finite :=
    mark_tends (d n.val) ((sharp_open hf hk ho).mem_nhds n.property)
  refine (countable_iUnion fun n ↦ (hbad n).countable).mono fun i hi ↦ ?_
  by_contra hn
  apply hi
  apply hs
  apply hc.mem_of_tendsto (ht i)
  filter_upwards [hv T ho hm] with n h
  apply htv
  by_contra hx
  exact hn (mem_iUnion.mpr ⟨⟨n, h⟩, fun hm ↦ hm ⟨_, ⟨hr _, hx⟩, he _⟩⟩)

/-- An indexed discrete family with a limit in the cocountable sense, outside
the closure of every countable subfamily. -/
structure Family where
  /-- The limiting ultrafilter. -/
  p : Z
  /-- The discrete family. -/
  q : I → Z
  /-- Each member can be isolated from the rest and from the limit. -/
  apart : ∀ i, ∃ U : Set Z, IsOpen U ∧ q i ∈ U ∧ p ∉ U ∧ ∀ j, q j ∈ U → j = i
  /-- All but countably many members are in each neighbourhood of the limit. -/
  converge : ∀ U ∈ 𝓝 p, {i | q i ∉ U}.Countable
  /-- No countable subfamily accumulates at the limit. -/
  avoid : ∀ A : Set I, A.Countable → p ∉ closure (q '' A)

/-- Lift changes at individual coordinates through a minimal closed surjection. -/
theorem nonempty_family : Nonempty Family := by
  classical
  obtain ⟨f, hf, hs, hsep⟩ := map_exists
  obtain ⟨K, hk, hsur, hmin⟩ := Sapirovskii.exists_minimal_isClosed_image_eq_univ hf hs
  choose r hr he using (fun y ↦ show ∃ x ∈ K, f x = y from
    (show y ∈ f '' K by rw [hsur]; trivial))
  let v := Ultrafilter.of (atTop : Filter (Finset I))
  let p := Ultrafilter.extend (r ∘ e) v
  have ht : Tendsto (r ∘ e) (v : Filter (Finset I)) (𝓝 p) := lim_map _ _
  have hp : p ∈ K := hk.mem_of_tendsto ht (Eventually.of_forall fun _ ↦ hr _)
  have h0 : f p = (fun _ ↦ 0) := by
    have h := (hf.tendsto _).comp ht
    exact tendsto_nhds_unique (h.congr (fun n ↦ he _)) (e_tends.mono_left (Ultrafilter.of_le _))
  obtain ⟨d, hd⟩ := exists_dense_seq Cube
  obtain ⟨q, hq, hc⟩ := lift_points f hf K hk hmin r hr he p hp d hd
  simp only [h0] at hq
  refine ⟨p, q, fun i ↦ ?_, hc, fun A ha ↦ ?_⟩
  · let U := {x : Z | f x i = 1}
    have ho : IsOpen U := (isOpen_discrete ({1} : Set (Fin 3))).preimage
      ((continuous_apply i).comp hf)
    refine ⟨U, ho, by simp [U, hq, mark], by simp [U, h0], fun j hj ↦ ?_⟩
    by_contra hn
    simp [U, hq, mark, Ne.symm hn] at hj
  obtain ⟨W, ho, hw, hev⟩ := separated A ha
  have hh : p ∈ closure (f ⁻¹' interior Wᶜ) := by
    apply mem_closure_of_tendsto ht
    filter_upwards [show ∀ᶠ s in (v : Filter (Finset I)), e s ∈ interior Wᶜ from
      Ultrafilter.of_le _ hev] with s h
    exact show f (r (e s)) ∈ interior Wᶜ from by rw [he]; exact h
  have : ExtremallyDisconnected Z := extremallyDisconnected_ultrafilter ℕ
  have hd : Disjoint (f ⁻¹' interior Wᶜ) (f ⁻¹' W) :=
    disjoint_left.mpr fun _ hx hy ↦ interior_subset hx hy
  have hsub : q '' A ⊆ f ⁻¹' W := by
    rintro _ ⟨i, hi, rfl⟩
    change f (q i) ∈ W
    rw [hq]
    exact hw i hi
  exact fun h ↦ disjoint_left.mp (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen
    hd (isOpen_interior.preimage hf) (ho.preimage hf)) hh (closure_mono hsub h)

/-- Fix such a family. -/
def family : Family := Classical.choice nonempty_family

/-- The family, its limit and the principal ultrafilters. -/
def space : Set Z := insert family.p (range family.q ∪ range (pure : ℕ → Z))

/-- The limiting point of the space. -/
def top : space := ⟨family.p, Or.inl rfl⟩

/-- The discrete part of size continuum. -/
def pt (i : I) : space := ⟨family.q i, Or.inr (Or.inl (mem_range_self i))⟩

/-- A principal ultrafilter. -/
def nat (n : ℕ) : space := ⟨pure n, Or.inr (Or.inr (mem_range_self n))⟩

instance : Inhabited space := ⟨top⟩

private theorem cases_pt (x : space) : x = top ∨ (∃ i, x = pt i) ∨ ∃ n, x = nat n := by
  rcases x.property with h | (⟨i, hi⟩ | ⟨n, hn⟩)
  · exact Or.inl (Subtype.ext h)
  · exact Or.inr (Or.inl ⟨i, Subtype.ext hi.symm⟩)
  · exact Or.inr (Or.inr ⟨n, Subtype.ext hn.symm⟩)

private theorem apart (i : I) :
    ∃ U : Set space, IsOpen U ∧ pt i ∈ U ∧ top ∉ U ∧ ∀ j, pt j ∈ U → j = i := by
  obtain ⟨U, ho, hi, hn, he⟩ := family.apart i
  exact ⟨_, ho.preimage continuous_subtypeVal, hi, hn, he⟩

private theorem inj : Injective pt := by
  intro i j he
  obtain ⟨_, _, hi, _, h⟩ := apart j
  exact h i (he.symm ▸ hi)

private theorem mk_I : #I = 𝔠 := by
  rw [I, mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0]

private theorem converge {U : Set space} (ho : IsOpen U) (ht : top ∈ U) :
    {i | pt i ∉ U}.Countable := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  exact family.converge V (hv.mem_nhds ht)

instance : SeparableSpace space := by
  refine ⟨⟨range nat, countable_range _, Subtype.dense_iff.mpr ?_⟩⟩
  rw [← range_comp]
  exact fun _ _ ↦ denseRange_pure.closure_range ▸ mem_univ _

instance : ExtremallyDisconnected space := by
  have : ExtremallyDisconnected Z := extremallyDisconnected_ultrafilter ℕ
  have hd : Dense space := (denseRange_pure (α := ℕ)).mono fun _ h ↦ Or.inr (Or.inr h)
  exact ExtremallyDisconnected.of_dense hd

instance : LindelofSpace space := by
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} U ho hcov ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ top))
  have hv : (U i)ᶜ.Countable := by
    refine (((converge (ho i) hi).image pt).union (countable_range nat)).mono fun x hx ↦ ?_
    rcases cases_pt x with rfl | ⟨j, rfl⟩ | ⟨n, rfl⟩
    · exact (hx hi).elim
    · exact Or.inl ⟨_, hx, rfl⟩
    · exact Or.inr (mem_range_self n)
  obtain ⟨J, hJ, hcov'⟩ := hv.isLindelof.elim_countable_subcover U ho fun z _ ↦ hcov (mem_univ z)
  refine ⟨insert i J, hJ.insert i, fun z _ ↦ ?_⟩
  by_cases hz : z ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, mem_insert _ _, hz⟩
  obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp (hcov' hz)
  exact mem_iUnion₂.mpr ⟨j, mem_insert_of_mem _ hj, hzj⟩

instance : ScatteredSpace space := by
  refine scatteredSpace_iff_exists_isolated.mpr fun A ha ↦ ?_
  by_cases h : ∃ n, nat n ∈ A
  · obtain ⟨n, hn⟩ := h
    have ho := (ultrafilter_isOpen_basic {n}).preimage
      (show Continuous (Subtype.val : space → Z) from continuous_subtypeVal)
    refine ⟨_, hn, _, ho.mem_nhds (Ultrafilter.mem_pure.mpr rfl), fun x hx ↦ ?_⟩
    obtain ⟨j, hj, he⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n)
      (show {n} ∈ x.val from hx.1)
    obtain rfl := mem_singleton_iff.mp hj
    exact Subtype.ext he
  by_cases hb : ∃ i, pt i ∈ A
  · obtain ⟨i, hi⟩ := hb
    obtain ⟨U, ho, hu, hn, he⟩ := apart i
    refine ⟨_, hi, U, ho.mem_nhds hu, fun x hx ↦ ?_⟩
    rcases cases_pt x with rfl | ⟨j, rfl⟩ | ⟨n, rfl⟩
    · exact (hn hx.1).elim
    · exact congrArg pt (he _ hx.1)
    · exact (h ⟨n, hx.2⟩).elim
  have hs : A ⊆ {top} := by
    intro x hx
    rcases cases_pt x with rfl | ⟨j, rfl⟩ | ⟨n, rfl⟩
    · exact rfl
    · exact (hb ⟨j, hx⟩).elim
    · exact (h ⟨n, hx⟩).elim
  obtain ⟨x, hx⟩ := ha
  obtain rfl := mem_singleton_iff.mp (hs hx)
  exact ⟨_, hx, _, univ_mem, inter_subset_right.trans hs⟩

/-- The continuum-sized discrete family and only countably many further points. -/
theorem cardinal : #space = 𝔠 := by
  apply le_antisymm
  · refine mk_insert_le.trans ?_
    have hm : #(range family.q ∪ range (pure : ℕ → Z) : Set Z) ≤ 𝔠 := by
      refine (mk_union_le _ _).trans ((add_le_add mk_range_le mk_range_le).trans ?_)
      rw [mk_I, mk_nat, add_eq_left aleph0_lt_continuum.le aleph0_lt_continuum.le]
    exact (add_le_add hm le_rfl).trans (add_one_eq aleph0_lt_continuum.le).le
  · exact mk_I.ge.trans (mk_le_of_injective inj)

/-- Jones's bound rules out complete normality. -/
theorem not_completelyNormal : ¬CompletelyNormalSpace space := by
  have hd : IsDiscrete (range pt) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨i, rfl⟩
    obtain ⟨U, ho, hu, _, he⟩ := apart i
    refine ⟨_, ho, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hu, mem_range_self i⟩)⟩
    rintro _ ⟨hj, j, rfl⟩
    exact congrArg pt (he _ hj)
  have := hd.to_subtype
  exact not_completelyNormalSpace_of_continuum_le_mk ((mk_range_eq pt inj).trans mk_I).ge

/-- The limiting point witnesses uncountable tightness on the discrete family. -/
theorem not_countablyTight : ¬CountablyTightSpace space := by
  intro h
  have hx : top ∈ closure (range pt) := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    have : Uncountable I := aleph0_lt_mk_iff.mp (mk_I.symm ▸ aleph0_lt_continuum)
    by_contra hn
    apply not_countable_univ (α := I)
    apply (converge ho hu).mono
    exact fun i _ hi ↦ hn ⟨_, hi, mem_range_self i⟩
  obtain ⟨C, hc, hm, hh⟩ := CountablyTightSpace.out _ _ hx
  apply family.avoid _ (hm.preimage inj)
  have hs : Subtype.val '' C ⊆ family.q '' (pt ⁻¹' C) := by
    rintro _ ⟨x, h, rfl⟩
    obtain ⟨i, rfl⟩ := hc h
    exact ⟨i, h, rfl⟩
  exact closure_mono hs (closure_subset_preimage_closure_image continuous_subtypeVal hh)

end TopologyByExample.CofinalFlips
