import Engelking.Glossary.Ch5
import Engelking.Ch4.S4_4.I4_4_2
import Engelking.Ch5.S5_1.I5_1_5
import Engelking.Ch5.S5_1.I5_1_36
open Set Topology
namespace Engelking

universe u

/-- Auxiliary: the pseudometric `ρ(x,y) = sup_z |g(x,z) - g(y,z)|` built from a function `g` on `X × Y`. -/
private noncomputable def tamanoRho {X Y : Type u} (g : X × Y → ℝ) (x y : X) : ℝ :=
  ⨆ z : Y, |g (x, z) - g (y, z)|

private theorem abs_sub_le_one_of_mem {a b : ℝ} (ha : a ∈ Icc (0 : ℝ) 1) (hb : b ∈ Icc (0 : ℝ) 1) :
    |a - b| ≤ 1 :=
  abs_sub_le_iff.2 ⟨by linarith [ha.1, ha.2, hb.1, hb.2], by linarith [ha.1, ha.2, hb.1, hb.2]⟩

private theorem abs_diff_le_tamanoRho {X Y : Type u} {g : X × Y → ℝ} (hg : ∀ p, g p ∈ Icc (0 : ℝ) 1)
    (x y : X) (w : Y) : |g (x, w) - g (y, w)| ≤ tamanoRho g x y := by
  have hb : BddAbove (Set.range fun z : Y => |g (x, z) - g (y, z)|) := by
    refine ⟨1, ?_⟩
    rintro _ ⟨z, rfl⟩
    exact abs_sub_le_one_of_mem (hg _) (hg _)
  exact le_ciSup hb w

private theorem tamanoRho_isPseudometric {X Y : Type u} {g : X × Y → ℝ}
    (hg : ∀ p, g p ∈ Icc (0 : ℝ) 1) :
    IsPseudometric (tamanoRho g) := by
  unfold IsPseudometric
  refine ⟨fun x => ?_, fun x y => ?_, fun x y => ?_, fun x y z => ?_⟩
  · apply le_antisymm
    · exact Real.iSup_le (fun z => by simp) le_rfl
    · exact Real.iSup_nonneg (fun z => abs_nonneg _)
  · exact Real.iSup_nonneg (fun z => abs_nonneg _)
  · unfold tamanoRho
    congr 1
    funext z
    exact abs_sub_comm _ _
  · show (⨆ w : Y, |g (x, w) - g (z, w)|) ≤ tamanoRho g x y + tamanoRho g y z
    refine Real.iSup_le (fun w => ?_)
      (add_nonneg (Real.iSup_nonneg (fun z => abs_nonneg _)) (Real.iSup_nonneg (fun z => abs_nonneg _)))
    calc |g (x, w) - g (z, w)|
        ≤ |g (x, w) - g (y, w)| + |g (y, w) - g (z, w)| := abs_sub_le _ _ _
      _ ≤ tamanoRho g x y + tamanoRho g y z :=
          add_le_add (abs_diff_le_tamanoRho hg x y w) (abs_diff_le_tamanoRho hg y z w)

