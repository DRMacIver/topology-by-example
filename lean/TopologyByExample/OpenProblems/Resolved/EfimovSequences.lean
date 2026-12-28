/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.EfimovSpace
public import TopologyByExample.OpenProblems.Resolved.EfimovCube

/-!
# Convergent sequences in the space of branches

If every countable set of stages is bounded and is listed at arbitrarily late stages, then the space
of branches of the Dow–Shelah tree (*An Efimov space from Martin's Axiom*) is infinite and has no
nontrivial convergent sequences. A sequence converging to a branch `t` gives an infinite set of
stages, at which its members first differ from `t`. This set would converge to the point at infinity
in the coherent sequence of `t` at all later stages, but it is split when it is listed.

The space also has countable local π-bases in the closures of its countable sets, since the spaces
of a coherent sequence are scattered.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CoherentEfimov

variable {Ω : Type*} [LinearOrder Ω] [WellFoundedLT Ω] {h : Ω → Set Ω} {t : Branches h}

/-- An infinite countable set of stages of a branch cannot converge at all live stages. -/
theorem false_of_converges (hb : Bounding Ω)
    (hcof : ∀ S : Set Ω, S.Countable → ∃ β, ∀ x ∈ S, x < β)
    (hh : ∀ (S : Set Ω) (β : Ω), S.Countable → S.Nonempty → ∃ α, β ≤ α ∧ h α = S) (t : Branches h)
    {S : Set Ω} (hS : S.Countable) (hinf : S.Infinite) (hSt : ∀ x ∈ S, Live h t.val x)
    (hfin : ∀ γ, Live h t.val γ → (S ∩ e (play h t.val) γ).Finite) : False := by
  by_cases hall : ∀ α, Live h t.val α
  · obtain ⟨β, hβ⟩ := hcof S hS
    obtain ⟨α, hα, rfl⟩ := hh S β hS hinf.nonempty
    have hc : Conv (play h t.val) α (h α) :=
      ⟨hS, hinf, fun x hx ↦ (hβ x hx).trans_le hα, fun γ _ ↦ hfin γ (hall γ)⟩
    obtain ⟨hg, hs⟩ := (hall α).good_and_splits hb
    obtain ⟨S', -, hS', h1, h2⟩ := hs (hinf.mono hc.lt)
    obtain rfl := hS' hc
    by_cases hside : t.val α = true
    · exact h2 ((hfin α (hall α)).subset fun x hx ↦
        ⟨hx.1, (mem_e_of_side (by rw [play_side, hside]) (hc.lt x hx.1)).mpr hx.2⟩)
    · exact h1 ((hfin α (hall α)).subset fun x hx ↦
        ⟨hx.1, (mem_e_of_not_side (by rw [play_side]; simpa using hside)
          (hc.lt x hx.1)).mpr hx.2⟩)
  · push Not at hall
    let P := {α | ¬ Live h t.val α}
    let α := wellFounded_lt.min P hall
    have hα : ¬ Live h t.val α := wellFounded_lt.min_mem P hall
    have hlt : ∀ γ < α, Live h t.val γ := fun γ hγ ↦ by
      by_contra h1
      exact wellFounded_lt.not_lt_min P h1 hγ
    refine hα fun γ hγ hγinf ↦ ?_
    rcases hγ.eq_or_lt with rfl | h1
    · refine ⟨S, hS, hinf, fun x hx ↦ ?_, fun β hβ ↦ hfin β (hlt β hβ)⟩
      by_contra! h2
      exact hα ((hSt x hx).mono h2)
    · exact hlt γ h1 γ le_rfl hγinf

/-- The space of branches has no nontrivial convergent sequences. -/
theorem not_hasNontrivialConvergentSequence (hb : Bounding Ω)
    (hcof : ∀ S : Set Ω, S.Countable → ∃ β, ∀ x ∈ S, x < β)
    (hh : ∀ (S : Set Ω) (β : Ω), S.Countable → S.Nonempty → ∃ α, β ≤ α ∧ h α = S) :
    ¬ HasNontrivialConvergentSequence (Branches h) := by
  rintro ⟨f, t, hf, ht⟩
  have : Nonempty Ω := (hcof ∅ countable_empty).nonempty
  have hne : ({n | f n ≠ t} : Set ℕ).Infinite := by
    have h1 : {n | f n = t}.Subsingleton := fun m hm n hn ↦ hf (hm.trans hn.symm)
    exact h1.finite.infinite_compl
  have hfirst : ∀ n ∈ {n | f n ≠ t}, ∃ ε, First (f n).val t.val ε := fun n hn ↦
    exists_first fun h' ↦ hn (Subtype.ext h')
  choose! d hd using hfirst
  have hfin : ∀ γ, Live h t.val γ → {n | f n ∈ near t γ}.Finite := by
    intro γ hγ
    have h1 := ht.eventually ((isClopen_near hγ).compl.isOpen.mem_nhds (not_mem_near_self t γ))
    rw [← Nat.cofinite_eq_atTop] at h1
    exact h1.subset fun n hn ↦ not_not.mpr hn
  have hlive : ∀ n ∈ {n | f n ≠ t}, Live h t.val (d n) := fun n hn ↦ (active_of_first (hd n hn)).2
  refine false_of_converges hb hcof hh t (S := d '' {n | f n ≠ t}) ((to_countable _).image d) ?_
    (forall_mem_image.mpr hlive) fun γ hγ ↦ ?_
  · intro h1
    refine hne (Finite.of_finite_fibers d h1 ?_)
    rintro _ ⟨n, hn, rfl⟩
    refine (hfin (d n) (hlive n hn)).subset fun m hm ↦ ?_
    have h2 := hd m hm.1
    rw [show d m = d n from hm.2] at h2
    exact mem_near_self h2
  · refine ((hfin γ hγ).image d).subset ?_
    rintro _ ⟨⟨n, hn, rfl⟩, h1⟩
    exact ⟨n, ⟨d n, h1, hd n hn⟩, rfl⟩

