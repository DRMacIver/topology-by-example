/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ConnectedEfimov.Glue
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins

/-!
# The glued resolution

The quotient of the restricted resolution by the gluing relation is a compact Hausdorff space.
Since the relation is closed, the quotient map is closed, so the quotient is completely normal.
Every class has at most two points, so the quotient has no nontrivial convergent sequence. The
class of the top point is a single point, which keeps the tightness uncountable. The fibres are
connected and consecutive fibres are glued, so the quotient is connected, and the successor
fibres minus their two anchors are uncountably many disjoint open sets.

This file was written by Claude Opus (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Function TopologicalSpace OnePoint Order

namespace TopologyByExample.ConnectedEfimov

open EfimovResolution

noncomputable section

/-! ### Quotients of compact Hausdorff spaces by closed relations -/

section General

variable {Z : Type*} [TopologicalSpace Z] [CompactSpace Z] [T2Space Z] (s : Setoid Z)

/-- The quotient map by a closed equivalence relation on a compact Hausdorff space is closed. -/
public theorem isClosedMap_quotient_mk (hs : IsClosed {x : Z × Z | s x.1 x.2}) :
    IsClosedMap (Quotient.mk s) := by
  intro C hC
  rw [← isQuotientMap_quotient_mk'.isClosed_preimage]
  have heq : (Quotient.mk' : Z → Quotient s) ⁻¹' (Quotient.mk s '' C) =
      Prod.snd '' ({x : Z × Z | s x.1 x.2} ∩ Prod.fst ⁻¹' C) := by
    ext y
    constructor
    · rintro ⟨x, hx, hxy⟩
      exact ⟨(x, y), ⟨Quotient.exact hxy, hx⟩, rfl⟩
    · rintro ⟨⟨x, y⟩, ⟨hxy, hx⟩, rfl⟩
      exact ⟨x, hx, Quotient.sound hxy⟩
  rw [heq]
  exact ((hs.inter (hC.preimage continuous_fst)).isCompact.image continuous_snd).isClosed

/-- The quotient by a closed equivalence relation on a compact Hausdorff space is Hausdorff. -/
public theorem t2Space_quotient (hs : IsClosed {x : Z × Z | s x.1 x.2}) :
    T2Space (Quotient s) := by
  have hcm := isClosedMap_quotient_mk s hs
  have hpt (x : Z) : IsClosed (Quotient.mk s ⁻¹' {Quotient.mk s x}) := by
    have := hcm {x} isClosed_singleton
    rw [image_singleton] at this
    exact this.preimage continuous_quotient_mk'
  refine ⟨fun a b hab ↦ ?_⟩
  induction a using Quotient.inductionOn with | h x => ?_
  induction b using Quotient.inductionOn with | h y => ?_
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := normal_separation (hpt x) (hpt y)
    (disjoint_left.2 fun z hz hz' ↦ hab ((mem_singleton_iff.1 hz).symm.trans hz'))
  refine ⟨(Quotient.mk s '' Uᶜ)ᶜ, (Quotient.mk s '' Vᶜ)ᶜ, (hcm _ hU.isClosed_compl).isOpen_compl,
    (hcm _ hV.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
  · rintro ⟨z, hz, hzx⟩
    exact hz (hxU hzx)
  · rintro ⟨z, hz, hzy⟩
    exact hz (hyV hzy)
  · rw [disjoint_left]
    intro w hw hw'
    induction w using Quotient.inductionOn with | h z => ?_
    exact disjoint_left.1 hUV (by_contra fun h ↦ hw ⟨z, h, rfl⟩)
      (by_contra fun h ↦ hw' ⟨z, h, rfl⟩)

end General

/-! ### Hypotheses on the label space -/

/-- The hypotheses used to glue the restricted resolution into a connected space. -/
public structure GlueData (G : Scheme) {X : Type} [TopologicalSpace X] (f : ℕ ↪ X) (F : Set X)
    (l r : X) : Prop where
  iso : ∀ n, IsOpen ({f n} : Set X)
  cov : ∀ x, x ∈ F ∨ ∃ n, x = f n
  out : ∀ n, f n ∉ F
  den : ∀ x ∈ F, ∀ U ∈ 𝓝 x, ∀ k : ℕ, ∃ n ≥ k, f n ∈ U
  slow : ∀ {ι : Type} {L : Filter ι} {m : ι → ℕ} {x : X}, Tendsto m L atTop →
    Tendsto (fun i ↦ f (m i)) L (𝓝 x) → Tendsto (fun i ↦ f (m i + 1)) L (𝓝 x)
  adj : Adjacent G
  conn : IsPreconnected F
  hl : l ∈ F
  hr : r ∈ F
  lr : l ≠ r
  third : ∃ x ∈ F, x ≠ l ∧ x ≠ r

variable {G : Scheme} {X : Type} [TopologicalSpace X] {f : ℕ ↪ X} {F : Set X} {l r : X}

/-- The glued resolution. -/
public abbrev Glue (D : GlueData G f F l r) : Type := Quotient (glueSetoid G f F l r D.lr)

/-- The quotient map. -/
public abbrev glue (D : GlueData G f F l r) : R G f F → Glue D := Quotient.mk _

variable (D : GlueData G f F l r)

public theorem continuous_glue : Continuous (glue D) := continuous_quotient_mk'

public theorem surjective_glue : Surjective (glue D) := Quotient.mk_surjective

public theorem glue_eq_iff {p q : R G f F} : glue D p = glue D q ↔ Glued G f F l r p q :=
  Quotient.eq

variable [CompactSpace X] [T2Space X]

include D in
public theorem compactSpace_R : CompactSpace (R G f F) :=
  isCompact_iff_compactSpace.mp (isClosed_RSet G f F D.iso D.cov D.out).isCompact

omit [CompactSpace X] in
public theorem isClosed_glueSetoid :
    IsClosed {x : R G f F × R G f F | glueSetoid G f F l r D.lr x.1 x.2} :=
  isClosed_glued G f F l r D.adj D.slow

public theorem isClosedMap_glue : IsClosedMap (glue D) :=
  have := compactSpace_R (G := G) (f := f) (F := F) D
  isClosedMap_quotient_mk _ (isClosed_glueSetoid D)

public instance t2Space_glue : T2Space (Glue D) :=
  have := compactSpace_R (G := G) (f := f) (F := F) D
  t2Space_quotient _ (isClosed_glueSetoid D)

public instance compactSpace_glue : CompactSpace (Glue D) :=
  have := compactSpace_R (G := G) (f := f) (F := F) D
  inferInstance

public theorem completelyNormal_glue [CompletelyNormalSpace X] :
    CompletelyNormalSpace (Glue D) :=
  have := completelyNormal_R G f F D.den
  CompactHausdorff.completelyNormal_of_isClosedMap_surjective (continuous_glue D)
    (isClosedMap_glue D) (surjective_glue D)

omit [TopologicalSpace X] [CompactSpace X] [T2Space X] in
/-- Every class has finitely many points. -/
public theorem finite_glued (p : R G f F) : {q | Glued G f F l r p q}.Finite := by
  have h1 : {q | Step G f F l r p q}.Subsingleton := fun _ hq _ hq' ↦ Step.right_unique hq hq'
  have h2 : {q | Step G f F l r q p}.Subsingleton := fun _ hq _ hq' ↦ Step.left_unique hq hq'
  refine ((finite_singleton p).union (h1.finite.union h2.finite)).subset ?_
  rintro q (rfl | hq | hq)
  · exact Or.inl rfl
  · exact Or.inr (Or.inl hq)
  · exact Or.inr (Or.inr hq)

/-- The glued resolution has no nontrivial convergent sequence. -/
public theorem sequentiallyDiscrete_glue [SequentiallyDiscreteSpace (R G f F)] :
    SequentiallyDiscreteSpace (Glue D) where
  eventually_eq_of_tendsto u y hu := by
    classical
    have := compactSpace_R (G := G) (f := f) (F := F) D
    by_contra hne
    rw [not_eventually] at hne
    let P := {k | ¬ u k = y}
    have : (atTop ⊓ 𝓟 P).NeBot := frequently_iff_neBot.1 hne
    let w : ℕ → R G f F := fun k ↦ (u k).out
    have hw : ∀ k, glue D (w k) = u k := fun k ↦ Quotient.out_eq (u k)
    have hlim {Q : Set ℕ} {x : R G f F} (hx : MapClusterPt x (atTop ⊓ 𝓟 Q) w) :
        glue D x = y := by
      have h1 := hx.continuousAt_comp (continuous_glue D).continuousAt
      have h2 : Tendsto (glue D ∘ w) (atTop ⊓ 𝓟 Q) (𝓝 y) := by
        refine (hu.congr fun k ↦ (hw k).symm).mono_left inf_le_left
      exact eq_of_nhds_neBot (ClusterPt.mono h1 h2).neBot
    obtain ⟨z, hz⟩ := exists_clusterPt_of_compactSpace (map w (atTop ⊓ 𝓟 P))
    have hK : IsClosed ({q | Glued G f F l r z q} \ {z}) :=
      (finite_glued z).sdiff.isClosed
    obtain ⟨t, ht, htc, htK⟩ :=
      exists_mem_nhds_isClosed_subset (hK.isOpen_compl.mem_nhds fun h ↦ h.2 rfl)
    have hfreq : ∃ᶠ k in atTop, k ∈ P ∧ w k ∈ t :=
      frequently_inf_principal.1 (mapClusterPt_iff_frequently.1 hz t ht)
    let P' := {k | k ∈ P ∧ w k ∈ t}
    have hP' : P'.Infinite := Nat.frequently_atTop_iff_infinite.1 hfreq
    have hconv : Tendsto w (atTop ⊓ 𝓟 P') (𝓝 z) := tendsto_nhds_of_unique_mapClusterPt
      fun x hx ↦ by
        have hxt : x ∈ t := by
          have hmem : t ∈ map w (atTop ⊓ 𝓟 P') :=
            mem_map.2 (mem_inf_of_right (mem_principal.2 fun _ hk ↦ hk.2))
          exact htc.closure_eq ▸ mem_closure_iff_clusterPt.2
            (ClusterPt.mono hx (le_principal_iff.2 hmem))
        have hxy := hlim hx
        by_contra hxz
        refine htK hxt ⟨?_, hxz⟩
        have : glue D z = glue D x := (hlim (Q := P) hz).trans hxy.symm
        exact (glue_eq_iff D).1 this
    have hφ := Nat.nth_strictMono hP'
    have hφmem : ∀ j, Nat.nth (· ∈ P') j ∈ P' := Nat.nth_mem_of_infinite hP'
    have hconv' : Tendsto (w ∘ Nat.nth (· ∈ P')) atTop (𝓝 z) :=
      hconv.comp (tendsto_inf.2 ⟨hφ.tendsto_atTop,
        tendsto_principal.2 (Eventually.of_forall hφmem)⟩)
    obtain ⟨j, hj⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hconv').exists
    apply (hφmem j).1
    rw [← hw, comp_apply.symm.trans hj, hlim hz]

omit [TopologicalSpace X] [CompactSpace X] [T2Space X] in
/-- The restricted resolution has a point at infinity. -/
public theorem exists_top : ∃ t : R G f F, height G f t.val = ∞ := by
  obtain ⟨p, hp⟩ := height_surj G f ∞
  exact ⟨⟨p, fun b hb ↦ (OnePoint.coe_ne_infty b (hb.symm.trans hp)).elim⟩, hp⟩

/-- The glued resolution has uncountable tightness at the class of the point at infinity. -/
public theorem not_countablyTight_glue : ¬ CountablyTightSpace (Glue D) := by
  intro hct
  have := compactSpace_R (G := G) (f := f) (F := F) D
  obtain ⟨t, ht⟩ := exists_top (G := G) (f := f) (F := F)
  have htop : ∀ q, Glued G f F l r t q → q = t := by
    rintro q (rfl | ⟨a, ha, -⟩ | ⟨a, -, ha, -⟩)
    · rfl
    · exact absurd (ha.symm.trans ht) (OnePoint.coe_ne_infty a)
    · exact absurd (ha.symm.trans ht) (OnePoint.coe_ne_infty _)
  let A : Set (R G f F) := {p | height G f p.val ≠ ∞}
  have hgtc : Continuous fun p : R G f F ↦ height G f p.val :=
    (height_cont G f).comp continuous_subtypeVal
  have hcl : t ∈ closure A := by
    have hC : IsClosed ((fun p : R G f F ↦ height G f p.val) '' closure A) :=
      (isClosed_closure.isCompact.image hgtc).isClosed
    have hall : range (OnePoint.some : OmegaOne → Height) ⊆
        (fun p : R G f F ↦ height G f p.val) '' closure A := by
      rintro _ ⟨b, rfl⟩
      refine ⟨⟨sect G f b r, sect_mem F D.hr⟩, subset_closure ?_, height_sect b r⟩
      change height G f (sect G f b r) ≠ ∞
      rw [height_sect]
      exact OnePoint.coe_ne_infty b
    obtain ⟨p, hp, hpinf⟩ := hC.closure_subset_iff.2 hall (OnePoint.denseRange_coe ∞)
    have : p = t := Subtype.ext (eq_of_height_infty G f hpinf ht)
    exact this ▸ hp
  have hcl' : glue D t ∈ closure (glue D '' A) :=
    map_mem_closure (continuous_glue D) hcl (mapsTo_image _ _)
  obtain ⟨C, hCA, hCc, hCt⟩ := hct.out _ _ hcl'
  have hlift : ∀ c : C, ∃ p : R G f F, glue D p = c ∧
      ∃ a : OmegaOne, height G f p.val = OnePoint.some a := by
    rintro ⟨c, hc⟩
    obtain ⟨p, hp, rfl⟩ := hCA hc
    cases hh : height G f p.val with
    | none => exact (hp hh).elim
    | some a => exact ⟨p, rfl, a, hh⟩
  choose pc hpc ac hac using hlift
  have : Countable C := hCc.to_subtype
  obtain ⟨d, hd⟩ := OmegaOne.bddAbove_of_countable (countable_range ac)
  let E : Set (R G f F) := {p | height G f p.val ∈ cut d}
  have hE : IsClosed (glue D '' E) :=
    isClosedMap_glue D _ ((cut_clopen d).isClosed.preimage hgtc)
  have hCE : C ⊆ glue D '' E := fun c hc ↦ ⟨pc ⟨c, hc⟩, by
    change height G f (pc ⟨c, hc⟩).val ∈ cut d
    rw [hac]
    exact cut_mem.mpr (hd ⟨_, rfl⟩), hpc _⟩
  obtain ⟨p, hp, hpt⟩ := hE.closure_subset_iff.2 hCE hCt
  have hpt' : p = t := htop p ((glue_eq_iff D).1 hpt.symm)
  change height G f p.val ∈ cut d at hp
  rw [hpt', ht] at hp
  exact top_out d hp

/-- A closed set of countable ordinals containing `⊥` and closed under successor is everything. -/
public theorem omegaOne_eq_univ {T : Set OmegaOne} (hT : IsClosed T) (h0 : ⊥ ∈ T)
    (hs : ∀ a ∈ T, succ a ∈ T) : T = univ := by
  refine eq_univ_of_forall fun b ↦ ?_
  induction b using WellFoundedLT.induction with
  | ind b ih =>
    by_cases hmin : IsMin b
    · exact hmin.eq_bot ▸ h0
    by_cases hlim : IsSuccLimit b
    · have := hlim.isSuccPrelimit.isLUB_Iio.mem_closure ⟨⊥, hlim.bot_lt⟩
      exact hT.closure_subset_iff.2 (fun a ha ↦ ih a ha) this
    · have hpre := (not_isSuccLimit_iff.1 hlim).resolve_left hmin
      simp only [IsSuccPrelimit, not_forall, not_not] at hpre
      obtain ⟨a, ha⟩ := hpre
      rw [← ha.succ_eq]
      exact hs a (ih a ha.lt)

/-- The glued resolution is connected. -/
public theorem preconnectedSpace_glue : PreconnectedSpace (Glue D) := by
  have := compactSpace_R (G := G) (f := f) (F := F) D
  rw [preconnectedSpace_iff_clopen]
  intro W hW
  let W' := glue D ⁻¹' W
  have hW' : IsClopen W' := hW.preimage (continuous_glue D)
  let hgt : R G f F → Height := fun p ↦ height G f p.val
  have hgtc : Continuous hgt := (height_cont G f).comp continuous_subtypeVal
  have hfib : ∀ {p q : R G f F}, hgt p = hgt q → p ∈ W' → q ∈ W' := by
    intro p q he hp
    cases hq : hgt q with
    | none =>
      have : p = q := Subtype.ext (eq_of_height_infty G f (he.trans hq) hq)
      exact this ▸ hp
    | some b =>
      exact (isPreconnected_rfib F D.conn b).subset_isClopen hW' ⟨p, he.trans hq, hp⟩ hq
  have hsurj : ∀ τ : Height, ∃ p : R G f F, hgt p = τ := by
    intro τ
    cases τ with
    | none => exact exists_top
    | some b => exact ⟨⟨sect G f b r, sect_mem F D.hr⟩, height_sect b r⟩
  let H := hgt '' W'
  have hHc : IsClosed H := (hW'.isClosed.isCompact.image hgtc).isClosed
  have hHo : IsClosed Hᶜ := by
    have : Hᶜ = hgt '' W'ᶜ := by
      ext τ
      constructor
      · intro hτ
        obtain ⟨p, hp⟩ := hsurj τ
        exact ⟨p, fun hpW ↦ hτ ⟨p, hpW, hp⟩, hp⟩
      · rintro ⟨p, hpW, rfl⟩ ⟨q, hqW, hq⟩
        exact hpW (hfib hq hqW)
    rw [this]
    exact (hW'.isOpen.isClosed_compl.isCompact.image hgtc).isClosed
  have hmem : ∀ (s : R G f F) (τ : Height), hgt s = τ → (τ ∈ H ↔ s ∈ W') := fun s τ hs ↦
    ⟨fun ⟨_, hs'W, hs'⟩ ↦ hfib (hs'.trans hs.symm) hs'W, fun hsW ↦ ⟨s, hsW, hs⟩⟩
  have hstep : ∀ a : OmegaOne,
      ((a : OmegaOne) : Height) ∈ H ↔ ((succ a : OmegaOne) : Height) ∈ H := by
    intro a
    let p : R G f F := ⟨sect G f a r, sect_mem F D.hr⟩
    let q : R G f F := ⟨sect G f (succ a) l, sect_mem F D.hl⟩
    have hpq : glue D p = glue D q := (glue_eq_iff D).2 (Or.inr (Or.inl
      ⟨a, height_sect a r, height_sect (succ a) l, coord_sect a r, coord_sect (succ a) l⟩))
    rw [hmem p _ (height_sect a r), hmem q _ (height_sect (succ a) l)]
    change glue D p ∈ W ↔ glue D q ∈ W
    rw [hpq]
  have hall {K : Set Height} (hK : IsClosed K) (h0 : ((⊥ : OmegaOne) : Height) ∈ K)
      (hs : ∀ a : OmegaOne, ((a : OmegaOne) : Height) ∈ K → ((succ a : OmegaOne) : Height) ∈ K) :
      K = univ := by
    have hT := omegaOne_eq_univ (T := OnePoint.some ⁻¹' K)
      (hK.preimage OnePoint.continuous_coe) h0 hs
    have hrange : range (OnePoint.some : OmegaOne → Height) ⊆ K := by
      rintro _ ⟨b, rfl⟩
      exact (hT ▸ mem_univ b : b ∈ OnePoint.some ⁻¹' K)
    have hinf : ∞ ∈ K := hK.closure_subset_iff.2 hrange (OnePoint.denseRange_coe ∞)
    refine eq_univ_of_forall fun τ ↦ ?_
    cases τ with
    | none => exact hinf
    | some b => exact hrange ⟨b, rfl⟩
  by_cases h0 : ((⊥ : OmegaOne) : Height) ∈ H
  · right
    have hH := hall hHc h0 fun a ha ↦ (hstep a).1 ha
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨p, rfl⟩ := surjective_glue D y
    obtain ⟨s, hsW, hs⟩ := (hH ▸ mem_univ (hgt p) : hgt p ∈ H)
    exact hfib hs hsW
  · left
    have hH := hall hHo h0 fun a ha h' ↦ ha ((hstep a).2 h')
    refine eq_empty_of_forall_notMem fun y hy ↦ ?_
    obtain ⟨p, rfl⟩ := surjective_glue D y
    exact (hH ▸ mem_univ (hgt p) : hgt p ∈ Hᶜ) ⟨p, hy, rfl⟩

omit [CompactSpace X] in
/-- The successor fibres without their anchors are uncountably many disjoint open sets. -/
public theorem not_ccc_glue : ¬ ∀ S : Set (Set (Glue D)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  obtain ⟨x₀, hx₀F, hx₀l, hx₀r⟩ := D.third
  let Z : OmegaOne → Set (R G f F) := fun a ↦ {p | height G f p.val = OnePoint.some (succ a) ∧
    coord G f (succ a) p.val ≠ l ∧ coord G f (succ a) p.val ≠ r}
  have hsat : ∀ a {p q : R G f F}, p ∈ Z a → Glued G f F l r p q → q = p := by
    rintro a p q ⟨hp, hpl, hpr⟩ (rfl | ⟨c, hc, -, hcr, -⟩ | ⟨c, -, hc, -, hcl⟩)
    · rfl
    · have := OnePoint.coe_injective (hc.symm.trans hp)
      subst this
      exact (hpr hcr).elim
    · have := OnePoint.coe_injective (hc.symm.trans hp)
      rw [this] at hcl
      exact (hpl hcl).elim
  have hZo : ∀ a, IsOpen (Z a) := fun a ↦
    ((isOpen_singleton_of_not_isSuccLimit (not_isSuccLimit_succ a)).preimage
      ((height_cont G f).comp continuous_subtypeVal)).inter
      ((isClosed_singleton.isOpen_compl.preimage
          ((coord_cont G f _).comp continuous_subtypeVal)).inter
        (isClosed_singleton.isOpen_compl.preimage
          ((coord_cont G f _).comp continuous_subtypeVal)))
  let O : OmegaOne → Set (Glue D) := fun a ↦ glue D '' Z a
  have hpre : ∀ a, glue D ⁻¹' O a = Z a := fun a ↦ by
    ext q
    exact ⟨fun ⟨p, hp, hpq⟩ ↦ (hsat a hp ((glue_eq_iff D).1 hpq)) ▸ hp, fun hq ↦ ⟨q, hq, rfl⟩⟩
  have hOo : ∀ a, IsOpen (O a) := fun a ↦
    isQuotientMap_quotient_mk'.isOpen_preimage.1 (by
      change IsOpen (glue D ⁻¹' O a)
      rw [hpre a]
      exact hZo a)
  have hOne : ∀ a, (O a).Nonempty := fun a ↦ ⟨_, ⟨sect G f (succ a) x₀, sect_mem F hx₀F⟩,
    ⟨height_sect _ _, by rw [coord_sect]; exact hx₀l, by rw [coord_sect]; exact hx₀r⟩, rfl⟩
  have hdisj : ∀ a a', a ≠ a' → Disjoint (O a) (O a') := by
    intro a a' hne
    rw [disjoint_left]
    rintro _ ⟨p, hp, rfl⟩ ⟨p', hp', hpp'⟩
    have := hsat a hp ((glue_eq_iff D).1 hpp'.symm)
    rw [this] at hp'
    exact hne (succ_injective (OnePoint.coe_injective (hp.1.symm.trans hp'.1)))
  have hinj : Injective O := fun a a' he ↦ by
    by_contra hne
    obtain ⟨y, hy⟩ := hOne a
    exact disjoint_left.1 (hdisj a a' hne) hy (he ▸ hy)
  have hS := hccc (range O) (by rintro _ ⟨a, rfl⟩; exact ⟨hOo a, hOne a⟩)
    (by
      rintro _ ⟨a, rfl⟩ _ ⟨a', rfl⟩ hne
      exact hdisj a a' fun h ↦ hne (h ▸ rfl))
  have : Countable (range O) := hS.to_subtype
  have : Countable OmegaOne := Injective.countable
    (f := fun a ↦ (⟨O a, mem_range_self a⟩ : range O)) fun a a' h ↦ hinj (congrArg Subtype.val h)
  exact not_countable_univ (α := OmegaOne) countable_univ

end

end TopologyByExample.ConnectedEfimov
