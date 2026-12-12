/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Analysis.Normed.Group.FunctionSeries

/-!
# A finite-valued upper semicontinuous image of an `LΣ(≤ ω)`-space outside `LΣ(≤ ω)`

Let `C = ℕ → Bool` be the Cantor space. For distinct `σ, b ∈ C` let `k` be the first index at
which they differ, and let `d σ b ∈ ℝ` be an upper approximation, computed from the digits of `σ`
after position `k`, of the real number `x ρ` coded by those digits (here `x` is an injective
Cantor function). The space `Ysp` consists of the points `(σ, ξ)` of `C × (C → ℝ → Bool)` such that
every `ξ b` is a cut of `ℝ` (an antitone `Bool`-valued function), and `ξ b` is the cut at `d σ b`
for every `b ≠ σ`; the cut `ξ σ` over the base point is arbitrary. Because `d σ b` depends only on
finitely many digits of `σ`, the space `Ysp` is closed, hence compact. The space `Xsp` is its image
under restriction of every cut to `ℚ`; two cuts of `ℝ` agreeing on `ℚ` differ in at most one point,
so the fibres of the restriction map have at most two points and give a finite-valued upper
semicontinuous map `Φ` from `Xsp` onto `Ysp`.

* `lSigma_X`: `Xsp` is an `LΣ(≤ ω)`-space, witnessed by the Cantor space and the map sending a base
  point to its fibre, which embeds in `ℚ → Bool`.
* `not_lSigma_Y`: `Ysp` is not an `LΣ(≤ ω)`-space. Given a witness `Ψ : M → Set Ysp` and a
  countable base of `M`, let `C V` be the closure of the union of the values of `Ψ` over a basic
  set `V`. By the Baire category theorem some base point `p` lies outside the frontiers of the
  projections of all the sets `C V`. Then whenever a point over `p` lies in `C V`, the point `p`
  is interior to the projection of `C V`, and the points over `tau p ρ k` (which agree with `p`
  below `k` and continue with `ρ`) converge, as `k → ∞`, to the point over `p` with the cut at
  `x ρ`; so `C V` contains all these points. They therefore lie in a single value `Ψ m`, where
  they form a copy of a Sorgenfrey-type uncountable family, which is not second-countable.

The structure (non-metrizable fibres of cuts glued to the base so that a closed set which is large
near a base point contains a whole uncountable family of the fibre, and a finite-to-one collapse
of the fibres to metrizable ones) follows the space of Example A of A. Avilés and M. Krupski,
"Some examples concerning `LΣ(≤ ω)` and metrizably fibered compacta" (arXiv:2307.05271), and its
proof that the space is not an `LΣ(≤ ω)`-space; the Cantor-space version, the quotient and the
argument that this answers Question 7.5 of Kubiś, Okunev and Szeptycki are the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2230

open TopologyByExample.OpenProblems.Opit2Ch01To17

noncomputable section

/-- The Cantor space `ℕ → Bool`, the base of the construction. -/
abbrev Cantor : Type := ℕ → Bool

open Classical in
/-- The first index at which two points of the Cantor space differ (`0` if they are equal). -/
def firstDiff (σ b : Cantor) : ℕ :=
  if h : ∃ n, σ n ≠ b n then Nat.find h else 0

lemma firstDiff_spec {σ b : Cantor} (h : σ ≠ b) :
    σ (firstDiff σ b) ≠ b (firstDiff σ b) ∧ ∀ n < firstDiff σ b, σ n = b n := by
  have hex : ∃ n, σ n ≠ b n := by
    by_contra hc; push Not at hc; exact h (funext hc)
  classical
  have hfd : firstDiff σ b = Nat.find hex := by simp [firstDiff, hex]
  rw [hfd]
  exact ⟨Nat.find_spec hex, fun n hn => not_not.1 (Nat.find_min hex hn)⟩

lemma firstDiff_eq_of {σ b : Cantor} {k : ℕ} (hk : σ k ≠ b k) (hlt : ∀ n < k, σ n = b n) :
    σ ≠ b ∧ firstDiff σ b = k := by
  have hne : σ ≠ b := fun h => hk (by rw [h])
  refine ⟨hne, ?_⟩
  obtain ⟨h1, h2⟩ := firstDiff_spec hne
  rcases lt_trichotomy (firstDiff σ b) k with h | h | h
  · exact absurd (hlt _ h) h1
  · exact h
  · exact absurd (h2 _ h) hk

