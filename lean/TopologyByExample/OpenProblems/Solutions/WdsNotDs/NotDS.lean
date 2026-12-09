/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WdsNotDs.Basic

/-!
# A normal space weakly determined by a selection: it is not determined by a selection

Suppose that `φ` is a weak selection on `Pt`, continuous for the topology of `Pt`, whose selection
topology is the topology of `Pt`. Assuming that the set `K` of infinite sequences is compact, we
derive a contradiction, so `Pt` is not determined by a selection.

The argument: by continuity of `φ` and compactness of `K`, there is a neighbourhood `U` of `p`
outside `K` on which the choice of `φ` against each point of `K` agrees with its choice at `p`.
Hence every neighbourhood of `p` contains a set `U ∩ ⋂ t ∈ J, S (str t)` for a finite set `J` of
strings, where `S y` is the `φ`-ray at `y` containing `p`. Each of these countably many sets
contains a basic neighbourhood `nbhdP F H` of `p`; choosing a sequence `b` outside the countably
many finite sets `H`, the open left `psi`-ray at `b` contains one of them, which contains a long
prefix of `b`, a contradiction.

The construction and the argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra)
asked for help on this problem, and checked by the agents and by Lean. They are not taken from a
published source, are not claimed as new, and have not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.WdsNotDs

open TopologyByExample.OpenProblems.RecentProgress3Part2

/-- For a weak selection, a point `u ∉ K` is chosen over a point `w ∈ K` exactly when the chosen
point lies outside `K`. -/
theorem sel_eq_left_iff {φ : Pt × Pt → Pt} (hφ : IsWeakSelectionMap φ) {u w : Pt}
    (hu : u ∉ K) (hw : w ∈ K) : φ (u, w) = u ↔ φ (u, w) ∉ K := by
  rcases hφ.2 u w with h | h <;> rw [h]
  · simp [hu]
  · simp only [hw, not_true_eq_false, iff_false]
    rintro rfl
    exact hu hw

/-- Local form of the uniformity near `p`: for a continuous weak selection `φ` and `v ∈ K`, near
`(p, v)` the choice of `φ` between a point and a point of `K` agrees with its choice at `p`. -/
theorem eventually_sel_iff {φ : Pt × Pt → Pt} (hφ : IsWeakSelectionMap φ) (hc : Continuous φ)
    {v : Pt} (hv : v ∈ K) :
    ∀ᶠ z : Pt × Pt in 𝓝 (Pt.p, v),
      z.1 ∉ K ∧ (z.2 ∈ K → (φ (z.1, z.2) = z.1 ↔ φ (Pt.p, z.2) = Pt.p)) := by
  set G : Set Pt := {x | x ∈ K ↔ φ (Pt.p, v) ∈ K}
  have hG : IsOpen G := by
    by_cases h : φ (Pt.p, v) ∈ K
    · have : G = K := by ext x; simp [G, h]
      exact this ▸ isOpen_K
    · have : G = Kᶜ := by ext x; simp [G, h]
      exact this ▸ isOpen_compl_K
  have hO : φ ⁻¹' G ∩ Kᶜ ×ˢ K ∈ 𝓝 (Pt.p, v) :=
    ((hG.preimage hc).inter (isOpen_compl_K.prod isOpen_K)).mem_nhds
      ⟨Iff.rfl, p_notMem_K, hv⟩
  obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.1 hO
  have hpU : Pt.p ∈ U := mem_of_mem_nhds hU
  filter_upwards [prod_mem_nhds hU hV] with z hz
  obtain ⟨h1, h2, -⟩ := hUV hz
  refine ⟨h2, fun hw => ?_⟩
  obtain ⟨h3, -⟩ := hUV (mk_mem_prod hpU hz.2)
  rw [sel_eq_left_iff hφ h2 hw, sel_eq_left_iff hφ p_notMem_K hw]
  exact not_congr (h1.trans h3.symm)

