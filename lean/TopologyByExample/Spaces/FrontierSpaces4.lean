/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.GatedBig
public import TopologyByExample.Spaces.GatedContinuum
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.LongRecognitionValues
public import TopologyByExample.Theorems.OrdinalExamples
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SparseTwin016

/-!
# Punctured continua, finite fibres, ordered spaces and a Niemytzki fan

1. `TopologyByExample.GatedContinuumPunctured`: the open subspace `{p ∈ Gated.Space | p.val.1 ≠ 0}`
   of the gated continuum (`tychonoff-space`, `separable`, `locally-connected`, `~countable-extent`,
   `~has-nontrivial-convergent-sequence`).
2. `TopologyByExample.IsolatedPlusFiniteFibers`: the disjoint union of infinitely many isolated
   points and finite indiscrete fibers of sizes `1, 2, 3, ...` (`b-space`, `regular`,
   `~limit-point-compact`, `~finitely-many-orbits`).
3. `TopologyByExample.DiscRealProdCantorIntervals`: `ℝ_disc × Y` where `Y ⊆ ℝ` is the union of all
   closed middle-thirds intervals of the Cantor set (`go-space`, `~h-space`, `~lindelof`,
   `separable-compression`).
4. `TopologyByExample.NiemytzkiFanCantor`: the Knaster–Kuratowski fan together with the Cantor set
   on the `x`-axis as a subspace of the Niemytzki plane (`tychonoff-space`,
   `locally-pseudometrizable`, `separable`, `~dispersion-free`, `~cosmic`).
5. `TopologyByExample.LargeDiscreteLexLongLine`: the lexicographic product of a discrete
   well-ordered set of cardinality `2 ^ 𝔠` with the two-sided long line (`linearly-orderable`,
   `bihomogeneous`, `~para-lindelof`, `~weight-at-most-c`).

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal unitInterval

namespace TopologyByExample

/-! ### 1. Punctured gated continuum -/

namespace GatedContinuumPunctured

/-- The open subset of `Gated.Space` with nonzero first coordinate. -/
def carrier : Set Gated.Space :=
  {p | p.val.1 ≠ 0}

/-- The punctured gated continuum. -/
abbrev Space : Type := ↥carrier

private theorem isOpen_carrier : IsOpen carrier := by
  have hcont : Continuous (fun p : Gated.Space ↦ p.val.1) :=
    continuous_fst.comp continuous_subtypeVal
  exact isClosed_singleton.isOpen_compl.preimage hcont

theorem locallyConnectedSpace : LocallyConnectedSpace Space :=
  isOpen_carrier.isOpenEmbedding_subtypeVal.locallyConnectedSpace

theorem separableSpace : SeparableSpace Space :=
  isOpen_carrier.isOpenEmbedding_subtypeVal.separableSpace

