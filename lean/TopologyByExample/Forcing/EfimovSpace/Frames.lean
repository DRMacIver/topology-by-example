/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.Blocks

/-!
# Systems of nodes with refinements

There are two sources of finite sets of places to test at a node. For a thin family of
branches use singleton sets of first differences with earlier branches. Along a common
branch use an unbounded family of finite sets. In this second case a refinement may
replace the family by another unbounded family.

An induction on the stages of nodes proves that for almost all indices the tests are
split at every higher node, provided they are initially thick on each stationary subset.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.EfimovSpace

open OrdinalCombinatorics SplittingCompacta SplittingCompacta.System EfimovTree

/-- The first differences are taken below the cut `τ`, which is below `Δ`. If there are no
first differences to test, use a family `𝒦` of finite sets reaching arbitrarily far out. -/
structure TestData (Δ τ : Set OmegaOne) (𝒦 : Set (Set OmegaOne)) : Prop where
  cut : τ = ∅ ∨ τ = univ ∨ ∃ d, τ = Iio d
  subset : τ ⊆ Δ
  cases : (τ.Nonempty ∧ 𝒦 = ∅) ∨ (τ = ∅ ∧ Δ = univ ∧ (∀ L ∈ 𝒦, L.Finite) ∧
    ∀ ξ, ∃ L ∈ 𝒦, ∀ q ∈ L, ξ ≤ q)

/-- Tests at an index `u` of a stationary family. -/
def tests (τ A : Set OmegaOne) (x : OmegaOne → Branch) (𝒦 : Set (Set OmegaOne)) (u : OmegaOne) :
    Set (Set OmegaOne) :=
  {L | (∃ w ∈ A, w < u ∧ ∃ q < w, q ∈ τ ∧ IsDiff (x u) (x w) q ∧ L = {q}) ∨
    (L ∈ 𝒦 ∧ L ⊆ Iio u)}

