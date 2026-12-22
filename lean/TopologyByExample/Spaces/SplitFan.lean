/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Separation.Connected
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.KCSquare

public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A sequentially discrete space with a dispersion point and the fixed point property

Place a copy of the split ultrafilter space at each point of the product of
the rationals and Baire space. Allow countably many other copies to be
deleted from each ordinary product neighbourhood. Finally add a point whose
neighbourhoods contain all but countably many copies.

Every neighbourhood of the new point is dense. A continuous map moving
this point has finite image, since the ordinary points admit a continuous
finite-to-one projection to a Hausdorff space. The same projection gives
total disconnectedness away from the new point. The rational coordinate
makes the whole space meagre, while each copy retains its compact subsets
with noncompact intersection.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
Extracted from `TopologyByExample.OpenProblems.Solutions.SplitFan` by Gemini
(Google's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.SplitFan


/-- The split ultrafilter space. -/
public abbrev B := DoubleUltrafilter.Space
/-- Baire space. -/
public abbrev P := ℕ → ℕ
/-- Parameter space `ℚ × (ℕ → ℕ)`. -/
public abbrev L := ℚ × P
/-- Product of the parameter space with the split ultrafilter space. -/
public abbrev Row := L × B

/-- Sequentially discrete meagre dispersion-point space from split ultrafilter copies. -/
public inductive X
  | old (z : Row)
  | tip

open X

public instance instTopologicalSpace : TopologicalSpace X where
  IsOpen U :=
    (∀ z, old z ∈ U → ∃ W : Set Row, IsOpen W ∧ z ∈ W ∧
      ∃ E : Set L, E.Countable ∧ z.1 ∉ E ∧ ∀ y ∈ W, y.1 ∉ E → old y ∈ U) ∧
    (tip ∈ U → ∃ E : Set L, E.Countable ∧ ∀ y : Row, y.1 ∉ E → old y ∈ U)
  isOpen_univ := ⟨fun _ _ ↦ ⟨_, isOpen_univ, trivial, _, countable_empty, id,
    fun _ _ _ ↦ trivial⟩, fun _ ↦ ⟨_, countable_empty, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    constructor
    · intro z hz
      obtain ⟨W, hw, hzW, E, he, hze, hE⟩ := hu.1 z hz.1
      obtain ⟨A, ha, hzA, F, hf, hzf, hF⟩ := hv.1 z hz.2
      exact ⟨_, hw.inter ha, ⟨hzW, hzA⟩, _, he.union hf, fun h ↦ h.elim hze hzf,
        fun y h k ↦ ⟨hE y h.1 (fun e ↦ k (.inl e)), hF y h.2 (fun e ↦ k (.inr e))⟩⟩
    · intro h
      obtain ⟨E, he, hE⟩ := hu.2 h.1
      obtain ⟨F, hf, hF⟩ := hv.2 h.2
      exact ⟨_, he.union hf, fun y k ↦ ⟨hE y (fun e ↦ k (.inl e)), hF y (fun e ↦ k (.inr e))⟩⟩
  isOpen_sUnion A ha := by
    constructor
    · rintro z ⟨U, hu, hz⟩
      obtain ⟨W, hw, hzW, E, he, hze, hE⟩ := (ha U hu).1 z hz
      exact ⟨_, hw, hzW, _, he, hze, fun y h k ↦ mem_sUnion.mpr ⟨_, hu, hE y h k⟩⟩
    · rintro ⟨U, hu, hz⟩
      obtain ⟨E, he, hE⟩ := (ha U hu).2 hz
      exact ⟨_, he, fun y k ↦ mem_sUnion.mpr ⟨_, hu, hE y k⟩⟩

private theorem old_open {W : Set Row} (hw : IsOpen W) : IsOpen (old '' W) := by
  constructor
  · rintro z ⟨y, h, he⟩
    cases he
    exact ⟨_, hw, h, _, countable_empty, id, fun _ k _ ↦ mem_image_of_mem old k⟩
  · rintro ⟨y, _, h⟩
    cases h

private theorem old_closed {W : Set Row} (hw : IsClosed W) {l : L}
    (hl : ∀ z ∈ W, z.1 = l) : IsClosed (old '' W) := by
  apply isOpen_compl_iff.mp
  constructor
  · intro z hz
    refine ⟨_, hw.isOpen_compl, fun h ↦ hz (mem_image_of_mem _ h), _, countable_empty,
      id, ?_⟩
    rintro y h _ ⟨w, hw, he⟩
    cases he
    exact h hw
  · refine fun _ ↦ ⟨_, countable_singleton l, ?_⟩
    rintro y h ⟨w, hw, he⟩
    cases he
    exact h (hl _ hw)

public instance instT1Space : T1Space X where
  t1 x := by
    cases x with
    | old z =>
      rw [← image_singleton]
      exact old_closed isClosed_singleton (l := z.1) (by rintro y rfl; rfl)
    | tip =>
      apply isOpen_compl_iff.mp
      convert old_open (isOpen_univ (X := Row)) using 1
      ext x
      cases x <;> simp

private noncomputable def forget : X → Row
  | old z => z
  | tip => (0, WithOrigins.mk DoubleUltrafilter.point true)

private theorem cont_forget (z : Row) : ContinuousAt forget (old z) := by
  intro V hv
  change (forget ⁻¹' V) ∈ 𝓝 (old z)
  obtain ⟨W, hw, ho, hz⟩ := mem_nhds_iff.mp hv
  exact mem_of_superset ((old_open ho).mem_nhds (mem_image_of_mem old (show z ∈ W from hz)))
    (by rintro _ ⟨y, h, rfl⟩; exact hw h)

private theorem labels_size : #P = 𝔠 := by
  rw [show #P = #(ℕ → ℕ) from rfl, mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]

private theorem open_labels {U : Set P} (ho : IsOpen U) {p : P} (hp : p ∈ U) :
    𝔠 ≤ #U := by
  classical
  obtain ⟨s, u, hu, hs⟩ := isOpen_pi_iff.mp ho p hp
  obtain ⟨m, hm⟩ := s.finite_toSet.bddAbove
  let f (q : P) (i : ℕ) := if i ≤ m then p i else q (i - (m+1))
  have hf (q : P) : f q ∈ U := by
    apply hs
    intro i hi
    simpa [f, hm hi] using (hu i hi).2
  have hi : Injective (fun q ↦ (⟨f q, hf q⟩ : U)) := by
    intro q r h
    funext i
    have he : f q (i + (m+1)) = f r (i + (m+1)) := congrFun (congrArg Subtype.val h) _
    simpa [f, show ¬i + (m+1) ≤ m by omega] using he
  exact labels_size ▸ mk_le_of_injective hi

private theorem fresh {W : Set Row} (hw : IsOpen W) (hn : W.Nonempty)
    {E : Set L} (he : E.Countable) (q : ℚ) : ∃ z ∈ W, z.1 ∉ E ∧ z.1.1 ≠ q := by
  obtain ⟨⟨⟨a, p⟩, b⟩, h⟩ := hn
  have hc : Continuous (fun r : ℚ ↦ ((r, p), b)) :=
    (continuous_id.prodMk continuous_const).prodMk continuous_const
  obtain ⟨r, hr, hrq⟩ := (dense_compl_singleton q).inter_open_nonempty _
    (hw.preimage hc) ⟨a, h⟩
  have hd : Continuous (fun t : P ↦ ((r, t), b)) :=
    (continuous_const.prodMk continuous_id).prodMk continuous_const
  by_contra! h
  have hsub : (fun t : P ↦ ((r, t), b)) ⁻¹' W ⊆ Prod.snd '' E := by
    intro t ht
    exact ⟨(r, t), by_contra fun he ↦ hrq (h _ ht he), rfl⟩
  have := (he.image Prod.snd).mono hsub
  exact aleph0_lt_continuum.not_ge ((open_labels (hw.preimage hd) (p := p) hr).trans
    (mk_le_aleph0_iff.mpr this))

private theorem large {U : Set X} (hu : IsOpen U) (hn : U.Nonempty)
    {E : Set L} (he : E.Countable) (q : ℚ) :
    ∃ z : Row, old z ∈ U ∧ z.1 ∉ E ∧ z.1.1 ≠ q := by
  obtain ⟨x, hx⟩ := hn
  cases x with
  | old z =>
    obtain ⟨W, hw, hz, F, hf, _, hF⟩ := hu.1 z hx
    obtain ⟨y, hy, hyf, hyq⟩ := fresh hw ⟨_, hz⟩ (hf.union he) q
    exact ⟨_, hF y hy (fun h ↦ hyf (.inl h)), fun h ↦ hyf (.inr h), hyq⟩
  | tip =>
    obtain ⟨F, hf, hF⟩ := hu.2 hx
    obtain ⟨y, _, hyf, hyq⟩ := fresh isOpen_univ ⟨forget tip, trivial⟩ (hf.union he) q
    exact ⟨_, hF y (fun h ↦ hyf (.inl h)), fun h ↦ hyf (.inr h), hyq⟩

private theorem same {Y : Type} [TopologicalSpace Y] [T2Space Y]
    {f : X → Y} {x : X} (ht : ContinuousAt f tip) (hx : ContinuousAt f x) : f tip = f x := by
  by_contra h
  obtain ⟨U, V, hu, hv, htu, hxv, hd⟩ := t2_separation h
  obtain ⟨A, ha, hao, hat⟩ := mem_nhds_iff.mp (ht.preimage_mem_nhds (hu.mem_nhds htu))
  obtain ⟨D, hdv, hdo, hdx⟩ := mem_nhds_iff.mp (hx.preimage_mem_nhds (hv.mem_nhds hxv))
  obtain ⟨E, he, hE⟩ := hao.2 hat
  obtain ⟨z, hz, hze, _⟩ := large hdo ⟨_, hdx⟩ he 0
  exact disjoint_left.mp hd (ha (hE z hze)) (hdv hz)

public instance instStronglyConnectedSpace : StronglyConnectedSpace X where
  apply_eq_apply f x y :=
    (same f.continuous.continuousAt (x := x) f.continuous.continuousAt).symm.trans
      (same f.continuous.continuousAt (x := y) f.continuous.continuousAt)

private theorem meagre : IsMeagre (Set.univ : Set X) := by
  let U (q : ℚ) := old '' {z : Row | z.1.1 ≠ q}
  have hu (q) : IsOpen (U q) := old_open (isOpen_ne_fun continuous_fst.fst continuous_const)
  have hm (q) : IsNowhereDense (U q)ᶜ := by
    rw [IsNowhereDense, (hu q).isClosed_compl.closure_eq, interior_eq_empty_iff_dense_compl,
      compl_compl]
    refine dense_iff_inter_open.mpr fun V hv hn ↦ ?_
    obtain ⟨z, hz, _, hq⟩ := large hv hn countable_empty q
    exact ⟨_, hz, z, hq, rfl⟩
  refine (isMeagre_iUnion fun q ↦ (hm q).isMeagre).mono ?_
  rintro (z | _) _
  · exact mem_iUnion.mpr ⟨z.1.1, by rintro ⟨y, h, he⟩; cases he; exact h rfl⟩
  · exact mem_iUnion.mpr ⟨0, by rintro ⟨y, _, he⟩; cases he⟩

private noncomputable def project (x : X) : L × Ultrafilter ℕ :=
  ((forget x).1, WithOrigins.proj (forget x).2)

private theorem cont_project (x : X) (hx : x ≠ tip) : ContinuousAt project x := by
  cases x with
  | tip => contradiction
  | old z =>
    exact (cont_forget z).fst.prodMk
      (WithOrigins.continuous_proj.continuousAt.comp (cont_forget z).snd)

private theorem finite_fiber (a : L × Ultrafilter ℕ) : (insert tip (project ⁻¹' {a})).Finite := by
  let f (b : Bool) := old (a.1, WithOrigins.mk a.2 b)
  refine ((finite_range f).insert tip).subset ?_
  rintro x (h | h)
  · exact Or.inl h
  cases x with
  | tip => exact Or.inl rfl
  | old z =>
    obtain ⟨l, u⟩ := z
    obtain ⟨p, b, rfl⟩ := WithOrigins.exists_mk u
    change (l, p) = a at h
    subst a
    exact Or.inr ⟨b, rfl⟩

private theorem trivial_of_finite {S : Set X} (hc : IsPreconnected S) (hf : S.Finite) :
    S.Subsingleton :=
  not_nontrivial_iff.mp fun hn ↦ hc.infinite_of_nontrivial hn hf

public instance instHasDispersionPoint : HasDispersionPoint X where
  exists_point := by
    refine ⟨tip, fun S hs hc ↦ ?_⟩
    have hp : ContinuousOn project S :=
      fun x hx ↦ (cont_project x (hs hx)).continuousWithinAt
    have hd := TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
      (hc.image project hp)
    intro x hx y hy
    have hf : S.Finite := (finite_fiber (project x)).subset fun z hz ↦
      Or.inr (hd (mem_image_of_mem _ hz) (mem_image_of_mem _ hx))
    exact trivial_of_finite hc hf hx hy

public instance instFixedPointProperty : FixedPointProperty X where
  out f hf := by
    by_cases h : f tip = tip
    · exact ⟨_, h⟩
    have hfin : (range f).Finite := by
      refine (finite_fiber (project (f tip))).subset ?_
      rintro _ ⟨x, rfl⟩
      by_cases hx : f x = tip
      · exact Or.inl hx
      exact Or.inr (same (f := project ∘ f) (x := x)
        ((cont_project _ h).comp hf.continuousAt)
        ((cont_project _ hx).comp hf.continuousAt)).symm
    exact ⟨f tip, trivial_of_finite (isPreconnected_range hf) hfin
      (mem_range_self _) (mem_range_self _)⟩

private def label : X → Option L
  | tip => none
  | old z => some z.1

public instance instSequentiallyDiscreteSpace : SequentiallyDiscreteSpace X where
  eventually_eq_of_tendsto u x h := by
    let E := range (label ∘ u) \ {label x}
    let A := label ⁻¹' Eᶜ
    have he : (some ⁻¹' E).Countable :=
      ((countable_range _).mono sdiff_subset).preimage (Option.some_injective L)
    have ho : IsOpen A := by
      constructor
      · exact fun _ hz ↦ ⟨_, isOpen_univ, trivial, _, he, hz, fun _ _ k ↦ k⟩
      · exact fun _ ↦ ⟨_, he, fun _ k ↦ k⟩
    have hu : ∀ᶠ n in atTop, label (u n) = label x := by
      filter_upwards [h (ho.mem_nhds (show x ∈ A from fun hh ↦ hh.2 rfl))] with n hn
      exact by_contra fun hc ↦ hn ⟨⟨n, rfl⟩, hc⟩
    cases x with
    | tip =>
      filter_upwards [hu] with n hn
      cases hu : u n <;> simp [hu, label] at hn ⊢
    | old z =>
      have hb : Tendsto (fun n ↦ (forget (u n)).2) atTop (𝓝 z.2) :=
        (cont_forget z).snd.tendsto.comp h
      filter_upwards [hu, DoubleUltrafilter.sequentiallyDiscreteSpace.eventually_eq_of_tendsto
        _ _ hb] with n hn hm
      cases hu : u n with
      | tip => simp [hu, label] at hn
      | old y =>
        rw [hu] at hn hm
        exact congrArg old (Prod.ext (Option.some.inj hn) hm)

public instance instUniqueSequentialLimitsSpace : UniqueSequentialLimitsSpace X where
  eq_of_tendsto ha hb := by
    obtain ⟨_, h, k⟩ := ((SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ ha).and
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hb)).exists
    exact h.symm.trans k

private def copyB (b : B) := old (0, b)

private theorem copy_closed : IsClosedEmbedding copyB := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
  · refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun b hb ↦ ?_
    obtain ⟨W, hw, hz, _, _, hE, h⟩ := hu.1 (0, b) hb
    have hc : Continuous (fun y : B ↦ ((0 : L), y)) := continuous_const.prodMk continuous_id
    exact mem_of_superset ((hw.preimage hc).mem_nhds hz) fun y hy ↦ h (0, y) hy hE
  · intro x y h
    exact congrArg Prod.snd (old.inj h)
  · intro S hs
    have he : copyB '' S = old '' (({0} : Set L) ×ˢ S) := by
      ext x
      constructor
      · rintro ⟨b, hb, rfl⟩
        exact ⟨(0, b), ⟨rfl, hb⟩, rfl⟩
      · rintro ⟨⟨l, b⟩, ⟨hl, hb⟩, rfl⟩
        exact ⟨b, hb, by rw [show l = 0 from hl]; rfl⟩
    exact he.symm ▸ old_closed (isClosed_singleton.prod hs) (l := 0) fun _ h ↦ h.1

public instance instContainsBetaNat : ContainsBetaNat X := by
  obtain ⟨f, hf⟩ := DoubleUltrafilter.containsBetaNat.out
  exact ⟨copyB ∘ f, copy_closed.isEmbedding.comp hf⟩

private theorem incoherent : ¬CoherentSpace X := by
  intro h
  have hs (S : Set X) : IsSaturated S := by
    refine isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ ?_
    have he : a = b := by simpa [SpecLE] using hab
    exact he ▸ ha
  apply DoubleUltrafilter.not_coherentSpace
  refine ⟨fun A D ha _ hd _ ↦ ?_⟩
  have hi := h.isCompact_inter _ _ (ha.image copy_closed.continuous) (hs _)
    (hd.image copy_closed.continuous) (hs _)
  rw [← image_inter copy_closed.injective] at hi
  exact copy_closed.isInducing.isCompact_iff.mpr hi

private theorem not_kc : ¬KCSpace X :=
  fun _ ↦ incoherent coherentSpace_of_kcSpace

private theorem not_square : ¬KCSquare X :=
  fun _ ↦ not_kc kcSpace_of_kcSquare

private theorem not_anti : ¬AnticompactSpace X :=
  fun h ↦ not_kc ⟨fun K hk ↦ (h.finite_of_isCompact K hk).isClosed⟩

public section

/-- `X` is meagre (not of second category). -/
theorem isMeagre_univ : IsMeagre (Set.univ : Set X) := meagre

/-- `X` is not of second category. -/
theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set X) := not_not.mpr meagre

/-- `X` is not coherent. -/
theorem not_coherentSpace : ¬CoherentSpace X := incoherent

/-- `X` is not KC. -/
theorem not_kcSpace : ¬KCSpace X := not_kc

/-- `X` is not anticompact. -/
theorem not_anticompactSpace : ¬AnticompactSpace X := not_anti

/-- `X` is nonempty. -/
instance instNonempty : Nonempty X := ⟨tip⟩

end

end TopologyByExample.SplitFan