/-- If the set `K` of infinite sequences is compact, then `Pt` is not determined by a
selection. -/
theorem not_isDsSpace_of_isCompact (hK : IsCompact K) : ¬ IsDsSpace Pt := by
  classical
  rintro ⟨φ, hφ, hc, h⟩
  have hn : 𝓝 Pt.p = @nhds Pt (selectionTopology φ) Pt.p :=
    congrArg (fun t => @nhds Pt t Pt.p) h
  -- (a, b): a neighbourhood `U` of `p` on which `φ` behaves against `K` as at `p`
  set U : Set Pt := {u | u ∉ K ∧ ∀ w ∈ K, (φ (u, w) = u ↔ φ (Pt.p, w) = Pt.p)}
  have hU : U ∈ 𝓝 Pt.p := by
    have := hK.eventually_forall_of_forall_eventually (x₀ := Pt.p)
      (P := fun u w => u ∉ K ∧ (w ∈ K → (φ (u, w) = u ↔ φ (Pt.p, w) = Pt.p)))
      (fun v hv => eventually_sel_iff hφ hc hv)
    filter_upwards [this] with u hu
    exact ⟨(hu _ (br_mem_K fun _ => false)).1, fun w hw => (hu w hw).2 hw⟩
  -- (c): the `φ`-rays containing `p`
  set S : Pt → Set Pt := fun y => {z | z ≠ y ∧ (φ (z, y) = z ↔ φ (Pt.p, y) = Pt.p)}
  have hSopen : ∀ y, IsOpen (S y) := by
    intro y
    rw [h]
    by_cases hpy : φ (Pt.p, y) = Pt.p
    · have : S y = {z | z ≠ y ∧ φ (z, y) = z} := by ext z; simp [S, hpy]
      rw [this]
      exact TopologicalSpace.GenerateOpen.basic _ (Or.inl ⟨y, rfl⟩)
    · have : S y = {z | z ≠ y ∧ φ (y, z) = y} := by
        ext z
        simp only [S, hpy, iff_false, mem_ofPred_eq, ne_eq, and_congr_right_iff]
        intro hzy
        rw [hφ.1 y z]
        rcases hφ.2 z y with h' | h' <;> rw [h']
        · simpa using hzy
        · simpa using Ne.symm hzy
      rw [this]
      exact TopologicalSpace.GenerateOpen.basic _ (Or.inr ⟨y, rfl⟩)
  set W : Finset (List Bool) → Set Pt := fun J => U ∩ ⋂ t ∈ J, S (Pt.str t)
  have hW : ∀ J, W J ∈ 𝓝 Pt.p := fun J =>
    inter_mem hU <| (biInter_finset_mem J).2 fun t _ =>
      (hSopen _).mem_nhds ⟨by simp, Iff.rfl⟩
  have hWanti : ∀ {J J'}, J ⊆ J' → W J' ⊆ W J := fun hJ =>
    inter_subset_inter_right _ (biInter_subset_biInter_left hJ)
  set G : Filter Pt := ⨅ J, 𝓟 (W J)
  have hdir : Directed (· ≥ ·) fun J => 𝓟 (W J) := by
    intro J J'
    refine ⟨J ∪ J', ?_, ?_⟩ <;> simp only [ge_iff_le, principal_mono]
    · exact hWanti Finset.subset_union_left
    · exact hWanti Finset.subset_union_right
  have hmem : ∀ T : Set Pt, (∃ J, W J ⊆ T) → T ∈ G := by
    rintro T ⟨J, hJ⟩
    exact mem_iInf_of_mem J (mem_principal.2 hJ)
  have hSsub : ∀ x, Pt.p ≠ x → ∃ J, W J ⊆ S x := by
    rintro (_ | t | c) hx
    · exact absurd rfl hx
    · refine ⟨{t}, fun z hz => ?_⟩
      exact mem_iInter₂.1 hz.2 t (Finset.mem_singleton_self t)
    · refine ⟨∅, fun z hz => ⟨?_, hz.1.2 _ (br_mem_K c)⟩⟩
      rintro rfl
      exact hz.1.1 (br_mem_K c)
  have hle : G ≤ @nhds Pt (selectionTopology φ) Pt.p := by
    refine le_nhds_selectionTopology φ Pt.p G (fun x hx hpx => hmem _ ?_)
      (fun x hx hxp => hmem _ ?_)
    · obtain ⟨J, hJ⟩ := hSsub x hx
      exact ⟨J, fun z hz => ⟨(hJ hz).1, (hJ hz).2.2 hpx⟩⟩
    · obtain ⟨J, hJ⟩ := hSsub x hx
      refine ⟨J, fun z hz => ⟨(hJ hz).1, ?_⟩⟩
      have hpx : φ (Pt.p, x) ≠ Pt.p := by rw [hφ.1, hxp]; exact Ne.symm hx
      have hzx : φ (z, x) ≠ z := fun e => hpx ((hJ hz).2.1 e)
      rw [hφ.1]
      exact (hφ.2 z x).resolve_left hzx
  have hray : ∀ b, ∃ J, W J ⊆ rayL (.br b) := by
    intro b
    have h1 : rayL (.br b) ∈ 𝓝 Pt.p := (isOpen_rayL _).mem_nhds p_mem_rayL_br
    rw [hn] at h1
    obtain ⟨J, hJ⟩ := (mem_iInf_of_directed hdir _).1 (hle h1)
    exact ⟨J, mem_principal.1 hJ⟩
  -- (d): the diagonal argument
  choose F H hFH using fun J => exists_nbhdP_subset (hW J)
  have hcount : (⋃ J, (H J : Set (ℕ → Bool))).Countable :=
    countable_iUnion fun J => (H J).countable_toSet
  obtain ⟨b, hb⟩ : ∃ b, b ∉ ⋃ J, (H J : Set (ℕ → Bool)) := by
    by_contra hcon
    push Not at hcon
    have : Uncountable (ℕ → Bool) := Cardinal.aleph0_lt_mk_iff.mp (by
      simpa using Cardinal.aleph0_lt_continuum)
    exact not_countable_univ (hcount.mono fun c _ => hcon c)
  obtain ⟨J, hJ⟩ := hray b
  have hev : ∀ᶠ n in atTop, (∀ s ∈ F J, pre b n ≠ s) ∧ ∀ c ∈ H J, ¬ IsPre (pre b n) c := by
    refine (eventually_all_finset _).2 (fun s _ => ?_) |>.and
      ((eventually_all_finset _).2 fun c hc => ?_)
    · filter_upwards [eventually_gt_atTop s.length] with n hn e
      rw [← e, length_pre] at hn
      exact lt_irrefl _ hn
    · have hcb : c ≠ b := by
        rintro rfl
        exact hb (mem_iUnion.2 ⟨J, hc⟩)
      obtain ⟨i, hi⟩ := Function.ne_iff.1 hcb
      filter_upwards [eventually_gt_atTop i] with n hn hpre
      exact hi (isPre_pre_iff.1 hpre i hn)
  obtain ⟨n, hnF, hnH⟩ := hev.exists
  have hmemN : Pt.str (pre b n) ∈ nbhdP (F J) (H J) :=
    Or.inr ⟨pre b n, rfl, fun hm => hnF _ hm rfl, hnH⟩
  exact str_mem_rayL_br.1 (hJ (hFH J hmemN)) (isPre_pre b n)

end TopologyByExample.OpenProblems.Solutions.WdsNotDs
