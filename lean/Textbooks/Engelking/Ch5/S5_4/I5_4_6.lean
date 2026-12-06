import Engelking.Glossary.Ch5
import Engelking.Ch4.S4_4.I4_4_1
import Engelking.Ch4.S4_4.I4_4_7
import Engelking.Ch5.S5_4.I5_4_5
open Set Topology
namespace Engelking

universe u

/-! ### Radii `1/(4(k+1))` used in the forward direction -/

/-- The radius of the `k`-th cover in the forward direction. -/
private noncomputable def arhRadius (k : ℕ) : ℝ := 1 / (4 * ((k : ℝ) + 1))

private theorem arhRadius_pos (k : ℕ) : 0 < arhRadius k := by
  unfold arhRadius; positivity

private theorem arhRadius_le {N k : ℕ} (h : N ≤ k) : arhRadius k ≤ arhRadius N := by
  unfold arhRadius
  have hNk : (N : ℝ) ≤ k := by exact_mod_cast h
  apply one_div_le_one_div_of_le (by positivity)
  linarith

private theorem exists_arhRadius_lt {ε : ℝ} (hε : 0 < ε) : ∃ N : ℕ, arhRadius N < ε := by
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
  refine ⟨N, ?_⟩
  unfold arhRadius
  rw [div_lt_iff₀ (by positivity)]
  rw [div_lt_iff₀ hε] at hN
  nlinarith

/-! ### Reverse direction: a `T₁`-space with a regular base is regular -/

section Reverse

variable {X : Type u} [TopologicalSpace X]

/-- If `V ⊆ U` and only finitely many base members meet both `V` and `X \ U`, then (for a `T₁`-space)
`cl V ⊆ U`. A point `y` of `cl V \ U` lies in only finitely many base members, all of which meet `V`;
their intersection is an open neighbourhood of `y` missing `V`, a contradiction. -/
private theorem closure_subset_of_finite_members {𝓑 : Set (Set X)} (hB : IsBase 𝓑) [T1Space X]
    {U V : Set X} (hVU : V ⊆ U)
    (hfin : {A ∈ 𝓑 | (A ∩ V).Nonempty ∧ (A ∩ Uᶜ).Nonempty}.Finite) :
    closure V ⊆ U := by
  intro y hy
  by_contra hyU
  have hQfin : {A ∈ 𝓑 | y ∈ A}.Finite := by
    refine hfin.subset ?_
    rintro A ⟨hA𝓑, hyA⟩
    refine ⟨hA𝓑, ?_, ?_⟩
    · obtain ⟨z, hzA, hzV⟩ := mem_closure_iff.1 hy A (hB.1 A hA𝓑) hyA
      exact ⟨z, hzA, hzV⟩
    · exact ⟨y, hyA, hyU⟩
  have hWopen : IsOpen (⋂₀ {A ∈ 𝓑 | y ∈ A}) := hQfin.isOpen_sInter (fun A hA => hB.1 A hA.1)
  have hyW : y ∈ ⋂₀ {A ∈ 𝓑 | y ∈ A} := fun A hA => hA.2
  obtain ⟨z, hzW, hzV⟩ := mem_closure_iff.1 hy _ hWopen hyW
  have hzy : z ≠ y := fun h => hyU (by rw [← h]; exact hVU hzV)
  obtain ⟨𝒜, h𝒜, hsep⟩ := hB.2 {z}ᶜ isOpen_compl_singleton
    ⟨y, fun h => hzy (Set.mem_singleton_iff.1 h).symm⟩
  have hyc : y ∈ ⋃₀ 𝒜 := by
    rw [← hsep]
    exact fun h => hzy (Set.mem_singleton_iff.1 h).symm
  obtain ⟨A, hA𝒜, hyA⟩ := hyc
  have hAz : A ⊆ {z}ᶜ := by
    rw [hsep]
    exact Set.subset_sUnion_of_mem hA𝒜
  have hAQ : A ∈ {A ∈ 𝓑 | y ∈ A} := ⟨h𝒜 hA𝒜, hyA⟩
  exact (hAz (hzW A hAQ)) (Set.mem_singleton z)

