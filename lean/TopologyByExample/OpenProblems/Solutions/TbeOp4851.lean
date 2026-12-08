/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.Spaces.OmegaOne

/-!
# Compact first-countable `T₁` spaces have at most continuum many points

We prove `TopologyByExample.OpenProblems.FrontierMined.SharpnessCompactFirstCountableNotT2CardLeC`:
every compact, first-countable `T₁` space has cardinality at most `𝔠`. So Arhangel'skiĭ's bound
does extend from Hausdorff to `T₁` spaces in the first-countable case. This is a special case of
Gryzlov's theorem (1980): a compact `T₁` space of countable pseudocharacter has at most `𝔠`
points.

## Proof

Fix a countable open neighbourhood base `B x n` at every point. Close off along `ω₁` a set `M` of
cardinality at most `𝔠` under two operations:

* for every finite family of basic sets `B x n` with `x ∈ M` that does not cover `X`, add a point
  outside it;
* for every sequence in `M`, add a cluster point of it (it exists by compactness).

If some `q ∉ M`, pick for each `y ∈ M` a basic set `B y (idx y)` missing `q`. If finitely many of
these covered `M`, the first closure property would give a point of `M` outside them. Otherwise
the closed sets `(B y (idx y))ᶜ` have all finite intersections meeting `M`; extend them by Zorn's
lemma to a maximal family `𝒦` of closed sets with this property, and let `y` be a cluster point of
the traces on `M` of the finite intersections. Maximality gives, for each `n`, a finite
intersection `E` of members of `𝒦` with `M ∩ E ⊆ B y n`, and shows `y ∉ M`. Choosing points `z n`
of `M` in the accumulated finite intersections, a cluster point `z ∈ M` of `z` lies in every
`B y n`, so `z = y` by `T₁`, a contradiction. The argument follows the elementary-submodel proof
of Gryzlov's theorem, with the submodel replaced by a closing-off recursion.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4851

variable {X : Type} [TopologicalSpace X]

