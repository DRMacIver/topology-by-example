/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle010
public import TopologyByExample.Spaces.PengWu
public import TopologyByExample.Theorems.LeafBundle032
public import TopologyByExample.Theorems.TinyBundle027
public import TopologyByExample.Theorems.CollectionwisePairs
public import TopologyByExample.Theorems.MillerPlaneContinuum
public import TopologyByExample.Spaces.MooreRationalFan
public import TopologyByExample.Theorems.CompleteArcSpace
public import TopologyByExample.Theorems.DoubleJonesConnected
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.TinyBundle044
public import TopologyByExample.Theorems.TinyBundle052
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.SparseTwin001
public import TopologyByExample.Spaces.SparseTwin011
public import TopologyByExample.Spaces.SparseTwin016
public import TopologyByExample.Spaces.SparseTwin017
public import TopologyByExample.Spaces.SparseTwin046
public import TopologyByExample.Spaces.SparseTwin052
public import TopologyByExample.Spaces.SparseTwin055
public import TopologyByExample.Spaces.UpperSetFinsetReal
public import TopologyByExample.Theorems.LeafBundle028
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.SuslinTreeCompletion
public import TopologyByExample.Theorems.CrookedPlaneRefinement
public import TopologyByExample.Theorems.LeafBundle014
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin011
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.TreeIncidenceRealisation

/-!
# The real vector span of the Peng–Wu generators

The real subspace `PengWuVec.Space` of `ω₁ → ℝ` spanned by the Peng–Wu generators
is a locally convex topological vector space that is hereditarily Lindelöf,
Fréchet–Urysohn, nonseparable, arc-connected, locally arc-connected, and of
cardinality continuum. Multiplying by `ℝ^ℕ` and the space of eventually zero
real sequences yields `PengWuVec.Meagre`, a meagre non-σ-compact space with the
same separation, convergence, connectedness, and cardinality properties.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.OpenProblems.Solutions.MooreLSpace
open TopologyByExample.PengWu

namespace TopologyByExample.PengWuVec

/-! ### Definition and basic algebraic properties -/

/-- The real vector subspace of `Ω → ℝ` spanned by the Peng–Wu generators. -/
def submodule : Submodule ℝ (Ω → ℝ) := Submodule.span ℝ (range generator)

/-- The real vector span of the Peng–Wu generators with the product subspace topology. -/
abbrev Space := ↥submodule

/-- The indexed generating family as elements of `Space`. -/
def gen (β : Ω) : Space := ⟨generator β, Submodule.subset_span (mem_range_self β)⟩

/-- Evaluate a real linear combination of generators at coordinate `α`. -/
def evaluate (s : Finset Ω) (f : Ω → ℝ) (α : Ω) : ℝ :=
  ∑ j ∈ s, f j * generator j α