/-- A regular base of a `T₁`-space makes the space regular. -/
private theorem isRegularSpace_of_isRegularBase [T1Space X] {𝓑 : Set (Set X)}
    (h𝓑 : IsRegularBase 𝓑) : IsRegularSpace X := by
  obtain ⟨hB, hreg⟩ := h𝓑
  refine ⟨inferInstance, fun x F hF hx => ?_⟩
  obtain ⟨V, hV, hVU, hfin⟩ := hreg x Fᶜ ⟨hF.isOpen_compl, hx⟩
  have hcl : closure V ⊆ Fᶜ := closure_subset_of_finite_members hB hVU hfin
  exact ⟨V, (closure V)ᶜ, hV.1, isClosed_closure.isOpen_compl, hV.2,
    fun y hy hyc => hcl hyc hy,
    Set.disjoint_iff_inter_eq_empty.1 (disjoint_compl_right_iff_subset.2 subset_closure)⟩

/-- In a regular base, only finitely many base members strictly contain a given nonempty base member. -/
private theorem finite_supersets {𝓑 : Set (Set X)} (h𝓑 : IsRegularBase 𝓑) {U : Set X}
    (hUo : IsOpen U) (hUne : U.Nonempty) : {W | W ∈ 𝓑 ∧ U ⊆ W ∧ W ≠ U}.Finite := by
  obtain ⟨x, hx⟩ := hUne
  refine (h𝓑.isPointRegularBase.2 x U ⟨hUo, hx⟩).subset ?_
  rintro W ⟨hW𝓑, hUW, hWU⟩
  refine ⟨hW𝓑, hUW hx, ?_⟩
  by_contra hno
  have hWsub : W ⊆ U := fun w hw => Classical.byContradiction fun hwU => hno ⟨w, hw, hwU⟩
  exact hWU (Set.Subset.antisymm hWsub hUW)

/-- If a nonempty base member `U` is not selected at any stage, then at stage `n` there is a strict
superset `W` of `U` among the base members not selected before stage `n`. -/
private theorem exists_notSelected_superset {𝓑 : Set (Set X)} {Bs : ℕ → Set (Set X)}
    (hBs : IsSeqOf545 𝓑 Bs) {U : Set X} (hU𝓑 : U ∈ 𝓑) (hUne : U.Nonempty) (n : ℕ)
    (hcon : ∀ k, U ∉ Bs k) :
    ∃ W, W ∈ 𝓑 ∧ U ⊆ W ∧ W ≠ U ∧ ∀ k ≤ n, W ∉ Bs k := by
  have hnot : U ∉ maximalMembers ((𝓑 \ ⋃ k ≤ n, Bs k) ∪ openSingletons X) := by
    rw [← hBs.2 n]
    exact hcon (n + 1)
  have hUmem : U ∈ (𝓑 \ ⋃ k ≤ n, Bs k) ∪ openSingletons X := by
    refine Or.inl ⟨hU𝓑, fun h => ?_⟩
    obtain ⟨k, _, hUk⟩ := Set.mem_iUnion₂.1 h
    exact hcon k hUk
  have hex : ∃ A ∈ (𝓑 \ ⋃ k ≤ n, Bs k) ∪ openSingletons X, U ⊆ A ∧ A ≠ U := by
    by_contra hno
    apply hnot
    unfold maximalMembers
    refine ⟨hUmem, fun A hA hUA => ?_⟩
    by_contra hne
    exact hno ⟨A, hA, hUA, hne⟩
  obtain ⟨A, hA, hUA, hne⟩ := hex
  rcases hA with ⟨hA𝓑, hAnot⟩ | hsing
  · exact ⟨A, hA𝓑, hUA, hne, fun k hk hAk => hAnot (Set.mem_iUnion₂.2 ⟨k, hk, hAk⟩)⟩
  · obtain ⟨_, x, rfl⟩ := mem_openSingletons_iff.1 hsing
    obtain ⟨u, hu⟩ := hUne
    have hux : u = x := hUA hu
    have hxU : x ∈ U := by rw [← hux]; exact hu
    have hsub : {x} ⊆ U := fun y hy => by
      rw [Set.mem_singleton_iff.1 hy]
      exact hxU
    exact (hne (Set.Subset.antisymm hsub hUA)).elim