/-- A refinement keeps all the tests on a stationary subset, possibly replacing the family
`𝒦`. Every node up to the given length splits the refined tests unless its stage is lower
than that of an earlier member. -/
structure IsRefined (S : System) (stage : OmegaOne → Branch → Ordinal.{0}) : Prop where
  refine : ∀ (Δ τ : Set OmegaOne) (γ : OmegaOne) (n : ℕ) (i : Bool) (A : Set OmegaOne)
    (a : OmegaOne → OmegaOne) (x : OmegaOne → Branch) (𝒦 : Set (Set OmegaOne)),
    (Δ = univ ∨ ∃ d, Δ = Iio d) → TestData Δ τ 𝒦 → (∀ q ∈ τ, Thin x q) → IsStat A →
    (∀ u ∈ A, ∀ q < u, q ∈ Δ → q < a u) → (Δ = univ ∨ ∀ u ∈ A, a u ≤ γ) →
    (∀ u ∈ A, ∀ L ∈ tests τ A x 𝒦 u, ∃ q ∈ L, n ≤ S.level (x u) (a u) q →
      S.real (a u) (x u) (S.level (x u) (a u) q) ≠ i) →
    ∃ A₁ ⊆ A, IsStat A₁ ∧ ∃ 𝒦', TestData Δ τ 𝒦' ∧ ∃ H : OmegaOne → Set (Set OmegaOne),
      (∀ u ∈ A₁, tests τ A₁ x 𝒦' u ⊆ H u) ∧
      (∀ u ∈ A₁, ∀ L ∈ H u, ∀ q ∈ L, q < u ∧ q ∈ Δ) ∧
      (∀ u ∈ A₁, ∀ L ∈ H u, ∃ q ∈ L, n ≤ S.level (x u) (a u) q →
        S.real (a u) (x u) (S.level (x u) (a u) q) ≠ i) ∧
      ∀ u ∈ A₁, ∀ b ≤ a u, (∀ q < u, q ∈ Δ → q < b) →
        (∃ w < u, w ∈ A ∧ stage b (x u) < stage (a w) (x w)) ∨ SplitsFamily S (H u) (x u) b
  separate : ∀ (x : Branch) (y : ℕ → Branch), (∀ n, y n ≠ x) →
    ∃ a, ∃ᶠ n in atTop, y n ∉ nb S x a

variable {S : System} {stage : OmegaOne → Branch → Ordinal.{0}} {A T Δ τ : Set OmegaOne}
  {x : OmegaOne → Branch} {D l : OmegaOne → OmegaOne} {γ δ u : OmegaOne}
  {𝒦 : Set (Set OmegaOne)}

theorem tests_mono (h : T ⊆ A) : tests τ T x 𝒦 u ⊆ tests τ A x 𝒦 u := by
  rintro L (⟨w, hw, h'⟩ | h')
  exacts [Or.inl ⟨w, h hw, h'⟩, Or.inr h']

theorem TestData.places (h : TestData Δ τ 𝒦) :
    ∀ L ∈ tests τ A x 𝒦 u, ∀ q ∈ L, q < u ∧ q ∈ Δ := by
  rintro L (⟨w, _, hwu, q, hq, hqτ, _, rfl⟩ | ⟨hL, hLu⟩) z hz
  · exact mem_singleton_iff.mp hz ▸ (show q < u ∧ q ∈ Δ from ⟨hq.trans hwu, h.subset hqτ⟩)
  · rcases h.cases with ⟨-, rfl⟩ | ⟨-, rfl, -⟩
    · exact hL.elim
    · exact ⟨hLu hz, mem_univ _⟩

theorem TestData.below (h : TestData Δ τ 𝒦) (x : OmegaOne → Branch) (A : Set OmegaOne)
    (hl : ∀ q, q < l u ↔ q < u ∧ q ∈ Δ) : ∀ L ∈ tests τ A x 𝒦 u, L ⊆ Iio (l u) :=
  fun L hL q hq ↦ (hl q).mpr (h.places L hL q hq)

/-- The tests on every part of the family are thick at the starting lengths. -/
def Starts (S : System) (Δ τ A : Set OmegaOne) (x : OmegaOne → Branch)
    (l : OmegaOne → OmegaOne) : Prop :=
  ∀ T ⊆ A, ∀ 𝒦, TestData Δ τ 𝒦 →
    ∀ᶠ u in clubs, u ∈ T → ThickFamily S (tests τ T x 𝒦 u) (x u) (l u) (l u)

private theorem good_aux (hS : IsRefined S stage) (hΔ : Δ = univ ∨ ∃ d, Δ = Iio d)
    (hx : ∀ q ∈ τ, Thin x q) (hl : ∀ u ∈ A, ∀ q, q < l u ↔ q < u ∧ q ∈ Δ)
    (hst : Starts S Δ τ A x l) (e : Ordinal.{0}) :
    ∀ T ⊆ A, ∀ 𝒦, TestData Δ τ 𝒦 → ∀ H : OmegaOne → Set (Set OmegaOne),
      (∀ u ∈ T, tests τ T x 𝒦 u ⊆ H u) → (∀ u ∈ T, ∀ L ∈ H u, L ⊆ Iio (l u)) →
      ∀ᶠ u in clubs, u ∈ T → ∀ b, l u ≤ b → (Δ = univ ∨ b ≤ γ) →
        stage b (x u) < e → SplitsFamily S (H u) (x u) b := by
  induction e using WellFoundedLT.induction with
  | ind e ih =>
  intro T hT 𝒦 h𝒦 H hdH hHl
  by_contra hbad
  rw [not_eventually_clubs] at hbad
  have : Nonempty OmegaOne := ⟨γ⟩
  have hw (u) (hu : u ∈ {u | ¬ (u ∈ T → ∀ b, l u ≤ b → (Δ = univ ∨ b ≤ γ) →
      stage b (x u) < e → SplitsFamily S (H u) (x u) b)}) :
      ∃ b, u ∈ T ∧ l u ≤ b ∧ (Δ = univ ∨ b ≤ γ) ∧ stage b (x u) < e ∧
        ∃ (v : Bool) (m : ℕ), ∀ L ∈ H u, ∃ q ∈ L,
          m ≤ S.level (x u) b q → S.real b (x u) (S.level (x u) b q) ≠ v := by
    simp only [mem_ofPred_eq, SplitsFamily, not_forall] at hu
    obtain ⟨hu, b, h₁, h₂, h₃, -, v, m, hm⟩ := hu
    refine ⟨b, hu, h₁, h₂, h₃, v, m + 1, fun L hL ↦ ?_⟩
    push Not at hm
    obtain ⟨q, hq, hv⟩ := hm L hL
    exact ⟨q, hq, fun hle ↦ hv (Nat.lt_of_succ_le hle)⟩
  choose! b hbT hlb hbγ hbe v m hvm using hw
  obtain ⟨⟨i, n⟩, hT₀⟩ := hbad.exists_fiber fun u ↦ (v u, m u)
  set T₀ := {u ∈ {u | ¬ (u ∈ T → ∀ b, l u ≤ b → (Δ = univ ∨ b ≤ γ) →
    stage b (x u) < e → SplitsFamily S (H u) (x u) b)} | (v u, m u) = (i, n)}
  have hTT : T₀ ⊆ T := fun u hu ↦ hbT u hu.1
  obtain ⟨T₁, h₁₀, hT₁, 𝒦', h𝒦', H', hdH', hHl', havoid, hgood⟩ :=
    hS.refine Δ τ γ n i T₀ b x 𝒦 hΔ h𝒦 hx hT₀
      (fun u hu q hq hqΔ ↦ ((hl u (hT (hTT hu)) q).mpr ⟨hq, hqΔ⟩).trans_le (hlb u hu.1))
      (or_iff_not_imp_left.mpr fun h u hu ↦ (hbγ u hu.1).resolve_left h) fun u hu L hL ↦ by
        obtain ⟨q, hq, hq'⟩ := hvm u hu.1 L (hdH u (hTT hu) (tests_mono hTT hL))
        have h₁ : v u = i := congrArg Prod.fst hu.2
        have h₂ : m u = n := congrArg Prod.snd hu.2
        exact ⟨q, hq, fun hle ↦ h₁ ▸ hq' (h₂.trans_le hle)⟩
  have hTA : T₁ ⊆ A := h₁₀.trans (hTT.trans hT)
  have hb' (u) (hu : u ∈ T₁) (L) (hL : L ∈ H' u) : L ⊆ Iio (l u) :=
    fun q hq ↦ (hl u (hTA hu) q).mpr (hHl' u hu L hL q hq)
  have hsmall : ∀ᶠ u in clubs, ∀ w < u, w ∈ T₀ → u ∈ T₁ → ∀ c, l u ≤ c → (Δ = univ ∨ c ≤ γ) →
      stage c (x u) < stage (b w) (x w) → SplitsFamily S (H' u) (x u) c := by
    refine eventually_diagonal fun w ↦ ?_
    by_cases hw : w ∈ T₀
    · exact (ih _ (hbe w hw.1) T₁ hTA 𝒦' h𝒦' H' hdH' hb').mono fun u hu _ ↦ hu
    · exact .of_forall fun _ h ↦ (hw h).elim
  obtain ⟨u, hu, h₁, h₂⟩ := hT₁.exists_of_eventually (hsmall.and (hst T₁ hTA 𝒦' h𝒦'))
  have hu₀ := (h₁₀ hu).1
  have hg (c) (hlc : l u ≤ c) (hcb : c ≤ b u) : SplitsFamily S (H' u) (x u) c := by
    refine (hgood u hu c hcb fun q hq hqΔ ↦
      ((hl u (hTA hu) q).mpr ⟨hq, hqΔ⟩).trans_le hlc).elim (fun ⟨w, hwu, hw, hlt⟩ ↦ ?_) id
    exact h₁ w hwu hw hu c hlc ((hbγ u hu₀).imp_right hcb.trans) hlt
  have hth := ((h₂ hu).mono (hdH' u hu)).propagate (hb' u hu)
    (fun c h h' ↦ hg c h h'.le) (hlb u hu₀)
  obtain ⟨L, hL, h⟩ :=
    hg (b u) (hlb u hu₀) le_rfl (hth.high (hb' u hu) (hlb u hu₀)) i n
  obtain ⟨q, hq, hq'⟩ := havoid u hu L hL
  exact hq' (h q hq).1.le (h q hq).2

/-- For almost all indices, every higher node splits the tests. -/
theorem IsRefined.good (hS : IsRefined S stage) (hΔ : Δ = univ ∨ ∃ d, Δ = Iio d)
    (hx : ∀ q ∈ τ, Thin x q) (hl : ∀ u ∈ A, ∀ q, q < l u ↔ q < u ∧ q ∈ Δ)
    (hst : Starts S Δ τ A x l) (hT : T ⊆ A) (h𝒦 : TestData Δ τ 𝒦) (γ : OmegaOne) :
    ∀ᶠ u in clubs, u ∈ T → ∀ b, l u ≤ b → (Δ = univ ∨ b ≤ γ) →
      SplitsFamily S (tests τ T x 𝒦 u) (x u) b := by
  obtain ⟨e, he⟩ := (Ordinal.bddAbove_of_small :
    BddAbove (range fun p : OmegaOne × Branch ↦ stage p.1 p.2))
  exact (good_aux hS hΔ hx hl hst (Order.succ e) T hT 𝒦 h𝒦 _ (fun _ _ ↦ subset_rfl)
    fun u hu ↦ h𝒦.below x T (hl u (hT hu))).mono fun u h hu b hb hγ ↦
      h hu b hb hγ (Order.lt_succ_of_le (he ⟨(b, x u), rfl⟩))

/-- If the places where earlier branches leave meet each test, one of those places works for
any given finite neighbourhood. -/
theorem IsRefined.exists_hood (hS : IsRefined S stage) (hx : ∀ q ∈ τ, Thin x q)
    (hst : Starts S univ τ A x id) (h𝒦 : TestData univ τ 𝒦)
    (hh : ∀ u ∈ A, ∀ L ∈ tests τ A x 𝒦 u, ∃ d ∈ L, d ∈ drops A x D u) :
    ∀ᶠ u in clubs, u ∈ A → ∀ F : Finset OmegaOne, ∃ d ∈ drops A x D u,
      ∀ z : Branch, IsDiff (x u) z d → z ∈ hood S (x u) F := by
  obtain ⟨o, -⟩ := exists_forall_lt countable_empty
  have hl (u q : OmegaOne) : q < id u ↔ q < u ∧ q ∈ (univ : Set OmegaOne) :=
    (and_iff_left (mem_univ q)).symm
  filter_upwards [hS.good (.inl rfl) hx (fun u _ ↦ hl u) hst subset_rfl h𝒦 o,
    hst A subset_rfl 𝒦 h𝒦] with u h₁ h₂ hu F
  obtain ⟨c, hc⟩ := exists_forall_lt (F.countable_toSet.insert u)
  have h := (h₂ hu).propagate (c := c) (h𝒦.below x A (hl u))
    (fun b hb _ ↦ h₁ hu b hb (.inl rfl)) (hc u (mem_insert _ _)).le
  exact (h _ (fun _ h ↦ lt_of_mem_drops h) (hh u hu)).exists_hood F fun b hb ↦
    hc b (mem_insert_of_mem _ hb)

private theorem starts_low (h : Recurrent A x D) (hD : ∀ v ∈ A, D v < v) :
    Starts S univ univ A x id := by
  intro T hT 𝒦 h𝒦
  obtain ⟨o, -⟩ := exists_forall_lt countable_empty
  filter_upwards [eventually_clubs.mpr (not_not_intro (h.mono hT).not_isStat |> not_not.mp |>
    fun h h' ↦ h (h'.mono fun u hu ↦ not_not.mp hu)), eventually_gt o] with u h₁ h₂ hu
  refine thickFamily_of_cofinal (fun ξ hξ ↦ ?_) ⟨o, h₂⟩
  obtain ⟨q, ⟨-, w, hw, hw', hq⟩, hξq⟩ := (not_not.mp fun h ↦ h₁ ⟨hu, h⟩) ξ hξ
  rcases hq with ⟨hqw, hq⟩ | ⟨-, hv, -⟩
  · exact ⟨{q}, Or.inl ⟨w, hw, hw', q, hqw, mem_univ _, hq, rfl⟩,
      fun _ h ↦ (mem_singleton_iff.mp h).symm ▸ hξq⟩
  · exact (hv.not_gt (hD _ (hT hw))).elim

private theorem starts_high (x : OmegaOne → Branch) (A : Set OmegaOne) :
    Starts S univ ∅ A x id := by
  intro T _ 𝒦 h𝒦
  rcases h𝒦.cases with ⟨⟨_, h⟩, -⟩ | ⟨-, -, hf, hu⟩
  · exact h.elim
  choose L hL hq using fun ξ ↦
    let ⟨ζ, hζ⟩ := exists_gt' ξ
    let ⟨L, hL, hq⟩ := hu ζ
    show ∃ L ∈ 𝒦, ∀ q ∈ L, ξ < q from ⟨L, hL, fun q h ↦ hζ.trans_le (hq q h)⟩
  choose b hb using fun ξ ↦ exists_forall_lt (hf _ (hL ξ)).countable
  obtain ⟨o, -⟩ := exists_forall_lt countable_empty
  filter_upwards [eventually_diagonal fun ξ ↦ eventually_gt (b ξ), eventually_gt o] with u h h₁ _
  exact thickFamily_of_cofinal (fun ξ hξ ↦ ⟨L ξ, Or.inr
    ⟨hL ξ, fun q hq ↦ (hb ξ q hq).trans (h ξ hξ)⟩, hq ξ⟩) ⟨o, h₁⟩

private theorem exists_of_eventually_imp (hA : IsStat A) {P : OmegaOne → Prop}
    (h : ∀ᶠ u in clubs, u ∈ A → P u) : ∃ u ∈ A, P u :=
  let ⟨u, hu, h⟩ := hA.exists_of_eventually h
  ⟨u, hu, h hu⟩

/-- The two applications to recurrent families use either first differences or prescribed
places above their indices along a single branch. -/
theorem IsRefined.recurrent (hS : IsRefined S stage) (hA : IsStat A) (h : Recurrent A x D)
    (hx : ∀ b, Thin x b) (hd : (∀ v ∈ A, D v < v) ∨ ((∀ v ∈ A, v ≤ D v) ∧
      ∀ u ∈ A, ∀ v ∈ A, v < u → AgreeBelow (x u) (x v) v)) :
    ∃ u ∈ A, ∀ F : Finset OmegaOne, ∃ d ∈ drops A x D u,
      ∀ z : Branch, IsDiff (x u) z d → z ∈ hood S (x u) F := by
  rcases hd with hd | ⟨hd, hc⟩
  · refine exists_of_eventually_imp hA (hS.exists_hood (D := D) (𝒦 := ∅) (fun q _ ↦ hx q)
      (starts_low h hd) ⟨.inr (.inl rfl), subset_rfl,
        .inl ⟨hA.exists_mem.imp fun _ _ ↦ mem_univ _, rfl⟩⟩ ?_)
    rintro u _ L (⟨w, hw, hwu, q, hqw, -, hq, rfl⟩ | ⟨h, -⟩)
    · exact ⟨q, mem_singleton _, hqw.trans hwu, w, hw, hwu, .inl ⟨hqw, hq⟩⟩
    · exact h.elim
  · let 𝒦 : Set (Set OmegaOne) := (fun w ↦ {D w}) '' A
    have h𝒦 : TestData univ ∅ 𝒦 := by
      refine ⟨.inl rfl, empty_subset _, .inr ⟨rfl, rfl, ?_, ?_⟩⟩
      · rintro _ ⟨w, hw, rfl⟩
        exact finite_singleton _
      · intro ξ
        obtain ⟨w, hw, hξ⟩ := hA.exists_gt ξ
        exact ⟨_, ⟨w, hw, rfl⟩, fun q hq ↦ (mem_singleton_iff.mp hq).symm ▸ hξ.le.trans (hd w hw)⟩
    refine exists_of_eventually_imp hA
      (hS.exists_hood (τ := ∅) (D := D) (fun _ h ↦ h.elim) (starts_high x A) h𝒦 ?_)
    rintro u hu L (⟨w, _, _, q, _, hq, _⟩ | ⟨⟨w, hw, rfl⟩, hL⟩)
    · exact hq.elim
    · have hwu := (hd w hw).trans_lt (hL (mem_singleton _))
      exact ⟨_, mem_singleton _, hL (mem_singleton _), w, hw, hwu,
        .inr ⟨rfl, hd w hw, hc u hu w hw hwu⟩⟩

/-! ### Families which first differ at one ordinal -/

variable {y : OmegaOne → Branch}

/-- For almost all indices, each short prefix of a thin family occurs at an earlier index
above the length of that prefix. -/
theorem earlier_prefix (hy : ∀ q ∈ τ, Thin y q) (T : Set OmegaOne) :
    ∀ᶠ u in clubs, ∀ q < u, q ∈ τ → u ∈ T →
      ∃ w ∈ T, q < w ∧ w < u ∧ upTo y q w = upTo y q u := by
  refine eventually_diagonal fun q ↦ ?_
  by_cases hq : q ∈ τ
  · let B := T ∩ Ioi q
    obtain ⟨C, hC, hc⟩ := SurjOn.exists_bijOn_subset (surjOn_image (upTo y q) B)
    have hcnt := hc.mapsTo.countable_of_injOn hc.injOn
      ((hy q hq).upTo.mono (image_subset_range _ _))
    obtain ⟨a, ha⟩ := exists_forall_lt hcnt
    filter_upwards [eventually_gt a, eventually_gt q] with u hu hqu _ huT
    obtain ⟨w, hw, he⟩ := hc.surjOn (mem_image_of_mem (upTo y q) (show u ∈ B from ⟨huT, hqu⟩))
    exact ⟨w, (hC hw).1, (hC hw).2, (ha w hw).trans hu, he⟩
  · exact .of_forall fun _ h ↦ (hq h).elim

/-- Every neighbourhood contains directions of first difference with other members of an
apart family, for almost every index. The bound on the tested differences stays fixed while
the lengths of the nodes increase from `δ` to `u`. -/
theorem IsRefined.exists_isDiff_hood (hS : IsRefined S stage) (hy : ∀ b < δ, Thin y b)
    (hd : Apart y δ) : ∀ᶠ u in clubs, ∀ F : Finset OmegaOne, ∃ v, ∃ d < δ,
      IsDiff (y u) (y v) d ∧ ∀ z : Branch, IsDiff (y u) z d → z ∈ hood S (y u) F := by
  have hne : (Iio δ).Nonempty := by
    by_contra! h
    obtain ⟨c, hc⟩ := exists_gt' δ
    exact hd δ c hc.ne fun b hb ↦ (h.subset hb).elim
  have h₁ : Starts S (Iio δ) (Iio δ) (Ioi δ) y fun _ ↦ δ := by
    intro T hT 𝒦 _
    filter_upwards [earlier_prefix (τ := Iio δ) hy T] with u h hu
    refine thickFamily_of_cofinal (fun ξ hξ ↦ ?_) hne
    obtain ⟨w, hw, -, hwu, he⟩ := h ξ (hξ.trans (hT hu)) hξ hu
    obtain ⟨q, hq, hdiff⟩ := not_agreeBelow_iff.mp (hd u w hwu.ne')
    refine ⟨{q}, Or.inl ⟨w, hw, hwu, q, hq.trans (hT hw), hq, hdiff, rfl⟩, ?_⟩
    rintro z hz
    rw [mem_singleton_iff.mp hz]
    obtain ⟨h₁, h₂⟩ := upTo_eq.mp he
    rcases lt_trichotomy ξ q with h | rfl | h
    exacts [h, (hdiff.2 h₂).elim, (hdiff.2 (h₁ q h)).elim]
  have hl (u) (hu : u ∈ Ioi δ) (q) : q < δ ↔ q < u ∧ q ∈ Iio δ :=
    ⟨fun h ↦ ⟨h.trans hu, h⟩, fun h ↦ h.2⟩
  have h₂ : Starts S univ (Iio δ) (Ioi δ) y id := by
    intro T hT 𝒦 h𝒦
    have ht : TestData (Iio δ) (Iio δ) 𝒦 := by
      rcases h𝒦.cases with h | h
      · exact ⟨h𝒦.cut, subset_rfl, .inl h⟩
      · exact (hne.ne_empty h.1).elim
    have hg := eventually_diagonal fun γ ↦ hS.good (l := fun _ ↦ δ) (.inr ⟨δ, rfl⟩)
      hy hl h₁ hT ht γ
    filter_upwards [hg, h₁ T hT 𝒦 ht] with u h₃ h₄ hu
    have h := (h₄ hu).propagate (ht.below (l := fun _ ↦ δ) (u := u) y T (hl u (hT hu)))
      (fun b hb hbu ↦ h₃ b hbu hu b hb (.inr le_rfl)) (hT hu).le
    intro H hH hh
    refine (h (H ∩ Iio δ) inter_subset_right fun L hL ↦ ?_).mono inter_subset_left
    obtain ⟨q, hq, hqH⟩ := hh L hL
    exact ⟨q, hq, hqH, ht.below (l := fun _ ↦ δ) (u := u) y T (hl u (hT hu)) L hL hq⟩
  have h𝒦 : TestData univ (Iio δ) ∅ := ⟨.inr (.inr ⟨δ, rfl⟩), subset_univ _, .inl ⟨hne, rfl⟩⟩
  have h : ∀ u ∈ Ioi δ, ∀ L ∈ tests (Iio δ) (Ioi δ) y ∅ u,
      ∃ d ∈ L, d ∈ drops (Ioi δ) y (fun _ ↦ δ) u := by
    rintro u _ L (⟨w, hw, hwu, q, hqw, -, hq, rfl⟩ | ⟨h, -⟩)
    · exact ⟨q, mem_singleton _, hqw.trans hwu, w, hw, hwu, .inl ⟨hqw, hq⟩⟩
    · exact h.elim
  filter_upwards [hS.exists_hood hy h₂ h𝒦 h, eventually_gt δ] with u h₃ h₄ F
  obtain ⟨d, ⟨-, w, hw, hwu, h | h⟩, hz⟩ := h₃ h₄ F
  · obtain ⟨q, hq, hdiff⟩ := not_agreeBelow_iff.mp (hd u w hwu.ne')
    exact ⟨w, d, h.2.unique hdiff ▸ hq, h.2, hz⟩
  · exact (h.2.1.not_gt hw).elim

end TopologyByExample.EfimovSpace