/-- An injective map from the Cantor space to `ℝ`. -/
def x (ρ : Cantor) : ℝ := cantorFunction (1 / 3) ρ

lemma x_injective : Function.Injective x :=
  cantorFunction_injective (by norm_num) (by norm_num)

lemma continuous_x : Continuous x := by
  unfold x cantorFunction
  refine continuous_tsum (u := fun n => (1 / 3 : ℝ) ^ n) (fun n => ?_)
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)) (fun n ρ => ?_)
  · unfold cantorFunctionAux
    exact (continuous_of_discreteTopology (f := fun b : Bool => cond b ((1 / 3 : ℝ) ^ n) 0)).comp
      (continuous_apply n)
  · unfold cantorFunctionAux
    cases ρ n <;> simp

/-- Truncation: keep the first `k` digits and continue with `true`. -/
def trunc (k : ℕ) (ρ : Cantor) : Cantor := fun n => if n < k then ρ n else true

/-- Upper approximations of `x ρ` depending only on the first `k` digits of `ρ`. -/
def approx (k : ℕ) (ρ : Cantor) : ℝ := x (trunc k ρ)

lemma x_le_approx (k : ℕ) (ρ : Cantor) : x ρ ≤ approx k ρ := by
  refine cantorFunction_le (by norm_num) (by norm_num) fun n hn => ?_
  simp only [trunc]
  split_ifs <;> simp_all

lemma tendsto_approx (ρ : Cantor) : Tendsto (fun k => approx k ρ) atTop (𝓝 (x ρ)) := by
  have : Tendsto (fun k => trunc k ρ) atTop (𝓝 ρ) := by
    refine tendsto_pi_nhds.2 fun n => tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop n] with k hk
    simp [trunc, hk]
  exact (continuous_x.tendsto ρ).comp this

lemma approx_congr {k : ℕ} {ρ ρ' : Cantor} (h : ∀ n < k, ρ n = ρ' n) :
    approx k ρ = approx k ρ' := by
  unfold approx
  congr 1
  funext n
  simp only [trunc]
  split_ifs with hn
  · exact h n hn
  · rfl

/-- The digits of `σ` after position `k`. -/
def tail (k : ℕ) (σ : Cantor) : Cantor := fun n => σ (k + 1 + n)

/-- The cut position placed in the fibre over `b` by a point lying over `σ`. -/
def d (σ b : Cantor) : ℝ := approx (firstDiff σ b) (tail (firstDiff σ b) σ)

/-- The cut (an antitone `Bool`-valued function on `ℝ`) placed over `b` by a point over `σ`. -/
def view (σ b : Cantor) : ℝ → Bool := fun l => decide (l ≤ d σ b)

