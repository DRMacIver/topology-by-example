/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CountableSheets
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import Mathlib.Analysis.Convex.PathConnected

/-!
# Connected subsets of refined products

The refined products `Sheet X P b` over the unit square contain connected vertical lines, so they
have no countable dispersion set. They are locally connected if and only if `X` is. Over the
Cantor set, connected sets lie in copies of `X`, and these are discrete if the ideal contains the
levels.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

namespace Sheet

open IdealRefinement LayeredFactor

variable {X : Type*} [TopologicalSpace X] {b : Bool}

/-- The unit square. -/
local notation "𝕊" => unitInterval × unitInterval

/-! ### The unit square -/

/-- A square sheet over `X` is connected if and only if `X` is. -/
theorem connectedSpace_iff [Nonempty X] :
    PreconnectedSpace (Sheet X 𝕊 b) ↔ PreconnectedSpace X := by
  have h := codense (X := X) (P := 𝕊) (b := b) |>.connectedSpace_iff
  have h1 : PreconnectedSpace (Sheet X 𝕊 b) ↔ PreconnectedSpace (X × 𝕊) :=
    ⟨fun _ ↦ (h.1 ⟨toBase.nonempty⟩).toPreconnectedSpace, fun _ ↦
      (h.2 ⟨inferInstance⟩).toPreconnectedSpace⟩
  rw [h1, preconnectedSpace_prod_iff]
  exact and_iff_left inferInstance

/-- A square sheet is not strongly connected. -/
theorem not_stronglyConnectedSpace_square [Nonempty X] : ¬StronglyConnectedSpace (Sheet X 𝕊 b) :=
  not_stronglyConnectedSpace fun h ↦ by
    have := h.apply_eq_apply ⟨fun p : 𝕊 ↦ (p.1 : ℝ), by fun_prop⟩ (0, 0) (1, 0)
    simp at this

/-- A square sheet is not extremally disconnected. -/
theorem not_extremallyDisconnected_square [Nonempty X] :
    ¬ExtremallyDisconnected (Sheet X 𝕊 b) :=
  not_extremallyDisconnected fun _ ↦ by
    have := extremallyDisconnected_of_prod_right (X := unitInterval) (Y := unitInterval)
    have h := ExtremallyDisconnected.open_closure _ (isOpen_Iio (a := (⟨1 / 2, by norm_num,
      by norm_num⟩ : unitInterval)))
    have h1 := (isClopen_iff.1 ⟨isClosed_closure, h⟩)
    rcases h1 with h1 | h1
    · have : (0 : unitInterval) ∈
          closure (Iio (⟨1 / 2, by norm_num, by norm_num⟩ : unitInterval)) :=
        subset_closure (show (0 : ℝ) < 1 / 2 by norm_num)
      exact (h1 ▸ this : (0 : unitInterval) ∈ (∅ : Set unitInterval))
    · have : (1 : unitInterval) ∈ Iic (⟨1 / 2, by norm_num, by norm_num⟩ : unitInterval) :=
        closure_minimal Iio_subset_Iic_self isClosed_Iic (h1 ▸ mem_univ _)
      have : (1 : ℝ) ≤ 1 / 2 := this
      norm_num at this

