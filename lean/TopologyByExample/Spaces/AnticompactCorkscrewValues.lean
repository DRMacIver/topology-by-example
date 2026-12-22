/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import all TopologyByExample.Spaces.AnticompactCorkscrew
public import TopologyByExample.Spaces.AnticompactCorkscrew
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.DiscreteFamilyExpansions

/-!
# Covers and sequences in the anticompact regular corkscrew

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter Cardinal

namespace TopologyByExample.AnticompactCorkscrew

/-- Plank interiors are isolated, boundary points only accumulate at interiors, and the apexes only
at the rest. -/
theorem scatteredSpace : ScatteredSpace Space := by
  refine ⟨fun s hs ↦ eq_empty_iff_forall_notMem.mpr ?_⟩
  have hi (e α β) : Space.interior e α β ∉ s := fun h ↦ by
    obtain ⟨w, hw, hne⟩ := accPt_iff_nhds.mp (hs _ h) _
      ((isClopen_singleton_interior e α β).isOpen.mem_nhds rfl)
    exact hne hw.1
  have ht (v hv α) : Space.topEdge v hv α ∉ s := fun h ↦ by
    obtain ⟨w, ⟨hw, hw'⟩, hne⟩ := accPt_iff_nhds.mp (hs _ h) _
      ((isClopen_topNhd v hv α (B := fun _ ↦ ∅) fun _ ↦ smallI₂_empty).isOpen.mem_nhds (.inl rfl))
    rcases hw with rfl | ⟨e, β, -, -, rfl⟩
    · exact hne rfl
    · exact hi _ _ _ hw'
  have hr (v hv β) : Space.rightEdge v hv β ∉ s := fun h ↦ by
    obtain ⟨w, ⟨hw, hw'⟩, hne⟩ := accPt_iff_nhds.mp (hs _ h) _
      ((isClopen_rightNhd v hv β (C := fun _ ↦ ∅) fun _ ↦ countable_empty).isOpen.mem_nhds
        (.inl rfl))
    rcases hw with rfl | ⟨e, α, -, -, rfl⟩
    · exact hne rfl
    · exact hi _ _ _ hw'
  rintro (a | ⟨v, hv, α⟩ | ⟨v, hv, β⟩ | ⟨e, α, β⟩) h
  · obtain ⟨w, ⟨hw, hw'⟩, hne⟩ := accPt_iff_nhds.mp (hs _ h) _
      ((isOpen_tail a countable_empty le_rfl).mem_nhds rfl)
    rcases w with b | ⟨v, hv, α⟩ | ⟨v, hv, β⟩ | ⟨e, α, β⟩
    · exact hne (congrArg Space.apex hw)
    · exact ht _ _ _ hw'
    · exact hr _ _ _ hw'
    · exact hi _ _ _ hw'
  · exact ht _ _ _ h
  · exact hr _ _ _ h
  · exact hi _ _ _ h

/-- Every interior point is in at most one of the largest neighbourhoods of the boundary points of
each of the two kinds. -/
theorem metacompactSpace : MetacompactSpace Space := by
  let O : Space → Set Space
    | .apex s => tail s ∅ 1
    | .topEdge v hv α => topNhd v hv α fun _ ↦ ∅
    | .rightEdge v hv β => rightNhd v hv β fun _ ↦ ∅
    | .interior e α β => {.interior e α β}
  refine metacompactSpace_of_pointFinite_nhds (O := O) (fun x ↦ ?_) fun y ↦ ?_
  · rcases x with a | ⟨v, hv, α⟩ | ⟨v, hv, β⟩ | ⟨e, α, β⟩
    · exact ⟨isOpen_tail a countable_empty le_rfl, rfl⟩
    · exact ⟨(isClopen_topNhd v hv α fun _ ↦ smallI₂_empty).isOpen, .inl rfl⟩
    · exact ⟨(isClopen_rightNhd v hv β fun _ ↦ countable_empty).isOpen, .inl rfl⟩
    · exact ⟨(isClopen_singleton_interior e α β).isOpen, rfl⟩
  · have hfin : ({y, .apex true, .apex false} ∪ (match y with
        | .interior e α β => {.topEdge e.topVertex e.even_topVertex α,
            .rightEdge e.rightVertex e.odd_rightVertex β}
        | _ => ∅) : Set Space).Finite := by
      cases y <;> exact toFinite _
    refine hfin.subset fun x hx ↦ ?_
    change y ∈ O x at hx
    rcases x with a | ⟨v, hv, α⟩ | ⟨v, hv, β⟩ | ⟨e, α, β⟩
    · cases a <;> simp
    · rcases hx with rfl | ⟨e, β, rfl, -, rfl⟩
      · simp
      · exact .inr (.inl rfl)
    · rcases hx with rfl | ⟨e, α, rfl, -, rfl⟩
      · simp
      · exact .inr (.inr rfl)
    · exact .inl (.inl hx.symm)