/-- A nonempty base member that is never selected is contained in a never selected base member
which is strictly larger, provided the choice is made among a finite family. -/
private theorem exists_never_selected_superset {𝓑 : Set (Set X)} {Bs : ℕ → Set (Set X)}
    (h𝓑 : IsRegularBase 𝓑) (hBs : IsSeqOf545 𝓑 Bs) {U : Set X} (hU𝓑 : U ∈ 𝓑)
    (hUne : U.Nonempty) (hcon : ∀ k, U ∉ Bs k) :
    ∃ W, W ∈ 𝓑 ∧ U ⊆ W ∧ W ≠ U ∧ ∀ k, W ∉ Bs k := by
  have hUo : IsOpen U := h𝓑.1.1 U hU𝓑
  have hfin := finite_supersets h𝓑 hUo hUne
  choose g hg using fun n => exists_notSelected_superset hBs hU𝓑 hUne n hcon
  have : _root_.Finite {W | W ∈ 𝓑 ∧ U ⊆ W ∧ W ≠ U} := hfin.to_subtype
  let f : ℕ → {W | W ∈ 𝓑 ∧ U ⊆ W ∧ W ≠ U} :=
    fun n => ⟨g n, (hg n).1, (hg n).2.1, (hg n).2.2.1⟩
  obtain ⟨y, hy⟩ := _root_.Finite.exists_infinite_fiber f
  obtain ⟨hy1, hy2, hy3⟩ := y.2
  refine ⟨y.1, hy1, hy2, hy3, fun k => ?_⟩
  obtain ⟨n, hn, hkn⟩ := (Set.infinite_coe_iff.1 hy).exists_gt k
  have hgn : g n = y.1 := congrArg Subtype.val (Set.mem_singleton_iff.1 hn)
  rw [← hgn]
  exact (hg n).2.2.2 k hkn.le

/-- Every nonempty base member occurs in some term of the sequence of 5.4.5. -/
private theorem mem_seq_of_nonempty {𝓑 : Set (Set X)} {Bs : ℕ → Set (Set X)}
    (h𝓑 : IsRegularBase 𝓑) (hBs : IsSeqOf545 𝓑 Bs) {U : Set X} (hU𝓑 : U ∈ 𝓑)
    (hUne : U.Nonempty) : ∃ n, U ∈ Bs n := by
  by_contra hcon
  simp only [not_exists] at hcon
  let G : Set (Set X) := {V | V ∈ 𝓑 ∧ V.Nonempty ∧ (∀ k, V ∉ Bs k) ∧ U ⊆ V}
  have hGfin : G.Finite := by
    refine ((finite_supersets h𝓑 (h𝓑.1.1 U hU𝓑) hUne).insert U).subset ?_
    rintro V ⟨hV𝓑, _, _, hUV⟩
    by_cases hVU : V = U
    · exact Or.inl hVU
    · exact Or.inr ⟨hV𝓑, hUV, hVU⟩
  have hUG : U ∈ G := ⟨hU𝓑, hUne, hcon, subset_rfl⟩
  obtain ⟨V, hVG, hmax⟩ := Set.Finite.exists_maximal hGfin ⟨U, hUG⟩
  obtain ⟨hV𝓑, hVne, hVn, hUV⟩ := hVG
  obtain ⟨W, hW𝓑, hVW, hWV, hWn⟩ :=
    exists_never_selected_superset h𝓑 hBs hV𝓑 hVne hVn
  have hWG : W ∈ G := ⟨hW𝓑, hVne.mono hVW, hWn, hUV.trans hVW⟩
  exact hWV (le_antisymm (hmax hWG hVW) hVW)