/-- A square sheet has no countable dispersion set. -/
theorem not_hasCountableDispersionSet_square [Nonempty X] :
    ¬HasCountableDispersionSet (Sheet X 𝕊 b) := by
  rintro ⟨C, hC, hd⟩
  let x := Classical.arbitrary X
  obtain ⟨s, hs⟩ : ∃ s : unitInterval, ∀ t : unitInterval, toBase.symm (x, s, t) ∉ C := by
    by_contra! h
    choose t ht using h
    refine uncountable_level (P := unitInterval) univ isOpen_univ univ_nonempty 0
      ((hC.image fun z ↦ (toBase z).2.1).mono fun s _ ↦ ?_)
    exact ⟨_, ht s, rfl⟩
  let f : unitInterval → X × 𝕊 := fun t ↦ (x, s, t)
  have hf : Continuous f := by fun_prop
  have hA : IsPreconnected (range f) := isPreconnected_range hf
  have := isPreconnected (J := ideal X 𝕊 b) hA (codenseOn_traceIdeal fun U hU hne n _ hc ↦ by
    obtain ⟨_, hp, t, rfl⟩ := hne
    refine uncountable_level (f ⁻¹' U) (hU.preimage hf) ⟨t, hp⟩ (max n (level s))
      ((hc.image fun z ↦ z.2.2).mono fun r hr ↦ ?_)
    have hl : max n (level s) ≤ level r := (show level r = _ from hr.2).ge
    exact ⟨f r, ⟨f r, ⟨⟨hr.1, r, rfl⟩, (le_max_left _ _).trans (hl.trans
      (le_max_right (level s) (level r)))⟩, rfl⟩, rfl⟩)
  have h0 := hd _ (fun z hz ↦ by obtain ⟨t, ht⟩ := hz; exact fun h ↦ hs t (by
    rwa [show toBase.symm (x, s, t) = z from congrArg toBase.symm ht])) this
    (show toBase.symm (f 0) ∈ _ from ⟨0, rfl⟩) (show toBase.symm (f 1) ∈ _ from ⟨1, rfl⟩)
  have h1 := congrArg (fun z ↦ (toBase z).2.2) h0
  exact zero_ne_one h1

/-- An open rectangle in the square stays connected without a member of the ideal. -/
theorem isPreconnected_rectangle {V W : Set unitInterval} (hV : IsOpen V) (hW : IsOpen W)
    (hVc : IsPreconnected V) (hWc : IsPreconnected W) {E : Set 𝕊} {n : ℕ}
    (hE : (E ∩ {p | n ≤ level p}).Countable) : IsPreconnected (V ×ˢ W \ E) := by
  let A : Set unitInterval := {s ∈ V | n ≤ level s ∧ ∀ t, (s, t) ∉ E}
  let B : Set unitInterval := {t ∈ W | n ≤ level t ∧ ∀ s, (s, t) ∉ E}
  have hA : ∀ O ⊆ V, IsOpen O → O.Nonempty → (O ∩ A).Nonempty := fun O hO hOo hne ↦ by
    by_contra h
    refine uncountable_level O hOo hne n ((hE.image Prod.fst).mono fun s hs ↦ ?_)
    by_contra hsE
    refine h ⟨s, hs.1, hO hs.1, (show level s = n from hs.2).ge, fun t ht ↦ hsE ⟨(s, t), ⟨ht, ?_⟩,
      rfl⟩⟩
    exact (show level s = n from hs.2).ge.trans (le_max_left _ _)
  have hB : ∀ O ⊆ W, IsOpen O → O.Nonempty → (O ∩ B).Nonempty := fun O hO hOo hne ↦ by
    by_contra h
    refine uncountable_level O hOo hne n ((hE.image Prod.snd).mono fun s hs ↦ ?_)
    by_contra hsE
    refine h ⟨s, hs.1, hO hs.1, (show level s = n from hs.2).ge, fun t ht ↦ hsE ⟨(t, s), ⟨ht, ?_⟩,
      rfl⟩⟩
    exact (show level s = n from hs.2).ge.trans (le_max_right _ _)
  rcases (V ×ˢ W).eq_empty_or_nonempty with he | ⟨⟨v, w⟩, hv, hw⟩
  · simp [he, isPreconnected_empty]
  obtain ⟨a, ha, haA⟩ := hA V subset_rfl hV ⟨v, hv⟩
  obtain ⟨d, hd, hdB⟩ := hB W subset_rfl hW ⟨w, hw⟩
  have hvert : ∀ s ∈ A, IsPreconnected ({s} ×ˢ W) := fun s _ ↦ isPreconnected_singleton.prod hWc
  have hhor : ∀ t ∈ B, IsPreconnected (V ×ˢ {t}) := fun t _ ↦ hVc.prod isPreconnected_singleton
  let G : Set 𝕊 := A ×ˢ W ∪ V ×ˢ B
  have hG : IsPreconnected G := by
    refine isPreconnected_of_forall (a, d) fun ⟨s, t⟩ hst ↦ ?_
    rcases hst with ⟨hs, ht⟩ | ⟨hs, ht⟩
    · refine ⟨{s} ×ˢ W ∪ V ×ˢ {d}, union_subset (fun z hz ↦ .inl ⟨hz.1 ▸ hs, hz.2⟩)
        (fun z hz ↦ .inr ⟨hz.1, hz.2 ▸ hdB⟩), .inr ⟨ha, rfl⟩, .inl ⟨rfl, ht⟩,
        (hvert s hs).union (s, d) ⟨rfl, hd⟩ ⟨hs.1, rfl⟩ (hhor d hdB)⟩
    · refine ⟨V ×ˢ {t} ∪ {a} ×ˢ W, union_subset (fun z hz ↦ .inr ⟨hz.1, hz.2 ▸ ht⟩)
        (fun z hz ↦ .inl ⟨hz.1 ▸ haA, hz.2⟩), .inr ⟨rfl, hd⟩, .inl ⟨hs, rfl⟩,
        (hhor t ht).union (a, t) ⟨ha, rfl⟩ ⟨rfl, ht.1⟩ (hvert a haA)⟩
  refine hG.subset_closure ?_ ?_
  · rintro ⟨s, t⟩ (⟨hs, ht⟩ | ⟨hs, ht⟩)
    · exact ⟨⟨hs.1, ht⟩, hs.2.2 t⟩
    · exact ⟨⟨hs, ht.1⟩, ht.2.2 s⟩
  · rintro ⟨s, t⟩ ⟨⟨hs, ht⟩, -⟩
    refine mem_closure_iff.2 fun O hO hst ↦ ?_
    obtain ⟨O1, O2, h1, h2, hs1, ht2, hO12⟩ := isOpen_prod_iff.1 hO s t hst
    obtain ⟨s', hs', hsA⟩ := hA (O1 ∩ V) inter_subset_right (h1.inter hV) ⟨s, hs1, hs⟩
    exact ⟨(s', t), hO12 ⟨hs'.1, ht2⟩, .inl ⟨hsA, ht⟩⟩

/-- A box over a connected open set stays connected without a member of the ideal. -/
theorem isPreconnected_box {U : Set X} (hU : IsPreconnected U) {V W : Set unitInterval}
    (hV : IsOpen V) (hW : IsOpen W) (hVc : IsPreconnected V) (hWc : IsPreconnected W)
    (hUo : IsOpen U) {E : Set (X × 𝕊)} (hE : E ∈ ideal X 𝕊 b) :
    IsPreconnected (toBase (J := ideal X 𝕊 b) ⁻¹' (U ×ˢ (V ×ˢ W) \ E)) := by
  have ho := isOpen_diff (hUo.prod (hV.prod hW)) hE
  rcases (V ×ˢ W).eq_empty_or_nonempty with he | hne
  · simp [he, isPreconnected_empty]
  -- every fibre is connected in the refinement
  have hfib : ∀ x ∈ U, IsPreconnected
      (toBase (J := ideal X 𝕊 b) ⁻¹' ({x} ×ˢ (V ×ˢ W) \ E)) := by
    intro x _
    obtain ⟨n, -, hEn⟩ := id hE
    have h1 : IsPreconnected (V ×ˢ W \ Prod.mk x ⁻¹' E) := by
      refine isPreconnected_rectangle hV hW hVc hWc (n := n) ((hEn.image Prod.snd).mono ?_)
      exact fun p hp ↦ ⟨(x, p), ⟨(x, p), hp, rfl⟩, rfl⟩
    have h2 : {x} ×ˢ (V ×ˢ W) \ E = Prod.mk x '' (V ×ˢ W \ Prod.mk x ⁻¹' E) := by
      ext ⟨y, p⟩
      simp only [Set.mem_sdiff, mem_prod, mem_singleton_iff, mem_image, mem_preimage, Prod.mk.injEq]
      constructor
      · rintro ⟨⟨rfl, hp⟩, hpE⟩
        exact ⟨p, ⟨hp, hpE⟩, rfl, rfl⟩
      · rintro ⟨q, ⟨hq, hqE⟩, rfl, rfl⟩
        exact ⟨⟨rfl, hq⟩, hqE⟩
    rw [h2]
    refine isPreconnected (h1.image _ (by fun_prop)) ?_
    rintro F hF O hO ⟨_, hp, p, ⟨hpVW, -⟩, rfl⟩
    obtain ⟨q, hq, hqE⟩ := slice_nonempty (union_mem hE hF) x
      ((hO.preimage (Continuous.prodMk_right x)).inter (hV.prod hW)) ⟨p, hp, hpVW⟩
    exact ⟨(x, q), ⟨hq.1, q, ⟨hq.2, fun h ↦ hqE (.inl h)⟩, rfl⟩, fun h ↦ hqE (.inr h)⟩
  -- a relatively clopen set is saturated, so its image is relatively clopen
  rw [isPreconnected_iff_subset_of_disjoint]
  intro O1 O2 h1 h2 hcov hdisj
  have hsat : ∀ x ∈ U, (toBase (J := ideal X 𝕊 b) ⁻¹' ({x} ×ˢ (V ×ˢ W) \ E)) ⊆ O1 ∨
      (toBase (J := ideal X 𝕊 b) ⁻¹' ({x} ×ˢ (V ×ˢ W) \ E)) ⊆ O2 := fun x hx ↦ by
    have hs : (toBase (J := ideal X 𝕊 b) ⁻¹' ({x} ×ˢ (V ×ˢ W) \ E)) ⊆
        toBase ⁻¹' (U ×ˢ (V ×ˢ W) \ E) := fun z hz ↦ ⟨⟨hz.1.1 ▸ hx, hz.1.2⟩, hz.2⟩
    refine isPreconnected_iff_subset_of_disjoint.1 (hfib x hx) O1 O2 h1 h2 (hs.trans hcov) ?_
    exact subset_empty_iff.1 ((inter_subset_inter_left _ hs).trans hdisj.le)
  let S := toBase (J := ideal X 𝕊 b) ⁻¹' (U ×ˢ (V ×ˢ W) \ E)
  have hne' : ∀ x ∈ U, ∃ z ∈ S, fst z = x := fun x hx ↦ by
    obtain ⟨p, hp, hpE⟩ := slice_nonempty hE x (hV.prod hW) hne
    exact ⟨toBase.symm (x, p), ⟨⟨hx, hp⟩, hpE⟩, rfl⟩
  have hd : U ∩ (fst '' (S ∩ O1) ∩ fst '' (S ∩ O2)) = ∅ := by
    refine eq_empty_of_forall_notMem ?_
    rintro x ⟨hx, ⟨y, ⟨hyS, hy⟩, hyx⟩, ⟨z, ⟨hzS, hz⟩, hzx⟩⟩
    rcases hsat x hx with h | h
    · exact eq_empty_iff_forall_notMem.1 hdisj z ⟨hzS, h ⟨⟨hzx, hzS.1.2⟩, hzS.2⟩, hz⟩
    · exact eq_empty_iff_forall_notMem.1 hdisj y ⟨hyS, hy, h ⟨⟨hyx, hyS.1.2⟩, hyS.2⟩⟩
  have := isPreconnected_iff_subset_of_disjoint.1 hU _ _ (isOpenMap_fst _ (ho.inter h1))
    (isOpenMap_fst _ (ho.inter h2)) (fun x hx ↦ by
      obtain ⟨z, hz, rfl⟩ := hne' x hx
      exact (hcov hz).imp (fun h ↦ ⟨z, ⟨hz, h⟩, rfl⟩) fun h ↦ ⟨z, ⟨hz, h⟩, rfl⟩) hd
  refine this.imp (fun h z hz ↦ (hcov hz).resolve_right fun h' ↦ ?_)
    fun h z hz ↦ (hcov hz).resolve_left fun h' ↦ ?_
  · exact eq_empty_iff_forall_notMem.1 hd (fst z) ⟨hz.1.1, h hz.1.1, ⟨z, ⟨hz, h'⟩, rfl⟩⟩
  · exact eq_empty_iff_forall_notMem.1 hd (fst z) ⟨hz.1.1, ⟨z, ⟨hz, h'⟩, rfl⟩, h hz.1.1⟩

/-- A square sheet over a locally connected space is locally connected. -/
theorem locallyConnectedSpace [LocallyConnectedSpace X] :
    LocallyConnectedSpace (Sheet X 𝕊 b) := by
  let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.2 fun z N hN ↦ ?_
  obtain ⟨O, hO, hzO, E, hE, hzE, h⟩ := IdealRefinement.mem_nhds_iff.1 hN
  obtain ⟨U, V', hU, hV', hzU, hzV', hUV⟩ := isOpen_prod_iff.1 hO _ _ hzO
  obtain ⟨V, W, hV, hW, hzV, hzW, hVW⟩ := isOpen_prod_iff.1 hV' _ _ hzV'
  let a := toBase z
  refine ⟨toBase ⁻¹' (connectedComponentIn U a.1 ×ˢ
    (connectedComponentIn V a.2.1 ×ˢ connectedComponentIn W a.2.2) \ E), ?_, ?_, ?_, ?_, ?_⟩
  · refine fun y hy ↦ h ⟨hUV ⟨connectedComponentIn_subset _ _ hy.1.1,
      hVW ⟨connectedComponentIn_subset _ _ hy.1.2.1, connectedComponentIn_subset _ _ hy.1.2.2⟩⟩,
      hy.2⟩
  · exact isOpen_diff (hU.connectedComponentIn.prod
      (hV.connectedComponentIn.prod hW.connectedComponentIn)) hE
  · exact ⟨⟨mem_connectedComponentIn hzU, mem_connectedComponentIn hzV,
      mem_connectedComponentIn hzW⟩, hzE⟩
  · exact ⟨z, ⟨mem_connectedComponentIn hzU, mem_connectedComponentIn hzV,
      mem_connectedComponentIn hzW⟩, hzE⟩
  · exact isPreconnected_box isPreconnected_connectedComponentIn hV.connectedComponentIn
      hW.connectedComponentIn isPreconnected_connectedComponentIn
      isPreconnected_connectedComponentIn hU.connectedComponentIn hE

/-- A square sheet over `X` is locally connected if and only if `X` is. -/
theorem locallyConnectedSpace_iff :
    LocallyConnectedSpace (Sheet X 𝕊 b) ↔ LocallyConnectedSpace X :=
  ⟨fun _ ↦ locallyConnectedSpace_of (P := 𝕊) (b := b), fun _ ↦ locallyConnectedSpace⟩

/-! ### Totally disconnected factors -/

section

variable {P : Type*} [TopologicalSpace P] [LayeredFactor P]

/-- Connected subsets of a sheet over totally disconnected `P` lie in one slice. -/
theorem snd_eq_of_isPreconnected [TotallyDisconnectedSpace P] {T : Set (Sheet X P b)}
    (hT : IsPreconnected T) {y z : Sheet X P b} (hy : y ∈ T) (hz : z ∈ T) :
    (toBase y).2 = (toBase z).2 :=
  (hT.image _ ((continuous_snd.comp continuous_toBase).continuousOn)).subsingleton
    (mem_image_of_mem _ hy) (mem_image_of_mem _ hz)

/-- A Cantor sheet is not connected. -/
theorem not_preconnectedSpace [TotallyDisconnectedSpace P] [Nonempty P] [Nonempty X] :
    ¬PreconnectedSpace (Sheet X P b) := by
  intro h
  refine uncountable_level (P := P) univ isOpen_univ univ_nonempty 0
    ((countable_singleton (Classical.arbitrary P)).mono fun p _ ↦ ?_)
  exact snd_eq_of_isPreconnected isPreconnected_univ (mem_univ (toBase.symm
    (Classical.arbitrary X, p) : Sheet X P b)) (mem_univ (toBase.symm (Classical.arbitrary X, _)))

/-- A Cantor sheet is not locally connected. -/
theorem not_locallyConnectedSpace [TotallyDisconnectedSpace P] [Nonempty P] [Nonempty X] :
    ¬LocallyConnectedSpace (Sheet X P b) := by
  intro h
  let z : Sheet X P b := toBase.symm (Classical.arbitrary X, Classical.arbitrary P)
  obtain ⟨V, -, hV, hzV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 h z univ
    univ_mem
  obtain ⟨U, hU, hzU, E, hE, hs⟩ := isOpen_iff.1 hV z hzV
  obtain ⟨p, hp, hpE⟩ := slice_nonempty (union_mem hE (mem_of_countable
    (countable_singleton (toBase z)))) (Classical.arbitrary X)
    (hU.preimage (Continuous.prodMk_right _)) ⟨_, hzU⟩
  refine hpE (.inr (Prod.ext rfl ?_))
  exact snd_eq_of_isPreconnected hVc.isPreconnected (hs ⟨hp, fun h ↦ hpE (.inl h)⟩ :
    toBase.symm (Classical.arbitrary X, p) ∈ V) hzV

/-- A Cantor sheet over a totally disconnected space is totally disconnected. -/
theorem totallyDisconnectedSpace [TotallyDisconnectedSpace P] [TotallyDisconnectedSpace X] :
    TotallyDisconnectedSpace (Sheet X P b) := by
  refine ⟨fun T _ hT y hy z hz ↦ toBase.injective (Prod.ext ?_
    (snd_eq_of_isPreconnected hT hy hz))⟩
  exact (hT.image _ (continuous_fst.continuousOn)).subsingleton (mem_image_of_mem _ hy)
    (mem_image_of_mem _ hz)

/-- If the ideal contains the levels, then the copies of `X` are discrete. -/
theorem totallyDisconnectedSpace_true [TotallyDisconnectedSpace P] :
    TotallyDisconnectedSpace (Sheet X P true) := by
  refine ⟨fun T _ hT y hy z hz ↦ by_contra fun hyz ↦ ?_⟩
  have hm : ∀ S ⊆ toBase '' T, S ∈ ideal X P true := fun S hS ↦
    mem_mono (lt_mem_traceIdeal (level (toBase y).2 + 1)) fun w hw ↦ by
      obtain ⟨w, hwT, rfl⟩ := hS hw
      exact (snd_eq_of_isPreconnected hT hwT hy ▸ Nat.lt_succ_self _ :
        level (toBase w).2 < level (toBase y).2 + 1)
  have h1 : IsClosed ({y} : Set (Sheet X P true)) := by
    have := isClosed_of_mem (hm {toBase y} (singleton_subset_iff.2 ⟨y, hy, rfl⟩))
    rwa [← image_singleton, toBase.injective.preimage_image] at this
  have h2 : IsClosed (T \ {y}) := by
    have := isClosed_of_mem (hm (toBase '' (T \ {y})) (image_mono sdiff_subset))
    rwa [toBase.injective.preimage_image] at this
  obtain ⟨w, -, hw1, hw2⟩ := isPreconnected_closed_iff.1 hT _ _ h1 h2
    (fun w hw ↦ or_iff_not_imp_left.2 fun h ↦ ⟨hw, h⟩) ⟨y, hy, rfl⟩ ⟨z, hz, hz, Ne.symm hyz⟩
  exact hw2.2 hw1

/-- A connected set in a completely regular space meets every open set in an uncountable or an
empty set, unless it has at most one point. -/
theorem not_countable_of_isPreconnected {K : Type*} [TopologicalSpace K] [T35Space K]
    [PreconnectedSpace K] [Nontrivial K] {U : Set K} (hU : IsOpen U) (hne : U.Nonempty) :
    ¬U.Countable := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨f, hf, hfx, hfy⟩ := CompletelyRegularSpace.completely_regular x ({y} ∪ Uᶜ)
    (isClosed_singleton.union hU.isClosed_compl) (by simp [hy.symm, hx])
  intro hc
  have h1 : Ioo (0 : unitInterval) 1 ⊆ f '' U := fun t ht ↦ by
    have h0 : f y = 1 := hfy (.inl rfl)
    obtain ⟨z, rfl⟩ := mem_range_of_exists_le_of_exists_ge hf ⟨x, hfx ▸ ht.1.le⟩ ⟨y, h0 ▸ ht.2.le⟩
    exact ⟨z, by_contra fun hz ↦ ht.2.ne (hfy (.inr hz)), rfl⟩
  exact uncountable_level (Ioo (0 : unitInterval) 1) isOpen_Ioo
    (nonempty_Ioo.2 zero_lt_one) 0 (((hc.image f).mono h1).mono inter_subset_left)

/-- A completely regular connected set in `X` excludes countable dispersion sets. -/
theorem not_hasCountableDispersionSet_of {K : Type*} [TopologicalSpace K] [T35Space K]
    [PreconnectedSpace K] [Nontrivial K] [Nonempty P] {f : K → X} (hf : Continuous f)
    (hi : Function.Injective f) : ¬HasCountableDispersionSet (Sheet X P false) := by
  rintro ⟨C, hC, hd⟩
  obtain ⟨p, hp⟩ : ∃ p : P, ∀ x, toBase.symm (x, p) ∉ C := by
    by_contra! h
    choose t ht using h
    refine uncountable_level (P := P) univ isOpen_univ univ_nonempty 0
      ((hC.image fun z ↦ (toBase z).2).mono fun s _ ↦ ?_)
    exact ⟨_, ht s, rfl⟩
  have hg : Continuous fun k ↦ (f k, p) := by fun_prop
  have := isPreconnected (J := ideal X P false) (isPreconnected_range hg)
    (codenseOn_traceIdeal fun U hU hne n hn hc ↦ by
      obtain rfl := hn rfl
      obtain ⟨_, hk, k, rfl⟩ := hne
      refine not_countable_of_isPreconnected (hU.preimage hg) ⟨k, hk⟩
        (countable_of_injective_of_countable_image (f := fun k ↦ (f k, p))
          (fun a _ b _ h ↦ hi (congrArg Prod.fst h)) (hc.mono ?_))
      rintro _ ⟨k, hk, rfl⟩
      exact ⟨_, ⟨⟨hk, k, rfl⟩, Nat.zero_le _⟩, rfl⟩)
  obtain ⟨a, c, hac⟩ := exists_pair_ne K
  refine hac (hi ?_)
  have h0 := hd _ (fun z hz ↦ by obtain ⟨t, ht⟩ := hz; exact fun h ↦ hp (f t) (by
    rwa [show toBase.symm (f t, p) = z from congrArg toBase.symm ht])) this
    (show toBase.symm (f a, p) ∈ _ from ⟨a, rfl⟩) (show toBase.symm (f c, p) ∈ _ from ⟨c, rfl⟩)
  exact congrArg (fun z ↦ (toBase z).1) h0

/-- The case of a completely regular space `X`. -/
theorem not_hasCountableDispersionSet_of_completelyRegular [T35Space X] [Nonempty P]
    (h : ¬TotallyDisconnectedSpace X) : ¬HasCountableDispersionSet (Sheet X P false) := by
  have : ∃ T : Set X, IsPreconnected T ∧ T.Nontrivial := by
    by_contra! h'
    exact h ⟨fun T _ hT ↦ h' T hT⟩
  obtain ⟨T, hT, hn⟩ := this
  have := Subtype.preconnectedSpace hT
  have := hn.coe_sort
  exact not_hasCountableDispersionSet_of (K := T) continuous_subtypeVal Subtype.val_injective

/-- The case of a space `X` with a nonconstant path. -/
theorem not_hasCountableDispersionSet_of_path [T2Space X] [Nonempty P]
    (h : ¬TotallyPathDisconnectedSpace X) : ¬HasCountableDispersionSet (Sheet X P false) := by
  have : ∃ x y : X, Joined x y ∧ x ≠ y := by
    by_contra! h'
    exact h ⟨h'⟩
  obtain ⟨x, y, ⟨γ⟩, hxy⟩ := this
  have := isCompact_iff_compactSpace.1 (isCompact_range γ.continuous)
  have := Subtype.preconnectedSpace (isPreconnected_range γ.continuous)
  have : Nontrivial (range γ) := ⟨⟨x, 0, γ.source⟩, ⟨y, 1, γ.target⟩, fun e ↦
    hxy (congrArg Subtype.val e)⟩
  exact not_hasCountableDispersionSet_of (K := range γ) continuous_subtypeVal
    Subtype.val_injective

end

end Sheet

end TopologyByExample