/-- A countable set without apexes is closed. -/
theorem isClosed_of_countable {S : Set Space} (hS : S.Countable) (ha : ∀ s, .apex s ∉ S) :
    IsClosed S := by
  refine isOpen_compl_iff.mp ⟨fun s _ ↦ ?_, fun v hv α _ e _ ↦ ?_, fun v hv β _ e _ ↦ ?_⟩
  · refine ⟨⋃ x ∈ S, (coords x : Set I₁), 1, hS.biUnion fun x _ ↦ (coords x).countable_toSet,
      le_rfl, fun x hx hxS ↦ ?_⟩
    have h0 : countOutside (coords x) (⋃ x ∈ S, (coords x : Set I₁)) = 0 :=
      Nat.le_zero.mp ((countOutside_anti (subset_biUnion_of_mem hxS)).trans_eq
        (countOutside_self _))
    rcases x with a | ⟨_ | _, hv, α⟩ | ⟨_ | _, hv, β⟩ | ⟨e, α, β⟩
    · exact ha _ hxS
    · exact hx
    · exact absurd (h0 ▸ hx.2) (by simp)
    · exact hx
    · exact absurd (h0 ▸ hx.2) (by simp)
    · exact absurd (h0 ▸ hx.2) (by simp)
  · exact ⟨{β | .interior e α β ∈ S}, smallI₂_of_countable
      (hS.preimage (f := fun β ↦ .interior e α β) fun _ _ h ↦ by cases h; rfl), fun β hβ ↦ hβ⟩
  · exact ⟨{α | .interior e α β ∈ S}, 
      hS.preimage (f := fun α ↦ .interior e α β) fun _ _ h ↦ by cases h; rfl, fun α hα ↦ hα⟩

/-- An apex is in the closure of the other points. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Space := by
  intro h
  have ha : Space.apex true ∈ closure {x : Space | ∀ s, x ≠ .apex s} := by
    refine mem_closure_iff_nhds.mpr fun U hU ↦ ?_
    obtain ⟨w, hw, hne⟩ : ∃ w ∈ U, ∀ s, w ≠ .apex s := by
      obtain ⟨O, hO, ho, hm⟩ := mem_nhds_iff.mp hU
      obtain ⟨C, n, hC, hn, hs⟩ := ho.1 _ hm
      obtain ⟨F, hF, hd⟩ := exists_finset_disjoint_card hC (n + 1)
      obtain ⟨a, ha⟩ := Finset.card_pos.mp (n.succ_pos.trans_eq hF.symm)
      let e : Edge := ⟨true, F.erase a, a, Finset.notMem_erase a F⟩
      have hβ : Nonempty I₂ := (exists_notMem_of_smallI₂ smallI₂_empty).nonempty
      refine ⟨.interior e a (Classical.arbitrary _), hO (hs ⟨rfl, ?_⟩), fun _ h ↦ by cases h⟩
      change n ≤ countOutside (insert a (F.erase a)) C
      rw [Finset.insert_erase ha, countOutside_eq_card_of_disjoint hd, hF]
      exact n.le_succ
    exact ⟨w, hw, hne⟩
  obtain ⟨D, hD, hc, hm⟩ := h.out _ _ ha
  have hD' (s) : .apex s ∉ D := fun h ↦ hD h s rfl
  exact hD' _ ((isClosed_of_countable hc hD').closure_eq ▸ hm)

private noncomputable def e₀ : Edge := ⟨true, ∅, ⊥, Finset.notMem_empty _⟩