/-- A subfamily of a locally finite family is locally finite. -/
private theorem locallyFiniteSet_mono {𝓐 𝓑' : Set (Set X)} (h : LocallyFiniteSet 𝓐)
    (hsub : 𝓑' ⊆ 𝓐) : LocallyFiniteSet 𝓑' := by
  unfold LocallyFiniteSet LocallyFiniteFamily at *
  intro x
  obtain ⟨U, hU, hfin⟩ := h x
  refine ⟨U, hU, ?_⟩
  refine Set.Finite.of_finite_image
    (f := fun s : 𝓑' => (⟨(s : Set X), hsub s.2⟩ : 𝓐)) ?_ ?_
  · refine hfin.subset ?_
    rintro _ ⟨s, hs, rfl⟩
    exact hs
  · intro a _ b _ hab
    have h2 : (a : Set X) = b := congrArg (fun t : 𝓐 => (t : Set X)) hab
    exact Subtype.ext h2

/-- A `T₁`-space with a regular base is metrizable (Nagata-Smirnov, with 5.4.5 for the σ-locally
finite decomposition of the base). -/
private theorem isMetrizable_of_t1_of_isRegularBase [T1Space X] {𝓑 : Set (Set X)}
    (h𝓑 : IsRegularBase 𝓑) : IsMetrizable X := by
  obtain ⟨Bs, hBs⟩ := exists_isSeqOf545 𝓑
  have hreg : IsRegularSpace X := isRegularSpace_of_isRegularBase h𝓑
  refine (isMetrizable_iff_isRegularSpace_and_exists_isBase_isSigmaLocallyFiniteSet X).2
    ⟨hreg, 𝓑 \ {∅}, ?_, ?_⟩
  · obtain ⟨hB, -⟩ := h𝓑
    refine ⟨fun A hA => hB.1 A hA.1, fun V hV hVne => ?_⟩
    obtain ⟨A, hA𝓑, hVA⟩ := hB.2 V hV hVne
    refine ⟨A \ {∅}, fun B hB' => ⟨hA𝓑 hB'.1, hB'.2⟩, ?_⟩
    rw [sUnion_sdiff_singleton_empty]
    exact hVA
  · refine ⟨fun n => Bs n ∩ (𝓑 \ {∅}), fun n => ?_, ?_⟩
    · exact locallyFiniteSet_mono (locallyFiniteSet_of_isSeqOf545_of_isRegularBase h𝓑 hBs n)
        Set.inter_subset_left
    · ext A
      constructor
      · intro hA
        obtain ⟨n, hn⟩ := mem_seq_of_nonempty h𝓑 hBs hA.1 (Set.ne_empty_iff_nonempty.1 hA.2)
        exact Set.mem_iUnion.2 ⟨n, hn, hA⟩
      · intro hA
        obtain ⟨n, hn⟩ := Set.mem_iUnion.1 hA
        exact hn.2

end Reverse

/-! ### Forward direction: a metrizable space has a regular base -/

section Forward

variable {X : Type u} [TopologicalSpace X]

private theorem isOpen_iff_of_metric {ρ : X → X → ℝ}
    (hτ : metricTopology ρ = ‹TopologicalSpace X›) {U : Set X} :
    IsOpen U ↔ ∀ x ∈ U, ∃ r > 0, ∀ y, ρ x y < r → y ∈ U := by
  have h := @isOpen_metricTopology_iff X ρ U
  rw [hτ] at h
  exact h

/-- Every metrizable space has a regular base and is `T₁`. -/
private theorem t1_and_isRegularBase_of_isMetrizable (hX : IsMetrizable X) :
    T1Space X ∧ ∃ 𝓑 : Set (Set X), IsRegularBase 𝓑 := by
  have hXc : IsMetrizable X := hX
  obtain ⟨ρ, hρ⟩ := hX
  obtain ⟨hm, hτ⟩ := hρ
  obtain ⟨⟨h0, hnn, hsymm, htri⟩, hzero⟩ := hm
  have hcenter : ∀ (x : X) (r : ℝ), 0 < r → x ∈ openBall ρ x r := fun x r hr => by
    show ρ x x < r
    rw [h0]
    exact hr
  have hball : ∀ (x : X) (r : ℝ), IsOpen (openBall ρ x r) := fun x r => by
    rw [isOpen_iff_of_metric hτ]
    intro y hy
    have hy' : ρ x y < r := hy
    refine ⟨r - ρ x y, by linarith, fun z hz => ?_⟩
    show ρ x z < r
    linarith [htri x y z]
  have ht1 : T1Space X := by
    refine ⟨fun x => ?_⟩
    rw [← isOpen_compl_iff, isOpen_iff_of_metric hτ]
    intro y hy
    have hyx : y ≠ x := hy
    have hpos : 0 < ρ y x := lt_of_le_of_ne (hnn y x) (fun h => hyx (hzero y x h.symm))
    refine ⟨ρ y x, hpos, fun z hz => ?_⟩
    intro hzx
    rw [Set.mem_singleton_iff] at hzx
    subst hzx
    exact lt_irrefl _ hz
  have hcov : ∀ k : ℕ, IsOpenCover (fun x : X => openBall ρ x (arhRadius k)) := fun k => by
    unfold IsOpenCover IsCover
    exact ⟨Set.eq_univ_of_forall fun x => Set.mem_iUnion.2 ⟨x, hcenter x _ (arhRadius_pos k)⟩,
      fun x => hball x _⟩
  have href : ∀ k : ℕ, ∃ (T : Type u) (V : T → Set X), IsOpenCover V ∧
      IsRefinement V (fun x : X => openBall ρ x (arhRadius k)) ∧ LocallyFiniteFamily V := by
    intro k
    obtain ⟨T, V, hV, hR, hL, -⟩ :=
      exists_openRefinement_locallyFinite_sigmaDiscrete hXc _ (hcov k)
    exact ⟨T, V, hV, hR, hL⟩
  choose T V hVo hVr hVl using href
  -- every point of an open set lies in a member of the base inside that set
  have hsmall : ∀ W : Set X, IsOpen W → ∀ y ∈ W,
      ∃ A ∈ ⋃ k, Set.range (V k), y ∈ A ∧ A ⊆ W := by
    intro W hW y hy
    obtain ⟨r, hr, hWr⟩ := (isOpen_iff_of_metric hτ).1 hW y hy
    obtain ⟨N, hN⟩ := exists_arhRadius_lt (half_pos hr)
    have hc : (⋃ t, V N t) = univ := (hVo N).1
    have hyc : y ∈ ⋃ t, V N t := by
      rw [hc]
      exact Set.mem_univ y
    obtain ⟨t, hyt⟩ := Set.mem_iUnion.1 hyc
    obtain ⟨x, hx⟩ := hVr N t
    refine ⟨V N t, Set.mem_iUnion.2 ⟨N, Set.mem_range.2 ⟨t, rfl⟩⟩, hyt, fun z hz => hWr z ?_⟩
    have h1 : ρ x y < arhRadius N := hx hyt
    have h2 : ρ x z < arhRadius N := hx hz
    have h3 := htri y x z
    have h4 := hsymm y x
    linarith
  have hBase : IsBase (⋃ k, Set.range (V k)) := by
    refine And.intro ?_ ?_
    · intro A hA
      obtain ⟨k, hk⟩ := Set.mem_iUnion.1 hA
      obtain ⟨t, rfl⟩ := Set.mem_range.1 hk
      exact (hVo k).2 t
    · intro W hW _
      refine ⟨{A | A ∈ ⋃ k, Set.range (V k) ∧ A ⊆ W}, fun A hA => hA.1, ?_⟩
      apply Set.Subset.antisymm
      · intro y hy
        obtain ⟨A, hA, hyA, hAW⟩ := hsmall W hW y hy
        exact Set.mem_sUnion.2 ⟨A, ⟨hA, hAW⟩, hyA⟩
      · intro y hy
        obtain ⟨A, hA, hyA⟩ := Set.mem_sUnion.1 hy
        exact hA.2 hyA
  have hReg : IsRegularBase (⋃ k, Set.range (V k)) := by
    refine And.intro hBase ?_
    intro x U hU
    obtain ⟨hUo, hxU⟩ := hU
    obtain ⟨r, hr, hUr⟩ := (isOpen_iff_of_metric hτ).1 hUo x hxU
    obtain ⟨N, hN⟩ := exists_arhRadius_lt (by linarith : (0 : ℝ) < r / 4)
    have hlf : ∀ (k : ℕ) (y : X), ∃ W : Set X, IsNbhd y W ∧ {s | (W ∩ V k s).Nonempty}.Finite :=
      fun k y => hVl k y
    choose Wn hWn using hlf
    set Vn : Set X := openBall ρ x (r / 2) ∩ ⋂ k ∈ Finset.range N, Wn k x with hVn
    have hVn_open : IsOpen Vn :=
      (hball x (r / 2)).inter (isOpen_biInter_finset fun k _ => (hWn k x).1.1)
    have hxVn : x ∈ Vn := by
      refine ⟨?_, Set.mem_iInter₂.2 fun k _ => (hWn k x).1.2⟩
      show ρ x x < r / 2
      rw [h0]
      exact half_pos hr
    have hVnU : Vn ⊆ U := by
      intro y hy
      have hy1 : ρ x y < r / 2 := hy.1
      exact hUr y (by linarith)
    have hfinU : (⋃ k ∈ Finset.range N, (V k) '' {t | (Wn k x ∩ V k t).Nonempty}).Finite := by
      refine Set.Finite.biUnion (Finset.finite_toSet (Finset.range N)) fun k _ => ?_
      exact (hWn k x).2.image _
    refine ⟨Vn, And.intro hVn_open hxVn, hVnU, ?_⟩
    refine hfinU.subset ?_
    rintro A ⟨hA, hAV, hAU⟩
    obtain ⟨k, hk⟩ := Set.mem_iUnion.1 hA
    obtain ⟨t, rfl⟩ := Set.mem_range.1 hk
    by_cases hkN : k < N
    · obtain ⟨z, hzA, hzV⟩ := hAV
      have hzW : z ∈ Wn k x := Set.mem_iInter₂.1 hzV.2 k (Finset.mem_range.2 hkN)
      exact Set.mem_iUnion₂.2 ⟨k, Finset.mem_range.2 hkN,
        Set.mem_image_of_mem _ (show t ∈ {t | (Wn k x ∩ V k t).Nonempty} from ⟨z, hzW, hzA⟩)⟩
    · exfalso
      have hkN' : N ≤ k := not_lt.1 hkN
      obtain ⟨p, hpA, hpV⟩ := hAV
      obtain ⟨q, hqA, hqU⟩ := hAU
      have hp1 : ρ x p < r / 2 := hpV.1
      have hq1 : r ≤ ρ x q := by
        by_contra h
        exact hqU (hUr q (not_le.1 h))
      obtain ⟨z, hz⟩ := hVr k t
      have hpz : ρ z p < arhRadius k := hz hpA
      have hqz : ρ z q < arhRadius k := hz hqA
      have hrad : arhRadius k < r / 4 := lt_of_le_of_lt (arhRadius_le hkN') hN
      have h5 := htri x p q
      have h6 := htri p z q
      have h7 := hsymm p z
      linarith
  exact ⟨ht1, _, hReg⟩

end Forward

/-- Engelking 5.4.6 (the Arhangel'skiĭ metrization theorem). A topological space is metrizable exactly when
it is a `T₁`-space and has a regular base. -/
theorem isMetrizable_iff_t1_and_exists_isRegularBase (X : Type u) [TopologicalSpace X] :
    IsMetrizable X ↔ (T1Space X ∧ ∃ 𝓑 : Set (Set X), IsRegularBase 𝓑) := by
  constructor
  · intro hX
    exact t1_and_isRegularBase_of_isMetrizable hX
  · rintro ⟨ht1, 𝓑, h𝓑⟩
    have := ht1
    exact isMetrizable_of_t1_of_isRegularBase h𝓑

end Engelking
