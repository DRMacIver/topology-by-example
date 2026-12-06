/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.p_points_exist_under_ch: P-points exist under the continuum hypothesis

The item is a remark that the existence of P-points on `ω` follows from the continuum hypothesis. The
book obtains it through its Theorem 11.15; this file instead gives a direct construction under the
hypothesis, which needs neither that theorem nor the dominating number. The single claim is stated as one
theorem, with the glossary's `CH` as its hypothesis and the glossary's `IsPPointUltrafilter` for the
P-point notion. No hypothesis is added to the book's statement.

The construction. Under the continuum hypothesis the indexed partitions of `ω` can be listed in a sequence of
length `ω₁`. Along the sequence we build infinite sets `A_α`, each almost contained in every earlier one. At a
stage `α` we first choose an infinite pseudo-intersection `P` of the earlier sets; such a `P` exists because
there are only countably many earlier stages, and a countable family of infinite sets whose finite
intersections are infinite has an infinite pseudo-intersection (a diagonal argument). We then let `A_α` be
either the part of `P` inside one piece of the partition handled at `α`, when some piece meets `P` infinitely,
or `P` itself otherwise. In either case `A_α` either lies inside a piece or meets every piece finitely. The
sets `A_α` generate a free filter, which extends to a free ultrafilter `U`, and `U` is a P-point: each
partition is handled at some stage, and that stage gives a member of `U` lying in one piece, or a member
of `U` meeting every piece finitely.

The historical attributions in the item (to Ketonen for the route through Theorem 11.15, and to Rudin for the
result under the continuum hypothesis) and the cross-reference to a later proposition are not formalized,
since they are attributions rather than mathematical claims, and so are not recorded in the Lean statement. Nothing of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal
open Classical

/-! ### Auxiliary material

Everything below is private. The construction uses the ordinal `ω₁` (the initial ordinal of `ℵ₁`) as its
index set. -/

/-- The first uncountable initial ordinal, the index set of the construction. -/
private noncomputable abbrev ppOmega1 : Ordinal.{0} := (Cardinal.aleph.{0} 1).ord

/-- A diagonal pseudo-intersection: if every sequence of finite intersections of the sets `s i`, taken over the
first `k + 1` indices, is infinite, then some infinite set is almost contained in every `s n`. The set is the range
of a sequence `b` with `b k` in the intersection of the first `k + 1` sets and `b k ≥ k`. -/
private lemma pp_diag (s : ℕ → Set ℕ) (hs : ∀ k : ℕ, (⋂ i ∈ Finset.range (k + 1), s i).Infinite) :
    ∃ x : Set ℕ, x.Infinite ∧ ∀ n, (x \ s n).Finite := by
  have hpick : ∀ k : ℕ, ∃ b, b ∈ (⋂ i ∈ Finset.range (k + 1), s i) ∧ k < b := fun k =>
    (hs k).exists_gt k
  choose b hbmem hbk using hpick
  refine ⟨Set.range b, ?_, ?_⟩
  · refine Set.infinite_of_forall_exists_gt fun a => ⟨b a, ⟨a, rfl⟩, ?_⟩
    have := hbk a
    omega
  · intro n
    refine ((Set.finite_Iio n).image b).subset ?_
    rintro y ⟨⟨k, rfl⟩, hk⟩
    refine ⟨k, ?_, rfl⟩
    by_contra hkn
    have hkn' : n ≤ k := by simpa using hkn
    exact hk (Set.mem_iInter₂.1 (hbmem k) n (Finset.mem_range.2 (by omega)))

/-- If `s` is infinite and each `s \ F i` is finite for `i` in a finite set `T`, then the intersection of the
`F i` over `T` is infinite. -/
private lemma pp_inf_biInter {F : ℕ → Set ℕ} {s : Set ℕ} (hs : s.Infinite) (T : Finset ℕ)
    (h : ∀ i ∈ T, (s \ F i).Finite) : (⋂ i ∈ T, F i).Infinite := by
  intro hfin
  apply hs
  refine (hfin.union (Set.Finite.biUnion T.finite_toSet fun i hi => h i hi)).subset ?_
  intro y hy
  by_cases hall : ∀ i ∈ T, y ∈ F i
  · exact Or.inl (Set.mem_iInter₂.2 fun i hi => hall i hi)
  · push Not at hall
    obtain ⟨i, hi, hyi⟩ := hall
    exact Or.inr (Set.mem_biUnion hi ⟨hy, hyi⟩)