/-- A countably infinite set of isolated points is clopen. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace Space := by
  classical
  intro h
  have : Infinite I₂ := by
    rw [infinite_iff]
    exact (aleph0_le_mk I₁).trans mk_I₁_lt_mk_I₂.le
  let p := Infinite.natEmbedding I₂
  let q (n : ℕ) : Space := .interior e₀ ⊥ (p n)
  have hq : Function.Injective q := fun m n h ↦ p.injective (Space.interior.inj h).2.2
  let f (x : Space) : ℝ := if h : ∃ n, x = q n then h.choose else 0
  have hf (n) : f (q n) = n := by
    have h : ∃ l, q n = q l := ⟨n, rfl⟩
    simp only [f, dite_eq_left h]
    exact_mod_cast (hq h.choose_spec).symm
  have hc : Continuous f := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    by_cases hx : ∃ n, x = q n
    · obtain ⟨n, rfl⟩ := hx
      rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure (q n)).mp
        (isClopen_singleton_interior _ _ _).isOpen]
      exact tendsto_pure_nhds f _
    · refine (continuousAt_const (y := 0)).congr ?_
      have ho : IsOpen (range q)ᶜ :=
        (isClosed_of_countable (countable_range q) fun s ⟨n, h⟩ ↦ by cases h).isOpen_compl
      filter_upwards [ho.mem_nhds fun ⟨n, h⟩ ↦ hx ⟨n, h.symm⟩] with y hy
      have h : f y = 0 := dite_eq_right fun h ↦ hy (h.imp fun _ ↦ Eq.symm)
      exact h.symm
  obtain ⟨M, hM⟩ := (h.bddAbove_and_bddBelow_range ⟨f, hc⟩).1
  obtain ⟨n, hn⟩ := exists_nat_gt M
  exact hn.not_ge (hf n ▸ hM (mem_range_self (q n)))

/-- Subsets of a single edge of a plank are closed. -/
private theorem isClosed_top (v hv) (A : Set I₁) : IsClosed (Space.topEdge v hv '' A) := by
  refine isOpen_compl_iff.mp ⟨fun s _ ↦ ⟨v.finset, 1, v.finset.countable_toSet, le_rfl, ?_⟩,
    fun _ _ _ _ _ _ ↦ ⟨∅, smallI₂_empty, fun _ _ h ↦ ?_⟩,
    fun _ _ _ _ _ _ ↦ ⟨∅, countable_empty, fun _ _ h ↦ ?_⟩⟩
  · rintro _ hx ⟨α, -, rfl⟩
    rcases v with _ | _
    · exact hx
    · exact absurd ((countOutside_self _) ▸ hx.2) (by simp)
  · obtain ⟨_, -, h⟩ := h
    cases h
  · obtain ⟨_, -, h⟩ := h
    cases h

/-- There is a function on the first index set with uncountably many values above every bound. -/
private theorem exists_levels : ∃ f : I₁ → ℕ, ∀ n, ¬{α | n ≤ f α}.Countable := by
  have h : #(I₁ × ℕ) = #I₁ := by
    rw [mk_prod, lift_id, lift_id, mk_nat, mul_aleph0_eq (aleph0_le_mk I₁)]
  obtain ⟨g⟩ := Cardinal.eq.mp h
  refine ⟨fun α ↦ (g.symm α).2, fun n hn ↦ not_countable_I₁ (countable_univ_iff.mp ?_)⟩
  refine (hn.preimage (f := fun α ↦ g (α, n)) fun a b h ↦
    (Prod.ext_iff.mp (g.injective h)).1).mono fun α _ ↦ ?_
  simp

/-- Uncountable parts of the top edge of a plank accumulate at almost all of the right edge. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := by
  intro h
  obtain ⟨f, hf⟩ := exists_levels
  let T := Space.topEdge e₀.topVertex e₀.even_topVertex
  have hT : Function.Injective T := fun _ _ h ↦ by cases h; rfl
  obtain ⟨G, hG, hs, he⟩ := countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty.mp h
    (fun n ↦ T '' {α | n ≤ f α}) (fun n ↦ isClosed_top _ _ _)
    (fun m n hmn ↦ image_mono fun α h ↦ hmn.trans h) (by
      refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
      obtain ⟨α, -, rfl⟩ := mem_iInter.mp hx 0
      obtain ⟨α', h, he⟩ := mem_iInter.mp hx (f α + 1)
      exact (hT he ▸ Nat.lt_of_succ_le h).ne rfl)
  choose! B hB hBG using fun n α (hα : n ≤ f α) ↦ (hG n).2.1 _ _ _ (hs n ⟨α, hα, rfl⟩) e₀ rfl
  have hsm : SmallI₂ (⋃ p : ℕ × I₁, if p.1 ≤ f p.2 then B p.1 p.2 else ∅) := by
    refine smallI₂_iUnion ?_ fun p ↦ ?_
    · rw [mk_prod, lift_id, lift_id, mk_nat, aleph0_mul_eq (aleph0_le_mk I₁)]
    · split_ifs with h
      · exact hB _ _ h
      · exact smallI₂_empty
  obtain ⟨β, hβ⟩ := exists_notMem_of_smallI₂ hsm
  refine (eq_empty_iff_forall_notMem.mp he) (.rightEdge e₀.rightVertex e₀.odd_rightVertex β)
    (mem_iInter.mpr fun n ↦ mem_closure_iff.mpr fun O hO hm ↦ ?_)
  obtain ⟨C, hC, hCO⟩ := hO.2.2 _ _ _ hm e₀ rfl
  obtain ⟨α, hα, hαC⟩ := not_subset.mp fun h ↦ hf n (hC.mono h)
  refine ⟨_, hCO α hαC, hBG n α hα β fun h ↦ hβ (mem_iUnion.mpr ⟨(n, α), ?_⟩)⟩
  rwa [ite_eq_left (show n ≤ f α from hα)]

