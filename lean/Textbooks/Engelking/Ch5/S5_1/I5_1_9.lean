import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_1.I5_1_6
import Engelking.Ch5.S5_1.I5_1_8
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.9 (i) ⇒ (ii). In a `T₁`-space, if `X` is paracompact then every open cover of `X`
has a locally finite partition of unity subordinated to it. The partition is indexed by a type in `Type u`
(decision D6). -/
theorem exists_locallyFinitePartitionOfUnity_of_paracompact {X : Type u} [TopologicalSpace X]
    [T1Space X] (hX : IsParacompact X) :
    ∀ 𝒜 : Set (Set X), IsOpenCoverSet 𝒜 →
      ∃ (S : Type u) (f : S → X → unitInterval),
        IsLocallyFinitePartitionOfUnity f ∧ IsSubordinatedPartitionOfUnity f 𝒜 := by
  intro 𝒜 h𝒜
  have hPS : ParacompactSpace X := (isParacompact_iff.1 hX).2
  have hT2 : T2Space X := (isParacompact_iff.1 hX).1
  have hN : NormalSpace X := inferInstance
  have hreg : IsRegularSpace X := isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩
  obtain ⟨-, hpc⟩ := hX
  -- The cover `𝒜`, viewed as an indexed family.
  have hA : IsOpenCover (fun A : 𝒜 => (A : Set X)) := by
    have hcov : ⋃₀ 𝒜 = univ := h𝒜.1
    unfold IsOpenCover
    refine ⟨isCover_iff_forall_exists.2 fun x => ?_, fun A => h𝒜.2 A.1 A.2⟩
    have hx : x ∈ ⋃₀ 𝒜 := by
      rw [hcov]
      exact mem_univ x
    obtain ⟨A, hA𝒜, hxA⟩ := hx
    exact ⟨⟨A, hA𝒜⟩, hxA⟩
  -- Step 1: a locally finite open refinement `{U_t}_{t ∈ T}` of `𝒜`.
  obtain ⟨T, U, hUo, hUref, hUlf⟩ := hpc _ _ hA
  -- Step 2: a closed shrinking `{F_t}` of `{U_t}` (Lemma 5.1.6).
  have href : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T' : Type u) (B : T' → Set X), IsCover B ∧ LocallyFiniteFamily B ∧ IsRefinement B A := by
    intro S A hA'
    obtain ⟨T', B, hB, hR, hL⟩ := hpc S A hA'
    exact ⟨T', B, hB.1, hL, hR⟩
  obtain ⟨F, hFc, hFlf, hFU⟩ := exists_closed_locallyFinite_cover_shrinking hreg href T U hUo
  -- Step 3: Urysohn functions `g_t` with `g_t = 0` off `U_t` and `g_t = 1` on `F_t`.
  have hurys : ∀ t : T, ∃ g : X → ℝ, Continuous g ∧ (∀ x, g x ∈ Icc (0 : ℝ) 1) ∧
      (∀ x, x ∉ U t → g x = 0) ∧ (∀ x, x ∈ F t → g x = 1) := by
    intro t
    have hd : Disjoint (U t)ᶜ (F t) :=
      Set.disjoint_left.2 fun x hx hF => hx (hFU t hF)
    obtain ⟨f, h0, h1, hI⟩ :=
      exists_continuous_zero_one_of_isClosed (hUo.2 t).isClosed_compl (hFc.2 t) hd
    exact ⟨f, f.continuous, fun x => hI x, fun x hx => h0 hx, fun x hx => h1 hx⟩
  choose g hgc hgI hg0 hg1 using hurys
  have hgnn : ∀ t x, 0 ≤ g t x := fun t x => (hgI t x).1
  have hgsupp : ∀ t x, g t x ≠ 0 → x ∈ U t := fun t x hx => by
    by_contra h
    exact hx (hg0 t x h)
  have hlfU : LocallyFinite U := locallyFiniteFamily_iff.1 hUlf
  have hlfS : LocallyFinite (fun t => Function.support (g t)) :=
    hlfU.subset fun t x hx => hgsupp t x hx
  -- Step 4: the locally finite sum `G = ∑ g_t` is continuous, and positive.
  have hGc' : Continuous fun x => ∑ᶠ t, g t x := continuous_finsum (fun t => hgc t) hlfS
  obtain ⟨G, hGdef⟩ : ∃ G : X → ℝ, ∀ x, G x = ∑ᶠ t, g t x := ⟨_, fun _ => rfl⟩
  have hGc : Continuous G := by
    have hG : G = fun x => ∑ᶠ t, g t x := funext hGdef
    rw [hG]
    exact hGc'
  have hsingle : ∀ t x, g t x ≤ G x := by
    intro t x
    rw [hGdef]
    have hfin : (Function.support fun s => g s x).Finite :=
      (hlfS.point_finite x).subset fun s hs => hs
    exact single_le_finsum t hfin (fun s => hgnn s x)
  have hGpos : ∀ x, 0 < G x := by
    intro x
    obtain ⟨t, ht⟩ := isCover_iff_forall_exists.1 hFc.1 x
    have hpos : 0 < g t x := by
      rw [hg1 t x ht]
      exact one_pos
    exact lt_of_lt_of_le hpos (hsingle t x)
  -- Step 5: the normalised functions `f_t = g_t / G`.
  have hsumG : ∀ x, HasSum (fun t => g t x) (G x) := by
    intro x
    have hfin : (Function.support fun s => g s x).Finite :=
      (hlfS.point_finite x).subset fun s hs => hs
    have hsupp : Function.support (fun s => g s x) ⊆ ↑hfin.toFinset :=
      fun s hs => hfin.mem_toFinset.2 hs
    have hzero : ∀ b ∉ hfin.toFinset, g b x = 0 := fun b hb => by
      by_contra h
      exact hb (hfin.mem_toFinset.2 h)
    rw [hGdef, finsum_eq_sum_of_support_subset (fun s => g s x) hsupp]
    exact hasSum_sum_of_ne_finset_zero hzero
  have hfval : ∀ t x, 0 ≤ g t x / G x ∧ g t x / G x ≤ 1 := fun t x =>
    ⟨div_nonneg (hgnn t x) (hGpos x).le, (div_le_one (hGpos x)).2 (hsingle t x)⟩
  obtain ⟨f, hf⟩ : ∃ f : T → X → unitInterval, ∀ t x, (f t x : ℝ) = g t x / G x :=
    ⟨fun t x => ⟨g t x / G x, hfval t x⟩, fun _ _ => rfl⟩
  have hcont : ∀ t, Continuous (f t) := by
    intro t
    have heq : f t = fun x => ⟨g t x / G x, hfval t x⟩ :=
      funext fun x => Subtype.ext (hf t x)
    rw [heq]
    exact Continuous.subtype_mk ((hgc t).div hGc fun x => (hGpos x).ne') _
  have hsumf : ∀ x, HasSum (fun t => (f t x : ℝ)) 1 := by
    intro x
    have heq : (fun t => (f t x : ℝ)) = fun t => g t x / G x := funext fun t => hf t x
    rw [heq]
    have h := (hsumG x).div_const (G x)
    rwa [div_self (hGpos x).ne'] at h
  -- Step 6: local finiteness and subordination.
  have hsubU : ∀ t, {x : X | 0 < (f t x : ℝ)} ⊆ U t := by
    intro t x hx
    by_contra hxU
    have h0 : g t x = 0 := hg0 t x hxU
    have hx' : 0 < g t x / G x := by
      rw [← hf t x]
      exact hx
    rw [h0, zero_div] at hx'
    exact lt_irrefl _ hx'
  have hlfF : LocallyFiniteFamily (fun t => {x : X | 0 < (f t x : ℝ)}) :=
    locallyFiniteFamily_iff.2 (hlfU.subset hsubU)
  have hrefF : IsRefinement (fun t => {x : X | 0 < (f t x : ℝ)}) (fun A : 𝒜 => (A : Set X)) := by
    intro t
    obtain ⟨A, hA'⟩ := hUref t
    exact ⟨A, (hsubU t).trans hA'⟩
  exact ⟨T, f, ⟨⟨hcont, hsumf⟩, hlfF⟩, ⟨⟨hcont, hsumf⟩, hrefF⟩⟩

/-- Engelking 5.1.9 (ii) ⇒ (iii). In a `T₁`-space, if every open cover has a locally finite partition of
unity subordinated to it, then every open cover has a partition of unity subordinated to it. A locally
finite partition of unity is in particular a partition of unity. -/
theorem exists_partitionOfUnity_of_locallyFinitePartitionOfUnity {X : Type u} [TopologicalSpace X]
    [T1Space X]
    (h : ∀ 𝒜 : Set (Set X), IsOpenCoverSet 𝒜 →
      ∃ (S : Type u) (f : S → X → unitInterval),
        IsLocallyFinitePartitionOfUnity f ∧ IsSubordinatedPartitionOfUnity f 𝒜) :
    ∀ 𝒜 : Set (Set X), IsOpenCoverSet 𝒜 →
      ∃ (S : Type u) (f : S → X → unitInterval), IsSubordinatedPartitionOfUnity f 𝒜 := by
  intro 𝒜 h𝒜
  obtain ⟨S, f, _, hsub⟩ := h 𝒜 h𝒜
  exact ⟨S, f, hsub⟩

/-- Engelking 5.1.9 (iii) ⇒ (i). In a `T₁`-space, if every open cover has a partition of unity subordinated
to it, then the space is paracompact. The book reduces this to showing that the space is Hausdorff (via
Lemma 5.1.8). -/
theorem isParacompact_of_partitionOfUnity {X : Type u} [TopologicalSpace X] [T1Space X]
    (h : ∀ 𝒜 : Set (Set X), IsOpenCoverSet 𝒜 →
      ∃ (S : Type u) (f : S → X → unitInterval), IsSubordinatedPartitionOfUnity f 𝒜) :
    IsParacompact X := by
  have hT2 : T2Space X := by
    refine ⟨fun x1 x2 hne => ?_⟩
    -- The open cover `{X \ {x₁}, X \ {x₂}}`.
    have hopen : IsOpenCoverSet ({({x1}ᶜ : Set X), ({x2}ᶜ : Set X)} : Set (Set X)) := by
      refine ⟨?_, ?_⟩
      · unfold IsCoverSet
        refine eq_univ_of_forall fun x => ?_
        by_cases hx : x = x1
        · exact Set.mem_sUnion.2 ⟨{x2}ᶜ, Set.mem_insert_of_mem _ (Set.mem_singleton _),
            fun h2 => hne (hx.symm.trans (Set.mem_singleton_iff.1 h2))⟩
        · exact Set.mem_sUnion.2 ⟨{x1}ᶜ, Set.mem_insert _ _,
            fun h1 => hx (Set.mem_singleton_iff.1 h1)⟩
      · intro A hA
        simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hA
        rcases hA with rfl | rfl
        · exact isOpen_compl_singleton
        · exact isOpen_compl_singleton
    obtain ⟨S, f, ⟨hc, hsum⟩, href⟩ := h _ hopen
    -- Some `f_{s₀}` is positive at `x₁`.
    obtain ⟨s0, hs0⟩ : ∃ s0, 0 < (f s0 x1 : ℝ) := by
      by_contra hcon
      push Not at hcon
      have h0 : ∀ s, (f s x1 : ℝ) = 0 := fun s => le_antisymm (hcon s) (f s x1).2.1
      have h1 : HasSum (fun s => (f s x1 : ℝ)) 0 := by simp [h0]
      have h2 := (hsum x1).unique h1
      norm_num at h2
    -- Since `{f_{s₀} > 0}` lies in a member of the cover, `f_{s₀}(x₂) ≤ 0`.
    obtain ⟨A, hA⟩ := href s0
    have hAmem : (A : Set X) = {x1}ᶜ ∨ (A : Set X) = {x2}ᶜ := by
      rcases Set.mem_insert_iff.1 A.2 with h1 | h2
      · exact Or.inl h1
      · exact Or.inr (Set.mem_singleton_iff.1 h2)
    have hA2 : (A : Set X) = {x2}ᶜ := by
      rcases hAmem with h1 | h2
      · exfalso
        have hm : x1 ∈ (A : Set X) := hA (show x1 ∈ {x : X | (0 : ℝ) < (f s0 x : ℝ)} from hs0)
        rw [h1] at hm
        exact hm (Set.mem_singleton x1)
      · exact h2
    have hx2 : (f s0 x2 : ℝ) ≤ 0 := by
      by_contra hcon
      push Not at hcon
      have hm : x2 ∈ (A : Set X) :=
        hA (show x2 ∈ {x : X | (0 : ℝ) < (f s0 x : ℝ)} from hcon)
      rw [hA2] at hm
      exact hm (Set.mem_singleton x2)
    have hg : Continuous (fun x => (f s0 x : ℝ)) := continuous_subtype_val.comp (hc s0)
    refine ⟨{x : X | (f s0 x1 : ℝ) / 2 < (f s0 x : ℝ)}, {x : X | (f s0 x : ℝ) < (f s0 x1 : ℝ) / 2},
      isOpen_lt continuous_const hg, isOpen_lt hg continuous_const, ?_, ?_, ?_⟩
    · show (f s0 x1 : ℝ) / 2 < (f s0 x1 : ℝ)
      exact half_lt_self hs0
    · show (f s0 x2 : ℝ) < (f s0 x1 : ℝ) / 2
      exact lt_of_le_of_lt hx2 (half_pos hs0)
    · refine Set.disjoint_left.2 fun x h1 h2 => ?_
      exact lt_asymm (show (f s0 x1 : ℝ) / 2 < (f s0 x : ℝ) from h1)
        (show (f s0 x : ℝ) < (f s0 x1 : ℝ) / 2 from h2)
  -- Hausdorff together with the partition of unity gives paracompactness (Lemma 5.1.8).
  unfold IsParacompact
  refine ⟨hT2, fun S' A hA => ?_⟩
  have hcov : IsOpenCoverSet (Set.range A) := by
    refine ⟨?_, ?_⟩
    · unfold IsCoverSet
      rw [Set.sUnion_range]
      exact hA.1
    · rintro _ ⟨s, rfl⟩
      exact hA.2 s
  obtain ⟨T, f, hsub⟩ := h _ hcov
  obtain ⟨T', B, hBo, hBref, hBlf⟩ :=
    exists_isOpenCover_locallyFinite_refinement_of_subordinated_partitionOfUnity
      (Set.range A) hcov f hsub
  refine ⟨T', B, hBo, ?_, hBlf⟩
  intro t
  obtain ⟨⟨C, hC⟩, hBt⟩ := hBref t
  obtain ⟨s, hs⟩ := hC
  subst hs
  exact ⟨s, hBt⟩

end Engelking