/-- Almost inclusion is transitive. -/
private lemma pp_almost_trans {x y z : Set ℕ} (h1 : (x \ y).Finite) (h2 : (y \ z).Finite) :
    (x \ z).Finite := by
  refine (h1.union h2).subset ?_
  rintro a ⟨ha, haz⟩
  by_cases hay : a ∈ y
  · exact Or.inr ⟨hay, haz⟩
  · exact Or.inl ⟨ha, hay⟩

/-- The dichotomy step. Given an infinite set `P` and a family `u` of pieces, either some piece meets `P` in an
infinite set, and then we keep that intersection (it lies inside the piece), or every piece meets `P` finitely
and we keep `P`. -/
private noncomputable def ppDichot (P : Set ℕ) (u : ℕ → Set ℕ) : Set ℕ :=
  if h : ∃ n, (P ∩ u n).Infinite then P ∩ u (Classical.choose h) else P

private lemma ppDichot_spec (P : Set ℕ) (u : ℕ → Set ℕ) (hP : P.Infinite) :
    (ppDichot P u).Infinite ∧ ppDichot P u ⊆ P ∧
      ((∃ n, ppDichot P u ⊆ u n) ∨ ∀ n, (ppDichot P u ∩ u n).Finite) := by
  unfold ppDichot
  split_ifs with h
  · exact ⟨Classical.choose_spec h, fun x hx => hx.1,
      Or.inl ⟨Classical.choose h, fun x hx => hx.2⟩⟩
  · push Not at h
    exact ⟨hP, subset_rfl, Or.inr fun n => h n⟩

/-- The sets which a pseudo-intersection at stage `α` must almost contain. -/
private def ppPset (α : Ordinal.{0}) (ih : ∀ β : Ordinal.{0}, β < α → Set ℕ) : Set (Set ℕ) :=
  {P | P.Infinite ∧ ∀ β (h : β < α), (P \ ih β h).Finite}

/-- A chosen member of `ppPset α ih` when one exists, and `univ` otherwise. -/
private noncomputable def ppPick (α : Ordinal.{0}) (ih : ∀ β : Ordinal.{0}, β < α → Set ℕ) : Set ℕ :=
  if hP : ∃ P, P ∈ ppPset α ih then Classical.choose hP else univ

private lemma ppPick_mem (α : Ordinal.{0}) (ih : ∀ β : Ordinal.{0}, β < α → Set ℕ)
    (h : ∃ P, P ∈ ppPset α ih) : ppPick α ih ∈ ppPset α ih := by
  unfold ppPick
  split_ifs
  exact Classical.choose_spec h

/-- The index set `Iio α` is countable for `α < ω₁`. -/
private lemma pp_countable_Iio {α : Ordinal.{0}} (hα : α < ppOmega1) : Countable (Set.Iio α) := by
  have h1 : α.card < Cardinal.aleph.{0} 1 := Cardinal.lt_ord.1 hα
  have h2 : α.card ≤ Cardinal.aleph0 := Cardinal.lt_aleph_one_iff.1 h1
  have h3 : #(Set.Iio α) ≤ Cardinal.aleph0 := by
    rw [Ordinal.cardinalMk_Iio]
    calc Cardinal.lift.{1} α.card ≤ Cardinal.lift.{1} Cardinal.aleph0 := Cardinal.lift_le.2 h2
      _ = Cardinal.aleph0 := Cardinal.lift_aleph0
  exact Cardinal.mk_le_aleph0_iff.1 h3

