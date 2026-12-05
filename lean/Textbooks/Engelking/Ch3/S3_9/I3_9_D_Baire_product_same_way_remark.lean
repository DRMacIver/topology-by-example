import Engelking.Glossary.Ch3

open Set Topology
namespace Engelking

universe u

/-! Helper material for the two statements below.

The common core is a Kuratowski-Ulam type argument: for open dense sets `G n` in `X × Y`, one builds
(for each level `n`) a maximal family of boxes `q.1 × q.2 ⊆ G n` with pairwise disjoint first coordinates,
refining the previous level. The Baire property of `X` gives a point `x` lying in one box of every level;
the chain of second coordinates is then nested, and a nested-sequence property of `Y` gives `y`.
The nested-sequence property is supplied by countable compactness (first statement) or by pseudocompactness
(second statement). -/

/-- Boxes `q = (U, V)` inside `G`, nested in `p`, with pairwise disjoint first coordinates. -/
private def boxFamily {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] (G : Set (X × Y))
    (p : Set X × Set Y) : Set (Set (Set X × Set Y)) :=
  {M | (∀ q ∈ M, IsOpen q.1 ∧ q.1.Nonempty ∧ IsOpen q.2 ∧ q.2.Nonempty ∧ q.1 ⊆ p.1 ∧
        closure q.2 ⊆ p.2 ∧ q.1 ×ˢ q.2 ⊆ G) ∧
      (∀ q ∈ M, ∀ q' ∈ M, q ≠ q' → Disjoint q.1 q'.1)}

/-- Zorn's lemma: a maximal box family exists. -/
private theorem exists_maximal_boxFamily {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (G : Set (X × Y)) (p : Set X × Set Y) :
    ∃ M, Maximal (· ∈ boxFamily G p) M := by
  apply zorn_subset
  intro c hc hch
  refine ⟨⋃₀ c, ?_, fun s hs => Set.subset_sUnion_of_mem hs⟩
  refine ⟨fun q hq => ?_, fun q hq q' hq' hne => ?_⟩
  · obtain ⟨M, hMc, hqM⟩ := Set.mem_sUnion.1 hq
    exact (hc hMc).1 q hqM
  · obtain ⟨M, hMc, hqM⟩ := Set.mem_sUnion.1 hq
    obtain ⟨M', hM'c, hq'M'⟩ := Set.mem_sUnion.1 hq'
    rcases hch.total hMc hM'c with h | h
    · exact (hc hM'c).2 q (h hqM) q' hq'M' hne
    · exact (hc hMc).2 q hqM q' (h hq'M') hne

/-- A maximal box family in an open dense set has first coordinates dense in every open set inside the
first coordinate of `p` (the second coordinate of `p` being nonempty open). -/
private theorem dense_proj_of_boxFamily {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {G : Set (X × Y)} (hGo : IsOpen G) (hGd : Dense G)
    (hreg : ∀ {y : Y} {N : Set Y}, IsOpen N → y ∈ N → ∃ M : Set Y, IsOpen M ∧ y ∈ M ∧ closure M ⊆ N)
    {p : Set X × Set Y} {M : Set (Set X × Set Y)} (hM : Maximal (· ∈ boxFamily G p) M)
    {W : Set X} (hW : IsOpen W) (hWne : W.Nonempty) (hWp : W ⊆ p.1)
    (hV : IsOpen p.2) (hVne : p.2.Nonempty) :
    ∃ q ∈ M, (W ∩ q.1).Nonempty := by
  by_contra hcon
  obtain ⟨⟨x, y⟩, hzWV, hzG⟩ := hGd.inter_open_nonempty (W ×ˢ p.2) (hW.prod hV) (hWne.prod hVne)
  obtain ⟨hxW, hyV⟩ := hzWV
  obtain ⟨A', B', hA', hB', hxA', hyB', hsub⟩ := isOpen_prod_iff.1 hGo x y hzG
  have hU0 : IsOpen (A' ∩ W) := hA'.inter hW
  have hV0 : IsOpen (B' ∩ p.2) := hB'.inter hV
  obtain ⟨M', hM'o, hyM', hM'cl⟩ := hreg (y := y) hV0 ⟨hyB', hyV⟩
  have hqprops : IsOpen (A' ∩ W) ∧ (A' ∩ W).Nonempty ∧ IsOpen M' ∧ M'.Nonempty ∧ (A' ∩ W) ⊆ p.1 ∧
      closure M' ⊆ p.2 ∧ (A' ∩ W) ×ˢ M' ⊆ G := by
    refine ⟨hU0, ⟨x, hxA', hxW⟩, hM'o, ⟨y, hyM'⟩, fun z hz => hWp hz.2, fun z hz => (hM'cl hz).2, ?_⟩
    intro z hz
    exact hsub (Set.mk_mem_prod hz.1.1 (hM'cl (subset_closure hz.2)).1)
  have hins : insert (A' ∩ W, M') M ∈ boxFamily G p := by
    refine ⟨fun r hr => ?_, fun r hr r' hr' hne => ?_⟩
    · rcases hr with rfl | hr1
      · exact hqprops
      · exact hM.1.1 r hr1
    · rcases hr with rfl | hr1 <;> rcases hr' with rfl | hr2
      · exact absurd rfl hne
      · exact Set.disjoint_left.2 fun a ha ha' => hcon ⟨r', hr2, a, ha.2, ha'⟩
      · exact Set.disjoint_left.2 fun a ha ha' => hcon ⟨r, hr1, a, ha'.2, ha⟩
      · exact hM.1.2 r hr1 r' hr2 hne
  have hqM : (A' ∩ W, M') ∈ M :=
    hM.2 hins (Set.subset_insert _ _) (Set.mem_insert _ _)
  exact hcon ⟨(A' ∩ W, M'), hqM, x, hxW, hxA', hxW⟩

/-- Regularity gives small closed neighbourhoods. -/
private theorem sep_of_regular {Y : Type u} [TopologicalSpace Y] (hY : IsRegularSpace Y)
    {y : Y} {N : Set Y} (hN : IsOpen N) (hy : y ∈ N) :
    ∃ M : Set Y, IsOpen M ∧ y ∈ M ∧ closure M ⊆ N := by
  obtain ⟨_, hsep⟩ := hY
  obtain ⟨U₁, U₂, h₁, h₂, hyU₁, hF, hdisj⟩ := hsep y Nᶜ hN.isClosed_compl (fun h => h hy)
  have hD : Disjoint U₁ U₂ := Set.disjoint_iff_inter_eq_empty.2 hdisj
  have hsub : closure U₁ ⊆ U₂ᶜ :=
    closure_minimal (fun z hz hz2 => Set.disjoint_left.1 hD hz hz2) h₂.isClosed_compl
  exact ⟨U₁, h₁, hyU₁, hsub.trans (compl_subset_comm.1 hF)⟩

/-- Complete regularity gives small closed neighbourhoods. -/
private theorem sep_of_tychonoff {Y : Type u} [TopologicalSpace Y] (hY : IsTychonoff Y)
    {y : Y} {N : Set Y} (hN : IsOpen N) (hy : y ∈ N) :
    ∃ M : Set Y, IsOpen M ∧ y ∈ M ∧ closure M ⊆ N := by
  obtain ⟨_, hT⟩ := hY
  obtain ⟨f, hfc, hf0, hf1⟩ := hT y Nᶜ hN.isClosed_compl (fun h => h hy)
  have hgc : Continuous (fun z => ((f z : unitInterval) : ℝ)) := continuous_subtype_val.comp hfc
  have hMo : IsOpen ((fun z => ((f z : unitInterval) : ℝ)) ⁻¹' Iio (1 / 2)) :=
    isOpen_Iio.preimage hgc
  have hcl : closure ((fun z => ((f z : unitInterval) : ℝ)) ⁻¹' Iio (1 / 2)) ⊆
      (fun z => ((f z : unitInterval) : ℝ)) ⁻¹' Iic (1 / 2) :=
    closure_minimal (fun z (hz : ((f z : unitInterval) : ℝ) < 1 / 2) => le_of_lt hz)
      (isClosed_Iic.preimage hgc)
  refine ⟨_, hMo, ?_, fun z hz => ?_⟩
  · show ((f y : unitInterval) : ℝ) < 1 / 2
    rw [hf0]
    norm_num
  · by_contra hzN
    have h1 : ((f z : unitInterval) : ℝ) = 1 := by
      rw [hf1 z hzN]
      norm_num
    have hle : ((f z : unitInterval) : ℝ) ≤ 1 / 2 := hcl hz
    rw [h1] at hle
    norm_num at hle

/-- Countable compactness gives the nested-sequence property. -/
private theorem nested_of_countablyCompact {Y : Type u} [TopologicalSpace Y] (hc : CountablyCompactSpace Y)
    (V : ℕ → Set Y) (hVne : ∀ n, (V n).Nonempty)
    (hVc : ∀ n, closure (V (n + 1)) ⊆ V n) : ∃ y, ∀ n, y ∈ V n := by
  have hanti : Antitone (fun n => closure (V n)) :=
    antitone_nat_of_succ_le (fun n => fun z hz => subset_closure (hVc n hz))
  have hmono : Monotone (fun n => (closure (V n))ᶜ) := fun a b hab => compl_subset_compl.2 (hanti hab)
  have hy : ∃ y, ∀ n, y ∈ closure (V n) := by
    by_contra hne
    push Not at hne
    have hcov : (univ : Set Y) ⊆ ⋃ n, (closure (V n))ᶜ := fun y _ => mem_iUnion.2 (hne y)
    obtain ⟨i, hi⟩ := (isCountablyCompact_univ_iff.2 hc).elim_directed_cover
      (fun n => (closure (V n))ᶜ) (fun n => isClosed_closure.isOpen_compl) hcov hmono.directed_le
    obtain ⟨z, hz⟩ := hVne i
    exact hi (mem_univ z) (subset_closure hz)
  obtain ⟨y, hy⟩ := hy
  exact ⟨y, fun n => hVc n (hy (n + 1))⟩

/-- Pseudocompactness gives the nested-sequence property, by a locally finite bump-function sum. -/
private theorem nested_of_pseudocompact {Y : Type u} [TopologicalSpace Y] (hY : IsPseudocompactSpace Y)
    (V : ℕ → Set Y) (hVo : ∀ n, IsOpen (V n)) (hVne : ∀ n, (V n).Nonempty)
    (hVc : ∀ n, closure (V (n + 1)) ⊆ V n) : ∃ y, ∀ n, y ∈ V n := by
  obtain ⟨htyc, hbd⟩ := hY
  have hanti : Antitone V :=
    antitone_nat_of_succ_le (fun n => fun z hz => hVc n (subset_closure hz))
  have hclos : ∃ y, ∀ n, y ∈ closure (V n) := by
    by_contra hne
    push Not at hne
    choose a ha using hVne
    have hbump : ∀ n, ∃ g : Y → ℝ, Continuous g ∧ (∀ z, 0 ≤ g z) ∧ g (a n) = 1 ∧
        ∀ z, z ∉ V n → g z = 0 := by
      intro n
      obtain ⟨f, hfc, hf0, hf1⟩ := htyc.2 (a n) (V n)ᶜ (hVo n).isClosed_compl (fun h => h (ha n))
      refine ⟨fun z => 1 - ((f z : unitInterval) : ℝ), continuous_const.sub
        (continuous_subtype_val.comp hfc), fun z => sub_nonneg.2 (f z).2.2, ?_, fun z hz => ?_⟩
      · simp [hf0]
      · simp [hf1 z hz]
    choose g hgc hg0 hg1 hgz using hbump
    have hvan : ∀ m y, y ∉ closure (V m) → ∀ k, m ≤ k → g k y = 0 := by
      intro m y hy k hk
      exact hgz k y (fun hyk => hy (subset_closure (hanti hk hyk)))
    have hsum : ∀ y, Summable (fun n : ℕ => ((n : ℝ) + 1) * g n y) := by
      intro y
      obtain ⟨m, hym⟩ := hne y
      refine summable_of_ne_finset_zero (s := Finset.range m) (fun k hk => ?_)
      rw [hvan m y hym k (not_lt.1 (fun h => hk (Finset.mem_range.2 h))), mul_zero]
    obtain ⟨Φ, hΦ⟩ : ∃ Φ : Y → ℝ, ∀ z, Φ z = ∑' n : ℕ, ((n : ℝ) + 1) * g n z := ⟨_, fun z => rfl⟩
    have hΦc : Continuous Φ := by
      rw [continuous_iff_continuousAt]
      intro y
      obtain ⟨m, hym⟩ := hne y
      have hev : (fun z => ∑ k ∈ Finset.range m, ((k : ℝ) + 1) * g k z) =ᶠ[nhds y] Φ := by
        filter_upwards [isClosed_closure.isOpen_compl.mem_nhds hym] with z hz
        rw [hΦ, tsum_eq_sum (s := Finset.range m) (fun k hk => ?_)]
        rw [hvan m z hz k (not_lt.1 (fun h => hk (Finset.mem_range.2 h))), mul_zero]
      exact (continuous_finsetSum _ fun k _ => continuous_const.mul (hgc k)).continuousAt.congr hev
    obtain ⟨C, hC⟩ := (isBoundedFunction_iff.1 (hbd Φ hΦc)).1
    obtain ⟨n, hn⟩ := exists_nat_gt C
    have hle : ((n : ℝ) + 1) ≤ Φ (a n) := by
      have h := le_hasSum (hsum (a n)).hasSum n (fun j _ => mul_nonneg (by positivity) (hg0 j (a n)))
      rw [hΦ]
      simp only [hg1 n, mul_one] at h
      exact h
    have hCle : Φ (a n) ≤ C := hC (Set.mem_range_self (a n))
    linarith
  obtain ⟨y, hy⟩ := hclos
  exact ⟨y, fun n => hVc n (hy (n + 1))⟩

/-- The core Kuratowski-Ulam type argument: a Baire space `X` times a space `Y` in which
decreasing sequences of nonempty open sets (with closure chain) have a common point, and which is
regular, is a Baire space. -/
private theorem baire_prod_of_chain {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hXb : BaireSpace X)
    (hreg : ∀ {y : Y} {N : Set Y}, IsOpen N → y ∈ N → ∃ M : Set Y, IsOpen M ∧ y ∈ M ∧ closure M ⊆ N)
    (hchain : ∀ V : ℕ → Set Y, (∀ n, IsOpen (V n)) → (∀ n, (V n).Nonempty) →
      (∀ n, closure (V (n + 1)) ⊆ V n) → ∃ y, ∀ n, y ∈ V n) :
    BaireSpace (X × Y) := by
  refine ⟨fun G hGo hGd => ?_⟩
  rw [dense_iff_inter_open]
  intro W hW hWne
  obtain ⟨⟨w1, w2⟩, hw⟩ := hWne
  obtain ⟨A, B, hA, hB, hwA, hwB, hABW⟩ := isOpen_prod_iff.1 hW w1 w2 hw
  have hAne : A.Nonempty := ⟨w1, hwA⟩
  have hBne : B.Nonempty := ⟨w2, hwB⟩
  have hMxex : ∀ (G : Set (X × Y)) (p : Set X × Set Y), ∃ M, Maximal (· ∈ boxFamily G p) M :=
    fun G p => exists_maximal_boxFamily G p
  choose Mx hMx using hMxex
  obtain ⟨F, hF0, hFs⟩ : ∃ F : ℕ → Set (Set X × Set Y), F 0 = Mx (G 0) (A, B) ∧
      ∀ n, F (n + 1) = ⋃ p ∈ F n, Mx (G (n + 1)) p :=
    ⟨fun n => Nat.rec (motive := fun _ => Set (Set X × Set Y)) (Mx (G 0) (A, B))
      (fun k Fk => ⋃ p ∈ Fk, Mx (G (k + 1)) p) n, rfl, fun n => rfl⟩
  -- Properties of the levels: boxes are open, inside `G n`, and disjoint at each level.
  have hP12 : ∀ n, (∀ q ∈ F n, IsOpen q.1 ∧ q.1.Nonempty ∧ IsOpen q.2 ∧ q.2.Nonempty ∧
      q.1 ×ˢ q.2 ⊆ G n) ∧ (∀ q ∈ F n, ∀ q' ∈ F n, q ≠ q' → Disjoint q.1 q'.1) := by
    intro n
    induction n with
    | zero =>
      rw [hF0]
      refine ⟨fun q hq => ?_, (hMx (G 0) (A, B)).1.2⟩
      obtain ⟨h1, h2, h3, h4, -, -, h7⟩ := (hMx (G 0) (A, B)).1.1 q hq
      exact ⟨h1, h2, h3, h4, h7⟩
    | succ k ih =>
      rw [hFs k]
      refine ⟨fun q hq => ?_, fun q hq q' hq' hne => ?_⟩
      · obtain ⟨p, -, hqp⟩ := Set.mem_iUnion₂.1 hq
        obtain ⟨h1, h2, h3, h4, -, -, h7⟩ := (hMx (G (k + 1)) p).1.1 q hqp
        exact ⟨h1, h2, h3, h4, h7⟩
      · obtain ⟨p, hpF, hqp⟩ := Set.mem_iUnion₂.1 hq
        obtain ⟨p', hpF', hq'p'⟩ := Set.mem_iUnion₂.1 hq'
        by_cases hpp : p = p'
        · subst hpp
          exact (hMx (G (k + 1)) p).1.2 q hqp q' hq'p' hne
        · obtain ⟨-, -, -, -, h5, -, -⟩ := (hMx (G (k + 1)) p).1.1 q hqp
          obtain ⟨-, -, -, -, h5', -, -⟩ := (hMx (G (k + 1)) p').1.1 q' hq'p'
          exact Disjoint.mono h5 h5' (ih.2 p hpF p' hpF' hpp)
  -- Density of first coordinates of level `n` inside every open subset of `A`.
  have hP3 : ∀ n, ∀ W' : Set X, IsOpen W' → W' ⊆ A → W'.Nonempty →
      ∃ q ∈ F n, (W' ∩ q.1).Nonempty := by
    intro n
    induction n with
    | zero =>
      intro W' hW' hW'A hW'ne
      rw [hF0]
      exact dense_proj_of_boxFamily (hGo 0) (hGd 0) hreg (hMx (G 0) (A, B)) hW' hW'ne hW'A hB hBne
    | succ k ih =>
      intro W' hW' hW'A hW'ne
      obtain ⟨p, hpF, hWp⟩ := ih W' hW' hW'A hW'ne
      obtain ⟨hp1o, -, hp2o, hp2ne, -⟩ := (hP12 k).1 p hpF
      obtain ⟨q, hqM, hq⟩ := dense_proj_of_boxFamily (hGo (k + 1)) (hGd (k + 1)) hreg
        (hMx (G (k + 1)) p) (hW'.inter hp1o) hWp Set.inter_subset_right hp2o hp2ne
      refine ⟨q, ?_, hq.mono (fun z (hz : z ∈ (W' ∩ p.1) ∩ q.1) => (⟨hz.1.1, hz.2⟩ : z ∈ W' ∩ q.1))⟩
      rw [hFs k]
      exact Set.mem_iUnion₂.2 ⟨p, hpF, hqM⟩
  -- Baire property of `X`.
  obtain ⟨H, hH⟩ : ∃ H : ℕ → Set X, ∀ n, H n = (⋃ q ∈ F n, q.1) ∪ (closure A)ᶜ := ⟨_, fun n => rfl⟩
  have hHo : ∀ n, IsOpen (H n) := by
    intro n
    rw [hH]
    exact (isOpen_biUnion fun q hq => ((hP12 n).1 q hq).1).union isClosed_closure.isOpen_compl
  have hHd : ∀ n, Dense (H n) := by
    intro n
    rw [dense_iff_inter_open]
    intro U hU hUne
    by_cases hc : ∃ w ∈ U, w ∉ closure A
    · obtain ⟨w, hwU, hwc⟩ := hc
      refine ⟨w, hwU, ?_⟩
      rw [hH]
      exact Or.inr hwc
    · push Not at hc
      obtain ⟨w0, hw0⟩ := hUne
      obtain ⟨z, hzU, hzA⟩ := mem_closure_iff.1 (hc w0 hw0) U hU hw0
      obtain ⟨q, hqF, z', hz'⟩ := hP3 n (U ∩ A) (hU.inter hA) Set.inter_subset_right
        ⟨z, hzU, hzA⟩
      refine ⟨z', hz'.1.1, ?_⟩
      rw [hH]
      exact Or.inl (Set.mem_iUnion₂.2 ⟨q, hqF, hz'.2⟩)
  have hD : Dense (⋂ n, H n) := dense_iInter_of_isOpen hHo hHd
  obtain ⟨x, hxA, hxH⟩ := hD.inter_open_nonempty A hA hAne
  have hxO : ∀ n, ∃ q ∈ F n, x ∈ q.1 := by
    intro n
    have hx := Set.mem_iInter.1 hxH n
    rw [hH] at hx
    rcases hx with hx | hx
    · obtain ⟨q, hqF, hxq⟩ := Set.mem_iUnion₂.1 hx
      exact ⟨q, hqF, hxq⟩
    · exact (hx (subset_closure hxA)).elim
  choose q hqF hxq using hxO
  -- The second coordinates form a nested chain of open sets.
  have hchainq : ∀ n, closure (q (n + 1)).2 ⊆ (q n).2 := by
    intro n
    have hmem : q (n + 1) ∈ ⋃ p ∈ F n, Mx (G (n + 1)) p := by
      rw [← hFs n]
      exact hqF (n + 1)
    obtain ⟨p, hpF, hqp⟩ := Set.mem_iUnion₂.1 hmem
    obtain ⟨-, -, -, -, h5, h6, -⟩ := (hMx (G (n + 1)) p).1.1 _ hqp
    have hpeq : p = q n := by
      by_contra hne
      exact Set.disjoint_left.1 ((hP12 n).2 p hpF (q n) (hqF n) hne) (h5 (hxq (n + 1))) (hxq n)
    rw [hpeq] at h6
    exact h6
  obtain ⟨y, hy⟩ := hchain (fun n => (q n).2)
    (fun n => ((hP12 n).1 (q n) (hqF n)).2.2.1)
    (fun n => ((hP12 n).1 (q n) (hqF n)).2.2.2.1)
    (fun n => hchainq n)
  have hyB : y ∈ B := by
    have hq0 : q 0 ∈ Mx (G 0) (A, B) := by
      rw [← hF0]
      exact hqF 0
    obtain ⟨-, -, -, -, -, h6, -⟩ := (hMx (G 0) (A, B)).1.1 _ hq0
    exact h6 (subset_closure (hy 0))
  refine ⟨(x, y), ?_, Set.mem_iInter.2 fun n => ?_⟩
  · exact hABW (Set.mk_mem_prod hxA hyB)
  · exact ((hP12 n).1 (q n) (hqF n)).2.2.2.2 (Set.mk_mem_prod (hxq n) (hy n))

/-- Engelking 3.9.D.Baire-product-same-way-remark. If `X` is a Baire space and `Y` is a regular countably compact
space, then the product `X × Y` is a Baire space. -/
theorem isBaireSpace_prod_of_regular_countablyCompact {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsBaireSpace X) (hY : IsRegularSpace Y) (hYc : IsCountablyCompactSpace Y) :
    IsBaireSpace (X × Y) := by
  have hc : CountablyCompactSpace Y := (isCountablyCompactSpace_iff.1 hYc).2
  exact isBaireSpace_iff_baireSpace.2 (baire_prod_of_chain (isBaireSpace_iff_baireSpace.1 hX)
    (fun hN hy => sep_of_regular hY hN hy)
    (fun V _ hVne hVc => nested_of_countablyCompact hc V hVne hVc))

/-- Engelking 3.9.D.Baire-product-same-way-remark. If `X` is a Baire space and `Y` is a pseudocompact space, then
the product `X × Y` is a Baire space. -/
theorem isBaireSpace_prod_of_pseudocompact {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsBaireSpace X) (hY : IsPseudocompactSpace Y) :
    IsBaireSpace (X × Y) := by
  obtain ⟨hTY, hbd⟩ := hY
  have hY' : IsPseudocompactSpace Y := ⟨hTY, hbd⟩
  exact isBaireSpace_iff_baireSpace.2 (baire_prod_of_chain (isBaireSpace_iff_baireSpace.1 hX)
    (fun hN hy => sep_of_tychonoff hTY hN hy)
    (fun V hVo hVne hVc => nested_of_pseudocompact hY' V hVo hVne hVc))

end Engelking