/-- Uniform smallness: near `x0` the function `ρ(x0, ·)` is small on a neighbourhood. -/
private theorem tamanoRho_small {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace Y]
    {g : X × Y → ℝ} (hg : Continuous g) (x0 : X) {r : ℝ} (hr : 0 < r) :
    ∃ N : Set X, IsOpen N ∧ x0 ∈ N ∧ ∀ y ∈ N, tamanoRho g x0 y < r := by
  have h1 : Continuous fun p : X × Y => g (x0, p.2) :=
    hg.comp (continuous_const.prodMk continuous_snd)
  have h2 : Continuous fun p : X × Y => g (p.1, p.2) :=
    hg.comp (continuous_fst.prodMk continuous_snd)
  have hcont : Continuous fun p : X × Y => |g (x0, p.2) - g (p.1, p.2)| :=
    (h1.sub h2).abs
  have hev : ∀ᶠ x in 𝓝 x0, ∀ w ∈ (univ : Set Y), |g (x0, w) - g (x, w)| < r / 2 := by
    refine isCompact_univ.eventually_forall_of_forall_eventually
      (P := fun x w => |g (x0, w) - g (x, w)| < r / 2) (fun w _ => ?_)
    have h0 : |g (x0, w) - g (x0, w)| < r / 2 := by
      rw [sub_self, abs_zero]
      exact half_pos hr
    exact (hcont.tendsto (x0, w)).eventually (gt_mem_nhds h0)
  obtain ⟨N, hNs, hNo, hx0N⟩ := eventually_nhds_iff.1 hev
  refine ⟨N, hNo, hx0N, fun y hy => ?_⟩
  have hbound : tamanoRho g x0 y ≤ r / 2 :=
    Real.iSup_le (fun w => (hNs y hy w (mem_univ w)).le) (by linarith)
  linarith