/-- The pseudo-intersection lemma for a countable stage: if the earlier sets form a family in which every
pair is almost nested and each is infinite, then there is an infinite set almost contained in all of them. -/
private lemma pp_pset_nonempty (α : Ordinal.{0}) (hα : α < ppOmega1)
    (ih : ∀ β : Ordinal.{0}, β < α → Set ℕ)
    (hinf : ∀ β (h : β < α), (ih β h).Infinite)
    (hchain : ∀ β γ (hβ : β < α) (hγ : γ < α), β ≤ γ → (ih γ hγ \ ih β hβ).Finite) :
    ∃ P, P ∈ ppPset α ih := by
  by_cases hne : Nonempty (Set.Iio α)
  · have := pp_countable_Iio hα
    obtain ⟨g, hg⟩ := exists_surjective_nat (Set.Iio α)
    have hlt : ∀ k, (g k).1 < α := fun k => Set.mem_Iio.1 (g k).2
    have hdiag : ∀ k : ℕ, (⋂ i ∈ Finset.range (k + 1), ih (g i).1 (hlt i)).Infinite := by
      intro k
      obtain ⟨m, _, hmax⟩ :=
        Finset.exists_max_image (Finset.range (k + 1)) (fun i => (g i).1) ⟨0, by simp⟩
      refine pp_inf_biInter (F := fun i => ih (g i).1 (hlt i)) (hinf (g m).1 (hlt m))
        (Finset.range (k + 1)) ?_
      intro i hi
      exact hchain (g i).1 (g m).1 (hlt i) (hlt m) (hmax i hi)
    obtain ⟨x, hxinf, hxs⟩ := pp_diag (fun k => ih (g k).1 (hlt k)) hdiag
    refine ⟨x, hxinf, fun β h => ?_⟩
    obtain ⟨n, hn⟩ := hg ⟨β, Set.mem_Iio.2 h⟩
    have hbeta : (g n).1 = β := congrArg Subtype.val hn
    have h2 : (x \ ih (g n).1 (hlt n)).Finite := hxs n
    subst hbeta
    exact h2
  · exact ⟨univ, Set.infinite_univ, fun β h => (hne ⟨⟨β, Set.mem_Iio.2 h⟩⟩).elim⟩

/-- The sequence of stages. At stage `α` we take the chosen pseudo-intersection of the earlier stages and
split it by the partition `e α`. -/
private noncomputable def ppStage (e : Ordinal.{0} → ℕ → Set ℕ) (α : Ordinal.{0}) : Set ℕ :=
  WellFounded.fix (C := fun _ => Set ℕ) wellFounded_lt
    (fun β ih => ppDichot (ppPick β ih) (e β)) α

private lemma ppStage_eq (e : Ordinal.{0} → ℕ → Set ℕ) (α : Ordinal.{0}) :
    ppStage e α = ppDichot (ppPick α (fun β _ => ppStage e β)) (e α) :=
  WellFounded.fix_eq _ _ _

private lemma ppZero : (0 : Ordinal.{0}) < ppOmega1 :=
  Cardinal.lt_ord.2 (by rw [Ordinal.card_zero]; exact Cardinal.aleph_pos 1)

