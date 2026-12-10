/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Solutions.DowkerAlephTwo.Ordinals

/-!
# TBE-OP-2343: no non-discrete Lindelöf `P`-group is maximal among crowded topologies

We disprove
`ArhangelskiiTkachenkoGroups1.At445NonDiscreteLindelofPGroupMaximalNoIsolatedStrongerTopology`,
the "all topologies" reading of Open Problem 4.4.5 of Arhangel'skii and Tkachenko, *Topological
Groups and Related Structures* (2008), p. 254: there is no non-discrete Hausdorff Lindelöf
`P`-group `G` such that every strictly finer topology on `G` has an isolated point. (The reading
for strictly finer *group* topologies is a separate catalogue entry and is not addressed here.)

The argument has two steps.

* `exists_isOpen_not_isOpen_closure`: a non-discrete `T₁` Lindelöf `P`-group is not extremally
  disconnected. In the book this follows from Proposition 6.2.1 and Corollary 6.2.9 (or 6.2.7),
  proved there through Ulam-measurable cardinals. We give a direct argument instead. In a
  non-discrete `P`-group every open subgroup contains a strictly smaller one, so by transfinite
  recursion on `ω₁` there are open subgroups `L α` with `L α` strictly inside
  `D α = ⋂ β < α, L β` (open, as a countable intersection). The sets `Q α = D α \ L α` are
  nonempty, open and pairwise disjoint, they cover the complement of `K = ⋂ α, L α`, and they are
  invariant under right multiplication by `K`. By the Lindelöf property, an open set containing
  `K` contains all but countably many `Q α`. Splitting `ω₁` into two uncountable sets `A`, `Aᶜ`
  and putting `U = ⋃ α ∈ A, Q α`, the identity lies in the closure of `U`, and if that closure
  were open it would contain some `Q α` with `α ∉ A`, which is disjoint from `U`.