/-- The exhaustion step: a set closed under the two closing-off operations is everything. -/
theorem eq_univ_of_closed [CompactSpace X] [T1Space X] {M : Set X} (B : X → ℕ → Set X)
    (hBo : ∀ x n, IsOpen (B x n)) (hBx : ∀ x n, x ∈ B x n)
    (hBb : ∀ x, ∀ V ∈ 𝓝 x, ∃ n, B x n ⊆ V)
    (ha : ∀ s : Finset (X × ℕ), (∀ p ∈ s, p.1 ∈ M) → (⋃ p ∈ s, B p.1 p.2) ≠ univ →
      ∃ w ∈ M, w ∉ ⋃ p ∈ s, B p.1 p.2)
    (hb : ∀ f : ℕ → X, (∀ n, f n ∈ M) → ∃ z ∈ M, MapClusterPt z atTop f) : M = univ := by
  classical
  by_contra hne
  obtain ⟨q, hq⟩ := nonempty_compl.2 hne
  have havoid : ∀ y : M, ∃ n, q ∉ B y n := fun y ↦ by
    obtain ⟨n, hn⟩ := hBb y.val {q}ᶜ
      (isOpen_compl_singleton.mem_nhds fun h ↦ hq (h ▸ y.property))
    exact ⟨n, fun h ↦ hn h rfl⟩
  choose idx hidx using havoid
  let g : M → Set X := fun y ↦ (B y (idx y))ᶜ
  let P : Set (Set (Set X)) :=
    {𝒦 | (∀ K ∈ 𝒦, IsClosed K) ∧ ∀ t : Finset (Set X), ↑t ⊆ 𝒦 → (M ∩ ⋂₀ ↑t).Nonempty}
  -- the initial family has the finite intersection property relative to `M`
  have hK₀ : range g ∈ P := by
    refine ⟨?_, fun t ht ↦ ?_⟩
    · rintro _ ⟨y, rfl⟩
      exact (hBo _ _).isClosed_compl
    · rw [← image_univ] at ht
      obtain ⟨t', -, rfl⟩ := Finset.subset_set_image_iff.1 ht
      by_contra hempty
      let s : Finset (X × ℕ) := t'.image fun y ↦ (y.val, idx y)
      have hsM : ∀ p ∈ s, p.1 ∈ M := by
        intro p hp
        obtain ⟨y, -, rfl⟩ := Finset.mem_image.1 hp
        exact y.property
      have hsq : (⋃ p ∈ s, B p.1 p.2) ≠ univ := by
        intro h
        have hqU : q ∈ ⋃ p ∈ s, B p.1 p.2 := h ▸ mem_univ q
        obtain ⟨p, hp, hqp⟩ := mem_iUnion₂.1 hqU
        obtain ⟨y, -, rfl⟩ := Finset.mem_image.1 hp
        exact hidx y hqp
      obtain ⟨w, hwM, hw⟩ := ha s hsM hsq
      refine hempty ⟨w, hwM, ?_⟩
      simp only [Finset.coe_image, sInter_image, mem_iInter₂]
      intro y hy hwy
      exact hw (mem_iUnion₂.2 ⟨(y.val, idx y), Finset.mem_image_of_mem _ hy, hwy⟩)
  -- Zorn's lemma: a maximal such family
  obtain ⟨𝒦, h𝒦₀, h𝒦⟩ := zorn_subset_nonempty P (fun c hcP hc hcn ↦ by
    refine ⟨⋃₀ c, ⟨fun K hK ↦ ?_, fun t ht ↦ ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · obtain ⟨𝒦, h𝒦c, hK𝒦⟩ := mem_sUnion.1 hK
      exact (hcP h𝒦c).1 K hK𝒦
    · obtain ⟨𝒦, h𝒦c, ht𝒦⟩ := hc.directedOn.exists_mem_subset_of_finite_of_subset_sUnion hcn
        t.finite_toSet ht
      exact (hcP h𝒦c).2 t ht𝒦) (range g) hK₀
  have h𝒦P : 𝒦 ∈ P := h𝒦.prop
  -- a cluster point of the traces of the finite intersections
  let ι := {t : Finset (Set X) // ↑t ⊆ 𝒦}
  let F : Filter X := ⨅ t : ι, 𝓟 (M ∩ ⋂₀ ↑t.val)
  have : Nonempty ι := ⟨⟨∅, by simp⟩⟩
  have hF : NeBot F := by
    refine iInf_neBot_of_directed' (fun t₁ t₂ ↦ ?_) fun t ↦ ?_
    · refine ⟨⟨t₁.val ∪ t₂.val, ?_⟩, ?_, ?_⟩
      · rw [Finset.coe_union]
        exact union_subset t₁.property t₂.property
      · refine principal_mono.2 (inter_subset_inter_right _ (sInter_subset_sInter ?_))
        simp
      · refine principal_mono.2 (inter_subset_inter_right _ (sInter_subset_sInter ?_))
        simp
    · exact principal_neBot_iff.2 (h𝒦P.2 t.val t.property)
  obtain ⟨y, hy⟩ := exists_clusterPt_of_compactSpace F
  have hyc : ∀ t : Finset (Set X), ↑t ⊆ 𝒦 → y ∈ closure (M ∩ ⋂₀ ↑t) := fun t ht ↦
    hy.mem_closure_of_mem _ (mem_iInf_of_mem (⟨t, ht⟩ : ι) (mem_principal_self _))
  have hnot : ∀ n, (B y n)ᶜ ∉ 𝒦 := by
    intro n hn
    have h1 := hyc {(B y n)ᶜ} (by simpa using hn)
    simp only [Finset.coe_singleton, sInter_singleton] at h1
    exact closure_minimal inter_subset_right (hBo y n).isClosed_compl h1 (hBx y n)
  have hyM : y ∉ M := fun hyM ↦ hnot (idx ⟨y, hyM⟩) (h𝒦₀ ⟨⟨y, hyM⟩, rfl⟩)
  have hsep : ∀ n, ∃ t : Finset (Set X), ↑t ⊆ 𝒦 ∧ M ∩ ⋂₀ ↑t ⊆ B y n := by
    intro n
    by_contra hcon
    push Not at hcon
    refine hnot n (h𝒦.2 ⟨fun K hK ↦ ?_, fun t ht ↦ ?_⟩ (subset_insert _ _) (mem_insert _ _))
    · rcases hK with rfl | hK
      · exact (hBo y n).isClosed_compl
      · exact h𝒦P.1 K hK
    · have ht' : ↑(t.erase (B y n)ᶜ) ⊆ 𝒦 := by
        intro K hK
        rw [Finset.coe_erase] at hK
        exact (ht hK.1).resolve_left hK.2
      obtain ⟨w, ⟨hwM, hw⟩, hwB⟩ := not_subset.1 (hcon _ ht')
      refine ⟨w, hwM, fun K hK ↦ ?_⟩
      by_cases hKe : K = (B y n)ᶜ
      · exact hKe ▸ hwB
      · exact hw K (Finset.mem_erase.2 ⟨hKe, hK⟩)
  choose t ht htB using hsep
  let T : ℕ → Finset (Set X) := fun n ↦ (Finset.range (n + 1)).biUnion t
  have hT : ∀ n, ↑(T n) ⊆ 𝒦 := by
    intro n K hK
    obtain ⟨k, -, hk⟩ := Finset.mem_biUnion.1 hK
    exact ht k hk
  choose z hzM hzT using fun n ↦ h𝒦P.2 (T n) (hT n)
  obtain ⟨zl, hzlM, hzl⟩ := hb z hzM
  have hzlB : ∀ n, zl ∈ B y n := by
    intro n
    refine htB n ⟨hzlM, fun K hK ↦ ?_⟩
    have hKc : IsClosed K := h𝒦P.1 K (ht n hK)
    have hev : K ∈ map z atTop := by
      refine mem_map.2 (mem_atTop_sets.2 ⟨n, fun m hm ↦ hzT m K ?_⟩)
      exact Finset.mem_biUnion.2 ⟨n, Finset.mem_range.2 (by omega), hK⟩
    exact hKc.closure_eq ▸ hzl.mem_closure_of_mem _ hev
  have hzy : zl = y := by
    by_contra hne'
    obtain ⟨n, hn⟩ := hBb y {zl}ᶜ (isOpen_compl_singleton.mem_nhds (Ne.symm hne'))
    exact hn (hzlB n) rfl
  exact hyM (hzy ▸ hzlM)

private theorem mk_iUnion_le_mul' {ι α : Type} (f : ι → Set α) {c : Cardinal}
    (hc : ∀ i, #(f i) ≤ c) : #(⋃ i, f i) ≤ #ι * c :=
  mk_iUnion_le_sum_mk.trans ((sum_le_sum _ _ hc).trans (sum_const' ι c).le)

private theorem mk_finset_le_continuum {α : Type} (hα : #α ≤ 𝔠) : #(Finset α) ≤ 𝔠 := by
  by_cases hinf : Infinite α
  · rw [mk_finset_of_infinite]
    exact hα
  · have : Finite α := not_infinite_iff_finite.1 hinf
    exact mk_le_aleph0.trans aleph0_lt_continuum.le

private theorem mk_omegaOne_le_continuum : #OmegaOne ≤ 𝔠 := by
  have hmk : #OmegaOne = aleph 1 := by
    change #(ω₁ : Ordinal.{0}).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  rw [hmk]
  exact aleph_one_le_continuum

private theorem continuum_add_self : (𝔠 : Cardinal) + 𝔠 = 𝔠 :=
  add_eq_self aleph0_lt_continuum.le

private theorem continuum_mul_self : (𝔠 : Cardinal) * 𝔠 = 𝔠 :=
  mul_eq_self aleph0_lt_continuum.le

/-- Every compact, first-countable `T₁` space has cardinality at most the continuum. -/
theorem mk_le_continuum (X : Type) [TopologicalSpace X] [CompactSpace X] [T1Space X]
    [FirstCountableTopology X] : #X ≤ 𝔠 := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he => simp
  | inr hn =>
  obtain ⟨x₀⟩ := hn
  have hbase : ∀ x : X, ∃ B : ℕ → Set X, (∀ n, IsOpen (B n) ∧ x ∈ B n) ∧
      ∀ V ∈ 𝓝 x, ∃ n, B n ⊆ V := by
    intro x
    obtain ⟨u, hu⟩ := Filter.exists_antitone_basis (𝓝 x)
    choose B hBu hBo hxB using fun n ↦ mem_nhds_iff.1 (hu.mem n)
    refine ⟨B, fun n ↦ ⟨hBo n, hxB n⟩, fun V hV ↦ ?_⟩
    obtain ⟨n, hn⟩ := hu.mem_iff.1 hV
    exact ⟨n, (hBu n).trans hn⟩
  choose B hB hBb using hbase
  -- the two selection functions
  let pick : Finset (X × ℕ) → X := fun s ↦
    if h : (⋃ p ∈ s, B p.1 p.2) ≠ univ then Classical.choose (nonempty_compl.2 h) else x₀
  have hpick : ∀ s : Finset (X × ℕ), (⋃ p ∈ s, B p.1 p.2) ≠ univ →
      pick s ∉ ⋃ p ∈ s, B p.1 p.2 := fun s h ↦ by
    simp only [pick, dite_eq_left_of_eq_true (eq_true h)]
    exact Classical.choose_spec (nonempty_compl.2 h)
  let clu : (ℕ → X) → X := fun f ↦ Classical.choose (exists_clusterPt_of_compactSpace (map f atTop))
  have hclu : ∀ f : ℕ → X, MapClusterPt (clu f) atTop f := fun f ↦
    Classical.choose_spec (exists_clusterPt_of_compactSpace (map f atTop))
  let step : Set X → Set X := fun S ↦
    S ∪ range (fun u : Finset (↥S × ℕ) ↦ pick (u.image fun p ↦ (p.1.val, p.2))) ∪
      range (fun f : ℕ → ↥S ↦ clu fun n ↦ (f n).val)
  let F : OmegaOne → Set X :=
    WellFounded.fix (wellFounded_lt (α := OmegaOne)) fun α rec ↦
      step (⋃ β : Iio α, rec β.val β.property)
  have hF_eq : ∀ α : OmegaOne, F α = step (⋃ β : Iio α, F β.val) := fun α ↦ by
    dsimp only [F]
    rw [WellFounded.fix_eq]
  have hstep_sub : ∀ S : Set X, S ⊆ step S := fun S ↦ subset_union_left.trans subset_union_left
  have hF_sub : ∀ {β α : OmegaOne}, β < α → F β ⊆ F α := fun {β α} hβα ↦ by
    rw [hF_eq α]
    exact (subset_iUnion (fun γ : Iio α ↦ F γ.val) ⟨β, hβα⟩).trans (hstep_sub _)
  have hF_mono : Monotone F := fun β α hle ↦ by
    rcases hle.lt_or_eq with hlt | rfl
    · exact hF_sub hlt
    · exact Subset.rfl
  have hF_card : ∀ α : OmegaOne, #(F α) ≤ 𝔠 := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      rw [hF_eq α]
      set S : Set X := ⋃ β : Iio α, F β.val
      have hS : #S ≤ 𝔠 := by
        calc
          #S ≤ #(Iio α) * 𝔠 := mk_iUnion_le_mul' _ fun β ↦ ih β.val β.property
          _ ≤ ℵ₀ * 𝔠 := mul_le_mul' (le_aleph0_iff_set_countable.2 (OmegaOne.countable_Iio α))
              le_rfl
          _ ≤ 𝔠 * 𝔠 := mul_le_mul' aleph0_lt_continuum.le le_rfl
          _ = 𝔠 := continuum_mul_self
      have hprod : #(↥S × ℕ) ≤ 𝔠 := by
        rw [mk_prod, lift_id, lift_id, mk_nat]
        calc
          #S * ℵ₀ ≤ 𝔠 * 𝔠 := mul_le_mul' hS aleph0_lt_continuum.le
          _ = 𝔠 := continuum_mul_self
      have hseq : #(ℕ → ↥S) ≤ 𝔠 := by
        rw [← power_def, mk_nat]
        calc
          #S ^ ℵ₀ ≤ 𝔠 ^ ℵ₀ := power_le_power_right hS
          _ = 𝔠 := continuum_power_aleph0
      calc
        #(step S) ≤ #((S ∪ range (fun u : Finset (↥S × ℕ) ↦
              pick (u.image fun p ↦ (p.1.val, p.2))) : Set X)) +
            #(range (fun f : ℕ → ↥S ↦ clu fun n ↦ (f n).val)) := mk_union_le _ _
        _ ≤ (#S + #(Finset (↥S × ℕ))) + #(ℕ → ↥S) :=
            add_le_add ((mk_union_le _ _).trans (add_le_add le_rfl mk_range_le)) mk_range_le
        _ ≤ (𝔠 + 𝔠) + 𝔠 := add_le_add (add_le_add hS (mk_finset_le_continuum hprod)) hseq
        _ = 𝔠 := by rw [continuum_add_self, continuum_add_self]
  let M : Set X := ⋃ α : OmegaOne, F α
  -- the closure properties of `M`
  have hcount : ∀ {ι : Type} [Countable ι] (x : ι → X), (∀ i, x i ∈ M) →
      ∃ γ : OmegaOne, ∀ i, x i ∈ ⋃ β : Iio (Order.succ γ), F β.val := by
    intro ι _ x hx
    choose α hα using fun i ↦ mem_iUnion.1 (hx i)
    obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
    exact ⟨γ, fun i ↦ mem_iUnion.2 ⟨⟨γ, Order.lt_succ γ⟩, hF_mono (hγ ⟨i, rfl⟩) (hα i)⟩⟩
  have hMstep : ∀ γ : OmegaOne, step (⋃ β : Iio (Order.succ γ), F β.val) ⊆ M := fun γ ↦ by
    rw [← hF_eq]
    exact subset_iUnion F _
  have hMU : M = univ := by
    refine eq_univ_of_closed B (fun x n ↦ (hB x n).1) (fun x n ↦ (hB x n).2) hBb
      (fun s hs hsU ↦ ?_) (fun f hf ↦ ?_)
    · obtain ⟨γ, hγ⟩ := hcount (fun p : s ↦ p.val.1) fun p ↦ hs p.val p.property
      set S : Set X := ⋃ β : Iio (Order.succ γ), F β.val
      let u : Finset (↥S × ℕ) := s.attach.image fun p ↦ (⟨p.val.1, hγ p⟩, p.val.2)
      have hu : u.image (fun p ↦ (p.1.val, p.2)) = s := by
        ext p
        simp only [u, Finset.mem_image, Finset.mem_attach, true_and]
        constructor
        · rintro ⟨_, ⟨q, rfl⟩, rfl⟩
          exact q.property
        · intro hp
          exact ⟨_, ⟨⟨p, hp⟩, rfl⟩, rfl⟩
      refine ⟨pick s, hMstep γ (subset_union_left (subset_union_right ⟨u, ?_⟩)), hpick s hsU⟩
      exact congrArg pick hu
    · obtain ⟨γ, hγ⟩ := hcount f hf
      refine ⟨clu f, hMstep γ (subset_union_right ⟨fun n ↦ ⟨f n, hγ n⟩, rfl⟩), hclu f⟩
  calc
    #X = #(univ : Set X) := mk_univ.symm
    _ = #M := by rw [hMU]
    _ ≤ #OmegaOne * 𝔠 := mk_iUnion_le_mul' F hF_card
    _ ≤ 𝔠 * 𝔠 := mul_le_mul' mk_omegaOne_le_continuum le_rfl
    _ = 𝔠 := continuum_mul_self

/-- **TBE-OP-4851** is true: every compact, first-countable `T₁` space has at most `𝔠` points. -/
theorem proved :
    TopologyByExample.OpenProblems.FrontierMined.SharpnessCompactFirstCountableNotT2CardLeC :=
  fun X _ _ _ _ ↦ mk_le_continuum X

end TopologyByExample.OpenProblems.Solutions.TbeOp4851