/-- The main invariant: for `α < ω₁` the stage `A_α` is infinite, almost contained in each earlier stage, and
splits the partition `e α` in the dichotomy of the construction. -/
private lemma pp_stage_good (e : Ordinal.{0} → ℕ → Set ℕ) (α : Ordinal.{0}) :
    α < ppOmega1 → (ppStage e α).Infinite ∧
      (∀ β, β < α → (ppStage e α \ ppStage e β).Finite) ∧
      ((∃ n, ppStage e α ⊆ e α n) ∨ ∀ n, (ppStage e α ∩ e α n).Finite) := by
  induction α using WellFoundedLT.induction with
  | ind α IH =>
    intro hα
    have hIH : ∀ β (h : β < α), (ppStage e β).Infinite ∧
        (∀ γ (h' : γ < β), (ppStage e β \ ppStage e γ).Finite) ∧
        ((∃ n, ppStage e β ⊆ e β n) ∨ ∀ n, (ppStage e β ∩ e β n).Finite) :=
      fun β h => IH β h (lt_trans h hα)
    have hinf : ∀ β (h : β < α), (ppStage e β).Infinite := fun β h => (hIH β h).1
    have hchain : ∀ β γ (hβ : β < α) (hγ : γ < α), β ≤ γ →
        (ppStage e γ \ ppStage e β).Finite := by
      intro β γ hβ hγ hle
      rcases eq_or_lt_of_le hle with rfl | hlt
      · simp
      · exact (hIH γ hγ).2.1 β hlt
    have hex : ∃ P, P ∈ ppPset α (fun β _ => ppStage e β) :=
      pp_pset_nonempty α hα (fun β _ => ppStage e β) hinf hchain
    have hmem := ppPick_mem α (fun β _ => ppStage e β) hex
    obtain ⟨hPinf, hPfin⟩ := hmem
    have hdich := ppDichot_spec _ (e α) hPinf
    rw [ppStage_eq e α]
    refine ⟨hdich.1, fun β h => ?_, hdich.2.2⟩
    exact (hPfin β h).subset (Set.sdiff_subset_sdiff_left hdich.2.1)

/-- Almost inclusion of later stages in earlier ones, for stages below `ω₁`. -/
private lemma pp_almost_le (e : Ordinal.{0} → ℕ → Set ℕ) (α γ : Ordinal.{0}) (hγ : γ < ppOmega1)
    (hle : α ≤ γ) : (ppStage e γ \ ppStage e α).Finite := by
  rcases eq_or_lt_of_le hle with rfl | hlt
  · simp
  · exact (pp_stage_good e γ hγ).2.1 α hlt

/-- The filter generated by the stages: the sets almost containing some stage. -/
private noncomputable def ppFilter (e : Ordinal.{0} → ℕ → Set ℕ) : Filter ℕ where
  sets := {x | ∃ α : Ordinal.{0}, α < ppOmega1 ∧ (ppStage e α \ x).Finite}
  univ_sets := by
    show ∃ α : Ordinal.{0}, α < ppOmega1 ∧ (ppStage e α \ univ).Finite
    exact ⟨0, ppZero, by simp⟩
  sets_of_superset := by
    rintro x y ⟨α, hα, hfin⟩ hxy
    show ∃ α : Ordinal.{0}, α < ppOmega1 ∧ (ppStage e α \ y).Finite
    exact ⟨α, hα, hfin.subset (Set.sdiff_subset_sdiff_right hxy)⟩
  inter_sets := by
    rintro x y ⟨α, hα, hx⟩ ⟨β, hβ, hy⟩
    show ∃ γ : Ordinal.{0}, γ < ppOmega1 ∧ (ppStage e γ \ (x ∩ y)).Finite
    have hγ : max α β < ppOmega1 := max_lt hα hβ
    have hx' : (ppStage e (max α β) \ x).Finite :=
      pp_almost_trans (pp_almost_le e α (max α β) hγ (le_max_left _ _)) hx
    have hy' : (ppStage e (max α β) \ y).Finite :=
      pp_almost_trans (pp_almost_le e β (max α β) hγ (le_max_right _ _)) hy
    refine ⟨max α β, hγ, (hx'.union hy').subset ?_⟩
    rintro z ⟨hz, hzxy⟩
    by_cases hzx : z ∈ x
    · exact Or.inr ⟨hz, fun hzy => hzxy ⟨hzx, hzy⟩⟩
    · exact Or.inl ⟨hz, hzx⟩

private lemma mem_ppFilter (e : Ordinal.{0} → ℕ → Set ℕ) (x : Set ℕ) :
    x ∈ ppFilter e ↔ ∃ α : Ordinal.{0}, α < ppOmega1 ∧ (ppStage e α \ x).Finite :=
  Iff.rfl

private lemma ppFilter_ne_bot (e : Ordinal.{0} → ℕ → Set ℕ) : ppFilter e ≠ ⊥ := by
  intro h
  have h0 : (∅ : Set ℕ) ∈ ppFilter e := by
    rw [h]
    exact Filter.mem_bot
  obtain ⟨α, hα, hfin⟩ := (mem_ppFilter e ∅).1 h0
  rw [Set.sdiff_empty] at hfin
  exact (pp_stage_good e α hα).1 hfin

/-- An enumeration of all indexed partitions of `ω` by the ordinals below `ω₁`, under the continuum
hypothesis. -/
private lemma pp_enum (hCH : CH) :
    ∃ e : Ordinal.{0} → ℕ → Set ℕ, ∀ u : ℕ → Set ℕ, IsIndexedPartition u →
      ∃ α : Ordinal.{0}, α < ppOmega1 ∧ e α = u := by
  let S : Set (ℕ → Set ℕ) := {u | IsIndexedPartition u}
  have hS : #S ≤ Cardinal.aleph.{0} 1 := by
    have h1 : #S ≤ #(ℕ → Set ℕ) := Cardinal.mk_subtype_le _
    have h2 : #(ℕ → Set ℕ) = 𝔠 := by
      rw [← Cardinal.power_def, Cardinal.mk_set_nat, Cardinal.mk_nat,
        Cardinal.continuum_power_aleph0]
    exact h1.trans (h2.trans hCH.symm).le
  have hmk : #(Set.Iio ppOmega1) = Cardinal.lift.{1} (Cardinal.aleph.{0} 1) := by
    rw [Ordinal.cardinalMk_Iio, ppOmega1, Cardinal.card_ord]
  have hlift : Cardinal.lift.{1} #S ≤ #(Set.Iio ppOmega1) := by
    rw [hmk]
    exact Cardinal.lift_le.2 hS
  have hlift2 : Cardinal.lift.{1} #S ≤ Cardinal.lift.{0} #(Set.Iio ppOmega1) := by
    rw [Cardinal.lift_id'.{0, 1} (#(Set.Iio ppOmega1))]
    exact hlift
  obtain ⟨g⟩ : Nonempty (S ↪ Set.Iio ppOmega1) := Cardinal.lift_mk_le'.{0, 1}.1 hlift2
  have hu0 : IsIndexedPartition (fun n : ℕ => ({n} : Set ℕ)) := by
    refine ⟨?_, fun m n hne => ?_⟩
    · ext x
      simp
    · exact Set.disjoint_iff_inter_eq_empty.1 (Set.disjoint_singleton.2 hne)
  have : Nonempty S := ⟨⟨fun n => {n}, hu0⟩⟩
  let g' : S → Ordinal.{0} := fun u => (g u).1
  have hg' : Function.Injective g' := fun a b h => g.injective (Subtype.ext h)
  refine ⟨fun α => (Function.invFun g' α).1, fun u hu => ⟨(g ⟨u, hu⟩).1, Set.mem_Iio.1 (g ⟨u, hu⟩).2, ?_⟩⟩
  have hinv := Function.leftInverse_invFun hg' ⟨u, hu⟩
  exact congrArg Subtype.val hinv

/-- Halbeisen 11.S.p_points_exist_under_ch. Under the continuum hypothesis there is a P-point on `ω`. -/
theorem exists_isPPointUltrafilter_of_CH : CH → ∃ U : Ultrafilter ℕ, IsPPointUltrafilter U := by
  intro hCH
  obtain ⟨e, he⟩ := pp_enum hCH
  have : (ppFilter e).NeBot := Filter.neBot_iff.2 (ppFilter_ne_bot e)
  let U : Ultrafilter ℕ := Ultrafilter.of (ppFilter e)
  have hU : ∀ x ∈ ppFilter e, x ∈ (U : Filter ℕ) := fun x hx =>
    Filter.le_def.1 (Ultrafilter.of_le (ppFilter e)) x hx
  have hcof : ∀ s : Set ℕ, sᶜ.Finite → s ∈ (U : Filter ℕ) := by
    intro s hs
    refine hU s ((mem_ppFilter e s).2 ⟨0, ppZero, hs.subset ?_⟩)
    intro z hz
    exact hz.2
  have hFU : IsFreeUltrafilter U := by
    refine (isFreeFilter_iff (U : Filter ℕ)).2 ⟨fun x hx hfin => ?_, hcof⟩
    have hxc : xᶜ ∈ (U : Filter ℕ) := hcof xᶜ (by rw [compl_compl]; exact hfin)
    have hempty := Filter.inter_mem hx hxc
    rw [Set.inter_compl_self] at hempty
    exact Filter.empty_notMem (U : Filter ℕ) hempty
  refine ⟨U, hFU, fun u hu => ?_⟩
  obtain ⟨α, hα, hαu⟩ := he u hu
  have hdisj := (pp_stage_good e α hα).2.2
  rw [hαu] at hdisj
  have hmemα : ppStage e α ∈ (U : Filter ℕ) :=
    hU _ ((mem_ppFilter e _).2 ⟨α, hα, by simp⟩)
  rcases hdisj with ⟨n0, hsub⟩ | hfin
  · left
    have hn0 : u n0 ∈ (U : Filter ℕ) := Filter.mem_of_superset hmemα hsub
    refine ⟨n0, hn0, fun m hm => ?_⟩
    by_contra hne
    have hinter := Filter.inter_mem hm hn0
    rw [hu.2 m n0 hne] at hinter
    exact Filter.empty_notMem (U : Filter ℕ) hinter
  · right
    exact ⟨ppStage e α, hmemα, hfin⟩

end Halbeisen