* `exists_lt_forall_not_isOpen_singleton`: if `U` is open and `closure U` is not open in a space
  without isolated points, then adding `closure U` as an open set gives a strictly finer topology
  without isolated points (the classical argument behind Hewitt's maximal spaces).

The overall route was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean; the printed wording of the problem was checked against the book.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology Cardinal
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2343

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
open TopologyByExample.DowkerAlephTwo (Omega1 countable_Iio_omega1 mk_omega1)

section PSpace

variable {X : Type*} [TopologicalSpace X]

/-- In a `P`-space, the intersection of a countable family of open sets is open. -/
theorem isOpen_biInter_of_isPSpace (hP : IsPSpace X) {ι : Type*} {s : Set ι} (hs : s.Countable)
    {f : ι → Set X} (hf : ∀ i ∈ s, IsOpen (f i)) : IsOpen (⋂ i ∈ s, f i) := by
  rcases s.eq_empty_or_nonempty with rfl | hne
  · simp
  obtain ⟨e, rfl⟩ := hs.exists_eq_range hne
  rw [biInter_range]
  exact hP _ fun n ↦ hf _ (mem_range_self n)

end PSpace

section Group

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- In a `P`-group, every neighbourhood of the identity contains an open subgroup. -/
theorem exists_openSubgroup_subset (hP : IsPSpace G) {V : Set G} (hV : V ∈ 𝓝 (1 : G)) :
    ∃ L : Subgroup G, IsOpen (L : Set G) ∧ (L : Set G) ⊆ V := by
  have key : ∀ W : {W : Set G // W ∈ 𝓝 (1 : G)}, ∃ O : {W : Set G // W ∈ 𝓝 (1 : G)},
      IsOpen O.val ∧ (∀ x ∈ O.val, x⁻¹ ∈ O.val) ∧ ∀ x ∈ O.val, ∀ y ∈ O.val, x * y ∈ W.val := by
    rintro ⟨W, hW⟩
    obtain ⟨V₁, hV₁, hmul⟩ := exists_nhds_one_split hW
    obtain ⟨O, hOV, hOo, hO1⟩ := mem_nhds_iff.1 hV₁
    refine ⟨⟨O ∩ O⁻¹, inter_mem (hOo.mem_nhds hO1) (inv_mem_nhds_one G (hOo.mem_nhds hO1))⟩,
      hOo.inter hOo.inv, ?_, ?_⟩
    · rintro x ⟨hx, hx'⟩
      exact ⟨hx', by simpa using hx⟩
    · rintro x ⟨hx, -⟩ y ⟨hy, -⟩
      exact hmul x (hOV hx) y (hOV hy)
  choose nx hnx using key
  let W : ℕ → {W : Set G // W ∈ 𝓝 (1 : G)} := fun n ↦ Nat.rec ⟨V, hV⟩ (fun _ w ↦ nx w) n
  have hW : ∀ n, W (n + 1) = nx (W n) := fun n ↦ rfl
  refine ⟨{ carrier := ⋂ n, (W (n + 1)).val
            one_mem' := mem_iInter.2 fun n ↦ mem_of_mem_nhds (W (n + 1)).property
            mul_mem' := ?_
            inv_mem' := ?_ }, ?_, ?_⟩
  · intro x y hx hy
    refine mem_iInter.2 fun n ↦ ?_
    have hx' := mem_iInter.1 hx (n + 1)
    have hy' := mem_iInter.1 hy (n + 1)
    rw [hW (n + 1)] at hx' hy'
    exact (hnx (W (n + 1))).2.2 x hx' y hy'
  · intro x hx
    refine mem_iInter.2 fun n ↦ ?_
    have hx' := mem_iInter.1 hx n
    rw [hW n] at hx' ⊢
    exact (hnx (W n)).2.1 x hx'
  · change IsOpen (⋂ n, (W (n + 1)).val)
    exact hP _ fun n ↦ by rw [hW n]; exact (hnx (W n)).1
  · intro x hx
    have hx' : x ∈ (nx (W 0)).val := by rw [← hW 0]; exact mem_iInter.1 hx 0
    have h1 : (1 : G) ∈ (nx (W 0)).val := mem_of_mem_nhds (nx (W 0)).property
    have h2 := (hnx (W 0)).2.2 x hx' 1 h1
    rw [mul_one] at h2
    exact h2

/-- In a non-discrete `T₁` `P`-group, every open subgroup contains a strictly smaller open
subgroup. -/
theorem exists_openSubgroup_lt [T1Space G] (hP : IsPSpace G) (hnd : ¬ DiscreteTopology G)
    (N : Subgroup G) (hN : IsOpen (N : Set G)) :
    ∃ L : Subgroup G, IsOpen (L : Set G) ∧ L < N := by
  have hx : ∃ x ∈ N, x ≠ 1 := by
    by_contra h
    push Not at h
    apply hnd
    apply discreteTopology_of_isOpen_singleton_one
    convert hN using 1
    ext x
    simp only [mem_singleton_iff, SetLike.mem_coe]
    exact ⟨fun hx ↦ hx ▸ N.one_mem, h x⟩
  obtain ⟨x, hxN, hx1⟩ := hx
  obtain ⟨L, hLo, hLV⟩ := exists_openSubgroup_subset hP
    ((isOpen_compl_singleton (x := x)).mem_nhds (by simpa using hx1.symm))
  refine ⟨L ⊓ N, hLo.inter hN, lt_of_le_of_ne inf_le_right fun h ↦ ?_⟩
  have hxLN : x ∈ L ⊓ N := by rw [h]; exact hxN
  exact hLV hxLN.1 rfl

/-- An uncountable subset and an uncountable complement in `ω₁`. -/
theorem exists_split_omega1 : ∃ A : Set Omega1, ¬ A.Countable ∧ ¬ Aᶜ.Countable := by
  have huncount : ¬ (univ : Set Omega1).Countable := by
    intro h
    have : Countable Omega1 := countable_univ_iff.1 h
    have h1 : #Omega1 ≤ ℵ₀ := Cardinal.mk_le_aleph0
    rw [mk_omega1] at h1
    exact absurd h1 (not_le.2 aleph0_lt_aleph_one)
  have hinf : ℵ₀ ≤ #Omega1 := by rw [mk_omega1]; exact aleph0_lt_aleph_one.le
  obtain ⟨e⟩ : Nonempty (Omega1 ⊕ Omega1 ≃ Omega1) :=
    Cardinal.eq.1 ((Cardinal.add_def _ _).symm.trans (add_eq_self hinf))
  refine ⟨range (e ∘ Sum.inl), fun h ↦ huncount ?_, fun h ↦ huncount ?_⟩
  · simpa [preimage_range] using h.preimage (e.injective.comp Sum.inl_injective)
  · have h2 : range (e ∘ Sum.inr) ⊆ (range (e ∘ Sum.inl))ᶜ := by
      rintro _ ⟨b, rfl⟩ ⟨a, ha⟩
      exact Sum.inl_ne_inr (e.injective ha)
    simpa [preimage_range] using (h.mono h2).preimage (e.injective.comp Sum.inr_injective)

/-- A non-discrete `T₁` Lindelöf `P`-group is not extremally disconnected: some open set has a
closure that is not open. -/
theorem exists_isOpen_not_isOpen_closure [T1Space G] [LindelofSpace G] (hP : IsPSpace G)
    (hnd : ¬ DiscreteTopology G) : ∃ U : Set G, IsOpen U ∧ ¬ IsOpen (closure U) := by
  classical
  let step : Subgroup G → Subgroup G := fun N ↦
    if h : IsOpen (N : Set G) then (exists_openSubgroup_lt hP hnd N h).choose else ⊤
  have step_open : ∀ N : Subgroup G, IsOpen (step N : Set G) := by
    intro N
    by_cases h : IsOpen (N : Set G)
    · simp only [step, h, ↓reduceDIte]
      exact (exists_openSubgroup_lt hP hnd N h).choose_spec.1
    · simp only [step, h, ↓reduceDIte, Subgroup.coe_top]
      exact isOpen_univ
  have step_lt : ∀ N : Subgroup G, IsOpen (N : Set G) → step N < N := by
    intro N h
    simp only [step, h, ↓reduceDIte]
    exact (exists_openSubgroup_lt hP hnd N h).choose_spec.2
  let seq : Omega1 → Subgroup G :=
    wellFounded_lt.fix fun α rec ↦ step (⨅ (β : Omega1) (h : β < α), rec β h)
  have seq_eq : ∀ α, seq α = step (⨅ (β : Omega1) (_ : β < α), seq β) :=
    fun α ↦ wellFounded_lt.fix_eq _ α
  have seq_open : ∀ α, IsOpen (seq α : Set G) := fun α ↦ by rw [seq_eq α]; exact step_open _
  let D : Omega1 → Subgroup G := fun α ↦ ⨅ (β : Omega1) (_ : β < α), seq β
  have mem_D : ∀ α x, x ∈ D α ↔ ∀ β < α, x ∈ seq β := by
    intro α x
    simp [D, Subgroup.mem_iInf]
  have D_open : ∀ α, IsOpen (D α : Set G) := by
    intro α
    have hD : (D α : Set G) = ⋂ β ∈ Iio α, (seq β : Set G) := by
      ext x
      simp only [SetLike.mem_coe, mem_D, mem_iInter, mem_Iio]
    rw [hD]
    exact isOpen_biInter_of_isPSpace hP (countable_Iio_omega1 α) fun β _ ↦ seq_open β
  have seq_lt : ∀ α, seq α < D α := fun α ↦ by rw [seq_eq α]; exact step_lt _ (D_open α)
  let Q : Omega1 → Set G := fun α ↦ (D α : Set G) \ seq α
  have Q_nonempty : ∀ α, (Q α).Nonempty := by
    intro α
    obtain ⟨-, x, hx, hx'⟩ := lt_iff_le_and_exists_mem_notMem.1 (seq_lt α)
    exact ⟨x, hx, hx'⟩
  have Q_open : ∀ α, IsOpen (Q α) := fun α ↦
    (D_open α).sdiff (Subgroup.isClosed_of_isOpen _ (seq_open α))
  have Q_disj : ∀ {α γ}, α ≠ γ → Disjoint (Q α) (Q γ) := by
    have key : ∀ {α γ}, α < γ → Disjoint (Q α) (Q γ) := by
      intro α γ hαγ
      refine disjoint_left.2 fun x hxα hxγ ↦ hxα.2 ?_
      exact (mem_D γ x).1 hxγ.1 α hαγ
    intro α γ hne
    rcases hne.lt_or_gt with h | h
    · exact key h
    · exact (key h).symm
  let K : Set G := ⋂ α, (seq α : Set G)
  have K_mem : ∀ {k}, k ∈ K → ∀ α, k ∈ seq α := fun hk α ↦ mem_iInter.1 hk α
  have cover : ∀ x ∉ K, ∃ α, x ∈ Q α := by
    intro x hx
    have hex : ∃ α, x ∉ seq α := by
      by_contra h
      push Not at h
      exact hx (mem_iInter.2 h)
    let α₀ := wellFounded_lt.min {α | x ∉ seq α} hex
    refine ⟨α₀, (mem_D α₀ x).2 fun β hβ ↦ ?_, wellFounded_lt.min_mem {α | x ∉ seq α} hex⟩
    by_contra h
    exact wellFounded_lt.not_lt_min {α | x ∉ seq α} h hβ
  have Q_sat : ∀ {α x k}, x ∈ Q α → k ∈ K → x * k ∈ Q α := by
    intro α x k hx hk
    refine ⟨(mem_D α _).2 fun β hβ ↦ (seq β).mul_mem ((mem_D α x).1 hx.1 β hβ) (K_mem hk β),
      fun h ↦ hx.2 ?_⟩
    simpa using (seq α).mul_mem h ((seq α).inv_mem (K_mem hk α))
  have K_inv : ∀ {k}, k ∈ K → k⁻¹ ∈ K := fun hk ↦ mem_iInter.2 fun α ↦ (seq α).inv_mem (K_mem hk α)
  -- An open set containing `K` contains all but countably many of the `Q α`.
  have hbad : ∀ O : Set G, IsOpen O → K ⊆ O → {α | ¬ Q α ⊆ O}.Countable := by
    intro O hO hKO
    obtain ⟨r, hr, hcov⟩ := isLindelof_univ.elim_countable_subcover
      (fun i : Option Omega1 ↦ i.elim O Q) (by rintro (_ | α); exacts [hO, Q_open α]) (by
        intro x _
        by_cases hx : x ∈ K
        · exact mem_iUnion.2 ⟨none, hKO hx⟩
        · obtain ⟨α, hα⟩ := cover x hx
          exact mem_iUnion.2 ⟨some α, hα⟩)
    refine (hr.preimage (Option.some_injective _)).mono ?_
    intro α hα
    obtain ⟨x, hxQ, hxO⟩ := not_subset.1 hα
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hcov (mem_univ x))
    rcases i with _ | β
    · exact absurd hxi hxO
    · have hβ : β = α := by
        by_contra hne
        exact disjoint_left.1 (Q_disj hne) hxi hxQ
      subst hβ
      exact hi
  have exists_good : ∀ (S : Set Omega1), ¬ S.Countable → ∀ O : Set G, IsOpen O → K ⊆ O →
      ∃ α ∈ S, Q α ⊆ O := by
    intro S hS O hO hKO
    by_contra h
    push Not at h
    exact hS ((hbad O hO hKO).mono fun α hα ↦ h α hα)
  obtain ⟨A, hA, hAc⟩ := exists_split_omega1
  refine ⟨⋃ α ∈ A, Q α, isOpen_biUnion fun α _ ↦ Q_open α, fun hcl ↦ ?_⟩
  set U := ⋃ α ∈ A, Q α with hU
  have U_sat : ∀ {x k}, x ∈ U → k ∈ K → x * k ∈ U := by
    intro x k hx hk
    obtain ⟨α, hα, hxα⟩ := mem_iUnion₂.1 hx
    exact mem_iUnion₂.2 ⟨α, hα, Q_sat hxα hk⟩
  have one_mem : (1 : G) ∈ closure U := by
    rw [mem_closure_iff]
    intro W hWo hW1
    obtain ⟨α, hαA, hαW⟩ := exists_good A hA (W * K) hWo.mul_right
      (fun k hk ↦ ⟨1, hW1, k, hk, one_mul k⟩)
    obtain ⟨y, hy⟩ := Q_nonempty α
    obtain ⟨w, hw, k, hk, rfl⟩ := hαW hy
    refine ⟨w, hw, ?_⟩
    have := U_sat (mem_iUnion₂.2 ⟨α, hαA, hy⟩) (K_inv hk)
    simpa using this
  have K_sub : K ⊆ closure U := by
    intro k hk
    have := map_mem_closure (continuous_id.mul continuous_const) one_mem fun x hx ↦ U_sat hx hk
    simpa using this
  obtain ⟨α, hαA, hαU⟩ := exists_good Aᶜ hAc (closure U) hcl K_sub
  obtain ⟨y, hy⟩ := Q_nonempty α
  obtain ⟨z, hzQ, hzU⟩ := mem_closure_iff.1 (hαU hy) (Q α) (Q_open α) hy
  obtain ⟨β, hβA, hzβ⟩ := mem_iUnion₂.1 hzU
  have hne : α ≠ β := fun h ↦ hαA (h ▸ hβA)
  exact disjoint_left.1 (Q_disj hne) hzQ hzβ

end Group

/-- If `U` is open and `closure U` is not open in a space without isolated points, then the
topology obtained by adding `closure U` as an open set is strictly finer and still has no
isolated points. -/
theorem exists_lt_forall_not_isOpen_singleton {X : Type*} [t : TopologicalSpace X]
    (hiso : ∀ x : X, ¬ IsOpen ({x} : Set X)) {U : Set X} (hUo : IsOpen U)
    (hU : ¬ IsOpen (closure U)) :
    ∃ t' : TopologicalSpace X, t' < t ∧ ∀ x : X, ¬ IsOpen[t'] {x} := by
  refine ⟨t ⊓ TopologicalSpace.generateFrom {closure U}, lt_of_le_of_ne inf_le_left ?_, ?_⟩
  · intro h
    apply hU
    have hF : IsOpen[t ⊓ TopologicalSpace.generateFrom {closure U}] (closure U) :=
      TopologicalSpace.le_def.1 inf_le_right _
        (TopologicalSpace.isOpen_generateFrom_of_mem rfl)
    rw [h] at hF
    exact hF
  · intro x hx
    have hmem := @IsOpen.mem_nhds X (t ⊓ TopologicalSpace.generateFrom {closure U}) x {x} hx rfl
    rw [nhds_inf] at hmem
    apply hiso x
    by_cases hxF : x ∈ closure U
    · have hle : 𝓟 (closure U) ≤ @nhds X (TopologicalSpace.generateFrom {closure U}) x := by
        rw [TopologicalSpace.nhds_generateFrom]
        refine le_iInf₂ fun s hs ↦ ?_
        rw [mem_singleton_iff.1 hs.2]
      have h1 := inf_le_inf_left _ hle hmem
      rw [mem_inf_principal] at h1
      obtain ⟨A, hAsub, hAo, hxA⟩ := mem_nhds_iff.1 h1
      obtain ⟨y, hyA, hyU⟩ := mem_closure_iff.1 hxF A hAo hxA
      have hy : y = x := hAsub hyA (subset_closure hyU)
      have hAU : A ∩ U = {x} := by
        refine Subset.antisymm (fun z hz ↦ hAsub hz.1 (subset_closure hz.2)) ?_
        rintro z rfl
        exact ⟨hxA, hy ▸ hyU⟩
      rw [← hAU]
      exact hAo.inter hUo
    · have hle : (⊤ : Filter X) ≤ @nhds X (TopologicalSpace.generateFrom {closure U}) x := by
        rw [TopologicalSpace.nhds_generateFrom]
        refine le_iInf₂ fun s hs ↦ ?_
        exact absurd (mem_singleton_iff.1 hs.2 ▸ hs.1) hxF
      have h1 := inf_le_inf_left _ hle hmem
      rw [inf_top_eq] at h1
      exact isOpen_iff_mem_nhds.2 fun y hy ↦ (mem_singleton_iff.1 hy) ▸ h1

/-- **TBE-OP-2343** (Arhangel'skii–Tkachenko, Open Problem 4.4.5, all topologies): there is no
non-discrete Hausdorff Lindelöf `P`-group such that every strictly finer topology has an isolated
point. -/
theorem disproved : ¬ At445NonDiscreteLindelofPGroupMaximalNoIsolatedStrongerTopology := by
  rintro ⟨G, _, t, htg, ht2, hnd, hlin, hP, hmax⟩
  have hiso : ∀ x : G, ¬ IsOpen ({x} : Set G) := by
    intro x hx
    apply hnd
    apply discreteTopology_of_isOpen_singleton_one
    have h := (continuous_const_mul x).isOpen_preimage _ hx
    convert h using 1
    ext y
    simp
  obtain ⟨U, hUo, hU⟩ := exists_isOpen_not_isOpen_closure hP hnd
  obtain ⟨t', hlt, ht'⟩ := exists_lt_forall_not_isOpen_singleton hiso hUo hU
  obtain ⟨x, hx⟩ := hmax t' hlt
  exact ht' x hx

end TopologyByExample.OpenProblems.Solutions.TbeOp2343
