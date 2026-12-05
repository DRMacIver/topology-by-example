import Engelking.Glossary.Ch3
open Set Topology Filter
namespace Engelking

universe u

/-! Auxiliary facts about `βN`. For `S ⊆ ℕ` write `KC S` for the closure of the image of `S`
in `βN`. A sequence in `βN` that converges to `p` and avoids `p` is impossible: we split the
terms into two parity classes, each carried by a set that is disjoint from the other. -/

/-- The closure in `βN` of the image of `S ⊆ ℕ`. -/
private def KC (S : Set ℕ) : Set (StoneCech ℕ) := closure (stoneCechUnit '' S)

private theorem isClosed_KC (S : Set ℕ) : IsClosed (KC S) := isClosed_closure

private theorem KC_mono {S T : Set ℕ} (h : S ⊆ T) : KC S ⊆ KC T :=
  closure_mono (image_mono h)

/-- Disjoint subsets of `ℕ` have disjoint traces in `βN`, by extending the indicator function. -/
private theorem disjoint_KC {S T : Set ℕ} (h : Disjoint S T) : Disjoint (KC S) (KC T) := by
  classical
  have hg : Continuous (fun n : ℕ => if n ∈ S then (1 : unitInterval) else 0) :=
    continuous_of_discreteTopology
  have hF : Continuous (stoneCechExtend hg) := continuous_stoneCechExtend hg
  have hS : KC S ⊆ {x | stoneCechExtend hg x = 1} := by
    apply closure_minimal
    · rintro _ ⟨n, hn, rfl⟩
      simp [stoneCechExtend_stoneCechUnit, hn]
    · exact isClosed_eq hF continuous_const
  have hT : KC T ⊆ {x | stoneCechExtend hg x = 0} := by
    apply closure_minimal
    · rintro _ ⟨n, hn, rfl⟩
      have hnS : n ∉ S := fun hnS => Set.disjoint_left.1 h hnS hn
      simp [stoneCechExtend_stoneCechUnit, hnS]
    · exact isClosed_eq hF continuous_const
  refine Set.disjoint_left.2 fun x hx hx' => ?_
  have h1 : stoneCechExtend hg x = 1 := hS hx
  have h0 : stoneCechExtend hg x = 0 := hT hx'
  rw [h1] at h0
  exact one_ne_zero h0

/-- If `x ∈ KC B` and `x ∉ KC C`, then `x ∈ KC (B \ C)`. -/
private theorem mem_KC_sdiff {B C : Set ℕ} {x : StoneCech ℕ} (hB : x ∈ KC B) (hC : x ∉ KC C) :
    x ∈ KC (B \ C) := by
  unfold KC at hB hC ⊢
  rw [mem_closure_iff]
  intro o ho hxo
  obtain ⟨y, ⟨hyo, hyc⟩, hyB⟩ := mem_closure_iff.1 hB (o ∩ (closure (stoneCechUnit '' C))ᶜ)
    (ho.inter isClosed_closure.isOpen_compl) ⟨hxo, hC⟩
  obtain ⟨n, hn, rfl⟩ := hyB
  exact ⟨stoneCechUnit n, hyo, n, ⟨hn, fun hnC => hyc (subset_closure ⟨n, hnC, rfl⟩)⟩, rfl⟩

