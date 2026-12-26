/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DowPorterSpace

/-!
# The Dow–Porter space is R-closed

Every filter on the Dow–Porter space which has a base of open sets whose closures belong to the
filter has a cluster point. Hence the space is closed in every regular `T₁` space containing it.

A filter without cluster points contains a set meeting only finitely many planks. By countable
compactness of `ω₁` its members contain unboundedly many points of the top edge of some plank, and
then they contain unboundedly many points on the edges of all later planks.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OpenProblems.Resolved.DowPorter

open DeletedTychonoffPlank Space

/-! ### Tails in the plank -/

private theorem exists_tail {U : Set (OnePoint OmegaOne)} (hU : U ∈ 𝓝 ∞) :
    ∃ γ : OmegaOne, ∀ β > γ, (β : OnePoint OmegaOne) ∈ U := by
  have h1 := OnePoint.tendsto_coe_infty (X := OmegaOne) hU
  rw [coclosedCompact_eq_cocompact] at h1
  obtain ⟨C, hC, hCU⟩ := mem_cocompact.1 h1
  obtain ⟨γ, hγ⟩ := hC.bddAbove
  exact ⟨γ, fun β hβ ↦ hCU fun h ↦ absurd (hγ h) (not_le.2 hβ)⟩

private theorem exists_tail_nat {U : Set (OnePoint ℕ)} (hU : U ∈ 𝓝 ∞) :
    ∃ i : ℕ, ∀ j ≥ i, (j : OnePoint ℕ) ∈ U := by
  have h1 := OnePoint.tendsto_coe_infty (X := ℕ) hU
  rw [coclosedCompact_eq_cocompact, cocompact_eq_atTop] at h1
  exact mem_atTop_sets.1 h1

/-- The complement of a neighbourhood of the missing corner. -/
def core (α : OmegaOne) (i : ℕ) : Set Plank :=
  {x | x.val.1 ∈ ((↑) : OmegaOne → OnePoint OmegaOne) '' Iic α ∨
    x.val.2 ∈ ((↑) : ℕ → OnePoint ℕ) '' Iic i}