/-- The space of branches is infinite if some stage has infinitely many predecessors and there is no
last stage. -/
theorem infinite_branches [NoMaxOrder Ω] (hb : Bounding Ω) (hΩ : ∃ α : Ω, (Iio α).Infinite) :
    Infinite (Branches h) := by
  classical
  let t₀ : Ω → Bool := fun _ ↦ false
  have ht₀ : ∀ α, t₀ α = true → Active h t₀ α := fun α hα ↦ absurd hα (by simp [t₀])
  -- there are infinitely many active stages
  have hact : {α | Active h t₀ α}.Infinite := by
    intro hfin
    have hne : {α | Active h t₀ α}.Nonempty := by
      let ω := wellFounded_lt.min {α : Ω | (Iio α).Infinite} hΩ
      have hω : (Iio ω).Infinite := wellFounded_lt.min_mem {α : Ω | (Iio α).Infinite} hΩ
      have hω' : ∀ γ < ω, (Iio γ).Finite := fun γ hγ ↦ by
        by_contra h1
        exact wellFounded_lt.not_lt_min {α : Ω | (Iio α).Infinite} h1 hγ
      have hlive : ∀ γ < ω, Live h t₀ γ := fun γ hγ δ hδ hinf ↦
        absurd (hω' δ (hδ.trans_lt hγ)) hinf
      refine ⟨ω, hω, fun γ hγ hinf ↦ ?_⟩
      rcases hγ.eq_or_lt with rfl | h1
      · have := hω.to_subtype
        let f := Infinite.natEmbedding (Iio ω)
        refine ⟨range fun n ↦ (f n : Ω), countable_range _,
          infinite_range_of_injective (Subtype.val_injective.comp f.injective), ?_, fun β hβ ↦ ?_⟩
        · rintro _ ⟨n, rfl⟩
          exact (f n).property
        · refine ((hω' β hβ).insert β).subset fun x hx ↦ ?_
          exact (((hlive β hβ).good_and_splits hb).1.le_of_mem hx.2).eq_or_lt
      · exact absurd (hω' γ h1) hinf
    obtain ⟨α, hα, hmax⟩ := hfin.exists_maximal hne
    let P := Ioi α
    let β := wellFounded_lt.min P (exists_gt α)
    have hβ : α < β := wellFounded_lt.min_mem P (exists_gt α)
    have hβ' : ∀ γ < β, γ ≤ α := fun γ hγ ↦ not_lt.mp fun h1 ↦ wellFounded_lt.not_lt_min P h1 hγ
    refine (hmax (y := β) ⟨hα.1.mono (Iio_subset_Iio hβ.le), fun γ hγ hinf ↦ ?_⟩ hβ.le).not_gt hβ
    rcases hγ.eq_or_lt with rfl | h1
    · obtain ⟨S, hS, -, -, h2⟩ := (hα.2.good_and_splits hb).2 hα.1
      refine ⟨S \ (play h t₀ α).cut, hS.countable.mono sdiff_subset, h2,
        fun x hx ↦ (hS.lt x hx.1).trans hβ, fun γ hγ ↦ ?_⟩
      rcases (hβ' γ hγ).eq_or_lt with rfl | h3
      · refine finite_empty.subset fun x hx ↦ hx.1.2 ?_
        exact (mem_e_of_not_side (play_side h t₀ γ) (hS.lt x hx.1.1)).mp hx.2
      · exact (hS.finite γ h3).subset (inter_subset_inter_left _ sdiff_subset)
    · exact hα.2 γ (hβ' γ h1) hinf
  have hbranch : ∀ α ∈ {α | Active h t₀ α}, ∃ r : Branches h, First r.val t₀ α := by
    intro α hα
    refine ⟨⟨Function.update t₀ α true, fun γ hγ ↦ ?_⟩, by simp [t₀], fun β hβ ↦ ?_⟩
    · by_cases hγα : γ = α
      · subst hγα
        exact hα.congr fun β hβ ↦ (Function.update_of_ne hβ.ne _ _).symm
      · rw [Function.update_of_ne hγα] at hγ
        exact absurd hγ (by simp [t₀])
    · exact Function.update_of_ne hβ.ne _ _
  have : Nonempty (Branches h) := ⟨⟨t₀, ht₀⟩⟩
  choose! r hr using hbranch
  have := hact.to_subtype
  refine Infinite.of_injective (fun α : {α | Active h t₀ α} ↦ r α) fun α β hαβ ↦ ?_
  have h1 := hr β β.property
  rw [← show r α = r β from hαβ] at h1
  exact Subtype.ext ((hr α α.property).unique h1)

/-- The space of branches has countable local π-bases in the closures of its countable sets. -/
theorem countableLocalPiBases_branches (hb : Bounding Ω) (h : Ω → Set Ω) :
    CountableLocalPiBases (Branches h) := by
  classical
  intro A hA t ht
  have : Nonempty Ω := by
    obtain ⟨r, hr⟩ := closure_nonempty_iff.mp ⟨t, ht⟩
    exact (exists_first (r := r.val) (t := t.val) fun h' ↦ hr.2 (Subtype.ext h')).nonempty
  let S := {ε | ∃ r ∈ A, First r.val t.val ε}
  have hS : S.Countable := by
    have h1 : ∀ r ∈ {r | r ∈ A ∧ r ≠ t}, ∃ ε, First r.val t.val ε := fun r hr ↦
      exists_first fun h' ↦ hr.2 (Subtype.ext h')
    choose! d hd using h1
    refine ((hA.mono fun r (hr : r ∈ {r | r ∈ A ∧ r ≠ t}) ↦ hr.1).image d).mono ?_
    rintro ε ⟨r, hrA, hr⟩
    have hrt : r ≠ t := fun h' ↦ hr.ne (congrArg Subtype.val h')
    exact ⟨r, ⟨hrA, hrt⟩, (hd r ⟨hrA, hrt⟩).unique hr⟩
  -- the isolated points of `S`
  let P : Ω → Finset Ω → Prop := fun ε G ↦ (∀ γ ∈ G, Live h t.val γ ∧ ε ∉ e (play h t.val) γ) ∧
    ∀ x ∈ S, x ∈ e (play h t.val) ε → (∀ γ ∈ G, x ∉ e (play h t.val) γ) → x = ε
  let G : Ω → Finset Ω := fun ε ↦ if hε : ∃ G, P ε G then hε.choose else ∅
  let W : Ω → Set (Branches h) := fun ε ↦ near t ε ∩ ⋂ γ ∈ G ε, (near t γ)ᶜ
  have hG : ∀ ε, (∃ G, P ε G) → P ε (G ε) := fun ε hε ↦ by
    simp only [G, dite_eq_left hε]
    exact hε.choose_spec
  have hW : ∀ ε ∈ S, (∃ G, P ε G) → IsOpen (W ε) ∧
      (∀ r, First r.val t.val ε → r ∈ W ε) ∧ ∀ r ∈ W ε, r ∈ A → First r.val t.val ε := by
    rintro ε ⟨r₀, hr₀A, hr₀⟩ hε
    have h1 := hG ε hε
    refine ⟨(isClopen_near (active_of_first hr₀).2).isOpen.inter (isOpen_biInter_finset fun γ hγ ↦
      (isClopen_near (h1.1 γ hγ).1).compl.isOpen), fun r hr ↦ ⟨mem_near_self hr,
        mem_iInter₂.mpr fun γ hγ ⟨ε', hε', h2⟩ ↦ (h1.1 γ hγ).2 (h2.unique hr ▸ hε')⟩, ?_⟩
    rintro r ⟨⟨ε', hε', h2⟩, h3⟩ hrA
    have h4 : ε' = ε := h1.2 ε' ⟨r, hrA, h2⟩ hε' fun γ hγ h5 ↦
      mem_iInter₂.mp h3 γ hγ ⟨ε', h5, h2⟩
    exact h4 ▸ h2
  have hSc : {ε | ε ∈ S ∧ ∃ G, P ε G}.Countable := hS.mono fun ε hε ↦ hε.1
  refine ⟨W '' {ε | ε ∈ S ∧ ∃ G, P ε G}, hSc.image W,
    forall_mem_image.mpr fun ε hε ↦ ?_, fun O hO htO ↦ ?_⟩
  · obtain ⟨r, hrA, hr⟩ := hε.1
    obtain ⟨h1, h2, -⟩ := hW ε hε.1 hε.2
    exact ⟨h1, r, h2 r hr, subset_closure hrA⟩
  · obtain ⟨F, hF, hFO⟩ := exists_finset_subset hb t (hO.mem_nhds htO)
    -- the first member of `S` outside a compact set is isolated
    let N : Set (Branches h) := ⋂ γ ∈ F, (near t γ)ᶜ
    have hNo : IsClopen N := isClopen_biInter_finset fun γ hγ ↦ (isClopen_near (hF γ hγ)).compl
    have htN : t ∈ N := mem_iInter₂.mpr fun γ _ ↦ not_mem_near_self t γ
    have hne : {ε | ε ∈ S ∧ ∀ γ ∈ F, ε ∉ e (play h t.val) γ}.Nonempty := by
      obtain ⟨r, hrN, hrA, hrt⟩ := mem_closure_iff.mp ht N hNo.isOpen htN
      obtain ⟨ε, hε⟩ := exists_first (r := r.val) (t := t.val) fun h' ↦ hrt (Subtype.ext h')
      exact ⟨ε, ⟨r, hrA, hε⟩, fun γ hγ h1 ↦ mem_iInter₂.mp hrN γ hγ ⟨ε, h1, hε⟩⟩
    let ε := wellFounded_lt.min _ hne
    have hε : ε ∈ S ∧ ∀ γ ∈ F, ε ∉ e (play h t.val) γ := wellFounded_lt.min_mem _ hne
    have hlive : Live h t.val ε := by
      obtain ⟨r, -, hr⟩ := hε.1
      exact (active_of_first hr).2
    have hP : ∃ G, P ε G := by
      refine ⟨F, fun γ hγ ↦ ⟨hF γ hγ, hε.2 γ hγ⟩, fun x hxS hx hxF ↦ ?_⟩
      refine ((hlive.good_and_splits hb).1.le_of_mem hx).antisymm (not_lt.mp ?_)
      exact wellFounded_lt.not_lt_min {ε | ε ∈ S ∧ ∀ γ ∈ F, ε ∉ e (play h t.val) γ} ⟨hxS, hxF⟩
    obtain ⟨h1, -, h3⟩ := hW ε hε.1 hP
    refine ⟨W ε, mem_image_of_mem W ⟨hε.1, hP⟩, fun r hr ↦ ?_⟩
    have h4 : r ∈ closure (W ε ∩ A) := h1.inter_closure hr
    have h5 : W ε ∩ A ⊆ N := fun s hs ↦ mem_iInter₂.mpr fun γ hγ ⟨ε', hε', h6⟩ ↦
      hε.2 γ hγ (h6.unique (h3 s hs.1 hs.2) ▸ hε')
    have h6 : r ∈ N := closure_minimal h5 hNo.isClosed h4
    exact hFO r fun γ hγ ↦ mem_iInter₂.mp h6 γ hγ

end TopologyByExample.OpenProblems.Resolved.CoherentEfimov