/-- Two distinct points of `βN` are separated: some `B ⊆ ℕ` has `x ∈ KC B` and `p ∉ KC B`. -/
private theorem exists_KC_sep {p x : StoneCech ℕ} (hxp : x ≠ p) :
    ∃ B : Set ℕ, x ∈ KC B ∧ p ∉ KC B := by
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := p)) (isClosed_singleton (x := x))
    (Set.disjoint_singleton.2 hxp.symm)
  have hfp : f p = 0 := hf0 (Set.mem_singleton p)
  have hfx : f x = 1 := hf1 (Set.mem_singleton x)
  refine ⟨{n | 1 / 2 < f (stoneCechUnit n)}, ?_, ?_⟩
  · unfold KC
    rw [mem_closure_iff]
    intro o ho hxo
    have hU : IsOpen {y : StoneCech ℕ | 1 / 2 < f y} := isOpen_lt continuous_const f.continuous
    have hxU : x ∈ {y : StoneCech ℕ | 1 / 2 < f y} := by
      show 1 / 2 < f x
      rw [hfx]
      norm_num
    have hdense : Dense (Set.range (stoneCechUnit : ℕ → StoneCech ℕ)) := denseRange_stoneCechUnit
    obtain ⟨y, hyR, hy⟩ := hdense.exists_mem_open (ho.inter hU) ⟨x, hxo, hxU⟩
    obtain ⟨n, rfl⟩ := hyR
    exact ⟨stoneCechUnit n, hy.1, n, hy.2, rfl⟩
  · intro hp
    have hsub : KC {n | 1 / 2 < f (stoneCechUnit n)} ⊆ {y | 1 / 2 ≤ f y} := by
      unfold KC
      apply closure_minimal
      · rintro _ ⟨n, hn, rfl⟩
        exact le_of_lt (show (1 : ℝ) / 2 < f (stoneCechUnit n) from hn)
      · exact isClosed_le continuous_const f.continuous
    have h2 : (1 : ℝ) / 2 ≤ f p := hsub hp
    rw [hfp] at h2
    norm_num at h2