/-- Engelking 5.1.38. Tamano's theorem: for a Tychonoff space `X`, the following are equivalent:
paracompactness of `X`; normality of `X × cX` for every compactification `cX` of `X`; normality of
`X × βX`; and normality of `X × cX` for some compactification `cX` of `X`. -/
theorem tfae_isParacompact_isNormalSpace_prod_compactification
    {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    List.TFAE
      [ IsParacompact X,
        ∀ K : Compactification X, IsNormalSpace (X × K.Y),
        IsNormalSpace (X × StoneCech X),
        ∃ K : Compactification X, IsNormalSpace (X × K.Y) ] := by
  have hT2 : T2Space X := by
    have := isTychonoff_iff_t35Space.1 hX
    infer_instance
  have h4 : (∃ K : Compactification X, IsNormalSpace (X × K.Y)) → IsParacompact X := by
    rintro ⟨K, hK⟩
    unfold IsParacompact
    refine ⟨hT2, fun S U hU => ?_⟩
    obtain ⟨hcov, hopen⟩ := hU
    rcases isEmpty_or_nonempty X with hXe | hXne
    · refine ⟨S, U, And.intro hcov hopen, ?_, ?_⟩
      · unfold IsRefinement
        exact fun t => ⟨t, subset_rfl⟩
      · unfold LocallyFiniteFamily
        intro x
        exact isEmptyElim x
    -- Step 1: write each `U s` as the trace of an open set `V s` of `K.Y`.
    have hV : ∀ s, ∃ V : Set K.Y, IsOpen V ∧ K.c ⁻¹' V = U s :=
      fun s => K.isEmbedding.isInducing.isOpen_iff.1 (hopen s)
    choose V hVo hVU using hV
    have hcov' : ⋃ s, U s = univ := hcov
    have hcovV : ∀ x : X, ∃ s, K.c x ∈ V s := by
      intro x
      have hx : x ∈ ⋃ s, U s := by
        rw [hcov']
        exact mem_univ x
      obtain ⟨s, hs⟩ := mem_iUnion.1 hx
      refine ⟨s, ?_⟩
      rw [← hVU s] at hs
      exact hs
    -- Step 2: the diagonal and `X × Z` are disjoint closed sets in `X × K.Y`.
    have hΔc : IsClosed {p : X × K.Y | K.c p.1 = p.2} :=
      isClosed_eq (K.isEmbedding.continuous.comp continuous_fst) continuous_snd
    have hZc : IsClosed ((univ : Set X) ×ˢ (⋃ s, V s)ᶜ) :=
      isClosed_univ.prod (isOpen_iUnion hVo).isClosed_compl
    have hdisj : Disjoint {p : X × K.Y | K.c p.1 = p.2} ((univ : Set X) ×ˢ (⋃ s, V s)ᶜ) := by
      rw [Set.disjoint_left]
      rintro ⟨x, z⟩ hxz ⟨_, hz⟩
      have hxz' : K.c x = z := hxz
      obtain ⟨s, hs⟩ := hcovV x
      exact hz (mem_iUnion.2 ⟨s, by rw [← hxz']; exact hs⟩)
    -- Step 3: Urysohn function from normality of `X × K.Y`.
    have : NormalSpace (X × K.Y) := (isNormalSpace_iff.1 hK).2
    obtain ⟨f, hf0, hf1, hfI⟩ := exists_continuous_zero_one_of_isClosed hΔc hZc hdisj
    have hgc : Continuous ⇑f := f.continuous
    have hg0 : ∀ y : X, f (y, K.c y) = 0 := fun y =>
      hf0 (show (y, K.c y) ∈ {p : X × K.Y | K.c p.1 = p.2} from rfl)
    have hg1 : ∀ x : X, ∀ z : K.Y, z ∉ ⋃ s, V s → f (x, z) = 1 := fun x z hz =>
      hf1 (show (x, z) ∈ (univ : Set X) ×ˢ (⋃ s, V s)ᶜ from ⟨mem_univ x, hz⟩)
    -- Step 4: the pseudometric `ρ`, its topology is coarser than the original one.
    have hρ : IsPseudometric (tamanoRho ⇑f) := tamanoRho_isPseudometric hfI
    have hle : ∀ W : Set X, @IsOpen X (metricTopology (tamanoRho ⇑f)) W → IsOpen W := by
      intro W hW
      rw [isOpen_iff_forall_mem_open]
      intro x hx
      obtain ⟨r, hr, hball⟩ := (isOpen_metricTopology_iff).1 hW x hx
      obtain ⟨N, hNo, hxN, hNb⟩ := tamanoRho_small hgc x hr
      exact ⟨N, fun y hy => hball y (hNb y hy), hNo, hxN⟩
    -- Step 5: balls of radius 1/2 form an open cover in the `ρ`-topology; refine it.
    have hballs_open : ∀ (x : X) (r : ℝ),
        @IsOpen X (metricTopology (tamanoRho ⇑f)) {y | tamanoRho ⇑f x y < r} := by
      intro x r
      rw [isOpen_metricTopology_iff]
      intro y hy
      have hy' : tamanoRho ⇑f x y < r := hy
      refine ⟨r - tamanoRho ⇑f x y, by linarith, fun z hz => ?_⟩
      have htri := hρ.2.2.2 x y z
      have hz' : tamanoRho ⇑f y z < r - tamanoRho ⇑f x y := hz
      show tamanoRho ⇑f x z < r
      linarith
    have hcovball : ⋃ x : X, {y | tamanoRho ⇑f x y < 1 / 2} = univ := by
      apply Set.eq_univ_of_forall
      intro y
      refine mem_iUnion.2 ⟨y, ?_⟩
      show tamanoRho ⇑f y y < 1 / 2
      rw [hρ.1 y]
      norm_num
    obtain ⟨T, W, hWc, hWref, hWlf, -⟩ :=
      @exists_openRefinement_locallyFinite_isSigmaDiscrete X (metricTopology (tamanoRho ⇑f))
        (tamanoRho ⇑f) hρ rfl X (fun x => {y | tamanoRho ⇑f x y < 1 / 2})
        (by
          unfold IsOpenCover IsCover
          exact And.intro hcovball (fun x => hballs_open x _))
    obtain ⟨hWcov, hWop⟩ := hWc
    have hWref' : ∀ t, ∃ x : X, W t ⊆ {y | tamanoRho ⇑f x y < 1 / 2} := hWref
    choose xt hxt using hWref'
    have hWopen2 : ∀ t, IsOpen (W t) := fun t => hle (W t) (hWop t)
    have hWlf2 : ∀ x : X, ∃ N : Set X, IsOpen N ∧ x ∈ N ∧ {t | (N ∩ W t).Nonempty}.Finite := by
      intro x
      unfold LocallyFiniteFamily at hWlf
      obtain ⟨N, hNn, hfin⟩ := hWlf x
      exact ⟨N, hle N hNn.1, hNn.2, hfin⟩
    -- Step 6: closures of `W t` in `cX` miss `Z`, hence lie in finitely many `V s`.
    have hclos : ∀ t : T, closure (K.c '' W t) ⊆ ⋃ s, V s := by
      intro t
      have hsub : K.c '' W t ⊆ {z : K.Y | f (xt t, z) ≤ 1 / 2} := by
        rintro _ ⟨y, hy, rfl⟩
        have h1 : tamanoRho ⇑f (xt t) y < 1 / 2 := hxt t hy
        have h2 : f (xt t, K.c y) ≤ tamanoRho ⇑f (xt t) y := by
          have := abs_diff_le_tamanoRho hfI (xt t) y (K.c y)
          rw [hg0 y, sub_zero] at this
          exact le_trans (le_abs_self _) this
        show f (xt t, K.c y) ≤ 1 / 2
        linarith
      have hcl : IsClosed {z : K.Y | f (xt t, z) ≤ 1 / 2} :=
        isClosed_le (hgc.comp (continuous_const.prodMk continuous_id)) continuous_const
      have hsub' := closure_minimal hsub hcl
      intro z hz
      by_contra hne
      have h4' : f (xt t, z) ≤ 1 / 2 := hsub' hz
      rw [hg1 (xt t) z hne] at h4'
      norm_num at h4'
    have hfinS : ∀ t : T, ∃ F : Finset S, closure (K.c '' W t) ⊆ ⋃ s ∈ F, V s := fun t =>
      (isClosed_closure.isCompact).elim_finite_subcover V hVo (hclos t)
    choose F hF using hfinS
    -- Step 7: the cover `{W t ∩ U s : s ∈ F t}`.
    refine ⟨Σ t : T, ↥(F t), fun p => W p.1 ∩ U p.2.1, ?_, ?_, ?_⟩
    · unfold IsOpenCover IsCover
      refine ⟨?_, fun p => (hWopen2 p.1).inter (hopen p.2.1)⟩
      apply Set.eq_univ_of_forall
      intro x
      have hx : x ∈ ⋃ t, W t := by
        have hw : ⋃ t, W t = univ := hWcov
        rw [hw]
        exact mem_univ x
      obtain ⟨t, ht⟩ := mem_iUnion.1 hx
      have hcx : K.c x ∈ closure (K.c '' W t) := subset_closure ⟨x, ht, rfl⟩
      obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 (hF t hcx)
      have hxU : x ∈ U s := by
        rw [← hVU s]
        exact hxs
      exact mem_iUnion.2 ⟨⟨t, ⟨s, hs⟩⟩, ⟨ht, hxU⟩⟩
    · unfold IsRefinement
      intro p
      exact ⟨p.2.1, Set.inter_subset_right⟩
    · unfold LocallyFiniteFamily
      intro x
      obtain ⟨N, hNo, hxN, hfinN⟩ := hWlf2 x
      refine ⟨N, And.intro hNo hxN, ?_⟩
      refine Set.Finite.subset
        (Set.Finite.biUnion hfinN (fun t _ => Set.Finite.image (Sigma.mk t) (Set.toFinite (Set.univ : Set ↥(F t))))) ?_
      rintro ⟨t, s⟩ ⟨y, hy1, hy2⟩
      have hT0 : (N ∩ W t).Nonempty := ⟨y, hy1, hy2.1⟩
      exact mem_iUnion₂.2 ⟨t, hT0, s, mem_univ _, rfl⟩
  tfae_have 1 → 2 := fun hP K =>
    isNormalSpace_of_isParacompact (isParacompact_prod_of_isParacompact_of_isCompactSpace hP K.isCompactSpace_Y)
  tfae_have 2 → 3 := fun h => h (betaCompactification X hX)
  tfae_have 3 → 4 := fun h => ⟨betaCompactification X hX, h⟩
  tfae_have 4 → 1 := h4
  tfae_finish

end Engelking