theorem not_hasNontrivialConvergentSequence : ¬ HasNontrivialConvergentSequence Space := by
  intro h
  obtain ⟨u, x, hinj, hlim⟩ := h.out
  have hlim' : Tendsto (fun n ↦ (u n).val) atTop (𝓝 x.val) :=
    (continuous_subtypeVal.tendsto x).comp hlim
  have hev : ∀ᶠ n in atTop, (u n).val = x.val :=
    SequentiallyDiscreteSpace.eventually_eq_of_tendsto (fun n ↦ (u n).val) x.val hlim'
  obtain ⟨N, hN⟩ := eventually_atTop.mp hev
  have hEq : u N = u (N + 1) :=
    Subtype.ext ((hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm)
  exact Nat.ne_of_lt (Nat.lt_succ_self N) (hinj hEq)

open Classical in
private def spike (r : ℝ) : Gated.Iteration.Block :=
  fun t ↦ if t = r then 1 else 0

private theorem spike_self (r : ℝ) : spike r r = 1 := by
  unfold spike; exact ite_eq_left rfl

private theorem spike_ne {r t : ℝ} (h : t ≠ r) : spike r t = 0 := by
  unfold spike; exact ite_eq_right h

private theorem unitInterval_one_ne_zero : (1 : I) ≠ (0 : I) := by
  intro h
  have h' : ((1 : I) : ℝ) = ((0 : I) : ℝ) := congrArg Subtype.val h
  rw [Set.Icc.coe_one, Set.Icc.coe_zero] at h'
  exact one_ne_zero h'

private theorem spike_ne_zero (r : ℝ) : spike r ≠ 0 := by
  intro h
  have h' : spike r r = (0 : Gated.Iteration.Block) r := congrFun h r
  rw [spike_self] at h'
  exact unitInterval_one_ne_zero h'

private def liftSpike (r : ℝ) : Space :=
  ⟨Gated.start (spike r), spike_ne_zero r⟩

private theorem liftSpike_injective : Function.Injective liftSpike := by
  intro r₁ r₂ h
  have h2 : spike r₁ = spike r₂ := Gated.start_injective (congrArg Subtype.val h)
  by_contra hne
  have h3 : spike r₁ r₁ = spike r₂ r₁ := congrFun h2 r₁
  rw [spike_self, spike_ne hne] at h3
  exact unitInterval_one_ne_zero h3

theorem not_countableExtent : ¬ (∀ s : Set Space, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  have hncnt : ¬ (range liftSpike).Countable := fun hcnt ↦
    Cardinal.not_countable_real (by
      have hpre : (liftSpike ⁻¹' range liftSpike).Countable := hcnt.preimage liftSpike_injective
      rwa [preimage_range] at hpre)
  obtain ⟨x, hx⟩ := h (range liftSpike) hncnt
  rw [accPt_iff_nhds] at hx
  obtain ⟨r₀, hr₀⟩ : ∃ r₀ : ℝ, x.val.val.1 r₀ ≠ 0 := Function.ne_iff.mp x.property
  let W : Set Space := {y | y.val.val.1 r₀ ≠ 0}
  have hWo : IsOpen W := by
    have hcont : Continuous (fun y : Space ↦ y.val.val.1 r₀) :=
      (continuous_apply r₀).comp
        ((continuous_fst.comp continuous_subtypeVal).comp continuous_subtypeVal)
    exact isClosed_singleton.isOpen_compl.preimage hcont
  have hW_only : ∀ y ∈ W, y ∈ range liftSpike → y = liftSpike r₀ := by
    rintro y hyW ⟨r, rfl⟩
    by_cases hr : r₀ = r
    · subst hr; rfl
    · exact (hyW (spike_ne hr)).elim
  by_cases hxeq : x = liftSpike r₀
  · obtain ⟨y, ⟨hyW, hys⟩, hyne⟩ := hx W (hWo.mem_nhds hr₀)
    exact hyne ((hW_only y hyW hys).trans hxeq.symm)
  · obtain ⟨y, ⟨⟨hyW, hyne0⟩, hys⟩, _⟩ :=
      hx (W \ {liftSpike r₀}) ((hWo.sdiff isClosed_singleton).mem_nhds ⟨hr₀, hxeq⟩)
    exact hyne0 (hW_only y hyW hys)

instance : Nonempty Space := ⟨liftSpike 0⟩

instance : Nontrivial Space :=
  ⟨⟨liftSpike 0, liftSpike 1, fun h ↦ zero_ne_one (liftSpike_injective h)⟩⟩

end GatedContinuumPunctured

/-! ### 2. Isolated points plus finite indiscrete fibers -/

/-- Disjoint union of infinitely many isolated points and finite indiscrete fibers of sizes
`1, 2, 3, ...`. -/
inductive IsolatedPlusFiniteFibers : Type
  | iso (k : ℕ) : IsolatedPlusFiniteFibers
  | fiber (n j : ℕ) (h : j ≤ n) : IsolatedPlusFiniteFibers

namespace IsolatedPlusFiniteFibers

/-- Projection to `ℕ` sending the `k`-th isolated point to `2k` and the `n`-th fiber to `2n + 1`. -/
def proj : IsolatedPlusFiniteFibers → ℕ
  | .iso k => 2 * k
  | .fiber n _ _ => 2 * n + 1

/-- The topology induced by `proj` from the discrete topology on `ℕ`. -/
instance instTopologicalSpace : TopologicalSpace IsolatedPlusFiniteFibers :=
  TopologicalSpace.induced proj inferInstance

private def fiberEquiv (n : ℕ) :
    Fin (n + 1) ≃ {z : IsolatedPlusFiniteFibers // proj z = 2 * n + 1} where
  toFun i := ⟨.fiber n i.val (Nat.le_of_lt_succ i.isLt), rfl⟩
  invFun z :=
    match z with
    | ⟨.iso k, hz⟩ => False.elim (by dsimp only [proj] at hz; omega)
    | ⟨.fiber n' j hj, hz⟩ => ⟨j, by dsimp only [proj] at hz; omega⟩
  left_inv _ := Fin.ext rfl
  right_inv := by
    rintro ⟨z, hz⟩
    cases z with
    | iso k => exfalso; dsimp only [proj] at hz; omega
    | fiber n' j hj =>
      have hn : n' = n := by dsimp only [proj] at hz; omega
      subst hn; rfl

private theorem isOpen_preimage (V : Set ℕ) : IsOpen (proj ⁻¹' V) :=
  ⟨V, isOpen_discrete V, rfl⟩

private theorem specLE_iff (x y : IsolatedPlusFiniteFibers) :
    SpecLE x y ↔ proj y = proj x := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · intro h
    exact h (proj ⁻¹' {proj x}) (isOpen_preimage {proj x}) rfl
  · rintro h U ⟨V, -, rfl⟩ hxU
    change proj y ∈ V
    rw [h]; exact hxU

theorem bSpace : BSpace IsolatedPlusFiniteFibers := by
  refine ⟨fun U _ x hx ↦ ⟨x, hx, ?_, mem_saturation_singleton x⟩⟩
  have hsat : saturation ({x} : Set IsolatedPlusFiniteFibers) = proj ⁻¹' {proj x} := by
    rw [saturation_singleton_eq]
    ext y
    exact specLE_iff x y
  rw [hsat]
  exact isOpen_preimage {proj x}

theorem regularSpace : RegularSpace IsolatedPlusFiniteFibers :=
  RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs ↦ by
    obtain ⟨U, hUs, ⟨V, -, rfl⟩, hxU⟩ := mem_nhds_iff.1 hs
    exact ⟨proj ⁻¹' V, (isOpen_preimage V).mem_nhds hxU, ⟨isOpen_preimage Vᶜ⟩, hUs⟩

theorem not_limitPointCompact :
    ¬ (∀ s : Set IsolatedPlusFiniteFibers, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro hlpc
  have hinj : Function.Injective IsolatedPlusFiniteFibers.iso := fun _ _ h ↦ by cases h; rfl
  obtain ⟨x, hx⟩ := hlpc (range IsolatedPlusFiniteFibers.iso) (infinite_range_of_injective hinj)
  obtain ⟨_, ⟨hyU, k, rfl⟩, hne⟩ :=
    accPt_iff_nhds.1 hx _ ((isOpen_preimage {proj x}).mem_nhds rfl)
  have hproj : proj (.iso k) = proj x := hyU
  cases x with
  | iso k' =>
    have hk : k = k' := by dsimp only [proj] at hproj; omega
    subst hk; exact hne rfl
  | fiber n _ _ =>
    dsimp only [proj] at hproj; omega

theorem not_finitelyManyOrbits : ¬ FinitelyManyOrbitsSpace IsolatedPlusFiniteFibers := by
  intro hfin
  have : Finite (Quotient (homeoOrbitSetoid IsolatedPlusFiniteFibers)) := hfin.out
  let rep : ℕ → IsolatedPlusFiniteFibers := fun n ↦ .fiber n 0 (Nat.zero_le n)
  let g : ℕ → Quotient (homeoOrbitSetoid IsolatedPlusFiniteFibers) :=
    fun n ↦ Quotient.mk (homeoOrbitSetoid IsolatedPlusFiniteFibers) (rep n)
  have hg : Function.Injective g := by
    intro n m hnm
    obtain ⟨e, he⟩ := Quotient.exact hnm
    have he_eq : ∀ z, proj z = 2 * n + 1 → proj (e z) = 2 * m + 1 := fun z hz ↦ by
      have h2 : SpecLE (e (rep n)) (e z) := ((specLE_iff (rep n) z).2 hz).map e.continuous
      rw [he] at h2
      exact (specLE_iff (rep m) (e z)).1 h2
    have he_symm_eq : ∀ z, proj z = 2 * m + 1 → proj (e.symm z) = 2 * n + 1 := fun z hz ↦ by
      have h2 : SpecLE (e.symm (rep m)) (e.symm z) :=
        ((specLE_iff (rep m) z).2 hz).map e.symm.continuous
      have hsymm : e.symm (rep m) = rep n := by rw [← he]; exact e.symm_apply_apply (rep n)
      rw [hsymm] at h2
      exact (specLE_iff (rep n) (e.symm z)).1 h2
    let eFiber : {z // proj z = 2 * n + 1} ≃ {z // proj z = 2 * m + 1} :=
      { toFun := fun z ↦ ⟨e z.val, he_eq z.val z.property⟩
        invFun := fun z ↦ ⟨e.symm z.val, he_symm_eq z.val z.property⟩
        left_inv := fun z ↦ Subtype.ext (e.symm_apply_apply z.val)
        right_inv := fun z ↦ Subtype.ext (e.apply_symm_apply z.val) }
    have hcard : Fintype.card (Fin (n + 1)) = Fintype.card (Fin (m + 1)) :=
      Fintype.card_congr ((fiberEquiv n).trans (eFiber.trans (fiberEquiv m).symm))
    simp only [Fintype.card_fin] at hcard
    omega
  exact (Finite.of_injective g hg).false

instance : Nonempty IsolatedPlusFiniteFibers := ⟨.iso 0⟩

instance : Nontrivial IsolatedPlusFiniteFibers :=
  ⟨⟨.iso 0, .iso 1, by intro h; cases h⟩⟩

end IsolatedPlusFiniteFibers

/-! ### 3. Discrete real line times the union of closed middle-thirds intervals -/

namespace DiscRealProdCantorIntervals

/-- Ternary contraction word applied to a real number in `[0, 1]`. -/
def applyWord : List Bool → ℝ → ℝ
  | [], x => x
  | false :: w, x => applyWord w x / 3
  | true :: w, x => (2 + applyWord w x) / 3

private lemma applyWord_append (u v : List Bool) (x : ℝ) :
    applyWord (u ++ v) x = applyWord u (applyWord v x) := by
  induction u with
  | nil => rfl
  | cons b u ih => cases b <;> simp only [List.cons_append, applyWord, ih]

private lemma applyWord_strictMono (w : List Bool) : StrictMono (applyWord w) := by
  induction w with
  | nil => exact strictMono_id
  | cons b w ih =>
    intro x y hxy
    have h := ih hxy
    cases b <;> simp only [applyWord] <;> linarith

private lemma applyWord_continuous (w : List Bool) : Continuous (applyWord w) := by
  induction w with
  | nil => exact continuous_id
  | cons b w ih =>
    cases b
    · exact ih.div_const 3
    · exact (continuous_const.add ih).div_const 3

private lemma applyWord_mem_Ioo (w : List Bool) {x : ℝ} (hx : x ∈ Ioo (0 : ℝ) 1) :
    applyWord w x ∈ Ioo (0 : ℝ) 1 := by
  induction w with
  | nil => exact hx
  | cons b w ih =>
    obtain ⟨h0, h1⟩ := ih
    cases b <;> simp only [applyWord, mem_Ioo] <;> constructor <;> linarith

private lemma applyWord_replicate_true (n : ℕ) (x : ℝ) :
    applyWord (List.replicate n true) x = 1 - (1 - x) * (1 / 3 : ℝ) ^ n := by
  induction n with
  | zero => simp [applyWord]
  | succ n ih => rw [List.replicate_succ, applyWord, ih, pow_succ]; ring

private lemma applyWord_replicate_false (n : ℕ) (x : ℝ) :
    applyWord (List.replicate n false) x = x * (1 / 3 : ℝ) ^ n := by
  induction n with
  | zero => simp [applyWord]
  | succ n ih => rw [List.replicate_succ, applyWord, ih, pow_succ]; ring

/-- Left endpoint of the closed middle-thirds interval indexed by `w`. -/
def leftPt (w : List Bool) : ℝ := applyWord w (1 / 3)
/-- Right endpoint of the closed middle-thirds interval indexed by `w`. -/
def rightPt (w : List Bool) : ℝ := applyWord w (2 / 3)
/-- Closed middle-thirds interval indexed by `w`. -/
def midInterval (w : List Bool) : Set ℝ := Icc (leftPt w) (rightPt w)
/-- Union of all closed middle-thirds intervals of the Cantor set. -/
def YSet : Set ℝ := ⋃ w : List Bool, midInterval w

private lemma leftPt_lt_rightPt (w : List Bool) : leftPt w < rightPt w :=
  applyWord_strictMono w (by norm_num)

private lemma leftPt_pos (w : List Bool) : 0 < leftPt w :=
  (applyWord_mem_Ioo w ⟨by norm_num, by norm_num⟩).1

private lemma leftPt_lt_one (w : List Bool) : leftPt w < 1 :=
  (applyWord_mem_Ioo w ⟨by norm_num, by norm_num⟩).2

private lemma rightPt_pos (w : List Bool) : 0 < rightPt w :=
  (applyWord_mem_Ioo w ⟨by norm_num, by norm_num⟩).1

private lemma rightPt_lt_one (w : List Bool) : rightPt w < 1 :=
  (applyWord_mem_Ioo w ⟨by norm_num, by norm_num⟩).2

private lemma div_three_notMem_YSet {x : ℝ} (hx : x ∈ Ioo (0 : ℝ) 1) (hxY : x ∉ YSet) :
    x / 3 ∉ YSet := by
  intro h
  rcases mem_iUnion.mp h with ⟨w, hw⟩
  rcases w with _ | ⟨b, w⟩
  · simp only [midInterval, leftPt, rightPt, applyWord, mem_Icc] at hw; linarith [hx.2]
  · cases b
    · apply hxY; refine mem_iUnion.mpr ⟨w, ?_⟩
      simp only [midInterval, leftPt, rightPt, applyWord, mem_Icc] at hw ⊢
      constructor <;> linarith
    · simp only [midInterval, leftPt, rightPt, applyWord, mem_Icc] at hw
      have hpos : 0 < applyWord w (1 / 3) := leftPt_pos w
      linarith [hx.2]

private lemma add_two_div_three_notMem_YSet {x : ℝ} (hx : x ∈ Ioo (0 : ℝ) 1) (hxY : x ∉ YSet) :
    (2 + x) / 3 ∉ YSet := by
  intro h
  rcases mem_iUnion.mp h with ⟨w, hw⟩
  rcases w with _ | ⟨b, w⟩
  · simp only [midInterval, leftPt, rightPt, applyWord, mem_Icc] at hw; linarith [hx.1]
  · cases b
    · simp only [midInterval, leftPt, rightPt, applyWord, mem_Icc] at hw
      have hlt : applyWord w (2 / 3) < 1 := rightPt_lt_one w
      linarith [hx.1]
    · apply hxY; refine mem_iUnion.mpr ⟨w, ?_⟩
      simp only [midInterval, leftPt, rightPt, applyWord, mem_Icc] at hw ⊢
      constructor <;> linarith

private lemma applyWord_notMem_YSet (u : List Bool) {x : ℝ}
    (hx : x ∈ Ioo (0 : ℝ) 1) (hxY : x ∉ YSet) : applyWord u x ∉ YSet := by
  induction u with
  | nil => exact hxY
  | cons b u ih =>
    have hmem := applyWord_mem_Ioo u hx
    cases b
    · exact div_three_notMem_YSet hmem ih
    · exact add_two_div_three_notMem_YSet hmem ih

private lemma quarter_and_threeQuarter_notMem_interval (w : List Bool) :
    (1 / 4 : ℝ) ∉ midInterval w ∧ (3 / 4 : ℝ) ∉ midInterval w := by
  induction w with
  | nil =>
    simp only [midInterval, leftPt, rightPt, applyWord, mem_Icc]
    constructor <;> intro h <;> linarith
  | cons b w ih =>
    cases b
    · constructor
      · intro h; apply ih.2
        simp only [midInterval, leftPt, rightPt, applyWord, mem_Icc] at h ⊢
        constructor <;> linarith
      · intro h
        simp only [midInterval, leftPt, rightPt, applyWord, mem_Icc] at h
        have hlt : applyWord w (2 / 3) < 1 := rightPt_lt_one w
        linarith
    · constructor
      · intro h
        simp only [midInterval, leftPt, rightPt, applyWord, mem_Icc] at h
        have hpos : 0 < applyWord w (1 / 3) := leftPt_pos w
        linarith
      · intro h; apply ih.1
        simp only [midInterval, leftPt, rightPt, applyWord, mem_Icc] at h ⊢
        constructor <;> linarith

private lemma quarter_notMem_YSet : (1 / 4 : ℝ) ∉ YSet := by
  intro h; rcases mem_iUnion.mp h with ⟨w, hw⟩
  exact (quarter_and_threeQuarter_notMem_interval w).1 hw

private lemma threeQuarter_notMem_YSet : (3 / 4 : ℝ) ∉ YSet := by
  intro h; rcases mem_iUnion.mp h with ⟨w, hw⟩
  exact (quarter_and_threeQuarter_notMem_interval w).2 hw

private lemma exists_gap_gt {y : ℝ} (hy : y < 1) :
    ∃ c : ℝ, y < c ∧ c < 1 ∧ c ∉ YSet := by
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (sub_pos.mpr hy) (by norm_num : (1 / 3 : ℝ) < 1)
  refine ⟨applyWord (List.replicate n true) (3 / 4), ?_, ?_,
    applyWord_notMem_YSet _ ⟨by norm_num, by norm_num⟩ threeQuarter_notMem_YSet⟩
  · rw [applyWord_replicate_true]
    have hpos : 0 < (1 / 3 : ℝ) ^ n := by positivity
    linarith
  · rw [applyWord_replicate_true]
    have hpos : 0 < (1 / 3 : ℝ) ^ n := by positivity
    linarith

private lemma exists_gap_lt {y : ℝ} (hy : 0 < y) :
    ∃ c : ℝ, 0 < c ∧ c < y ∧ c ∉ YSet := by
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hy (by norm_num : (1 / 3 : ℝ) < 1)
  refine ⟨applyWord (List.replicate n false) (1 / 4), ?_, ?_,
    applyWord_notMem_YSet _ ⟨by norm_num, by norm_num⟩ quarter_notMem_YSet⟩
  · rw [applyWord_replicate_false]; positivity
  · rw [applyWord_replicate_false]
    have hpos : 0 < (1 / 3 : ℝ) ^ n := by positivity
    linarith

private lemma exists_gap_of_ne : ∀ w₁ w₂ : List Bool, w₁ ≠ w₂ →
    ∃ c : ℝ, c ∉ YSet ∧
      ((rightPt w₁ < c ∧ c < leftPt w₂) ∨ (rightPt w₂ < c ∧ c < leftPt w₁))
  | [], [], h => (h rfl).elim
  | [], false :: v, _ => by
    obtain ⟨c, h1, h2, hc⟩ := exists_gap_gt (rightPt_lt_one v)
    refine ⟨c / 3, div_three_notMem_YSet ⟨(rightPt_pos v).trans h1, h2⟩ hc, Or.inr ⟨?_, ?_⟩⟩
    · simp only [rightPt, applyWord] at h1 ⊢; linarith
    · simp only [leftPt, applyWord]; linarith
  | [], true :: v, _ => by
    obtain ⟨c, h1, h2, hc⟩ := exists_gap_lt (leftPt_pos v)
    refine ⟨(2 + c) / 3, add_two_div_three_notMem_YSet ⟨h1, h2.trans (leftPt_lt_one v)⟩ hc,
      Or.inl ⟨?_, ?_⟩⟩
    · simp only [rightPt, applyWord]; linarith
    · simp only [leftPt, applyWord] at h2 ⊢; linarith
  | false :: v, [], _ => by
    obtain ⟨c, h1, h2, hc⟩ := exists_gap_gt (rightPt_lt_one v)
    refine ⟨c / 3, div_three_notMem_YSet ⟨(rightPt_pos v).trans h1, h2⟩ hc, Or.inl ⟨?_, ?_⟩⟩
    · simp only [rightPt, applyWord] at h1 ⊢; linarith
    · simp only [leftPt, applyWord]; linarith
  | true :: v, [], _ => by
    obtain ⟨c, h1, h2, hc⟩ := exists_gap_lt (leftPt_pos v)
    refine ⟨(2 + c) / 3, add_two_div_three_notMem_YSet ⟨h1, h2.trans (leftPt_lt_one v)⟩ hc,
      Or.inr ⟨?_, ?_⟩⟩
    · simp only [rightPt, applyWord]; linarith
    · simp only [leftPt, applyWord] at h2 ⊢; linarith
  | false :: v₁, true :: v₂, _ => by
    obtain ⟨c, h1, h2, hc⟩ := exists_gap_gt (rightPt_lt_one v₁)
    have h2pos : 0 < applyWord v₂ (1 / 3) := leftPt_pos v₂
    refine ⟨c / 3, div_three_notMem_YSet ⟨(rightPt_pos v₁).trans h1, h2⟩ hc, Or.inl ⟨?_, ?_⟩⟩
    · simp only [rightPt, applyWord] at h1 ⊢; linarith
    · simp only [leftPt, applyWord]; linarith
  | true :: v₁, false :: v₂, _ => by
    obtain ⟨c, h1, h2, hc⟩ := exists_gap_gt (rightPt_lt_one v₂)
    have h1pos : 0 < applyWord v₁ (1 / 3) := leftPt_pos v₁
    refine ⟨c / 3, div_three_notMem_YSet ⟨(rightPt_pos v₂).trans h1, h2⟩ hc, Or.inr ⟨?_, ?_⟩⟩
    · simp only [rightPt, applyWord] at h1 ⊢; linarith
    · simp only [leftPt, applyWord]; linarith
  | false :: v₁, false :: v₂, h => by
    obtain ⟨c, hc, hord⟩ := exists_gap_of_ne v₁ v₂ fun heq ↦ h (congrArg (List.cons false) heq)
    have hcIoo : c ∈ Ioo (0 : ℝ) 1 := by
      rcases hord with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact ⟨(rightPt_pos v₁).trans h1, h2.trans (leftPt_lt_one v₂)⟩
      · exact ⟨(rightPt_pos v₂).trans h1, h2.trans (leftPt_lt_one v₁)⟩
    refine ⟨c / 3, div_three_notMem_YSet hcIoo hc, ?_⟩
    rcases hord with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · left; simp only [rightPt, leftPt, applyWord] at h1 h2 ⊢; constructor <;> linarith
    · right; simp only [rightPt, leftPt, applyWord] at h1 h2 ⊢; constructor <;> linarith
  | true :: v₁, true :: v₂, h => by
    obtain ⟨c, hc, hord⟩ := exists_gap_of_ne v₁ v₂ fun heq ↦ h (congrArg (List.cons true) heq)
    have hcIoo : c ∈ Ioo (0 : ℝ) 1 := by
      rcases hord with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact ⟨(rightPt_pos v₁).trans h1, h2.trans (leftPt_lt_one v₂)⟩
      · exact ⟨(rightPt_pos v₂).trans h1, h2.trans (leftPt_lt_one v₁)⟩
    refine ⟨(2 + c) / 3, add_two_div_three_notMem_YSet hcIoo hc, ?_⟩
    rcases hord with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · left; simp only [rightPt, leftPt, applyWord] at h1 h2 ⊢; constructor <;> linarith
    · right; simp only [rightPt, leftPt, applyWord] at h1 h2 ⊢; constructor <;> linarith

/-- The subspace of `ℝ` formed by all closed middle-thirds intervals of the Cantor set. -/
abbrev Y : Type := YSet

/-- A copy of `ℝ` carrying the discrete topology. -/
structure DiscReal where
  /-- The underlying real number. -/
  val : ℝ

private lemma DiscReal.ext {a b : DiscReal} (h : a.val = b.val) : a = b := by
  cases a; cases b; cases h; rfl

/-- The discrete topology. -/
instance : TopologicalSpace DiscReal := ⊥
instance : DiscreteTopology DiscReal := ⟨rfl⟩

/-- The product space `ℝ_disc × Y`. -/
abbrev Space : Type := DiscReal × Y

theorem generalizedOrdered : GeneralizedOrderedSpace Space := by
  let : LinearOrder Space :=
    { le := fun p q ↦ p.1.val < q.1.val ∨ (p.1.val = q.1.val ∧ (p.2 : ℝ) ≤ (q.2 : ℝ))
      le_refl := fun _ ↦ Or.inr ⟨rfl, le_rfl⟩
      le_trans := fun _ _ _ hpq hqr ↦ by
        rcases hpq with h1 | ⟨h1, h2⟩ <;> rcases hqr with h3 | ⟨h3, h4⟩
        · exact Or.inl (h1.trans h3)
        · exact Or.inl (h3 ▸ h1)
        · exact Or.inl (h1.symm ▸ h3)
        · exact Or.inr ⟨h1.trans h3, h2.trans h4⟩
      le_antisymm := fun _ _ hpq hqp ↦ by
        rcases hpq with h1 | ⟨h1, h2⟩ <;> rcases hqp with h3 | ⟨h3, h4⟩
        · linarith
        · linarith
        · linarith
        · exact Prod.ext (DiscReal.ext h1) (Subtype.ext (le_antisymm h2 h4))
      le_total := fun p q ↦ by
        rcases lt_trichotomy p.1.val q.1.val with h | h | h
        · exact Or.inl (Or.inl h)
        · rcases le_total (p.2 : ℝ) (q.2 : ℝ) with h2 | h2
          · exact Or.inl (Or.inr ⟨h, h2⟩)
          · exact Or.inr (Or.inr ⟨h.symm, h2⟩)
        · exact Or.inr (Or.inl h)
      toDecidableLE := Classical.decRel _ }
  refine { toT1Space := inferInstance, out := ⟨‹LinearOrder Space›, fun x U hu ↦ ?_⟩ }
  rcases x with ⟨r, ⟨y, hy⟩⟩
  rw [nhds_prod_eq] at hu
  obtain ⟨A, hA, B, hB, hAB⟩ := mem_prod_iff.mp hu
  rw [nhds_subtype_eq_comap] at hB
  obtain ⟨W, hW, hWB⟩ := mem_comap.mp hB
  obtain ⟨l, u, ⟨hl, hu'⟩, hIoo⟩ := mem_nhds_iff_exists_Ioo_subset.mp hW
  refine ⟨({r} : Set DiscReal) ×ˢ (Subtype.val ⁻¹' Ioo l u), ?_, ?_, ?_⟩
  · exact ((isOpen_discrete {r}).prod (isOpen_Ioo.preimage continuous_subtypeVal)).mem_nhds
      ⟨rfl, hl, hu'⟩
  · refine ⟨fun p₁ hp₁ p₂ hp₂ q hq ↦ ?_⟩
    rcases hp₁ with ⟨h1r, h1l, -⟩
    rcases hp₂ with ⟨h2r, -, h2u⟩
    change p₁.1 = r at h1r; change p₂.1 = r at h2r
    have hq1 : p₁.1.val < q.1.val ∨ (p₁.1.val = q.1.val ∧ (p₁.2 : ℝ) ≤ (q.2 : ℝ)) := hq.1
    have hq2 : q.1.val < p₂.1.val ∨ (q.1.val = p₂.1.val ∧ (q.2 : ℝ) ≤ (p₂.2 : ℝ)) := hq.2
    rw [h1r] at hq1; rw [h2r] at hq2
    rcases hq1 with hlt1 | ⟨heq1, hle1⟩
    · rcases hq2 with hlt2 | ⟨heq2, _⟩ <;> linarith
    · rcases hq2 with hlt2 | ⟨_, hle2⟩
      · linarith
      · exact ⟨DiscReal.ext heq1.symm, lt_of_lt_of_le h1l hle1, lt_of_le_of_lt hle2 h2u⟩
  · rintro ⟨s, z⟩ ⟨hs, hz⟩
    change s = r at hs
    exact hAB ⟨by rw [hs]; exact mem_of_mem_nhds hA, hWB (hIoo hz)⟩

theorem not_lindelof : ¬ LindelofSpace Space := by
  intro _
  let y₀ : Y := ⟨1 / 2, mem_iUnion.mpr ⟨[], by
    simp only [midInterval, leftPt, rightPt, applyWord, mem_Icc]; constructor <;> norm_num⟩⟩
  have : LindelofSpace DiscReal :=
    LindelofSpace.of_continuous_surjective continuous_fst (fun r ↦ ⟨(r, y₀), rfl⟩)
  have : Countable DiscReal := countable_of_Lindelof_of_discrete
  have hcR : Countable ℝ :=
    Function.Injective.countable (f := DiscReal.mk) (fun _ _ h ↦ congrArg DiscReal.val h)
  exact Cardinal.not_countable_real (Set.countable_univ_iff.mpr hcR)

theorem separableCompression : SeparableCompression Space := by
  let e : Space → ℝ × ℝ := fun p ↦ (p.1.val, (p.2 : ℝ))
  have he_cont : Continuous e :=
    ((continuous_of_discreteTopology (f := DiscReal.val)).comp continuous_fst).prodMk
      (continuous_subtypeVal.comp continuous_snd)
  have he_inj : Function.Injective e := fun a b h ↦
    Prod.ext (DiscReal.ext (congrArg Prod.fst h)) (Subtype.ext (congrArg Prod.snd h))
  refine ⟨⟨TopologicalSpace.induced e inferInstance, continuous_iff_le_induced.mp he_cont, ?_⟩⟩
  let : TopologicalSpace Space := TopologicalSpace.induced e inferInstance
  have he : IsEmbedding e := ⟨⟨rfl⟩, he_inj⟩
  exact ⟨he.metrizableSpace, he.separableSpace⟩

private lemma connected_subset_comp {S : Set Space} (hS : IsPreconnected S)
    {r : DiscReal} {w : List Bool} {p₀ : Space} (hp₀ : p₀ ∈ S)
    (hr₀ : p₀.1 = r) (hw₀ : (p₀.2 : ℝ) ∈ midInterval w) :
    ∀ p ∈ S, p.1 = r ∧ (p.2 : ℝ) ∈ midInterval w := by
  intro p hp
  have hfst : p.1 = r := by
    by_contra hne
    obtain ⟨q, _, hqU, hqV⟩ := hS (Prod.fst ⁻¹' {r}) (Prod.fst ⁻¹' ({r}ᶜ : Set DiscReal))
      ((isOpen_discrete {r}).preimage continuous_fst)
      ((isOpen_discrete ({r}ᶜ : Set DiscReal)).preimage continuous_fst)
      (fun q _ ↦ by
        by_cases hq : q.1 = r
        · exact Or.inl hq
        · exact Or.inr hq)
      ⟨p₀, hp₀, hr₀⟩ ⟨p, hp, hne⟩
    exact hqV hqU
  refine ⟨hfst, ?_⟩
  rcases mem_iUnion.mp p.2.property with ⟨w', hw'⟩
  by_cases heq : w' = w
  · exact heq ▸ hw'
  · exfalso
    obtain ⟨c, hc, hord⟩ := exists_gap_of_ne w' w heq
    have hpre : IsPreconnected ((fun q : Space ↦ (q.2 : ℝ)) '' S) :=
      hS.image _ (continuous_subtypeVal.comp continuous_snd).continuousOn
    have hmem : c ∈ (fun q : Space ↦ (q.2 : ℝ)) '' S := by
      rcases hord with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact hpre.Icc_subset ⟨p, hp, rfl⟩ ⟨p₀, hp₀, rfl⟩
          ⟨(hw'.2.trans_lt h1).le, (h2.trans_le hw₀.1).le⟩
      · exact hpre.Icc_subset ⟨p₀, hp₀, rfl⟩ ⟨p, hp, rfl⟩
          ⟨(hw₀.2.trans_lt h1).le, (h2.trans_le hw'.1).le⟩
    rcases hmem with ⟨q, _, hqc⟩
    exact hc (hqc ▸ q.2.property)

private lemma isPreconnected_comp (r : DiscReal) (w : List Bool) :
    IsPreconnected ({q : Space | q.1 = r ∧ (q.2 : ℝ) ∈ midInterval w}) := by
  let φ : midInterval w → Space := fun t ↦ (r, ⟨t.val, mem_iUnion.mpr ⟨w, t.property⟩⟩)
  have hφ : Continuous φ := continuous_const.prodMk (continuous_subtypeVal.subtype_mk _)
  have : PreconnectedSpace (midInterval w) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
  have himg : IsPreconnected (φ '' (univ : Set (midInterval w))) :=
    isPreconnected_univ.image φ hφ.continuousOn
  have heq : φ '' (univ : Set (midInterval w)) =
      {q : Space | q.1 = r ∧ (q.2 : ℝ) ∈ midInterval w} := by
    ext ⟨s, ⟨y, hy⟩⟩
    simp only [mem_image, mem_univ, true_and, mem_ofPred_eq, φ]
    constructor
    · rintro ⟨⟨t, ht⟩, h⟩
      have h1 : r = s := congrArg Prod.fst h
      have h2 : t = y := congrArg (fun p : Space ↦ (p.2 : ℝ)) h
      exact ⟨h1.symm, h2 ▸ ht⟩
    · rintro ⟨hs, hyw⟩
      exact ⟨⟨y, hyw⟩, Prod.ext hs.symm rfl⟩
  rwa [heq] at himg

theorem not_hSpace : ¬ AdmitsHSpaceStructure Space := by
  rintro ⟨⟨H⟩⟩
  let e : Space := H.e
  let r₀ : DiscReal := e.1
  rcases mem_iUnion.mp e.2.property with ⟨w₀, hw₀⟩
  let aY : Y := ⟨leftPt w₀, mem_iUnion.mpr ⟨w₀, left_mem_Icc.mpr (leftPt_lt_rightPt w₀).le⟩⟩
  let bY : Y := ⟨rightPt w₀, mem_iUnion.mpr ⟨w₀, right_mem_Icc.mpr (leftPt_lt_rightPt w₀).le⟩⟩
  let a : Space := (r₀, aY)
  let b : Space := (r₀, bY)
  let C_e : Set Space := {q | q.1 = r₀ ∧ (q.2 : ℝ) ∈ midInterval w₀}
  have hCe_pre : IsPreconnected C_e := isPreconnected_comp r₀ w₀
  have hright : ∀ (p : Space) (w : List Bool), p.1 = r₀ → (p.2 : ℝ) ∈ midInterval w →
      (H.hmul (p, b)).1 = r₀ ∧ ((H.hmul (p, b)).2 : ℝ) ∈ midInterval w := fun p w hpr hpw ↦ by
    let γ : I → Space := fun t ↦ H.hmulE (t, p)
    have hγ_pre : IsPreconnected (γ '' (univ : Set I)) :=
      isPreconnected_univ.image γ
        (H.hmulE.continuous.comp (continuous_id.prodMk continuous_const)).continuousOn
    have hpe := connected_subset_comp hγ_pre
      ⟨1, mem_univ _, by simp [γ, H.hmulE.apply_one]⟩ hpr hpw
      (H.hmul (p, e)) ⟨0, mem_univ _, by simp [γ, e, H.hmulE.apply_zero]⟩
    exact connected_subset_comp
      (hCe_pre.image (fun c ↦ H.hmul (p, c))
        (H.hmul.continuous.comp (continuous_const.prodMk continuous_id)).continuousOn)
      ⟨e, ⟨rfl, hw₀⟩, rfl⟩ hpe.1 hpe.2 (H.hmul (p, b))
      ⟨b, ⟨rfl, right_mem_Icc.mpr (leftPt_lt_rightPt w₀).le⟩, rfl⟩
  have hleft : ∀ (p : Space) (w : List Bool), p.1 = r₀ → (p.2 : ℝ) ∈ midInterval w →
      (H.hmul (a, p)).1 = r₀ ∧ ((H.hmul (a, p)).2 : ℝ) ∈ midInterval w := fun p w hpr hpw ↦ by
    let γ : I → Space := fun t ↦ H.eHmul (t, p)
    have hγ_pre : IsPreconnected (γ '' (univ : Set I)) :=
      isPreconnected_univ.image γ
        (H.eHmul.continuous.comp (continuous_id.prodMk continuous_const)).continuousOn
    have hep := connected_subset_comp hγ_pre
      ⟨1, mem_univ _, by simp [γ, H.eHmul.apply_one]⟩ hpr hpw
      (H.hmul (e, p)) ⟨0, mem_univ _, by simp [γ, e, H.eHmul.apply_zero]⟩
    exact connected_subset_comp
      (hCe_pre.image (fun c ↦ H.hmul (c, p))
        (H.hmul.continuous.comp (continuous_id.prodMk continuous_const)).continuousOn)
      ⟨e, ⟨rfl, hw₀⟩, rfl⟩ hep.1 hep.2 (H.hmul (a, p))
      ⟨a, ⟨rfl, left_mem_Icc.mpr (leftPt_lt_rightPt w₀).le⟩, rfl⟩
  have hpow : Tendsto (fun n : ℕ ↦ (1 / 3 : ℝ) ^ n) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  let wL : ℕ → List Bool := fun n ↦ w₀ ++ (false :: List.replicate n true)
  let xL : ℕ → Space := fun n ↦
    (r₀, ⟨leftPt (wL n), mem_iUnion.mpr ⟨wL n, left_mem_Icc.mpr (leftPt_lt_rightPt _).le⟩⟩)
  have hL_tendsto_real : Tendsto (fun n ↦ leftPt (wL n)) atTop (𝓝 (leftPt w₀)) := by
    have hinner : Tendsto (fun n : ℕ ↦ (1 - (1 - (1 / 3 : ℝ)) * (1 / 3 : ℝ) ^ n) / 3)
        atTop (𝓝 (1 / 3 : ℝ)) := by
      have h1 := ((tendsto_const_nhds (x := (1 : ℝ))).sub
        ((tendsto_const_nhds (x := (1 - (1 / 3 : ℝ)))).mul hpow)).div_const 3
      simpa only [mul_zero, sub_zero] using h1
    exact (((applyWord_continuous w₀).tendsto (1 / 3)).comp hinner).congr fun n ↦ by
      simp only [Function.comp_apply, leftPt, wL, applyWord_append, applyWord,
        applyWord_replicate_true]
  have hz_eq_a : H.hmul (a, b) = a := by
    have h1 : Tendsto (fun n ↦ H.hmul (xL n, b)) atTop (𝓝 (H.hmul (a, b))) :=
      (H.hmul.continuous.tendsto (a, b)).comp
        ((tendsto_const_nhds.prodMk_nhds (tendsto_subtype_rng.mpr hL_tendsto_real)).prodMk_nhds
          tendsto_const_nhds)
    have hmem := fun n ↦ hright (xL n) (wL n) rfl (left_mem_Icc.mpr (leftPt_lt_rightPt _).le)
    have h2 : Tendsto (fun n ↦ H.hmul (xL n, b)) atTop (𝓝 a) :=
      (tendsto_const_nhds.congr fun n ↦ (hmem n).1.symm).prodMk_nhds
        (tendsto_subtype_rng.mpr (tendsto_of_tendsto_of_tendsto_of_le_of_le hL_tendsto_real
          tendsto_const_nhds (fun n ↦ (hmem n).2.1) (fun n ↦ (hmem n).2.2.trans (by
            change rightPt (wL n) ≤ leftPt w₀
            simp only [rightPt, leftPt, wL, applyWord_append, applyWord, applyWord_replicate_true]
            refine (applyWord_strictMono w₀ ?_).le
            have hpos : 0 < (1 / 3 : ℝ) ^ n := by positivity
            linarith))))
    exact tendsto_nhds_unique h1 h2
  let wR : ℕ → List Bool := fun n ↦ w₀ ++ (true :: List.replicate n false)
  let xR : ℕ → Space := fun n ↦
    (r₀, ⟨rightPt (wR n), mem_iUnion.mpr ⟨wR n, right_mem_Icc.mpr (leftPt_lt_rightPt _).le⟩⟩)
  have hR_tendsto_real : Tendsto (fun n ↦ rightPt (wR n)) atTop (𝓝 (rightPt w₀)) := by
    have hinner : Tendsto (fun n : ℕ ↦ (2 + (2 / 3 : ℝ) * (1 / 3 : ℝ) ^ n) / 3)
        atTop (𝓝 (2 / 3 : ℝ)) := by
      have h1 := ((tendsto_const_nhds (x := (2 : ℝ))).add
        ((tendsto_const_nhds (x := (2 / 3 : ℝ))).mul hpow)).div_const 3
      simpa only [mul_zero, add_zero] using h1
    exact (((applyWord_continuous w₀).tendsto (2 / 3)).comp hinner).congr fun n ↦ by
      simp only [Function.comp_apply, rightPt, wR, applyWord_append, applyWord,
        applyWord_replicate_false]
  have hz_eq_b : H.hmul (a, b) = b := by
    have h1 : Tendsto (fun n ↦ H.hmul (a, xR n)) atTop (𝓝 (H.hmul (a, b))) :=
      (H.hmul.continuous.tendsto (a, b)).comp
        (tendsto_const_nhds.prodMk_nhds
          (tendsto_const_nhds.prodMk_nhds (tendsto_subtype_rng.mpr hR_tendsto_real)))
    have hmem := fun n ↦ hleft (xR n) (wR n) rfl (right_mem_Icc.mpr (leftPt_lt_rightPt _).le)
    have h2 : Tendsto (fun n ↦ H.hmul (a, xR n)) atTop (𝓝 b) :=
      (tendsto_const_nhds.congr fun n ↦ (hmem n).1.symm).prodMk_nhds
        (tendsto_subtype_rng.mpr (tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
          hR_tendsto_real (fun n ↦ (show rightPt w₀ ≤ leftPt (wR n) by
            simp only [rightPt, leftPt, wR, applyWord_append, applyWord, applyWord_replicate_false]
            refine (applyWord_strictMono w₀ ?_).le
            have hpos : 0 < (1 / 3 : ℝ) ^ n := by positivity
            linarith).trans (hmem n).2.1) (fun n ↦ (hmem n).2.2)))
    exact tendsto_nhds_unique h1 h2
  exact (leftPt_lt_rightPt w₀).ne
    (congrArg (fun p : Space ↦ (p.2 : ℝ)) (hz_eq_a.symm.trans hz_eq_b))

instance : Nonempty Space :=
  ⟨(⟨0⟩, ⟨1 / 2, mem_iUnion.mpr ⟨[], by
    simp only [midInterval, leftPt, rightPt, applyWord, mem_Icc]
    constructor <;> norm_num⟩⟩)⟩

instance : Nontrivial Space :=
  ⟨⟨(⟨0⟩, ⟨1 / 2, mem_iUnion.mpr ⟨[], by
      simp only [midInterval, leftPt, rightPt, applyWord, mem_Icc]
      constructor <;> norm_num⟩⟩),
    (⟨1⟩, ⟨1 / 2, mem_iUnion.mpr ⟨[], by
      simp only [midInterval, leftPt, rightPt, applyWord, mem_Icc]
      constructor <;> norm_num⟩⟩),
    fun h ↦ zero_ne_one (congrArg (fun p : Space ↦ p.1.val) h)⟩⟩

end DiscRealProdCantorIntervals

/-! ### 4. Knaster–Kuratowski fan with Cantor set on the axis inside the Niemytzki plane -/

namespace NiemytzkiFanCantor

/-- The Knaster–Kuratowski fan together with the Cantor set on the `x`-axis in the Niemytzki
plane. -/
def carrier : Set Niemytzki :=
  {p | p.toPlane ∈ KnasterKuratowski.fan ∨ (p.toPlane.1 ∈ cantorSet ∧ p.toPlane.2 = 0)}

/-- The Niemytzki fan-and-Cantor subspace. -/
abbrev Space : Type := carrier

private def posFan : Set (ℝ × ℝ) :=
  {z | z ∈ KnasterKuratowski.fan ∧ 0 < z.2}

private def apexX : Space :=
  ⟨Niemytzki.ofPlane KnasterKuratowski.apex, Or.inl (by
    rw [Niemytzki.toPlane_ofPlane (show (0 : ℝ) ≤ 1 / 2 by norm_num)]
    exact mem_insert _ _)⟩

private theorem toPlane_apexX : apexX.val.toPlane = KnasterKuratowski.apex :=
  Niemytzki.toPlane_ofPlane (show (0 : ℝ) ≤ 1 / 2 by norm_num)

private def ofPosFan (z : posFan) : Space :=
  ⟨Niemytzki.ofUpper ⟨z.val, z.property.2⟩, Or.inl (by
    rw [Niemytzki.toPlane_ofUpper]
    exact z.property.1)⟩

private theorem continuous_ofPosFan : Continuous ofPosFan :=
  (Niemytzki.isOpenEmbedding_ofUpper.continuous.comp
    (continuous_subtypeVal.subtype_mk _)).subtype_mk _

private def shiftQ (n : ℕ) : ℚ := 1 / (2 * ((n : ℚ) + 2))
private def scaleQ (n : ℕ) : ℚ := 1 - 2 * shiftQ n

private theorem shiftQ_cast (n : ℕ) : (shiftQ n : ℝ) = 1 / (2 * ((n : ℝ) + 2)) := by
  unfold shiftQ; push_cast; rfl

private theorem scaleQ_cast (n : ℕ) : (scaleQ n : ℝ) = 1 - 2 * (shiftQ n : ℝ) := by
  unfold scaleQ; push_cast; rfl

private theorem shiftQ_pos (n : ℕ) : (0 : ℝ) < (shiftQ n : ℝ) := by
  rw [shiftQ_cast]; positivity

private theorem scaleQ_pos (n : ℕ) : (0 : ℝ) < (scaleQ n : ℝ) := by
  rw [scaleQ_cast, shiftQ_cast]
  have h1 : 1 / (2 * ((n : ℝ) + 2)) < 1 / 2 := by
    rw [div_lt_iff₀ (by positivity)]
    linarith [Nat.cast_nonneg (α := ℝ) n]
  linarith

private theorem mem_range_rat_shift (n : ℕ) (y : ℝ) :
    (shiftQ n : ℝ) + (scaleQ n : ℝ) * y ∈ range ((↑) : ℚ → ℝ) ↔ y ∈ range ((↑) : ℚ → ℝ) := by
  constructor
  · rintro ⟨r, hr⟩
    refine ⟨(r - shiftQ n) / scaleQ n, ?_⟩
    push_cast; rw [div_eq_iff (scaleQ_pos n).ne', mul_comm]; linarith
  · rintro ⟨r, rfl⟩
    exact ⟨shiftQ n + scaleQ n * r, by push_cast; rfl⟩

private def dilate (n : ℕ) (z : ℝ × ℝ) : ℝ × ℝ :=
  ((shiftQ n : ℝ) + (scaleQ n : ℝ) * z.1, (shiftQ n : ℝ) + (scaleQ n : ℝ) * z.2)

private theorem dilate_apex (n : ℕ) :
    dilate n KnasterKuratowski.apex = KnasterKuratowski.apex := by
  apply Prod.ext
  · dsimp only [dilate, KnasterKuratowski.apex]; rw [scaleQ_cast]; ring
  · dsimp only [dilate, KnasterKuratowski.apex]; rw [scaleQ_cast]; ring

private theorem dilate_legPoint (n : ℕ) (q : ℝ × ℝ) :
    dilate n (KnasterKuratowski.legPoint q) =
      KnasterKuratowski.legPoint (q.1, (shiftQ n : ℝ) + (scaleQ n : ℝ) * q.2) := by
  apply Prod.ext
  · dsimp only [dilate, KnasterKuratowski.legPoint]; rw [scaleQ_cast]; ring
  · dsimp only [dilate, KnasterKuratowski.legPoint]

private theorem posFan_eq_iUnion :
    posFan = ⋃ n : ℕ, dilate n '' KnasterKuratowski.fan := by
  ext z
  simp only [mem_iUnion, mem_image]
  constructor
  · rintro ⟨hzfan, hzpos⟩
    rcases hzfan with rfl | ⟨q, hq, rfl⟩
    · exact ⟨0, KnasterKuratowski.apex, mem_insert _ _, dilate_apex 0⟩
    · obtain ⟨n, hn⟩ := exists_nat_one_div_lt hzpos
      have hqle : (shiftQ n : ℝ) ≤ q.2 := by
        rw [shiftQ_cast]
        exact (one_div_le_one_div_of_le (by positivity)
          (by linarith [Nat.cast_nonneg (α := ℝ) n])).trans hn.le
      set y := (q.2 - (shiftQ n : ℝ)) / (scaleQ n : ℝ)
      have hscale := scaleQ_pos n
      have hy_eq : (shiftQ n : ℝ) + (scaleQ n : ℝ) * y = q.2 := by
        dsimp only [y]; rw [mul_div_cancel₀ _ hscale.ne']; ring
      have hyhalf : y < 1 / 2 := by
        dsimp only [y]; rw [div_lt_iff₀ hscale]; linarith [hq.2.1.2, scaleQ_cast n]
      refine ⟨n, KnasterKuratowski.legPoint (q.1, y),
        mem_insert_of_mem _ (mem_image_of_mem _ ⟨hq.1, ⟨div_nonneg (sub_nonneg.mpr hqle) hscale.le,
          hyhalf⟩, by rw [hq.2.2, ← hy_eq]; exact mem_range_rat_shift n y⟩), ?_⟩
      rw [dilate_legPoint]; dsimp only; rw [hy_eq, Prod.mk.eta]
  · rintro ⟨n, w, hw, rfl⟩
    rcases hw with rfl | ⟨q, hq, rfl⟩
    · rw [dilate_apex]; exact ⟨mem_insert _ _, show (0 : ℝ) < 1 / 2 by norm_num⟩
    · rw [dilate_legPoint]
      set y' := (shiftQ n : ℝ) + (scaleQ n : ℝ) * q.2
      have hscale := scaleQ_pos n
      have hy'pos : 0 < y' := by
        have := mul_nonneg hscale.le hq.2.1.1; dsimp only [y']; linarith [shiftQ_pos n]
      have hy'half : y' < 1 / 2 := by
        have := mul_lt_mul_of_pos_left hq.2.1.2 hscale
        dsimp only [y']; linarith [scaleQ_cast n]
      exact ⟨mem_insert_of_mem _ (mem_image_of_mem _ ⟨hq.1, ⟨hy'pos.le, hy'half⟩,
        by rw [hq.2.2]; exact (mem_range_rat_shift n q.2).symm⟩), hy'pos⟩

private theorem isPreconnected_posFan : IsPreconnected posFan := by
  rw [posFan_eq_iUnion]
  refine isPreconnected_iUnion ⟨KnasterKuratowski.apex,
    mem_iInter.mpr fun n ↦ ⟨KnasterKuratowski.apex, mem_insert _ _, dilate_apex n⟩⟩ fun n ↦ ?_
  have hfan : IsPreconnected KnasterKuratowski.fan :=
    isPreconnected_iff_preconnectedSpace.mpr KnasterKuratowskiFan.preconnectedSpace
  exact hfan.image (dilate n) (by unfold dilate; fun_prop)

private theorem mem_cantorSet_of_snd_eq_zero {p : Space} (hp : p.val.toPlane.2 = 0) :
    p.val.toPlane.1 ∈ cantorSet := by
  rcases p.property with hfan | hbase
  · rcases hfan with hapex | ⟨q, hq, hqeq⟩
    · exfalso; have h2 : p.val.toPlane.2 = (1 / 2 : ℝ) := by rw [hapex]; rfl
      linarith
    · have hq2 : q.2 = 0 := (congrArg Prod.snd hqeq).trans hp
      have hq1 : p.val.toPlane.1 = q.1 := by
        have := congrArg Prod.fst hqeq
        dsimp only [KnasterKuratowski.legPoint] at this; rw [hq2] at this; linarith
      rw [hq1]; exact hq.1
  · exact hbase.1

private theorem denseRange_ofPosFan : DenseRange ofPosFan := by
  intro p
  by_cases hp : p.val.toPlane.2 = 0
  · rw [mem_closure_iff]
    intro U hU hpU
    obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
    have hc : p.val.toPlane.1 ∈ cantorSet := mem_cantorSet_of_snd_eq_zero hp
    set c := p.val.toPlane.1
    have hVmem : V ∈ 𝓝 (Niemytzki.axisPt c) :=
      hV.mem_nhds (by rw [← Niemytzki.eq_axisPt hp]; exact hpU)
    obtain ⟨r, hr, hrV⟩ := (Niemytzki.hasBasis_nhds_axisPt c).mem_iff.mp hVmem
    obtain ⟨y, hrat, hypos, hylt, hyr⟩ :=
      KnasterKuratowski.exists_height_gt (c ∈ KnasterKuratowski.endpoints) (y := 0) (by norm_num) hr
    have hzfan : KnasterKuratowski.legPoint (c, y) ∈ posFan :=
      ⟨mem_insert_of_mem _ (mem_image_of_mem _ ⟨hc, ⟨hypos.le, hylt⟩, hrat.symm⟩), hypos⟩
    have hdisc : KnasterKuratowski.legPoint (c, y) ∈ Niemytzki.planeDisc c r := by
      change ((KnasterKuratowski.legPoint (c, y)).1 - c) ^ 2 +
          (KnasterKuratowski.legPoint (c, y)).2 ^ 2 <
        2 * r * (KnasterKuratowski.legPoint (c, y)).2
      dsimp only [KnasterKuratowski.legPoint]
      have hc0 := (cantorSet_subset_unitInterval hc).1
      have hc1 := (cantorSet_subset_unitInterval hc).2
      have hsq : (1 - 2 * c) ^ 2 ≤ 1 := by nlinarith
      have h1 : y ^ 2 * (1 - 2 * c) ^ 2 ≤ y ^ 2 * 1 := mul_le_mul_of_nonneg_left hsq (sq_nonneg y)
      nlinarith
    refine ⟨ofPosFan ⟨KnasterKuratowski.legPoint (c, y), hzfan⟩, ?_, mem_range_self _⟩
    exact hrV (Or.inr ((Niemytzki.ofPlane_mem_disc_iff hypos.le).mpr hdisc))
  · have hpos : 0 < p.val.toPlane.2 := lt_of_le_of_ne p.val.snd_nonneg (Ne.symm hp)
    have hfan := p.property.resolve_right fun h ↦ hp h.2
    exact subset_closure
      ⟨⟨p.val.toPlane, hfan, hpos⟩, Subtype.ext (Niemytzki.ofPlane_toPlane p.val)⟩

theorem separableSpace : SeparableSpace Space :=
  denseRange_ofPosFan.separableSpace continuous_ofPosFan

theorem locallyPseudoMetrizableSpace : LocallyPseudoMetrizableSpace Space := by
  have : LocallyMetrizableSpace Niemytzki := LocalMore.niemytzki
  have : LocallyPseudoMetrizableSpace Niemytzki := LocallyPseudoMetrizableSpace.of_locallyMetrizable
  exact LocallyPseudoMetrizableSpace.of_embedding IsEmbedding.subtypeVal

private theorem snd_ne_half_of_ne_apexX {z : Space} (hz : z ≠ apexX) : z.val.toPlane.2 ≠ 1 / 2 := by
  rcases z.property with hfan | hbase
  · rcases hfan with hapex | hpf
    · exact (hz (Subtype.ext (Niemytzki.toPlane_injective (hapex.trans toPlane_apexX.symm)))).elim
    · exact (KnasterKuratowski.mem_puncturedFan_iff.mp hpf).1
  · rw [hbase.2]; norm_num

private theorem legParam_fst_mem_cantorSet {z : Space} (hz : z ≠ apexX) :
    (KnasterKuratowski.legParam z.val.toPlane).1 ∈ cantorSet := by
  rcases z.property with hfan | hbase
  · rcases hfan with hapex | hpf
    · exact (hz (Subtype.ext (Niemytzki.toPlane_injective (hapex.trans toPlane_apexX.symm)))).elim
    · exact (KnasterKuratowski.mem_puncturedFan_iff.mp hpf).2.1
  · simp only [KnasterKuratowski.legParam, hbase.2, sub_zero, mul_zero, div_one]; exact hbase.1

private theorem legParam_mem_params_of_pos {z : Space} (hz : z ≠ apexX)
    (hpos : 0 < z.val.toPlane.2) :
    KnasterKuratowski.legParam z.val.toPlane ∈ KnasterKuratowski.params := by
  rcases z.property.resolve_right fun h ↦ hpos.ne' h.2 with hapex | hpf
  · exact (hz (Subtype.ext (Niemytzki.toPlane_injective (hapex.trans toPlane_apexX.symm)))).elim
  · exact (KnasterKuratowski.mem_puncturedFan_iff.mp hpf).2

theorem hasDispersionPoint : HasDispersionPoint Space := by
  have hpre : PreconnectedSpace Space := by
    have : PreconnectedSpace posFan := isPreconnected_iff_preconnectedSpace.mp isPreconnected_posFan
    refine ⟨?_⟩
    rw [← denseRange_ofPosFan.closure_range]
    exact (isPreconnected_range continuous_ofPosFan).closure
  refine { hpre with exists_point := ⟨apexX, fun t ht hpre_t x hx y hy ↦ ?_⟩ }
  have hne : ∀ z ∈ t, z ≠ apexX := fun z hz ↦ ht hz
  let g : Space → ℝ × ℝ := fun z ↦ KnasterKuratowski.legParam z.val.toPlane
  have hg : ContinuousOn g t :=
    KnasterKuratowski.continuousOn_legParam.comp
      (Niemytzki.continuous_toPlane.comp continuous_subtypeVal).continuousOn
      fun z hz ↦ snd_ne_half_of_ne_apexX (hne z hz)
  have hC_td : IsTotallyDisconnected cantorSet :=
    totallyDisconnectedSpace_subtype_iff.mp
      cantorSetHomeomorphNatToBool.symm.totallyDisconnectedSpace
  have hc_eq : ∀ z ∈ t, (g z).1 = (g x).1 := fun z hz ↦
    hC_td _ (by rintro _ ⟨w, hw, rfl⟩; exact legParam_fst_mem_cantorSet (hne w hw))
      (hpre_t.image _ (continuous_fst.continuousOn.comp hg (mapsTo_univ _ _)))
      (mem_image_of_mem _ hz) (mem_image_of_mem _ hx)
  have hh_pre : IsPreconnected ((fun z : Space ↦ z.val.toPlane.2) '' t) :=
    hpre_t.image _ (continuous_snd.comp
      (Niemytzki.continuous_toPlane.comp continuous_subtypeVal)).continuousOn
  have hnot_lt : ∀ u ∈ t, ∀ v ∈ t, ¬ u.val.toPlane.2 < v.val.toPlane.2 := by
    intro u hu v hv hlt
    have hI := hh_pre.Icc_subset (mem_image_of_mem _ hu) (mem_image_of_mem _ hv)
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
    obtain ⟨w, hw, hw1, hw2⟩ := exists_irrational_btwn hlt
    obtain ⟨z₁, hz₁, hz₁e⟩ := hI ⟨hq1.le, hq2.le⟩
    obtain ⟨z₂, hz₂, hz₂e⟩ := hI ⟨hw1.le, hw2.le⟩
    dsimp only at hz₁e hz₂e
    have hp₁ := (legParam_mem_params_of_pos (hne z₁ hz₁)
      (by rw [hz₁e]; exact lt_of_le_of_lt u.val.snd_nonneg hq1)).2.2
    have hp₂ := (legParam_mem_params_of_pos (hne z₂ hz₂)
      (by rw [hz₂e]; exact lt_of_le_of_lt u.val.snd_nonneg hw1)).2.2
    simp only [KnasterKuratowski.legParam_snd] at hp₁ hp₂
    have h1 := hp₁.mpr ⟨q, hz₁e.symm⟩
    rw [hc_eq z₁ hz₁, ← hc_eq z₂ hz₂] at h1
    have h2 := hp₂.mp h1
    rw [hz₂e] at h2
    exact hw h2
  have h2_eq := le_antisymm (not_lt.mp (hnot_lt y hy x hx)) (not_lt.mp (hnot_lt x hx y hy))
  have hg_eq : g x = g y := Prod.ext (hc_eq y hy).symm
    (by simp only [g, KnasterKuratowski.legParam_snd, h2_eq])
  exact Subtype.ext (Niemytzki.toPlane_injective (by
    rw [← KnasterKuratowski.legPoint_legParam (snd_ne_half_of_ne_apexX (hne x hx)),
        ← KnasterKuratowski.legPoint_legParam (snd_ne_half_of_ne_apexX (hne y hy))]
    exact congrArg KnasterKuratowski.legPoint hg_eq))

theorem not_dispersionFree : ¬ (∀ (_ : HasDispersionPoint Space), False) :=
  fun h ↦ h hasDispersionPoint

private def axisCantor (c : cantorSet) : Space :=
  ⟨Niemytzki.axisPt c.val,
    Or.inr ⟨by rw [Niemytzki.toPlane_axisPt]; exact c.property, by simp⟩⟩

theorem not_countableNetwork : ¬ CountableNetwork Space := by
  intro h
  obtain ⟨N, hNc, hN⟩ := h.out
  have hmem : ∀ c : cantorSet, ∃ A ∈ N, axisCantor c ∈ A ∧
      A ⊆ Subtype.val ⁻¹' insert (Niemytzki.axisPt c.val) (Niemytzki.disc c.val 1) :=
    fun c ↦ hN (axisCantor c) _
      ((Niemytzki.isOpen_insert_disc c.val zero_lt_one).preimage continuous_subtypeVal) (Or.inl rfl)
  choose f hfN hfin hfsub using hmem
  have hinj : Function.Injective (fun c : cantorSet ↦ (⟨f c, hfN c⟩ : N)) := by
    intro c₁ c₂ heq
    have hfeq : f c₁ = f c₂ := congrArg Subtype.val heq
    have hmem : axisCantor c₁ ∈ f c₂ := by rw [← hfeq]; exact hfin c₁
    rcases hfsub c₂ hmem with hax | hdisc
    · have hc := congrArg (fun p : Niemytzki ↦ p.toPlane.1) hax
      simp only [Niemytzki.toPlane_axisPt] at hc
      exact Subtype.ext hc
    · exact (Niemytzki.notMem_disc_of_mem_axis
        (show (axisCantor c₁).val.toPlane.2 = 0 by simp [axisCantor]) hdisc).elim
  have : Countable N := hNc.to_subtype
  have : Countable cantorSet := hinj.countable
  have : Countable (ℕ → Bool) := cantorSetHomeomorphNatToBool.symm.injective.countable
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨k, hk⟩ := he (fun n ↦ !e n n)
  have hk' := congrFun hk k
  cases h : e k k <;> simp [h] at hk'

instance : Nonempty Space := ⟨apexX⟩

instance : Nontrivial Space :=
  ⟨⟨apexX, axisCantor (cantorSetHomeomorphNatToBool.symm fun _ ↦ false), fun h ↦ by
    have h2 := congrArg (fun p : Space ↦ p.val.toPlane.2) h
    rw [toPlane_apexX] at h2
    simp only [KnasterKuratowski.apex, axisCantor, Niemytzki.toPlane_axisPt] at h2
    norm_num at h2⟩⟩

end NiemytzkiFanCantor

/-! ### 5. Large discrete set lexicographically times the long line -/

namespace LargeDiscreteLexLongLine

/-- A discrete well-ordered set of cardinality `2 ^ 𝔠`. -/
structure YDisc where
  /-- The underlying ordinal element. -/
  val : InitialOrdinal (2 ^ 𝔠)

noncomputable instance : LinearOrder YDisc :=
  LinearOrder.lift' YDisc.val fun ⟨_⟩ ⟨_⟩ h ↦ congrArg YDisc.mk h

instance : TopologicalSpace YDisc := ⊥
instance : DiscreteTopology YDisc := ⟨rfl⟩

instance : Nonempty YDisc :=
  let ⟨a⟩ := InitialOrdinal.power_nonempty
  ⟨⟨a⟩⟩

private theorem mk_yDisc : #YDisc = (2 ^ 𝔠 : Cardinal.{0}) :=
  (Cardinal.mk_congr
    (⟨YDisc.val, YDisc.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩ : YDisc ≃ InitialOrdinal (2 ^ 𝔠))).trans
    InitialOrdinal.cardinality

/-- The lexicographic product `YDisc ×ₗ LongLine` carrying the product topology. -/
abbrev Space : Type := YDisc ×ₗ LongLine

noncomputable instance instTopologicalSpace : TopologicalSpace Space :=
  inferInstanceAs (TopologicalSpace (YDisc × LongLine))

private theorem isOpen_iff_lexOrder (U : Set Space) :
    @IsOpen Space instTopologicalSpace U ↔ @IsOpen Space (Preorder.topology Space) U := by
  have hOrd : @OrderTopology Space (Preorder.topology Space) _ :=
    @OrderTopology.mk Space (Preorder.topology Space) _ rfl
  constructor
  · intro hU
    rw [@isOpen_iff_forall_mem_open Space (Preorder.topology Space)]
    intro p hpU
    have hslice_open : IsOpen {y : LongLine | toLex ((ofLex p).1, y) ∈ U} :=
      hU.preimage (show Continuous (fun y : LongLine ↦ ((ofLex p).1, y)) from
        continuous_const.prodMk continuous_id)
    obtain ⟨l, u, ⟨hl, hu⟩, hsub⟩ :=
      mem_nhds_iff_exists_Ioo_subset.mp (hslice_open.mem_nhds hpU)
    have hOC : @OrderClosedTopology Space (Preorder.topology Space) _ :=
      @OrderTopology.to_orderClosedTopology Space (Preorder.topology Space) _ hOrd
    refine ⟨Ioo (toLex ((ofLex p).1, l)) (toLex ((ofLex p).1, u)),
      ?_, @isOpen_Ioo Space (Preorder.topology Space) _ hOC _ _,
      ⟨Prod.Lex.lt_iff.2 (Or.inr ⟨rfl, hl⟩), Prod.Lex.lt_iff.2 (Or.inr ⟨rfl, hu⟩)⟩⟩
    intro q hq
    have h1_ge : (ofLex p).1 ≤ (ofLex q).1 := by
      rcases Prod.Lex.lt_iff.1 hq.1 with h | ⟨h, _⟩ <;> exact h.le
    have h1_le : (ofLex q).1 ≤ (ofLex p).1 := by
      rcases Prod.Lex.lt_iff.1 hq.2 with h | ⟨h, _⟩ <;> exact h.le
    have h1_eq : (ofLex q).1 = (ofLex p).1 := le_antisymm h1_le h1_ge
    have h2_gt : l < (ofLex q).2 := by
      rcases Prod.Lex.lt_iff.1 hq.1 with h | ⟨_, h⟩
      · exact absurd h1_eq h.ne'
      · exact h
    have h2_lt : (ofLex q).2 < u := by
      rcases Prod.Lex.lt_iff.1 hq.2 with h | ⟨_, h⟩
      · exact absurd h1_eq h.ne
      · exact h
    have hq_eq : q = toLex ((ofLex p).1, (ofLex q).2) := by
      cases q; exact congrArg toLex (Prod.ext h1_eq rfl)
    rw [hq_eq]
    exact hsub ⟨h2_gt, h2_lt⟩
  · intro hU
    have hle : instTopologicalSpace ≤ Preorder.topology Space := by
      rw [hOrd.topology_eq_generate_intervals]
      refine le_generateFrom ?_
      rintro S ⟨a, rfl | rfl⟩
      · have hEq : Ioi a =
            ofLex ⁻¹' ((Ioi (ofLex a).1 ×ˢ univ) ∪ ({(ofLex a).1} ×ˢ Ioi (ofLex a).2)) := by
          ext q
          simp only [mem_Ioi, Prod.Lex.lt_iff, mem_preimage, mem_union, mem_prod, mem_univ,
            and_true, mem_singleton_iff]
          constructor
          · rintro (h | ⟨h1, h2⟩)
            · exact Or.inl h
            · exact Or.inr ⟨h1.symm, h2⟩
          · rintro (h | ⟨h1, h2⟩)
            · exact Or.inl h
            · exact Or.inr ⟨h1.symm, h2⟩
        rw [hEq]
        exact ((isOpen_discrete _).prod isOpen_univ).union ((isOpen_discrete _).prod isOpen_Ioi)
      · have hEq : Iio a =
            ofLex ⁻¹' ((Iio (ofLex a).1 ×ˢ univ) ∪ ({(ofLex a).1} ×ˢ Iio (ofLex a).2)) := by
          ext q
          simp only [mem_Iio, Prod.Lex.lt_iff, mem_preimage, mem_union, mem_prod, mem_univ,
            and_true, mem_singleton_iff]
        rw [hEq]
        exact ((isOpen_discrete _).prod isOpen_univ).union ((isOpen_discrete _).prod isOpen_Iio)
    exact hle U hU

theorem linearlyOrderable :
    ∃ o : LinearOrder Space, @OrderTopology Space instTopologicalSpace o.toPreorder :=
  ⟨inferInstance, ⟨TopologicalSpace.ext_iff.2 isOpen_iff_lexOrder⟩⟩

private noncomputable def lexHomeo : (YDisc × LongLine) ≃ₜ Space where
  toEquiv := toLex
  continuous_toFun := continuous_def.2 fun _ h ↦ h
  continuous_invFun := continuous_def.2 fun _ h ↦ h

theorem bihomogeneous : BihomogeneousSpace Space := by
  have hL : BihomogeneousSpace LongLine := ⟨fun x y ↦ by
    by_cases hxy : x = y
    · subst hxy; exact ⟨Homeomorph.refl _, rfl, rfl⟩
    · exact LongRecognition.longLine_stronglyTwoHomogeneous.out x y y x hxy (Ne.symm hxy)⟩
  have hprod : BihomogeneousSpace (YDisc × LongLine) := ⟨by
    rintro ⟨a₁, b₁⟩ ⟨a₂, b₂⟩
    obtain ⟨g, hg1, hg2⟩ := hL.out b₁ b₂
    let f : YDisc ≃ₜ YDisc :=
      { toEquiv := Equiv.swap a₁ a₂
        continuous_toFun := continuous_of_discreteTopology
        continuous_invFun := continuous_of_discreteTopology }
    exact ⟨f.prodCongr g,
      Prod.ext (Equiv.swap_apply_left a₁ a₂) hg1,
      Prod.ext (Equiv.swap_apply_right a₁ a₂) hg2⟩⟩
  exact (Homeomorph.bihomogeneousSpace_iff lexHomeo).mp hprod

theorem not_paraLindelof : ¬ ParaLindelofSpace Space := by
  intro hX
  have hprod : ParaLindelofSpace (YDisc × LongLine) :=
    (Homeomorph.para_iff lexHomeo).mpr hX
  let y₀ : YDisc := Classical.arbitrary YDisc
  let ι : LongLine → YDisc × LongLine := fun y ↦ (y₀, y)
  have hι : Continuous ι := continuous_const.prodMk continuous_id
  have : ParaLindelofSpace LongLine :=
    ⟨fun U ho hcov ↦ by
      let U' : Set (Set (YDisc × LongLine)) := (Prod.snd ⁻¹' ·) '' U
      have hU'o : ∀ u' ∈ U', IsOpen u' := by
        rintro _ ⟨u, hu, rfl⟩; exact (ho u hu).preimage continuous_snd
      have hU'cov : ⋃₀ U' = univ := eq_univ_of_forall fun p ↦ by
        obtain ⟨u, hu, hpu⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ p.snd)
        exact mem_sUnion.mpr ⟨Prod.snd ⁻¹' u, ⟨u, hu, rfl⟩, hpu⟩
      obtain ⟨V', hV'ref, hV'lc⟩ := hprod.refineCover U' hU'o hU'cov
      refine ⟨fun n ↦ (ι ⁻¹' ·) '' V' n, fun n ↦ ?_, fun y ↦ ?_⟩
      · refine ⟨?_, ?_, ?_⟩
        · rintro _ ⟨v', hv', rfl⟩
          exact ((hV'ref n).isOpen v' hv').preimage hι
        · refine eq_univ_of_forall fun y ↦ ?_
          obtain ⟨v', hv', hyv'⟩ := mem_sUnion.mp ((hV'ref n).cover.symm ▸ mem_univ (ι y))
          exact mem_sUnion.mpr ⟨ι ⁻¹' v', ⟨v', hv', rfl⟩, hyv'⟩
        · rintro _ ⟨v', hv', rfl⟩
          obtain ⟨_, ⟨u, hu, rfl⟩, hv'u⟩ := (hV'ref n).refines v' hv'
          exact ⟨u, hu, fun y hy ↦ hv'u hy⟩
      · obtain ⟨t, ht, hcnt⟩ := hV'lc (ι y)
        refine ⟨ι ⁻¹' t, hι.continuousAt.preimage_mem_nhds ht, ?_⟩
        refine (hcnt.image (ι ⁻¹' ·)).mono ?_
        rintro _ ⟨⟨v', hv', rfl⟩, z, hzv', hzt⟩
        exact ⟨v', ⟨hv', ι z, hzv', hzt⟩, rfl⟩⟩
  have : MetaLindelofSpace LongLine := meta_of_para
  exact LongLine.not_compactSpace compactSpace_of_meta

theorem not_weightAtMostContinuum : ¬ WeightAtMostContinuum Space := by
  intro h
  obtain ⟨B, hB, hBcard⟩ := ((Homeomorph.weightAtMostContinuum_iff lexHomeo).mpr h).out
  have hpick : ∀ y : YDisc, ∃ b : B,
      (y, (default : LongLine)) ∈ b.val ∧ b.val ⊆ Prod.fst ⁻¹' ({y} : Set YDisc) := fun y ↦ by
    obtain ⟨b, hbB, hmem, hsub⟩ := hB.isOpen_iff.mp
      ((isOpen_discrete ({y} : Set YDisc)).preimage continuous_fst)
      (y, (default : LongLine)) (mem_preimage.mpr (mem_singleton y))
    exact ⟨⟨b, hbB⟩, hmem, hsub⟩
  choose f hf using hpick
  have hinj : Function.Injective f := fun y₁ y₂ heq ↦
    mem_singleton_iff.mp (mem_preimage.mp ((hf y₂).2 (heq ▸ (hf y₁).1)))
  have hle : #YDisc ≤ 𝔠 := (Cardinal.mk_le_of_injective hinj).trans hBcard
  rw [mk_yDisc] at hle
  exact (Cardinal.cantor (𝔠 : Cardinal.{0})).not_ge hle

end LargeDiscreteLexLongLine

end TopologyByExample