/-- No sequence of points of `βN` different from `p` converges to `p`. -/
private theorem not_tendsto_of_ne (p : StoneCech ℕ) (v : ℕ → StoneCech ℕ) (hv : ∀ n, v n ≠ p) :
    ¬ Tendsto v atTop (𝓝 p) := by
  intro hconv
  have hgen : ∀ S : Set ℕ, p ∉ KC S → ∃ N : ℕ, ∀ m, N ≤ m → v m ∉ KC S := by
    intro S hS
    have h1 : ∀ᶠ m in atTop, v m ∈ (KC S)ᶜ :=
      hconv.eventually ((isClosed_KC S).isOpen_compl.mem_nhds hS)
    obtain ⟨N, hN⟩ := eventually_atTop.1 h1
    exact ⟨N, fun m hm => hN m hm⟩
  choose B hBx hBp using fun n => exists_KC_sep (hv n)
  choose N hN using fun k => hgen (B k) (hBp k)
  -- an increasing index sequence along which later terms avoid earlier traces
  obtain ⟨φ, hφs⟩ : ∃ φ : ℕ → ℕ, ∀ i, φ (i + 1) = max (N (φ i)) (φ i + 1) :=
    ⟨fun i => Nat.rec (motive := fun _ => ℕ) 0 (fun _ a => max (N a) (a + 1)) i, fun i => rfl⟩
  have hφmono : StrictMono φ := strictMono_nat_of_lt_succ fun i => by
    rw [hφs i]
    exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)
  have hNφ : ∀ i, N (φ i) ≤ φ (i + 1) := fun i => by
    rw [hφs i]
    exact le_max_left _ _
  have hfar : ∀ i' i, i' < i → v (φ i) ∉ KC (B (φ i')) := fun i' i hlt =>
    hN (φ i') (φ i) (le_trans (hNφ i') (hφmono.monotone (Nat.succ_le_of_lt hlt)))
  obtain ⟨A, hA⟩ : ∃ A : ℕ → Set ℕ, ∀ i, A i = B (φ i) \ ⋃ i' ∈ Set.Iio i, B (φ i') :=
    ⟨fun i => B (φ i) \ ⋃ i' ∈ Set.Iio i, B (φ i'), fun i => rfl⟩
  have hKCU : ∀ i, KC (⋃ i' ∈ Set.Iio i, B (φ i')) = ⋃ i' ∈ Set.Iio i, KC (B (φ i')) := by
    intro i
    unfold KC
    rw [Set.image_iUnion₂]
    exact (Set.finite_Iio i).closure_biUnion (fun i' => stoneCechUnit '' B (φ i'))
  have hvC : ∀ i, v (φ i) ∉ KC (⋃ i' ∈ Set.Iio i, B (φ i')) := by
    intro i h
    rw [hKCU i] at h
    obtain ⟨i', hi', h'⟩ := Set.mem_iUnion₂.1 h
    exact hfar i' i (Set.mem_Iio.1 hi') h'
  have hvA : ∀ i, v (φ i) ∈ KC (A i) := fun i => by
    rw [hA i]
    exact mem_KC_sdiff (hBx (φ i)) (hvC i)
  have hdisj : ∀ i' i, i' < i → Disjoint (A i') (A i) := by
    intro i' i hlt
    refine Set.disjoint_left.2 fun m hm1 hm2 => ?_
    rw [hA i'] at hm1
    rw [hA i] at hm2
    exact hm2.2 (Set.mem_iUnion₂.2 ⟨i', Set.mem_Iio.2 hlt, hm1.1⟩)
  have hAdisj : ∀ i j, i ≠ j → Disjoint (A i) (A j) := by
    intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact hdisj i j h
    · exact (hdisj j i h).symm
  -- the even-indexed and odd-indexed pieces
  obtain ⟨S, hS⟩ : ∃ S : Set ℕ, ∀ m, m ∈ S ↔ ∃ i, Even i ∧ m ∈ A i :=
    ⟨{m | ∃ i, Even i ∧ m ∈ A i}, fun m => Iff.rfl⟩
  obtain ⟨T, hT⟩ : ∃ T : Set ℕ, ∀ m, m ∈ T ↔ ∃ i, Odd i ∧ m ∈ A i :=
    ⟨{m | ∃ i, Odd i ∧ m ∈ A i}, fun m => Iff.rfl⟩
  have hSA : ∀ i, Even i → A i ⊆ S := fun i hi m hm => (hS m).2 ⟨i, hi, hm⟩
  have hTA : ∀ i, Odd i → A i ⊆ T := fun i hi m hm => (hT m).2 ⟨i, hi, hm⟩
  have hST : Disjoint S T := by
    refine Set.disjoint_left.2 fun m hmS hmT => ?_
    obtain ⟨i, hi, hmi⟩ := (hS m).1 hmS
    obtain ⟨j, hj, hmj⟩ := (hT m).1 hmT
    have hij : i ≠ j := by
      rintro rfl
      exact (Nat.not_even_iff_odd.mpr hj) hi
    exact Set.disjoint_left.1 (hAdisj i j hij) hmi hmj
  by_cases hp : p ∈ KC S
  · have hpT : p ∉ KC T := fun h => Set.disjoint_left.1 (disjoint_KC hST) hp h
    obtain ⟨N', hN'⟩ := hgen T hpT
    have h1 : 2 * N' + 1 ≤ φ (2 * N' + 1) := hφmono.id_le _
    exact hN' (φ (2 * N' + 1)) (by omega)
      (KC_mono (hTA (2 * N' + 1) (odd_two_mul_add_one N')) (hvA (2 * N' + 1)))
  · obtain ⟨N', hN'⟩ := hgen S hp
    have h1 : 2 * N' ≤ φ (2 * N') := hφmono.id_le _
    exact hN' (φ (2 * N')) (by omega)
      (KC_mono (hSA (2 * N') (even_two_mul N')) (hvA (2 * N')))

/-- Engelking 3.6.16. Let `βN` be the Čech–Stone compactification of the discrete space of natural
numbers. Every subspace `M` of `βN` that is not discrete is not a sequential space. -/
theorem not_isSequentialSpace_of_not_discreteTopology_subspace_betaN (hN : IsTychonoff ℕ)
    (M : Set (betaCompactification ℕ hN).Y) (hM : ¬ DiscreteTopology ↥M) :
    ¬ IsSequentialSpace ↥M := by
  intro hseq
  apply hM
  have : SequentialSpace ↥M := isSequentialSpace_iff.1 hseq
  rw [discreteTopology_iff_isOpen_singleton]
  intro p
  have hcl : IsClosed ({p}ᶜ : Set ↥M) := by
    rw [← isSeqClosed_iff_isClosed]
    intro x q hx hlim
    rw [Set.mem_compl_singleton_iff]
    intro hqp
    rw [hqp] at hlim
    have hv : ∀ n, (Subtype.val (x n) : StoneCech ℕ) ≠ (Subtype.val p : StoneCech ℕ) :=
      fun n h => Set.mem_compl_singleton_iff.1 (hx n) (Subtype.ext h)
    exact not_tendsto_of_ne (Subtype.val p : StoneCech ℕ)
      (fun n => (Subtype.val (x n) : StoneCech ℕ)) hv
      ((continuous_subtype_val.tendsto p).comp hlim)
  have h := isOpen_compl_iff.2 hcl
  simpa using h

end Engelking