/-- Every element of `Space` is a finite real linear combination of generators. -/
theorem word_representation (x : Space) :
    ∃ (s : Finset Ω) (f : Ω → ℝ), ∀ t ⊇ s, ∀ α, x.val α = evaluate t f α := by
  classical
  obtain ⟨x, hx⟩ := x
  change ∃ (s : Finset Ω) (f : Ω → ℝ), ∀ t ⊇ s, ∀ α, x α = evaluate t f α
  induction hx using Submodule.span_induction with
  | mem z hz =>
    obtain ⟨j, rfl⟩ := hz
    refine ⟨{j}, fun i ↦ if i = j then 1 else 0, fun t ht α ↦ ?_⟩
    have hj := Finset.singleton_subset_iff.mp ht
    simp only [evaluate, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', hj, ↓reduceIte]
  | zero => exact ⟨∅, 0, fun t _ α ↦ by simp [evaluate]⟩
  | add x y _ _ hx hy =>
    obtain ⟨s, f, hf⟩ := hx
    obtain ⟨u, g, hg⟩ := hy
    refine ⟨s ∪ u, f + g, fun t ht α ↦ ?_⟩
    rw [Pi.add_apply, hf t (Finset.subset_union_left.trans ht),
      hg t (Finset.subset_union_right.trans ht)]
    simp only [evaluate, Pi.add_apply, add_mul, Finset.sum_add_distrib]
  | smul c x _ hx =>
    obtain ⟨s, f, hf⟩ := hx
    refine ⟨s, fun j ↦ c * f j, fun t ht α ↦ ?_⟩
    rw [Pi.smul_apply, smul_eq_mul, hf t ht α, evaluate, evaluate, Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ ↦ by ring

/-- Every point of `Space` vanishes from some countable ordinal onwards. -/
theorem bounded_support (x : Space) : ∃ β : Ω, ∀ α, β ≤ α → x.val α = 0 := by
  obtain ⟨s, f, hf⟩ := word_representation x
  refine ⟨s.sup id, fun α hα ↦ ?_⟩
  rw [hf s Finset.Subset.rfl α, evaluate]
  refine Finset.sum_eq_zero fun j hj ↦ ?_
  have hle : j ≤ α := (Finset.le_sup (f := id) hj).trans hα
  rw [generator, ite_eq_right (not_lt.mpr hle), mul_zero]

/-- `Space` admits a topological group structure via addition. -/
theorem group : AdmitsTopologicalGroupStructure Space :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

/-- `Space` is not separable because every countable subset vanishes above some ordinal. -/
theorem not_separable : ¬SeparableSpace Space := by
  intro h
  obtain ⟨D, hd, hdense⟩ := h.exists_countable_dense
  choose b hb using bounded_support
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (hd.image b)
  have ho : IsOpen {x : Space | x.val δ ≠ 0} :=
    isOpen_ne_fun ((continuous_apply δ).comp continuous_subtypeVal) continuous_const
  obtain ⟨x, hx, hxd⟩ := hdense.inter_open_nonempty _ ho
    ⟨gen (Order.succ δ), generator_ne (Order.lt_succ δ)⟩
  exact hx (hb x δ (hδ (mem_image_of_mem b hxd)))

/-! ### Hereditary Lindelöfness -/

private theorem continuousAt_pulse {x : ℝ} (h : Int.fract x ≠ 0) : ContinuousAt pulse x := by
  have hf := continuousAt_fract (show x ≠ ↑⌊x⌋ from
    fun he ↦ h (Int.fract_eq_zero_iff.mpr ⟨_, he.symm⟩))
  have hi := hf.inv₀ h
  exact hi.mul (Real.continuous_sin.continuousAt.comp hi)

private theorem offset_distinct {l : ℕ} {α : Ω} {b : Fin (l + 1) → Ω} (hb : StrictMono b)
    (ha : α < b 0) (d : Fin (l + 1) → ℤ) (j : Fin l) :
    Int.fract (-(theta α * d 0 + theta (b 0)) +
      (theta α * d j.succ + theta (b j.succ))) ≠ 0 := by
  have hlt := hb j.succ_pos
  let M := hull (theta '' Iio (b j.succ))
  have hm : theta α ∈ M := Submodule.subset_span (mem_insert_of_mem _ ⟨α, ha.trans hlt, rfl⟩)
  have hk : theta (b 0) ∈ M := Submodule.subset_span (mem_insert_of_mem _ ⟨_, hlt, rfl⟩)
  have hd (i) : theta α * d i ∈ M := by
    simpa only [mul_comm, Rat.smul_def, Rat.cast_intCast] using M.smul_mem (d i : ℚ) hm
  intro he
  obtain ⟨n, hn⟩ := Int.fract_eq_zero_iff.mp he
  apply theta_avoid _ (q := 1) one_ne_zero (M.sub_mem (hd j.succ) (M.add_mem (hd 0) hk))
  refine (AddCircle.coe_eq_zero_iff _).mpr ⟨n, ?_⟩
  rw [zsmul_one, hn]
  push_cast
  ring

private theorem approximate_real {l : ℕ} (c : Fin (l + 1) → ℝ) (hc : c 0 ≠ 0)
    (s : Fin (l + 1) → ℝ) (hs : ∀ j : Fin l, Int.fract (-s 0 + s j.succ) ≠ 0)
    {U : Set ℝ} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ x : ℝ, (∑ j, c j * pulse (x + s j)) ∈ U ∧ ∀ j, Int.fract (x + s j) ≠ 0 := by
  obtain ⟨y, hy⟩ := hu
  let g := fun t : ℝ ↦ ∑ j : Fin l, c j.succ * pulse (t - s 0 + s j.succ)
  have hg : ContinuousAt g 0 := by
    refine tendsto_finsetSum _ fun j _ ↦ tendsto_const_nhds.mul ?_
    have hh : ContinuousAt (fun t ↦ t - s 0 + s j.succ) (0 : ℝ) := by fun_prop
    exact (continuousAt_pulse (by simpa using hs j)).comp hh
  have hev : ∀ᶠ t in 𝓝 (0 : ℝ), ∀ j : Fin l, Int.fract (t - s 0 + s j.succ) ≠ 0 := by
    refine eventually_all.mpr fun j ↦ ?_
    have hh : ContinuousAt (fun t ↦ t - s 0 + s j.succ) (0 : ℝ) := by fun_prop
    have h' : Int.fract (0 - s 0 + s j.succ) ≠ 0 := by simpa only [zero_sub, ne_eq] using hs j
    have hf := continuousAt_fract (show (0 : ℝ) - s 0 + s j.succ ≠ ↑⌊0 - s 0 + s j.succ⌋
      from fun he ↦ h' (Int.fract_eq_zero_iff.mpr ⟨_, he.symm⟩))
    exact (hf.tendsto.comp hh.tendsto).eventually (isOpen_ne.mem_nhds h')
  have hv : ∀ᶠ t in 𝓝 (0 : ℝ), y - g 0 + g t ∈ U :=
    (tendsto_const_nhds.add hg).eventually (ho.mem_nhds (by simpa using hy))
  obtain ⟨r, hr, hr'⟩ := mem_nhdsGT_iff_exists_Ioo_subset.mp
    (mem_nhdsWithin_of_mem_nhds (hev.and hv))
  obtain ⟨t, ht, ht'⟩ := wave_hits ((y - g 0) / c 0) (lt_min (show 0 < r from hr) one_pos)
  obtain ⟨h₁, h₂⟩ := hr' ⟨ht.1, ht.2.trans_le (min_le_left _ _)⟩
  have hf : Int.fract (t - s 0 + s 0) = t := by
    rw [sub_add_cancel, Int.fract_eq_self.mpr ⟨ht.1.le, ht.2.trans_le (min_le_right _ _)⟩]
  refine ⟨t - s 0, ?_, Fin.cases (by rw [hf]; exact ht.1.ne') h₁⟩
  rw [Fin.sum_univ_succ, pulse, hf, ht', mul_div_cancel₀ _ hc]
  exact h₂

private theorem phase_neighbourhood_real {l : ℕ} {α : Ω} {b : Fin (l + 1) → Ω}
    (hb : StrictMono b) (ha : α < b 0) (d : Fin (l + 1) → ℤ)
    (c₀ : Fin (l + 1) → ℝ) (hc₀ : c₀ 0 ≠ 0) {U : Set ℝ} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ O : Set UnitAddCircle, IsOpen O ∧ O.Nonempty ∧
      ∃ V ∈ 𝓝 (theta α), ∃ W ∈ 𝓝 (theta ∘ b), ∃ C ∈ 𝓝 c₀,
        ∀ x : ℝ, (x : UnitAddCircle) ∈ O → ∀ y ∈ V, ∀ z ∈ W, ∀ c ∈ C,
          (∑ j, c j * pulse (x + (y * d j + z j))) ∈ U := by
  let s := fun j ↦ theta α * d j + theta (b j)
  obtain ⟨x, hx, hx'⟩ := approximate_real c₀ hc₀ s (offset_distinct hb ha d) ho hu
  let F := fun p : ℝ × ℝ × (Fin (l + 1) → ℝ) × (Fin (l + 1) → ℝ) ↦
    ∑ j, p.2.2.2 j * pulse (p.1 + (p.2.1 * d j + p.2.2.1 j))
  have hcont : ContinuousAt F (x, theta α, theta ∘ b, c₀) := by
    refine tendsto_finsetSum _ fun j _ ↦ ?_
    have hc1 : Continuous (fun p : ℝ × ℝ × (Fin (l + 1) → ℝ) × (Fin (l + 1) → ℝ) ↦
        p.2.2.2 j) :=
      (continuous_apply j).comp (continuous_snd.comp (continuous_snd.comp continuous_snd))
    have hc2 : Continuous (fun p : ℝ × ℝ × (Fin (l + 1) → ℝ) × (Fin (l + 1) → ℝ) ↦
        p.1 + (p.2.1 * d j + p.2.2.1 j)) := by fun_prop
    exact (hc1.tendsto _).mul ((continuousAt_pulse (hx' j)).tendsto.comp (hc2.tendsto _))
  obtain ⟨P, hp, Q₁, hq₁, ht⟩ := mem_nhds_prod_iff.mp (hcont.preimage_mem_nhds (ho.mem_nhds hx))
  obtain ⟨V, hv, Q₂, hq₂, hs₁⟩ := mem_nhds_prod_iff.mp hq₁
  obtain ⟨W, hw, C, hc, hs₂⟩ := mem_nhds_prod_iff.mp hq₂
  obtain ⟨P', hP, hP', hxP⟩ := mem_nhds_iff.mp hp
  refine ⟨(fun r : ℝ ↦ (r : UnitAddCircle)) '' P', QuotientAddGroup.isOpenMap_coe P' hP',
    ⟨_, mem_image_of_mem _ hxP⟩, V, hv, W, hw, C, hc, ?_⟩
  rintro t ⟨r, hr, he⟩ y hy z hz c hcm
  simp_rw [pulse_shift (x := t) (y := r) he.symm]
  exact ht (show (r, y, z, c) ∈ P ×ˢ Q₁ from ⟨hP hr, hs₁ ⟨hy, hs₂ ⟨hz, hcm⟩⟩⟩)

private theorem condensation_of {k : ℕ} {T : Type*} [TopologicalSpace T] [SecondCountableTopology T]
    (A : Set (Fin k → Ω)) (ha : ∀ γ, ∃ a ∈ A, ∀ i, γ < a i)
    (φ : (Fin k → Ω) → T) (β : Ω) :
    ∃ a ∈ A, (∀ i, β < a i) ∧ ∀ V ∈ 𝓝 (φ a), ∀ γ,
      ∃ u ∈ A, φ u ∈ V ∧ ∀ i, γ < u i := by
  choose f hf hg using fun ξ ↦ ha (max β ξ)
  by_contra! h
  have hx (ξ : Ω) : ∃ V ∈ countableBasis T, φ (f ξ) ∈ V ∧
      ∃ γ, ∀ u ∈ A, φ u ∈ V → ∃ i, u i ≤ γ := by
    obtain ⟨U, hu, γ, hγ⟩ := h _ (hf ξ) (fun i ↦ (le_max_left _ _).trans_lt (hg ξ i))
    obtain ⟨V, hv, hx, hvu⟩ := (isBasis_countableBasis T).mem_nhds_iff.mp hu
    exact ⟨V, hv, hx, γ, fun u h' hu' ↦ hγ u h' (hvu hu')⟩
  choose V hv hV γ hγ using hx
  obtain ⟨_, -, hS⟩ := exists_not_bddAbove_fiber_of_mapsTo
    (show ¬BddAbove (univ : Set Ω) from not_bddAbove_univ)
    (f := V) (countable_countableBasis T) (fun ξ _ ↦ hv ξ)
  obtain ⟨ξ, hξ⟩ := nonempty_of_not_bddAbove hS
  obtain ⟨η, hη, hη'⟩ := not_bddAbove_iff.mp hS (γ ξ)
  have he : V ξ = V η := Eq.trans hξ.2 (Eq.symm hη.2)
  obtain ⟨i, hi⟩ := hγ ξ _ (hf η) (he.symm ▸ hV η)
  exact (hη'.trans ((le_max_right _ _).trans_lt (hg η i))).not_ge hi

private theorem bounded_orbit_real {k : ℕ} {A : Set (Fin k → Ω)}
    (ha : ∀ γ, ∃ a ∈ A, ∀ i, γ < a i) (hm : ∀ a ∈ A, StrictMono a)
    {U : Set (Fin k → UnitAddCircle)} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ N : ℕ, ∃ A' ⊆ A, (∀ γ, ∃ a ∈ A', ∀ i, γ < a i) ∧
      ∀ a ∈ A', ∀ u : Fin k → UnitAddCircle, ∃ m ≤ N,
        u + m • (fun i ↦ (theta (a i) : UnitAddCircle)) ∈ U := by
  choose f hf hg using ha
  choose N hN using fun ξ ↦ uniformKronecker k _ (theta_independent.comp _ (hm _ (hf ξ)).injective)
    U ho hu
  obtain ⟨n, hs⟩ := exists_not_bddAbove_fiber
    (show ¬BddAbove (univ : Set Ω) from not_bddAbove_univ) N
  refine ⟨n, f '' (univ ∩ N ⁻¹' {n}), image_subset_iff.mpr (fun ξ _ ↦ hf ξ), ?_, ?_⟩
  · intro γ
    obtain ⟨ξ, hξ, hh⟩ := not_bddAbove_iff.mp hs γ
    exact ⟨f ξ, mem_image_of_mem _ hξ, fun i ↦ hh.trans (hg ξ i)⟩
  · rintro _ ⟨ξ, hξ, rfl⟩
    rw [← show N ξ = n from hξ.2]
    exact hN ξ

private theorem simultaneous_real {k l : ℕ} (hc : OscHypothesis count) (hd : OffsetHypothesis count)
    {A : Set (Fin k → Ω)} {B : Set (Fin (l + 1) → Ω)}
    (ha : ∀ γ, ∃ a ∈ A, ∀ i, γ < a i) (hb : ∀ γ, ∃ b ∈ B, ∀ j, γ < b j)
    (hma : ∀ a ∈ A, StrictMono a) (hmb : ∀ b ∈ B, StrictMono b)
    (coeff : (Fin (l + 1) → Ω) → (Fin (l + 1) → ℝ)) (hcoeff : ∀ b ∈ B, coeff b 0 ≠ 0)
    (U : Fin k → Set ℝ) (ho : ∀ i, IsOpen (U i)) (hu : ∀ i, (U i).Nonempty) :
    ∃ a ∈ A, ∃ b ∈ B, (∀ i, a i < b 0) ∧
      ∀ i, (∑ j, coeff b j * generator (b j) (a i)) ∈ U i := by
  obtain ⟨A', hA, B', hB, ha', hb', d, he⟩ := hd k l A B ha hb hma hmb
  obtain ⟨σ, hσ, -, hnearA⟩ := condensation_of A' ha' (fun a ↦ theta ∘ a) ⊥
  obtain ⟨δ, hδ⟩ := (finite_range σ).bddAbove
  obtain ⟨η, hη, hη', hnearB⟩ :=
    condensation_of B' hb' (fun b ↦ (theta ∘ b, coeff b)) δ
  choose O hO hne V hv W hw C hC hhit using fun i ↦ phase_neighbourhood_real (hmb _ (hB hη))
    ((hδ (mem_range_self i)).trans_lt (hη' 0)) (d i) (coeff η) (hcoeff η (hB hη)) (ho i) (hu i)
  let A₀ := {a ∈ A' | ∀ i, theta (a i) ∈ V i}
  let B₀ := {b ∈ B' | (∀ i, theta ∘ b ∈ W i) ∧ (∀ i, coeff b ∈ C i)}
  have ha₀ : ∀ γ, ∃ a ∈ A₀, ∀ i, γ < a i := by
    intro γ
    have hev : ∀ᶠ x in 𝓝 (theta ∘ σ), ∀ i, x i ∈ V i :=
      eventually_all.mpr fun i ↦ (continuous_apply i).continuousAt (hv i)
    obtain ⟨a, h, hh, h'⟩ := hnearA _ hev γ
    exact ⟨a, ⟨h, hh⟩, h'⟩
  have hb₀ : ∀ γ, ∃ b ∈ B₀, ∀ j, γ < b j := by
    intro γ
    have hev₁ : ∀ᶠ p : (Fin (l + 1) → ℝ) × (Fin (l + 1) → ℝ) in 𝓝 (theta ∘ η, coeff η),
        ∀ i, p.1 ∈ W i :=
      eventually_all.mpr fun i ↦ continuous_fst.continuousAt (hw i)
    have hev₂ : ∀ᶠ p : (Fin (l + 1) → ℝ) × (Fin (l + 1) → ℝ) in 𝓝 (theta ∘ η, coeff η),
        ∀ i, p.2 ∈ C i :=
      eventually_all.mpr fun i ↦ continuous_snd.continuousAt (hC i)
    obtain ⟨b, h, hh, h'⟩ := hnearB _ (hev₁.and hev₂) γ
    exact ⟨b, ⟨h, hh⟩, h'⟩
  choose t ht using hne
  obtain ⟨N, A₁, hsub, ha₁, horbit⟩ := bounded_orbit_real ha₀
    (fun a h ↦ hma a (hA h.1)) (isOpen_set_pi (toFinite univ) (fun i _ ↦ hO i))
    ⟨t, fun i _ ↦ ht i⟩
  let D := (fun b : Fin (l + 1) → Ω ↦ b 0) '' B₀
  have hD : ∀ γ, ∃ c ∈ D, γ < c := by
    intro γ
    obtain ⟨b, h, h'⟩ := hb₀ γ
    exact ⟨b 0, mem_image_of_mem _ h, h' 0⟩
  obtain ⟨a, ha₁', f, hf, hlt, hosc⟩ := hc k A₁ D ha₁ hD N
  obtain ⟨m, hm, hphase⟩ := horbit a ha₁' fun i ↦
    count (a i) (f 0) • (theta (a i) : UnitAddCircle)
  let m' : Fin (N + 1) := ⟨m, Nat.lt_succ_of_le hm⟩
  obtain ⟨b, hb₀', hb'⟩ := hf m'
  change b 0 = f m' at hb'
  have hab (i) : a i < b 0 := hb'.symm ▸ hlt i m'
  have ha₀' := hsub ha₁'
  refine ⟨a, hA ha₀'.1, b, hB hb₀'.1, hab, fun i ↦ ?_⟩
  let x := theta (a i) * count (a i) (b 0)
  have hx : (x : UnitAddCircle) ∈ O i := by
    unfold x
    rw [hb', hosc, mul_comm, ← nsmul_eq_mul, AddCircle.coe_nsmul, add_smul]
    exact hphase i trivial
  convert hhit i x hx _ (ha₀'.2 i) _ (hb₀'.2.1 i) _ (hb₀'.2.2 i) using 1
  apply Finset.sum_congr rfl
  intro j _
  have hbj : a i < b j := (hab i).trans_le ((hmb b (hB hb₀'.1)).monotone (Fin.zero_le j))
  rw [generator, ite_eq_left hbj]
  have hij : (count (a i) (b j) : ℝ) = count (a i) (b 0) + (d i j : ℝ) := by
    exact_mod_cast he a ha₀'.1 b hb₀'.1 hab i j
  change _ * pulse (theta (a i) * count (a i) (b j) + theta (b j)) = _
  rw [hij, mul_add, add_assoc]
  rfl

private theorem basic {x : Space} {U : Set Space} (ho : IsOpen U) (hx : x ∈ U) (ξ : Ω) :
    ∃ (s : Finset Ω) (f : Ω → ℝ) (V : Ω → Set ℝ), ξ ∈ s ∧
      (∀ α, x.val α = evaluate s f α) ∧ (∀ α ∈ s, IsOpen (V α) ∧ x.val α ∈ V α) ∧
      ∀ y : Space, (∀ α ∈ s, y.val α ∈ V α) → y ∈ U := by
  obtain ⟨t, f, hf⟩ := word_representation x
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp hw x.val hx
  let s := insert ξ (F ∪ t)
  have hF : F ⊆ s := Finset.subset_union_left.trans (Finset.subset_insert _ _)
  have ht : t ⊆ s := Finset.subset_union_right.trans (Finset.subset_insert _ _)
  refine ⟨s, f, fun α ↦ if α ∈ F then V α else univ, Finset.mem_insert_self _ _,
    hf s ht, ?_, ?_⟩
  · intro α _
    dsimp only
    split
    · rename_i h
      exact hv α h
    · exact ⟨isOpen_univ, trivial⟩
  · intro y hy
    apply hs (a := y.val)
    intro α h
    have hh : α ∈ F := h
    simpa only [hh, ↓reduceIte] using hy α (hF hh)

private theorem countable_empty_H {R : Finset Ω} {x : Ω → Space} {U : Ω → Set Space}
    (ho : ∀ ξ, IsOpen (U ξ)) (hx : ∀ ξ, x ξ ∈ U ξ)
    (hsep : ∀ ξ η, ξ < η → x η ∉ U ξ)
    {S : Set Ω} {f : Ω → Ω → ℝ}
    (hrep : ∀ ξ ∈ S, ∀ α, (x ξ).val α = evaluate R (f ξ) α) : S.Countable := by
  let ψ : (R → ℝ) → (Ω → ℝ) := fun c α ↦ ∑ j : R, c j * generator j.val α
  have hψ : Continuous ψ := by
    refine continuous_pi fun α ↦ ?_
    change Continuous fun c : R → ℝ ↦ ∑ j : R, c j * generator j.val α
    fun_prop
  let φ : (R → ℝ) → Space := fun c ↦
    ⟨ψ c, by
      have heq : ψ c = ∑ j : R, c j • generator j.val := by
        ext α; simp only [Finset.univ_eq_attach, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, ψ]
      rw [heq]
      exact Submodule.sum_mem submodule fun j _ ↦
        Submodule.smul_mem submodule (c j) (Submodule.subset_span (mem_range_self j.val))⟩
  have hφ : Continuous φ := hψ.subtype_mk _
  let g : Ω → (R → ℝ) := fun ξ j ↦ f ξ j.val
  have hgx (ξ : Ω) (hξ : ξ ∈ S) : φ (g ξ) = x ξ := by
    apply Subtype.ext
    ext α
    rw [hrep ξ hξ α]
    exact (Finset.sum_coe_sort R (fun j ↦ f ξ j * generator j α)).trans rfl
  let V : Ω → Set (R → ℝ) := fun ξ ↦ φ ⁻¹' U ξ
  have hVo (ξ) : IsOpen (V ξ) := (ho ξ).preimage hφ
  have hcov : g '' S ⊆ ⋃ ξ ∈ S, V ξ := by
    rintro _ ⟨ξ, hξ, rfl⟩
    exact mem_biUnion hξ (show φ (g ξ) ∈ U ξ by rw [hgx ξ hξ]; exact hx ξ)
  obtain ⟨T, hTS, hTc, hTcov⟩ :=
    (HereditarilyLindelofSpace.isLindelof (g '' S)).elim_countable_subcover_image
      (fun ξ _ ↦ hVo ξ) hcov
  refine ((OmegaOne.countable_Iic (OmegaOne.bddAbove_of_countable hTc).choose).mono ?_)
  intro η hη
  obtain ⟨ξ, hξT, hξV⟩ := mem_iUnion₂.mp (hTcov (mem_image_of_mem g hη))
  have hηU : x η ∈ U ξ := by rw [← hgx η hη]; exact hξV
  have hle : η ≤ ξ := le_of_not_gt fun hlt ↦ hsep ξ η hlt hηU
  exact hle.trans ((OmegaOne.bddAbove_of_countable hTc).choose_spec hξT)

private theorem clean (h : ¬HereditarilyLindelofSpace Space) :
    ∃ (S : Set Ω) (D H : Ω → Finset Ω) (f : Ω → Ω → ℝ) (V : Ω → Ω → Set ℝ),
      ¬BddAbove S ∧
      (∀ ξ ∈ S, (H ξ).Nonempty ∧ H ξ ⊆ D ξ ∧ ∀ j ∈ H ξ, f ξ j ≠ 0) ∧
      (∀ ξ ∈ S, ∀ α ∈ D ξ, V ξ α ∈ countableBasis ℝ ∧ evaluate (H ξ) (f ξ) α ∈ V ξ α) ∧
      (∀ ξ ∈ S, ∀ η ∈ S, ξ < η → ∀ α ∈ D ξ, ∀ β ∈ D η, α < β) ∧
      ∀ ξ ∈ S, ∀ η ∈ S, ξ < η →
        ¬∀ α ∈ D ξ, evaluate (H η) (f η) α ∈ V ξ α := by
  classical
  obtain ⟨x, U, ho, hx, hsep⟩ := exists_rightSeparated_of_not_hereditarilyLindelofSpace' h
  choose G f W hm he hw hU using fun ξ ↦ basic (ho ξ) (hx ξ) ξ
  have hunc : ¬(G '' univ).Countable := by
    intro hc
    refine not_countable_univ (α := Ω)
      ((hc.biUnion fun t _ ↦ t.finite_toSet.countable).mono ?_)
    exact fun ξ _ ↦ mem_biUnion (mem_image_of_mem G (mem_univ ξ)) (hm ξ)
  obtain ⟨S₀, -, h₀, hi⟩ := exists_injOn_not_bddAbove G hunc
  obtain ⟨S₁, -, h₁, R, hR⟩ := exists_indexed_deltaSystem h₀ G hi
  have hRG (ξ) (hξ : ξ ∈ S₁) : R ⊆ G ξ := by
    obtain ⟨η, hη, hξη⟩ := not_bddAbove_iff.mp h₁ ξ
    rw [← hR ξ hξ η hη hξη.ne]
    exact Finset.inter_subset_left
  let D := fun ξ ↦ G ξ \ R
  let H := fun ξ ↦ (D ξ).filter (fun j ↦ f ξ j ≠ 0)
  have split (ξ) (hξ : ξ ∈ S₁) (α) :
      (x ξ).val α = evaluate (H ξ) (f ξ) α + evaluate R (f ξ) α := by
    rw [he]
    unfold evaluate H D
    rw [Finset.sum_filter_of_ne, Finset.sum_sdiff (hRG ξ hξ)]
    exact fun j _ hn hj ↦ hn (by rw [hj]; simp)
  have hbad : {ξ ∈ S₁ | H ξ = ∅}.Countable := by
    apply countable_empty_H (R := R) ho hx hsep (f := f)
    rintro ξ ⟨hξ, hH⟩ α
    rw [split ξ hξ α, hH, evaluate, Finset.sum_empty, zero_add]
  let S₂ := S₁ \ {ξ ∈ S₁ | H ξ = ∅}
  have h₂ : ¬BddAbove S₂ := not_bddAbove_diff h₁ hbad
  have fail (γ) : (S₂ ∩ {ξ | ¬∀ α ∈ D ξ, γ < α}).Countable := by
    refine ((OmegaOne.countable_Iic γ).biUnion fun α _ ↦
      (show {ξ ∈ S₂ | α ∈ D ξ}.Subsingleton from ?_).countable).mono ?_
    · intro ξ hξ η hη
      by_contra hn
      have hmem := Finset.mem_inter.mpr ⟨(Finset.mem_sdiff.mp hξ.2).1,
        (Finset.mem_sdiff.mp hη.2).1⟩
      rw [hR ξ hξ.1.1 η hη.1.1 hn] at hmem
      exact (Finset.mem_sdiff.mp hξ.2).2 hmem
    · rintro ξ ⟨hξ, hh⟩
      push Not at hh
      obtain ⟨α, ha, hα⟩ := hh
      exact mem_biUnion hα ⟨hξ, ha⟩
  let S₃ := S₂ \ (S₂ ∩ {ξ | ¬∀ α ∈ D ξ, R.sup id < α})
  have h₃ : ¬BddAbove S₃ := not_bddAbove_diff h₂ (fail (R.sup id))
  have hDgt (ξ) (hξ : ξ ∈ S₃) (α) (hα : α ∈ D ξ) (j) (hj : j ∈ R) : j < α := by
    have hgt : R.sup id < α := by
      by_contra hle
      exact hξ.2 ⟨hξ.1, fun hall ↦ hle (hall α hα)⟩
    exact (Finset.le_sup (f := id) hj).trans_lt hgt
  have hRzero (ξ) (hξ : ξ ∈ S₃) (α) (hα : α ∈ D ξ) (g : Ω → ℝ) :
      evaluate R g α = 0 := by
    refine Finset.sum_eq_zero fun j hj ↦ ?_
    rw [generator, ite_eq_right (not_lt.mpr (hDgt ξ hξ α hα j hj).le), mul_zero]
  have fail₃ (γ) : (S₃ ∩ {ξ | ¬∀ α ∈ D ξ, γ < α}).Countable :=
    (fail γ).mono (inter_subset_inter_left _ sdiff_subset)
  obtain ⟨S, hs, hS, hthin⟩ := exists_thin' h₃ (fun ξ ↦ (D ξ).sup id)
    (fun γ ξ ↦ ∀ α ∈ D ξ, γ < α) fail₃
    (fun _ _ _ h h' α hα ↦ h.trans_lt (h' α hα))
  have aux (ξ) (α) (hα : α ∈ G ξ) :
      ∃ T ∈ countableBasis ℝ, (x ξ).val α ∈ T ∧ T ⊆ W ξ α :=
    (isBasis_countableBasis ℝ).exists_subset_of_mem_open (hw ξ α hα).2 (hw ξ α hα).1
  choose! V hv hy hsub using aux
  obtain ⟨v, -, h₄⟩ := exists_not_bddAbove_fiber_of_mapsTo hS
    (f := fun ξ (j : R) ↦ V ξ j) (countable_pi fun _ ↦ countable_countableBasis ℝ)
    (fun ξ hξ j ↦ hv ξ j (hRG ξ (hs hξ).1.1 j.property))
  refine ⟨_, D, H, f, V, h₄, ?_, ?_, ?_, ?_⟩
  · intro ξ hξ
    refine ⟨Finset.ne_empty_iff_nonempty.mp (fun heq ↦
      (hs hξ.1).1.2 ⟨(hs hξ.1).1.1, heq⟩), Finset.filter_subset _ _,
      fun j hj ↦ (Finset.mem_filter.mp hj).2⟩
  · intro ξ hξ α hα
    have hh := (Finset.mem_sdiff.mp hα).1
    have hx' : (x ξ).val α = evaluate (H ξ) (f ξ) α := by
      rw [split ξ (hs hξ.1).1.1 α, hRzero ξ (hs hξ.1) α hα, add_zero]
    exact ⟨hv ξ α hh, hx' ▸ hy ξ α hh⟩
  · intro ξ hξ η hη hlt α hα β hβ
    exact (Finset.le_sup (f := id) hα).trans_lt (hthin ξ hξ.1 η hη.1 hlt β hβ)
  · intro ξ hξ η hη hlt hh
    apply hsep ξ η hlt
    apply hU
    intro α hα
    apply hsub ξ α hα
    by_cases hr : α ∈ R
    · have heq : V ξ α = V η α :=
        (congrFun hξ.2 ⟨α, hr⟩).trans (congrFun hη.2 ⟨α, hr⟩).symm
      rw [heq]
      exact hy η α (hRG η (hs hη.1).1.1 hr)
    · have hαD : α ∈ D ξ := Finset.mem_sdiff.mpr ⟨hα, hr⟩
      have hx' : (x η).val α = evaluate (H η) (f η) α := by
        rw [split η (hs hη.1).1.1 α, hRzero ξ (hs hξ.1) α hαD, add_zero]
      rw [hx']
      exact hh α hαD

private theorem enum (F : Ω → Finset Ω) {S : Set Ω} {k : ℕ}
    (h : ∀ ξ ∈ S, (F ξ).card = k) :
    ∃ a : Ω → Fin k → Ω, ∀ ξ ∈ S, StrictMono (a ξ) ∧ ∀ α, α ∈ F ξ ↔ ∃ i, a ξ i = α := by
  classical
  refine ⟨fun ξ ↦ if hξ : ξ ∈ S then (F ξ).orderEmbOfFin (h ξ hξ) else fun _ ↦ ⊥, ?_⟩
  intro ξ hξ
  simp only [dite_eq_left hξ]
  refine ⟨(Finset.orderEmbOfFin _ _).strictMono, fun α ↦ ?_⟩
  rw [← Finset.mem_coe, ← Finset.range_orderEmbOfFin _ (h ξ hξ)]
  rfl

private theorem high {S : Set Ω} (hS : ¬BddAbove S) {D : Ω → Finset Ω}
    (h : ∀ ξ ∈ S, ∀ η ∈ S, ξ < η → ∀ α ∈ D ξ, ∀ β ∈ D η, α < β) (γ : Ω) :
    ∃ ξ ∈ S, ∀ α ∈ D ξ, γ < α := by
  by_contra! hh
  choose! g hg hle using hh
  have hi : InjOn g S := by
    intro ξ hξ η hη he
    by_contra hn
    rcases lt_or_gt_of_ne hn with hlt | hlt
    · exact (h ξ hξ η hη hlt _ (hg ξ hξ) _ (hg η hη)).ne he
    · exact (h η hη ξ hξ hlt _ (hg η hη) _ (hg ξ hξ)).ne he.symm
  exact not_bddAbove_iff_not_countable.mp hS
    (MapsTo.countable_of_injOn (fun ξ hξ ↦ hle ξ hξ) hi (OmegaOne.countable_Iic γ))

/-- The real vector span of the Peng–Wu generators is hereditarily Lindelöf. -/
theorem hereditary : HereditarilyLindelofSpace Space := by
  classical
  by_contra h
  obtain ⟨S, D, H, f, V, hS, hH, hV, hthin, hsep⟩ := clean h
  let widths := fun ξ ↦ ((D ξ).card, (H ξ).card)
  obtain ⟨⟨k, p⟩, hw⟩ := exists_not_bddAbove_fiber hS widths
  obtain ⟨ξ₀, hξ₀⟩ := nonempty_of_not_bddAbove hw
  have hp : 0 < p := by
    rw [← show (H ξ₀).card = p from congrArg Prod.snd hξ₀.2]
    exact Finset.card_pos.mpr (hH ξ₀ hξ₀.1).1
  obtain ⟨l, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hp.ne'
  let S₁ := S ∩ widths ⁻¹' {(k, l + 1)}
  obtain ⟨a, ha⟩ := enum D (S := S₁) (k := k) (fun _ h ↦ congrArg Prod.fst h.2)
  obtain ⟨b, hb⟩ := enum H (S := S₁) (k := l + 1) (fun _ h ↦ congrArg Prod.snd h.2)
  have ma (ξ) (hξ : ξ ∈ S₁) (i) : a ξ i ∈ D ξ := ((ha ξ hξ).2 _).mpr ⟨i, rfl⟩
  have mb (ξ) (hξ : ξ ∈ S₁) (j) : b ξ j ∈ H ξ := ((hb ξ hξ).2 _).mpr ⟨j, rfl⟩
  obtain ⟨U, hu, ht⟩ := exists_not_bddAbove_fiber_of_mapsTo hw
    (f := fun ξ i ↦ V ξ (a ξ i)) (countable_pi fun _ ↦ countable_countableBasis ℝ)
    (fun ξ hξ i ↦ (hV ξ hξ.1 _ (ma ξ hξ i)).1)
  let T := S₁ ∩ (fun ξ i ↦ V ξ (a ξ i)) ⁻¹' {U}
  have hb_inj : InjOn b T := by
    intro ξ hξ η hη he
    by_contra hn
    have h0ξ : b ξ 0 ∈ D ξ := (hH ξ hξ.1.1).2.1 (mb ξ hξ.1 0)
    have h0η : b η 0 ∈ D η := (hH η hη.1.1).2.1 (mb η hη.1 0)
    rcases lt_or_gt_of_ne hn with hlt | hlt
    · exact (hthin ξ hξ.1.1 η hη.1.1 hlt _ h0ξ _ h0η).ne (congrFun he 0)
    · exact (hthin η hη.1.1 ξ hξ.1.1 hlt _ h0η _ h0ξ).ne (congrFun he 0).symm
  let coeff : (Fin (l + 1) → Ω) → (Fin (l + 1) → ℝ) := fun u ↦
    if hu : ∃ η ∈ T, b η = u then fun j ↦ f hu.choose (u j) else 0
  have hcoeff_eq (η) (hη : η ∈ T) : coeff (b η) = fun j ↦ f η (b η j) := by
    have hex : ∃ ζ ∈ T, b ζ = b η := ⟨η, hη, rfl⟩
    simp only [coeff, hex, ↓reduceDIte]
    have heq : hex.choose = η := hb_inj hex.choose_spec.1 hη hex.choose_spec.2
    rw [heq]
  have hhi := high ht (D := D) (fun ξ hξ η hη ↦ hthin ξ hξ.1.1 η hη.1.1)
  have hA (γ) : ∃ u ∈ a '' T, ∀ i, γ < u i := by
    obtain ⟨ξ, hξ, hh⟩ := hhi γ
    exact ⟨a ξ, mem_image_of_mem _ hξ, fun i ↦ hh _ (ma ξ hξ.1 i)⟩
  have hB (γ) : ∃ u ∈ b '' T, ∀ i, γ < u i := by
    obtain ⟨ξ, hξ, hh⟩ := hhi γ
    exact ⟨b ξ, mem_image_of_mem _ hξ, fun j ↦ hh _ ((hH ξ hξ.1.1).2.1 (mb ξ hξ.1 j))⟩
  obtain ⟨ζ, hζ⟩ := nonempty_of_not_bddAbove ht
  have hnU (i) : (U i).Nonempty := by
    rw [← congrFun (show (fun i ↦ V ζ (a ζ i)) = U from hζ.2) i]
    exact ⟨_, (hV ζ hζ.1.1 _ (ma ζ hζ.1 i)).2⟩
  obtain ⟨_, ⟨ξ, hx, rfl⟩, _, ⟨η, hy, rfl⟩, hlt, hh⟩ :=
    simultaneous_real (oscHypothesis_of _ _ weight_coherent traceBelowAxioms)
      (offsets weight_coherent traceBelowAxioms) hA hB
      (forall_mem_image.mpr fun ξ hξ ↦ (ha ξ hξ.1).1)
      (forall_mem_image.mpr fun ξ hξ ↦ (hb ξ hξ.1).1)
      coeff (by
        rintro _ ⟨η, hη, rfl⟩
        rw [hcoeff_eq η hη]
        exact (hH η hη.1.1).2.2 _ (mb η hη.1 0))
      U (fun i ↦ isOpen_of_mem_countableBasis (hu i)) hnU
  have hxy : ξ < η := by
    have h₀ := (hH η hy.1.1).2.1 (mb η hy.1 0)
    obtain ⟨i, hi⟩ := ((ha η hy.1).2 _).mp h₀
    rcases lt_trichotomy ξ η with h | rfl | h
    · exact h
    · exact ((hlt i).ne hi).elim
    · exact ((hlt i).not_ge (hthin η hy.1.1 ξ hx.1.1 h _ h₀ _ (ma ξ hx.1 i)).le).elim
  apply hsep ξ hx.1.1 η hy.1.1 hxy
  intro α hα
  obtain ⟨i, rfl⟩ := ((ha ξ hx.1).2 _).mp hα
  rw [show V ξ (a ξ i) = U i from congrFun hx.2 i]
  suffices (∑ j, coeff (b η) j * generator (b η j) (a ξ i)) = evaluate (H η) (f η) (a ξ i) by
    rw [← this]
    exact hh i
  rw [hcoeff_eq η hy]
  refine Finset.sum_bij (fun j _ ↦ b η j) (fun j _ ↦ mb η hy.1 j)
    (fun _ _ _ _ he ↦ (hb η hy.1).1.injective he) ?_ (fun _ _ ↦ rfl)
  intro α hα
  obtain ⟨j, rfl⟩ := ((hb η hy.1).2 _).mp hα
  exact ⟨j, Finset.mem_univ _, rfl⟩

/-! ### Convergence, connectedness, cardinality, and the meagre variant -/

/-- `Space` itself is Fréchet–Urysohn via closing off countable supports. -/
theorem frechet : FrechetUrysohnSpace Space := by
  classical
  refine ⟨fun A x hx ↦ ?_⟩
  choose bound hbound using bounded_support
  let enumIio : Space → ℕ → Ω := fun y ↦
    if hne : (Iio (bound y)).Nonempty then
      fun m ↦ ((Set.countable_iff_exists_surjective hne).1
        (OmegaOne.countable_Iio (bound y))).choose m |>.val
    else fun _ ↦ ⊥
  have henum_surj (y : Space) (α : Ω) (hα : α < bound y) : ∃ m : ℕ, enumIio y m = α := by
    have hne : (Iio (bound y)).Nonempty := ⟨α, hα⟩
    have hspec := ((Set.countable_iff_exists_surjective hne).1
      (OmegaOne.countable_Iio (bound y))).choose_spec
    obtain ⟨m, hm⟩ := hspec ⟨α, hα⟩
    refine ⟨m, ?_⟩
    simp only [enumIio, hne, ↓reduceDIte]
    exact congrArg Subtype.val hm
  have hstep (n : ℕ) (F : Finset Ω) :
      ∃ a ∈ A, ∀ α ∈ F, dist (a.val α) (x.val α) < 1 / ((n : ℝ) + 1) := by
    let U : Set Space := ⋂ α ∈ F, {y | dist (y.val α) (x.val α) < 1 / ((n : ℝ) + 1)}
    have hUo : IsOpen U := isOpen_biInter_finset fun α _ ↦
      isOpen_lt (((continuous_apply α).comp continuous_subtypeVal).dist continuous_const)
        continuous_const
    have hxU : x ∈ U := mem_iInter₂.2 fun α _ ↦ by
      simp only [one_div, mem_ofPred_eq, dist_self, inv_pos]; positivity
    obtain ⟨a, haU, haA⟩ := mem_closure_iff.1 hx U hUo hxU
    exact ⟨a, haA, fun α hα ↦ mem_iInter₂.1 haU α hα⟩
  let coordsFin (n : ℕ) (L : List Space) : Finset Ω :=
    (x :: L).toFinset.biUnion fun y ↦ (Finset.range (n + 1)).image (enumIio y)
  let hist : ℕ → List Space := fun n ↦
    Nat.rec [] (fun k L ↦ (hstep k (coordsFin k L)).choose :: L) n
  let a : ℕ → Space := fun n ↦ (hstep n (coordsFin n (hist n))).choose
  have haA : ∀ n, a n ∈ A := fun n ↦ (hstep n (coordsFin n (hist n))).choose_spec.1
  have ha_dist (n : ℕ) (α : Ω) (hα : α ∈ coordsFin n (hist n)) :
      dist ((a n).val α) (x.val α) < 1 / ((n : ℝ) + 1) :=
    (hstep n (coordsFin n (hist n))).choose_spec.2 α hα
  have hmem_hist (m n : ℕ) (hmn : m < n) : a m ∈ hist n := by
    induction n with
    | zero => omega
    | succ k ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.1 hmn with hlt | rfl
      · exact List.mem_cons_of_mem _ (ih hlt)
      · exact List.mem_cons_self
  refine ⟨a, haA, ?_⟩
  rw [IsInducing.subtypeVal.tendsto_nhds_iff, tendsto_pi_nhds]
  intro α
  by_cases hsup : α < bound x ∨ ∃ k : ℕ, α < bound (a k)
  · rw [Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨N₁, hN₁⟩ : ∃ N₁ : ℕ, ∀ n ≥ N₁, α ∈ coordsFin n (hist n) := by
      rcases hsup with hαx | ⟨k, hαk⟩
      · obtain ⟨m, hm⟩ := henum_surj x α hαx
        refine ⟨m, fun n hn ↦ Finset.mem_biUnion.2 ⟨x, List.mem_toFinset.2 List.mem_cons_self,
          Finset.mem_image.2 ⟨m, Finset.mem_range.2 (by omega), hm⟩⟩⟩
      · obtain ⟨m, hm⟩ := henum_surj (a k) α hαk
        refine ⟨max (k + 1) m, fun n hn ↦ Finset.mem_biUnion.2
          ⟨a k, List.mem_toFinset.2 (List.mem_cons_of_mem _ (hmem_hist k n (by omega))),
          Finset.mem_image.2 ⟨m, Finset.mem_range.2 (by omega), hm⟩⟩⟩
    obtain ⟨N₂, hN₂⟩ := exists_nat_gt (1 / ε)
    refine eventually_atTop.2 ⟨max N₁ N₂, fun n hn ↦ ?_⟩
    have hlt := ha_dist n α (hN₁ n (le_of_max_le_left hn))
    have hinv : 1 / ((n : ℝ) + 1) < ε := by
      rw [div_lt_iff₀ (by positivity)]
      have h1 : 1 < (N₂ : ℝ) * ε := (div_lt_iff₀ hε).1 hN₂
      have h2 : (N₂ : ℝ) ≤ (n : ℝ) := by exact_mod_cast le_of_max_le_right hn
      nlinarith
    exact hlt.trans hinv
  · push Not at hsup
    have hwx : x.val α = 0 := hbound x α hsup.1
    have hwa (n : ℕ) : (a n).val α = 0 := hbound (a n) α (hsup.2 n)
    change Tendsto (fun n ↦ (a n).val α) atTop (𝓝 (x.val α))
    rw [hwx, show (fun n ↦ (a n).val α) = fun _ ↦ 0 from funext hwa]
    exact tendsto_const_nhds

/-- `Space` is countably tight (as a Fréchet–Urysohn space). -/
instance countablyTight : CountablyTightSpace Space := by
  let := frechet
  exact CompactHausdorff.sequential_countablyTight

/-- Multiplying `Space` by any first-countable space stays Fréchet–Urysohn. -/
theorem frechet_prod {Y : Type*} [TopologicalSpace Y] [FirstCountableTopology Y] :
    FrechetUrysohnSpace (Space × Y) := by
  choose bound hbound using bounded_support
  exact MooreRationalFan.prod_of_support IsInducing.subtypeVal (0 : ℝ)
    (fun x ↦ Iio (bound x)) (fun x ↦ OmegaOne.countable_Iio (bound x))
    (fun x α hα ↦ hbound x α (not_lt.mp hα))

/-- Convexity of basic product neighbourhoods gives local injectively path connectedness for
any real submodule of a product of copies of `ℝ`. -/
private theorem submodule_locallyArcConnected {ι : Type*} (M : Submodule ℝ (ι → ℝ)) :
    LocallyArcConnectedSpace ↥M := by
  classical
  have : LocallyInjectivelyPathConnectedSpace ↥M := by
    constructor
    intro x U hUo hxU
    obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
    obtain ⟨F, V, hV, hFV⟩ := isOpen_pi_iff.mp hWo x.val hxU
    have hball (i : ι) (hi : i ∈ F) : ∃ r > 0, Metric.ball (x.val i) r ⊆ V i :=
      Metric.isOpen_iff.mp (hV i hi).1 (x.val i) (hV i hi).2
    choose r hr hrb using hball
    let O : Set ↥M := {y | ∀ i (hi : i ∈ F), y.val i ∈ Metric.ball (x.val i) (r i hi)}
    have hOo : IsOpen O := by
      have hsub : O = Subtype.val ⁻¹' (Set.pi (F : Set ι)
          fun i ↦ if hi : i ∈ F then Metric.ball (x.val i) (r i hi) else univ) := by
        ext y
        simp only [O, mem_preimage, Set.mem_pi, mem_ofPred_eq]
        constructor
        · intro h i hi
          have hi' : i ∈ F := hi
          simpa only [hi', ↓reduceDIte] using h i hi'
        · intro h i hi
          have := h i hi
          simpa only [hi, ↓reduceDIte] using this
      rw [hsub]
      refine (isOpen_set_pi F.finite_toSet fun i hi ↦ ?_).preimage continuous_subtypeVal
      have hi' : i ∈ F := hi
      simp only [hi', ↓reduceDIte]
      exact Metric.isOpen_ball
    refine ⟨O, hOo, fun i hi ↦ Metric.mem_ball_self (hr i hi),
      fun y hy ↦ hFV fun i hi ↦ hrb i hi (hy i hi), ?_⟩
    constructor
    rintro ⟨a, ha⟩ ⟨b, hb⟩ hab
    have hab' : a ≠ b := fun h ↦ hab (Subtype.ext h)
    have hmem (t : unitInterval) : (1 - (t : ℝ)) • a + (t : ℝ) • b ∈ O := by
      intro i hi
      have ha' := ha i hi
      have hb' := hb i hi
      rw [Metric.mem_ball, Real.dist_eq] at ha' hb' ⊢
      have hval : (((1 - (t : ℝ)) • a + (t : ℝ) • b : ↥M).val i) - x.val i =
          (1 - (t : ℝ)) * (a.val i - x.val i) + (t : ℝ) * (b.val i - x.val i) := by
        simp only [Submodule.coe_add, Submodule.coe_smul, Pi.add_apply, Pi.smul_apply,
          smul_eq_mul]
        ring
      rw [hval]
      have ht0 : 0 ≤ (t : ℝ) := t.property.1
      have ht1 : 0 ≤ 1 - (t : ℝ) := sub_nonneg.mpr t.property.2
      calc |(1 - (t : ℝ)) * (a.val i - x.val i) + (t : ℝ) * (b.val i - x.val i)|
          ≤ |(1 - (t : ℝ)) * (a.val i - x.val i)| + |(t : ℝ) * (b.val i - x.val i)| :=
            abs_add_le _ _
        _ = (1 - (t : ℝ)) * |a.val i - x.val i| + (t : ℝ) * |b.val i - x.val i| := by
            rw [abs_mul, abs_mul, abs_of_nonneg ht1, abs_of_nonneg ht0]
        _ < (1 - (t : ℝ)) * r i hi + (t : ℝ) * r i hi := by
            by_cases h0 : (t : ℝ) = 0
            · rw [h0, sub_zero, one_mul, zero_mul, add_zero, one_mul, zero_mul, add_zero]
              exact ha'
            · by_cases h1 : (t : ℝ) = 1
              · rw [h1, sub_self, zero_mul, zero_add, one_mul, zero_mul, zero_add, one_mul]
                exact hb'
              · have h0' : 0 < (t : ℝ) := lt_of_le_of_ne ht0 (Ne.symm h0)
                have h1' : 0 < 1 - (t : ℝ) :=
                  lt_of_le_of_ne ht1 (sub_ne_zero.mpr (Ne.symm h1)).symm
                exact add_lt_add (mul_lt_mul_of_pos_left ha' h1') (mul_lt_mul_of_pos_left hb' h0')
        _ = r i hi := by ring
    let γ : Path (⟨a, ha⟩ : ↑O) ⟨b, hb⟩ :=
      { toFun := fun t ↦ ⟨(1 - (t : ℝ)) • a + (t : ℝ) • b, hmem t⟩
        continuous_toFun := by fun_prop
        source' := by apply Subtype.ext; simp only [Icc.coe_zero, sub_zero, one_smul, zero_smul,
            add_zero]
        target' := by apply Subtype.ext; simp }
    refine ⟨γ, fun s t heq ↦ Subtype.ext ?_⟩
    have hval : (1 - (s : ℝ)) • a + (s : ℝ) • b = (1 - (t : ℝ)) • a + (t : ℝ) • b :=
      congrArg Subtype.val heq
    have hdiff : ((s : ℝ) - (t : ℝ)) • (b - a) = 0 := by
      have := sub_eq_zero.mpr hval
      convert this using 1
      module
    rcases smul_eq_zero.mp hdiff with hst | hba
    · exact sub_eq_zero.mp hst
    · exact (hab' (sub_eq_zero.mp hba).symm).elim
  exact LocallyArcConnectedSpace.of_t2Space

/-- Any real submodule of a product of copies of `ℝ` is arc-connected. -/
private theorem submodule_arcConnected {ι : Type*} (M : Submodule ℝ (ι → ℝ)) :
    ArcConnectedSpace ↥M := by
  have : InjectivelyPathConnectedSpace ↥M := by
    constructor
    intro a b hab
    let γ : Path a b :=
      { toFun := fun t ↦ (1 - (t : ℝ)) • a + (t : ℝ) • b
        continuous_toFun := by fun_prop
        source' := by simp only [Icc.coe_zero, sub_zero, one_smul, zero_smul, add_zero]
        target' := by simp }
    refine ⟨γ, fun s t heq ↦ Subtype.ext ?_⟩
    change (1 - (s : ℝ)) • a + (s : ℝ) • b = (1 - (t : ℝ)) • a + (t : ℝ) • b at heq
    have hdiff : ((s : ℝ) - (t : ℝ)) • (b - a) = 0 := by
      have := sub_eq_zero.mpr heq
      convert this using 1
      module
    rcases smul_eq_zero.mp hdiff with hst | hba
    · exact sub_eq_zero.mp hst
    · exact (hab (sub_eq_zero.mp hba).symm).elim
  exact ArcConnectedSpace.of_t2Space

/-- `Space` is locally arc-connected. -/
theorem locallyArcConnected : LocallyArcConnectedSpace Space :=
  submodule_locallyArcConnected submodule

/-- `Space` is arc-connected. -/
theorem arcConnected : ArcConnectedSpace Space :=
  submodule_arcConnected submodule

/-- `Space` has cardinality continuum. -/
theorem card_eq : #Space = 𝔠 := by
  apply le_antisymm
  · let dec : List (Ω × ℝ) → Space := fun l ↦ (l.map fun p ↦ p.2 • gen p.1).sum
    have hsurj : Function.Surjective dec := by
      intro x
      obtain ⟨s, f, hf⟩ := word_representation x
      refine ⟨s.toList.map fun j ↦ (j, f j), Subtype.ext (funext fun α ↦ ?_)⟩
      rw [hf s Finset.Subset.rfl α, evaluate]
      have hval : (dec (s.toList.map fun j ↦ (j, f j))).val α =
          ((s.toList.map fun j ↦ f j * generator j α).sum) := by
        induction s.toList with
        | nil => simp only [List.map_nil, List.sum_nil, ZeroMemClass.coe_zero, Pi.zero_apply, dec]
        | cons a t ih =>
          simp only [dec, List.map_cons, List.sum_cons, Submodule.coe_add, Submodule.coe_smul,
            Pi.add_apply, Pi.smul_apply, smul_eq_mul, gen] at ih ⊢
          rw [ih]
      rw [hval, Finset.sum_eq_multiset_sum, ← Finset.coe_toList s, Multiset.map_coe,
        Multiset.sum_coe]
    refine (mk_le_of_surjective hsurj).trans ?_
    have hω : #Ω = aleph 1 := by
      change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    have hprod : #(Ω × ℝ) = 𝔠 := by
      rw [mk_prod, lift_id, lift_id, mk_real, hω]
      exact Cardinal.mul_eq_right aleph0_le_continuum aleph_one_le_continuum
        (Cardinal.aleph_pos 1).ne'
    calc #(List (Ω × ℝ)) ≤ max ℵ₀ #(Ω × ℝ) := mk_list_le_max _
      _ = 𝔠 := by rw [hprod, max_eq_right aleph0_le_continuum]
  · let emb : ℝ → Space := fun t ↦ t • gen (Order.succ ⊥)
    have hinj : Function.Injective emb := by
      intro s t heq
      have hα := congrFun (congrArg Subtype.val heq) ⊥
      simp only [emb, gen, Submodule.coe_smul, Pi.smul_apply, smul_eq_mul] at hα
      exact mul_right_cancel₀ (generator_ne (Order.lt_succ ⊥)) hα
    simpa only [mk_real] using mk_le_of_injective hinj

/-- The subspace of eventually zero real sequences in `ℕ → ℝ`. -/
def finSupp : Submodule ℝ (ℕ → ℝ) where
  carrier := {f | ∃ N, ∀ n ≥ N, f n = 0}
  add_mem' := by
    rintro f g ⟨Nf, hNf⟩ ⟨Ng, hNg⟩
    exact ⟨max Nf Ng, fun n hn ↦ by
      rw [Pi.add_apply, hNf n ((le_max_left _ _).trans hn),
        hNg n ((le_max_right _ _).trans hn), add_zero]⟩
  zero_mem' := ⟨0, fun _ _ ↦ rfl⟩
  smul_mem' := by
    rintro c f ⟨N, hN⟩
    exact ⟨N, fun n hn ↦ by rw [Pi.smul_apply, smul_eq_mul, hN n hn, mul_zero]⟩

/-- Eventually zero real sequences with the product topology from `ℕ → ℝ`. -/
abbrev FinSupp := ↥finSupp

private theorem finSupp_meagre : IsMeagre (univ : Set FinSupp) := by
  let C (N : ℕ) : Set FinSupp := {f | ∀ n ≥ N, f.val n = 0}
  have hcov : (univ : Set FinSupp) = ⋃ N, C N := by
    ext f
    simp only [mem_univ, mem_iUnion, C, mem_ofPred_eq, true_iff]
    exact f.property
  rw [hcov]
  refine isMeagre_iUnion fun N ↦ ?_
  have hcl : IsClosed (C N) := by
    have heq : C N = ⋂ (n : ℕ) (_ : n ≥ N), {f : FinSupp | f.val n = 0} := by
      ext f; simp only [ge_iff_le, mem_ofPred_eq, mem_iInter, C]
    rw [heq]
    exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
      isClosed_eq ((continuous_apply n).comp continuous_subtypeVal) continuous_const
  apply IsNowhereDense.isMeagre
  rw [IsNowhereDense, hcl.closure_eq, eq_empty_iff_forall_notMem]
  intro f hf
  obtain ⟨U, hUC, hUo, hfU⟩ := mem_interior.mp hf
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
  obtain ⟨F, V, hV, hFV⟩ := isOpen_pi_iff.mp hWo f.val hfU
  let m := max N (F.sup id + 1)
  let g : ℕ → ℝ := fun n ↦ if n = m then 1 else f.val n
  have hgmem : g ∈ finSupp := by
    obtain ⟨K, hK⟩ := f.property
    refine ⟨max K (m + 1), fun n hn ↦ ?_⟩
    have hnm : n ≠ m := Nat.ne_of_gt (lt_of_lt_of_le (Nat.lt_succ_self m)
      ((le_max_right K (m + 1)).trans hn))
    simp only [g, ite_eq_right hnm]
    exact hK n ((le_max_left K (m + 1)).trans hn)
  have hgU : (⟨g, hgmem⟩ : FinSupp) ∈ Subtype.val ⁻¹' W := by
    apply hFV
    intro n hn
    have hnm : n ≠ m := by
      have : n < m := (Finset.le_sup (f := id) hn).trans_lt
        ((Nat.lt_succ_self _).trans_le (le_max_right N _))
      exact this.ne
    simpa [g, hnm] using (hV n hn).2
  have hzero : g m = 0 := hUC hgU m (le_max_left N _)
  simp only [↓reduceIte, one_ne_zero, g] at hzero

/-- The meagre, non-σ-compact Peng–Wu vector space: `Space × (ℕ → ℝ) × FinSupp`. -/
abbrev Meagre := Space × (ℕ → ℝ) × FinSupp

/-- `Meagre` admits a topological group structure. -/
theorem meagre_group : AdmitsTopologicalGroupStructure Meagre :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

/-- `Meagre` is hereditarily Lindelöf. -/
theorem meagre_hereditary : HereditarilyLindelofSpace Meagre := by
  let := hereditary
  let : SecondCountableTopology FinSupp := IsInducing.subtypeVal.secondCountableTopology
  exact SatW1.hereditarilyLindelofSpace_prod_of_secondCountable

/-- `Meagre` is Fréchet–Urysohn. -/
theorem meagre_frechet : FrechetUrysohnSpace Meagre := by
  let : SecondCountableTopology FinSupp := IsInducing.subtypeVal.secondCountableTopology
  exact frechet_prod

/-- `Meagre` is not separable. -/
theorem meagre_not_separable : ¬SeparableSpace Meagre := by
  intro h
  obtain ⟨D, hd, hdense⟩ := h.exists_countable_dense
  refine not_separable ⟨⟨Prod.fst '' D, hd.image _, fun y ↦ ?_⟩⟩
  exact image_closure_subset_closure_image continuous_fst
    (mem_image_of_mem _ (hdense (y, 0, 0)))

/-- `Meagre` is meagre (not of second category). -/
theorem meagre_isMeagre : IsMeagre (univ : Set Meagre) := by
  have hopen : IsOpenMap (fun p : Meagre ↦ p.2.2) :=
    isOpenMap_snd.comp isOpenMap_snd
  have hcont : Continuous (fun p : Meagre ↦ p.2.2) := continuous_snd.comp continuous_snd
  simpa only [preimage_univ] using finSupp_meagre.preimage_of_isOpenMap hcont hopen

/-- `Meagre` is not σ-compact. -/
theorem meagre_not_sigmaCompact : ¬SigmaCompactSpace Meagre := by
  intro h
  have hcont : Continuous (fun p : Meagre ↦ p.2.1) := continuous_fst.comp continuous_snd
  have hsurj : Function.Surjective (fun p : Meagre ↦ p.2.1) := fun y ↦ ⟨(0, y, 0), rfl⟩
  have hsc : SigmaCompactSpace (ℕ → ℝ) := by
    obtain ⟨K, hKc, hKcov⟩ := h.exists_compact_covering
    refine ⟨⟨fun n ↦ (fun p : Meagre ↦ p.2.1) '' K n, fun n ↦ (hKc n).image hcont, ?_⟩⟩
    rw [← image_iUnion, hKcov, image_univ, hsurj.range_eq]
  obtain ⟨C, hC⟩ := (sigmaCompactSpace_pi_nat_iff.mp hsc).isCompact_univ.bddAbove
  exact (lt_add_one C).not_ge (hC (mem_univ (C + 1)))

/-- `Meagre` is locally arc-connected. -/
theorem meagre_locallyArcConnected : LocallyArcConnectedSpace Meagre := by
  have h1 : LocallyArcConnectedSpace Space := locallyArcConnected
  have h2 : LocallyArcConnectedSpace (ℕ → ℝ) := by
    let e2 : (ℕ → ℝ) ≃ₜ ↥(⊤ : Submodule ℝ (ℕ → ℝ)) :=
      { toFun := fun f ↦ ⟨f, trivial⟩
        invFun := Subtype.val
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ rfl
        continuous_toFun := continuous_id.subtype_mk _
        continuous_invFun := continuous_subtypeVal }
    exact (Homeomorph.locallyArcConnectedSpace_iff e2).mpr (submodule_locallyArcConnected ⊤)
  have h3 : LocallyArcConnectedSpace FinSupp := submodule_locallyArcConnected finSupp
  have h23 : LocallyArcConnectedSpace ((ℕ → ℝ) × FinSupp) := inferInstance
  exact inferInstance

/-- `Meagre` is arc-connected. -/
theorem meagre_arcConnected : ArcConnectedSpace Meagre := by
  have h1 : ArcConnectedSpace Space := arcConnected
  have h2 : ArcConnectedSpace (ℕ → ℝ) := by
    let e2 : (ℕ → ℝ) ≃ₜ ↥(⊤ : Submodule ℝ (ℕ → ℝ)) :=
      { toFun := fun f ↦ ⟨f, trivial⟩
        invFun := Subtype.val
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ rfl
        continuous_toFun := continuous_id.subtype_mk _
        continuous_invFun := continuous_subtypeVal }
    exact (Homeomorph.arcConnectedSpace_iff e2).mpr (submodule_arcConnected ⊤)
  have h3 : ArcConnectedSpace FinSupp := submodule_arcConnected finSupp
  have h23 : ArcConnectedSpace ((ℕ → ℝ) × FinSupp) := inferInstance
  exact inferInstance

/-- `Meagre` has cardinality continuum. -/
theorem meagre_card_eq : #Meagre = 𝔠 := by
  have hpow : #(ℕ → ℝ) = 𝔠 := by
    rw [mk_pi, Cardinal.prod_const, lift_id, mk_nat, mk_real, ← two_power_aleph0, ← power_mul,
      lift_aleph0, mul_eq_self le_rfl]
  have hfs : #FinSupp ≤ 𝔠 := (mk_subtype_le _).trans hpow.le
  apply le_antisymm
  · rw [mk_prod, mk_prod, lift_id, lift_id, lift_id, lift_id, card_eq, hpow]
    calc 𝔠 * (𝔠 * #FinSupp) ≤ 𝔠 * (𝔠 * 𝔠) := mul_le_mul' le_rfl (mul_le_mul' le_rfl hfs)
      _ = 𝔠 := by rw [mul_eq_self aleph0_le_continuum, mul_eq_self aleph0_le_continuum]
  · have hinj : Function.Injective (fun x : Space ↦ (x, (0 : ℕ → ℝ), (0 : FinSupp))) :=
      fun _ _ h ↦ (Prod.mk.inj h).1
    exact card_eq ▸ mk_le_of_injective hinj

/-- `Meagre` has no countable dispersion set (since `ℝ × ℝ` embeds in `ℕ → ℝ`). -/
theorem meagre_not_hasCountableDispersionSet : ¬HasCountableDispersionSet Meagre := by
  intro hd
  let emb : (ℝ × ℝ) → Meagre := fun p ↦ (0, fun n ↦ if n = 0 then p.1 else p.2, 0)
  let proj : Meagre → ℝ × ℝ := fun x ↦ (x.2.1 0, x.2.1 1)
  have hemb_cont : Continuous emb := continuous_const.prodMk
    ((continuous_pi fun n ↦ by
      by_cases hn : n = 0
      · simpa only [hn, ↓reduceIte] using continuous_fst
      · simpa [hn] using continuous_snd).prodMk continuous_const)
  have hproj_cont : Continuous proj :=
    ((continuous_apply 0).comp (continuous_fst.comp continuous_snd)).prodMk
      ((continuous_apply 1).comp (continuous_fst.comp continuous_snd))
  have hleft : Function.LeftInverse proj emb := fun ⟨a, b⟩ ↦ by simp only [↓reduceIte, one_ne_zero,
      proj, emb]
  have hemb : IsEmbedding emb := hleft.isEmbedding hproj_cont hemb_cont
  obtain ⟨D, hDc, hDt⟩ := hd.exists_set
  have hR2 : HasCountableDispersionSet (ℝ × ℝ) := by
    refine ⟨emb ⁻¹' D, hDc.preimage hemb.injective, fun C hCs hCc a ha b hb ↦ ?_⟩
    exact hemb.injective (hDt (emb '' C) (image_subset_iff.mpr hCs)
      (hCc.image emb hemb.continuous.continuousOn)
      (mem_image_of_mem emb ha) (mem_image_of_mem emb hb))
  exact PolishSpaces.plane_not_hasCountableDispersionSet hR2

end TopologyByExample.PengWuVec