private def vcode : Vertex → Bool × Finset I₁
  | .center => (false, ∅)
  | .branch s F _ => (s, F)

private theorem vcode_injective : Function.Injective vcode := by
  rintro (_ | ⟨s, F, hF⟩) (_ | ⟨s', F', hF'⟩) h
  · rfl
  · exact absurd (congrArg Prod.snd h).symm hF'.ne_empty
  · exact absurd (congrArg Prod.snd h) hF.ne_empty
  · cases h
    rfl

/-- There are at most as many points as elements of the second index set, whose cardinality is the
successor of the first uncountable cardinal. -/
theorem mk_space_le : #Space ≤ 2 ^ 𝔠 := by
  have hβ : Nonempty I₂ := (exists_notMem_of_smallI₂ smallI₂_empty).nonempty
  let β₀ : I₂ := Classical.arbitrary _
  let f : Space → Fin 4 × (Bool × Finset I₁) × I₁ × I₁ × I₂
    | .apex s => (0, (s, ∅), ⊥, ⊥, β₀)
    | .topEdge v _ α => (1, vcode v, α, ⊥, β₀)
    | .rightEdge v _ β => (2, vcode v, ⊥, ⊥, β)
    | .interior e α β => (3, (e.side, e.base), e.ext, α, β)
  have hf : Function.Injective f := by
    rintro (s | ⟨v, hv, α⟩ | ⟨v, hv, β⟩ | ⟨⟨a, b, c, d⟩, α, β⟩)
      (s' | ⟨v', hv', α'⟩ | ⟨v', hv', β'⟩ | ⟨⟨a', b', c', d'⟩, α', β'⟩) h
    all_goals simp only [f, Prod.mk.injEq, vcode_injective.eq_iff] at h
    all_goals try exact absurd h.1 (by decide)
    · rw [h.2.1.1]
    · obtain ⟨-, rfl, rfl, -⟩ := h
      rfl
    · obtain ⟨-, rfl, -, -, rfl⟩ := h
      rfl
    · obtain ⟨-, ⟨rfl, rfl⟩, rfl, rfl, rfl⟩ := h
      rfl
  have h1 : #I₁ ≤ 𝔠 := by
    have h : #OmegaOne = ℵ₁ := by
      change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
      rw [mk_toType, Ordinal.card_omega]
    exact h.trans_le (aleph_one_le_iff.mpr aleph0_lt_continuum)
  have h2 : #I₂ ≤ 2 ^ 𝔠 := by
    change #(Order.succ #I₁).ord.ToType ≤ _
    rw [mk_ord_toType]
    exact Order.succ_le_of_lt (h1.trans_lt (cantor _))
  have h3 : ℵ₀ ≤ 2 ^ 𝔠 := aleph0_le_continuum.trans (cantor _).le
  have h4 : #I₁ ≤ 2 ^ 𝔠 := h1.trans (cantor _).le
  refine (mk_le_of_injective hf).trans ?_
  simp only [mk_prod, lift_id, mk_finset_of_infinite]
  refine mul_le_of_le h3 ((mk_le_aleph0).trans h3) (mul_le_of_le h3 (mul_le_of_le h3
    (mk_le_aleph0.trans h3) h4) (mul_le_of_le h3 h4 (mul_le_of_le h3 h4 h2)))

end TopologyByExample.AnticompactCorkscrew