theorem isCompact_core (α : OmegaOne) (i : ℕ) : IsCompact (core α i) := by
  have h1 : IsCompact (Prod.fst ⁻¹' (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic α) ∪
      Prod.snd ⁻¹' (((↑) : ℕ → OnePoint ℕ) '' Iic i)) :=
    ((((OmegaOne.isCompact_Iic α).image OnePoint.continuous_coe).isClosed.preimage
      continuous_fst).union ((((finite_Iic i).isCompact).image
        OnePoint.continuous_coe).isClosed.preimage continuous_snd)).isCompact
  refine Topology.IsInducing.subtypeVal.isCompact_preimage' h1 ?_
  rintro ⟨x, y⟩ h
  rw [Subtype.range_coe]
  intro h'
  obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 (mem_singleton_iff.1 h')
  rcases h with ⟨a, -, ha⟩ | ⟨a, -, ha⟩ <;> exact coe_ne_infty _ ha

theorem isOpen_core (α : OmegaOne) (i : ℕ) : IsOpen (core α i) :=
  ((OnePoint.isOpen_image_coe.2 (OmegaOne.isOpen_Iic α)).preimage
    (continuous_fst.comp continuous_subtypeVal)).union
    ((OnePoint.isOpen_image_coe.2 (isOpen_discrete _)).preimage
      (continuous_snd.comp continuous_subtypeVal))

theorem core_mono {α β : OmegaOne} {i j : ℕ} (h : α ≤ β) (h' : i ≤ j) : core α i ⊆ core β j := by
  rintro x (hx | hx)
  exacts [Or.inl (image_mono (Iic_subset_Iic.2 h) hx), Or.inr (image_mono (Iic_subset_Iic.2 h') hx)]

theorem exists_mem_core (x : Plank) : ∃ α i, x ∈ core α i := by
  obtain ⟨⟨a, b⟩, h⟩ := x
  induction a using OnePoint.rec with
  | coe a => exact ⟨a, 0, Or.inl ⟨a, self_mem_Iic, rfl⟩⟩
  | infty =>
    induction b using OnePoint.rec with
    | coe b => exact ⟨⊥, b, Or.inr ⟨b, self_mem_Iic, rfl⟩⟩
    | infty => exact (h rfl).elim

theorem mkCoe_notMem_core {α β : OmegaOne} {i j : ℕ} (h : α < β) (h' : i < j) :
    mkCoe β (j : OnePoint ℕ) ∉ core α i := by
  rintro (⟨a, ha, hab⟩ | ⟨a, ha, hab⟩)
  · rw [OnePoint.coe_injective hab] at ha
    exact not_le.2 h ha
  · rw [OnePoint.coe_injective hab] at ha
    exact not_le.2 h' ha

theorem mkCoe_mem_edge {β : OmegaOne} {k : ℤ} (h : Even k) : mkCoe β ∞ ∈ edge k := by
  simp only [edge, h, ite_true]
  rfl

theorem mkNat_mem_edge {j : ℕ} {k : ℤ} (h : ¬ Even k) : mkNat ∞ j ∈ edge k := by
  simp only [edge, h, ite_false]
  rfl

/-! ### Propagation along the planks -/

private theorem top_to_right {G : Set Space} (hG : IsOpen G) {k : ℤ} {n : ℕ∞}
    (h : ¬ BddAbove {δ : OmegaOne | place k (mkCoe δ ∞, n) ∈ G}) :
    {j : ℕ | place k (mkNat ∞ j, n) ∈ closure G}.Infinite := by
  let S (i : ℕ) : Set OmegaOne := {δ | ∀ j ≥ i, place k (mkCoe δ (j : OnePoint ℕ), n) ∈ G}
  obtain ⟨i, hi⟩ : ∃ i, ¬ BddAbove (S i) := by
    by_contra! hS
    choose γ hγ using hS
    obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (countable_range γ)
    refine h ⟨α, fun δ hδ ↦ ?_⟩
    have h1 : Continuous fun b : OnePoint ℕ ↦ place k (mkCoe δ b, n) :=
      (continuous_place k).comp ((continuous_mkCoe_right δ).prodMk continuous_const)
    obtain ⟨i, hi⟩ := exists_tail_nat ((hG.preimage h1).mem_nhds hδ)
    exact (hγ i hi).trans (hα (mem_range_self i))
  refine (Ici_infinite i).mono fun j hj ↦ mem_closure_iff.2 fun O hO hjO ↦ ?_
  have h1 : Continuous fun a : OnePoint OmegaOne ↦ place k (mkNat a j, n) :=
    (continuous_place k).comp ((continuous_mkNat j).prodMk continuous_const)
  obtain ⟨γ, hγ⟩ := exists_tail ((hO.preimage h1).mem_nhds hjO)
  obtain ⟨δ, hδ, hγδ⟩ := not_bddAbove_iff.1 hi γ
  exact ⟨_, hγ δ hγδ, hδ j hj⟩

private theorem right_to_top {G : Set Space} (hG : IsOpen G) {k : ℤ} {n : ℕ∞}
    (h : {j : ℕ | place k (mkNat ∞ j, n) ∈ G}.Infinite) :
    ¬ BddAbove {δ : OmegaOne | place k (mkCoe δ ∞, n) ∈ closure G} := by
  have h1 (j : ℕ) : ∃ γ : OmegaOne, place k (mkNat ∞ j, n) ∈ G →
      ∀ β > γ, place k (mkCoe β (j : OnePoint ℕ), n) ∈ G := by
    by_cases hj : place k (mkNat ∞ j, n) ∈ G
    · have h1 : Continuous fun a : OnePoint OmegaOne ↦ place k (mkNat a j, n) :=
        (continuous_place k).comp ((continuous_mkNat j).prodMk continuous_const)
      obtain ⟨γ, hγ⟩ := exists_tail ((hG.preimage h1).mem_nhds hj)
      exact ⟨γ, fun _ ↦ hγ⟩
    · exact ⟨⊥, fun h ↦ (hj h).elim⟩
  choose γ hγ using h1
  refine not_bddAbove_iff.2 fun α ↦ ?_
  obtain ⟨δ, hαδ, hδ⟩ := OmegaOne.exists_gt_and_forall_gt α γ
  refine ⟨δ, mem_closure_iff.2 fun O hO hδO ↦ ?_, hαδ⟩
  have h1 : Continuous fun b : OnePoint ℕ ↦ place k (mkCoe δ b, n) :=
    (continuous_place k).comp ((continuous_mkCoe_right δ).prodMk continuous_const)
  obtain ⟨i, hi⟩ := exists_tail_nat ((hO.preimage h1).mem_nhds hδO)
  obtain ⟨j, hj, hij⟩ := h.exists_gt i
  exact ⟨_, hi j hij.le, hγ j hj δ (hδ j)⟩

/-- The set contains unboundedly many points of the edge between the planks `k` and `k + 1`. -/
private def Big (F : Set Space) (k : ℤ) (n : ℕ∞) : Prop :=
  (Even k ∧ ¬ BddAbove {δ : OmegaOne | place k (mkCoe δ ∞, n) ∈ F}) ∨
    (¬ Even k ∧ {j : ℕ | place k (mkNat ∞ j, n) ∈ F}.Infinite)

private theorem big_succ {F G : Set Space} (hG : IsOpen G) (hGF : closure G ⊆ F) {k : ℤ} {n : ℕ∞}
    (hk : Pres k n) (h : Big G k n) : Big F (k + 1) n := by
  have hpar : Even (k + 1) ↔ ¬ Even k := by simp [parity_simps]
  rcases h with ⟨he, h⟩ | ⟨he, h⟩
  · refine Or.inr ⟨by rwa [hpar, not_not], (top_to_right hG (k := k + 1) ?_).mono fun j hj ↦ hGF hj⟩
    simpa only [place_succ (mkCoe_mem_edge he) hk] using h
  · refine Or.inl ⟨hpar.2 he, fun hb ↦ right_to_top hG (k := k + 1) ?_
      (hb.mono fun δ hδ ↦ hGF hδ)⟩
    simpa only [place_succ (mkNat_mem_edge he) hk] using h

/-! ### Cluster points -/

/-- A limit of points approaching the missing corner. -/
private theorem exists_top {G : Set Space} {a b : ℤ}
    (h : ∀ β i, ∃ γ > β, ∃ c : OnePoint ℕ, c ∉ ((↑) : ℕ → OnePoint ℕ) '' Iic i ∧
      ∃ k ∈ Icc a b, ∃ n, Pres k n ∧ place k (mkCoe γ c, n) ∈ G) (α : OmegaOne) :
    ∃ δ > α, ∃ k ≥ a, ∃ n, Pres k n ∧ place k (mkCoe δ ∞, n) ∈ closure G := by
  choose γ hγ c hc k hk n hn hG using h
  let β : ℕ → OmegaOne := fun l ↦ Nat.rec α (fun l x ↦ γ x l) l
  have hβ (l) : β (l + 1) = γ (β l) l := rfl
  have hmono : StrictMono β := strictMono_nat_of_lt_succ fun l ↦ hγ _ _
  have hbdd : BddAbove (range β) := OmegaOne.bddAbove_of_countable (countable_range β)
  have hlim := (tendsto_atTop_ciSup hmono.monotone hbdd).comp (tendsto_add_atTop_nat 1)
  have hclim : Tendsto (fun l ↦ c (β l) l) atTop (𝓝 ∞) := by
    refine fun U hU ↦ ?_
    obtain ⟨i, hi⟩ := exists_tail_nat hU
    refine mem_atTop_sets.2 ⟨i, fun l hl ↦ ?_⟩
    have h1 := hc (β l) l
    change c (β l) l ∈ U
    generalize c (β l) l = y at h1
    induction y using OnePoint.rec with
    | infty => exact mem_of_mem_nhds hU
    | coe j => exact hi j (hl.trans (not_le.1 fun h ↦ h1 ⟨j, h, rfl⟩).le)
  let 𝒰 : Ultrafilter ℕ := hyperfilter ℕ
  have h𝒰 : (𝒰 : Filter ℕ) ≤ atTop := Nat.hyperfilter_le_atTop
  obtain ⟨⟨k₀, n₀⟩, hk₀, hlim₀⟩ :=
    ((finite_Icc a b).isCompact.prod isCompact_univ).ultrafilter_le_nhds
    (𝒰.map fun l ↦ (k (β l) l, n (β l) l)) (tendsto_principal.2
      (Eventually.of_forall fun l ↦ ⟨hk _ _, trivial⟩))
  have h1 : ∀ᶠ l in 𝒰, k (β l) l = k₀ :=
    ((continuous_fst.tendsto _).comp hlim₀).eventually (isOpen_discrete {k₀} |>.mem_nhds rfl)
  have h2 : Tendsto (fun l ↦ n (β l) l) 𝒰 (𝓝 n₀) := (continuous_snd.tendsto _).comp hlim₀
  refine ⟨⨆ l, β l, (hmono Nat.zero_lt_one).trans_le (le_ciSup hbdd 1), k₀, hk₀.1.1, n₀, ?_, ?_⟩
  · exact (isClopen_ici _).isClosed.mem_of_tendsto h2 (h1.mono fun l hl ↦ hl ▸ hn (β l) l)
  · refine mem_closure_of_tendsto (((continuous_place k₀).tendsto _).comp
      (((continuous_mkCoe.tendsto _).comp ((hlim.mono_left h𝒰).prodMk_nhds
        (hclim.mono_left h𝒰))).prodMk_nhds h2)) (h1.mono fun l hl ↦ ?_)
    have h3 := hG (β l) l
    rwa [hl] at h3

/-- A filter generated by open sets whose closures belong to the filter has a cluster point. -/
theorem exists_clusterPt (𝓕 : Filter Space) [𝓕.NeBot]
    (hreg : ∀ F ∈ 𝓕, ∃ G ∈ 𝓕, IsOpen G ∧ closure G ⊆ F) : ∃ z, ClusterPt z 𝓕 := by
  by_contra! hno
  have hno' (z : Space) : ∃ U, IsOpen U ∧ z ∈ U ∧ Uᶜ ∈ 𝓕 := by
    have h1 : Disjoint (𝓝 z) 𝓕 := by
      rw [disjoint_iff, ← not_neBot]
      exact hno z
    obtain ⟨V, hV, W, hW, hVW⟩ := Filter.disjoint_iff.1 h1
    obtain ⟨U, hUV, hU, hz⟩ := mem_nhds_iff.1 hV
    exact ⟨U, hU, hz, mem_of_superset hW fun w hw hw' ↦ hVW.notMem_of_mem_left (hUV hw') hw⟩
  -- some member of the filter meets only finitely many planks
  obtain ⟨a, b, hab⟩ : ∃ a b : ℤ,
      cut (fun _ k _ ↦ a ≤ k ∧ k ≤ b) (fun _ ↦ False) False False ∈ 𝓕 := by
    obtain ⟨R, hR, hr, hR'⟩ := hno' r
    obtain ⟨S, hS, hs, hS'⟩ := hno' s
    choose V hV hq hV' using fun m : ℕ ↦ hno' (q m)
    obtain ⟨K, hK⟩ := hR.2.2.2 hr
    obtain ⟨L, N, hL, hN⟩ := hS.2.2.1 hs
    choose M hM using fun m ↦ (hV m).2.1 m (hq m)
    obtain ⟨B, hB⟩ := ((finite_Iio N).image M).bddAbove
    refine ⟨K, max L B, mem_of_superset (Filter.inter_mem (Filter.inter_mem hR' hS')
      ((biInter_mem (finite_Iio N)).2 fun m _ ↦ hV' m)) ?_⟩
    rintro z ⟨⟨h1, h2⟩, h3⟩
    rw [mem_iInter₂] at h3
    cases z with
    | pt x k n h =>
      rw [← place_eq_pt h] at h1 h2 h3
      refine ⟨not_lt.1 fun hk ↦ h1 (hK k hk.le _), not_lt.1 fun hk ↦ ?_⟩
      by_cases hn : (N : ℕ∞) ≤ n
      · exact h2 (hL k ((le_max_left _ _).trans hk.le) x n hn)
      · lift n to ℕ using ne_top_of_lt (not_le.1 hn)
        have hn' : n < N := ENat.natCast_lt_natCast.1 (not_le.1 hn)
        exact h3 n hn' (hM n k ((hB (mem_image_of_mem M hn')).trans
          ((le_max_right _ _).trans hk.le)) x)
    | q m =>
      by_cases hm : N ≤ m
      exacts [h2 (hN m hm), h3 m (not_le.1 hm) (hq m)]
    | s => exact h2 hs
    | r => exact h1 hr
  -- its members approach the missing corner
  have hcomp {C : Set Space} (hC : IsCompact C) {F : Set Space} (hF : F ∈ 𝓕) :
      ∃ z ∈ F, z ∉ C := by
    by_contra! h
    obtain ⟨z, -, hz⟩ := hC (f := 𝓕) (le_principal_iff.2 (mem_of_superset hF h))
    exact hno z hz
  have hcorner {G : Set Space} (hG : G ∈ 𝓕) (hGo : IsOpen G) (β : OmegaOne) (i : ℕ) :
      ∃ γ > β, ∃ c : OnePoint ℕ, c ∉ ((↑) : ℕ → OnePoint ℕ) '' Iic i ∧
        ∃ k ∈ Icc a b, ∃ n, Pres k n ∧ place k (mkCoe γ c, n) ∈ G := by
    obtain ⟨z, ⟨hzG, hz⟩, hzC⟩ := hcomp ((finite_Icc a b).isCompact_biUnion fun k _ ↦
      ((isCompact_core β i).prod isCompact_univ).image (continuous_place k))
        (Filter.inter_mem hG hab)
    cases z with
    | pt x k n h =>
      have hk : k ∈ Icc a b := hz
      have hx : x ∉ core β i := fun hx ↦ hzC (mem_iUnion₂.2
        ⟨k, hk, (x, n), ⟨hx, trivial⟩, place_eq_pt h⟩)
      rw [← place_eq_pt h] at hzG
      obtain ⟨⟨c, d⟩, hcd⟩ := x
      induction c using OnePoint.rec with
      | coe c =>
        exact ⟨c, not_le.1 fun hc ↦ hx (Or.inl ⟨c, hc, rfl⟩), d, fun hd ↦ hx (Or.inr hd), k, hk, n,
          h.2, hzG⟩
      | infty =>
        induction d using OnePoint.rec with
        | infty => exact (hcd rfl).elim
        | coe d =>
          have h1 : Continuous fun a : OnePoint OmegaOne ↦ place k (mkNat a d, n) :=
            (continuous_place k).comp ((continuous_mkNat d).prodMk continuous_const)
          obtain ⟨γ, hγ⟩ := exists_tail ((hGo.preimage h1).mem_nhds hzG)
          obtain ⟨δ, hδ⟩ := exists_gt (max β γ)
          exact ⟨δ, (le_max_left _ _).trans_lt hδ, d, fun hd ↦ hx (Or.inr hd), k, hk, n, h.2,
            hγ δ ((le_max_right _ _).trans_lt hδ)⟩
    | q m => exact hz.elim
    | s => exact hz.elim
    | r => exact hz.elim
  -- its members are unbounded on the top edge of some plank
  have htop {F : Set Space} (hF : F ∈ 𝓕) : ∃ k ≥ a, ∃ n, Pres k n ∧
      ¬ BddAbove {δ : OmegaOne | place k (mkCoe δ ∞, n) ∈ F} := by
    obtain ⟨G, hG, hGo, hGF⟩ := hreg F hF
    by_contra! h
    have h1 (p : ℤ × ℕ∞) : ∃ γ : OmegaOne, p.1 ≥ a → Pres p.1 p.2 →
        γ ∈ upperBounds {δ : OmegaOne | place p.1 (mkCoe δ ∞, p.2) ∈ F} := by
      by_cases hp : p.1 ≥ a ∧ Pres p.1 p.2
      · exact (h p.1 hp.1 p.2 hp.2).imp fun γ hγ _ _ ↦ hγ
      · exact ⟨⊥, fun h1 h2 ↦ (hp ⟨h1, h2⟩).elim⟩
    choose γ hγ using h1
    obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (countable_range γ)
    obtain ⟨δ, hδ, k, hk, n, hn, hkn⟩ := exists_top (hcorner hG hGo) α
    exact absurd ((hγ (k, n) hk hn (hGF hkn)).trans (hα (mem_range_self _))) (not_le.2 hδ)
  have hbig (m : ℕ) : ∀ F ∈ 𝓕, ∃ k ≥ a + m, ∃ n, Pres k n ∧ Big F k n := by
    induction m with
    | zero =>
      intro F hF
      obtain ⟨G, hG, hGo, hGF⟩ := hreg F hF
      obtain ⟨k, hk, n, hn, h⟩ := htop hG
      refine ⟨k, by omega, n, hn, ?_⟩
      by_cases hev : Even k
      · exact Or.inl ⟨hev, fun hb ↦ h (hb.mono fun δ hδ ↦ hGF (subset_closure hδ))⟩
      · exact Or.inr ⟨hev, (top_to_right hGo h).mono fun j hj ↦ hGF hj⟩
    | succ m ih =>
      intro F hF
      obtain ⟨G, hG, hGo, hGF⟩ := hreg F hF
      obtain ⟨k, hk, n, hn, h⟩ := ih G hG
      exact ⟨k + 1, by push_cast; omega, n, hn.mono (by omega), big_succ hGo hGF hn h⟩
  obtain ⟨k, hk, n, hn, h⟩ := hbig (b - a + 1).toNat _ hab
  obtain ⟨x, hx⟩ : ∃ x, place k (x, n) ∈
      cut (fun _ k _ ↦ a ≤ k ∧ k ≤ b) (fun _ ↦ False) False False := by
    rcases h with ⟨-, h⟩ | ⟨-, h⟩
    · obtain ⟨δ, hδ, -⟩ := not_bddAbove_iff.1 h ⊥
      exact ⟨_, hδ⟩
    · obtain ⟨j, hj⟩ := h.nonempty
      exact ⟨_, hj⟩
  have h1 := ((place_mem_cut (p := (x, n)) hn).1 hx).2
  have h2 := le_num x k
  have h3 : num x k ≤ b := h1
  omega

/-- The Dow–Porter space is closed in every regular `T₁` space containing it. -/
theorem isClosed_range {Y : Type} [TopologicalSpace Y] [RegularSpace Y] [T1Space Y] {e : Space → Y}
    (he : IsEmbedding e) : IsClosed (range e) := by
  refine isClosed_of_closure_subset fun y hy ↦ ?_
  have : (comap e (𝓝 y)).NeBot := comap_neBot_iff.2 fun t ht ↦ by
    obtain ⟨_, h, x, rfl⟩ := mem_closure_iff_nhds.1 hy t ht
    exact ⟨x, h⟩
  obtain ⟨z, hz⟩ := exists_clusterPt (comap e (𝓝 y)) fun F hF ↦ by
    obtain ⟨U, hU, hUF⟩ := hF
    obtain ⟨V, hV, hVc, hVU⟩ := exists_mem_nhds_isClosed_subset hU
    refine ⟨e ⁻¹' interior V, preimage_mem_comap (interior_mem_nhds.2 hV),
      isOpen_interior.preimage he.continuous, ?_⟩
    exact (closure_minimal (preimage_mono interior_subset) (hVc.preimage he.continuous)).trans
      ((preimage_mono hVU).trans hUF)
  have h1 : ClusterPt (e z) (𝓝 y) := hz.map he.continuous.continuousAt tendsto_comap
  exact ⟨z, eq_of_nhds_neBot h1⟩

end TopologyByExample.OpenProblems.Resolved.DowPorter

end