lemma view_antitone (σ b : Cantor) : Antitone (view σ b) := by
  intro l l' hll'
  by_cases h : l' ≤ d σ b
  · simp [view, h, hll'.trans h]
  · simp [view, h]

/-- `d σ b` depends only on finitely many digits of `σ`, as long as `σ ≠ b`. -/
lemma d_eq_of_agree {σ σ' b : Cantor} (hne : σ ≠ b)
    (h : ∀ n < 2 * firstDiff σ b + 1, σ' n = σ n) : σ' ≠ b ∧ d σ' b = d σ b := by
  obtain ⟨h1, h2⟩ := firstDiff_spec hne
  set k := firstDiff σ b with hk
  have hk' : σ' k ≠ b k := by rw [h k (by omega)]; exact h1
  obtain ⟨hne', hfd⟩ := firstDiff_eq_of hk' (fun n hn => by rw [h n (by omega)]; exact h2 n hn)
  refine ⟨hne', ?_⟩
  unfold d
  rw [hfd, ← hk]
  exact approx_congr fun n hn => h _ (by omega)

lemma view_eq_of_agree {σ σ' b : Cantor} (hne : σ ≠ b)
    (h : ∀ n < 2 * firstDiff σ b + 1, σ' n = σ n) : σ' ≠ b ∧ view σ' b = view σ b := by
  obtain ⟨h1, h2⟩ := d_eq_of_agree hne h
  exact ⟨h1, by unfold view; rw [h2]⟩

/-- The ambient compact space of the space `Ysp`. -/
abbrev Amb : Type := Cantor × (Cantor → ℝ → Bool)

/-- The points of `Ysp`: over the base point `y.1`, the fibre coordinate `y.2 (y.1)` is an
arbitrary cut of `ℝ`, and every other coordinate `y.2 b` is the prescribed cut `view y.1 b`. -/
def Yset : Set Amb :=
  {y | (∀ b, Antitone (y.2 b)) ∧ ∀ b, b ≠ y.1 → y.2 b = view y.1 b}

lemma eventually_eq_of_continuous {α β : Type*} [TopologicalSpace α] [TopologicalSpace β]
    [DiscreteTopology β] {f : α → β} (hf : Continuous f) (a : α) :
    ∀ᶠ z in 𝓝 a, f z = f a := by
  have := hf.tendsto a
  rw [nhds_discrete β] at this
  exact tendsto_pure.1 this

lemma isClosed_Yset : IsClosed Yset := by
  have h1 : IsClosed {y : Amb | ∀ b, Antitone (y.2 b)} := by
    simp only [Antitone, ofPred_forall]
    refine isClosed_iInter fun b => isClosed_iInter fun l => isClosed_iInter fun l' =>
      isClosed_iInter fun _ => ?_
    have hc : Continuous fun y : Amb => (y.2 b l', y.2 b l) := by fun_prop
    exact (isClosed_discrete {q : Bool × Bool | q.1 ≤ q.2}).preimage hc
  have h2 : ∀ b, IsClosed {y : Amb | b ≠ y.1 → y.2 b = view y.1 b} := by
    intro b
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro y hy
    simp only [mem_compl_iff, mem_ofPred_eq, not_imp] at hy
    obtain ⟨hb, hne⟩ := hy
    obtain ⟨l, hl⟩ := Function.ne_iff.1 hne
    have hev1 : ∀ᶠ z in 𝓝 y, ∀ n ∈ Finset.range (2 * firstDiff y.1 b + 1), z.1 n = y.1 n := by
      rw [Filter.eventually_all_finset]
      intro n _
      exact eventually_eq_of_continuous (f := fun z : Amb => z.1 n) (by fun_prop) y
    have hev2 := eventually_eq_of_continuous (f := fun z : Amb => z.2 b l) (by fun_prop) y
    filter_upwards [hev1, hev2] with z hz1 hz2
    obtain ⟨hzb, hzv⟩ := view_eq_of_agree (Ne.symm hb)
      (fun n hn => hz1 n (Finset.mem_range.2 hn))
    simp only [mem_compl_iff, mem_ofPred_eq, not_imp]
    refine ⟨Ne.symm hzb, fun heq => hl ?_⟩
    rw [← hzv, ← heq]
    exact hz2.symm
  have : Yset = {y : Amb | ∀ b, Antitone (y.2 b)} ∩
      ⋂ b, {y : Amb | b ≠ y.1 → y.2 b = view y.1 b} := by
    ext y; simp [Yset]
  rw [this]
  exact h1.inter (isClosed_iInter h2)

/-- The compact space `Ysp`, which is not an `LΣ(≤ ω)`-space. -/
abbrev Ysp : Type := ↥Yset

instance : CompactSpace Ysp := isCompact_iff_compactSpace.mp isClosed_Yset.isCompact

/-- The ambient compact space of the space `Xsp`. -/
abbrev Amb' : Type := Cantor × (Cantor → ℚ → Bool)

/-- Restriction of every cut to the rationals. -/
def R (y : Amb) : Amb' := (y.1, fun b q => y.2 b q)

lemma continuous_R : Continuous R := by
  unfold R; fun_prop

/-- The points of `Xsp`: the restrictions of the points of `Ysp`. -/
def Xset : Set Amb' := R '' Yset

/-- The compact space `Xsp`, an `LΣ(≤ ω)`-space. -/
abbrev Xsp : Type := ↥Xset

instance : CompactSpace Xsp :=
  isCompact_iff_compactSpace.mp (isClosed_Yset.isCompact.image continuous_R)

/-- The restriction map from `Ysp` onto `Xsp`. -/
def toX (y : Ysp) : Xsp := ⟨R y.val, mem_image_of_mem _ y.property⟩

lemma continuous_toX : Continuous toX :=
  (continuous_R.comp continuous_subtypeVal).subtype_mk _

/-- The finite-valued map from `Xsp` onto `Ysp`: the fibres of the restriction map. -/
def Φ (x : Xsp) : Set Ysp := {y | toX y = x}

lemma iUnion_Φ : ⋃ x, Φ x = Set.univ :=
  eq_univ_of_forall fun y => mem_iUnion.2 ⟨toX y, rfl⟩

lemma Φ_usc (U : Set Ysp) (hU : IsOpen U) : IsOpen {x : Xsp | Φ x ⊆ U} := by
  have : {x : Xsp | Φ x ⊆ U} = (toX '' Uᶜ)ᶜ := by
    ext x
    simp only [Φ, mem_ofPred_eq, subset_def, mem_compl_iff, mem_image, not_exists, not_and]
    exact ⟨fun h y hy hyx => hy (h y hyx), fun h y hyx => by_contra fun hy => h y hy hyx⟩
  rw [this]
  exact ((hU.isClosed_compl.isCompact).image continuous_toX).isClosed.isOpen_compl

/-- Two antitone `Bool`-valued functions on `ℝ` agreeing on `ℚ` differ in at most one point. -/
lemma cut_diff {c c' : ℝ → Bool} (hc : Antitone c) (hc' : Antitone c')
    (hq : ∀ q : ℚ, c q = c' q) {u v : ℝ} (hu : c u ≠ c' u) (hv : c v ≠ c' v) : u = v := by
  by_contra huv
  wlog h : u < v generalizing u v
  · exact this hv hu (Ne.symm huv) (lt_of_le_of_ne (not_lt.1 h) (Ne.symm huv))
  obtain ⟨q, huq, hqv⟩ := exists_rat_btwn h
  have a1 := hc huq.le
  have a2 := hc hqv.le
  have a3 := hc' huq.le
  have a4 := hc' hqv.le
  have a5 := hq q
  revert a1 a2 a3 a4 a5 hu hv
  cases c u <;> cases c' u <;> cases c v <;> cases c' v <;> cases c q <;> cases c' q <;> decide

/-- Three antitone `Bool`-valued functions on `ℝ` agreeing on `ℚ` are not pairwise distinct. -/
lemma cut_three {c₁ c₂ c₃ : ℝ → Bool} (h₁ : Antitone c₁) (h₂ : Antitone c₂) (h₃ : Antitone c₃)
    (h12 : ∀ q : ℚ, c₁ q = c₂ q) (h13 : ∀ q : ℚ, c₁ q = c₃ q) :
    c₁ = c₂ ∨ c₁ = c₃ ∨ c₂ = c₃ := by
  have h23 : ∀ q : ℚ, c₂ q = c₃ q := fun q => (h12 q).symm.trans (h13 q)
  by_contra hc
  push Not at hc
  obtain ⟨n12, n13, n23⟩ := hc
  obtain ⟨u, hu⟩ := Function.ne_iff.1 n12
  by_cases h3u : c₃ u = c₂ u
  · obtain ⟨w, hw⟩ := Function.ne_iff.1 n23
    have hwu : w ≠ u := fun h => hw (h ▸ h3u.symm)
    have e12 : c₁ w = c₂ w := by
      by_contra h; exact hwu (cut_diff h₁ h₂ h12 h hu)
    have e13 : c₁ w = c₃ w := by
      by_contra h
      have := cut_diff h₁ h₃ h13 h (show c₁ u ≠ c₃ u by rw [h3u]; exact hu)
      exact hwu this
    exact hw (e12.symm.trans e13)
  · have h3u' : c₃ u = c₁ u := by
      revert hu h3u; cases c₁ u <;> cases c₂ u <;> cases c₃ u <;> decide
    obtain ⟨v, hv⟩ := Function.ne_iff.1 n13
    have hvu : v ≠ u := fun h => hv (h ▸ h3u'.symm)
    have e12 : c₁ v = c₂ v := by
      by_contra h; exact hvu (cut_diff h₁ h₂ h12 h hu)
    have e23 : c₂ v = c₃ v := by
      by_contra h
      exact hvu (cut_diff h₂ h₃ h23 h (show c₂ u ≠ c₃ u by rw [h3u']; exact Ne.symm hu))
    exact hv (e12.trans e23)

lemma fst_eq_of_toX_eq {y y' : Ysp} (h : toX y = toX y') : y.val.1 = y'.val.1 := by
  have := congrArg (fun z : Xsp => z.val.1) h
  simpa [toX, R] using this

lemma cut_eq_of_toX_eq {y y' : Ysp} (h : toX y = toX y') (b : Cantor) (q : ℚ) :
    y.val.2 b q = y'.val.2 b q := by
  have := congrArg (fun z : Xsp => z.val.2 b q) h
  simpa [toX, R] using this

lemma eq_of_toX_eq {y y' : Ysp} (h : toX y = toX y') (hc : y.val.2 y.val.1 = y'.val.2 y.val.1) :
    y = y' := by
  have h1 := fst_eq_of_toX_eq h
  apply Subtype.ext
  refine Prod.ext h1 (funext fun b => ?_)
  by_cases hb : b = y.val.1
  · rw [hb]; exact hc
  · rw [y.property.2 b hb, y'.property.2 b (h1 ▸ hb), h1]

lemma Φ_finite (x : Xsp) : (Φ x).Finite := by
  by_contra hinf
  let f := Set.Infinite.natEmbedding _ hinf
  have hx : ∀ i, toX (f i).val = x := fun i => (f i).property
  set σ := (f 0).val.val.1
  have hσ : ∀ i, (f i).val.val.1 = σ := fun i => fst_eq_of_toX_eq ((hx i).trans (hx 0).symm)
  have hq : ∀ i j (q : ℚ), (f i).val.val.2 σ q = (f j).val.val.2 σ q :=
    fun i j q => cut_eq_of_toX_eq ((hx i).trans (hx j).symm) σ q
  have key : ∀ i j, (f i).val.val.2 σ = (f j).val.val.2 σ → i = j := by
    intro i j hij
    apply f.injective
    apply Subtype.ext
    exact eq_of_toX_eq ((hx i).trans (hx j).symm) (by rw [hσ i]; exact hij)
  rcases cut_three ((f 0).val.property.1 σ) ((f 1).val.property.1 σ) ((f 2).val.property.1 σ)
    (hq 0 1) (hq 0 2) with h | h | h
  · exact absurd (key 0 1 h) (by decide)
  · exact absurd (key 0 2 h) (by decide)
  · exact absurd (key 1 2 h) (by decide)

/-- `Xsp` is an `LΣ(≤ ω)`-space: its fibres over the Cantor space are metrizable. -/
theorem lSigma_X : IsLSigmaLeOmega Xsp := by
  refine ⟨Cantor, inferInstance, inferInstance, fun σ => {x : Xsp | x.val.1 = σ}, ?_, ?_, ?_⟩
  · exact eq_univ_of_forall fun x => mem_iUnion.2 ⟨x.val.1, rfl⟩
  · intro σ
    have hcont : Continuous fun x : Xsp => x.val.1 := by fun_prop
    refine ⟨(isClosed_eq hcont continuous_const).isCompact, ?_⟩
    -- the fibre embeds in `ℚ → Bool` via the coordinate over `σ`
    classical
    let F : {x : Xsp | x.val.1 = σ} → (ℚ → Bool) := fun x => x.val.val.2 σ
    let G : (ℚ → Bool) → Amb' := fun c => (σ, fun b => if b = σ then c else fun q => view σ b q)
    have hF : Continuous F := by fun_prop
    have hG : Continuous G := by
      refine continuous_const.prodMk (continuous_pi fun b => ?_)
      by_cases hb : b = σ
      · simp only [hb, ite_true]; exact continuous_id'
      · simp only [hb, ite_false]; exact continuous_const
    have hGF : G ∘ F = fun x => x.val.val := by
      funext ⟨⟨z, hz⟩, hzσ⟩
      obtain ⟨y, hy, rfl⟩ := hz
      simp only [mem_ofPred_eq] at hzσ
      simp only [Function.comp_apply, G, F, R] at hzσ ⊢
      refine Prod.ext hzσ.symm (funext fun b => ?_)
      by_cases hb : b = σ
      · simp [hb]
      · simp only [hb, ite_false]
        rw [hy.2 b (hzσ ▸ hb), hzσ]
    have hind : Topology.IsInducing F := by
      refine Topology.IsInducing.of_comp hF hG ?_
      rw [hGF]
      exact Topology.IsInducing.subtypeVal.comp Topology.IsInducing.subtypeVal
    exact hind.secondCountableTopology
  · intro W hW
    have hcont : Continuous fun x : Xsp => x.val.1 := by fun_prop
    have : {σ : Cantor | {x : Xsp | x.val.1 = σ} ⊆ W} = ((fun x : Xsp => x.val.1) '' Wᶜ)ᶜ := by
      ext σ
      simp only [mem_ofPred_eq, subset_def, mem_compl_iff, mem_image, not_exists, not_and]
      exact ⟨fun h x hx hxσ => hx (h x hxσ), fun h x hxσ => by_contra fun hx => h x hx hxσ⟩
    rw [this]
    exact ((hW.isClosed_compl.isCompact).image hcont).isClosed.isOpen_compl

/-- The point of the Cantor space agreeing with `p` below `k`, differing from it at `k`, and
continuing with `ρ`. -/
def tau (p ρ : Cantor) (k : ℕ) : Cantor :=
  fun n => if n < k then p n else if n = k then !p k else ρ (n - k - 1)

lemma tau_lt {p ρ : Cantor} {k n : ℕ} (h : n < k) : tau p ρ k n = p n := by simp [tau, h]

lemma firstDiff_tau (p ρ : Cantor) (k : ℕ) : tau p ρ k ≠ p ∧ firstDiff (tau p ρ k) p = k :=
  firstDiff_eq_of (by simp [tau]) (fun _ hn => tau_lt hn)

lemma tail_tau (p ρ : Cantor) (k : ℕ) : tail k (tau p ρ k) = ρ := by
  funext n
  have h1 : ¬ k + 1 + n < k := by omega
  have h2 : k + 1 + n ≠ k := by omega
  have h3 : k + 1 + n - k - 1 = n := by omega
  simp only [tail, tau, h1, h2, h3, ite_false]

lemma view_tau (p ρ : Cantor) (k : ℕ) :
    view (tau p ρ k) p = fun l => decide (l ≤ approx k ρ) := by
  funext l
  simp only [view, d, (firstDiff_tau p ρ k).2, tail_tau]

lemma tendsto_tau (p ρ : Cantor) : Tendsto (tau p ρ) atTop (𝓝 p) :=
  tendsto_pi_nhds.2 fun n => tendsto_const_nhds.congr' (by
    filter_upwards [eventually_gt_atTop n] with k hk
    exact (tau_lt hk).symm)

/-- The Cantor space is uncountable (Cantor's diagonal argument). -/
lemma not_countable_cantor : ¬ Countable Cantor := by
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat Cantor
  obtain ⟨k, hk⟩ := hf fun n => !f n n
  have := congrFun hk k
  cases hfk : f k k <;> simp [hfk] at this

open Classical in
/-- The point over `p` whose cut over `p` is `l ↦ (l ≤ x ρ)`. -/
def yp (p ρ : Cantor) : Amb :=
  (p, fun b => if b = p then (fun l => decide (l ≤ x ρ)) else view p b)

/-- A closed subset of `Yset` whose projection to the base has `p` as an interior point
contains every point `yp p ρ`: the points over `tau p ρ k` converge to it. -/
lemma yp_mem {C : Set Amb} (hC : IsClosed C) (hCY : C ⊆ Yset) {p : Cantor}
    (hp : p ∈ interior (Prod.fst '' C)) (ρ : Cantor) : yp p ρ ∈ C := by
  classical
  have hev : ∀ᶠ k in atTop, tau p ρ k ∈ Prod.fst '' C :=
    (tendsto_tau p ρ).eventually (mem_interior_iff_mem_nhds.1 hp)
  let η : ℕ → Amb := fun k => if h : tau p ρ k ∈ Prod.fst '' C then h.choose else yp p ρ
  have hη : ∀ᶠ k in atTop, η k ∈ C ∧ (η k).1 = tau p ρ k := by
    filter_upwards [hev] with k hk
    simp only [η, hk, ↓reduceDIte]
    exact hk.choose_spec
  refine hC.mem_of_tendsto ?_ (hη.mono fun k hk => hk.1)
  have h1 : Tendsto (fun k => (η k).1) atTop (𝓝 p) :=
    (tendsto_tau p ρ).congr' (hη.mono fun k hk => hk.2.symm)
  have hpcase : ∀ l, Tendsto (fun k => (η k).2 p l) atTop (𝓝 ((yp p ρ).2 p l)) := by
    intro l
    refine tendsto_const_nhds.congr' ?_
    have hval : ∀ᶠ k in atTop, (η k).2 p l = decide (l ≤ approx k ρ) := by
      filter_upwards [hη] with k hk
      have hY := hCY hk.1
      rw [hY.2 p (by rw [hk.2]; exact (firstDiff_tau p ρ k).1.symm), hk.2, view_tau]
    by_cases hl : l ≤ x ρ
    · filter_upwards [hval] with k hk
      rw [hk]
      simp [yp, hl, hl.trans (x_le_approx k ρ)]
    · have : ∀ᶠ k in atTop, approx k ρ < l :=
        (tendsto_approx ρ).eventually (gt_mem_nhds (not_le.1 hl))
      filter_upwards [hval, this] with k hk hk'
      rw [hk]
      simp [yp, hl, hk']
  have h2 : Tendsto (fun k => (η k).2) atTop (𝓝 (yp p ρ).2) := by
    refine tendsto_pi_nhds.2 fun b => tendsto_pi_nhds.2 fun l => ?_
    by_cases hb : b = p
    · rw [hb]; exact hpcase l
    refine tendsto_const_nhds.congr' ?_
    have hagree : ∀ᶠ k in atTop, ∀ n < 2 * firstDiff p b + 1, tau p ρ k n = p n := by
      filter_upwards [eventually_ge_atTop (2 * firstDiff p b + 1)] with k hk n hn
      exact tau_lt (by omega)
    filter_upwards [hη, hagree] with k hk hk'
    obtain ⟨hne, hv⟩ := view_eq_of_agree (Ne.symm hb) hk'
    have hY := hCY hk.1
    rw [hY.2 b (by rw [hk.2]; exact Ne.symm hne), hk.2, hv]
    simp [yp, hb]
  exact h1.prodMk_nhds h2

/-- `Ysp` is not an `LΣ(≤ ω)`-space. -/
theorem not_lSigma_Y : ¬ IsLSigmaLeOmega Ysp := by
  rintro ⟨M, _, _, Ψ, hcov, hval, husc⟩
  obtain ⟨𝔅, h𝔅c, -, h𝔅⟩ := exists_countable_basis M
  let C : Set M → Set Amb := fun V => closure (Subtype.val '' ⋃ m ∈ V, Ψ m)
  have hCY : ∀ V, C V ⊆ Yset := fun V =>
    closure_minimal (by rintro _ ⟨y, -, rfl⟩; exact y.property) isClosed_Yset
  have hAc : ∀ V, IsClosed (Prod.fst '' C V) := fun V =>
    (isClosed_closure.isCompact.image continuous_fst).isClosed
  -- a point lying in every `C V` with `m ∈ V` lies in `Ψ m`
  have claim1 : ∀ m z, (∀ V ∈ 𝔅, m ∈ V → z ∈ C V) → z ∈ Subtype.val '' Ψ m := by
    intro m z hz
    by_contra hzK
    have hK : IsCompact (Subtype.val '' Ψ m) := (hval m).1.image continuous_subtypeVal
    obtain ⟨W, U, hW, hU, hKW, hzU, hWU⟩ := SeparatedNhds.of_isCompact_isCompact hK
      isCompact_singleton (disjoint_singleton_right.2 hzK)
    have hO : IsOpen {m' : M | Ψ m' ⊆ Subtype.val ⁻¹' W} :=
      husc _ (hW.preimage continuous_subtypeVal)
    have hmO : m ∈ {m' : M | Ψ m' ⊆ Subtype.val ⁻¹' W} := fun y hy => hKW ⟨y, hy, rfl⟩
    obtain ⟨V, hV, hmV, hVO⟩ := h𝔅.exists_subset_of_mem_open hmO hO
    have : C V ⊆ Uᶜ := closure_minimal (by
      rintro _ ⟨y, hy, rfl⟩
      obtain ⟨m', hm', hy'⟩ := mem_iUnion₂.1 hy
      exact fun hyU => Set.disjoint_left.1 hWU (hVO hm' hy') hyU) hU.isClosed_compl
    exact this (hz V hV hmV) (hzU rfl)
  -- a base point outside the frontiers of all the projections
  have hdense : Dense (⋂ V ∈ 𝔅, (frontier (Prod.fst '' C V))ᶜ) :=
    dense_biInter_of_isOpen (fun V _ => isClosed_frontier.isOpen_compl) h𝔅c
      (fun V _ => interior_eq_empty_iff_dense_compl.1 (interior_frontier (hAc V)))
  obtain ⟨p, hp⟩ := hdense.nonempty
  rw [mem_iInter₂] at hp
  let y0 : Ysp := ⟨(p, fun b => view p b), fun b => view_antitone p b, fun _ _ => rfl⟩
  have hy0 : y0 ∈ ⋃ m, Ψ m := by rw [hcov]; exact mem_univ _
  obtain ⟨m, hm⟩ := mem_iUnion.1 hy0
  have hyp : ∀ ρ, yp p ρ ∈ Subtype.val '' Ψ m := fun ρ => claim1 m _ fun V hV hmV => by
    have h0 : y0.val ∈ C V := subset_closure ⟨y0, mem_iUnion₂.2 ⟨m, hmV, hm⟩, rfl⟩
    have hpA : p ∈ Prod.fst '' C V := ⟨_, h0, rfl⟩
    have hpi : p ∈ interior (Prod.fst '' C V) := by
      by_contra hni
      exact hp V hV ⟨subset_closure hpA, hni⟩
    exact yp_mem isClosed_closure (hCY V) hpi ρ
  -- the points `yp p ρ` form a Sorgenfrey-like uncountable family in `Ψ m`
  have : SecondCountableTopology (Ψ m) := (hval m).2
  obtain ⟨𝔆, h𝔆c, -, h𝔆⟩ := exists_countable_basis (Ψ m)
  have hz : ∀ ρ, ∃ s : Ψ m, s.val.val = yp p ρ := fun ρ => by
    obtain ⟨y, hy, hyv⟩ := hyp ρ
    exact ⟨⟨y, hy⟩, hyv⟩
  choose z hzv using hz
  let N : Cantor → Set (Ψ m) := fun ρ => {s | s.val.val.2 p (x ρ) = true}
  have hN : ∀ ρ, IsOpen (N ρ) := fun ρ =>
    (isOpen_discrete {true}).preimage (by fun_prop : Continuous fun s : Ψ m => s.val.val.2 p (x ρ))
  have hzN : ∀ ρ ρ', z ρ' ∈ N ρ ↔ x ρ ≤ x ρ' := by
    intro ρ ρ'
    simp [N, hzv, yp]
  have hB : ∀ ρ, ∃ B ∈ 𝔆, z ρ ∈ B ∧ B ⊆ N ρ := fun ρ =>
    h𝔆.exists_subset_of_mem_open ((hzN ρ ρ).2 le_rfl) (hN ρ)
  choose B hB𝔆 hzB hBN using hB
  have hinj : Function.Injective fun ρ => (⟨B ρ, hB𝔆 ρ⟩ : 𝔆) := by
    intro ρ ρ' h
    have h' : B ρ = B ρ' := congrArg Subtype.val h
    apply x_injective
    refine le_antisymm ((hzN ρ ρ').1 (hBN ρ ?_)) ((hzN ρ' ρ).1 (hBN ρ' ?_))
    · rw [h']; exact hzB ρ'
    · rw [← h']; exact hzB ρ
  have := h𝔆c.to_subtype
  exact not_countable_cantor hinj.countable

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2230
